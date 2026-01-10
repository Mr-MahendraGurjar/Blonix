#!/usr/bin/env python3
"""
Script to help identify remaining English strings in translation files.
This is a helper script - actual translations should be done manually for quality.
"""

import json
import re
import os

def find_english_strings(file_path):
    """Find strings that look like English in a translation file."""
    with open(file_path, 'r', encoding='utf-8') as f:
        data = json.load(f)
    
    english_patterns = [
        r'^[A-Z][a-z]+ [A-Z]',  # "Card Details", "Back Home"
        r'^[A-Z][a-z]+$',  # "Home", "Card", "Benefits"
        r'Please ',  # "Please add..."
        r'Enter ',  # "Enter code"
        r'Select ',  # "Select currency"
        r'View ',  # "View card"
        r'Add ',  # "Add note"
        r'Get ',  # "Get Free"
        r'Use ',  # "Use P2P"
        r'Limited time',  # "Limited time offer"
    ]
    
    english_strings = []
    
    def check_value(value, path=""):
        if isinstance(value, str):
            # Check if string contains English patterns
            for pattern in english_patterns:
                if re.search(pattern, value):
                    english_strings.append(f"{path}: {value}")
                    break
        elif isinstance(value, dict):
            for key, val in value.items():
                check_value(val, f"{path}.{key}" if path else key)
        elif isinstance(value, list):
            for i, item in enumerate(value):
                check_value(item, f"{path}[{i}]")
    
    check_value(data)
    return english_strings

if __name__ == "__main__":
    i18n_dir = "lib/i18n"
    lang_files = [f for f in os.listdir(i18n_dir) if f.endswith('.i18n.json') and f != 'en.i18n.json']
    
    for lang_file in sorted(lang_files):
        file_path = os.path.join(i18n_dir, lang_file)
        english_strings = find_english_strings(file_path)
        if english_strings:
            print(f"\n{lang_file} - {len(english_strings)} potential English strings:")
            for s in english_strings[:10]:  # Show first 10
                print(f"  {s}")
            if len(english_strings) > 10:
                print(f"  ... and {len(english_strings) - 10} more")
