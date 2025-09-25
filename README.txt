# Sistema de Triagem de Pacientes – Protocolo de Manchester

## Contexto
Este projeto foi desenvolvido no âmbito da unidade curricular **Técnicas de Inteligência Artificial (TIA)** do curso de Engenharia e Gestão de Sistemas de Informação (UMinho).  
Foi realizado em grupo, sendo distribuídas responsabilidades entre os membros.  

O objetivo central é a implementação de um **sistema inteligente de triagem hospitalar**, inspirado no **Protocolo de Manchester**, que atribui níveis de urgência (vermelho, laranja, amarelo, verde e azul) com base nos sintomas do paciente.

---

## Estrutura do Projeto

O projeto está dividido em **três grandes componentes**:

### 1. Parte A – Sistema Especialista em Prolog
- Implementação de fluxos de triagem em **Prolog**, representando sintomas e regras de decisão.
- Foram modelados quatro módulos clínicos:
  - **Obstetrícia (Grávida)** – fluxo desenvolvido por Sérgio Mota.  
  - **Asma** – fluxo desenvolvido por Álvaro Conceição.  
  - **Ouvido** – fluxo desenvolvido por Vítor Pinto.  
  - **Ferimentos** – fluxo desenvolvido por Robim Ferreira.  
- Baseado em regras de produção (`if ... then ...`) e inferência por **encadeamento direto (forward chaining)**.

**Ficheiros principais:**
- `base_dados.pl` → Base de sintomas de cada módulo.  
- `base_conhecimento.pl` → Conjunto de regras clínicas para atribuição de pulseiras.  
- `sistema_inferencia.pl` → Mecanismo de encadeamento direto.  
- `interface.pl` → Interface de interação com o utilizador (perguntas/respostas).  

**Como executar:**
```bash
swipl
?- [interface].
?- start.
```

---

### 2. Parte B – Machine Learning com Altair AI Studio
- Criação de um dataset **sintético em CSV** para treinar modelos de decisão.  
- Extração automática de regras via **árvore de decisão**.  
- Accuracy obtida: **94.45%**, validando a consistência das regras da Parte A.  
- Geração de uma nova `base_conhecimento.pl` a partir das regras aprendidas.

---

### 3. Parte 2 – Integração com Modelos de Linguagem (LLaMA + LoRA)
- Exploração da utilização de **Large Language Models (LLMs)** para simular a triagem em linguagem natural.  
- Implementação de **prompt engineering** e **fine-tuning com LoRA**.  

**Ficheiros principais:**
- `triagem_manchester.jsonl` → Dataset para treino (pares *instrução → resposta*).  
- `train_lora1.py` → Script de treino LoRA sobre o modelo LLaMA 3.  
- `inferencia_lora.py` → Script de inferência, carregando modelo base + pesos LoRA treinados.  

**Como executar o treino (GPU recomendada):**
```bash
python train_lora1.py
```

**Como executar a inferência:**
```bash
python inferencia_lora.py
```

---

## Tecnologias Utilizadas
- **Prolog** (SWI-Prolog) – modelação simbólica de conhecimento.  
- **Altair AI Studio** – Machine Learning e árvores de decisão.  
- **Python (Transformers + PEFT)** – fine-tuning de LLMs com LoRA.  
- **Modelo**: LLaMA 3.2-3B.  

---

## Resultados
- Sistema especialista em Prolog capaz de classificar pacientes em tempo real.  
- Validação com ML (árvore de decisão com 94.45% de accuracy).  
- Protótipo inicial de integração com LLMs, permitindo classificação em linguagem natural.  

---

## Execução do Projeto
1. **Prolog (Parte A/B):**
   - Abrir SWI-Prolog, carregar `interface.pl`, correr `start/0`.  
   - Responder às perguntas do sistema até obter a pulseira final.  

2. **Python (Parte 2 – LoRA):**
   - Treinar: `python train_lora1.py`.  
   - Inferir: `python inferencia_lora.py`.  

---

## Nota Final
Este projeto foi desenvolvido como **trabalho de grupo de universidade** (Álvaro Conceição, Robim Ferreira, Sérgio Mota e Vítor Pinto).  
A minha principal contribuição foi a **criação da lógica para as dores de ouvido (fluxo ouvido em Prolog)** e o desenvolvimento da **maior parte da Parte 2 (integração com LLaMA/LoRA e fine-tuning)**, assegurando a ligação entre os diferentes paradigmas (simbólico e estatístico).
