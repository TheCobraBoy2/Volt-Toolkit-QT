import QtQuick
import QtQuick.Controls.Basic as Basic
import QtQuick.Layouts

// Shared by Patchers (pageIndex 1) and Applications (pageIndex 2).
ColumnLayout {
    id: page
    required property int pageIndex
    required property int viewWidth
    required property string pageName
    property bool demoMode: true
    property string query: ""
    property string notice: ""
    signal toolRequested(string toolId)
    signal demoCompleted(string name)

    spacing: 0

    // To add a tool, add an entry here. `page` decides which sidebar page shows it.
    readonly property var tools: [
        { key: "patch-inspector", name: "Patch Inspector", page: 1, icon: "patch", detail: "Review patch metadata and compatibility." },
        { key: "config-patcher", name: "Config Patcher", page: 1, icon: "sliders", detail: "Preview changes to a sample configuration." },
        { key: "system-overview", name: "System Overview", page: 2, icon: "apps", detail: "Open a sample summary of your workspace." },
        { key: "checksum-utility", name: "Checksum Utility", page: 2, icon: "check", detail: "Preview a file integrity check." }
    ]
    readonly property var filteredTools: tools.filter(function(tool) {
        return tool.page === page.pageIndex &&
            (tool.name + " " + tool.detail).toLowerCase().indexOf(page.query.trim().toLowerCase()) !== -1
    })

    function toolName(id) {
        const t = tools.find(t => t.key === id)
        return t ? t.name : id
    }

    onPageIndexChanged: { query = ""; notice = "" }

    ToolDialog {
        id: toolDialog
        demoMode: page.demoMode
        onConfirmed: (tool) => {
            if (page.demoMode) {
                page.notice = tool.name + " demo completed. No files were changed."
                page.demoCompleted(tool.name)
            } else {
                page.toolRequested(tool.key)
            }
        }
    }

    Basic.TextField {
        id: searchField
        Layout.fillWidth: true
        Layout.preferredHeight: 44
        Layout.maximumWidth: 448
        Layout.topMargin: 28
        placeholderText: "Search " + page.pageName.toLowerCase() + "…"
        Accessible.name: placeholderText
        text: page.query
        onTextEdited: page.query = text
        color: Theme.ink
        placeholderTextColor: Theme.muted
        selectionColor: Theme.volt
        selectedTextColor: Theme.voltForeground
        font.family: Theme.bodyFont
        font.pixelSize: 15
        leftPadding: 40
        Glyph { anchors.left: parent.left; anchors.leftMargin: 12; anchors.verticalCenter: parent.verticalCenter; name: "search"; size: 18 }
        background: Rectangle {
            radius: 8
            color: Theme.panel
            border.color: searchField.activeFocus ? Theme.volt : "#64646f"
            border.width: searchField.activeFocus ? 2 : 1
        }
    }

    Surface {
        visible: page.filteredTools.length === 0
        Layout.fillWidth: true
        Layout.topMargin: 20
        implicitHeight: emptySearch.implicitHeight + 40
        Copy { id: emptySearch; anchors.fill: parent; anchors.margins: 20; text: "No matching tools. Try a different search."; color: Theme.muted }
    }

    GridLayout {
        visible: page.filteredTools.length > 0
        Layout.fillWidth: true
        Layout.topMargin: 20
        columns: page.viewWidth >= 768 ? 2 : 1
        columnSpacing: 12
        rowSpacing: 12
        Repeater {
            model: page.filteredTools
            delegate: Surface {
                id: toolCard
                required property var modelData
                Layout.fillWidth: true
                Layout.fillHeight: true
                Layout.preferredWidth: 0
                implicitHeight: toolText.implicitHeight + 40
                ColumnLayout {
                    id: toolText
                    anchors.left: parent.left; anchors.right: parent.right; anchors.top: parent.top
                    anchors.margins: 20
                    spacing: 4
                    Badge { glyphName: toolCard.modelData.icon; Layout.bottomMargin: 8 }
                    Heading { Layout.fillWidth: true; text: toolCard.modelData.name; font.pixelSize: 20 }
                    Copy { Layout.fillWidth: true; text: toolCard.modelData.detail; color: Theme.muted }
                    VoltButton {
                        id: detailsButton
                        Layout.topMargin: 8
                        text: page.demoMode ? "Open demo" : "View details"
                        trailingGlyph: "arrow"
                        Accessible.name: "View details for " + toolCard.modelData.name
                        onClicked: toolDialog.showTool(toolCard.modelData, detailsButton)
                    }
                }
            }
        }
    }

    Copy {
        visible: page.notice !== ""
        Layout.fillWidth: true
        Layout.topMargin: 16
        text: page.notice
        color: "#8be1ba"
    }
}
