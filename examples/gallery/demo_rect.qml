import QtQuick
import QtQuick.Layouts
import QtQuick.Controls

import CSDataQuick.Components

Rectangle {
    ColumnLayout {
        anchors.fill: parent
        CSRect {
            id: oval
            width: 200
            height: 200
            foreground: fgColorPalette.color
            fillStyle: fillStyleGroup.fillStyle
            edgeStyle: edgeStyleGroup.edgeStyle
        }
        Row {
            spacing: 10
            Text {
                text: 'foreground'
            }

            ColorPalette {
                id: fgColorPalette
                width: 100
                height: 20
                currentIndex: 14
            }
        }
        FillStyleGroup {
            id: fillStyleGroup
        }
        EdgeStyleGroup {
            id: edgeStyleGroup
        }
    }
}
