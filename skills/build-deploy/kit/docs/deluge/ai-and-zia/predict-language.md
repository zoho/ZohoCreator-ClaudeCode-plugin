# Predict Language

The **zoho.ai.predictLanguage** task identifies the language of a given text (up to 200 characters). Results may vary across runs as the AI model learns.

## Syntax

```
<response> = zoho.ai.predictLanguage(<sentence>);
```

| Parameter    | Data Type | Description                                                                                  |
|--------------|-----------|----------------------------------------------------------------------------------------------|
| `<response>` | KEY-VALUE | Contains the predicted language, prediction accuracy, and the status of the executed task.   |
| `<sentence>` | TEXT      | The piece of text whose language needs to be identified.                                     |

## Example

```
response = zoho.ai.predictLanguage("Hai tout, comment ça va?");
```

## Response Format

### Success Response

```json
{
  "data": {
    "items": [
      {
        "predictionProbabilities": {"fr": 0.9999907117029719},
        "queryValue": "Hai tout, comment ça va?"
      }
    ]
  },
  "message": "OK",
  "status": 200
}
```

### Failure Response

| Cause            | Code | Response                                                |
|------------------|------|---------------------------------------------------------|
| Empty input text | 400  | `{"message": "EMPTY_VALUE_NOT_ALLOWED", "status": 400}` |

## Supported languages

| Code | Language   | Code  | Language            |
|------|------------|-------|---------------------|
| af   | Afrikaans  | ko    | Korean              |
| an   | Aragonese  | lt    | Lithuanian          |
| ar   | Arabic     | lv    | Latvian             |
| ast  | Asturian   | mk    | Macedonian          |
| be   | Belarusian | ml    | Malayalam           |
| bg   | Bulgarian  | mr    | Marathi             |
| bn   | Bengali    | ms    | Malay               |
| br   | Breton     | mt    | Maltese             |
| ca   | Catalan    | ne    | Nepali              |
| cs   | Czech      | nl    | Dutch               |
| cy   | Welsh      | no    | Norwegian           |
| da   | Danish     | oc    | Occitan             |
| de   | German     | pa    | Punjabi             |
| el   | Greek      | pl    | Polish              |
| en   | English    | pt    | Portuguese          |
| es   | Spanish    | ro    | Romanian            |
| et   | Estonian   | ru    | Russian             |
| eu   | Basque     | sk    | Slovak              |
| fa   | Persian    | sl    | Slovene             |
| fi   | Finnish    | so    | Somali              |
| fr   | French     | sq    | Albanian            |
| ga   | Irish      | sr    | Serbian             |
| gl   | Galician   | sv    | Swedish             |
| gu   | Gujarati   | sw    | Swahili             |
| he   | Hebrew     | ta    | Tamil               |
| hi   | Hindi      | te    | Telugu              |
| hr   | Croatian   | th    | Thai                |
| ht   | Haitian    | tl    | Tagalog             |
| hu   | Hungarian  | tr    | Turkish             |
| id   | Indonesian | uk    | Ukrainian           |
| is   | Icelandic  | ur    | Urdu                |
| it   | Italian    | wa    | Walloon             |
| ja   | Japanese   | yi    | Yiddish             |
| km   | Khmer      | zh-cn | Simplified Chinese  |
| kn   | Kannada    | zh-tw | Traditional Chinese |
