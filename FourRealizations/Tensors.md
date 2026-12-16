# Independent arithmetic of rank and subrank in one tensor entry

[Shitov](https://arxiv.org/abs/1611.01559) established undecidability of integral tensor rank. Rank asks how cheaply one can build a tensor from diagonal terms. Subrank asks how large a diagonal tensor one can extract. Over the integers these two costs can encode **any two computably enumerable sets independently**, with a single common input entry. The distinction persists through every finite power even though both exponential rates are fixed.

## Theorem

Let $A,B\subseteq\mathbb Z$ be computably enumerable. There are fixed $n,r$ and an $n\times n\times r$ pencil

$$
T(e)=T_0+eE
$$

where $T_0$ is binary and $E$ is a single coordinate unit at a zero of $T_0$. All three flattenings have integral left inverses when written with the selected mode indexing columns. With integral factors and integral linear maps,

$$
R(T(e))=r+\mathbf1_{e\notin A},\qquad
Q(T(e))=n-\mathbf1_{e\notin B}.
$$

Here rank $R$ is the minimum number of outer products summing to the tensor. Subrank $Q$ is the largest $d$ admitting a restriction by three linear maps to $\Delta_d=\sum_{i=1}^d e_i^{\otimes3}$.

For **every** nonempty list $e_1,\ldots,e_k$, group corresponding modes in the product $P=\bigotimes_i T(e_i)$. Then

$$
R(P)=r^k\ \Longleftrightarrow\ \forall i,\ e_i\in A,\qquad
Q(P)=n^k\ \Longleftrightarrow\ \forall i,\ e_i\in B.
$$

Both equalities always hold over every nonzero commutative local ring and every nonzero finite commutative ring. Over the integers the $k$th roots of rank and subrank of the powers tend respectively to $r$ and $n$.

For example, encode a pair of programs by one integer and let the two predicates be their respective halting events. Alternatively, take $A=\mathbb Z$. Even with an explicit optimal integral decomposition, full integral subrank can be undecidable. Taking $B=\mathbb Z$ gives the reverse statement with an explicit full restriction.

The construction uses two distinguished rows sharing a single input. An optimal decomposition has to supply a basis on the first row. A full restriction has to supply a basis on the second. To separate these requirements we build a basis using two nonunit pivots where a restriction would require a unit.

## 1. Two systems with a common input

By the [Davis–Putnam–Robinson–Matiyasevich theorem](https://math.mit.edu/~poonen/papers/aws2003.pdf), write the predicates as integral solvability of $f(e,x)=0$ and $g(e,y)=0$. The integer version follows by sign coding and four squares. Use a selector $j$ with values zero for the first system and one for the second.

**First system.** For each unknown in $x$ and one extra unknown $t$ use four stored coordinates $X,L,M,N$ subject to

$$
 L^2+M^2+3N^2=9+6X^2.
$$

The represented unknown is $X/3$. Demand

$$
(2t-1)(5t-1)f(e,x)=0
$$

after substituting the represented unknowns and clearing denominators.

Every integer $z$ lifts with $X=3z$. Indeed $1+6z^2$ is represented by $l^2+m^2+3h^2$ by [Blackwell, Durham, Thompson and Treece, Theorem 1(b)](https://arxiv.org/pdf/1508.02694), since the positive exceptions are $9^i(9s+6)$. Multiply the representing coordinates by three.

Conversely every rational solution has **all four coordinates in $3\mathbb Z_{(3)}$**, where denominators in $\mathbb Z_{(3)}$ are prime to three. Divide the equation by nine and write $l,m,h,z$ for the divided coordinates. The three-adic valuation of $l^2+m^2+3h^2$ is the minimum of the three term valuations, since two equal-valuation nonzero squares cannot cancel modulo three after scaling. If $z$ has negative valuation, $1+6z^2$ has odd valuation with leading unit two modulo three. An odd minimum on the left has leading unit one. This rules out negative valuation of $z$, and the same minimum formula handles $l,m,h$. Thus an integral stored solution yields integral unknowns, so neither escape factor vanishes.

Over $\mathbb Z[1/2]$ choose $t=1/2$ with $(l,m,h)=(1/2,3/2,0)$. Over $\mathbb Z[1/5]$ choose $t=1/5$ with $(l,m,h)=(2/5,0,3/5)$. Take all $x$ zero with $(l,m,h)=(1,0,0)$ for each. This supplies a solution in every local ring.

**Second system.** Use ordinary unknowns $y,d$ and demand

$$
(2d-1)(3d-1)g(e,y)=0.
$$

Over the integers this tests $B$. Over $\mathbb Z[1/p]$ for $p=2,3$ take $d=1/p,\ y=0$.

**Circuit.** Multiply the residuals of the first and second systems by $1-j$ and $j$ respectively. Force inactive input coordinates to zero by multiplying them by the opposite selector and setting the products to zero. Compute everything by addition, subtraction, multiplication and zero tests. Use an input wire $\iota=e$ and a literal wire $v$ fixed by fresh wires $z,w$ through

$$
v-1+zw=0,\qquad w=0,\qquad zv=0.
$$

Thus $v=1,z=w=0$. The input wire enters calculations only via $\iota v$, and the only bare constant is the displayed one. All wire values on rational first-system solutions are integral at three with fixed residues for fixed $e$, by polynomial evaluation.

Choose $K\ge2$ at least the largest degree in $d$ of the computed wire polynomials on the second branch with $y=0$. Adjoin successive powers through $d^K$ and three fresh copies $i,l,l'$ of $d^K,d^K,d^{K-1}$ respectively. These copies have no further uses. Assign fresh copies to gate arguments as needed, tying copies by equalities along paths. Thus products have distinct inputs and no ordered product repeats. Linear terms within a gate involve distinct wires. Keep the special equations for $v,z,w$ unchanged and use the original input wire in $\iota v$. These modifications preserve the degree bound and the fixed residues.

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

For $\beta\ne0$ normalize $x_b=y_0=1$. Now $y_u=y_j=1$, forcing $x_a=0$. The same equations give the second system. Conversely either system produces the corresponding normalized product by these formulas, also over any ring. In particular an integral normalized product of the respective type exists exactly on $A$ or $B$.

For either normalized pair, keeping one vector fixed forces the other up to scalar. Indeed if $hy^t\in W$, the equations at $j$ eliminate the opposite pivot row. Column zero fixes the unit and slack entries and kills the private rows. The ties fix the wires as multiples of the given ones. For $xk^t\in W$ the occupied pivot row fixes $k_u=k_0$ and kills the slack entries, the private columns vanish by support, and the ties give the result.

## 4. A simple basis without a unit second pivot

Rank is the minimum length of a list of simple matrices whose integral span contains all slices. The third factors give exactly the required coefficients. For a split list of $r$ slices, attainment at $r$ is equivalent to a simple basis of the slice module. Indeed write the flattening as $LY$, where $L$ lists the simple matrices and $Y$ is square. A left inverse of the flattening gives a left inverse of $Y$, so $Y$ is invertible by determinants. These facts also apply over commutative rings with identity. The lower bound follows by passage to a residue field.

Regardless of $B$, the module $\ker(\alpha|_W)$ has an explicit integral simple basis. Start with $D_b$ and the pivot-zero basis. Delete $D_b,E_{il},E_{il'}$. The two units really occur because the three final copies participate in no products with each other. The three vacated coefficients are read by $\beta,M_{il},M_{il'}$.

Take the normalized second-system solutions at $d=1/p$ for $p=2,3$, with vectors $x_p,y_p$. Both $p^Kx_p$ and $p^Ky_p$ are integral by the degree bound. Their outer products have vacated coefficient columns

$$
c_p=(p^{2K},1,p)^t.
$$

The minors on rows one and two and rows one and three have absolute values

$$
3^{2K}-2^{2K},\qquad 6(3^{2K-1}-2^{2K-1}).
$$

They are coprime. The first is prime to six, and subtracting twice the preceding difference of powers from it gives $3^{2K-1}$. By Bézout append $(0,h,h')^t$ to make the determinant one. The matrix $hE_{il}+h'E_{il'}$ is simple since both units share a row. These three replacements give the promised basis.

Consequently an integral first-system solution gives rank $r$ by adjoining its normalized product. In every case splitting $D_a$ into two terms gives rank at most $r+1$. Over a local ring both normalized solutions exist by Section 1, and can directly replace $D_a,D_b$. This also works over finite commutative rings by their decomposition into local factors.

## 5. The first pivot in every optimal decomposition

We prove a stronger cancellation statement. Let $S$ be an integral tensor with $c\ge1$ split independent third slices spanning $V$. If $T(e)\otimes S$ has rank $rc$, then $e\in A$ and $S$ has rank $c$.

The product slices are split by tensoring left inverses. A minimum decomposition therefore gives a simple basis of $W\otimes V$. View a basis product $fg^t$ in blocks, with $f_i,g_j$ vectors in the two auxiliary modes. Its $(a,0)$ block is $H=f_a g_0^t\in V$. If $H\ne0$, fix one auxiliary row and column giving a nonzero entry there. The corresponding core-factor matrix lies in $W$ and normalizes to $xy^t$ of the first type. Varying the auxiliary row alone and then the column alone, the last paragraph of Section 3 gives

$$
f_i=x_i f_a,\qquad g_j=y_j g_0.
$$

Thus the whole basis product is $xy^t\otimes H$. All normalized first-type matrices are integral at three with identical reduction by Section 1. Modulo three every basis product with $H\ne0$ therefore lies in a common subspace of dimension at most $c$, the tensor product of one fixed line with the reduction of $V$. The basis stays independent by splitness. Hence at most $c$ products have $H\ne0$.

Projection onto the $(a,0)$ block is onto $V$ since $\alpha(D_a)=1$. Thus exactly $c$ products have nonzero block and their blocks form an integral basis of $V$. This gives rank $c$ for $S$. Every such block is primitive in the ambient matrix lattice by splitness. Since every entry of $xy^t$ times that block is integral, Bézout gives $xy^t$ integral. Its pivot column and row recover an integral first-system solution, proving the claim. Taking a scalar unit for $S$ finishes the one-copy rank formula.

## 6. The second pivot in every full restriction

Full subrank of a tensor with square slices of side $N$ means the slice module contains $N$ products $f_tg_t^t$ with the two lists of vectors unimodular bases. Indeed if the first two restriction maps are $L,R$ and the selected slice combinations are $H_t$, then $LH_tR^t=E_{tt}$. Sum and take determinants to get invertibility, then undo the maps. Conversely use the inverse basis matrices and the indicated slice combinations.

The private slices alone give a coordinate restriction to $\Delta_{n-1}$. A normalized second-system solution gives the missing term, since its two vectors have unit entries precisely where needed to complete both coordinate bases. Thus $e\in B$ suffices for full integral subrank, and the same construction always works locally and over finite rings.

For necessity take **any** integral $S$ of format $m\times m\times c$, with $m\ge1$, and suppose the product has subrank $nm$. Use the two bases above, again suppressing the column label and writing vectors in blocks. Every auxiliary row and column evaluation belongs to $W$.

For each private row the corresponding $m$ rows of the left basis matrix are independent over the rationals. Pick $m$ columns with independent blocks there. In each such column the right vector can only be supported at the unique core column paired to this private row. Likewise each private column forces $m$ choices with left vector supported at its paired core row. These classes are disjoint. Two distinct private rows would force incompatible right supports, and a private row and a private column cannot both occur in the same pair since their intersection is forbidden. The analogous assertion holds for two private columns.

There are $(n-1)m$ chosen positions. The private column choices span exactly the left core rows other than $b$, while the private row choices are the only positions with a nonzero left private block. Indeed all the right directions on each forced core column are already exhausted by its $m$ independent basis columns. Thus any further left private block would force dependence. The same argument applies with the sides exchanged.

Order the left rows by private blocks, then $b$, then the remaining core rows. Order its columns by private row choices, then the $m$ unchosen positions, then private column choices. This matrix is block lower triangular. The analogous right ordering exchanges private rows and columns and uses $0$ in place of $b$. Consequently on the unchosen positions both the left $b$ blocks and the right $0$ blocks form unimodular bases of $\mathbb Z^m$.

In each of these positions apply the argument of Section 5 with pivot $(b,0)$. The product factors as a normalized second-type matrix times $f_b g_0^t$. The latter matrix is primitive since both vectors are basis columns, forcing an integral normalized solution. Hence $e\in B$. Also the $m$ blocks $f_b g_0^t$ belong to the slice module of $S$ and certify $Q(S)=m$.

The two cancellation statements and tensoring positive witnesses prove both product equivalences.

## 7. The two exponential rates

For rank, keep the fixed simple basis of $\ker\alpha$ from Section 4. With a formal variable $s$ set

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

Taking roots gives both limits. The rates and local answers therefore place no computability relation between the two finite attainment tests.
