# Witness transport on smooth affine hypersurfaces

Two different forms of arithmetic representation give different conclusions.

* A bounded-arithmetic representation of a verifier **with the witness retained** gives a provable polynomial-time normalization of all natural roots. It can have arbitrarily many auxiliary choices for the same witness.
* A direct polynomial-time parameter substitution gives an actual bijection with **all** positive roots of a fixed quartic graph, or with **all** integer roots of a fixed quadratic graph in a symmetric box. Both graphs are affine planes over the parameter ring. Every instance has a rational point strictly inside the relevant region.

Throughout, natural numbers include zero and positive integers exclude zero. A polynomial bound on a witness concerns its binary length. Witness strings can be coded as positive integers by prepending a one to the binary string.

## 1. A universal normalization theorem

Let $T=\mathsf{PV}_1$ be the universal first-order presentation of Cook's theory. Use a single open verifier $V(a,u)$, where $a$ codes a deterministic verifier description, its input and unary running-time and witness-length budgets. Reject malformed parameters, invalid codes, overlong witnesses and nonacceptance within the budget. This clocked test runs in polynomial time in the data. It has an explicit witness-length guard $|u|\le q(|a|)$. Every polynomially balanced polynomial-time verifier has a polynomial-time specialization $a=a(x)$ by fixing its description and providing sufficiently large budgets.

**Arithmetic hypothesis.** Suppose $S^1_2(\mathsf{PV})$ proves both
$$
 V(a,u)\ \longrightarrow\ \exists z\le t(a,u)\ E(a,u,z),
 \qquad
 E(a,u,z)\ \longrightarrow\ V(a,u)
 \tag{1}
$$
with the universal closures understood. Here $E$ is one fixed polynomial equality over the naturals, $z$ is a fixed-length tuple, and $t$ is a term of polynomial bit length. The second implication has **no bound on $z$**.

