FROM python:3.10-slim

# Set work directory
WORKDIR /app

# Install required OS packages
RUN apt-get update && apt-get install -y \
    build-essential \
    && apt-get clean

# Copy project files
COPY requirements.txt .
COPY app.py .
#COPY app.py .

# Install Python dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Expose default Streamlit port
EXPOSE 8501

# Run the Streamlit app
CMD ["streamlit", "run", "app.py", "--server.enableCORS=false"]

