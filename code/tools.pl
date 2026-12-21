/*
General utilities
*/

:- module(tools, [replicate/3, random_subset/2, random_take/3, take/3, count_in/3, pick_some/2, members/2, members_or_none/2]).

%! replicate(+Item, +N:int, -Items:list) is det
replicate(_, 0, []).
replicate(Item, 1, [Item]).
replicate(Item, N, [Item | Rest]) :-
    N > 1,
    N1 is N - 1,
    replicate(Item, N1, Rest).

%! random_subset(+List, -Sub)
random_subset(List, Sub) :-
    random_permutation(List, List1),
    random_subseq(List1, Sub, _).

random_take(Count, List, Rest) :-
    random_permutation(List, List1),
    take(Count, List1, Rest).

take(_, [], []).

take(N, _, []) :-
	N =< 0.

take(N, [El|Rest], [El|Others]) :-
	N > 0, N1 is N - 1, 
	take(N1, Rest, Others).

% 
%! count_in(+List, +Item, -Count)
% the number of times an item is in a list
count_in([], _, 0).
count_in([Item | Rest], Item, Count) :-
	count_in(Rest, Item, C),
	Count is C + 1.
count_in([E | Rest], Item, Count) :-
	E \= Item,
	count_in(Rest, Item, Count).

% Pick a random subset of a list, at least one but no more than half. Deterministic.
pick_some([], []).
pick_some([E], [E]).

pick_some(List, SubList) :-
	sort(List, Set),
	random_permutation(Set, PermutedList), 
	length(Set, L), 
	Max is max(1, round(L / 2)),
	random_between(1, Max, N), 
	take(N, PermutedList, SubList).

%! members(-SubList, +List)
% Pick a non-empty, non-strict subset of a list
members(SubList, List) :-
	random_permutation(List, PermutedList), 
	length(List, L),
	random_between(1, L, N), 
	take(N, PermutedList, SubList).

%! members_or_none(-SubList, +List)
% Pick a possibly empty, non-strict subset of a list
members_or_none(SubList, List) :-
	length(List, L),
	random_between(0, L, N), 
	take(N, List, SubList1),
	random_permutation(SubList1, SubList).

