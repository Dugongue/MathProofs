# The determinant interval over every fixed finite field

Let $F=\mathbb F_q$ and $m=q-1$. Identify $F^\times$ with the additive cyclic group $C_m$ using a fixed generator and put $G=C_m^3$. For a subgroup $K\le G$, let $P_K$ ask whether two ordinary covariant three-tensors admit a comparison with determinant triple in $K$. Thus $P_G$ is ordinary TI and $P_0$ is special-linear TI. We work with deterministic polynomial many-one reductions on explicit arrays, including tensors with deficient support. All constructions below use the original field.

We use the [three-character theorem](ThreeCharacters.md). The earlier [character interval](../TensorIsomorphismInterval/Characters.md), [profile queries](../TensorSignChain/ProfileQueries.md) and [sign reductions](../TensorSignMetaTheorems/Results.md) motivate the questions here.

## 1. A quotient criterion

More generally, on $r$ named spaces with a fixed bound on tensor order let $D$ be the determinant profile of all simultaneous comparisons. It is empty or a coset of a subgroup of $V=C_m^r$, since a nonempty transporter is a translate of the automorphism group. Take a subgroup $H\le V$.

**Transfer theorem.** If $V/H$ embeds into $B=G/K$, the decision $D\cap H\ne\varnothing$ reduces to $P_K$ in one instance. For reductions by a fixed homomorphism on the whole profile this criterion is exact on abstract profiles.

Indeed compose the quotient with the embedding. Any homomorphism $V\to B$ lifts to a map $V\to G$ by taking arbitrary preimages of the standard generators' images. All choices are killed by $m$. Apply the three-character theorem. For necessity test singleton profiles, which force the kernel to equal $H$. The same construction combines independent conditions on disjoint lists when the direct sum of their quotients embeds. In particular arbitrary polynomial conjunctions of ordinary TI comparisons pack into one ordinary comparison by using disjoint names and the zero map.

For three roles, a sufficient order on the problems is therefore coordinatewise comparison of the three decreasing primary exponents at each prime, filling missing entries with zeros. This is the subgroup criterion for finite abelian groups, by comparing dimensions of the elements killed by $p$ in each $p^j$ multiple and embedding component by component in the reverse argument. Thus there are at most
$$
 \prod_{p^e\parallel m}\binom{e+3}{3}
$$
many-one degrees in this interval. For example over $\mathbb F_4$ all 28 subgroups fall into at most four degrees, represented by testing zero, one, two or three individual determinants. Equality of any of these degrees is not ruled out by the theorem.

## 2. The exact cost of using fewer characters

We now count tests in a specified information model. For a finite abelian group $U$ let $U^*$ be its character group with values in $\mathbb Q/\mathbb Z$. Put $X=H^\perp\le V^*$. For each prime $p$ let $c_p$ be the least number of subgroups of $X_p$ each embeddable in $B_p$ whose union is $X_p$, using primary components. Set $c_p=1$ for the zero group and $c_p=\infty$ if no cover exists.

An unknown nonempty coset $D=x+L$ or the empty profile is supplied only by probes. In a probe one may take a finite disjunction of tests of the form
$$
 b+\sum_i f_i(d_i)+\sum_j g_j(l_j)+h(w)=0\quad\text{in }B,
$$
with fixed homomorphisms, independently variable $d_i\in D$, $l_j\in L$ and free variable $w$ in any fixed finite abelian group. Require each branch to use at least one $d_i$, possibly with coefficient zero, so the empty input fails. Require $b$ to be absorbable in $h(w)$ in general. Also admit a translated branch with just one $d_i$ and no direction variables whenever $b$ is absorbable using a $d_i$ killed by $\operatorname{rad}(m)$ together with $h(w)$. Here $\operatorname{rad}(m)$ is the product of distinct prime divisors. Thus for squarefree $m$ all feasible affine single-copy probes are included. An infeasible branch can be discarded. The homomorphisms may depend on earlier replies. This model even allows disjunction within a probe for free.

**Probe theorem.** The minimum worst-case number of deterministic adaptive probes deciding $D\cap H\ne\varnothing$ is
$$
 \max\big(\{1\}\cup\{c_p:p\mid m\}\big).
$$
The upper bound needs just a nonadaptive conjunction of simple homogeneous tests, each realizable by one $P_K$ instance. This statement concerns abstract coset information. It gives no lower bound for algorithms that can inspect the original tensors.

For the upper bound pad primary covers by repetitions and take their direct sums index by index. For each resulting subgroup $Y$ of $X$ use the kernel of the evaluation map $V\to Y^*$, embedding $Y^*$ in $B$. This is possible since a finite abelian group is abstractly isomorphic to its dual. All tests are passed if $D$ meets $H$. If $x\notin L+H$, some character trivial on $L+H$ is nonzero at $x$, by separation in the finite quotient. A primary component is still nonzero there, and the test covering that component fails. Use one trivial test for mere nonemptiness if needed.

