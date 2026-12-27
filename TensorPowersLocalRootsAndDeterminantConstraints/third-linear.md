# Linear degree is necessary for composable lifts of polynomial width

We strengthen the section-space bound in *From input-dependent transporters to uniform actions*. The number of input columns disappears. The proof uses the small rank of a point detecting a low-degree function, then a large transvection group moving such a point in few parameters.

## Statement

Use the variable-lift hypotheses of that note over $F=\mathbb F_q$, $q>2$, with one moving mode $V=F^n$, input $X\in V\otimes F^m$, and $H=\mathrm{SL}(V)$. In particular the group of lifts surjects onto $H$, section transport is by matrices $a_e(X)$ satisfying the composition law, **all** these matrices have entry degree at most $t$, the data have degree at most $h$ and arity at most $r\ge3$, and every vertex has dimension at most $b$. Include a prescribed natural vertex, enlarging $b$ to at least $n$ if needed.

Fix an integer $s\ge0$. For sufficiently large $n$ the lifts extend in the sense of existence of transporters for every general linear change, provided
$$
b<\binom{n-t}{s+1},\qquad
2b\binom{n+t}{t}<q^{n-t-1}-1,\qquad
h+r(2t+s)<n.
$$
Here $s$ is fixed and the assertion is uniform in $m,q$. There is no requirement that the resulting general linear transporters themselves have low degree.

In particular, at fixed arity and polynomial width, distinguishing special from general linear twists requires
$$
h+2rt\ge n-O(1).
$$
Indeed choose $s$ larger than the polynomial exponent. In the only case needing consideration $t\le n/6$, so the middle bound holds even using $2^{7n/6}$ for the binomial and $q\ge3$. In particular sublinear lift degree cannot suffice at data degree bounded away from $n$ by a positive fraction.

## Kernel extraction on low-rank orbits

Pass to the finite image of the lifts acting on inputs and fibers, and choose a minimal subgroup $E$ surjecting onto $H$. As in *Sharp finite-field width for enforcing determinant one by fixed tensors*, $E$ is perfect and its kernel $K$ is nilpotent. Indeed the derived group still surjects, as does the normalizer of each Sylow subgroup of $K$ by Sylow conjugacy. Let $p$ be the field characteristic and $L$ a Sylow $\ell$-subgroup of $K$ for $\ell\ne p$.

Fix a nonzero covector $f$ on $V$. Write $u_v=1+vf$ for $v\in\ker f$. Choose a Sylow $p$-subgroup of the inverse image of this full additive group, so it maps onto the group. We prove every element of this Sylow subgroup centralizes $L$.

First take $X$ of matrix rank at most $t$ and $v\in\ker f$ outside $\operatorname{im}X$. Choose a complement $C$ of $\ker f\cap\operatorname{im}X$ inside $\ker f$ containing $v$. Its dimension $d$ is at least $n-1-t$. The group $\mathrm{SL}(C)$ can be extended by identity on a complement containing $\operatorname{im}X$ and preserving $f$ (adjoin a vector of $f$-value one, chosen in the image if possible). It fixes $X$ and normalizes $U=\{u_w:w\in C\}$. The orbit $Y=UX$ is therefore stable under their semidirect product.

At a vertex take the space spanned by translates of constant sections under the preimage of this semidirect product, restricted to $Y$. Its dimension is at most $b\binom{d+t}{t}$, since $u_w X$ depends affinely on $d$ parameters and every translate has degree at most $t$. Let $P$ be the image of $L$ on this space. Triviality on sections is equivalent for an element of $L$ to acting identically at all fibers over $Y$, by constant sections.

We recall the group facts used here. A finite $\ell$-group in cross characteristic in dimension $a$ has at most $2a$ generators, by monomiality over an algebraic closure, counting generators of its diagonal subgroup and bounding the permutation part by the $\ell$-valuation of $a!$. Automorphisms trivial on the Frattini quotient form an $\ell$-group, by the free action on ordered lifts of a generating basis. Both arguments are detailed in the fixed-tensor width note.

