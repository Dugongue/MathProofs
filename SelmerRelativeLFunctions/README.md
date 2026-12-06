# Relative complex L-functions and Selmer lifting

The results below use symbolic arguments for every rational elliptic curve. They do not prove the primitive Birch–Swinnerton-Dyer rank equality. They give an exact special-point comparison between complex $L$-functions on punctured stable-map evaluation curves and the arithmetic ranks and Brauer lifting tests.

- [Relative $L$-functions of punctured Selmer evaluations](RelativeLFunctions.md)
- [Cassels–Tate and all higher lifts at finitely many chosen primes](LocalPairing.md)
- [Algebraic Brauer groups of products of Selmer evaluation curves](BrauerProducts.md)
- [Local $p$-adic Kummer data and framed logarithms](LocalKummer.md)

## A finite relative order formula

Choose a good odd torsion prime $p$ with full linear image or full split Cartan normalizer. Such primes exist for every $E/\mathbb Q$. For a class $s\in S_n=\operatorname{Sel}_{p^n}(E/\mathbb Q)$ take its genus-one evaluation curve $C_s$ and the finite division fibre $T_s$ above the origin. Removing the fibre gives $U_s$. Its compactly supported first cohomology has an exact factorization
$$
L(H_c^1(U_s),w)=L(E,w)\frac{\zeta_{T_s}(w)}{\zeta(w)}.
$$
Here $\zeta_{T_s}$ is the product of the Dedekind zeta functions of its field factors. The geometric reason is the localization sequence: the additional cohomology is the permutation representation of the removed points modulo constants. The Artin term records the Galois orbits of the division points.

Let $e=1$ for full linear image and $e=2$ for the split Cartan normalizer. Let $D_n$ be the order at $w=1$ of the relative complex $L$-function for the disjoint union over **Mordell–Weil Kummer classes** at level $n$, and put $\nabla D_n=D_n-D_{n-1}$. For $r=\operatorname{rank}E(\mathbb Q)$ one has
$$
\frac{\nabla^e D_{e+2}}{\nabla^e D_{e+1}}=p^r .
$$
There is no need to know the primitive order to use this identity. The full Selmer version gives the corresponding eventual exact ratio for the Selmer corank. The analogous Brauer-liftable unions record the sizes of the successive primary lifting subgroups.

## What is captured by the arithmetic tests

At a fixed sufficiently high $p$-power level, choose one good torsion-splitting prime for each symplectic plane of the finite nondivisible quotient of $\Sha[p^\infty]$. The local values at these primes reproduce the full pairing by Weil pairings, and their orders decide every higher lifting depth. This is optimal for such tests: at one split prime there are two independent $p$-torsion coordinates. The primes depend on the marked quotient and on the level.

The product Brauer calculation gives another exact pairing description. Modding out by the image of symmetric endomorphisms accounts for the algebraic line bundles on the product of evaluation curves. The calculation works with the actual stable-map fibres, while their weight-one cohomology depends on the Jacobian.

## What the comparison leaves open

The relative formulas recover $r$ because the weight-zero division-fibre contribution has known combinatorics and the number of Mordell–Weil Kummer classes changes by $p^r$ from one level to the next. The primitive complex order enters the relative formulas as a common unknown. The finite-difference ratio works for every value of that unknown and so cannot by itself force the first $r$ primitive Mellin moments to vanish. The sought comparison must constrain the weight-one term, beyond the exact interaction with the Artin terms and Brauer tests proved here.

## Along a lift

For a nonzero class lifting from level $p^n$ to level $p^{n+j}$, its order as a cohomology class grows by the factor $p^j$. The difference between the level exponent and the class-order exponent is unchanged. The covering map on division fibres therefore preserves the connected components in the cases of full linear image and full split Cartan normalizer. The relative $L$-functions of the two punctured curves have the same central order, and their ratio is a holomorphic unit at the center. This explains why exact success of the higher lifting tests alone does not add a zero. It also gives a comparison of the actual complex germs attached to different levels, with the common primitive germ factored out.
