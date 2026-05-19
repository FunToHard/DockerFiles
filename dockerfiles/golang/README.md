# Go Scratch Dockerfile Template

An ultra-compact (~15MB), hardened Dockerfile for Golang microservices and web APIs.

## Features
- **Multi-Stage Build**: Compiles a 100% statically linked binary (`CGO_ENABLED=0`).
- **Scratch Base Image**: Contains zero unnecessary operating system packages, shells, or package managers.
- **Minimal Attack Surface**: Inherently immune to common OS-level vulnerabilities (CVEs).
- **SSL & Timezones**: Pre-copied CA certificates (`ca-certificates.crt`) and timezone database (`tzdata`).
- **Non-Root**: Runs under UID `10001:10001`.

## Usage

```bash
# Build the minimal image
docker build -t my-go-app .

# Run the container
docker run -p 8080:8080 my-go-app
```
