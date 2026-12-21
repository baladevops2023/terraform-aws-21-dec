## Step 1 ##
In your current user directory, run the following to connect to aws via CLI


Administrator@DESKTOP-BQCGHN4 MINGW64 /c/Projects/TERRAFORM (main)

Step 1.A :
Create a IAM devops user in aws console, with providing admin access,
crate aws access key secret key for the devops user
------------------------------------------------------------------------
$ aws configure
AWS Access Key ID [****************L6A7]: 
AWS Secret Access Key [****************krjA]: 
Default region name [us-east-1]: 
Default output format [None]: 

-------------------------------------------------------------------------
Step 1.B :
Create a keypair...

********************************
Administrator@DESKTOP-BQCGHN4 MINGW64 /c/Projects/TERRAFORM (main)
$ aws ec2 create-key-pair \
  --key-name Ansible \
  --region us-east-1 \
  --query KeyMaterial \
  --output text > Ansible.pem

Administrator@DESKTOP-BQCGHN4 MINGW64 /c/Projects/TERRAFORM (main)
$ chmod 400 Ansible.pem

Administrator@DESKTOP-BQCGHN4 MINGW64 /c/Projects/TERRAFORM (main)
$ aws ec2 describe-key-pairs \
  --key-names Ansible \
  --region us-east-1
{                                                                                                                                   
    "KeyPairs": [
        {
            "KeyPairId": "key-003d9b95a758ccd49",
            "KeyType": "rsa",
            "Tags": [],
            "CreateTime": "2026-12-20T23:50:34.891000+00:00",
            "KeyName": "Ansible",
            "KeyFingerprint": "2d:d2:fe:61:92:0b:ce:fb:d9:90:c0:c6:24:0e:7e:ff:d5:07:9b:a2"
        }
    ]
}


---------------------------------------------------------------------------
## Step 2 ##
Clone the aws terraform templates from GitHub

git clone https://github.com/baladevops2023/terraform-aws-21-dec.git

-------------------------------------------------------------------------------
## Step 3 ##
once cloned, you will able to see the terraform templates

https://github.com/baladevops2023/terraform-aws-21-dec.git

Administrator@DESKTOP-BQCGHN4 MINGW64 /c/Projects/TERRAFORM (main)
$ ls -lrt
total 38
-rw-r--r-- 1 Administrator 197121   790 Dec 21 04:57 README.md
-rw-r--r-- 1 Administrator 197121   188 Dec 21 04:58 provider.tf
-rw-r--r-- 1 Administrator 197121  1043 Dec 21 05:16 main.tf
-rw-r--r-- 1 Administrator 197121   656 Dec 21 05:17 variables.tf
-rw-r--r-- 1 Administrator 197121   275 Dec 21 05:17 terraform.tfvars
-r--r--r-- 1 Administrator 197121  1706 Dec 21 05:20 Ansible.pem
-rw-r--r-- 1 Administrator 197121  2845 Dec 21 05:22 terraform.tfstate.backup
-rw-r--r-- 1 Administrator 197121 12663 Dec 21 05:22 terraform.tfstate
----------------------------------------------------------------------------
Step 4: Run the following terraform command one by one.

Administrator@DESKTOP-BQCGHN4 MINGW64 /c/Projects/TERRAFORM (main)
$ 
terraform init

terraform plan

terraform apply


Output as shown below...
-----------------------------------------------------------------------------------

Administrator@DESKTOP-BQCGHN4 MINGW64 /c/Projects/TERRAFORM (main)
$ terraform plan
aws_security_group.instance: Refreshing state... [id=sg-0246730b9ddacf327]

Terraform used the selected providers to generate the following execution plan. Resource actions are indicated with the following
symbols:
  + create

