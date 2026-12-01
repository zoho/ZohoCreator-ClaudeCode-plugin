# Keyword Extraction

The **zoho.ai.extractKeywords** task extracts tags or keywords from a given text. Results may vary across runs as the AI model learns.

## Syntax

```
<response> = zoho.ai.extractKeywords(<content>, [<number_of_elements>], [<model_type>], [<keyword_length>]);
```

| Parameter                         | Data Type | Description                                                                                |
|-----------------------------------|-----------|--------------------------------------------------------------------------------------------|
| `<response>`                      | KEY-VALUE | Contains the keywords extracted from the given text.                                       |
| `<content>`                       | TEXT      | The text from which keywords need to be extracted. **Maximum length:** 5000 characters.    |
| `<number_of_elements>` (optional) | NUMBER    | Number of top keywords to return.                                                          |
| `<model_type>` (optional)         | TEXT      | Specifies the model type to improve accuracy. Possible values: **ONLY_VALID_KEYWORDS** (returns all keywords), **RANKED_KEYWORDS** (returns keywords with their occurrence counts/scores), **RANKED_KEYWORDS_WITH_CATEGORY** (default; returns keywords with content category), **RANKED_KEYWORDS_WITH_INDEX** (returns base word as an index along with keywords), **RANKED_KEYWORDS_WITH_FREQ** (returns keywords with word forms and their frequencies). |
| `<keyword_length>` (optional)     | NUMBER    | Maximum number of tokens in a single keyword (e.g., "Operating Systems" has 2 tokens).     |

## Example 1

```deluge
query = "An operating system (OS) is system software that manages computer hardware, software resources, and provides common services for computer programs. Operating systems are found on many devices that contain a computer — from cellular phones and video game consoles to web servers and supercomputers.";

response = zoho.ai.extractKeywords(query);
```

## Example 2

```deluge
query = "An operating system (OS) is system software that manages computer hardware, software resources, and provides common services for computer programs.";

response = zoho.ai.extractKeywords(query, 3, "RANKED_KEYWORDS_WITH_CATEGORY", 2);
```

## Response Format

### Success Response

```json
{
  "data": {
    "items": [
      {
        "keywords": [
          {"score": 2, "keyword": "operating system"},
          {"score": 1, "keyword": "video game consoles"},
          {"score": 1, "keyword": "computer hardware"},
          {"score": 1, "keyword": "system software"}
        ],
        "categories": [
          {"categoryTag": "mobile & computer", "distribution": 0.28},
          {"categoryTag": "engineering & technology", "distribution": 0.09}
        ]
      }
    ]
  },
  "message": "OK",
  "status": 200
}
```

### Failure Response

| Cause                                | Code | Response                                                                     |
|--------------------------------------|------|------------------------------------------------------------------------------|
| Empty input                          | 400  | `{"message": "EMPTY_VALUE_NOT_ALLOWED", "status": 400}`                      |
| Input exceeds maximum allowed length | 400  | `{"message": "queryValue length is max than maximum length", "status": 400}` |
