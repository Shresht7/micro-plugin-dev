# `micro-plugin-dev`

> [!WARNING]
> Very Work-in-Progress.

Type Definitions for the [Micro text editor plugins API][micro-plugins-md]

Provides IntelliSense, AutoComplete and DX when building Micro plugins in VS Code.

## Setup

1. Clone this repository anywhere on your machine
    ```sh
    git clone https://github.com/Shresht7/micro-plugin-dev.git ~/.config/micro/micro-plugin-dev
    ```
2. In your Micro plugin's workspace, create a `.vscode/settings.json` file and point the `Lua.workspace.library` setting to the repository you just cloned
   ```json
   {
       "Lua.workspace.library": [
            "~/.config/micro/micro-plugin-dev"
        ]
   }
   ```
3. Start working on your plugin

> [!NOTE]
> Make sure VS Code [Lua extension][Lua-Extension] is installed.

## Development

For micro specific type definitions, use go-luacats on the source repository:

```sh
go-luacats <path/to/go/source/package> .\lib --symbol action.TabList --symbol action.InfoPane --symbol screen.TermMessage ...
```

For tcell:

```sh
go-luacats <path/to/tcell> ./lib/tcell/mouse.lua
```

For something in the Go standard library:

```sh
go doc -src log.Println | go-luacats - > .\lib\log\Println.lua
```

---

## License

This project is licensed under the [MIT License](./LICENSE). See [LICENSE](./LICENSE) file for details.

[micro-plugins-md]: https://github.com/micro-editor/micro/blob/master/runtime/help/plugins.md
[Lua-Extension]: https://marketplace.visualstudio.com/items?itemName=sumneko.lua
