# Deluge Zia task

The **Zia task** integrates AI-powered natural language processing into Zoho Deluge workflows, using LLMs from Zoho's AI platform or external providers (OpenAI, Gemini, Anthropic). It generates, summarizes, rewrites, and extracts structured information from text or attached documents, returning a response object you can parse into fields, emails, or other workflow steps.

**Availability:** Currently available only in Zoho Creator.

**Response attributes:** `response.data` (main AI-generated content), `response.status` (boolean success/failure), `response.error` (errors as key-value pairs). Output format is plain text or JSON-like structured data depending on the prompt and model.

## Syntax

```deluge
response = Zia
[
    message : "<message_prompt>"
    files : <file_name> // optional
    context : "<context>" // optional
    parameters : <param_type> // optional
];
```

### Parameters

| Parameter                 | Data Type      | Description                                                                                                                                  |
|---------------------------|----------------|----------------------------------------------------------------------------------------------------------------------------------------------|
| `<response>`              | KEY-VALUE/TEXT | Variable to store the result returned by the Zia task.                                                                                       |
| `<message_prompt>`        | TEXT           | Input prompt for Zia to interpret and respond to. Limit: 1,200,000 characters. Use clear prompts for best results.                           |
| `<file_name>` (Optional)  | FILE           | File to attach. Allowed types: jpg, jpeg, png, gif, webp. Google AI also supports pdf. Max size: 5 MB. Avoid sensitive data.                 |
| `<context>` (Optional)    | TEXT           | Additional message specifying the AI's role for improved clarity and accuracy.                                                               |
| `<param_type>` (Optional) | KEY-VALUE      | Configuration parameters like `temperature`, `top_p`, `top_k`, `max_tokens` to fine-tune output. Lower temperature yields more accurate, less creative responses (e.g., `"temperature": 0.1` produces focused, predictable answers). |

## Examples

### Example 1: Email generation based on prompt

```deluge
email = Zia
[
  message : "Write a follow-up email thanking the client for their feedback on the demo session."
  context : "You are a polite sales representative"
];
info email;
```

### Example 2: Summarize a text from a file (Google AI only)

```deluge
meetingNotes = invokeurl
[
    url :"https://example.com/meeting_notes.txt"
    type :GET
];
notesFile = meetingNotes.toFile("notes.pdf");  

summary = Zia
[
    message : "Summarize the key points from this meeting."
    files: notesFile
    context : "You are a meeting assistant"
];
info summary;
```

### Example 3: Summarize a file uploaded via a form (Zoho Creator only)

```deluge
details = Zia
[
    message : "Extract the milestones, deadlines, and assigned persons from this project report."
    files : input.Project_Report_File
    context : "You are a project management assistant"
];
info details;
```

## Response format example

```deluge
responseFile = invokeurl
[
    url : "https://www.example.com/sample-document.pdf"
];
response = Zia
[
    message: "Summarise the data given"
    files : responseFile
];
info response;
```

### Accessing response attributes

Check if the task executed successfully:

```deluge
info response.status;
```

## Points to note

- Only one image file can be attached per prompt.
- Task timeout: 40 seconds.
- Throttling limits apply for Zoho GenAI usage:
  - Max 7 simultaneous requests per user.
  - Max 10 simultaneous requests per organization.
  - Excess requests may be delayed or restricted temporarily.
