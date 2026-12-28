# Network Intrusion Detection Lab with Snort 3

Custom Snort rules that detect Nmap reconnaissance against a Windows 10 host, tuned to reduce alert noise.

## Lab setup

All three machines share a VMware host-only network with no internet route.

```mermaid
flowchart LR
    A["Windows 11 host<br>Nmap<br>192.168.226.1"] -->|scans| B["Windows 10 VM<br>IIS target<br>192.168.226.129"]
    C["Kali VM<br>Snort 3.12.2.0<br>192.168.226.128"] -.->|monitors| B
```

## Detections and results

| Rule | Nmap command | Before tuning | After tuning |
| --- | --- | --- | --- |
| ICMP ping | `nmap -sn -PE --disable-arp-ping` | 1 | 1 |
| SYN scan | `nmap -sS` | 1987 | 2 |
| Xmas scan | `nmap -sX` | 2000 | 1 |
| NULL scan | `nmap -sN` | 2000 | 1 |
| Script scan | `nmap -sV -sC -p80` | 24 | 24 |
| **Total** | | **6012** | **29** |

Alert volume fell by over 99% with all five detections kept. Both counts come from replaying the same packet capture.
## Evidence

**Alerts in Snort**
![Snort alerts](screenshots/2-snort-alerts.png)

**Before tuning**
![Counts before tuning](screenshots/4-before-tuning.png.png)

**After tuning**
![Counts after tuning](screenshots/5-after-tuning.png.png)

**Packet evidence: Xmas scan in Wireshark**
![Xmas scan packets](screenshots/8-wireshark-xmas.png)

## Run it

Replace the target IP in `local.rules` with your own, and add `event_filter.lua` to the end of `/etc/snort/snort.lua`.

```bash
sudo snort -c /etc/snort/snort.lua -R local.rules -i eth0 -A alert_fast -k none
```

## False positive check

Browsing to the IIS page from Windows 11 raised no LAB alerts.

## Limitations

- A SYN scan sending fewer than 20 packets in 10 seconds is not detected.
- The script scan rule relies on Nmap's default User-Agent, which can be changed.
- Snort runs as an IDS here, so it alerts but does not block.

See [incident-report.md](incident-report.md).
