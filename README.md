# DeveloperPortfolio

Vivan Rajput · CS Fundamentals

This CSE103 capstone follows a folder from a running Linux system into a compressed backup, then uses two public APIs to demonstrate how a Python program reads structured data. The portfolio brings the code, measurements and career plan together.

[GitHub profile](https://github.com/vivan-rajput) · [Portfolio website](https://vivan-rajput.github.io/DeveloperPortfolio/)

| Lab | What to open | What it shows |
| --- | --- | --- |
| 1 · Linux and binary | [System profile](Linux/system_profile.md), [hardware](Linux/hardware_output.txt), [command output](Linux/commands_output.txt) | A running Alpine guest reports one virtual core. Successive division converts 75 to binary, and positional weights convert 110101 to decimal. |
| 2 · Shell scripting | [System report](ShellScripts/sysinfo.sh), [backup](ShellScripts/backup.sh), [report output](ShellScripts/sysinfo_output.txt), [backup transcript](ShellScripts/backup_output.txt) | One script ranks processes by CPU usage. The other creates a timestamped archive and logs the result. The transcript includes an archive listing and both invalid-input cases. |
| 3 · Git and APIs | [API notes and jq filters](API/api_summary.md), [GitHub response](API/github_profile.json), [posts](API/sample_posts.json), [Python analysis](API/summarize.py) | GitHub returns one object. JSONPlaceholder returns an array of 100 posts, split evenly among ten authors. |
| 4 · Career portfolio | [Résumé](Portfolio/resume.pdf), [semester roadmap](Portfolio/learning_roadmap.md), [portfolio site](index.html) | The learning plan extends a Python expense tracker with SQL and uses it as a starting point for data science. |

## Run the demonstrations

From the repository root on Linux with Bash, util-linux, procps, tar, jq and Python 3 installed:

```sh
./ShellScripts/sysinfo.sh
./ShellScripts/backup.sh "$PWD"
tail -n 1 ~/DeveloperPortfolio_Backups/backup.log
jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}' API/github_profile.json
jq length API/sample_posts.json
python3 API/summarize.py
git log --oneline
```

The backup command creates a private archive beside the project in the user's home directory. The Python script reads the saved responses, so the analysis also works offline. Open index.html in a browser to preview the website locally.

## Screenshot evidence

- [Backup demonstration](Screenshots/backup_demo.png) shows a successful run in the Alpine terminal.

The Linux measurements refer to the emulated guest. Set STUDENT_ROLL_NUMBER in your terminal to include your own roll number in a live system report. Public captures omit the student identifier. Prepared with Codex assistance.
