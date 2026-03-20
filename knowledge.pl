% Knowledge Base
% destination(Name, Budget, Interest, MinDays, Rating)
destination(maasai_mara, high, wildlife, 3, 5).
destination(diani_beach, medium, beach, 2, 5).
destination(nairobi, low, culture, 1, 3).
destination(nairobi, low, wildlife, 1, 3).  % Added wildlife for Nairobi
destination(mt_kenya, high, adventure, 4, 4).
destination(lake_nakuru, medium, wildlife, 2, 4).
destination(lamu, medium, culture, 3, 4).
destination(watamu, medium, beach, 2, 4).      % Added Watamu
destination(hells_gate, low, adventure, 1, 3). % Added Hell's Gate

budget_match(low, low).
budget_match(medium, low).
budget_match(medium, medium).
budget_match(high, _).

recommend(Destination, UserBudget, Interest, Days) :-
    destination(Destination, DestBudget, Interest, MinDays, _),
    budget_match(UserBudget, DestBudget),
    Days >= MinDays.

% Interest weightings
interest_score(wildlife, 3).
interest_score(beach, 2).
interest_score(adventure, 2).
interest_score(culture, 1).
interest_score(_, 1). % Default for undefined interests

score(Destination, UserInterest, TotalScore) :-
    destination(Destination, _, Interest, _, Rating),
    Interest = UserInterest,
    interest_score(Interest, IScore),
    TotalScore is IScore + Rating.

% Get all matching destinations ranked by score
ranked_recommendations(Budget, Interest, Days, Results) :-
    findall((TotalScore, Destination),
        (recommend(Destination, Budget, Interest, Days), 
         score(Destination, Interest, TotalScore)),
        UnsortedList),
    sort(1, @>=, UnsortedList, Results).
