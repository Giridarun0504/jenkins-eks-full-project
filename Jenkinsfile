pipeline {
  agent any

  environment {
    AWS_REGION = "eu-north-1"
    ECR_REPO = "447239691587.dkr.ecr.eu-north-1.amazonaws.com/jenkins-eks"
    IMAGE_TAG = "${BUILD_NUMBER}"
  }

  stages {

    stage('Checkout') {
      steps {
        git 'https://github.com/Giridarun0504/jenkins-eks-full-project.git'
      }
    }

    stage('Build Docker Image') {
      steps {
        sh 'docker build -t jenkins-eks:${IMAGE_TAG} .'
      }
    }

    stage('Login to ECR') {
      steps {
        sh '''
        aws ecr get-login-password --region $AWS_REGION |
        docker login --username AWS --password-stdin $ECR_REPO
        '''
      }
    }

    stage('Push Image') {
      steps {
        sh '''
        docker tag jenkins-eks:${IMAGE_TAG} $ECR_REPO:${IMAGE_TAG}
        docker push $ECR_REPO:${IMAGE_TAG}
        '''
      }
    }

    stage('Deploy to EKS') {
      steps {
        sh '''
        sed -i "s/IMAGE_TAG/${IMAGE_TAG}/g" k8s/deployment.yaml
        kubectl apply -f k8s/
        '''
      }
    }
  }
}
