# Uniform fibres from the ramified primes of projective torsion

## 1. Statement

Fix a number field $F$ of degree $d$. For a prime $p\ge7$ and an elliptic curve $E/F$, let $R_p(E)$ be the set of finite places away from $6p$ where the action on $\mathbf P(E[p])$ is ramified. This records one bit at each place. It forgets the inertia type, trace, determinant, and even the projective representation itself.

**Theorem.** Assume the special case of the GLn release's frame inequality in Section 2. There is a constant $C_F$ with these properties.

* For every $p\ge7$ and every set $R$ of finite places, at most $C_F$ distinct $j$-invariants over $F$ satisfy $R_p(E)=R$.
* At most $4C_F$ isomorphism classes over $F$ realize any one prescribed $G_F$-module $E[p]$.
* If the sets $R_p(E)$ need only agree outside a further prescribed set of $s$ places, the first bound becomes $2^s C_F$. The constant is independent of the norms of those places.

This is a uniform multiplicity result for [ProofAtlas 191](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json). The requested assertion would put the entire linear fibre over $\mathbf Q$ in one rational isogeny class for every $p>17$. The bound here does not imply that assertion.

A version of the first conclusion also holds with $R_p(E)$ replaced by the places away from $6$ where **no quadratic twist locally has good reduction**. In that version there is no residual prime at all. In particular this gives a uniform bound on the number of distinct $j$-invariants of semistable curves with *exactly* a prescribed set of bad places.

## 2. The common height estimate

Write $h$ for absolute logarithmic Weil height and $Nw$ for the residue cardinality. For a tuple $t=(t_1,\dots,t_7)$ in $(F\setminus\{0,1\})^7$ set
$$
H(t)=\sum_i h(t_i),\qquad
R(t)=\frac1d\sum_{w : \,\exists i,\ t_i\bmod w\in\{0,1,\infty\}}\log Nw .
$$
A place is counted once, independently of how many coordinates meet the three marked points.

