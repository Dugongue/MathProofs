# A square suffices for every nonsimple integral tensor

Fix a scalar multilinear form $T$ on finite free lattices $U_1,\ldots,U_k$, $k\ge2$. In each slot take an unknown list of integral vectors. In the rectangular array
$$
T(x_{1,j_1},\ldots,x_{k,j_k})
$$
prescribe integers at selected positions and ask if the prescriptions can be realized. Call this partial restriction. Each test is one coordinate. There are no linear combinations of observations or named input vectors in the language.

A mode rank is a flattening rank over $\mathbb Q$. A simple tensor is a product of linear forms up to a scalar over $\mathbb Q$. Include zero in the easy case. In a grouped power $T^{\boxtimes n}$ each site takes arbitrary vectors of $U_i^{\otimes n}$.

**Theorem 1.** Simple tensors have decidable partial restriction at every positive power. For every nonsimple tensor it is computably enumerable complete at **every power from two onward**. Already at power one this holds whenever any mode rank is at least three. Two is the best uniform threshold, witnessed by the two-site identity of size two.

In the hard cases one fixed observation format and pattern suffice. Only one prescribed value varies as $cn$ with a fixed nonzero integer $c$ and input $n\ge0$. Hardness persists with rational, real and integral $p$-adic witnesses at every prime, compatible solutions modulo all positive integers, and even for coordinate sections of a single padded special-linear orbit.

For the easy case factor out contents to write the tensor as an integer times primitive integral forms. The scalar is integral by evaluating at vectors giving 1. The factor values are independent integers. Each nonzero constraint bounds its factors to finitely many signed divisors, and variables incident only to zeros can be set to zero. Powers stay simple. Conversely if all mode ranks of a nonzero tensor are one, splitting off factors successively proves simplicity. Mode ranks multiply under grouped products, so a nonsimple tensor has a mode of rank at least four at its square. It remains to prove the one-copy assertion. The last section of this chapter supplies the size-two example.

## A frame makes pins available

Divide each slot by the kernel of its flattening. The quotients are free and all choices lift. Introduce variable copies of the resulting bases and prescribe their entire joint table. Any realizing column maps $P_i$ preserve $T$ jointly and are nonsingular over $\mathbb Q$ by nondegeneracy. They are unimodular. Indeed embed slot $i$ into the integral multilinear forms on the other slots via $T$. Precomposition with the other $P_j$ is integral and acts on the embedded rational space by $P_i^{-1}$. Its restricted eigenvalues are algebraic integers, so $\det P_i^{-1}$ is a rational algebraic integer. Integrality of $P_i$ gives the conclusion.

Normalize all variables by $P_i^{-1}$. Now a fixed vector can be pinned by prescribing its values against every complementary frame tuple. To make fresh constants take fresh variables with those tests. In particular we can freeze slots. In each contraction we may again use the radical-free quotient because every list lifts. Conversely taking identity frames always realizes the intended constants.

## Finding a small contraction

Distinguish a slot $M$ of rank at least three. Contracting the others gives a multilinear function $f(x)\in M^*$ with span of dimension at least three. Work over the rationals. For each other slot $i$ let $L_i(x)$ be the space obtained by varying that slot only. If every generic dimension were one, replacing entries one by one between two generic tuples would preserve the line of the value. This would contradict the span. Here all intermediate tuples may simultaneously be required to satisfy the finitely many open rank and nonvanishing conditions. Proportionality on generic pairs implies it everywhere by polynomial minors.

A dimension at least three gives a two-slot contraction of rank at least three. Otherwise choose $i$ of generic dimension two. If every contraction leaving $M,i,j$ free had mode rank at most two at $M$, varying $j$ would preserve $L_i$ at generic endpoints since both planes lie in one space of dimension at most two. Varying $i$ also preserves it, so successive replacements would give a constant plane, again impossible. We thus have a suitable two- or three-slot contraction. Clear denominators of frozen vectors, which only scales the form.

## The matrix gate

