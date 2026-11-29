import QtQuick
import QtQuick.Controls

import CSDataQuick.Components

GroupBox {
    property int fillMode: fillModeGroup.current.fillModeOption
    
    title: "Fill Mode"

    Column {
        ExclusiveGroup { id: fillModeGroup }
        RadioButton {
            property int fillModeOption: FillMode.FromEdge
            text: "From Edge"
            checked: true
            exclusiveGroup: fillModeGroup
        }
        RadioButton {
            property int fillModeOption: FillMode.FromCenter
            text: "From Center"
            exclusiveGroup: fillModeGroup
        }
    }
}

