import QtQuick
import QtQuick.Controls

import CSDataQuick.Data

TableView {
    id: pvTable
    sortIndicatorVisible: true

    TableViewColumn {
        title: 'Source'
        role: 'source'
    }

    TableViewColumn {
        title: 'Connection'
        role: 'connected'
        width: 80
        delegate: Label {
            text: styleData.value ? 'connected' : 'disconnected'
            color: styleData.value ? 'green' : 'red'
        }
    }
}
