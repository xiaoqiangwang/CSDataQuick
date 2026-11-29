import QtQuick
import QtQuick.Layouts
import QtQuick.Controls

import CSDataQuick.Components

Rectangle {
    ColumnLayout {
        anchors.fill: parent
        CSImage {
            id: oval
            width: 200
            height: 200
            source: 'http://www.animatedimages.org/data/media/75/animated-train-image-0017.gif'
        }
    }
}
