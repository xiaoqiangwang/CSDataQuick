pragma Singleton

import QtQml
import QtQuick
import CSDataQuick.Components
import QtQuick.Controls

Dialog {
    id: displayDialog

    implicitWidth: implicitContentWidth + padding * 2 + margins * 2
    standardButtons: Dialog.Ok

    ScrollView {
        anchors.fill: parent
        ListView {
            id: listView
            contentWidth: contentItem.childrenRect.width
            flickableDirection: Flickable.AutoFlickDirection
            model: WindowManager.entries
            delegate: Label {
                text: macro ? macro : '<<No Macro Substitute>>'
                MouseArea {
                    anchors.fill: parent
                    onClicked: {
                        window.raise()
                        window.requestActivate()
                    }
                }
            }
            section.property: "filePath"
            section.criteria: ViewSection.FullString
            section.delegate: Label {
                text: section
                font.bold: true
            }

            onCountChanged: {
                positionViewAtIndex(count-1, ListView.Beginning)
            }
        }
    }
}
