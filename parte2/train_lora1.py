import json
import torch
from peft import LoraConfig, get_peft_model
from transformers import (
    AutoModelForCausalLM,
    AutoTokenizer,
    TrainingArguments,
    Trainer
)
from datasets import Dataset
from transformers import BitsAndBytesConfig

# Configurações gerais
model_id = "meta-llama/Llama-3.2-3B"
bnb_config = BitsAndBytesConfig(
    load_in_4bit=True,
    bnb_4bit_use_double_quant=True,
    bnb_4bit_quant_type="nf4",
    bnb_4bit_compute_dtype=torch.float16
)

# 1) Carregar modelo base com quantização 4-bit
model = AutoModelForCausalLM.from_pretrained(
    model_id,
    device_map="auto",
    quantization_config=bnb_config
)

# 2) Carregar tokenizer e ajustar pad token
tokenizer = AutoTokenizer.from_pretrained(model_id)
if tokenizer.pad_token_id is None:
    tokenizer.pad_token_id = tokenizer.eos_token_id

# 3) Aplicar LoRA
lora_config = LoraConfig(
    r=8,
    lora_alpha=16,
    target_modules=["q_proj", "v_proj"],
    lora_dropout=0.1,
    bias="none",
    task_type="CAUSAL_LM"
)
model = get_peft_model(model, lora_config)

# 3.1) Mover tudo para o dispositivo de treino (GPU/CPU)
device = "cuda" if torch.cuda.is_available() else "cpu"
model = model.to(device)
model.train()

# 4) Carregar dataset JSONL, ignorando linhas vazias
raw = []
with open("data/triagem_manchester.jsonl", "r", encoding="utf-8") as f:
    for line in f:
        line = line.strip()
        if not line:
            continue
        raw.append(json.loads(line))

# 5) manter instruction e output
dataset = Dataset.from_list(raw)

# 6) mascarar o prompt
def preprocess(ex):
    text   = ex["instruction"] + "\nRESPONDA: " + ex["output"]
    tok    = tokenizer(text, truncation=True, max_length=512, padding="max_length")
    labels = tok["input_ids"].copy()

    # mascarar tudo antes da resposta
    prefix   = ex["instruction"] + "\nRESPONDA:"
    pre_ids  = tokenizer(prefix, add_special_tokens=False)["input_ids"]
    labels[:len(pre_ids)] = [-100] * len(pre_ids)

    tok["labels"] = labels
    return tok

tokenized_dataset = dataset.map(preprocess, batched=False)


# 7) Argumentos de treino
training_args = TrainingArguments(
    output_dir="modelo_treinado",
    per_device_train_batch_size=1,
    num_train_epochs=3,
    save_strategy="no",
    logging_steps=10,
    fp16=True,
    report_to="none"
)

# 8) Trainer
trainer = Trainer(
    model=model,
    args=training_args,
    train_dataset=tokenized_dataset,
    tokenizer=tokenizer
)

# 9) Treino e salvar LoRA
trainer.train()
model.save_pretrained("modelo_treinado")      # gera adapter_config.json + pesos
tokenizer.save_pretrained("modelo_treinado")