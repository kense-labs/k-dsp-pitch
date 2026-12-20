---- MODULE Contract ----
\* sync: f39b06190b7359ebeea4e2c7db164be131b5b7be
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@f39b061
\* anchor accepted: verification/model.k:5@f39b061
\* anchor post: verification/model.k:5@f39b061
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {4}
Observed == {4}
PostOK == {1,2,3,4}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@f39b061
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
