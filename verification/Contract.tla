---- MODULE Contract ----
\* sync: 4b22b7b47b5a3a85a4ea6700ff19f12d2f7dd233
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@4b22b7b
\* anchor accepted: verification/model.k:5@4b22b7b
\* anchor post: verification/model.k:5@4b22b7b
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {1,3,5,7,9,11}
Observed == {1,3,5,7,9,11}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@4b22b7b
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
