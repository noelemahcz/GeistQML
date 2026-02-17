import QtQuick
import GeistQML


Window {
    width: 640
    height: 480
    visible: true
    title: "GeistQML Gallery"

    Column {
        anchors.centerIn: parent

        Button {
            id: button
            text: "Button QML"
            onClicked: console.log(button.contentItem.font.family)
        }
    }
}
