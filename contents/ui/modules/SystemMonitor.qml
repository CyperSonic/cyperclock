import QtQuick 2.15
import org.kde.plasma.core 2.0 as PlasmaCore

Item {
    id: root

    property real cpuUsage: 0
    property real ramUsage: 0
    property real temperature: -1
    property int uptime: 0
    property bool available: false

    readonly property string monitorCommand:
        "python3 " + decodeURIComponent(
            Qt.resolvedUrl("../../code/system_monitor.py").toString().replace("file://", "")
        )

    PlasmaCore.DataSource {
        id: monitorSource
        engine: "executable"

        onNewData: function(sourceName, data) {
            if (data["exit code"] !== 0 || !data.stdout)
                return

            try {
                var result = JSON.parse(data.stdout)

                root.cpuUsage = result.cpu_percent
                root.ramUsage = result.memory.usage_percent
                root.temperature = result.temperature_c
                root.uptime = result.uptime_seconds
                root.available = true
            } catch (error) {
                console.log("System monitor parsing error:", error)
            }
        }
    }

    function refresh() {
        monitorSource.disconnectSource(monitorCommand)
        monitorSource.connectSource(monitorCommand)
    }

    Component.onCompleted: refresh()

    Timer {
        interval: 3000
        running: true
        repeat: true
        onTriggered: root.refresh()
    }

    Component.onDestruction: {
        monitorSource.disconnectSource(monitorCommand)
    }
}
