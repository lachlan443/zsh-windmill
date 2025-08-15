# zsh-windmill

A zsh plugin for easy integration with the Windmill CLI. This plugin will display the currently active Windmill workspace in your terminal prompt, and provides aliases for common Windmill CLI commands.

![Windmill Prompt Example](prompt.png)

> **Note:** This plugin currently works best when sourced directly in your `.zshrc` rather than using Oh My Zsh's standard plugin loading mechanism. If you'd like to help make it compatible with standard Oh My Zsh plugin loading, feel free to raise a pull request!


## Prerequisites

- [Oh My Zsh](https://github.com/ohmyzsh/ohmyzsh)
- [Windmill CLI](https://www.windmill.dev/docs/advanced/cli/installation)


## Install

1.  **Clone this repository** into your oh-my-zsh custom plugins directory:

    ```bash
    git clone https://github.com/lachlan443/zsh-windmill.git ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-windmill
    ```

2.  **Install the modified robbyrussell theme** - This repository includes a modified version of the default `robbyrussell` theme that has Windmill workspace integration built-in. It will display your active Windmill workspace alongside your git branch in the prompt:

    ```bash
    # Backup your existing theme first
    cp ~/.oh-my-zsh/themes/robbyrussell.zsh-theme ~/.oh-my-zsh/themes/robbyrussell.zsh-theme.backup
    
    # Copy the Windmill-enabled theme
    cp ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-windmill/robbyrussell.zsh-theme ~/.oh-my-zsh/themes/
    ```

3.  **Add the plugin to your `.zshrc`** by sourcing it directly (not via the plugins array):

    ```bash
    echo 'source ~/.oh-my-zsh/custom/plugins/zsh-windmill/windmill.plugin.zsh' >> ~/.zshrc
    ```

4.  **Ensure your theme is set** in your `.zshrc`:

    ```bash
    ZSH_THEME="robbyrussell"
    ```

5.  **Reload your shell**: `exec zsh`

**Note:** The Windmill workspace will only appear in your prompt when you are inside a directory containing a Windmill project (`wmill.yaml` or `wmill-lock.yaml`).


## Aliases

This plugin provides the following aliases for common `wmill` commands:

| Alias | Command | Description |
| ----- | ------- | ----------- |
| `wm` | `wmill` | Base windmill command |
| `wmv` | `wmill version` | Show version information |
| `wmu` | `wmill upgrade` | Upgrade wmill executable |
| `wmi` | `wmill init` | Bootstrap a windmill project |
| `wmw` | `wmill workspace` | Workspace related commands |
| `wmwa` | `wmill workspace add` | Add a workspace |
| `wmws` | `wmill workspace switch` | Switch to another workspace |
| `wmwr` | `wmill workspace remove` | Remove a workspace |
| `wmww` | `wmill workspace whoami` | Show currently active user |
| `wmwb` | `wmill workspace bind` | Bind current Git branch to active workspace |
| `wmwu` | `wmill workspace unbind` | Remove workspace binding from current Git branch |
| `wmsp` | `wmill sync pull` | Pull remote changes and apply locally |
| `wmsl` | `wmill sync push` | Push local changes and apply remotely |
| `wms` | `wmill sync` | Sync local with remote workspace |
| `wmsc` | `wmill script` | Script related commands |
| `wmscp` | `wmill script push` | Push a local script spec |
| `wmscs` | `wmill script show` | Show a script's content |
| `wmscr` | `wmill script run` | Run a script by path |
| `wmscb` | `wmill script bootstrap` | Create a new script |
| `wmscg` | `wmill script generate-metadata` | Re-generate script metadata |
| `wmf` | `wmill flow` | Flow related commands |
| `wmfp` | `wmill flow push` | Push a local flow spec |
| `wmfr` | `wmill flow run` | Run a flow by path |
| `wmfb` | `wmill flow bootstrap` | Create a new empty flow |
| `wmfgl` | `wmill flow generate-locks --yes` | Re-generate lock files of inline scripts |
| `wma` | `wmill app` | App related commands |
| `wmap` | `wmill app push` | Push a local app |
| `wmr` | `wmill resource` | Resource related commands |
| `wmrp` | `wmill resource push` | Push a local resource spec |
| `wmrtl` | `wmill resource-type list` | List all resource types |
| `wmrtp` | `wmill resource-type push` | Push a local resource type spec |
| `wmva` | `wmill variable add` | Create a new variable |
| `wmvp` | `wmill variable push` | Push a local variable spec |
| `wmschp` | `wmill schedule push` | Push a local schedule spec |
| `wmua` | `wmill user add` | Create a user |
| `wmur` | `wmill user remove` | Delete a user |
| `wmuct` | `wmill user create-token` | Create user token |
| `wmd` | `wmill dev` | Launch dev server with HMR |
| `wmh` | `wmill hub` | Hub related commands |
| `wmhp` | `wmill hub pull` | Pull supported definitions |
| `wmfol` | `wmill folder` | Folder related commands |
| `wmfolp` | `wmill folder push` | Push a local folder spec |
| `wmt` | `wmill trigger` | Trigger related commands |
| `wmtp` | `wmill trigger push` | Push a local trigger spec |
| `wmc` | `wmill completions` | Generate shell completions |
| `wmcb` | `wmill completions bash` | Generate bash completions |
| `wmcf` | `wmill completions fish` | Generate fish completions |
| `wmcz` | `wmill completions zsh` | Generate zsh completions |
| `wmwg` | `wmill worker-groups` | Display worker groups |
| `wmwgp` | `wmill worker-groups pull` | Pull worker groups configs |
| `wmwgl` | `wmill worker-groups push` | Push worker groups configs |
| `wmwrk` | `wmill workers` | List all workers by groups |
| `wmq` | `wmill queues` | List all queues with metrics |
| `wmin` | `wmill instance` | Instance related commands |
| `wmina` | `wmill instance add` | Add a new instance |
| `wminr` | `wmill instance remove` | Remove an instance |
| `wmins` | `wmill instance switch` | Switch current instance |
| `wminp` | `wmill instance pull` | Pull instance settings/configs |
| `wminl` | `wmill instance push` | Push instance settings/configs |
| `wminw` | `wmill instance whoami` | Show currently logged-in user info |
| `wmg` | `wmill gitsync-settings` | Manage git-sync settings |
| `wmgp` | `wmill gitsync-settings pull` | Pull git-sync settings from backend |
| `wmgl` | `wmill gitsync-settings push` | Push git-sync settings to backend |
| `wmaa` | `wmill script generate-metadata && wmill sync push` | Generate script metadata and sync |
| `wmfa` | `wmill flow generate-locks --yes && wmill sync push` | Generate flow locks and sync |
| `wmup` | `wmill sync pull && wmill sync push` | Pull then push (update) |
| `wmst` | `wmill sync pull --dry-run 2>/dev/null \|\| echo "No changes to pull"` | Check sync status |

