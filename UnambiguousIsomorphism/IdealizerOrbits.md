# Idealizer units in unambiguous tensor comparison

We enlarge the conditional orbit criterion by dividing out a normal group of known symmetries before counting the number of fibers. A single resulting class can contain exponentially many vectors even after all translations in the pinned space are removed.

Fix $F=\mathbb F_q$ of characteristic $p$ and write $k=\mathbb F_p$. Use explicit tensors $T:X\times Y\to Z$ in ordered bases, with dimensions included in unary. Isomorphisms are invertible triples with $T'(ax,by)=cT(x,y)$. Define

$$
M=\{T(-,y):y\in Y\},\qquad L=\{u\in\operatorname{End}_F(X):Mu\subseteq M\}.
$$

Let $K$ be the image on $X$ of the automorphism group of $T$. For the standard basis $e_1,\ldots,e_n$ of $X$ put

$$
W_i=\operatorname{span}_F(e_1,\ldots,e_{i-1}),\quad
K_i=K_{(W_i)},\quad N_i=(L^\times)_{(W_i)},\quad O_i=K_i e_i.
$$

Parentheses designate pointwise stabilizers. An isomorphism gives $M'a=cM$, hence $a L a^{-1}=L'$. Also $L^\times\le K$. Indeed for $u\in L^\times$ the action $m\mapsto m u^{-1}$ on $M$ lifts to an invertible map of $Y$ through the surjection $Y\to M$, by taking a linear section and acting identically on the kernel. This gives the second map with third map the identity. In particular $N_i\trianglelefteq K_i$.

Let $r_i$ be the number of $N_i$-orbits in the image of $O_i$ in $X/W_i$.

**Theorem.** Fix a polynomial $P$ and any deterministic polynomial-time upper bounds $U_i(T)\ge |O_i|$. If $s$ denotes the length of $T$, the language

