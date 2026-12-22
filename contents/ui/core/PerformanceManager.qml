import QtQuick 2.15

QtObject {
    id: root

    property bool performanceMode: true
    property bool backgroundUpdates: false

    property int normalUpdateInterval: 1000
    property int idleUpdateInterval: 3000
    property int systemMonitorInterval: 2000

    readonly property int effectiveUpdateInterval:
        backgroundUpdates ? idleUpdateInterval : normalUpdateInterval
}
