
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
                sh '''
                    docker build -t ${IMAGE_NAME}:${BUILD_NUMBER} .
                '''
            }
        }

        stage('Verify Docker Image') {
            steps {
                sh '''
                    docker images ${IMAGE_NAME}
                '''
            }
        }

        stage('Load Image into Minikube') {
            steps {
                sh '''
                    sudo -n /usr/local/sbin/jenkins-minikube-image-load ${IMAGE_NAME}:${BUILD_NUMBER}
                '''
            }
        }

        stage('Deploy to Kubernetes') {
            steps {
                sh '''
                    sed "s/IMAGE_TAG/${BUILD_NUMBER}/g" deployment.yaml | kubectl --kubeconfig=/var/lib/jenkins/.kube/config apply -f -

                    kubectl --kubeconfig=/var/lib/jenkins/.kube/config rollout status deployment/streamflix --timeout=180s
                '''
            }
        }

        stage('Verify Kubernetes Deployment') {
            steps {
                sh '''
                    kubectl --kubeconfig=/var/lib/jenkins/.kube/config get deployments
                    kubectl --kubeconfig=/var/lib/jenkins/.kube/config get pods
                '''
            }
        }
    }

    post {
        success {
            echo 'StreamFlix CI/CD Pipeline completed successfully!'
        }

        failure {
            echo 'StreamFlix CI/CD Pipeline failed. Check Console Output.'
        }
    }
}

