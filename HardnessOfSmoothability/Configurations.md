# Smoothings and diagonal extensions

Use complex bilinear forms. Write $N=\dim E$, take $d\ge5$, and put $L=N+d+2$. For independent symmetric forms $Q_0,\ldots,Q_d$ on $E$ define a unital algebra

$$
A(Q)=\mathbb C\oplus E\oplus\mathbb C^{d+1},
\qquad xy=(Q_0(x,y),\ldots,Q_d(x,y))\quad(x,y\in E).
$$

The last summand kills the radical. Assume $Q_0$ nondegenerate and define $A_i$ by $Q_0(A_i x,y)=Q_i(x,y)$ for $1\le i\le d$. Complex limits suffice since the orbit of the split algebra is constructible.

## Affine configurations

The algebra is smoothable if and only if the forms are a limit of lists

$$
Q_i=X\operatorname{diag}(w_i)X^t,\qquad
w_0,\ldots,w_d\text{ a basis of }\ker\binom{\mathbf1^t}{X},
$$

where the $L$ columns of $X$ are distinct points affinely spanning $\mathbb C^N$ and quadratics together with affine functions interpolate all functions on them.

Indeed, in a smoothing take a basis of $E$ as generators, lifted to the nearby split algebras. The unit, these generators and $d+1$ chosen quadratic monomials are a basis at the special fibre and hence nearby. The values of the generators at the split points give $X$. Functionals killing the affine part and dual to the chosen quadratic complement, followed by a fixed basis change to match the given output coordinates, give the weights. Products in this basis converge.

Conversely filter the point algebra by polynomial degree. Its associated graded algebra has precisely these products by evaluation against the weights. Multiply the affine generators by $t$ and the quadratic basis elements by $t^2$ and take structure constants in this basis as $t$ tends to zero. Closedness gives the limit assertion.

## Keeping the constant vector

Take every entry of $w_0$ nonzero. This is permissible by density. Full-row-rank affine matrices with first row ones form an irreducible open parameter space, and choices of kernel bases form a locally trivial frame bundle there. Each coordinate can be nonzero on a relation since generically deleting any point leaves affine span unchanged. Interpolation and nondegeneracy of $Q_0$ are open.

Equip $\mathbb C^L$ with the diagonal form of weights $w_0$. Let $h=\mathbf1$ and let $D_i$ be diagonal with entries $w_i/w_0$ taken coordinatewise. Put $e_i=D_i h$. Then

$$
(h,h)=(h,e_i)=0,\qquad G_{ij}=(e_i,e_j).
$$

The rows of $X$ identify $E$ with $\langle h,e_1,\ldots,e_d\rangle^\perp/\langle h\rangle$. Indeed the rows are orthogonal to these vectors and independent modulo $h$, and dimensions agree. The induced form is $Q_0$. Thus the orthogonal complement before quotient has radical exactly $\mathbb C h$, so its perpendicular has the same radical and $G$ is invertible. Pairing lifts after applying $D_i$ induces $Q_i$, independently of adding multiples of $h$ to either lift. When $Q_0$ varies towards a nondegenerate limit we can identify forms by changes tending to the identity using a local square root of the relative self-adjoint operator.

Conversely suppose the ambient form is nondegenerate, the $D_i$ are diagonal in a common orthogonal basis, $h$ has all coordinates nonzero, the displayed orthogonality conditions hold and $G$ is invertible. Divide the coordinates of lifts of a quotient basis componentwise by those of $h$ to obtain the rows of $X$. Use as $w_0$ the diagonal form entries times the squares of the coordinates of $h$, and as $w_i$ their products with the entries of $D_i$. The affine matrix has full row rank and these weights are a basis of its kernel. If the induced forms are independent, quadratic evaluation surjects modulo affine functions by duality. This implies distinctness as well as interpolation. The algebra of the induced forms is therefore smoothable.

## Normal form

Write $F$ for the span of the $e_i$ with metric $G$. Choose an isotropic $f$ perpendicular to $F$ with $(h,f)=1$, subtracting a multiple of $h$ to annul its norm. Lift $E$ perpendicular to $h,f,F$. Relative to this splitting the commuting self-adjoint operators have the form

$$
\begin{aligned}
D_i h &=e_i,\\
D_i e_j &= B_{ij}+H_{ij}+G_{ij}f+b_{ij}h,\\
D_i x &= A_i x+B_i^*x+(r_i,x)h\qquad(x\in E),\\
D_i f &= r_i+b_i+c_i h .
\end{aligned}
$$

Here $B_i:F\to E$ sends $e_j$ to $B_{ij}$, star means adjoint, $r_i\in E$, and $H_{ij},b_i\in F$. The arrays $B_{ij},b_{ij}=(b_i,e_j)$ are symmetric, and $(H_{ij},e_k)$ is fully symmetric by commutation on $h$ and self-adjointness.

Replacing $f$ by $f+v-(v,v)h/2$ for $v\in E$ changes the lifts of $x$ to $x-(x,v)h$. Hence the new $B_{ij}$ in quotient coordinates is $B_{ij}-G_{ij}v$. Choose $v$ uniquely to obtain

$$
\sum_{ij}G^{ij} B_{ij}=0,
$$

where superscripts denote inverse entries. Scaling $h,e_i$ together by $a\ne0$ and $f$ by $a^{-1}$ multiplies $G$ by $a^2$ and $B$ by $a$. This freedom will be used in recovery.