This is the instance needed from David Ganz, [*NP = D with polynomial witnesses*, version 1, Theorem 4.2](https://hexagonmath.org/pdf/2612.01309v1#page=34). We use the theorem as stated in that preprint, with its bounded and unbounded conclusions for the same polynomial equality. Our deduction is conditional on (1). To apply the statement in Buss's language, take a provably equivalent $\Sigma^b_1$ definition of the polynomial-time predicate. If a single numeric argument is required, encode $(a,u)$ by $(a+u)^2+a$ and existentially decode with both entries bounded by the code. The intervals $[j^2,(j+1)^2)$ separate the possible sums $j$, and then the first entry is determined. Substituting this polynomial pairing retains $u$ as a free coordinate.

**Theorem 1.** Under (1) there is a fixed polynomial equation of degree at most four, with parameter $a$, root coordinates $(u,y)$ and a polynomial-time section $\sigma_a$ of the projection $\pi(u,y)=u$ on the accepting witnesses. The following hold provably in $T$.

1. Every natural root projects to an accepting witness. Each accepting witness has a selected natural root $\sigma_a(u)$ of bit length polynomial in $|a|$.
2. The map $N_a=\sigma_a\pi$ sends every natural root to a selected root and satisfies $N_a^2=N_a$. Two roots have the same normal form exactly when they project to the same witness.
3. The fixed points **among the roots** are in bijection with the accepting witnesses. The maps in both directions are polynomial-time, and the normalization need only read $a,u$ to determine its output.

The underlying hypersurface is isomorphic over $\mathbb Z[a]$ to affine space. The number of selected roots as a function of the universal parameter $a$ is $\mathsf{\#P}$-complete under parsimonious reductions.

**Proof.** The projection direction of (1) is universal with open matrix. The other direction is equivalent to
$$
 \forall a,u\ \exists z\
 \bigl(\neg V(a,u)\lor (z\le t(a,u)\land E(a,u,z))\bigr).
$$
Use the agreement of $S^1_2(\mathsf{PV})$ and $T$ on universal-existential sentences with open matrices, then PV witnessing. See Stephen Cook, [*Connecting Complexity Classes, Weak Formal Theories, and Propositional Proof Systems*, slides 11–12](https://www.cs.utoronto.ca/~sacook/slidesPrint.pdf#page=12). This gives a term $e(a,u)$ for the tuple, with $T$ proving that it satisfies the bound and the equation whenever $V(a,u)$ holds. Concretely the finite Herbrand list of possible tuples suffices. Select the first satisfying the open test, with a default if none passes.

Write $E$ as equality of polynomials with nonnegative coefficients by moving negative terms to the opposite side. Evaluate both sides by fixed addition and multiplication gates. Give the intermediate values variables $w$ and let $G_j$ be the gate residuals and the difference of the final outputs. Their degrees are at most two. The new equation is
$$
 s+\sum_j G_j(a,u,z,w)^2=0,\qquad y=(z,w,s).
$$
On natural numbers this forces $s=0$ and all the gate equations. The gate values are uniquely determined by their inputs. These are fixed finite polynomial identities and order arguments, available in $T$. The map that adds the sum of squares to $s$ is a triangular polynomial automorphism, with inverse given by subtraction. Thus over the integers as a base ring the hypersurface is a coordinate hyperplane in different coordinates. Positivity is essential to the interpretation of its natural points.

Define $\sigma_a(u)$ by retaining $u$, adjoining $e(a,u)$, evaluating the gates and appending zero. The bound on $u$ and the fixed number of polynomial-time operations give the claimed bit bound. Now $\pi\sigma_a(u)=u$ directly, which proves the assertions about $N_a$, even for inputs with very long auxiliary coordinates. The counting assertion follows because the selected roots have exactly one code per accepting witness. Membership in $\mathsf{\#P}$ uses a canonical padded encoding with a length check. For hardness, specialize to any polynomial-time verifier counting accepting witnesses, supplying its input and unary budgets as above.

### Transport between normalized presentations

Write $X_a$ for the natural root set and $W_a$ for the accepting witness set. A witness map $f:W_a\to W_b$ lifts to
$$
 L(f)=\sigma_b f\pi_a:X_a\longrightarrow X_b.
$$
Composition is preserved exactly. The identity lifts to $N_a$. Conversely the root maps $h:X_a\to X_b$ satisfying $h=N_b h N_a$ correspond bijectively to witness maps, by $h\mapsto\pi_b h\sigma_a$. Both inverse identities follow by substitution. Polynomial-time bounds are preserved for families with polynomial-time parameter maps.

In particular, suppose $T$ proves equivalence of the two existential verifier statements for a pair of such parameter maps. Applying witnessing separately in both directions, with an accepting source witness as an input, gives translations $f,g$. With unambiguous verifiers the witness round trips are identities. Thus on **arbitrary** natural roots
$$
 L(g)L(f)=N_a,\qquad L(f)L(g)=N_b.
$$
The equations hold internally with the two uniqueness hypotheses, and on standard inputs under semantic uniqueness. On tagged copies of the two root sets, exchange the selected roots by the lifted maps and fix all other roots. This is a polynomial-time involution because membership in the selected set is tested by equality with the normal form. It works also at higher ambiguity whenever inverse witness maps are given. Internal assertions for a specialized verifier require the corresponding proofs about that specialization.

[Theorem 3.6 of the same preprint](https://hexagonmath.org/pdf/2612.01309v1#page=14) already states polynomial-time bijections in both directions for a particular height-bounded construction. Its conclusion and (1) are separate. The proof above does not assume the two constructions coincide, or claim uniqueness of the unbounded auxiliary tuple.

## 2. A parsimonious parabola with odd coefficient

The rest of this note is independent of (1). We give the argument for the odd coefficient needed below, following the Manders–Adleman construction in Ganz, [Lemma 3.19 and proof of Theorem 3.7](https://hexagonmath.org/pdf/2612.01309v1#page=27).

**Lemma.** Given a polynomial-time verifier with polynomially bounded witnesses, there are polynomial-time parameters $\beta=\beta(x)>0$ odd and $\nu=\nu(x)>0$ such that the accepting witnesses on $x$ correspond bijectively to
$$
 \mathcal P_{\beta,\nu}
 =\{(X,Z)\in\mathbb N^2\mid X^2+\beta Z=\nu\}.
$$
Both maps are polynomial-time, with $x$ available.

**From a verifier to signed sums.** Use unique fixed-length padding for the witness code, rejecting noncanonical encodings. Unroll the deterministic verifier for its polynomial time bound, keeping halting configurations stationary. Each next configuration is computed from the preceding one by a polynomial-size Boolean circuit obtained by implementing the transition rule on the bounded tape and state. The construction is uniform in $x$. Use gates of fan-in at most two, one variable per gate, and clauses forbidding each incorrect local truth-table row. Fix the output to one. This gives a formula with nonempty clauses of length at most three and exactly one satisfying extension of each accepting witness. Retain the input variables, using tautologies for unused ones if needed.

For $n$ variables and $k$ clauses use base nine positions $1,\ldots,n+k$, reserving position zero for later. For variable $i$ create two labeled items, one per truth value. Each has digit one at $i$, and its digit at $n+j$ counts occurrences in clause $j$ made true by this choice. Add two items in each clause column alone, of digits one and two. The target $T_0$ has digits one in variable columns and four in clause columns. Even taking all items produces column sums at most six. There is no carry. A target subset chooses one value per variable. If a clause has $\ell$ true occurrences, the required slack $4-\ell$ is available uniquely exactly for $1\le\ell\le3$.

Add the forced item $9^{n+k+1}+1$ and increase the target by it, obtaining $T_1$. Write the resulting items as $c_1,\ldots,c_m$, their sum as $C$ and $d=2T_1-C$. Taking sign $+1$ on selected items and $-1$ on the rest identifies the satisfying assignments with
$$
 \sum_i\epsilon_i c_i=d,\qquad \epsilon_i\in\{-1,1\}.
$$
Only the forced item contributes modulo three, so $d\equiv1\pmod3$. Also $|d|\le C$ because $0\le T_1\le C$, by nonemptiness of the clauses.

**From signs to points.** Take the least power $q$ of three exceeding $2C$. Let $p_i$ be the first $m$ primes at least five and $P_i$ the least positive power of $p_i$ greater than $16mq$. Put
$$
 K=\prod_i P_i,\qquad K_i=K/P_i,\qquad \beta=qK.
$$
Choose $0<r_i<2q$ satisfying $K_i r_i\equiv c_i\pmod q$ and $p_i\nmid r_i$. The residue modulo $q$ lies strictly between zero and $q$ since $0<c_i<q$, and either it or its translate by $q$ works. Set $\theta_i=K_i r_i$ and $H=\sum_i\theta_i$. Then $H<K/8$. Each $\theta_i$ is a unit modulo $P_i$ and vanishes modulo the other $P_j$.

Choose the least $\nu\ge H^2$ satisfying
$$
 \nu\equiv H^2\pmod K,\qquad \nu\equiv d^2\pmod q.
$$
The moduli are coprime, and $q<K/16$ gives
$$
 H^2\le\nu<H^2+qK<(K-H)^2.
$$

For a point in $\mathcal P_{\beta,\nu}$, one has $0\le X<K-H$. Modulo $P_i$, the equality $X^2\equiv\theta_i^2$ gives exactly one sign $\epsilon_i$ with $X\equiv\epsilon_i\theta_i$. Indeed $p_i$ cannot divide both $X-\theta_i$ and $X+\theta_i$, so its whole prescribed power divides one factor. Consequently $Y=\sum_i\epsilon_i\theta_i$ is congruent to $X$ modulo $K$. Since $|Y|\le H$ and $|X-Y|<K$, we have $Y=X$. The same prime-power argument modulo $q$ gives $X\equiv\pm d$, since $3\nmid d$. As $Y\equiv\sum_i\epsilon_i c_i\pmod q$ and $2C<q$, the signed sum is exactly $d$ or $-d$.

Conversely either signed sum produces $Y^2\equiv\nu\pmod\beta$ and $Y^2\le H^2\le\nu$. Thus
$$
 X=|Y|,\qquad Z=(\nu-Y^2)/\beta
$$
is a point. Negating all signs interchanges the two sums and preserves the point. Since $3\nmid Y$, exactly one orientation has positive $Y$, and the recovered signs in that orientation are unique. Choosing the orientation of signed sum $d$ gives the required inverse.

All bit lengths are polynomial. For an elementary bound on the primes used, let $M=16(m+2)^2$. The central binomial coefficient $\binom M{M/2}$ is at least $2^M/(M+1)$. In its prime valuation formula the contribution of each power of a prime is zero or one by subtraction of the two factorial valuations. Thus the entire factor from any one prime is at most $M$, so there are at least $(M-\log_2(M+1))/\log_2 M\ge m+2$ primes up to $M$. For the last estimate use $\log_2 M\le\sqrt M$ and $\log_2(M+1)\le M/2$. Trial division through this polynomial range suffices. Finally $P_i\le16mqp_i$, and the required congruence combinations use ordinary Euclidean division and Bézout identities. All choices and the recovery of signs therefore take polynomial time.

## 3. Two affine planes with exact witness counts

**Theorem 2.** For the parameters of the lemma, the accepting witnesses are in polynomial-time bijection with each of the following sets.

* All strictly positive integer points on the quartic graph
$$
 s=1-\big((u-1)^2+\beta(v-1)-\nu\big)^2 .
 \tag{2}
$$
* All signed integer points in the closed box $[-\nu-1,\nu+1]^3$ on the graph
$$
 s=(\nu+2)\big((u+\nu)^2+2\beta(v+\nu)-4\nu\big).
 \tag{3}
$$
This graph has degree two in the unknowns and total degree three including the parameters. Every integer point in the box lies strictly inside it.

Both hypersurfaces are smooth relative to $\mathbb Z[\beta,\nu]$ and are polynomially isomorphic over that ring to the affine plane. For every positive odd $\beta$ and positive $\nu$, the specified regions contain rational points on their respective graphs. Their integer nonemptiness problems are $\mathsf{NP}$-complete, and the two raw counts are $\mathsf{\#P}$-complete under parsimonious reductions.

**Proof.** In (2) a positive integer $s$ forces $s=1$ and the squared quantity to vanish. The correspondence with the parabola is
$$
 (X,Z)\longmapsto(X+1,Z+1,1).
$$
In (3) the only multiple of $\nu+2$ in the box interval is zero. Hence the parenthesis vanishes. Reduction modulo two forces $u+\nu$ even. Its square is then divisible by four, so $v+\nu$ is even by oddness of $\beta$. Both sums lie in $[-1,2\nu+1]$, whose even integers are exactly $0,2,\ldots,2\nu$. The two inverse maps are therefore
$$
 (u,v,s)\longmapsto\left(\frac{u+\nu}{2},\frac{v+\nu}{2}\right),
 \qquad
 (X,Z)\longmapsto(2X-\nu,2Z-\nu,0).
$$
Indeed every parabola point has $X\le\sqrt\nu\le\nu$ and $Z\le\nu$. These bounds prove the interior assertion and polynomial bit bounds in both cases. The same forward maps from the rational parabola point $(0,\nu/\beta)$ give the asserted rational points.

For either right-hand side $G(u,v)$, the triangular change $(u,v,s)\mapsto(u,v,s-G(u,v))$ takes the entire graph to the plane $s=0$ and has polynomial inverse. This change need not preserve the specified region. Counting is in $\mathsf{\#P}$ by the bit bounds and direct verification with unique signed encodings. The lemma supplies the parsimonious hardness for every polynomially balanced counting verifier, and the same reductions give decision hardness.

### Unambiguity and the source of the witness

For every $\mathsf{UP}$ verifier, its particular polynomial-time parameter family gives at most one point per instance in each stated region. This does not imply that arbitrary parameters give at most one point. For the positive graph the uniqueness on this family needs no external height cutoff. The parameters are obtained by polynomial-time substitution, not necessarily by polynomial expressions in the original input. This distinction matters for the direct single-fold representation problem in [Ganz, Remark 3.18](https://hexagonmath.org/pdf/2612.01309v1#page=27).

If two such verifiers have PV-provably equivalent existential statements, a point of either presentation supplies a witness for the other. Decode the point, apply the witnessed translation and encode the result in the second presentation. Unambiguity makes this correspondence invertible. On the disjoint union of the tagged presentations, use it in both directions and fix invalid codes. This gives a polynomial-time involution. The maps from the lemma are external mathematical reductions. No internal PV proof of their correctness is needed for this conclusion.

For either graph separately, the assertion that **every** such unambiguous family admits polynomial-time point selection on yes-instances from the instance alone is equivalent to $\mathsf P=\mathsf{UP}$. Selection followed by verification decides the original language. Conversely, for a fixed family the language asking whether there is a valid point with a specified code bit equal to one is in $\mathsf{UP}$. Under the equality it can be decided for all polynomially many bits of a marked, padded code. This reconstructs the point on yes-instances.

The two constructions have different logical strengths. Section 1 gives a provable section under (1), with no upper bound on the size of roots it can normalize. Sections 2–3 give bijections on the full specified arithmetic sets, without (1).
