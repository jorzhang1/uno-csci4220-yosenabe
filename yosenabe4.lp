%% Your code here

%% Checks the possible movements of a number using the same row or column since it is a straight line
same(X,Y,XX,YY) :- cell(X,Y), cell(XX,YY), X = XX, Y != YY.
same(X,Y,XX,YY) :- cell(X,Y), cell(XX,YY), Y = YY, X != XX.

movement(X,Y,XX,YY) :- number(X,Y,N), area(XX,YY,A), same(X,Y,XX,YY).

%% Creates all the valid movements a number can make
valid_movement(X,Y,XX,YY) :- movement(X,Y,XX,YY), not blocked(X,Y,XX,YY).

%% Chooses exactly one possible movement for each number
1 { target(X,Y,XX,YY) : valid_movement(X,Y,XX,YY)} 1 :- number(X,Y,N).

satisfied(A) :- target(X,Y,XX,YY), area(XX,YY,A).
:- area(XX,YY,A), not satisfied(A).

%% Determines what cells are between each movement
between(X,Y,XX,YY,BX,BY) :- cell(X,Y), cell(XX,YY), cell(BX,BY), BX > X, BX < XX, BY = Y.
between(X,Y,XX,YY,BX,BY) :- cell(X,Y), cell(XX,YY), cell(BX,BY), BX < X, BX > XX, BY = Y.
between(X,Y,XX,YY,BX,BY) :- cell(X,Y), cell(XX,YY), cell(BX,BY), BY > Y, BY < YY, BX = X.
between(X,Y,XX,YY,BX,BY) :- cell(X,Y), cell(XX,YY), cell(BX,BY), BY < Y, BY > YY, BX = X.

path_cell(X,Y,BX,BY) :- target(X,Y,XX,YY), between(X,Y,XX,YY,BX,BY).
path_cell(X,Y,X,Y) :- target(X,Y,XX,YY).
path_cell(X,Y,XX,YY) :- target(X,Y,XX,YY).

crossover(BX,BY) :- path_cell(X,Y,BX,BY), path_cell(XX,YY,BX,BY), X != XX.
crossover(BX,BY) :- path_cell(X,Y,BX,BY), path_cell(XX,YY,BX,BY), Y != YY.

:- crossover(BX,BY).

adds(A,N,X,Y) :- target(X,Y,XX,YY), number(X,Y,N), area(XX,YY,A).
area_sum(A,S) :- goal(A,G), S = #sum { N,X,Y: adds(A,N,X,Y) }.
:- area_sum(A,S), goal(A,G), S != G.

#show target/4.
