import QtQuick 2.2
import QtQuick.Layouts 1.1
import org.kde.plasma.plasmoid
import org.kde.plasma.core as PlasmaCore
import org.kde.plasma.components as PlasmaComponents3

PlasmoidItem {
    id: main

    // --------- Layout for panel ----------
    readonly property bool vertical: plasmoid.location === PlasmaCore.Types.Vertical

    Layout.minimumWidth:  vertical ? -1 : iconItem.implicitWidth + 8
    Layout.maximumWidth:  Layout.minimumWidth

    Layout.minimumHeight: vertical ? iconItem.implicitHeight + 8 : -1
    Layout.maximumHeight: Layout.minimumHeight

    preferredRepresentation: fullRepresentation
    Plasmoid.status: PlasmaCore.Types.PassiveStatus
    Plasmoid.onActivated: triggerAction()

    MouseArea {
        anchors.fill: parent
        onPressed: {
            mouse.accepted = true
            triggerAction()
        }
    }

    // --------- Icon Button ----------
    PlasmaComponents3.ToolButton {
        id: iconItem
        anchors.centerIn: parent

        icon.name: "window-unshade"
        checkable: false

        onClicked: triggerAction()
    }

    /***********************
     * Delay timer (single-shot)
     *
     * Delay the trigger command execution
     * and give the user time to focus again the window.
     *
     * Adjust the interval (ms) as needed.
     ***********************/
    Timer {
        id: delayTimer
        interval: 3000        // in milliseconds
        repeat: false         // single-shot
        running: false

        onTriggered: {
            console.log("[Karousel] delayTimer triggered — executing handler now");
            // launch the dummy karousel:// protocol to launch the .desktop file:
            Qt.openUrlExternally("karousel://toggle");
        }
    }

    function triggerAction()
    {
        // Called right after pushing the button.
        // Only if the timer was already running, we reset it to give the user more time.
        console.log("[Karousel] toggle clicked — scheduling delayed toggle");

        if (delayTimer.running) {
            // reeset the timer (avoid multiple executions)
            delayTimer.restart();
            console.log("[Karousel] delayTimer was running — restarted");
        } else {
            delayTimer.start();
            console.log("[Karousel] delayTimer started (interval ms): " + delayTimer.interval);
        }
    }
}

