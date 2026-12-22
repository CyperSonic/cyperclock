import QtQuick 2.15
import QtQuick.Layouts 1.15
import org.kde.plasma.plasmoid 2.0
import org.kde.plasma.core 2.0 as PlasmaCore

Item {
    id: root

    Plasmoid.backgroundHints: PlasmaCore.Types.NoBackground

    width: 360
    height: 250

    property string currentTime: ""
    property string currentDate: ""

    function updateClock() {
        var now = new Date()
        var format

        if (plasmoid.configuration.use24HourFormat) {
            format = plasmoid.configuration.showSeconds
                ? "hh:mm:ss" : "hh:mm"
        } else {
            format = plasmoid.configuration.showSeconds
                ? "h:mm:ss AP" : "h:mm AP"
        }

        currentTime = Qt.formatTime(now, format)
        currentDate = Qt.formatDate(now, "dddd, d MMMM yyyy")
    }

    Component.onCompleted: updateClock()

    Timer {
        interval: 1000
        running: true
        repeat: true
        onTriggered: root.updateClock()
    }

    Plasmoid.preferredRepresentation: Plasmoid.fullRepresentation

    Plasmoid.fullRepresentation: Item {
        Layout.minimumWidth: 360
        Layout.minimumHeight: 250

        Loader {
            id: faceLoader
            anchors.fill: parent

            source: Qt.resolvedUrl(
                "faces/" + plasmoid.configuration.clockFace + ".qml"
            )
        }

        Binding {
            target: faceLoader.item
            property: "timeText"
            value: root.currentTime
        }

        Binding {
            target: faceLoader.item
            property: "dateText"
            value: root.currentDate
        }

        Binding {
            target: faceLoader.item
            property: "showDate"
            value: plasmoid.configuration.showDate
        }

        Binding {
            target: faceLoader.item
            property: "clockFontSize"
            value: plasmoid.configuration.clockFontSize
        }

        Binding {
            target: faceLoader.item
            property: "clockColor"
            value: plasmoid.configuration.clockColor
        }

        Binding {
            target: faceLoader.item
            property: "backgroundOpacity"
            value: plasmoid.configuration.backgroundOpacity
        }
    }
}
