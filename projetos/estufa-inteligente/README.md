# Estufa Inteligente

**Projeto técnico concluído e funcionamento confirmado pela equipe — documentação técnica em consolidação.**

Sistema automático de irrigação com Arduino UNO. Esta documentação registra o firmware recebido, o mapeamento lógico de hardware e as evidências disponíveis.

## Estrutura

- [Firmware Arduino](firmware/estufa_inteligente.ino)
- [Esquema-base do hardware](docs/hardware-base.md)
- [Inventário de fotos e vídeo](docs/inventario-midias.md)
- [Relatório de validação funcional](docs/relatorio-validacao.md)

## Hardware identificado no firmware

| Componente | Pino |
|---|---:|
| Sensor de umidade do solo | A0 |
| DHT11 | D2 |
| Buzzer | D4 |
| LED verde | D5 |
| LED vermelho | D6 |
| Módulo relé | D7 |

O esquema é **lógico e preliminar**. As fotografias mostram a montagem física com Arduino UNO, protoboard, jumpers, LEDs e um componente sonoro; a identificação de todos os módulos e a confirmação fio a fio ainda dependem do circuito do Proteus e de imagens/arquivos mais detalhados.

## Funcionamento resumido

O firmware lê o sensor de solo, calcula uma média de dez amostras e converte o valor para uma escala percentual calibrada. O DHT11 fornece temperatura e umidade do ar. A irrigação começa quando a umidade calculada do solo fica em 30% ou menos e é interrompida ao atingir 60% ou mais, com limite de 30 segundos de acionamento e intervalo de segurança de 60 segundos. LEDs e buzzer indicam operação e falhas.

## Requisitos do firmware

- Arduino UNO
- Biblioteca Arduino `DHT` compatível com `#include <DHT.h>`
- Sensor DHT11
- Sensor/módulo de umidade do solo com saída analógica
- Buzzer, dois LEDs e módulo relé

A biblioteca DHT e suas versões ainda precisam ser registradas em uma lista de dependências após confirmação do ambiente original.

## Estado da documentação

- [x] Código recebido e registrado sem alterações funcionais.
- [x] Mapeamento de pinos extraído do código.
- [x] Esquema funcional preliminar criado.
- [x] Pacote original de mídias recebido e conferido (7 fotos + vídeo).
- [x] Cópia do vídeo sem áudio preparada e validada.
- [x] Fotografias inspecionadas: maquete da estufa e montagem eletrônica em protoboard.
- [x] Funcionamento confirmado pela equipe como perfeito, conforme relato recebido.
- [ ] Arquivos de mídia binários publicados neste repositório.
- [ ] Circuito Proteus original anexado.
- [ ] Pinagem física, alimentação e modelo de componentes confirmados.
- [ ] Resultados, médias e registros quantitativos de testes documentados.

## Validação de funcionamento

A equipe informou que o projeto funcionou perfeitamente. Esse registro é um resultado declarado pela equipe; não foram fornecidos nesta etapa uma planilha de medições, médias numéricas ou protocolo de ensaio. Fotos e vídeo não permitem calcular médias de umidade, temperatura ou duração dos ciclos. Esses valores só serão incluídos quando houver leituras ou registros numéricos de origem.

## Segurança e precisão

Não usar o esquema-base como instrução de montagem elétrica definitiva. Ele não especifica tensão/corrente da bomba, fonte externa, terminais COM/NO/NC ou detalhes de proteção. Esses dados devem ser validados antes de qualquer reprodução física.

## Relação com o TCC

A Estufa Inteligente é um projeto técnico independente e não deve ser confundida com o TCC da equipe.
