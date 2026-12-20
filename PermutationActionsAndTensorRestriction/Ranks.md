# Integral restriction to a binary tensor at geometric rank four

## 1. Statement

Let $S$ be an integral trilinear form on three free lattices $X,Y,Z$ of finite rank. Let $T$ be any integral $2\times2\times2$ array. We ask for six integral vectors satisfying
$$
 S(x_i,y_j,z_k)=T_{ijk},\qquad 1\le i,j,k\le2.
 \tag{1}
$$
The geometric rank $g$ is the codimension, over $\overline{\mathbb Q}$, of $\beta(x,y)=0$ where $\beta(x,y)=S(x,y,-)$. By taking fibres over $x$ this is the minimum of the codimension of a nonempty slice rank stratum plus its rank. In particular it is symmetric in the modes.

**Theorem.** For $g\ge4$ the integral decision problem (1) is soluble by an algorithm. This includes $4\times4\times4$ inputs at geometric rank four, even for the target
$$
 W=e_{112}+e_{121}+e_{211}.
$$
For concise $T$ there are at most two tests. A positive answer means that at least one test passes at every prime.

1. There is an integral local solution at which the differential of the eight entries in (1) is surjective over $\mathbb Q_p$.
2. Only for $g=4$ and $T$ rationally equivalent to $W$, there may be a distinguished triple of rational subspaces as defined in §7. In this test, after normalizing the target to a multiple of $W$, one requires an integral local solution with $x_2\in V_X$, $y_2\in V_Y$, $z_2\in V_Z$ and the lattice conditions induced by the normalization.

Each test requires only finitely many primes. On either successful test one may approximate any finite selection of local solutions of that test to arbitrary finite precisions by one integral solution. Concise means that each of the three flattening ranks is two. If a concise target is outside the rational orbit of $W$, the ordinary local criterion holds. The same is true for all concise targets at $g>4$.

**Corollary.** The decision result holds over every unital subring of $\mathbb Q$ with decidable membership, allowing coefficients in that ring. For concise targets this includes arbitrary prescribed congruences on the six vectors. The algorithm is uniform given the membership procedure.

The critical case has just one rectangle determinant. Avoiding the simultaneous zeros of coprime minors cannot make this determinant primitive. We instead arrange a single new prime factor and control the square class of the unique relation at that prime. One branch uses quadratic reciprocity and the other the real place in Hilbert reciprocity. The theorem makes no assertion of a polynomial running time.

Quotient each input lattice by the kernel in its mode. These quotients are free and the projections split, so discarded coordinates can be restored independently, including approximation. Hence all input modes may be taken concise. Their ranks are at least $g$.

## 2. Integral avoidance

We will use the following elementary rule. Suppose a finite list of integral polynomials has common zero set of codimension at least two over $\overline{\mathbb Q}$, possibly empty. Let $E$ be a finite set of primes. Suppose that at every $p\notin E$ the list admits some nonzero evaluation modulo $p$. Then one can choose an integral argument in any specified nonempty open balls in the $\mathbb Z_p$ coordinates at $E$, avoiding the common zeros modulo every $p\notin E$. One may simultaneously meet any nonempty rational Zariski open condition.

Indeed choose an integral direction on which the highest homogeneous part of a nonconstant list member is nonzero. Enlarge $E$ temporarily by primes dividing this value and primes at most the degree, prescribing good residues at the added primes. A general translate of the chosen line misses the common zero set even over the algebraic closure, by dimension. Choose an integral base point with this property, meeting the open condition and the required congruences, using Zariski density of every full lattice translate. On the line a Bézout identity over $\mathbb Q$ gives an integer combination with polynomial coefficients equal to a nonzero integer. For each of its prime divisors outside the enlarged set the selected member has some nonzero value by its leading coefficient and degree. Choose the line parameter by Chinese remaindering, keeping the initial congruences and avoiding finitely many additional values for the open condition. A nonzero constant member instead leaves only its prime divisors to consider.

## 3. Free rectangles and regular approximation

Write $P$ for the matrix with four columns $\beta(x_i,y_j)$ in lexicographic order. A rectangle is free when $\operatorname{rank}P=4$. For fixed first two lists the equations on each $z_k$ are linear with coefficient matrix $P^t$.

