import QtQuick 2.15
import QtQuick.Layouts 1.15

Item {
    id: root

    property string timeText: ""
    property string dateText: ""

    property string clockFace: "RoyalDigital"
    property bool showDate: true
    property int clockFontSize: 48
    property color clockColor: "#E5C77A"
    property real backgroundOpacity: 20

    implicitWidth: 420
    implicitHeight: 520

    Loader {
        id: faceLoader
        anchors.fill: parent

        source: Qt.resolvedUrl("../faces/" + root.clockFace + ".qml")
    }

    Binding {
        target: faceLoader.item
        property: "timeText"
        value: root.timeText
    }

    Binding {
        target: faceLoader.item
        property: "dateText"
        value: root.dateText
    }

    Binding {
        target: faceLoader.item
        property: "showDate"
        value: root.showDate
    }

    Binding {
        target: faceLoader.item
        property: "clockFontSize"
        value: root.clockFontSize
    }

    Binding {
        target: faceLoader.item
        property: "clockColor"
        value: root.clockColor
    }

    Binding {
        target: faceLoader.item
        property: "backgroundOpacity"
        value: root.backgroundOpacity
    }
}
