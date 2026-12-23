
import QtQuick 2.15

Item {
    id: root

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
    implicitHeight: 230


    Item {
        id: clockFace

        width: 160
        height: 160

        anchors.horizontalCenter: parent.horizontalCenter
        anchors.top: parent.top
        anchors.topMargin: 15

        property date now: new Date()

        Timer {
            interval: 1000
            running: true
            repeat: true
            onTriggered: clockFace.now = new Date()
        }

        // Clock dial
        Rectangle {
            anchors.fill: parent
            radius: width / 2

            color: "#2217191E"
            border.color: root.clockColor
            border.width: 2
        }

        // Hour markers
        Repeater {
            model: 12

            Rectangle {
                width: 3
                height: 10
                radius: 2

                color: root.clockColor

                x: clockFace.width / 2 - width / 2
                y: 7

                transform: Rotation {
                    origin.x: width / 2
                    origin.y: clockFace.height / 2 - 7
                    angle: index * 30
                }
            }
        }

        // Hour hand
        Rectangle {
            width: 5
            height: 43
            radius: 3

            color: root.clockColor

            anchors.horizontalCenter: parent.horizontalCenter
            anchors.bottom: parent.verticalCenter

            transform: Rotation {
                origin.x: 2.5
                origin.y: 43

                angle: (
                    clockFace.now.getHours() % 12 +
                    clockFace.now.getMinutes() / 60
                ) * 30
            }
        }

        // Minute hand
        Rectangle {
            width: 3
            height: 58
            radius: 2

            color: "#D5D5D5"

            anchors.horizontalCenter: parent.horizontalCenter
            anchors.bottom: parent.verticalCenter

            transform: Rotation {
                origin.x: 1.5
                origin.y: 58

                angle: (
                    clockFace.now.getMinutes() +
                    clockFace.now.getSeconds() / 60
                ) * 6
            }
        }

        // Second hand
        Rectangle {
            width: 1.5
            height: 68
            radius: 1

            color: "#FF8585"

            anchors.horizontalCenter: parent.horizontalCenter
            anchors.bottom: parent.verticalCenter

            transform: Rotation {
                origin.x: 0.75
                origin.y: 68

                angle: clockFace.now.getSeconds() * 6
            }
        }

        // Centre pin
        Rectangle {
            width: 10
            height: 10
            radius: 5

            anchors.centerIn: parent
            color: root.clockColor
        }
    }

    Text {
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 12

        text: root.showDate ? root.dateText : root.timeText

        color: "#D5D5D5"
        font.pixelSize: 13
    }
}
