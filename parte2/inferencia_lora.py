from transformers import AutoModelForCausalLM, AutoTokenizer
from peft import PeftModel

base_model_id = r"meta-llama/Llama-3.2-3B"
lora_weights_path = r"C:\Users\vitor\OneDrive\Desktop\School\UMinho\3 ANO\TIA\triagem_tia\modelo_treinado"


print("Carregando modelo base...")
base_model = AutoModelForCausalLM.from_pretrained(
    base_model_id,
    device_map={"": "cpu"},
    trust_remote_code=True,
    offload_folder=r"D:\projeto_triagem\offload"
)

print("Carregando tokenizer...")
tokenizer = AutoTokenizer.from_pretrained(base_model_id)

print("Carregando pesos LoRA...")
model = PeftModel.from_pretrained(base_model, lora_weights_path, offload_folder=r"D:\projeto_triagem\offload",device_map={"": "cpu"})

print("Modelo carregado.")

while True:
    sintomas = input("\nSintomas: ")
    if sintomas.lower() == "sair":
        break

    prompt = f"Sintomas: {sintomas}\nOutput:"
    inputs = tokenizer(prompt, return_tensors="pt").to("cpu")

    outputs = model.generate(
        **inputs,
        max_new_tokens=10,
        do_sample=False,
        temperature=0.0,
        pad_token_id=tokenizer.eos_token_id
    )

    decoded = tokenizer.decode(outputs[0], skip_special_tokens=True)

    # Extrair só a resposta depois de "Output:"
    if "Output:" in decoded:
        resposta_final = decoded.split("Output:")[-1].strip()
    else:
        resposta_final = decoded.strip()

    print("\nResposta do modelo:")
    print(resposta_final)