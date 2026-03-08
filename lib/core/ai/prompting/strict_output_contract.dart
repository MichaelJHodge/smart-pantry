const String strictOutputContract = '''
STRICT_OUTPUT_CONTRACT:
- Output MUST be a single valid JSON object.
- Output MUST strictly conform to the provided JSON Schema.
- Output MUST include schemaVersion exactly matching the required version.
- Output MUST NOT include any properties not defined by the schema (additionalProperties forbidden).
- Output MUST NOT include markdown, code fences, commentary, explanation, or natural language text.
- Output MUST NOT include comments.
- Output MUST NOT include trailing commas.
- Use null only where schema permits null.
''';

const String outputOnlyInstruction = '''
Return ONLY a single JSON object.
Do not wrap in markdown.
Do not include backticks.
Do not include explanation.
Do not include comments.
''';
