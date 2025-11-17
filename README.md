# Plain English Service - macOS Service

A macOS Service that identifies words in selected text that are not among the 10,000 most common English words, inspired by [Upgoer 6](https://splasho.com/upgoer6/) which itself was inspured by Randall Munroe's book "Thing Explainer".

## Project Status
🚧 **In Development** - It works, but isn't polished yet.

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
3. The Service analyzes the text and identifies words not in the top 10,000 most common English words
4. Results are displayed in an alert dialog

## Word List
Uses the [google-10000-english](https://github.com/first20hours/google-10000-english) word list, which contains the 10,000 most common English words sorted by frequency.

## Development
See `PROJECT_PLAN.md` for detailed development roadmap.

## License

MIT License - see [LICENSE](LICENSE) file for details.

