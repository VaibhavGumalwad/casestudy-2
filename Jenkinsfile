pipeline {
    agent any

    stages {
        stage('Checkout') {
            steps {
                git url: 'https://github.com/VaibhavGumalwad/casestudy-2.git', branch: 'main'
            }
        }

        stage('Build Docker Image (script)') {
            steps {
                sh 'bash scripts/build_and_push.sh'
            }
        }

        stage('Terraform Apply') {
            steps {
                sh '''
                cd infra
                terraform init
                terraform apply -auto-approve
                '''
            }
        }

        stage('Ansible Deploy') {
            steps {
                sh '''
                cd ansible
                ansible-playbook -i hosts.ini deploy.yml
                '''
            }
        }

        stage('Verify App') {
            steps {
                sh 'curl -I http://localhost:3000 || true'
            }
        }
    }

    post {
        always {
            echo "Pipeline finished."
        }
    }
}

