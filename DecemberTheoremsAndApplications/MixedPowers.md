# Mixed power predicates, polynomial images and local tests

**Context.** This extends the decision argument for simply branched rational images to high powers, other polynomial maps and simultaneous real and nonarchimedean tests. For the geometry compare [Pakovich, §2](https://arxiv.org/pdf/2107.05963) and [*Lower bounds for genera of fiber products*](https://arxiv.org/abs/2201.08231). Enumeration uses the claimed [OpenAI Vojta Theorem A](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/paper.pdf). The fourth-moment application uses the computable curve bounds derived in *Computing a uniform bound for rational points in a family*. These are informal consequences. No novelty or performance guarantee is intended.

## The language and conclusions

Work on $\mathbb P^1(K)$ for a given number field $K$. Name all points and all unary Möbius maps over $K$. Write $S_F=F(\mathbb P^1(K))$ for a rational function. A branch value is simple if its geometric fiber has exactly one ramification point and that point has index two.

1. **Mixed powers.** The full first-order theory with equality, the named points and maps, and predicates $S_{t^k}$ for every $k\ge4$ admits effective quantifier elimination. For example one can analyze Boolean combinations of tests that $(at+b)/(ct+d)$ is a fourth, fifth or seventh power, including negations and repeated centers. To require finite values exclude the pole.
2. **Additional rational images.** One can simultaneously name all $S_F$ where $\deg F\ge5$ and all but at most one branch value are simple. Also allow degree four when all branch values are simple. This includes polynomials of degree at least five with simple critical points and distinct finite critical values.
3. **Local tests.** In the same theory allow unary predicates on affine points given by $P(t)>0$ at specified real embeddings and $v(P(t))\ge v(Q(t))$ at specified finite places for polynomials over $K$, with $v(0)=+\infty$. Declare these tests false at infinity. The formula can use any finite number of places. The theory still admits effective quantifier elimination. For any unary definable set the algorithm decides finiteness and lists all elements when finite.
4. **A broader fourth-moment result.** For any polynomial $P\in K[t]$ of degree $m\ge4$, the additive $\Lambda(4)$ constant of $P(K)$ is computably bounded in terms of $m$ and $[K: \mathbb Q]$ alone. There is no critical-point restriction in this application.

The signature allows arbitrary quantifier alternation, but all named maps and predicates have one argument. In particular it cannot freely form $x+y$ from two variables.

## Finite intersections from curve geometry

Call the maps in item 2 the second class. Applying a Möbius transformation to the output preserves the class. For powers also permit output Möbius transformations. Membership at a named point is decidable by univariate factorization and checking infinity.

For $F,G$ of degrees $m,n$ consider the projective curve $D$ given by $F(x)=G(y)$. Over a value $z$, let the lists of ramification indices be $(e_i)_{i=1}^a,(f_j)_{j=1}^b$, including unramified points. Locally a pair gives $u^{e_i}=v^{f_j}$. It has $\gcd(e_i,f_j)$ branches of index $\operatorname{lcm}(e_i,f_j)$ over $z$, by dividing both exponents by their gcd. When $D$ is geometrically irreducible the normalization has genus
$$
g=(m-1)(n-1)-\sum_z L_z,\qquad
2L_z=mn-na-mb+\sum_{i,j}\gcd(e_i,f_j).
$$
Indeed the degree-$mn$ cover contributes $mn-\sum_{i,j}\gcd(e_i,f_j)$ to Riemann–Hurwitz at $z$. Subtract this from $n(m-a)+m(n-b)$ and sum, using total ramification $2m-2,2n-2$ on the two lines. Only shared branch values contribute. Substitution gives the following estimates.

- For two simple values $L_z=1$.
- When the second value is simple, $L_z=\sum_i\lfloor e_i/2\rfloor\le\min(m-a,\lfloor m/2\rfloor)$.
- In general $2L_z\le\min(n(m-a),m(n-b))$, since the gcd sum is at most both $mb$ and $na$.

**Two maps in the second class.** Their monodromy groups are full symmetric groups. Loops around the simple branch values give transpositions. A loop around the one possible exception is determined by the product relation among branch loops. The transpositions therefore generate a transitive group, hence the full symmetric group.

The joint monodromy projects onto both factors. A nontrivial projection kernel acts transitively on the other sheets by normality and primitivity. This makes the joint action transitive on pairs, hence $D$ irreducible. Otherwise the joint group is the graph of an isomorphism and $m=n$. Branch sets then coincide. At least one shared value is simple for both covers, since each has at least $m-1$ simple values and there are at most two possible exceptions. Thus the isomorphism preserves transpositions. It comes from relabeling the letters, since the transpositions through a fixed letter are the stars among pairwise incident edges of the complete graph. For four letters the three-edge stars generate a group of order $24$ whereas triangles generate one of order $6$. For more letters a family of $m-1$ pairwise incident edges is necessarily a star. The corresponding sheets give a component of bidegree $(1,1)$, the graph of a Möbius map $\mu$ with $F=G\circ\mu$. Triviality of the centralizer of the full symmetric group gives uniqueness. Thus the graph descends to $K$ and the images coincide. Solve the coefficient identities with nonvanishing determinant over $\overline K$ to detect this case.

Assume irreducibility and $m\le n$. When both maps have a nonsimple value at the same $z$, put $E=m-a$ there. All other losses total at most $2m-2-E$. Thus
$$
g\ge(m-1)(n-1)-nE/2-(2m-2-E)\ge(m-1)(n-4)/2\ge2,
$$
using $E\le m-1$ and $m,n\ge5$. Otherwise, except possibly at the second map’s nonsimple value, the losses sum to at most $2m-2$. At that possible exception add at most $\lfloor n/2\rfloor$ since the first map is then simple or unramified. Hence $g\ge(m-1)(n-3)-\lfloor n/2\rfloor\ge2$ for $n\ge5$. When both degrees are four all values are simple or unramified, so $g\ge9-6=3$.

**One map in the second class and one power.** Write $m$ for the former degree and $n$ for the power. The latter has just two branch values. An unmatched simple value of the first map gives a transposition in the kernel acting on its sheets. This yields transitivity as before. For $m\ge5$ losses total at most $n(m-1)/2+\lfloor n/2\rfloor$, giving
$$
g\ge(m-1)(n/2-1)-\lfloor n/2\rfloor\ge2.
$$
For $m=4$ both losses are at most $\lfloor n/2\rfloor$, again giving genus at least two.

**Two powers with distinct unordered branch pairs.** A loop around an unmatched value gives a full cycle acting on just one factor, hence joint transitivity. At most one value is shared. For $m\le n$ the genus is at least $(m-1)(n-1)-n(m-1)/2=(m-1)(n/2-1)\ge3$.

In each irreducible case enumerate rational points on the smooth normalization using Theorem A. Use its globally generated big canonical bundle on both sides with empty divisor, tolerance $1/2$ and a prescribed integer constant below minus the logarithmic root discriminant of $K$. The nonnegative canonical height forces every rational point into the computed proper closed set. Compute its rational points and include singular rational pairs of the original curve separately, since the branches above a rational singularity need not be rational. Projecting gives the complete finite intersection.

## Coincident power branch pairs

Send the common pair to $0,\infty$ by one coordinate $z$. Both branch points of a transformed power are rational. Check these two points separately. On $K^\times$ the predicates become $z\in a(K^\times)^m$, since an automorphism preserving $\{0,\infty\}$ multiplies by a constant or inverts and multiplies.

Intersect two positive cosets with data $(a,m),(b,n)$. Put $g=\gcd(m,n)$ and $\ell=\operatorname{lcm}(m,n)$. Compatibility is equivalent to $b/a=c^g$ in $K^\times$. Necessity follows by taking a quotient. For sufficiency take $um+vn=g$. Then $a c^{um}=b c^{-vn}$ lies in both cosets. The intersection subgroup is exactly $(K^\times)^\ell$. Indeed, if $x=y^m=w^n$ and $r(m/g)+s(n/g)=1$, then
$$
x=x^{r m/g}x^{s n/g}=(w^r y^s)^\ell.
$$
The reverse inclusion is immediate. Thus the intersection is empty or one computable coset. Iterate for all positive constraints.

For an exclusion $z\notin b(K^\times)^n$ and remaining positive coset $a(K^\times)^M$, if $n\mid M$ the exclusion either removes the whole coset or is redundant according as $a/b$ is an $n$th power or not. For all remaining $n\nmid M$ choose one fresh finite place outside the local conditions and the support of all constants. Write $z=a t^M$ and prescribe valuation one for $t$ there. The valuation of $z/b$ is $M$, preventing it from being an $n$th power. This open condition can be imposed together with finitely many nonempty open conditions on $t$ elsewhere by [weak approximation](https://math.berkeley.edu/~apaulin/NumberTheoryNotes.pdf#page=48).

## Local and logical steps

Consider a conjunction of unary literals. Process finite allowed sets directly and set aside finitely many excluded points. Test any isolated exceptional values separately. Two positive image predicates giving a finite intersection reduce the problem to direct testing. Otherwise combine the positive predicates into a single second-class image, a single power coset in its coordinate, or no image requirement. An identical negative predicate makes the conjunction impossible. Different negative image predicates remove only finitely many candidates when a positive image is present, apart from the coincident branch pair handled above.

With a positive image the remaining parameterization takes the form $x=R(t)$ where $R$ is a nonconstant rational function over $K$. For a power coset this is the inverse coordinate evaluated at $a t^M$. Pull each local condition back to $t$. Test infinity, poles and $K$-rational zeros of all nonzero defining polynomials separately. Identically zero polynomials are treated by the stated conventions. Elsewhere the conditions define open sets. At a real embedding test nonemptiness by root isolation and signs on intervals. At a finite place use the two compact unit-ball charts of the projective line. Near each root $\alpha$ a polynomial valuation on a punctured ball has the form $c+e\,v(t-\alpha)$ by factoring out the root and bounding variation of the remaining unit. Comparisons reduce to integer inequalities.

These finite-place tests are effective. For instance, split the polynomials over a number field and choose a prime above the specified one. A root belongs to the base completion exactly when fixed by the decomposition group there. Separate the local roots by disjoint computable balls. Taylor coefficients give radii on which the remaining nonvanishing factors have constant valuation. On the compact complement subdivide into residue balls until every valuation is certified constant by strict domination of the center value over all Taylor error terms. This terminates by compactness and absence of roots there. The punctured root balls require only the integer inequalities above. Irrational local roots themselves cannot supply global $t$.

If all remaining local conditions have nonempty opens at each place, weak approximation gives infinitely many $t$, including any fresh-place requirements. Finite-to-one maps preserve infinitude, and finite exclusions leave infinitely many candidates. Otherwise only the separately tested exceptional points can work.

If there is no positive image predicate, perform the local analysis directly on $x$. For nonempty opens at every place, choose a translate $R(t)=F_0(t)+b$ of the simple quartic $F_0=(t^4+t+1)/(t^3+2)$ such that $R(0)=1/2+b$ meets all these opens. The discriminant of $t^4+t+1-u(t^3+2)$ in $t$ is $-108u^6+108u^5-27u^4-1264u^3+2298u^2-1344u+229$, coprime to its derivative, confirming six distinct branch values. Weak approximation gives infinitely many $b$. Avoid the finitely many translations causing equality with a forbidden second-class image. Indeed two such translations for one forbidden image would give a nonzero translation preserving the finite branch set of $F_0$ by the graph criterion, impossible in characteristic zero. Search can test equality by that criterion. Now every forbidden image meets $S_R$ in a finite set, and continuity and weak approximation on $t$ give infinitely many remaining candidates.

To eliminate a quantifier write the matrix in disjunctive normal form. In a conjunction an equality of a Möbius term in $x$ with a term independent of $x$ permits substitution. A same-variable equality is tautological or a finite fixed-point test. In their absence the only links between the quantified variable and others are finitely many excluded point values depending on other variables. An infinite unary solution set survives those exclusions for every assignment. For a finite set, substitute all computed points in a finite disjunction. This eliminates one existential quantifier. Negation and iteration prove items 1–3.

## Arbitrary polynomial images

For item 4 let $\mathcal B$ be the set of finite critical values of $P$, of size at most $m-1$. If $u\notin\mathcal B-\mathcal B$, the degree-$m$ maps $P$ and $P+u$ have disjoint finite branch sets. Their joint monodromy is transitive on pairs since loops around finite branch values generate each monodromy separately and act trivially on the other sheets. Only infinity contributes to the genus loss, with a single index $m$ on either side. Hence the normalization of $P(x)=P(y)+u$ has genus $(m-1)(m-2)/2\ge3$ and there are no affine singularities. Thus at most $B([K: \mathbb Q],(m-1)(m-2)/2)$ ordered pairs of values of $P$ have difference $u$.

For finitely supported weights $w$ on $P(K)$ and each exceptional $u$, the correlation $\sum_{a-b=u}w_a\overline{w_b}$ has modulus at most $\sum|w_a|^2$ by Cauchy–Schwarz. Elsewhere bound its square by the representation cap times $\sum_{a-b=u}|w_aw_b|^2$. Summing gives
$$
\sum_u\left|\sum_{a-b=u}w_a\overline{w_b}\right|^2\le
\left((m-1)^2+B([K: \mathbb Q],(m-1)(m-2)/2)\right)
\left(\sum_a|w_a|^2\right)^2.
$$
This is the claimed $\Lambda(4)$ estimate by character orthogonality. In particular it covers any rational or integral fourth powers with a constant independent of frequency cutoff. The assertion allows exceptional shifts for general polynomials. $\square$
