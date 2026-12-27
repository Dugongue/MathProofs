# Diameter bounds for products, local rings and permutation groups

These are ordinary mathematical proofs. No formal verification or priority claim is made. All generating sets are arbitrary unless a support hypothesis is stated, and words may use inverses.

* [Direct powers](Products.md). For a fixed finite perfect group $K$ with nilpotent normal subgroup and nonabelian simple quotient, the worst diameter of $K^m$ is $\Theta_K(m)$. The proof uses a tree of commuting actions to interpolate many coordinates in one walk. It also gives a linear bound for subdirect products drawn from a fixed list of nonabelian simple groups.
* [Local rings](Rings.md). For a finite commutative local ring of length $L$ with residue field $k$, the diameter of $\mathrm{SL}_n(R)$ for $n\ge3$ is at most an absolute constant times $nL^{\log_\varphi 2}$ times the diameter of $\mathrm{PSL}_n(k)$ in the projected generators. Here $\varphi$ is the golden ratio. At square zero the sharper linear dependence on $L$ is optimal in order.
* [Permutation groups](Permutations.md). A nonidentity generator moving at most $\delta n$ points in a doubly transitive group, for fixed $\delta<1/3$ and sufficiently large $n$, forces containment of $A_n$ and diameter $O_\delta(n^4\log^2 n)$. A fourfold transitivity version reaches every fixed $\delta<1/2$ with a larger exponent.

## Relation to the proposed simple group estimate

Xuda Ye, *A Quasipolynomial Diameter Bound for Finite Simple Groups*, draft of 26 December 2026, Theorem 1, proposes a uniform bound $X^{O(\log X)}$ for $X=\lceil\log |G|\rceil$ under a polynomial alternating-group diameter hypothesis. See also the [Bucić, He and Kučerák preprint](https://hexagonmath.org/pdf/2612.04299v2) for that hypothesis. We do not verify either manuscript here.

**Conditional consequence.** Grant the proposed simple group bound including its hypothesis. Then the same quasipolynomial bound holds with $G=\mathrm{SL}_n(R)$ for all finite commutative local rings and $n\ge3$. Indeed the projective residue group is a nonabelian simple quotient. Also $|G|\ge |R|^{n-1}$ by the subgroup with arbitrary entries above the diagonal in the first row, so $nL^{\log_\varphi 2}$ is polynomial in $\log |G|$. The local ring theorem absorbs this factor. The three linked proofs are independent of the proposed estimate.
