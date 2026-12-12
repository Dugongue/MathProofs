# Zero pairs over finite extensions at the second triangle boundary

**Research draft.** Let $k=\mathbb F_q$ and take trilinear forms on distinguished spaces $X,Y,Z$ of dimensions
$$
                    a\le b,\qquad c=a+b-2 .
$$
We give a deterministic source test and list every isomorphism to any target upon acceptance. The class is invariant over $k$ and has decline probability $O((\log a)^3/\sqrt a)$ for uniform sources as $a\to\infty$, uniformly for all $q$ and all $b\ge a$. The bit cost is
$$
                   2^{O(c)}q^{O(\sqrt a/(\log a)^2)}
$$
in standard field coordinates. This is $q^{o(c)}$ whenever $q\to\infty$. The result strengthens the positive-density estimate at margin two in [the rectangular cycle paper](CycleExtension.md).

The equality $c=(a-1)+(b-1)$ permits a square equation system for a single pair of points. We exploit its conjugate solutions using the method of [Frobenius orbits of six-cycles](CycleRefinements.md). The incidence and tangent counts here simplify because there is only one type of edge.

## 1. The configurations

Write $F$ for coordinatewise $q$-powering over an algebraic closure $K$. For large $a$ take
$$
           u=\lceil20\log_2 a\rceil,\qquad
           v=\lfloor\sqrt a/(\log a)^2\rfloor
$$
using natural logarithms without a subscript. Below an absolute cutoff the test can decline. For $u\le m\le v$ consider a pair of projective lines $[x],[y]$ over $E=\mathbb F_{q^m}$, with independent conjugates $x_i=F^ix$, $y_i=F^iy$ within each space for $0\le i<m$. Require
$$
                            A(x,y,-)=0 .
                            \tag{1}
$$
This gives $m$ equations of vector type by conjugation. Require a simple zero in the two projective spaces, injectivity of the full $X$ pencil, and the linear test below. Call such orbits good. Each good orbit has exactly $m$ descriptions. Simplicity implies that at a marked $X$ line the only $Y$ kernel line is its marked partner. Otherwise varying the second argument along the kernel gives a nonzero tangent solution. Likewise for a marked $Y$ line. Distinct good orbits consequently share no line.

For joint estimates take ordered families of orbits giving $p$ conjugate pairs in all. Suppose the marked lists are jointly independent within each space. In geometric bases beginning with the marked vectors, (1) kills $p$ disjoint lines of $c$ coordinates. These equations cost $pc$ conditions over $k$. Indeed the full family is Frobenius-stable, so in ground coordinates its reduced row echelon matrix is fixed by Frobenius. The same principle applies to additional stable systems of linear tests on $A$. The marked spans admit complementary spaces with rational bases since they too are stable. The conjugate columns of a representative have the same span as the coefficient columns obtained by expanding it in a $k$-basis of its extension, by the invertible matrix of distinct embeddings.

## 2. Conditional simplicity

Given all independent incidences, for one orbit take projective variations $s,t$ over $E$ modulo $Ex,Ey$ respectively. A nonzero tangent solution over $K$ implies one over $E$ by matrix rank. Its equation is
$$
                       A(s,y,-)+A(x,t,-)=0 .
$$
Take this and all its conjugates. If $s$ has nonzero projection outside the joint marked span, the $m$ coefficient tensors are independent modulo the forced edges, by projection onto that complement and independence of the $y_i$. The same holds with the roles exchanged if $t$ has nonzero external projection. Thus the cost is $mc$ equations. There are at most $q^{mc}/(q^m-1)$ variation pairs up to simultaneous extension scaling. The total probability for this case is at most $1/(q^m-1)$.

If both variations are internal, there are at most $q^{2m(p-1)}$ choices since the marked spaces descend. A nonzero pair gives at least one fresh coefficient tensor modulo the original matching. In marked coordinates the two variations use disjoint off-diagonal positions, none forced by the matching. This gives at least $c$ fresh equations even before counting the other conjugates. The conditional failure bound for this orbit is therefore
$$
                        O(q^{-m})+q^{-c+O(p^2)} .
$$

## 3. A rational linear test

Write $M_i=A(x_i,-,-):Y_K\to Z_K^*$. Test whether the only solution over $k$ to
$$
                    P M_i=M_i Q\quad(0\le i<m),\qquad Qy=0
                    \tag{2}
$$
is zero, where $P,Q$ are ground endomorphisms of $Z^*,Y$. Expand all extension equations in a ground basis. This is independent of all representative choices and the starting index, since $Q$ is rational.

