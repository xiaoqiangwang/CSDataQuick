pragma Singleton

import QtQuick
import QtQuick.Layouts
import CSDataQuick.Data
import CSDataQuick.Components.Private as Private
import QtQuick.Controls

Dialog {
    id: root
    modal: false

    height: 230
    implicitWidth: implicitContentWidth + padding * 2 + margins * 2
    standardButtons: Dialog.Ok | Dialog.Cancel

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 5
        Row {
            spacing: 5
            Layout.fillWidth: true
            Label {
                text: 'Select Engine'
            }
            ComboBox {
                id: engineCombo
                implicitWidth: 200
                model: DataEngineManager.engines
                textRole: 'description'
                property var engine:  DataEngineManager.engines[currentIndex]
            }
        }
        Private.DataTable {
            id: pvTable
            Layout.fillWidth: true
            Layout.fillHeight: true

            model: proxyModel
        }
        TextField {
            id: searchBox
            Layout.fillWidth: true
            Label {
                x: searchBox.focus ? 20 : (parent.width - implicitWidth) / 2
                anchors.verticalCenter: parent.verticalCenter
                text: "Look for a data source?"
                color: "gray"
                visible: searchBox.text == ''
                Behavior on x {
                    NumberAnimation {duration:200}
                }
            }
        }
        SortFilterProxyModel {
            id: proxyModel
            source: (root.visible && engineCombo.engine)? engineCombo.engine.allData : null

            sortCaseSensitivity: Qt.CaseInsensitive
            filterString: searchBox.text
            filterRole: 'source'
            filterSyntax: SortFilterProxyModel.RegExp
            filterCaseSensitivity: Qt.CaseInsensitive
        }
    }
}

