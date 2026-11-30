import QtQuick
import QtQuick.Layouts
import QtQuick.Controls
import Quickshell
import Quickshell.Wayland
import Quickshell.Io

ShellRoot {
    id: root
    property bool drawerOpen: false

    IpcHandler {
        target: "drawer"
        function toggle() {
            root.drawerOpen = !root.drawerOpen
            if (root.drawerOpen) {
                searchInput.text = ""
                searchInput.forceActiveFocus()
            }
        }
    }

    PanelWindow {
        id: panel
        anchors {
            bottom: true
            left: true
            right: true
        }
        implicitHeight: 460
        color: "transparent"
        exclusionMode: ExclusionMode.Ignore
        WlrLayershell.layer: WlrLayer.Overlay
        WlrLayershell.keyboardFocus: root.drawerOpen ? WlrKeyboardFocus.Exclusive : WlrKeyboardFocus.None

        MouseArea {
            anchors.fill: parent
            enabled: root.drawerOpen
            onClicked: root.drawerOpen = false
        }

        Item {
            id: container
            anchors.bottom: parent.bottom
            anchors.horizontalCenter: parent.horizontalCenter
            width: 780
            height: root.drawerOpen ? 420 : 0
            clip: true

            Behavior on height {
                NumberAnimation {
                    duration: 380
                    easing.type: Easing.OutExpo
                }
            }

            MouseArea { anchors.fill: parent }

            Rectangle {
                id: bg
                anchors.fill: parent
                anchors.bottomMargin: -24
                radius: 28
                color: "#e614141e"
                border.color: "#26ffffff"
                border.width: 1
            }

            ColumnLayout {
                anchors.fill: parent
                anchors.margins: 24
                spacing: 18

                Rectangle {
                    Layout.fillWidth: true
                    height: 46
                    radius: 14
                    color: "#1affffff"

                    TextField {
                        id: searchInput
                        anchors.fill: parent
                        anchors.leftMargin: 16
                        anchors.rightMargin: 16
                        color: "#cdd6f4"
                        font.pixelSize: 15
                        placeholderText: "Search applications..."
                        placeholderTextColor: "#66cdd6f4"
                        background: Item {}
                        Keys.onEscapePressed: root.drawerOpen = false
                        Keys.onReturnPressed: {
                            if (appGrid.count > 0 && appGrid.currentItem) {
                                appGrid.currentItem.launchApp()
                            }
                        }
                    }
                }

                GridView {
                    id: appGrid
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    cellWidth: width / 5
                    cellHeight: 105
                    clip: true

                    model: ScriptModel {
                        values: DesktopEntries.applications.values.filter(app =>
                            !app.noDisplay &&
                            app.name.toLowerCase().includes(searchInput.text.toLowerCase())
                        )
                    }

                    delegate: Item {
                        width: appGrid.cellWidth
                        height: appGrid.cellHeight

                        function launchApp() {
                            modelData.execute()
                            root.drawerOpen = false
                        }

                        Rectangle {
                            anchors.fill: parent
                            anchors.margins: 6
                            radius: 16
                            color: mouseArea.containsMouse ? "#22ffffff" : "transparent"

                            Behavior on color { ColorAnimation { duration: 120 } }

                            ColumnLayout {
                                anchors.centerIn: parent
                                spacing: 8

                                Image {
                                    Layout.alignment: Qt.AlignHCenter
                                    source: Quickshell.iconPath(modelData.icon, true)
                                    sourceSize.width: 44
                                    sourceSize.height: 44
                                }

                                Text {
                                    Layout.alignment: Qt.AlignHCenter
                                    Layout.maximumWidth: 115
                                    text: modelData.name
                                    color: "#cdd6f4"
                                    font.pixelSize: 12
                                    elide: Text.ElideRight
                                }
                            }

                            MouseArea {
                                id: mouseArea
                                anchors.fill: parent
                                hoverEnabled: true
                                onClicked: launchApp()
                            }
                        }
                    }
                }
            }
        }
    }
}
