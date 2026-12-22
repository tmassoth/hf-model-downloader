# Hugging Face LLM Downloader

A small Kubernetes utility for downloading Hugging Face model files to persistent
storage. The Pod image includes the `hf` CLI and stays running so you can start
downloads with `kubectl exec`.

## Requirements

- A Kubernetes cluster and a working `kubectl` context
- The `rook-cephfs` storage class used by the included PVCs

## Deploy

From this directory, create the Pod and its two model-specific PVCs:

```bash
kubectl apply -f pod.yaml
kubectl wait --for=condition=Ready pod/llm-downloader --timeout=120s
```

## Download models

Run each download into its matching mounted volume:

```bash
kubectl exec -it llm-downloader -- hf download Qwen/Qwen3.5-2B \
  --local-dir /llm/qwen-35-2b

kubectl exec -it llm-downloader -- hf download Qwen/Qwen3.5-4B \
  --local-dir /llm/qwen-35-4b
```

The model files remain on their PVCs after the Pod is recreated. The included
claims request 8 GiB for the 2B model and 12 GiB for the 4B model; adjust these
values in `pod.yaml` if needed.
