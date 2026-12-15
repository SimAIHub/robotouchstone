FROM python:3.11-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

RUN apt-get update \
    && apt-get install -y --no-install-recommends ffmpeg \
    && rm -rf /var/lib/apt/lists/*

RUN pip install --no-cache-dir --upgrade pip

COPY requirements-docker.txt /tmp/requirements-docker.txt
RUN pip install --no-cache-dir -r /tmp/requirements-docker.txt

# The wheel is not stored in git. The release workflow downloads the exact
# versioned wheel from the matching GitHub Release before building this image.
COPY dist/ /tmp/dist/
RUN pip install --no-cache-dir --no-deps /tmp/dist/*.whl \
    && rm -rf /tmp/dist

RUN useradd --create-home --uid 1000 touchstone \
    && mkdir -p /data /out /home/touchstone/.robotouchstone \
    && chown -R touchstone:touchstone /data /out /home/touchstone

USER touchstone
WORKDIR /data

LABEL org.opencontainers.image.title="SimAIHub RoboTouchstone" \
      org.opencontainers.image.description="Local-first robot data acceptance audit and trainability validation" \
      org.opencontainers.image.source="https://github.com/SimAiHub/robotouchstone" \
      org.opencontainers.image.licenses="Proprietary"

ENTRYPOINT ["touchstone"]
CMD ["--help"]
