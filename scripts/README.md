# Scripts

This folder contains utility scripts for downloading word lists and building distributions.

## download_wiktionary_frequency_list.py

Downloads and extracts the Wiktionary TV and Movie Scripts frequency list (2006).

### Prerequisites

Install required Python packages:

```bash
pip install -r requirements.txt
```

### Usage

```bash
python3 download_wiktionary_frequency_list.py
```

The script will:
1. Download all segmented frequency list pages from Wiktionary using the MediaWiki API
2. Extract word lists from the wikitext content
3. Combine and deduplicate words
4. Save the result to `PlainEnglishService/WordLists/wiktionary-tv-movie-2006.txt`

### Notes

- The script uses the MediaWiki API for reliable content extraction
- Includes a 1-second delay between requests to be polite to Wiktionary's servers
- Words are normalized to lowercase
- Only alphabetic words are included (numbers and special characters are filtered out)
- Contractions (like "don't", "can't") are preserved
- The script preserves unique words and sorts them alphabetically

## create_dmg.sh

Creates a DMG (Disk Image) file for distributing PlainEnglishService to end users.

### Prerequisites

- Xcode installed
- Project built successfully in Xcode at least once

### Usage

```bash
./create_dmg.sh [version]
```

Example:
```bash
./create_dmg.sh 1.0.0
```

This will:
1. Build the Release version of the app
2. Create a DMG with the app bundle
3. Include an Applications symlink for easy installation
4. Generate a README with installation instructions

The DMG will be created in the project root directory.

### Next Steps

After creating the DMG:
1. Code sign it (if you have a Developer ID)
2. Notarize with Apple (required for macOS Catalina+)
3. Host on GitHub Releases or your website

See `DISTRIBUTION.md` for detailed distribution instructions.

## DISTRIBUTION.md

Comprehensive guide for distributing PlainEnglishService, including:
- Distribution methods (DMG, PKG, App Store, Homebrew)
- Code signing and notarization
- Step-by-step release process
- Testing and version management

See `DISTRIBUTION.md` for full details.

