# Subexponential comparison with a prescribed diagonal action on one mode

**Research draft.** Let $k=\mathbb F_q$ be fixed. Consider the setup of [Singer comparison](Singer.md), with label space $k^n$ and square matrices $T(x),B(x)$ of side $n$. In the Singer case we seek every solution of
$$
                   P T(x) Q^{-1}=B(f_0 m_\alpha x)
$$
for a given invertible $f_0$, where $m_\alpha$ denotes multiplication by a nonzero element of $E=\mathbb F_{q^n}$ in a supplied field presentation.

**Theorem.** Deterministic decision and counting under this constraint take $q^{O_q(\sqrt n)}$ bit operations and polynomial space on a recognizable source class. On the same class deterministic listing takes
$$
               (q^{n/2}+L)\operatorname{poly}_q(n)
$$
bit operations with polynomial working space, where $L$ is the output size. These bounds include the source test. If the output size is bounded by a fixed polynomial, listing also takes $q^{O_q(\sqrt n)}$ time.

The probability of passing for a uniform source is $1-q^{-3n+O_q(1)}$ simultaneously for every presentation and every supplied constraint. In particular the bounds apply over the binary field, with no invertibility hypothesis on the eigen-slices. They do not produce the constraint for an ordinary tensor.

The coefficient step works more generally with any supplied pair of label bases over an extension of degree at most $n$ and size greater than $4n$, with allowed label maps diagonal between them. We reduce that case to monomial equations and descent. Only in the Singer case do we need the one-variable power equation.

## 1. A uniform rank event over extensions

Set $h=\lceil3\sqrt n\rceil$. For sufficiently large $n$, simultaneously in all three modes and over every extension $E/k$ of degree $m\le n$, every nonzero slice has rank at least $n-h$, except with probability at most $q^{-6n}$.

To see this, take a label whose coordinates span an $r$-space $U$ over $k$ inside $E$. There are at most $4q^{r(m-r)+rn}$ such labels. Its slice has independent entries uniform on $U$. For a fixed $E$-subspace of $E^n$ of codimension $j$, a column lands there with probability at most $q^{-rj}$, by conditioning on all but $j$ pivot coordinates. If the rank is at most $n-h$, a subset of $n-h$ columns spans the remaining $h$ columns. Expose the proposed spanning columns first. Each of the rest must then pass the preceding test with $j\ge h$. This gives probability at most $\binom nh q^{-rh^2}$. Summing over $r,m$ and modes proves the bound. It is invariant under the original three basis changes.

We use also the event that there exists an invertible ground-field slice $T_*$ for which the span of the $T(x)T_*^{-1}$ generates the full unital matrix algebra. The event has probability $1-q^{-3n+O_q(1)}$. This follows from [the simultaneous scan and generation bounds, §1](Singer.md). The algorithm never needs to know $T_*$. The existence property is basis invariant.

## 2. An invertible block matrix with few labels

Write $T_i$ for the $n$ slices in the supplied extended label basis. A linear combination with nonzero coefficients at at most $s$ indices is called supported on at most $s$ labels. We shall construct an invertible $2n$-square matrix in the span of
$$
                      F_{abi}=E_{ab}\otimes T_i
            \qquad (1\le a,b\le2,\ 1\le i\le n)
$$
using $O(h)$ of these generators. The test declines on failure, including when no tested perturbation gives a required rank increase.

Let $A=I_2\otimes T_1$. Decline if $d=\operatorname{corank}T_1>h$. Use the same kernel and cokernel bases on both copies. Write $K$ for the inclusion of the doubled kernel of dimension $l=2d$ and $J$ for projection to the doubled cokernel. Use a partial inverse $G=I_2\otimes G_0$, where $G_0$ inverts $T_1$ on complementary spaces and is zero on a complement of its image. For a linear combination $M$ of the generators put
$$
 H=J M K,\quad W=J M G M K,\qquad
 X(M)=\begin{pmatrix}H&0\\ W&H\end{pmatrix}.
$$
For $r=\operatorname{rank}H$ and $s$ the rank of $W$ restricted to $\ker H$ and projected modulo $\operatorname{im}H$, one has
$\operatorname{rank} X=2r+s$. Indeed the first output ranges over $\operatorname{im}H$, and with that output zero the second ranges over $\operatorname{im}H+W\ker H$.

Start at $M=0$. Until $r+s=l$, we can increase the rank of $X$ by changing at most two generator coefficients. We prove this under the rank event from §1.

There exist right and left null vectors $U=(u,z)^{\mathsf t}$ and $V=(w,v)$ of $X$ with $u,v$ nonzero, writing the right vector in block column form. This follows from the two null spaces of the induced map defining $s$. Take an invertible pivot of size $\operatorname{rank}X$ in adapted bases and border it with the column direction $U$ and row direction $V$. For a perturbation $\Delta$ impose
$$
 X'(M)[\Delta]U=0,\qquad V X'(M)[\Delta]=0.
$$
These are at most $4l$ linear constraints, with derivative meaning the coefficient of the formal first power, also in characteristic two.

