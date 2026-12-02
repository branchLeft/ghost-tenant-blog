#!/bin/bash
# Stands in for `gh`. Logs every call; any call that is not one of the two
# reads the step is meant to make exits 99.
echo "$*" >> "$STUB_LOG"
[ "$1" = "api" ] || exit 99
case "$2" in
  repos/*/environments/production/deployment_protection_rules) src="$STUB_RULES" ;;
  repos/*/environments/production) src="$STUB_ENV" ;;
  *) exit 99 ;;
esac
case "$(cat "$src")" in
  UNREADABLE) echo "gh: HTTP 500" >&2; exit 1 ;;
  GARBAGE) echo "<html>not json</html>"; exit 0 ;;
  *) cat "$src" ;;
esac
