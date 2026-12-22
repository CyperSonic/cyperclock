import QtQuick 2.15

QtObject {
    id: root

    property bool animationsEnabled: true
    property bool reducedMotion: false
    property bool idleMode: false

    property real intensity: 1.0

    readonly property int duration:
        !animationsEnabled || reducedMotion ? 0 :
        idleMode ? 1200 : 600

    readonly property real effectiveIntensity:
        !animationsEnabled || reducedMotion ? 0 :
        idleMode ? intensity * 0.25 : intensity
}
