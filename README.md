# Home Lab-Home-Server-Administration

## Overview
Personal project undertaken to expand knowledge over Summer break. Runs of a Proxmox Hypervisor running dedicated Ubuntu servers which each operate a myriad of Minecraft servers. Contains scripts for core server functionality alongside a Python bot integrated with Discord's API for remote orchestration. Ports were configured to home network so people in outside networks can join running worlds, furthermore multiple worlds can be operated at once through the smart divisions of communications across port interactions

## Features
- Scripts for Stopping or Starting Servers
- Scripts for creating automated backups of servers through cron scheduling, alongside age-based pruning of older copies to preserve storage space
- Script for creating new servers
- A Bot which reads user input and runs scripts according to commands
- SSH hardened communication
- Uses Private-key encryption, therefore disabling passwords to stave of brute force attacks from the wider web
- Dynamic port allocation from available pool upon world creation, and reallocation upon deletion

## Tech / Built With
- Linux (Proxmox)
- Ubuntu Servers
- Bash
- Python
- Discord Developer API
- Cron
- JSON

## What I learned 

- Helped reinforce my understanding of Systems architecture
- Introduced myself to Linux systems and familiarised myself further with the command line
- Helped develop what I had learnt in lessons about the fundamentals of networking through the editing of my home router
- Reinforced the importance of good programming practice and the importance of planning code flow before starting its development
- Taught me Bash and Scripting
- Introduced myself to Cron
- Introduced myself to JSON parsing and how to communicate with the Web through a command line 
