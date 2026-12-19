import QtQuick
import QtQuick.Layouts

ColumnLayout {
    id: header
    property int pageNumber: 1
    property string title
    property string description
    property int titleSize: 56
    spacing: 0

    Mono {
        text: "WORKSPACE / " + String(header.pageNumber).padStart(2, "0")
        color: Theme.volt
        font.letterSpacing: 1.6
    }
    Heading {
        Layout.fillWidth: true
        Layout.topMargin: 8
        text: header.title
        font.pixelSize: header.titleSize
        font.letterSpacing: -header.titleSize * 0.06
    }
    Copy {
        Layout.fillWidth: true
        Layout.topMargin: 5
        text: header.description
        color: Theme.muted
        font.pixelSize: 16
    }
}
