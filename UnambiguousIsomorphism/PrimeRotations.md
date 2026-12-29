# Prime rotations and unambiguous comparison

A comparison with a specified order-$p$ change of roles can sometimes be made unique without certifying the full automorphism group. Here is an exact count for one such verifier. The criterion uses the action on the symmetry group after removing a known source of ambiguity. It allows an unbounded residual group.

## A selector and its exact ambiguity

Use a finite group $E$ of transformations with a grading $E\to C_p$, where $p$ is prime and $C_p$ is written additively. The image may be trivial. Degree zero is the ordinary automorphism group $H$. A positive instance is one admitting a transformation of degree one. Let $B\trianglelefteq E$ lie in $H$. Put $R=H/B$ and $D=E/B$. Assume transformations are polynomial-length, with deterministic polynomial-time verification of the degree and the transformation equations. Require a polynomial-time canonical representative of each right $B$-coset from any one member, and a polynomial-time test of $g^p\in B$. These hypotheses will be supplied below. There is no need to know the order of $H$ or a presentation of $D$.

Guess one degree-one transformation $g$, check its equations and canonical representative, and require $g^p\in B$. On a negative this always rejects. On a positive the number $m$ of accepting words is exactly
$$
          |\{t\in D : \deg(t)=1,\ t^p=1\}|.
$$

**Proposition.** On positives the following hold.

1. $m\equiv |R|^{p-1}\pmod p$.
2. If $p\nmid |R|$, then there exists such a $t$ and
$$
                    m=[R:C_R(t)] .
$$
3. There is exactly one accepting word if and only if $p\nmid |R|$ and the induced outer action of $C_p$ on $R$ is trivial. Equivalently, in the coprime case the centralizer of one such $t$ is all of $R$.

For the congruence rotate ordered $p$-tuples of degree-one elements with product one. Cyclic rotation preserves the product condition also in nonabelian groups. The first $p-1$ entries are free and the last is forced with degree one. Only constant tuples are fixed, and all other orbits have size $p$.

In the coprime case a Sylow $p$-subgroup of $D$ maps isomorphically onto $C_p$. Its unique element over one is a solution. All these elements are conjugate under $R$ by Sylow conjugacy and $D=R\langle t\rangle$. This proves the formula. The outer action is well-defined since different lifts differ by $R$. If the action of $t$ is inner, its order divides both $p$ and $|\operatorname{Inn}(R)|$, so the action is trivial. The converse is immediate. The congruence excludes uniqueness when $p$ divides $|R|$.

This gives PromiseUP for any family satisfying the third condition on positives. No condition on negatives is needed. The congruence also gives a modular test on all inputs for the conjunction of positivity and $p\nmid |R|$ when $p$ is fixed.

## Reading ambiguity on Sylow subgroups

Continue with $p\nmid |R|$. For each prime $\ell$ dividing $|R|$, take a Sylow $\ell$-subgroup of $C_R(t)$ and extend it to a $t$-invariant Sylow $\ell$-subgroup $P$ of $R$. To justify the extension, given an invariant $\ell$-subgroup $U$ that is not Sylow, its normalizer has index over $U$ divisible by $\ell$, by the normalizer condition in a larger $\ell$-group. Among the Sylow $\ell$-subgroups of this normalizer one is $t$-invariant, since their number divides the order of the normalizer and is prime to $p$. It contains $U$ by normality, giving strict growth.

Put $P_0=P$, $P_{i+1}=\Phi(P_i)$ and $V_i=P_i/P_{i+1}$. On these elementary abelian spaces use the linear transformation induced by $t$. Every fixed coset in $V_i$ has a fixed representative because $t$ acts on it with orbit sizes one and $p$, and the coset size is prime to $p$. Hence
$$
             m=\prod_{\ell\mid |R|}\ell^{\sum_i
                 \operatorname{rank}_{\mathbb F_\ell}(t-1\mid V_i)}.
$$
Here the product is over primes, and the displayed groups for each prime are as just chosen. Indeed the fixed representatives give the successive orders of $C_P(t)$, which is Sylow in $C_R(t)$ by construction.

In particular a sufficient condition for uniqueness, besides coprimality, is
$$
          d(P)<\operatorname{ord}_p(\ell)
          \quad\text{for each Sylow }\ell\text{-subgroup of }R,
