# Prescribing rank and subrank over every localization of the integers

What can happen to the cost of constructing a tensor and the size of a diagonal tensor extracted from it as one allows more primes in denominators? On any finite set of primes the only restrictions on the two optimality tests are monotonicity and computable enumerability. One varying entry suffices, and the tensor can be made optimal in both directions as soon as a prime outside the set is allowed.

## Theorem

Fix **any** finite set $S$ of rational primes, possibly empty. For each $U\subseteq S$ choose two computably enumerable sets of integers $A_U,B_U$. Assume

$$
U\subseteq V \implies A_U\subseteq A_V,\quad B_U\subseteq B_V.
$$

For arbitrary sets of primes $U$ put $D_U=\mathbb Z[1/p\mid p\in U]$, and set both predicates to all of $\mathbb Z$ when $U\not\subseteq S$. These rings exhaust the unital subrings of $\mathbb Q$, since a reduced fraction in a subring gives the reciprocal of its denominator by Bézout.

There are fixed $n,r$ and an $n\times n\times r$ pencil

$$
T(e)=T_0+eE
$$

where $T_0$ is binary and $E$ is a single coordinate unit at a zero of $T_0$. All three flattenings have integral left inverses when written with the selected mode indexing columns. For every $e\in\mathbb Z$ and every $U$,

$$
R_{D_U}(T(e))=r+\mathbf1_{e\notin A_U},\qquad
Q_{D_U}(T(e))=n-\mathbf1_{e\notin B_U}.
$$

Rank $R$ minimizes the number of outer products summing to the tensor. Subrank $Q$ maximizes $d$ admitting a restriction by three linear maps to $\Delta_d=\sum_{i=1}^d e_i^{\otimes3}$. Factors and maps use the indicated coefficient ring.

For any nonempty list $e_1,\ldots,e_k$, group corresponding modes in $P=\bigotimes_i T(e_i)$. Then

$$
R_{D_U}(P)=r^k\ \Longleftrightarrow\ \forall i,\ e_i\in A_U,\qquad
Q_{D_U}(P)=n^k\ \Longleftrightarrow\ \forall i,\ e_i\in B_U.
$$

Both optimal values always hold over every nonzero commutative local ring and every nonzero finite commutative ring. Over every $D_U$ the $k$th roots of rank and subrank of powers tend to $r$ and $n$ respectively.

Necessity on the finite lattice follows by extension of scalars and enumeration of finite certificates over each $D_U$. For instance one integer can encode two separate programs at each subset of size $\lfloor |S|/2\rfloor$. The rank and subrank tests there can give their individual halting events independently. Take both sets empty on smaller subsets and universal on larger ones. No claim of arbitrary programming on an infinite lattice is needed.