If $\dim Z\ge5$, the nonfree locus has codimension at least two. Indeed fix a projective relation on the four columns. A rank-one relation imposes $\beta(x',y')=0$ on surjective combinations, costing at least four dimensions, with two parameters for the relation. For a rank-two relation use bases in which it reads $\beta(x_1,y_1)+\beta(x_2,y_2)=0$. If the linear map in the second list has rank $s\le3$, each first vector has slice rank at most $s$. Thus the total cost is at least $2(4-s)+s\ge5$. For $s=4$ the locus in the first list has positive codimension. Otherwise two generic slice images, each of dimension at least four, would span only four dimensions, so the images for a dense set would be contained in a fixed four-space, contradicting conciseness. For $s\ge5$ the second list suffices. Subtracting three parameters gives the claim.

Place a largest support last. If it has dimension four, all three dimensions equal four. The preceding count still gives codimension at least one for nonfree rectangles. In particular $D=\det P$ is a nonzero polynomial.

**Local claim.** For every concise $T$, a regular solution over $\mathbb Z_p$ can be approximated arbitrarily closely by one with a rectangle free over $\mathbb Q_p$, including in format $4\times4\times4$.

Here regularity is as in test 1. The asserted dimension bounds can be calculated over the algebraic closure. A concise binary target has a nonzero binary quadratic determinant on its pencil of slices. A plane of singular two-by-two matrices would have a common row or column factor by taking the sum of two rank-one generators. With two distinct projective roots, the two rank-one slices have independent factors on both sides, giving the diagonal cube in suitable bases. With a repeated root the target becomes $W$. Indeed put an invertible slice at the identity, subtract the repeated eigenvalue in the other slice and put the nonzero nilpotent remainder into Jordan form. In this last case the changes can be made over $\mathbb Q$ for rational input.

Let $n$ be the total number of scalar variables in (1). The part of the solution set with nonfree rectangle has dimension at most $n-9$. To see this, rank below two is excluded. At rank three the unique projective normal $N$ to the slice hyperplane must annihilate both target slices under the entrywise pairing. Among rank-two normals this costs at least two dimensions, since the projective normal varies in an open of projective three-space and the imposed condition is a line. Among rank-one normals this again costs two dimensions, since the imposed line meets the rank-one quadric in finitely many points. For the diagonal cube the line consists of off-diagonal matrices, and for $W$ it has equations $N_{11}=N_{12}+N_{21}=0$. These counts apply on the first two lists since independent binary changes act transitively on projective normals of either fixed rank and identify their fibres. Thus the first two lists lose at least three dimensions, including nonfreeness, and the last loses six.

At rank two the restrictions of $z_1,z_2$ separate the column span since the target is concise. For the diagonal cube this forces both off-diagonal columns to vanish, costing at least eight dimensions on disjoint pairs. For $W$ it forces
$$
 \beta(x_2,y_2)=0,\qquad \beta(x_1,y_2)=\beta(x_2,y_1).
$$
The first costs at least four dimensions. The second costs at least one more on the first vectors since $x_2,y_2$ are nonzero and the input has no kernels. The last list loses four dimensions in either case. This proves the bound.

A regular solution has a local analytic graph over an open ball of dimension $n-8$ by the implicit function theorem over $\mathbb Q_p$. No open piece lies in the above smaller algebraic locus, since the projection of such a piece would be Zariski dense. This proves the local claim.

If $\dim Z\ge5$, test 1 now suffices. Include in $E$ the prescribed primes, the primes dividing a fixed nonzero coefficient of a nonzero four-row minor and the primes at most its total degree. Elsewhere some rectangle is free modulo $p$ by the polynomial root bound, giving regular integral local solvability by a unit minor. Near each local free solution at $E$, arbitrary small changes of the first two lists permit solving for the last list with the desired precision by inversion of a minor over $\mathbb Q_p$. Apply §2 to the four-row minors. The two linear systems for the last list now have solutions at every prime, including the prescribed congruences. Smith normal form gives a simultaneous integral solution. The same linear local-to-global step will conclude the square case.

## 4. The square case and the first three vectors

Assume $g=4$ and all three dimensions are four. Include in $E$ the prime two, small primes and the primes of a nonzero coefficient of $D$ as above. Also exclude the primes where the target changes its geometric orbit, by retaining the flattening ranks and the distinct-root condition when applicable. In the repeated-root case clear denominators in the changes of target bases to replace $T$ by $kW$, where $k$ is a nonzero integer. Require that each transformed input list belong to the image lattice of its change of basis. These conditions are congruences. Include the primes dividing $k$ and the change determinants in $E$. Choose local free solutions at $E$ as in §3, applying the changes after obtaining freeness. It suffices to approximate their transformed first two lists closely enough.

