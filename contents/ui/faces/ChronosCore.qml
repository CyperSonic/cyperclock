import QtQuick 2.15

Item {
    id: root

    property string timeText: "00:00:00"
    property string dateText: ""
    property bool showDate: true
    property int clockFontSize: 48
    property color clockColor: "#E5C77A"
    property real backgroundOpacity: 0

    implicitWidth: 360
    implicitHeight: 250

    Item {
        id: clock
        width: 210
        height: 210
        anchors.horizontalCenter: parent.horizontalCenter
        y: 0

        Rectangle {
            anchors.centerIn: parent
            width: 204
            height: 204
            radius: width / 2
            color: "transparent"
            border.width: 1
            border.color: Qt.rgba(root.clockColor.r, root.clockColor.g, root.clockColor.b, 0.30)
        }

        Rectangle {
            anchors.centerIn: parent
            width: 178
            height: 178
            radius: width / 2
            color: "transparent"
            border.width: 1
            border.color: Qt.rgba(root.clockColor.r, root.clockColor.g, root.clockColor.b, 0.18)
        }

        Item {
            id: rotatingRing
            anchors.fill: parent

            Rectangle {
                anchors.centerIn: parent
                width: 190
                height: 190
                radius: width / 2
                color: "transparent"
                border.width: 2
                border.color: Qt.rgba(root.clockColor.r, root.clockColor.g, root.clockColor.b, 0.65)
            }

            Rectangle {
                anchors.horizontalCenter: parent.horizontalCenter
                y: 7
                width: 7
                height: 7
                radius: 4
                color: root.clockColor
            }

            RotationAnimation {
                target: rotatingRing
                property: "rotation"
                from: 0
                to: 360
                duration: 30000
                loops: Animation.Infinite
                running: true
            }
        }

        Canvas {
            id: progressRing
            anchors.fill: parent

            onPaint: {
                var ctx = getContext("2d")
                ctx.reset()

                var seconds = 0
                var parts = root.timeText.split(":")
                if (parts.length >= 3)
                    seconds = parseInt(parts[parts.length - 1]) || 0

                var angle = (seconds / 60) * Math.PI * 2

                ctx.beginPath()
                ctx.arc(width / 2, height / 2, 99,
                        -Math.PI / 2, -Math.PI / 2 + angle, false)
                ctx.strokeStyle = root.clockColor
                ctx.lineWidth = 3
                ctx.lineCap = "round"
                ctx.stroke()
            }

            Connections {
                target: root
                function onTimeTextChanged() {
                    progressRing.requestPaint()
                }
            }
        }

        Column {
            anchors.centerIn: parent
            spacing: 5

            Text {
                anchors.horizontalCenter: parent.horizontalCenter
                text: "CHRONOS CORE"
                color: root.clockColor
                font.pixelSize: 9
                font.letterSpacing: 3
            }

            Text {
                anchors.horizontalCenter: parent.horizontalCenter
                text: root.timeText
                color: root.clockColor
                font.pixelSize: Math.min(root.clockFontSize, 34)
                font.weight: Font.DemiBold
                font.family: "Monospace"
            }

            Text {
                anchors.horizontalCenter: parent.horizontalCenter
                text: "SYSTEM TIME"
                color: "#999999"
                font.pixelSize: 8
                font.letterSpacing: 2
            }
        }
    }

    Text {
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.top: clock.bottom
        anchors.topMargin: 5
        text: root.dateText
        visible: root.showDate
        color: "#D5D5D5"
        font.pixelSize: 12
    }
}
