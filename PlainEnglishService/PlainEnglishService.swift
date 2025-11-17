//
//  PlainEnglishService.swift
//  PlainEnglishService
//
//  Main service handler for the Plain English Service macOS Service.
//

import Cocoa

@objc(PlainEnglishService)
class PlainEnglishService: NSObject {
    
    @objc func findUncommonWords(_ pboard: NSPasteboard, userData: String?, error: AutoreleasingUnsafeMutablePointer<NSString?>) {
        print("PlainEnglishService: findUncommonWords called")
        
        // Get the selected text from the pasteboard
        guard let selectedText = pboard.string(forType: .string), !selectedText.isEmpty else {
            print("PlainEnglishService: No text found in pasteboard")
            error.pointee = "No text selected"
            return
        }
        
        print("PlainEnglishService: Processing text: \(selectedText.prefix(50))...")
        
        // Process the text to find uncommon words
        let processor = WordProcessor()
        let uncommonWords = processor.findUncommonWords(in: selectedText)
        
        print("PlainEnglishService: Found \(uncommonWords.count) uncommon words")
        
        // Format the results
        let result = formatResults(uncommonWords: uncommonWords, totalWords: selectedText.split { $0.isWhitespace || $0.isNewline }.count)
        
        // Display results in an alert - ensure we're on main thread and app is activated
        DispatchQueue.main.async {
            print("PlainEnglishService: Showing alert")
            NSApp.setActivationPolicy(.regular) // Temporarily show in dock to display alert
            NSApp.activate(ignoringOtherApps: true)
            self.showAlert(message: result)
            NSApp.setActivationPolicy(.accessory) // Hide from dock again
        }
        
        // Don't modify the pasteboard - we only show results in the dialog
        // The user can copy to clipboard via the dialog button if they want
    }
    
    /// Formats the results for display
    private func formatResults(uncommonWords: [String], totalWords: Int) -> String {
        let wordCount = WordListManager.shared.wordCount
        if uncommonWords.isEmpty {
            return "✅ All words are common!\n\nAll words in the selected text are among the \(wordCount) most common English words (from Google 10k, Upgoer 5, and Wiktionary TV/Movie Scripts dictionaries)."
        }
        
        // Sort words alphabetically (case-insensitive)
        let sortedWords = uncommonWords.sorted { $0.lowercased() < $1.lowercased() }
        let wordList = sortedWords.joined(separator: ", ")
        let count = uncommonWords.count
        let plural = count == 1 ? "word" : "words"
        
        return """
        Found \(count) uncommon \(plural):
        
        \(wordList)
        """
    }
    
    /// Shows an alert dialog with the results
    private func showAlert(message: String) {
        let alert = NSAlert()
        alert.messageText = "Uncommon Words Found"
        alert.informativeText = message
        alert.alertStyle = .informational
        alert.addButton(withTitle: "OK")
        alert.addButton(withTitle: "Copy to Clipboard")
        
        let response = alert.runModal()
        
        if response == .alertSecondButtonReturn {
            let pasteboard = NSPasteboard.general
            pasteboard.clearContents()
            pasteboard.setString(message, forType: .string)
        }
    }
}