**Lemma.** The coefficients of $D$ regarded as a polynomial in $y_2$ have common zero set of codimension at least two in $(x_1,x_2,y_1)$.

**Proof.** Write $A=S(x_1,-,-)$ and $B=S(x_2,-,-)$ as maps $Y\to Z^*$. For a general pair, $A$ is invertible and every nonzero combination has rank at least three. Indeed each rank-at-most-$s$ locus has codimension at least $4-s$ and the combinations have one projective parameter. Put $M=A^{-1}B$. Then each eigenspace has dimension one over the algebraic closure, so $M$ is cyclic by Jordan form. For general pairs the exceptional $y_1$ of the lemma lie on eigenlines. In fact, if $y_1,My_1$ are independent, project to the quotient by their span. The projected maps $I,M$ cannot be pointwise dependent. Otherwise the second factors through the first and is a scalar multiple, forcing $M-\lambda I$ to have rank at most two. Here a map pointwise dependent on a surjection onto a plane kills its kernel by adding kernel vectors to lifts of two independent vectors, and the induced map preserves all lines.

It remains to rule out a divisor in the space of pairs over which all $y_1$ fail. Pairs with both slices singular have codimension at least two. Outside another set of codimension at least two no projective combination has rank at most one. After exchanging slices suppose $A$ invertible. The failure for all $y_1,y_2$ would mean that $y_1,My_1,y_2,My_2$ never span. For every independent pair $y_1,My_1$ the projection argument forces $\operatorname{im}(M-\lambda I)\subseteq\langle y_1,My_1\rangle$ for some eigenvalue $\lambda$. The image has dimension at least two. Thus $y_1$ belongs to one of finitely many fixed planes. A general $y_1$ avoids them and all eigenspaces since $M$ is nonscalar. This contradiction finishes the proof. $\square$

Apply §2 to the coefficient list. We obtain integral $x_1,x_2,y_1$ meeting the local balls, with some completing $y_2$ giving a unit determinant at each prime outside $E$ individually, by the root bound. We impose also the nonempty open conditions that $A$ be invertible and
$$
 e_i=M^i y_1,\qquad 0\le i\le3,
$$
form a basis of $Y_{\mathbb Q}$. Write $M e_3=\sum_{i=0}^3 d_i e_i$ and
$$
 P_M(t)=t^4-d_3t^3-d_2t^2-d_1t-d_0 .
$$
Enlarge $E$ by all primes where $A$ or the new basis matrix is not integral invertible, or some $d_i$ is nonintegral. At each added prime choose a ball of completions with unit determinant in the original coordinates. At the old primes use the balls already specified. Write
$$
 y_2=h e_0+a e_1+b e_2+c e_3,\qquad
 D_0=b(b+d_3c)-c(a+d_2c).
$$
Up to sign and factors invertible outside $E$, $D=D_0$, by using the columns $e_0,e_1,y_2,My_2$. Shrink the finitely many balls in the new coordinates so that $c,D_0$ are nonzero there and have fixed local square classes.

## 5. One new prime

We choose the four coefficients in $\mathbb Z[E^{-1}]$, denoting the localization inverting precisely the primes of $E$. At $E$ they must meet the selected balls. This gives an integral $y_2$ since the basis is integral outside $E$ and we impose integrality of $y_2$ at $E$. We require
$$
 D_0=\delta q,\qquad
 \delta=\pm\prod_{p\in E}p^{v_p(D_{0,p})},
 \tag{2}
$$
where $D_{0,p}$ is the value at the local centre and $q$ is one positive prime outside $E$. Put $t=(b+d_3 c)/c$. We require $cP_M(t)$ to be a unit at $q$, and in the repeated-root case we further require
$$
                       c^3 P_M(t)\text{ square modulo }q.
 \tag{3}
$$

Choose $h,c,b$ in that order in their local balls by the Chinese remainder theorem after clearing denominators supported on $E$. We can choose either real sign of $c$. Impose that $b$ be a unit at each prime outside $E$ dividing $c$, and that $P_M(t)\ne0$. Below we specify extra choices in two cases. For fixed $h,c,b$ take
$$
 a=\big(b(b+d_3c)-\delta q\big)/c-d_2c .
