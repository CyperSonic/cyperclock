# CyperClock

A minimal, customizable digital clock widget for KDE Plasma.

## Features
- Live digital clock with seconds.
- Current weekday and date.
- Translucent dark glass appearance.
- Elegant Royal Gold accents.
- Native KDE Plasma integration.

## Technology Stack
- QML
- JavaScript
- Qt 5
- KDE Plasma 5
- Plasma Applet Framework

## Requirements
- KDE Plasma 5.27+
- Qt 5.15+
- Plasma SDK

## Installation

```bash
git clone https://github.com/CyperSonic/cyperclock.git
cd cyperclock
kpackagetool5 --type Plasma/Applet --install .
```

## Testing

```bash
plasmoidviewer --applet com.cypersonic.cyperclock
```

## License
MIT License.