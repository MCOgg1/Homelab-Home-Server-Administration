# Home Lab-Home-Server-Administration

## Overview
Personal project undertaken to expand knowledge over Summer break. Runs of a Proxmox Hypervisor running dedicated Ubuntu servers which each operate a multiple of Minecraft servers. Contains scripts for core server functionality alongside a Python bot integrated with Discord's API for remote orchestration. Ports were configured to home network so people in outside networks can join running worlds, furthermore multiple worlds can be operated at once through the smart divisions of communications across port interactions

## Features
- Scripts for Stopping or Starting Servers
- Scripts for creating automated backups of servers through cron scheduling, alongside age-based pruning of older copies to preserve storage space
- Script for creating new servers with automation (Pulls latest server build with REST API, assigns free port & generates config files)
- Myriad of server readiness / health checks to ensure smooth server operations (Port-polling inside start.sh for example)
- A Bot which reads user input and runs scripts according to commands
- SSH hardened communication
- Dynamic port allocation from available pool upon world creation, and reallocation upon deletion

## Security Features
- Configured ufw firewalls to deny-by-default policy for host-level defence
- Deployed fail2ban to block IPs after repeated failed attempts at authentication
- Uses Private-key encryption, therefore disabling passwords to stave of brute force attacks from the wider web
- Graceful shutdown & failure states (as seen in stop.sh) to ensure clean server termination and prevent half-baked failure states
- Widespread troubleshooting & error handling
- Input validation before operation to prevent vectors of attack and stave off unintended server behaviour
- Enforced the principle of least privilege by exposing only what was required to reduce attack surface
- Segmentation of network between internal IP and network traffic so only relevant ports are exposed


## Tech / Built With
- Linux (Proxmox)
- Ubuntu Servers
- Bash
- GNU Screens
- Python
- Discord Developer API (Discord.py)
- REST API
- Cron
- JSON
- Networking functionality (NAT, Port Forwarding)

## What The Project Taught Me

- Helped reinforce my understanding of Systems architecture
- Strongly taught me the importance of input validation and error handling for effective troubleshooting
- The strength of an iterative development cycle
- Introduced myself to Linux systems and familiarised myself further with the command line
- Helped develop what I had learnt in lessons about the fundamentals of networking through the editing of my home router
- Reinforced the importance of good programming practice and the importance of planning code flow before starting its development
- API Interaction and how to work with external documentation
- Taught me Bash and Scripting
- Learned effective screen management and injection
- Introduced me to Cron
- Reinforced my ability to effective troubleshoot problems even when no solution is visible
- Introduced me to JSON parsing and how to communicate with the Web through a command line 