$$
At each $p\in E$ this meets the required ball if $q$ lies sufficiently close to a prescribed $p$-adic unit, since substituting the desired $a_p$ into $D_0$ with the already chosen $b,c$ gives the fixed valuation. At every prime outside $E$ dividing $c$, impose $\delta q\equiv b^2\bmod p^{v_p(c)}$. Thus $a$ is integral outside $E$. All imposed congruences on $q$ have unit residues. Dirichlet's theorem gives arbitrarily large such primes and we exclude the finite divisors of $cP_M(t)$ outside $E$. For distinct-root targets this finishes the choices.

**Nonsquare characteristic polynomial.** If $P_M$ is not a square in $\mathbb Q[t]$, we can arrange an odd valuation of $K=c^3P_M(t)$ at some odd prime $r$ outside $E$ not dividing $c$. Indeed take an irreducible monic factor of odd multiplicity. Outside any fixed finite set it has a simple root modulo some prime, avoiding the other factors by excluding resultants and discriminants. To recall the elementary argument for infinitely many prime divisors of values, clear denominators to get a nonconstant integral polynomial $f$, translate so $f(0)=u\ne0$ and evaluate $f(um n)/u$ where $m$ contains all excluded primes. These integers are one modulo $m$ and unbounded in magnitude. Choose $b$ with $t$ at the selected root modulo $r$ but off its unique lift modulo $r^2$. This is compatible with all previous conditions on $b$.

The residue class of $q$ modulo $r$ is free. Fix its class modulo eight and modulo every other odd prime in the squarefree representative of $K$, consistently with the earlier congruences. By quadratic reciprocity, choosing one of the two Legendre signs modulo $r$ forces $(K/q)=1$. Apply Dirichlet with these extra congruences.

**Square characteristic polynomial.** Here it suffices that $(c/q)=1$. Write $(u,v)_p$ for the quadratic Hilbert symbol. Choose the signs of $c,\delta$ so that
$$
              (c,\delta)_\infty\prod_{p\in E}(c_p,D_{0,p})_p=1 .
