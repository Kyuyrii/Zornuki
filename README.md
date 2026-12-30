<h1 align="center">
<img src="io.github.kyuyrii.zornuki.svg" width="140" height="140">
  <br>
  Zornuki
</h1>

<p align="center">
  Qt frontend for Legendary
</p>

<h1 align="center">
<a href="https://snapcraft.io/zornuki">
    <img width='180' alt="Get it from the Snap Store" src="https://snapcraft.io/en/dark/install.svg" />
  </a>
</h1>

<p align="center">
  <img width="842" height="483" src="metainfo/zornuki_lubuntu.png" />
</p>

## What is Zornuki?
A Qt app that uses Legendary to transfer and run Epic Games titles.

It's built with PySide6, uses only QtWidgets to integrate well with LXQt, and consequently with KDE.


## About paths

Zornuki uses the `$HOME/App/Zornuki` folder by default, with the exception of the Flatpak version.

In Snapd, if the `home` plug is disconnected, `$SNAP_USER_COMMON/App/Zornuki` will be used.

In the code, `zornuki_dir` is used to correct paths, but it can cause problems if the files are pointing to an existing `zornuki_dir` that is not the current `zornuki_dir`.

In Flatpak, Zornuki uses `$HOME/.var/app/io.github.kyuyrii.zornuki/data/Zornuki`, but the `zornuki-settings.toml` file is located in `$HOME/.var/app/io.github.kyuyrii.zornuki/config/Zornuki/config`.

## About document portal

The Document Portal is automatically used in Snapd and Flatpak when there is no direct path access.

Using it in the shortcut manager doesn't cause any problems.

## About the Run in prefix function

This function allows you to run Wine tools: winecfg, control, explorer, and notepad.

It's possible to select a folder instead of just the executable files within it.
This is useful if you want to run an executable via the Document Portal and it needs to access other files in the same folder.

## About arguments and environmental variables

You can see the available options when running Zornuki by adding `--help` after the command.

```
Arguments:
  --list-conjurations                   List the existing conjurations.
  --start-conjuration NAME              Start a specific conjuration, enclose the NAME in double quotes or normalize it.
  --start-random-conjuration            Start a random conjuration
  --stop-and-start-conjuration NAME     Stop the current conjuration and start a specific conjuration.
  --stop-and-start-random-conjuration   Stop the current conjuration and start a random conjuration
  --stop-conjuration                    Stop the current conjuration.
  --toggle-window                       Show or hide the main window
  --close-zornuki                       Stop the current conjuration and close Zornuki.
  --help                                Show this help message

Environment variables:
  ZORNUKI_HOME_DIR                      Defines where Zornuki will create the App/Zornuki folder.
  ZORNUKI_DISABLE_UMU                   Set the value to '1' to disable the use of UMU.
  ZORNUKI_CONJURATION_LOG               Set the value to '1' to create .log files in subfolders of Zornuki/log.
  ZORNUKI_LEGENDARY_AUTH_LOG            Set the value to '1' to show user information in the terminal when starting a conjuration.
  LEGENDARY_CONFIG_PATH                 Defines the configuration directory used by Legendary.
```

## About translations

Zornuki translations are `.toml` files; they can be viewed and edited with common text editors.

To test translations, add them to `$HOME/App/Zornuki/translation` or `$HOME/.var/app/io.github.kyuyrii.zornuki/data/Zornuki/translation` if you are using the Flatpak version.

## Zornuki caller

`zornuki-caller` is just a small script that can be used by apps like `rofi` to list existing conjurations, show or hide the Zornuki window, start a random conjuration, stop an conjuration, and close Zornuki.

I used emojis instead of text so that these options don't appear in the search.

`zornuki-caller` uses arguments that don't ask the user for confirmation before stopping the current conjuration to start another.

The idea is that it will be called via a keyboard shortcut, with the argument of the app that will be used, for example, `zornuki-caller --rofi`

## About dependencies and build

Zornuki itself only needs to have PySide6 available on the system.

On Ubuntu 26.04, the necessary packages are:
```
make python3-pyside6.qtwidgets python3-pyside6.qtcore python3-pyside6.qtgui python3-pyside6.qtnetwork python3-pyside6.qtdbus
```

The default `PREFIX=` is `$HOME/.local`

To install, use the `make` command.

To install with `zornuki-caller`, use `make INSTALL_ZORNUKI_CALLER=1`.

To uninstall, use `make uninstall`.

## About Wine
Games run via Wine may require GStreamer packages that are not installed by default.

If you are not using a Snap or Flatpak version, it is a good precaution to install the packages equivalent to those found in Ubuntu 26.04:
```
gstreamer1.0-plugins-base gstreamer1.0-plugins-good gstreamer1.0-plugins-bad gstreamer1.0-plugins-extra gstreamer1.0-plugins-ugly gstreamer1.0-libav gstreamer1.0-vaapi gstreamer1.0-gl libgstreamer1.0-0 libgstreamer-gl1.0-0 libgstreamer-plugins-base1.0-0 libgstreamer-plugins-bad1.0-0 libgstreamer-plugins-extra1.0-0 libsdl2-classic libsdl2-2.0-0 libsdl3-0
```

## About other things
The app icon came from <a href="https://www.svgrepo.com" target="_blank">SVG Repo</a>

The arts and icons are sourced from SteamGridDB. An API key must be added to the Zornuki settings.

It's possible to add a GitHub token in the Zornuki settings to avoid the 403 error.
