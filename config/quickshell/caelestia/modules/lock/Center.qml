import "center"
import QtQuick
import QtQuick.Layouts
import Caelestia.Config
import qs.components
import qs.services

Item {
    id: root
    required property var lock
    readonly property real centerScale: Math.min(1, (lock.screen ? lock.screen.height : 1440) / 1440)
    readonly property int centerWidth: Tokens.sizes.lock.centerWidth * centerScale

    ColumnLayout {
        anchors.centerIn: parent
        width: root.centerWidth
        spacing: Tokens.spacing.largeIncreased

        StyledText {
            Layout.alignment: Qt.AlignHCenter
            Layout.topMargin: Tokens.padding.large
            text: Time.format("dddd • d MMM").toUpperCase()
            color: Colours.palette.m3onSurfaceVariant
            font: Tokens.font.title.builders.small.weight(Font.Medium).build()
        }

        Clock {
            Layout.alignment: Qt.AlignHCenter
            centerScale: root.centerScale
        }

        ProfilePic {
            Layout.alignment: Qt.AlignHCenter
            Layout.topMargin: Tokens.spacing.extraExtraLarge * root.centerScale
            Layout.bottomMargin: Tokens.spacing.extraLarge * root.centerScale
            centerWidth: root.centerWidth
        }

        PasswordInput {
            Layout.alignment: Qt.AlignHCenter
            centerScale: Math.max(0.8, root.centerScale)
            centerWidth: root.centerWidth
            lock: root.lock
        }

        StateMessage {
            Layout.fillWidth: true
            pam: root.lock.pam
        }
    }
}
