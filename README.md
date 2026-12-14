# `micro-plugin-dev`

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

The Lua files in this repository are editor metadata, not runtime plugin code.
Keep them aligned with the API Micro actually exposes to Lua. [`go-luacats`][go-luacats]
reads Go declarations, but does not know which symbols Micro binds into Lua, so
generated output may need to be curated. Existing output files are overwritten.

Standard-library stubs under `lib/std` are curated against Micro's Lua bridge
(`internal/lua/lua.go`), and Micro module stubs under `micro/` / `lib/micro/`
are aligned to Micro's Lua exports / API shape (not raw Go declarations).

Install `go-luacats` using the instructions in its README before running these commands.

### Micro API

Run this from the `micro-plugin-dev` repository root. Point the source at Micro's
`internal` directory; symbol paths are relative to that directory, and the output
mirrors those paths under `lib`.

```sh
go-luacats <path/to/micro/internal> ./lib --symbol action.TabList --symbol action.InfoPane --symbol screen.TermMessage --symbol screen.TermError
```

Selecting a type also generates its exported methods. Check each selection against
Micro's Lua bridge in `cmd/micro/initlua.go` and the plugin help before adding it;
exported Go symbols are not necessarily available to plugins.

### tcell mouse event

Micro currently pins `github.com/micro-editor/tcell/v2` at `v2.0.13` in its
`go.mod`. Run the following from the Micro checkout so Go resolves that pinned
dependency. Generate to a temporary file because `mouse.go` also contains
constructors and constants that Micro does not expose to plugins:

```sh
go-luacats <path/to/pinned/tcell/mouse.go> <temporary-output.lua>
```

The curated `lib/tcell/mouse.lua` keeps the `EventMouse` methods reachable on
callback arguments and the `ButtonMask` alias. `ModMask` is an integer alias
defined alongside it; avoid generating `key.go` just for this type, since that
adds unrelated key events and constants.

### Go standard library

Use `go doc -src` to provide a specific standard-library declaration to `go-luacats` on stdin:

```sh
go doc -src log.Println | go-luacats - > ./lib/log/Println.lua
```

See the [`go-luacats` README][go-luacats] for the full CLI options and supported declarations.

---

## License

This project is licensed under the [MIT License](./LICENSE). See [LICENSE](./LICENSE) file for details.

[micro-plugins-md]: https://github.com/micro-editor/micro/blob/master/runtime/help/plugins.md
[Lua-Extension]: https://marketplace.visualstudio.com/items?itemName=sumneko.lua
[go-luacats]: https://github.com/Shresht7/go-luacats
