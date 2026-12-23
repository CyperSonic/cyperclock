import QtQuick 2.15
import "../components"
import "../modules"
import "../core"

Item {
    id: root

    AnimationManager {
        id: animationManager
    }

    property string timeText: "00:00:00"
    property string dateText: ""
    property bool showDate: true
    property int clockFontSize: 48
    property color clockColor: "#E5C77A"
    property real backgroundOpacity: 0
    property int systemMonitorInterval: 2000
    property color themeAccent: "#00E5FF"
    property color themeSecondary: "#E5C77A"
    property int glowIntensity: 100

    implicitWidth: 420
    implicitHeight: 520

    Item {
        id: clock
        width: 240
        height: 240
        anchors.horizontalCenter: parent.horizontalCenter
        y: 0

        Rectangle {
            anchors.centerIn: parent
            width: 232
            height: 232
            radius: width / 2
            color: "transparent"
            border.width: 1
            border.color: Qt.rgba(root.themeAccent.r, root.themeAccent.g, root.themeAccent.b, 0.34)
        }

        Rectangle {
            anchors.centerIn: parent
            width: 208
            height: 208
            radius: width / 2
            color: "transparent"
            border.width: 1
            border.color: Qt.rgba(root.themeSecondary.r, root.themeSecondary.g, root.themeSecondary.b, 0.34)
        }

        Item {
            id: rotatingRing
            anchors.fill: parent
            opacity: root.glowIntensity / 100.0

            Rectangle {
                anchors.centerIn: parent
                width: 220
                height: 220
                radius: width / 2
                color: "transparent"
                border.width: 2
                border.color: root.themeAccent
            }

            Rectangle {
                anchors.horizontalCenter: parent.horizontalCenter
                y: 10
                width: 7
                height: 7
                radius: 4
                color: root.themeAccent
            }

            RotationAnimation {
                target: rotatingRing
                property: "rotation"
                from: 0
                to: 360
                duration: 30000
                loops: Animation.Infinite
                running: animationManager.animationsEnabled && !animationManager.reducedMotion
            }
        }

        Repeater {
            model: 60

            delegate: Item {
                width: 240
                height: 240
                rotation: index * 6

                Rectangle {
                    anchors.horizontalCenter: parent.horizontalCenter
                    y: 5
                    width: index % 5 === 0 ? 2 : 1
                    height: index % 5 === 0 ? 9 : 4
                    color: index % 5 === 0 ? root.themeAccent : Qt.rgba(root.themeAccent.r, root.themeAccent.g, root.themeAccent.b, 0.4)
                    opacity: index % 5 === 0 ? 0.9 : 0.5
                }
            }
        }

        Item {
            id: secondOrbit
            anchors.fill: parent
            opacity: root.glowIntensity / 100.0

            Rectangle {
                x: 116
                y: 20
                width: 5
                height: 5
                radius: 3
                color: root.themeSecondary
            }

            RotationAnimation {
                target: secondOrbit
                property: "rotation"
                from: 0
                to: -360
                duration: 45000
                loops: Animation.Infinite
                running: animationManager.animationsEnabled && !animationManager.reducedMotion
            }
        }

        Canvas {
            id: progressRing
            anchors.fill: parent

            onPaint: {
                var ctx = getContext("2d")
                ctx.reset()

                var parts = root.timeText.split(":")
                var seconds = parts.length >= 3
                    ? (parseInt(parts[parts.length - 1]) || 0) : 0

                var angle = (seconds / 60) * Math.PI * 2

                ctx.beginPath()
                ctx.arc(width / 2, height / 2, 114,
                        -Math.PI / 2, -Math.PI / 2 + angle, false)
                ctx.strokeStyle = root.themeAccent.toString()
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
            spacing: 6

            Text {
                anchors.horizontalCenter: parent.horizontalCenter
                text: "CHRONOS CORE"
                color: root.themeAccent
                font.pixelSize: 10
                font.letterSpacing: 3
            }

            Text {
                anchors.horizontalCenter: parent.horizontalCenter
                text: root.timeText
                color: root.clockColor
                font.pixelSize: Math.min(root.clockFontSize, 40)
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

    SystemMonitor {
        id: systemMonitor
        width: parent.width
        height: 20
        refreshInterval: root.systemMonitorInterval
        anchors.top: clock.bottom
        anchors.topMargin: 20
    }

    Row {
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.top: systemMonitor.bottom
        anchors.topMargin: 4
        spacing: 24

        SystemGauge {
            label: "CPU"
            value: systemMonitor.cpuUsage
            gaugeColor: root.themeAccent
        }

        SystemGauge {
            label: "RAM"
            value: systemMonitor.ramUsage
            gaugeColor: root.themeSecondary
        }

        Column {
            anchors.verticalCenter: parent.verticalCenter
            spacing: 5

            Text {
                text: systemMonitor.temperature >= 0
                    ? systemMonitor.temperature.toFixed(0) + "°C"
                    : "--°C"
                color: root.themeAccent
                font.pixelSize: 15
                font.bold: true
            }

            Text {
                text: "TEMP"
                color: "#BBBBBB"
                font.pixelSize: 9
                font.letterSpacing: 1
            }
        }
    }

    Rectangle {
        id: systemPanel
        width: 340
        height: 200
        radius: 14
        color: "#F00D1722"
        border.width: 1
        border.color: Qt.rgba(root.themeAccent.r, root.themeAccent.g, root.themeAccent.b, 0.34)

        anchors.horizontalCenter: parent.horizontalCenter
        anchors.top: systemMonitor.bottom
        anchors.topMargin: 115

        Column {
            anchors.fill: parent
            anchors.margins: 18
            spacing: 16

            Text {
                text: "SYSTEM INTELLIGENCE"
                color: root.themeAccent
                font.pixelSize: 11
                font.bold: true
                font.letterSpacing: 2
            }

            CPUHistory {
                id: cpuGraph
                width: parent.width
                height: 60
                values: systemMonitor.cpuHistory
            }

            Row {
                width: parent.width

                Text {
                    width: parent.width
                    horizontalAlignment: Text.AlignRight
                    text: "UPTIME  " +
                        Math.floor(systemMonitor.uptime / 3600) + "H " +
                        Math.floor((systemMonitor.uptime % 3600) / 60) + "M"
                    color: root.themeSecondary
                    font.pixelSize: 10
                    font.family: "Monospace"
                }
            }

            Column {
                width: parent.width
                spacing: 8

                Row {
                    width: parent.width

                    Text {
                        text: "DISK USAGE"
                        color: "#AFC1D0"
                        font.pixelSize: 8
                        font.letterSpacing: 1
                    }

                    Text {
                        width: 115
                        horizontalAlignment: Text.AlignRight
                        text: systemMonitor.diskUsed.toFixed(1) +
                            " / " + systemMonitor.diskTotal.toFixed(1) + " GB"
                        color: root.themeSecondary
                        font.pixelSize: 9
                        font.family: "Monospace"
                    }
                }

                Rectangle {
                    width: parent.width
                    height: 5
                    radius: 3
                    color: "#354555"

                    Rectangle {
                        width: parent.width *
                            Math.max(0, Math.min(100, systemMonitor.diskUsage)) / 100
                        height: parent.height
                        radius: 3
                        color: root.themeAccent
                    }
                }
            }
        }
    }

    Text {
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.top: clock.bottom
        anchors.topMargin: 2
        text: root.dateText
        visible: root.showDate
        color: "#D5D5D5"
        font.pixelSize: 12
    }
}
