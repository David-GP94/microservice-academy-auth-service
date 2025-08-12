#!/usr/bin/env bash
# wait-for-it.sh from https://github.com/vishnubob/wait-for-it

set -e

hostport=("$1")
shift
cmd="$@"

until nc -z "${hostport%:*}" "${hostport#*:}"; do
  >&2 echo "Waiting for $hostport..."
  sleep 1
done

>&2 echo "$hostport is up - executing command"
exec $cmd
