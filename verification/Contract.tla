---- MODULE Contract ----
\* sync: 717118ea12f83b57822310024c7b16bd1a7bcfba
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@717118e
\* anchor accepted: verification/model.k:5@717118e
\* anchor post: verification/model.k:5@717118e
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {5,6,8,9,11,12,17,18,20,21,23,24,29,30,32,33}
Observed == {5,6,8,9,11,12,17,18,20,21,23,24,29,30,32,33}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@717118e
Evaluate == /\ sample = 0
            /\ \E i \in 1..Cases :
                /\ sample' = i
                /\ accepted' = (i \in Observed)
                /\ post' = (i \in PostOK)
\* anchor Done: model-only — terminal observation
Done == /\ sample > 0
        /\ UNCHANGED vars
Next == Evaluate \/ Done
ContractHolds == (sample = 0) \/ ((accepted = (sample \in Expected)) /\ post)
====
