#!/bin/bash
# run_cases.sh FIRST LAST -- one Singular process per case (10 min, 4 GB each),
# so that a case that runs out of time or memory does not stop the others.
SING=${SINGULAR:-Singular}
for c in $(seq "$1" "$2"); do
  ( ulimit -v 4000000; timeout 600 "$SING" -q -c "int CASE=$c;" bench.sing < /dev/null > case_$c.log 2>&1 )
  rc=$?
  echo "case $c exit $rc" >> run_cases.log
done
echo ALLDONE >> run_cases.log
