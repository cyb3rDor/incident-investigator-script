# Incident Investigator Script
A lightweight Bash tool for generating quick incident-response reports.  
This project demonstrates my dual skill set as a **GRC-oriented analyst** with strong **technical and forensic capabilities**.

---

## 🔍 Overview
The script automatically collects:
- System information  
- Network interfaces and statistics  
- Process list  
- Routing tables  
- Authentication & login logs  

It generates two files:
- `incident_report.txt` – system & network snapshot  
- `important_logs.txt` – key security log data  

---

## 🚀 Features
- Root-permission validation  
- Clean, structured forensic reporting  
- Covers common IR triage commands (network, processes, logs)  
- Useful for investigations, incident simulations, learning labs, and SOC workflows  

---

## 📂 Files Included
- **Incident_Investigator_Script.sh** – main Bash script  
- **incident_report.txt** – auto-generated report  
- **important_logs.txt** – authentication & login logs  

---

## 🛠 Usage
Run as root:

```bash
sudo ./Incident_Investigator_Script.sh
