pipeline {
    agent any
    
    environment {
        DOCKER_REGISTRY = 'gnaneswara24'
        PROJECT_NAME = 'revticket_microservices'
    }
    
    stages {
        stage('Checkout') {
            steps {
                checkout scm
            }
        }
        
        stage('Build Services') {
            steps {
                script {
                    def services = ['api-gateway', 'user-service', 'movie-service', 'theater-service', 
                                  'showtime-service', 'booking-service', 'payment-service', 
                                  'review-service', 'search-service', 'notification-service', 
                                  'settings-service', 'dashboard-service']
                    
                    services.each { service ->
                        dir("Microservices-Backend/${service}") {
                            bat 'mvn clean package -DskipTests'
                        }
                    }
                }
            }
        }
        
        stage('Build Docker Images') {
            steps {
                bat 'docker-compose build'
            }
        }
        
        stage('Push to Docker Hub') {
            steps {
                withCredentials([usernamePassword(credentialsId: 'docker-credentials', usernameVariable: 'DOCKER_USERNAME', passwordVariable: 'DOCKER_PASSWORD')]) {
                    bat '''
                        echo %DOCKER_PASSWORD% | docker login -u %DOCKER_USERNAME% --password-stdin
                        docker-compose push
                        docker logout
                    '''
                }
            }
        }
    }
    
    post {
        always {
            bat 'docker system prune -f || echo "Cleanup skipped"'
        }
    }
}