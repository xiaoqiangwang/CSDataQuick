import QtQuick
import QtQuick.Layouts
import CSDataQuick.Components
import QtQuick.Controls

Dialog {
    id: root

    property string channel
    property Limits limits: Limits {}

    implicitWidth: implicitContentWidth + padding * 2 + margins * 2
    standardButtons: Dialog.Ok | Dialog.Cancel

    title: 'Data Limits'

    ListModel {
        id: sourceModel
        ListElement {
            text: 'Channel';
            value: LimitsSource.Channel;
        }
        ListElement {
            text: 'Default';
            value: LimitsSource.Default;
        }
        ListElement {
            text: 'User Specified';
            value: LimitsSource.User;
        }
    }

    GridLayout {
        id: mainLayout
        anchors.fill: parent
        columns: 3
        rowSpacing: 2
        anchors.margins: 5

        Label {
            text: root.channel
            horizontalAlignment: Text.AlignHCenter
            verticalAlignment: Text.AlignVCenter

            height: 25
            Layout.columnSpan: 3
            Layout.fillHeight: false
            Layout.fillWidth: true
            Rectangle {
                z: -1
                anchors.fill: parent
                border.color: parent.color
                border.width: 1
                color: 'transparent'
            }
            font.pixelSize: 15
        }

        Label {
            text: 'Source'
            horizontalAlignment: Text.AlignHCenter
            Layout.row: 1
            Layout.column: 1
        }

        Label {
            text: 'Value'
            horizontalAlignment: Text.AlignHCenter
            Layout.row: 1
            Layout.column: 2
        }

        /* Low Limit */
        Label {
            text: 'Low Limit'
            horizontalAlignment: Text.AlignRight
            width: 100
        }
        ComboBox {
            model: sourceModel
            textRole: "text"
            currentIndex: root.limits.loprSrc
            onCurrentIndexChanged: {
                root.limits.loprSrc = sourceModel.get(currentIndex).value
            }
        }
        TextField {
            id: lopr
            implicitWidth: 80
            text: root.limits.lopr.toFixed(root.limits.prec)
            validator: DoubleValidator {}
            enabled: root.limits.loprSrc == LimitsSource.User
            onAccepted: root.limits.loprUser = parseFloat(text)
        }

        /* High Limit */
        Label {
            text: 'High Limit'
            horizontalAlignment: Text.AlignRight
            width: 100
        }
        ComboBox {
            model: sourceModel
            textRole: "text"
            currentIndex: root.limits.hoprSrc
            onCurrentIndexChanged: {
                root.limits.hoprSrc = sourceModel.get(currentIndex).value
            }
        }
        TextField {
            id: hopr
            implicitWidth: 80
            text: root.limits.hopr.toFixed(root.limits.prec)
            validator: DoubleValidator {}
            enabled: root.limits.hoprSrc == LimitsSource.User
            onAccepted: root.limits.hoprUser = parseFloat(text)
        }

        /* Precision */
        Label {
            text: 'Precision'
            horizontalAlignment: Text.AlignRight
            width: 200
        }
        ComboBox {
            model: sourceModel
            textRole: "text"
            currentIndex: root.limits.precSrc
            onCurrentIndexChanged: {
                root.limits.precSrc = sourceModel.get(currentIndex).value
            }
        }
        TextField {
            id: prec
            implicitWidth: 80
            text: root.limits.prec.toString()
            validator: IntValidator {top: 17; bottom: 0}
            enabled: root.limits.precSrc == LimitsSource.User
            onAccepted: root.limits.precUser = parseInt(text)
        }
    }
}
