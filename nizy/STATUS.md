# Estado real da NIZY

- [x] Projeto e branch separados no GitHub.
- [x] Identificação do checkpoint-base oficial NVIDIA Nemotron 3.5 Bolt E4B 4GB.
- [x] Pacote inicial Termux: preparação de ambiente, validação de dataset e launcher de inferência.
- [ ] Obter checkpoint-base oficial (Q4_K_M, aproximadamente 6,18 GB).
- [ ] Definir e treinar um estudante menor por destilação.
- [ ] Avaliar português brasileiro e regressões.
- [ ] Exportar pesos finais GGUF de 1,3–2 GB.
- [ ] Integrar e testar STT/TTS offline no Galaxy A7.

**Não declarar como concluído:** não há ainda pesos treinados da NIZY nem binário final de 1,3–2 GB. O Nemotron é texto/texto; voz requer módulos adicionais. O treinamento de um estudante a partir do Nemotron não pode ser feito integralmente no Galaxy A7 com recursos práticos.
