
import QtQuick 2.15
import QtQuick.Layouts 1.15

Item {
    id: root

    // Shared properties supplied by main.qml
    property string timeText: "00:00:00"
    property string dateText: ""
    property bool showDate: true
    property int clockFontSize: 48
    property color clockColor: "#E5C77A"
    property real backgroundOpacity: 20
    property int systemMonitorInterval: 2000
    property color themeAccent: "#00E5FF"
    property color themeSecondary: "#E5C77A"
    property int glowIntensity: 100

    implicitWidth: 360
    implicitHeight: 170

    Rectangle {
        id: panel

        anchors.fill: parent
        radius: 20
        color: "transparent"


        // Gold top accent
        Rectangle {
            anchors.top: parent.top
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.topMargin: 1

            width: 110
            height: 2
            radius: 2

        }

        Column {
            anchors.centerIn: parent
            spacing: 14

            // Digital clock
            Text {
                anchors.horizontalCenter: parent.horizontalCenter

                text: root.timeText
                color: root.clockColor

                font.pixelSize: root.clockFontSize
                font.weight: Font.DemiBold

                renderType: Text.NativeRendering
            }

            // Gold separator
            Rectangle {
                width: 180
                height: 1

                anchors.horizontalCenter: parent.horizontalCenter

            }

            // Date
            Text {
                anchors.horizontalCenter: parent.horizontalCenter

                text: root.dateText
                color: "#D5D5D5"
                visible: root.showDate


                font.pixelSize: 14
                font.weight: Font.Normal
            }
        }
    }
}