For the lower bound follow the transcript on $D=V$. For each affirmative reply fix **one** successful branch. A negative reply there stays negative on every nonempty profile. To each chosen branch associate the single subgroup
$$
 X\cap f^*(B^*),\qquad f=\sum_i f_i.
$$
It embeds abstractly in $B$, since quotients of a finite abelian group embed back in it by duality.

Take any nonzero $\lambda\in X_p$ of order $p^a$. The negative profile $\lambda^{-1}(1/p)$ is nonempty, has direction $\ker\lambda$ and misses $H$. At the first differing reply the chosen branch must fail on it. Take $x$ with $\lambda(x)=1/p$. Then $b+f(x)$ lies outside
$$
 S=\sum_i f_i(\ker\lambda)+\sum_j g_j(\ker\lambda)+\operatorname{im}h .
$$
Choose $\chi\in B^*$ killing $S$ but nonzero at $b+f(x)$. Then $\chi f=t\lambda$ for some integer $t$. When $b$ is absorbable we have $t/p\ne0$ in $\mathbb Q/\mathbb Z$, so $p\nmid t$. For a permitted translation take the promised $d_0,w_0$ with $b+f(d_0)+h(w_0)=0$. Then
$$
 0\ne\chi(b+f(x))=t\,(1/p-\lambda(d_0)).
$$
The parenthesis is killed by $p$ so again $t$ is a unit modulo $p^a$. Thus $\lambda$ belongs to the associated subgroup. This proves the primary covering lower bound. Nonemptiness always costs at least one probe.

There is a reason for limiting the translations. For instance, over $C_{p^2}$ a single test of $d=1\bmod p$ succeeds on the full group but misses the singleton $p$. Its dual image does not contain the primitive character $d\mapsto d/p^2$. We make no assertion of that covering argument for arbitrary offsets at prime powers.

**Randomized refinement.** For an integer $t\ge1$, let $s$ be the maximum, over probability distributions on lists of $t$ admissible subgroups of $X$ (each embeddable into $B$), of the minimum probability of covering a given nonzero primary character. Set $s=1$ if $X=0$. The exact optimal worst-case success probabilities with no false negatives and with two-sided error are respectively
$$
 s,\qquad \frac{1}{2-s}.
$$
These are finite probability games in the probe model. For the first upper construction choose a maximizing list distribution, run the homogeneous tests and accept if all pass. Each negative nonempty profile has a separating primary character. For two-sided error only accept a passing transcript with probability $1/(2-s)$. Conversely condition a randomized decision tree on accepting the full profile, an event of probability $a$ (if zero the worst-case success is zero). The accepting tapes give a distribution on at most $t$ subgroups by the lower-bound proof. Some primary character is covered with conditional probability at most $s$ if $X\ne0$. Its negative profile is therefore accepted with probability at least $a(1-s)$. Now set $a=1$ or maximize $\min(a,1-a(1-s))$.

## 3. What one determinant would suffice to do

Specialize to $V=G,H=0$ and $m>1$. If $B$ has exponent less than $m$, some primary cyclic subgroup cannot be covered. If $B=C_m$, then the exact number of probes is
$$
 \max_{p^e\parallel m} p^{2(e-1)}(p^2+p+1).
$$
Indeed each primitive vector in $C_{p^e}^3$ generates a cyclic group of maximal order and each such group is required. All other vectors are multiples of primitive ones. Divide $p^{3e}-p^{3(e-1)}$ by $p^e-p^{e-1}$.

In particular, for every fixed field the following assertions are equivalent under unrestricted many-one reductions.

1. Special-linear TI reduces to ordinary TI.
2. Requiring only the first determinant to be one reduces to ordinary TI.
3. For every $p^e\parallel m$, requiring only the $p$-primary component of the first determinant to vanish in additive coordinates reduces to ordinary TI.

The forward implications use Section 1. For the reverse, use the primary cyclic covers with one test per cyclic group, then pack all the resulting ordinary comparisons into one. The number of comparisons is constant for a fixed field. For $q=2$ all the conditions are vacuous. Each single primary problem can even be restricted to concise tensors whose dimensions are all divisible by $m$ by the three-character construction. No geometric hypotheses on the initial pair or on its stabilizer are needed.

For the three-role lower-bound profiles one can realize every subgroup of $G$ by starting with independent unconstrained lines and mapping their full determinant group onto the subgroup using the three-character theorem. A target change realizes any translate. This does not change the information restriction of the probe theorem. **The unresolved step is converting a single retained primary character into ordinary TI.** The covering theorem explains why removing two of the three characters and removing the last one are different tasks.
