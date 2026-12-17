#!/usr/bin/env bash
set -euo pipefail
"$JBOSS_HOME/bin/add-user.sh" -a -u "$WILDFLY_USERNAME" -p "$WILDFLY_PASSWORD" -s
exec "$JBOSS_HOME/bin/standalone.sh" -b 0.0.0.0
