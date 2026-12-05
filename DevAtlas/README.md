# DevAtlas

DevAtlas is a native Windows desktop companion, offline handbook, and programming practice environment. The library has 240 bundled references covering C++ fundamentals through Windows systems development, plus original Windows API cards and project guides.

## Run on Windows

1. Extract the entire `DevAtlas-win-x64.zip` archive to a folder you can keep.
2. Open **DevAtlas.exe**. The framework-dependent release needs the x64 **.NET 10 Desktop Runtime**. [Runtime download](https://dotnet.microsoft.com/en-us/download/dotnet/10.0) · [Microsoft's supported Windows versions](https://learn.microsoft.com/en-us/dotnet/core/install/windows).
3. Click the robot to open the handbook. Drag it to change its saved location. Use **Esc** or the handbook's close button to collapse it. The tray menu can open, show, hide or exit DevAtlas. If needed, look in the tray overflow area.
4. Use **Ctrl + Alt + D** to open the full handbook from any app, **Ctrl + Alt + Space** for compact Quick Reference, and **Ctrl + F** to search inside the handbook. Change, clear, or reset bindings in **Settings → Keyboard shortcuts**.

The handbook and Quick Reference use rounded window frames and short opening and closing transitions. Turn on **Reduce motion** in Settings for instant transitions. DevAtlas also follows the Windows animation preference.

Open **Settings → Companion** to choose Atlas, Ember, Mochi, or Orbit. Choose **Match robot** for the usual face or select Classic, UwU, or Pixel for any body. The preview updates as you make changes, and **Preview reaction** cycles through a hop, wink, curious look, and sleep. On the desktop, the robot reacts to being hovered or picked up, looks toward your pointer, and occasionally emotes while awake.

Move the pointer back and forth across the desktop robot’s forehead without holding the mouse button. It smiles, blushes, and shows hearts. **Preview reaction** starts with this expression. The handbook and Quick Reference follow the robot’s palette while keeping strong contrast for text and control outlines.

The portable build is unsigned. No installer is required. Keep its supporting DLLs and Content and Storage directories beside the executable. If you enable sign-in startup, disable it before moving the folder, then re-enable it from the new launch path.

## Learn or keep a reference

- Use **Reference search** for API prefixes, natural-language questions, snippets, or compiler messages. Filter by category, language, and level. The search field updates suggestions as you type. Press Enter to record a search or open a result to record it automatically. Recent searches can be cleared.
- **Build a Concept** has four worked goals. Select a step to see direction, choose syntax hints when needed, and explicitly choose the reference level to see the implementation. Related concepts open in the handbook.
- Use **Code explorer** or the **Explore** button on a code sample for line and token explanations. **Visualisations** has 13 step-through models for memory, process and graphics concepts. **Error translator** uses local rules and provides likely causes, minimal corrections, and verification steps.
- **Practice laboratory** uses AvalonEdit for C++ editing. Set your executables under **Settings → C++ toolchain**, or use `clang++` and `clang-format` for auto-detection. **Test compiler** builds and runs a separate sample that prints 42. **Compile** builds and links the exercise. **Compile and run** requires confirmation and separately reports program output and compiler diagnostics. The lab uses a fresh temporary directory, a 35-second build limit, and a 5-second execution limit. Native code runs with your Windows account. The editor supports **Format code** with clang-format and Ctrl+Z to undo it.
- Use the **Learning roadmap** to name your current project, move or skip a topic, and open prerequisites. Set progress manually on an article. Reading an article or passing a guided exercise never changes proficiency. Once you've set a topic to completed independently or demonstrated proficiency, the dashboard favours an exercise from a different topic.
- Bookmark frequently used functions. Create linked notes, snippets, custom articles, and project collections with tags. In Settings, export a JSON backup or import one to merge by stable IDs. Imported backups update matching entries.

## Data and optional online features

The core app is offline. SQLite stores articles, the FTS5 index, personal items, bookmarks, learning progress, search and view history, project settings, and practice drafts. Desktop settings from Phase 1 continue to work. Files live under `%LOCALAPPDATA%\DevAtlas`:

| File | Purpose |
| --- | --- |
| `settings.json` | Companion and shortcut settings, last article, and Clang path |
| `library.db` | Handbook and personal workspace |
| `tutor-key.dat` | Optional API key encrypted for the current Windows user with DPAPI |

JSON backups contain personal items, bookmarks, progress, roadmap order and skipped topics, and the current project. They do not include credentials or search history. To use a disposable profile for development, set `DEVATLAS_DATA_DIRECTORY` before launch. Each profile allows one running instance per Windows desktop session. Simultaneous profiles need distinct global shortcuts.

**AI tutor** is optional. Configure a key and an exact model ID available to your OpenAI API account. Each request asks for confirmation and sends the question you entered plus up to four relevant bundled handbook excerpts. It never reads your notes, snippet editor, practice files, or custom articles to build that request. Text you manually paste into the question field will be sent if you confirm. Responses are labeled as AI-generated and unverified. Service and model access depend on your API account. [OpenAI Responses API](https://platform.openai.com/docs/api-reference/responses/create)

**Documentation updates** use Settings → Import article update. This installs a local JSON bundle into SQLite. New articles appear in search and existing IDs can update references. Imported material is labeled unverified and survives app restarts and bundled content imports. You choose the file and when to apply it.

## Build, test, and package

Use the Windows x64 .NET 10 SDK. Clang is needed only for practice compilation and native example checks. CMake plus Ninja can build the CMake lesson. The app uses C#, handwritten WPF/XAML, SQLite, and AvalonEdit. The Examples folder includes separately buildable projects.

```powershell
dotnet build .\DevAtlas.csproj -c Release
dotnet run --project .\Tests\DevAtlas.Tests.csproj -c Release
dotnet run --project .\Tests\DevAtlas.Tests.csproj -c Release -- --compiler
pwsh -File .\Tests\Verify-Examples.ps1
pwsh -File .\Build-Release.ps1
```

Add `-IncludeRuntime` to the release script for a larger archive that includes the .NET runtime. [Dependency licenses](THIRD-PARTY.md)

### Build the local examples

- **Owned memory** — run `clang++ -std=c++17 Examples/OwnedMemory/main.cpp -o OwnedMemory.exe` and then `.\OwnedMemory.exe`. The process operates on its own two variables and prints `42 7`.
- **Cooperating processes** — launch `dotnet run --project Examples/LocalPipe -- server` and, in a second terminal, `dotnet run --project Examples/LocalPipe -- client`. The client sends one operation byte and receives the count `42`. The pipe is local, scoped to the current user, framed at fixed width, and uses a timeout.
- **Owned native library** — run `dotnet build Examples/NativeInterop -c Release -r win-x64`, then build `add.cpp` as `Counter.dll` with `clang++ -shared`. Place it in the managed output directory `Examples/NativeInterop/bin/Release/net10.0-windows/win-x64` and open `NativeInterop.exe`. It prints `42`.

## Extend the handbook and search

Editable content is in `Content/articles.json` and `Content/curriculum.json`. Use a stable unique ID, category, language and difficulty, a short summary, searchable aliases, and a series of sections. Link related articles by their IDs. Keep sample fragments marked separately from compiled or runtime-tested full programs. Use an official HTTPS reference, a review date, and an honest verification status. Custom articles also enter the search index.

The runtime SQLite schema is `Storage/schema.sql`. The FTS5 triggers synchronize text when article records change. `AtlasStore` owns SQLite I/O and import transactions. `Library.Search` combines exact titles and aliases, prefixes, typographic near matches, a local concept vocabulary, and BM25 retrieval. Add query-ranking assertions to `Tests/Program.cs` when you extend terms or weights. A new search backend can be injected through the `Library` constructor.

`LearningData.cs` holds curated diagnostic rules, diagrams, workflows, exercises and fallback line explanations. Articles can add `lineNotes` to any code section. The handbook view models manage navigation and presentation actions, while WPF code-behind manages native window mechanics and editor bindings.

## Verification and release limits

The release builds without warnings. Automated checks cover full library integrity, FTS5 and ranking, settings, bookmarks, progress, backup round-trips and rollback, persisted documentation updates, diagnostic selection, and line explanations. Compiler integration tests compile, run, capture errors, and enforce a runtime limit. Twelve bundled C++ examples were compiled and checked against expected output. Many advanced articles are concise explanatory references with illustrative fragments, marked as such in the reader.

The three standalone projects were built and run as supplied, including the two-process named-pipe exchange and the C++ DLL call from .NET.

Windows UI checks covered handbook launch, interactive diagram stepping, editor syntax and hidden solutions, compiling from the practice lab, using compact search and opening a full API reference, bookmarking and saving a linked note. The AI integration requires your own credentials and was not tested against a live account. Mixed-DPI dragging and sign-in startup still need validation on the intended Windows configuration. The release includes local concept matching rather than an embedding model, and ships as a portable ZIP rather than a signed installer.

