//
//  WordProcessor.swift
//  PlainEnglishService
//
//  Handles text tokenization, normalization, and word extraction.
//

import Foundation

class WordProcessor {
    
    /// Extracts words from text, normalizes them, and identifies uncommon words
    /// - Parameter text: The input text to analyze
    /// - Returns: Array of uncommon words found in the text
    func findUncommonWords(in text: String) -> [String] {
        // First, remove email addresses, URLs, and code snippets from the text
        let cleanedText = removeEmailsAndURLs(from: text)
        let words = tokenize(cleanedText)
        let wordListManager = WordListManager.shared
        
        var uncommonWords: [String] = []
        var seenWords: Set<String> = []
        var previousWord: String? = nil
        
        for word in words {
            let normalized = normalize(word)
            
            // Skip empty strings, numbers, and words we've already seen
            guard !normalized.isEmpty,
                  !isNumber(normalized),
                  !seenWords.contains(normalized) else {
                previousWord = word
                continue
            }
            
            // Skip code snippets (camelCase, snake_case, words with special chars, etc.)
            if isCodeSnippet(word) {
                previousWord = word
                continue
            }
            
            // Skip proper names (capitalized words that aren't at sentence start)
            if isProperName(word: word, previousWord: previousWord, normalized: normalized, wordListManager: wordListManager) {
                previousWord = word
                continue
            }
            
            // Check if word is uncommon
            if !wordListManager.isCommonWord(normalized) {
                uncommonWords.append(word) // Keep original casing for display
                seenWords.insert(normalized)
            }
            
            previousWord = word
        }
        
        return uncommonWords
    }
    
    /// Tokenizes text into words
    /// - Parameter text: The input text
    /// - Returns: Array of word tokens
    private func tokenize(_ text: String) -> [String] {
        // Use CharacterSet to split on whitespace and punctuation
        let separators = CharacterSet.whitespacesAndNewlines
            .union(.punctuationCharacters)
            .subtracting(CharacterSet(charactersIn: "'-"))
        
        return text.components(separatedBy: separators)
            .filter { !$0.isEmpty }
    }
    
    /// Normalizes a word for comparison (lowercase, remove leading/trailing punctuation)
    /// - Parameter word: The word to normalize
    /// - Returns: Normalized word
    private func normalize(_ word: String) -> String {
        return word.lowercased()
            .trimmingCharacters(in: .punctuationCharacters)
    }
    
    /// Checks if a string is a number
    /// - Parameter string: The string to check
    /// - Returns: true if the string represents a number
    private func isNumber(_ string: String) -> Bool {
        return Double(string) != nil || Int(string) != nil
    }
    
    /// Removes email addresses and URLs from text by replacing them with spaces
    /// - Parameter text: The input text
    /// - Returns: Text with emails and URLs removed
    private func removeEmailsAndURLs(from text: String) -> String {
        var cleaned = text
        
        // Remove email addresses (pattern: word@word.domain)
        let emailPattern = #"[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}"#
        cleaned = cleaned.replacingOccurrences(of: emailPattern, with: " ", options: .regularExpression)
        
        // Remove URLs (http://, https://, www., etc.)
        let urlPattern = #"https?://[^\s]+|www\.[^\s]+|[a-zA-Z0-9-]+\.[a-zA-Z]{2,}/[^\s]*"#
        cleaned = cleaned.replacingOccurrences(of: urlPattern, with: " ", options: .regularExpression)
        
        return cleaned
    }
    
    /// Checks if a word appears to be a code snippet
    /// - Parameter word: The word to check
    /// - Returns: true if the word looks like code
    private func isCodeSnippet(_ word: String) -> Bool {
        // Check for camelCase or PascalCase (has lowercase followed by uppercase)
        if word.range(of: #"[a-z][A-Z]"#, options: .regularExpression) != nil {
            return true
        }
        
        // Check for snake_case or kebab-case
        if word.contains("_") || (word.contains("-") && word.count > 1) {
            return true
        }
        
        // Check for words with multiple consecutive special characters (common in code)
        if word.range(of: #"[^a-zA-Z0-9]{2,}"#, options: .regularExpression) != nil {
            return true
        }
        
        // Check for words that are mostly special characters or numbers
        let alphanumericCount = word.filter { $0.isLetter || $0.isNumber }.count
        if word.count > 0 && Double(alphanumericCount) / Double(word.count) < 0.5 {
            return true
        }
        
        // Check for all-uppercase words (likely constants in code, but be careful with short words)
        // Only treat as code if it's longer than 2 characters (to avoid flagging "I", "A", etc.)
        if word.count > 2 && word.allSatisfy({ $0.isUppercase || $0.isNumber || !$0.isLetter }) {
            // Check if it's all uppercase letters (possibly with numbers/underscores)
            let hasLetters = word.contains { $0.isLetter }
            if hasLetters && word.filter { $0.isLetter }.allSatisfy({ $0.isUppercase }) {
                return true
            }
        }
        
        return false
    }
    
    /// Checks if a word is likely a proper name
    /// - Parameters:
    ///   - word: The original word with casing
    ///   - previousWord: The previous word in the text
    ///   - normalized: The normalized (lowercase) version of the word
    ///   - wordListManager: The word list manager to check against
    /// - Returns: true if the word is likely a proper name
    private func isProperName(word: String, previousWord: String?, normalized: String, wordListManager: WordListManager) -> Bool {
        // If word is not capitalized, it's not a proper name
        guard word.first?.isUppercase == true else {
            return false
        }
        
        // Check if we're at the start of a sentence or text
        let isAtSentenceStart: Bool
        if let previous = previousWord {
            // Check if previous word ends with sentence-ending punctuation
            isAtSentenceStart = previous.last?.isPunctuation == true
        } else {
            // First word of text - treat as sentence start
            isAtSentenceStart = true
        }
        
        // If it's a common word at sentence start, it's not a proper name
        if wordListManager.isCommonWord(normalized) {
            if isAtSentenceStart {
                return false // Common word at sentence start, not a proper name
            }
            // Common word capitalized in middle of sentence might be a proper name
            // (e.g., "Apple" the company vs "apple" the fruit)
            return true
        }
        
        // If word is capitalized and not common, it's likely a proper name
        // But check if previous word suggests it's not (e.g., after "the", "a", etc.)
        if let previous = previousWord?.lowercased() {
            let articles = ["the", "a", "an"]
            if articles.contains(previous) {
                // After an article, capitalized word is less likely to be a proper name
                // But if it's not common, it still might be (e.g., "the Beatles")
                // We'll be conservative and not treat it as a proper name
                return false
            }
        }
        
        // Capitalized word that's not common = likely proper name
        return true
    }
}

