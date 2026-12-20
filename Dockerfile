FROM alpine:latest

ENV PSVITADEV="/psvitadev"
ENV PATH="${PATH}:/psvitadev/bin"

RUN apk add bash python3 sudo gcc binutils cmake pkgconf g++ make curl meson ninja curl-dev openssl-dev libarchive-tools libarchive-dev gpgme-dev git pacman
RUN git clone https://github.com/sharkwouter/pspdev-builder-test.git
RUN cd pspdev-builder-test/main/psv-pacman && \
    export CARCH="$(./get-arch)" &&\
    makepkg -p PSPBUILD && \
    mkdir -p "${PSVITADEV}/{var/lib/pacman,var/cache/pacman/pkg,etc/pacman.d/gnupg,var/log,share/libalpm/hooks}" && \
    pacman \
    --root "${PSVITADEV}" \
    --dbpath "${PSVITADEV}/var/lib/pacman" \
    --config "${PSVITADEV}/etc/pacman.conf" \
    --cachedir "${PSVITADEV}/var/cache/pacman/pkg" \
    --gpgdir "${PSVITADEV}/etc/pacman.d/gnupg/" \
    --logfile "${PSVITADEV}/var/log/pacman.log" \
    --hookdir "${PSVITADEV}/share/libalpm/hooks" \
    --hookdir "${PSVITADEV}/etc/pacman.d/hooks" \
    --arch "${CARCH}" \
    -U "$(makepkg -p PSPBUILD --packagelist)"
    
    
