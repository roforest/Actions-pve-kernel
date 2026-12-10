#!/bin/bash
# Best-effort cleanup of the GitHub runner image. Never fail the build job.
purge() { apt-get purge -y "$@" || true; }

purge '^ghc*'
purge '^dotnet-.*'
purge '^llvm-.*'
purge 'php.*'
purge '^temurin-.*-jdk'
purge azure-cli google-cloud-sdk hhvm google-chrome-stable microsoft-edge-stable firefox powershell mono-devel 'mysql*' 'postgresql*' 'mongodb*' libpq-dev 'moby-*' 'cabal*' 'clang*' 'gfortran-*' kubectl r-base
apt-get autoremove -y || true
apt-get autoclean -y || true

rm -rf /opt/* /imagegeneration /usr/share/dotnet/ /usr/share/swift/ /usr/share/kotlinc \
       /usr/share/miniconda /usr/share/sbt /usr/local/lib/android/ /usr/local/julia* \
       /usr/local/share/phantomjs* /usr/local/share/boost /usr/local/aws-cli \
       /usr/lib/jvm /usr/share/az_* /opt/pipx /opt/hostedtoolcache

for ref in 'node*' 'buildpack*' 'alpine*' 'ubuntu*'; do
  docker image ls -q --filter "reference=$ref" | xargs -r docker rmi || true
done

exit 0
