
import QtQuick 2.15
import QtQuick.Layouts 1.15

Item {
    id: root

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

    implicitWidth: 360
    implicitHeight: 170


    Column {
        anchors.centerIn: parent
        spacing: 10

        Text {
            anchors.horizontalCenter: parent.horizontalCenter

            text: root.timeText
            color: root.clockColor

            font.pixelSize: root.clockFontSize
            font.weight: Font.Light

            renderType: Text.NativeRendering
        }

        Text {
            anchors.horizontalCenter: parent.horizontalCenter

            text: root.showDate ? root.dateText : ""
            visible: root.showDate

            color: "#B8B8B8"
            font.pixelSize: 14
            font.weight: Font.Normal

            renderType: Text.NativeRendering
        }
    }
}
