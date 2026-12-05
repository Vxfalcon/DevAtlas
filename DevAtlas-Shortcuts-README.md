# DevAtlas

DevAtlas is a Windows desktop companion, offline programming handbook, and C++ practice lab. It includes 240 references on C++, Windows APIs, systems programming, and developer tools.

## Get started

1. Extract the entire `DevAtlas-shortcuts-win-x64.zip` archive. Keep `DevAtlas.exe`, its DLLs, and its supporting folders together.
2. If an older copy is running, choose **Exit DevAtlas** from its tray menu before launching the new copy.
3. Run **DevAtlas.exe**. This Windows x64 build requires the [.NET 10 Desktop Runtime](https://dotnet.microsoft.com/en-us/download/dotnet/10.0).
4. Click the robot to open the handbook, or press **Ctrl + Alt + D** while the companion is running. Look in the Windows tray overflow if the DevAtlas icon is hidden.

## Keyboard shortcuts

| Action | Default shortcut |
| --- | --- |
| Open the full handbook from any app | Ctrl + Alt + D |
| Open Quick Reference from any app | Ctrl + Alt + Space |
| Search the handbook | Ctrl + F |
| Close Quick Reference or return to the companion | Esc |
| Open the practice lab | Ctrl + Shift + L |
| Compile the exercise | F7 |
| Compile and run the exercise | Ctrl + F5 |
| Format C++ code | Ctrl + Shift + F |
| Save the practice draft | Ctrl + S |

To change a binding, open **Settings → Keyboard shortcuts**, select the current shortcut, and press the new keys. **Clear** disables a binding. **Reset** restores its default. If Windows reports a global shortcut is unavailable, choose a different combination.

## Compile, run, and format C++

Open **Settings → C++ toolchain**. Leave the executable names as `clang++` and `clang-format` for auto-detection, or use **Browse** to select their full paths. You need a working Windows Clang C++ toolchain for compilation and clang-format for automatic formatting.

- **Test compiler** builds and runs a separate sample that prints `42`. It leaves your draft untouched.
- **Compile** builds and links the current exercise.
- **Compile and run** asks for confirmation, then reports build diagnostics and program output separately. Native code runs with your Windows account.
- **Format code** applies four-space indentation and standard C++ formatting. Press **Ctrl + Z** in the editor to undo it.

If **Count digits in a string** prints `0` with **Build passed · output differs**, the toolchain worked. The starter function still returns `0`. Complete it to produce the expected `3`. If **Test compiler** fails, check **Settings → C++ toolchain** and select the compiler from your installed toolchain.

## Customize the companion

Open **Settings → Companion** to choose **Atlas**, **Ember**, **Mochi**, or **Orbit**. The handbook and Quick Reference follow the robot’s palette. Choose **Classic**, **UwU**, or **Pixel** to override its face.

Move your pointer back and forth across the desktop robot’s forehead without holding the mouse button to see it blush and show hearts. **Preview reaction** demonstrates the expression in Settings. **Reduce motion** skips window transitions and keeps the hearts stationary.

## Update or back up

Your default profile lives in `%LOCALAPPDATA%\DevAtlas`, so extracting a new app version to another folder keeps your settings and workspace. DevAtlas works offline for handbook search, notes, bookmarks, and practice. Use the backup controls in Settings to export personal items and learning progress.

## Build from source

Extract `DevAtlas-shortcuts-source.zip`, open the source folder in PowerShell, and use the Windows x64 .NET 10 SDK.

```powershell
dotnet build .\DevAtlas.csproj -c Release
dotnet run --project .\Tests\DevAtlas.Tests.csproj -c Release
dotnet run --project .\Tests\DevAtlas.Tests.csproj -c Release -- --compiler
pwsh -File .\Build-Release.ps1
```
