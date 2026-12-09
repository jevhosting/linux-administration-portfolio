# Server Security - Part 1

## Overview

This lab focuses on using Bash scripts to automate basic Linux security checks. Two AI-generated scripts were tested, documented, and compared using the same requirements.

## Topics Covered

- Failed SSH login detection
- User accounts with UID 0
- Empty password detection
- Listening ports
- Security reports
- File permissions
- Exit codes
- Task scheduling with cron
- AI-generated script comparison

## Lab Environment

- UbuntuLab: Ubuntu Server
- CentOS-ServerLab: CentOS Stream 10

## Bash Scripts

- [ChatGPT Security Script](security-chatgpt.sh)
- [Gemini Security Script](security-gemini.sh)

## Documentation

- [Ubuntu Security Documentation](ubuntu-documentation.pdf)
- [CentOS Security Documentation](centos-documentation.pdf)

## Results

Both scripts generated security reports and detected failed SSH logins on Ubuntu and CentOS. Cron compatibility was also verified.

The ChatGPT script was shorter and easier to understand, while the Gemini script provided more detailed reports. Additional testing would be needed before using either script in a production environment.
