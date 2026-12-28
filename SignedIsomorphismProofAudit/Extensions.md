# Abstract permutation sections and solvable extensions

Reviewed texts include *Black-box group isomorphism beyond solvability*, section theorem, Lemmas 1–4, *Solvable group isomorphism in SPP*, layer argument §§3–7, and the subsequent quotient comparison argument.

## A false criterion and a valid replacement

**Counterexample.** The dihedral group of order eight and the quaternion group both have central derived subgroup of order two and abelianization $C_2^2$. Even the induced actions agree. The former has five involutions and the latter one. Their regular actions embed them in a common symmetric group. Thus the derived-factor inference examined in the review of [Vinodchandran, manuscript Theorem 4.8](https://cse.unl.edu/~vinod/papers/SIAMFinal.ps) cannot certify isomorphism. This diagnoses a proof step and gives no complexity separation. Likewise a quaternion generator of order four can have order two modulo the central subgroup. A series normal form uses the latter relative order.

**Established lifting criterion.** Let $R$ be the solvable radical of a finite group $X$, $J=X/R$, $Q_i=X/R^{(i)}$ and $A_i=R^{(i)}/R^{(i+1)}$. The superscripts denote the derived series beginning at $R$. These layers are characteristic. Fix a comparison on $J$ and all proposed layer maps jointly. At each step require an isomorphism on $Q_i$ compatible with the map on $A_i$ under conjugation.

Choose lifts of quotient generators. An exact presentation needs the kernel relations, conjugation relations and each quotient relator with its actual value in the kernel. They suffice because the presented kernel has order at most $|A_i|$, the quotient has order at most $|Q_i|$, and the presentation surjects onto the extension. With the kernel written additively, multiplication of shifted lifts obeys

$$
(ug)(vh)=(u+g\cdot v)gh .
$$

Inversion contributes the shift $-g^{-1}\cdot u$. Thus every relator is affine in the shifts even for a nonsplit extension. Satisfying all of them gives a homomorphism and the endpoint isomorphisms force injectivity and surjectivity. Auxiliary integer slack variables in a congruence presentation do not distinguish lifts.

For fixed top and layer actions let $D_i$ be the automorphisms of $Q_i$ inducing identities on the specified data. The comparison fibre, if inhabited, is a coset of $D_i$ by taking ratios. Write $C_i\le D_i$ for those admitting a lift with identity on $A_i$. Then

$$
1\longrightarrow Z^1(Q_i,A_i)\longrightarrow D_{i+1}
\longrightarrow C_i\longrightarrow 1.
$$

The difference from identity on lifts factors through the quotient and satisfies the crossed homomorphism identity by multiplication. Conversely each such function gives an automorphism. Coboundaries still count, so replacing $Z^1$ by $H^1$ would identify distinct maps. Surjectivity onto all of $D_i$ has no justification. Since $D_0=1$ and the kernels are abelian, the residual groups are solvable without a splitting assumption.

## Why permutation quotients have an intrinsic domain

The input is $K\trianglelefteq H\le S_n$ on each side and the object is $X=H/K$. Abstract comparison need not intertwine the given actions. Killing generators of $K$ in an exact presentation of $H$ is valid by normality. Coset encodings must identify representatives. One cannot assume a faithful degree-$n$ action of $X$.

For $J\ne1$ the socle $S$ of the radical-free group $J$ is a direct product of nonabelian simple groups. Each factor $T$ is a section of a subgroup of $S_n$ by taking preimages. For a surjection onto $T$, choose a nonsingleton orbit. A nontrivial induced action on kernel orbits is faithful for $T$ by simplicity. Otherwise the kernel is transitive there, and a point stabilizer still surjects, reducing the degree. Descent gives a proper subgroup of index at most $n$.

Use one common bound $B$ at least both degrees. For each factor take **all actual maximal subgroups** of index at most $B$. The polynomial size bound follows from [Liebeck, Martin and Shalev, Theorem 1.1](https://www.ma.ic.ac.uk/~mwl/zeta3.pdf). Each list is nonempty by descent and enlargement to a maximal subgroup. Conjugation by $J$ acts on the disjoint union. A point for $A<T$ has stabilizer in $S$ equal to $A$ times the other factors, since $A$ is self-normalizing. These stabilizers are pairwise distinct. Hence any permutation centralizing $S$ fixes every point. Each factor acts faithfully on its list by simplicity. The kernel of the $J$ action consequently intersects $S$ trivially and centralizes it. A nontrivial normal centralizer would contain a minimal normal subgroup in $S$, contradicting $Z(S)=1$.

Every abstract comparison of tops induces a permutation of this domain. Two permutations inducing the same comparison differ by a centralizing permutation and therefore agree. Conversely a transporter of the faithful images gives a top comparison. The trivial top uses the empty domain. The argument applies to $J$ alone. The preceding extension test is indispensable for $X$.

## Dependencies of the proposed SPP conclusions

* The size bound does not certify completeness of a guessed list. The signed proof needs one code per subgroup, using a rooted primitive action with canonical numbering. For a fixed list with $r$ omitted valid codes the signed sum over subsets of omissions is $(1-1)^r$, interpreted as one for $r=0$. This requires a polynomial bound on the entire universe of valid codes and exclusion of duplicates.
* Section primes are bounded by the permutation degree by divisibility into $n!$. The remaining inputs include signed selection for permutation and solvable groups and a simultaneous mixed-prime matrix comparison. Testing layers independently loses the common top action. Unbounded derived length requires re-encoding on original letters and one polynomially bounded transcript. Recursive expansion of signed calls at each layer is insufficient.
* For general solvable groups the separate Hall and large-prime arguments are additional dependencies. The manuscript uses unique charged encodings, valid generators and efficient operations or their oracle versions. A total-language interpretation also needs validity checks. An arbitrary named solvable kernel need not be characteristic. For supplied quotient data the argument requires actual marked images, word conversion and compatible quotient comparisons. A quotient coset alone does not certify lifts.

**Literature check.** [Barrera Acevedo, Dietrich and Horn](https://arxiv.org/abs/2606.26030v2) study canonical presentations via cohomology. [Archer and Dietrich](https://arxiv.org/abs/2612.17827) study specified perfect residua via solvable supplement flags. The perfect residuum is the stable derived subgroup, whereas the solvable radical is the largest solvable normal subgroup. For a nontrivial solvable group these are respectively trivial and the whole group. Neither result supplies the signed transcript required above.
