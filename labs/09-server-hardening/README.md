# Server Hardening Lab

## Overview

This lab focuses on performing Linux security audits, identifying potential security problems, and correcting a Bash script used to monitor server health.

## Topics Covered

- Lynis security audits
- Security findings and recommendations
- EPEL repository configuration
- Bash scripting and debugging
- CPU, memory, and disk monitoring
- Network connectivity checks
- Automated health reports
- ShellCheck validation

## Lab Environment

- UbuntuLab: Ubuntu Server
- CentOS-ServerLab: CentOS Stream 10

## Bash Script

[Server Health Check Script](BadServerHealthCheck-new.sh)

The script monitors system resources, checks network connectivity, and saves a report to `/var/log/server_health.log`.

## Documentation

[View Server Hardening Documentation (PDF)](hardening-documentation.pdf)

## Results

| Security Audit  | Ubuntu | CentOS |
|-----------------|--------|--------|
| Hardening Index | 60/100 | 66/100 |
| Tests Performed | 273    | 255    |

The corrected script was successfully tested on both servers. ShellCheck did not report errors or warnings.

Security recommendations were documented for future implementation.
