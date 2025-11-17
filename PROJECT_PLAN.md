# macOS Service: Plain English Service

## Project Overview
Create a macOS Service that analyzes selected text and identifies words not in the 10,000 most common English words, inspired by [Upgoer 6](https://splasho.com/upgoer6/).

## Development Approach

We'll use **Xcode with a Service Extension** for maximum flexibility and power.

## Current Status

**🎉 Project Complete and Functional!**

The service is fully implemented and working. It identifies uncommon words in selected text using multiple dictionaries (Google 10k + Upgoer 5), displays results in a non-destructive alert dialog with alphabetical sorting, and includes clipboard copy functionality.

## Implementation Plan

### Phase 1: Setup & Preparation ✅
1. ✅ Install Xcode
2. ✅ Create project folder
3. ✅ Download word lists (`google-10000-english.txt`, `upgoer5-1000.txt`)
4. ✅ Create Xcode project structure
5. ✅ Organize word lists in `WordLists/` subdirectory

### Phase 2: Core Functionality ✅
1. ✅ **Word list management** (`WordListManager.swift`)
   - ✅ Load multiple word lists from `WordLists/` subdirectory
   - ✅ Currently supports: Google 10k + Upgoer 5 dictionaries
   - ✅ Store as a Set for O(1) lookup
   - ✅ Handle word normalization (lowercase, punctuation)
   - ✅ Merge words from multiple dictionaries

2. ✅ **Text processing** (`WordProcessor.swift`)
   - ✅ Tokenize selected text into words
   - ✅ Normalize words (lowercase, remove punctuation)
   - ✅ Compare against word list
   - ✅ Identify uncommon words
   - ✅ Handle numbers (filtered out)
   - ✅ Deduplicate results

3. ✅ **Service implementation** (`PlainEnglishService.swift`, `main.swift`, `Info.plist`)
   - ✅ Create Service Extension
   - ✅ Handle text input from Services menu
   - ✅ Process and return results (non-destructive - preserves original text)
   - ✅ Register service with macOS using `NSRegisterServicesProvider`
   - ✅ Activate app for alert display

### Phase 3: User Interface ✅
1. ✅ **Result display:**
   - ✅ Show alert with list of uncommon words
   - ✅ Words sorted alphabetically (case-insensitive)
   - ✅ Option to copy to clipboard
   - ✅ Show count of uncommon words
   - ✅ Handle empty results (all words common)
   - ✅ Display total word count from all dictionaries

### Phase 4: Testing & Polish ✅
1. ✅ Basic testing complete - service is functional
2. ✅ Verified non-destructive operation (doesn't replace selected text)
3. ✅ Verified word list loading from subdirectory

## Technical Details

### Key Components
1. ✅ **Service Extension** (`PlainEnglishService.swift`) - Handles the actual processing
2. ✅ **Word List Manager** (`WordListManager.swift`) - Loads and manages multiple dictionaries
3. ✅ **Word Lists** (`WordLists/` directory) - Contains dictionary files (Google 10k, Upgoer 5)
4. ✅ **Text Processor** (`WordProcessor.swift`) - Tokenizes and normalizes text

### macOS Services Architecture
- Services are accessible via right-click context menu
- They receive selected text/data as input
- Services are registered via Info.plist and `NSRegisterServicesProvider`

## Resources
- [Apple Services Documentation](https://developer.apple.com/documentation/appkit/nsservicesmenu)
- [Swift Programming Language](https://swift.org/)
- [Word List Source](https://github.com/first20hours/google-10000-english)

## Word List Sources

### Currently Implemented ✅
1. **Google 10,000 English Words (GitHub)**
   - **Source**: [github.com/first20hours/google-10000-english](https://github.com/first20hours/google-10000-english)
   - **Corpus**: Google's Trillion Word Corpus
   - **Format**: Plain text, one word per line
   - **Features**: 
     - Sorted by frequency
     - Available in multiple formats (with/without swear words, by word length)
     - Easy to download and use
   - **Status**: ✅ Currently implemented

2. **Upgoer 5 - 1000 Most Common Words**
   - **Source**: Inspired by [Upgoer 6](https://splasho.com/upgoer6/) and Randall Munroe's "Thing Explainer"
   - **Purpose**: Ultra-plain English dictionary (only the 1000 most common words)
   - **Status**: ✅ Currently implemented
   - **Note**: Combined with Google 10k for broader coverage

### Future Dictionary Additions ⏳
The following dictionaries can be added to the `WordLists/` directory for enhanced coverage:

1. **Top 10,000 English Words**
   - **Source**: [top10000words.com](https://www.top10000words.com/english/top-10000-english-words)
   - **Format**: Web-based list, ranked by frequency
   - **Pros**: Simple, straightforward list
   - **Cons**: May require scraping to download programmatically

2. **Sketch Engine - English Word Lists**
   - **Source**: [sketchengine.eu/english-word-list](https://www.sketchengine.eu/english-word-list/)
   - **Corpus**: Large multi-source corpus
   - **Format**: Downloadable word lists
   - **Features**: 
     - Includes most common words, nouns, verbs, adjectives, prepositions
     - Sorted by frequency
     - Comprehensive coverage
   - **Note**: Free tier available, may have limitations

3. **Corpus of Contemporary American English (COCA)**
   - **Source**: [wordfrequency.info](https://www.wordfrequency.info/f5.asp)
   - **Corpus**: 450-million-word corpus
   - **Format**: Free download available
   - **Features**: 
     - Top 5,000 words/lemmas available for free
     - Includes lemma and part of speech
     - Top 10,000 words available for purchase
   - **Limitation**: Free version limited to 5,000 words

4. **General Service Lists (GSL/NGSL)**
   - **Sources**: 
     - General Service List (GSL): ~2,000 words (1953)
     - New General Service List (NGSL): ~2,809 words
   - **Purpose**: Designed for English language learners
   - **Coverage**: NGSL offers 92%+ coverage for general English texts
   - **Note**: Smaller than 10k, but highly curated for practical use

5. **Wiktionary TV and Movie Scripts Frequency List (2006)**
   - **Source**: [Wiktionary:Frequency lists/English/TV and Movie Scripts (2006)](https://en.wiktionary.org/wiki/Wiktionary:Frequency_lists/English/TV_and_Movie_Scripts_(2006))
   - **Corpus**: 29,213,800 words from TV and movie scripts and transcripts
   - **Format**: HTML pages segmented into ranges (1-1000, 1001-2000, etc.)
   - **Coverage**: 
     - Top 1,000 words cover 85.5% of all words
     - Top 10,000 words cover 97.2% of all words
   - **Features**: 
     - Based on conversational/spoken English from media
     - Includes different word forms (run, running, ran)
     - Segmented for easy access to specific frequency ranges
   - **Pros**: Reflects natural spoken language patterns
   - **Cons**: Requires HTML parsing/extraction to convert to plain text format
   - **Note**: Would need a script to download and parse the segmented HTML pages

### Future Enhancements
- Additional dictionaries (see Future Dictionary Additions below)
- Enhanced edge case handling (URLs, email addresses, contractions)
- Performance optimizations for very large texts
- User preferences/configuration options
- Custom user dictionaries

### Implementation Notes
- ✅ Current implementation uses multiple dictionaries:
  - `google-10000-english.txt` (10,000 words)
  - `upgoer5-1000.txt` (1,000 words)
- ✅ Word lists are stored in `WordLists/` subdirectory
- ✅ `WordListManager` automatically loads all dictionaries from the subdirectory
- ✅ Words from all dictionaries are merged into a single Set for O(1) lookup
- ✅ Easy to add new dictionaries: just add the file to `WordLists/` and update `wordListFiles` array in `WordListManager.swift`

