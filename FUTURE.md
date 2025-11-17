# Future Possibilities

This document contains ideas and possibilities for future development. These are not currently planned tasks, but potential enhancements that could be considered.

## Word List Sources

### Currently Implemented
1. **Google 10,000 English Words (GitHub)**
   - **Source**: [github.com/first20hours/google-10000-english](https://github.com/first20hours/google-10000-english)
   - **Corpus**: Google's Trillion Word Corpus
   - **Format**: Plain text, one word per line
   - **Features**: 
     - Sorted by frequency
     - Available in multiple formats (with/without swear words, by word length)
     - Easy to download and use
   - **Status**: Currently implemented

2. **Wiktionary TV and Movie Scripts Frequency List (2006)**
   - **Source**: [Wiktionary:Frequency lists/English/TV and Movie Scripts (2006)](https://en.wiktionary.org/wiki/Wiktionary:Frequency_lists/English/TV_and_Movie_Scripts_(2006))
   - **Corpus**: 29,213,800 words from TV and movie scripts and transcripts
   - **Format**: Plain text, extracted via MediaWiki API (19,418 unique words)
   - **Coverage**: 
     - Top 1,000 words cover 85.5% of all words
     - Top 10,000 words cover 97.2% of all words
   - **Features**: 
     - Based on conversational/spoken English from media
     - Includes different word forms (run, running, ran)
     - Reflects natural spoken language patterns
   - **Status**: Currently implemented
   - **Note**: Download script available at `scripts/download_wiktionary_frequency_list.py`

3. **Upgoer 5 - 1000 Most Common Words** (Redundant)
   - **Source**: Inspired by [Upgoer 6](https://splasho.com/upgoer6/) and Randall Munroe's "Thing Explainer"
   - **Purpose**: Ultra-plain English dictionary (only the 1000 most common words)
   - **Status**: ⚠️ Currently loaded but redundant - these words are already included in the Wiktionary TV/Movie Scripts list
   - **Note**: Can be removed from WordListManager as it's a subset of the Wiktionary dictionary

### Future Dictionary Possibilities
The following dictionaries can be added to the `WordLists/` directory for enhanced coverage:

**Top 10,000 English Words**
   - **Source**: [top10000words.com](https://www.top10000words.com/english/top-10000-english-words)
   - **Format**: Web-based list, ranked by frequency
   - **Pros**: Simple, straightforward list
   - **Cons**: May require scraping to download programmatically

**Sketch Engine - English Word Lists**
   - **Source**: [sketchengine.eu/english-word-list](https://www.sketchengine.eu/english-word-list/)
   - **Corpus**: Large multi-source corpus
   - **Format**: Downloadable word lists
   - **Features**: 
     - Includes most common words, nouns, verbs, adjectives, prepositions
     - Sorted by frequency
     - Comprehensive coverage
   - **Note**: Free tier available, may have limitations

**Corpus of Contemporary American English (COCA)**
   - **Source**: [wordfrequency.info](https://www.wordfrequency.info/f5.asp)
   - **Corpus**: 450-million-word corpus
   - **Format**: Free download available
   - **Features**: 
     - Top 5,000 words/lemmas available for free
     - Includes lemma and part of speech
     - Top 10,000 words available for purchase
   - **Limitation**: Free version limited to 5,000 words

**General Service Lists (GSL/NGSL)**
   - **Sources**: 
     - General Service List (GSL): ~2,000 words (1953)
     - New General Service List (NGSL): ~2,809 words
   - **Purpose**: Designed for English language learners
   - **Coverage**: NGSL offers 92%+ coverage for general English texts
   - **Note**: Smaller than 10k, but highly curated for practical use

## Potential Future Enhancements

### Analysis & Statistics
- **Readability scoring** - Calculate Flesch-Kincaid, SMOG, or other readability metrics
- **Sentence complexity analysis** - Identify long or complex sentences
- **Word frequency statistics** - Show percentage of common vs. uncommon words
- **Average word length** - Track average word length in text
- **Syllable count** - Help identify complex words
- **Text statistics dashboard** - Overall metrics (word count, sentence count, readability score)

### Word Suggestions & Alternatives
- **Simpler word suggestions** - Suggest common word alternatives for uncommon words
- **Thesaurus integration** - Find simpler synonyms for complex words
- **Context-aware suggestions** - Suggest replacements based on sentence context
- **Word frequency ranking** - Show how common each word is (rank in frequency list)

### Display & Output
- **Highlight uncommon words in context** - Show original text with uncommon words highlighted
- **Export results** - Save results to file (CSV, JSON, plain text)
- **Multiple output formats** - Markdown, HTML, plain text
- **Copy formatted results** - Copy with formatting preserved
- **Detailed word information** - Show word frequency rank, syllable count, part of speech

### Advanced Features
- **Batch processing** - Process multiple documents/files
- **Custom word lists** - Allow users to add their own common words
- **Domain-specific dictionaries** - Medical, legal, technical word lists
- **Whitelist/blacklist words** - Mark certain words as always/never common
- **Writing tips** - Provide plain English writing guidelines
- **Sentence rewriting suggestions** - Suggest simpler sentence structures
- **Passive voice detection** - Identify and suggest active voice alternatives
- **Jargon detection** - Identify technical terms and suggest plain alternatives

### User Experience
- **Preferences/settings** - Configure word list size, sensitivity, etc.
- **Keyboard shortcuts** - Quick access to service
- **Menu bar integration** - Quick access from menu bar
- **History/logging** - Track analyzed text (optional, privacy-focused)
- **Multiple service actions** - Different services for different analyses
- **Progress indicator** - For processing large texts
- **Error handling improvements** - Better error messages and recovery

### Integration & Automation
- **Automator workflows** - Pre-built workflows for common tasks
- **Command-line tool** - CLI version for scripting
- **API mode** - Process text programmatically
- **File processing** - Analyze entire documents (Word, PDF, etc.)
- **Browser extension** - Analyze web pages
- **Editor plugins** - Integration with text editors

### Educational Features
- **Plain English guidelines** - Show writing tips and best practices
- **Examples** - Show examples of plain vs. complex writing
- **Learning mode** - Explain why words are uncommon
- **Progress tracking** - Track improvement over time (if user opts in)

