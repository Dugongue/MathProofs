# A noncentral case of the abelian radical problem

**Theorem.** Suppose the solvable radical $A$ is abelian and conjugation by each element acts on $A$ by multiplication by a unit of $\mathbb Z/\exp(A)$. The full group isomorphism coset for two such Cayley tables is computable in deterministic polynomial time. In particular this holds for arbitrary cyclic radicals. There is no bound on the number of generators of the radical quotient, on its permutation orbits, or on the primes shared by the kernel and quotient.

This extends the [central case](central.md) towards [Grochow and Qiao, Problem 8.1](https://arxiv.org/pdf/1309.1776#page=49). In additive notation the action amounts to a character $\chi:Q\to(\mathbb Z/\exp(A))^\times$, computable by scanning the residues. Here $Q=G/A$. It is trivial on $S=\operatorname{Soc}(Q)$ by perfectness, hence factors through $Y=Q/S$. Its values are intrinsic since $A$ contains an element of order its exponent. Reject different kernel types and require the quotient comparison to preserve $\chi$ by attaching its values to the quotient words.

## Cyclic images and restriction

Identify the two kernels with one coordinate group. After any quotient comparison preserving $\chi$, every additive kernel map is equivariant. For each cyclic summand type $C=C_{p^a}$ give $C$ the induced scalar action. The proof of [Lemma 2](groups.md) now applies to cohomology with these coefficients. All projections and maps into the summands respect the action, and stable images and complements used in the proof are submodules, with every additive comparison equivariant. Thus it suffices to compare the sets of cyclic images for each type, keeping the character fixed.

The restriction to $Q_P$ for $P$ Sylow in $Y$ at $p$ remains injective. In the direct verification in [Section 1](central.md), the factor set calculation now gives
$$
a(t,x)+h(t,x)a(t_x,y)-a(t,xy)=t f(x,y)
$$
where group elements act on coefficients. Act by $t^{-1}$ and sum over $t$. Since $t^{-1}h(t,x)=x t_x^{-1}$, the sum gives the coboundary of $x\mapsto\sum_t t^{-1}a(t,x)$ on the left and the index times $f$ on the right. This proves the same injectivity. The extension over $S$ is central, so the common local sections and their uniqueness remain available.

## Normalizing a lift with a nontrivial action

Use the equivariant family of generating sets $X$ for $P$ in [Section 2](central.md). For $x\in X$ write $m=|x|$ and $u=\chi(x)$ reduced modulo $p^a$. Varying the lift $v$ of $q(x)$ by $c\in C$ changes the coefficient of its $m$th power relative to the section on $S$ by
$$
N_m(u)c,\qquad N_m(u)=1+u+\cdots+u^{m-1}.
$$
Retain all lifts giving the first attainable coefficient in the common ordering. If $p$ is odd then $u=1\bmod p$ since it has $p$-power order. For $p=2$ assume first that $u=1\bmod 4$ or $a=1$. In these cases $|\ker N_m(u)|\le m$. For $a=1$ this follows directly. Otherwise take an integer representative $w$ satisfying the congruence. Each factor $1+w^{p^j}+\cdots+w^{(p-1)p^j}$ in the geometric product for $N_m(w)$ is $p$ modulo $p^2$ by expanding around one, also at two under the stronger congruence. Hence its valuation is one and the product has valuation $\log_p m$.

For $p=2$, $a\ge2$, there may be generators acting by $-1$ modulo four. Choose $z$ in the **last round** containing such a generator, trying all choices there. Keep $z$ and replace every other such generator $x$ by $xz^{-1}$. The modified list generates and all but $z$ act by one modulo four. The exponent bound on a subgroup is important here since a product in a nonabelian group may have order larger than either factor. Then $z$ lies in the subgroup of every round in which a replacement is made. For a generator chosen at priority $j$, its replacement still has order at most $2^j$ by the exponent bound on that subgroup. Retain the round information from the construction when carrying out this rule. The sum of these priority bounds on the logarithmic scale is $O(\log n)$ by the generator lemma. Thus even after all replacements the product of the order bounds is polynomial. For $z$ itself allow all $|C|\le n$ lifts. All choices are equivariant, including ties. Repeated elements may be identified.

The normalized lifts now have polynomially many joint choices for every cyclic image. The named alphabet and multiplication records of [Section 5.3](groups.md) use only the facts that the lifts generate together with the kernel and the section on $S$, and that the family of choices is equivariant. Both hold here. The records match precisely under extension isomorphisms inducing the indicated quotient map and identity on $C$, since they include the dictionary and multiplication table. The same nested-set comparison and final fixed-quotient lifting therefore prove the theorem. The argument relies on scalar action for cyclic images and does not treat a general action on an abelian group.
