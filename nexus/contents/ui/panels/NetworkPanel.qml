import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

ColumnLayout {
    anchors.fill: parent
    spacing: 10

    Label {
        text: "NETWORK INTELLIGENCE"
        color: "#00E5FF"
        font.bold: true
        font.pixelSize: 12
    }

    Label {
        text: "Network interfaces and live traffic will appear here."
        color: "#8194A8"
        wrapMode: Text.WordWrap
    }
}
