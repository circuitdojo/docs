# Using Circuit Dojo Zephyr Tools (Recommended)

- [SDK Setup - UI Workflow](#sdk-setup---ui-workflow)
  - [Installing Extension](#installing-extension)
    - [Run Setup](#run-setup)
    - [Init the repo](#init-the-repo)
    - [Then build the sample!](#then-build-the-sample)
  - [Flashing to your nRF9151](#newtmgr-used-to-load-your-application-via-usb-serial-bootloader)
  - [Testing it](#testing-it)

This page is all about getting your machine compiling code for the nRF9160 Feather using the new sidebar interface. Run into trouble during the process? Post your questions on the [community forum.](https://community.circuitdojo.com)

## Installing Extension

If you didn't already, install Visual Studio Code. You can download it from the [official website.](https://code.visualstudio.com/)

![Marketplace](/air-quality-wing/img/extension/marketplace.png)

The VSCode extension provides a streamlined setup experience through its sidebar interface. VSCode is required along with Python 3 and Git on your system before continuing.

Once Visual Studio code is installed, [download the extension here. 👈](https://marketplace.visualstudio.com/items?itemName=circuitdojo.zephyr-tools&ssr=false#overview)

Once loaded it will also install all necessary VSCode dependencies.

### Important system prerequisites

🚨 _Required for first time setup! Do not skip this step!_ 🚨

Then, install Git and Python if you don't have them already. As of 7/24/2025 >= Python 3.10 is required.

**Linux (Ubuntu/Debian):**

```
sudo apt install git python3 python3-pip
```

**macOS:**

```
brew install git python3
```

**Windows:**

- Download and install `git` [from here.](https://git-scm.com/download/win)
- Download and install `python` [from here.](https://www.python.org/downloads/)

### Run Setup

Open Visual Studio Code. You should see the Zephyr Tools sidebar on the left side. If the sidebar shows "Setup Required":

![Setup Required State](/img/setup-required.png)

Click the **"Run Setup"** button in the sidebar. This will start the setup process. When you're prompted to select a toolchain, select the latest version.

![Setup Progress](/img/setting-up-zephyr-tools-toolchain-choice.png)

Once selected, you can watch the progress in the output window:

![Setup Progress](/img/zephyr-tools-setup-output.png)

Wait for the setup to complete. The sidebar will update automatically when finished.

### Init the repo

Once setup is complete, the sidebar will show "Initialize Zephyr Project":

![Project Required State](/img/initialize-repo-prompt.png)

Click the **"Init Repo"** button in the sidebar. Navigate to the empt folder you want to initialize the project to. VSCode will re-open the workspace in the folder.

![Init repo with URL](/img/init-repo-url-prompt.png)

If you're new here, make sure you use this URL to start:

```
https://github.com/circuitdojo/nrf9160-feather-examples-and-drivers.git
```

You can leave the **branch name** blank to use the default branch.

![Init repo blank branch](/img/init-repo-branch-prompt.png)

The sidebar will show initialization progress while the repository is being set up:

![Initialization Progress](/img/init-repo-progress.png)

### Then build the sample!

Once initialization is complete, the sidebar will show the full interface with Quick Actions:

![Ready State](/img/ready-state.png)

Click the **"Build"** button in the Quick Actions section.

You'll be prompted for a **project** and **board**. Make sure the board matches the supported boards. Current supported board targets include:

Here's what it will look like:

![Choosing board](/img/board-choices.png)

For the nRF9151 Feather, you should choose `circuitdojo_feather_nrf9151/nrf9151/ns`.

![Choosing app](/img/sample-choices.png)

Once the build completes you should get a **Build complete!** popup along with some success messages in the terminal.

## Flashing to your device

Once built, you can flash your device using the `Zephyr Tools: Flash` command or click the `Flash` button on the Zephyr Tools Project pane:

![Project pane `Flash` command](img/vscode_tools_project_pane.png)

You can then view the console output by running the `Zephyr Tools: Serial Monitor` command or clicking the `Monitor` button in the Zephyr Tools Project pane:

![`Monitor` command](img/monitor_command.png)

## Testing it

You can quickly test if your SDK is set up correctly by checking out the [samples](samples.md).
