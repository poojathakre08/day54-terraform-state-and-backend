# DevOps Winter Arc — Day 54: Terraform State & Backend

A hands-on lab on **Terraform State and Backends**. Building on Day 51's lifecycle workflow, this lab covers how Terraform tracks real resources in state, how to inspect state safely with read-only commands, how local and remote backends differ, how workspaces and `.tfvars` files isolate environments, and how to apply state safety rules using `hashicorp/local` resources with zero cloud charges.

---

## Learning Objectives

- Explain how **Terraform state** maps declarative configuration to real infrastructure.
- Inspect state safely using read-only CLI commands (`terraform state list`, `terraform state show`, `terraform output`, `terraform show`).
- Compare **local** and **remote** backends across storage, locking, team collaboration, and security.
- Isolate environments (`dev` and `test`) using **Terraform workspaces** and **`.tfvars`** files without duplicating core configuration.
- Follow state safety and Git hygiene rules using local resources only.

---

## Core Concepts

| Concept | Description |
| :--- | :--- |
| **State (`terraform.tfstate`)** | JSON snapshot recording managed resource IDs, attributes, dependencies, and metadata; Terraform uses it to plan diffs and avoid recreating resources unnecessarily. |
| **Backend** | Defines where Terraform stores state and (when supported) how it handles concurrent state locking (`local`, `s3`, `azurerm`, `gcs`, `remote`/HCP Terraform). |
| **State Locking** | Mechanism that prevents two Terraform runs from mutating the same state simultaneously and corrupting or overwriting changes. |
| **Workspace** | Named state instance within a single Terraform configuration (e.g., `dev`, `test`), exposed in HCL via `terraform.workspace`. |
| **`.tfvars` File** | Key-value variable file (such as `dev.tfvars` or `test.tfvars`) passed via `-var-file` to supply environment-specific values cleanly. |

---

## Project Structure

```text
day54-terraform-state-backend/
├── main.tf                 # Terraform block, local provider, workspace-aware local_file resource
├── variables.tf            # Input variable declarations (e.g., env_message)
├── outputs.tf              # Output values for generated file path and content
├── dev.tfvars              # Development environment variable values
├── test.tfvars             # Test environment variable values
├── .terraform.lock.hcl     # Locked provider versions & checksums (commit to Git)
├── .gitignore              # Excludes .terraform/, state files, generated files, and secret *.tfvars
└── README.md               # Lab documentation