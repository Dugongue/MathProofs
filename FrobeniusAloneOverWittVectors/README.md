# Frobenius alone over Witt vectors

Status: **written proof, not independently audited.**

A companion package (DiophantineProblemsOverWittVectors) showed that Hilbert's tenth problem over the big Witt vectors $W(\mathbb Z)$ is $\Sigma^1_1$-complete once Verschiebung $V_2$ is in the language. With Frobenius $F_2$ alone it left the question open: from $F_2$ one can only define the pair $\{2,V_2(1)\}$. This package settles that case.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | $\mathrm{H10}(W_{p^\infty}(\mathbb Z);+,\cdot,F)$ is $\Sigma^1_1$-complete, for every prime $p$ | PROVED (new) |
| 2 | $\mathrm{H10}(W(\mathbb Z);+,\cdot,F_p)$ is the same set of systems as in row 1, hence $\Sigma^1_1$-complete; in particular this holds for $F_2$ alone | PROVED (new) |
| 3 | Any set of $F_m,V_m$ containing a prime Frobenius, e.g. all Adams operations, gives $\Sigma^1_1$-complete | PROVED |
| 4 | $F$ is an endomorphism, so no positive-existential formula separates $V(1)$ from $p$, or $N^*$ from $pN^*$ | PROVED (obstruction) |
| 5 | Over $\mathbb Z_p$ with $F$ only, every Diophantine set containing $N^*$ contains $0$ (compactness), so the method degenerates there | PROVED (obstruction) |
| 6 | $W_{p^\infty}(\mathbb Z_p)$ with $F$ only: lower bound | OPEN |
| 7 | $W(\mathbb Z)$ with a single composite $F_m$ | OPEN |

## How the proof goes

* $FN=pN$ defines exactly the multiples $tN^*$ of $N^*=(p,p^2,p^3,\dots)$ in ghost coordinates. The integer $t$ cannot be pinned down (row 4).
* $t\ne0$ can be certified: $N\cdot U=(2V-1)(3V-1)$ forces every ghost coordinate of $N$ to be nonzero. For $N=N^*$, solutions $U,V$ exist that satisfy Dwork's congruences.
* With such an $N$, ratios $X/N$ turn $(W,+,\cdot,F)$ into rational sequences with the shift. Integer sequences transfer in and every solution transfers out as a rational one.
* An Archimedean countdown system, using sums of four squares and an explicit phase structure, has the following property: every real solution yields an infinite path through a Kleene tree, and every path yields an integer solution. The countdown idea over real sequences is due to Pogudin, Scanlon and Wibmer.
* Restriction to the indices $p^k$, together with the section $w\mapsto(w_{v_p(n)})_n$, identifies $W(\mathbb Z)$ with $F_p$ and $W_{p^\infty}(\mathbb Z)$ with $F$ at the level of $\mathrm{H10}$.

## What is known and what is new

* Known: ghost coordinates and Dwork's lemma, Frobenius = Adams operations on $W$ (Hazewinkel); the four-squares countdown forcing integrality in real sequences (Pogudin–Scanlon–Wibmer 2020, Lemma 4.4); Kleene's $\Sigma^1_1$-complete tree problem; DPRM.
* New, as far as we found: rows 1–5. We did not find Diophantine problems over Witt vectors with Frobenius studied in the literature.

## Open questions

* Is $\mathrm{H10}(W_{p^\infty}(\mathbb Z_p);F)$ decidable or $\Pi^0_1$-complete?
* A single composite $F_m$ on $W(\mathbb Z)$.
* $W(\mathbb F_p[t])$ and other positive-characteristic coefficients.

## Credits

B. Dwork; M. Hazewinkel; L. Hesselholt; G. Pogudin, T. Scanlon, M. Wibmer; S. C. Kleene; M. Davis, H. Putnam, J. Robinson, Y. Matiyasevich.

Files: [Proof.md](Proof.md).
