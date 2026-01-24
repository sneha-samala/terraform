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

        stage('Terraform Apply') {
            steps {
                script {
                    def userInput = input(
                        id: 'Proceed',
                        message: 'Approve Terraform Apply?',
                        parameters: [
                            choice(name: 'Confirm', choices: 'Yes\nNo', description: 'Apply Terraform Plan?')
                        ]
                    )

                    if (userInput == 'Yes') {
                        sh 'terraform apply -auto-approve'
                    } else {
                        echo "Terraform Apply Skipped"
                    }
                }
            }
        }
    }

    post {
        success {
            echo "Terraform pipeline executed successfully!"
        }
        failure {
            echo "Terraform pipeline failed!"
        }
    }
}
