# One varying tensor entry and the number of restriction classes

[Ganz](https://hexagonmath.org/2612.03148v1) uses a single entry to control rank and subrank over subrings of the rationals. We ask for an integral restriction to a fixed tensor and count the actual maps modulo change of target coordinates preserving that tensor. The key is a bijection without a multiplicity factor from the choice of bases. It allows finite-fold Diophantine representations to give finite sets of classes even over rings with infinitely many units.

## Conventions

Let $R$ be a commutative domain with identity. Display a tensor by its linearly independent matrix slices, writing $S$ for the matrix with these slices as columns after vectorization. For a second tensor $T$ of the same first two dimensions, a restriction is a triple satisfying

$$
P S(Hv) Q=T(v)\qquad\text{for all }v .
$$

Here $P,Q$ are arbitrary square matrices, $H$ is an arbitrary linear map from the target slice coordinates to the source slice coordinates, and $S(u),T(v)$ denote the corresponding combinations of slices as matrices. All three legs are free. We identify restrictions under postcomposition by invertible triples preserving $T$, acting by $(P,Q,H)\mapsto (UP,QV,HL)$ when $U T(Lv)V=T(v)$. The source coordinates are fixed.

## Theorem 1. Exact classification with one variable entry

Given any finite system of polynomial equations over $R$ in $t,x_1,\ldots,x_r$, there are tensors $S_t,T$ with the following properties.

* Exactly one entry of $S_t$ is the parameter $t$. Everything else, including $T$, is fixed.
* All three flattenings of both tensors have full row rank with the singled-out leg indexing the rows, even after any specialization to a field.
* For each $t$ the classes of restrictions $S_t\to T$ are in bijection with the solutions $x\in R^r$. This classification persists over every domain receiving a homomorphism from $R$.

**Encoding the equations.** Introduce an input $p$ for the parameter, a separate input $h=1$, and a variable for every gate evaluating the polynomials with $p$ in place of $t$. For each multiplication gate use two fresh copies of its operands, equated to the originals by linear equations. Thus the equations for variables $z_1,\ldots,z_d$ consist of affine linear equations and multiplication equations $z_i z_j=z_k$ with distinct ordered pairs $(i,j)$, plus $z_p z_h=t$, writing $p,h$ also for their indices. We impose the linear equations, including the final tests for zero, by a further device. Replace each $\ell(z)=0$ by $z_a z_b=0$ with fresh $z_a=\ell(z), z_b=1$. Here only the tests for zero need replacement. All remaining affine linear assignments introduce a fresh output and are ordered so their inputs precede them. All new variables are uniquely determined in a solution, including the input $z_p=t$.

Use a $(d+1)$-square block $A$ indexed from zero. Write $c=A_{00}$. Require

$$
A_{0i}=A_{i0}=u_i\quad(i>0).
$$

Impose the ordered affine linear assignments on the $u_i$ with constants multiplied by $c$. For each multiplication equation impose $A_{ij}=u_k$, for each product test impose $A_{ab}=0$, and impose $A_{ph}=tc$. These are the only constraints inside the positive-by-positive block. They leave free coordinates $c$, the $u_i$ without linear assignments, and the unused positive-by-positive entries. In particular, $u_k$ for a multiplication output is a free coordinate before imposing rank. With $c=1$, rank one means exactly $A=(1,u)(1,u)^{\mathsf T}$ using a column vector. Its entries give precisely all the gate equations.

**The two slice spaces.** Enlarge the coordinate module $D=R^{d+1}$ by two individual coordinates $f,g$. Write $B=D\oplus Rf$ and put

$$
J=\{fv^{\mathsf T}+wf^{\mathsf T}\mid v,w\in B\}.
$$

Vectors named by coordinates are the corresponding basis vectors. The source slice space consists of

$$
A+J+cgg^{\mathsf T},
$$

meaning all such matrices with $A$ as above and arbitrary element of $J$. Take slices corresponding to the free coordinates, including the matrix units spanning $J$ without duplicating $ff^{\mathsf T}$. This gives a split injection, with $t$ appearing only at position $(p,h)$ in the $c$ slice. For the target take the matrix units of $J$ and the slice $E=e_0e_0^{\mathsf T}+gg^{\mathsf T}$. Denote its span by $W$. Both spaces have independent displayed bases after reduction to any field. Both have full column and row support by $J$ and the nonzero marker entry at $(g,g)$. This proves the flattening assertion.

**Recovering a solution.** The target slices have columns and rows spanning the full respective modules. Thus $P$ and $Q$ are invertible even over $R$, since each is square and has a one-sided inverse. Put $X=P^{-1}$ and $Y=Q^{-\mathsf T}$. The restriction amounts to

$$
XWY^{\mathsf T}\subseteq \operatorname{im}S_t .
$$

Indeed $H$ is uniquely determined by this inclusion. The submodule on the left is a complete invariant of the restriction class. Equality for two pairs implies that $U=P'P^{-1}$ and $V=Q^{-1}Q'$ take $W$ onto itself by left and right multiplication. Taking $L$ to undo this action in the target slice basis yields the required postcomposition, by uniqueness of $H$. The converse follows directly.

Every rank-one source matrix has zero $g$ row and column. Otherwise $c\ne0$ and its minor on $0,g$ has determinant $c^2$. The transformed matrix units of $J$ therefore force $XB=YB=B$, since their columns and rows span these images over the fraction field and the two matrices are invertible over $R$ with block triangular form. Consequently the induced scalars on the quotient by $B$ are units.

Further, $Xf$ lies in $Rf$. Indeed $(Xf)b^{\mathsf T}$ belongs to the source for every $b\in B$. Taking $b=e_0$ forces all positive-index components of $Xf$ to vanish by symmetry of row and column zero inside $A$, and $b=e_1$ forces its zero component to vanish. The transposed argument applies to $Yf$. Both multiples are units by invertibility, so $XJY^{\mathsf T}=J$.

In the transformed $E$ the terms involving $g$ come only from $(Xg)(Yg)^{\mathsf T}$. The two quotient scalars are units, so vanishing of the cross entries forces both vectors to be unit multiples of $g$. Thus the transformed $E$ has unit marker $c$. Divide by that unit and subtract its $J$ part. What remains is

$$
(1,u)(1,u)^{\mathsf T}+gg^{\mathsf T}
$$

because the data block has rank one and normalized entry $A_{00}=1$. This representative is unique in the transformed submodule with marker one and zero $J$ part. Conversely any solution gives exactly this submodule by taking $X=Y$ the shear sending $e_0$ to $(1,u)$ and fixing every other basis vector. These constructions are inverse at the level of classes. ∎

## Theorem 2. Arbitrary spectra with finite class sets and everywhere local success

Fix the ring of integers $R$ of a totally real number field. For every computably enumerable set $C\subseteq\mathbb N$ there is a pair as in Theorem 1 such that for every $n\in\mathbb N$ the set of integral restriction classes is finite, and nonempty precisely when $n\in C$. At every parameter the restriction exists over every commutative local $R$-algebra and over every finite commutative $R$-algebra, including those with nilpotents.

**Arithmetic input.** We use the finite-fold representation theorem of Truth Mines, contribution 404, *Prove finite-fold Diophantine representation over all totally real integer rings*, merged 14 December 2026, theorem $\texttt{finite\_fold}$. For a computably enumerable relation on tuples in $R$, expressed using integral basis coordinates, a polynomial over $R$ represents it by existential zeros with only finitely many witness tuples for each input. We use this theorem as an external input. We need neither uniqueness nor a uniform multiplicity bound.

**Proof.** The relation that $t$ is the ordinary integer image of a member of $C$ is computably enumerable in integral coordinates. Let $F(t,w)$ represent it by the arithmetic input. Add variables $b,s$ and impose

$$
b^2=b,\quad (1-b)s=0,\quad b(2s-1)(3s-1)=0,\quad
bw=0,\quad (1-b)F(t,w)=0 .
$$

Over $R$ neither two nor three is a unit, since their inverses are rational nonintegers. Hence $b=0$ and $s=0$, preserving exactly the original fibers. Over a local algebra one of two and three is a unit. Take $b=1$, its corresponding reciprocal for $s$, and $w=0$. The shear construction of Theorem 1 only uses polynomial operations on such a solution and works over arbitrary commutative algebras. A finite commutative algebra is a product of local rings by the Artinian decomposition, so the same conclusion holds there. ∎

Taking a many-one complete computably enumerable set gives an undecidable integral restriction problem even with this local promise and finiteness promise simultaneously. In particular, there is one family with the very same promises into which all computably enumerable membership questions reduce by changing only the parameter.

## Theorem 3. Finite class counts growing beyond every computable function

Over the same $R$ one pair as in Theorem 1 has at least one and only finitely many integral classes at every natural parameter $n$, yet the class count eventually exceeds each total computable function of $n$. Even the number of different normalized representatives reduced modulo a suitable parameter-dependent ordinary integer has this growth. No computability of the separating modulus is asserted.

**Proof.** Fix an effective enumeration $\varphi_e$ of the partial computable functions from natural numbers to natural numbers. Consider the relation on ordinary nonnegative integers

$$
D(n,y)\quad\Longleftrightarrow\quad
y=0\ \text{or}\ \exists e\le n\ \bigl(\varphi_e(n)\text{ halts with output at least } y\bigr).
$$

This relation, viewed inside $R^2$, is computably enumerable by running the finitely many processes in parallel. Each section is finite and nonempty. For a total function of index $e$, every $n\ge e$ gives at least $1+\varphi_e(n)$ distinct values of $y$.

Apply the finite-fold theorem to this two-input relation and regard $y$ as an additional unknown. A finite union of finite witness sets is finite. Distinct $y$ give distinct solutions and therefore different classes in Theorem 1. Their values occur as actual entries of the unique normalized representatives because $y$ is an input coordinate. Reduction modulo any ordinary integer larger than every $y$ in the section and larger than one separates these values, since $R\cap\mathbb Q=\mathbb Z$. This proves both claims. ∎

There is also a height consequence independent of the choice of representatives. In a fixed integral basis, measure the size of a triple by the maximum absolute coefficient among all its entries. For each $n$ take the smallest bound sufficient to exhibit one triple from every class. This bound eventually exceeds every total computable function. Indeed a box of radius $B$ contains at most $(2B+1)^a$ triples for a fixed integer $a$, and Theorem 3 applies to this function of any proposed computable radius.

## Theorem 4. Smooth moduli of restrictions with arbitrary integral spectra

The classification in Theorem 1 is natural on **all** commutative $R$-algebras, including nonreduced ones. In particular, for any affine scheme of finite presentation over $R[t]$, this construction represents its functor of points by the functor of restriction classes. The scheme of actual triples is a product of that scheme with the target stabilizer group scheme over the base.

Over a totally real integer ring one can therefore prescribe an arbitrary computably enumerable subset of $R$ as the parameter set admitting integral restrictions while retaining all the following properties simultaneously.

* Only one source entry varies and the target is fixed.
* The class scheme is smooth over the parameter line with geometrically integral fibers. Every integral parameter has finitely many integral classes.
* At each integral parameter the generic fiber of the class scheme is rational, with only constant geometric units, trivial geometric Picard group and constant Brauer group. There are local integral classes at every finite place and real classes at every infinite place, including when there is no integral restriction.

**Proof.** Let $A'$ be any test algebra. Invertibility of $P,Q$ and the submodule description still hold by the spanning and split injection arguments. Reduce modulo each maximal ideal. The field proof gives preservation of $B$ there. Hence the square $B$-by-$B$ blocks of $X,Y$ have unit determinants over $A'$, and the $g,g$ entries are units as well. Directly lifting the rank-one minor argument could leave square-zero errors. Instead use the zero mixed entries in row and column $g$.

For every $b\in B$ the matrix $(Xf)(Yb)^{\mathsf T}$ has vanishing mixed entries. Its column at $g$ restricted to $B$ is the $B$ projection of $Xf$ multiplied by the $g$ coordinate of $Yb$. This projection is unimodular as a column of an invertible block. Hence $Yb$ lies in $B$. Apply the same argument with $(Xb)(Yf)^{\mathsf T}$ to get $Xb\in B$. Thus $XB=YB=B$ exactly. The symmetry equations forcing preservation of $Rf$ now work unchanged. Removing the mixed entries of the transformed $E$ uses only units. After normalization the data block is an outer product with upper left entry one, so every entry is the product of its corresponding first column and first row entries. This proves the gate equations over $A'$ itself.

All operations commute with base change, and the explicit shear gives a natural section. The stabilizer acts freely because the first two components of a triple are invertible and the action on the independent target slices then determines the third component uniquely. It acts transitively over each class by the submodule argument. Thus the section and the action give a natural product decomposition on points of every algebra, hence an isomorphism of schemes. Finally apply this construction to the equation in [Smooth integral models, Theorem 1](Geometry.md) with one parameter. ∎
