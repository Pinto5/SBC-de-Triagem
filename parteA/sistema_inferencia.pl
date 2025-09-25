:- dynamic(fato/1).
:- dynamic(triagem/2).
:- dynamic(explicacao/2).
:- dynamic(regra_aplicada/1).
:- dynamic(explicacao_sym/1).

forward_chain :-
    (dispara_if(_,_) -> forward_chain ; true).

dispara_if(Cond, Cor) :-
    clause(
      (if Cond then Cor), 
      true
    ),
    \+ regra_aplicada(Cond),
    satisfaz(Cond),
    assertz(regra_aplicada(Cond)),
    assertz(triagem(Cond, Cor)),
    sintomas_da_condicao(Cond, Lista),
    forall(
      member(S, Lista),
        (   
          (
            explicacao_sym(S) -> true ; assertz(explicacao_sym(S))),
            term_to_atom(S, Txt),
            atomic_list_concat(['Paciente apresenta sintoma "',Txt,'"'], Msg),
            assertz(explicacao(Cor, Msg)
          )
        )
    ).

sintomas_da_condicao(or(A,B), R) :- !,
    sintomas_da_condicao(A,L1),
    sintomas_da_condicao(B,L2),
    append(L1,L2,R).
sintomas_da_condicao(and(A,B), R) :- !,
    sintomas_da_condicao(A,L1),
    sintomas_da_condicao(B,L2),
    append(L1,L2,R).

satisfaz(or(A,B))  :- !, (satisfaz(A) ; satisfaz(B)).
satisfaz(and(A,B)) :- !,  satisfaz(A), satisfaz(B).

sintomas_da_condicao(or(L),  R) :- !,
    maplist(sintomas_da_condicao, L, LL),
    append(LL, R).
sintomas_da_condicao(and(L), R) :- !,
    maplist(sintomas_da_condicao, L, LL),
    append(LL, R).

satisfaz(or(L))  :- member(P, L), satisfaz(P), !.
satisfaz(and(L)) :- maplist(satisfaz, L).


sintomas_da_condicao(S, [S]).
satisfaz(S) :- fato(S).