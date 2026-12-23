import QtQuick 2.15

QtObject {
    id: root

    property string activeTheme: "RoyalGold"
    property int glowIntensity: 100

    property bool useCustomColors: false
    property color customAccentColor: "#00E5FF"
    property color customSecondaryColor: "#E5C77A"

    readonly property color accent:
        useCustomColors ? customAccentColor :
        activeTheme === "GhostProtocol" ? "#DCEBFF" :
        activeTheme === "Matrix" ? "#00FF41" :
        "#00E5FF"

    readonly property color secondary:
        useCustomColors ? customSecondaryColor :
        activeTheme === "Cyberpunk" ? "#FF00AA" :
        activeTheme === "GhostProtocol" ? "#8CA6C8" :
        activeTheme === "Matrix" ? "#008F11" :
        "#E5C77A"

    readonly property color textColor: "#F5F5F5"

    readonly property color backgroundColor: "transparent"
}
