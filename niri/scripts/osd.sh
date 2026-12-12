#!/bin/bash
sleep 2
[ -p /tmp/wobpipe ] || mkfifo /tmp/wobpipe
tail -f /tmp/wobpipe | wob
