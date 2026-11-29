import QtQuick
import QtQuick.Controls
import QtQuick.Templates as T

import CSDataQuick.Components
import CSDataQuick.Components.Private as Private

T.TextArea {
    id: root

    property color foregroundColor: 'black'
    property color backgroundColor: 'white'

    implicitWidth: Math.max(contentWidth,
                            implicitBackgroundWidth + leftInset + rightInset)
    implicitHeight: Math.max(contentHeight,
                             implicitBackgroundHeight + topInset + bottomInset)

    color: root.foregroundColor

    background: Private.StyledFrame {
        color: root.backgroundColor
        shadow: FrameShadow.Sunken
    }
}
