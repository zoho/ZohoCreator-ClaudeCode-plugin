# Analyse Sentiment

The **zoho.ai.analyseSentiment** task predicts the sentiment of a given English text — anger, disappointment, sarcasm, neutral, happy, or extremely happy. Supports inputs up to 200 characters. Results may vary for the same input over time as the AI model learns.

## Syntax

```
<response> = zoho.ai.analyseSentiment(<sentence>);
```

| Parameter    | Data Type | Description                                              |
|--------------|-----------|----------------------------------------------------------|
| `<response>` | KEY-VALUE | Contains the predicted sentiment for the input sentence. |
| `<sentence>` | TEXT      | The text whose sentiment needs to be analyzed.           |

## Example

```
response = zoho.ai.analyseSentiment("The session was intriguing.");
```

## Response Format

### Success Response

```json
{
  "data": [
    {
      "Text": "The session was intriguing.",
      "Emotion": "Neutral"
    }
  ]
}
```

### Possible Emotions

- Anger
- Disappointment
- Sarcasm
- Neutral
- Happy
- Extremely Happy

### Failure Response

| Cause            | Code | Response                       |
|------------------|------|--------------------------------|
| Empty input text | —    | `{"Error Message": "FAILED"}`  |

## Limitations

- Input text for sentiment analysis should not exceed **30 words**.
- For longer texts, analyze sentiment sentence by sentence and average the results.
