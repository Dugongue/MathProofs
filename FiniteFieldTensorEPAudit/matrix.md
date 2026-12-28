# From source order to a positive count, with no target group code

This is a replacement proof of the last step in [the original EP argument](../PowerOfTwoWitnessesForFiniteFieldTensorIsomorphism/matrix.md). It uses neither the previous unrestricted SPP theorem nor a simultaneous comparison of decorated source and target groups. The distinction between a signed sum zero and the absence of witnesses of both signs is important here.

## 1. The precise counting interface

A signed record is a polynomial length binary word accepted by a deterministic polynomial-time predicate with a sign. An integer weight of polynomial bit length means one sign and an extra index in the half-open range from zero to the absolute value. This convention applies also to negative weights and to zero. Factorizations used on records have one complete sorted transcript by multiplication and primality. Require one representation of unused bits and clock the entire verification on malformed words.

Let $H$ be a subgroup of a known ambient group of order $N$, and let $X$ be empty or a translate of $H$. Suppose $N$ is computable in polynomial time with polynomial bit length. Write $h=|H|$. Take $N>1$ and let $\mathcal P$ consist of its prime divisors, adjoining 2 if absent. Let $t=|\mathcal P|$ and $s$ be the binary length of $N$. We require two interfaces.

1. **Source.** A signed polynomial range score has highest occupied row of signed mass one, reporting $h$ on every record in that row. Every accepted record reports a positive divisor of $N$. The score calculation is independent of $X$.
2. **Prime records.** For $\ell\in\mathcal P$ there is an unsigned count $c_{\ell,j}$ at each $0\le j\le s$. There are no records for any $j$ when $X$ is empty, and none with $j>v_\ell(h)$. When $X$ is nonempty,
$$
                    c_{\ell,v_\ell(h)}=(h/\ell^{v_\ell(h)})^2 .
$$
There is no lower row requirement besides the length bound and absence on negatives.

The [order proof](counting.md) supplies the first interface. We verify the second below. We prove that these two interfaces imply a power-of-$b$ verifier for any supplied binary $b\ge2$. For a trivial ambient group use the direct comparison in the tensor model.

## 2. Obtaining the prime records

Use the [prime subgroup audit](structure.md) and the [scalar section audit](circuits.md). For each $\ell$ and each represented subgroup $R\le H$ of order $\ell^j$ attach independent decorations counted by
$$
                     |X|/|R|,\qquad |N_H(R)|/|R|.
$$
The codes must contain each Sylow subgroup exactly once. At the characteristic and at primes at most the total dimension this follows from the canonical subgroup and multiplication orbit tests. For larger nondefining primes every $\ell$-subgroup is abelian. A nonlinear irreducible constituent of an $\ell$-group in this characteristic would already have dimension at least $\ell$, by the cyclic splitting argument of the subgroup codes. The following is the full calculation for this case.

Guess a commutative reduced unital algebra $A$ of vertexwise matrices by its echelon basis. Write $L=H\cap A^\times$ and let $R$ be its $\ell$-part. Recover $|L|$ by the ungraded section test. Require $|R|=\ell^j$ and $A=k[R]$. The latter test asks for a strict drop of the $\ell$-part of $|L|$ in each maximal proper unital subalgebra. In a product of fields any proper subalgebra restricts one projection to a proper subfield or identifies two isomorphic projections, because each surjection to a field uses one factor of the subalgebra. It suffices to test these polynomially many restrictions and identifications. Equality of orders at $\ell$ is equivalent to containing $R$ by abelianness of $L$. Conversely, for any Sylow subgroup of $H$, its span is commutative reduced by simultaneous diagonalization and cannot enlarge the primary part inside $H$. The span is uniquely forced.

For $X$ use one echelon code per subspace $gA$ meeting $X$ in an invertible matrix. From each primitive idempotent $e$ take the first basis vector $v_e$ of that subspace with $v_e e\ne0$ and form $r=\sum_e v_e e$. For a genuine translate $g^{-1}r$ is a unit of $A$ by inspection in every field factor. Check invertibility, equality of subspaces with $rA$ and feasibility in $rA^\times$ by the section test. If $g,g'\in X$ then they give the same subspace exactly when $g^{-1}g'\in L$. Therefore use $|L|/|R|$ tags for each subspace. For the other decoration replace $X$ by $H$ and require $rAr^{-1}=A$. Normalizing $R$ implies this equation by the span condition, and the reverse implication inside $H$ follows because $R$ is characteristic in $L$. The test is constant on the translate. Also $L\le N_H(R)$. This proves the two decoration formulas and the support condition.

For a Sylow subgroup $R$ the conjugacy count cancels the unknown normalizer order. On a positive input the sum at the highest prime row is
$$
           [H:N_H(R)]\,\frac{h}{|R|}\,\frac{|N_H(R)|}{|R|}
                         =(h/|R|)^2 .
$$
This includes primes absent from $h$, where the trivial subgroup gives the two counts $h,h$.

## 3. A supported signed count by a second use of Bézout

Write $u_i$ for the signed mass of the source records at score $i$. For any polynomial-bit statistic $g$ of the reported divisor, including one evaluated with uniquely checked factorizations, let $v_i(g)$ be the same mass weighted by $g$ at that divisor. Then
$$
                 \mathcal S(g)=\sum_i v_i(g)\prod_{k>i}(1-u_k)=g(h).
