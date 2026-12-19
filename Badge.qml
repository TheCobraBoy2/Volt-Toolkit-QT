import QtQuick

Rectangle {
    id: badge
    property string glyphName
    property int glyphSize: 19
    property color tint: Theme.volt
    implicitWidth: 40
    implicitHeight: 40
    radius: 8
    color: "#291a21"
    border.color: "#483039"
    Glyph { anchors.centerIn: parent; name: badge.glyphName; size: badge.glyphSize; tint: badge.tint }
}
