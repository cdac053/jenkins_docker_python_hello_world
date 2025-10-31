pipeline {
    agent any

    environment {
        GITHUB_REPO = 'https://github.com/cdac053/jenkins_docker_python_hello_world.git'
        IMAGE_NAME = 'cdac053/jenkins-docker-python-hello-world:latest'
    }

    stages {
        stage('Hello') {
            steps {
                echo 'Hello, Jenkins!'
            }
        }

        stage('Clone Repository') {
            steps {
                git branch: 'main', url: "${env.GITHUB_REPO}"
            }
        }

        stage('Docker Build') {
            when {
                expression { fileExists('Dockerfile') }
            }
            steps {
                script {
                    echo 'Dockerfile found. Building Docker image...'
                    sh "docker build -t ${env.IMAGE_NAME} ."
                    echo "Docker image ${env.IMAGE_NAME} built successfully."
                }
            }
        }
    }
}

