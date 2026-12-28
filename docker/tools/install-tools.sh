#!/bin/bash
# Herramientas comunes para el nodo principal y los agentes:
# Python (pytest, flask, coverage, flake8, bandit), JMeter y WireMock.
set -euo pipefail
JMETER_VERSION=5.6.3
WIREMOCK_VERSION=3.9.1

apt-get update
apt-get install -y --no-install-recommends python3 python3-venv python3-pip curl procps
rm -rf /var/lib/apt/lists/*

python3 -m venv /opt/venv
/opt/venv/bin/pip install --no-cache-dir pytest flask coverage flake8 bandit

curl -fsSL "https://archive.apache.org/dist/jmeter/binaries/apache-jmeter-${JMETER_VERSION}.tgz" | tar xz -C /opt
mv "/opt/apache-jmeter-${JMETER_VERSION}" /opt/jmeter

mkdir -p /opt/wiremock
curl -fsSL -o /opt/wiremock/wiremock-standalone.jar \
  "https://repo1.maven.org/maven2/org/wiremock/wiremock-standalone/${WIREMOCK_VERSION}/wiremock-standalone-${WIREMOCK_VERSION}.jar"