Write the two blocks of $vJ$ as rows and those of $Ku$ as columns. Choose a nonzero row at $a$ and nonzero column at $c$, choosing $a\ne c$ if possible. Take
$$
 \Delta_1=E_{ab}\otimes D_1,\qquad \Delta_2=E_{bc}\otimes D_2,
$$
where the $D_j$ range separately over linear combinations of the $T_i$. When $a\ne c$ use either $b$, and otherwise use the index different from $a$. In either case $vJ\Delta_2G\Delta_1Ku=0$. In the latter case the nonzero blocks of both vectors are confined to the common index $a$.

As a bilinear form on the two coefficient lists,
$vJ\Delta_1 G\Delta_2 K u$ has rank at least $n-2h-d$. Indeed the selected row times the $T_i$ and the $T_i$ times the selected column each span dimension at least $n-h$, by the two other slice modes. The intervening $G_0$ has rank $n-d$. Restricting each coefficient list to the derivative constraints loses at most $8l$ in total. The resulting rank remains positive for sufficiently large $n$.

Choose directions making that pairing nonzero. In the bordered minor for $M+x\Delta_1+y\Delta_2$, the last row and column vanish through first order. Hence the coefficient of $xy$ is precisely the nonzero pivot determinant times
$$
 vJ(\Delta_1G\Delta_2+\Delta_2G\Delta_1)Ku .
$$
In particular the polynomial minor in the unrestricted coefficient changes has a nonzero degree-two part. Some monomial there uses at most two generator coordinates. Allow just those coordinates to change and the polynomial is still nonzero. The algorithm tries all pairs of coordinates, testing rank on a grid of $4l+1$ values in each, since the minor has degree at most $4l$. This proves the increase. There are at most $2l$ increases and the resulting $M$ uses at most $4l$ generators.

## 3. Low-degree coefficients suffice

In adapted coordinates on which $A$ has its nonzero block equal to the identity, the Schur complement of that block in $A+tM$ is
$$
                       tH-t^2W+O(t^3).
$$
After factoring $t$ from all $l$ rows, eliminate the rank-$r$ pivot of $H$. The remaining block has first coefficient the negative of the induced map defining $s$. At termination it is invertible to that order because $s=l-r$. Thus the order of the determinant is
$$
              m=l+(l-r)\le 4d,
$$
including the case $l=0$. The leading coefficient is some $c\ne0$. With $U(t)$ the adjugate truncated through degree $m$, we have
$$
              (A+tM)U(t)=t^m(cI+O(t)).
$$
Consequently the product has nonzero determinant as a polynomial. Its degree is at most $2n(m+1)$. Find $t_0$ making both factors invertible by a grid of one more than this many elements. For the Singer and independent diagonal cases $|E|=q^n$ suffices for large $n$. One may use an auxiliary extension for this evaluation alone when the original field is smaller.

Use an independent variable for each generator in the support of $M$ and one for $A$. The latter is a combination of generators all at label $1$. Expand the determinant and adjugate of this linear combination. Keep only terms of degree at most $m$ in the support variables together, with the remaining degree supplied by the variable of $A$. Among these terms some determinant coefficient is nonzero and the adjugate coefficients span a space containing $U(t_0)$ after scalar extension. These facts follow by the substitutions just proved. Each monomial has a well-defined label weight even if the generators used are linearly dependent.

There are $2^{O(h)}$ indices by stars and bars. For each index use [the top-coefficient interpolation rule, §3](Singer.md) in all variables including the variable for $A$. The grid size is at most $(2n+1)2^m$. Stream the grid, retaining only one nonzero determinant index and an independent list of adjugate coefficients and indices. This proves the $q^{O_q(\sqrt n)}$ time and polynomial space bounds for extraction.

## 4. From coefficients to transporters

Divide the retained adjugate matrices by the selected determinant coefficient to give $U_j$. Test that the $F_{abi} U_j$ generate the full unital matrix algebra by linear algebra. To see why the test passes on the promised event, work after scalar extension and take an invertible $U$ in the span. The generated algebra contains $(I_2\otimes T_*)U$ and hence its inverse by Cayley–Hamilton. Multiplying on the right by that inverse shows that it contains all $E_{ab}\otimes T_iT_*^{-1}$. These generate the full algebra by §1. Full dimension after extension implies full dimension over the original field.

Use [the independent diagonal equations, §1](Torus.md), which prove both directions of the coefficient reduction, including descent of the repeated blocks. In the Singer case the scalings are $\alpha^{q^i}$ with indices starting at zero in Frobenius order. The equations therefore reduce to one-variable power equations as in [Singer comparison, §§4–5](Singer.md). Either there are no solutions or the parameters are the roots of $\alpha^e=a$, with $e$ dividing $q^n-1$, and the number of triples is $(q-1)e$. Decision and counting use polynomial time after extraction. Listing uses the deterministic power-root procedure there.

For polynomial $e$ the roots can also be found in polynomial time. In the split square-free quotient by $x^e-a$, solve for the elements fixed by the prime-field Frobenius by linear algebra. This gives all tuples of prime-field values on the roots. Successive gcd splits by the values of a basis separate every pair, since some basis element distinguishes them. This proves the small-output assertion. Bounded small dimensions throughout can be handled by exhaustive search. $\square$
