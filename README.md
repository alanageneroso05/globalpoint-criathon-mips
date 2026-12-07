# 🚀 GLOBALPOINT — Estufa Inteligente em Marte
### 🌌 CRIATHON MIPS · Arquitetura e Organização de Computadores · ICT/UNIFESP · 2026.2

> **🌱 Missão:** manter uma estufa marciana em condições adequadas para o cultivo, analisando o ambiente e tomando decisões automáticas sobre seus equipamentos.
>
> **⚠️ Documentação em preparação:** o `src/globalpoint.asm` da branch principal ainda é um arquivo de planejamento, **não** o código demonstrado no vídeo. Antes de entregar, é obrigatório substituir esse arquivo pelo `GLOBALPOINT.asm` final, verificar a contagem de instruções e atualizar a versão. Não considere esta documentação, isoladamente, uma entrega executável.

**Disciplina:** Arquitetura e Organização de Computadores · **Docente:** Profa. Denise Stringhini · **Instituição:** ICT — Universidade Federal de São Paulo

[![Assembly MIPS](https://img.shields.io/badge/Linguagem-Assembly%20MIPS-cc6247)](https://github.com/alanageneroso05/globalpoint-criathon-mips) [![MARS](https://img.shields.io/badge/Simulador-MARS%204.5-336c8f)](https://github.com/alanageneroso05/globalpoint-criathon-mips) ![Projeto](https://img.shields.io/badge/Projeto-Estufa%20Marciana-4b965e)

---

## 🪐 1. Apresentação do projeto

Imagine uma pequena base de pesquisa em Marte que precisa produzir alimentos mesmo diante de condições externas extremamente diferentes das terrestres. **GLOBALPOINT** é um **simulador didático de estufa automatizada**, desenvolvido em Assembly MIPS para representar como um sistema embarcado pode monitorar variáveis ambientais e tomar decisões de controle.

A missão acompanha o cultivo de **alface** e **rúcula**, com necessidades próprias de temperatura, umidade e luminosidade. Conforme o tempo simulado avança, o sistema apresenta as condições externas, calcula a resposta dos equipamentos, atualiza as condições internas e classifica a situação do cultivo. O usuário escolhe como iniciar a simulação, fornece dados no modo de testes e decide quando avançar uma hora.

Não há sensores ou equipamentos físicos: os dados, os controles e o ambiente de Marte são **simulados**, com parâmetros didáticos.

### 🌿 Cultivos configurados

| Cultura | Temperatura ideal | Umidade ideal | Luminosidade ideal | Ciclo simulado |
|:--|--:|--:|--:|--:|
| 🥬 Alface | 20 °C | 70% | 60% | 3 dias |
| 🌱 Rúcula | 19 °C | 65% | 70% | 2 dias |

Esses valores são configurações do simulador, **não prescrições agronômicas para cultivo real em Marte**.

### ⚙️ Funcionalidades observadas na versão demonstrada

- Dois tipos de plantio, com ciclo de cultivo e alternância entre culturas.
- Avanço manual do tempo: **uma hora simulada por comando**, com referência ao Sol marciano.
- Modo de **condições externas geradas pelo programa** e modo de **condições externas fixas** para testes reproduzíveis.
- Monitoramento de **temperatura, umidade e luminosidade**, tanto externas quanto internas.
- Decisões automáticas de **ventilação, aquecedor, irrigação, desumidificador, iluminação e cobertura**; o console distingue ações como ligar, desligar e manter o estado.
- Classificação textual do **estado geral** do cultivo e gravação de dados para retomada/histórico.
- Validação de parâmetros digitados e opção para encerrar a execução.

### 🔄 Visão geral

```mermaid
flowchart TD
    A["🪐 Selecionar Sol e modo"] --> B["🌦️ Obter condições externas"]
    B --> C["🌱 Consultar ideais da cultura"]
    C --> D["⚙️ Decidir estados dos 6 equipamentos"]
    D --> E["🏡 Atualizar condições internas e estado geral"]
    E --> F["💾 Salvar progresso / registro"]
    F --> G{"Avançar outra hora?"}
    G -- Sim --> B
    G -- Não --> H["✅ Encerrar"]
```

## 🖥️ 2. Como executar

**Arquivo principal da versão final:** `src/GLOBALPOINT.asm` — **ainda precisa ser adicionado ao repositório**. O `src/globalpoint.asm` atualmente publicado **não é executável**.

**Ambiente apresentado no vídeo:** MARS **4.5**, com Java instalado e simulação pelo painel **Run I/O**. Para reproduzir a execução, manter **Delayed Branching desabilitado** e pseudoinstruções habilitadas.

1. Baixe o repositório e abra o **MARS 4.5**.
2. Em **File → Open**, selecione `src/GLOBALPOINT.asm` (depois de adicionar o código final).
3. Execute **Run → Assemble (F3)** e depois **Run → Go (F5)**.
4. No **Run I/O**, informe um **Sol inicial inteiro entre 1 e 65536**.
5. Escolha uma opção do menu e siga as mensagens exibidas.

| Comando | Função |
|:--:|:--|
| **1** | Iniciar ou retomar a simulação, com condições externas geradas pelo programa |
| **2** | Testar a estufa com temperatura, umidade e luminosidade externas fixas |
| **0** | Encerrar |

No **modo de teste**, são aceitas leituras inteiras de **temperatura externa de −153 a 20 °C**, **umidade de 0 a 100%** e **luminosidade de 0 a 100%**. Entradas fora desses limites são rejeitadas e solicitadas novamente. No início e ao avançar o ciclo, o sistema apresenta a cultura, os valores ideais, as condições externas, as decisões dos equipamentos, as condições internas e o estado geral.

Depois de cada registro, use **1** para avançar uma hora ou **0** para encerrar. O projeto representa um dia por **24 horas simuladas**, sem espera física de uma hora.

**Persistência:** a implementação final descrita pelo grupo utiliza os arquivos binários `globalpoint_estado_v5.dat` e `globalpoint_registros_v5.dat`. Para repetir um teste desde o início, faça backup desses arquivos e remova as cópias de trabalho antes de executar; guarde os resultados do teste separadamente. Os arquivos são dados binários, não relatórios legíveis em editor de texto.

## 🧩 3. Organização do código e requisitos MIPS

| Elemento | Responsabilidade na simulação |
|:--|:--|
| Dados e tabelas ` .data ` | Textos, culturas, limites ideais, parâmetros do clima, estados e buffers |
| Inicialização | Preparar o Sol, recuperar progresso ou iniciar um novo cultivo |
| Laço principal | Avançar o relógio da estufa e processar cada nova hora |
| Entrada e validação | Ler comandos e rejeitar valores fora dos intervalos previstos |
| Controle ambiental | Comparar dados com valores ideais e decidir os equipamentos |
| Atualização e classificação | Representar ambiente interno e informar situação geral |
| Persistência | Salvar e recuperar estado e registros simulados |

**Relação com os requisitos do enunciado:**

| Requisito obrigatório | Evidência / onde conferir |
|:--|:--|
| Execução no MARS, entrada e saída | Console **Run I/O**; solicitações do Sol, menu e condições de teste |
| Decisões e repetições reais | Comparações de valores, seleção de ações dos equipamentos e avanço horário |
| Vetor, matriz ou string | Tabelas de culturas, parâmetros climáticos e mensagens na seção de dados |
| Pelo menos três procedimentos | **Pendente de auditoria do arquivo final:** identificar rótulos e chamadas `jal`/`jr $ra` |
| Parâmetros, retornos e preservação de registradores | **Pendente de auditoria:** conferir convenções MIPS no código entregue |
| Pilha justificada | **Pendente de auditoria:** identificar instruções sobre `$sp` e registradores preservados |
| Entradas inválidas e encerramento | Validação de Sol, temperatura, umidade e luminosidade; opção **0** |
| Estado atualizado e ações relacionadas | Evolução temporal, decisões dos equipamentos e atualização ambiental |
| **100 instruções MIPS úteis** | **Contagem pendente**: só pode ser calculada sobre o `GLOBALPOINT.asm` final; não incluir comentários, diretivas ou rótulos isolados |

> **Contagem de instruções úteis:** **A CONFERIR NO CÓDIGO FINAL.** O arquivo antigo de planejamento publicado no GitHub não permite comprovar a complexidade mínima. Não foi atribuída uma contagem fictícia.

## 🧪 4. Testes

Os exemplos abaixo foram extraídos da **gravação de 07/12/2026**. Para repetição controlada, utilize MARS 4.5, os mesmos valores de entrada e uma cópia limpa dos arquivos de persistência. As observações em vídeo não substituem uma auditoria completa do arquivo-fonte final.

| Caso | Entradas / ações | Resultado esperado | Resultado observado |
|:--|:--|:--|:--|
| **✅ 1. Funcionamento normal** | Sol **100**; iniciar a simulação e avançar uma hora | Exibir cultura, valores ideais, ambiente externo, ação dos equipamentos, ambiente interno, estado geral e salvar progresso | **Observado no vídeo:** cultura Alface, ciclo **1 de 3**, Sol **100**, exibição de valores ideais e decisões dos seis equipamentos; mensagem **“Estado salvo.”** |
| **🛑 2. Entrada inválida** | Informar Sol **0** e, no modo de teste, temperatura **40 °C**, umidade **678%** e luminosidade **678%**; depois corrigir | Rejeitar cada entrada fora da faixa, sem aceitar o valor inválido, e solicitar nova tentativa | **Observado no vídeo:** **“VALOR INVALIDO! TENTE NOVAMENTE.”** e reapresentação do campo. Também foi demonstrada a rejeição do Sol **0**. |
| **🧭 3. Situação limite** | Iniciar teste limpo com Sol **65536** (máximo permitido), temperatura externa **−153 °C**, umidade **0%** e luminosidade **100%** | Aceitar valores exatamente nos limites definidos e processar uma hora sem erro de validação | **Não verificado na gravação**; executar no MARS com o arquivo final e registrar a saída observada antes da entrega. |

**Exemplo observado no teste normal:** em uma hora da simulação, as condições externas exibidas foram **−100 °C, 59% de umidade e 0% de luminosidade**; o programa mostrou decisões dos equipamentos, condições internas de **13 °C, 70% e 60%** e estado geral **CRITICO**. Esses valores são uma observação daquela execução, não uma previsão para toda inicialização.

## 🎬 5. Vídeo de demonstração

**Gravação apresentada pelo grupo:** [Assistir no Google Drive](https://drive.google.com/file/d/1__0LKEmw43oHN5IlJqk2HG1JWBYjIncR/view?usp=sharing).

> **Ajuste de entrega:** a gravação original tem **2min04,9s**. O documento **Orientações finais** exige **até 2 minutos**. Substituir este link pelo da versão encurtada antes da submissão. O vídeo original já apresenta uma execução funcional e testes de entradas inválidas.

## 👩‍🚀 6. Participação dos integrantes

| Integrante | Contribuições |
|:--|:--|
| **Alana Generoso Fidélis da Cruz** | Concepção da ideia e pesquisas iniciais; parte escrita, documentação, organização do GitHub e preparação da entrega final; apresentação |
| **Fernanda Ribeiro** | Concepção da ideia e pesquisas iniciais; gravação do vídeo demonstrativo; apresentação |
| **Julia Cristina Perroni De Martini Pereira** | Concepção da ideia e pesquisas iniciais; desenvolvimento do código; apresentação |
| **Vinicius Consantino Almeida** | Desenvolvimento do código em Assembly MIPS; apresentação |
| **Enzo Ascaneo Gomes** | Desenvolvimento do código em Assembly MIPS; apresentação |

## 🤖 7. Uso de IA e outras fontes

Foi utilizado o **ChatGPT** como ferramenta de apoio, principalmente para:
- Pesquisa e discussão de **parâmetros ambientais** usados na simulação marciana, posteriormente adotados como aproximações didáticas.
- Sugestões sobre desenvolvimento em **Assembly MIPS**, configuração e execução no **MARS**.
- Apoio na investigação de mensagens de erro e em correções durante os testes.
- Revisão de clareza e organização da documentação para a entrega acadêmica.

**Exemplo de uso e verificação:** ao ajustar a validação de entradas, o grupo conferiu no MARS se valores fora dos intervalos eram rejeitados e se o programa voltava a solicitar a leitura. O vídeo registra, por exemplo, a entrada **40** para temperatura externa (faixa permitida: −153 a 20) e **678** para umidade (faixa: 0 a 100), ambas rejeitadas com nova solicitação.

As sugestões de IA foram usadas como **apoio**, não como substituto de testes e compreensão do algoritmo. Os parâmetros são de **modelagem educacional**. Outras referências relevantes são o enunciado do **CRIATHON MIPS**, as **Orientações finais** da professora Denise Stringhini e os materiais da disciplina.

## ⚠️ 8. Limitações conhecidas

- Simulação didática: não controla sensores, motores, válvulas ou equipamentos reais.
- As faixas climáticas de Marte, os parâmetros das culturas e os efeitos dos equipamentos são **simplificações**, não um modelo físico ou agronômico validado.
- O tempo é discreto (24 horas por Sol simulado), sem sincronização com o tempo marciano real.
- A classificação textual não representa, isoladamente, a saúde biológica das plantas.
- O histórico e a retomada dependem dos arquivos binários gerados pelo simulador e do suporte às **syscalls** de arquivo do MARS.
- **Pendência de entrega:** conferir o código-fonte final, a contagem de instruções, os procedimentos, a pilha, o teste de situação limite e a duração do vídeo.

---

<sub>🌌 GLOBALPOINT · Projeto educacional CRIATHON MIPS · ICT/UNIFESP · 2026.2</sub>
