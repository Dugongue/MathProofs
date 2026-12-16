# A single tensor entry for all finite lattices of primes

There is one fixed binary tensor in which changing one entry suffices to prescribe the two optimality decisions over every subring of the rationals. The finite set of primes on which the decisions are programmed can be chosen **after** the tensor, with no restriction on its size or its primes.

## Theorem

Write $D_U=\mathbb Z[1/p\mid p\in U]$ for any set of primes $U$. These exhaust the unital subrings of $\mathbb Q$ by Bézout on each reduced fraction. Rank $R$ is the minimum number of outer products summing to a three-tensor. Subrank $Q$ is the largest $d$ allowing three linear maps to take it to $\sum_{i=1}^d e_i^{\otimes3}$. All coefficients belong to the indicated ring.

There are absolute dimensions $n,r$ and an $n\times n\times r$ pencil

$$
T(e)=T_0+eE_*
$$

with $T_0$ binary and $E_*$ a coordinate unit at a zero of $T_0$. All three flattenings have integral left inverses with the selected mode indexing columns.

Choose any finite set $S$ of primes. For each $U\subseteq S$ choose two computably enumerable sets $A_U,B_U\subseteq\mathbb Z$, subject only to monotonicity in $U$ under inclusion. Put $A_U=B_U=\mathbb Z$ for $U\not\subseteq S$. There is a computable injection $x\mapsto e$ depending on the program data such that simultaneously for every $U$,

$$
R_{D_U}(T(e))=r+\mathbf1_{x\notin A_U},\qquad
Q_{D_U}(T(e))=n-\mathbf1_{x\notin B_U}.
$$

These two necessary conditions on the finite lattice follow by enumeration of certificates and extension of scalars. Thus they are complete. For example one input can carry two independent halting questions on every subset of size $\lfloor |S|/2\rfloor$, with the decisions fixed below and above that layer. This number of questions is unbounded with the tensor format fixed. Encoding length is unrestricted.

On the encoded inputs the two optimal values always hold over every nonzero local or finite commutative ring. Over every $D_U$ the exponential rates of rank and subrank of grouped powers are $r,n$. The exact subrank decisions persist in every positive power at threshold $n^k$.

**Variant for powers.** A second fixed pencil gives the prescribed decisions on $U\subseteq S$ at **every** positive grouped power at thresholds $r^k,n^k$, with the same one-copy formulas there. It keeps the local and rate conclusions. The variant can leave finitely many additional exceptional primes outside $S$, specified below.

