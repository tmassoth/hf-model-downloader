FROM python:3.15-slim-trixie

RUN pip install --no-cache-dir "huggingface_hub[cli]" hf_transfer hf_xet

WORKDIR /run

# CMD [ "python", "start.py" ]
CMD [ "sh" ]