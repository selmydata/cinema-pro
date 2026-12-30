# Sony Cinema Pro UI reference

The attached Xperia 1 II Cinema Pro frame collection is the visual source of truth for the port. Recovered XML resources are useful implementation material, but the captured interface takes precedence wherever the reconstructed implementation differs.

## Main camera screen

- Keep the app in landscape.
- Keep the live preview on the left, with the narrow settings column on the right.
- Preserve the low-profile bottom status strip: audio meters, timecode, HDR/codec, battery, memory, level, DISP, Grab, and the circular REC control.
- Keep controls inside their own regions. Settings selectors must never float over or cover the live viewfinder.
- The right side is a compact Sony-style tile/menu column, not a stack of modern cards.

## Global menu

The menu is a vertically scrollable list in the right-hand pane. The captured order is:

1. Open project
2. Cinema Library
3. Stabilizer
4. Metered manual
5. Frame lines
6. Grid lines
7. Level
8. Level calibration
9. Intelligent wind filter
10. Tutorial

State values are aligned at the right edge and use the Sony amber accent. The menu must scroll naturally; the top and bottom screenshots are different positions in the same list.

## Setting selectors

- ISO and Shutter use a compact five-row vertical wheel in the right pane. The active value sits in a full-width amber band with a dark selection dot.
- The current value is also visible in the selector header (for example, ISO / Auto).
- ISO choices are plain numeric values, not labels prefixed with “ISO”.
- Shutter values include the shutter-angle equivalent and reciprocal exposure time.
- White Balance is a dedicated WB panel with Custom, Auto, Tungsten, and Fluorescent choices. The active choice is highlighted; temperature and tint sliders sit beneath the list.
- Focus is a separate focus-control panel. It has an infinity-to-near distance control, A/B focus markers, directional adjustment, AF, and OK controls. It is not a generic list of preset distances.

## Viewfinder overlays

- Frame lines and composition grid are independent controls.
- Metered manual places the exposure meter over the lower-left area of the viewfinder. It should reflect the camera's auto-exposure baseline against the selected manual ISO/shutter values.
- The live electronic level belongs in the bottom status area and is independently switchable.

## Recording transition

When recording starts:

- Expand the live viewfinder into the area normally occupied by the right-hand tiles.
- Keep the right-hand column width, but clear its tile contents so it becomes a dark empty strip.
- Hide the settings tiles, clip thumbnails, DISP and Grab controls.
- Retain the recording timecode and essential status values; show the timecode in red.
- Replace the REC control with the stop-recording state.

When recording stops or fails, restore the normal preview width and all hidden controls.

## Projects

Open project enters a separate Projects screen. The screen has a title bar and a two-column project grid, with New project as the first card. Selecting a project returns to the camera screen with that project active.

## Captured reference frames

- `1-THIRD-OR-THE-FIRST-THING-YOU-SEE-ON-MENU.jpg` — top of global menu.
- `TWO-THIRD-OF-A-SCROLL-ON-THE-MENU.jpg` and `100-PERCENT-AT-THE-BOTTOM-ON-THE-MENU.jpg` — scroll behavior and lower menu entries.
- `ISO-TILE-PREVIEW.jpg` and `SHUTTER-TILE-PREVIEW.jpg` — ISO and Shutter wheel appearance.
- `WHITE-BALANCE-MENU-TILE.jpg` — WB list and two adjustment sliders.
- `FOCUS-SETTINGS-TILE.jpg` and `FOCUS-SETTINGS-AFTER-CLICKING-ON-AN-OPTION.jpg` — focus control and A/B adjustment panel.
- `METERED-MANUAL-ENABLED-THERES-A-METER-AT-THE-VIEWFINDER.jpg` — exposure meter placement.
- `THE-VIEWFINDER-EXPANDS-AFTER-PRESSING-RECORD-AND-TILES-ARE-HIDDEN-,-RETRACTS-AFTER-FINISHING-AND-REVEALS-THE-TILES.jpg` — recording layout transition.
- `AFTER-CLICKING-OPEN-PROJECT.jpg` — Projects screen.
- `THE-XPERIA-1-II-CINEMA-PRO-APP-REF-SCREENSHOTS.jpg` — overall camera screen proportions and tile placement.
