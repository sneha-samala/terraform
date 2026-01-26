pipeline {
    agent any

    environment {
        TF_IN_AUTOMATION = "true"
    }

    stages {

        stage('Checkout from SCM') {
            steps {
                git branch: 'main',
                    url: 'https://github.com/sneha-samala/terraform.git'
            }
        }

        stage('Terraform Init') {
            steps {
                sh '''
                    terraform version
                    terraform init
                '''
            }
        }

        stage('Terraform Plan') {
            steps {
                sh '''
                    terraform plan
                '''
            }
        }

        stage('Approve Apply') {
            steps {
                script {
                    def userChoice = input(
                        message: 'Do you want to apply Terraform changes?',
                        ok: 'Apply'
                    )
                }
            }
        }

        stage('Terraform Apply') {
            steps {
                sh '''
                    terraform apply -auto-approve
                '''
            }
        }
    }

    post {
        success {
            echo 'Terraform pipeline executed successfully!'
        }
        failure {
            echo 'Terraform pipeline failed!'
        }
    }
}
