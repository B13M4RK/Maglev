#!/bin/bash
cd ~/Developer/Maglev || exit
git add .
if ! git diff-index --quiet HEAD -- || [ -n "$(git status --porcelain)" ]; then 
    git commit -m "Automatisches Backup vom $DATUM" 
    git push origin main 
    notify-send "Git Backup" "Maglev gesichert!" -i document-save 
fi
