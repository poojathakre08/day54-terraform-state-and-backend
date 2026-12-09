# DevOps Winter Arc — Day 54: Terraform State & Backend

## Objective
Understand how Terraform tracks infrastructure using state, inspect state safely with read-only commands, compare local and remote backends, and follow state safety rules using local resources only (no AWS resources or cloud charges required).

---

## 1. How Terraform State Fits Into Your Workflow

Think of your `.tf` files as a **shopping list**, your **real infrastructure** as the groceries in your kitchen, and **Terraform state (`terraform.tfstate`)** as the **receipt** showing what was actually created and where it lives.

```mermaid
flowchart LR
    A["Configuration (.tf files)"] --> B["terraform init & plan"]
    B --> C["terraform apply"]
    C --> D["Real Infrastructure"]
    E[("Terraform State\n(terraform.tfstate)")] <-->|Reads & compares| B
    C -->|Updates metadata\n& resource IDs| E


## 2. Best Practices

* **Never hand-edit `terraform.tfstate`:** Always use Terraform CLI commands (`terraform state mv`, `terraform state rm`, `terraform import`) or declarative refactoring blocks (`moved`, `removed`) instead of editing JSON manually.
* **Back up state before risky changes:** Create a copy or rely on remote versioning before running state-mutating commands or migrating backends.
* **Keep secrets and state out of Git:** Add `.terraform/`, `*.tfstate`, `*.tfstate.*`, `*.tfvars`, and `*.tfplan` to `.gitignore`, and never hardcode credentials in `.tf` files.
* **Isolate environments and projects:** Use separate state files, keys, or workspaces/directories so dev, staging, and production changes stay isolated.
* **Enable locking, encryption, and least privilege on remote state:** Enforce state locking against concurrent runs, encrypt state at rest and in transit, restrict access via IAM/RBAC, and enable versioning/backups.
* **Clean up lab resources:** Run `terraform destroy` after finishing local experiments so leftover test files do not clutter your workspace.