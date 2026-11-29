import QtQuick
import QtQuick.Controls

Dialog {
    id: root
    title: 'Input Dialog'

    property string hint
    property string input

    implicitWidth: implicitContentWidth + padding * 2 + margins * 2
    standardButtons: Dialog.Ok | Dialog.Cancel

    Column {
        Label {
            text: root.hint
        }
        TextField {
            id: textField
            text: root.input
        }
    }

    onAccepted: {
        root.input = textField.text
    }
}
