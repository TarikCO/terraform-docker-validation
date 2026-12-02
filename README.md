# Automated Infrastructure Validation

## Chosen Assignment Option

Option 4: Automated Infrastructure Validation

## Project Overview

This project uses Terraform and Docker to provision an Nginx web server
and an Alpine Linux test client. Both containers communicate through
a custom Docker bridge network using container names.

A custom HTML file is bind-mounted into Nginx. An automated shell
script validates HTTP connectivity and checks whether the web server
returns the expected content.

## Industry Application

Automated infrastructure validation is commonly used in CI/CD
pipelines to verify that applications are functioning correctly
after deployment. The test script returns a nonzero exit code if
the HTTP request fails or unexpected content is returned, allowing
deployment problems to be detected automatically.

## Prerequisites

- Terraform
- Docker Desktop or Docker Engine
- Git
- Bash

The Docker provider is configured for Windows Docker Desktop.
For Linux or macOS, adjust the provider host to
unix:///var/run/docker.sock, or the socket used by your Docker context.

## Environment Verification

```bash
terraform version
docker version
docker ps
```

## Deployment

```bash
terraform init
terraform fmt
terraform validate
terraform plan
terraform apply
```

Enter `yes` when prompted.

## Infrastructure Verification

```bash
docker ps
terraform state list
docker network inspect validation-network
```

## Container Communication

```bash
docker exec test-client wget -qO- http://web
```

The response should contain the custom HTML webpage.

## Bind Mount Verification

```bash
docker inspect web --format '{{json .Mounts}}'
```

The output should show index.html mounted as a read-only file.

## Automated Testing

```bash
bash test.sh
echo $?
```

A successful test returns exit code 0.

To demonstrate failure detection:

```bash
bash test.sh http://web/nonexistent-page
echo $?
```

A failed test returns exit code 1.

## Terraform Lifecycle Verification

```bash
terraform plan
```

The plan should report no infrastructure changes.

## Cleanup

```bash
terraform destroy
```

Enter `yes` when prompted.

## Technologies

- Terraform
- Docker
- Nginx
- Alpine Linux
- Bash
