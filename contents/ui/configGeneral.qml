
import QtQuick 2.0
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15
import org.kde.plasma.plasmoid 2.0

ColumnLayout {
    spacing: 16

    CheckBox {
        text: i18n("Use 24-hour format")
        checked: plasmoid.configuration.use24HourFormat

        onToggled: {
            plasmoid.configuration.use24HourFormat = checked
        }
    }

    CheckBox {
        text: i18n("Show seconds")
        checked: plasmoid.configuration.showSeconds

        onToggled: {
            plasmoid.configuration.showSeconds = checked
        }
    }

    CheckBox {
        text: i18n("Show date")
        checked: plasmoid.configuration.showDate

        onToggled: {
            plasmoid.configuration.showDate = checked
        }
    }

    Label {
        text: i18n("Clock size: %1 px", plasmoid.configuration.clockFontSize)
    }

    Slider {
        Layout.fillWidth: true
        from: 32
        to: 72
        stepSize: 1
        value: plasmoid.configuration.clockFontSize

        onMoved: {
            plasmoid.configuration.clockFontSize = Math.round(value)
        }
    }

    Label {
        text: i18n("Background opacity: %1%", plasmoid.configuration.backgroundOpacity)
    }

    Slider {
        Layout.fillWidth: true
        from: 0
        to: 100
        stepSize: 1
        value: plasmoid.configuration.backgroundOpacity

        onMoved: {
            plasmoid.configuration.backgroundOpacity = Math.round(value)
        }
    }
    Label {
    text: i18n("Clock colour")
}

ComboBox {
    id: clockColorSelector

    Layout.fillWidth: true

    model: [
        { text: "Royal Gold", color: "#E5C77A" },
        { text: "Ice Blue", color: "#83CFFF" },
        { text: "Emerald Green", color: "#75D6A0" },
        { text: "Crimson Red", color: "#FF8585" }
    ]

    textRole: "text"
    valueRole: "color"

    Component.onCompleted: {
        currentIndex = indexOfValue(plasmoid.configuration.clockColor)

        if (currentIndex < 0) {
            currentIndex = 0
        }
    }

    onActivated: {
        plasmoid.configuration.clockColor = currentValue
    }
}

    Label {
        text: i18n("Clock face")
    }

    ComboBox {
        id: clockFaceSelector
        Layout.fillWidth: true

        model: [
            { text: "Royal Digital", value: "RoyalDigital" },
            { text: "Classic Analog", value: "ClassicAnalog" },
            { text: "Flip Clock", value: "FlipClock" },
            { text: "Minimal Digital", value: "MinimalDigital" },
            { text: "Cyberpunk", value: "Cyberpunk" },
            { text: "LED Digital", value: "LedDigital" },
            { text: "Chronos Core", value: "ChronosCore" }
        ]

        textRole: "text"
        valueRole: "value"

        Component.onCompleted: {
            var selected = indexOfValue(plasmoid.configuration.clockFace)
            currentIndex = selected >= 0 ? selected : 0
        }

        onActivated: {
            plasmoid.configuration.clockFace = currentValue
        }
    }


    Label {
        text: i18n("Visual theme")
    }

    ComboBox {
        id: themeSelector
        Layout.fillWidth: true

        model: [
            { text: "Royal Gold", value: "RoyalGold" },
            { text: "Cyberpunk", value: "Cyberpunk" },
            { text: "Matrix", value: "Matrix" },
            { text: "Ghost Protocol", value: "GhostProtocol" }
        ]

        textRole: "text"
        valueRole: "value"

        Component.onCompleted: {
            var selected = indexOfValue(plasmoid.configuration.activeTheme)
            currentIndex = selected >= 0 ? selected : 0
        }

        onActivated: {
            plasmoid.configuration.activeTheme = currentValue
        }
    }

    Label {
        text: i18n("Glow intensity: %1%", plasmoid.configuration.glowIntensity)
    }

    Slider {
        Layout.fillWidth: true
        from: 0
        to: 100
        stepSize: 1
        value: plasmoid.configuration.glowIntensity

        onMoved: {
            plasmoid.configuration.glowIntensity = Math.round(value)
        }
    }

    Label {
        text: i18n("Custom Colours")
        font.bold: true
    }

    CheckBox {
        text: i18n("Use custom colours")
        checked: plasmoid.configuration.useCustomColors

        onToggled: {
            plasmoid.configuration.useCustomColors = checked
        }
    }

    Label {
        text: i18n("Accent colour (hex)")
    }

    TextField {
        id: customAccentInput
        Layout.fillWidth: true
        enabled: plasmoid.configuration.useCustomColors
        text: plasmoid.configuration.customAccentColor
        placeholderText: "#00E5FF"

        validator: RegExpValidator {
            regExp: /^#[0-9A-Fa-f]{6}$/
        }

        onEditingFinished: {
            if (acceptableInput) {
                plasmoid.configuration.customAccentColor = text
            }
        }
    }

    Label {
        text: i18n("Secondary colour (hex)")
    }

    TextField {
        id: customSecondaryInput
        Layout.fillWidth: true
        enabled: plasmoid.configuration.useCustomColors
        text: plasmoid.configuration.customSecondaryColor
        placeholderText: "#E5C77A"

        validator: RegExpValidator {
            regExp: /^#[0-9A-Fa-f]{6}$/
        }

        onEditingFinished: {
            if (acceptableInput) {
                plasmoid.configuration.customSecondaryColor = text
            }
        }
    }

}
