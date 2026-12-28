# Polynomial comparison for large families with scalar pair adjoints

**Theorem.** For every fixed $\varepsilon>0$ there is an invariant recognizable class of $n$-cubes over $k=\mathbf F_q$ on which ordinary and special-linear decision and exact transporter counts against arbitrary targets take deterministic polynomial time in $n,\log q$. For all sufficiently large $n$ the class contains at least $q^{(1-\varepsilon)n^3}$ ordinary orbits, uniformly in $q$. Every member has scalar centroid and scalar pair adjoints geometrically. The order of magnitude here is logarithmic in the number of orbits. The theorem makes no positive-density assertion for unrestricted uniform cubes.

## Intrinsic decomposition

Choose rational $0<\delta<1/2$, set $c=\lfloor\delta n\rfloor$, $h=n-c$, fix $m>2/\delta+3$ and put $b=n-m$. Work at sufficiently large $n$. Use decompositions of the three spaces into degree zero and one pieces of dimensions
$$
X:(b,m),\qquad Y:(c,h),\qquad Z:(h,c).
$$
The only allowed blocks are
$$
A\in X_1\otimes Y_0\otimes Z_0,\quad
B\in X_0\otimes Y_1\otimes Z_0,\quad
C\in X_0\otimes Y_0\otimes Z_1 .
$$
Require the following.

1. The tensor is concise and its projective Lie stabilizer is the line of the simultaneous degree-one projectors modulo scalars.
2. The projective Lie stabilizer of $A$ is zero.
3. The $Z_0$-indexed matrices of $B$ have only scalar strict endomorphisms on $X_0,Y_1$.
4. The $Z_1$ support of $C$ is full.

Compute the infinitesimal triples carrying the tensor into its line by summing the three actions, modulo individual scalar matrices. If this space is a line, a generator has in each mode a representative with two distinct eigenvalues of the prescribed unequal multiplicities. Test a squarefree quadratic minimal polynomial dividing $t^q-t$. To find its roots without factoring, divide the characteristic polynomial by the minimal polynomial to the smaller multiplicity. On valid inputs the gcd of the quotient with $t^q-t$ is linear, giving one root and then the other by division. Check the eigenspaces, block pattern, projector line and remaining conditions explicitly. The unequal dimensions label the two spaces even in small characteristic. Conjugation preserves these labels, so all transporters are block diagonal in the recovered decompositions. The scalar pair-adjoint conclusion follows because such an adjoint, negated on one of the two factors, supplies a Lie triple with a zero third projection. No nonzero direction of the projective line has this property.

## Comparison and counts

Use the fixed-$m$ projective charts of *Fixed numbers of matrix slices over every finite field* on $A$. Its Lie test implies scalar strict endomorphisms, so the charts give a polynomial-size finite algebra of geometric projective matches. Pass to rational projective matches by imposing Frobenius equations. Normalize three representatives so $A$ transports exactly. The now prescribed $Z_0$ action reduces $B$ to ordered comparison, whose linear intertwiner space must be a line on success. Check invertibility and choose one exact pair. Finally $C$ determines the $Z_1$ change uniquely by full support. Check all equalities and invertibility. Linear elimination over a finite product of fields can split at a zero divisor using its multiplication kernel and image, so no individual point extraction is needed.

For each success all other lifts multiply the six block maps by scalars $x_0,x_1,y_0,y_1,z_0,z_1$ satisfying
$$
x_1y_0z_0=x_0y_1z_0=x_0y_0z_1=1.
$$
Indeed the first equation gives precisely the projective anchor freedoms. A change of $z_0$ can be absorbed on $Y_1$ and the remaining freedom on $B$ is one scalar by strictness. Changes of $x_0,y_0$ can be absorbed on $Z_1$. Thus the original normalizations lose no matches. Each projective success contributes $(q-1)^3$ ordinary lifts. For special-linear changes add the three determinant equations, for instance $x_0^b x_1^m$ times the original $X$ determinant equals one. Fixed-size Smith reduction converts these equations to independent powers and consistency tests. For a positive exponent $d$, test $w^{(q-1)/g}=1$ with $g=\gcd(d,q-1)$ and count $g$ roots on success. The tests in the rational point algebra select surviving factors whose dimensions count rational matches. This proves both counting claims.

## Size of the family

Draw $A,B,C$ independently and uniformly on the displayed blocks. The fixed-slice rectangular theorem cited above gives the Lie condition on $A$ with failure $q^{-\Omega_\delta(n)}$ since $h/c<m/2$ eventually. Apply its strict estimate to a sufficiently large fixed number of $Z_0$ slices of $B$ since $b/h$ stays bounded. Full support follows from flattening estimates, or from the conciseness of $A$, full $X_0,Y_1$ supports of $B$ and full $Z_1$ support of $C$, using the disjoint block positions in each flattening.

For a Lie triple preserving the tensor line the diagonal blocks are scalar on the six pieces. Indeed $A$ forces this on its three factors, then strictness on $B$ forces it on the next two and $C$ forces it on the last. Equality of the three sums of scalars leaves exactly the simultaneous grading direction modulo individual mode scalars.

The raising and lowering equations land in disjoint block positions, even in characteristic two. Write $Q$ for maps from degree zero to one. Block $110$ requires
$$
Q_X B+Q_Y A=0.
$$
For fixed $A$ and $Q_X$ of rank $r\ge1$ the probability for fixed maps is at most $q^{-rh^2}$. Choices of $Q_X,Q_Y$ cost at most $q^{nr+ch}$ by rank factorization. Summing gives $q^{-\Omega_\delta(n^2)}$ since $h>c$ with linear gap. If $Q_X=0$, conciseness of $A$ forces $Q_Y=0$ and the $101$ equation gives $Q_Z=0$.

For lowering maps $P$ the equation is
$$
P_X A+P_Y B+P_Z C=0.
$$
For rank $r\ge1$ of $P_Y$, fixing $A,C$ costs probability at most $q^{-bhr}$ per triple, against at most $q^{mb+ch+nr}$ choices. Since $b-c$ grows linearly, the sum is $q^{-\Omega_\delta(n^2)}$. If $P_Y=0$ and $P_Z$ has rank $r\ge1$, expose $C$ last to get at most $q^{mb+nr-bcr}$ for that rank. Finally $P_X A=0$ forces $P_X=0$. These linear tests exclude geometric solutions as well.

Thus the accepted fraction in this distribution is $1-q^{-\Omega_\delta(n)}$. Its ambient block dimension is
$$
mch+bh^2+bc^2=((1-\delta)^2+\delta^2)n^3+O_\delta(n^2).
$$
Choose $\delta$ so the leading coefficient strictly exceeds $1-\varepsilon$. Dividing by the upper bound $q^{3n^2}$ on ordinary orbit size still gives the asserted number of orbits.
