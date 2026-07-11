pipeline {
  agent any
  environment {
    ECR = "818007713980.dkr.ecr.us-east-1.amazonaws.com/repository/my-app-repo"
  }
  stages {
    // REMOVED: Generic 'Checkout' stage because Jenkins does this automatically at the start!
    
    stage('Build') {
      steps { 
        sh 'docker build -t $ECR:$BUILD_NUMBER .' 
      }
    }
    
    stage('Test') {
      steps { 
        sh 'echo "Running tests..." && exit 0' 
      }
    }
    
    stage('Push to ECR') {
      steps {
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
        withCredentials([file(credentialsId: 'kubeconfig-file', variable: 'KUBECONFIG')]) {
          sh '''
            kubectl set image deployment/devops-app devops-app=$ECR:$BUILD_NUMBER --kubeconfig=$KUBECONFIG
          '''
        }
      }
    }
  }
}
