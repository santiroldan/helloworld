#!/bin/bash
# Espera a que Jenkins esté listo, obtiene el secreto del nodo y conecta el agente.
set -euo pipefail
JNLP_URL="${JENKINS_URL}/computer/${JENKINS_AGENT_NAME}/jenkins-agent.jnlp"
until curl -fsS -u "${JENKINS_ADMIN_USER}:${JENKINS_ADMIN_PASSWORD}" "$JNLP_URL" -o /tmp/agent.jnlp 2>/dev/null; do
  echo "Esperando a Jenkins (${JNLP_URL})..."
  sleep 5
done
JENKINS_SECRET=$(grep -o '<argument>[a-f0-9]\{64\}</argument>' /tmp/agent.jnlp | head -1 | sed 's/<[^>]*>//g')
export JENKINS_SECRET
rm -f /tmp/agent.jnlp
exec /usr/local/bin/jenkins-agent
