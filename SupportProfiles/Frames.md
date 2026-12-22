# Arithmetic in triangular group presentations with one marked vector

For every affine scheme $S$ of finite presentation over $\mathbb Z$ we construct a finitely presented group with two distinguished generators $P,T$. Consider its three-dimensional special linear representations with one marked column $v$. Use the same observation in every example:

$$
\det(v,Pv,P^2v)=1,\quad Tv=v,\quad TP^2v=P^2v,\quad TPv=Pv+v.
$$

The resulting scheme is equivariantly $\mathrm{SL}_3\times S$, with change of basis by left translation on the first factor. Every relator can be a **positive** word of length two or three with distinct letters and each generator can occur at most three times in the entire list. The observation is external to this count. No matrix is prescribed in the representation problem.

## 1. A cyclic frame removes all change of basis

Include $P^3=1$. The column matrix $F=(v,Pv,P^2v)$ belongs to $\mathrm{SL}_3$. In that basis $P$ is the cycle $1\to2\to3\to1$ and $T=U_{12}(1)$, where $U_{ij}(a)=I+aE_{ij}$ for matrix units $E_{ij}$. Conversely every such $F$ gives exactly one observed triple. This works over every commutative ring with identity. From now on use that basis and write $[A,B]=ABA^{-1}B^{-1}$. Cycling $T$ supplies $U_{23}(1),U_{31}(1)$ and taking consecutive commutators gives the other three elementary matrices at 1, by
$$
[U_{ij}(a),U_{jk}(b)]=U_{ik}(ab)
$$
for distinct indices, directly by matrix multiplication.

## 2. A word retraction removes the scalar centre

Set $W=U_{23}(1)U_{32}(-1)U_{23}(1)$, which fixes the first basis vector and carries the third to the second. Require a letter $X$ to commute with $U_{12}(1),U_{13}(1),U_{32}(1)$ and satisfy
$$
X=W[X,U_{23}(1)]W^{-1}.
$$
Commuting with $E_{ij}$ forces column $i$ and row $j$ to vanish off the diagonal and equates their diagonal entries. The three tests therefore leave exactly $dI+bE_{12}$ with $d^3=1$. The right side returns $U_{12}(b/d)$, forcing $d=1$ and leaving $b$ arbitrary. Conversely every such transvection passes. Even in characteristic three the scalar infinitesimal directions disappear. Using only the commutation tests would retain them.

## 3. Polynomial fibers survive arbitrary changes of coefficients

Represent each input by such a letter. The product of two letters adds their parameters, inversion negates, and
$$
W[X,PYP^{-1}]W^{-1}
$$
multiplies them, by the displayed commutator identity. Use $T$ for one. For each polynomial in a finite presentation of $S$ impose that its resulting word is the identity. Its only nonconstant entry is exactly that polynomial. Intermediate words may be named by generators with defining relations, each having a unique value. Reading entry $(1,2)$ in the cyclic frame recovers all coordinates. These inverse maps are polynomial since $F^{-1}$ is its adjugate. This proves the claimed product before sparsification, including after arbitrary base change.

## 4. Positive triangular relations suffice at incidence three

First introduce inverse names by relations $xy=1$ as needed. Split long positive relations by replacing a pair $ab$ with $c$ and adding $abd=1,dc=1$ for fresh letters. Replace a singleton relation $a=1$ by $aaa=1,aa=1$, which together force $a=1$. Drop empty relations.

For each letter with $m\ge2$ occurrences use separate names $x_1,\ldots,x_m$ in those slots. On a path between successive names impose
$$
x_i z_i=1,\qquad z_i x_{i+1}=1
$$
with fresh $z_i$. Use the first copy for any distinguished observation. This forces precisely equality, with unique auxiliaries, and every copy has at most two path incidences and one original incidence. Distinctness now holds even for the old powers. All substitutions and inverses commute with conjugation. In particular the same bound holds simultaneously for arbitrarily many reused intermediate outputs.

## 5. One orbit equation per pair of functions

For two polynomial lifts $f,g$ let $A,B$ be their parameter words. Put
$$
D=(PAP^{-1})(W^{-1}BW).
$$
Then $DP^2v=P^2v$ cuts out exactly $f=g=0$ because the difference in frame coordinates is $(g,f,0)^t$. For an arbitrary finite list use one such test per pair, padding by zero. Name all outputs before applying part 4, so the same presentation works for any subcollection of tests. In particular scheme intersections, including repeated-root conditions, are recovered by imposing tests jointly. 

For example encode $xy=z$ and test $x^2=0,y^2=0$ together. At the origin over a field both $x$ and $y$ vary freely to first order. Their product survives in the quotient with basis $1,x,y,xy$ although every field point has $z=0$. The observation retains a product invisible even to all first-order probes at the origin.
