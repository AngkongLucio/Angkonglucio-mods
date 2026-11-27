# AngkongLucio-Pro

An independent SwiftUI rebuild inspired by the feature categories observed in the user's reference package. This project does not reuse Vanson source code, binaries, branding, license enforcement, or credit services.

## Planned feature areas

- App/process browser and authorized target attachment
- Memory search, hex viewer/editor, and structure inspection
- Pointer-chain and signature/AOB tooling
- Static patch workspace and patch backup/import/export
- Script workspace
- Dylib workshop and IPA packaging workflow
- ARM64/ARM64e assembly and disassembly workspace
- Mod-menu configuration and preview
- AI assistant with user-supplied provider/API key
- MCP bridge with explicit authentication
- AngkongLucio-owned account, license, and usage services

The list is a feature inventory inferred from static strings in the reference binary; individual screens and behavior still need validation. This app is a clean implementation, not a binary patch or a clone of proprietary internals.

## Build

Open `project.yml` with XcodeGen, or run:

```sh
brew install xcodegen
xcodegen generate
xcodebuild -project AngkongLucioPro.xcodeproj -scheme AngkongLucioPro -sdk iphoneos -configuration Debug CODE_SIGNING_ALLOWED=NO build
```

Device installation requires signing with the user's own Apple development identity or an appropriate sideloading workflow.
