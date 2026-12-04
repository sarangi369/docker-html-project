pipeline {
    agent any

    options {
        timestamps()
        disableConcurrentBuilds()
    }

    stages {
        stage('Checkout') {
            steps {
                checkout scm
            }
        }

        stage('Validate source') {
            steps {
                sh '''
                    test -f index.html
                    test -f assets/style.css
                    test -f assets/app.js
                    echo "Required website files are present."
                '''
            }
        }

        stage('Build Docker image') {
            steps {
                sh 'docker build -t cloudnova-html:${BUILD_NUMBER} .'
            }
        }

        stage('Run container') {
            steps {
                sh '''
                    docker rm -f cloudnova-html-lab || true
                    docker run -d --name cloudnova-html-lab -p 8085:80 cloudnova-html:${BUILD_NUMBER}
                '''
            }
        }

        stage('Smoke test') {
            steps {
                sh '''
                    sleep 3
                    curl --fail http://localhost:8085/
                '''
            }
        }
    }

    post {
        success {
            echo 'CloudNova HTML application deployed successfully on port 8085.'
        }
        failure {
            echo 'Pipeline failed. Check the stage logs and Docker availability.'
        }
        always {
            sh 'docker ps -a --filter name=cloudnova-html-lab || true'
        }
    }
}
