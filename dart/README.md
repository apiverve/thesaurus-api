# Thesaurus API - Dart/Flutter Client

Thesaurus finds synonyms and alternative terms for any word. Supply a single target word to receive an array of matching synonyms.

[![pub package](https://img.shields.io/pub/v/apiverve_thesaurus.svg)](https://pub.dev/packages/apiverve_thesaurus)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

This is the Dart/Flutter client for the [Thesaurus API](https://apiverve.com/marketplace/thesaurus?utm_source=dart&utm_medium=referral&utm_content=readme).

## Installation

Add this to your `pubspec.yaml`:

```yaml
dependencies:
  apiverve_thesaurus: ^1.2.8
```

Then run:

```bash
dart pub get
# or for Flutter
flutter pub get
```

## Usage

```dart
import 'package:apiverve_thesaurus/apiverve_thesaurus.dart';

void main() async {
  final client = ThesaurusClient('YOUR_API_KEY');

  try {
    final response = await client.execute({
      'word': 'big'
    });

    print('Status: ${response.status}');
    print('Data: ${response.data}');
  } catch (e) {
    print('Error: $e');
  }
}
```

## Response

```json
{
  "status": "ok",
  "error": null,
  "data": {
    "word": "big",
    "similarCount": 50,
    "similarWords": [
      "large",
      "ample",
      "sizable",
      "sizeable",
      "astronomic",
      "astronomical",
      "galactic",
      "bigger",
      "larger",
      "biggest",
      "greatest",
      "largest",
      "biggish",
      "largish",
      "blown-up",
      "enlarged",
      "bouffant",
      "puffy",
      "bulky",
      "capacious",
      "colossal",
      "prodigious",
      "stupendous",
      "cosmic",
      "deep",
      "double",
      "elephantine",
      "gargantuan",
      "giant",
      "jumbo",
      "enormous",
      "tremendous",
      "epic",
      "heroic",
      "larger-than-life",
      "extensive",
      "extended",
      "gigantic",
      "mammoth",
      "great",
      "hulking",
      "hulky",
      "huge",
      "immense",
      "vast",
      "Brobdingnagian",
      "humongous",
      "banging",
      "thumping",
      "whopping"
    ],
    "lemma": null,
    "senses": [
      {
        "word": "big",
        "partOfSpeech": "adjective",
        "definition": "above average in size or number or quantity or magnitude or extent",
        "synonyms": [
          "large"
        ]
      },
      {
        "word": "big",
        "partOfSpeech": "adjective",
        "definition": "serious or severe",
        "synonyms": [
          "bad"
        ]
      },
      {
        "word": "big",
        "partOfSpeech": "adjective",
        "definition": "conspicuous in position or importance",
        "synonyms": [
          "large",
          "prominent"
        ]
      },
      {
        "word": "big",
        "partOfSpeech": "adjective",
        "definition": "prodigious",
        "synonyms": [
          "heavy"
        ]
      },
      {
        "word": "big",
        "partOfSpeech": "adjective",
        "definition": "exhibiting self-importance",
        "synonyms": [
          "boastful",
          "braggart",
          "bragging",
          "braggy",
          "cock-a-hoop",
          "crowing",
          "self-aggrandizing",
          "self-aggrandising"
        ]
      },
      {
        "word": "big",
        "partOfSpeech": "adjective",
        "definition": "feeling self-importance",
        "synonyms": [
          "swelled",
          "vainglorious"
        ]
      },
      {
        "word": "big",
        "partOfSpeech": "adjective",
        "definition": "(of animals) fully developed",
        "synonyms": [
          "adult",
          "full-grown",
          "fully grown",
          "grown",
          "grownup"
        ]
      },
      {
        "word": "big",
        "partOfSpeech": "adjective",
        "definition": "generous and understanding and tolerant",
        "synonyms": [
          "large",
          "magnanimous"
        ]
      },
      {
        "word": "big",
        "partOfSpeech": "adjective",
        "definition": "given or giving freely",
        "synonyms": [
          "bighearted",
          "bounteous",
          "bountiful",
          "freehanded",
          "handsome",
          "giving",
          "liberal",
          "openhanded"
        ]
      },
      {
        "word": "big",
        "partOfSpeech": "adjective",
        "definition": "in an advanced stage of pregnancy",
        "synonyms": [
          "enceinte",
          "expectant",
          "gravid",
          "great",
          "large",
          "heavy",
          "with child"
        ]
      },
      {
        "word": "big",
        "partOfSpeech": "adverb",
        "definition": "in a boastful manner",
        "synonyms": [
          "boastfully",
          "vauntingly",
          "large"
        ]
      }
    ]
  }
}
```

## API Reference

- **API Home:** [Thesaurus API](https://apiverve.com/marketplace/thesaurus?utm_source=dart&utm_medium=referral&utm_content=readme)
- **Documentation:** [docs.apiverve.com/ref/thesaurus](https://docs.apiverve.com/ref/thesaurus?utm_source=dart&utm_medium=referral&utm_content=readme)

## Authentication

All requests require an API key. Get yours at [apiverve.com](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme).

## License

MIT License - see [LICENSE](LICENSE) for details.

---

Built with Dart for [APIVerve](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme)
