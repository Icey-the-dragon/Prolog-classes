% :- op(400, yf, [con, toda, seguridad]).
% :- op(550, fy, [el, producto, cartesiano, del, conjunto]).
% :- op(200, yfx, [por]).
% :- op(300, xfx, [es]).

% concat([], L, L):-!.
% concat([Car|Cdr],L,[Car|R]) :- concat(Cdr, L, R).

% linea(_,[],[]).
% linea(X, [Car|Cdr],[[X,Car]|R]) :- linea(X,Cdr,R).

% el producto cartesiano del conjunto L1 por L2 por L3 es R con toda seguridad :- L2 por L3 es R1, L1 por R1 es R.

% [] por _ es [].
% [Car|Cdr] por L1 es Res :- linea(Car,L1,R1), Cdr por L1 es R2, concat(R1,R2,Res). 

:- op(400, fy, [el,conjunto]).
:- op(350,yf,[de,siempre]).
:- op(300, xfy, [es,la,union,del,conjunto]).
:- op(200,yfx,[con]).

concat([], L, L):-!.
concat([Car|Cdr],L,[Car|R]) :- concat(Cdr, L, R).

el conjunto X es la union del conjunto [] con [] con X de siempre.
el conjunto R es la union del conjunto L1 con L2 con L3 de siempre :- concat(L1,L2,R1),  concat(R1,L3,R).