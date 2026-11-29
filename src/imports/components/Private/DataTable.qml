import QtQuick
import QtQuick.Controls
import Qt.labs.qmlmodels

TableView {
    id: root

    ScrollBar.vertical: ScrollBar {
    }

    columnWidthProvider: function (column) {
        return d.columnWidths[column]
    }

    topMargin: horizontalHeader.implicitHeight

    delegate: DelegateChooser {
        DelegateChoice {
            column: 1
            delegate: Label {
                text: model.source
            }
        }

        DelegateChoice {
            column: 2
            delegate: Label {
                text: model.connected ? 'connected' : 'disconnected'
                color: model.connected ? 'green' : 'red'
            }
        }

    }

    Row {
        id: horizontalHeader
        y: root.contentY
        z: 2

        Label {
            text: 'Source'
            width: d.columnWidths[1]
            opacity: 1
            background: Rectangle {color: root.palette.base}
        }
        Label {
            text: 'Connection'
            opacity: 1
            background: Rectangle {color: root.palette.base}
        }
    }

    QtObject {
        id: d
        property var columnWidths: [0, 200, 50]
    }
}
