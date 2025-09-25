% base_conhecimento

:- op(800, fx, if).
:- op(700, xfx, then).
:- op(300, xfy, or).
:- op(200, xfy, and).

% Generic red flags
if falha_consciencia or dificuldade_respirar then vermelho.

% --- VERMELHO
if hemorragia_incontrolavel then vermelho.
if choque_hipovolemico then vermelho.
if acessorios_ao_respirar then vermelho.
if retracoes_intercostais then vermelho.
if ausencia_respiratoria then vermelho.
if dor_abdominal_intensa then vermelho.
if convulsoes then vermelho.
if queimadura_inalatoria then vermelho.
if falha_consciencia then vermelho.

% --- LARANJA
if ferida_zona_critica then laranja.
if taquipneia_severa then laranja.
if nao_ausencia_respiratoria and nao_pressao_tapamento then laranja.
if hemorragia_vaginal then laranja.
if diminuicao_mov_fetal then laranja.
if queimadura_2ou3grau then laranja.
if queimadura_quimica_or_eletrica then laranja.
if vertigem_intensa and febre then laranja.
if ouvido_dor_severa then laranja.
if ouvido_perda_auditiva then laranja.
if secrecao_sanguinolenta_fetida then laranja.
if pressao_tapamento and infeccoes_recorrentes then laranja.
if infeccoes_recorrentes then laranja.

% --- AMARELO
if ferimento_superficial then amarelo.
if medicacao_asma then amarelo.
if vomitos_persistentes then amarelo.
if queda_sem_traumatismo then amarelo.
if queixas_urinarias then amarelo.
if infeccoes_recorrentes and nao_febre then amarelo.
if vertigem_intensa then amarelo.
if nao_febre then amarelo. 
% --- VERDE
if febre and ferimento then verde.
if asma then verde.
if gravidez then verde.
if secrecao_ouvido then verde.
if febre and nao_pressao_tapamento then verde.

% --- AZUL (fallback)
if ferimento and nao_febre then azul.