import QtQuick
import QtQuick.Controls

import CSDataQuick.Components

GroupBox {
    property int edgeStyle: edgeStyleGroup.current.edgeStyleOption

    title: "Edge Style"

    Column {
        ExclusiveGroup { id: edgeStyleGroup }
        RadioButton {
            property int edgeStyleOption: EdgeStyle.Solid
            id: solidEdge
            text: "Solid"
            checked: true
            exclusiveGroup: edgeStyleGroup
        }
        RadioButton {
            property int edgeStyleOption: EdgeStyle.Dash
            id: dashEdge
            text: "Dash"
            exclusiveGroup: edgeStyleGroup
        }
    }
}

