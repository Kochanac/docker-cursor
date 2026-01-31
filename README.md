# Cursor / Antigravity in Docker

## What this is

- Cursor/Antigravity that runs inside the docker container, so shell commands would be safer to run
- It is using wayland socket, so it looks just like a normal window
- It mounts your config inside the container, so the settings persist

## Prerequisites

*   **Docker** installed and running
*   **Wayland Compositor**

## Setup

1. Clone this repo

```bash
git clone https://github.com/Kochanac/docker-cursor
cd docker-cursor
```

2. Edit to_install in `Dockerfile` to match the needed AUR package: `cursor-bin` or `antigravity` (default is cursor)

3. Build the image:

```bash
sudo docker build -t docker-cursor .
```

This process will:
*   Set up an Arch Linux environment.
*   Install dependencies (Pipewire, Fonts, GTK, Git, etc.).
*   Build and install **Cursor/Antigravity** from AUR.


## Usage

```bash
./start.sh /path/to/project # will open the project
./start.sh # will open the directory $HOME/ai
```


# Security

It is important to note that given the wayland socket, the agent could possible take screenshots, type buttons, and hypothetically gain control of the host. 