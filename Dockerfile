FROM python:3.9-slim

WORKDIR /app

RUN apt-get update && apt-get install -y \
    build-essential \
    git \
    && rm -rf /var/lib/apt/lists/*

COPY requirements.txt .

# 1. Install CPU PyTorch
RUN pip install --no-cache-dir \
    torch==2.1.2 \
    --index-url https://download.pytorch.org/whl/cpu

# 2. Install everything EXCEPT ai4bharat-transliteration
RUN grep -v "^ai4bharat-transliteration==" requirements.txt > req.txt && \
    pip install --no-cache-dir -r req.txt

# 3. Install AI4Bharat WITHOUT dependencies
RUN pip install --no-deps ai4bharat-transliteration==1.1.3

CMD ["bash"]