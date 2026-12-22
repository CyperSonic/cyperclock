import QtQuick 2.15

Item {
    id: root

    property var values: []
    property color lineColor: "#00E5FF"

    implicitWidth: 230
    implicitHeight: 55

    Canvas {
        id: graph
        anchors.fill: parent

        onPaint: {
            var ctx = getContext("2d")
            ctx.reset()

            ctx.strokeStyle = "#334455"
            ctx.lineWidth = 1

            for (var i = 1; i < 4; i++) {
                var y = height * i / 4
                ctx.beginPath()
                ctx.moveTo(0, y)
                ctx.lineTo(width, y)
                ctx.stroke()
            }

            if (root.values.length < 2)
                return

            ctx.beginPath()

            for (var j = 0; j < root.values.length; j++) {
                var x = j * width / 29
                var value = Math.max(0, Math.min(100, root.values[j]))
                var py = height - (value / 100) * height

                if (j === 0)
                    ctx.moveTo(x, py)
                else
                    ctx.lineTo(x, py)
            }

            ctx.strokeStyle = root.lineColor
            ctx.lineWidth = 2
            ctx.stroke()
        }

        Connections {
            target: root
            function onValuesChanged() {
                graph.requestPaint()
            }
        }

        Component.onCompleted: requestPaint()
    }
}
