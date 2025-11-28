#!/bin/bash
echo "$(whoami)" | tee /tmp/vivo.txt
echo "$(which busctl)" | tee -a /tmp/vivo.txt

busctl --user call org.kde.kglobalaccel /component/kwin org.kde.kglobalaccel.Component invokeShortcut s "karousel-window-toggle-floating" 2>&1 | tee -a /tmp/vivo.txt
echo "exit-code:$?" >> /tmp/vivo.txt
