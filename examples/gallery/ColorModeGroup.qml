import QtQuick
import QtQuick.Controls

import CSDataQuick.Components

GroupBox {
    property int colorMode: colorModeGroup.current.colorModeOption

    title: "ColorMode"

    Column {
        ExclusiveGroup { id: colorModeGroup }
        RadioButton {
            property int colorModeOption: ColorMode.Static
            text: "Static"
            checked: true
            exclusiveGroup: colorModeGroup
        }
        RadioButton {
            property int colorModeOption: ColorMode.Alarm
            text: "Alarm"
            exclusiveGroup: colorModeGroup
        }
    }
}