Terraform will perform the following actions:

  # aws_instance.instance1[0] will be created
  + resource "aws_instance" "instance1" {
      + ami                          = "ami-0885b1f6bd170450c"
      + arn                          = (known after apply)
      + associate_public_ip_address  = (known after apply)
      + availability_zone            = (known after apply)
      + cpu_core_count               = (known after apply)
      + cpu_threads_per_core         = (known after apply)
      + get_password_data            = false
      + host_id                      = (known after apply)
      + id                           = (known after apply)
      + instance_state               = (known after apply)
      + instance_type                = "t2.micro"
      + ipv6_address_count           = (known after apply)
      + ipv6_addresses               = (known after apply)
      + key_name                     = "Ansible"
      + outpost_arn                  = (known after apply)
      + password_data                = (known after apply)
      + placement_group              = (known after apply)
      + primary_network_interface_id = (known after apply)
      + private_dns                  = (known after apply)
      + private_ip                   = (known after apply)
      + public_dns                   = (known after apply)
      + public_ip                    = (known after apply)
      + secondary_private_ips        = (known after apply)
      + security_groups              = [
          + "Ansible-Security-Group",
        ]
      + source_dest_check            = true
      + subnet_id                    = (known after apply)
      + tenancy                      = (known after apply)
      + volume_tags                  = (known after apply)
      + vpc_security_group_ids       = [
          + "sg-0246730b9ddacf327",
        ]

      + ebs_block_device (known after apply)

      + enclave_options (known after apply)

      + ephemeral_block_device (known after apply)

      + metadata_options (known after apply)

      + network_interface (known after apply)

      + root_block_device {
          + delete_on_termination = true
          + device_name           = (known after apply)
          + encrypted             = (known after apply)
          + iops                  = (known after apply)
          + kms_key_id            = (known after apply)
          + throughput            = (known after apply)
          + volume_id             = (known after apply)
          + volume_size           = 8
          + volume_type           = (known after apply)
        }
    }

  # aws_instance.instance1[1] will be created
  + resource "aws_instance" "instance1" {
      + ami                          = "ami-0885b1f6bd170450c"
      + arn                          = (known after apply)
      + associate_public_ip_address  = (known after apply)
      + availability_zone            = (known after apply)
      + cpu_core_count               = (known after apply)
      + cpu_threads_per_core         = (known after apply)
      + get_password_data            = false
      + host_id                      = (known after apply)
      + id                           = (known after apply)
      + instance_state               = (known after apply)
      + instance_type                = "t2.micro"
      + ipv6_address_count           = (known after apply)
      + ipv6_addresses               = (known after apply)
      + key_name                     = "Ansible"
      + outpost_arn                  = (known after apply)
      + password_data                = (known after apply)
      + placement_group              = (known after apply)
      + primary_network_interface_id = (known after apply)
      + private_dns                  = (known after apply)
      + private_ip                   = (known after apply)
      + public_dns                   = (known after apply)
      + public_ip                    = (known after apply)
      + secondary_private_ips        = (known after apply)
      + security_groups              = [
          + "Ansible-Security-Group",
        ]
      + source_dest_check            = true
      + subnet_id                    = (known after apply)
      + tenancy                      = (known after apply)
      + volume_tags                  = (known after apply)
      + vpc_security_group_ids       = [
          + "sg-0246730b9ddacf327",
        ]

      + ebs_block_device (known after apply)

      + enclave_options (known after apply)

      + ephemeral_block_device (known after apply)

      + metadata_options (known after apply)

      + network_interface (known after apply)

      + root_block_device {
          + delete_on_termination = true
          + device_name           = (known after apply)
          + encrypted             = (known after apply)
          + iops                  = (known after apply)
          + kms_key_id            = (known after apply)
          + throughput            = (known after apply)
          + volume_id             = (known after apply)
          + volume_size           = 8
          + volume_type           = (known after apply)
        }
    }

  # aws_instance.instance1[2] will be created
  + resource "aws_instance" "instance1" {
      + ami                          = "ami-0885b1f6bd170450c"
      + arn                          = (known after apply)
      + associate_public_ip_address  = (known after apply)
      + availability_zone            = (known after apply)
      + cpu_core_count               = (known after apply)
      + cpu_threads_per_core         = (known after apply)
      + get_password_data            = false
      + host_id                      = (known after apply)
      + id                           = (known after apply)
      + instance_state               = (known after apply)
      + instance_type                = "t2.micro"
      + ipv6_address_count           = (known after apply)
      + ipv6_addresses               = (known after apply)
      + key_name                     = "Ansible"
      + outpost_arn                  = (known after apply)
      + password_data                = (known after apply)
      + placement_group              = (known after apply)
      + primary_network_interface_id = (known after apply)
      + private_dns                  = (known after apply)
      + private_ip                   = (known after apply)
      + public_dns                   = (known after apply)
      + public_ip                    = (known after apply)
      + secondary_private_ips        = (known after apply)
      + security_groups              = [
          + "Ansible-Security-Group",
        ]
      + source_dest_check            = true
      + subnet_id                    = (known after apply)
      + tenancy                      = (known after apply)
      + volume_tags                  = (known after apply)
      + vpc_security_group_ids       = [
          + "sg-0246730b9ddacf327",
        ]

      + ebs_block_device (known after apply)

      + enclave_options (known after apply)

      + ephemeral_block_device (known after apply)

      + metadata_options (known after apply)

      + network_interface (known after apply)

      + root_block_device {
          + delete_on_termination = true
          + device_name           = (known after apply)
          + encrypted             = (known after apply)
          + iops                  = (known after apply)
          + kms_key_id            = (known after apply)
          + throughput            = (known after apply)
          + volume_id             = (known after apply)
          + volume_size           = 8
          + volume_type           = (known after apply)
        }
    }

