# 🚀 Be A Man 3.1 — Chocolatey Scripting for Windows

[![Repo](https://img.shields.io/badge/GitHub-tiqsclass6%2Fscripts_chocolatey-blue.svg?logo=github)](https://github.com/tiqsclass6/scripts_chocolatey)
![Status](https://img.shields.io/badge/status-ready-brightgreen)
![Shell](https://img.shields.io/badge/shell-Git%20Bash%20%7C%20Terminal-informational)
![OS](https://img.shields.io/badge/OS-Windows-lightgrey)
![Automation](https://img.shields.io/badge/automation-scripts%20%26%20PowerShell-orange)

---

## 🎯 Assignment

Using **Git Bash** or **Command**, point the command line to “see” only your **Desktop**. From there:

- **Windows**: list the folder + subfolder contents of `scripts_chocolatey`  

Take a **screenshot** of the output and **upload the image to your GitHub repo** (this one).

---

## 🔗 Useful Commands & Notes

```bash
pwd           # print working directory
ls -1         # names only
ls -lah       # long format + hidden files + human sizes
tree -a       # if 'tree' is installed, show a directory tree
```

---

## 🗂️ Project Structure

```plaintext
Downloads/scripts_chocolatey/
└── scripts-chocolatey-main/
    ├── chocoFix/
    │   ├── choco_fix.ps1
    │   └── choco_fix_trigger.bat
    ├── chocoInstall/
    │   ├── Logs/
    │   ├── choco_install.ps1
    │   └── choco_install_trigger.bat
    ├── chocoUpgrade/
    │   ├── choco_upgrade.ps1
    │   └── choco_upgrade_trigger.bat
    ├── instructions.txt
    └── README.md
```

> Note: Your actual capitalization or extra files may differ; update this section if needed.

---

## Commands (copy/paste)

### Windows (Git Bash)

```bash
# Show only Desktop as the current working directory
cd ~/Downloads

# Change into the project folder and list contents
cd scripts_chocolatey
cd scripts_chocolatey-main

# Flat file listing (names only)
ls -1

# List a specific subfolders
ls -l chocoFix
ls -1 chocoInstall
ls -1 chocoUpgrade

# Return to Desktop
cd ~/Desktop
```

![chocolatey-script.jpg](chocolatey-script.jpg)

---

## 🧪 Quick Verification Checklist

- [ ] Terminal is opened **at the Desktop** first (`cd ~/Desktop`).
- [ ] Listing shows the target directory (`scripts_chocolatey`).
- [ ] Screenshot clearly captures the commands and results.
- [ ] Image is added to repo (e.g., `your-screenshot.png`) and referenced in the README.

---

## 🛠️ Troubleshooting

### 1) PowerShell scripts won’t run (`.ps1` isn’t executing)

- Open **PowerShell as Administrator** and temporarily allow local scripts:

  ```powershell
  Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
  # or for CurrentUser (less strict than MachinePolicy)
  Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy RemoteSigned
  ```

- If a script was downloaded from the internet, **unblock** it:

  ```powershell
  Unblock-File -Path .\choco_install.ps1
  ```

### 2) “Permission denied” or “command not found” in Git Bash

- Ensure you’re in the right folder: `pwd` should show `.../Desktop` or the project path.  
- Use correct slashes for Git Bash: `/c/Users/<you>/Desktop` instead of `C:\Users\<you>\Desktop`.  
- For batch files: run via `cmd.exe /c choco_install_trigger.bat` from Git Bash.

### 3) File/Folder names don’t match

- Use exact names (case sensitive on macOS/Linux). Try `ls -1` to list names only.  
- Validate subfolders individually, e.g., `ls -1 chocoInstall`.

### 4) Line endings or encoding issues

- If scripts look odd, run `git config core.autocrlf true` on Windows to normalize line endings.  
- Re‑clone if necessary after changing the setting.

### 5) Image doesn’t show in README

- Check the relative path. If your image is in `images/shot.png`, the markdown should be:  
  `![Alt](images/shot.png)`  
- Confirm the file is committed and pushed.

### 6) Stuck on “can’t find Desktop”

- On Windows Git Bash, use `cd ~/Desktop` or `cd /c/Users/<you>/Desktop`.  
- On macOS: `cd ~/Desktop`.  
- On Linux distros without a Desktop folder, just use `cd ~` and run the listings from the project folder or `/sbin`.

---

## ✍️ Authors & Acknowledgments

- **Author:** T.I.Q.S.
- **Group Leader:** John Sweeney
