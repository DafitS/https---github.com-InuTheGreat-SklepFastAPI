FROM python:3.12-slim

WORKDIR /code

COPY requirements.txt .
RUN pip install -r requirements.txt

COPY . .
COPY frontend/ /app/frontend/

WORKDIR /code/backend

CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000"]
