pipeline {
    agent any

    environment {
        DOCKER_IMAGE = "myapp:latest"
    }

    stages {
        stage('Checkout') {
            steps {
                git branch: 'main', url: 'https://github.com/VaibhavGumalwad/casestudy-2.git'
            }
        }

        stage('Build Docker Image (script)') {
            steps {
                dir("${WORKSPACE}") {
                    sh 'bash scripts/build_and_push.sh'
                }
            }
        }

        stage('Terraform Apply') {
            steps {
                dir("${WORKSPACE}/terraform") {
                    sh 'terraform init'
                    sh 'terraform apply -auto-approve'
                }
            }
        }

        stage('Ansible Deploy') {
            steps {
                dir("${WORKSPACE}/ansible") {
                    sh 'ansible-playbook -i inventory playbook.yml'
                }
            }
        }

        stage('Verify App') {
            steps {
                sh 'curl -f http://localhost:3000 || exit 1'
            }
        }
    }

    post {
        always {
            echo "Pipeline finished."
        }
    }
}

