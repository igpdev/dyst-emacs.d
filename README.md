# ~/.emacs.d
A modular Emacs configuration with no external framework — just plain `.el` files and a few naming conventions.
Tested on **Ubuntu 24.04 + AwesomeWM v4.3**.
Frame transparency is enabled via `picom`. Without a compositor running, the alpha settings in `custom-ui.el` have no effect.

![Emacs startup](eimages/startup.png)

---

## Structure
```
.emacs.d/
├── init.el          # Loads everything
├── modules/
│   ├── core/        # Foundation: packages, paths, keybindings, UI, themes
│   ├── custom/      # Personal workflow helpers and overrides
│   └── packages/    # One file per package or feature, loaded recursively
│       ├── ai/
│       │   ├── ai__gptel.el
│       │   └── ...
│       ├── frontend/
│       │   ├── web__react-ts.el
│       │   └── ...
│       ├── backend/
│       │   ├── backend__python.el
│       │   └── ...
│       ├── completion__ivy.el
│       ├── ...
│       └── _disabled/   # Ignored at load time
├── themes/          # Standalone theme definitions
└── snippets/        # YASnippet snippets by major mode
```

`modules/packages/` is the main surface area. Drop a `*.el` file in (or any subdirectory) and it gets picked up on the next startup. Files prefixed with numbers (`00-`, `01-`, …) load first when order matters. Anything in `_disabled/` is ignored.

---

## Conventions
- **`core-*.el`** — loaded first, alphabetically. Sets up the runtime foundation.
- **`custom-*.el`** — loaded second. Personal helpers, project-specific config.
- **`packages/`** — everything else, recursively collected and loaded on `emacs-startup-hook`.
- **`category__feature.el`** — double underscore separates category from feature (e.g. `web__react-ts.el`, `ai__gptel.el`). Purely for grep-ability.

---

## Prerequisites

### General
- **nvm** — expected at `~/.nvm/alias/default` for Node path resolution.
- **ripgrep**, **fd** — used by search and project navigation packages.
  ```sh
  sudo apt install ripgrep fd-find
  ```
  Note: on Ubuntu `fd` is installed as `fdfind`. Symlink it:
  ```sh
  ln -s $(which fdfind) ~/.local/bin/fd
  ```

### AI (optional but recommended)
The AI modules (`gptel`, `minuet`, `aidermacs`) require [Ollama](https://ollama.com) running locally.
```sh
# Install Ollama, then pull a model
ollama pull qwen2.5-coder:7b-instruct-q4_K_M
```
Make sure `ollama serve` is running before starting Emacs, or set it up as a systemd service.

---

## Screenshots

### Init / Config overview
![Emacs init](eimages/emacs_init.png)

### CSV view
![CSV view](eimages/csv-view.png)

### Mermaid diagrams
![Mermaid](eimages/marmaid.png)

### Minuet autocompletion
![Minuet autocompletion](eimages/minuet_autocompletion.png)

### Pi agent
![Pi agent](eimages/pi_agent.png)

---

## Quick Start
```sh
git clone <repo> ~/.emacs.d
emacs
```
Packages install automatically on first run via `use-package`.

---

## Adding a Module
Drop any `*.el` file into `modules/packages/` and it will be loaded on the next startup. That's it.
