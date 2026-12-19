import QtQuick
import QtQuick.Controls.Basic as Basic

Basic.Label {
    color: Theme.ink
    font.family: Theme.bodyFont
    font.pixelSize: 14
    lineHeightMode: Text.FixedHeight
    lineHeight: Math.ceil(font.pixelSize * 1.45)
    wrapMode: Text.Wrap
}
