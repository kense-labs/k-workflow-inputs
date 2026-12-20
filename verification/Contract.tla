---- MODULE Contract ----
\* sync: 84f6162068386ddc3593143c8d8bc88786d720a2
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@84f6162
\* anchor accepted: verification/model.k:5@84f6162
\* anchor post: verification/model.k:5@84f6162
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {1,2,3,4,6,7,8,9,10,14,17,19,23}
Observed == {1,2,3,4,6,7,8,9,10,14,17,19,23}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@84f6162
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
