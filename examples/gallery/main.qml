import QtQuick
import QtQuick.Window
import QtQuick.Layouts
import QtQuick.Controls
import Qt.labs.folderlistmodel

import CSDataQuick.Components

Rectangle {
    id: root
    width: 800
    height: 600

    FolderListModel {
        id: qmlFiles
        folder: Qt.resolvedUrl('.')
        nameFilters: ["demo_*.qml"]
    }

    RowLayout {
        anchors.fill: parent
        anchors.margins: 3

        TableView {
            id: listView
            Layout.fillHeight: true
            width: 100

            model: qmlFiles

            TableViewColumn {
                delegate: Text {
                    text: model.fileBaseName.substr(5)
                    color: styleData.textColor
                }
            }
        }

        Loader {
            Layout.fillWidth: true
            Layout.fillHeight: true
            source: listView.currentRow == -1 ? '' : qmlFiles.get(listView.currentRow, 'fileURL')
        }
    }
}
