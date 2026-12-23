
import QtQuick 2.15
import QtQuick.Layouts 1.15

Item {
    id: root

    property string timeText: "00:00:00"
    property string dateText: ""
    property bool showDate: true
    property int clockFontSize: 48
    property color clockColor: "#FF4545"
    property real backgroundOpacity: 20
    property int systemMonitorInterval: 2000
    property color themeAccent: "#00E5FF"
    property color themeSecondary: "#E5C77A"
    property int glowIntensity: 100

    implicitWidth: 360
    implicitHeight: 170


    Column {
        anchors.centerIn: parent
        spacing: 12

        Text {
            anchors.horizontalCenter: parent.horizontalCenter

            text: "DIGITAL TIME"
            color: "#777777"

            font.pixelSize: 10
            font.bold: true
            font.letterSpacing: 3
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

        Text {
            anchors.horizontalCenter: parent.horizontalCenter

            text: root.showDate ? root.dateText : ""

            visible: root.showDate

            color: "#999999"
            font.pixelSize: 12
            font.family: "Monospace"
        }
    }
}