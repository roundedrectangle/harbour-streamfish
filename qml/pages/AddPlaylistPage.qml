import QtQuick 2.1
import Sailfish.Silica 1.0
import "../js/UrlHelper.js" as UrlHelper

Dialog {
    id: dialog

    property bool nameValid: nameField.text.length > 0

    canAccept: nameValid && UrlHelper.isUrl(urlField.text)
    onAccepted: playlistsModel.add(nameField.text, urlField.text)

    SilicaFlickable {
        anchors.fill: parent
        contentHeight: content.height

        PullDownMenu {
            visible: nameValid
            MenuItem {
                text: qsTr("Add a local playlist")
                onClicked: {
                    var page = pageStack.push("Sailfish.Pickers.FilePickerPage", {
                        title: qsTr("Choose a playlist"),
                        nameFilters: ['*.m3u']
                    })
                    page.selectedContentChanged.connect(function() {
                        playlistsModel.add(nameField.text, page.selectedContent)
                        pageStack.pop(pageStack.previousPage(dialog))
                    })
                }
            }
        }

        Column {
            id: content
            width: parent.width

            DialogHeader {
                acceptText: qsTr("Add")
            }

            TextField {
                id: nameField
                width: parent.width
                placeholderText: qsTr("Name")
                focus: true
                EnterKey.iconSource: "image://theme/icon-m-enter-next"
                EnterKey.onClicked: urlField.focus = true
            }

            TextField {
                id: urlField
                width: parent.width
                labelVisible: false
                placeholderText: qsTr("URL")
                inputMethodHints: Qt.ImhUrlCharactersOnly
                EnterKey.iconSource: "image://theme/icon-m-enter-accept"
                EnterKey.enabled: canAccept
                EnterKey.onClicked: accept()
            }
        }
    }
}

