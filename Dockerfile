FROM archlinux:latest

# (Optional) Add your nearest mirror here, e.g.
RUN echo 'Server = https://mirror.nw-sys.ru/archlinux/$repo/os/$arch' > /etc/pacman.d/mirrorlist.new && \
    echo 'Server = https://repository.su/archlinux/$repo/os/$arch' >> /etc/pacman.d/mirrorlist.new && \
    cat /etc/pacman.d/mirrorlist >> /etc/pacman.d/mirrorlist.new && \
    mv /etc/pacman.d/mirrorlist /etc/pacman.d/mirrorlist.bak && \
    mv /etc/pacman.d/mirrorlist.new /etc/pacman.d/mirrorlist


RUN pacman-key --init
RUN pacman-key --populate archlinux
RUN pacman -Sy archlinux-keyring --noconfirm

# Update repository and system.
RUN pacman -Syu --noconfirm

# Install audio userspace framework.
RUN pacman -S pipewire pipewire-audio pipewire-alsa pipewire-pulse pipewire-jack --noconfirm

# Install some packages. TODO: Maybe it is possible to delete some of them.
RUN pacman -S gst-plugins-base gst-plugins-good gst-plugins-bad gst-plugins-ugly at-spi2-core libcups gtk3 --noconfirm

# Install extra fonts, e.g. CJK fonts.
RUN pacman -S ttf-dejavu noto-fonts-cjk --noconfirm


RUN pacman -S chromium --noconfirm

# Optional.
RUN pacman -S konsole --noconfirm
RUN chmod 700 /tmp

WORKDIR /root

# CHANGE IT IF ACCORDINGLY
# ENV to_install="cursor-bin"
ENV to_install="antigravity"

# Install dependencies for AUR build
RUN pacman -S --noconfirm base-devel git sudo

# Set up builder user
RUN useradd -m builder && \
    echo "builder ALL=(ALL) NOPASSWD: ALL" >> /etc/sudoers

# Build and install cursor/antigravity from AUR
USER builder
WORKDIR /home/builder
RUN git clone https://aur.archlinux.org/$to_install.git && \
    cd $to_install && \
    makepkg -si --noconfirm

# Switch back to root
USER root
WORKDIR /root

COPY _start.sh /_start.sh
RUN chmod +x /_start.sh

CMD /_start.sh


