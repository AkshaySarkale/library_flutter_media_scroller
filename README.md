# library_flutter_media_scroller

A modern, lightweight, and highly customizable Flutter expandable action menu package with smooth animations, controller support, badges, haptic feedback, custom positioning, multiple animation types, and beautiful floating action menu interactions.

## When To Use

* **Social Media Applications**: Like, comment, share, and save actions.
* **Video Applications**: Reels, Shorts, and TikTok-style action menus.
* **Productivity Apps**: Quick-access actions and shortcuts.
* **Dashboard Applications**: Floating action groups.
* **E-commerce Apps**: Product action menus.
* **Media Applications**: Favorite, bookmark, download, and share controls.
* **Utility Applications**: Expandable tool menus.

## Perfect For

* **Instagram Reels UI**
* **YouTube Shorts UI**
* **TikTok Style Menus**
* **Expandable FAB Menus**
* **Quick Action Panels**
* **Floating Navigation Menus**
* **Social Interaction Widgets**

## Features

| Feature                      | Status    |
| ---------------------------- | --------- |
| ✅ Expand / Collapse Menu     | Supported |
| ✅ Dynamic Actions            | Supported |
| ✅ Controller Support         | Supported |
| ✅ Programmatic Open / Close  | Supported |
| ✅ Multiple Expand Directions | Supported |
| ✅ Multiple Animation Types   | Supported |
| ✅ Notification Badges        | Supported |
| ✅ Haptic Feedback            | Supported |
| ✅ Custom Button Colors       | Supported |
| ✅ Custom Button Shapes       | Supported |
| ✅ Custom Sizes               | Supported |
| ✅ Custom Animation Curves    | Supported |
| ✅ Custom Animation Duration  | Supported |
| ✅ Auto Close On Action Tap   | Supported |
| ✅ Menu State Callbacks       | Supported |
| ✅ Accessibility Support      | Supported |
| ✅ Null Safe                  | Supported |
| ✅ Material 3 Compatible      | Supported |

## Supported Directions

```dart
ExpandDirection.up
ExpandDirection.down
ExpandDirection.left
ExpandDirection.right
```

## Supported Animation Types

```dart
AnimationType.slide
AnimationType.scale
AnimationType.fade
AnimationType.slideScale
```

## Supported Positions

```dart
MediaScrollerPosition.bottomRight
MediaScrollerPosition.bottomLeft
MediaScrollerPosition.topRight
MediaScrollerPosition.topLeft
```

## Supported Haptic Types

```dart
HapticType.none
HapticType.light
HapticType.medium
HapticType.heavy
```

## Parameters

| Parameter            | Type                    | Description            |
| -------------------- | ----------------------- | ---------------------- |
| controller           | MediaScrollerController | Programmatic control   |
| actions              | List<MediaAction>       | Action list            |
| position             | MediaScrollerPosition   | Menu position          |
| expandDirection      | ExpandDirection         | Expansion direction    |
| animationType        | AnimationType           | Animation style        |
| hapticType           | HapticType              | Haptic feedback style  |
| mainButtonColor      | Color                   | Main FAB color         |
| actionButtonColor    | Color                   | Action button color    |
| actionIconColor      | Color                   | Action icon color      |
| labelBackgroundColor | Color                   | Label background color |
| spacing              | double                  | Space between actions  |
| mainButtonSize       | double                  | Main button size       |
| actionButtonSize     | double                  | Action button size     |
| duration             | Duration                | Animation duration     |
| curve                | Curve                   | Animation curve        |
| closeOnActionTap     | bool                    | Auto close menu        |
| onMenuOpened         | VoidCallback            | Open callback          |
| onMenuClosed         | VoidCallback            | Close callback         |
| onMenuToggle         | Function(bool)          | Toggle callback        |

## Installation

Add this to your package's `pubspec.yaml` file:

```yaml
dependencies:
  library_flutter_media_scroller: latest_version
```

OR

```yaml
dependencies:
  library_flutter_media_scroller:
    git:
      url: https://github.com/Excelsior-Technologies-Community/library_flutter_media_scroller.git
```

Or run:

```bash
flutter pub add library_flutter_media_scroller
```

## Import

```dart
import 'package:library_flutter_media_scroller/library_flutter_media_scroller.dart';
```

## Basic Usage

```dart
MediaScroller(
  actions: [
    MediaAction(
      icon: Icons.favorite,
      onTap: () {},
    ),
  ],
)
```

## Instagram Style Example

```dart
MediaScroller(
  expandDirection: ExpandDirection.up,
  animationType: AnimationType.slideScale,
  actions: [
    MediaAction(
      icon: Icons.favorite,
      badgeCount: 5,
      onTap: () {},
    ),
    MediaAction(
      icon: Icons.comment,
      badgeCount: 12,
      onTap: () {},
    ),
    MediaAction(
      icon: Icons.share,
      onTap: () {},
    ),
    MediaAction(
      icon: Icons.bookmark,
      onTap: () {},
    ),
  ],
)
```

## Controller Example

```dart
final controller = MediaScrollerController();

controller.open();

controller.close();

controller.toggle();
```

## Full Example

```dart
MediaScroller(
  controller: controller,
  position: MediaScrollerPosition.bottomRight,
  expandDirection: ExpandDirection.left,
  animationType: AnimationType.slideScale,
  duration: Duration(milliseconds: 500),
  curve: Curves.elasticOut,
  hapticType: HapticType.medium,
  mainButtonColor: Colors.blue,
  actionButtonColor: Colors.white,
  actionIconColor: Colors.blue,
  labelBackgroundColor: Colors.black87,
  spacing: 75,
  mainButtonSize: 60,
  actionButtonSize: 48,
  closeOnActionTap: true,
  actions: [
    MediaAction(
      icon: Icons.favorite,
      badgeCount: 5,
      onTap: () {},
    ),
    MediaAction(
      icon: Icons.comment,
      badgeCount: 12,
      onTap: () {},
    ),
    MediaAction(
      icon: Icons.share,
      onTap: () {},
    ),
    MediaAction(
      icon: Icons.bookmark,
      onTap: () {},
    ),
  ],
)
```

## MediaAction

```dart
MediaAction(
  icon: Icons.favorite,
  label: "Like",
  badgeCount: 5,
  tooltip: "Like this content",
  onTap: () {},
)
```

## Notification Badges

Supports:

```text
5
12
99+
```

Example:

```dart
MediaAction(
  icon: Icons.notifications,
  badgeCount: 120,
)
```

Displays:

```text
99+
```

## Controller Support

Programmatically control menu state.

```dart
controller.open();

controller.close();

controller.toggle();
```

## Menu Callbacks

```dart
onMenuOpened: () {}

onMenuClosed: () {}

onMenuToggle: (isOpen) {}
```

## Demo Vedio
Expandable Floating Action Menu

<img src="assets/demo1.gif.gif" height="300">

<img src="assets/demo2.gif" height="300">

<img src="assets/demophoto.jpg" height="300">

## License

MIT License

Copyright (c) 2026 Excelsior Technologies

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:
The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.
THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
 
