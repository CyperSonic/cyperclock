import QtQuick 2.15

Item {
    id: root

    property url moduleSource: ""
    property bool moduleEnabled: true

    Loader {
        id: moduleLoader
        anchors.fill: parent

        active: root.moduleEnabled && root.moduleSource.toString() !== ""
        source: active ? root.moduleSource : ""
    }

    property alias moduleItem: moduleLoader.item
    property alias moduleStatus: moduleLoader.status
}
