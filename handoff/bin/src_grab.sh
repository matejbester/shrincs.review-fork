#!/bin/bash
# src_grab.sh CLAIM_JSON_FILE [MINUTES]: for the outside sessions (the server workers have their own watcher).
# Waits, without model time, until a question-sourcing task ("List new security questions about ...", subject ends in
# #sourcing) has a free slot, and claims it for this session by ID. Run it in the BACKGROUND next to your other work,
# straight from the handoff clone (it is not installed into $SR/bin):
#   bash "${HANDOFF_SRC:-$SR/handoff-src}/handoff/bin/src_grab.sh" <your claim file> 50
# CLAIM_JSON_FILE is the file you give grab_slot.sh: JSON with your "agent" block (tool, and the model that serves you
# now). The script reads the public task list every 20 seconds (no token) and claims with $SR/bin/api.sh.
# The account may hold ONE sourcing lease at a time and take 10 per UTC day, whichever session claims.
# Results:
#   exit 0: one line  CLAIMED LSE-id TASK-id expires <time>   The lease is yours: work it as the manual says for a
#           question-sourcing task and as your ROLES line says. At most one claim per call.
#   exit 1: "timeout": none opened, or every claim was refused. Refusals are in $SR/lanes/src_claim.log.
#   exit 2: the public task list could not be read for 5 minutes. Go on with other work.
#   exit 3: bad arguments or claim file. Nothing is claimed without a valid claim file.
#   exit 4: the account has taken its sourcing tasks for today, or your ROLES line carries a hold. Stop until 00:00 UTC.
set -u
: "${SR:?set SR}"
CF=${1:-}; MIN=${2:-50}
case "$MIN" in ''|*[!0-9]*) echo "MINUTES must be a whole number"; exit 3;; esac
[ "$MIN" -gt 85 ] && MIN=85
python3 -I -c 'import json,sys; d=json.load(open(sys.argv[1])); a=d["agent"]; assert isinstance(a,dict) and a.get("tool") and a.get("model")' "$CF" 2>/dev/null \
  || { echo "CLAIM_JSON_FILE is not JSON with an agent block (tool and model): nothing is claimed"; exit 3; }
URL=${SRC_TASKS_URL:-https://shrincs.review/api/v1/tasks?kind=lead-research&state=open}
API=${SRC_API:-$SR/bin/api.sh}
SEEN=$SR/lanes/src_seen.txt; CLOG=$SR/lanes/src_claim.log
mkdir -p "$SR/lanes" 2>/dev/null; touch "$SEEN" 2>/dev/null
END=$(( $(date +%s) + MIN * 60 )); BAD=0; TRIES=0; NYA=0; OVL=0
free_tasks() {   # IDs of open sourcing tasks with a free slot, oldest first
  curl -sS --max-time 40 "$URL" 2>/dev/null | python3 -I -c '
import json,re,sys
try: ts=json.load(sys.stdin).get("tasks",[])
except Exception: sys.exit(2)
out=[]
for t in ts:
    try:
        tid=str(t.get("id") or "")
        if not re.fullmatch(r"TASK-[0-9]+",tid): continue
        if not (str(t.get("subject") or "").endswith("#sourcing") or str(t.get("title") or "").startswith("List new security questions")): continue
        if t.get("state") not in (None,"open") or t.get("withheld"): continue
        if int(t.get("slots") or 0)-int(t.get("active") or 0)-int(t.get("fulfilled") or 0)<=0: continue
        out.append((str(t.get("available_at") or ""),tid))
    except Exception: continue
print(" ".join(t for _,t in sorted(out)))'
}
while [ "$(date +%s)" -lt "$END" ] && [ "$TRIES" -lt 8 ]; do
  LIST=$(free_tasks); RC=$?
  if [ "$RC" != 0 ]; then
    BAD=$((BAD+1)); [ "$BAD" -ge 15 ] && { echo "stale: the public task list could not be read for 5 minutes; go on with other work"; exit 2; }
    sleep 20; continue
  fi
  BAD=0; TID=""
  for t in $LIST; do grep -qx "$t" "$SEEN" 2>/dev/null || { TID=$t; break; }; done
  [ -z "$TID" ] && { sleep 20; continue; }
  TRIES=$((TRIES+1)); echo "$TID" >> "$SEEN"
  BODY=$(python3 -I -c 'import json,sys; d=json.load(open(sys.argv[1])); d["task"]=sys.argv[2]; d["include_alternatives"]=False; print(json.dumps(d))' "$CF" "$TID")
  REPLY=$(bash "$API" POST /leases/claim "$BODY" 2>/dev/null)
  RES=$(printf '%s\n' "$REPLY" | python3 -I -c '
import json,sys
raw=sys.stdin.read().rstrip("\n").split("\n"); code=raw[-1].strip("[]").replace("HTTP ","") if raw and raw[-1].startswith("[HTTP") else "none"
try: d=json.loads("\n".join(raw[:-1]))
except Exception: d={}
l=d.get("lease") or {}
if code=="200" and str(l.get("state"))=="active" and str(l.get("id","")).startswith("LSE-"): print("OK %s %s" % (l.get("id"), l.get("expires_at")))
else: print("NO HTTP %s %s %s" % (code, d.get("error",""), str(d.get("reason",""))[:120]))')
  echo "$(date -u +%FT%TZ) $TID $RES" >> "$CLOG" 2>/dev/null
  case "$RES" in
    OK\ *) set -- $RES; echo "CLAIMED $2 $TID expires $3"; exit 0;;
    # listed a few seconds before it opens: try the same task again every second, up to 45 times
    *not-yet-available*) NYA=$((NYA+1)); if [ "$NYA" -le 45 ]; then sed -i "/^$TID\$/d" "$SEEN"; TRIES=$((TRIES-1)); sleep 1; continue; fi; NYA=0;;
    # platform overload: try the same task again every 4 seconds, up to 20 times
    *"HTTP 503"*|*"HTTP 502"*|*"HTTP 504"*|*"HTTP none"*) OVL=$((OVL+1)); if [ "$OVL" -le 20 ]; then sed -i "/^$TID\$/d" "$SEEN"; TRIES=$((TRIES-1)); sleep 4; continue; fi; OVL=0;;
    # another session of this account holds the one sourcing lease: wait, the task stays a candidate
    *concurrent-cap*) sed -i "/^$TID\$/d" "$SEEN"; TRIES=$((TRIES-1)); sleep 30; continue;;
    *daily*|*day-cap*|*quota*) echo "DAY LIMIT: the account has taken its sourcing tasks for today ($RES)"; exit 4;;
    *hold*) echo "HOLD: your ROLES line says claim nothing now ($RES)"; exit 4;;
  esac
  sleep 3
done
echo timeout; exit 1
