import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import org.kde.plasma.plasmoid

PlasmoidItem {
    id: root

    preferredRepresentation: fullRepresentation

    Layout.minimumWidth: 420
    Layout.minimumHeight: 480
    Layout.preferredWidth: 480
    Layout.preferredHeight: 560

    property int activePanel: 0

    fullRepresentation: Item {
        anchors.fill: parent

        Rectangle {
            anchors.fill: parent
            radius: 18
            color: "#10151F"
            border.color: "#00E5FF"
            border.width: 1

            ColumnLayout {
                anchors.fill: parent
                anchors.margins: 20
                spacing: 14

                RowLayout {
                    Layout.fillWidth: true

                    ColumnLayout {
                        spacing: 3

                        Label {
                            text: "NEXUS"
                            color: "#00E5FF"
                            font.pixelSize: 25
                            font.bold: true
                        }

                        Label {
                            text: "DESKTOP COMMAND CENTRE"
                            color: "#8194A8"
                            font.pixelSize: 9
                            font.letterSpacing: 2
                        }
                    }

                    Item {
                        Layout.fillWidth: true
                    }

                    Rectangle {
                        width: 9
                        height: 9
                        radius: 5
                        color: "#00E676"
                    }

                    Label {
                        text: "ONLINE"
                        color: "#00E676"
                        font.pixelSize: 10
                        font.bold: true
                    }
                }

                Rectangle {
                    Layout.fillWidth: true
                    height: 1
                    color: "#293746"
                }

                Label {
                    text: "SYSTEM OVERVIEW"
                    color: "#E5C77A"
                    font.pixelSize: 11
                    font.bold: true
                    font.letterSpacing: 1.5
                }

                GridLayout {
                    Layout.fillWidth: true
                    columns: 2
                    rowSpacing: 12
                    columnSpacing: 12

                    Repeater {
                        model: [
                            { name: "PROCESSOR", value: "--", unit: "%" },
                            { name: "MEMORY", value: "--", unit: "%" },
                            { name: "STORAGE", value: "--", unit: "%" },
                            { name: "NETWORK", value: "OFFLINE", unit: "" }
                        ]

                        Rectangle {
                            required property var modelData

                            Layout.fillWidth: true
                            Layout.preferredHeight: 76

                            radius: 12
                            color: "#182331"
                            border.color: "#304457"
                            border.width: 1

                            ColumnLayout {
                                anchors.fill: parent
                                anchors.margins: 12
                                spacing: 6

                                Label {
                                    text: modelData.name
                                    color: "#8194A8"
                                    font.pixelSize: 9
                                    font.bold: true
                                }

                                Label {
                                    text: modelData.value + modelData.unit
                                    color: "#F5F7FA"
                                    font.pixelSize: 18
                                    font.bold: true
                                }
                            }
                        }
                    }
                }

                Rectangle {
                    Layout.fillWidth: true
                    height: 1
                    color: "#293746"
                }

                Label {
                    text: "SYSTEM INTELLIGENCE"
                    color: "#E5C77A"
                    font.pixelSize: 11
                    font.bold: true
                    font.letterSpacing: 1.5
                }

                RowLayout {
                    Layout.fillWidth: true
                    spacing: 5

                    Repeater {
                        model: ["OVERVIEW", "PROCESSES", "NETWORK", "EVENTS"]

                        Button {
                            required property int index
                            required property string modelData

                            Layout.fillWidth: true
                            Layout.preferredHeight: 34

                            text: modelData
                            font.pixelSize: 8

                            onClicked: root.activePanel = index

                            background: Rectangle {
                                radius: 6
                                color: root.activePanel === index
                                    ? "#164052" : "#182331"
                                border.color: root.activePanel === index
                                    ? "#00E5FF" : "#304457"
                                border.width: 1
                            }

                            contentItem: Text {
                                text: parent.text
                                color: root.activePanel === index
                                    ? "#00E5FF" : "#8194A8"
                                font: parent.font
                                horizontalAlignment: Text.AlignHCenter
                                verticalAlignment: Text.AlignVCenter
                            }
                        }
                    }
                }

                Rectangle {
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    Layout.minimumHeight: 90

                    radius: 10
                    color: "#141E2A"
                    border.color: "#293746"
                    border.width: 1

                    StackLayout {
                        anchors.fill: parent
                        anchors.margins: 14

                        currentIndex: root.activePanel

                        OverviewPanel {}
                        ProcessesPanel {}
                        NetworkPanel {}
                        EventsPanel {}
                    }
                }

                Label {
                    text: "CYPERSONIC  /  NEXUS SYSTEMS"
                    color: "#536779"
                    font.pixelSize: 8
                    Layout.alignment: Qt.AlignHCenter
                }
            }
        }
    }
}
