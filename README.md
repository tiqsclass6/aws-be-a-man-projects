# 🚀 Be A Man 3.2 — Git Merge Request Walkthrough

![Build Status](https://img.shields.io/badge/build-passing-brightgreen)
![Pull Requests](https://img.shields.io/badge/PRs-welcome-blue)
![GitHub last commit](https://img.shields.io/github/last-commit/tiqsclass6/aws-be-a-man-projects)
![Repo Size](https://img.shields.io/github/repo-size/tiqsclass6/aws-be-a-man-projects)
![Issues](https://img.shields.io/github/issues/tiqsclass6/aws-be-a-man-projects)
![Contributors](https://img.shields.io/github/contributors/tiqsclass6/aws-be-a-man-projects)
![Stars](https://img.shields.io/github/stars/tiqsclass6/aws-be-a-man-projects?style=social)
![Forks](https://img.shields.io/github/forks/tiqsclass6/aws-be-a-man-projects?style=social)

---

## 📌 Task Summary

This project demonstrates step-by-step how to complete a **GitHub Merge Request (Pull Request)**. You will fork a repo, clone it locally, edit a script, push changes to a new branch, and merge them back into `main`.  

---

## 📂 Project Structure

```plaintext
AWS-BE-A-MAN-LEVEL-3.2/
│── Screenshots/
│   ├── edit-html-pt1.jpg
│   ├── edit-html-pt2.jpg
│   ├── edit-html-pt3.jpg
│   ├── edit-html-pt4.jpg
│   ├── fork-clone-link.jpg
│   ├── fork-complete.jpg
│   ├── fork-in-progress1.jpg
│   ├── fork-in-progress2.jpg
│   ├── fork-start.jpg
│   ├── git-bash-folders.jpg
│   ├── git-bash-github-push.jpg
│   ├── git-merge-request-complete.jpg
│   ├── git-pull-request-pt1.jpg
│   ├── git-pull-request-pt2.jpg
│   ├── git-pull-request-pt3.jpg
│   ├── git-pull-request-pt4.jpg
│   ├── git-pull-request-pt5.jpg
│   ├── git-pull-request-pt6.jpg
│   ├── git-pull-request-pt7.jpg
│   ├── git-pull-request-pt8.jpg
│   ├── git-pull-request-pt9.jpg
│   ├── git-pull-request-pt10.jpg
│   ├── git-pull-request-pt11.jpg
│── basicawscli
│── ec2script
│── newscript.sh
│── README.md
```

---

### Forking Theo's Repo

- Click the **Fork** button on the top-right.
  
  ![fork-start](/Screenshots/fork-start.jpg)  

- **Repository Name:** `be-a-man-3.2`  
- **Description:** leave blank  
- **Copy the `main` branch only**: leave checked  
- Click **Create fork**.  

  ![fork-in-progress1.jpg](/Screenshots/fork-in-progress1.jpg)
  ![fork-in-progress2.jpg](/Screenshots/fork-in-progress2.jpg)
  ![fork-complete.jpg](/Screenshots/fork-complete.jpg)

- Click the down arrow next to the Green **Code** button.  

- Ensure you are on the **Local → HTTPS** tab. Copy the URL (e.g., `https://github.com/tiqsclass6/be-a-man-3.2.git`).  

> 💡 Save this URL for the `git clone` step.

  ![fork-clone-link.jpg](/Screenshots/fork-clone-link.jpg)

---

### Setting up File Structure to Git Clone

Open **Git Bash** and navigate to your project folder:

```bash
cd ~/Documents/
cd TheoWAF/
cd class7/
cd AWS/
cd Projects/
cd aws-be-a-man-projects
```

### Cloning Your Remote GitHub Repo Down to Your Local Repo

Run the clone command:

```bash
git clone https://github.com/tiqsclass6/be-a-man-3.2.git
```

> ⚠️ Use your fork’s URL, not the upstream.

Check your repo exists locally:

```bash
ls
```

Change into the project and open in VS Code:

```bash
cd aws-be-a-man-level-3.2
code .
```

![git-bash-folders](/Screenshots/git-bash-folders.jpg)

---

### Editing Your WebServer Script in VS Code

1. Open the file: **ec2script** (note typo correction from `ec2scrpit`).

2. Highlight lines **24–45** and copy them.  
  ![edit-html-pt1.jpg](/Screenshots/edit-html-pt1.jpg)

3. Go to [HTML Live Preview](https://html.onlineviewer.net/).  
4. Paste HTML into the left panel → Preview appears on the right.  
  ![edit-html-pt2.jpg](/Screenshots/edit-html-pt2.jpg)
  ![edit-html-pt3.jpg](/Screenshots/edit-html-pt3.jpg)

5. Copy updated HTML and paste back into VS Code.
  ![edit-html-pt4.jpg](/Screenshots/edit-html-pt4.jpg)

6. Save as `newscript.sh`. (Here is the full **HTML** Code)

```sh
<!doctype html>
<html lang="en" class="h-100">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Be A Man - 3.2</title>
  <style>
    :root{
      --col-yellow:#FCD116;
      --col-blue:#0033A0;
      --col-red:#CE1126;
      --max-w: 1100px;
      --gap: 24px;
      --radius: 12px;
    }
    body{
      margin:0; color:#fff; font-family:Arial, sans-serif; text-align:center;
      background:url("https://static.vecteezy.com/system/resources/previews/003/334/870/large_2x/wallpaper-by-colombia-flag-and-waving-flag-by-fabric-free-photo.jpg")
      no-repeat center / cover fixed;
    }
    h1{ margin:20px 0; }
    .container{ max-width:var(--max-w); margin:0 auto; padding:0 16px; }
    .grid-2{ display:grid; grid-template-columns:repeat(2, minmax(280px, 1fr)); gap:var(--gap); }
    .image-frame{ width:100%; aspect-ratio:16/9; border-radius:var(--radius); overflow:hidden; animation:flagCycle 4s infinite; }
    .image-frame img{ width:100%; height:100%; object-fit:cover; display:block; transition:transform .25s ease; }
    .image-frame:hover img{ transform:scale(1.04); }
    .card{ text-align:left; background:rgba(0,0,0,.7); border-radius:var(--radius); padding:20px; }
    .card h3{ text-align:center; color:var(--col-yellow); }
  </style>
</head>
<body>
  <h1>Be A Man - 3.2</h1>
  <section class="container grid-2">
    <div class="image-frame">
      <img src="https://cf.bstatic.com/xdata/images/hotel/max1024x768/538631911.jpg?k=4e45d8ccb1b9d182d3ebbcc18aa1a458a8a36a24eaa5f2a5e5e4ecea1bfab46a&o=&hp=1">
    </div>
    <div class="image-frame">
      <img src="https://www.attinc.com/wp-content/uploads/2014/09/AdobeStock_573814977_Editorial_Use_Only-Large.jpeg">
    </div>
  </section>
</body>
</html>
```

---

### Create New Branch and Pushing to GitHub

```bash
git checkout -b new-branch
git branch
git status
git add newscript.sh
git commit -m "added newscript"
git push --set-upstream origin new-branch
```

![git-bash-github-push.jpg](/Screenshots/git-bash-github-push.jpg)

---

### Start Pull Request to Merge Code

1. Refresh GitHub.
  ![git-pull-request-pt1.jpg](/Screenshots/git-pull-request-pt1.jpg)

2. Switch to `new-branch`.

3. Click **Pull requests** tab → **New Pull Request**.
  ![git-pull-request-pt2.jpg](/Screenshots/git-pull-request-pt2.jpg)

4. Ensure base: `tiqsclass6/be-a-man-3.2 (main)` and compare: `new-branch`.
  ![git-pull-request-pt3.jpg](/Screenshots/git-pull-request-pt3.jpg)

5. Look for ✅ **Able to merge**.
  ![git-pull-request-pt4.jpg](/Screenshots/git-pull-request-pt4.jpg)

6. **Title:** `Be A Man 3.2 - Merge Request.`

7. **Add description:** `git merge request.`

8. Create pull request.
  ![git-pull-request-pt5.jpg](/Screenshots/git-pull-request-pt5.jpg)

9. GitHub validates no conflicts → shows **No conflicts with base branch**.
  ![git-pull-request-pt6.jpg](/Screenshots/git-pull-request-pt6.jpg)

10. Go to **Files changed** → review code.

11. Click **Review changes** → **Submit review**.
  ![git-pull-request-pt7.jpg](/Screenshots/git-pull-request-pt7.jpg)

12. Click **Merge pull request** → **Confirm merge**.
  ![git-pull-request-pt8.jpg](/Screenshots/git-pull-request-pt8.jpg)
  ![git-pull-request-pt9.jpg](/Screenshots/git-pull-request-pt9.jpg)

13. Look for message: *Pull request successfully merged and closed*.

14. Click **Delete branch** to remove `new-branch`.
  ![git-pull-request-pt10.jpg](/Screenshots/git-pull-request-pt10.jpg)
  ![git-pull-request-pt11.jpg](/Screenshots/git-pull-request-pt11.jpg)

---

### Verification

- Return to repo main branch.  
- Confirm `newscript.sh` is present.  
- Confirm pull request shows merged.  

  ![git-merge-request-complete.jpg](/Screenshots/git-merge-request-complete.jpg)

---

## 🛠️ Troubleshooting

| Issue | Fix |
|-------|-----|
| `fatal: repository not found` | Use your fork URL, not the upstream. |
| `Permission denied (publickey)` | Add SSH key to GitHub or use HTTPS clone URL. |
| Variables not rendering | Wrap HTML inside heredoc in shell script so variables expand. |
| Merge conflicts | Pull latest `main`, merge, resolve, and recommit. |

---

## 📖 References

- [Fork a repo — GitHub Docs](https://docs.github.com/en/get-started/quickstart/fork-a-repo)  
- [About Pull Requests — GitHub Docs](https://docs.github.com/en/pull-requests)  
- [Git Branching & Merging — Git Book](https://git-scm.com/book/en/v2/Git-Branching-Basic-Branching-and-Merging)  
- [Using Git in VS Code](https://code.visualstudio.com/docs/sourcecontrol/overview)  
- [HTML Online Viewer](https://html.onlineviewer.net/)  

---

## ✍️ Authors & Acknowledgments

- **Author:** T.I.Q.S.
- **Group Leader:** John Sweeney
