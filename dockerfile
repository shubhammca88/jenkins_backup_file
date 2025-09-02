FROM jenkins/jenkins:lts

USER root

# Copy Jenkins backup data
COPY jenkins_backup/ /var/jenkins_home/

# Set permissions
RUN chown -R jenkins:jenkins /var/jenkins_home

# Skip setup wizard
ENV JAVA_OPTS="-Djenkins.install.runSetupWizard=false"

USER jenkins
