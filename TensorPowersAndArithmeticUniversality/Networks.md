# Shared indices, graph tensors and the W tensor

Use the [partial integral restriction problem and frame lemma](Powers.md). Each test fixes just one coordinate. All reductions below are computable. Completeness means computably enumerable completeness.

## An exact network classification

Take finitely many sites and a multihypergraph on them. A hyperedge $E$ of dimension $q_E$ contributes the diagonal tensor
$$
\sum_{i=1}^{q_E}\bigotimes_{v\in E}e_i.
$$
Multiply these tensors, grouping all factors at each site. Assume edges have at least two vertices, omit dimension-one factors and give isolated sites the scalar unit. Parallel edges are allowed.

**Theorem 2.** Partial integral restriction is decidable exactly when the remaining edges are a matching of ordinary two-site edges of dimension two. This includes the empty matching. Otherwise it is complete.

Indeed the mode rank at site $v$ is the product of incident dimensions. Distinct labels at that site have nonempty disjoint supports on the complementary sites because every edge has another endpoint. Thus any incident dimension at least three or any overlap gives a mode rank at least three, covered by Theorem 1.

For a matching of ordinary edges each prescribed cell is a product of independent two-site dot products and scalar values at isolated sites. For a nonzero cell branch over its finitely many ordered signed factorizations. For a zero cell select a factor required to vanish. Conflicting prescriptions on one factor are discarded. Variables from different factors are independent because their vertex sets are disjoint. It suffices to decide dot products in dimension two, treated below.

If a disjoint edge of size at least three remains, fix every other factor to contribute 1 using the frame. Pin the extra slots on that edge to $(1,1)$, leaving the ternary diagonal. Its arithmetic follows next.

### The two-site decision procedure

More generally take a fixed integral matrix of rank two. Smith reduction and rotation on the right write the tests as
$$
\det(u_i,v_j)=c_{ij}
$$
where the left vectors range over $\mathbb Z^2$ and the right vectors over a fixed finite-index sublattice. Remove variables incident only to zeros by setting them to zero. Each remaining vector has positive content dividing every incident nonzero value. Enumerate these finite possibilities. Write a vector of content $h$ as $hg e_1$ for $g\in\mathrm{SL}_2(\mathbb Z)$ by Bézout. Lattice membership is a congruence condition on $g$.

