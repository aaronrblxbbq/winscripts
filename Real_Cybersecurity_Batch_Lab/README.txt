REAL CYBERSECURITY EXPERIMENTS - WINDOWS BATCH LAB
==================================================

These 15 scripts are defensive, local auditing and learning exercises.
They are designed for a Windows PC you own or are authorized to administer.

INSTALLATION
1. Download and extract this ZIP to a folder such as Desktop\CyberLab.
2. Run individual .bat files by double-clicking them.
3. Start with a normal user account. Only use an elevated terminal when a
   specific read-only audit requires access that your account lacks.
4. Reports are generally saved to your Desktop or shown in the console.

SCRIPT GUIDE
01 System Baseline: saves systeminfo and recent installed hotfixes.
02 Local Account Audit: lists local users and local Administrators members.
03 Password Policy Audit: exports local security policy settings.
04 Firewall Profile Audit: reports firewall profile state and defaults.
05 Firewall Rule Inventory: exports firewall rules to CSV.
06 Local Port Audit: reports listening TCP ports and UDP endpoints locally.
07 Failed Logon Audit: reads recent Security event 4625 records.
08 Defender Security Status: reports Defender protection and recent detections.
09 Scheduled Task Audit: exports scheduled tasks to CSV.
10 Startup Entry Audit: inventories common startup commands and Run keys.
11 File Integrity Baseline: records SHA-256 hashes under a chosen folder.
12 File Hash Verifier: compares a file's SHA-256 with a hash you supply.
13 Permissions Audit: displays NTFS ACLs for a chosen path.
14 DNS Configuration Audit: displays DNS servers and resolves a domain.
15 Safe Backup/Restore Test: creates sample files in a dedicated lab folder,
   copies them, and checks restored hashes.

SAFETY PRECAUTIONS
- Review each .bat file in Notepad before running it.
- Use only on your own PC or systems for which you have explicit permission.
- These scripts are intended to observe, inventory, and verify. They do not
  disable Defender/firewall, change account passwords, alter ACLs, delete
  startup entries, or scan remote networks.
- Some event-log and system-policy information may require Administrator
  privileges. Do not elevate scripts unless necessary.
- Do not share reports publicly without checking them for usernames, device
  names, internal IP addresses, paths, and other private information.
- The file-integrity baseline can take time on large folders.
- The restore test refuses to reuse an existing CyberLab_RestoreTest folder.
  Inspect its contents before manually removing that specific test folder.
- Windows PowerShell 5.1 and built-in Windows utilities are used. Some cmdlets
  may be unavailable on older Windows editions or restricted devices.

LEARNING CHALLENGES
1. Run the system baseline before installing a normal application, then compare
   hotfix and system information afterward.
2. Find which process owns a listening port and research why it is listening.
3. Compare firewall profiles and identify the active network profile.
4. Create a file hash baseline for a disposable test folder, edit a test file,
   and observe the changed hash.
5. Inspect a folder ACL and learn the meaning of Read, Modify and Full Control.
6. Review failed logon events and distinguish normal mistyped-password events
   from patterns that deserve further investigation.
