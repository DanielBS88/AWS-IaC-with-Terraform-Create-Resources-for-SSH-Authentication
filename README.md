# AWS-IaC-with-Terraform-Create-Resources-for-SSH-Authentication

AWS IaC with Terraform: Create Resources for SSH Authentication

Lab Description
The objective of this lab is to establish secure SSH authentication mechanisms for your cloud compute instances using Terraform. This involves creating a custom SSH key-pair, managing its deployment across your infrastructure seamlessly, and verifying SSH access to an EC2 instance configured with the key.

Task Resources
* SSH key-pair - a set of cryptographic keys used for secure and encrypted communication via SSH protocol.
* AWS aws_key_pair resource - facilitates the management of SSH key-pair resources in AWS for secure access.
* AWS aws_instance resource - allows provisioning and managing EC2 instances in AWS.
* AWS aws_security_group resource - a firewall that allows and controls inbound and outbound traffic for your EC2 instances, ensuring secure access.
* Local files:
* variables.tf - defines the variables used across Terraform configurations.
* ssh.tf - manages SSH-related configurations, including the key-pair.
* ec2.tf - defines the EC2 instance and associated configurations.
* AWS Region us-east-1 - a distinct geographic area containing multiple Availability Zones for deploying resources.
* VPC cmtr-k5vl9gpq-vpc - a virtual private cloud used for isolating your resources securely within the AWS infrastructure.

Objectives
1. Create files variables.tf, ssh.tf, and ec2.tf.
2. Generate a custom SSH key-pair by following https://www.ssh.com/ssh/keygen/In the variables.tf file: - Define an empty variable ssh_key with a description: "Provides custom public SSH key."
3. In the ssh.tf file: - Use the ssh_key variable as the source for the public key. - Create an aws_key_pair resource named cmtr-k5vl9gpq-keypair that uses the ssh_key variable for the public key.
4. In the ec2.tf file: - Create an aws_instance resource named cmtr-k5vl9gpq-ec2. - Attach the cmtr-k5vl9gpq-keypair to your EC2 instance. - Associate the security group cmtr-k5vl9gpq-sg with the EC2 instance. - Add the following tags to all resources for better management and tracking:
   * Project=epam-tf-lab
   * ID=cmtr-k5vl9gpq
5. Ensure the public SSH key is not stored in the repository. Instead: - Export the public key to an environment variable using export TF_VAR_ssh_key="YOUR_PUBLIC_SSH_KEY_STRING" in your local development environment.
6. Validate Terraform configurations: - Run terraform init to initialize the backend. - Run terraform fmt to check code formatting. - Run terraform validate to ensure configurations are syntactically correct.
7. Review the resources to be created using terraform plan.
8. Deploy all configurations using terraform apply and ensure proper connectivity and key integration.
9. Connect to your cmtr-k5vl9gpq-ec2 using SSH with the key set in the environment variable.

Task Verification
* Use the AWS Cloud console to ensure the aws_key_pair resource has been created successfully and is available.
* Verify that no public SSH key is hardcoded in any files and that the environmental variable was correctly utilized.
* Check the Terraform outputs from terraform plan and terraform apply, ensuring no errors were encountered during execution.
* Confirm access to your cmtr-k5vl9gpq-ec2 via SSH using the exported key stored in the environment variable.
* Verify that tags are correctly applied to all specified resources to facilitate better organization and management.
