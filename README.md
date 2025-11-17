# Plain English Service - macOS Service

A macOS Service that identifies words in selected text that are not among the most common English words, using multiple word frequency dictionaries. Inspired by [Upgoer 6](https://splasho.com/upgoer6/) and Randall Munroe's book "Thing Explainer".

## Project Status
🚧 **In Development** - Core functionality is implemented and working, but the service currently requires Xcode to build and run. Distribution and standalone installation are planned for future releases.

## Getting Started

### Prerequisites
- macOS 10.15 or later
- Xcode 12.0 or later
- Swift 5.0 or later

### Installation
1. Open `PlainEnglishService.xcodeproj` in Xcode
2. Build and run the project (⌘R)
3. The Service will be automatically registered in macOS

## How It Works
1. Select text in any application
2. Right-click and choose "Find Uncommon Words" from the Services menu
3. The Service analyzes the text and identifies words not in the common word dictionaries
4. Results are displayed in an alert dialog with:
   - List of uncommon words (sorted alphabetically)
   - Word count
   - Option to copy results to clipboard

### Features
- **Multiple dictionaries**: Combines Google 10k and Wiktionary TV/Movie Scripts word lists
- **Smart filtering**: Automatically ignores email addresses, URLs, proper names, and code snippets
- **Non-destructive**: Original text is never modified
- **Fast lookup**: Uses efficient set-based word lookup

## Word Lists

The service uses multiple word frequency dictionaries combined for comprehensive coverage:

1. **Google 10,000 English Words** - [github.com/first20hours/google-10000-english](https://github.com/first20hours/google-10000-english)
   - 10,000 most common words from Google's Trillion Word Corpus
   - Sorted by frequency

2. **Wiktionary TV/Movie Scripts (2006)** - 19,418 words
   - Based on conversational/spoken English from TV and movie scripts
   - Reflects natural language patterns
   - Includes the top 1,000 most common words (similar to Upgoer 5 concept)

All dictionaries are combined into a single word set for fast lookup. The service identifies words that are not found in any of these dictionaries.

## Development
See `PROJECT_PLAN.md` for development roadmap.

### Architecture
The service consists of four main components:
1. **Service Extension** (`PlainEnglishService.swift`) - Handles the actual processing
2. **Word List Manager** (`WordListManager.swift`) - Loads and manages multiple dictionaries
3. **Word Lists** (`WordLists/` directory) - Contains dictionary files
4. **Text Processor** (`WordProcessor.swift`) - Tokenizes and normalizes text

To add a new dictionary, add the word list file to `WordLists/` and update the `wordListFiles` array in `WordListManager.swift`.

## Resources
- [Apple Services Documentation](https://developer.apple.com/documentation/appkit/nsservicesmenu)
- [Swift Programming Language](https://swift.org/)

## License

MIT License - see [LICENSE](LICENSE) file for details.

