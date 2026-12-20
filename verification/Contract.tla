---- MODULE Contract ----
\* sync: d5c58644f9efa8a661176da02d7f820ed0b6dee9
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@d5c5864
\* anchor accepted: verification/model.k:5@d5c5864
\* anchor post: verification/model.k:5@d5c5864
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {4}
Observed == {4}
PostOK == {1,2,3,4}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@d5c5864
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
