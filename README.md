# DevAtlas - coding assistance companion notebook

DevAtlas is a native Windows desktop companion and offline programming handbook. The first release includes a small library focused on practical C++ and Win32 process enumeration.

## Run the portable build

Extract the entire Windows x64 archive into a folder you can keep. Open **DevAtlas.exe**. Windows 10 version 1809 or later or Windows 11, and the x64 **.NET 10 Desktop Runtime**, are required. The Windows Desktop Runtime was already installed on the development machine. The executable and its supporting files need to stay together. [Get the .NET Desktop Runtime](https://dotnet.microsoft.com/en-us/download/dotnet/10.0).

- Click the robot to open the handbook. Drag it to move it. It remembers its position.
- Press **Esc** or use the upper-right close button to return to the companion.
- Press **Ctrl + Alt + Space** to open and focus handbook search. Change or disable the shortcut in **Settings**. Inside the handbook, **Ctrl + F** also focuses search.
- Use the DevAtlas tray menu to open, search, restore the companion, hide, or exit. The icon may be in the overflow area.
- Click a reference to read the explanation, copy a code sample, or follow a related topic. Search accepts API names, code terms, and selected beginner questions.
- Keep the extracted folder in a stable location if you enable **Start DevAtlas when I sign in**. Disable the option and exit from the tray before deleting or moving the app. A new copy in the same Windows account uses the existing settings.

Settings, companion position, and the last article are saved under `%LOCALAPPDATA%\DevAtlas\settings.json`. The app uses the current user's registry only for the optional sign-in setting. Handbook browsing and search work offline. Following an official documentation link opens your default browser. The app does not execute handbook code.

## Build and package

Use the Windows x64 .NET 10 SDK. Clang is optional and is only needed for the example verification script. The WPF app uses the Windows Desktop SDK and has no third-party package dependencies.

```powershell
dotnet build .\DevAtlas.csproj -c Release
dotnet run --project .\Tests\DevAtlas.Tests.csproj -c Release
pwsh -File .\Tests\Verify-Examples.ps1
dotnet publish .\DevAtlas.csproj -c Release -r win-x64 --self-contained false -o .\artifacts\DevAtlas
```

Zip the whole publish folder to create a portable package. Passing `--self-contained true` to publish includes the desktop runtime for a larger build. The supplied package is framework-dependent and unsigned. Visual Studio or VSCodium can open the source folder. The code does not require CMake or a native backend.

## Source structure

| Location | Purpose |
| --- | --- |
| `App.xaml` and `App.xaml.cs` | Theme, launch, tray, hotkey, preferences, and the window lifecycle |
| `Robot.xaml` and `PetWindow.xaml` | Original robot art, animation, and the transparent companion surface |
| `HandbookWindow.xaml`, `HandbookViewModel.cs`, `CodeBlock.cs` | Navigation, reader, commands, and C++ highlighting |
| `Core.cs` | Article model, repository, offline ranking, and settings persistence |
| `Native.cs` | Small Win32 bridge for idle detection, physical-pixel placement, and shortcuts |
| `Content/articles.json` | Versioned starter curriculum and source metadata |
| `Storage/phase2-schema.sql` | Proposed SQLite schema for articles, notes, bookmarks, snippets, progress, and FTS5 |
| `Tests/` | Settings and search regression checks, plus Clang example checks |

The handbook uses MVVM for its state and navigation. Window input, animations, and native integrations live at the WPF boundary. The companion and handbook have separate native surfaces so the full reader can resize and render independently of the small transparent companion.

## Add an article

Edit `Content/articles.json`. Give the article a unique, stable `id`, a concise `title` and `summary`, and a `category` matching an existing navigation item. If introducing a category, also add it to `HandbookViewModel.Navigation`. List the IDs of related articles in `related`.

Use `sections` for explanations and an optional `code` string. Start with purpose and a practical use case. Then cover syntax, its important parts, a worked example, expected output, likely mistakes, how it combines with other topics, and a short practice prompt. Leave the exercise answer for the learner. For Windows functions record the signature, parameters, headers, libraries, success/failure, cleanup, and what to memorise. Set `source` to an official HTTPS reference. Record the version, review date, and what was actually verified. Add runnable examples to the allowlist and expected results in `Tests/Verify-Examples.ps1`.

## Extend search

`Library.Search` tokenizes letters, digits, and underscores and removes common question words. It ranks exact titles first, then title words, partial title matches, author-supplied aliases, and article text or code. Articles missing query terms lose points. Try an alias in `keywords` before changing the scoring weights. Add an assertion under `Tests/Program.cs` for each new query you want to preserve.

For a larger library, flatten section text and keywords into the proposed SQLite content table, import by stable article ID in a transaction, and query the FTS5 index with parameterized SQL. Preserve a boost for exact API names and add query ranking checks before switching the UI to the new index. The supplied Phase 1 runtime uses JSON plus local in-memory search.

## Release scope

**Available** — animated companion with blink, breathing, hover and inactivity states, drag and position persistence, expand/collapse, tray controls, configurable shortcut, optional sign-in startup, reduced motion, native resizable handbook, collapsible sidebars, settings, last-read resume, 14 references, local search, related links, highlighted code, and clipboard copy.

**Planned** — live SQLite storage, bookmarks, notes, snippets, collections, progress and an editable roadmap, complete curriculum, typo-tolerant and semantic search, search filters/history, standalone compact search, Build a Concept, line-by-line explorer, interactive diagrams, editable practice lab, interactive diagnostic translator, optional AI tutor, documentation updates, and signed installer. The current diagnostic article is searchable reference material.

## Verification

The Release build had zero warnings and zero errors. The test runner checked lookup/ranking and settings persistence. The example script verified all 11 full program examples on Clang for Windows, including the exact PID reported by the launched process. Inline code fragments are marked separately. The dashboard, search results, and API reader were inspected in the running Windows app. Behavior across mixed-DPI displays and sign-in startup requires testing on a suitable Windows configuration.

