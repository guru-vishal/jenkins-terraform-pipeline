pipeline {
    agent any

    parameters {
        choice(name: 'ENVIRONMENT', choices: ['staging', 'production'], description: 'Choose deployment environment')
    }

    environment {
        AWS_CREDS = credentials('aws-credentials')
        TF_IN_AUTOMATION = 'true'
    }

    stages {

        stage('Checkout') {
            steps {
                echo 'Checking out code...'
                checkout scm
            }
        }

        stage('Init Terraform') {
            steps {
                echo "Initializing Terraform..."
                bat 'cd infra && terraform init'
            }
        }

        stage('Select Workspace') {
            steps {
                echo "Selecting workspace for ${params.ENVIRONMENT}"
                bat '''
                cd infra && terraform workspace list
                cd infra && terraform workspace select %ENVIRONMENT% || cd infra && terraform workspace new %ENVIRONMENT%
                '''
            }
        }

        stage('Validate') {
            steps {
                bat 'cd infra &&terraform validate'
            }
        }

        stage('Plan') {
            steps {
                bat "cd infra && set AWS_ACCESS_KEY_ID=%AWS_CREDS_USR% && set AWS_SECRET_ACCESS_KEY=%AWS_CREDS_PSW% && terraform plan -var-file=%ENVIRONMENT%.tfvars -out=tfplan"
            }
        }

        stage('Apply') {
            when {
                expression { params.ENVIRONMENT == 'staging' || params.ENVIRONMENT == 'production' }
            }
            steps {
                bat "cd infra && set AWS_ACCESS_KEY_ID=%AWS_CREDS_USR% && set AWS_SECRET_ACCESS_KEY=%AWS_CREDS_PSW% && terraform apply -auto-approve tfplan"
            }
        }
    }

    post {
        always {
            echo 'Cleaning up...'
        }
    }
}