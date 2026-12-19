import QtQuick
import QtQuick.Shapes

Item {
    id: glyph
    property string name
    property int size: 20
    property color tint: Theme.muted
    implicitWidth: size
    implicitHeight: size
    Shape {
        width: 24
        height: 24
        anchors.centerIn: parent
        scale: glyph.size / 24
        ShapePath {
            strokeColor: glyph.tint
            strokeWidth: 1.6
            fillColor: "transparent"
            capStyle: ShapePath.RoundCap
            joinStyle: ShapePath.RoundJoin
            PathSvg { path: Theme.glyphs[glyph.name] || "" }
        }
    }
}
