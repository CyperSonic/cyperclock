import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

ColumnLayout {
    anchors.fill: parent
    spacing: 10

    Label {
        text: "OVERVIEW"
        color: "#00E5FF"
        font.bold: true
        font.pixelSize: 12
    }

    Label {
        text: "Your system overview is always visible in the dashboard above."
        color: "#8194A8"
        wrapMode: Text.WordWrap
    }
}
