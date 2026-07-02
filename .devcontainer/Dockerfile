FROM osrf/ros:rolling-desktop-full

ARG USERNAME=docker-user
ARG USER_UID=1000
ARG USER_GID=$USER_UID


RUN if id -u $USER_UID >/dev/null 2>&1; then \
        # UID 1000 exists (the default 'ubuntu' user). Let's rename it to your preferred choice.
        EXISTING_USER=$(id -nu $USER_UID) && \
        usermod -l $USERNAME $EXISTING_USER && \
        groupmod -n $USERNAME $EXISTING_USER && \
        usermod -d /home/$USERNAME -m $USERNAME; \
    else \
        # UID 1000 does not exist, create docker-user from scratch
        groupadd --gid $USER_GID $USERNAME && \
        useradd -s /bin/bash --uid $USER_UID --gid $USER_GID -m $USERNAME; \
    fi

RUN apt-get update && \
    apt-get install -y sudo && \
    echo "$USERNAME ALL=(ALL:ALL) NOPASSWD:ALL" > /etc/sudoers.d/$USERNAME && \
    chmod 0440 /etc/sudoers.d/$USERNAME

# Switch from root to user
USER $USERNAME

