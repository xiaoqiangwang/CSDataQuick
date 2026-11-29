import QtQuick
import QtQuick.Controls

import CSDataQuick.Components

GroupBox {
    property int orientation: orientationGroup.current.orientationOption

    title: "Orientation"

    Column {
        ExclusiveGroup { id: orientationGroup }
        RadioButton {
            property int orientationOption: Qt.Horizontal
            text: "Horizontal"
            checked: true
            exclusiveGroup: orientationGroup
        }
        RadioButton {
            property int orientationOption: Qt.Vertical
            text: "Vertical"
            exclusiveGroup: orientationGroup
        }
    }
}

