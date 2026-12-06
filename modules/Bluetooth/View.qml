import QtQuick

Item {
    id: view

    implicitWidth: panel.implicitWidth
    implicitHeight: panel.implicitHeight

    signal closeRequested

    Controller {
        id: controller

        // a janela só existe com o painel aberto: é isso que liga a leitura
        // dos cards de áudio (e, com ela, as opções de codec)
        open: true
    }

    Panel {
        id: panel

        width: view.implicitWidth
        height: view.implicitHeight
        bt: controller
        active: true

        onCloseRequested: view.closeRequested()
    }
}
