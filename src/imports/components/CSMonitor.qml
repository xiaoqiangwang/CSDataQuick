import QtQml
import QtQuick
import CSDataQuick.Data
import CSDataQuick.Components
import QtQuick.Controls
import "utils.js" as UtilsJS

/*!
    \qmltype CSMonitor
    \inqmlmodule CSDataQuick.Components
    \ingroup csdataquick.components.bases
    \brief Basic type to all monitors.

*/

BaseItem {
    id: root
    /*! This property indicates how foreground color changes. \sa ColorMode, */
    property int colorMode: ColorMode.Static
    /*! This property inidicates where the alarmColor is applied. \sa AlarmMode

        The alarmColor can be applied to foreground (default) or background.
    */
    property int alarmMode: AlarmMode.Foreground
    /*! This property holds the data source string */
    property string source
    /*! This property holds the color based on the severity of the associated CSData.

        It is one of the ColorMap.invalid_alarm, ColorMap.minor_alarm, ColorMap.major_alarm and ColorMap.no_alarm.
    */
    property color alarmColor: ColorMap.invalid_alarm
    /*! \internal  */
    property var csdata: CSData {
        source: root.source
    }
    /*! \internal */
    property var contextMenu: Menu {
        MenuItem {
            text: 'Data Info'
            onTriggered: {
                if (typeof DataInfoDialog.parent !== "undefined")
                    DataInfoDialog.parent = root
                DataInfoDialog.info = UtilsJS.dumpCSData(csdata)
                DataInfoDialog.open()
            }
        }
        MenuItem {
            text: 'Data Limits'
            onTriggered: {
                UtilsJS.popupDataLimitsDialog(root)
            }
        }
        MenuItem {
            text: 'Copy Source'
            onTriggered: {
                Utils.copyToClipboard(root.source)
            }
        }
    }

    background: ColorMap.monitors_background
    foreground: ColorMap.foreground
    visible: Utils.inPuppet || dynamicAttribute.visibility

    Rectangle {
        anchors.fill: parent
        color: (root.colorMode == ColorMode.Alarm && root.alarmMode == AlarmMode.Background && !Utils.inPuppet) ? root.alarmColor : root.background
    }

    Rectangle {
        z: 1
        anchors.fill: parent
        color: 'white'
        visible: !csdata.connected
    }


    MouseArea {
        z: 1
        anchors.fill: parent
        acceptedButtons: Qt.RightButton | Qt.MiddleButton
        onReleased: contextMenu.popup()
    }

    Connections {
        target: csdata

        function onAlarmChanged() {
            switch (csdata.alarm.severity) {
                case CSDataAlarm.NoAlarm: // NO_ALARM
                alarmColor = ColorMap.no_alarm
                break;
                case CSDataAlarm.MinorAlarm: // MINOR_ALARM
                alarmColor = ColorMap.minor_alarm
                break;
                case CSDataAlarm.MajorAlarm: // MAJOR_ALARM
                alarmColor = ColorMap.major_alarm
                break;
                case CSDataAlarm.InvalidAlarm: // INVALID_ALARM
                alarmColor = ColorMap.invalid_alarm
                break;
            }
        }
    }
}
