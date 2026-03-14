# Automated PDF Archiving System
> Bash automation with systemd service and timer — no cronjob needed

## Overview
A production-style automation pipeline built on Kali Linux.
Monitors the `~/Downloads` directory and moves `.pdf` files
to `~/archive/` every 2 minutes using systemd instead of cron.

## Files
| File | Purpose |
|------|---------|
| `mpdfs.sh` | Bash script — detects and moves PDF files |
| `mpdfs.service` | systemd service unit — defines what to run |
| `mpdfs.timer` | systemd timer — triggers every 2 minutes |

## How it works
1. Timer fires every 2 minutes on boot
2. Service executes the bash script
3. Script moves all `.pdf` files from Downloads to archive

## Setup
```bash
sudo cp mpdfs.service mpdfs.timer /etc/systemd/system/
sudo systemctl daemon-reload
sudo systemctl enable --now mpdfs.timer
systemctl status mpdfs.timer
```

## Tools used
- Bash scripting
- systemd (service + timer units)
- Linux file permissions (`chmod +x`)

## Context
Built as part of the Tribe Masar cybersecurity training program
under the National Cybersecurity Center of Jordan (NCSC).

---
**Author:** Hussam Neddal | [LinkedIn](https://linkedin.com/in/hussam-neddal)