$$
Both real signs are freely available and the real symbol is negative exactly for two negative arguments. For the resulting prime in (2), every odd $p\notin E\cup\{q\}$ has $(c,D_0)_p=1$. This is immediate for two units, and at primes dividing $c$ the unit $D_0$ reduces to $b^2$, hence is a local square. The product formula now gives $(c,D_0)_q=1$, which is $(c/q)=1$ since $v_q(D_0)=1$. This proves (3). For the classical symbol facts see [Venjakob, §2](https://www.mathi.uni-heidelberg.de/~otmar/papervenjakob/explizitreciprocityLaw.pdf#page=5).

## 6. Correcting the one relation

Modulo $q$, $P$ has rank three since $v_q(D)=1$. Its relation is a two-by-two matrix $N$ with rows indexed by $x_i$ and columns by $y_j$. Subtracting $h e_0$ from $y_2$ is a determinant-one shear and does not change the determinant of the corresponding relation. With $h=0$ we obtain
$$
 N=
 \begin{pmatrix}
 -c^2d_0 & -(b+d_3c)\\
 a(b+d_3c)-c^2d_1 & c
 \end{pmatrix},
 \qquad
 \det N=c^3P_M(t)\pmod q.
$$
Indeed the second column specifies a combination of $y_2,My_2$ with vanishing $e_2,e_3$ entries, by $D_0=0$ modulo $q$. The first cancels the two remaining entries. For the determinant substitute $a/c=t(t-d_3)-d_2$.

For $kW$ the target annihilator consists of matrices $\left(\begin{smallmatrix}0&v\\-v&w\end{smallmatrix}\right)$, so by (3) it contains a matrix of determinant $\det N$. For a distinct-root target the determinant on the target annihilator is a nondegenerate binary quadratic form modulo $q$. This follows over the algebraic closure by the diagonal-cube description. It represents every nonzero value over the finite field, being a scaled split product or a scaled quadratic field norm. In both cases choose an annihilator matrix $N'$ of that determinant.

A determinant-one change on the $x$ pair takes the relation to $N'$ since the action is by inverse transpose on the left. Lift that change to $\mathrm{SL}_2(\mathbb Z)$ while imposing identity modulo arbitrarily high powers at $E$. This is possible by elementary generation over finite local rings, followed by Chinese remaindering of the elementary coefficients. The lifted change preserves the valuation of the rectangle determinant everywhere. At $q$ the image of $P^t$ over $\mathbb Z_q$ is exactly the inverse image of the hyperplane annihilated by $N'$ modulo $q$, since both lattices have index $q$. The two target slices therefore have integral local lifts. At $E$ the balls remain satisfied and elsewhere the determinant is a unit. Smith normal form as in §3 gives the integral solution, respecting all required congruences. This completes the proof for test 1.

## 7. Singular solutions and the distinguished triple

It remains to justify test 2. Over characteristic zero the three binary changes at the diagonal cube span the full tangent space by varying one index at a time. At $W$ they span every coordinate except 222. Diagonal variations span the three supported entries, a shear gives 111, and three shears give the three pairwise sums among 122, 212 and 221, independent in characteristic zero. Hence after rational normalization to $W$ a solution is singular exactly when
$$
 S(x_2,y_2,-)=S(x_2,-,z_2)=S(-,y_2,z_2)=0.
$$

Suppose a solution over $\mathbb Q_p$ has a neighborhood of solutions all singular. In this paragraph and the perturbations below we first normalize over $\mathbb Q_p$ to exactly $W$, dividing the first pair by $k$ if the integral normalization gave $kW$. The invertible coordinate change preserves neighborhoods, and division by $k$ does not affect membership in a linear subspace. Put
$$
 V_X=\ker S(-,y_1,z_2)\cap\ker S(-,y_2,z_1).
$$
This has codimension at most two and contains $x_2$. Replacing $x_2$ by $w/S(w,y_1,z_1)$ for $w\in V_X$ near $x_2$ keeps the equations and hence singularity. Thus by linearity
$$
 V_X=\{w:S(w,-,z_2)=S(w,y_2,-)=0\}.
$$
The reverse inclusion follows from the definition. The analogous identities hold cyclically. In particular the slice at $x_2$ has rank at most two since its kernel includes $V_Y$. The same bound holds for every nearby replacement, hence on all of $V_X$ by polynomial identities. The rank-stratum formula forces $g=4$, codimension two and generic rank two on each subspace.

By successive nearby replacements, using the current subspaces each time, one can make all three second slices of rank two at once. Now $V_X,V_Y$ are the two kernels of the slice at $z_2$. Vary $x_2$ again. The new $V_Y$ remains the same kernel since $z_2$ is fixed. The identity above for $V_Y$ gives $S(w,V_Y,-)=0$ on a neighborhood in $V_X$, hence everywhere on it. Repeating for the other pairs gives
$$
          S(V_X,V_Y,Z)=S(V_X,Y,V_Z)=S(X,V_Y,V_Z)=0 .
 \tag{4}
$$
Define a distinguished triple by (4), codimension two in every mode and existence of a rank-two slice in each subspace.

There is at most one such triple geometrically. Write $A,B,C$ for the two-dimensional annihilators. If a second triple has $A'=A$, the rank-two slice from $V_X$ has supports $B,C$ and also $B',C'$. Otherwise all corresponding intersections have dimension at most one. In bases adapted to both subspaces in each dual factor, each nonzero tensor coefficient must have at least two indices in the first triple of annihilators and two in the second. Some index is therefore in a corresponding intersection. Restrict $x,y$ to annihilate the first two intersections at total cost at most two. The remaining output lies in the third intersection and can be made zero by at most one more equation. This contradicts $g=4$.

The triple is thus rational whenever it exists, by uniqueness and descent on Grassmannian charts. Existence can be tested by elimination and rational bases then found by enumeration. The original second vectors belong to it since the simultaneous rank-two perturbations above can be taken arbitrarily close and the subspaces are closed. In particular if test 1 fails at any prime, any integral solution must lie on this same triple. An integral local solution is open to sufficiently small perturbations in the local field, justifying the use of the neighborhood argument here.

## 8. Solving on the triple

Use the integral normalization to $kW$ and let $L$ be a common congruence modulus for its lattice conditions. Use saturated integral bases of the three distinguished subspaces. By (4) only four equations remain,
$$
 S(x_2,y_1,z_1)=S(x_1,y_2,z_1)=S(x_1,y_1,z_2)=k,\qquad S(x_1,y_1,z_1)=0.
$$
The coefficient list in the first equation for $x_2$ consists of bilinear forms in $y_1,z_1$, spanning at least two dimensions by conciseness and containing in their span a rank-two form by definition. The latter is geometrically irreducible, so the list has no nonconstant common factor. Likewise for the two other lists. All products of one member from each list have common zero set of codimension at least two.

Include in $E$ the primes of $kL$, prescribed approximation primes and enough further primes that the product list has a nonzero evaluation modulo each remaining prime by the degree bound. Outside $E$ such an evaluation solves the three linear equations locally and a shear below solves the last. At $E$ take the first vectors from local solutions on the triple to precision at least $1+v_p(k)+v_p(L)$, increased as needed for approximation. By §2 choose integral first vectors satisfying those precisions and giving lists primitive outside $E$. At each exceptional prime the original second vectors still solve the first three equations to the chosen precision and each coefficient list has an entry of valuation at most $v_p(k)$. Correct one coordinate in each independent list to solve exactly while retaining the required congruences. Smith normal form produces integral second vectors. The remaining value $m=S(x_1,y_1,z_1)$ is divisible by $kL$ and the shear $x_1\mapsto x_1-(m/k)x_2$ kills it without changing any other equation or lattice condition. Taking additional precision ensures approximation.

All finite local tests used here are decidable by [decision procedures for the $p$-adic fields](https://pure.mpg.de/rest/items/item_1834335_3/component/file_2019492/content). Nonzero differential minors over $\mathbb Q_p$, integrality, linear subspaces and the congruences are first-order conditions. The geometric tests can be performed by elimination in characteristic zero.

Finally for a nonzero nonconcise target use saturated supports and unimodular bases, filling unused rows by zero. The reduced format is $1\times r\times r$ up to permutation with $r\le2$. Fix lists of lengths one and $r$ in the first two modes. Failure of the $r$ output columns to be independent costs at least $g-(r-1)\ge3$ dimensions by allowing one projective relation. At any solution the columns are independent over the field by the target flattening rank. The avoidance and linear argument of §3 applies verbatim. The zero target is immediate. This proves the theorem. $\square$

## 9. Congruences and subrings of the rationals

For a concise target over $\mathbb Z$ add any finite collection of congruences on the vectors to both local tests. One can take prescribed vector residues modulo positive integers, or polynomial congruences by enumerating the finitely many permissible residues. This criterion is exact. Sufficiency follows from approximation on each branch. For necessity, if the regular test fails at one prime, any global solution meeting the congruences has a local neighborhood there containing no regular solution, since the congruences are open. Section 7 places it on the distinguished triple. A rational vector belonging to one of the rational subspaces after extension to $\mathbb Q_p$ already lies in it over $\mathbb Q$. Thus the triple test succeeds simultaneously everywhere. Discarded input kernels cause no difficulty because their coordinates are free and can be matched independently.

Now let $R\subseteq\mathbb Q$ be a unital subring with decidable membership. It inverts exactly the primes $p$ for which $1/p\in R$. Indeed if a reduced fraction $a/b$ is present, Bézout gives $1/b\in R$. Clear coefficient denominators by multiplying both $S$ and $T$ by the same nonzero integer. A nonzero congruence modulus in $R$ generates the same ideal as its numerator with all inverted prime factors removed. Thus congruences use only noninverted primes. All these operations are effective.

Run each test at **noninverted primes only**. The same necessity argument applies since a solution over $R$ is integral there. For sufficiency first compute the finite exceptional sets as over the integers, including the congruence primes. In the regular case the set is obtained from a nonzero maximal rectangle minor polynomial and the target normalization as in §§3–4. The enlargement after choosing the first three vectors in §4 concerns the construction only. At any added prime a unit determinant completion was already ensured. On the triple use the coefficients and modulus in §8. The reduced nonconcise problem uses its nonzero maximal minor from the end of §8. Thus only finitely many inversion queries are needed.

At inverted primes outside the chosen finite set the ordinary local witnesses on the chosen branch already exist. At the finitely many inverted primes inside it we can use rational witnesses without integrality constraints. For the regular branch a free rational rectangle exists and any target can be filled by linear algebra. On the triple, choose rational first vectors with the three coefficient lists simultaneously nonzero, solve the three linear equations and perform the shear. Undo the rational normalization to obtain witnesses in the original coordinates. The reduced nonconcise problem likewise has a free rational choice.

Choose a positive integer $d$ supported only on those finitely many inverted primes, with powers large enough to clear their local witness denominators. Multiply every vector by $d$ and replace the target by $d^3T$. This produces integral local witnesses at every prime on the same branch. Indeed regularity is unchanged over the local fields, the distinguished subspaces are linear, and one can keep the same target changes of basis with $k$ replaced by $d^3k$. In prescribed congruences scale the vector residues by $d$, which is a unit at all the relevant primes. The integral result now gives integral vectors for $d^3T$. Dividing each by $d$ gives a solution over $R$ with the required residues. This proves the corollary. $\square$
