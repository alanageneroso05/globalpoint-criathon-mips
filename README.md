# 🚀 GLOBALPOINT — Estufa Inteligente em Marte
### 🌌 CRIATHON MIPS · Arquitetura e Organização de Computadores · ICT/UNIFESP · 2026.2

> **🌱 Missão:** manter uma estufa marciana em condições adequadas para o cultivo, analisando o ambiente e tomando decisões automáticas sobre seus equipamentos.
>
> **✅ Código-fonte definitivo incluído:** [`src/GLOBALPOINT.asm`](src/GLOBALPOINT.asm) — 826 linhas físicas e **620 instruções MIPS úteis**, contadas sem comentários, diretivas, declarações de dados ou rótulos isolados. **Versão acadêmica final de 07/12/2026**. O funcionamento em MARS mostrado no vídeo foi demonstrado pelo grupo; a auditoria textual deste repositório foi feita sobre o arquivo definitivo.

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

**Arquivo principal:** [`src/GLOBALPOINT.asm`](src/GLOBALPOINT.asm), código completo entregue pelo grupo. O esboço anterior `src/globalpoint.asm` foi removido.

**Ambiente apresentado no vídeo:** MARS **4.5**, com Java instalado e simulação pelo painel **Run I/O**. Para reproduzir a execução, manter **Delayed Branching desabilitado** e pseudoinstruções habilitadas.

1. Baixe o repositório e abra o **MARS 4.5**.
2. Em **File → Open**, selecione `src/GLOBALPOINT.asm`.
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

### 💾 Persistência e reinício dos testes

O código utiliza dois arquivos binários:
- `globalpoint_estado_v5.dat`: guarda a evolução da simulação (estado de 13 palavras, **52 bytes por gravação**).
- `globalpoint_registros_v5.dat`: acrescenta cada leitura horária ao histórico (**104 bytes por registro**).

**Atenção:** os nomes no código são **caminhos relativos**. O MARS cria/abre os arquivos no **diretório de trabalho do processo Java/MARS**, que pode não ser a pasta onde está o `.asm`. Não suponha que estarão necessariamente em `src/`.

**Para executar um teste reproduzível desde o começo:**

1. **Encerre a execução** no MARS e, preferencialmente, feche o simulador antes de manipular arquivos.
2. Localize `globalpoint_estado_v5.dat` e `globalpoint_registros_v5.dat` na pasta de trabalho do MARS (se não souber onde fica, procure esses nomes no computador e confira quais cópias foram modificadas na última execução).
3. **Faça backup dos dois arquivos** em outra pasta e **remova ou renomeie as cópias da pasta de trabalho** — por exemplo, para `.dat.bak`. Não apague o código `.asm`.
4. Reabra o código no MARS, use **Assemble (F3)** e **Go (F5)**; isso reinicializa as variáveis `.data` da execução.
5. **Confirme que aparece a pergunta `Sol inicial (1 a 65536):`.** Se ela não aparecer, provavelmente o programa carregou um estado persistido: verifique se existe outra cópia de `globalpoint_estado_v5.dat` no diretório de trabalho efetivo.
6. Digite a **mesma sequência de entradas** para reproduzir o teste. Para o caso limite: `65536`, opção `2`, `-153`, `0`, `100`, depois opção `0` para encerrar.
7. Salve o texto ou capturas do painel **Run I/O**; observe a classificação, os valores internos, as ações dos equipamentos e as mensagens sobre gravação.

Na primeira execução sem estado, a rotina `carregar_estado` tenta **criar/abrir** o arquivo de estado (syscall 13, flag 9); isso é esperado. Em uma nova execução, um estado anterior pode ser recuperado automaticamente, **sem solicitar um novo Sol**. A opção de menu `2` **não reinicia** a simulação, apenas escolhe condições externas fixas. **Os arquivos são binários**, não relatórios de texto, e não precisam ser incluídos no GitHub para executar o programa.

## 🧩 3. Organização do código e requisitos MIPS

| Elemento | Responsabilidade na simulação |
|:--|:--|
| Dados e tabelas ` .data ` | Textos, culturas, limites ideais, parâmetros do clima, estados e buffers |
| Inicialização (`main`, `carregar_estado`) | Ler o Sol inicial, recuperar progresso previamente salvo e apresentar menu |
| Laço principal (`ciclo`, `hora_loop`) | Avançar o relógio, guardar cada leitura, atualizar dias e alternar cultivos ao fim de cada ciclo |
| Entrada e validação (`ler_inteiro`) | Ler string via syscall 8, converter dígitos, rejeitar texto não numérico e conferir limites |
| Controle (`influencia_externa`, `controlar_equipamentos`, `decisao`, `corrigir_interno`, `ajustar`) | Modelar influência externa, determinar necessidades, registrar transições dos seis equipamentos e aproximar o interior dos ideais |
| Classificação (`classificar`, `avaliar_geral`) | Comparar **condições externas** aos ideais; `PERFEITO` se todas exatas, `CRITICO` se todas fora da tolerância; `ATENCAO` nos demais casos |
| Persistência (`salvar_estado`, `carregar_estado`, `registrar_leitura`, `escrever_arquivo`) | Salvar estado de 13 palavras (52 bytes) e histórico de 26 palavras (104 bytes) em arquivos binários |

