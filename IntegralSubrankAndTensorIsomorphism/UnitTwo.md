# Integral subrank two is local at the residue fields

## 1. Main theorem

For a commutative ring $R$ let $S\ge_R U_2$ mean that three linear maps over $R$ send the given three-tensor to $e_1^{\otimes3}+e_2^{\otimes3}$.

**Theorem 1.** For an integral three-tensor of arbitrary format,
$$
                S\ge_{\mathbb Z}U_2
       \quad\Longleftrightarrow\quad
                S\bmod p\ge_{\mathbb F_p}U_2
                \quad\text{for every prime }p .
$$
In particular the decision problem is decidable. There is no separate real condition or higher prime-power condition.

**Theorem 2.** In the binary bit model the decision problem is polynomial-time many-one equivalent to testing whether a given unit is a square modulo a given odd integer. The reverse reduction needs only $3\times3\times3$ inputs.

We prove the two theorems separately. The main difficulty in Theorem 1 is integral. The argument combines a choice of four contracting vectors, one at a time, with a simultaneous choice of two unimodular bases. At each vector step one nonzero linear coefficient suffices to control every new prime.

## 2. Field observations

A tensor over a field has three minimal supports, of dimensions its three flattening ranks. These are the column spans of the respective flattenings. We use the following criterion from [Small fixed targets, §1](../TensorProofComplexityRestrictionAndIsomorphism/SmallTargets.md) and include the details.

* A rank below two on any mode rules out $U_2$.
* If every rank is at least two and some rank is at least three, $U_2$ is attainable.
* When all ranks are two, pass to the supported cube. Its binary slice determinant must have two distinct rational projective roots, and this suffices.

For the second assertion place a large support last. Let $\beta(x,y)$ be the vector in this support obtained by contracting on the first two modes. After support reduction $\beta$ has no input kernel. Some $A=\beta(x,-)$ has rank at least two. Otherwise a space of rank-at-most-one matrices has a common image or a common row line, contradicting the support conditions. This last fact follows by taking sums of pairs of simple matrices and noting that a pair sharing only one factor line forces every other member to share that line.

