# Universal computation by independent integer completion

A partial tensor has scalar entries and blank positions. Each blank receives an arbitrary integer independently. Choose a completion once, before taking any powers. Write

$$
\mu(P)=\min_{T\text{ completing }P}\rho_{\mathbb Z}(T),
\qquad \rho_{\mathbb Z}(T)=\lim_n R_{\mathbb Z}(T^{[n]})^{1/n}.
$$

Here $R$ is ordinary rank by simple terms, and corresponding modes are grouped. The minimum exists for the patterns below by an explicit formula.

**Theorem.** For every computably enumerable relation $P\subseteq\mathbb Z\times\mathbb Z^d$ there is a fixed three-way partial tensor pattern $B(e)$ with the following properties.

* One specified position is the integer input $e$. Every other specified entry is zero or one. The blank positions are fixed and have no equality constraints.
* Every integral completion at every input has the same ordinary rank $L$.
* For a fixed integer $r$, the minimum asymptotic rank is $r$ when $P_e=\{b:(e,b)\in P\}$ is nonempty and $r+1$ otherwise. The tuples read from designated blanks among all completions of rate $r$ are exactly $P_e$.
* The pattern may be chosen so that the corresponding minimum over every nonzero commutative local ring, every nontrivial finite congruence ring and every strictly larger subring of the rationals containing the integers is always $r$.

Thus for a fixed pattern the lower value can be computably enumerable complete. Each fully specified completion here has an easily computed rate. All undecidability enters through minimization over the blanks.

## 1. A tensor with constant ordinary rank

Let $M$ be a matrix of the form

$$
M=\begin{pmatrix} I_a&B\\ A&C\end{pmatrix}.
$$

There are $m$ lower rows. Reserve $m$ of the first $a$ columns in which $A$ has a fixed identity and the corresponding rows of $B$ are zero. Let $h_i$ be the upper rows and $k_j$ the lower rows, regarded as third-mode vectors. Add one independent coordinate vector $g$ to that mode. With standard bases $u_0,\ldots,u_m$ and $v_0,\ldots,v_a$ define, suppressing tensor product signs,

$$
T(M)=u_0v_0g+\sum_{i=1}^a u_0v_i h_i+\sum_{j=1}^m u_jv_0 k_j.
$$

Each matrix position appears in exactly one tensor position. The two row lists are separately independent over the rationals. We claim

$$
R_{\mathbb Z}(T(M))=1+a+m,\qquad
\rho_{\mathbb Z}(T(M))=1+\operatorname{rank}_{\mathbb Q} M
=1+a+\operatorname{rank}_{\mathbb Q}(C-AB).
$$

The ordinary upper bound is displayed. In any rational decomposition the first factors span the first mode, since the slices at $u_j$ for $j>0$ are independent and the slice at $u_0$ alone uses $g$. Select $m$ terms whose first factors project to a basis modulo $u_0$. A functional taking one on $u_0$ and vanishing on these factors leaves the matrix

$$
v_0(g+\sum_j c_j k_j)+\sum_i v_i h_i
$$

of rank $1+a$. At least this many terms remain, giving the ordinary lower bound.

Write $t=\operatorname{rank}_{\mathbb Q}M$. The third flattening has rank $1+t$, giving the rate lower bound at every power. Choose a basis $l_1,\ldots,l_t$ of the integer row module. Expanding each row in it gives vectors $U_s,V_s$ such that

$$
T(M)=u_0v_0g+\sum_{s=1}^t (U_sv_0+u_0V_s)l_s.
$$

The polynomial sum of $t+1$ simple terms

$$
\sum_{s=1}^t (u_0+z U_s)(v_0+z V_s)l_s
+u_0v_0\left(zg-\sum_{s=1}^t l_s\right)
$$

has constant term zero and linear coefficient $T(M)$. In its grouped power $n$, the coefficient of $z^n$ is $T(M)^{[n]}$. For each word distribute degree $n$ among the three vector factors. The resulting integer length is at most $\binom{n+2}{2}(1+t)^n$. Taking roots proves the claim, with the last equality by block elimination.

Over any nonzero commutative ring the lower bound $1+a$ follows by reduction to a residue field and the identity block together with $g$. If $C=AB$, the upper rows generate all rows. The same polynomial argument with these $a$ vectors gives equality over that ring.

## 2. Independent entries enforcing a circuit

