# AI / Zia Fields — DS Generation Reference

> **Parent**: [Forms Index](./index.md)

---

## Table of Contents

1. [Overview](#1-overview)
2. [AI Properties Block](#2-ai-properties-block)
3. [Zia Type Routing](#3-zia-type-routing)
4. [Prediction Fields](#4-prediction-fields)
5. [Non-Prediction AI Fields](#5-non-prediction-ai-fields)
6. [AI Field Interaction with Base Fields](#6-ai-field-interaction-with-base-fields)
7. [AI Field Impact on Other Properties](#7-ai-field-impact-on-other-properties)
8. [Examples](#8-examples)

---

## 1. Overview

AI / Zia fields are Creator fields powered by Zoho's AI engine (Zia). These fields add intelligent capabilities such as prediction, sentiment analysis, keyword extraction, and other AI-driven features to form fields.

### Key Characteristics

- AI properties are **appended after common properties** for any field where `formField.isZiaField() == true`
- The AI properties block (`AI_Properties`) wraps all Zia-specific attributes
- Zia fields follow two routing paths: **Prediction** and **Non-Prediction** (all other AI types)
- When a field is a Zia field, certain base field behaviors are modified (e.g., `initial value` is suppressed for text/email fields)
- **Do NOT combine `private = true` with `must have` or `unique`** — a private field is visible only to admins; combining with mandatory or unique creates validation issues for non-admin users. See [basic_fields.md §6](./basic_fields.md#6-common-properties-all-fields)

> ⚠️ **MANDATORY — Attribute `row` Must Match Immediate Parent Section's `row`**: When `row` is specified on an AI/Zia field, its value **must** equal the `row` value of the section the field belongs to. This rule applies to all field types including AI fields. See [basic_fields.md §2](./basic_fields.md#2-section-based-field-organization).

### When AI Properties Are Generated

**Condition**: `formField.isZiaField() == true`

The AI properties block is appended **after** the field's type-specific properties, common properties, and layout properties in the DS output:

```
[must have] [unique] <label_name>
(
    <type-specific properties>
    <common properties>
    <layout properties>
    AI_Properties                         ← this block, only if isZiaField() == true
    (
        ...
    )
)
```

---

## 2. AI Properties Block

### DS Structure

```
AI_Properties
(
    fieldtype = <zia_type_name>
    modelname = "<model_name>"               ← if AI microservice supported
    basefield = <base_field_label>           ← prediction: from base field; else: zia base field
    supportingfield = <field_list>           ← prediction only
    trainingcriteria = (( <criteria> ))      ← prediction only, if non-empty
    taggedfield = "<tag_field>"              ← non-prediction, if non-empty
)
```

### Property Reference

| Property | Type | Condition | Description |
|---|---|---|---|
| `fieldtype` | String | Always (for Zia fields) | The Zia AI type name — identifies the kind of AI operation |
| `modelname` | String (quoted) | AI microservice is supported for this model | The AI model name used for processing |
| `basefield` | Field label | Always (for Zia fields) | The source field that provides input data for the AI operation |
| `supportingfield` | Field list | Prediction type only | Additional fields used to improve prediction accuracy |
| `trainingcriteria` | Criteria expression | Prediction type only, if non-empty | Filter criteria for the training data set |
| `taggedfield` | String (quoted) | Non-prediction type, if non-empty | The field used for tagging/annotation in non-prediction AI operations |

---

## 3. Zia Type Routing

The AI properties block follows two distinct paths based on the Zia type:

| Zia Type | Properties Generated | Description |
|---|---|---|
| **Prediction** | `basefield` (from base field), `supportingfield`, `trainingcriteria` | Uses historical data to predict values for the field |
| **All other AI types** | `basefield` (from zia base field), `taggedfield` | Sentiment analysis, keyword extraction, OCR, etc. |

### Routing Logic

```
if (zia_type == PREDICTION):
    basefield = formField.getBaseField().getLabelName()
    supportingfield = <comma-separated list of supporting field labels>
    trainingcriteria = formField.getTrainingCriteria()   ← if non-empty
else:
    basefield = formField.getZiaBaseField().getLabelName()
    taggedfield = formField.getTaggedField()             ← if non-empty
```

---

## 4. Prediction Fields

Prediction fields use Zia's machine learning to predict values based on historical form data.

### Properties

```
AI_Properties
(
    fieldtype = prediction
    modelname = "<model_name>"               ← if AI microservice supported
    basefield = <base_field_label>           ← the primary input field for prediction
    supportingfield = <field1>, <field2>     ← additional fields that improve prediction accuracy
    trainingcriteria = (( <criteria> ))      ← filter criteria for training data, if non-empty
)
```

| Property | Source | Description |
|---|---|---|
| `basefield` | `formField.getBaseField().getLabelName()` | The main field whose past values are analyzed to make predictions |
| `supportingfield` | Comma-separated list of supporting field labels | Fields that provide additional context for the prediction model |
| `trainingcriteria` | `formField.getTrainingCriteria()` | Optional criteria that filters which historical records are used for training |

### How Prediction Works

1. **Base field**: The field whose historical values serve as the prediction target
2. **Supporting fields**: Additional fields from the same form that correlate with the base field's values
3. **Training criteria**: An optional filter that limits which records are used to train the prediction model
4. **Model name**: The AI model identifier used for processing (only emitted when AI microservice supports it)

---

## 5. Non-Prediction AI Fields

Non-prediction AI fields include sentiment analysis, keyword extraction, OCR, image classification, and other AI operations that process input data in real-time.

### Properties

```
AI_Properties
(
    fieldtype = <zia_type_name>              ← e.g., sentiment, keyword_extraction, ocr, etc.
    modelname = "<model_name>"               ← if AI microservice supported
    basefield = <zia_base_field_label>       ← the input field that provides data for AI processing
    taggedfield = "<tag_field>"              ← the field used for tagging/annotation, if non-empty
)
```

| Property | Source | Description |
|---|---|---|
| `basefield` | `formField.getZiaBaseField().getLabelName()` | The input field that provides data for the AI operation |
| `taggedfield` | `formField.getTaggedField()` | Optional field used for tagging or annotation output |

### Common Non-Prediction AI Types

> ⚠️ **Sentiment Analysis and Keyword Extraction**: `basefield` must be a **Single Line** (`text`) or **Multi Line** (`textarea`) field only.

| AI Type | Description | Supported Base Field Types |
|---|---|---|
| Sentiment Analysis (`SentimentAnalysis`) | Analyzes text for positive/negative/neutral sentiment; field type is `picklist` | `basefield` must be Single Line (`text`) or Multi Line (`textarea`) only |
| Keyword Extraction (`KeywordExtractor`) | Extracts key terms from text content; field type is `textarea` | `basefield` must be Single Line (`text`) or Multi Line (`textarea`) only |
| OCR | Extracts text from images | Image field |
| Image Classification | Classifies images into categories | Image field |
| Language Detection | Detects the language of text content | Text fields |

---

## 6. AI Field Interaction with Base Fields

When a field is marked as a Zia field (`isZiaField() == true`), certain behaviors of the base field type are modified:

### Suppressed Properties

| Property | Affected Field Types | Reason |
|---|---|---|
| `initial value` | Single Line (`text`), Email (`email`) | Zia fields compute their values from AI — initial values would conflict |
| `userInputProperties` | Single Line, Email | QR/barcode input is suppressed for Zia fields — input comes from AI processing |

### Unchanged Properties

All other type-specific properties, common properties, and layout properties remain unchanged for Zia fields. The AI properties are simply **appended** after the standard properties.

---

## 7. AI Field Impact on Other Properties

### Model Name Emission

The `modelname` property is only emitted when the AI microservice supports the specific model:

```
if (AI_microservice_supported_for_model):
    modelname = "<model_name>"
else:
    // modelname is NOT emitted
```

### Training Criteria Format

Training criteria uses a double-parenthesis notation:

```
trainingcriteria = (( <field_link> <operator> <value> ))
```

Example:
```
trainingcriteria = (( Status == "Approved" ))
```

This filters the training dataset to only include records where the Status field equals "Approved".

---

## 8. Examples

### Example 1 — Prediction Field

A picklist field that uses AI to predict the department based on employee data:

```
Predicted_Department
(
    type = picklist
    displayname = "Predicted Department"
    values = {"Engineering","Sales","HR","Finance","Marketing"}
    row = 5
    column = 1
    width = medium
    AI_Properties
    (
        fieldtype = prediction
        modelname = "dept_predictor_v2"
        basefield = Department
        supportingfield = Job_Title, Years_of_Experience, Skills
        trainingcriteria = (( Status == "Active" ))
    )
)
```

### Example 2 — Sentiment Analysis Field

A picklist field that analyzes customer feedback sentiment:

```
Sentiment
(
    type = picklist
    maxchar = 100
    row = 1
    column = 1
    width = medium
    AI_Properties
    (
        fieldtype = SentimentAnalysis
        basefield = Customer_Feedback
    )
)
```

### Example 3 — Keyword Extraction Field

A field that extracts keywords from a description:

```
Keywords
(
    type = textarea
    height = 100px
    row = 1
    column = 1
    width = medium
    AI_Properties
    (
        fieldtype = KeywordExtractor
        basefield = Description
    )
)
```

### Example 4 — Prediction Without Training Criteria

A prediction field without filtered training data:

```
Predicted_Priority
(
    type = picklist
    displayname = "Predicted Priority"
    values = {"Low","Medium","High","Critical"}
    AI_Properties
    (
        fieldtype = prediction
        basefield = Priority
        supportingfield = Issue_Category, Customer_Type
    )
)
```

> **Note**: When `trainingcriteria` is empty, it is not emitted in the DS output.

---

## AI Field Type Dispatch Summary

| AI Operation | `fieldtype` Value | Uses `supportingfield`? | Uses `trainingcriteria`? | Uses `taggedfield`? |
|---|---|---|---|---|
| Prediction | `prediction` | ✅ Yes | ✅ Yes (if non-empty) | ❌ No |
| Sentiment Analysis | `SentimentAnalysis` | ❌ No | ❌ No | ✅ Yes (if non-empty) |
| Keyword Extraction | `KeywordExtractor` | ❌ No | ❌ No | ✅ Yes (if non-empty) |
| OCR | `ocr` | ❌ No | ❌ No | ✅ Yes (if non-empty) |
| Image Classification | `image_classification` | ❌ No | ❌ No | ✅ Yes (if non-empty) |
| Language Detection | `language_detection` | ❌ No | ❌ No | ✅ Yes (if non-empty) |
| Other AI types | `<zia_type_name>` | ❌ No | ❌ No | ✅ Yes (if non-empty) |

---

## Related Documents

| Document | Covers |
|---|---|
| [forms.md](./forms.md) | Form-level attributes, actions, restrictions |
| [basic_fields.md](./basic_fields.md) | Text, Numeric, Contact, Boolean, Date/Time, Choice fields; Common properties; Layout properties |
| [advanced_fields.md](./advanced_fields.md) | Lookup, Sub-Form, Formula, Composite, Media, Section, File, Barcode, AR fields |
| [integration_components.md](./integration_components.md) | Integration Form, Integration Field, Integration Report |
