# On-Premises Infrastructure Provisioning (Terraform + Ansible + Hyper-V)

Provisions and configures a virtual machine on a local Hyper-V host using Terraform,
then configures it with Ansible — demonstrating on-premises infrastructure automation
alongside cloud-based DevOps work.

## Architecture

- **Hypervisor:** Microsoft Hyper-V on Windows Server 2019
- **VM:** Ubuntu Server 22.04, provisioned via Terraform using the community `taliesins/hyperv` provider
- **Networking:** External virtual switch bridging the VM to the local network
- **Configuration:** Ansible installs and configures Nginx, creates a deploy user, and sets up firewall rules

## Tech Stack
Terraform · Ansible · Hyper-V · Windows Server 2019 · Ubuntu Server · Nginx · PowerShell

## Project Structure

terraform/
├── provider.tf          # Hyper-V provider configuration (WinRM connection)
├── main.tf               # VM, VHD, and network resource definitions
ansible/
├── inventory/hosts.ini   # On-prem VM target
├── roles/webserver/      # Nginx installation and configuration
├── playbook.yml           # Main entry point

## How to Run

### Prerequisites
- Windows Server/Windows 10-11 Pro with Hyper-V enabled
- WinRM configured for remote management
- Terraform (Windows amd64 build)
- Ansible (via WSL)
- SSH key-based authentication configured on the target VM

### Provision the VM
```bash
cd terraform
terraform init
terraform apply
```

### Complete OS Installation
VM boots from attached ISO — complete Ubuntu Server installation interactively via
Hyper-V console (`vmconnect.exe`), ensuring OpenSSH server is installed during setup.

### Configure with Ansible
```bash
cd ansible
ansible-playbook -i inventory/hosts.ini playbook.yml --ask-become-pass
```

## What I Learned

- Provisioning virtual machines on a local Hyper-V hypervisor using Terraform's community provider,
  including WinRM-based remote provider authentication
- Debugging real infrastructure quirks: provider path formatting bugs, boot order configuration via
  Hyper-V firmware, Windows Server feature/module loading inconsistencies
- Managing the full lifecycle from bare-metal hypervisor to configured, running web server —
  spanning Windows Server administration, Hyper-V virtualization, and Linux configuration management
- Understanding how on-premises infrastructure automation differs from cloud automation: no
  managed APIs, direct hypervisor interaction, and manual OS installation steps that cloud
  platforms typically abstract away
- Reinforced Ansible fundamentals (roles, handlers, templates) in a single-OS context after
  building multi-OS conditional logic in the AWS/Azure Ansible project