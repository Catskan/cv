provider "candidate" {
  first_name       = "Aurélien"
  last_name        = "Busutil"
  location         = "Antibes, France"
  email            = "a.busutil@icloud.com"
  linkedin_profile = "https://linkedin.com/in/aurelienbusutil"
  github_profile   = "https://github.com/Catskan"
  languages        = "French, english (technical)"
}

### Professional experience
resource "professional_experience" "majelanx" {
  company_name = "majelanX"
  role         = "DevOps Engineer"
  start_date   = "2023-02"
  description  = <<EOF
        - Sole DevOps engineer: owns the whole infrastructure (architecture, security, costs, technical choices)
        - Hand-built AWS infrastructure refactored to brand-new IaC (Terraform, multi-account, Control Tower)
        - AWS administration (VPC, ECS, EKS, S3, Control Tower, IAM, Lambda, RDS, ...)
        - Repositories management on GitHub, Bitbucket (+ migration Bitbucket -> GitHub)
        - CI/CD on GitHub Actions & CircleCI (+ migration CircleCI -> GitHub Actions)
        - GitHub Actions self-hosted runners on EKS
        - EKS + Helm + GitOps with ArgoCD, Karpenter (ARM64 Spot), cluster upgrades
        - Observability: Grafana, Prometheus/Mimir, Loki, Tempo, Slack alerting, runbooks (moved off Datadog)
        - Security: IAM/IRSA as code (multi-account AWS + Azure), SonarQube IaC/secrets scans, PITR restores
        - FinOps: right-sizing, automatic shutdown of dev environments, cost anomaly detection agent
        - Production launches: AI audio generation API, data platform (Airbyte, Redpanda, Snowflake), Temporal
        - AI: LLM agents on Kubernetes (Jira ticket -> pull request), Azure OpenAI services
        - Jira management (Kanban board), internal documentation on Notion, README
        - Backup management (NAS, S3 Glacier, AWS Backup)
    EOF
  technologies = ["Terraform", "AWS", "GitHub Actions", "Kubernetes", "Helm", "ArgoCD", "Karpenter", "Grafana", "Python", "Just", "Azure", "Bash"]
}

resource "professional_experience" "martello" {
  company_name = "Martello"
  role         = "Cloud & DevOps Engineer"
  start_date   = "2020-01"
  end_date     = "2022-09"
  description  = <<EOF
        - Microsoft Azure global administrator (Key vault, Azure AD, Azure Backup Hybrid, Azure Container Instance, Storage Account, Logic App, …)
        - MDM management (Microsoft Intune)
        - Custom docker images management
        - Repositories management + CI/CD on Azure DevOps
        - Scripting Bash / Powershell
        - Rest API utilisation (Elastic, Azure, Sharepoint)
        - Azure Kubernetes Service (5 private clusters) + NGINX (Plus) Ingress Controller
        - From scratch Azure infrastructure creation via Terraform
        - Observability via Elastic Cloud (Fleet, Kibana, Heartbeat)
        - Virtual machines migration to Azure Kubernetes Service (AKS)
    EOF
  technologies = ["Azure", "Terraform", "Kubernetes", "Bash", "Powershell", "Elastic Cloud", "MDM", "Docker"]
}

resource "professional_experience" "ipag" {
  company_name = "IPAG Business School"
  role         = "Systems & Network Administrator"
  start_date   = "2017-01"
  end_date     = "2020-01"
  description  = <<EOF
        - Support L1, L2, L3 via Zendesk
        - On-premise infrastructure management (Windows Server) + clients devices (Windows 7/10)
        - On-premise Network management (Router, Firewall, NAS, SAN)
        - Microsoft Exchange administrator
        - Third party incident management (ISP, ...)
        - PABX (Orange) management
        - Fully automated deployment server implementation (Microsoft WDS + MDT, Intune) for client devices.
        - Implementation self-hosted observability solution (Nagios, Centreon)
    EOF
  technologies = ["Zendesk", "Windows", "Network", "On-premise", "Clone", "Sysprep", "Nagios", "Exchange"]
}

resource "professional_experience" "nice_faculty_of_medicine" {
  company_name = "Nice Faculty of Medicine"
  role         = "IT and Audiovisual Technician"
  start_date   = "2015"
  end_date     = "2017"
  description  = <<EOF
        - Web, file and streaming servers (Windows, macOS, Linux); maintenance of Windows and macOS workstations
        - Video conferencing (Cisco codecs, RENAvisio) and live video streaming (Wirecast, Wowza) for lectures, congresses and conferences
    EOF
  technologies = ["Windows", "macOS", "Linux", "Cisco", "Wirecast", "Wowza"]
}

### Courses
resource "course" "devops_foundation" {
  name            = "DevOps Foundation & AGILE / SCRUM Method"
  establishment   = "DevOps Institute"
  completion_year = 2022
}

resource "course" "two_year_technical_degree" {
  name            = "Services Informatiques aux Organisations"
  options         = "Solutions d'infrastructures, Systèmes et Réseaux"
  establishment   = "Université Nice Sophia-Antipolis"
  completion_year = 2021
}

resource "course" "windows_server_2k16" {
  name            = "Windows Server 2016"
  options         = "Installation, Management et Administration"
  establishment   = "M2i Formation"
  completion_year = 2018
}

resource "course" "bac_pro" {
  name            = "Baccalauréat Professionnel Systèmes Electroniques et Numériques (SEN)"
  options         = "Télécoms et Réseaux"
  establishment   = "Lycée Costebelle (Hyères-les-palmiers)"
  completion_year = 2011
}


### Skills
locals {
  technical_skills = {
    "devops" = {
      aws             = ["VPC", "ALB", "S3", "RDS", "DynamoDB", "Lambda", "EKS", "ECS", "VPN", "ControlTower", "IAM"]
      azure           = ["AKS", "Azure AD", "Logic App", "Container Instances", "Storage accounts", "Azure DB"]
      ci_cd           = ["Github Actions", "CircleCI", "Azure DevOps"]
      runtime         = ["Docker", "Kubernetes", "ECS", "Lambda", "Container Instances"]
      iac             = ["Terraform", "Ansible", "Helm", "vagrant"]
      observability   = ["Grafana", "Prometheus", "Mimir", "Loki", "Tempo", "Datadog", "Nagios", "Elastic Cloud"]
      scripting       = ["Python", "Bash", "Powershell", "Just"]
      code_management = ["Github", "Azure DevOps", "Bitbucket"]
    }
    "on-premise" = {
      servers    = ["Windows Server", "Linux", "OS X Server"]
      network    = ["Firewall", "routers", "VLAN"]
      deployment = ["FOG", "MDT", "SCCM"]
      mdm        = ["Intune", "Apple Configurator"]
    }
    "homelab" = {
      virtualization = ["Proxmox (LXC/VM)"]
      storage        = ["Synology NAS", "encrypted backups"]
      network        = ["Headscale (WireGuard)", "Caddy"]
      self_hosting   = ["Immich"]
      ai             = ["local LLMs (llama.cpp, AMD GPU)", "AI agents"]
    }
  }
}
