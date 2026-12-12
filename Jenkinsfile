pipeline {
    agent any

    environment {
        DOCKER_BIN      = 'C:\\Users\\ASUS\\AppData\\Local\\Programs\\DockerDesktop\\resources\\bin'
        PATH            = "${DOCKER_BIN};${env.PATH}"
        DOCKERHUB_CREDS = credentials('dockerhub-creds')
        BACKEND_IMAGE   = "${DOCKERHUB_CREDS_USR}/taskflow-backend"
        FRONTEND_IMAGE  = "${DOCKERHUB_CREDS_USR}/taskflow-frontend"
        IMAGE_TAG       = "1.0.${BUILD_NUMBER}"
    }

    stages {
        stage('1. Checkout Source Code') {
            steps {
                checkout scm
            }
        }

        stage('2. Install Backend Dependencies') {
            steps {
                dir('backend') {
                    powershell 'npm ci'
                }
            }
        }

        stage('3. Run Backend Tests') {
            steps {
                dir('backend') {
                    powershell 'npm test'
                }
            }
        }

        stage('4. Build Frontend') {
            steps {
                dir('frontend') {
                    powershell 'npm ci; npm run build'
                }
            }
        }

        stage('5. Build Docker Images') {
            steps {
                dir('backend') {
                    powershell "docker build -t ${env.BACKEND_IMAGE}:${env.IMAGE_TAG} ."
                }
                dir('frontend') {
                    powershell "docker build -t ${env.FRONTEND_IMAGE}:${env.IMAGE_TAG} ."
                }
            }
        }

        stage('6. Tag Docker Images') {
            steps {
                powershell "docker tag ${env.BACKEND_IMAGE}:${env.IMAGE_TAG} ${env.BACKEND_IMAGE}:latest"
                powershell "docker tag ${env.FRONTEND_IMAGE}:${env.IMAGE_TAG} ${env.FRONTEND_IMAGE}:latest"
            }
        }

        stage('7. Push Images to Docker Hub') {
            steps {
                powershell '[Console]::Out.Write($env:DOCKERHUB_CREDS_PSW) | docker login -u $env:DOCKERHUB_CREDS_USR --password-stdin'
                powershell "docker push ${env.BACKEND_IMAGE}:${env.IMAGE_TAG}"
                powershell "docker push ${env.BACKEND_IMAGE}:latest"
                powershell "docker push ${env.FRONTEND_IMAGE}:${env.IMAGE_TAG}"
                powershell "docker push ${env.FRONTEND_IMAGE}:latest"
            }
        }
    }

    post {
        always {
            powershell 'try { docker logout } catch {}'
        }
        success {
            echo "Pipeline succeeded! Pushed ${env.BACKEND_IMAGE}:${env.IMAGE_TAG} and ${env.FRONTEND_IMAGE}:${env.IMAGE_TAG}"
        }
        failure {
            echo "Pipeline failed! Check console logs above."
        }
    }
}