$$
where $d(P)$ is its minimum generator number. In that case $t$ acts trivially on $V_0$, since a nontrivial $p$th root of unity has degree $\operatorname{ord}_p(\ell)$ over $\mathbb F_\ell$. The dimension of $V_0$ is $d(P)$ by the Frattini property. Lift a basis to fixed representatives. They generate $P$ because every maximal subgroup contains $\Phi(P)$. Thus $t$ fixes each such chosen Sylow subgroup pointwise and hence all of $R$. No restriction on the derived length of $R$ was used.

## Three-tensors

Use a concise trilinear form on three spaces of equal dimension over a fixed finite field. Let $E$ consist of linear symmetries allowing a cyclic shift of the slots, graded by that shift. Take $p=3$ and $B$ the product of the three subgroups fixing one slot pointwise within $H$. The shifts permute the three subgroups. The [commuting units theorem](CommutingUnits.md) supplies canonical representatives and the membership test. Thus comparison with the cyclic rearrangement is unambiguous on positives satisfying the criterion. In particular it suffices that $R$ be cyclic of order prime to three with every prime divisor congruent to two modulo three. The outer-action formulation goes further.

For example take pairwise distinct positive integers $d$ prime to three. For each take two copies of
$$
     (x,y,z)\longmapsto \operatorname{Tr}_{\mathbb F_{q^d}/\mathbb F_q}(xyz)
$$
and take the direct sum of all the copies. The trace pairing is nondegenerate, so this is the multiplication tensor of the product of the fields with each factor repeated twice. Its ordinary residual group is
$$
              \prod_d (C_d\wr S_2).
$$
For a unital associative multiplication tensor the same left-multiplication calculation as in [Cyclic tensor symmetry](CyclicTensors.md) applies with one regular copy. Explicitly, writing $c L_x b^{-1}=L_{a(x)}$, set $u=a(1)$ and $\phi(x)=u^{-1}a(x)$. In a commutative algebra one has $b(y)=\phi(y)b(1)$ and $c(y)=u\phi(y)b(1)$, with $b(1)$ a unit. The two independent multiplications by units are generated by changes fixing one mode, and each such change has $\phi=\mathrm{id}$. Thus the quotient is the algebra automorphism group, giving the stated wreath products. Its representatives acting by the same field and factor automorphisms in all three modes preserve the trace pairing, hence commute with cyclic rotation. This gives uniqueness although the residual group may be nonabelian and contain arbitrarily many factors. All these conclusions survive arbitrary independent basis changes in the three spaces by conjugation.

Ordinary TI reduces to the cyclic question by [the construction with a distinguished short mode](CyclicTensors.md). For that particular reduction, an original residual group $R_0$ gives the rotated product $R_0^3$ and exactly $|R_0|^2$ words. Even if $R_0$ has order prime to three, the cyclic action on three nontrivial factors is not inner. Thus coprimality alone would give an incorrect UP conclusion.

## Colored graphs

Give a graph a slot color in $C_p$ at each vertex, in addition to any fixed vertex and edge colors. Degree $i$ means adding $i$ to every slot color and preserving all other data. Take $B=1$. Here verification is simply a permutation check and the $p$th power test. Equivalently compare the source to its color shift in ordinary colored GI. If desired one may use any normal $B\le H$ in $E$ given by permutation generators, using point stabilizers to take the least member of a coset. With $B=1$ the condition applies without group input.

For instance take $p$ identical layers on a graph $X$, indexed by the slots. Within each layer use the graph relation. Between successive layers use a second relation giving the identity matching. The degree-zero group is the diagonal copy of $\operatorname{Aut}(X)$ and the shift commutes with it. For $p>|X|$ there is a unique order-$p$ shift, even with no restriction on $X$. The assertion is invariant under relabeling.

In fact ordinary GI reduces to the color-shift comparison with $p$ coprime to the order of the degree-zero group. For $X,Y$ on $n\ge2$ points take a prime $n<p\le 2n$, using Bertrand's postulate and trial division. Make the slot-zero layer carry $X$ and all others carry $Y$, **without** the matching relation. A shift exists exactly when $X\cong Y$. The degree-zero group is
$$
             \operatorname{Aut}(X)\times\operatorname{Aut}(Y)^{p-1},
$$
of order prime to $p$. On positives the number of passing shifts is $|\operatorname{Aut}(X)|^{p-1}$ since the first $p-1$ layer maps are free and the last is forced by the product. The two layer constructions distinguish the action on the hidden symmetry group from its prime divisors. The second construction gives no polynomial bound on the number of passing shifts. Unrestricted GI and TI in UP remain open here.