[Shitov](https://arxiv.org/abs/1611.01559) established undecidability of integral tensor rank. The issue here is keeping the format and the background fixed while changing the allowed denominators. The proof uses a short Pell solution to recover a second integer from the one input. Three auxiliary integers ensure that any two candidate pivot products coincide modulo some common prime after normalization. The common prime may depend on the pair.

## 1. Encoding the programs

### Three auxiliary integers

Let $h\ge1$ be an injective effective tuple code of $S$, both lists of programs and $x$, with decidable syntax. Choose $r_0$ the least prime greater than 23 outside $S$. Form the odd integer $B$ with prime exponents

* one at each odd member of $S$,
* three at every other odd prime at most 23,
* $h+3$ at $r_0$, and zero elsewhere.

Put $b=2B$ and $L=8\prod_{3\le p\le23}p$ with the product over primes. We choose a large positive integer $u$ and use

$$
e=2u(1+2uB^2),\qquad a=1+u b^2,\qquad E_i=e+iL\ (i=0,1,2),\qquad P=E_0E_1E_2 .
$$

Require the following.

* Take $u\equiv1\bmod8$ if $2\in S$ and $u\equiv5\bmod8$ otherwise. Then $e$ is respectively 6 or 14 modulo 16. Each $E_i/2$ is three modulo four.
* All $E_i$ are squarefree and their odd parts are pairwise coprime. At each odd member $p$ of $S$ the residue of $e$ is nonsquare and $P$ is nonzero. The integers
$$
m_1=P-1,\qquad m_2=(P-1)^2+4
$$
are coprime to $P$ and to every prime in $S$. They are mutually coprime since $m_1$ is odd.

Here are details of existence. At odd primes up to 23 we can choose any nonzero residue $e=2u$ modulo the prime, since it divides $B$. Choose a nonsquare giving $e^3\ne1$ and $(e^3-1)^2+4\ne0$. For $p=3,5,7,11,13,17,19,23$ valid choices respectively are $2,2,3,2,2,5,2,5$. At any remaining odd member of $S$, exclude the roots of $P(P-1)((P-1)^2+4)$ as a polynomial in $e$, at most twelve exclusions among at least fourteen nonsquares. Coprimality of $m_2$ with $P$ follows from $5\nmid P$. Distinct $E_i$ share no odd factor since their differences divide $2L$.

For completeness, enforce squarefreeness by sieving $u$. At every remaining odd prime $p>23$, each polynomial $2u+4u^2B^2+iL$ has at most two roots modulo $p$ and hence at most $2p$ modulo $p^2$. Outside a finite set each has at most two roots modulo $p^2$ by simple-root lifting, since all three discriminants are nonzero. The initial congruences and avoidance of these squares through a fixed bound have positive density by the Chinese remainder theorem, bounded below independently of that bound by convergence of $\sum_p p^{-2}$. For $1\le u\le X$, primes above a large bound $Y$ contributing a square are at most $C_B X$ in size, with $C_B$ fixed here. The excluded count is at most

$$
6X\sum_{p>Y}p^{-2}+6\pi(C_B X).
$$

The second term is $o(X)$ by the elementary prime counting bound. Take $Y$ large and then $X$ large. This proves existence and exhaustive search suffices. Use $u$ large enough that $2\le a<e$.

### Recovering the second integer

Impose

$$
a^2-eb^2=1,\qquad a\ge2,\qquad a<e,\qquad b\ge1 .
\tag{1}
$$

Encode the inequalities by four-square sums for $a-2,e-1-a,b-1$. In $D_U$ for $U\subseteq S$, $a,b$ must be integers. At odd primes allowed in denominators this follows by nonsquareness of $e$ and at two by its odd valuation. In either case negative valuation of a term would be impossible in the norm equation. Thus the witnesses to inequalities need only certify the indicated real signs. Integral values satisfying the bounds admit integral witnesses.

There is a unique positive integral pair in these bounds. The positive norm-one units greater than one are powers of the smallest such unit, by division between consecutive powers. The smallest has first coordinate $a_0$ satisfying $a_0^2\ge e+1$, so its square already has first coordinate $2a_0^2-1>e$. Our chosen pair satisfies (1) by expansion. From $B=b/2$ one recovers $h$ by its unique exponent above three, proving injectivity.

### Denominators with controlled witnesses

We need an equation giving nonzero denominators divisible by arbitrary integers, while keeping every rational witness integral at certain primes. For a positive even squarefree integer $N$ use

$$
A^2-Nd^2=1,\qquad z_1^2+z_2^2+Nz_3^2+Nz_4^2=1+8N(A-2).
\tag{2}
$$

Every rational solution has $d\ne0$ by positivity. At every prime $q\mid N$ with $q\equiv3\bmod4$ all six coordinates are integral. Indeed the two terms of the first norm have different valuation parity, and the second form groups into pairs with different valuation parity since $-1$ is nonsquare.

For any positive integer $m$ there are integral solutions with $m\mid d$. Take arbitrarily high powers of a nontrivial positive Pell unit greater than one that reduce to one modulo $m$, using Pell's theorem and the finite unit group modulo $m$. The target of the second form tends to infinity and is a unit square at every prime dividing $2N$. At other primes the first three terms already represent every residue primitively. Fix the third variable to one and intersect two translated square sets of size $(p+1)/2$, then lift by a nonzero derivative. The [primitive quaternary representation theorem, Schulze-Pillot, slides 4–5](https://www.math.uni-sb.de/ag/schulze/Talks/schulzepillot_beijing_2012_handout.pdf#page=2) gives integral representation for all sufficiently large such targets.

Consequently a test

$$
F(l,m,n)=d^2 H(v)
\tag{3}
$$

with fresh witnesses of (2) admits integral auxiliary coordinates whenever the ternary form represents $H(v)$ rationally, by clearing a common denominator. Conversely a rational test solution gives rational representation.

### Main predicates

Use one fixed polynomial per direction $C=A,B$. On input $(e,m)$ recover the integral pair of (1) by bounded search, rejecting failure. Decode the tuple and check the encoding. Require $m$ to be the product of a subset $V\subseteq S$, and accept if the program for $C_V$ accepts $x$. This is one computably enumerable relation per direction, so by [Davis–Putnam–Robinson–Matiyasevich](https://math.mit.edu/~poonen/papers/aws2003.pdf) it is $\exists z\in\mathbb Z^j,\ f_C(e,m,z)=0$ for a fixed polynomial. Signs and four squares convert the natural-number formulation to integers.

Both main systems impose (1). Use (3) with $N=e$ for the following two tests on a scalar $v$.

$$
\begin{array}{ll}
 l^2-e m^2+b n^2,& H(v)=1+64 b e^3 v^2,\\
 l^2+m^2+n^2,& H(v)=1+7v^4.
\end{array}
\tag{4}
$$

In the first line $b$ is the recovered Pell coordinate. At odd $p\in S$ it has valuation one. If $v$ has negative valuation, the target has odd valuation with leading unit the leading unit of $b$ times a nonsquare. The binary part of the form has even valuation when nonzero, so an odd valuation on the left requires the leading unit of $b$ times a square. Thus the first test forces integrality at those primes. The second forces integrality at two. Otherwise dividing by $v^4$ gives a sum of three rational squares equal to seven modulo eight. A minimal power-of-two denominator would give a sum divisible by four with some odd term, impossible, and three integral squares cannot give seven modulo eight.

Both tests admit integral witnesses for integral $v$ and also for $v$ with denominator an odd prime $t\notin S$. For the first form the target is a unit square at primes dividing $2eb$. Indeed if $t$ divides $e$ or $b$, the exponent three on $e$ or the valuation at least three of $b$ suffices. At all other primes the form is isotropic by the finite-field argument above, so represents everything by a hyperbolic plane. For the second form only two needs checking. For even $v$ the target is a square there. For odd $v$ it is eight modulo sixteen. Every $2$-adic integer of valuation one is a sum of three squares by subtracting one or one and four to leave a unit square, and multiplication by four covers valuation three. Real solvability is immediate. Hasse–Minkowski gives rational representation in each case. For the indefinite form, if the homogenized solution has last coordinate zero then the form itself is isotropic, which also suffices.

Use the disjunction of these clauses.

1. Impose $f_C(e,m,z)=0$ and $my=1$. Test $m$ and every coordinate of $z$ by both lines of (4).
2. Impose $2\sum_{i=1}^4 v_i^2+3\sum_{i=5}^8 v_i^2=1$ and test each $v_i$ by both lines.
3. Impose $2y=1$ and $16v=e-14$, testing $v$ by the second line only.

Use zero-one selectors summing to one, multiplying residuals by the active selector and forcing inactive variables to zero. Over $D_U$ for $U\subseteq S$, the first clause requires integral $m,z$, and an accepted product is invertible exactly when $V\subseteq U$. This gives $C_U$ by monotonicity. The second clause has no integral solution. The third fails either because two is not inverted or because $e\equiv6\bmod16$ and $v$ cannot be integral at two.

For an odd prime $t$ outside $S$ use the second clause over $D_{\{t\}}$. Write $(t^2-3)/2$ as four squares, set the next four coordinates to $(1,0,0,0)$ and divide all eight by $t$. For two outside $S$ use the third clause with integral $v$. In these positive instances always take the intended integral pair in (1).

### Three choices for the first system

In the first system only, allow three versions of the main part. In version $i$ omit index $i$ and put $s=\prod_{j\ne i} E_j$, $N=s/2$. Thus $N$ is squarefree with $N/2\equiv1\bmod4$. For **every** main unknown $v$, including selectors and witnesses to earlier tests, append a fresh test (3) with this $N$ and

$$
F=l^2+m^2-Nn^2,\qquad H(v)=1+64Nv^2.
\tag{5}
$$

For every $q\equiv3\bmod4$ dividing $N$ all coordinates of any rational solution are integral at $q$. Indeed negative valuation of $v$ forces odd valuation with leading unit that of $N$ times a square, whereas the left side after dividing by $d^2$ would have the opposite square class. Once $v$ is integral there, (2) and the same minimum valuation argument bound all the new coordinates.

Conversely these tests have integral auxiliary witnesses whenever $v$ is integral at the odd primes dividing $N$. At those primes the target is a unit square. At two the form is isotropic since $N$ is a sum of two squares there. Indeed $N/2$ is one or five modulo eight, hence a square or four plus a square, and two is itself a sum of two squares. At other primes use isotropy and Hasse–Minkowski as before. Thus for $U\subseteq S$ all intended positive instances still lift, since no odd member of $S$ divides $P$. At a single prime $t$ outside $S$ choose an omitted index containing $t$ as an odd factor if one exists. Then the positive instance over $D_{\{t\}}$ still lifts.

Use separate variable lists in the three versions. In each store an activation flag and every unknown, including final witnesses, **multiplied by $s$**. For each stored unknown $X=sv$ also store $Y=sv^4$ by imposing $s^3Y=X^4$. Substitute the divided variables into the equations and clear denominators before any gates. In any $D_U$ a stored solution recovers actual unknowns in $D_U$. Indeed at a prime not inverted the valuation of $s$ is at most two, so integrality of $sv^4$ forces integrality of $v$. Conversely all intended solutions have such stored lifts. At each prime $q$ of (5) all the stored entries vanish modulo $q$.

Both systems additionally allow either of the choices $m_1d=1$ or $m_2d=1$, with a fresh common variable $d$ set to zero in main versions. In the first system store $d$ and the two corresponding activation flags multiplied by $P$. In the second system use one unscaled main version without (5) and no scaling anywhere. Impose that each actual activation flag is idempotent, exactly one is active by pairwise products zero and sum one, and inactive coordinates vanish. Impose the main equations only in their active version. Clear all divisions by the fixed expressions in $e$ before making gates. The extra choices are unavailable on $U\subseteq S$ by coprimality to those primes. In every local ring one of $m_1,m_2$ is a unit, so solutions exist by base change from the corresponding localization.

Here is the essential consequence. Each odd part of $E_i$ has some prime factor $q_i\equiv3\bmod4$, by its residue modulo four. Any two rational first-system solutions have all their stored coordinates integral and zero modulo **some common** $q_j$. Indeed their two omitted indices cannot exhaust three, and the additional choices vanish modulo every $q_j$ since their denominators are prime to $P$. This conclusion only concerns stored variables. All computed wires have matching residues on the two solutions by polynomial evaluation.

### Circuit

Use a selector wire $j$ with value zero for system $A$ and one for $B$. Multiply residuals by $1-j$ and $j$ respectively and force all inactive unknowns to zero. Use an input wire $\iota=e$ and a literal wire $v$ fixed by fresh wires $z,w$ through

$$
v-1+zw=0,\qquad w=0,\qquad zv=0.
$$

Thus $v=1,z=w=0$. Use only addition, subtraction, multiplication and zero tests. The input enters only via $\iota v$ and the only bare constant is the displayed one. Clear also the fixed numerical denominators in expressions such as $N=s/2$ before computing gates. These identities over the rationals hold for the constructed solutions over each localization and persist under base change.

Write $h_1,h_2$ for the two additional activation flags. For each system let $D,H_1,H_2$ denote its stored $d,h_1,h_2$. Choose $K\ge2$ bounding the degrees of all wire values in $D$ on the four named choices, treating $D$ as a variable and the other input unknowns as fixed at those choices. Adjoin powers through $D^K$ by successive multiplication in each system. Include three fresh terminal copies $i,l,l'$ per system of

$$
D^K,\qquad D^K H_1,\qquad D^K H_2
$$

respectively. These copies have no further uses. Assign fresh copies to gate arguments as needed, tying copies by equalities along paths. Thus products have distinct inputs and no ordered product repeats. Linear terms within a gate involve distinct wires. Keep the special equations for $v,z,w$ unchanged and use the original input wire in $\iota v$. Take the bound using formal degrees in the stored variable with $e$ a coefficient. These operations preserve the degree bound and the pairwise agreement of residues.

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

For $\beta\ne0$ normalize $x_b=y_0=1$. Now $y_u=y_j=1$, forcing $x_a=0$. The same equations give the second system. Conversely either system produces the corresponding normalized product by these formulas, also over any ring. For $U\subseteq S$ a normalized product of the respective type over $D_U$ therefore exists exactly when $x\in A_U$ or $x\in B_U$, respectively, with $x$ now denoting the encoded input.

For either normalized pair, keeping one vector fixed forces the other up to scalar. Indeed if $hy^t\in W$, the equations at $j$ eliminate the opposite pivot row. Column zero fixes the unit and slack entries and kills the private rows. The ties fix the wires as multiples of the given ones. For $xk^t\in W$ the occupied pivot row fixes $k_u=k_0$ and kills the slack entries, the private columns vanish by support, and the ties give the result.

## 4. Completing two columns by one simple matrix

Rank is the minimum length of a list of simple matrices whose span over the coefficient ring contains all slices. The third factors give exactly the required coefficients. For a split list of $r$ slices, attainment at $r$ is equivalent to a simple basis of the slice module. Indeed write the flattening as $LY$, where $L$ lists the simple matrices and $Y$ is square. A left inverse of the flattening gives a left inverse of $Y$, so $Y$ is invertible by determinants. The lower bound follows by passage to a residue field.

Consider either system, with its pivot $\alpha$ or $\beta$, and put $s=P$ for the first and $s=1$ for the second. Set aside the corresponding $D_a$ or $D_b$ and the two units $E_{il},E_{il'}$ from that system's terminal copies. The units occur since the terminal copies participate in no products with each other. The three vacated coefficients are read by the pivot and $M_{il},M_{il'}$.

Take the two normalized solutions at the named choices $d=1/m_j$ for $j=1,2$. The stored values are $D=s/m_j$ and $H_k=s\mathbf1_{k=j}$. Multiplying each normalized vector by $m_j^K$ gives integral vectors by the degree bound. The two resulting outer products have vacated coefficient columns

$$
\begin{pmatrix}
m_1^{2K}& m_2^{2K}\\
s^{2K+1}&0\\
0&s^{2K+1}
\end{pmatrix}.
$$

These products belong to the integral slice module since its defining equations hold over the rationals and have integer coefficients. The two minors involving the first row have gcd $s^{2K+1}$. By Bézout append $(0,h,h')^t$ to make this the determinant. The corresponding matrix $hE_{il}+h'E_{il'}$ is simple because the units share a row.

For the second system this gives an integral simple basis of $\ker(\alpha|_W)$, retaining all other pivot-zero generators. Thus splitting $D_a$ into two terms always gives rank at most $r+1$. A normalized first solution gives rank $r$ by adjoining its product instead. This proves rank optimality whenever a prime outside $S$ is inverted.

Over a local ring both normalized solutions exist by Section 1 and can directly replace $D_a,D_b$. This also works over finite commutative rings by their decomposition into local factors.

## 5. The first pivot

Fix $U\subseteq S$ and write $D=D_U$. A decomposition of length $r$ gives a simple basis of $W$ over $D$. Two basis members with nonzero first pivot would normalize over the rationals to first-system products. By Section 1 their normalized entries are integral and equal modulo a common $q_j$ outside $S$. Their original pivots are integral there too. Thus the original products are dependent modulo $q_j$, impossible for a split basis. There is therefore exactly one member with nonzero first pivot, and its pivot is a unit because the pivots generate $D$. Its normalization recovers a solution over $D$, proving necessity.

## 6. The second pivot in every full restriction

Full subrank of a tensor with square slices of side $N$ means the slice module contains $N$ products $f_tg_t^t$ with the two lists of vectors unimodular bases. Indeed if the first two restriction maps are $L,R$ and the selected slice combinations are $H_t$, then $LH_tR^t=E_{tt}$. Sum and take determinants to get invertibility, then undo the maps. Conversely use the inverse basis matrices and the indicated slice combinations.

The private slices alone give a coordinate restriction to $\Delta_{n-1}$. A normalized second-system solution gives the missing term, since its two vectors have unit entries precisely where needed to complete both coordinate bases. Thus $x\in B_U$ suffices for full subrank over $D$, and the same construction always works locally, over finite rings and over all $D_U$ with $U\not\subseteq S$.

For necessity take **any** auxiliary $Z$ of format $m\times m\times c$, with $m\ge1$, and suppose the product has subrank $nm$. Use the two bases above, again suppressing the column label and writing vectors in blocks. Every auxiliary row and column evaluation belongs to $W$.

For each private row the corresponding $m$ rows of the left basis matrix are independent over the rationals. Pick $m$ columns with independent blocks there. In each such column the right vector can only be supported at the unique core column paired to this private row. Likewise each private column forces $m$ choices with left vector supported at its paired core row. These classes are disjoint. Two distinct private rows would force incompatible right supports, and a private row and a private column cannot both occur in the same pair since their intersection is forbidden. The analogous assertion holds for two private columns.

There are $(n-1)m$ chosen positions. The private column choices span exactly the left core rows other than $b$, while the private row choices are the only positions with a nonzero left private block. Indeed all the right directions on each forced core column are already exhausted by its $m$ independent basis columns. Thus any further left private block would force dependence. The same argument applies with the sides exchanged.

Order the left rows by private blocks, then $b$, then the remaining core rows. Order its columns by private row choices, then the $m$ unchosen positions, then private column choices. This matrix is block lower triangular. The analogous right ordering exchanges private rows and columns and uses $0$ in place of $b$. Consequently on the unchosen positions both the left $b$ blocks and the right $0$ blocks form unimodular bases of $D^m$.

In each of these positions fix auxiliary row and column indices at which the $(b,0)$ block has nonzero entry. This evaluation belongs to $W$ and normalizes to a second-type product over the rationals. Varying first the auxiliary row alone and then the column alone, the final paragraph of Section 3 makes the corresponding vectors proportional to those normalized vectors, with scalars given by the entries in blocks $b,0$. The product factors as a normalized second-type matrix times $f_b g_0^t$. The latter matrix is primitive since both vectors are basis columns, forcing a normalized solution over $D$. Hence $x\in B_U$. Also the $m$ blocks $f_b g_0^t$ belong to the slice module of $Z$ and certify $Q(Z)=m$.

Applying this to the remaining factors of a power and tensoring positive witnesses proves the full subrank assertion.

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

## 8. A variant retaining exact rank tests through powers

Use a single main version in the first system, with $s=P$, $N=P/4$ and

$$
F=l^2+m^2+Nn^2,\qquad H(v)=1+64N(8N-1)v^2.
$$

Now $N/2\equiv3\bmod4$, so $-N$ is a sum of two squares at two. The same proof of (5) works with the new signs. The valuation of $s$ at two is three, still below four. The extra choices keep their original definitions. The prescribed decisions therefore persist over $U\subseteq S$, and both optima hold upon inverting any prime outside $S$ that does not divide $P$. All rational first-system products now have matching normalized residues at the same prime $q_0$.

For any auxiliary tensor $Z$ over $D_U$ with $c$ split independent slices spanning $V$, a decomposition of $T(e)\otimes Z$ at length $rc$ gives a split simple basis of $W\otimes V$. Write a basis product $fg^t$ in blocks. Whenever $H=f_a g_0^t$ is nonzero, fix auxiliary row and column indices giving a nonzero entry there. The corresponding evaluation belongs to $W$ and normalizes over the rationals to a first-system product $xy^t$. Varying just the auxiliary row and then just the auxiliary column, Section 3 gives $f_i=x_i f_a,\ g_j=y_j g_0$. Thus the whole product is $xy^t\otimes H$.

Modulo $q_0$ all these products belong to one fixed line tensored with the reduction of $V$. Hence at most $c$ have nonzero block. Since projection onto that block surjects onto $V$, exactly $c$ occur and the blocks form a basis of $V$. Each is primitive by splitness, so the entries of the corresponding $xy^t$ lie in $D_U$ by Bézout. Thus optimality forces a first-system solution. Applying this with the remaining factors of a power and tensoring positive witnesses proves the variant.
