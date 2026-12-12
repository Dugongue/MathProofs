# A six-coordinate height bound for magic squares of squares

**Status.** This is a written proof assuming [Drew Carlson's classification](https://aixiv.online/abs/2612.02329) and the projective special clause of [Alpöge and collaborator's BombieriLangHeights](https://www.math.uwaterloo.ca/~mrubinst/alpoge_41_statements/). Carlson's December 7 preprint already gives finiteness under Bombieri–Lang. We use that classification as a hypothesis and derive a numerical search limit. The preprint's computer calculations have not been independently rerun here.

**Theorem.** In a primitive three-by-three magic square of nine distinct integer squares, write $R$ for the largest absolute square root. Then
$$
\log R\le5\operatorname{ack}(21,12)+\log16 .
$$
Here primitive means the roots have gcd one. The Ackermann convention is $A(0,n)=n+1$, $A(m+1,0)=A(m,1)$ and $A(m+1,n+1)=A(m,A(m+1,n))$. The bound specifies a finite search. It is too large to run and leaves existence open.

## Proof

The line sums force each pair opposite the center $c$ to sum to $2c$ and the common sum to be $3c$, by adding the four lines through the center. Taking the top corners as $c-b,c-a$ then forces the array
$$
\begin{pmatrix}
c-b&c+a+b&c-a\\
c-a+b&c&c+a-b\\
c+a&c-a-b&c+b
\end{pmatrix}.
$$
Scaling by the nonzero central square sets $c=1$. In a real field a zero center would force every opposite pair to vanish. Let $p,q,r,s$ be rational roots of $1+a,1-a,1+b,1-b$ respectively. Thus $p^2+q^2=r^2+s^2=2$.

For the other pairs use
$$
D(t)=1+t^2,\qquad X_\pm(t)=1-t^2\pm2t,\qquad
F(t)=4t(1-t^2).
$$
Then $(X_\pm/D)^2=1\pm F/D^2$. For roots $x,y$ with $x^2+y^2=2$ and $(x,y)\ne(-1,-1)$ the inverse parameter is $(x-y)/(2+x+y)$. The omitted pair would have coincident entries. Apply this parametrization to the pairs of offsets $a+b$ and $a-b$ with parameters $u,v$. On the open where $D(u)D(v)\ne0$ the four equations
$$
p^2+q^2=2,\quad r^2+s^2=2,\quad
(p^2+r^2-2)D(u)^2=F(u),\quad
(p^2-r^2)D(v)^2=F(v)
$$
give an open part of the normalized surface of signed roots, with the inverse just described. The maximum total degree is 6 and the coefficient absolute sums are at most $4,4,24,16$.

For clarity, the projective root surface is a complete intersection of six quadrics in $\mathbb P^8$. Squaring its coordinates gives the nine distinct forms $c+ia+jb$ for $i,j\in\{-1,0,1\}$ on the plane. Over the open complement of their lines, the ratios to $c$ are independent modulo squares by taking valuations on the eight other lines. The map to the plane is finite and flat by the monic equations in each chart. Hence the surface is geometrically integral. At most three lines meet at any point, since a line contains at most three points of the dual three-by-three grid. Two independent vanishing forms give smooth local parameters after taking roots. Three give one ordinary double point locally, by the linear relation with all coefficients nonzero among them. The singularities are therefore isolated and crepant, and adjunction gives canonical class $\mathcal O(3)$. Its smooth model is of general type.

Carlson's classification says that on the resolution the only curves of geometric genus at most one are the exceptional curves, the 128 conics over the two zero-step lines and the 16 elliptic curves over the zero-center line. The zero-step lines in the array have $a=0$ or $b=0$. None of these curves passes over a square with distinct entries and nonzero center. Exceptional curves map to singularities with three zero entries. Consequently every positive-dimensional subvariety through our point on the six-coordinate open is of general type. For curves one takes the closure and strict transform under the displayed birational maps, which are isomorphisms near that point.

Apply $\mathrm{ProjectiveHeights.Special}$ of statement 27 to $(1,p,q,r,s,u,v)$ with $g=M=6$ over $\mathbb Q$. It gives log height at most $\operatorname{ack}(21,6+1+5)$ unless a positive-dimensional locus through the point fails to be of general type and satisfies all its bounded polynomial relations. All four equations qualify because $24\le2^6$. In the exceptional clause the abstract coordinates generate the function field and specialize to the point, so their locus meets the stated open and is excluded by the preceding paragraph.

Inverting the parameters projectively uses forms of degree five. In homogeneous coordinates $(T,p,q,r,s,u,v)$ put $D_u=T^2+u^2$, $X_{u,\pm}=T^2-u^2\pm2Tu$ and similarly for $v$. The nine coordinates are
$$
(T,p,q,r,s)D_uD_v,\quad T X_{u,\pm}D_v,\quad T X_{v,\pm}D_u.
$$
Each form has coefficient absolute sum at most 16. Evaluation on a primitive integral tuple and removal of a common factor therefore give the claimed log height. A search could use the integer bound $R\le16\cdot3^{5\operatorname{ack}(21,12)}$ and check all tuples by integer arithmetic. $\square$
