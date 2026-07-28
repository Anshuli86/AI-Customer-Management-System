package com.customer.ai;

import okhttp3.MediaType;
import okhttp3.OkHttpClient;
import okhttp3.Request;
import okhttp3.RequestBody;
import okhttp3.Response;

import org.json.JSONArray;
import org.json.JSONObject;

public class AIService {

	// Replace with your actual Gemini API Key
	private static final String API_KEY ="YOUR_API_KEY_HERE";

	private static final String URL =
			"https://generativelanguage.googleapis.com/v1beta/models/gemini-flash-latest:generateContent";

	public String generateEmail(String customerName, String emailType) {

		try {

			OkHttpClient client = new OkHttpClient();

			String prompt =
					"Write a professional "
					+ emailType
					+ " email for a customer named "
					+ customerName
					+ ". Keep it polite and under 150 words.";

			JSONObject part = new JSONObject();
			part.put("text", prompt);

			JSONArray parts = new JSONArray();
			parts.put(part);

			JSONObject content = new JSONObject();
			content.put("parts", parts);

			JSONArray contents = new JSONArray();
			contents.put(content);

			JSONObject body = new JSONObject();
			body.put("contents", contents);

			RequestBody requestBody = RequestBody.create(
					body.toString(),
					MediaType.parse("application/json")
			);

			Request request = new Request.Builder()
					.url(URL)
					.addHeader("Content-Type", "application/json")
					.addHeader("X-goog-api-key", API_KEY)
					.post(requestBody)
					.build();

			Response response = client.newCall(request).execute();

			System.out.println("Response Code : " + response.code());

			String json = response.body().string();

			System.out.println("Response Body :");
			System.out.println(json);

			if (!response.isSuccessful()) {
				return "API Error : " + json;
			}

			JSONObject result = new JSONObject(json);

			return result
					.getJSONArray("candidates")
					.getJSONObject(0)
					.getJSONObject("content")
					.getJSONArray("parts")
					.getJSONObject(0)
					.getString("text");

		}
		catch (Exception e) {

			e.printStackTrace();

			return "Error : " + e.getMessage();

		}

	}

}