
# Terraform Modular Project

This project is an example of Infrastructure as Code (IaC) implementation using [Terraform](https://www.terraform.io/) with a modular approach. The directory and file structure is designed for easy development, reusability, and maintainability.

## Directory Structure

```
main.tf
provider.tf
terraform.tfstate
terraform.tfstate.backup
variables.tf
modules/
  example-to-copy/
    main.tf
    outputs.tf
    variables.tf
  mongo/
    main.tf
    outputs.tf
    provider.tf
    variables.tf
  mongo-express/
    main.tf
    outputs.tf
    provider.tf
    variables.tf
  nginx-manager/
    main.tf
    outputs.tf
    provider.tf
    variables.tf
  postgres/
    main.tf
    outputs.tf
    provider.tf
    variables.tf
```

## Explanation

- **main.tf**: Main file to define resources and call modules.
- **provider.tf**: Terraform provider configuration (e.g., AWS, GCP, Azure, etc).
- **variables.tf**: Declaration of variables used in the configuration.
- **terraform.tfstate / terraform.tfstate.backup**: State files managed by Terraform (do not edit manually).
- **modules/**: Contains reusable modules for various services (e.g., mongo, postgres, nginx-manager, etc).
  - Each module has its own `main.tf`, `outputs.tf`, `variables.tf`, and sometimes `provider.tf` if specific provider configuration is needed.

## How to Use

1. **Initialize Terraform**
   ```sh
   terraform init
   ```
2. **Check the plan**
   ```sh
   terraform plan
   ```
3. **Apply the changes**
   ```sh
   terraform apply
   ```

## Adding a New Module

1. Duplicate the `modules/example-to-copy` folder and rename it as needed.
2. Edit the `main.tf`, `variables.tf`, and `outputs.tf` files inside the new module folder.
3. Call the new module in the main `main.tf` file.

## Best Practices
- Use variables and outputs for flexibility.
- Separate provider configuration if needed.
- Store state files in a remote backend for team collaboration.
- Always review changes before applying.

---

**Notes:**
- Do not commit `terraform.tfstate` files to a public repository.
- Document every change made to a module.

