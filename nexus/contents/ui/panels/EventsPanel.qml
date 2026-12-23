import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

ColumnLayout {
    anchors.fill: parent
    spacing: 10

    Label {
        text: "SYSTEM EVENT FEED"
        color: "#00E5FF"
        font.bold: true
        font.pixelSize: 12
    }

    Label {
        text: "System events and resource alerts will appear here."
        color: "#8194A8"
        wrapMode: Text.WordWrap
    }
}