A sufficient condition is that for every rational pair $0\ne U\subseteq Y$, $V\subsetneq Z^*$ with all $M_i U_K\subseteq V_K$ we have $\dim V/c>\dim U/b$. Indeed the images then span the range in the sense that no proper rational space contains them all. If $Q=0$ this forces $P=0$ by taking its kernel. Otherwise $Q$ is nonzero singular. The image pair rules out $P=0$ and the kernel pair rules out invertible $P$. Adding the strict inequalities for those two pairs now gives a contradiction.

For $l=\dim U$ and $j=c-\dim V$ a violation has $b-l\le bj/c$. There are at most $16q^{l(b-l)+j(c-j)}$ rational pairs. The exponent is at most $(b/c+c/b)lj\le(5/2)lj$. Under the incidence conditions each slice $M_i$ has just one killed column, namely $y_i$. The total cost of containment on the $m$ slices is at least $(m-1)lj$, since at most $l$ of the marked columns lie in $U_K$. These ranks add in geometric coordinates and descend because the pair is rational and we use the whole orbit. Since $lj\ge b-1$ and $m\ge u$, summing gives failure at most $q^{-b}$ for large $a$. Full pencil noninjectivity costs at most $q^{a-bc+pc}$ by dividing its unconditional bound by the incidence probability.

## 4. Probability of finding an orbit

Let $W$ count good orbits, $H=\sum_{m=u}^v 1/m$, and $h_0=\lceil12\log a\rceil$. Consider a list of $h\le h_0$ degrees $m_i$ in this interval, so $p=\sum m_i=O(\sqrt a/\log a)$. Count ordered tuples of distinct good orbits with those degrees.

For jointly independent lists the contribution is
$$
          \frac{1+O(pq^{-u})+O(q^{-a+O(p^2)})}{\prod_i m_i}.
$$
Indeed before imposing joint independence the projective point counts multiply to $q^{pc}(1+O(pq^{-u}))$. The independence restriction discards a fraction $O(q^{-a+p})$ by exposing uniform ground coefficient columns, conditioning each extension representative to be nonzero. Now apply the incidence probability and the union bound from §§2–3 and divide by the numbers of descriptions.

Suppose the joint ranks are $r,s$, at least one strictly less than $p$. The representative count is bounded by $q^{ar+bs+O(p^2)}$ by counting ground coefficient columns of these ranks. The edge tensors span dimension $z\ge\max(r,s)$, strictly above either rank that is less than $p$. Indeed take a basis among the first factors. A further edge in the span of these basis edges would, by contraction against a dual basis vector, have its second factor proportional to one already present. Distinctness forbids this. Apply the same reasoning to the second factors. Thus
$$
               cz-ar-bs=a(z-r)+b(z-s)-2z\ge a-2p.
$$
Since (1) costs $cz$ independent conditions, dependent tuples contribute at most $q^{-a+O(p^2)}$.

Summing over the at most $v^h$ degree lists and dividing by $h!$ gives
$$
              \mathbb E\binom Wh
                    =\frac{H^h}{h!}(1+O(a^{-18}))+O(q^{-a/2}).
$$
The consecutive Bonferroni bounds through orders $h_0-1,h_0$ enclose the probability of no good orbit. Since $H\le\log a$, the alternating-series error is at most $(eH/h_0)^{h_0}=O(a^{-10})$. The sum of the other errors is $O(a^{-18}e^H+h_0 q^{-a/2})$. Consequently the decline probability is asymptotic to $e^{-H}\sim u/v$.

## 5. Comparison

Fix one coordinate at each point to one in turn. Equation (1) has $c$ quadratic scalar equations in $c$ affine coordinates. Use [simple-root enumeration, §4](../TensorCyclesAndSearch/NextSelection.md) on all charts. For each degree in range, construct a common field model by exhaustive irreducibility testing and split the rational points over that field by testing coordinates for equality with each scalar, after filtering by $F^m$. These steps take $2^{O(c)}q^{O(v)}$ time. Require all the stated conditions. Accept exactly when the source supplies a good orbit.

For each pair of good ordered descriptions of the same degree try all actual representatives of just the two initial lines on each side over the common field, using their conjugates for the other lines. Solve over $k$ for $P,Q$ with $P M_i=M'_iQ$ and $Qy=y'$. Keep unique invertible solutions. If a transporter matches these representatives, composition with its inverse makes the difference of any two solutions satisfy (2), proving uniqueness. Use target pencil injectivity to solve for the remaining map $f$ from $P A(x,-,-)=B(fx,-,-)Q$ for all $x$. Verify the triple $(f,Q,P^{-\mathsf T})$ and remove duplicates. Every ground transporter respects conjugation and hence appears in these trials. The number of chart pairs, degree tests and extension scalar trials fits the asserted time. This proves the theorem. $\square$
