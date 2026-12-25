# The distributions that Gerbil is built and packaged for.
#
#   <distro>_base      the image to build in; its release is the one that the
#                      packages are for
#   <distro>_format    the kind of package: deb, rpm, apk or archlinux
#   <distro>_depends   what gxc and gxpkg need at run time: a C compiler, Git,
#                      make, and the headers of the libraries that std links. The
#                      images have them and the packages depend on them.
#   <distro>_build     what only the build of Gerbil needs
#
# Any of them can be given to make, to build for another release:
#   make ubuntu-package ubuntu_base=docker.io/library/ubuntu:24.04

distros := alpine amazonlinux archlinux centos debian fedora ubuntu

deb_depends := ca-certificates gcc git libc6-dev libsqlite3-dev libssl-dev make \
               pkg-config zlib1g-dev
deb_build   := g++

rpm_depends := gcc git glibc-devel make openssl-devel pkgconf-pkg-config \
               sqlite-devel zlib-devel
rpm_build   := diffutils findutils gawk gcc-c++ gzip tar

# The static libraries are for gxc -static.
alpine_base    ?= docker.io/library/alpine:3.25
alpine_format  := apk
alpine_depends ?= gcc git make musl-dev openssl-dev openssl-libs-static pkgconf \
                  sqlite-dev sqlite-static zlib-dev zlib-static
alpine_build   ?= g++ linux-headers

amazonlinux_base    ?= docker.io/library/amazonlinux:2023
amazonlinux_format  := rpm
amazonlinux_depends ?= $(rpm_depends)
amazonlinux_build   ?= $(rpm_build)

archlinux_base    ?= docker.io/library/archlinux:latest
archlinux_format  := archlinux
archlinux_depends ?= gcc git glibc make openssl pkgconf sqlite zlib
archlinux_build   ?= diffutils

# The packages for CentOS Stream are for RHEL and its rebuilds too.
centos_base    ?= quay.io/centos/centos:stream10
centos_format  := rpm
centos_depends ?= $(rpm_depends)
centos_build   ?= $(rpm_build)

debian_base    ?= docker.io/library/debian:13-slim
debian_format  := deb
debian_depends ?= $(deb_depends)
debian_build   ?= $(deb_build)

fedora_base    ?= docker.io/library/fedora:45
fedora_format  := rpm
fedora_depends ?= $(rpm_depends)
fedora_build   ?= $(rpm_build)

ubuntu_base    ?= docker.io/library/ubuntu:26.04
ubuntu_format  := deb
ubuntu_depends ?= $(deb_depends)
ubuntu_build   ?= $(deb_build)
