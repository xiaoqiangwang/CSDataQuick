import QtQuick
import QtQuick.Layouts
import QtQuick.Controls

import CSDataQuick.Components

Item {
    ColumnLayout {
        anchors.fill: parent
        CSArc {
            id: arc
            width: 200
            height: 200
            begin: beginSlider.value
            span: spanSlider.value
            fillStyle: fillStyleGroup.fillStyle
            foreground: fgColorPalette.color
        }
        RowLayout {
            Text {
                text: 'Foreground'
            }
            ColorPalette {
                id: fgColorPalette
                width: 100
                height: 20
                currentIndex: 14
            }
        }
        RowLayout {
            Text {
                text: 'Begin'
            }
            Slider {
                id: beginSlider
                width: 200
                minimumValue: 0
                maximumValue: 360
            }
        }
        RowLayout {
            Text {
                text: 'Span'
            }
            Slider {
                id: spanSlider
                width: 200
                minimumValue: -360
                maximumValue: 360
                value: 60
            }
        }
        FillStyleGroup {
            id: fillStyleGroup
        }
    }
}
