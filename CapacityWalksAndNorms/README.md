# Shannon capacity, greedy walks and tensor norms

These are proposed proofs addressing published questions. The links below separate answers to the original statements, results that depend on an input convention, and additional consequences. The arguments have had internal review and finite checks. They have no independent publication review or formal verification. No priority claim is made.

## Answers to specific questions

| Source | Result | Proof |
|---|---|---|
| [Alon and Lubetzky, Question 5](https://arxiv.org/pdf/cs/0608021#page=8) | Negative for every fixed $k\ge3$. Even identical independence numbers for the first $k$ powers can hide a capacity ratio of $n^{1/2-o(1)}$. The particular $k=2$ case remains open here. | [Divisibility construction](codes/Proof.md), including an elementary counterexample for $k=5$ |
| [Orenshtein and Shinkar, Remark 2.3, Conjecture 4.2 and §4.3 question 1](https://arxiv.org/pdf/1101.5711v4#page=17) | The greedy walk on a clique has linear expected overhead for odd order and order $n\log n$ overhead for even order. The odd-order prediction holds and the unrestricted prediction fails. These formulations describe a single problem. | [Parity and circuit proofs](discrete/Proof.md), including the limiting distribution for odd order |
| [Same paper, §4.3 question 12(b)](https://arxiv.org/pdf/1101.5711v4#page=19) | No zero-one law for ever returning. The line graph of the three-regular tree gives probability $1/4$. Part (a) is established here in even degree only. | [Returns](discrete/Return.md) |
| [Friedland, §6 items 1 and 2](https://arxiv.org/pdf/2509.21639v3#page=47) | Counterexamples to norm equality, including the alternative readings of item 2. The sharp ratio for the exterior spectral comparison and its dual is $2^{\min(d,n-d)-1}$ for $d<n$. | [Product tests, §§1–2](quant/Proof.md) |
| [Friedland, §6 item 5](https://arxiv.org/pdf/2509.21639v3#page=47) | Improved upper bounds for ordinary, symmetric and exterior nuclear ranks via the tangent space of a supporting functional's orbit. | [Rank bounds, §5](quant/Proof.md) |

## Complexity results and additional consequences

* [Rank-one approximation](matrix/Proof.md) gives NP-hardness with an inverse-polynomial gap for every fixed rational $1<p<\infty$ except two, even on symmetric targets. Together with prior results this gives a finite rational exponent dichotomy for unrestricted rank-one fits. The [A-Open8 problem](https://arxiv.org/pdf/2407.18006#page=85) concerns general rank. The proof does not establish completeness for existential real feasibility. It includes a separate norm hardness argument using a cubic perturbation.
* [Friedland items 3 and 4](quant/Proof.md) require input conventions. Both half-filling hardness reductions use sparse occupation lists, measuring size in the orbital count and data length. The proof gives no hardness result in the exponentially larger dense input length at half filling. Bosonic norm approximation takes polynomial time for a fixed number of orbitals. When that count varies, known hardness matters already for two particles. Section 6 separately uses the earlier informal separability reduction for stronger claims about exact membership and symmetric cubic nuclear norms.
* [Greedy walks on tori](discrete/Proof.md) addresses the example requested in §4.3 question 2. It gives matching orders in all fixed dimensions and the sharp two-dimensional leading constant. This open-ended request is listed separately from the clique conjecture.
* The graph capacity result uses short-code bounds, one long code and an exact prefix construction. It does not decide the computability of Shannon capacity or the two conjectures on prefixes growing linearly or polynomially with graph order.

## Reproducing the finite diagnostics

Run the following with Python 3.11 or later, with assertions enabled, from this directory.

~~~text
python -B codes/Check.py
python -B discrete/Check.py
python -B matrix/Check.py
python -B quant/Check.py
~~~

[Recorded outputs](Results.txt) and [SHA-256 digests](SHA256.txt) are included. The tests cover finite identities and instances. They do not certify asymptotic claims, reductions or external inputs.