By the [Davis–Putnam–Robinson–Matiyasevich theorem, as stated by Poonen](https://math.mit.edu/~poonen/papers/aws2003.pdf#page=5), write $P_e$ as the projection of $F(e,b,w)=0$ over the integers. Integer tuples can be coded by signed pairs and nonnegativity by four squares. Use an arithmetic circuit for $F$ or the modified polynomial of Section 3. Give the input a wire $x$, pinned by $x=e$, and calculate all other gates before a single final zero test. The gate equations have types

$$
x+y=z,\quad xy=z,\quad x=y,\quad x=1,\quad x=0,\quad x=e.
$$

Negation uses addition and zero. All wire values for a given choice of free inputs can be realized with at most the last test violated. Use distinct wires in each gate, introducing copies by separate equality gates, for example when squaring.

We describe a partial product $AB=C$ with only independent blanks. Make one row $R_i$ of $A$ and one column $S_i$ of $B$ per gate. Also make a row $D_v$ and column $E_v$ per wire $v$. Each row-column pair prescribes one position of $C$. Unspecified positions of $C$ are independent blanks. All unmentioned positions of $A,B$ are fixed zero. The reserved identity columns of Section 1 use additional coordinates and contribute zero to the product.

For each wire $v$ give the shared inner dimension two separate coordinates $p_v,q_v$. In these coordinates put

$$
D_v=(a_v,1),\qquad E_v=(1,b_v)^{\mathsf T}
$$

with fresh blanks $a_v,b_v$. The intended values are $a_v=v$ and $b_v=-v$.

For each gate use fresh private coordinates, one for each pair in the list below. A pair is the entry on $R_i$ followed by the entry on $S_i$ at that coordinate. A letter in a pair is always a fresh blank for that occurrence. The rightmost number specifies $C_{R_i,S_i}$.

$$
\begin{array}{c|c|c}
\text{gate}&\text{pairs}&\text{target}\\ \hline
x+y=z &(x,1),(y,1),(1,z)&0\\
xy=z &(x,y),(z,1)&0\\
x=y &(x,1),(1,y)&0\\
x=d &(x,1)&d
\end{array}
$$

Here $d$ is zero, one or the input. A letter on the column side represents the negative wire value. The following specifications enforce the signs.

* For a row occurrence of $v$ at a private coordinate, put one there on $E_v$, put one at $q_v$ on $R_i$, and prescribe $C_{R_i,E_v}=0$. This equates the occurrence plus $b_v$ to zero.
* For a column occurrence of $v$, put one there on $D_v$, put one at $p_v$ on $S_i$, and prescribe $C_{D_v,S_i}=0$. This equates the occurrence plus $a_v$ to zero.
* Prescribe $C_{D_v,E_v}=0$. Its product entry is $a_v+b_v$ since no private coordinate uses the same wire on both sides.

Indeed private coordinates are disjoint between gates and each wire occurs at most once per gate. The extra ones of $R_i$ lie only at $q$ positions and those of $S_i$ only at $p$ positions. They do not change the gate product. These facts check all prescribed inner products. In particular the input occurs just once in $C$.

Thus $C=AB$ holds for some completion exactly when the circuit has a solution. The blanks $a_v$ for output wires read the prescribed tuple. Conversely any solution supplies all entries by the sign rules and filling unspecified positions of $C$ by the product. Even without a solution, evaluate the circuit on arbitrary free inputs and use the same filling. Only the final test can fail, leaving $C-AB$ supported in a single position. Section 1 now gives the theorem over the integers with $r=1+a$ and $L=r+m$.

## 3. Making every local test attain the lower value

Use the polynomial

$$
(2s-1)(3s-1)(5s-1)\big(Q(5Z+c)-1\big)F(e,b,w)
$$

with extra unknowns $s,Z$, where $Q(v)=v_1^2+v_2^2+3v_3^2+3v_4^2$ and $c=(2,2,1,0)$. The added factors have no integer zero. Indeed the only integral vectors of norm one are the signed first two coordinate vectors, none congruent to $c$ modulo five. The output relation over the integers is unchanged. In a local ring at least one of two and three is a unit, and finite congruence rings follow by the Chinese remainder theorem.

A strictly larger subring of the rationals contains $1/p$ for some prime $p$, by Bézout applied to a reduced nonintegral fraction. For $p=2,3,5$ take $s=1/p$. Otherwise we show there is a norm-one vector in $\mathbb Z[1/p]^4$ congruent to $c$ modulo five. This supplies $Z$.

The quaternion algebra $(-1,-3)$ has norm $Q$. Its norm-one group is simply connected and absolutely almost simple, a form of $\mathrm{SL}_2$. It is split at $p$ since the two sets of residues $x^2$ and $-3-y^2$ have size $(p+1)/2$ and intersect. A nonsingular lift of $x^2+y^2=-3$ gives a nonzero isotropic norm vector there. Thus the group is noncompact at $p$. At five, $Q(c)=11$ and the first partial derivative is a unit, giving a five-adic lift of norm one with the required residue. Apply [strong approximation, Theorem 2.3 in Rapinchuk's survey](https://library.slmath.org/books/Book61/files/70rapi.pdf#page=13) away from infinity and $p$. Prescribe this open condition at five and integral coordinates at all other remaining primes. The identity works at those primes and the integral order is maximal at almost all primes. The resulting rational point has the claimed coordinates. This completes the proof.

## 4. A finite-power consequence

For a pattern with lower value $r$, choose any fixed $n$ so large that $\binom{n+2}{2}r^n<(r+1)^n$. If the input has a witness, some completion has power rank strictly below $(r+1)^n$. Otherwise the third flattening forces at least $(r+1)^n$ for every completion. So at each sufficiently large fixed power the decision already encodes the same relation, while at one copy every completion has exactly the same ordinary rank. This uses the same assignment in each copy.

[Overview and companion proofs](README.md)
