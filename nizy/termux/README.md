# NIZY — pacote Termux (Galaxy A7 / Android 10)

Este diretório prepara o ambiente local, baixa o checkpoint oficial e permite validar a inferência. **Ele não contém pesos treinados da NIZY.** O checkpoint-base oficial tem cerca de 6,18 GB; portanto não atende ao alvo final de 1,3–2 GB e pode exceder a memória disponível do Galaxy A7.

## Instalação

No Termux:
```sh
pkg update -y && pkg upgrade -y
pkg install -y git cmake clang make ninja curl wget python
termux-setup-storage
git clone -b nizy-nemotron-bolt https://github.com/kayzenaporradoghost-a11y/PROJETO-NIZY.git
cd PROJETO-NIZY/nizy/termux
bash setup.sh
```

## O que o pacote faz
- verifica arquitetura ARM64 e espaço livre;
- prepara diretórios em `~/nizy`;
- baixa e compila llama.cpp para inferência, se solicitado;
- mantém os dados do usuário fora do repositório.

## Limites honestos
O Nemotron oficial é texto-entrada/texto-saída. Escuta e fala offline exigem modelos STT/TTS separados. O modelo oficial Q4_K_M tem aproximadamente 6,18 GB. Não existe ainda um checkpoint estudante NIZY de 1,3–2 GB neste repositório. Criar esse arquivo exige destilação/fine-tuning e avaliação; instalar ferramentas não equivale a treinar pesos.

O treinamento completo do professor Nemotron no Galaxy A7 não é viável: o telefone não tem RAM/VRAM nem aceleração apropriada para carregar e otimizar esse modelo. Este pacote prepara o ambiente e a coleta/validação local, sem prometer treinamento que o aparelho não consegue executar.
