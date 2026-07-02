#!/bin/bash
set -xe
sudo apt update -y
sudo apt install fontconfig openjdk-21-jre -y
java -version
sudo wget -O /etc/apt/keyrings/jenkins-keyring.asc \
  https://pkg.jenkins.io/debian-stable/jenkins.io-2026.key
echo "deb [signed-by=/etc/apt/keyrings/jenkins-keyring.asc]" \
  https://pkg.jenkins.io/debian-stable binary/ | sudo tee \
  /etc/apt/sources.list.d/jenkins.list > /dev/null
sudo apt update -y
sudo apt install jenkins -y
sudo systemctl enable jenkins
sudo systemctl start jenkins
sudo apt install git docker.io -y
sudo usermod -aG docker $USER
sudo apt update -y
sudo apt install awscli -y
aws --version
curl -O https://s3.us-west-2.amazonaws.com/amazon-eks/1.35.3/2026-04-08/bin/linux/amd64/kubectl
chmod +x kubectl
mkdir -p $HOME/bin && cp ./kubectl $HOME/bin/kubectl && export PATH=$HOME/bin:$PATH
kubectl version --client
mkdir -p /var/lib/jenkins/.kube
ln -sf /home/ubuntu/.kube/config /var/lib/jenkins/.kube/config
chown -h jenkins:jenkins /var/lib/jenkins/.kube/config
chmod 644 /home/ubuntu/.kube/config
curl --silent --location "https://github.com/weaveworks/eksctl/releases/latest/download/eksctl_Linux_amd64.tar.gz" -o eksctl_Linux_amd64.tar.gz && tar xzf eksctl_Linux_amd64.tar.gz && sudo mv eksctl /usr/local/bin
sudo fallocate -l 1G /swapfile
sudo chmod 600 /swapfile
sudo mkswap /swapfile
sudo swapon /swapfile
eksctl create cluster --name eks-cluster --region us-east-1 --nodegroup-name workers --node-type t3.small --nodes 1
#eksctl create cluster   --name eks-cluster1   --region us-east-1   --vpc-public-subnets subnet-0c57f58bcc2693460,subnet-0c8fd09f9cb68cba5   --nodegroup-name workers   --node-type t3.small   --nodes 1


su jenkins
aws eks update-kubeconfig   --region us-east-1   --name eks-cluster
# On distroy machine run this
# eksctl delete cluster --name eks-cluster --region us-east-1 && sudo poweroff
# eksctl delete cluster1 --name eks-cluster --region us-east-1 && sudo poweroff
 

 # Create the pearing conenction between EKS and RDS / Jenkins
#accept the connection
# once created then add the route table for both using pering connection 