Plan: 3 to add, 0 to change, 0 to destroy.

────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────

Note: You didn't use the -out option to save this plan, so Terraform can't guarantee to take exactly these actions if you run
"terraform apply" now.

Administrator@DESKTOP-BQCGHN4 MINGW64 /c/Projects/TERRAFORM (main)
Administrator@DESKTOP-BQCGHN4 MINGW64 /c/Projects/TERRAFORM (main)
$ terraform apply
aws_security_group.instance: Refreshing state... [id=sg-0246730b9ddacf327]

Terraform used the selected providers to generate the following execution plan. Resource actions are indicated with the following
symbols:
  + create

Terraform will perform the following actions:

  # aws_instance.instance1[0] will be created
  + resource "aws_instance" "instance1" {
      + ami                          = "ami-0885b1f6bd170450c"
      + arn                          = (known after apply)
      + associate_public_ip_address  = (known after apply)
      + availability_zone            = (known after apply)
      + cpu_core_count               = (known after apply)
      + cpu_threads_per_core         = (known after apply)
      + get_password_data            = false
      + host_id                      = (known after apply)
      + id                           = (known after apply)
      + instance_state               = (known after apply)
      + instance_type                = "t2.micro"
      + ipv6_address_count           = (known after apply)
      + ipv6_addresses               = (known after apply)
      + key_name                     = "Ansible"
      + outpost_arn                  = (known after apply)
      + password_data                = (known after apply)
      + placement_group              = (known after apply)
      + primary_network_interface_id = (known after apply)
      + private_dns                  = (known after apply)
      + private_ip                   = (known after apply)
      + public_dns                   = (known after apply)
      + public_ip                    = (known after apply)
      + secondary_private_ips        = (known after apply)
      + security_groups              = [
          + "Ansible-Security-Group",
        ]
      + source_dest_check            = true
      + subnet_id                    = (known after apply)
      + tenancy                      = (known after apply)
      + volume_tags                  = (known after apply)
      + vpc_security_group_ids       = [
          + "sg-0246730b9ddacf327",
        ]

      + ebs_block_device (known after apply)

      + enclave_options (known after apply)

      + ephemeral_block_device (known after apply)

      + metadata_options (known after apply)

      + network_interface (known after apply)

      + root_block_device {
          + delete_on_termination = true
          + device_name           = (known after apply)
          + encrypted             = (known after apply)
          + iops                  = (known after apply)
          + kms_key_id            = (known after apply)
          + throughput            = (known after apply)
          + volume_id             = (known after apply)
          + volume_size           = 8
          + volume_type           = (known after apply)
        }
    }

  # aws_instance.instance1[1] will be created
  + resource "aws_instance" "instance1" {
      + ami                          = "ami-0885b1f6bd170450c"
      + arn                          = (known after apply)
      + associate_public_ip_address  = (known after apply)
      + availability_zone            = (known after apply)
      + cpu_core_count               = (known after apply)
      + cpu_threads_per_core         = (known after apply)
      + get_password_data            = false
      + host_id                      = (known after apply)
      + id                           = (known after apply)
      + instance_state               = (known after apply)
      + instance_type                = "t2.micro"
      + ipv6_address_count           = (known after apply)
      + ipv6_addresses               = (known after apply)
      + key_name                     = "Ansible"
      + outpost_arn                  = (known after apply)
      + password_data                = (known after apply)
      + placement_group              = (known after apply)
      + primary_network_interface_id = (known after apply)
      + private_dns                  = (known after apply)
      + private_ip                   = (known after apply)
      + public_dns                   = (known after apply)
      + public_ip                    = (known after apply)
      + secondary_private_ips        = (known after apply)
      + security_groups              = [
          + "Ansible-Security-Group",
        ]
      + source_dest_check            = true
      + subnet_id                    = (known after apply)
      + tenancy                      = (known after apply)
      + volume_tags                  = (known after apply)
      + vpc_security_group_ids       = [
          + "sg-0246730b9ddacf327",
        ]

      + ebs_block_device (known after apply)

      + enclave_options (known after apply)

      + ephemeral_block_device (known after apply)

      + metadata_options (known after apply)

      + network_interface (known after apply)

      + root_block_device {
          + delete_on_termination = true
          + device_name           = (known after apply)
          + encrypted             = (known after apply)
          + iops                  = (known after apply)
          + kms_key_id            = (known after apply)
          + throughput            = (known after apply)
          + volume_id             = (known after apply)
          + volume_size           = 8
          + volume_type           = (known after apply)
        }
    }

  # aws_instance.instance1[2] will be created
  + resource "aws_instance" "instance1" {
      + ami                          = "ami-0885b1f6bd170450c"
      + arn                          = (known after apply)
      + associate_public_ip_address  = (known after apply)
      + availability_zone            = (known after apply)
      + cpu_core_count               = (known after apply)
      + cpu_threads_per_core         = (known after apply)
      + get_password_data            = false
      + host_id                      = (known after apply)
      + id                           = (known after apply)
      + instance_state               = (known after apply)
      + instance_type                = "t2.micro"
      + ipv6_address_count           = (known after apply)
      + ipv6_addresses               = (known after apply)
      + key_name                     = "Ansible"
      + outpost_arn                  = (known after apply)
      + password_data                = (known after apply)
      + placement_group              = (known after apply)
      + primary_network_interface_id = (known after apply)
      + private_dns                  = (known after apply)
      + private_ip                   = (known after apply)
      + public_dns                   = (known after apply)
      + public_ip                    = (known after apply)
      + secondary_private_ips        = (known after apply)
      + security_groups              = [
          + "Ansible-Security-Group",
        ]
      + source_dest_check            = true
      + subnet_id                    = (known after apply)
      + tenancy                      = (known after apply)
      + volume_tags                  = (known after apply)
      + vpc_security_group_ids       = [
          + "sg-0246730b9ddacf327",
        ]

      + ebs_block_device (known after apply)

      + enclave_options (known after apply)

      + ephemeral_block_device (known after apply)

      + metadata_options (known after apply)

      + network_interface (known after apply)

      + root_block_device {
          + delete_on_termination = true
          + device_name           = (known after apply)
          + encrypted             = (known after apply)
          + iops                  = (known after apply)
          + kms_key_id            = (known after apply)
          + throughput            = (known after apply)
          + volume_id             = (known after apply)
          + volume_size           = 8
          + volume_type           = (known after apply)
        }
    }

Plan: 3 to add, 0 to change, 0 to destroy.

Do you want to perform these actions?
  Terraform will perform the actions described above.
  Only 'yes' will be accepted to approve.

  Enter a value: yes

aws_instance.instance1[0]: Creating...
aws_instance.instance1[2]: Creating...
aws_instance.instance1[1]: Creating...
aws_instance.instance1[2]: Still creating... [00m10s elapsed]
aws_instance.instance1[0]: Still creating... [00m10s elapsed]
aws_instance.instance1[1]: Still creating... [00m10s elapsed]
aws_instance.instance1[0]: Still creating... [00m20s elapsed]
aws_instance.instance1[2]: Still creating... [00m20s elapsed]
aws_instance.instance1[1]: Still creating... [00m20s elapsed]
aws_instance.instance1[1]: Creation complete after 24s [id=i-03a87761c61b66a93]
aws_instance.instance1[2]: Creation complete after 24s [id=i-029a92e9e74380187]
aws_instance.instance1[0]: Creation complete after 24s [id=i-022236a9d12e1f23e]

Apply complete! Resources: 3 added, 0 changed, 0 destroyed.

Administrator@DESKTOP-BQCGHN4 MINGW64 /c/Projects/TERRAFORM (main)
