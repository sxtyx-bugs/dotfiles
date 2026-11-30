import QtQuick

Item {
    id: root

    required property var lock

    Center {
        anchors.fill: parent
        lock: root.lock
    }
}
