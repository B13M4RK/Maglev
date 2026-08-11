#!/bin/bash

cd ~/Developer/Maglev || exit
git pull origin main
notify-send "Git Pull" "Maglev wurde erfolgreich aktualisiert!"

