FROM debian:13

SHELL ["/bin/bash", "-o", "pipefail", "-c"]

RUN apt-get update
RUN apt-get -y install dialog apt-utils apt-file
RUN apt-file update
RUN apt-get -y install procps tree libatomic1 curl git python3-pip nano wget

#RUN useradd --create-home --user-group --shell=/usr/bin/bash misha
#USER misha:misha
#WORKDIR /home/misha
#ENV HOME=/home/misha

WORKDIR /root
ENV HOME=/root

ENV PATH="$HOME/.local/bin:$PATH"

# gh https://github.com/cli/cli/blob/trunk/docs/install_linux.md#debian
RUN wget -nv -O/etc/apt/keyrings/githubcli-archive-keyring.gpg 'https://cli.github.com/packages/githubcli-archive-keyring.gpg'
RUN chmod go+r /etc/apt/keyrings/githubcli-archive-keyring.gpg
RUN echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/githubcli-archive-keyring.gpg] https://cli.github.com/packages stable main" > /etc/apt/sources.list.d/github-cli.list
RUN apt-get update
RUN apt-get -y install gh

# nvm: Create a script file sourced by both interactive and non-interactive bash shells
ENV BASH_ENV="${HOME:-/root}/.bash_env"
RUN touch "${BASH_ENV}"
RUN echo '. "${BASH_ENV}"' >> ~/.bashrc

# Download and install nvm
RUN curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.42.0/install.sh | PROFILE="${BASH_ENV}" bash
RUN echo node > .nvmrc
RUN nvm install

# Get claude
RUN curl -fsSL https://claude.ai/install.sh | bash

RUN mkdir -p "$HOME/.claude"
RUN rm -vf "$HOME/.claude.json"
RUN mkdir tmp
