import QtQuick
import QtQuick.Controls.Basic as Basic

Basic.ApplicationWindow {
    width: 1160
    height: 820
    minimumWidth: 320
    minimumHeight: 440
    visible: true
    title: "Volt Toolbox"
    color: Theme.base

    VoltToolbox {
        id: toolbox
        anchors.fill: parent
        demoMode: false
        onToolRequested: (toolId) => ToolRunner.run(toolId)
    }

    Connections {
        target: ToolRunner
        function onFinished(toolId, ok, message) {
            toolbox.reportResult(toolId, ok, message)
        }
    }
}