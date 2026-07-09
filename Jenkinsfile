pipeline {
    agent any

    environment {
        ENV = "${env.BRANCH_NAME}"
        TF_WORKDIR = "environments/${env.BRANCH_NAME}"
    }

    stages {

        stage('Checkout') {
            steps {
                git branch: "${env.BRANCH_NAME}",
                    url: "https://github.com/pingvinoth25-git/S3-pipeline.git"
            }
        }

        stage('Debug') {
            steps {
                sh 'echo "Branch Name: $BRANCH_NAME"'
                sh 'echo "Environment: $ENV"'
                sh 'echo "Terraform Working Directory: $TF_WORKDIR"'
                sh 'pwd'
                sh 'ls -R'
            }
        }

        stage('Terraform Init') {
            steps {
                dir("${env.TF_WORKDIR}") {
                    sh 'terraform init'
                }
            }
        }

        stage('Terraform Plan') {
            steps {
                dir("${env.TF_WORKDIR}") {
                    sh 'terraform plan -out=tfplan'
                    sh 'terraform show -no-color tfplan > tfplan.txt'
                    sh 'cat tfplan.txt'
                }
            }
        }

        stage('Terraform Apply') {
            steps {
                dir("${env.TF_WORKDIR}") {
                    sh 'terraform apply -auto-approve tfplan'
                }
            }
        }
    }

    post {
        success {
            echo "Terraform deployment completed successfully."
        }

        failure {
            echo "Terraform deployment failed. Check the console output for details."
        }

        always {
            cleanWs()
        }
    }
}