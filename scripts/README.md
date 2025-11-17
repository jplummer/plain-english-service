# Scripts

This folder contains utility scripts for downloading and processing word lists.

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