The conjugation action on $P/\Phi(P)$ factors through $U\rtimes\mathrm{SL}(C)$ because $K$ acts by inner automorphisms on $P$. If $U$ acts nontrivially, all $q^d-1$ nontrivial additive characters occur over an algebraic closure of the coefficient field of characteristic $\ell$, by transitivity under $\mathrm{SL}(C)$ and the finite-field trace pairing. This contradicts the middle bound. Thus every chosen $p$-lift of $u_v$ acts trivially on $P/\Phi(P)$, and hence on $P$. This proves commutation on fibers at $X$ for directions outside its image.

For a direction $v$ in the image, choose $w\in\ker f$ outside the image. Factor $u_v=u_{-w}u_{v+w}$. The second direction is outside the image at $X$, and $-w$ is outside the image at $u_{v+w}X$ because $u_{v+w}$ fixes $w$. Take both lifts in the chosen Sylow subgroup. Commutation therefore holds for the composite at $X$. Any difference from another lift in that subgroup lies in the Sylow $p$-subgroup of $K$ and centralizes $L$.

For a chosen lift $e$ and $l\in L$, the entries of $a_{el}-a_{le}$ have degree at most $t$. They vanish at all rank-at-most-$t$ inputs by the preceding argument, hence everywhere. Indeed a nonzero reduced polynomial of degree at most $t$ stays nonzero upon restricting to the variables of any one of its monomials with nonzero coefficient. These use at most $t$ matrix entries. Thus the centralizer of $L$ surjects onto $H$ by generation by transvections. Minimality makes $L$ central in $E$.

Quotienting by the Sylow $p$-subgroup of $K$ gives a perfect central extension of $H$, trivial by [Steinberg's covering theorem](https://www-users.cse.umn.edu/~reiner/REU/REU2019notes/steinberg-covering-groups.pdf) for $n\ge5$. Therefore $K$ is a $p$-group.

## Sparse weights without a bound on section dimension

Lift the determinant-one diagonal subgroup to a complement $D'$ by Schur–Zassenhaus. As in the fixed-tensor argument, each coordinate permutation is induced by a lift normalizing $D'$, since complements are conjugate by $K$. For permutations within a subset one may choose the determinant correction inside that subset.

Take any nonzero eigenvector for $D'$ in either the primal or dual section space of the companion note. Its degree is at most $t$, so it is nonzero at some $X$ supported on at most $t$ rows by the reduced-polynomial argument. Choose exactly $n-t$ unused rows. The determinant-one diagonal subgroup on these rows fixes $X$. Its lift inside $D'$ therefore acts on the fiber, and the evaluation of the eigenvector gives its restricted character there. The permutations of these rows lift as above fixing $X$, so all permutations of that restricted character occur in the same fiber.

Characters on these $a=n-t$ rows are exponent vectors modulo constants modulo $q-1$. A character with a strict majority value and more than $s$ exceptions has at least $\binom a{s+1}$ permutations. With no majority, the multinomial orbit has size at least $\binom a{\lfloor a/2\rfloor}$ before quotienting by constants, and at most $a$ translates occur in it. This too contradicts the first bound for large $a$. Subtracting the majority value therefore gives a representative of the full character supported on at most $t+s$ rows. It is unique since $2(t+s)<n$ for large $n$.

Now extend the diagonal action on each section weight space using that representative. In the evaluation pairings and contracted data of the companion note each coordinate polynomial has degree at most $h+rt$. Every nonzero reduced monomial has the correct determinant-one diagonal weight. Its input exponent vector differs from the signed sum of the output weights by a constant vector of support at most
$$
h+rt+r(t+s)<n.
$$
It must be zero modulo $q-1$. The identities thus hold for the full diagonal group. Their transporters descend through the evaluation pairings as in the companion proof. Together with the original special linear lifts these give every general linear twist, proving the result.

The argument concerns group-compatible families of input-dependent lifts. It neither assumes a section of $E\to H$ nor covers arbitrary unrelated isomorphisms chosen separately for each input pair. It gives no lower bound against unrestricted oracle reductions.
