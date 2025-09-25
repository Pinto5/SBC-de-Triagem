sintomas(asma, 
    [
        ausencia_respiratoria-'Apresenta ausencia de sons respiratorios?',
        acessorios_ao_respirar-'Usa musculos acessorios (pescoco/escapulas) para respirar?',
        retracoes_intercostais-'Retraccoes intercostais visiveis?',
        taquipneia_severa-'Frequencia respiratoria >= 30 irpm?',
        sibilancia_severa-'Sibilos ausentes ou muito diminuidos?',
        expiracao_prolongada-'Expiracao prolongada?',
        medicacao_asma-'Usou medicacao de alivio sem melhora?',
        frases_completas-'Consegue falar frases completas antes de inspirar?'
    ]
).

sintomas(ouvido,
    [
        ouvido_dor_severa-'Dor de ouvido intensa?',
        ouvido_perda_auditiva-'Perda auditiva subita ou marcada?',
        secrecao_sanguinolenta_fetida-'Saida de secrecao sanguinolenta ou fetida do ouvido?',
        febre-'Esta com febre?',
        infeccoes_recorrentes-'Historico de infeccoes de ouvido recorrentes?',
        pressao_tapamento-'Sensacao de pressao / ouvido tapado?',
        vertigem_intensa-'Vertigem intensa?',
        ouvido_dor_leve-'Dor de ouvido leve?',
        secrecao_ouvido-'Secrecao no ouvido?'
    ]
).

sintomas(obstetricia,
    [
        dor_abdominal_intensa-'Dor abdominal intensa?',
        convulsoes-'Convulsoes?',
        hemorragia_vaginal-'Hemorragia vaginal?',
        diminuicao_mov_fetal-'Diminuicao dos movimentos fetais?',
        queda_sem_traumatismo-'Queda sem traumatismo?',
        queixas_urinarias-'Queixas urinarias?'
    ]
).

sintomas(ferimentos,
    [
        choque_hipovolemico-'Sinais de choque hipovolemico?',
        hemorragia_incontrolavel-'Hemorragia incontrolavel?',
        queimadura_inalatoria-'Queimadura inalatoria?',
        hemorragia_contida-'Hemorragia contida?',
        ferida_zona_critica-'Ferida em zona critica (face, pescoco, etc.)?',
        queimadura_2ou3grau-'Queimadura de 2 ou 3 grau extensa?',
        queimadura_quimica_or_eletrica-'Queimadura quimica ou eletrica?',
        objeto_empalado-'Objetos empalados?',
        ferimento_superficial-'Ferimento apenas superficial?'
    ]
).

informacoes(vermelho, 'Atendido de imediato').
informacoes(laranja, 'Atendido em 10 minutos').
informacoes(amarelo, 'Atendido em 60 minutos').
informacoes(verde, 'Atendido em 120 minutos').
informacoes(azul, 'Atendido em 240 minutos').