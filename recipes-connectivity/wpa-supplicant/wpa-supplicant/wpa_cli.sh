#!/bin/sh

case "$2" in
    CONNECTED)
        /usr/sbin/udhcpc -i "$1"
        ;;
esac
