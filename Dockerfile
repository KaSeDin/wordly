FROM python:3.14-alpine

WORKDIR /app

ENV SECRETS_FILE="words.txt" \
    WORD_LENGTH=5 \
    WORD_COUNT=50 \
    MAX_GUESSES=6 \
    HISTORY_FILE="history.json"

COPY . /app

RUN pip install --no-cache-dir -r requirements.txt

CMD ["python", "wordle.py"]