If $A$ has rank two choose $B=\beta(x',-)$ with image outside $\operatorname{im}A$ in the sense of noncontainment. Choose $y$ with $Ay\ne0$ and $By\notin\operatorname{im}A$ by avoiding two proper subspaces, then $y'$ with $Ay,Ay'$ independent. For $\operatorname{rank} A\ge3$ take $B$ independent of $A$. Some $Ay,By$ are independent. Otherwise $B$ kills $\ker A$ by adding kernel vectors to two lifts of independent images, and the induced map on the image of $A$ preserves every line, forcing proportionality. Choose $Ay'$ outside their span.

Thus the four contractions on a rectangle span at least three dimensions. The last-mode slices after the first two maps span at least a hyperplane of two-by-two matrices. Diagonalize a hyperplane normal by independent basis changes. The hyperplane contains both off-diagonal matrix units, which give the target after a swap. For the cube assertion all three maps must be invertible. The two singular slices at distinct roots are rank one with independent factors on both sides, as otherwise the cube would have deficient support. Conversely the unit cube has the two roots. The determinant cannot vanish identically for a concise cube by the rank-one space observation.

## 3. A simultaneous choice of rectangles

Suppose the rational supports have dimensions at least two and the last has dimension at least three. For four integral vectors $x_1,x_2,y_1,y_2$ write $P$ for the matrix whose four columns are the $\beta(x_i,y_j)$ in the original third space. Take the list of its order-three minors as polynomials in the four vectors. This list is nonzero by §2. Every member is homogeneous separately in each vector, of degree one or two. With covectors fixed, the resulting $2\times2$ slice lattice is the row span of $P$ over the integers, reshaped into matrices.

**Lemma 3.** Under the residue-field hypothesis of Theorem 1, one can choose these four integral vectors so that $P$ has rational rank at least three and the resulting $2\times2$ slice lattice admits the unit restriction modulo every prime. This last restriction may use two further binary changes of basis.

**Proof.** Fix the vectors in the indicated order. At each step retain the following conditions.

1. The list of minors is still nonzero as polynomials over $\mathbb Q$ in the unassigned vectors.
2. At a finite set of exceptional primes, including 2, the fixed vectors can be completed modulo that prime so that the resulting binary tensor admits $U_2$.
3. Elsewhere the polynomial list is nonzero modulo the prime, meaning at least one coefficient survives.

Initially include 2 and the primes dividing all coefficients. The hypothesis supplies the required completions using the first two maps of a restriction. At a nonexceptional prime, some evaluation gives rank at least three because each scalar variable has degree at most two, less than the prime. By §2 or the hyperplane argument this is already a completion.

When the next vector is $v$, consider coefficients of the remaining unassigned vectors in the minors. We will have a nonzero integral **linear** form $L(v)$ among these coefficients. Here is why one can maintain this property. Before assigning the first of a pair, exchanging that pair interchanges the two degrees, so a nonzero minor with degree one in the first is available. When assigning the first vector, also keep some minor linear in the second nonzero as a polynomial in the remaining variables. This is a nonempty open condition on the first vector, since such a minor existed before its assignment by the same exchange argument. This works independently for the $x$ pair and the $y$ pair. At every step additionally require that at least one minor remain nonzero over $\mathbb Q$.

Write $L=c\ell$ with $c>0$ and $\ell$ primitive. Add the primes dividing $c$ to the exceptional set, denoted now by $E$. As observed above, completions there already exist. At each $p\in E$ fix a completing value $v_p$ modulo $p$. We may rescale it by any nonzero scalar, since this just rescales one of the two output coordinates of a binary mode and can be undone by a further binary map. Put
$$
             a=\prod_{\substack{p\in E\\ \ell(v_p)=0\bmod p}} p .
$$
Rescale at the other primes to obtain $\ell(v_p)=a\bmod p$ everywhere in $E$. Choose $v$ lifting these residues with $\ell(v)=a$ over the integers. This is possible by taking the primitive form as one unimodular coordinate and using the Chinese remainder theorem on the others.

These lifts are Zariski dense in the affine hyperplane $\ell=a$. The additional open conditions can be met there. Indeed each nonvanishing requirement can be expressed by a nonzero homogeneous polynomial in $v$ being nonzero, using a coefficient of a chosen minor. No such polynomial vanishes identically on $\ell=a$ since $a\ne0$ and scaling sweeps out $\ell\ne0$. Finally the coefficient $L(v)=ca$ is nonzero modulo every prime outside $E$. This keeps all three conditions. After the fourth step condition 3 gives rank at least three at every nonexceptional prime. $\square$

The linearity used here is specific to the three-column minors of a two-by-two rectangle. No estimate on the density of primitive values is needed.

## 4. Choosing two integral bases at once

Let $L\subseteq\operatorname{Mat}_2(\mathbb Z)$ be generated by the slices after Lemma 3, with rational rank three or four. Write $L_p$ for its $\mathbb Z_p$-span. For $X,Y$ invertible write $x_i,y_i$ for their columns. We seek
$$
                   x_1y_1^t,\ x_2y_2^t\in L
                   \quad\text{with }X,Y\in SL_2(\mathbb Z).
                   \tag{1}
$$
Such products give the restriction by selecting them as slices and applying the two inverse basis matrices.

**Local lifting.** At each prime the field hypothesis after Lemma 3 gives the corresponding assertion with invertible matrices over $\mathbb F_p$, since the two binary maps to the target must be invertible. In fact it gives bases over $\mathbb Z_p$. Lift the chosen slice combinations arbitrarily and make the lifted binary basis changes to obtain a cube congruent to $U_2$. A cube congruent to $U_2$ is equivalent to $U_2$ over $\mathbb Z_p$. To see this, at step $j\ge1$ apply changes $I+p^j A_i$ in the three modes to remove the error modulo $p^{j+1}$. The linearized changes at $U_2$ span every coordinate. The two pure triples are obtained by diagonal entries, and each mixed triple has a unique minority position, giving the required off-diagonal change in that mode. This works also at 2. The convergent product gives exact equivalence. Pulling back the selected slices gives the local products, and scaling columns by units makes both determinants one.

Write $L^{\rm sat}=\mathbb Q L\cap\operatorname{Mat}_2(\mathbb Z)$ and fix $m>0$ with $m L^{\rm sat}\subseteq L$. It suffices to find global pairs satisfying membership in the rational span and approximating valid local products modulo $p^{v_p(m)}$ at primes dividing $m$. Indeed a saturated lattice is a direct summand, and membership in $L$ inside it is detected modulo $m$.

For rank four the assertion follows immediately from simultaneous approximation of the local bases by $SL_2(\mathbb Z)$. We use the elementary surjection $SL_2(\mathbb Z)\to SL_2(\mathbb Z/M)$ for every $M$. Over a prime power ring one entry of a unimodular first column is a unit. Elementary row operations, including a signed swap, reduce to a diagonal determinant-one matrix. The latter is elementary as well since
$$
 \begin{pmatrix}0&u\\ -u^{-1}&0\end{pmatrix}
 =
 \begin{pmatrix}1&u\\ 0&1\end{pmatrix}
 \begin{pmatrix}1&0\\ -u^{-1}&1\end{pmatrix}
 \begin{pmatrix}1&u\\ 0&1\end{pmatrix}
$$
and one can multiply by the signed swap. Use CRT on elementary parameters and lift to integers.

For rank three let $N$ be a primitive normal to the rational span for the entrywise pairing. Condition (1) requires $X^t N Y$ to be off-diagonal. By Smith reduction choose $X_0,Y_0\in SL_2(\mathbb Z)$ with
$$
           X_0^t N Y_0=J=\begin{pmatrix}0&1\\ -\det N&0\end{pmatrix}.
$$
Indeed the first invariant factor is one, and signs of basis vectors and a swap give this placement. For every $p\mid m$ choose a local pair as above. At least one off-diagonal entry of its transformed normal is a unit by primitivity. Simultaneous signed swaps exchange the entries while preserving the product conditions. Then reciprocal unit scalings of the two columns of $X$ make the upper-right entry one. The determinant forces the other entry. We therefore have local solutions of $X^t N Y=J$.

Put $X=X_0R,Y=Y_0T$. The remaining constraint is $R^t J T=J$.

* If $\det N\ne0$, $T=J^{-1}R^{-t}J$. Approximate the local $R$ by $R\in SL_2(\mathbb Z)$ modulo $p^{v_p(m)+v_p(\det N)}$ at the primes of $m$. At the other primes dividing $\det N$ require $R$ congruent to identity modulo $p^{v_p(\det N)}$. The displayed formula gives integral $T$ with determinant one, approximating every needed local $T$ modulo $p^{v_p(m)}$. The extra precision clears the sole denominator.
* If $\det N=0$, $J=e_1e_2^t$. Thus $R^te_1=u e_1$ and $T^te_2=u^{-1}e_2$ for a local unit $u$. Right multiply both $R,T$ by $\operatorname{diag}(u^{-1},u)$. This preserves $J$ and only rescales the two products by units. Now $R$ is lower unitriangular and $T$ upper unitriangular. Approximate the two free entries independently by CRT.

This proves (1) and the large-support case of Theorem 1.

## 5. The supported cube

If any rational support has dimension below two, the condition already fails over every residue field. Otherwise the remaining case has three rational support dimensions equal to two. Intersect the supports with the standard lattices and choose unimodular coordinates for these direct summands. All tensor entries outside the cube vanish. This preserves the restriction question integrally and modulo every prime.

Write $f(x,y)=\det(xA+yB)$ for its two slices. A reduction giving $U_2$ must be a cube isomorphism. Hence $f$ has two distinct projective roots modulo every prime and its discriminant is a unit in $\mathbb Z$. The discriminant of an integral binary quadratic is zero or one modulo four, so it equals $1$. By Gauss's lemma $f$ factors into two integral linear forms, whose coefficient determinant has square one. Change the slice basis so the determinant is $xy$. Both slices are nonzero rank one, hence products of integral vectors. Their two column vectors and two row vectors have determinants with product one, by taking the determinant of the pencil. Both pairs are bases, as required. The converse throughout follows by reducing integral maps. $\square$

## 6. The precise decision complexity

We use the modular problem with input odd integer $M>1$ and $a$ coprime to $M$, asking if $z^2=a\bmod M$ is soluble. For an odd prime a unit root modulo the prime lifts through all its powers by correcting the root using its invertible derivative. Thus it suffices to be square modulo every prime divisor of $M$.

For hardness take the cube pencil
$$
                 \begin{pmatrix} x & a y\\ y & x\end{pmatrix}
$$
and add $M e_3\otimes e_3\otimes e_3$ in the three enlarged modes. At primes dividing $M$ the cube criterion is exactly the square test, since $a$ is a unit there. At all other primes the added entry together with any unit entry from the first slice gives $U_2$ by coordinate selection and scaling. Apply Theorem 1.

Conversely check first that the order-two minors of each flattening have gcd one, rejecting otherwise. This is exactly the rank-at-least-two condition at every prime. If all three rational ranks are two, use the supported cube discriminant test of §5. For this test one can work with any rational support bases giving integral lattice bases of the saturated supports. These are obtained in polynomial bit time by integer normal forms. If any rational rank is smaller the first test already rejected.

Otherwise take the positive gcd $G$ of **all** order-three flattening minors pooled over the three modes. By §2 only primes dividing $G$ remain. At 2 test directly if needed. Specifically, in rank two on every mode one can pick two original coordinates on each support giving an invertible projection, by ordinary elimination. The resulting cube suffices. Remove all factors of 2 from $G$.

For odd $p\mid G$ the cube criterion says exactly that one of the coordinate subcubes has discriminant a nonzero square. Indeed suitable coordinate projections exist as just described. A subcube with nonzero discriminant is necessarily concise and thus uses three invertible projections on the supported cube. All nonzero discriminants therefore have the same square class, by the change of variables formula and multiplication of the determinant by the determinants of the first two changes of basis.

We can combine these tests without factoring. Run through the integer discriminants $D$ of all coordinate subcubes. For the part $R$ of $G$ still unassigned, remove from a copy of $R$ every prime power sharing a prime with $D$, by repeatedly dividing by the gcd with $D$ until coprime. The remaining copy $C$ consists of exactly the full prime powers where $D$ is a unit. Assign the residue $D$ modulo $C$ and replace $R$ by $R/C$. If at the end $R>1$ reject. Otherwise CRT gives one unit modulo the odd part of $G$, whose square test is equivalent to all the local tests. Use fixed yes and no instances for branches decided directly or a trivial modulus. The number of minors and subcubes is polynomial, all degrees are fixed and all gcd and CRT operations have polynomial bit complexity. This proves Theorem 2. $\square$

**Corollaries.** Integral subrank at least two belongs to $\mathrm{NP}\cap\mathrm{coNP}$. For the modular test a root certifies yes and an odd prime divisor with nonsquare residue certifies no, with deterministic polynomial primality testing and Euler's criterion. The integral problem has a deterministic polynomial-time decision algorithm given integer factorization. The equivalence does not assert that testing quadratic residuosity is as hard as factoring.

## 7. Sizes of actual restriction maps

There are also polynomial-bit witnesses **in the original three maps** for every positive input. We give bounds qualitatively in the dense binary input length.

The number of rectangle steps is four. Initially the exceptional-prime product divides twice the absolute value of any one nonzero coefficient. At each step it increases by at most the absolute content of one nonzero coefficient form. All these coefficients come from bounded-degree minors, so have polynomial bit length whenever the previous vectors do. A unimodular completion of a primitive row can be chosen with polynomial bit length, for instance by sequential two-entry extended gcd operations. The lift in Lemma 3 can then be taken in a coordinate residue box, adding bounded multiples of its modulus to avoid the finitely many chosen vanishing polynomials. Indeed a nonzero polynomial of total degree $d$ is nonzero somewhere on the grid $\{0,\ldots,d\}$ in each variable, by induction. The product of the required nonvanishing tests has bounded degree. Thus after four steps the entries still have polynomial bit length.

One can take $m$ in §4 to be the absolute value of any nonzero maximal minor of $P$, since the product of nonzero invariant factors divides it. The primitive normal is obtained by minors. The initial signed Smith pair in §4 also has polynomial-bit representatives. For an elementary construction, find a vector $v=(1,t)^t$ with $Nv$ primitive when $\det N\ne0$. Only primes dividing $\det N$ could divide both entries. At each such prime at most one value of $t$ is forbidden because $N$ is primitive. CRT gives $|t|\le|\det N|$. Complete $v$ and $Nv$ by the Euclidean algorithm and clear the second column. In the singular case factor the primitive matrix into two primitive vectors and complete those. Signed swaps finish.

The simultaneous $SL_2$ lifts need only polynomially many bits. The elementary factorizations in §4 use a bounded number of factors per prime power, lifted with parameters of size at most the modulus by CRT. Even their product has polynomial bit length because the number of prime powers is at most the bit length of the modulus. The singular case uses just CRT. Selecting the two resulting products in the original slice lattice is a linear integer problem of at most four rows with polynomial-bit solutions. For example choose a full independent set of columns and reduce every other coefficient modulo an absolute nonzero maximal minor, compensating on the independent columns by Cramer's rule. Solve the remaining independent system by the same rule.

Finally the supported cube uses only support bases, factorization of a split binary quadratic of discriminant one and rank-one factorizations. The primitive factors of the quadratic have polynomial bit length by the quadratic formula and clearing denominators, and all the required basis completions have polynomial bit length. This proves the witness assertion without claiming deterministic polynomial-time search.
