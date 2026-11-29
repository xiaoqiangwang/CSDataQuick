import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import CSDataQuick.Components

ApplicationWindow {
    id: window
    visible: true
    width: 400
    height: 400
    title: qsTr("Builder")
    color: ColorMap.windows_background

    menuBar: MenuBar {
        Menu {
            title: qsTr("File")
            MenuItem {
                text: qsTr("&Open")
                onTriggered: dialog.visible = true
            }
            MenuItem {
                text: qsTr("&Save")
                onTriggered: dialog.visible = true
            }
            MenuItem {
                text: qsTr("&Save As ...")
                onTriggered: dialog.visible = true
            }
            MenuItem {
                text: qsTr("Exit")
                onTriggered: Qt.quit();
            }
        }
        Menu {
            title: qsTr("Channel")
            MenuItem {
                text: qsTr("Add...")
                onTriggered: tableVisible = true
            }
            MenuItem {
                text: qsTr("Remove...")
                onTriggered: tableVisible = true
            }
        }
    }

    Dialog {
        id: dialog
        title: 'CSDataQuick builder'
        Label {
            text: 'File saving/loading is not implemented yet!\nThe file format is yet to be decided.'
        }
    }

    ListModel {
        id: itemModel
    }

    property bool tableVisible: false

    GridLayout {
        id: mainLayout
        columns: 2
        rowSpacing: 5
        columnSpacing: 5
        anchors.margins: 5

        Repeater {
            model: itemModel
            Label {
                Layout.row: index
                Layout.column: 0
                text: model.channelName
            }
        }
        Repeater {
            model: itemModel
            Loader {
                Layout.row: index
                Layout.column: 1
                Layout.fillWidth: true
                sourceComponent: componentForItemType(model.itemType)
                // so that component can access channelName
                property string channelName: model.channelName
            }
        }
        transform: Translate {
            x: tableVisible ? window.width * 0.9 : 0
            Behavior on x { NumberAnimation { duration: 400; easing.type: Easing.OutQuad } }
        }
    }

    Rectangle {
        anchors.fill: parent
        opacity: tableVisible ? 1 : 0
        visible: tableVisible
        Behavior on anchors.left { NumberAnimation { duration: 300 }}
        ColumnLayout {
            TableView {
                id: tableView
                Layout.fillWidth: true
                Layout.fillHeight: true
                columnWidthProvider: function(column) { return column === 0 ? 120 : 80 }
                model: itemModel
                delegate: Text {
                    required property string channelName
                    required property string itemType
                    text: column === 0 ? channelName : itemType
                }
            }
            Row {
                TextField { id: channelName }
                ComboBox {
                    id: itemType
                    model: ["Byte", "Bar", "Choice Button", "Menu", "Separator", "Text Entry", "Text Update", "Wheel Switch"]
                }
                Button {
                    text: "Add"
                    onClicked: itemModel.append({'channelName':channelName.text, 'itemType':itemType.currentText})
                }
            }
            Row {
                Button {
                    text: 'Remove Selected'
                    onClicked: itemModel.remove(tableView.currentRow)
                }
                Button {
                    text: 'Done'
                    onClicked: tableVisible = false
                }
            }
        }
    }
    Component { id: bar;         CSBar         {source: channelName}}
    Component { id: bite;        CSByte        {source: channelName}}
    Component { id: choiceButton;CSChoiceButton{source: channelName; stacking: Stacking.Row}}
    Component { id: menu;        CSMenu        {source: channelName}}
    Component { id: separator;   Rectangle     {height: 2}}
    Component { id: textEntry;   CSTextEntry   {source: channelName}}
    Component { id: textUpdate;  CSTextUpdate  {source: channelName}}
    Component { id: wheelSwitch; CSWheelSwitch {source: channelName}}

    function open() {

    }
    function save() {

    }

    function saveAs() {

    }

    function componentForItemType (itemType) {
        if (itemType === 'Byte')
            return bite
        else if (itemType === 'Bar')
            return bar
        else if (itemType === 'Choice Button')
            return choiceButton
        else if (itemType === 'Menu')
            return menu
        else if (itemType === 'Separator')
            return separator
        else if (itemType === "Text Entry")
            return textEntry
        else if (itemType === "Text Update")
            return textUpdate
        else if (itemType === 'Wheel Switch')
            return wheelSwitch
    }
}

