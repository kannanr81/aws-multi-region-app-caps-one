from flask import Flask, request, jsonify
from textblob import TextBlob

app = Flask(__name__)

@app.route("/analyze", methods=["POST"])
def analyze():
    data = request.get_json()
    text = data.get("text", "")
    sentiment = TextBlob(text).sentiment
    return jsonify({"polarity": sentiment.polarity, "subjectivity": sentiment.subjectivity})

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=8081)
