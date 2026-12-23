
import QtQuick 2.15
import QtQuick.Layouts 1.15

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
    implicitHeight: 170


    Column {
        anchors.centerIn: parent
        spacing: 14

        Row {
            anchors.horizontalCenter: parent.horizontalCenter
            spacing: 5

            Repeater {
                model: root.timeText.split("")

                delegate: Item {
                    width: modelData === ":" ? 12 : 34
                    height: 65

                    Rectangle {
                        anchors.fill: parent
                        radius: 5

                        color: modelData === ":"
                            ? "transparent"
                            : "#252525"

                        border.color: "#444444"
                        border.width: modelData === ":" ? 0 : 1

                        Text {
                            anchors.centerIn: parent

                            text: modelData
                            color: root.clockColor

                            font.pixelSize: root.clockFontSize
                            font.bold: true

                            renderType: Text.NativeRendering
                        }

                        Rectangle {
                            visible: modelData !== ":"

                            width: parent.width
                            height: 1

                            anchors.verticalCenter: parent.verticalCenter

                            color: "#555555"
                        }
                    }
                }
            }
        }

        Text {
            anchors.horizontalCenter: parent.horizontalCenter

            text: root.showDate ? root.dateText : ""

            visible: root.showDate

            color: "#D5D5D5"
            font.pixelSize: 13
        }
    }
}
