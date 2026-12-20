---- MODULE Contract ----
\* sync: 42afc9d56ee69a9584b5fd4966c59989cd3052f9
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@42afc9d
\* anchor accepted: verification/model.k:5@42afc9d
\* anchor post: verification/model.k:5@42afc9d
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {1,6,7,11}
Observed == {1,6,7,11}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@42afc9d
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
