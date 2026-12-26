#!/bin/bash
# Runs before every command Claude wants to run.
# The rule: never delete anything in production.

command=$(jq -r .tool_input.command)

if echo "$command" | grep -qiE "delete|destroy|uninstall" &&
   echo "$command" | grep -qi "production"; then
  echo "Blocked: this would delete something in production." >&2
  exit 2   # 2 means: don't run it
fi
