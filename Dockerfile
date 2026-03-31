# Use the official Tomcat image with JRE 8
FROM tomcat:9.0-jdk8-openjdk-slim

# Remove the default webapps to start clean
RUN rm -rf /usr/local/tomcat/webapps/*

# Copy the WAR file from the target directory to the Tomcat webapps directory
COPY target/student-webapp.war /usr/local/tomcat/webapps/student-webapp.war

# Expose port 8080 (internal container port)
EXPOSE 8080

# Start Tomcat
CMD ["catalina.sh", "run"]
