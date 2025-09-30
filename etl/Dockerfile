FROM python:3.9

WORKDIR /app

# Install dependencies
COPY requirements.txt ./
RUN pip install --no-cache-dir --upgrade -r requirements.txt

# Copy ETL source code
COPY . .

# Default command to run your ETL script
CMD ["python", "etl.py"]