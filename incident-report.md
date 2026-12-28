# Incident report: reconnaissance against a Windows 10 host

This was a simulated attack in an isolated lab.

**Date:** 28 December 2026, about 23:30 IST
**Source:** 192.168.226.1
**Target:** 192.168.226.129
**Severity:** Low (reconnaissance only, no exploitation attempted)

## What happened

The source sent an ICMP ping, then SYN, Xmas and NULL port scans, then a service and script scan against port 80.

## Evidence

| Activity | Snort SID | Wireshark filter |
| --- | --- | --- |
| ICMP ping | 1000001 | `icmp.type == 8` |
| SYN scan | 1000002 | `tcp.flags == 0x002` |
| Xmas scan | 1000003 | `tcp.flags == 0x029` |
| NULL scan | 1000004 | `tcp.flags == 0x000` |
| Script scan | 1000005 | `http.user_agent contains "Nmap"` |

NULL scan alerts were seen at 23:29:47 and script scan alerts at 23:30:10.

## Findings

Port 80 was open, running Microsoft IIS 10.0. Nmap reported the TRACE method as potentially risky. SYN alerts also appeared during the script scan because it opens many connections quickly.

## Recommended actions

1. Confirm whether the source is an authorised scanner. If not, block it at the firewall.
2. Disable IIS if it is not needed, or disable the TRACE method.
3. Allow inbound services only from trusted addresses.
4. Keep the detection rules active and review repeat sources.
