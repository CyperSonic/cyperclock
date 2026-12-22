import QtQuick 2.15

QtObject {
    id: root

    property string activeTheme: "RoyalGold"

    readonly property color accent:
        activeTheme === "Cyberpunk" ? "#00E5FF" :
        activeTheme === "GhostProtocol" ? "#DCEBFF" :
        activeTheme === "Matrix" ? "#00FF41" :
        "#E5C77A"

    readonly property color secondary:
        activeTheme === "Cyberpunk" ? "#FF00AA" :
        activeTheme === "GhostProtocol" ? "#8CA6C8" :
        activeTheme === "Matrix" ? "#008F11" :
        "#B89650"

    readonly property color textColor: "#F5F5F5"

    readonly property color backgroundColor: "transparent"
}
