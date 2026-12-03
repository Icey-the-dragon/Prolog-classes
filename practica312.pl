:- dynamic hanoi2/3.
:- dynamic hanoi2/5.

:- op(600, yfx,a).

concat([], L, L):-!.
concat([Car|Cdr],L,[Car|R]) :- concat(Cdr, L, R).

hanoi2(1,A,B,_,[A a B]).
hanoi2(N,A,B,C,Movs) :- N>1, N1 is N-1,
                        hanoi2(N1,A,C,B,Movs1),
                        asserta((hanoi2(N1,A,C,B,Movs1):-!)),
                        hanoi2(N1,C,B,A,Movs2),
                        concat(Movs1,[A a B|Movs2],Movs).
                        