**Relação com os requisitos do enunciado:**

| Requisito obrigatório | Evidência / onde conferir |
|:--|:--|
| Execução no MARS, entrada e saída | Console **Run I/O**; solicitações do Sol, menu e condições de teste |
| Decisões e repetições reais | Comparações de valores, seleção de ações dos equipamentos e avanço horário |
| Vetor, matriz ou string | Tabelas de culturas, parâmetros climáticos e mensagens na seção de dados |
| Pelo menos três procedimentos | **Confirmado:** `ler_inteiro` (linhas 768–826), `sortear_clima` (377–409), `controlar_equipamentos` (431–482), `avaliar_geral` (548–593), entre outros |
| Parâmetros, retornos e preservação de registradores | **Confirmado:** `gerar_aleatorio` recebe `$a0/$a1` e retorna `$v0` (361–376); `copiar_vetor` recebe `$a0–$a2` (347–356); `sortear_clima` preserva `$ra` e `$s0–$s2` (380–408) |
| Pilha justificada | **Confirmado:** `sortear_clima` reserva 16 bytes (380–408); `controlar_equipamentos` (432–481), `avaliar_geral` (549–592) e `ler_inteiro` (769–822) preservam `$ra` e registradores necessários em chamadas aninhadas |
| Entradas inválidas e encerramento | Validação de Sol, temperatura, umidade e luminosidade; opção **0** |
| Estado atualizado e ações relacionadas | Evolução temporal, decisões dos equipamentos e atualização ambiental |
| **100 instruções MIPS úteis** | **Confirmado: 620 instruções** em `src/GLOBALPOINT.asm`, de 826 linhas físicas, contabilizando uma instrução por linha (inclusive pseudoinstruções) e excluindo comentários, rótulos isolados e diretivas |

> **Auditoria estática do código entregue:** 620 instruções úteis MIPS em 826 linhas físicas. A seção `.data` inclui vetores `nomes`, `tempIdeal`, `umidIdeal`, `luzIdeal`, `diasCultivo`, `tolerancias`, `clima`, `externos`, `ideais`, `fixos`, `necessidades`, `acoes` e `registro`. O fluxo principal fica nas linhas 89–276. Os blocos de persistência ficam nas linhas 597–763 e a validação nas linhas 768–826. **A execução do código neste ambiente não foi testada com o MARS instalado**, portanto os resultados observados abaixo referem-se à gravação enviada pelo grupo.

## 🧪 4. Testes

Os testes 1 e 2 incluem observações documentadas na **gravação de 07/12/2026**. Para o teste 3, a equipe confirmou o funcionamento do programa, e os resultados numéricos apresentados são **previsões deduzidas do código MIPS**, não uma captura de execução dessa combinação exata. Para repetição controlada, utilize MARS 4.5, os mesmos valores de entrada e **arquivos de persistência removidos ou isolados**; o estado inicial deve ser o padrão do programa.

| Caso | Entradas / ações | Resultado esperado | Resultado observado |
|:--|:--|:--|:--|
| **✅ 1. Funcionamento normal** | Sol **100**; iniciar a simulação e avançar uma hora | Exibir cultura, valores ideais, ambiente externo, ação dos equipamentos, ambiente interno, estado geral e salvar progresso | **Observado no vídeo:** cultura Alface, ciclo **1 de 3**, Sol **100**, exibição de valores ideais e decisões dos seis equipamentos; mensagem **“Estado salvo.”** |
| **🛑 2. Entrada inválida** | Informar Sol **0** e, no modo de teste, temperatura **40 °C**, umidade **678%** e luminosidade **678%**; depois corrigir | Rejeitar cada entrada fora da faixa, sem aceitar o valor inválido, e solicitar nova tentativa | **Observado no vídeo:** **“VALOR INVALIDO! TENTE NOVAMENTE.”** e reapresentação do campo. Também foi demonstrada a rejeição do Sol **0**. |
| **🧭 3. Situação limite** | Iniciar **sem estado salvo**, Sol **65536** (máximo permitido), opção **2**, temperatura externa **−153 °C**, umidade **0%** e luminosidade **100%** | Aceitar os valores exatamente nos limites; para a **Alface** inicial (20 °C, 70%, 60%), o cálculo do código leva a condições internas **7 °C, 70%, 60%** após controle e estado geral **CRITICO**; exibir decisões dos seis equipamentos e registrar a hora | **Resultado informado pelo grupo:** programa funcionando corretamente e aceitando os extremos. **Valores específicos previstos pela análise do código:** 7 °C, 70%, 60% e `CRITICO`; não há captura dessa execução limite no vídeo para confirmar os números individualmente. |

