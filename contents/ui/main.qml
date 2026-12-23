import QtQuick
import QtQuick.Layouts
import org.kde.plasma.plasmoid
import "core"

PlasmoidItem {
    id: root


    width: 420
    height: 520

    property string currentTime: ""
    property string currentDate: ""

    PerformanceManager {
        id: performanceManager
    }

    function updateClock() {
        var now = new Date()
        var format

        if (plasmoid.configuration.use24HourFormat) {
            format = plasmoid.configuration.showSeconds
                ? "hh:mm:ss" : "hh:mm"
        } else {
            format = plasmoid.configuration.showSeconds
                ? "h:mm:ss AP" : "h:mm AP"
        }

        currentTime = Qt.formatTime(now, format)
        currentDate = Qt.formatDate(now, "dddd, d MMMM yyyy")
    }

    Component.onCompleted: updateClock()

    Timer {
        interval: performanceManager.effectiveUpdateInterval
        running: true
        repeat: true
        onTriggered: root.updateClock()
    }

    preferredRepresentation: fullRepresentation

    fullRepresentation: Item {
        Layout.minimumWidth: 420
        Layout.minimumHeight: 520

        Dashboard {
            anchors.fill: parent

            timeText: root.currentTime
            dateText: root.currentDate

            clockFace: plasmoid.configuration.clockFace
            showDate: plasmoid.configuration.showDate
            clockFontSize: plasmoid.configuration.clockFontSize
            clockColor: plasmoid.configuration.clockColor
            backgroundOpacity: plasmoid.configuration.backgroundOpacity
            systemMonitorInterval: performanceManager.systemMonitorInterval
            activeTheme: plasmoid.configuration.activeTheme
            glowIntensity: plasmoid.configuration.glowIntensity
            useCustomColors: plasmoid.configuration.useCustomColors
            customAccentColor: plasmoid.configuration.customAccentColor
            customSecondaryColor: plasmoid.configuration.customSecondaryColor
        }
    }
}
