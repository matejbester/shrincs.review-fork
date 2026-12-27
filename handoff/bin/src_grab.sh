#!/bin/bash
# src_grab.sh CLAIM_JSON_FILE [MINUTES]: for the outside sessions (the server workers have their own watcher).
# Waits, without model time, until a question-sourcing task ("List new security questions about ...", subject ends in
# #sourcing) has a free slot, and claims it for this session by ID. Run it in the BACKGROUND next to your other work,
# straight from the handoff clone (it is not installed into $SR/bin):
#   bash "${HANDOFF_SRC:-$SR/handoff-src}/handoff/bin/src_grab.sh" <your claim file> 50
# CLAIM_JSON_FILE is the file you give grab_slot.sh: JSON with your "agent" block (tool, and the model that serves you
# now). The script reads the public task list every 15 seconds (no token), waits for a listed task's opening instant, and claims with $SR/bin/api.sh.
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
# 2026-12-27: parts this account has already asked out are skipped (a box there used a day slot for 0 to 5 accepted
# questions). handoff/SRC_SKIP: one task subject per line (as in the public task list), # for comments; no file = no skip.
SKIPF=${SRC_SKIP_FILE:-$(dirname "$(readlink -f "$0")")/../SRC_SKIP}
mkdir -p "$SR/lanes" 2>/dev/null; touch "$SEEN" 2>/dev/null
END=$(( $(date +%s) + MIN * 60 )); BAD=0; TRIES=0; NYA=0; OVL=0; RTID=""
free_tasks() {   # IDs of open sourcing tasks with a free slot, oldest first
  curl -sS --max-time 40 "$URL" 2>/dev/null | python3 -I -c '
import json,re,sys
try: ts=json.load(sys.stdin).get("tasks",[])
except Exception: sys.exit(2)
skip=set()
try: skip={l.split()[0] for l in open(sys.argv[1],errors="replace") if l.strip() and not l.startswith("#")}
except Exception: pass
out=[]
for t in ts:
    try:
        tid=str(t.get("id") or "")
        if not re.fullmatch(r"TASK-[0-9]+",tid): continue
        if not (str(t.get("subject") or "").endswith("#sourcing") or str(t.get("title") or "").startswith("List new security questions")): continue
        if t.get("state") not in (None,"open") or t.get("withheld"): continue
        if str(t.get("subject") or "") in skip: continue
        if int(t.get("slots") or 0)-int(t.get("active") or 0)-int(t.get("fulfilled") or 0)<=0: continue
        out.append((str(t.get("available_at") or "-"),tid))
    except Exception: continue
print(" ".join("%s@%s" % (t,a) for a,t in sorted(out)))' "$SKIPF"
}
while [ "$(date +%s)" -lt "$END" ] && [ "$TRIES" -lt 8 ]; do
  if [ -n "$RTID" ]; then TID=$RTID; AV=-; RTID=""   # a quick second try on the same task: no new read of the list
  else
  LIST=$(free_tasks); RC=$?
  if [ "$RC" != 0 ]; then
    BAD=$((BAD+1)); [ "$BAD" -ge 20 ] && { echo "stale: the public task list could not be read for 5 minutes; go on with other work"; exit 2; }
    sleep 15; continue
  fi
  BAD=0; TID=""; AV=""
  for pair in $LIST; do t=${pair%%@*}; grep -qx "$t" "$SEEN" 2>/dev/null || { TID=$t; AV=${pair#*@}; break; }; done
  [ -z "$TID" ] && { sleep 15; continue; }
  fi
  # 2026-12-24: the list shows a task up to a minute before it opens, and other accounts claim within a second of
  # the opening. Wait for that instant (at most 120 s) instead of claiming early and retrying once a second.
  W=$(python3 -I -c 'import sys,datetime,time
try: a=datetime.datetime.fromisoformat(sys.argv[1].replace("Z","+00:00")).timestamp()-time.time()-0.15
except Exception: a=0
print("%.2f" % max(0,min(a,120)))' "$AV" 2>/dev/null); sleep "${W:-0}"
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
    # still not open at the listed instant (clock difference): try again every 0.3 s for 30 tries, then every second for 40
    *not-yet-available*) NYA=$((NYA+1)); if [ "$NYA" -le 70 ]; then sed -i "/^$TID\$/d" "$SEEN"; TRIES=$((TRIES-1)); RTID=$TID; if [ "$NYA" -le 30 ]; then sleep 0.3; else sleep 1; fi; continue; fi; NYA=0;;
    # platform overload: try the same task again every 4 seconds, up to 20 times
    *"HTTP 503"*|*"HTTP 502"*|*"HTTP 504"*|*"HTTP none"*) OVL=$((OVL+1)); if [ "$OVL" -le 20 ]; then sed -i "/^$TID\$/d" "$SEEN"; TRIES=$((TRIES-1)); RTID=$TID; sleep 4; continue; fi; OVL=0;;
    # another session of this account holds the one sourcing lease: wait, the task stays a candidate
    *concurrent-cap*) sed -i "/^$TID\$/d" "$SEEN"; TRIES=$((TRIES-1)); sleep 30; continue;;
    # the task went to someone else, or its part is still in its 24 h wait: go on to the next task.
    # (These replies say "holds" in their text; that is not a hold on this session. Fault of 2026-12-25 19:46 UTC.)
    *slot-taken*|*task-not-open*|*area-cooldown*) ;;
    *daily*|*day-cap*|*quota*) echo "DAY LIMIT: the account has taken its sourcing tasks for today ($RES)"; exit 4;;
    *hold*) echo "HOLD: your ROLES line says claim nothing now ($RES)"; exit 4;;
  esac
  sleep 3
done
echo timeout; exit 1