Take Smith bases and three nonzero weights $a,d,b$ with $a\mid d$, $b\mid d$. Pin unused active coordinates to zero by individual basis tests. Put $h=d/a$, $k=d/b$. Pairing $(h,x,y)$ against $(u,v,k)$ gives
$$
d(u+xv+y).
$$
An individual coordinate can be fixed by testing against the opposite basis vector with its weight included in the prescribed value.

For a register use a left vector $(h,z,z)$, imposing equality by orthogonality to $(0,1,-k)$. Its zero tests against $(t,1,0),(t',0,k)$ force $t=t'=-z$. These two right vectors copy $z$ into the second or third coordinate of any new left vector with first coordinate $h$ by a zero test. Dually use a right vector $(w,w,k)$ with equality against $(h,-1,0)$. Left vectors $(h,0,s),(0,1,s')$ orthogonal to it have $s=s'=-w$ and copy $w$ into either of the first two coordinates of right vectors ending in $k$. Tie $w=z$ by pairing a left copy $(h,z,0)$ to zero with a right copy $(w,-1,k)$.

Thus $u+xv+y=0$ is available for arbitrary registers or constants, giving negation, addition and multiplication. The notation above describes forced entries, without identifying scalar coordinates by syntax.

## Exposing planes using only individual tests

Write the remaining three-slot form as $T(u,m,v)$ and $\beta(u,v)=T(u,\cdot,v)$. In the absence of a rank-three matrix contraction there is, interchanging sides if needed, a vector $u$ with $H=\beta(u,V)$ two-dimensional by the generic line argument.

For nonzero $u$ the decomposable tests $T(\cdot,m,v)$ vanishing at $u$ span its annihilator. Indeed if $x$ is killed by all such tests then the bilinear form $T(x,\cdot,\cdot)$ vanishes wherever $T(u,\cdot,\cdot)$ vanishes. Fixing $m$ shows each row of the former is proportional to the corresponding row of the latter and zero on zero rows. Thus the two row maps induce a linear operation on the latter image taking every vector to a multiple of itself. Applying it to sums shows it is scalar. Nondegeneracy gives $x\in\mathbb Q u$.

Extend a basis of the vanishing tests by one decomposable test nonzero at $u$. In the dual primal basis one vector is proportional to $u$. Some other vector $u'$ has $\beta(u',V)$ not contained in $H$. Their plane is cut out by the remaining tests. Choose $v$ with $\beta(u',v)$ outside $H$ and $\beta(u,v)\ne0$ by avoiding two proper subspaces. Repeat the adapted basis construction at $v$ and take another basis vector $v'$ with $\beta(u,v')$ independent of $\beta(u,v)$. These enforceable planes have joint image span at least three. Clear denominators in the tests and choose integral bases of the two saturated plane lattices.

## The three- and four-dimensional matrix spaces

On these planes write the form as $Y^\top M Z$. The middle matrices span either the whole matrix space or a rational hyperplane in size two. Their lattice contains $h$ times every integral matrix in the span for some fixed $h>0$. Pin individual entries by testing on basis vectors. Smith reduction of the single relation by plane basis changes and permutations gives one of the next two cases. In the full case impose the first pattern on the matrices used.

**Triangular case.** Let $M_{12}=0$. Use $Y_a=(a,1)^\top$, $Z_a=(1,a)^\top$. Pin the units by $hE_{21}$ with one opposite basis vector. Tie copies by $h\,\mathrm{diag}(1,-1)$ and a zero test. Use
$$
M=h\begin{pmatrix}u&0\\v&-1\end{pmatrix}.
$$
Initially $u,v$ could be rational. Its zero test on $Y_a,Z_b$ gives $au+v=b$. For multiplication test $(a,b)=(0,0),(1,x),(y,z)$ to obtain $z=xy$. For addition fix $u=1$ and test $(0,x),(y,z)$. Conversely the required $u,v$ are integral.

**Two-term case.** Let $rM_{12}+sM_{21}=0$ with coprime nonzero $r,s$. Pin first coordinates to 1 by $hE_{11}$. A zero test against
$$
h\begin{pmatrix}0&-s\\r&0\end{pmatrix}
$$
forces the two vectors to have form $Y_a=(1,sa)^\top$, $Z_a=(1,ra)^\top$ for one integer $a$. Pin all except the top left in
$$
M=h\begin{pmatrix}-rsx&-s\\r&t\end{pmatrix},\qquad t=0\ \text{or}\ 1.
$$
The zero test on $Y_x,Z_0$ forces the indicated top left. Testing $Y_a,Z_b$ gives $x=a-b+tab$. Subtraction supplies additive arithmetic, and the second choice yields multiplication by subtracting $a-b$. All required matrices lie in the available lattice. In both cases pinning a scalar uses a fixed matrix and an opposite basis vector exposing its coordinate up to a fixed nonzero weight.

## A locally soluble family in a single orbit

By the Davis–Putnam–Robinson–Matiyasevich theorem a fixed integer polynomial $P(n,\mathbf z)$ represents an enumerable complete set of naturals by existential integer zeros, using four squares for natural witnesses. Compile
$$
(2u-1)(3u-1)P(n,\mathbf z)=0.
$$
Neither extra factor vanishes on integers. One test pins the input register to $n$, with every other value fixed. Over $\mathbb Q,\mathbb R$ take $u=1/2$. Over $\mathbb Z_p$ take $u=1/2$ for odd primes and $1/3$ at 2. The forward constructions work over these rings without nonunit division. For matrix lattices take fixed lifts of $h$ times an integral basis of the allowed space and extend linearly. The local assignments give compatible solutions modulo all moduli by the Chinese remainder theorem. Exhaustive search gives the upper bound.

Pad each input lattice by a zero summand with one basis vector per list position. On this fixed padded tensor apply the integral determinant-one shears
$$
(u,z)\longmapsto (u+X_i z,z).
$$
The block on added basis vectors is exactly the restriction above. Conversely arbitrary integral special-linear basis changes give a restriction there by projecting the transformed vectors to the original slots. Thus coordinate sections of a single fixed integral orbit already have the stated complexity. The local witnesses still work. This does not concern full tensor isomorphism.

For any fixed alternating integer prefix ending existentially, the same compilation realizes complete predicates at the corresponding arithmetic level in a game where players prescribe designated cells in multiples of their fixed weights and the last player completes the array. Use a recursive terminal test on the chosen integers, represent it existentially and merge the auxiliaries into the last block. Here the moves are coordinate values, not changes of basis.

## The two-site decision procedure

More generally take a fixed integral matrix of rank two. Smith reduction and rotation on the right write the tests as
$$
\det(u_i,v_j)=c_{ij}
$$
where the left vectors range over $\mathbb Z^2$ and the right vectors over a fixed finite-index sublattice. Remove variables incident only to zeros by setting them to zero. Each remaining vector has positive content dividing every incident nonzero value. Enumerate these finite possibilities. Write a vector of content $h$ as $hg e_1$ for $g\in\mathrm{SL}_2(\mathbb Z)$ by Bézout. Lattice membership is a congruence condition on $g$.

Each test fixes the lower left entry of $g^{-1}g'$ to $d=c_{ij}/(hh')$, rejecting nonintegers. With $S=\begin{pmatrix}1&1\\0&1\end{pmatrix}$ the corresponding subset is $\pm\langle S\rangle$ for $d=0$. Otherwise it is a finite union of double cosets $\langle S\rangle M_a\langle S\rangle$, where $(a,d)^\top$ runs through primitive first columns with $a$ taken modulo $|d|$, and $M_a$ is any determinant-one completion. Left multiplication changes $a$ by multiples of $d$ and right multiplication exhausts completions. These are rational constraints, as are congruence conditions via finite quotient automata. Introduce variables for the relative products. The result follows from decidability of equations with rational constraints in virtually free groups, applied to $\mathrm{SL}_2(\mathbb Z)$, a finite central extension of $C_2*C_3$. See [Diekert and Elder](https://arxiv.org/abs/1701.03297). No polynomial running time is inferred from this enumeration.