$$
The highest occupied row has signed mass one and all its records report $h$. The factor for that row kills every lower summand and the higher rows are empty. Each product expands by choosing a term independently in each factor. Its word length is polynomial even with many canceling words. No test of emptiness is needed.

For each divisor $d\mid N$ put
$$
             w_\ell(d)=(d/\ell^{v_\ell(d)})^2 .
$$
These integers have gcd one. Any common prime must divide $d$, and the entry indexed by that prime omits it. This also works for $d=1$ and for just one ambient prime. Fix a deterministic extended Euclidean calculation of coefficients $z_\ell(d)$ such that
$$
                    \sum_{\ell\in\mathcal P} z_\ell(d) w_\ell(d)=1.
$$
Their bit lengths are polynomial. In the successive two-term calculation each step multiplies earlier coefficients by numbers of $O(s)$ bits and there are at most $s+1$ steps.

For a polynomial-bit statistic $B$ as above use the signed sum
$$
 \mathcal T(B)=
 \sum_{\ell\in\mathcal P}\sum_{j=0}^s c_{\ell,j}
       \mathcal S\!\left(d\mapsto
                B(d)z_\ell(d)[v_\ell(d)=j]\right).
$$
Every term contains an actual unsigned prime record. Thus on a negative input **both signs have empty support**. On a positive input only the correct prime rows contribute to the sum, which equals $B(h)$ by the displayed gcd calculation. The prime records are never complemented here. In particular this proves a supported decision gap directly with $B=1$.

This step would fail if we replaced $c_{\ell,j}$ by a count of all comparisons alone. For example if $h$ has two distinct prime divisors, summing multiples of $h$ cannot give one. Removing each primary part separately before forming the signed combination is essential.

## 4. The unsigned scale

We reproduce the relevant argument of [Power counts and witness separation, Section 3](../PowerCountsAndWitnessSeparation/structure.md) to check every multiplicity. Combine one unsigned record for each prime, put $d=\prod_{\ell}\ell^{j_\ell}$ and score by $\Omega(d)=\sum_\ell j_\ell$. The product divides $h$. On positives the highest score is $\Omega(h)$ and it forces the unique valuation vector. Its mass before adding tags is
$$
              \prod_\ell w_\ell(h)=h^{2(t-1)} .
$$
The factorization of $N$ can be included once per combined record. Set $D=N^{2s}$. Give a record $D/d^{2(t-1)}$ tags at every score, an integer since $t-1\le s$. This makes the highest row have exactly $D$ words. The other rows may have more. On negatives no row has a word.

Let $c_i$ count combined words of score $i$ after padding to a fixed polynomial binary length $m$ known independently of the factorization. Start with a one-element domain and no accepted words, $U_{-1}=1,F_{-1}=0$. For $0\le i\le s$ set
$$
 U_i=D b^{m+1} U_{i-1},\qquad
 F_i=D F_{i-1}+c_i(U_{i-1}-F_{i-1}).
$$
A domain element adds one tag in $[0,D)$ and $m+1$ base-$b$ digits to a shorter domain element. Accept either all zero digits with the shorter element accepted, or first digit one, tag zero, remaining digits a binary score-$i$ word and the shorter element rejected. Verify every domain constraint before complementing. The test calls the shorter predicate only once. The highest occupied row $i_*$ gives $F_{i_*}=DU_{i_*-1}$ independently of all earlier counts. Later rows multiply by $D$. Hence $f=F_s$ vanishes on negatives and on positives is
$$
     Q b^{e(h)},\qquad Q=D^{s+1},\qquad e(d)=(m+1)\Omega(d),
                    \qquad e(h)\le L=(m+1)s .
$$

## 5. Removing the scale without interpolation

A second short use of the source score dispenses with the polynomial interpolation in the original proof. Write
$$
 a_+-a_-=\mathcal T(d\mapsto b^{e(d)}),\qquad
 z=\mathcal S(d\mapsto b^{L-e(d)}),\qquad K=Q b^L.
$$
The two $a$ counts are unsigned and vanish individually on negatives. On positives $fz=K$. The upper bound $L$ is valid on every source record because its divisor divides $N$. Form $za_-=u-v$ with $u,v$ unsigned counts using independent records and the prescribed signs.

Choose $T$ equal to a binary witness length bound for $u$ with canonical padding, plus the bit length of $Q$ plus two. Write $b^T=CQ+r$ with $0\le r<Q$. Then $C$ exceeds the entire padded binary domain of $u$. The choice is acyclic since $u$ was defined without $T$. The final verifier counts
$$
                   r a_+ +(K-r)a_- + f\big((C-u)+v\big).
$$
All coefficients are nonnegative. The complement $C-u$ is implemented on $[0,C)$ by rejecting just the successful words of $u$ embedded there. Unused indices count. Disjoint tags give the three summands. On negatives they vanish separately. On positives their sum is
$$
        r(a_+-a_-)+Cf+(K-fz)a_-=(r+CQ)b^{e(h)}=b^{T+e(h)} .
$$
In particular $b=2$ gives EP. The proof takes no quotient of a witness count and uses no closure of EP under oracle access. The factorization and all field choices are verified within the binary words. The prime interface and source lemma use different witnesses and may have unrelated maximum scores. $\square$
