# derail

## Button to attach/detach a Karousel floating tile window

This Plasmoid was created because Karousel has no way to reattach a floating window back to the tiling grid other than a keybind, which is cumbersome to use and impossible to trigger in a _touchscreen-only_ system.

## Usage

Just add it to a panel, then click the window you want to attach/detach from the grid and then click this button to attach or detach it from the Karousel grid.

## Limitations

- It only works when placed inside a panel. It doesn't work when placed directly as a widget on the desktop because it steals the window focus and cancels the floating toggle.

## Build and inststall

```make install```

To upgrade later e.g. when this extension receives an update, issue:

```make upgrade```

See `make info` for more options.

Place this plasmoid on a panel.