**Exemplo observado no teste normal:** em uma hora da simulação, as condições externas exibidas foram **−100 °C, 59% de umidade e 0% de luminosidade**; o programa mostrou decisões dos equipamentos, condições internas de **13 °C, 70% e 60%** e estado geral **CRITICO**. Esses valores são uma observação daquela execução, não uma previsão para toda inicialização.

## 🎬 5. Vídeo de demonstração

**Vídeo final da demonstração (versão reduzida):** [▶️ Assistir no Google Drive](https://drive.google.com/file/d/1YWUXmg_JaoCrE4EJvy3UXstXlWCAQ1E1/view?usp=drive_link).

> **Duração:** versão final reduzida para **aproximadamente 1min59s**, respeitando o limite de **2 minutos**. O link do Google Drive foi verificado com permissão **qualquer pessoa com o link: leitor**.

## 👩‍🚀 6. Participação dos integrantes

| Integrante | Contribuições |
|:--|:--|
| **Alana Generoso Fidélis da Cruz** | Concepção da ideia e pesquisas iniciais; parte escrita, documentação, organização do GitHub e preparação da entrega final; apresentação |
| **Fernanda Ribeiro** | Concepção da ideia e pesquisas iniciais; gravação do vídeo demonstrativo; apresentação |
| **Julia Cristina Perroni De Martini Pereira** | Concepção da ideia e pesquisas iniciais; desenvolvimento do código; apresentação |
| **Vinicius Consantino Almeida** | Desenvolvimento do código em Assembly MIPS; apresentação |
| **Enzo Ascaneo Gomes** | Desenvolvimento do código em Assembly MIPS; apresentação |

## 🤖 7. Uso de IA e outras fontes

O grupo utilizou ferramentas de apoio ao **planejamento, implementação, depuração e documentação**. A lógica e os resultados da versão entregue são responsabilidade dos integrantes.

| Ferramenta ou material | Finalidade | Como foi conferido |
|:--|:--|:--|
| **ChatGPT (IA)** | Apoiar pesquisas iniciais sobre o ambiente marciano e parâmetros de cultivo; discutir alternativas de implementação em Assembly MIPS; oferecer dicas de execução e de correção de erros; auxiliar na organização desta documentação | As sugestões foram avaliadas pelo grupo em relação ao objetivo do projeto; o comportamento implementado foi conferido por leitura do código e por execuções no MARS, incluindo os testes de entradas inválidas demonstrados no vídeo |
| **MARS 4.5** | Montar e executar o programa MIPS; acompanhar mensagens e entradas no painel **Run I/O**; observar decisões dos equipamentos e valores calculados | Execução demonstrada no vídeo, com exibição das condições ambientais, decisões dos equipamentos, estado geral e mensagens de salvamento |
| **Enunciado e Orientações finais — CRIATHON MIPS (Profa. Denise Stringhini)** | Definir os requisitos técnicos, a organização do GitHub e os itens obrigatórios da entrega | Conferência dos itens no código `src/GLOBALPOINT.asm` e nas seções deste README |

**Exemplo concreto de uso e validação:** a IA foi usada como apoio na investigação de erros e nas orientações de validação. A rotina `ler_inteiro` (linhas 768–826) recebe a faixa permitida por meio de `$a1` (mínimo) e `$a2` (máximo), interpreta a entrada e, quando inválida, executa `ler_erro`, exibindo a mensagem e voltando a solicitar o valor. Na demonstração gravada, a temperatura **40 °C** foi rejeitada diante da faixa **−153 a 20 °C**, assim como a umidade **678%** diante da faixa **0 a 100%**. A repetição da solicitação no MARS constitui a evidência observável dessa verificação.

**Critério adotado:** os parâmetros de Marte e dos cultivos são **aproximações didáticas**, e não valores agronômicos ou meteorológicos validados para operação real. As sugestões da IA foram utilizadas como apoio; a versão final foi definida, revisada e apresentada pelo grupo. O vídeo comprova os comportamentos que mostra, mas não substitui testes de todos os caminhos possíveis do programa.

## ⚠️ 8. Limitações conhecidas

- Simulação didática: não controla sensores, motores, válvulas ou equipamentos reais.
- As faixas climáticas de Marte, os parâmetros das culturas e os efeitos dos equipamentos são **simplificações**, não um modelo físico ou agronômico validado.
- O tempo é discreto (24 horas por Sol simulado), sem sincronização com o tempo marciano real.
- A classificação textual não representa, isoladamente, a saúde biológica das plantas.
- O histórico e a retomada dependem dos arquivos binários gerados pelo simulador e do suporte às **syscalls** de arquivo do MARS.
- **Rastreabilidade dos testes:** o teste de situação limite apresenta resultados derivados do código, além da confirmação geral de funcionamento pela equipe; a combinação exata não foi capturada na gravação. A contagem de instruções, os procedimentos e o uso da pilha foram conferidos diretamente no arquivo definitivo.

---

<sub>🌌 GLOBALPOINT · Projeto educacional CRIATHON MIPS · ICT/UNIFESP · 2026.2</sub>
