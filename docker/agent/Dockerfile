FROM jenkins/inbound-agent:latest-jdk17

USER root
COPY tools/install-tools.sh /tmp/install-tools.sh
RUN bash /tmp/install-tools.sh && rm /tmp/install-tools.sh
COPY agent/entrypoint.sh /usr/local/bin/agent-entrypoint.sh
RUN chmod +x /usr/local/bin/agent-entrypoint.sh
ENV PATH=/opt/venv/bin:/opt/jmeter/bin:$PATH \
    WIREMOCK_JAR=/opt/wiremock/wiremock-standalone.jar

USER jenkins
ENTRYPOINT ["/usr/local/bin/agent-entrypoint.sh"]
