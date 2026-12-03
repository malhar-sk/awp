# HOW TO RUN (cmd / terminal, from inside this folder; Docker Desktop must be open and say "Engine running"):
# docker build -t awp-site .
# docker run -d --name awp-site -p 8080:80 awp-site
# docker ps
# (open http://localhost:8080 in a browser - you should see "Running in Docker")
# docker stop awp-site
# docker rm awp-site
#
# BEFORE YOU START - install Docker (one time, about 15 minutes)
#  WINDOWS 10 / 11
#  1. Turn on virtualization: press Ctrl+Shift+Esc > Performance tab > CPU. It must say "Virtualization: Enabled".
#     If it says Disabled: restart the PC, open the BIOS (usually F2, F10 or Del while it starts), switch on
#     "Intel VT-x" or "AMD SVM", save and exit.
#  2. Start menu > type cmd > right-click Command Prompt > Run as administrator. Type:   wsl --install
#     Restart Windows when it asks.
#  3. Download Docker Desktop from https://www.docker.com/products/docker-desktop/ and run the installer.
#     Keep "Use WSL 2 instead of Hyper-V" ticked. Finish, and restart again if it asks.
#  4. Open "Docker Desktop" from the Start menu. Accept the terms. You can skip signing in.
#     Wait until the bottom-left corner says "Engine running" (green).
#  5. Check it works. Open a NEW cmd window and type:   docker --version
#     then type:   docker run hello-world     (it should print "Hello from Docker!")
#  MAC:   download Docker Desktop for your chip (Apple or Intel), drag it into Applications, open it, then do step 5.
#  LINUX: sudo apt install docker.io , then  sudo usermod -aG docker $USER , log out and in again, then do step 5.
#
#  IF SOMETHING GOES WRONG
#   "error during connect" or "cannot connect to the Docker daemon" -> Docker Desktop is not open yet: open it, wait for "Engine running".
#   "port is already allocated"        -> change  -p 8080:80  to  -p 8081:80  and open http://localhost:8081 instead.
#   "container name is already in use" -> type  docker rm -f awp-site  and run the docker run command again.
#
# P7 - Docker container: package a static website with nginx and run it in a container.
FROM nginx:alpine
COPY index.html /usr/share/nginx/html/index.html
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
