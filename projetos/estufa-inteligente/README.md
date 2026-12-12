# Estufa Inteligente

**Projeto técnico concluído — documentação técnica em consolidação.**

Sistema automático de irrigação com Arduino UNO. Esta documentação registra o firmware recebido, o mapeamento lógico de hardware e o inventário inicial de evidências.

## Estrutura

- [Firmware Arduino](firmware/estufa_inteligente.ino)
- [Esquema-base do hardware](docs/hardware-base.md)
- [Inventário de fotos e vídeo](docs/inventario-midias.md)

## Hardware identificado no firmware

| Componente | Pino |
|---|---:|
| Sensor de umidade do solo | A0 |
| DHT11 | D2 |
| Buzzer | D4 |
| LED verde | D5 |
| LED vermelho | D6 |
| Módulo relé | D7 |

O esquema é **lógico e preliminar**. Alimentações, GND, contatos do relé, especificação da bomba e ligações físicas ainda precisam ser validados com o circuito do Proteus e/ou fotos detalhadas.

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
- [x] Inventário das mídias recebido.
- [ ] Circuito Proteus original anexado.
- [ ] Pinagem física, alimentação e modelo de componentes confirmados.
- [ ] Fotos e vídeo originais publicados neste repositório.
- [ ] Resultados, médias e registros de testes documentados.

## Segurança e precisão

Não usar o esquema-base como instrução de montagem elétrica definitiva. Ele não especifica tensão/corrente da bomba, fonte externa, terminais COM/NO/NC ou detalhes de proteção. Esses dados devem ser validados antes de qualquer reprodução física.

## Relação com o TCC

A Estufa Inteligente é um projeto técnico independente e não deve ser confundida com o TCC da equipe.
