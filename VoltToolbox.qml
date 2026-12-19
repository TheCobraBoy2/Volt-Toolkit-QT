import QtQuick
import QtQuick.Controls.Basic as Basic
import QtQuick.Layouts
import QtQuick.Templates as Templates

Templates.Control {
    id: root
    implicitWidth: 1160
    implicitHeight: 820
    padding: 0

    property url logoSource: Qt.resolvedUrl("volt-mark.svg")
    property url heroSource: Qt.resolvedUrl("volt-hero.svg")
    property bool demoMode: true
    signal toolRequested(string toolId)

    palette.window: Theme.base
    palette.windowText: Theme.ink
    palette.base: Theme.panel
    palette.alternateBase: "#1c1c23"
    palette.text: Theme.ink
    palette.button: Theme.panel
    palette.buttonText: Theme.ink
    palette.highlight: Theme.volt
    palette.highlightedText: Theme.voltForeground
    palette.placeholderText: Theme.muted
    palette.mid: Theme.line

    readonly property bool compact: width < 1024
    readonly property int gutter: width >= 1280 ? 40 : width >= 640 ? 32 : 20
    readonly property int titleSize: Math.round(Math.max(38, Math.min(width * 0.05, 56)))

    // These three lists must stay in the same order.
    readonly property var pages: ["Home", "Patchers", "Applications", "Settings"]
    readonly property var pageIcons: ["home", "patch", "apps", "settings"]
    readonly property var descriptions: [
        "", "Browse and manage patches for your tools and projects.",
        "Find and launch utilities from your application library.",
        "Make Volt yours with appearance and motion preferences."
    ]
    property int page: 0

    function navigate(next) {
        if (next === page) return
        page = next
        scroll.contentItem.contentY = 0
        if (Theme.animationsEnabled) pageIntro.restart()
        else {
            pageIntro.stop()
            content.opacity = 1
            pageOffset.y = 0
        }
    }

    function addActivity(name, detail) {
        history.insert(0, { name: name, detail: detail, stamp: Qt.formatTime(new Date(), Qt.locale().timeFormat(Locale.ShortFormat)) })
        if (history.count > 5) history.remove(5, history.count - 5)
    }

    function reportResult(toolId, ok, message) {
        toolsPage.notice = message
        addActivity(toolsPage.toolName(toolId), message)
    }

    ListModel {
        id: history
        ListElement { name: "Workspace initialized"; detail: "Volt Toolbox is ready to use."; stamp: "This session" }
    }

    background: Rectangle { color: Theme.base }

    contentItem: GridLayout {
        columns: root.compact ? 1 : 2
        columnSpacing: 0
        rowSpacing: 0

        // ───────────── Sidebar ─────────────
        Rectangle {
            Layout.fillWidth: root.compact
            Layout.fillHeight: !root.compact
            Layout.preferredWidth: root.compact ? root.width : 236
            Layout.preferredHeight: root.compact ? sidebar.implicitHeight + 12 : 0
            color: "#101014"
            Rectangle {
                anchors.right: parent.right
                anchors.bottom: parent.bottom
                width: root.compact ? parent.width : 1
                height: root.compact ? 1 : parent.height
                color: Theme.line
            }

            ColumnLayout {
                id: sidebar
                anchors.fill: parent
                anchors.bottomMargin: root.compact ? 12 : 0
                spacing: 0

                Templates.AbstractButton {
                    id: brandButton
                    Layout.fillWidth: true
                    Layout.leftMargin: root.compact ? 20 : 24
                    Layout.rightMargin: root.compact ? 20 : 24
                    implicitHeight: 76
                    focusPolicy: Qt.StrongFocus
                    text: "Volt Toolbox home"
                    onClicked: root.navigate(0)
                    contentItem: RowLayout {
                        spacing: 12
                        Rectangle {
                            width: 40; height: 40; radius: 10
                            color: "#29141a"; border.color: "#713039"
                            Image {
                                id: brand
                                anchors.centerIn: parent
                                width: 28; height: 28
                                source: root.logoSource
                                sourceSize.width: 56
                                sourceSize.height: 56
                            }
                            Badge { anchors.centerIn: parent; visible: brand.status !== Image.Ready; glyphName: "bolt" }
                        }
                        Heading {
                            Layout.fillWidth: true
                            text: "Volt <font color='#aaa7b2'>Toolbox</font>"
                            textFormat: Text.StyledText
                            font.pixelSize: 19
                        }
                    }
                    background: Rectangle {
                        visible: brandButton.visualFocus
                        radius: 8
                        color: "transparent"
                        border.color: Theme.ink
                    }
                }
                Mono {
                    Layout.leftMargin: 28
                    Layout.topMargin: 26
                    Layout.bottomMargin: 12
                    visible: !root.compact
                    text: "WORKSPACE"
                    color: Theme.muted
                    font.letterSpacing: 1.25
                }

                GridLayout {
                    Layout.fillWidth: true
                    Layout.leftMargin: root.width < 640 ? 12 : 16
                    Layout.rightMargin: root.width < 640 ? 12 : 16
                    columns: !root.compact ? 1 : root.width >= 640 ? root.pages.length : 2
                    columnSpacing: 4
                    rowSpacing: root.compact ? 4 : 6
                    Repeater {
                        model: root.pages
                        delegate: VoltButton {
                            required property int index
                            required property string modelData
                            Layout.fillWidth: true
                            Layout.preferredWidth: 0
                            selected: root.page === index
                            navigation: true
                            showIndicator: !root.compact
                            alignLeft: true
                            leadingGlyph: root.pageIcons[index]
                            text: modelData
                            onClicked: root.navigate(index)
                        }
                    }
                }
                Item { Layout.fillHeight: true; visible: !root.compact }
                Rectangle { visible: !root.compact; Layout.fillWidth: true; Layout.preferredHeight: 1; color: Theme.line }
                RowLayout {
                    visible: !root.compact
                    Layout.fillWidth: true
                    Layout.margins: 20
                    spacing: 12
                    Badge {
                        implicitWidth: 36; implicitHeight: 36
                        glyphName: "bolt"; glyphSize: 16; tint: Theme.muted
                        color: Theme.panel; border.color: Theme.line
                    }
                    ColumnLayout {
                        spacing: 1
                        Copy { text: "Volt Toolbox"; font.weight: Font.DemiBold }
                        Mono { text: "Version 1.0.0"; color: Theme.muted }
                    }
                }
            }
        }

        // ───────────── Main column ─────────────
        ColumnLayout {
            Layout.fillWidth: true
            Layout.fillHeight: true
            Layout.minimumHeight: 0
            spacing: 0

            // Top bar
            Rectangle {
                Layout.fillWidth: true
                Layout.preferredHeight: 69
                color: Theme.base
                Rectangle {
                    anchors.bottom: parent.bottom
                    width: parent.width; height: 1; color: Theme.line
                }
                RowLayout {
                    anchors.fill: parent
                    anchors.leftMargin: root.gutter
                    anchors.rightMargin: root.gutter
                    spacing: root.width < 400 ? 5 : 10
                    Copy { visible: root.width >= 365; text: "Workspace"; color: Theme.muted }
                    Glyph { visible: root.width >= 365; name: "chevron"; size: 14 }
                    Copy { text: root.pages[root.page]; font.weight: Font.DemiBold }
                    Item { Layout.fillWidth: true }
                    Surface {
                        implicitWidth: statusText.implicitWidth + (root.width < 400 ? 16 : 24)
                        implicitHeight: 34
                        radius: height / 2
                        RowLayout {
                            id: statusText
                            anchors.centerIn: parent
                            spacing: 8
                            Rectangle { width: 6; height: 6; radius: 3; color: "#62d7a3" }
                            Copy { text: "Session ready"; color: Theme.muted }
                        }
                    }
                }
            }

            // Scrollable page area
            Basic.ScrollView {
                id: scroll
                Layout.fillWidth: true
                Layout.fillHeight: true
                clip: true
                contentWidth: availableWidth
                contentHeight: content.implicitHeight + content.anchors.topMargin + 40
                Basic.ScrollBar.horizontal.policy: Basic.ScrollBar.AlwaysOff
                Basic.ScrollBar.vertical: Basic.ScrollBar {
                    id: scrollbar
                    policy: Basic.ScrollBar.AsNeeded
                    hoverEnabled: true
                    padding: 3
                    minimumSize: 0.05
                    contentItem: Rectangle {
                        implicitWidth: 5
                        radius: width / 2
                        color: scrollbar.pressed ? Theme.volt : scrollbar.hovered ? Theme.muted : "#64646f"
                    }
                    background: Rectangle { color: Theme.base }
                }

                Item {
                    width: scroll.availableWidth
                    height: content.implicitHeight + content.anchors.topMargin + 40
                    ColumnLayout {
                        id: content
                        anchors.top: parent.top
                        anchors.horizontalCenter: parent.horizontalCenter
                        width: Math.min(parent.width, 1536) - root.gutter * 2
                        anchors.topMargin: root.width >= 1280 ? 32 : 28
                        spacing: 0
                        transform: Translate { id: pageOffset }
                        ParallelAnimation {
                            id: pageIntro
                            NumberAnimation { target: content; property: "opacity"; from: 0.55; to: 1; duration: 260; easing.type: Easing.OutCubic }
                            NumberAnimation { target: pageOffset; property: "y"; from: 6; to: 0; duration: 260; easing.type: Easing.OutCubic }
                        }

                        // ── Pages ──────────────────────────────────────────
                        HomePage {
                            visible: root.page === 0
                            Layout.fillWidth: true
                            viewWidth: root.width
                            pages: root.pages
                            pageIcons: root.pageIcons
                            descriptions: root.descriptions
                            activityModel: history
                            heroSource: root.heroSource
                            onNavigateRequested: (index) => root.navigate(index)
                        }

                        PageHeader {
                            visible: root.page > 0
                            Layout.fillWidth: true
                            pageNumber: root.page + 1
                            title: root.pages[root.page]
                            description: root.descriptions[root.page]
                            titleSize: root.titleSize
                        }

                        ToolsPage {
                            id: toolsPage
                            visible: root.page === 1 || root.page === 2
                            Layout.fillWidth: true
                            pageIndex: root.page
                            pageName: root.pages[root.page]
                            viewWidth: root.width
                            demoMode: root.demoMode
                            onDemoCompleted: (name) => root.addActivity(name, "Demo completed. No files were changed.")
                            onToolRequested: (toolId) => root.toolRequested(toolId)
                        }

                        SettingsPage {
                            visible: root.page === 3
                            Layout.fillWidth: true
                        }
                    }
                }
            }
        }
    }
}
