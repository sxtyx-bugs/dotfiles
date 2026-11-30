pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Layouts
import Caelestia.Components
import Caelestia.Config
import Caelestia.I18n
import Caelestia.Services
import qs.components
import qs.components.controls
import qs.components.widgets
import qs.services
import qs.utils

Item {
    id: root

    property real playerProgress: {
        const active = Players.active;
        return active?.length ? (active.position % active.length) / active.length : 0;
    }

    readonly property real arcCoverGap: Tokens.spacing.extraSmall

    property var syncedLines: []
    property string lyricsStatus: ""
    property string lastLookupKey: ""

    readonly property int currentLyricIndex: {
        if (!syncedLines || syncedLines.length === 0)
            return -1;
        const pos = Players.active?.position ?? 0;
        let idx = -1;
        for (let i = 0; i < syncedLines.length; i++) {
            if (pos >= syncedLines[i].time)
                idx = i;
            else
                break;
        }
        return idx;
    }

    function cleanMetadata(str) {
        if (!str)
            return "";
        return str
            .replace(/\(Official.*?\)|\[Official.*?\]|\(Music Video\)|\[]Music Video\]|\(Lyrics.*?\)|\[Lyrics.*?\]|\(Audio\)|\[Audio\]|\(HD\)|\[HD\]|\(4K\)|\[4K\]/gi, "")
            .replace(/\s-\s-Topic$/i, "")
            .trim();
    }

    function parseLrc(lrcText) {
        if (!lrcText)
            return [];

        const lines = lrcText.split("\n");
        const parsed = [];
        const regex = /^\[(\d{1,2}):(\d{1,2})(?:\.(\d{1,3}))?\]\s*(.*)$/;

        for (const line of lines) {
            const match = line.match(regex);
            if (!match)
                continue;

            const minutes = Number(match[1]);
            const seconds = Number(match[2]);
            const fraction = match[3] || "0";
            const milliseconds = Number(fraction.padEnd(3, "0"));

            parsed.push({
                time: minutes * 60 + seconds + milliseconds / 1000,
                text: match[4].trim()
            });
        }

        return parsed.sort((a, b) => a.time - b.time);
    }
}
