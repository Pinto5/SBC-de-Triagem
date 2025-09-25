:- op(800, fx, if).
:- op(700, xfx, then).
:- op(300, xfy, or).
:- op(200, xfy, and).

% Sintomas genericos:
if (falha_consciencia or dificuldade_respirar) then vermelho.

% Vermelho:
if ausencia_respiratoria or acessorios_ao_respirar or retracoes_intercostais then vermelho. % Asma
if choque_hipovolemico or hemorragia_incontrolavel or queimadura_inalatoria then vermelho. % Ferimentos
if dor_abdominal_intensa or convulsoes then vermelho. % Obstetricia

% Laranja:
if taquipneia_severa or sibilancia_severa or expiracao_prolongada or frases_completas then laranja. % Asma
if hemorragia_vaginal or diminuicao_mov_fetal then laranja. % Obstetricia
if hemorragia_contida and ferida_zona_critica then laranja. % Ferimentos
if queimadura_2ou3grau or queimadura_quimica_or_eletrica then laranja.% Ferimentos
if ferida_zona_critica and objeto_empalado then laranja. % Ferimentos
if ouvido_dor_severa or ouvido_perda_auditiva or secrecao_sanguinolenta_fetida then laranja. % Ouvido
if (infeccoes_recorrentes or pressao_tapamento or vertigem_intensa) and febre then laranja. % Ouvido
if infeccoes_recorrentes and pressao_tapamento then laranja. % Ouvido

% Amarelo
if medicacao_asma then amarelo. % Asma
if queda_sem_traumatismo or queixas_urinarias then amarelo. % Obstetricia
if infeccoes_recorrentes or pressao_tapamento or vertigem_intensa then amarelo. % Ouvido
if hemorragia_contida then amarelo. % Ferimento

% Verde
if asma then verde. % Asma
if gravidez then verde. % Obstetricia
if ouvido_dor_leve or secrecao_ouvido then verde. % Ouvido
if ferimento and febre then verde. % Ferimentos
if ferimento_superficial then verde. % Ferimentos