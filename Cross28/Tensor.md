# A fixed binary tensor pair with undecidable prime denominators

A positive integer $D$ has support $\pi(D)$, the finite set of primes dividing it. A family $\mathcal U$ of finite prime sets is upward closed if it is closed under adjoining any finitely many primes.

**Theorem 1.** The following are exactly the possible prime-support tests for exact integral tensor catalysis: all computably enumerable upward closed families $\mathcal U$ of finite prime sets. More precisely, from an enumeration of any such family one can construct **two fixed nonzero binary three-tensors** $X,Y$ of the same format. For every $D\ge 1$ the following are equivalent.

1. $\pi(D)\in\mathcal U$.
2. There is a nonzero finite integer tensor $K$ and a restriction
$$
 X\boxtimes K\longrightarrow (D^3Y)\boxtimes K
$$
by three integer matrices.
3. The restriction is possible with $K=J_d$ for every sufficiently large $d$, where $J_d$ has format $(1,d,d)$ and its only slice is the identity.
4. $X^{\boxtimes n}\longrightarrow D^{3n}Y^{\boxtimes n}$ by integer matrices for some $n\ge1$.
5. The same holds for every sufficiently large $n$.

The product groups corresponding tensor factors. A restriction allows arbitrary linear maps at the three sites. In particular (2) permits mixing the given tensor with the auxiliary coordinates. For **every** unital subring $R\subseteq\mathbb Q$, the four conversion conditions with $D=1$ over $R$ hold precisely when some $S\in\mathcal U$ consists entirely of primes inverted in $R$.

The converse assertion concerns tests depending only on support. Indeed all integral conversion witnesses can be enumerated, and scaling all maps by an integer proves monotonicity for divisibility. A support-dependent test is therefore computably enumerable and upward closed. We do not assert that arbitrary tensor spectra depend only on support.

**Corollary.** There is a single binary pair for which (2) and (4) are computably enumerable complete even when the only input is a prime $D$. The pair works at denominator one over every $\mathbb Z_{(p)}$ and $\mathbb Z_p$, and fails at denominator one over $\mathbb Z$. Its integral spectrum has infinitely many minimal elements for divisibility. On the accepted prime inputs neither minimum catalyst width nor minimum successful power has any total computable upper bound as a function of the prime.

Indeed take all finite sets meeting an infinite computably enumerable complete set of primes, for example by indexing the primes by the positive integers and using the halting set. At each $p$ one may invert a different accepted prime, while the empty support is rejected. Every accepted prime is minimal. The last claim will follow also from the width bound in Section 5.

## 1. Arithmetic information from the first exit

