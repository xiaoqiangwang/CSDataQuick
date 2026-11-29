import QtQuick
import QtQuick.Dialogs

Dialog {
    property bool modal: false
    property bool withCancel: false

    modality: modal ? Qt.WindowModal : Qt.NonModal
    standardButtons: StandardButton.Ok | (withCancel ? StandardButton.Cancel : 0)
}