Each test fixes the lower left entry of $g^{-1}g'$ to $d=c_{ij}/(hh')$, rejecting nonintegers. With $S=\begin{pmatrix}1&1\\0&1\end{pmatrix}$ the corresponding subset is $\pm\langle S\rangle$ for $d=0$. Otherwise it is a finite union of double cosets $\langle S\rangle M_a\langle S\rangle$, where $(a,d)^\top$ runs through primitive first columns with $a$ taken modulo $|d|$, and $M_a$ is any determinant-one completion. Left multiplication changes $a$ by multiples of $d$ and right multiplication exhausts completions. These are rational constraints, as are congruence conditions via finite quotient automata. Introduce variables for the relative products. The result follows from decidability of equations with rational constraints in virtually free groups, applied to $\mathrm{SL}_2(\mathbb Z)$, a finite central extension of $C_2*C_3$. See [Diekert and Elder](https://arxiv.org/abs/1701.03297). No polynomial running time is inferred from this enumeration.

### The ternary diagonal

For $T(X,Y,Z)=X_1Y_1Z_1+X_2Y_2Z_2$ the frame permits individual coordinate pins. Encode $x$ in any slot by $(x,1)$ or $(1,-x)$. Opposite types in different slots can be tied by a zero test with $(1,1)$ in the remaining slot. All six slot-type combinations are connected by these links (a six-cycle), so copies can be made freely. A zero test on $(x,1),(y,1),(1,-z)$ enforces $xy=z$. A fixed value on $(x,1),(1,-z),(1,1)$ enforces a prescribed difference.

To impose $x+y=z$, require
$$
(zx+1)(zy+1)=z^2(xy+1)+1
$$
both at $(x,y,z)$ and at $(x+1,y,z+1)$. These tests use only products and successor. Their residuals are $z(x+y-z)$ and $(z+1)(x+y-z)$, so they suffice over the integers. This proves completeness by integer Diophantine representability. The local-solvability construction of Theorem 1 also applies.

In particular two disjoint shared bits have decidable observations. Sharing their endpoint produces a path with the same two bonds and a complete problem. In both arrangements two bonds of unit length have the same additive two-site cost. The incidence data lost in that scalar cost can change decidability.

## The W tensor admits a different arithmetic

**Theorem 3.** The fixed tensor
$$
W((a,b),(c,d),(e,f))=bce+ade+acf
$$
also has complete partial integral restriction. Its three mode ranks are two. The proof gives a reduction from rational polynomial solvability using integer vectors. For completeness we use [Bhargava and Burungale, Theorem A](https://arxiv.org/pdf/2611.16130#page=2) that $\mathbb Z$ is Diophantine in $\mathbb Q$, together with integer Diophantine representability.

Let $E=(1,0)$. Both coordinates of an input are individually testable by complementary basis vectors. In particular $W((a,b),(c,d),E)=bc+ad$. A denominator register $n$ is $(n,1)$. We can force a register with value $-n$ by a zero test between two registers and $E$. We can therefore copy register values between arbitrary slots using intermediate negations. All following auxiliary vectors may be fresh.

### Integer tests and rational slopes

To force $n$ odd take a register $k=2-n$ using the test with $E$ and right side 2. Require $W((n,1),(k,1),(l,1))=1$. This is $2l+2n-n^2=1$, soluble exactly for odd $n$. To force $n\equiv\pm2\bmod 5$, instead use $k=5-n$ and right side 1 in the triple test. The condition is $5l+5n-n^2=1$.

To obtain the register $n^2$, form $(2n+1,-2)$ by testing it against $(n,1),E$ with value 1, and similarly form $(1-2n,-2)$ using $-n$. The test on those two and $(l,-1)$ with value $-1$ reads
$$
-4l+4n^2-1=-1.
$$
Transfer to $(l,1)$ by a zero test. This constructs the square using no assumption that a product of arbitrary denominators is available.

A vector $(a,b)$ with $a\ne0$ carries the slope $b/a$. With three finite slopes the zero test is exactly vanishing of their sum. Negative and equal copies again use $E$ and intermediate slots. When constructing a sum, require the output vector to be primitive by a fresh test $W(Z,Y,E)=1$ for a fresh unrestricted $Y$. This is possible for every reduced rational representative by Bézout. If the two inputs are finite, an output with first coordinate zero in the sum test would have second coordinate zero too, contradicting primitivity. Thus arbitrary **linear** equations on the slopes of odd registers are available by successive sums, negations and a zero test. The square construction supplies the square slope $1/n^2$ for every such register.

### A scale that cannot vanish

Use two odd registers $n,m$ with $n\equiv\pm2\bmod5$. Form $(m,-1)$ by an equality test against $(m,1),E$. Impose
$$
W((n,1),(m,-1),(k,t))=(m-n)k+nmt=1.
$$
This is possible exactly when $n,m$ are coprime, since a common prime divisor of $m-n$ and $nm$ is exactly a common prime divisor of $n,m$. They cannot be equal because $n$ cannot be a unit. Thus $1/n-1/m$ is a nonzero finite slope difference.

### Encoding all rational systems

Replace a rational polynomial system by arithmetic gates and homogenize to a homogeneous quadratic system in variables $x_i$ and a scale $h\ne0$. For example $xy=z$ becomes $xy=zh$, and addition is homogenized by multiplication by $h$. Include $h$ in the list of variables. Solutions over $\mathbb Q$ correspond to homogeneous solutions with nonzero scale.

Use an odd reciprocal $q_0$ and odd reciprocals $q_i$, interpreting $X_i=q_i-q_0$. For each needed product introduce one more odd reciprocal $q_{ij}$ with
$$
q_{ij}=q_i+q_j-q_0.
$$
Then
$$
2X_iX_j=q_{ij}^2-q_i^2-q_j^2+q_0^2.
$$
The homogeneous equations are therefore linear slope tests on the constructed squares. Require $X_h=1/n-1/m$ with the nonvanishing construction above. Any realization gives a rational solution by division by $X_h$.

The converse needs simultaneous divisibility. Clear denominators of a homogeneous solution and scale the entire integer tuple first by 10, then by the product of the distinct prime divisors of the resulting $|h|$. The latter scaling introduces no new prime divisor of $h$. All $x_i$ are even and divisible by every prime dividing $h$. Thus
$$
1,\qquad 1+x_i,\qquad 1+x_i+x_j
$$
are odd nonzero integers coprime to $h$. Let $N$ be the positive product of their absolute values. Choose $n$ an odd multiple of $N$ congruent to 2 modulo 5 and coprime to $h$. This is possible since $5\mid h$ and $N$ is coprime to $h$. For instance choose the multiplier modulo each prime dividing $h$, making $n$ congruent to 1 at every such prime except 5. Put $m=n+h$ and $D=nm$. Then $m$ is odd and coprime to $n$, and
$$
q_0=1/D,\qquad q_i=(1+x_i)/D,\qquad q_{ij}=(1+x_i+x_j)/D
$$
are all reciprocals of odd integers, allowing negative denominators. Their differences give $X_i=x_i/D$ and $X_h=h/D=1/n-1/m$. All square and linear tests pass. This proves the converse and Theorem 3.

This result treats the displayed integral W tensor. No classification of all integral forms of binary multilinear tensors under rational basis changes is implied.
