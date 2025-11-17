# macOS Service: Plain English Service

## Project Overview
Create a macOS Service that analyzes selected text and identifies words not in the 10,000 most common English words, inspired by [Upgoer 6](https://splasho.com/upgoer6/).

## Development Approach

We'll use **Xcode with a Service Extension** for maximum flexibility and power.

## Current Status

**Core functionality complete but unpolished**

The service is implemented and working. It identifies uncommon words in selected text using multiple dictionaries (Google 10k and Wiktionary TV/Movie Scripts), displays results in a non-destructive alert dialog with alphabetical sorting, and includes clipboard copy functionality.

**Note**: Currently requires Xcode to build and run. Distribution scripts and documentation are prepared, but the service is not yet available as a standalone installer for end users.

## Implementation Plan

### Phase 1: Setup & Preparation
- [x] Install Xcode
- [x] Create project folder
- [x] Download word lists (`google-10000-english.txt`, `upgoer5-1000.txt`)
- [x] Create Xcode project structure
- [x] Organize word lists in `WordLists/` subdirectory

### Phase 2: Core Functionality
1. **Word list management** (`WordListManager.swift`)
   - [x] Load multiple word lists from `WordLists/` subdirectory
   - [x] Currently supports: Google 10k + Upgoer 5 dictionaries
   - [x] Store as a Set for O(1) lookup
   - [x] Handle word normalization (lowercase, punctuation)
   - [x] Merge words from multiple dictionaries

2. **Text processing** (`WordProcessor.swift`)
   - [x] Tokenize selected text into words
   - [x] Normalize words (lowercase, remove punctuation)
   - [x] Compare against word list
   - [x] Identify uncommon words
   - [x] Handle numbers (filtered out)
   - [x] Deduplicate results

3. **Service implementation** (`PlainEnglishService.swift`, `main.swift`, `Info.plist`)
   - [x] Create Service Extension
   - [x] Handle text input from Services menu
   - [x] Process and return results (non-destructive - preserves original text)
   - [x] Register service with macOS using `NSRegisterServicesProvider`
   - [x] Activate app for alert display

### Phase 3: User Interface
**Result display:**
   - [x] Show alert with list of uncommon words
   - [x] Words sorted alphabetically (case-insensitive)
   - [x] Option to copy to clipboard
   - [x] Show count of uncommon words
   - [x] Handle empty results (all words common)
   - [x] Display total word count from all dictionaries

### Phase 4: Testing & Polish
- [x] Basic testing complete - service is functional
- [x] Verified non-destructive operation (doesn't replace selected text)
- [x] Verified word list loading from subdirectory

### Phase 5: Improvement
- [ ] Improve how results are displayed and related to the text in question

### Phase 6: Make ready for distribution
1. **One-time Setup**
   - [x] Create DMG build script (`scripts/create_dmg.sh`)
   - [x] Distribution documentation (`scripts/DISTRIBUTION.md`)
   - [ ] Code signing configuration (requires Apple Developer account)
   - [ ] Notarization setup (requires Apple Developer account)

2. **Release Process** (for each release)
   - [ ] Update version numbers
   - [ ] Build Release version
   - [ ] Code sign with Developer ID
   - [ ] Create DMG using build script
   - [ ] Notarize with Apple
   - [ ] Test installation
   - [ ] Publish to GitHub Releases or website

**Note**: Distribution methods available include DMG (recommended), PKG installer, Mac App Store (requires sandboxing), and Homebrew (for developer tools). See `scripts/DISTRIBUTION.md` for details.

## Future Ideas
See `FUTURE.md` for potential future enhancements and additional dictionary sources.


