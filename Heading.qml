import QtQuick

Copy {
    font.family: Theme.displayFont
    font.bold: true
    font.variableAxes: Theme.displayReady ? ({ "wght": 700 }) : ({})
    font.pixelSize: 25
    font.letterSpacing: -0.8
    lineHeight: Math.ceil(font.pixelSize * 1.05)
}
