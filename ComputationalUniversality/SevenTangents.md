# Five variables in degree seven

We prove the small tangent space assertion for $n=5$, $s=4$, in every characteristic. We use the [star configuration reduction](StarTangents.md) and the two local systems (1) and (2) of [the five-variable argument](FiveTangents.md), with seven indices instead of eight. Here $m=7$. Each $h_{ij}$ is an arbitrary symmetric bilinear form on the three-dimensional space of restricted linear forms obtained by setting $l_i=l_j=0$. Write $h_{ij}(u,v)$ for its value on $l_u,l_v$. Any three of the other five forms are independent. Formula (1) uses a singleton complement $I$, and (2) a two-element complement. Their derivations do not change.

Let $A,B$ have sizes four and three respectively. A statement about general choices below is a nonempty open condition. We may verify different rank conditions on different specializations because the parameter space is irreducible.

## 1. The derivative system

Begin with general cross pairs only. For a row indexed by a member of $B$, the argument using four opposite vertices in §2 of the five-variable proof applies unchanged. For clarity, the three ratios there for a fixed center in $A$ and two row indices in $B$ are still independent. The complementary pairs are the product of the sole unused form of $B$ with one of three independent forms of $A$. This gives the same triangle argument for triples of type two in $A$ and one in $B$. The equations for triples with one in $A$ again have varying ratios. There are no triples entirely in $B$ avoiding the row index. Thus all these rows are constant.

For rows indexed by $i\in A$, subtract their entries on the triple $B$ as row constants. For distinct $i,j\in A$ set
$$
 Y^i_{ij,c}=C_{i,\{j\}\cup(B\setminus c)},\qquad
 \lambda_{c;ij}=\frac{h_{cj}(A\setminus\{i,j\})}{h_{ci}(A\setminus\{i,j\})}
 \quad(c\in B).
$$
Here a two-set as argument denotes evaluation on its two letters. On the five-set $\{i,j\}\cup B$ the same pair comparisons as in (3) of the five-variable argument give
$$
 Y^i_{ij,c}=t_{ij}/\lambda_{c;ij},\qquad
 Y^j_{ij,c}=-t_{ij}\lambda_{c;ij}/\prod_{b\in B}\lambda_{b;ij}
 \tag{1}
$$
for one scalar per unordered pair, with either fixed ordering. Indeed these values satisfy the six comparisons and those comparisons connect the six entries by nonzero ratios. For each fixed $c,i$ the three denominator evaluations as $j$ varies are independent cross terms on a basis. Thus the three ratios per unordered pair are freely variable, independently over pairs.

Fix three indices $i,j,k$ in $A$, writing $l$ for the fourth. For a distinguished $a\in B$, take the five-set $\{i,j,k\}\cup (B\setminus c)$ with $c\in B\setminus a$. Put
$$
 g_{i,c}=h_{ai}(l,c),\qquad Z_i=C_{i,\{a,j,k\}},
$$
and use the corresponding definitions for $j,k$. If $i$ is paired to the other member of $B$ in this five-set, expression (2) of the five-variable argument is
$$
 g_{i,c} Z_i+g_{j,c}Y^j_{ji,c}+g_{k,c}Y^k_{ki,c}.
 \tag{2}
$$
It must be unchanged by permuting $i,j,k$.

We explain why these comparisons force the three scalars in (1) to vanish on this triangle. First keep the ratios in (1) general and fixed. For a fixed distinguished $a$ there are two choices $c_1,c_2$ of $c$. In the basis given by $l_i$'s three opposite classmates (the forms indexed by $A\setminus i$), the two values $h_{ai}(l,c_1),h_{ai}(l,c_2)$ can be varied by the still free diagonal entry $h_{ai}(l,l)$. Either value can be made zero with the other nonzero for general fixed cross terms. Indeed both coefficients of this diagonal entry are nonzero by general position, and the two linear forms in the three entries of the $l$ row are independent. The choices are independent over $i$ and over $a$.

