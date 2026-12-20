instance_count        = 3
instance_type         = "t2.micro"
key_name              = "Ansible"

sec_group_name        = "Ansible-Security-Group"
sec_group_description = "Security group for Ansible lab"

volume_size = 8

ip_list = [
  "YOUR_PUBLIC_IP/32"
]

port_list = [22, 80, 8080]
