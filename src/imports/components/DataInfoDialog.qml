pragma Singleton
import QtQuick
import QtQuick.Controls

Dialog {
    id: root

    property string info

    title: 'Data Info'

    // explicit implicitWidth so the dialog does not collapse to its title bar
    implicitWidth: implicitContentWidth + padding * 2 + margins * 2
    standardButtons: Dialog.Ok

    Label {
        anchors.fill: parent
        text: root.info
    }
}
