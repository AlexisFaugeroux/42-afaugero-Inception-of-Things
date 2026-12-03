#!/bin/sh

set -e

# Script must run as root
if [ "$(id -u)" -ne 0 ]; then
	echo "Run this script with sudo: sudo $0" >&2
	exit 1
fi

echo "Delete msn cluster..."
echo ""
k3d cluster delete msn
echo "...cluster deleted"
echo ""
printf "Also remove persistent data? [y/n]"
read -r answer || answer=""

case "$answer" in
  [yY]*)
    rm -rf /home/afaugero/iot/data/
    echo "Persistent data deleted"
    ;;
  *)
    echo "Persistent data deletion skipped."
    ;;
esac