[Shitov](https://arxiv.org/abs/1611.01559) established undecidability of integral tensor rank. The new issue here is simultaneous prescription under changes of coefficient ring. For rank, every rational solution on one branch must reduce to a fixed vector at a spare prime, **including all auxiliary witnesses**. A denominator chosen from a Pell equation makes this possible without excluding any of the designated primes from $S$.

## 1. Arithmetic with controlled witnesses

Take a prime $q\equiv3\pmod4$ outside $S$. Such primes are infinite by considering $4P-1$ for the product $P$ of a proposed finite list. A rational is $p$-integral if its denominator in lowest terms is prime to $p$.

### A nonzero denominator with bounded coordinates at $q$

Consider the two equations

$$
a^2-qb^2=1,\qquad
z_1^2+z_2^2+qz_3^2+qz_4^2=1+8q(a-2).
\tag{1}
$$

Every rational solution has $b\ne0$ and all six coordinates $q$-integral. Indeed $b=0$ makes the right side negative. The two terms on the left in the first equation have opposite valuation parity when nonzero, so both are integral at $q$. In the second equation each pair of squares has valuation the minimum of its term valuations since $-1$ is nonsquare modulo $q$. Again parity separates the two groups.

For every positive integer $m$ there is an **integral** solution with $m\mid b$. Take arbitrarily high powers of a positive nontrivial integral Pell unit of norm one in $\mathbb Z[\sqrt q]$ that reduce to one modulo $m$. These exist by Pell's theorem and finiteness of the unit group modulo $m$, and $a$ tends to infinity. The positive integer $1+8q(a-2)$ is primitively represented by the displayed quaternary form over every $\mathbb Z_p$. At $2$ and $q$ it is a unit square by its congruences modulo eight and $q$. At other primes even the first three variables suffice. A nondegenerate ternary form over an odd finite field represents every residue by a nonzero vector. Indeed to represent a residue fix the third coordinate to one and intersect two translated or scaled square sets of size $(p+1)/2$. Lift by a nonzero derivative. The [quaternary primitive representation theorem, as stated by Schulze-Pillot on slides 4–5](https://www.math.uni-sb.de/ag/schulze/Talks/schulzepillot_beijing_2012_handout.pdf#page=2) now gives integral representation for all sufficiently large such targets. Thus (1) supplies denominators divisible by any requested integer.

### Testing integrality at a prime

For each odd $p\in S\cup\{q\}$ choose a positive integer $a_p$ with $-a_p$ a nonsquare modulo $p$, using $a_q=1$. Choose $c_p>0$ divisible by $8a_p$ with $p$-valuation one and $c_p/p$ nonsquare modulo $p$. This is possible by the Chinese remainder theorem. Define

$$
F_p(L,M,N)=L^2+a_pM^2+pN^2,\qquad h_p(x)=1+c_p x^2.
$$

At $p=2$ use $F_2=L^2+M^2+N^2$ and $h_2(x)=1+7x^4$. Use the test

$$
 F_p(L,M,N)=b^2 h_p(x),\qquad (a,b,z_1,z_2,z_3,z_4)\text{ satisfying (1)}.
\tag{2}
$$

Each test uses fresh witnesses. For a rational solution, division by $b^2$ forces $x$ to be $p$-integral. For odd $p$ the valuation of $F_p$ is the minimum of the three term valuations. Negative valuation of $x$ makes $h_p(x)$ have odd valuation and nonsquare leading unit, whereas an odd minimum on the left has square leading unit. For $p=2$ and negative valuation of $x$, divide further by $x^4$. The resulting unit is seven modulo eight. Three rational squares cannot sum to it, since clearing any powers of two in the denominators by minimal scaling would give a sum divisible by four with some odd summand, and three integral squares cannot give seven modulo eight.

For $p=q$ **all witnesses** in (2) are $q$-integral by (1) and the minimum valuation formula. Conversely the test admits integral witnesses whenever the ternary form represents $h_p(x)$ over $\mathbb Q$, by choosing $b$ divisible by the common denominator of the three representing numbers.

Here are sufficient conditions for that rational representation.

* For odd $p$ it suffices that $x$ be integral at all primes dividing $2a_p p$. At these primes $h_p(x)$ is a unit square by the choices of $c_p$. At all other primes the ternary form is isotropic by the same finite-field argument and lifting as above, hence represents all values over the local field by a hyperbolic plane.
* For $p=q$ integrality at $q$ alone suffices. The ternary form is also isotropic over $\mathbb Q_2$ because $-q$ is one or five modulo eight, hence a square or four plus a square.
* For $p=2$ it suffices that $x$ be integral at two. For even $x$ the target is one modulo eight. For odd $x$ it is eight modulo sixteen, so has valuation three. Every number of the form $2u$ with $u$ odd is represented by three squares over $\mathbb Q_2$. For residue two modulo eight subtract one, and for residue six subtract one and four, leaving a unit square in either case. Scale by four to cover valuation three. At odd primes the form is isotropic as above.

In all cases the real target is positive. The Hasse–Minkowski theorem applied to $F_p-h_p(x)w^2$ gives the claimed rational representation, since positivity of $F_p$ forces $w\ne0$ on a nonzero rational zero.

### The two systems

Construct a system for each family $C=A,B$. The input $e$ is a fixed integer. We first describe the main part as a finite disjunction. Use selectors taking values zero or one with sum one, multiply each clause's equations by its selector and force all inactive unknowns to zero. We reason about solutions of this encoding in characteristic-zero domains.

1. For each $V\subseteq S$ take an integer polynomial $f_V(e,x)$ whose integral existential projection gives $C_V$ by [Davis–Putnam–Robinson–Matiyasevich](https://math.mit.edu/~poonen/papers/aws2003.pdf), using signs and four squares for integer inputs. Require $f_V(e,x)=0$ and require an inverse of each prime in $V$. Apply (2) for every $p\in S$ to every coordinate of $x$, keeping the inverses separate.
2. Include a clause
$$
2\sum_{i=1}^4 x_i^2+3\sum_{i=5}^8 x_i^2=1
$$
with the same tests at $S$ on all eight unknowns.

Over $D_U$ for $U\subseteq S$, all tested coordinates are integral, since they are integral at the very primes allowed in their denominators. Clause 2 is impossible. Clause 1 can hold exactly for $V\subseteq U$ with $e\in C_V$, since integral inputs lift through the tests. Thus the main part gives precisely $C_U$.

If $t\notin S\cup\{q\}$ is a prime not dividing any $2a_p$ for odd $p\in S$ and $t\ne2$, Clause 2 works over $D_{\{t\}}$. Indeed write $t^2=2h+3$ for $h\ge0$, represent $h$ by four squares and divide the resulting eight coordinates by $t$. The stated sufficient conditions provide integral witnesses for every test.

In the system for $A$ only, append a further test (2) at $q$ to **each** unknown of the main part, including its selectors, inverses, and all witnesses of its earlier tests. This is one additional layer. Every rational solution now has all coordinates integral at $q$. None of the positive instances just established is lost because all those coordinates were already integral at $q$ and the new tests have integral lifts.

### Additional choices and storage

Choose two distinct primes $m_1,m_2$ outside $S\cup\{q\}$. In each system offer the main part or a choice $t d=1$ for any of the following primes $t$.

* Include $m_1,m_2$ and each exceptional prime outside $S\cup\{q\}$ excluded from the Clause 2 argument.
* For $B$ also include $q$.

Use separate selectors $h_1,h_2$ for the two named choices and selectors for all others including the main part. Use a common $d$ set to zero in the main part. All main unknowns, including the extra tests, vanish outside the main part. These options give solutions in every local ring since one of $m_1,m_2$ is invertible. All rational $A$-solutions still have every coordinate integral at $q$.

Store each unknown of system $A$, including the selectors, multiplied by $q$. Substitute the stored variables divided by $q$ and clear fixed denominators before making any gates. Leave $e$ unchanged. Rational stored coordinates thus vanish modulo $q$. A stored solution in $D_U$ for $q\notin U$ recovers actual unknowns in $D_U$, since dividing by $q$ can introduce no other denominator and the recovered rationals are $q$-integral. System $B$ uses ordinary coordinates. In particular both systems have normalized solutions over every $D_{\{t\}}$ for $t\notin S\cup\{q\}$ and $B$ also does for $t=q$. The separate rank construction at $q$ will use two nonunit pivots.

### Circuit

Use a selector wire $j$ with value zero for system $A$ and one for $B$. Multiply residuals by $1-j$ and $j$ respectively and force all inactive unknowns to zero. Use an input wire $\iota=e$ and a literal wire $v$ fixed by fresh wires $z,w$ through

$$
v-1+zw=0,\qquad w=0,\qquad zv=0.
$$

Thus $v=1,z=w=0$. Use only addition, subtraction, multiplication and zero tests. The input enters only via $\iota v$ and the only bare constant is the displayed one. For fixed $e$, all computed wires on rational first-system solutions now have fixed residues modulo $q$ by polynomial evaluation.

For each system let $D,H_1,H_2$ denote its stored $d,h_1,h_2$. Choose $K\ge2$ bounding the degrees of all wire values in $D$ on the four named choices, treating $D$ as a variable and the other input unknowns as fixed at those choices. Adjoin powers through $D^K$ by successive multiplication in each system. Include three fresh terminal copies $i,l,l'$ per system of

$$
D^K,\qquad D^K H_1,\qquad D^K H_2
$$

respectively. These copies have no further uses. Assign fresh copies to gate arguments as needed, tying copies by equalities along paths. Thus products have distinct inputs and no ordered product repeats. Linear terms within a gate involve distinct wires. Keep the special equations for $v,z,w$ unchanged and use the original input wire in $\iota v$. All modifications preserve the degree bound and fixed residues.

## 2. A matrix space with two pivots

Use ordinary row and column indices consisting of the wires and an extra index $u$. Use the following linear forms $F_h$ on this block.

* Include $M_{qu}-M_{uq}$ for every wire $q$.
* Translate circuit equations by replacing a product $q q'$ by $M_{qq'}$, a linear term $q$ by $M_{qu}$, and the literal constant in the special equation by $M_{uu}$.

All coefficients are $0,\pm1$. Adjoin a pair of slack indices $h+,h-$ on both sides per form. Add two rows $a,b$ and one column $0$. Write $\alpha=M_{a0},\ \beta=M_{b0}$. Impose

$$
\begin{aligned}
M_{u0}&=\alpha+\beta,& M_{\iota0}&=e(\alpha+\beta),\\
M_{au}&=\alpha,&M_{bu}&=\beta,\\
M_{aj}&=0,&M_{bj}&=\beta,\\
M_{s0}&=M_{as}=M_{bs}=0 &&(s\text{ slack}),\\
M_{h+,h+}-M_{h-,h-}&=F_h(M).
\end{aligned}
$$

Call this rectangle the core. For each core row $q\ne b$ add a private column $\bar q$ supported only at $q$. For each core column $q\ne0$ add a private row $\bar q$ supported only at $q$. All these allowed positions are independent. The resulting matrices are square of size $n$ equal to the sum of the two core dimensions minus one. Call their module $W$.

With $e_i$ denoting coordinate vectors on the appropriate side, put

$$
D_a=e_a(e_0+e_u)^t+(e_u+e\,e_\iota)e_0^t,\qquad
D_b=e_b(e_0+e_u+e_j)^t+(e_u+e\,e_\iota)e_0^t.
$$

They give the two pivot directions. The kernel of both pivots has the following simple basis.

1. Use the private units and every free unit in rows $a,b$ or column $0$.
2. Away from these rows and column in the core use every unit involving slack except the slack diagonal. For each pair add the outer square of $e_{h+}+e_{h-}$.
3. For ordinary indices $q,q'$ use $(e_q+p)(e_{q'}+p)^t$, where $p$ sums the slack vectors $e_{h+}$ or $e_{h-}$ matching the positive or negative occurrences of $M_{qq'}$ in the forms.

These products satisfy the equations. Eliminate the pivots, then the ordinary block, then equal residual slack diagonals and finally the free units. This gives unique coefficients by integral linear operations on the entries, hence a split basis after every base change. Let $r$ be its length including the pivots.

Use these matrices as third slices, replacing $D_b$ by $D_b-D_a$ and then applying the row change $e_b\mapsto e_b+e_a$, fixing other vectors. The difference becomes $e_b(e_0+e_u)^t+(e_a+e_b)e_j^t$. All fixed simple slices remain binary, since those involving row $b$ are units. Only $D_a$ contains $e$, in one position. Both changes are unimodular and we undo them for the proof. Private units give all row directions except $b$ and all column directions except $0$. The slice $D_b$ supplies the missing directions by projection and subtraction, proving splitness in the other modes.

## 3. Normalized products

Over the rationals let $xy^t\in W$ have $\alpha\ne0$. Normalize the vectors by $x_a=y_0=1$, dividing the product by its pivot. Then $y_u=1,y_j=0$, so $M_{bj}=\beta$ forces $x_b=0$. Hence $x_u=1,x_\iota=e$. All slack components vanish by the zero conditions. Private rows vanish since column zero is nonzero. Private columns vanish since the left vector has at least two nonzero core coordinates. The ties now identify the wire values on both sides and the circuit enforces the first system.

For $\beta\ne0$ normalize $x_b=y_0=1$. Now $y_u=y_j=1$, forcing $x_a=0$. The same equations give the second system. Conversely either system produces the corresponding normalized product by these formulas, also over any ring. For $U\subseteq S$ a normalized product of the respective type over $D_U$ therefore exists exactly on $A_U$ or $B_U$.

For either normalized pair, keeping one vector fixed forces the other up to scalar. Indeed if $hy^t\in W$, the equations at $j$ eliminate the opposite pivot row. Column zero fixes the unit and slack entries and kills the private rows. The ties fix the wires as multiples of the given ones. For $xk^t\in W$ the occupied pivot row fixes $k_u=k_0$ and kills the slack entries, the private columns vanish by support, and the ties give the result.

## 4. Completing two columns by one simple matrix

Rank is the minimum length of a list of simple matrices whose span over the coefficient ring contains all slices. The third factors give exactly the required coefficients. For a split list of $r$ slices, attainment at $r$ is equivalent to a simple basis of the slice module. Indeed write the flattening as $LY$, where $L$ lists the simple matrices and $Y$ is square. A left inverse of the flattening gives a left inverse of $Y$, so $Y$ is invertible by determinants. The lower bound follows by passage to a residue field.

Consider either system, with its pivot $\alpha$ or $\beta$, and put $s=q$ for the first and $s=1$ for the second. Set aside the corresponding $D_a$ or $D_b$ and the two units $E_{il},E_{il'}$ from that system's terminal copies. The units occur since the terminal copies participate in no products with each other. The three vacated coefficients are read by the pivot and $M_{il},M_{il'}$.

Take the two normalized solutions at the named choices $d=1/m_j$ for $j=1,2$. The stored values are $D=s/m_j$ and $H_k=s\mathbf1_{k=j}$. Multiplying each normalized vector by $m_j^K$ gives integral vectors by the degree bound. The two resulting outer products have vacated coefficient columns

$$
\begin{pmatrix}
m_1^{2K}& m_2^{2K}\\
s^{2K+1}&0\\
0&s^{2K+1}
\end{pmatrix}.
$$

These products belong to the integral slice module since its defining equations hold over the rationals and have integer coefficients. The two minors involving the first row have gcd $s^{2K+1}$. By Bézout append $(0,h,h')^t$ to make this the determinant. The corresponding matrix $hE_{il}+h'E_{il'}$ is simple because the units share a row.

For the second system this gives an integral simple basis of $\ker(\alpha|_W)$, retaining all other pivot-zero generators. Thus splitting $D_a$ into two terms always gives rank at most $r+1$. A normalized first solution gives rank $r$ by adjoining its product instead. Over $D_{\{q\}}$ make both three-column replacements at once. The six designated coordinates give a block diagonal matrix since the opposite pivot and the inactive powers vanish. Hence the determinant is a unit there and we have a simple basis. This proves optimality over every $D_U$ inverting any prime outside $S$.

Over a local ring both normalized solutions exist by Section 1 and can directly replace $D_a,D_b$. This also works over finite commutative rings by their decomposition into local factors.

## 5. The first pivot in every optimal decomposition

Fix $U\subseteq S$ and write $D=D_U$. In Sections 5 and 6 all spans and bases are over $D$, and $Z$ denotes an auxiliary tensor. Let $Z$ be a tensor with $c\ge1$ split independent third slices spanning $V$. If $T(e)\otimes Z$ has rank $rc$, then $e\in A_U$ and $Z$ has rank $c$.

The product slices are split by tensoring left inverses. A minimum decomposition therefore gives a simple basis of $W\otimes V$. View a basis product $fg^t$ in blocks, with $f_i,g_j$ vectors in the two auxiliary modes. Its $(a,0)$ block is $H=f_a g_0^t\in V$. If $H\ne0$, fix one auxiliary row and column giving a nonzero entry there. The corresponding core-factor matrix lies in $W$ and normalizes to $xy^t$ of the first type. Varying the auxiliary row alone and then the column alone, the last paragraph of Section 3 gives

$$
f_i=x_i f_a,\qquad g_j=y_j g_0.
$$

Thus the whole basis product is $xy^t\otimes H$. All normalized first-type matrices are integral at $q$ with identical reduction by Section 1. Modulo $q$ every basis product with $H\ne0$ therefore lies in a common subspace of dimension at most $c$, the tensor product of one fixed line with the reduction of $V$. The basis stays independent by splitness. Hence at most $c$ products have $H\ne0$.

Projection onto the $(a,0)$ block is onto $V$ since $\alpha(D_a)=1$. Thus exactly $c$ products have nonzero block and their blocks form a $D$-basis of $V$. This gives rank $c$ for $Z$. Every such block is primitive in the ambient free $D$-module by splitness. Since every entry of $xy^t$ times that block is in $D$, Bézout over the localization of the integers gives $xy^t$ over $D$. Its pivot column and row recover a first-system solution over $D$, proving the claim. Taking a scalar unit for $Z$ finishes the one-copy rank formula.

## 6. The second pivot in every full restriction

Full subrank of a tensor with square slices of side $N$ means the slice module contains $N$ products $f_tg_t^t$ with the two lists of vectors unimodular bases. Indeed if the first two restriction maps are $L,R$ and the selected slice combinations are $H_t$, then $LH_tR^t=E_{tt}$. Sum and take determinants to get invertibility, then undo the maps. Conversely use the inverse basis matrices and the indicated slice combinations.

The private slices alone give a coordinate restriction to $\Delta_{n-1}$. A normalized second-system solution gives the missing term, since its two vectors have unit entries precisely where needed to complete both coordinate bases. Thus $e\in B_U$ suffices for full subrank over $D$, and the same construction always works locally, over finite rings and over all $D_U$ with $U\not\subseteq S$.

For necessity take **any** auxiliary $Z$ of format $m\times m\times c$, with $m\ge1$, and suppose the product has subrank $nm$. Use the two bases above, again suppressing the column label and writing vectors in blocks. Every auxiliary row and column evaluation belongs to $W$.

For each private row the corresponding $m$ rows of the left basis matrix are independent over the rationals. Pick $m$ columns with independent blocks there. In each such column the right vector can only be supported at the unique core column paired to this private row. Likewise each private column forces $m$ choices with left vector supported at its paired core row. These classes are disjoint. Two distinct private rows would force incompatible right supports, and a private row and a private column cannot both occur in the same pair since their intersection is forbidden. The analogous assertion holds for two private columns.

There are $(n-1)m$ chosen positions. The private column choices span exactly the left core rows other than $b$, while the private row choices are the only positions with a nonzero left private block. Indeed all the right directions on each forced core column are already exhausted by its $m$ independent basis columns. Thus any further left private block would force dependence. The same argument applies with the sides exchanged.

Order the left rows by private blocks, then $b$, then the remaining core rows. Order its columns by private row choices, then the $m$ unchosen positions, then private column choices. This matrix is block lower triangular. The analogous right ordering exchanges private rows and columns and uses $0$ in place of $b$. Consequently on the unchosen positions both the left $b$ blocks and the right $0$ blocks form unimodular bases of $D^m$.

In each of these positions apply the factorization argument of Section 5 with pivot $(b,0)$. The product factors as a normalized second-type matrix times $f_b g_0^t$. The latter matrix is primitive since both vectors are basis columns, forcing a normalized solution over $D$. Hence $e\in B_U$. Also the $m$ blocks $f_b g_0^t$ belong to the slice module of $Z$ and certify $Q(Z)=m$.

The two cancellation statements and tensoring positive witnesses prove both product equivalences.

## 7. The two exponential rates

The following constructions are integral, so apply after extension to every coefficient ring in the theorem. For rank, keep the fixed simple basis of $\ker\alpha$ from Section 4. With a formal variable $s$ set

$$
X=e_z+s(e_a+e_u+e\,e_\iota)+s^2e_w,\qquad
Y=e_z+s(e_0+e_u+e\,e_\iota)+s^2e_w.
$$

In $XY^t=\sum_{i=0}^4 s^i H_i$ the matrices $H_0,H_1,H_2-D_a$ belong to $\ker\alpha$ inside $W$. Indeed the ordinary coordinates agree, the selector is zero, $zw$ cancels the constant through degree two, the zero test on $w$ begins at degree three, and the only use of $\iota$ multiplies by the vanishing literal wire. The remaining pivot constraints follow immediately.

In the basis presentation multiply the fixed simple slices by $s^2$ and replace $D_a$ by

$$
XY^t-H_0-sH_1-s^2(H_2-D_a).
$$

The corrections can be absorbed in the third factors of the fixed terms. Thus $r$ polynomial simple tensors have sum beginning with $s^2 T(e)$ up to an invertible change of slice basis. Extracting degree $2k$ in the grouped power distributes the degree among three vector factors, giving

$$
r^k\le R(T(e)^{\otimes k})\le \binom{2k+2}{2}r^k.
$$

For subrank take the private units and $D_b$, permuting to put all private units and the pivot $(b,0)$ on the diagonal. The remaining entries in $D_b$ change at least one of its two distinguished coordinates to a different one. In the power retain in all three modes words with exactly $h$ distinguished coordinates. Every term containing a changed entry disappears since it has strictly fewer distinguished coordinates on at least one side than on the slice label. Thus

$$
n^k\ge Q(T(e)^{\otimes k})\ge
\max_h\binom{k}{h}(n-1)^{k-h}\ge n^k/(k+1).
$$

Taking roots gives both limits. Thus even simultaneous knowledge of both rates and every local answer leaves the full range of monotone computably enumerable choices on the prescribed finite lattice.
