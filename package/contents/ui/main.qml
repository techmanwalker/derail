import QtQuick 2.2
import QtQuick.Layouts 1.1
import org.kde.plasma.plasmoid
import org.kde.plasma.components as PlasmaComponents3
import org.kde.plasma.core as PlasmaCore

PlasmoidItem {
    id: main
    preferredRepresentation: compactRepresentation
    Plasmoid.status: PlasmaCore.Types.PassiveStatus

    MouseArea {
        anchors.fill: parent
        hoverEnabled: false
        focus: false
        acceptedButtons: Qt.LeftButton
        onClicked: {
            onClicked: Qt.openUrlExternally("karousel://toggle")
        }
    }
}

