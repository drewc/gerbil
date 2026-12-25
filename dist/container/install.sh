#!/bin/sh
# Install packages in a container, by name or from files.
#
# usage: install.sh FORMAT PACKAGE...
set -eu

format=$1
shift
case $format in
    apk)
        # Only the single package we just built is unsigned.
        case $1 in
            /out/*.apk)
                [ "$#" -eq 1 ] && [ -f "$1" ] || exit 1
                set -- --allow-untrusted "$1"
                ;;
        esac
        apk add --no-cache "$@"
        ;;
    archlinux)
        # Arch has no partial upgrades
        pacman -Syu --noconfirm
        for package; do
            case $package in
                /*) pacman -U --noconfirm "$package" ;;
                *) pacman -S --noconfirm --needed "$package" ;;
            esac
        done
        rm -rf /var/cache/pacman/pkg/*
        ;;
    deb)
        export DEBIAN_FRONTEND=noninteractive
        apt-get update
        apt-get install -y --no-install-recommends "$@"
        rm -rf /var/lib/apt/lists/*
        ;;
    rpm)
        dnf install -y --setopt=install_weak_deps=False "$@"
        dnf clean all
        ;;
    *)
        echo "$0: unknown package format $format" >&2
        exit 2
        ;;
esac
