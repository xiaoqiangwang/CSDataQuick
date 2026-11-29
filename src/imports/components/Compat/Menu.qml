import QtQuick.Controls

Menu {
    id: root

    function addItemByTitle(title) {
        return root.addItem(title)
    }
}
