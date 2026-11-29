import QtQuick
import QtQuick.Controls

Dialog {
    property bool withCancel: false
    
    implicitWidth: implicitContentWidth + padding * 2 + margins * 2

    standardButtons: Dialog.Ok | (withCancel ? Dialog.Cancel : 0)
}
