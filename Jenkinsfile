
pipeline {
    agent any

    environment {
        IMAGE_NAME = "streamflix"
    }

    stages {
        stage('Checkout') {
            steps {
                git branch: 'main',
                    url: 'https://github.com/kokila-awsdevops/netflix-devops-project.git'
            }
        }

        stage('Build Docker Image') {
            steps {
                sh 'docker build -t ${IMAGE_NAME}:${BUILD_NUMBER} .'
            }
        }

        stage('Verify Docker Image') {
            steps {
                sh 'docker images ${IMAGE_NAME}'
            }
        }

        stage('Load Image into Minikube') {
            steps {
                sh 'minikube image load ${IMAGE_NAME}:${BUILD_NUMBER}'
            }
        }

        stage('Deploy to Kubernetes') {
            steps {
                sh '''
                sed "s/IMAGE_TAG/${BUILD_NUMBER}/g" deployment.yaml | kubectl apply -f -
                kubectl rollout status deployment/streamflix
                '''
            }
        }
    }
}

