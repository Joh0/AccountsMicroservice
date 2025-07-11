#Start with base image containing Java Runtime called openjdk found in dockerhub
#When clicking Tags tab, you have several tags, here we are using tag called 21-jdk-slim. But to be upgraded as time goes.
FROM openjdk:21-jdk-slim

#Information of who is maintaining the image
LABEL "org.opencontainers.image.authors"="Joh"

#Since the dockerfile is inside accounts project, instruct it to take the accounts jar from target folder, and then copy it to docker image
COPY target/accounts-0.0.1-SNAPSHOT.jar accounts-0.0.1-SNAPSHOT.jar

#Commands to execute to generate container from docker image
ENTRYPOINT ["java", "-jar", "accounts-0.0.1-SNAPSHOT.jar"]