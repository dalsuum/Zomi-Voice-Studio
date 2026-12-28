# Zomi Voice Studio

A local Windows app for listening to Tedim (Zomi) text and turning Tedim speech into editable text. The Python server runs on your computer. No paid API key is required.

![Zomi Voice Studio reader](studio.png)

## Start on Windows 11

1. Install 64-bit Python 3.12 from [Python.org](https://www.python.org/downloads/windows/).
2. [Download the project ZIP](https://github.com/dalsuum/Zomi-Voice-Studio/archive/refs/heads/main.zip) and extract it to a writable folder. Stop the previous reader with Ctrl+C if it is running.
3. Double-click **Start.cmd**. Keep the terminal open while the app is running. The launcher creates a local environment and installs CPU PyTorch and dependencies.
4. Open [the local studio](http://127.0.0.1:7860) if it does not open automatically. Use Chrome or Edge. Stop the app with Ctrl+C.

The first setup needs internet and several GB of free disk. Models download separately on first use. Speech recognition is optional and needs considerably more memory than reading. For all features, allow at least 10 GB of disk space and preferably 16 GB of system RAM.

## Try it

- **Text to Speech** — Type “Na dam maw?” or paste an article, preview the phrases and choose Read aloud. Playback starts after the first phrase. A slow CPU can cause gaps. Download the combined WAV when ready. Stop interrupts playback and cancels further requests. The current inference may finish on the server.
- **Speech to Text** — Record and finish, or choose a browser-decodable file such as WAV. Click Transcribe. Correct the result and save TXT or send it to the reader. Up to 10 minutes and 120 MB per clip. Longer clips are split near quieter points, which may affect word boundaries. This is Tedim transcription, not translation or live captioning.
- **Recordings** — Search and play the first 100 available train examples from [dalsuum/Zomi Open Speech](https://huggingface.co/datasets/dalsuum/zomi-open-speech), CC BY 4.0. This is a separate reference collection. The models have not been trained here on the volunteer recordings.

## Voices and limitations

Meta MMS models are subject to [CC BY-NC 4.0](https://creativecommons.org/licenses/by-nc/4.0/). Use them for noncommercial purposes. Weights are not bundled.

| Task | Model | Approximate download |
| --- | --- | --- |
| Tedim reading | [mms-tts-ctd](https://huggingface.co/facebook/mms-tts-ctd) | 145 MB |
| Burmese inserts | [mms-tts-mya](https://huggingface.co/facebook/mms-tts-mya) | 145 MB |
| Tedim transcription | [mms-1b-all](https://huggingface.co/facebook/mms-1b-all) with ctd adapter | 3.9 GB |

Latin script uses the Tedim voice, including English words. Myanmar script switches voices. Numbers above 99 are read digit by digit. Spell out dates and names for more control. Unsupported symbols may be ignored. Recognition can merge words and misspell them, so review before sharing.

## Local operation

The app listens on 127.0.0.1. Microphone and upload audio go to this local server for inference. Hugging Face serves the model and dataset downloads. The process caches up to 96 synthesized phrases in memory until eviction or shutdown. Save work before refreshing. Set ZOMI_PORT to change the port. For local model folders use ZOMI_MODEL_DIR, MY_MODEL_DIR and ZOMI_ASR_DIR respectively. The ASR folder must include adapter.ctd.safetensors.

Cover illustration supplied by the project owner.
