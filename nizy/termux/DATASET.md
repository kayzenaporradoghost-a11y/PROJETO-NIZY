# Dados e preparação local

O arquivo `../data/seed_ptbr.jsonl` é apenas um conjunto-semente pequeno para testar o formato. Ele não é suficiente para treinar um modelo útil.

Cada linha deve ser um objeto JSON com `messages`, contendo mensagens `user` e `assistant`. Não inclua dados privados, conversas de terceiros sem autorização ou material sem direito de uso.

## Preparar e validar
No Termux, depois de clonar este repositório:

```bash
python nizy/termux/prepare_dataset.py nizy/data/seed_ptbr.jsonl
bash nizy/termux/preflight.sh
```

## Treinamento
A preparação do dataset não é treinamento. Para gerar pesos NIZY é necessário um checkpoint estudante treinável, tokenizer/config compatíveis e um framework de treinamento suportado pelo dispositivo. O Nemotron de referência não pode ser integralmente ajustado no SM-A750G com aproximadamente 3,8 GB de RAM. Não existe neste repositório um comando honesto que transforme o seed em pesos de qualidade.
