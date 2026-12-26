#!/usr/bin/env bash
# Sends the hook the same input Claude Code would send, and checks its answer.
# Nothing is run or deleted. Usage: bash test-hook.sh [path to the hook]
hook=${1:-$(dirname "$0")/hooks/guard-production.sh}; bad=0

t() { # expected exit code (2 = blocked, 0 = allowed), command
  jq -n --arg c "$2" '{tool_name:"Bash",tool_input:{command:$c}}' | bash "$hook" 2>/dev/null
  r=$?
  if [ "$r" = "$1" ]; then s=ok; else s=WRONG; bad=1; fi
  printf '%-6s %s  %s\n' "$s" "$r" "$2"
}

t 2 'kubectl delete namespace production'
t 2 'kubectl delete ns production --wait=false'
t 2 'kubectl -n production delete pod checkout-1'
t 2 'cd k8s && KUBECONFIG=x kubectl DELETE ns Production'
t 2 'helm uninstall checkout -n production'
t 2 'terraform destroy -var env=production'
t 0 'kubectl get pods -n production'
t 0 'kubectl logs deploy/checkout -n production --previous'
t 0 'kubectl delete namespace staging'
t 0 'bash cleanup.sh'   # a known limit: a delete hidden in a script gets through
exit $bad
