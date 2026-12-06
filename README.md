# btman

Painel de Bluetooth independente, para Quickshell. Era um módulo da Lura Bar;
agora abre sozinho numa janela flutuante.

## Rodar

Dentro da pasta:

```bash
quickshell -n --path shell.qml
```

De qualquer lugar:

```bash
quickshell -n --path "$HOME/Documentos/btman/shell.qml"
```

O `-n` evita abrir uma segunda janela se já houver uma aberta. `Esc`, clicar
fora ou o botão de fechar encerram.

## Dependências

- `bluez` (`bluetoothctl`) para parear e conectar.
- `pipewire`/`pactl` para trocar o perfil de áudio dos dispositivos (o painel
  lê os cards do BlueZ).
- Quickshell com o módulo `Quickshell.Bluetooth`.

## Estrutura

```
shell.qml                    janela flutuante
modules/Bluetooth/Panel.qml  interface
modules/Bluetooth/Controller.qml  estado, agente de pareamento e perfis
modules/ui/                  componentes visuais compartilhados
config/                      tema e tipografia (import qs.config)
theme.json                   paleta
```

## Usar dentro de outra barra

O painel é um `PanelSurface` que recebe o controlador:

```qml
import "modules/Bluetooth" as Bluetooth

Bluetooth.Controller { id: bt }

Bluetooth.Panel {
    bt: bt
    active: true
    onCloseRequested: ...
}
```

## Tema

`config/Theme.qml` lê o `theme.json` desta pasta. Ele tem o mesmo formato dos
temas do `lura-style`: copie o JSON desejado por cima (ou troque o caminho em
`config/Theme.qml`) para acompanhar o tema do sistema.
