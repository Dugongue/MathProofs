# Graph limits, greedy walks and tensor cones

These are proposed proofs. The four notes below treat different published questions. References to question numbers follow the linked editions. No claim of priority, formal verification or external review is made.

## Graphs and walks

| Question | Answer in these notes |
|---|---|
| [De Boer, Buys and Zuiddam, Problem 7.3](https://arxiv.org/pdf/2404.16763#page=41) | Finite graphs are not dense in the asymptotic spectrum distance. Countable graphs of Shannon capacity three can have arbitrarily large distance from all finite graphs. |
| [Same paper, Problem 7.4 and Remark 4.6](https://arxiv.org/pdf/2404.16763#page=41) | Every noncomplete nonempty finite graph has distinct finite approximants. The complete class and empty graph are isolated. The pointwise maximum of the spectrum is spectral also in the infinite setting. |
| [Orenshtein and Shinkar, §4.3 question 9](https://arxiv.org/pdf/1101.5711v4#page=18) | The uniform greedy edge walk on the infinite ladder is recurrent. A 14-step return calculation gives a probability strictly above one half. |
| [Same paper, questions 5–7](https://arxiv.org/pdf/1101.5711v4#page=18) | Worst-case hitting and cover times have sharp cubic order in vertex count. With non-lazy position distributions and tail total variation, the proposed mixing comparison fails even in bounded degree. |

[Graph spectrum proofs](codes/Proof.md) use complements throughout, so an edge in their notation is a nonedge of the original graph. They give a characterization of the closure of finite graphs. They leave the completeness and left-continuity problems open. [Walk proofs](walk/Proof.md) include a parity criterion on strips with even-degree cross sections. The mixing question asks for a definition as well as a comparison. The negative result is tied to the stated definition.

## Approximation and tensor cones

[Exact matrix thresholds](matrix/Proof.md) gives completeness for existential real feasibility for strict entrywise low-rank approximation for every fixed rational $p>4$, already at target rank one below the number of columns. This addresses a range of [A-Open8](https://arxiv.org/pdf/2407.18006#page=85). It also gives exact hardness of two families of operator norm comparisons. The result makes no uniform complexity assertion with the exponent supplied as input.

[Even tensor cones](matrix/Cones.md) addresses the normalization in [Ke and Honorio, Appendix C](https://www.jmlr.org/papers/volume23/22-0232/22-0232.pdf#page=22). For every fixed even order at least four, nonnegativity is complete for the complement of existential real feasibility. Sum-of-powers membership is NP-complete under exact normalization. Membership becomes complete for existential real feasibility on the larger domain where the pure diagonal is one and every entry is allowed an exponentially small deviation from one. The fourth-order normalized decomposition challenge already lists a submitted solution and is not counted as a priority claim. [Source reductions](matrix/Sources.md) contains two arguments from earlier notes needed for the hardness proofs.

## Quantum information

[Quantum proofs](quant/Proof.md) connect [Na's proposed sharp bound](https://arxiv.org/pdf/1309.4177) to gravitational lensing. The proposed general sharpness fails. Exact maxima are given for balanced codimensions and when one codimension is one. Other unbalanced cases remain outside the result.

The same file gives two extremal theorems. Maximum separable-state length on two $n$-level systems is asymptotic to $n^4$. Schur channels attain [Girard et al.'s refined bound](https://arxiv.org/abs/2003.14405) with mixed-unitary rank $r^2-2r+2$ at Choi rank $r\ge6$. These statements do not determine all finite maxima or settle the critical-length conjecture.

## Reproduction

Run from this directory with Python 3.11 or later and assertions enabled.

~~~text
python -B codes/Check.py
python -B walk/Check.py
python -B matrix/Check.py
python -B quant/Check.py
~~~

[Recorded outputs](Results.txt) and [SHA-256 digests](SHA256.txt) accompany the files. The ladder enumeration supplies one finite step in a proof. The other checks exercise algebraic and combinatorial identities. They do not verify the full reductions, genericity arguments or external theorems.
