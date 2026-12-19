import QtQuick
import QtQuick.Controls.Basic as Basic
import QtQuick.Layouts

Basic.Button {
    id: control
    property bool accent: false
    property bool selected: false
    property bool alignLeft: false
    property bool navigation: false
    property bool showIndicator: true   // selected-dot on navigation buttons
    property string leadingGlyph: ""
    property string trailingGlyph: ""
    readonly property color foreground: accent ? Theme.voltForeground : selected ? "#ff818a" : navigation && !hovered ? Theme.muted : Theme.ink
    hoverEnabled: true
    focusPolicy: Qt.StrongFocus
    implicitHeight: 44
    verticalPadding: 8
    horizontalPadding: navigation ? 10 : 16
    contentItem: RowLayout {
        spacing: 10
        Glyph { visible: control.leadingGlyph !== ""; name: control.leadingGlyph; size: 18; tint: control.foreground }
        Copy {
            visible: control.text !== ""
            Layout.fillWidth: true
            text: control.text
            font.weight: control.accent ? Font.Bold : Font.DemiBold
            font.variableAxes: Theme.bodyReady ? ({ "wght": control.accent ? 700 : 600 }) : ({})
            horizontalAlignment: control.alignLeft ? Text.AlignLeft : Text.AlignHCenter
            color: control.foreground
        }
        Glyph { visible: control.trailingGlyph !== ""; name: control.trailingGlyph; size: 16; tint: control.foreground }
        Rectangle { visible: control.navigation && control.selected && control.showIndicator; width: 6; height: 6; radius: 3; color: Theme.volt }
    }
    background: Rectangle {
        radius: 8
        border.color: control.visualFocus ? Theme.ink : control.accent ? Theme.volt : control.selected ? "#542830" : control.navigation ? "transparent" : control.hovered ? "#5d4248" : Theme.line
        border.width: control.visualFocus ? 2 : 1
        color: control.accent ? (control.down ? "#ea5262" : control.hovered ? "#ff7983" : Theme.volt)
            : control.selected ? "#2a171d" : control.navigation ? (control.hovered ? Theme.panel : "transparent") : control.hovered ? "#20181c" : "transparent"
        Behavior on color { ColorAnimation { duration: Theme.animationsEnabled ? 140 : 0 } }
    }
}
