FROM quay.io/opendatahub/odh-workbench-jupyter-minimal-cuda-py312-ubi9:2025b-v1.37
LABEL authors="cmays"

USER 0
# Basic utilities
RUN dnf -y install wget unzip fontconfig && dnf clean all

# Install Google Chrome (ignore desktop deps like xdg-utils/fonts)
RUN wget https://dl.google.com/linux/direct/google-chrome-stable_current_x86_64.rpm \
    && rpm -ivh --nodeps google-chrome-stable_current_x86_64.rpm \
    && rm -f google-chrome-stable_current_x86_64.rpm

RUN dnf -y install \
      nspr \
      nss \
      nss-util \
      atk \
      at-spi2-atk \
      cups-libs \
      gtk3 \
      libX11 \
      libXcomposite \
      libXcursor \
      libXdamage \
      libXext \
      libXi \
      libXtst \
      libXrandr \
      libXScrnSaver \
      alsa-lib \
      pango \
    && dnf clean all

# Install ChromeDriver matching the installed Chrome
RUN CHROME_VERSION=$(google-chrome-stable --version | awk '{print $3}') \
    && wget -O /tmp/chromedriver.zip \
       https://storage.googleapis.com/chrome-for-testing-public/${CHROME_VERSION}/linux64/chromedriver-linux64.zip \
    && unzip /tmp/chromedriver.zip -d /usr/local/bin/ \
    && mv /usr/local/bin/chromedriver-linux64/chromedriver /usr/local/bin/chromedriver \
    && chmod +x /usr/local/bin/chromedriver \
    && rm -rf /tmp/chromedriver.zip /usr/local/bin/chromedriver-linux64

USER 1001