We use the marked pencils and first-exit argument of [S. Barez, *Universality of exact tensor catalysis*, §§3–6 and 16](https://hexagonmath.org/2612.06915v1). Recovery of a matrix solution over the fraction field alone would lose the information in this problem. We prove a localized version. The additional ingredient is recurrence of the anchor orbit on finite quotients of a lattice. Related arithmetic questions appear in [Liu and Liu on denominator spectra](https://hexagonmath.org/2612.08714v1) and [on descent](https://hexagonmath.org/2612.09147v1).

Work over $R=\mathbb Z[S^{-1}]$ for any set of primes $S$. These are all the unital subrings of $\mathbb Q$, by Bézout. Given integral square source slices $M_i$ of common side $s$ and scalar target slices $N_i$, assume $M_1=E_{00}$ and $N_1=1$. Repeat each matched pair three times. Index the resulting pairs by $1,\ldots,m$, anchor first. For integers $b>s$, $H>4mb$ add the same diagonal marker to the source and target pencils by block sum:
$$
 \mathcal D(x)=\bigoplus_i x_i I_{H+ib}\ \oplus\
 \bigoplus_{i<j}(x_i+x_j)I_H,\qquad
 A(x)=M(x)\oplus\mathcal D(x),\quad B(x)=N(x)\oplus\mathcal D(x).
$$
Here $M(x)=\sum_i x_iM_i$ and similarly for $N$. Matrices $A_1,B_1$ have the same rank $r=mH+b+1$, and all nonzero Smith entries one.

**Lemma.** Suppose that for every $i=1,\ldots,s-1$ the list includes the tie slice $E_{i0}+E_{0i}$ with target zero. If $A\boxtimes K\to B\boxtimes K$ over $R$ with $K\ne0$, then there exist a positive $d$ and matrices $P,Q$ over $R$ of sizes $d\times sd$ and $sd\times d$ with
$$
 P(M_i\otimes I_d)Q=N_i I_d\quad\text{for every }i.
 \tag{1}
$$

**Proof.** Over $\mathbb Q$ let $W$ be the nonzero matrix slice space of $K$. For $z\in W^m$ write $A[z]=\sum_i A_i\otimes z_i$, likewise for $B$. Both parametrizations are injective by the markers. With the two matrix-side maps $L,T$ (one transposed), the span of $LA[z]T$ contains $B[W^m]$ by contraction on the first site. Hence dimension forces equality and there is an invertible rational map $G$ with
$$
 LA[z]T=B[Gz].
$$

In fact $G$ acts invertibly on $\Lambda^m$, where $\Lambda$ is the $R$-span of the original slices of $K$. To see this, precomposing integral output covectors with the first site map gives $B[\Lambda^m]\subseteq B[G\Lambda^m]$. Conversely the singleton markers show that $G$ takes the saturated lattice $(W\cap\operatorname{Mat}(R))^m$ into itself, with the rectangular format of the slices understood. Thus the determinant of $G$ lies in $R$ and so does its inverse by the first inclusion. Both lattices are free of full rank over the PID $R$. Consequently both inclusions are equalities.

Choose $w\in\Lambda$ of minimum nonzero rational rank $\rho$ among $W$, clearing denominators. Let $l$ be the first positive exponent for which $G^l(\mathbb Q^m\otimes w)$ is not contained in the first label $e_1\otimes W$. Such an exponent exists since otherwise the span of all positive iterates would be invariant also under $G^{-1}$ and would contain the starting space. Thus $l\le m\dim W$ by stabilization of the increasing spans. Since the two pencils have identical rank on the first label, iteration gives
$$
 \operatorname{rank} B[G^l(x\otimes w)]\le \rho\operatorname{rank} A(x).
$$
Here and below ranks are over $\mathbb Q$.

For clarity we give the marker comparison. If $u$ labels of an output $z$ are nonzero then singleton and crossing pair blocks give a rank lower bound
$$
 \rho\left(u(m+1-u)H+b\sum_{j:z_j\ne0}j\right).
$$
For $x=e_i$ this is at most $\rho(mH+ib+s)$, forcing one label $j(i)\le i$. Indeed for $2\le u<m$ the coefficient of $H$ exceeds $m$ and for $u=m$ the sum of indices excludes equality. Write the corresponding matrix as $w_i$. The first label stays first with rank $\rho$. For $x=e_i-e_j$ the upper bound is $\rho((2m-2)H+(i+j)b+s)$. If the two output labels differ and the corresponding matrices differ, the extra pair block gives rank at least $\rho(2m-1)H$, impossible. There are at least two different labels by exit, so all $w_i$ are equal. Injectivity forces the label permutation to be identity. Thus
$$
 G^l(x\otimes w)=x\otimes w',\qquad\operatorname{rank} w'=\rho .
$$

**Preservation of determinantal ideals.** The one-step rank comparison at the first label alone shows that $G^j(e_1\otimes w)=e_1\otimes w^{(j)}$ for every $j\ge0$, with all these matrices in $\Lambda$ of rank $\rho$. In particular $w^{(l)}=w'$. At each step
$$
 L(A_1\otimes w^{(j)})T=B_1\otimes w^{(j+1)}.
$$
By reading a single diagonal copy on the right, every entry of $w^{(j+1)}$ is obtained by left and right multiplication of the direct sum of $r$ copies of $w^{(j)}$, with zeros allowed. For the determinant argument use **all** copies: the ideal of maximal nonzero minors of the entire right side is contained in that on the left before applying $L,T$, by Cauchy–Binet. These two ideals are the $r$th powers of the corresponding ideals of $\rho$-minors of the auxiliary matrices.

For each prime $p\notin S$ the minimum valuation of a nonzero $\rho$-minor is therefore nondecreasing along the orbit. It is constant. Indeed $G$ acts bijectively modulo $p^k$ on a finite free quotient of $\Lambda^m$ for each $k$, so the starting matrix recurs modulo $p^k$ at arbitrarily late times. Take $k$ larger than the initial minimum. In particular the products of the nonzero Smith entries of $w,w'$ are associates over $R$.

**Integral extraction.** Apply $L,T$ repeatedly, supplying a fresh anchor $A_1$ at each step after the first and retaining the previous output anchor $B_1$. Before exit the output pencil is supported on the first label, so these fixed operations yield a simultaneous sandwich over $R$
$$
 A(x)\otimes A_1^{\otimes(l-1)}\otimes w
 \longmapsto B(x)\otimes B_1^{\otimes(l-1)}\otimes w'.
$$
Put the auxiliary matrices after $A(x),B(x)$ in Smith form and discard zero rows and columns (include on the source side and project on the target side as appropriate for left and right multiplication). This gives rectangular matrices $P',Q'$ over $R$ with
$$
 P'(A(x)\otimes U)Q'=B(x)\otimes V,
$$
where $U,V$ are nonsingular diagonal of side $d=r^{l-1}\rho$ with associate determinants. The zero rows and columns on the input contribute nothing to the product and the desired rows and columns on the output may be selected directly.

Split $P',Q'$ into core and marker blocks. Over $\mathbb Q$ choose $x$ with each repeated triple summing to zero but every marker nonzero. This is possible by finite hyperplane avoidance since no singleton or pair sum vanishes identically on that subspace. Both bare cores vanish. The marker block equation forces the two square marker blocks to be invertible over $\mathbb Q$, and the off-diagonal equations force $P'_{12}=Q'_{21}=0$. Thus the core blocks alone give the bare sandwich with $U,V$. Write them as block columns $P_i$ and block rows $Q_i$, now indexed by core coordinates starting at zero. The anchor reads
$$
 P_0 U Q_0=V .
$$
Both $P_0,Q_0$ are invertible over $R$ by the determinant equality. To normalize without dividing by a nonunit of $R$, put
$$
 \widehat P_i=P_0^{-1}P_i,\qquad
 \widehat Q_i=U Q_i Q_0^{-1} U^{-1}.
$$
The second expression a priori is only rational. For the systems we use, all the tie slices $E_{i0}+E_{0i}$ have zero target for $i>0$, so that $\widehat Q_i=-\widehat P_i$ and $\widehat Q_0=I$. Hence the normalized sandwich is integral over $R$ and gives (1). This proves the lemma.

## 2. A matrix presentation of ordinary integers

Let $S$ be as above. We need a supply of matrix variables whose eigenvalues are ordinary nonzero integers even over $R$. Use
$$
 [H,E]=2E,\qquad [H,F]=-2F,\qquad [E,F]=H,\qquad
 Z^2=(H+I)^2+4FE
 \tag{2}
$$
with $Z$ commuting with $E,F,H$. All matrices are rational. Every eigenvalue of $Z$ is a nonzero signed integer of absolute value at most the matrix size. Indeed over $\mathbb C$ its eigenspace is stable under the triple. There choose a nonzero $H$-eigenvector $v$ of eigenvalue $\lambda$ with $\lambda+2$ absent from the spectrum on that eigenspace. Then $Ev=0$ and the nonzero vectors $F^jv$ have distinct weights $\lambda-2j$. If $k\ge1$ is the first zero index, the commutators give
$$
 0=EF^k v=k(\lambda-k+1)F^{k-1}v.
$$
Thus $\lambda=k-1$ and evaluation on $v$ gives $Z^2 v=k^2v$. Conversely dimension $k$ realizes either sign with integral entries. For $0\le j<k$ take
$$
 Hv_j=(k-1-2j)v_j,\qquad Fv_j=v_{j+1},\qquad Ev_j=j(k-j)v_{j-1}
$$
with out-of-range vectors zero and $Z=\pm kI$. Substitution verifies (2). Several prescribed signed integers can be realized at once on their tensor product, one triple per factor. With pairwise commuting $Z$ variables the converse test is simultaneous by a common eigenvector.

Form the computably enumerable set of squarefree positive integers
$$
 \mathcal M=\left\{\prod_{p\in S_0}p:S_0\in\mathcal U\right\},
$$
with empty product one. By the Davis–Putnam–Robinson–Matiyasevich theorem take an integer polynomial $f$ with $m\in\mathcal M$ equivalent, for **all signed integers** $m$, to $f(m,\mathbf t)=0$ for some integer tuple. For instance enforce nonnegativity of the parameter and natural variables by four squares, joining integer equations by a sum of squares. Write each auxiliary integer as a difference of two nonzero signed integers.

Use a separate presentation (2) for $M$ and for each of the signed variables in the differences. Impose pairwise commutation of the resulting $Z$ variables including $M$. Impose $f(M,\mathbf T)=0$ and one inverse equation
$$
 MN=I.
$$
Here $N$ occurs only in the last equation. A positive-dimensional solution over $R$ yields an eigenvalue $m\in\mathcal M$ with $m$ a unit in $R$. Indeed a joint eigenvector supplies the integer relation. The inverse matrix has eigenvalue $1/m$, integral over $R$ by its characteristic polynomial, and $R$ is integrally closed in $\mathbb Q$. Conversely any such $m$ supplies a solution with integral entries except for $N=m^{-1}I$. In particular, if $S=\pi(D)$ then $m\mid D$ by squarefreeness. This is the only denominator needed.

## 3. All sufficiently large sizes and binary coefficients

To allow all sufficiently large dimensions, work in a corner with idempotent $P$. Support every original variable $T$ there by $PT=TP=T$ and replace the unit in the original relations by $P$. Add two free matrices $U_1,U_2$ and require
$$
 I-P=U_1 P U_2 .
$$
Thus the corner has rank at least half the dimension and is free over $R$ as a submodule of a free module over a PID. Restricting to it proves the same necessity. For sufficiency let the constructed solution have size $k$. For any $d\ge 2k$ take a coordinate corner of dimension $k\lfloor d/k\rfloor$, repeat the solution there, and use coordinate partial identifications to match the complement with a subspace of the corner. In particular $N$ is $m^{-1}P$ in this basis.

Use fresh variables to name intermediate products, sums and differences. All intermediate values are integral in these models except $N$ itself. In detail, impose $MN=P$, $PN=N$, $NP=N$ as direct equations without any new variables involving $N$. All other operations involve only integral matrices. For the marked pair use the bare scalar target construction of Barez. In the normalized sandwich (1) each $E_{i0}$ reads variable $X_i$, $E_{0i}$ reads $-X_i$, and $E_{ij}$ reads $-X_i X_j$ for positive indices. Use the anchor and every tie as above. To impose $Z=XY$, $Z=X+Y$, $Z=X-Y$ use respectively
$$
 E_{Z0}+E_{XY},\qquad E_{X0}+E_{Y0}+E_{0Z},\qquad E_{X0}+E_{0Y}+E_{0Z}
$$
with zero target. Here a variable name in a subscript stands for its index. Use separate copies tied by equality if singleton positions repeat, and enforce the unit by $E_{i0}$ with target one. Equality of two variables is encoded by $E_{i0}+E_{0j}$ with target zero. This gives binary entries also on adding the markers.

Conversely the normalized block columns and rows $I,X_i$ and $I,-X_i$ give exactly (1) from any solution. Extend by identity on the marker coordinates (tensored with $I_d$). The first-site map is identity. For $m\mid D$ multiply all three maps by $D$ to get integer maps and output $D^3 B\boxtimes J_d$. Over $R$ when $m$ is a unit no scaling is needed.

## 4. Arbitrary catalysts and equal powers

Take $X=A\boxtimes J_2$, $Y=B\boxtimes J_2$, padding the target with zeros to the same format. Padding can be undone by projection and reinstated by inclusion. If (2) of Theorem 1 holds, work over $R=\mathbb Z[1/D]$, divide the maps by $D$, and absorb $J_2$ into the catalyst. The lemma and Sections 2–3 imply that some $m\in\mathcal M$ divides $D$. This proves (1) of the theorem. Conversely whenever such an $m$ exists, Section 3 gives (3) of the theorem by using size $2d$ on the bare marked pair. A witness for (3) is a witness for (2).

On $n$ copies, the $J_2$ factors supply $J_{2^n}$. For all sufficiently large $n$ use Section 3 to convert each $A$ in turn, returning that whole pair on every step. Local maps compose on grouped sites and the output scalar becomes $D^{3n}$. This proves (5), hence (4). Conversely put $Z'=D^3Y$. A single power conversion supplies a catalyst
$$
 \bigoplus_{i=0}^{n-1}X^{\boxtimes i}\boxtimes (Z')^{\boxtimes(n-1-i)}.
$$
The products with $X$ and $Z'$ have the middle summands in common, and the remaining summands are related by hypothesis. All maps are integral. The same reasoning with no scaling over $R$ proves the subring assertion.

## 5. Width and simultaneous local behavior

For a fixed integer catalyst of width at most $a$ (maximum side), the catalyst after absorption of $J_2$ has side lengths at most $2a$. Thus in Section 1 one has $\rho,\dim W\le 2a$ and $l\le 2am$, where $m$ here is the number of repeated labels. Consequently a successful catalyst forces an accepted squarefree divisor of $D$ bounded by
$$
 2a\, r^{2am}
$$
by the bound on the eigenvalues in (2). For a prime denominator in the corollary this divisor can only be the prime itself. This proves unboundedness without a decision argument.

In fact the same bound applies to every signed integer used in the Diophantine certificate before taking differences. Thus a recursive bound on width for accepted prime inputs would yield a decision algorithm. For each prime, examine the finite box of integer witnesses of twice the resulting bound for the polynomial $f$ at that prime. A solution suffices by construction, and necessity follows from extraction. A recursive bound on the first successful power similarly bounds width by the explicit direct sum in Section 4. Even if the entries of a catalyst of bounded width are allowed arbitrary heights, these conclusions still apply.

In fact for a fixed integer $D$ with any witness, the proof gives an especially simple common catalyst for **all multiples** of $D$ by scaling the maps. On any finite set of allowed primes even the entire restricted spectrum has one common catalyst, by taking $J_d$ with $d$ sufficiently large for the finitely many accepted supports. The failure of uniform width in the corollary thus arises on allowing the prime set to vary.

Finally, the statement for all subrings is simultaneous for this same fixed pair. It describes exactly an enumerable union of positive finite conditions on the inverted primes. Conversely any fixed pair gives such a union, since a witness uses finitely many denominators, and rational witnesses can be enumerated. The construction gives every such union already with binary coefficients and even with the equal-power and unrestricted-catalyst tests agreeing.