For this $a$ make $g_{i,c_2}=g_{j,c_2}=0$ and $g_{k,c_1}=0$, with the complementary entries nonzero. The $c_2$ comparison between pairing $i$ and pairing $j$ gives
$$
 Y^k_{ki,c_2}=Y^k_{kj,c_2}.
$$
At the other two distinguished vertices in $B$ use the same specialization with $i$ and $j$ respectively as the isolated row in place of $k$. This gives three scalar equations around the triangle. A nonzero solution requires the product of the three ratios between opposite ends of each edge to equal one, since zero on one edge propagates to the others. By (1) each such ratio, up to inversion, is
$$
 -\frac{\prod_{b\in B}\lambda_{b;ij}}
 {\lambda_{c;ij}\lambda_{c';ij}}
$$
for some $c,c'$. Each is nonconstant even if $c=c'$, and independent across edges. Thus only the zero scalars work. In the same specialization $Z_i,Z_j,Z_k$ must vanish for each $a$. Indeed after (1) vanishes the three products $g_{i,c}Z_i,g_{j,c}Z_j,g_{k,c}Z_k$ are equal for both choices of $c$, and the chosen zero pattern forces all $Z$ to be zero. This proves full rank on this local system. Intersect over the four choices of triangle.

The only remaining normalized entries are $C_{i,A\setminus i}$ for $i\in A$. Add a first-order perturbation on a perfect matching of $A$. The last argument of §2 of the five-variable proof uses only two vertices of $B$ to vary the ratios, hence applies verbatim with three. It kills these last entries. This proves the derivative assertion.

## 2. The value system

Begin with general internal pairs. As in §3 of the five-variable proof, the six-sets with three vertices of each type force every two-plus-two value to vanish. In the ratio comparison there the singleton complement now gives an arbitrary linear functional after multiplication by its form. The same three independent coordinates give the strict rank test. The six-sets $A\cup\{b,c\}$ then force $R_A=0$ by varying the partition of $A$. Add a perturbation $z h_{ib}$ on the cross pairs. As before, work with a normalized hypothetical series solution and denote its reduction by the same letters when there is no ambiguity.

### 2.1. Three in $A$ and one in $B$

We use (5) of the five-variable argument. Here $I$ is the singleton $\{d\}=B\setminus\{b,c\}$ and $P_{ib}=h_{ib}(B\setminus b)$. The variables are $R$, the coefficient of $z$ in $R_A$, and $v_{b,j}$, the reductions of $R_{(A\setminus j)\cup\{b\}}$. Label $A=\{1,2,3,4\}$ and $B=\{p,q,r\}$. Give $p,q$ root $1$ and $r$ root $2$. Apply the same substitution $P_{ib}=1$ at the root and $u$ otherwise, scaling the root coordinate by $1/u$. In the regular limit $u=0$ a side contributes its $v$ terms only if its pair contains its root. For a side with root $i$, companion $j$ and remaining pair $kl$, its contribution is
$$
 h_{kl}(d,j)v_{b,j}+h_{kl}(d,i)v_{b,i}.
$$

As before, opposite roots give $R=0$ by comparing the two splits missing both roots. For either $b=p,q$, use the pair of vertices $b,r$ in $B$. The common value is zero. Putting $\{1,2\}$ on the $r$ side forces $v_{r,1}=v_{r,2}=0$ by varying $b$. The two rows of $h_{34}$ on $p,q$ paired with $1,2$ are generically independent by the nonsingular pairing argument of §3 of the five-variable proof. Putting $\{1,2\}$ on the $b$ side gives
$$
 h_{34}(d,2)v_{b,2}+h_{34}(d,1)v_{b,1}=0,\qquad d=B\setminus\{b,r\}
$$
where a singleton is identified with its vertex.

For the same-root pair $p,q$ denote the common value by $\theta$. For each $b=p,q$ the three choices of companion $j=2,3,4$ give
$$
 h_{kl}(r,j)v_{b,j}+h_{kl}(r,1)v_{b,1}=\theta,\qquad
 \{k,l\}=A\setminus\{1,j\}.
$$
Together with the preceding equation these determine the four coordinates at $b$ as multiples of $\theta$. In particular $v_{b,1}$ is a nonzero multiple, by generic independence of the rows of $h_{34}$ paired with $1,2$ at $d,r$.

Return to the opposite-root pair $b,r$ and put $\{1,3\}$ on the $b$ side. The equations are
$$
 h_{24}(d,3)v_{b,3}+h_{24}(d,1)v_{b,1}
 + h_{13}(d,4)v_{r,4}=0,\qquad b=p,q .
$$
The first two terms combine to a generically nonzero multiple of $\theta$. Indeed the rows of $h_{24}$ at $d,r$ against $1,3$ can be taken independent. After fixing $h_{34}$, one can vary the row at $d$ while keeping the row at $r$ fixed so the indicated combination is nonzero. More explicitly the possible changes of the row at $d$ include every functional on the plane spanned by $1,3$, since the form at $r$ lies outside that plane and the changes may be taken symmetric on the quotient by $r$. These two multiples are independent of $h_{13}$. The two coefficients $h_{13}(d,4)$ vary freely since the two choices of $d$ are independent modulo $1,3$. Hence $\theta=v_{r,4}=0$. All $p,q$ coordinates vanish, and using companion $4$ instead of $3$ gives $v_{r,3}=0$. This proves generic full column rank before specialization.

### 2.2. One in $A$ and three in $B$

Write $w_i$ for the reduction of $R_{\{i\}\cup B}$. On the six-set missing $l\in A$, let $\theta_l$ denote the common value of the first-order terms. Write $V_{ij,cd}$ for the coefficient of $z$ in $R_{\{i,j,c,d\}}$. For the split $\{i,j,b\}$ against $\{k,c,d\}$, where $A=\{i,j,k,l\}$ and $B=\{b,c,d\}$, the first-order equation after §2.1 is
$$
 h_{cd}(l,b)h_{ij}(l,k)V_{ij,cd}
 + h_{cd}(l,j)h_{ib}(l,k)w_i
 + h_{cd}(l,i)h_{jb}(l,k)w_j
 =\theta_l .
$$
Divide by $h_{cd}(l,b)$ and subtract the equation interchanging $k,l$. The first term cancels by symmetry. With
$$
 D_b(x)=h_{cd}(l,x)/h_{cd}(l,b)-h_{cd}(k,x)/h_{cd}(k,b)
$$
the result is
$$
 \frac{\theta_l}{h_{cd}(l,b)}-\frac{\theta_k}{h_{cd}(k,b)}
 = D_b(j)h_{ib}(l,k) w_i+D_b(i)h_{jb}(l,k) w_j .
 \tag{3}
$$
To verify full rank in $\theta,w$, first set $h_{ib}(l,k)=0$ for every $i$ and the two choices $b=p,q$. This condition for all $l,k$ is permitted, since we are checking this system separately. For every pair $l,k$, the two left-hand rows are generically independent by variation of the distinct internal functionals. Thus all $\theta_l$ vanish. For $b=r$ the three values $h_{ir}(l,k)$ as $\{l,k\}$ ranges over pairs of $A\setminus i$ are freely specifiable as off-diagonal entries on a basis. Orient the six edges $ij$ of the complete graph on $A$ so each vertex has an outgoing edge, for example by orienting a four-cycle cyclically. For each $i\to j$ keep the coefficient $h_{ir}(l,k)$ nonzero and set $h_{jr}(l,k)=0$. This is a consistent specification because $\{l,k\}$ determines the opposite pair. Each $D_r(j)$ is generically nonzero by the same two-plane pairing argument applied to $l,k$ and $j,r$. Hence every $w_i$ vanishes.

The two full rank tests are open conditions on the original choices, which can be imposed simultaneously. We have eliminated every possible nonzero reduction, proving the value assertion. The rank lemma and then §§4–5 of the star configuration argument give the theorem. $\square$

