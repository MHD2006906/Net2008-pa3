
FROM python:3.11-slim

WORKDIR /app

COPY logsum.py .

RUN useradd -m appuser
RUN mkdir /out
RUN chown appuser:appuser /out

USER appuser

ENTRYPOINT ["python", "logsum.py"]
