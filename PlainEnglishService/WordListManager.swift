//
//  WordListManager.swift
//  PlainEnglishService
//
//  Manages loading and lookup of common English words from multiple dictionaries.
//

import Foundation

class WordListManager {
    static let shared = WordListManager()
    
    private var commonWords: Set<String> = []
    private let wordListFiles: [(name: String, ext: String)] = [
        ("google-10000-english", "txt"),
        ("upgoer5-1000", "txt"),
        ("wiktionary-tv-movie-2006", "txt")
    ]
    
    private init() {
        loadWordLists()
    }
    
    /// Loads all word lists from bundled files into memory
    private func loadWordLists() {
        var allWords: Set<String> = []
        let wordListsSubdirectory = "WordLists"
        
        for (fileName, fileExtension) in wordListFiles {
            guard let url = Bundle.main.url(forResource: fileName, withExtension: fileExtension, subdirectory: wordListsSubdirectory) else {
                print("Warning: Could not find word list file: \(wordListsSubdirectory)/\(fileName).\(fileExtension)")
                continue
            }
            
            do {
                let content = try String(contentsOf: url, encoding: .utf8)
                let words = content.components(separatedBy: .newlines)
                    .map { $0.trimmingCharacters(in: .whitespaces).lowercased() }
                    .filter { !$0.isEmpty }
                
                let wordSet = Set(words)
                allWords.formUnion(wordSet)
                print("Loaded \(wordSet.count) words from \(wordListsSubdirectory)/\(fileName).\(fileExtension)")
            } catch {
                print("Error loading word list \(wordListsSubdirectory)/\(fileName).\(fileExtension): \(error)")
            }
        }
        
        commonWords = allWords
        print("Total: \(commonWords.count) unique common words loaded")
    }
    
    /// Checks if a word is in the common words list
    /// - Parameter word: The word to check (should be lowercase and normalized)
    /// - Returns: true if the word is common, false otherwise
    func isCommonWord(_ word: String) -> Bool {
        return commonWords.contains(word)
    }
    
    /// Returns the number of common words loaded
    var wordCount: Int {
        return commonWords.count
    }
}

