# HOW TO RUN (Git Bash on Windows, or any Mac / Linux terminal; first do "cd" into this folder):
# bash git_workflow.sh                                              (practice run: no GitHub account needed)
# bash git_workflow.sh https://github.com/YOUR-USERNAME/awp-p5.git  (real run: pushes to your empty GitHub repo)
# You will see 5 numbered steps and a final picture of the commits. Re-running is safe.
#
# BEFORE YOU START - one-time setup (about 10 minutes)
#  1. Install Git.
#     Windows: download from https://git-scm.com/download/win , run the installer, click Next on every screen.
#              This also installs "Git Bash". Open it from the Start menu, then type:  cd /c/path/to/this/folder
#              (or in File Explorer: open this folder, right-click empty space > Show more options > Open Git Bash here).
#     Mac:     open Terminal and type  git --version  - if it is missing, say yes to the "install developer tools" popup.
#     Linux:   sudo apt install git
#  2. Check it works. Close and reopen the terminal, then type:   git --version
#  3. Tell Git who you are (once per computer; use your real name and the email of your GitHub account):
#       git config --global user.name  "Your Name"
#       git config --global user.email "you@example.com"
#
#  ONLY FOR THE REAL RUN (skip this part for the practice run)
#  4. Make a free GitHub account at https://github.com/join and click the link in the verification email.
#  5. Click the + at the top right of GitHub > New repository. Name it awp-p5. Choose Public or Private.
#     Leave "Add a README file" and ".gitignore" UNTICKED (the repo must be empty). Click Create repository.
#     Copy the address that starts with https:// (it ends in .git) and paste it after the command above.
#  6. The first push asks you to sign in. On Windows a browser window opens: choose "Sign in with your browser",
#     log in to GitHub and click Authorize. If it asks for a password in the terminal, GitHub does not accept your
#     account password there. Instead make a token: GitHub > your picture > Settings > Developer settings >
#     Personal access tokens > Tokens (classic) > Generate new token (classic) > tick "repo" > Generate,
#     copy the token and paste it where the password is asked.
#
#  IF SOMETHING GOES WRONG
#   "Git does not know who you are"  -> do step 3, then run the command again.
#   "Push failed"                    -> check the address is exactly right, the repo is EMPTY, and you signed in (step 6).
#   "bash: command not found"        -> you are in cmd / PowerShell: open Git Bash (step 1) and run it there.
#
# P5 - Git and GitHub workflow: init, commit, remote, push, feature branch, merge, pull.
# Practice mode uses a local folder (remote_demo.git) in place of GitHub. Everything else is identical.
set -e

if ! command -v git >/dev/null 2>&1; then
  echo "Git is not installed. Do step 1 at the top of this file, then run this again."; exit 1
fi
if [ -z "$(git config user.name)" ] || [ -z "$(git config user.email)" ]; then
  echo "Git does not know who you are yet. Run these two commands once, then run this script again:"
  echo '  git config --global user.name  "Your Name"'
  echo '  git config --global user.email "you@example.com"'
  exit 1
fi

URL="$1"
HERE="$(pwd)"
rm -rf demo_project remote_demo.git            # start clean so the script can be run again and again

if [ -z "$URL" ]; then                          # practice mode: a folder on this computer plays GitHub
  git init --bare -q remote_demo.git
  URL="$HERE/remote_demo.git"
  echo "PRACTICE MODE: the remote is the local folder remote_demo.git (not GitHub)"
fi

mkdir demo_project && cd demo_project

echo; echo "== 1. Create the repository and make the first commit"
git init -q
git config core.autocrlf false                  # keeps Windows from printing line-ending warnings
git checkout -q -b main
echo "# AWP Practical 5" > README.md
git add .
git commit -q -m "initial commit"
git log --oneline

echo; echo "== 2. Connect to the remote (GitHub) and push main"
git remote add origin "$URL"
git push -q -u origin main || {
  echo "Push failed. Check: the address is exactly right, the GitHub repo is EMPTY, and you signed in (step 6 at the top)."
  exit 1
}
echo "main pushed to $URL"

echo; echo "== 3. Feature branch: change something and push the branch"
git checkout -q -b feature/update
echo "A line added on the feature branch." >> README.md
git add .
git commit -q -m "feat: add a line on the feature branch"
git push -q -u origin feature/update
echo "feature/update pushed (on GitHub you would now open a Pull Request on the website)"

echo; echo "== 4. Merge the feature branch into main (this is what the Merge button on GitHub does)"
git checkout -q main
git merge -q --no-ff feature/update -m "Merge feature/update into main"
git push -q origin main

echo; echo "== 5. Pull the latest main"
git pull -q origin main
echo "--- commits (newest first) and branches:"
git log --oneline --graph --all
git branch -a

echo; echo "Done. Delete the folders demo_project and remote_demo.git when you have finished looking at them."
