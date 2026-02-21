import 'dart:convert';

import 'package:google_generative_ai/google_generative_ai.dart';

class GeminiService {
  final GenerativeModel _model;

  GeminiService(String apiKey)
    : _model = GenerativeModel(
        model: 'gemini-1.5-pro',
        apiKey: apiKey,
        generationConfig: GenerationConfig(
          responseMimeType: 'application/json',
        ),
      );

  Future<Map<String, dynamic>> analyzeContract(String contractText) async {
    try {
      final prompt =
          '''
      You are an expert Legal Risk Detective. Analyze the following contract text.
      Return a structured JSON object containing EXACTLY these keys:
      {
        "risk_score": <number between 1 and 10, where 10 is highest risk>,
        "red_flags": [<list of strings detailing predatory clauses/traps>],
        "hidden_fees": [<list of strings detailing hidden costs>],
        "negotiation_tips": [<list of strings advising how to negotiate better terms>]
      }

      Also, automatically ignore or redact sensitive personal information (SSNs, Bank Account Numbers, etc.).
      Do not include markdown blocks or any text other than the JSON object.

      Contract text to analyze:
      $contractText
      ''';

      final content = [Content.text(prompt)];
      final response = await _model.generateContent(content);

      if (response.text != null) {
        return json.decode(response.text!) as Map<String, dynamic>;
      } else {
        throw Exception('Received null response from Gemini AI');
      }
    } catch (e) {
      throw Exception('Failed to analyze contract: $e');
    }
  }
}
