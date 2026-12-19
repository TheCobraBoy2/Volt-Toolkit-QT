import QtQuick
import QtQuick.Controls.Basic as Basic
import QtQuick.Layouts

ColumnLayout {
    spacing: 0

    Surface {
        Layout.fillWidth: true
        Layout.maximumWidth: 768
        Layout.topMargin: 28
        implicitHeight: preferences.implicitHeight + 48
        ColumnLayout {
            id: preferences
            anchors.left: parent.left; anchors.right: parent.right; anchors.top: parent.top
            anchors.margins: 24
            spacing: 16
            Heading { text: "Appearance"; font.pixelSize: 20 }
            RowLayout {
                Layout.fillWidth: true
                ColumnLayout {
                    Layout.fillWidth: true
                    Copy { text: "Theme"; font.pixelSize: 16; font.weight: Font.DemiBold }
                    Copy { Layout.fillWidth: true; text: "Dark surfaces with Volt red accents."; color: Theme.muted }
                }
                Surface {
                    implicitWidth: themeName.implicitWidth + 24
                    implicitHeight: 34
                    radius: 17
                    Copy { id: themeName; anchors.centerIn: parent; text: "Volt Dark"; color: Theme.muted }
                }
            }
            Rectangle { Layout.fillWidth: true; Layout.preferredHeight: 1; color: Theme.line }
            RowLayout {
                Layout.fillWidth: true
                ColumnLayout {
                    Layout.fillWidth: true
                    Copy { Layout.fillWidth: true; text: "Interface animations"; font.pixelSize: 16; font.weight: Font.DemiBold }
                    Copy { Layout.fillWidth: true; text: "Animate page transitions."; color: Theme.muted }
                }
                Basic.Switch {
                    id: motionSwitch
                    implicitWidth: 52
                    implicitHeight: 44
                    padding: 0
                    focusPolicy: Qt.StrongFocus
                    Accessible.name: "Interface animations"
                    checked: Theme.animationsEnabled
                    onToggled: Theme.animationsEnabled = checked
                    contentItem: Item {}
                    background: Rectangle { visible: motionSwitch.visualFocus; color: "transparent"; border.color: Theme.ink; radius: 8 }
                    indicator: Rectangle {
                        x: (motionSwitch.width - width) / 2
                        y: (motionSwitch.height - height) / 2
                        width: 44; height: 24; radius: 12
                        color: motionSwitch.checked ? Theme.volt : "#25252c"
                        border.color: motionSwitch.checked ? Theme.volt : "#85858e"
                        Rectangle {
                            x: motionSwitch.checked ? parent.width - width - 3 : 3
                            anchors.verticalCenter: parent.verticalCenter
                            width: 17; height: 17; radius: width / 2
                            color: motionSwitch.checked ? Theme.voltForeground : Theme.ink
                        }
                    }
                }
            }
            Copy { Layout.fillWidth: true; text: "Preferences apply to this session only."; color: Theme.muted }
        }
    }
}
