# Selmer division fibres and the complex rank problem

This report develops symbolic comparisons between the Manin/Lens geometry and the arithmetic and analytic sides of Birch–Swinnerton-Dyer for rational elliptic curves.

- [A Frobenius law for finite Selmer witnesses](Frobenius.md)
- [Stable-map fibres and finite Brauer tests](Geometry.md)
- [Supersingular cyclotomic rank and primary Tate–Shafarevich groups](Arithmetic.md)
- [Exact complex Mellin orders in degeneracy families](Analytic.md)

## Arithmetic and geometric statements

For each elliptic curve over $\mathbb Q$ one can choose infinitely many primes $p$ so that at every level $p^n$ the joint Frobenius law of finite division torsors recovers the entire $p^n$-Selmer group and distinguishes its Mordell–Weil subgroup. At specified torsion Frobenius classes the ratio of witness densities recovers the invariant factors of $\Sha[p^n]$. There is a sharp finite separation theorem as well: given any subgroup $B$ of the finite Selmer group $S$, exactly $\lceil\dim_{\mathbb F_p}(S/B)[p]/2\rceil$ good primes splitting the torsion field suffice to force the common local kernel to equal $B$. This can be seen on the finite division fibres of the stable-map construction.

The infinite compositum of Selmer division fields over the compositum of ordinary Mordell–Weil division fields gives a different complete description. Its relative Galois group is the group of homomorphisms from $\Sha[p^\infty]$ to $E[p^\infty]$. It is finite precisely when $\Sha[p^\infty]$ is finite, with degree then equal to $|\Sha[p^\infty]|^2$. The corresponding finite-level degrees are unconditional at the indicated primes.

A separate construction realizes the **genus-one covering curves** of Selmer classes as stable-map fibres. Here local points on the whole covering curve, rather than local points on a finite fibre above the origin, express the Selmer condition. Testing the underlying genus-one torsor against suitable finite groups of Brauer classes detects higher lifts of its Selmer class. The Frobenius and Brauer descriptions therefore probe distinct stages of the same descent problem.

## Where complex BSD still enters

The analytic argument determines precisely how two prime degeneracies change central Mellin jets at fixed level, including the restriction to a fixed Fricke sign. The endpoint span does not change under these degeneracies. A comparison for the primitive elliptic newform must preserve the differential and its local normalization. Three separate prime dilations also separate common artificial oldform zeros away from rational parameters.

The arithmetic results concern finite cohomology, primary Tate–Shafarevich groups, and the cyclotomic setting. The exact order of the primitive **complex** $L$-function still requires another comparison. No numerical cases or new formal builds are used here. The statements are presented with written proofs and the closest verified prior sources. Priority for the new formulations has not been established.

## An exact supersingular consequence

For good supersingular $p$ with $a_p=0$, the signed cyclotomic theorem gives a concrete sufficient condition at arbitrary rank. Take $r$ independent rational points and require unit degree-$r$ coefficients in both integral signed $p$-adic $L$-functions, under the signed Euler-system divisibilities in the arithmetic note. The rank is then $r$ throughout the tower and the full primary Tate–Shafarevich groups are finite at every layer. If $p$ also misses the Tamagawa numbers, their duals are exactly the quotient of the cyclotomic Iwasawa algebra by the two signed cyclotomic products at that layer. The odd and even local trace filtrations give nontrivial groups starting at layer two. This does not follow merely from the stability of the rank. The criterion is a theorem under the stated inputs and includes no assertion that the pair of unit witnesses exists in arbitrary rank.
