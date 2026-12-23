# NEXUS — Desktop Command Centre

NEXUS is an independent KDE Plasma desktop widget developed by CyperSonic.

It is designed to work alongside Chronos Core without sharing its package identity or installation lifecycle.

## Architecture

- Backend: Single Python backend
- Navigation: Hybrid dashboard with persistent overview and secondary tabs
- Process controls: Process inspection and safe termination with confirmation
- Interface: Qt Quick / QML
- Platform: KDE Plasma 6
- Package ID: com.cypersonic.nexus

## Planned Modules

1. System Overview
2. Process Radar
3. Network Intelligence
4. System Event Feed
5. Command Deck

## Development Roadmap

### Phase 1 — Foundation
- Independent Plasma package
- Initial dashboard interface
- Navigation structure
- Package validation

### Phase 2 — System Intelligence
- CPU and memory monitoring
- Storage monitoring
- Network throughput
- Configurable refresh intervals

### Phase 3 — Process Radar
- Running process information
- CPU and memory sorting
- Safe process termination with confirmation

### Phase 4 — Event Engine
- System events
- Resource alerts
- Network status events

### Phase 5 — Command Deck
- Desktop quick actions
- KDE integration
- User-configurable shortcuts

## Development Status

Phase 1 is under development. Runtime validation on Plasma 6 is pending.

## Installation

NEXUS targets KDE Plasma 6.

From the repository root:

    kpackagetool6 --type Plasma/Applet --install ./nexus

To upgrade:

    kpackagetool6 --type Plasma/Applet --upgrade ./nexus

After installation, add NEXUS through the Plasma desktop widget picker.

## Runtime Testing

- NEXUS appears in the widget picker.
- NEXUS opens without QML errors.
- All four navigation tabs switch correctly.
- The system overview remains visible when switching tabs.
- NEXUS and Chronos Core coexist on the desktop.
