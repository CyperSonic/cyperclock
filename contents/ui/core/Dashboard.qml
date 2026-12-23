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
    property int systemMonitorInterval: 2000
    property string activeTheme: "RoyalGold"
    property int glowIntensity: 100
    property bool useCustomColors: false
    property color customAccentColor: "#00E5FF"
    property color customSecondaryColor: "#E5C77A"

    implicitWidth: 420
    implicitHeight: 520

    ThemeManager {
        id: themeManager
        activeTheme: root.activeTheme
        glowIntensity: root.glowIntensity
        useCustomColors: root.useCustomColors
        customAccentColor: root.customAccentColor
        customSecondaryColor: root.customSecondaryColor
    }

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

    Binding {
        target: faceLoader.item
        property: "themeAccent"
        value: themeManager.accent
    }

    Binding {
        target: faceLoader.item
        property: "themeSecondary"
        value: themeManager.secondary
    }

    Binding {
        target: faceLoader.item
        property: "glowIntensity"
        value: themeManager.glowIntensity
    }

    Binding {
        target: faceLoader.item
        property: "systemMonitorInterval"
        value: root.systemMonitorInterval
    }
}
