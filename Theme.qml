pragma Singleton
import QtQuick

QtObject {
    readonly property color base: "#0d0d11"
    readonly property color panel: "#15151b"
    readonly property color line: "#292931"
    readonly property color ink: "#f6f1f4"
    readonly property color muted: "#aaa7b2"
    readonly property color volt: "#ff606f"
    readonly property color voltForeground: "#19080b"

    // Shared, app-wide state
    property bool animationsEnabled: true

    // Fonts
    readonly property FontLoader displayFace: FontLoader { source: Qt.resolvedUrl("SpaceGrotesk.ttf") }
    readonly property FontLoader bodyFace: FontLoader { source: Qt.resolvedUrl("DMSans.ttf") }
    readonly property FontLoader monoFace: FontLoader { source: Qt.resolvedUrl("SpaceMono-Regular.ttf") }
    readonly property bool displayReady: displayFace.status === FontLoader.Ready
    readonly property bool bodyReady: bodyFace.status === FontLoader.Ready
    readonly property string displayFont: displayReady ? displayFace.name : "Space Grotesk"
    readonly property string bodyFont: bodyReady ? bodyFace.name : "DM Sans"
    readonly property string monoFont: monoFace.status === FontLoader.Ready ? monoFace.name : "monospace"

    // Icon paths (24x24 viewBox)
    readonly property var glyphs: ({
        home: "m3 10 9-7 9 7v10a1 1 0 0 1-1 1h-5v-7H9v7H4a1 1 0 0 1-1-1z",
        patch: "m14.7 6.3 3 3a1 1 0 0 0 1.4 0l2.4-2.4a6 6 0 0 1-7.6 7.6l-6.8 6.8a2.1 2.1 0 0 1-3-3l6.8-6.8a6 6 0 0 1 7.6-7.6l-2.4 2.4a1 1 0 0 0 0 1.4z",
        apps: "M3 3h7v7H3z M14 3h7v7h-7z M3 14h7v7H3z M14 14h7v7h-7z",
        settings: "M10 2h4l.6 2.6 2 .9 2.3-1.3 2.8 2.8-1.3 2.3.9 2L24 12v1l-2.7.7-.9 2 1.3 2.3-2.8 2.8-2.3-1.3-2 .9L14 23h-4l-.6-2.6-2-.9-2.3 1.3-2.8-2.8 1.3-2.3-.9-2L0 13v-1l2.7-.7.9-2-1.3-2.3L5.1 4.2l2.3 1.3 2-.9z M12 9a3.5 3.5 0 1 0 0 7 3.5 3.5 0 1 0 0-7",
        arrow: "M4 12h15m-6-6 6 6-6 6",
        chevron: "m9 6 6 6-6 6",
        clock: "M12 7v5l3 2 M12 3a9 9 0 1 0 0 18 9 9 0 1 0 0-18",
        check: "m5 12 4 4L19 6",
        search: "M10.5 4a6.5 6.5 0 1 0 0 13 6.5 6.5 0 1 0 0-13 M16 16l4 4",
        close: "m6 6 12 12M18 6 6 18",
        bolt: "m13 2-9 12h7l-1 8 10-12h-7z",
        sliders: "M4 7h16M4 17h16m-11-7V4m6 16v-6"
    })
}
