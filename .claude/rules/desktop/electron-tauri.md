---
paths:
  - "src/electron/**"
  - "src/tauri/**"
---

# Desktop Rules (Electron/Tauri)

## Rules

1. **Security**: contextIsolation: true, nodeIntegration: false always
2. **IPC**: Use preload scripts with contextBridge — never expose node directly
3. **CSP**: Content Security Policy enforced in renderer
4. **File Access**: All file system operations go through main process commands
5. **Auto-Updates**: Signed updates with integrity verification
6. **Performance**: Main process < 200MB memory, renderer < 300MB
7. **Native APIs**: Platform-specific code in separate files with graceful degradation
8. **Packaging**: Optimize binary size, strip debug symbols for release