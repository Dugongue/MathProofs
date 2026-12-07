# Diophantine problems over rings of Witt vectors

**Status: written proof, not independently audited.**

Through the ghost map, the ring of big Witt vectors $W(\mathbb Z)$ is the subring of $\mathbb Z^{\mathbb N}$ cut out by Dwork's congruences. Frobenius $F_m$ and Verschiebung $V_m$ move between ghost coordinates. This is a product of copies of $\mathbb Z$ coupled by index shifts, the same shape as the grid of coupled lines that makes Hilbert's tenth problem over $\mathcal O(\mathbb C^2)$ with exponentials $\Sigma^1_1$-complete. This package shows that the shape gives the same complexity here.

## Results

| # | Statement | Status |
|---|---|---|
| Prop 1 | H10 of $W(\mathbb Z)$ in the ring language is exactly H10($\mathbb Z$) ($\Sigma_1$-complete) | PROVED |
| Thm 2 | H10 of $W(\mathbb Z)$ with $F_2,V_2$, or with $V_2$ alone, is $\Sigma^1_1$-complete; more operators change nothing | PROVED |
| Thm 3 | H10 of $p$-typical $W_{p^\infty}(\mathbb Z)$ with $F,V$ (or $V$ alone) is $\Sigma^1_1$-complete, every prime $p$ | PROVED |
| Thm 4 | Over $\mathbb Z_p$ coefficients ($W(\mathbb Z_p)$, $W_{p^\infty}(\mathbb Z_p)$, any finite set of $F_m,V_m$): H10 is $\Pi^0_1$, by compactness | PROVED (upper bound only) |
| Cor 5 | Theorems 2, 3: not hyperarithmetical; complements $\Pi^1_1$-complete | PROVED |
| — | $W(\mathbb Z)$ with $F_2$ only (no $V$) | OPEN: $F_2$ alone defines $\{2,V_2(1)\}$, and separating the two needs an inequality |
| — | Lower bound over $\mathbb Z_p$ (decidable or $\Pi^0_1$-complete?) | OPEN |

**The mechanism in one line.** Along the chain $1,2,4,8,\dots$ Dwork's congruence says $y_{2^k}\equiv y_{2^{k-1}}\pmod{2^k}$, so $\delta_k=(y_{2^k}-y_{2^{k-1}})/2^k$ is an integer for free, and any integer sequence occurs as $(\delta_k)$. $F_2$ shifts $k\mapsto k+1$, a scaling element $N$ with ghost $2^{v_2(n)+1}$ is pinned by $F_2N=2N$ and $(V_2(1)-2)(N-2)=0$, and a homogenised DPRM polynomial in $N$, $F_2Y-Y$ and $F_2^2Y-F_2Y$ forces $(\delta_k)$ to be a path through a computable tree. Over $\mathbb Z_p$ the same $\delta_k$ are only $p$-adic integers and the coordinate space is compact, which caps the problem at $\Pi^0_1$.

## Known versus new

* KNOWN: Dwork's lemma (ghost image); the identities $F_mV_m=m$ and $V(F(x)y)=xV(y)$ (Witt vector theory, e.g. Hesselholt's notes, Hazewinkel); decidability of the existential theory of $\mathbb Z_p$ (Ax–Kochen, Ershov); Kleene's $\Sigma^1_1$-completeness of ill-founded trees; DPRM. Model theory of Witt vectors over fields (Bélair, Macintyre and others) and the tilting decidability results (Kartas, arXiv 2001.04424) concern $p$-typical Witt vectors of fields and valuation rings, not Diophantine problems with $F,V$ over $W(\mathbb Z)$.
* NOT FOUND IN THE LITERATURE (web and arXiv searches, December 2026): any result on Hilbert's tenth problem or on existential theories of $W(\mathbb Z)$ or $W_{p^\infty}(\mathbb Z)$ with Frobenius and Verschiebung. Theorems 2–4 are, as far as we found, new.

## Open questions

1. $W(\mathbb Z)$ with the $\lambda$-ring or Adams-operation language only ($F_m$, no $V$): $\Sigma^1_1$-complete?
2. $W(\mathbb Z_p)$ with $F,V$: decidable? A lower bound would need to encode unbounded computation in nearest-neighbour polynomial constraints on sequences of $p$-adic integers.
3. Characteristic $p$: $W(\mathbb F_p[t])$ with $F,V$.

## Credits

B. Dwork (congruences); L. Hesselholt, M. Hazewinkel, J. Borger (Witt vectors and $\Lambda$-rings); J. Ax, S. Kochen, Yu. Ershov ($p$-adic decidability); S. C. Kleene; M. Davis, H. Putnam, J. Robinson, Y. Matiyasevich.

Files: [Proof.md](Proof.md).
