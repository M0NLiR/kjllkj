     1	FROM python:3.12-slim
     2	
     3	ENV PYTHONDONTWRITEBYTECODE=1 \
     4	    PYTHONUNBUFFERED=1
     5	
     6	WORKDIR /usr/src/playerok-bot
     7	
     8	COPY requirements.txt .
     9	RUN pip install --no-cache-dir -r requirements.txt
    10	
    11	COPY . .
    12	RUN mkdir -p /app/data && chmod 777 /app/data
    13	
    14	CMD ["python", "-m", "playerok_minimal.app"]
    15	
