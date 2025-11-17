#!/usr/bin/env python3
"""
Download and extract the Wiktionary TV and Movie Scripts frequency list (2006).

This script downloads the segmented frequency list pages from Wiktionary,
extracts the word lists, and combines them into a single text file.
"""

import re
import requests
from pathlib import Path
import time

# MediaWiki API endpoint
API_URL = "https://en.wiktionary.org/w/api.php"

# Segments to download (based on the main page)
SEGMENTS = [
    "1-1000",
    "1001-2000",
    "2001-3000",
    "3001-4000",
    "4001-5000",
    "5001-6000",
    "6001-7000",
    "7001-8000",
    "8001-9000",
    "9001-10000",
    "10001-12000",
    "12001-14000",
    "14001-16000",
    "16001-18000",
    "18001-20000",
    "20001-22000",
    "22001-24000",
    "24001-26000",
    "26001-28000",
    "28001-30000",
    "30001-32000",
    "32001-34000",
    "34001-36000",
    "36001-38000",
    "38001-40000",
    "40001-41284"
]

def extract_words_from_wikitext(wikitext):
    """Extract word list from MediaWiki wikitext."""
    words = []
    
    if not wikitext:
        return words
    
    # The format is: | rank || [[word#English|word]] || count
    # Extract all words from patterns like [[word#English|word]] or [[word#English|word]] or [[word]]
    # Pattern matches: [[word#English|word]], [[word#English|word]], [[word]]
    word_pattern = r'\[\[([^#|]+)(?:#[^|]+)?(?:\|([^\]]+))?\]\]'
    
    for match in re.finditer(word_pattern, wikitext):
        # Get the word from the link - prefer the display text (after |) if available
        word = match.group(2) if match.group(2) else match.group(1)
        word = word.strip()
        
        # Skip if empty or contains non-word characters (except apostrophes)
        if not word:
            continue
        
        # Handle cases like "word or Word" - take the first one
        if ' or ' in word:
            word = word.split(' or ')[0].strip()
        
        # Remove any trailing punctuation that might be part of the markup
        word = re.sub(r'[^\w\']+$', '', word)
        
        # Only keep alphabetic words (allow apostrophes for contractions)
        if re.match(r"^[a-zA-Z']+$", word):
            word_lower = word.lower()
            # Skip very short words unless they're common (like 'a', 'i')
            if len(word_lower) > 1 or word_lower in ['a', 'i']:
                words.append(word_lower)
    
    return words

def download_segment(segment):
    """Download a single segment of the frequency list using MediaWiki API."""
    # The actual page titles use a different format: TV/2006/segment
    page_title = f"Wiktionary:Frequency lists/TV/2006/{segment}"
    print(f"Downloading {segment}...", end=' ', flush=True)
    
    try:
        headers = {
            'User-Agent': 'PlainEnglishService/1.0 (Word List Downloader; https://github.com/plain-english-service)'
        }
        
        params = {
            'action': 'query',
            'format': 'json',
            'titles': page_title,
            'prop': 'revisions',
            'rvprop': 'content',
            'rvslots': 'main'
        }
        
        response = requests.get(API_URL, params=params, headers=headers, timeout=30)
        response.raise_for_status()
        data = response.json()
        
        # Extract content from API response
        pages = data.get('query', {}).get('pages', {})
        content = None
        
        for page_id, page_data in pages.items():
            # Check if page is missing
            if 'missing' in page_data:
                print(f"✗ Page not found")
                return []
            
            revisions = page_data.get('revisions', [])
            if revisions:
                content = revisions[0].get('slots', {}).get('main', {}).get('*', '')
                break
        
        if not content:
            print(f"✗ No content found")
            return []
        
        words = extract_words_from_wikitext(content)
        print(f"✓ Found {len(words)} words")
        return words
    except requests.exceptions.HTTPError as e:
        if e.response.status_code == 403:
            print(f"✗ Access forbidden (403) - may need different approach")
        else:
            print(f"✗ HTTP Error: {e}")
        return []
    except Exception as e:
        print(f"✗ Error: {e}")
        return []

def main():
    """Main function to download and combine all segments."""
    print("Downloading Wiktionary TV and Movie Scripts frequency list (2006)")
    print("=" * 70)
    
    all_words = []
    
    for segment in SEGMENTS:
        words = download_segment(segment)
        all_words.extend(words)
        # Be polite - add a small delay between requests
        time.sleep(1)
    
    # Remove duplicates while preserving order (roughly)
    unique_words = []
    seen = set()
    for word in all_words:
        if word not in seen:
            unique_words.append(word)
            seen.add(word)
    
    # Sort alphabetically for consistency
    unique_words.sort()
    
    # Save to file
    output_dir = Path(__file__).parent.parent / "PlainEnglishService" / "WordLists"
    output_dir.mkdir(parents=True, exist_ok=True)
    output_file = output_dir / "wiktionary-tv-movie-2006.txt"
    
    with open(output_file, 'w', encoding='utf-8') as f:
        for word in unique_words:
            f.write(f"{word}\n")
    
    print("=" * 70)
    print(f"✓ Successfully extracted {len(unique_words)} unique words")
    print(f"✓ Saved to: {output_file}")
    
    return len(unique_words)

if __name__ == "__main__":
    try:
        count = main()
        exit(0)
    except KeyboardInterrupt:
        print("\n\nDownload interrupted by user")
        exit(1)
    except Exception as e:
        print(f"\n\nError: {e}")
        exit(1)

