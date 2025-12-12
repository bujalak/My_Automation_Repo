pipeline {
    agent any
    
    parameters {
        string(name: 'TAG', defaultValue: '@playlist', description: 'Enter Karate tag')
    }
    
    stages {
        stage('Checkout') {
            steps {
                git(
                    url: 'https://github.com/bujalak/My_Automation_Repo.git',
                    branch: 'master',
                    credentialsId: '9636d23a-5825-4734-8275-3f09b74a27e7'
                )
            }
        }

        stage('Run Karate by Tag') {
            steps {
                echo "Running Karate tests with tag: ${params.TAG}"
                sh """
                    mvn test -Dkarate.options="--tags ${params.TAG}"
                """
            }
        }

        stage('Publish Reports') {
            steps {
                publishHTML(target: [
                    allowMissing: false,
                    alwaysLinkToLastBuild: true,
                    keepAll: true,
                    reportDir: 'target/karate-reports',
                    reportFiles: 'karate-summary.html',
                    reportName: 'Karate Test Report'
                ])
            }
        }
    }
}
