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
curl --silent --location "https://github.com/weaveworks/eksctl/releases/latest/download/eksctl_Linux_amd64.tar.gz" -o eksctl_Linux_amd64.tar.gztar xz -C /tmp -f eksctl_Linux_amd64.tar.gz
tar -xzf eksctl_Linux_amd64.tar.gz -C /tmp
sudo mv /tmp/eksctl /usr/local/bin
eksctl create cluster --name eks-cluster --region us-east-1 --nodegroup-name workers --node-type t3.small --nodes 1

# On distroy machine run this
# eksctl delete cluster --name eks-cluster --region us-east-1 && sudo poweroff
 