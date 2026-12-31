# Recognize Text

The **zoho.ai.recognizeText** task performs optical character recognition (OCR) on an image or PDF, extracting machine-readable text. Multiple languages and model types are supported to improve accuracy. Processing timeout is 40 seconds — delays may occur for text-dense PDFs/images or PDFs containing images. Results may vary across runs as the AI model learns.

## Syntax

```
<response> = zoho.ai.recognizeText(<file>, [<model_type>], [<language>]);
```

| Parameter                 | Data Type | Description                                                                       |
|---------------------------|-----------|-----------------------------------------------------------------------------------|
| `<response>`              | KEY-VALUE | The extracted text from the given file.                                           |
| `<file>`                  | FILE      | The file object containing the image or PDF to extract text from.                 |
| `<model_type>` (optional) | TEXT      | Specifies the OCR model type to improve accuracy.                                 |
| `<language>` (optional)   | TEXT      | Specifies the language to precisely extract from the image. Defaults to **eng** (English). |

**Additional Details:**

- The file can be fetched from the cloud using the invokeUrl task.
- In Zoho Creator, files uploaded via the file upload field can be used.
- Supported file types include PDFs and images of any valid format.
- Maximum allowed file size is 20 MB; files under 10 MB are recommended.

## Examples

### Example 1: Extract English Text from an Image URL

```deluge
image = invokeurl
[
  url: "https://www.example.com/sample-image.jpg"
  type: GET
];

info zoho.ai.recognizeText(image, "OCR", "eng");
```

### Example 2: Extract Romanian Text from an Image Uploaded in Zoho Creator

```deluge
image = Add_Employee[ID == 1000000001].File_upload;
aiText = zoho.ai.recognizeText(image, "OCR", "ron");
```

## Response Format

### Success Response

The response contains the extracted text in JSON format. New lines in the text are represented by `\n`.

```json
{"text":"Sample extracted text\nfrom the image\n"}
```

### Failure Response

| Cause                                   | Code | Response                                                                            |
|-----------------------------------------|------|-------------------------------------------------------------------------------------|
| Empty file input                        | —    | `Execution exception : 'Error due to - 'Internal Exception''`                       |
| Processing timeout (exceeds 40 seconds) | —    | `{"statusMessage": "Timed out. Please try again with smaller image", "status": false}` |
| File size exceeds 20 MB                 | —    | `{"statusMessage": "File size exceeds the maximum size", "status": false}`          |

## Supported model types

| Model Type     | Description                                                |
|----------------|------------------------------------------------------------|
| OCR            | Perform typical OCR.                                       |
| CROP           | Detect text region and perform OCR.                        |
| STRICT         | Detect text regions using strict model and perform OCR.    |
| WORD           | Treat the image as a single word.                          |
| LINE           | Treat the image as a single text line.                     |
| CHARACTER      | Treat the image as a single character.                     |
| DEFAULT        | Fully automatic page segmentation, but no OSD.             |
| SPARSE         | Find as much text as possible in no particular order.      |
| UNIFORM        | Assume a single uniform block of text.                     |
| VERTICAL       | Assume a single uniform block of vertically aligned text.  |
| DOCUMENT       | Detect a document (receipt or paper) and then do OCR.      |
| VARIABLE       | Assume a single column of text of variable sizes.          |
| ROTATE         | Detect the rotation of the document and then do OCR.       |
| DOCUMENTROTATE | Combination of DOCUMENT and ROTATE.                        |

## Supported languages

| Code     | Language              | Code     | Language                         |
|----------|-----------------------|----------|----------------------------------|
| afr      | Afrikaans             | kor      | Korean                           |
| amh      | Amharic               | kur      | Kurdish                          |
| ara      | Arabic                | lao      | Lao                              |
| asm      | Assamese              | lat      | Latin                            |
| aze      | Azerbaijani           | lav      | Latvian                          |
| aze_cyrl | Azerbaijani Cyrillic  | lit      | Lithuanian                       |
| bel      | Belarusian            | mal      | Malayalam                        |
| ben      | Bengali               | mar      | Marathi                          |
| bod      | Tibetan               | mkd      | Macedonian                       |
| bos      | Bosnian               | mlt      | Maltese                          |
| bul      | Bulgarian             | msa      | Malay                            |
| cat      | Catalan               | mya      | Burmese                          |
| ceb      | Cebuano               | nep      | Nepali                           |
| ces      | Czech                 | nld      | Dutch                            |
| chi_sim  | Chinese - Simplified  | nor      | Norwegian                        |
| chi_tra  | Chinese - Traditional | ori      | Oriya                            |
| chr      | Cherokee              | osd      | Orientation and script detection |
| cym      | Welsh                 | pan      | Panjabi                          |
| dan      | Danish                | pol      | Polish                           |
| dan_frak | Danish - Fraktur      | por      | Portuguese                       |
| deu      | German                | pus      | Pushto                           |
| deu_frak | German - Fraktur      | ron      | Romanian; Moldavian              |
| dzo      | Dzongkha              | rus      | Russian                          |
| ell      | Greek                 | san      | Sandawe                          |
| eng      | English               | sin      | Sinhala                          |
| enm      | English, Middle       | slk      | Slovak                           |
| epo      | Esperanto             | slk_frak | Slovak - Fraktur                 |
| equ      | Math/equation detection | slv    | Slovenian                        |
| est      | Estonian              | spa      | Spanish                          |
| eus      | Basque                | spa_old  | Spanish; Castilian - Old         |
| fas      | Persian               | sqi      | Albanian                         |
| fin      | Finnish               | srp      | Serbian                          |
| fra      | French                | srp_latn | Serbian - Latin                  |
| frk      | German Fraktur        | swa      | Swati                            |
| frm      | French, Middle        | swe      | Swedish                          |
| gle      | Irish                 | syr      | Syriac                           |
| glg      | Galician              | tam      | Tamil                            |
| grc      | Greek, Ancient        | tel      | Telugu                           |
| guj      | Gujarati              | tgk      | Tajik                            |
| hat      | Haitian               | tgl      | Tagalog                          |
| heb      | Hebrew                | tha      | Thai                             |
| hin      | Hindi                 | tir      | Tigrinya                         |
| hrv      | Croatian              | tur      | Turkish                          |
| hun      | Hungarian             | uig      | Uighur                           |
| iku      | Inuktitut             | ukr      | Ukrainian                        |
| ind      | Indonesian            | urd      | Urdu                             |
| isl      | Icelandic             | uzb      | Uzbek                            |
| ita      | Italian               | uzb_cyrl | Uzbek - Cyrillic                 |
| ita_old  | Italian - Old         | vie      | Vietnamese                       |
| jav      | Javanese              | yid      | Yiddish                          |
| jpn      | Japanese              |          |                                  |
| kan      | Kannada               |          |                                  |
| kat      | Georgian              |          |                                  |
| kat_old  | Georgian - Old        |          |                                  |
| kaz      | Kazakh                |          |                                  |
| khm      | Central Khmer         |          |                                  |
| kir      | Kirghiz               |          |                                  |
