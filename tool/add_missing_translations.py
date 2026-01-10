#!/usr/bin/env python3
"""
Script to add missing translation keys to all language files.
Reads the English file as the source of truth and adds missing keys to other languages.
"""

import json
import os
from pathlib import Path

# Base directory
BASE_DIR = Path(__file__).parent.parent
I18N_DIR = BASE_DIR / "lib" / "i18n"

# Language codes and their names for reference
LANGUAGES = {
    "ar": "Arabic",
    "es": "Spanish", 
    "fr": "French",
    "hi": "Hindi",
    "ja": "Japanese",
    "ko": "Korean",
    "pl": "Polish",
    "pt": "Portuguese",
    "ro": "Romanian",
    "th": "Thai",
    "tr": "Turkish"
}

def deep_merge(target, source):
    """Recursively merge source into target."""
    for key, value in source.items():
        if key in target:
            if isinstance(target[key], dict) and isinstance(value, dict):
                deep_merge(target[key], value)
            else:
                # Keep existing translation if it exists
                pass
        else:
            # Add missing key with English value as placeholder
            target[key] = value
    return target

def add_missing_keys():
    """Add missing keys from English to all other language files."""
    # Read English file as source
    en_file = I18N_DIR / "en.i18n.json"
    with open(en_file, 'r', encoding='utf-8') as f:
        en_data = json.load(f)
    
    # Process each language file
    for lang_code, lang_name in LANGUAGES.items():
        lang_file = I18N_DIR / f"{lang_code}.i18n.json"
        
        if not lang_file.exists():
            print(f"⚠️  {lang_file} does not exist, skipping...")
            continue
        
        print(f"Processing {lang_name} ({lang_code})...")
        
        # Read existing translations
        with open(lang_file, 'r', encoding='utf-8') as f:
            lang_data = json.load(f)
        
        # Merge missing keys (keeping existing translations)
        updated_data = deep_merge(lang_data.copy(), en_data.copy())
        
        # Write back
        with open(lang_file, 'w', encoding='utf-8') as f:
            json.dump(updated_data, f, ensure_ascii=False, indent=2)
        
        print(f"✅ Updated {lang_file}")
    
    print("\n✅ All language files updated!")

if __name__ == "__main__":
    add_missing_keys()
