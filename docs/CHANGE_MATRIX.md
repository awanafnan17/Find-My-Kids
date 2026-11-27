# Verified change matrix

This matrix is derived from a direct comparison of the private baseline and modified decompiled trees. No third-party source files are included here.

| Area | Private path | Verified difference | Intended effect |
| --- | --- | --- | --- |
| Wear OS declaration | `AndroidManifest.xml` | Watch feature and standalone wearable metadata added | Present the package as a watch-capable application |
| Foreground services | `AndroidManifest.xml` | Additional foreground-service permissions and service types | Adapt service declarations for newer Android behavior |
| Display scaling | `smali_classes26/org/findmykids/app/App.smali` | Sub-500-pixel display check and 50 DPI override | Compress phone-scale UI into a watch viewport |
| Map gestures | `smali_classes10/org/findmykids/app/newarch/view/map/GMapView.smali` | Scroll, zoom, tilt, and zoom-control settings enabled | Make the map usable without phone-only controls |
| Round safe area | Same map view | Map padding added around the circular viewport | Keep controls inside the visible region |
| Custom controls | `smali_classes9/org/findmykids/app/views/MapZoomControls*.smali` | Four files exist only in the modified tree | Add direct zoom interaction |
| Map layout | `res/layout/fragment_map_main.xml` | Custom zoom view and constraint changes | Place map controls in the watch layout |
| Information panel | Same map layout | Maximum height set to 60 DIP | Reduce obstruction at the bottom of a round screen |
| Rebuild cycle | Private archive root | Multiple unsigned, aligned, and signed variants through v39 | Support iterative installation and validation |

## Evidence classification

| Evidence | Result | Interpretation |
| --- | --- | --- |
| `round-screen-map-v38.png` | Map rendered | Confirms partial round-screen compatibility |
| `round-screen-controls-v38.png` | Zoom controls visible | Confirms interaction changes were present |
| `v39-anr.png` | Application did not respond | Confirms a later stability blocker |

