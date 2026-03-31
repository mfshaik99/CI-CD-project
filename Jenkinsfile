pipeline {
    agent any

    tools {
        maven 'Maven 3.6.3'
        jdk 'OpenJDK 8'
    }

    stages {
        stage('Checkout') {
            steps {
                git branch: 'main', url: 'https://github.com/mfshaik99/student-webapp.git'
            }
        }

        stage('Build') {
            steps {
                sh 'mvn clean package'
            }
        }

        stage('Verify Build') {
            steps {
                sh 'ls -l target/student-webapp.war'
            }
        }

        stage('Docker Build & Deploy') {
            steps {
                sh 'docker build -t student-webapp:latest .'
                sh 'docker stop student-app || true'
                sh 'docker rm student-app || true'
                sh 'docker run -d --name student-app -p 8081:8080 student-webapp:latest'
            }
        }
    }

    post {
        success {
            echo 'CI/CD Pipeline executed successfully!'
        }
        failure {
            echo 'CI/CD Pipeline failed.'
        }
    }
}
