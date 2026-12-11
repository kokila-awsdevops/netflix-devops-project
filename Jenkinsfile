
pipeline {
    agent any

    stages {
        stage('Checkout') {
            steps {
                git branch: 'main',
                    url: 'https://github.com/kokila-awsdevops/netflix-devops-project.git'
            }
        }

        stage('Build Docker Image') {
            steps {
                sh 'docker build -t streamflix:${BUILD_NUMBER} .'
            }
        }

        stage('Verify Docker Image') {
            steps {
                sh 'docker images streamflix'
            }
        }
    }
}
