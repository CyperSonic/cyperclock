
import QtQuick 2.15
import QtQuick.Layouts 1.15

Item {
    id: root

    property string timeText: "00:00:00"
    property string dateText: ""
    property bool showDate: true
    property int clockFontSize: 48
    property color clockColor: "#00E5FF"
    property real backgroundOpacity: 25
    property int systemMonitorInterval: 2000
    property color themeAccent: "#00E5FF"
    property color themeSecondary: "#E5C77A"
    property int glowIntensity: 100

    implicitWidth: 360
    implicitHeight: 170


    Column {
        anchors.centerIn: parent
        spacing: 12

        Row {
            anchors.horizontalCenter: parent.horizontalCenter
            spacing: 8

            Rectangle {
                width: 5
                height: 5
                radius: 3
                color: root.clockColor
                anchors.verticalCenter: parent.verticalCenter
            }

            Text {
                text: "SYSTEM TIME"
                color: root.clockColor
                font.pixelSize: 10
                font.bold: true
                font.letterSpacing: 3
            }
        }

        Text {
            anchors.horizontalCenter: parent.horizontalCenter

            text: root.timeText
            color: root.clockColor

            font.pixelSize: root.clockFontSize
            font.bold: true
            font.family: "Monospace"

            renderType: Text.NativeRendering
        }

        Rectangle {
            width: 220
            height: 1
            anchors.horizontalCenter: parent.horizontalCenter

            color: root.clockColor
            opacity: 0.5
        }

        Text {
            anchors.horizontalCenter: parent.horizontalCenter

            text: root.showDate ? root.dateText : "ONLINE"
            color: "#8AAFC0"

            font.pixelSize: 12
            font.family: "Monospace"
        }
    }

    // Corner accents
    Repeater {
        model: 4

        Rectangle {
            width: 18
            height: 2
            color: root.clockColor

            x: index % 2 === 0 ? 12 : root.width - 30
            y: index < 2 ? 12 : root.height - 14
        }
    }
}
