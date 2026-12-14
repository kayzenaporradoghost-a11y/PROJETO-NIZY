# NIZY — especificação do modelo

Status: projeto preparado; pesos NIZY ainda não treinados.

## Base escolhida
- Modelo de referência: `nvidia/NVIDIA-Nemotron-3.5-Bolt-E4B-4GB`.
- Família/base indicada pelo publicador: Gemma 4 E4B.
- Uso pretendido: modelo conversacional local, texto-entrada/texto-saída.
- Não confundir o modelo-base com NIZY: NIZY só existirá como novo conjunto de pesos após adaptação/treinamento verificável.

## Meta de produto
- Conversa natural em português brasileiro.
- Respostas curtas e rápidas quando a pergunta for simples.
- Continuidade de contexto dentro da janela disponível.
- Execução local via llama.cpp/GGUF quando houver build compatível.
- Voz é modular: ASR (escuta) e TTS (fala) são componentes separados, não fazem parte dos pesos textuais.

## Meta de tamanho
A meta desejada de 1,3–2 GB é uma meta de artefato quantizado, não uma propriedade garantida do Nemotron original. O arquivo oficial Q4_K_M do modelo de referência é maior que essa meta. Para chegar ao tamanho desejado será necessário:
1. definir um modelo estudante menor e compatível;
2. obter/treinar pesos desse estudante;
3. destilar ou ajustar com dados licenciados;
4. avaliar qualidade e português;
5. quantizar e medir o arquivo final.

Não reduzir apenas a precisão e chamar isso de novo modelo treinado.

## Limite do treinamento no telefone
O Galaxy A7 2018 (SM-A750G, Android 10, cerca de 3,8 GB de RAM) pode preparar dados, validar arquivos e executar modelos pequenos quantizados compatíveis. Treinar/destilar um estudante bilionário ou ajustar o Nemotron 4B/8B integralmente nesse aparelho não é uma tarefa realista: memória, armazenamento temporário, suporte de frameworks e tempo são limitantes. O fluxo deste repositório separa preparação local de treinamento pesado; nenhum script declara treinamento concluído sem produzir e validar pesos reais.

## Critérios para declarar NIZY pronta
- arquivo de pesos produzido e checksum registrado;
- tokenizer/configuração compatíveis;
- metadados de origem/licença;
- teste de carregamento no runtime alvo;
- conjunto de avaliação PT-BR com resultados;
- teste real no SM-A750G, sem presumir sucesso.
