import QtQuick
import Caelestia.Config
import qs.components
import qs.services

Item {
    id: root

    required property real centerScale

    StyledText {
        id: clockText

        anchors.centerIn: parent

        text: Time.hourStr + ":" + Time.minuteStr
        color: Colours.palette.m3onSurface
        font: Tokens.font.headline.builders.large.scale(8.5 * root.centerScale).width(30).build()
    }

    implicitWidth: clockText.implicitWidth
    implicitHeight: clockText.implicitHeight
}
