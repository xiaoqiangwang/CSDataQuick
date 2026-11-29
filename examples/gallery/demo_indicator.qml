import QtQuick
import QtQuick.Layouts
import QtQuick.Controls

import CSDataQuick.Components


Rectangle {
ColumnLayout {
    anchors.fill: parent
    CSIndicator {
        width: 100
        height: 50
        source: 'catest'
        colorMode: colorModeGroup.colorMode
        direction: directionGroup.direction
        labelStyle: labelStyleGroup.labelStyle
    }
    ColorModeGroup {
        id: colorModeGroup
    }
    DirectionGroup {
        id: directionGroup
    }
    LabelStyleGroup {
        id: labelStyleGroup
    }
}
}
