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

    function triggerAction()
    {
        Qt.openUrlExternally("karousel://toggle");
    }
}

