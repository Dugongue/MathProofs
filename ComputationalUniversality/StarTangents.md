# The odd-degree small tangent space condition from hyperplane sections and two finite designs

**Theorem.** Let $n\ge6$ and $d=2s-1\ge5$. Over any algebraically closed field, for a general divided-power form $F$ of degree $d$ in $n$ variables, the apolar algebra is compressed and its defining ideal $I_F$ in $S$ satisfies
$$
 \dim(S/I_F^2)_j=
 \begin{cases}
 \binom{n+j-1}{j},&0\le j\le d,\\
 n,&j=d+1,\\
 0,&j\ge d+2.
 \end{cases}
$$
This is the range $n\ge6$, $d\ge5$ odd of the Iarrobino–Kanev small tangent space conjecture, as formulated in [R. Szafarczyk, *New elementary components of the Gorenstein locus of the Hilbert scheme of points*, Conjecture 3](https://arxiv.org/abs/2206.03732). The result concerns a nonempty Zariski open locus. No rationality assertion over a finite field is needed.

We start with a sum of evaluations on a star configuration of points. The annihilator of the square of the initial middle kernel has independent value and first derivative data at each point. A perturbation must eliminate both types of data. Relations between products with the same multiset of hyperplane factors give the first-order equations for derivatives and the second-order equations for values. A six-vertex configuration of triples and a seven-vertex configuration of quadruples separate those equations. Relations among the hyperplanes then leave exactly the translations.

## 1. Notation and the initial point

Let $U$ be an $n$-dimensional vector space, $S=\operatorname{Sym}U$, and take $F\in S_d^*$. Write $I_F$ for the ideal of operators annihilating $F$ by contraction and
$$
 K_F=\{A\in S_s:F(AB)=0\text{ for all }B\in S_{s-1}\}.
$$
For $\xi\in U^*$ let $\partial_\xi$ be the derivation of $S$ sending $u\in U$ to $\xi(u)$, and write $D_\xi F(q)=F(\partial_\xi q)$ on $S_{2s}$. By the product rule $D_\xi F$ annihilates the span $K_F^2$ of products of two elements of $K_F$.

Put $m=n+s-2$. Choose forms $l_1,\ldots,l_m\in U$ such that every $n$ of them are independent. Write $l_A=\prod_{i\in A}l_i$ for subsets or multisets of $[m]$, and denote multiset sum by $+$. For each $(s-1)$-subset $D$ choose a nonzero $p_D\in U^*$ annihilating the $n-1$ forms outside $D$. All its evaluations on the forms in $D$ are nonzero. Scale it so that $l_D(p_D)=1$. The polynomials $l_D$ are an interpolation basis of $S_{s-1}$ since they evaluate as the identity and number
$$
 N=\binom{m}{s-1}=\dim S_{s-1}.
$$
In degree $d$ take $F_0=\sum_D\operatorname{ev}_{p_D}$. The contraction $S_s\to S_{s-1}^*$ is surjective, as the evaluations in degree $s$ are still independent by multiplying each interpolating polynomial by a suitable linear form. Its kernel $K_0$ has basis $l_A$ over the $s$-subsets $A$. They vanish at the points, and they are independent by evaluating at the common zero space of the $n-2$ forms outside each $A$, at a point where the other forms are nonzero. Their number is $\dim S_s-N$.

## 2. Values and first derivatives suffice initially

We prove that a functional on $S_{2s}$ annihilating $K_0^2$ is a sum of evaluations and first derivatives at the $p_D$. At each point take the evaluation and $n-1$ derivatives in directions modulo the line of $p_D$, choosing fixed representatives. They annihilate $K_0^2$. They are independent even in degree $2s-1$. Indeed $l_D^2$ vanishes to order at least two at every other point, and multiplication of $l_D^2$ by a linear form gives arbitrary values and transverse first derivatives at $p_D$. The linear form first prescribes its value, then its derivatives on a complement to the line. In degree $2s$ multiply again by a linear form of value one at $p_D$.

For the converse, the span of products of degree $2s$ in the $m$ forms with every exponent at most two equals $K_0^2$. Doubled factors go in both halves and the remaining factors split equally. We bound the codimensions of these bounded-exponent spans in degrees $2s$, $2s-1$, $2s-2$ respectively by
$$
 nN,\qquad N,\qquad 0.
 \tag{1}
$$
The last assertion follows by expanding any occurrence of a factor of exponent at least three into a basis of $n$ forms of exponent below two. At most $s-2$ factors are saturated if one has exponent at least three. Each expansion decreases total excess over two.

Induct on $n+s$ for the other assertions. For $n=1$ there is just one monomial in each degree. For $s=1$ there are $n-1$ independent forms and the claims follow by direct counting. Otherwise filter degree $a$ by divisibility by $l_m$ and $l_m^2$. The first two successive quotients receive the bounded-exponent spans on the hyperplane $l_m=0$ in degrees $a,a-1$ using the remaining forms, with parameters $(n-1,s)$. The subspace divisible by $l_m^2$ receives the span in degree $a-2$ using those forms with parameters $(n,s-1)$. These are lower bounds for the ranks in the three pieces of the filtration. Both configurations retain linear general position. Writing $N'=\binom{m-1}{s-1}$ and $N''=\binom{m-1}{s-2}$, the bounds for $a=2s$ add to $(n-1)N'+N'+nN''=nN$. Those for $a=2s-1$ add to $N'+0+N''=N$. This proves (1) and the description of the annihilator.

If $B$ lies in this annihilator write its data as
$$
 B(q)=\sum_D \big(r_D q(p_D)+(\partial_{\xi_D}q)(p_D)\big).
$$
The transverse derivative coordinates can be recorded as $c_{D,i}=\xi_D(l_i)$ for $i\notin D$. They are independent coordinates modulo the line of $p_D$, since the forms outside $D$ are a basis of its vanishing hyperplane. The radial derivative is a multiple of evaluation by homogeneity, also when the degree vanishes in the field. For a constant translation $D_\xi F_0$ the derivative coordinates are $c_{D,i}=\xi(l_i)$.

## 3. The two maps on product relations

Perturb to $F_z=F_0+zG$ for $G\in S_d^*$, using a formal variable $z$. The full rank at zero allows a basis
$$
 q_A(z)=l_A-z R_A+O(z^2),\qquad |A|=s
$$
of the kernel over the power series ring, by solving with a unit maximal minor. Testing the coefficient of $z$ against $l_D$ gives
$$
 R_A(p_D)=G(l_A l_D).
 \tag{2}
$$
For any relation $\sum_{A,B}\lambda_{AB}l_A l_B=0$, take the same combination of $q_A(z)q_B(z)$. Its constant term vanishes. Its linear coefficient is minus the corresponding combination of $R_A l_B+l_A R_B$. Each of these products vanishes at every $p_D$.

For the moment use only **multiset relations**, differences between two splittings $A+B=A'+B'$ with all four sets of size $s$. For $\alpha=A+B$ define
$$
 \begin{aligned}
 M_{A,B}(c)&=
 \sum_{i\in A} c_{A\setminus\{i\},i}\,G(l_{\alpha-i})
 +\sum_{i\in B}c_{B\setminus\{i\},i}\,G(l_{\alpha-i}),\\
 N_{A,B}(r)&=\sum_{|D|=s-1}r_D\,G(l_A l_D)G(l_B l_D).
 \end{aligned}
$$
Here $\alpha-i$ removes one occurrence. Write $M(c)$ and $N(r)$ for the vectors of differences between splittings. By (2), the evaluation of $R_A l_B+l_A R_B$ against the derivative data $c$ is $M_{A,B}(c)$. Indeed a nonzero derivative of $l_A$ at $p_D$ requires $D=A\setminus\{i\}$ and the product of the other factors there equals one. The value data $r$ applied to $R_A R_B$ give $N_{A,B}(r)$.

**Rank lemma.** For general $G$, the solutions to
$$
 M(c)=N(r)
 \tag{3}
$$
are exactly $r=0$ and $c_{D,i}=c_i$ independent of $D$.

One inclusion is immediate since the expression for $M_{A,B}$ then counts each occurrence of $i$ in $\alpha$ with the same coefficient. The other inclusion is a maximal rank assertion. We prove it on a linear subspace of choices of $G$.

For each $(s+1)$-subset $H$ of $[m]$ choose a point $p_H$ annihilating precisely the forms outside $H$ among the listed forms. This is possible by general position. Let
$$
 G=\sum_H g_H\operatorname{ev}_{p_H}
$$
with independent parameters $g_H$. A monomial product supported on more than $s+1$ distinct forms evaluates to zero. On support of size exactly $s+1$ its value is a nonzero scalar times the corresponding parameter. We use finitely many nonempty open conditions on these parameters. They hold simultaneously because the parameter space is irreducible.

### 3.1. Values from seven labels

Fix $I$ of size $s-3$. There are $n+1\ge7$ indices outside $I$. Choose seven of them. For any six distinct indices there and any split into triples $X,Y$, put $A=I\cup X$, $B=I\cup Y$. The support of $\alpha$ has size $s+3$, so $M_{A,B}=0$. For a term of $N_{A,B}$ to survive, $D$ must meet $A$ and $B$ in at least $s-2$ elements each. The sum of these two intersection sizes is at most $|D|+|I|=2s-4$. Equality forces
$$
 D=I\cup\{x,y\},\qquad x\in X,\quad y\in Y.
$$
Each such term is $r_D$ times a nonzero fixed scalar times
$$
 g_{I\cup X\cup\{y\}}\ g_{I\cup Y\cup\{x\}}.
$$
Thus (3) requires the sum to be independent of the splitting of the six indices.

To prove full rank on the 21 values $r_{I\cup\{x,y\}}$, identify the seven indices with the nonzero vectors of $\mathbb F_2^3$. A line is a triple $\{u,v,u+v\}$ for distinct indices $u,v$. Set $g_{I\cup C}=1$ when the four-set $C$ is the complement of a line in the seven indices, and zero for the other four-sets there. This uses only the incidence structure, independently of the characteristic of the coefficient field.

For a six-set missing $a$, the lines through $a$ partition the other six indices into three pairs. The active four-sets in that six-set are precisely the unions of two pairs. Taking one index from each pair in $X$ gives zero, as $X$ is in no active four-set. Now take one whole pair in $X$, one in $Y$, and split the third pair $\{x,y\}$ between them. There is exactly one contribution, namely the term for this split pair. It must be zero. Every pair occurs in this way by taking the missing index to be the sum of its elements. This proves the required local rank. Intersecting the corresponding open conditions over $I$ and seven-sets forces all $r_D=0$.

### 3.2. Derivatives from six labels

Fix $I$ of size $s-2$ and choose six of the $n$ indices outside $I$. Use splittings of $\alpha=2I+U'$ where $U'$ is any four of these six and each factor consists of $I$ and a pair. Now $M_{A,B}$ has no contributions from $i\in I$ because the support after removing one occurrence is still of size $s+2$. For $i\in U'$ the term is a nonzero fixed scalar times
$$
 g_{I\cup(U'\setminus\{i\})}\,c_{I\cup\{j\},i},
$$
where $j$ is the mate of $i$ in the chosen pairing. The scalar is independent of that pairing.

Label the six indices by the six edges of a tetrahedron. For triples $T$ in these six, give $g_{I\cup T}$ value one for the four stars at the vertices and zero otherwise. Two stars meet in exactly one edge, so a four-set contains at most one star. If $i$ is outside a star $T$, take $U'=T\cup\{i\}$. Only the term indexed by $i$ contributes. Varying the pairing forces $c_{I\cup\{j\},i}$ to be constant for $j\in T$. For a fixed edge $i$, the two stars omitting it meet and cover the five remaining edges. Thus the coordinate is independent of $j$ throughout the six-set.

This is maximal rank for these equations with $r=0$, since row constants always solve them. Again intersect the nonempty open conditions. For fixed $i$, any two $(s-1)$-subsets avoiding $i$ and differing by one exchange now give the same $c_{D,i}$. Such exchanges connect all the subsets avoiding $i$. This proves the rank lemma on the special parameter space, hence on a nonempty open set of the full space of $G$ by minors. $\square$

## 4. The deformation argument

Take $G$ in the full open set of the rank lemma, with the additional generic conditions specified below. Suppose $B(z)=B_0+zB_1+\cdots$ annihilates the products $q_A(z)q_B(z)$. At order zero $B_0$ has the description of §2. At order one on the multiset relations we obtain $M(c)=0$ for its derivative coordinates. By the rank lemma they depend only on the index $i$. These $m$ constants need to come from one linear functional on $U$.

Take any subset $J$ of $n+1$ indices and a linear relation $\sum_{i\in J}\lambda_i l_i=0$. There are $s-3$ indices outside $J$. Form $\beta$ by doubling all those indices and adjoining any five distinct indices of $J$. Its length is $2s-1$. For each $i\in J$, $\beta+i$ has all multiplicities at most two and splits into two $s$-subsets. Choose one splitting for each $i$. The products with coefficients $\lambda_i$ give a relation by multiplication with $l_\beta$. At order one, using the form of $M_{A,B}$ before taking differences, we obtain
$$
 0=\sum_{i\in J}\lambda_i
 \left(c_i G(l_\beta)+\sum_{j\in\beta}c_j G(l_{\beta-j}l_i)\right)
 =G(l_\beta)\sum_{i\in J}\lambda_i c_i ,
$$
where the inner sum counts occurrences. The other terms cancel by the linear relation. Require $G(l_\beta)\ne0$ for each of these finitely many choices. These are nonempty open conditions on the **full** parameter space since the indicated products are nonzero polynomials. We no longer impose the sparse support used to prove the rank lemma. As every $n$ forms constitute a basis, the relations on $n+1$ forms span all linear dependencies. Hence $c_i=\xi(l_i)$ for some $\xi\in U^*$.

Subtract $D_\xi F_z$ from $B(z)$. Its constant term is now purely a combination of evaluations with coefficients $r_D$. For each individual product, its first-order correction vanishes at every $p_D$, so the new $B_1$ annihilates $K_0^2$. Let its derivative data be $c'$. At order two on each multiset relation the term involving $B_2$ vanishes by the original relation. The term from $B_1$ is $-M(c')$. For $B_0$, the unknown second-order corrections of individual factors multiply factors vanishing at all the points. Only $R_A R_B$ contributes, giving $N(r)$. We have exactly (3). The rank lemma forces $r=0$.

It follows that every integral series solution reduces modulo $z$ to a translation. The translations at zero are independent since their derivative data recover $\xi(l_i)$ for every $i$. If the solution space over the Laurent series field had larger dimension, one could impose $n$ constant linear normalization equations which are independent on the translations at zero, retain a nonzero solution and multiply it by a power of $z$ to obtain a nonzero reduction. That reduction would be a translation satisfying the normalizations, impossible. Thus the annihilator over the Laurent series field consists exactly of the translations. The kernel basis can be chosen by solving with a maximal minor, so this rank conclusion is a nonvanishing minor on the full-rank chart of the original parameter space. It holds for general $F$.

## 5. Vanishing in the next degree

It remains to rule out a prolongation of the translations. For a linear map $a:U\to U^*$ consider the equations
$$
 (D_{a(u)}F)(v q)=(D_{a(v)}F)(u q)
 \quad(u,v\in U,\ q\in S_{2s-1}).
 \tag{4}
$$
They have only the zero solution for $F=F_0$. Indeed expand by the product rule and use independence of values and transverse derivatives at the points in degree $2s-1$ from §2. For each $p_D$ the derivative direction
$$
 p_D(v)a(u)-p_D(u)a(v)
$$
must be a multiple of $p_D$. Thus $a$ maps $\ker p_D$ into the line spanned by $p_D$. The points include a basis of $U^*$ by taking the complements of all but one of the first $n$ forms, that is, taking $[m]\setminus D$ to be any $n-1$ of the first $n$ indices. On every dual basis vector in $U$ the image must therefore lie on $n-1$ independent lines, hence is zero. Injectivity of the system (4) is open in $F$.

Take $F$ in the intersection of these nonempty open conditions. A functional on $S_{2s+1}$ annihilating $U K_F^2$ has each first contraction of the form $D_{a(u)}F$ with $a$ linear by independence. Symmetry gives (4), so all contractions vanish. Hence $U K_F^2=S_{2s+1}$ and higher degrees vanish too. Surjectivity of the middle contraction gives compression by transposition and multiplication, so $I_F$ has no terms below $s$ and $(I_F^2)_{2s}=K_F^2$. This proves the asserted Hilbert function. $\square$

