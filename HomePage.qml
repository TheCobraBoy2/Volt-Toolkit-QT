import QtQuick
import QtQuick.Layouts
import QtQuick.Templates as Templates

ColumnLayout {
    id: page
    required property int viewWidth
    required property var pages
    required property var pageIcons
    required property var descriptions
    required property var activityModel
    property url heroSource
    signal navigateRequested(int index)

    readonly property int heroSize: Math.round(Math.max(42, Math.min(viewWidth * 0.06, 74)))
    spacing: 0

    Rectangle {
        Layout.fillWidth: true
        Layout.preferredHeight: Math.max(294, heroText.implicitHeight + 72)
        radius: 16
        color: "#160f14"
        Image {
            anchors.top: parent.top
            anchors.bottom: parent.bottom
            anchors.right: parent.right
            anchors.margins: 1
            width: parent.width * (page.viewWidth >= 1280 ? 0.70 : page.viewWidth >= 640 ? 0.73 : 0.80)
            source: page.heroSource
            fillMode: Image.PreserveAspectCrop
            horizontalAlignment: Image.AlignRight
            clip: true
        }
        Rectangle {
            anchors.fill: parent
            radius: 16
            border.color: "#46252c"
            gradient: Gradient {
                orientation: Gradient.Horizontal
                GradientStop { position: 0; color: "#160f14" }
                GradientStop { position: 0.30; color: "#160f14" }
                GradientStop { position: page.viewWidth >= 640 ? 0.58 : 0.51; color: page.viewWidth >= 640 ? "#80160f14" : "#ed160f14" }
                GradientStop { position: page.viewWidth >= 640 ? 0.83 : 1; color: page.viewWidth >= 640 ? "#00160f14" : "#2e160f14" }
            }
        }
        ColumnLayout {
            id: heroText
            anchors.verticalCenter: parent.verticalCenter
            anchors.left: parent.left
            anchors.leftMargin: page.viewWidth >= 1280 ? 40 : page.viewWidth >= 640 ? 36 : 24
            width: Math.max(0, Math.min(parent.width - 2 * anchors.leftMargin, 470))
            spacing: 0
            RowLayout {
                Layout.fillWidth: true
                spacing: 8
                Rectangle { width: 6; height: 6; radius: 3; color: Theme.volt }
                Mono {
                    Layout.fillWidth: true
                    text: "YOUR UTILITY WORKSPACE"
                    font.letterSpacing: 1.6
                    color: Theme.volt
                }
            }
            Heading {
                Layout.fillWidth: true
                Layout.topMargin: 12
                text: "Volt <font color='#ff606f'>Toolbox</font>"
                textFormat: Text.StyledText
                font.pixelSize: page.heroSize
                font.letterSpacing: -page.heroSize * 0.07
            }
            Copy {
                Layout.fillWidth: true
                Layout.maximumWidth: 365
                Layout.topMargin: 16
                text: "A central workspace for your patchers, applications, and everyday utilities."
                font.pixelSize: 16
                lineHeight: 25
                color: Theme.muted
            }
            VoltButton {
                Layout.topMargin: 24
                text: "Explore patchers"
                trailingGlyph: "arrow"
                accent: true
                onClicked: page.navigateRequested(1)
            }
        }
    }

    Heading { Layout.topMargin: 32; text: "Quick access" }
    Copy { Layout.topMargin: 4; text: "Jump straight to what you need."; color: Theme.muted }

    GridLayout {
        Layout.fillWidth: true
        Layout.topMargin: 16
        columns: page.viewWidth >= 768 ? Math.max(1, Math.min(3, page.pages.length - 1)) : 1
        columnSpacing: 14
        rowSpacing: 14
        Repeater {
            model: page.pages.length - 1   // every page except Home
            delegate: Templates.AbstractButton {
                id: shortcut
                required property int index
                Layout.fillWidth: true
                Layout.fillHeight: true
                Layout.preferredWidth: 0
                implicitHeight: Math.max(149, shortcutText.implicitHeight + 36)
                padding: 18
                hoverEnabled: true
                focusPolicy: Qt.StrongFocus
                text: page.pages[index + 1]
                onClicked: page.navigateRequested(index + 1)
                background: Surface {
                    color: shortcut.hovered ? "#1c161b" : Theme.panel
                    border.color: shortcut.visualFocus ? Theme.ink : shortcut.hovered ? "#773941" : Theme.line
                    border.width: shortcut.visualFocus ? 2 : 1
                    Behavior on color { ColorAnimation { duration: Theme.animationsEnabled ? 140 : 0 } }
                }
                contentItem: Item {
                    implicitHeight: shortcutText.implicitHeight
                    Glyph {
                        anchors.top: parent.top
                        anchors.right: parent.right
                        anchors.topMargin: 2
                        name: "arrow"
                        size: 18
                        tint: shortcut.hovered ? Theme.volt : Theme.muted
                    }
                    ColumnLayout {
                        id: shortcutText
                        anchors.left: parent.left
                        anchors.right: parent.right
                        anchors.top: parent.top
                        spacing: 2
                        Badge { glyphName: page.pageIcons[shortcut.index + 1] }
                        Heading {
                            Layout.fillWidth: true
                            Layout.topMargin: 10
                            text: shortcut.text
                            font.pixelSize: 18
                        }
                        Copy {
                            Layout.fillWidth: true
                            text: page.descriptions[shortcut.index + 1]
                            color: Theme.muted
                            lineHeight: 22
                        }
                    }
                }
            }
        }
    }

    RowLayout {
        Layout.topMargin: 32
        spacing: 10
        Glyph { name: "clock" }
        Heading { text: "Recent activity" }
    }
    Surface {
        Layout.topMargin: 14
        Layout.fillWidth: true
        implicitHeight: activityList.implicitHeight + 2
        ColumnLayout {
            id: activityList
            anchors.fill: parent
            anchors.margins: 1
            spacing: 0
            Repeater {
                model: page.activityModel
                delegate: ColumnLayout {
                    id: activityRow
                    required property int index
                    required property string name
                    required property string detail
                    required property string stamp
                    Layout.fillWidth: true
                    spacing: 0
                    Rectangle {
                        visible: activityRow.index > 0
                        Layout.fillWidth: true
                        Layout.preferredHeight: 1
                        color: Theme.line
                    }
                    RowLayout {
                        Layout.fillWidth: true
                        Layout.leftMargin: 17
                        Layout.rightMargin: 17
                        Layout.topMargin: 13
                        Layout.bottomMargin: 13
                        spacing: 12
                        Badge {
                            implicitWidth: 36; implicitHeight: 36
                            glyphName: activityRow.stamp === "This session" ? "bolt" : "check"
                            glyphSize: 16; color: "#1c1c23"; border.color: Theme.line
                        }
                        ColumnLayout {
                            Layout.fillWidth: true
                            spacing: 2
                            Copy { Layout.fillWidth: true; text: activityRow.name; font.weight: Font.DemiBold }
                            Copy { Layout.fillWidth: true; text: activityRow.detail; color: Theme.muted }
                            Mono { visible: page.viewWidth < 480; text: activityRow.stamp; color: Theme.muted }
                        }
                        Mono { visible: page.viewWidth >= 480; text: activityRow.stamp; color: Theme.muted }
                    }
                }
            }
        }
    }
}
