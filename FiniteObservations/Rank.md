# Tensor rank above certified border rank over fields and the integers

## Abstract

Ordinary rank can encode different decision problems on tensors with a common, explicit degeneration. Over a field, diagonal blocks give a sharp first-order formula for the excess rank of powers and allow recovery of the number of infeasible systems in a list. Over the integers, even attainment of the flattening bound is computably enumerable complete on sparse binary arrays with optimal decompositions over the rationals, reals, every p-adic integer ring and every field. A ternary quadratic form forces uniqueness of the possible normalized reduction modulo three. A separate counting argument shows that at least half the number of obstructed summands survives as excess integral rank. Sections 7–10 develop these conclusions. Section 11 combines the integral feasibility test with a graph coloring test for complex border rank in a single binary tensor. All powers in this article are grouped into three modes.

## 1. The gap

Write $R(T)$ for ordinary three-way tensor rank over a field $F$, and $r(T)$ for the rank of the third flattening. In products and powers we group corresponding modes. Write $d_i(T)$ for the rank of the $i$-th flattening and $\delta(T)=R(T)-r(T)$. All tensors in the product estimates are nonzero.

**Theorem 1.** Fix $0<\epsilon<1$. Given a system of polynomial equations over the integers, one can construct in polynomial time a binary three-way tensor $T$, an integer $r$, and an explicit polynomial degeneration from rank $r$. The same array has the following properties over every field. All but one of its $r$ independent matrix slices are rank one with at most 16 ones each. The remaining slice has three ones and rank two.

* Every grouped power $T^a$ has geometric border rank $r^a$. The asymptotic rank over the given field is $r$.
* If the system has a solution in the field, $R(T^a)=r^a$ for every positive $a$.
* Otherwise $R(T)=r+1$, and for **every** $a\ge1$
$$
 R(T^a)\ \ge\ r^a+\left\lceil b^{a-1}/m\right\rceil ,
$$
where $m$ is the first mode dimension and $b=d_2(T)$. The construction makes this at least $r^a+(r^a)^{1-\epsilon}$ whenever $a\ge\lceil 4/\epsilon\rceil$.