**Height input and specialization.** We use [AbcNumberFields.Points.framesTower](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/AbcConjecture/NumberFields/AlgebraicPoints/Main.lean#L20-L29) as an explicit hypothesis in ordinary mathematics. Its [statement](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/AbcConjecture/NumberFields/AlgebraicPoints/FrameStatements.lean#L12-L21) is used only for the seven equations $X_i+Y_i=1$ in fourteen variables. We do not certify the upstream proof.

Put $g=167$ and
$$
B=2^{2^{2^{10^{15}(g+1)^5}}},\qquad
T_F=B\left((1+\log d)^B+\frac{\log|\operatorname{disc}F|}{d}\right).
$$
These are the [tower](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/AbcConjecture/NumberFields/Statement/Explicit.lean) and [threshold](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/AbcConjecture/NumberFields/AllDegrees/Statement.lean#L7-L10) of that statement. Its [exception](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/AbcConjecture/NumberFields/Vojta/Effective/Bound.lean#L19-L26) is the vanishing at $t$ of some nonzero integral polynomial of total degree at most $B$ with sum of absolute coefficients at most $2^B$. There are finitely many such polynomials.

At $X_i=t_i$, $Y_i=1-t_i$ use tangent directions $\partial_{X_i}-\partial_{Y_i}$. The Jacobian in the dependent variables is the identity. For each place $w$ select $u_{i,w}$ from $t_i,1-t_i$ to have smaller local absolute value, breaking ties arbitrarily. The [logarithmic tangent determinant](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/AbcConjecture/NumberFields/Vojta/Effective/Statement.lean#L10-L16) of these seven columns is
$$
J_w=\pm\prod_i u_{i,w}^{-1}\ne0.
$$
Thus the frame inequality used here says that outside the stated exception
$$
\frac1d\left(\sum_w \log |J_w|_w-
\sum_{w\text{ finite}:\,\exists i,\ |u_{i,w}|_w\ne1}\log Nw\right)
\le \frac1{168}\sum_i(h(t_i)+h(1-t_i))+T_F .
\tag{1}
$$
Here $|x|_w=(Nw)^{-\operatorname{ord}_w x}$ at finite places, and complex absolute values are squared when counting a complex place once. The single subtraction per place is the essential feature of the source's [frame sum](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/AbcConjecture/NumberFields/Vojta/WeakDiscriminant/Statement.lean#L23-L27).

The subtracted term after division by $d$ is $R(t)$. Indeed at a finite place a nonunit in the pair means one absolute value is less than one or both are greater than one. The product formula gives
$$
\frac1d\sum_w\log |J_w|_w
=\sum_i h([t_i:1-t_i])\ge H(t)-7\log 2.
$$
Use also $h(1-t_i)\le h(t_i)+\log 2$. Hence (1) gives
$$
\frac{83}{84}H(t)\le R(t)+8\log 2+T_F .
\tag{2}
$$
For a related use of a common set of primes and Cartesian powers at comparable heights, see [Sums of two powerful numbers and canonical heights of rational maps, Lemma 4.1](https://hexagonmath.org/pdf/2612.01710v1). Here the local divisibility conditions allow seven coordinates without a preliminary comparison of heights. Qualitatively only (2) outside a proper closed set is needed. This is also the usual truncated Vojta inequality on the seventh power of the projective line with boundary at $0,1,\infty$ in each coordinate.

## 3. What projective inertia sees

For a curve with $j\ne0,1728$, put $t=j/1728$. At each finite place $w$ write
$$
A_w(t)=(\operatorname{ord}_w t)^+,\quad
B_w(t)=(\operatorname{ord}_w(1-t))^+,\quad
C_w(t)=(-\operatorname{ord}_w t)^+ .
$$
At most one is nonzero. At $w\nmid6p$, if the projective representation is unramified, then
$$
3\mid A_w(t),\qquad 2\mid B_w(t),\qquad p\mid C_w(t).
\tag{3}
$$
Conversely, when all three integers vanish the projective representation is unramified.

For negative $\operatorname{ord}_w j$, the Tate curve description up to quadratic twist applies. Its parameter $q$ has valuation $-\operatorname{ord}_w j$. Over the maximal unramified extension all $p$th roots of unity are present and all units are $p$th powers by Hensel's lemma. In the basis from $\mu_p$ and $q^{1/p}$ the inertia action is unipotent up to the scalar twist. The projective action is trivial precisely when $p\mid\operatorname{ord}_w q$.

For integral $j$ use a short Weierstrass equation and take $u^{12}=\Delta$ with $\Delta$ its discriminant. Both $c_4/u^4$ and $c_6/u^6$ are integral since $c_4^3=j\Delta$ and $c_6^2=(j-1728)\Delta$. Scaling gives a good equation of unit discriminant. On its special fibre the descent action of an inertia element $\sigma$ is scaling by the square and cube of $\sigma(u)/u$, up to inverting the ratio according to the change-of-coordinates convention. The ratio is a twelfth root of unity, hence reduction is injective on these ratios.

Good reduction identifies the prime-to-residue-characteristic torsion with the corresponding special fibre torsion. If projective inertia is trivial, each inertia element acts by a scalar of determinant one on $E[p]$ by the Weil pairing. Hence it acts by $1$ or $-1$. A scaling automorphism on the special fibre agreeing with one of these signs on $E[p]$ is that sign, since one can use a torsion point with both coordinates nonzero. There are at most two points with zero first coordinate and three with zero second coordinate, besides the point at infinity. Thus $\sigma(u)/u=\pm1$ for every $\sigma$, so $u^2$ is unramified and $6\mid\operatorname{ord}_w\Delta$. The two invariant identities give (3). Conversely if $t$ and $1-t$ are units, those identities imply $6\mid\operatorname{ord}_w\Delta$. Then $u^2$ is unramified by Hensel's lemma, so inertia acts projectively trivially.

In the version using local twists, an unmarked place admits a twist of good reduction by definition. Its $j$ is integral and satisfies the same divisibilities by the invariant identities for that twist. When $t,1-t$ are units the divisibility of $\operatorname{ord}_w\Delta$ by six gives a good quadratic twist. Indeed twisting by a uniformizer if necessary makes the discriminant valuation divisible by twelve. The same scaling argument with a base-field element having valuation $\operatorname{ord}_w\Delta/12$ gives a good equation.

## 4. The seven coordinates

Remove $j=0,1728$ temporarily. Partition the fibre according to whether $t$ meets $\{0,1,\infty\}$ at each place above $p$ and at each of the additional $s$ omitted places. There are at most $2^{d+s}$ parts. In the local-twist version one omits the partition at $p$.

Take any seven members of one part, allowing repetition, with coordinates $t_i$. At every $w\nmid6$ the indicator that any coordinate meets the boundary is at most
$$
\sum_{i=1}^7\left(\frac{A_w(t_i)}3+\frac{B_w(t_i)}2+\frac{C_w(t_i)}7\right).
\tag{4}
$$

Indeed, at a common ramified place all seven meet the boundary by Section 3. The same holds at a place used for the partition if even one meets the boundary. Each contributes at least $1/7$. At a common unramified place, any single coordinate meeting the boundary contributes at least one by (3) since $p\ge7$. The local-twist version is identical with marked and unmarked places.

The normalized sum of $\log Nw$ over $w\mid6$ is at most $\log6$. By the product formula the sums of $A_w(t)\log Nw$ and $C_w(t)\log Nw$ over finite places are each at most $dh(t)$, and the analogous sum for $B_w(t)$ is at most $dh(1-t)$. Thus
$$
R(t)\le\left(\frac13+\frac12+\frac17\right)H(t)+\log6+\frac72\log2
=\frac{41}{42}H(t)+\log6+\frac72\log2 .
$$
Together with (2) this forces
$$
H(t)\le H_0:=84(T_F+12\log2+\log6)
$$
unless the tuple is exceptional. The strict difference $83/84-41/42=1/84$ explains the use of seven curves.

Discard the finitely many coordinates $t$ of height at most $H_0$ by Northcott's theorem. In each part the seventh Cartesian power of the remaining set is contained in the zero locus of the product of all the possible nonzero exceptional polynomials. This product is nonzero of degree at most
$$
D_0=B(2^{B+1}+1)^{(B+1)^7}.
$$
Indeed there are at most $(B+1)^7$ monomials and each coefficient is an integer of absolute value at most $2^B$. A polynomial of degree at most $D_0$ vanishing on the seventh power of any set of more than $D_0$ elements is identically zero by successive univariate interpolation. Each part therefore contributes at most $D_0$ remaining values.

We may take
$$
C_F=2+\#\{t\in F:h(t)\le H_0\}+2^d D_0 .
$$
This proves both projective statements and the local-twist assertion.

## 5. The linear representation and twists

Fix one $j$ and one curve $E$ in the linear fibre at that $j$. Every other such curve is an $F$-form of $E$, classified by a cocycle in $H^1(F,\mu_e)$, where $e=2,4,6$ is the geometric automorphism order. Here the automorphisms preserve the origin. The scaling description of a short Weierstrass equation gives exactly this Galois module.

For $e=2$ any twist retaining the linear representation yields a quadratic character occurring as a one-dimensional subrepresentation of $\operatorname{End}(E[p])$ by an intertwining isomorphism. Distinct characters give linearly independent lines, so at most four occur.

For $e=4,6$ put $L=F(\mu_e)$ of degree at most two. Over $\overline{\mathbf F}_p$ the generator of $\mu_e$ acts on $E[p]$ with two distinct inverse eigenvalues of order $e$. Indeed its determinant is one by the Weil pairing, it is semisimple since $p\nmid e$, and the scaling action on $E[p]$ is faithful by the point argument of Section 3 in characteristic zero. The two lines are preserved by $G_L$. Write $\chi_1,\chi_2$ for their characters. On restricting a twist to $G_L$, the characters become $\chi_1\eta,\chi_2\eta^{-1}$ for the restriction of the cocycle under a faithful identification of $\mu_e$ with the eigenvalue group. Equality of the unordered pairs allows at most two choices of $\eta$.

The kernel of restriction on these cohomology classes is $H^1(\operatorname{Gal}(L/F),\mu_e)$ by inflation-restriction. It has size at most two, since in the nontrivial case the involution acts by inversion and coboundaries are squares. This again gives at most four classes per $j$, proving the linear assertion.

For the standard local and twisting facts used above see Silverman, *The Arithmetic of Elliptic Curves*, Chapters III, VII and X, and *Advanced Topics in the Arithmetic of Elliptic Curves*, Chapter V. For the connection with twists of the modular curve and the distinct isogeny-class question see [Local points on twists of $X(p)$](https://arxiv.org/abs/2509.04294).

