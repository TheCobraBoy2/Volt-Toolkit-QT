import QtQuick
import QtQuick.Controls.Basic as Basic
import QtQuick.Layouts
import QtQuick.Templates as Templates

Basic.Dialog {
    id: dialog
    property bool demoMode: true
    property var selectedTool: null
    property Item triggerButton: null
    signal confirmed(var tool)

    function showTool(tool, trigger) {
        selectedTool = tool
        triggerButton = trigger
        open()
    }

    function confirmTool() {
        if (!opened || !selectedTool) return
        const tool = selectedTool
        close()
        confirmed(tool)
    }

    title: selectedTool ? selectedTool.name : "Tool details"
    parent: Templates.Overlay.overlay
    anchors.centerIn: parent
    width: Math.max(0, Math.min(448, (parent ? parent.width : 448) - 32))
    padding: 24
    modal: true
    dim: true
    focus: true
    closePolicy: Basic.Popup.CloseOnEscape
    header: null
    footer: null
    onOpened: cancelButton.forceActiveFocus(Qt.TabFocusReason)
    onClosed: {
        if (triggerButton && triggerButton.visible && triggerButton.enabled)
            triggerButton.forceActiveFocus(Qt.TabFocusReason)
        selectedTool = null
        triggerButton = null
    }

    Templates.Overlay.modal: Rectangle { color: "#bf000000" }
    background: Surface {}

    contentItem: ColumnLayout {
        spacing: 12
        RowLayout {
            Layout.fillWidth: true
            ColumnLayout {
                Layout.fillWidth: true
                spacing: 8
                Mono {
                    Layout.fillWidth: true
                    text: dialog.demoMode ? "DEMO UTILITY" : "TOOL DETAILS"
                    color: Theme.volt
                    font.letterSpacing: 1.6
                }
                Heading { Layout.fillWidth: true; text: dialog.title; textFormat: Text.PlainText }
            }
            VoltButton {
                id: cancelButton
                Layout.alignment: Qt.AlignTop
                Layout.preferredWidth: 44
                horizontalPadding: 12
                leadingGlyph: "close"
                Accessible.name: "Close tool details"
                onClicked: dialog.reject()
            }
        }
        Copy {
            Layout.fillWidth: true
            text: (dialog.selectedTool ? dialog.selectedTool.detail + " " : "")
                + (dialog.demoMode ? "This preview only records a session activity. It does not modify files or launch installed applications." : "Nothing runs until you confirm.")
            textFormat: Text.PlainText
            color: Theme.muted
        }
        VoltButton {
            Layout.topMargin: 8
            text: dialog.demoMode ? "Run demo" : "Launch tool"
            trailingGlyph: "arrow"
            accent: true
            onClicked: dialog.confirmTool()
        }
    }
}
