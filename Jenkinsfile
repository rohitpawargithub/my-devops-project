pipeline {
  agent any
  environment {
    // Updated with your actual ECR Registry path
    ECR = "818007713980.dkr.ecr.us-east-1.amazonaws.com/repository/my-app-repo"
  }
  stages {
    stage('Checkout') {
      steps { 
        // Replace this URL with your actual personal Git repository URL if different
        git url: 'https://github.com/your-repo/app1.git', branch: 'main' 
      }
    }
    stage('Build') {
      steps { 
        // Tags the image with the unique Jenkins build number (e.g., :1, :2)
        sh 'docker build -t $ECR:$BUILD_NUMBER .' 
      }
    }
    stage('Test') {
      steps { sh 'echo "Running tests..." && exit 0' }
    }
    stage('Push to ECR') {
      steps {
        // Uses the 'aws-creds' credential you added to Jenkins earlier
        withCredentials([[$class: 'AmazonWebServicesCredentialsBinding', credentialsId: 'aws-creds']]) {
          sh '''
            aws ecr get-login-password --region us-east-1 | docker login --username AWS --password-stdin 818007713980.dkr.ecr.us-east-1.amazonaws.com
            docker push $ECR:$BUILD_NUMBER
          '''
        }
      }
    }
    stage('Deploy to Kubernetes') {
      steps {
        // Uses the 'kubeconfig-file' secret file you uploaded to Jenkins earlier
        withCredentials([file(credentialsId: 'kubeconfig-file', variable: 'KUBECONFIG')]) {
          sh '''
            kubectl set image deployment/devops-app devops-app=$ECR:$BUILD_NUMBER --kubeconfig=$KUBECONFIG
          '''
        }
      }
    }
  }
}
