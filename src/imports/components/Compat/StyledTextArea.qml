import QtQuick.Controls
import QtQuick.Controls.Styles

import CSDataQuick.Components
import CSDataQuick.Components.Private as Private

TextArea {
    id: root

    property color foregroundColor: 'black'
    property color backgroundColor: 'white'

    backgroundVisible: false

    style: TextAreaStyle {
        textColor: root.foregroundColor

        frame: Private.StyledFrame {
            color: root.backgroundColor
            shadow: FrameShadow.Sunken
        }
    }
}
