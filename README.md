# DEFCON Alert Demo

A small Flutter app that uses `AnimatedContainer` to build a mock military DEFCON alert panel — tap Escalate/De-escalate and the panel smoothly animates its size and color to the new alert level instead of snapping instantly.

**Widget presentation focus: `AnimatedContainer`.** `AnimatedContainer` is a `Container` that automatically animates any change to its own properties (size, color, decoration, etc.) over a given duration, without needing a manual `AnimationController`. Here it drives the alert panel in [`lib/main.dart`](lib/main.dart), inside `_DefconAlertScreenState.build()`.

## Screenshot

![DEFCON Alert Demo screenshot](screenshots/app_screenshot.png)

## Run instructions

```
flutter pub get
flutter run -d chrome   # or: flutter run -d windows
```

Tap **Escalate** / **De-escalate** to move between DEFCON 5 (peacetime) and DEFCON 1 (max alert). Use the **Slow transition / Fast transition** switch to change how long the panel takes to animate.

## The 3 properties I demoed on `AnimatedContainer`

- **`width` / `height`** — the panel grows as the alert level escalates (from `160px` at DEFCON 5 up to `320px` at DEFCON 1). Tapping Escalate/De-escalate changes these values, and `AnimatedContainer` animates the resize instead of jumping to the new size.
- **`decoration` (`color`)** — a `BoxDecoration` whose `color` is tied to the current DEFCON level (green → blue → amber → orange → red). When the level changes, `AnimatedContainer` animates the color transition on its own.
- **`duration`** — how long the resize/color animation takes. The Slow/Fast switch toggles this between `1500ms` and `300ms`, so you can see the same state change happen slowly or almost instantly.

## Credits

Base project scaffolded from the standard `flutter create` template. All widget/UI code is my own.