$$
\{(T,T'):T\cong T',\quad r_i\le P(s),\quad U_i(T)<2|O_i|\text{ for every }i\}
$$

belongs to UP. The corresponding source predicate also belongs to UP. This gives unambiguous isomorphism on this promise, with no assertion that every tensor satisfies it.

The proof uses just the three properties of $L$ established above, namely deterministic availability as a unital algebra, inclusion of its unit group in $K$, and conjugation under isomorphisms. Thus one can also use any other deterministic algebra rule with these properties. Taking scalar matrices recovers the conditional orbit criterion up to a bounded difference at the first level.

## A finite algebra fact

We work with finite-dimensional unital $k$-algebras and explicitly represented left modules. Given such an algebra $A$ with radical $J$, write

$$
A/J=\prod_j M_{a_j}(E_j).
$$

Here $E_j$ are finite extensions of $k$. The radical and simple summands are available in polynomial time by [Rónyai](https://doi.org/10.1016/S0747-7171(08)80017-X). For deterministic primitive idempotents at fixed characteristic see [Chistov, Ivanyos and Karpinski, Section 4](https://theory.cs.uni-bonn.de/marek/publications/85169-cs.pdf#page=14). In a simple summand $B$, a primitive idempotent $e$ yields the field $eBe$ and identifies $B$ with the full matrix algebra on the right $eBe$-space $Be$ by left multiplication. Bases and the inverse of this identification use linear algebra. In particular

$$
|A^\times|=|J|\prod_j\prod_{h=0}^{a_j-1}(|E_j|^{a_j}-|E_j|^h).
$$

Every lift of a unit modulo $J$ is a unit by nilpotence of $J$.

For vectors $v,w$ in a module,
$$
A^\times v=A^\times w\quad\Longleftrightarrow\quad Av=Aw.
$$
Moreover from $Av$ alone one can select deterministically a generator of $Av$, and given two generators one can find a unit carrying one to the other, all in polynomial time.

To see this put $U=Av$. In $U/JU$ the module for each matrix summand consists of $b_j$ copies of its natural column module. These coordinates are obtained by choosing a basis in the image of the first diagonal matrix unit over $E_j$ and transporting it by the other matrix units. The image of a generator in this summand is a matrix of $b_j$ independent columns of height $a_j$, since arbitrary left multiplication must produce every matrix of this format. Conversely independence suffices for generation modulo $J$, hence in $U$ by nilpotence. Choosing the first $b_j$ standard columns and lifting yields a generator. Two such generating tuples are related by invertible matrices over the respective fields by extending independent lists to bases. Lift these matrices to a unit $u$ of $A$. For generators $v,w$ related this way, $w-uv\in JU=Jv$. Solve $rv=w-uv$ with $r\in J$. Then $u+r$ is the required unit.

Use fixed deterministic choices throughout. In particular present subspaces by reduced row echelon bases before performing any dependent choices. The chosen generator depends on $A$ and $U$, never on the generator originally used to specify $U$.

## Encoding an orbit modulo translations

Fix a level and abbreviate $W=W_i$, $N=N_i$. For any $k$-subspace $D\le W$ consider

$$
A=\{(u,t)\in L\times k : uw=tw\ \text{for all }w\in W\}.
$$

This is a unital $k$-algebra acting on $(X/D)\oplus k$ by its two coordinates. It handles $W=0$ too. Its units map onto $N$ by $(u,t)\mapsto t^{-1}u$. The orbit $N x+D$ is encoded by the cyclic submodule

$$
A(x+D,1)\subseteq (X/D)\oplus k.
$$

In fact the unit orbit intersects the hyperplane with last coordinate one precisely in the requested quotient orbit. A deterministic representative of $N x+D$ follows by taking a generator of the cyclic module, scaling its nonzero last coordinate to one and using a fixed linear section of $X\to X/D$. The algebra fact gives $u\in N$ carrying $x$ to any requested point of this orbit modulo $D$.

The number of distinct cosets of $D$ making up this orbit is
$$
m_D(x)=\frac{|A^\times|}{|A(x;D)^\times|},\qquad
A(x;D)=\{(u,t)\in A : ux-tx\in D\}.
$$
Indeed this unital subalgebra cuts out exactly the units fixing $x+D$ under the map to $N$. Closure under multiplication uses $uD\subseteq D$, and the inverse of a unit lying in the subalgebra belongs to it by finiteness. In particular we can compute $m_W(e_i)$, even when it is exponential.

## The certificate

As in the conditional orbit criterion, put
$$
D_i=\{d\in W_i:e_i+d\in O_i\}.
$$
This is an additive subgroup because the stabilizer in $K_i$ of $e_i+W_i$ acts on that coset by translations. For each $x\in O_i$ the fiber of $O_i$ above $x+W_i$ is exactly $x+D_i$, by applying any transporter of $e_i$ to $x$. Since $N_i$ is normal in $K_i$, the $N_i$-orbits in $O_i$ modulo $W_i$ have the same size $m_{W_i}(e_i)$. Each such orbit accounts for one set $N_i x+D_i$ of size $m_{W_i}(e_i)|D_i|$ inside $O_i$. In particular $m_{D_i}(e_i)=m_{W_i}(e_i)$.

A specified projected transporter $a$ can be checked in polynomial time. Require invertibility and test simultaneous equivalence of the tuples $T(e_j,-)$ and $T'(ae_j,-)$. Encode the slices as endomorphisms of $Y\oplus Z$ from the first summand to the second, together with the two summand projections. Intertwining these tuples is exactly the remaining condition on $b,c$. Use the deterministic module isomorphism theorem of [Brooksbank and Luks](https://ix.cs.uoregon.edu/~luks/ModIso.pdf).

Verify the levels in descending order, starting with $K_{n+1}=1$. Suppose inductively that $K_{i+1}$ is generated by $N_{i+1}$ together with all the deeper recorded lifts. At the current level guess the following.

1. A $k$-space $D\le W_i$ in reduced row echelon form, and a lift $t_d\in K_i$ of $e_i\mapsto e_i+d$ for every basis row $d$.
2. A sorted list of at most $P(s)$ representatives $x$ of sets $N_i x+D$, each selected by the preceding cyclic-module rule. Require them to lie in distinct $N_i$-orbits modulo $W_i$. Supply a lift $g_x\in K_i$ of $e_i\mapsto x$ for each.

Use the one-mode test and the pins to check every lift. Require $m_D(e_i)=m_{W_i}(e_i)$. This and the actual lifts give $m_D(x)=m_{W_i}(e_i)$ for each listed $x$, since all of $K_i$ normalizes $N_i$ and fixes $W_i$ pointwise.

Let $S$ be the union of the listed $N_i x+D$, and let $H$ be generated by $N_i$, all current lifts, and all deeper lifts. Check $e_i\in S$. For each current or deeper lift check that each listed representative maps into $S$. Cyclic-module equality decides membership. Each such lift normalizes $N_i$ and fixes $D$ pointwise, so these checks give stability of all of $S$. The group $N_i$ itself preserves $S$ by definition.

Every point of $S$ is reached by $H$. For $u x+d'$ with $u\in N_i$ and $d'\in D$, express $d'$ in the basis of $D$. Let $t$ be the corresponding ordered product of powers of the $t_d$. Then $u g_x t$ sends $e_i$ to $ux+d'$. This also gives a polynomial procedure to produce the lift for a specified point by the cyclic-module procedure. Thus $He_i=S$. Since $N_{i+1}\le N_i$, the stabilizer of $e_i$ in $H$ equals $K_{i+1}$. If $r$ representatives were supplied, require
$$
U_i(T)<2r\,m_{W_i}(e_i)|D|=2|S|.
$$
It follows that $[K_i:H]=|O_i|/|S|<2$. Consequently $S=O_i$ and $H=K_i$. The equality of the two $m$ values ensures that over each occupied $W_i$-coset there is exactly one $D$-coset in $S$. In particular $D=D_i$. Thus the spaces and representative lists are forced.

## Unique choices of the lifts

Consider a projected comparison $h$ to the same or another tensor, and the coset $hK_j$. To fix its next column, use the target space with pins $hW_j$, the target algebra $L'$ and translations $hD_j$. Conjugation carries $N_j$ to $(L'^\times)_{(hW_j)}$. The possible columns $hO_j$ are therefore a disjoint union of sets of the kind already encoded, one for each level-$j$ representative. Select the least among their deterministic representatives in a fixed vector order. Pull this choice back by $h^{-1}$ and obtain a lift $r\in K_j$ by the procedure above. The remaining coset is $hrK_{j+1}$.

Every choice of column is determined by the coset. In particular $hW_j$ and $hD_j$ depend only on the already fixed columns, and the representative rule in the target depends only on the class and target coordinates. No equivariance of individual cyclic generators is needed. Repetition gives a single canonical member of $hK_j$.

At level $i$ normalize every lift by this rule with $j=i+1$, using only the already verified deeper records. The lifts having a prescribed image of $e_i$ in $K_i$ form one such coset. Finally guess one projected comparison to $T'$, verify it, and require that it equal the canonical member with $j=1$. All projected comparisons form a single coset if nonempty.

This proves uniqueness, with fixed list lengths where determined and canonical delimiters throughout. The actual records pass every check under the stated source condition. Conversely the index checks force precisely those source bounds. The length and verification time are polynomial since no enumeration inside an idealizer orbit is needed. Omitting the final comparison gives the source assertion.

## Example with moving matrix blocks

Take $X=Z=\bigoplus_{j=1}^m F^b$, with the bases ordered by blocks, and let $Y$ be the algebra of block diagonal matrices with arbitrary $b$ by $b$ entries. Set $T(x,A)=Ax$. Here $L=Y$, as $Y$ contains the identity. Every projected automorphism permutes the blocks by normalizing $L$ and hence permuting its primitive central idempotents. Conversely all block permutations and internal invertible maps occur by conjugating $A$ and acting simultaneously on $X,Z$.

For an upper-bound rule available on any source, use the direct summands of $X$ given by the primitive central idempotents of $L$. They are available by decomposition of the commutative center, lifting its idempotents across its nilpotent radical by sufficiently large $p$-powers. If $e_i$ lies in one such summand $B$ and $B\cap W_i\ne0$, use $|B|-|B\cap W_i|$, since every element of $K_i$ fixes a nonzero vector of $B$. If $B\cap W_i=0$, sum $|B'|-1$ over the summands $B'$ of the same dimension with $B'\cap W_i=0$. If $e_i$ does not lie in any single summand, use $q^n-q^{i-1}$.

In the example these bounds are exact. For the first basis vector of an untouched block all nonzero vectors in any untouched block are possible, and each such block gives just one $N_i$-orbit modulo $W_i$. Inside a partially pinned block all vectors outside the pinned subspace are possible in that block and give one orbit modulo $W_i$. Thus $r_i\le m$ at all levels, although there are already $m(q^b-1)$ distinct vectors in the first orbit, and the block permutation group is unrestricted. This illustrates why the number of classes can be much smaller than the number of projected images. The theorem does not require a block decomposition as part of the input.
