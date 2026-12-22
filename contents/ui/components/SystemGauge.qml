import QtQuick 2.15

Item {
    id: root

    property string label: "CPU"
    property real value: 0
    property color gaugeColor: "#00E5FF"

    width: 82
    height: 82

    Canvas {
        id: gaugeCanvas
        anchors.fill: parent

        onPaint: {
            var ctx = getContext("2d")
            ctx.reset()

            var cx = width / 2
            var cy = height / 2
            var start = -Math.PI / 2
            var end = start + (Math.max(0, Math.min(100, root.value)) / 100) * Math.PI * 2

            ctx.beginPath()
            ctx.arc(cx, cy, 34, 0, Math.PI * 2)
            ctx.strokeStyle = "#334455"
            ctx.lineWidth = 4
            ctx.stroke()

            ctx.beginPath()
            ctx.arc(cx, cy, 34, start, end)
            ctx.strokeStyle = root.gaugeColor
            ctx.lineWidth = 4
            ctx.lineCap = "round"
            ctx.stroke()
        }

        Connections {
            target: root
            function onValueChanged() {
                gaugeCanvas.requestPaint()
            }
            function onGaugeColorChanged() {
                gaugeCanvas.requestPaint()
            }
        }

        Component.onCompleted: requestPaint()
    }

    Column {
        anchors.centerIn: parent
        spacing: 2

        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            text: Math.round(root.value) + "%"
            color: root.gaugeColor
            font.pixelSize: 17
            font.bold: true
            font.family: "Monospace"
        }

        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            text: root.label
            color: "#BBBBBB"
            font.pixelSize: 9
            font.letterSpacing: 1
        }
    }
}
