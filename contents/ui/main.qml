
import QtQuick 2.15
import QtQuick.Layouts 1.15
import org.kde.plasma.plasmoid 2.0
import org.kde.plasma.core 2.0 as PlasmaCore

Item {
    id: root

    Plasmoid.backgroundHints: PlasmaCore.Types.NoBackground

    width: 360
    height: 170

    property string currentTime: ""
    property string currentDate: ""

    function updateClock() {
        var now = new Date()
        var format

        if (plasmoid.configuration.use24HourFormat) {
            format = plasmoid.configuration.showSeconds
                ? "hh:mm:ss"
                : "hh:mm"
        } else {
            format = plasmoid.configuration.showSeconds
                ? "h:mm:ss AP"
                : "h:mm AP"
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
        Layout.minimumHeight: 170

        // Soft shadow
        Rectangle {
            anchors.fill: panel
            anchors.margins: -3
            anchors.topMargin: 5

            radius: 22
            color: "#00000000"
        }

        // Main translucent glass panel
        Rectangle {
            id: panel

            anchors.fill: parent

            radius: 20
            color: Qt.rgba(
            23 / 255,
            25 / 255,
            30 / 255,
            plasmoid.configuration.backgroundOpacity / 100
)

            border.color: "#88B89650"
            border.width: 1

            // Gold top accent
            Rectangle {
                anchors.top: parent.top
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.topMargin: 1

                width: 110
                height: 2

                radius: 2
                color: "#E5C77A"
            }

            Column {
                anchors.centerIn: parent
                spacing: 14

                // Digital clock
                Text {
                    anchors.horizontalCenter: parent.horizontalCenter

                    text: root.currentTime

                    color: plasmoid.configuration.clockColor

                    font.pixelSize: plasmoid.configuration.clockFontSize
                    font.weight: Font.DemiBold

                    renderType: Text.NativeRendering
                }

                // Gold separator
                Rectangle {
                    width: 180
                    height: 1

                    anchors.horizontalCenter: parent.horizontalCenter

                    color: "#55B89650"
                }

                // Date
                Text {
                    anchors.horizontalCenter: parent.horizontalCenter

                    text: root.currentDate
                    visible: plasmoid.configuration.showDate

                    color: "#D5D5D5"

                    font.pixelSize: 14
                    font.weight: Font.Normal
                }
            }
        }
    }
}