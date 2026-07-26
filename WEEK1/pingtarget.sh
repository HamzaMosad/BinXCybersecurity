#!/bin/bash

echo $(date) >> pinglog1.txt

ping -c 4 192.168.146.129 >> pinglog1.txt

df -h >> pinglog1.txt 

ss -tulan >> pinglog1.txt

echo "_________________________________________________________________" >> pinglog1.txt
