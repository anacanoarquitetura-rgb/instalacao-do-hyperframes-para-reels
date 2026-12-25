# instalacao-do-hyperframes-para-reels

Instalação do HyperFrames, FFmpeg e Whisper para editar reels verticais (1080x1920) com o Claude Code.

## O que tem aqui

- `setup.sh`: instala o HyperFrames (programa e plugin do Claude Code). É o mesmo script salvo no ambiente de nuvem.
- `reel-teste/`: reel animado de 6 segundos, sem música, com as fontes e cores da marca. Serve de ponto de partida para os próximos.

## Requisitos

Node 22.19 ou mais novo e FFmpeg.

## Como usar

```bash
bash setup.sh
cd reel-teste
hyperframes check                  # confere erros
hyperframes render -o reel.mp4     # gera o vídeo
```

## Legenda palavra por palavra (Whisper)

```bash
NODE_USE_ENV_PROXY=1 hyperframes transcribe video.mp4 --model small --language pt
```

- Sem `--model small`, o modelo padrão entende só inglês.
- `NODE_USE_ENV_PROXY=1` é necessário no ambiente de nuvem.
- A rede precisa liberar `huggingface.co` e `us.aws.cdn.hf.co`. O primeiro uso baixa cerca de 490 MB.

Vídeos (`.mp4`, `.mov`) e áudios `.wav` não são salvos neste repositório.
