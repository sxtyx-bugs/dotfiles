import "dash"
import QtQuick.Layouts
import Caelestia.Config
import qs.components
import qs.components.filedialog
import qs.services

GridLayout {
    id: root

    required property ScreenState screenState
    required property FileDialog facePicker

    rowSpacing: Tokens.spacing.medium
    columnSpacing: Tokens.spacing.medium

    Rect {
        Layout.row: 0
        Layout.column: 0
        Layout.columnSpan: 5
        Layout.fillWidth: true
        Layout.fillHeight: true

        implicitWidth: user.implicitWidth
        implicitHeight: user.implicitHeight

        radius: Tokens.rounding.extraLarge

        User {
            id: user
            screenState: root.screenState
            facePicker: root.facePicker
        }
    }

    Rect {
        Layout.row: 1
        Layout.column: 0
        Layout.fillHeight: true

        implicitWidth: dateTime.implicitWidth
        implicitHeight: dateTime.implicitHeight

        radius: Tokens.rounding.large

        DateTime {
            id: dateTime
        }
    }

    Rect {
        Layout.row: 1
        Layout.column: 1
        Layout.columnSpan: 3
        Layout.fillWidth: true
        Layout.fillHeight: true

        implicitWidth: calendar.implicitWidth
        implicitHeight: calendar.implicitHeight

        radius: Tokens.rounding.extraLarge

        Calendar {
            id: calendar
            screenState: root.screenState
        }
    }

    Rect {
        Layout.row: 1
        Layout.column: 4
        Layout.fillHeight: true

        implicitWidth: resources.implicitWidth
        implicitHeight: resources.implicitHeight

        radius: Tokens.rounding.large

        Resources {
            id: resources
        }
    }

    Rect {
        Layout.row: 0
        Layout.column: 5
        Layout.rowSpan: 2
        Layout.fillHeight: true

        implicitWidth: media.implicitWidth
        implicitHeight: media.implicitHeight

        radius: Tokens.rounding.extraLarge * 2

        Media {
            id: media
        }
    }

    component Rect: StyledRect {
        color: Colours.tPalette.m3surfaceContainer
    }
}
