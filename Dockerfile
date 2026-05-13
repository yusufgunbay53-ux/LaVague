FROM python:3.10-slim

# Install system dependencies for Chrome and Selenium
RUN apt-get update && apt-get install -y \
    wget \
    gnupg \
    unzip \
    curl \
    xvfb \
    libxi6 \
    libgconf-2-4 \
    libfontconfig1 \
    libxrender1 \
    libxcomposite1 \
    libasound2 \
    libdbus-glib-1-2 \
    libgtk-3-0 \
    libnss3 \
    libxss1 \
    lsb-release \
    libappindicator3-1 \
    fonts-liberation \
    libgbm1 \
    xdg-utils \
    --no-install-recommends \
    && rm -rf /var/lib/apt/lists/*

# Install Google Chrome
RUN curl -sS -o - https://dl-ssl.google.com/linux/linux_signing_key.pub | apt-key add - \
    && echo "deb [arch=amd64] http://dl.google.com/linux/chrome/deb/ stable main" >> /etc/apt/sources.list.d/google-chrome.list \
    && apt-get update \
    && apt-get install -y google-chrome-stable \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# Copy all files
COPY . .

# Install dependencies
# We use pip to install the subpackages in order
RUN pip install --upgrade pip
RUN pip install ./lavague-core
RUN pip install ./lavague-integrations/drivers/lavague-drivers-selenium
RUN pip install ./lavague-integrations/contexts/lavague-contexts-openai
RUN pip install ./lavague-gradio
RUN pip install .

# Set environment variables
ENV PORT=7860
ENV PYTHONUNBUFFERED=1

# Expose the port
EXPOSE 7860

# Run the application
CMD ["python", "app.py"]
