#!/bin/bash
# Only inside unit.sh. Read-only runtime libraries, private headers and R installs.
set -euo pipefail
w="$PWD/_local/tmp/e46"
cd "$w/src"
cran=https://cloud.r-project.org/src/contrib
rocky=https://dl.rockylinux.org/pub/rocky/9/AppStream/x86_64/os/Packages
fetch() {
  local url=$1 file=${1##*/}
  [[ -s $file ]] || { curl --retry 2 --max-time 90 -fsSL "$url" -o "$file.part" && mv "$file.part" "$file"; } || return 1
  echo "$(sha256sum "$file" | cut -d' ' -f1)  $url"
}
for rpm in gmp-devel-6.2.0-13.el9.x86_64.rpm mpfr-devel-4.1.0-10.el9.x86_64.rpm; do
  fetch "$rocky/${rpm:0:1}/$rpm"
  rpm2cpio "$rpm" | cpio -id --quiet './usr/include/*'
done
mkdir -p usr/lib64
ln -sf /usr/lib64/libgmp.so.10 usr/lib64/libgmp.so
ln -sf /usr/lib64/libmpfr.so.6 usr/lib64/libmpfr.so
export CPATH="$PWD/usr/include" LIBRARY_PATH="$PWD/usr/lib64"
export CPPFLAGS="-I$CPATH" LDFLAGS="-L$LIBRARY_PATH"
for pkg in SparseM_1.84-2 MatrixModels_0.5-4 quantreg_6.1 mcmc_0.9-8 MCMCpack_1.7-1 gmp_0.7-5.1 Rmpfr_1.1-2 Bessel_0.7-0; do
  [[ ! -d "$w/lib/${pkg%_*}" ]] || continue
  file=$pkg.tar.gz
  fetch "$cran/$file" || fetch "$cran/Archive/${pkg%_*}/$file"
  R CMD INSTALL --no-multiarch -l "$w/lib" "$file"
done
Rscript --vanilla -e 'library(MASS); library(GIGrvg); library(invgamma); library(Bessel); library(MCMCpack); print(sessionInfo()); print(find("rinvgamma")); print(.libPaths())'
