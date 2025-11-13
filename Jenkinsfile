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
                bat 'terraform init'
            }
        }

        stage('Select Workspace') {
            steps {
                echo "Selecting workspace for ${params.ENVIRONMENT}"
                bat '''
                terraform workspace list
                terraform workspace select %ENVIRONMENT% || terraform workspace new %ENVIRONMENT%
                '''
            }
        }

        stage('Validate') {
            steps {
                bat 'terraform validate'
            }
        }

        stage('Plan') {
            steps {
                bat "set AWS_ACCESS_KEY_ID=%AWS_CREDS_USR% && set AWS_SECRET_ACCESS_KEY=%AWS_CREDS_PSW% && terraform plan -var-file=%ENVIRONMENT%.tfvars -out=tfplan"
            }
        }

        stage('Apply') {
            when {
                expression { params.ENVIRONMENT == 'staging' || params.ENVIRONMENT == 'production' }
            }
            steps {
                bat "set AWS_ACCESS_KEY_ID=%AWS_CREDS_USR% && set AWS_SECRET_ACCESS_KEY=%AWS_CREDS_PSW% && terraform apply -auto-approve tfplan"
            }
        }
    }

    post {
        always {
            echo 'Cleaning up...'
        }
    }
}