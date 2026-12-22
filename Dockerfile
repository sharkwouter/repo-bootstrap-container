FROM archlinux:base-devel

# The build root would be where the system is installed to keep it separated from 
ENV BUILD_ROOT="/build-root"
ENV PATH="${PATH}:${BUILD_ROOT}/bin"

# Install additional build tools
RUN pacman -Syu --noconfirm --noprogressbar cmake meson ninja git python-requests

COPY pacman.conf /etc/pacman.conf

# Setup pacman for installing in build environment
RUN mkdir -p ${BUILD_ROOT}/{var/lib/pacman,var/cache/pacman/pkg,etc/pacman.d/gnupg,var/log,share/libalpm/hooks} && \
    envsubst < /etc/pacman.conf > /etc/pacman.conf.new && \
    mv /etc/pacman.conf.new /etc/pacman.conf && \
    sed -i '/OPTIONS=/s/ debug / !debug /g' /etc/makepkg.conf && \
    useradd -M builder && \
    echo "builder ALL=(ALL:ALL) NOPASSWD: ALL" >> /etc/sudoers.d/builder 
