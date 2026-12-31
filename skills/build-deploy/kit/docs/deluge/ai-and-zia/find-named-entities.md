# Find Named Entities

The **zoho.ai.findNamedEntities** task extracts named entities (person, country, city, occupation, skills, etc.) from a given English text. For example, if the input is `"I'm a teacher"` with entity type `"occupation"`, the extracted item is `"teacher"`. Maximum input length: 50,000 characters. Results may vary across runs as the AI model learns.

## Syntax

```
<response> = zoho.ai.findNamedEntities(<sentence>, <entity_type>);
```

| Parameter       | Data Type    | Description                                                                                                                                                                                       |
|-----------------|--------------|---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| `<response>`    | KEY-VALUE    | Contains the extracted items matching the entity types and the status of the executed task.                                                                                                       |
| `<sentence>`    | TEXT         | The sentence from which to extract the named entities.                                                                                                                                            |
| `<entity_type>` | TEXT or LIST | The entity type(s) to extract. Allowed types: country, state, city, region, postcode, countrycode, person, org, places, planet, occupation, food, plant, animal, color, element, emoji, chemical, area, skills, degree, iso, team, datetime. |

## Example 1: Extract items matching a single entity type

```deluge
response = zoho.ai.findNamedEntities("Hello, I'm Shawn.", "person");
```

## Example 2: Extract items matching multiple entity types

```deluge
text = "Hello, I'm Shawn. My interests are data science and Internet Of Things";
entity_types = List();
entity_types.add("person");
entity_types.add("skills");

response = zoho.ai.findNamedEntities(text, entity_types);
```

## Response Format

### Success Response

```json
{
  "data": {
    "items": [
      {
        "skills": ["data science", "Internet Of Things"],
        "person": ["Shawn"]
      }
    ]
  },
  "message": "OK",
  "status": 200
}
```

### Failure Response

| Cause                                     | Code | Response                                                |
|-------------------------------------------|------|---------------------------------------------------------|
| Required parameters are empty or invalid  | 400  | `{"message": "EMPTY_VALUE_NOT_ALLOWED", "status": 400}` |
