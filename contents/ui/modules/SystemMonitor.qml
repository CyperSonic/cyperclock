import QtQuick
import org.kde.plasma.plasma5support as Plasma5Support

Item {
    id: root

    property real cpuUsage: 0
    property real ramUsage: 0
    property real diskUsage: 0
    property real diskUsed: 0
    property real diskTotal: 0
    property real temperature: -1
    property int uptime: 0
    property var cpuHistory: []
    property bool available: false
    property int refreshInterval: 3000

    readonly property string monitorCommand:
        "python3 " + decodeURIComponent(
            Qt.resolvedUrl("../../code/system_monitor.py").toString().replace("file://", "")
        )

    Plasma5Support.DataSource {
        id: monitorSource
        engine: "executable"

        onNewData: function(sourceName, data) {
            if (data["exit code"] !== 0 || !data.stdout)
                return

            try {
                var result = JSON.parse(data.stdout)

                root.cpuUsage = result.cpu_percent

                if (result.cpu_percent !== null) {
                    var history = root.cpuHistory.slice()
                    history.push(result.cpu_percent)
                    if (history.length > 30)
                        history.shift()
                    root.cpuHistory = history
                }
                root.ramUsage = result.memory.usage_percent
                root.diskUsage = result.disk.usage_percent
                root.diskUsed = result.disk.used_gb
                root.diskTotal = result.disk.total_gb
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
        interval: root.refreshInterval
        running: true
        repeat: true
        onTriggered: root.refresh()
    }

    Component.onDestruction: {
        monitorSource.disconnectSource(monitorCommand)
    }
}
