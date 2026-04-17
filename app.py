import requests
import sys

# Because of network_mode: "host", localhost points directly to your Ubuntu host
OLLAMA_URL = "http://localhost:11434/api/generate"
MODEL_NAME = "qwen3.5:4b" 

payload = {
    "model": MODEL_NAME,
    "prompt": "Write a one-sentence confirmation message in Portuguese saying that the container successfully connected to the LLM.",
    "stream": False
}

try:
    print(f"Attempting to connect to Ollama at {OLLAMA_URL}...")
    response = requests.post(OLLAMA_URL, json=payload, timeout=30)
    response.raise_for_status() # Raises an error for bad HTTP status codes

    data = response.json()
    print("\n✅ SUCCESS! Container communicated with the host's Ollama.")
    print(f"🤖 Qwen says: {data.get('response')}")

except requests.exceptions.RequestException as e:
    print("\n❌ FAILED to connect to Ollama.")
    print(f"Error details: {e}")
    sys.exit(1)
