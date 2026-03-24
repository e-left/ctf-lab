FROM kalilinux/kali-rolling AS base

ENV DEBIAN_FRONTEND=noninteractive
ENV LANG=C.UTF-8
ENV LC_ALL=C.UTF-8
ENV TERM=xterm-256color

COPY docker/requirements-base.txt /tmp/requirements-base.txt
COPY dotfiles/.zshrc /root/.zshrc
COPY dotfiles/.tmux.conf /root/.tmux.conf
COPY dotfiles/.gdbinit /root/.gdbinit

RUN apt-get update && \
    apt-get install -y --no-install-recommends \
      bash zsh tmux git curl wget ca-certificates file jq ripgrep unzip zip p7zip-full \
      build-essential gcc g++ make pkg-config \
      gdb gdbserver strace ltrace patchelf \
      socat netcat-openbsd nmap tcpdump xxd binwalk \
      qemu-user qemu-system \
      python3 python3-pip python3-venv python3-dev \
      ruby ruby-dev \
      openjdk-17-jre \
      radare2 \
      vim nano less procps && \
    python3 -m pip install --break-system-packages --no-cache-dir -r /tmp/requirements-base.txt && \
    apt-get clean && rm -rf /var/lib/apt/lists/* /tmp/requirements-base.txt

WORKDIR /workspace
CMD ["/bin/zsh"]

FROM base AS pwn
COPY docker/requirements-pwn.txt /tmp/requirements-pwn.txt
RUN python3 -m pip install --break-system-packages --no-cache-dir -r /tmp/requirements-pwn.txt && \
    rm -f /tmp/requirements-pwn.txt
WORKDIR /workspace
CMD ["/bin/zsh"]

FROM base AS web
COPY docker/requirements-web.txt /tmp/requirements-web.txt
RUN python3 -m pip install --break-system-packages --no-cache-dir -r /tmp/requirements-web.txt && \
    rm -f /tmp/requirements-web.txt
WORKDIR /workspace
CMD ["/bin/zsh"]

FROM base AS rev
COPY docker/requirements-rev.txt /tmp/requirements-rev.txt
RUN python3 -m pip install --break-system-packages --no-cache-dir -r /tmp/requirements-rev.txt && \
    rm -f /tmp/requirements-rev.txt
WORKDIR /workspace
CMD ["/bin/zsh"]
