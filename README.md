# Rogue Factory

A roguelike factory-building game made with Godot 4.8 (GDScript).

What the game is and how to check work against it: [docs/DESIGN.md](docs/DESIGN.md).

## Setup

1. Install [Docker Desktop](https://www.docker.com/products/docker-desktop/) (or Docker Engine on Linux)
   and [JetBrains Rider](https://www.jetbrains.com/rider/) via JetBrains Toolbox.
2. Download the Godot 4.8 editor for your OS from [godotengine.org/download](https://godotengine.org/download)
   and unzip it. No installer needed. Use the standard (non-.NET) build.
3. In Rider, open `.devcontainer/devcontainer.json` and choose **Create Dev Container and Mount Sources**.
   The container has headless Godot 4.8, GUT, gdtoolkit and the Claude Code CLI.
4. Open the project folder in the Godot editor to edit scenes and press F5 to play.

The editor runs on your machine; the container is for command-line work. Keep both on the same
Godot version (`GODOT_VERSION` in `.devcontainer/devcontainer.json`).

## Commands (inside the container)

| What | Command |
| --- | --- |
| Run tests | `godot --headless -s addons/gut/gut_cmdln.gd` |
| Lint GDScript | `gdlint scenes test` |
| Check formatting | `gdformat --check scenes test` |
| Re-import assets | `godot --headless --import` |
| Start Claude Code | `claude` (log in once; the login is kept in a Docker volume across rebuilds) |

Tests live in `test/unit/` and use [GUT](https://github.com/bitwes/Gut) 9.7.1 (`addons/gut/`).

To export builds from the container, rebuild it with `INSTALL_EXPORT_TEMPLATES` set to `"true"` in
`devcontainer.json` (adds about 1 GB of export templates).
