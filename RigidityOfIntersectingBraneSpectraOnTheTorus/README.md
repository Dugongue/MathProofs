# Rigidity of intersecting brane spectra on the torus

This package studies factorizable D6-branes on $T^6/\Omega R$ (untilted or tilted tori) and on $T^6/(\mathbb Z_2\times\mathbb Z_2)$ with bulk branes. The question is whether a prescribed chiral spectrum is realisable with RR tadpole and K-theory cancellation, anti-branes allowed. Undecidability is not proved here. Instead we find the obstruction to the expected proof and prove the structural facts behind it.

The perturbative spectrum of $\prod U(N_a)$ prescribes every pairing of every stack with every other stack and with every orientifold image: it is a complete Gram matrix. The equations are single pairings equal to constants, with no sums and no free pairs. That is the opposite of the input format of Manin's Conjecture 7.2, so that theorem cannot drive a reduction here. Complete Gram data are rigid. Every solution is a bounded hub (at most 99 integers) plus per-stack private parts lying in one common totally isotropic subspace, and the private parts interact only through one aggregate linear condition coming from the tadpole and K-theory. On $T^6/\Omega R$ the problem splits into three independent single-torus systems, coupled only by four trilinear tadpole sums. If every stack lies in a triangle of pairs with $I_{ab}I_{ab'}\ne0$, the solutions are finite with explicit bounds; infinite families need vanishing multiplicities. In the low-energy model with observed hypercharge, factorizability costs nothing: the problem is equivalent to the arbitrary-class problem on the 8-dimensional bulk lattice.

## Results

| Statement | Status |
|---|---|
| UV chiral data (with the tadpole) are exactly the complete $\Omega$-Gram matrix of $\{x_a,Rx_a\}\cup\{O\}$ | PROVED |
| Rigidity lemma (Schur complement) and star normal form: hub $\le99$ integers, private blocks $\le20$, degree $\le6$, one aggregate linear condition | PROVED |
| Decoupling: finite disjunction of three independent single-torus single-term systems plus trilinear tadpole and parity ($T^6/(\mathbb Z_2^2)$: plus one 4-term equation per stack) | PROVED |
| Pair bound: $I_{ab}I_{ab'}\ne0$ bounds $p_aq_b$ and $q_ap_b$ on every torus, in eigencoordinates valid for tilted and untilted tori | PROVED |
| Triangle finiteness: stacks in triangles of nonzero pairs have windings $\le\max(\lvert I_{ab}\rvert+\lvert I_{ab'}\rvert)$; $I_{aa'}\ne0$ bounds a stack | PROVED |
| At most 4 massive $U(1)$s; the coarse $\prod SU(N)$ spectrum is still a complete pattern | PROVED |
| Hypercharge model: factorizable $\equiv$ arbitrary bulk classes (classes of $\ge16$ $U(1)$ stacks) | PROVED |
| UV realisability with factorizable branes: $\Sigma^0_1$-complete, or decidable | OPEN |
| Hypercharge model $\Sigma^0_1$-complete | OPEN |
| Manin 7.2 for $\det$ on $\mathbb Z^2$ as the engine for UV data | KILLED |

Status: written proof, not independently audited.

## Open questions

1. Is the single-torus single-term system ($\det(v_a,v_b)=c$, $\det(v_a,rv_b)=c$ on prescribed pairs, primitive vectors in $\mathbb Z^2$) decidable? A Farey-graph argument looks likely. If it is, the UV problem reduces to four trilinear tadpole equations over the resulting solution sets.
2. Does the bounded hub of Theorem 3.2 admit universal-polynomial encodings, or does its special shape (products of determinants, isotropic slices of the Segre cone) force decidability?
3. In the hypercharge model, can the charge-difference labels be designed so that enough Manin systems for the dot product on $\mathbb Z^4$ appear? By the transfer theorem this decides the factorizable case too.

## Credits

Chiral spectrum, tadpole and K-theory rules from Blumenhagen–Görlich–Körs–Lüst (hep-th/0007024), Blumenhagen–Körs–Lüst (hep-th/0012156), Aldazabal–Franco–Ibáñez–Rabadán–Uranga (hep-th/0011073), Ibáñez–Marchesano–Rabadán (hep-th/0105155), Cvetič–Shiu–Uranga (hep-th/0107143, hep-th/0107166), Uranga (hep-th/0011048), Blumenhagen–Cvetič–Langacker–Shiu (hep-th/0502005), Gmeiner–Blumenhagen–Honecker–Lüst–Weigand (hep-th/0510170). Douglas–Taylor (hep-th/0606109) for the supersymmetric finiteness. Manin's Conjecture 7.2 (arXiv:2007.10632), proved in arXiv:2612.00484. Jones' universal Diophantine equation (J. Symbolic Logic 1982).