A separate polynomial-time construction has the gap $r'$ versus at least $r'+(r')^{1-\epsilon}$ **at one copy** with both border and asymptotic ranks exactly $r'$. Here the number of exceptional slices can grow. The exponent is relative to the promised rank threshold. Neither a constant multiplicative gap nor an exponent in the dense input bit length is claimed.

Thus even if the ordinary optimality question at one copy is answered negatively and a one-term overshoot is certified, the size of the overshoot at high powers can be almost as large on a logarithmic scale as the flattening rank itself. The reason follows from a bound for arbitrary auxiliary tensors.

## 2. A quantitative product inequality

**Lemma 2.** Let $T\in A\otimes B\otimes C$ and $Z\in A'\otimes B'\otimes C'$. Then
$$
 \delta(T\otimes Z)\ \ge\ \max\{\delta(T),\delta(Z)\}.
$$
If $\delta(T)>0$, then
$$
 \delta(T\otimes Z)\ \ge\ \delta(T)-1+
 \max\left\{
  \left\lceil d_1(Z)/d_1(T)\right\rceil,
  \left\lceil d_2(Z)/d_2(T)\right\rceil
 \right\}.                                                   \tag{1}
$$
One can interchange the roles of the factors whenever the corresponding defect is positive.

**Proof.** Replace each mode by its support so its dimension equals the corresponding flattening rank. Restricting and re-embedding preserves ranks. Write $W\subseteq A\otimes B$ and $V\subseteq A'\otimes B'$ for the slice spaces. A tensor's rank equals the minimum dimension of a subspace spanned by simple matrices containing its slice space. Indeed take the span of the first two factors of a decomposition, or conversely use expansion coefficients of all slices in a simple basis as third factors.

Let $E$ be such a minimal space for the product. It contains $W\otimes V$, whose dimension is $r(T)r(Z)$ by the grouped product formula for flattenings. Put $k=\dim E-r(T)r(Z)$. Pick $k$ simple matrices $p_i=x_i\otimes y_i$ in $E$ giving a basis modulo $W\otimes V$, with $x_i\in A\otimes A'$, $y_i\in B\otimes B'$.

Contract the primed modes by $\lambda\in(A')^*$ and $\mu\in(B')^*$ with $(\lambda\otimes\mu)(V)\ne0$. The resulting image of $E$ contains $W$ and is spanned by simple matrices. Its dimension is at most $\dim W+k$, so $k\ge\delta(T)$. Interchange the factors for the other inequality.

Now set
$$
 h=\min\left(k,\left\lfloor\frac{\dim B'-1}{\dim B}\right\rfloor\right).
$$
There exists a nonzero $\mu$ killing $y_1,\ldots,y_h$ by contraction, by the count of scalar linear constraints. Since $B'$ is the support, some $\lambda$ makes the resulting contraction nonzero on $V$. The image of $E$ now has dimension at most $\dim W+k-h$. Hence $k\ge\delta(T)+h$. For positive defect this rules out $h=k$, giving the second ratio in (1). The first follows by interchanging left and right. This argument is valid over finite fields too. $\square$

In particular the property $R=r$ is multiplicative in both directions. The inequality also allows an auxiliary of large first or second support even when its own rank is unknown. It uses **ordinary** simple spanning spaces. Applying the proof to a Grassmannian limit would be incorrect because the simple basis may disappear.

For the diagonal unit tensor of size $s$ this gives only a partial direct sum estimate. In the one-unit defect regime stronger direct sum results are available in [Buczyński, Postinghel and Rupniewski](https://arxiv.org/abs/1902.06582). The auxiliary used below has first support one, so its action repeats a whole system of slices in distinct column blocks with the same row coordinates.

## 3. Compiling a binary instance

First write the input as arithmetic gates. Build integers from one, negation, doubling and addition, and powers by repeated squaring. Use variables for gate values, enforce one constant $v=1$ exactly once and impose zero tests at the outputs. Use separate copies related by equalities to make each gate consume distinct variables and to ensure that each variable occurs in at most three linear terms across the equations. In detail each occurrence can receive its own copy, with equality constraints joining consecutive copies in a path. A copy then occurs once in an original equation and at most twice in ties along the path. This costs linear size in the circuit description. All extensions by these copies and gate values are unique.

Replace $v-1=0$ by
$$
 v-1+zw=0,\qquad w=0
$$
with two new variables. This adds a free $z$ in the affine solution set. Use the index set $I$ of variables plus $u$, the unit coordinate. Write $n=|I|-1$. Make bilinear forms $B_h$ on two copies $x,y$ of the ordinary coordinates.

1. Add $x_i y_u-x_u y_i$ once per variable.
2. Write a product as $x_i y_j$, a linear term as either $x_i y_u$ or $x_u y_i$, and one as $x_u y_u$. Distribute linear occurrences of each variable between the two orientations with at most two in either orientation. Use $x_z y_w$ in the modified constant equation.

There are $l$ forms. Each ordered monomial occurs in at most three forms with coefficients in $\{1,-1\}$, since product inputs have individual copies, and each orientation of a linear term gains just one tie. Write $B_h[M]$ for the corresponding linear functional on ordinary matrices.

Adjoin coordinate $0$ and two slack coordinates $h+,h-$ per equation on both sides. In side $m=2+n+2l$, impose the following linear equations on matrices $M$, where $\tau=M_{00}$.
$$
 \begin{split}
 M_{0u}=M_{u0}&=\tau,\qquad M_{s0}=M_{0s}=0\quad(s\text{ slack}),\\
 M_{h+,h+}-M_{h-,h-}&=B_h[M].
 \end{split}                                                    \tag{2}
$$
Call the resulting subspace $W$. Put $W_0=\ker(\tau|_W)$, and $D=E_{00}+E_{u0}+E_{0u}$. Then $W=W_0\oplus F D$, and $D$ has rank two.

**Binary basis of $W_0$.** Use the following list.

* The units $E_{i0},E_{0i}$ for variable coordinates $i$.
* The units with both indices nonzero and at least one slack, skipping all slack diagonal entries.
* For each $h$ the square of $e_{h+}+e_{h-}$, meaning its outer product with itself.
* For each ordered ordinary pair $i,j$, let $S_{ij}$ contain $h+$ for each positive occurrence of $x_i y_j$ and $h-$ for each negative occurrence. Use the product
$$
 (e_i+\sum_{s\in S_{ij}}e_s)(e_j+\sum_{s\in S_{ij}}e_s)^t.
$$

These products satisfy (2), including in characteristic two. First eliminate the ordinary block using the last group. On each remaining slack pair the two diagonal entries are equal, so the third group eliminates both. The units finish uniquely. This provides a split basis over the integers and after every base change. Every listed product has at most sixteen ones. Adjoining $D$ gives
$$
 r_0=1+2n+(m-1)^2-l
$$
independent slices of a tensor $T_0$. Both row and column supports are full, as the ordinary and slack coordinates occur independently in the span of the outer factors and the row and column spaces of $D$ contain the distinguished coordinate.

**Exact rank.** A simple matrix of $W$ with $\tau\ne0$ can be normalized to $\tau=1$. Reading the zeroth column and row gives its two factors with zeroth and unit entries one and slack entries zero. Equations (2) now impose every bilinear equation, hence the original polynomial system. A solution conversely gives such an outer product, which can replace $D$ in the displayed basis. Over a field, rank $r_0$ requires a simple basis of $W$ and hence this solution. Without one, splitting $D$ gives exactly $r_0+1$. The normalized matrix argument also identifies the affine chart scheme over the integers with the original solution scheme times one affine line. Indeed after fixing $M_{00}=1$, the minors through that pivot give the polynomial identities $M_{ij}=M_{i0}M_{0j}$.

## 4. A degeneration that does not use a solution

Let $s$ be an indeterminate and take
$$
 X(s)=e_z+s(e_0+e_u)+s^2e_w,\qquad
 X(s)X(s)^t=\sum_{j=0}^4 s^j H_j .
$$
Then $H_0,H_1,H_2-D\in W_0$. To verify this, the ordinary coordinates of $z,u,w$ before normalization are $1,s,s^2$. All ties vanish. In the modified constant equation the terms $-s^2$ and $s^2$ cancel. The equation for $w$ starts at degree three. No other gate involves $z,w$ or a nonzero constant. The required zeroth row and column equations hold throughout.

In the displayed slice list replace only $D$ by
$$
 X(s)X(s)^t-s^2(H_2-D)-sH_1-H_0
   =s^2(D+sH_3+s^2H_4),
$$
and scale the other slices by $s^2$. This tensor is a sum of $r_0$ simple polynomial tensors. One uses $X(s)$ twice and the exceptional slice label. All further terms come from the fixed basis of $W_0$, absorbing the three corrections into their third factors. Every factor has degree at most two. The leading coefficient at $s^2$ is $T_0$. Dividing by $s^2$ and using flattenings proves equality of geometric border rank with $r_0$, at every power with threshold $r_0^a$.

Over any field, even without enough scalars for interpolation, group the $a$-fold product of this polynomial decomposition and take the coefficient of $s^{2a}$. Each grouped simple polynomial tensor contributes at most $\binom{2a+2}{2}$ simple tensors, one per distribution of the degree across the three modes. Thus
$$
 r_0^a\le R(T_0^a)\le \binom{2a+2}{2}r_0^a .
$$
This proves asymptotic equality and works over the integers for the upper bound as well.


## 5. Making the gap large at every high power

Fix an integer $L\ge4/\epsilon$, set $P=(2r_0)^L$, and adjoin $P$ new columns and $P$ new slices to $T_0$. Each new slice is one coordinate unit in its own new column on row zero. This gives $T$ with $r=r_0+P$ and $b=m+P$. The degeneration extends by multiplying each added slice by $s^2$. The exact solution test persists, since projecting the enlarged slice space onto old columns sends a spanning family of simple matrices to a spanning family of simple matrices or zeros in $W$. The one-copy negative gap is therefore still exactly one.

Apply (1) with $Z=T^{a-1}$ and $d_2(T)=b$. In the single-copy case one may simply use the one-unit gap. For larger powers the contribution from this ratio is $b^{a-2}$. A stronger estimate uses the original $T_0$ factor. To justify it, the slice space of $T\otimes Z$ contains $W\otimes V$ plus the added-column slices tensored with $V$, on disjoint column blocks. In a minimal simple spanning space pick pivots modulo the **entire** slice space, then contract primed modes as in Lemma 2, and finally delete the new columns. The image must contain $W$. To kill a pivot before this last projection one need only annihilate its old-column component, which imposes at most $m$ conditions on $\mu$. If $k m<d_2(Z)$, all pivots can be killed and the projected image is exactly $W$, impossible in a negative instance. This gives the asserted bound $\lceil b^{a-1}/m\rceil$.

Since $r\le 2P$, $b\ge P$ and $m\le r_0$, we have
$$
 \log_r b\ge1-1/L,\qquad \log_r m\le1/L.
$$
Consequently $\log_r(b^{a-1}/m)\ge a-1-a/L\ge(1-\epsilon)a$ for $a\ge\lceil4/\epsilon\rceil$. For each fixed $a\ge2$ there is also the automatic upper bound $R(T^a)-r^a\le(r+1)^a-r^a=O_a(r^{a-1})$. The lower exponent $a-1-a/L$ can therefore approach the best possible exponent in $r$ under the one-copy promise as closely as desired, by increasing the fixed padding power $L$. The format and construction time are polynomial for fixed $\epsilon$. The simultaneous statement concerns an implicit sequence of powers. Writing a power densely costs polynomial time for each fixed $a$.

For the one-copy amplified version use $T_0\otimes Z_s$, where $Z_s=\sum_{j=1}^s e_1\otimes e_j\otimes e_j$, $s=(2r_0)^L$. Its third flattening rank is $r'=r_0s$. Positive instances have rank $r'$, negative instances have rank at least $r'+\lceil s/m\rceil$ by (1). Indeed $s^\epsilon\ge r_0^2\ge m r_0^{1-\epsilon}$, as needed. This uses the same order-three binary format and keeps every slice sparse. There are now $s$ exceptional rank-two slices. Multiplication by the fixed decomposition of $Z_s$ gives the degeneration and the identical coefficient argument for asymptotic rank. This concludes Theorem 1.

**Complexity.** For each fixed field, Boolean circuit satisfiability is encoded by equations $x^2=x$, $z=xy$, $z=1-x$, and output one. Thus the amplified promise is NP-hard, even with the certificate of minimal border rank supplied. Over the reals it is hard for the existential theory of the reals. Weak and strict positivity are expressed by $x=y^2$ and $xy^2=1$, nonvanishing by $xy=1$, and disjunctions by Boolean selectors activating the chosen equations. In particular for every fixed $0<\eta<1$, an algorithm guaranteeing additive error $(r')^{1-\eta}$ would decide these problems by choosing a smaller gap exponent parameter $\epsilon<\eta$ and padding to a sufficiently large threshold. This is hardness of exact rank approximation on a promised class. All the border-rank answers on this class are supplied.

## 6. A local-global failure growing through all powers

Start from the single integral equation
$$
 (x^2-13)(x^2-17)(x^2-221)=0.
$$
There is no rational root. Real roots exist, and there is a root in $\mathbb Z_p$ for every prime. At odd primes away from $13,17$, at least one of the three constants is a quadratic residue since the product of two nonsquares is a square. At 13 use $17\equiv4$ and at 17 use $13\equiv8^2$. Lift the unit square root one digit at a time using its invertible doubled value. At 2 start from a square root of 17 modulo 8. For $k\ge3$ adding $2^{k-1}$ to an odd candidate toggles the $2^k$ digit of the square, preserving all lower digits. These corrections converge to a 2-adic solution. Chinese remaindering supplies solutions modulo every integer greater than one.

For the binary array of Theorem 1 this gives rank exactly $r^a$ over the reals, all $p$-adic fields and their rings of integers, and every nontrivial finite congruence ring. Indeed the solution gives a triangular basis replacement over each ring, and reduction to a residue field gives the lower bound. Over $\mathbb Q$ and $\mathbb Z$ the rank is at least $r^a+(r^a)^{1-\epsilon}$ at every indicated high power, by extension from the integers to the rationals for the integral lower bound. The integral rank still has $a$-th root tending to $r$ by the coefficient upper bound. Thus even mutually compatible optimal local decompositions at every power coexist with a growing global shortfall.



## 7. A sharp leading term over fields

Let $I_P$ denote the three-way diagonal unit tensor of size $P$. Direct sums always use disjoint coordinates in **all three** modes. Write $C_i$ for instances of Section 3, $s_i=r(C_i)$, and $u_i=1$ if the corresponding equations have no solution in the field, zero otherwise. Repetitions are allowed.

**Theorem 3.** For $P\ge1$, put
$$
 T=I_P\oplus\bigoplus_{i=1}^n C_i,\qquad
 S=\sum_i s_i,\quad r=P+S,\quad u=\sum_i u_i .
$$
Then $R(T)=r+u$. The same explicit border and asymptotic certificates apply, and for every $a\ge1$
$$
 a u P^{a-1}\ \le\ R(T^a)-r^a\
 \le\ (r+u)^a-r^a\ \le\ a u(r+u)^{a-1}.                    \tag{3}
$$

**Proof.** We use [Buczyński, Postinghel and Rupniewski, Theorem 1.2](https://arxiv.org/pdf/1902.06582#page=2). A summand concise in a mode of dimension $s$ and of rank at most $s+2$ is rank additive with any other summand over any field. Every $C_i$ satisfies this hypothesis in the third mode, as does a scalar unit. Removing them successively proves the one-copy equality.

Distribute the power over the direct sum, writing $I_P$ itself as $P$ scalar blocks. The words in block labels give independent direct summands because their coordinate sets are disjoint separately in every mode. For each $i$, exactly $aP^{a-1}$ words use $C_i$ once and scalar blocks everywhere else. Each is isomorphic to $C_i$. Remove **only** these words by the cited theorem. Their excesses add, and the remainder costs at least its flattening rank. Submultiplicativity and the difference of powers give the other inequalities. Taking direct sums of the polynomial certificates with the scalar slices multiplied by $s^2$ proves the certificate assertion by Section 4. $\square$

More generally, for a product of distinct lists with parameters $(P_j,r_j,u_j)$, the same proof bounds the excess below by $\sum_j u_j\prod_{h\ne j}P_h$ and above by $\prod_j(r_j+u_j)-\prod_j r_j$. No direct sum assertion for products of two or more hard blocks is required.

For $u>0$, the ratio of the upper and lower bounds in (3) is at most
$\exp((a-1)(S+u)/P)$. Hence for a single negative block the gap is
$(1+o(1))a r^{a-1}$ uniformly along any sequence with $a(S+1)/P\to0$. This attains the leading constant allowed by the rank of one copy. The added coordinates are now symmetric between rows and columns. With $P=(2S)^L$ and $L\ge4/\epsilon$, one has $\log_r P\ge1-1/L$, so for $a\ge\lceil4/\epsilon\rceil$ the same near-linear gap as in Section 5 follows. For unbounded $a$ at fixed $P$, the coefficient estimate of Section 4 can improve the upper bound in (3).

**Exact recovery at a prescribed power.** Fix a positive integer $A$ and choose $P\ge 8An(S+n)$ for $n\ge1$. Simultaneously for all $1\le a\le A$,
$$
 u=\left\lfloor\frac{R(T^a)-r^a}{aP^{a-1}}\right\rfloor .
$$
Indeed the quotient lies between $u$ and $u\exp(1/(8n))$, strictly below $u+1$, by $e^t-1\le 2t$ for $0\le t\le1/8$. The count concerns infeasible systems among an explicit list. It does not count solutions within a system.

**Corollary 4.** Over any fixed finite field, deciding whether a tensor of third flattening rank $r$ has rank exactly $r+1$ is DP-complete. For each fixed $a$, deciding whether the power rank lies in a given inclusive interval is also DP-complete. Hardness holds with the above certificates and just two exceptional base slices.

Indeed DP consists of intersections of an NP language with a coNP language. Upper rank bounds over a fixed finite field have polynomial-size witnesses for fixed $a$, since a dense power has polynomial size and the coordinate expansion caps the necessary length. An interval is one upper test and the complement of another. For hardness take Boolean formulas $\phi,\psi$ with disjoint variables after renaming. Compile $\phi$ and $\phi\land\psi$ as in Section 5. Exactly one is infeasible precisely in the SAT–UNSAT case, a DP-complete problem by [Papadimitriou and Yannakakis](https://doi.org/10.1016/0022-0000(84)90068-0). At $a=1$ test $r+1$. At any fixed $a$ use the interval from $r^a+aP^{a-1}$ through $r^a+2aP^{a-1}-1$. This gives deterministic many-one reductions.

## 8. An integral normalization theorem

For an integer tensor let $R_{\mathbb Z}$ count summands with three integral factors. Flattening dimensions are measured over $\mathbb Q$. A split integral slice basis means that the columns of the flattening, viewed as vectors of entries, have an integral left inverse. If there are $s$ such slices and the tensor has integral rank $s$, its simple matrix factors form a **unimodular** basis of their lattice. In fact writing the flattening as $M=XY$ with $Y$ square, an integral left inverse $L$ gives $(LX)Y=I_s$. Consequently $Y$ is unimodular and $X=MY^{-1}$. Conversely a basis of integral outer products gives an integral decomposition by expanding each slice.

The previous field argument alone is insufficient. The pivot values of such a basis generate the unit ideal, yet a list such as $2,3$ need not contain a unit. We enforce proportionality modulo three of all basis candidates with nonzero rational pivot.

**Lemma 5.** Every integer $x$ admits integer $b,c,d$ with
$$
 b^2+c^2+3d^2=1+6x^2.                                        \tag{4}
$$
Every rational solution has $x,b,c,d$ integral at three.

**Proof.** The classical representation theorem for $b^2+c^2+3d^2$ excludes precisely the positive integers $9^j(9k+6)$ with $j,k\ge0$, as recorded in [A generalization of Mordell to ternary quadratic forms](https://arxiv.org/pdf/1508.02694#page=1). Our target is 1 modulo 3. For the other direction write $\nu=\nu_3$, allowing $+\infty$ at zero. Since $-1$ is a nonsquare modulo three, the valuation on the left equals
$$
 \min\{2\nu(b),2\nu(c),1+2\nu(d)\}.
$$
If $\nu(x)<0$, the right side has odd valuation $1+2\nu(x)$ with leading unit 2 modulo three. An odd minimum on the left comes from $3d^2$ alone and has leading unit 1. This contradiction gives $\nu(x)\ge0$, after which the minimum formula gives the remaining assertions. $\square$

**Theorem 6.** Given an integral polynomial system $\mathcal E$, there is a polynomial-time binary tensor $C$ of the format and sparsity of Section 3 with split flattening rank $s$, such that
$$
 R_{\mathbb Z}(C)=
 \begin{cases}
 s & \mathcal E(\mathbb Z)\ne\varnothing,\\
 s+1 & \mathcal E(\mathbb Z)=\varnothing .
 \end{cases}
$$
Every output, including every negative instance, has rank $s$ over $\mathbb Q,\mathbb R$, every $\mathbb Z_p$, every field, and every $\mathbb Z/N\mathbb Z$ for $N>1$. All these equalities persist at the respective flattening thresholds in every power. The geometric border rank and the integral asymptotic rank both equal $s$.

**Proof.** Add a variable $t$ and replace each equation $f=0$ by
$$
 (2t-1)(3t-1) f=0 .
$$
Over the integers the new system is equivalent for existence. It has a rational solution with $t=1/2$ and all other inputs zero. It has solutions over every p-adic integer ring, using $t=1/3$ at two and $t=1/2$ elsewhere.

For each input $x$, including $t$, introduce four stored coordinates $X,B,C',D'$ and impose
$$
 B^2+(C')^2+3(D')^2=9+6X^2 .
$$
These store three times $x,b,c,d$ in (4). In each modified equation substitute $x=X/3$ for all inputs and clear denominators. This step has polynomial cost even for arithmetic circuits. Associate to each gate a numerator circuit and a nonnegative exponent of three in its denominator. Add exponents at products, align them by the maximum at sums, and build the necessary powers of three by repeated squaring. The bit lengths of exponents grow at most linearly with circuit depth. No division is used in the resulting circuits.

Every integral solution of the original system lifts by Lemma 5. Conversely every rational point of the stored system has **all** stored inputs in $3\mathbb Z_{(3)}$, by dividing by three and applying Lemma 5. Here $\mathbb Z_{(3)}$ denotes the rationals with denominator prime to three. In particular integral stored inputs of a solution are divisible by three in $\mathbb Z$, so they recover an integral solution of the original equations. All gate values are integral at three and have fixed residues there because they are polynomial expressions in inputs reducing to zero.

The rational solution above lifts using $b=1/2,c=3/2,d=0$ for $x=1/2$, and $b=1,c=d=0$ for zero. Every local solution lifts as well. For any $x\in\mathbb Z_p$, take ordinary integers converging to it and extract a convergent subsequence of the triples from Lemma 5 by compactness of $\mathbb Z_p^3$. Equation (4) passes to the limit. Reducing and applying the Chinese remainder theorem gives solutions in all finite congruence rings. Every field contains either the rationals or a prime field, giving the field assertion for the stored system.

Apply Section 3 with one further equation $zv=0$, encoded as $x_z y_v$, where $v$ is the variable forced to one by $v-1+zw=0,\ w=0$. This forces $z=0$ on the chart. The new monomial is fresh, so the occurrence bound holds. Any copy ties on $v$ still hold along the path of Section 4, since all copies of $v$ there vanish. The new equation also vanishes on that path. Thus the same binary basis and polynomial certificate work. All normalized rational matrices in the chart now have the **same** reduction modulo three. Indeed the two factors consist of zeros, ones and the stored inputs and gate values with their determined residues. The pivot entry is one.

Suppose $R_{\mathbb Z}(C)=s$. Take the unimodular simple basis supplied at the start of this section. For each of its matrices $M$ with $\tau(M)\ne0$, the rational matrix $M/\tau(M)$ is in the chart just analyzed. Hence $M\bmod3$ is its fixed reduction multiplied by $\tau(M)\bmod3$. The basis stays independent modulo three by splitness. **At most one** basis matrix can have nonzero rational pivot, and one must, as the slice $D$ has pivot one. Its pivot therefore divides one in $\mathbb Z$. After changing sign it gives an integral normalized matrix, hence an integral solution. The converse is the basis replacement of Section 3. Splitting the exceptional slice bounds the excess by one. Local solutions and the certificate of Section 4 prove all remaining claims, using rational extension for the integral lower bound and residue fields for local lower bounds. $\square$


## 9. How much integral defect survives direct sum?

Ordinary rank additivity over a field cannot detect the obstruction in Theorem 6. Indeed the rational rank always attains the flattening bound. The following estimate counts how many blocks can be affected by terms outside the rational slice space.

**Lemma 7.** Let $T=\bigoplus_b T_b$ be a finite direct sum of integer tensors, let $s_b$ be their rational third flattening ranks, and let $N$ count the blocks for which $R_{\mathbb Z}(T_b)>s_b$. Then
$$
 R_{\mathbb Z}(T)\ \ge\ \sum_b s_b+\lceil N/2\rceil .            \tag{5}
$$

**Proof.** Choose a minimal integral decomposition with $q$ terms and write its nonzero simple matrix factors as $S_i=x_i y_i^t$. All vector space arguments in this proof are over $\mathbb Q$. Let $W=\bigoplus_b W_b$ be the rational slice space, with $W_b\subset A_b\otimes B_b$ and $A=\bigoplus_b A_b,\ B=\bigoplus_b B_b$. Write $E=\langle S_i\rangle$, $k=\dim E-\dim W$. Since the integral slices are integral combinations of the $S_i$, we have $W\subset E$. Select $k$ of the $S_i$ giving a basis modulo $W$, and let $U\subset A,\ V\subset B$ be the spans of their respective left and right factors. Both have dimension at most $k$. Subtracting a unique combination of the selected matrices gives, for each $i$,
$$
 S_i=D_i+P_i,\qquad D_i\in W,\qquad
 P_i\text{ in the selected span }\subset U\otimes V.
$$
The operation $S_i\mapsto D_i$ extends linearly to a projection $E\to W$ fixing all slices. In particular the same integral expansion coefficients express the original slices in the possibly rational matrices $D_i$.

Call a term external if $S_i\notin W$. All remaining terms are internal to a single block, since a nonzero simple block diagonal matrix has just one nonzero block. Let $H$ be the union of supports of the $D_i$ from external terms. We claim
$$
 |H|\le\dim U+\dim V\le2k .                                  \tag{6}
$$
To prove this, build the union one term at a time, writing $J$ for the previously covered blocks and $K$ for the current support. Set $A_J=\bigoplus_{b\in J}A_b$ and likewise for $B_J$. Consider the increase in
$$
 \dim(U\cap A_J)+\dim(V\cap B_J)
$$
when enlarging $J$ to $J\cup K$. Put $d=|K\setminus J|$. The column space of $D_i$, projected modulo $A_J$, has dimension at least $d$ by block diagonality. Its intersection with $U$ has codimension at most one **in the column space before projection**, because the columns lie in $U+\langle x_i\rangle$. These intersecting columns are supported in $K$, so the first dimension increases by at least $d-1$. The same reasoning applies to rows. For $d\ge2$ this gives the desired total increase of at least $d$.

Suppose $K\setminus J=\{b\}$ and both increases vanish. Then $x_i\notin U+A_J$. Otherwise every column of $D_i$ lies in $U+A_J$ and in $A_{J\cup K}$, hence in $A_J$ by the zero increase, contradicting its nonzero block $b$. Similarly $y_i\notin V+B_J$. Outside column block $b$ every column of $D_i$ lies in $A_J$. The equation $S_i=D_i+P_i$ then forces $y_i$ to vanish outside $B_b$. Transposing gives $x_i\in A_b$. Now each column of $P_i=S_i-D_i$ lies in $U\cap A_{J\cup K}\subset A_J$. Thus $S_i$ equals the $b$-block of $D_i$, contradicting externality. The case $d=0$ requires no increase. Summing proves (6).

For each block outside $H$, projecting the integral slice expansions in the $D_i$ onto that block leaves only internal $S_i$ of the block. Consequently those terms give an integral decomposition there. If the block is obstructed, at least $s_b+1$ such terms are present in a space of dimension $s_b$. Each such block contributes an independent rational relation among the original $q$ matrices, since the index sets are disjoint. Therefore
$$
 N\le |H|+q-\dim E\le 2k+q-\dim E\le2(q-\dim W).
$$
This proves (5). The argument never assumes integral coefficients for the correction matrices $P_i$. $\square$

**Theorem 8.** For $C$ of Theorem 6 let $T=I_P\oplus C,\ r=P+s,\ P\ge1$. If the input has an integral solution, every power has integral rank $r^a$. Otherwise, simultaneously for all positive $a$,
$$
 r^a+\left\lceil aP^{a-1}/2\right\rceil
 \ \le\ R_{\mathbb Z}(T^a)\
 \le\min\left\{(r+1)^a,\binom{2a+2}{2}r^a\right\}.            \tag{7}
$$
All the field and local ranks of Theorem 6 are $r^a$ in either case. In particular, the additive discrepancy over the integers has order $r^{a-1}$ for fixed $a$ when $P\ge s$.

Indeed the same word expansion as in (3) gives at least $aP^{a-1}$ obstructed blocks. Apply (5), the single-copy splitting and the coefficient bound. If $P=(2s)^L,\ L\ge4/\epsilon$, the lower discrepancy is at least $(r^a)^{1-\epsilon}$ for all $a\ge\lceil4/\epsilon\rceil$, by the logarithm estimate in Section 7 and $a/2\ge1$. The local decompositions can be chosen compatibly across powers by tensoring a single local basis replacement. Choosing them over each $\mathbb Z_p$ also gives compatible reductions at every finite modulus.

At one copy one may instead sum $M$ copies of $C$ and use (5) to separate $r'=Ms$ from at least $r'+\lceil M/2\rceil$. Taking $M=(2s)^{\lceil 2/\epsilon\rceil}$ makes this discrepancy at least $(r')^{1-\epsilon}$, since $M^\epsilon\ge 2s^{1-\epsilon}$. The number of exceptional slices grows in this version.

## 10. The computability boundary

A set is computably enumerable if an algorithm halts precisely on its positive instances. Completeness here means completeness under computable many-one reductions.

**Corollary 9.** Attainment of the rational flattening bound by integral rank is computably enumerable complete, even on the binary outputs of Theorem 6 with the explicit degeneration and an optimal rational decomposition supplied. For any fixed $a\ge1$ the corresponding question for the grouped power is likewise complete on the outputs of Theorem 8. No algorithm separates the two cases of (7) on these promised inputs.

The [Davis–Putnam–Robinson–Matiyasevich theorem](https://plato.stanford.edu/entries/goedel-incompleteness/) gives hardness of integral polynomial feasibility, replacing each nonnegative variable by a sum of four integer squares when starting from its natural-number form. Theorem 6 and then (7) give the reductions. For the upper assertion enumerate integer factors of bounded and increasing height and test the finite coefficient identities at the flattening threshold. In particular no total computable function of the tensor encoding length bounds the least height of a successful optimal integral decomposition on all positive instances in this family. Such a function would give a finite search.

For context, [Shitov](https://arxiv.org/abs/1611.01559) proves undecidability for general integral tensor rank, and [Schaefer and Štefankovič](https://arxiv.org/abs/1612.04338) relate tensor rank over a field to existential feasibility. Here the extra requirements are simultaneous equality over all fields and local rings, a split flattening threshold, a sparse binary array, an explicit degeneration, and a quantitative integral gap through powers. No undecidability statement for ordinary rank over $\mathbb Q$ follows.

**A fixed computable field.** There is a separate field version in which the negative gap in (3) is undecidable. Enumerate an infinite computably enumerable complete set $K$ without repetitions, and let $p_j$ be the $j$-th prime above 17, starting at $j=1$. Work in the subfield
$$
 F=\mathbb Q(\sqrt{p_j}:j\in K)\subset\mathbb R .
$$
Index the generators by **enumeration order**. Getting the first $m$ generators always terminates. Products of distinct generators in a finite prefix form a rational basis. To see this, adjoining a nonsquare $\sqrt p$ to a field of characteristic zero makes a base-field element a square only if it or its quotient by $p$ was previously a square, by expanding $(a+b\sqrt p)^2$. Induction and prime valuations show each new prime is a nonsquare before adjoining its root, and the rational square classes killed are exactly the products of the selected primes. This gives effective unique finite coefficient lists, multiplication by reduction of squares, and division by rational linear algebra. Equality and field operations are computable.

Compile the equation
$$
 (x^2-p_j)(x^2-13)(x^2-17)(x^2-221)=0
$$
by Sections 3–4 without the integral modification. Over $F$ it is solvable exactly when $j\in K$. Section 6 still supplies every local solution. Thus even on binary inputs over this one computably presented field, attainment of the certified bound is computably enumerable complete by enumeration of field factors, with (3) governing negative powers. The choice of field is essential to this example. Over a fixed finite field ordinary rank is decidable by finite search, and over $\mathbb C$ both ordinary and geometric border rank are decidable for integer inputs. For ordinary rank test polynomial feasibility. For border rank the kernel of the polynomial parametrization on coordinate rings is computed by elimination from the graph ideal, and its zero set is precisely the Zariski closure. Testing ideal generators there suffices. Computational hardness, an additive discrepancy and undecidability are three different conclusions.


## 11. One binary tensor for both decisions

We now combine the integral test with a complex border-rank test in the same tensor. A useful strengthening of a graph reduction is that a coloring should give a **unimodular** simple basis, while its absence should exclude every nonzero simple matrix. The next construction uses two independent selectors, with five possible values each. The five values guarantee enough shared choices for integral elimination.

**Theorem 10.** From a finite graph $G$, a system $\mathcal E$ of integral equations and $P\ge1$ in unary, one can construct in polynomial time a binary tensor $T$ of split flattening rank $r$ with the following behavior at every power $a\ge1$.

| Condition | Complex border rank | Integral rank |
|---|---|---|
| $G$ has no 3-coloring | $>r^a$ | $>r^a$ |
| $G$ is 3-colorable and $\mathcal E$ has an integral solution | $r^a$ | $r^a$ |
| $G$ is 3-colorable and $\mathcal E$ has no integral solution | $r^a$ | at least $r^a+\lceil aP^{a-1}/2\rceil$ |

In either colorable case all field and local ranks from Theorem 6 equal $r^a$. Here $r=P+h$ with $h$ independent of $P$, so choosing $P=(2h)^L$ as in Section 9 gives the same near-linear integral discrepancy. Binary entries are preserved throughout. We make no uniform bound on slice sparsity in this joint construction.

### 11.1. A binary section for graph coloring

Use two selectors $A,B$ with values in $\{0,1,2,3,4\}$. Make 25 copies of the graph indexed by $(a,b)$ in the selector alphabet squared. Each vertex of each copy is called a site. At a site of copy $(a,b)$ choose one of three colors or one of two dummy symbols $d,e$. Forbid $d$ when $A=a$, and forbid $e$ when $B=b$. Within a copy forbid equal genuine colors at adjacent sites. Exactly one copy is forced to use real colors at every site, namely $(A,B)$. Thus any legal choice gives a proper 3-coloring, and conversely a coloring extends to a legal choice at every setting of the selectors.

Use coordinates $0$ for the constant, four indicators for each selector (omitting value zero), and four indicators per site (omitting $e$). The following integral linear subspace $V_G$ of symmetric matrices describes moments of order at most two. Write $c=M_{00}$, $u_i=M_{0i}=M_{ii}$ for every indicator coordinate $i$. Distinct indicators of the same selector or the same site have zero mutual entry. The entries between selectors are free. Between distinct sites all entries are free except those for forbidden equal genuine colors, which vanish. Write $X_i$ for a site indicator mean and $p_{\alpha i},q_{\beta i}$ for entries with selector indicators $A=\alpha,B=\beta$ respectively, where indices run from 1 to 4. Recover omitted selector means $u_{A0},u_{B0}$ by subtracting the four means from $c$, and put
$$
 p_{0i}=X_i-\sum_{\alpha=1}^4p_{\alpha i},\qquad
 q_{0i}=X_i-\sum_{\beta=1}^4q_{\beta i}.
$$
At each site of copy $(a,b)$ impose just
$$
 p_{a d}=0,\qquad \sum_{i\text{ at this site}}q_{b i}=u_{Bb}.   \tag{8}
$$
All sums over site indicators here concern the four stored symbols. The second equality forbids $e$ at $B=b$.

Over the complex numbers a nonzero rank-one symmetric matrix is proportional to $xx^t$. The diagonal conditions force $x_0\ne0$, and after scaling $x_0=1$ every other entry is zero or one. The exclusions ensure at most one indicator per group, with absence meaning its omitted symbol. Now (8) and the forbidden pairs say exactly that the choice is legal. In particular no nonzero simple matrix exists for an uncolorable graph.

**Binary input basis.** For $p$, when $a\ne0$ drop the forced zero. When $a=0$ use $p_{1d}$ as the dependent coordinate, determined by the equation $\sum_{\alpha>0}p_{\alpha d}=X_d$. For $q$, if $b\ne0$ use the first genuine color in row $b$ as dependent. If $b=0$ use the first genuine color in row 1 as dependent, since then
$$
 \sum_{\beta>0,i}q_{\beta i}=\sum_i X_i-c+\sum_{\beta>0}u_{B\beta}.      \tag{9}
$$
These eliminations use unit coefficients and distinct coordinates. The remaining entries are free integer parameters. We exhibit a basis of actual binary matrices by giving binary choices with unimodular parameter columns.

* For $c=1$, all selector means zero, set $X_1=1$ at each site with $b=0$, using the first genuine color. All other free parameters vanish. For each selector mean separately take that mean one and $c=0$, with all other free parameters zero. Use individual units for all selector pairs and allowed intersite pairs.
* For each site mean $X_i$ take it one with all other free parameters zero. The dependent $p$ or $q$ entries required by this rule are zero or one.
* A free $p$ or $q$ outside any constrained sum gives its own unit. For a free entry in a constrained sum use a previous vector in which the dependent entry is one and move that one to the desired position. For $p$ use the $X_d$ vector. For $q$ with $b>0$ use the $B=b$ mean vector. For (9) use the $X_1$ vector of that site.

Subtracting the previous vectors in the last step leaves units on the associated free coordinates. The first vector's extra site means are eliminated using the second group. This proves unimodularity. The resulting slices specify a binary tensor $H_G$ of split flattening rank $g=\dim V_G$ without using a coloring.

### 11.2. A unimodular simple basis from a coloring

Fix a proper coloring. At every selector setting use it on the active copy. Elsewhere use $e$ whenever allowed, and $d$ otherwise. Include the 25 squares of these baseline choices. The parameters on just the selectors and constant recover the 25 joint cell weights by integer addition and subtraction of marginals, so the baseline squares give a unimodular basis there.

For each site in copy $(a,b)$, consider changing that site alone in a baseline choice. Work modulo intersite entries for the moment. With selector parameters held fixed, its remaining data can be identified with vectors $p_\alpha,q_\beta\in\mathbb Z^4$ for **all** selector values, including zero, obeying
$$
 \sum_\alpha p_\alpha=\sum_\beta q_\beta=X,\qquad
 (p_a)_d=0,\qquad \sum_i(q_b)_i=0 .
$$
The last condition is homogeneous because the selector parameters have been removed. Write $e_i$ for the coordinate vectors of the four stored symbols.

1. At $B=b$ fix one $A\ne a$. Change the baseline $d$ to each genuine color $i$. The vectors $e_i-e_d$ give a unimodular basis for the zero-sum vector $q_b$. Subtract these changes first to eliminate $q_b$.
2. With $q_b=0$, each symbol $i$ now has ordinary integer row and column sums of equal total on a complete bipartite graph. The columns are $B\ne b$. The rows are all $A$ for a genuine color, and $A\ne a$ for $d$. An edge is realized by changing $e$ to $i$ at that setting. Select a spanning tree containing every available diagonal edge $A=B$. This is possible because those edges form a matching. The edge vectors on a tree form an integral basis of such marginals, by successively removing a leaf and assigning its required sum to its incident edge.

Include the changed squares themselves for these choices. Subtracting their corresponding baseline squares gives precisely the differences above. This proves the basis property modulo intersite coordinates. No individual change creates a forbidden edge because every other site of its inactive copy still uses a dummy.

For each allowed intersite pair of stored symbols $i,j$, with copies $(a,b),(a',b')$, choose a value $t$ outside $\{a,b,a',b'\}$. At $A=B=t$ both sites start at $e$, and both single changes are in the selected trees. Include the square with both changes. Subtracting the two single changes and adding back the baseline leaves the unit on this symmetric pair and nothing else. The choice of an allowed pair ensures legality even within one copy. This completes the integral basis. In particular $R_{\mathbb Z}(H_G)=g$ in the colorable case, and the same holds after every field change.

### 11.3. Multiplication preserves the integral obstruction

Let $C$ be the tensor of Theorem 6, with slice lattice $W$. For **any** nonzero integer tensor $H$ with split slice basis of size $g$ and lattice $V$, we claim
$$
 R_{\mathbb Z}(C\otimes H)=sg
 \quad\Longrightarrow\quad
 R_{\mathbb Z}(C)=s .                                          \tag{10}
$$
The product flattening is split by the product of the left inverses. Hence equality gives a unimodular simple basis of $W\otimes V$. Write a simple basis matrix in blocks as $M_{ij}=x_i y_j^t$, now with vectors $x_i,y_j$ on the two matrix modes of $H$. If $M_{00}\ne0$, the linear equations of $W$ give $x_u=x_0,\ y_u=y_0$, and zero slack vectors. The variable ties give $x_i y_0^t=x_0 y_i^t$, forcing $x_i=\lambda_i x_0,\ y_i=\lambda_i y_0$ for a common rational scalar per variable. Thus
$$
 M=N\otimes M_{00}
$$
where $N$ is a normalized rational chart matrix of $W$ and $M_{00}\in V$. By Theorem 6 every such $N$ has one common reduction modulo three. Consequently all basis matrices with nonzero rational pivot block reduce into a space of dimension at most $g$. Independence modulo three bounds their number by $g$. Projection onto the pivot block maps the product lattice onto $V$ since $D_{00}=1$. Hence there are exactly $g$ such matrices and their pivot blocks form an integral basis of $V$. Each block therefore admits an integral functional on the ambient entries taking it to one, by splitness. Applying that functional to the blocks of $M$ recovers an **integral** $N$, proving (10).

### 11.4. Border rank in the absence of a coloring

Set $T=I_P\oplus (C\otimes H_G)$ and $h=sg$. In the colorable case (10), the simple basis of Section 11.2 and Lemma 7 applied to the words with just one nonscalar block prove the last two rows of Theorem 10.

In the uncolorable case every power splits into $P^a$ scalar blocks and other blocks each involving $H_G$. No such other block has a nonzero simple matrix in its slice space. Otherwise fixing row and column indices outside an $H_G$ factor at some nonzero entry yields a nonzero simple matrix in $V_G$. A simple block diagonal matrix uses just one block. Thus the full slice space has only $P^a$ projective simple points, the scalar units.

Here one must rule out collisions in a limiting simple basis. If the complex border rank were $r^a$, one could take tensors of rank at most $r^a$ converging to the given power. The polynomial image of lists of simple factors is constructible by [Chevalley's theorem](https://stacks.math.columbia.edu/tag/054K), hence Euclidean dense in its complex Zariski closure. The slice spaces converge since the limiting slices are independent, as seen in a nonvanishing maximal minor chart. Each nearby space has a basis of $r^a$ simple matrices. By projective compactness, label them and pass to a subsequence with all points converging. Two must converge to the same unit because $P^a<r^a$. Normalize both at that unit entry. Their differences divided by their Frobenius norms of difference have a subsequential unit limit in the limiting slice space with pivot entry zero. The two-rowed minors through the pivot force every entry outside the pivot row and column of this limit to vanish. Indeed such entries before subtraction are products of two coordinates tending to zero, so their differences are little-oh of the norm of the matrix difference. Block diagonality kills the remaining off-pivot entries, a contradiction. This proves Theorem 10.

The graph part uses the classical NP-hardness of [three-colorability](https://doi.org/10.1016/0304-3975(76)90059-1). For comparison see David Ganz, [Complex Tensor Border Rank Is NP-Hard](https://hexagonmath.org/2612.02001v1). In Theorem 10, fixing a feasible integral system gives the binary border-rank reduction. Fixing a colorable graph instead gives the integral undecidability reduction. The same array construction carries both questions, with the graph controlling whether the integral obstruction can be studied at the geometric minimum.



### 11.5. A field consequence of the same product

**Corollary 11.** On binary complex tensors the joint test
$$
 \underline R_{\mathbb C}(T^a)=r^a\quad\text{and}\quad
 R_{\mathbb C}(T^a)>r^a
$$
is DP-hard for every fixed $a\ge1$, where the underline denotes border rank. For every $0<\epsilon<1$ and fixed $a\ge\lceil4/\epsilon\rceil$, the strict ordinary inequality can be replaced by $R_{\mathbb C}(T^a)\ge r^a+(r^a)^{1-\epsilon}$. The hardness holds for distinguishing this joint case from the union of failure of border minimality and ordinary attainment. No DP upper bound over the complex numbers is asserted.

**Proof.** Reduce SAT–UNSAT. Convert the first formula to a graph by the usual reduction to three-colorability. In Section 11.4 replace $C$ by the **unmodified** tensor of Sections 3–4 for Boolean satisfiability of the second formula. If the graph is uncolorable, the absence-of-simple-matrices argument is unchanged. Otherwise $H_G$ has its optimal decomposition and the polynomial degeneration of $C$ gives border minimality in all powers. Ordinary minimality of $C\otimes H_G$ holds exactly when the second formula is satisfiable, by Lemma 2 and submultiplicativity. In the unsatisfiable case Lemma 7 applies over the field as well. Its entire proof then uses that field in place of both the rational and integral scalars. In the power expansion at least $aP^{a-1}$ blocks are obstructed, giving (7)'s lower bound and hence the claimed gap. $\square$

The two substitutions for $C$ explain the scope of the construction. In Corollary 11 the second decision is an ordinary rank question over the very field used for border rank. In Theorem 10 integrality is the remaining obstruction even after all field ranks have been fixed.

### Finite checks and scope

Run `python -B rank.py` with Python 3.10 or later and assertions enabled. The script checks the binary basis and coefficient identities for a circuit, enumerates the one-dimensional extensions of a small product over the two-element field, and checks local roots through modulus 1000. It tests the ternary form and the rounding interval, enumerates dimension increments for four scalar blocks over the two-element field, verifies the two kinds of local determinant in each of 25 selector types, and checks all 10,000 ordered symbol-pair choices for the common diagonal setting. These computations supplement the proofs. They cannot establish the universal assertions or resolve priority.
