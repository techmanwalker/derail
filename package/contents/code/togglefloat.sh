#!/bin/bash
qdbus6 org.kde.kglobalaccel /component/kwin invokeShortcut karousel-window-toggle-floating
#busctl --user call org.kde.kglobalaccel /component/kwin org.kde.kglobalaccel.Component invokeShortcut s "karousel-window-toggle-floating"