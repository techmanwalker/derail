import QtQuick
import QtQuick.Layouts
import org.kde.plasma.plasmoid
import org.kde.plasma.core as PlasmaCore
import org.kde.kirigami as Kirigami

PlasmoidItem {
    id: main
    
    Plasmoid.icon: "window-unshade"
    
    preferredRepresentation: compactRepresentation
    Plasmoid.status: PlasmaCore.Types.PassiveStatus

    Kirigami.Icon {
        // Fill the entire plasmoid
        anchors.fill: parent
        anchors.centerIn: parent

        Layout.fillWidth: true
        Layout.fillHeight: true
        
        source: "window-unshade"
        active: mouseArea.containsMouse

        MouseArea {
            id: mouseArea
            anchors.fill: parent
            hoverEnabled: true
            acceptedButtons: Qt.LeftButton
            onClicked: {
                Qt.openUrlExternally("karousel://toggle")
        }
    }
    }
}