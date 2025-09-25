::- ensure_loaded('base_conhecimento.pl').
:- ensure_loaded('sistema_inferencia.pl').
:- ensure_loaded('base_dados.pl').

:- dynamic(fato/1).
:- dynamic(triagem/2).
:- dynamic(explicacao/2).

prioridade(vermelho, 1).
prioridade(laranja, 2).
prioridade(amarelo, 3).
prioridade(verde, 4).
prioridade(azul, 5).

limpar_base:-
    retractall(fato(_)),
    retractall(triagem(_,_)),
    retractall(explicacao(_,_)),
    retractall(regra_aplicada(_)),
    retractall(explicacao_sym(_)).

perguntar(Sintoma, Texto):-
    ( 
        fato(Sintoma) -> true; format('~w (s/n): ', [Texto]),
        read(Resp),(
            Resp == s -> assertz(fato(Sintoma));
            Resp == n -> true; writeln('Resposta invalida. Use s ou n.'),
            perguntar(Sintoma, Texto)
        )
    ).

questionar_modulo(M):-
    sintomas(M, Lista),
    forall(member(S-T, Lista), perguntar(S,T)),
    forward_chain.


decidir_cor(Cor) :-
    findall(P, triagem(_, P), Cores0),
    list_to_set(Cores0, Unicas),
    (
        Unicas == [] ->  Cor = azul;
        aggregate(
            min(N,C), (member(C, Unicas),
            prioridade(C, N)),
            min(_, Cor)
        )
    ).

mostrar_explicacoes :-
    Excluir = [masculino,feminino],
    findall(S,
            (   fato(S),
                \+ memberchk(S, Excluir),
                \+ sub_atom(S, 0, 4, _, 'nao_')
            ),
            L0),
    list_to_set(L0, L),
    (   L == [] -> true
    ;   writeln('--- Explicacao ---'),
        writeln('O paciente apresenta:'),
        forall(member(S,L), writeln(S))
    ).

start:-
    limpar_base,
    writeln('=== TRIAGEM MANCHESTER ==='),

    write('Sexo do paciente (m/f): '), read(Sx),
    ( 
        Sx==m -> assertz(fato(masculino));
        Sx==f -> assertz(fato(feminino));
        true
    ),

    write('O paciente esta consciente? (s/n): '), read(RC),
    (RC==n -> assertz(fato(falha_consciencia)) ; true ),

    write('O paciente tem dificuldade para respirar? (s/n): '), read(RR),
    (RR==s -> assertz(fato(dificuldade_respirar)) ; true ),

    forward_chain,
    decidir_cor(C1),
    ( 
        C1 == vermelho -> nl, format('>>> Pulseira: ~w~n', [C1]),
        informacoes(C1,Msg1), writeln(Msg1),
        mostrar_explicacoes, !,
        fail;
        true
    ),

    write('Ja ligou para o SNS 24? (s/n): '), read(Rsns),
    ( 
        Rsns == n -> writeln('Ligue para o SNS 24 antes de entrar no hospital.'),
        nl,
        writeln('Triagem encerrada.'), mostrar_explicacoes,!,
        fail;
        Rsns == s -> true
    ),

    perguntar(febre, 'O paciente tem febre (>=38C)?'),
    (fato(feminino) -> perguntar(gravidez, 'A paciente declara gravidez?'); true),

    (fato(gravidez) -> questionar_modulo(obstetricia); true),

    perguntar(asma, 'Historico de asma?'),
    (fato(asma) -> questionar_modulo(asma); true),

    perguntar(ouvido, 'Queixa relacionada ao ouvido?'),
    (fato(ouvido) -> questionar_modulo(ouvido); true),

    perguntar(ferimento, 'Ha ferimento?'),
    (fato(ferimento) -> questionar_modulo(ferimentos); true ),

    forward_chain,
    decidir_cor(Cor),
    nl, format('>>> Pulseira: ~w~n', [Cor]),
    informacoes(Cor,Msg), writeln(Msg),
    mostrar_explicacoes.