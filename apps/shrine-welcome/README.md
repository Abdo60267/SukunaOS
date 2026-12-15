# Shrine Welcome

A first-party welcome application prototype for the Shrine Desktop. The first version demonstrates the intended visual language and onboarding flow; it is not yet integrated into the installer or release image.

## Run

On a development system with Qt 6 Quick Controls installed:

```sh
qml6 Main.qml
```

The application is deliberately self-contained and does not require root access. System-changing actions belong in separately audited services and must use polkit authorization.
