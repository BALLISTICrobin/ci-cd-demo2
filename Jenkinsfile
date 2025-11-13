pipeline {
  agent any
  environment {
    IMAGE_NAME = "ci-cd-demo-app"
    IMAGE_TAG  = "latest"
  }
  stages {
    stage('Checkout') {
      steps { checkout scm }
    }
    stage('Build') {
      steps {
        echo "Building ${IMAGE_NAME}:${IMAGE_TAG}"
        sh "docker build -t ${IMAGE_NAME}:${IMAGE_TAG} ."
      }
    }
    stage('Test') {
      steps {
        echo "Running lightweight tests (mock)"
        sh 'echo "No unit tests implemented — placeholder"'
      }
    }
    stage('Deploy') {
      steps {
        sh "docker compose down || true"
        sh "docker compose up -d --build"
      }
    }
    stage('Health Check') {
      steps {
        sh "./healthcheck.sh"
      }
    }
  }
  post {
    always {
      sh "docker compose ps || true"
    }
    success { echo "Pipeline succeeded" }
    failure { echo "Pipeline failed" }
  }
}
