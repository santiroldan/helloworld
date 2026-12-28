FROM jenkins/jenkins:lts-jdk17

USER root
COPY tools/install-tools.sh /tmp/install-tools.sh
RUN bash /tmp/install-tools.sh && rm /tmp/install-tools.sh
ENV PATH=/opt/venv/bin:/opt/jmeter/bin:$PATH \
    WIREMOCK_JAR=/opt/wiremock/wiremock-standalone.jar

USER jenkins
COPY controller/plugins.txt /usr/share/jenkins/ref/plugins.txt
RUN jenkins-plugin-cli --plugin-file /usr/share/jenkins/ref/plugins.txt
COPY casc/jenkins.yaml /usr/share/jenkins/casc/jenkins.yaml
