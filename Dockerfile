# Menggunakan image python yang sangat kecil (alpine)
FROM python:3.11-alpine

# Set direktori kerja di dalam container
WORKDIR /app

# Salin requirements dan install (meskipun kosong)
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Salin kode aplikasi
COPY app.py .

# Jalankan aplikasi
CMD ["python", "app.py"]
