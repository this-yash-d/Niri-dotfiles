#!/bin/bash

PID=$(pgrep wlsunset)
if [ "$?" -eq "0" ]; then
    echo "found"
    kill $PID
else
    echo "not found"
    wlsunset & exit
fi
