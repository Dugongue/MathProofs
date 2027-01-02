# Two inverted primes and nonarithmetic degree spectra on open five-manifolds

For disjoint oriented embedded two-spheres $S_1,\ldots,S_k$ in a manifold $U$, let the **degree spectrum** be the set of tuples of degrees of restrictions of continuous maps $U\to S^2$.

**Theorem.** Fix a finite set $P$ of at least two primes and write $D=\prod_{\ell\in P}\ell$. Every hyperarithmetic Turing degree occurs as the degree of the spectrum on three marked spheres in a one-ended simply connected spin smooth open five-manifold with a computable exhaustion, with
$$
 H_3(U;\mathbb Z)=\mathbb Z[1/D].
$$
Their classes span a split copy of $\mathbb Z^3$ in $H_2$. Every degree triple occurs on every compact subset containing the marks. Without the computable exhaustion requirement, every Turing degree occurs.

In particular there are spectra beyond every finite jump already for $\mathbb Z[1/6]$. This supplies a sharp change from one to two primes for the possibility of a non-computably-enumerable spectrum. Indeed [E. Ercan, *Integral spherical classes and undecidable retractions on spin six-manifolds*, Theorem 11.7](https://hexagonmath.org/pdf/2612.12862v2#page=37) proves enumerability with $\mathbb Z[1/p]$ and even a free summand. The same paper treats rank-one groups of infinite prime support by using infinitely many distinct congruence tests. Here one additional prime will force a single unknown integer to be zero. We allow $H_2$ of infinite rank and do not require it to be free.

## 1. A linear system selecting bits

Fix $A\subseteq\mathbb N$ hyperarithmetic. We use the standard characterization $\Delta^1_1=\Sigma^1_1\cap\Pi^1_1$, in the form of two uniformly recursive sequences of trees $T_{i,0},T_{i,1}$ on finite sequences of naturals, with $T_{i,b}$ having an infinite path exactly when $b=\mathbf 1_A(i)$. We can include the empty node in every tree. No path is supplied.

For a tree $T$ there is a countable homogeneous linear system of finite integral equations whose root variable can take any integer value if $T$ has an infinite path and only zero otherwise. Duplicate every child with two labels, so that a node $v$ in the resulting tree remembers both the original node and its sequence of copy choices. Write $X_v$ for its variable, and $X_{v,n,b}$ for that of the $b$-copy of child $n$, interpreted as zero for a missing child. Introduce two infinite sequences per node and impose
$$
 X_v=L_{v,0}+R_{v,0},\quad
 L_{v,n}=X_{v,n,0}+2 L_{v,n+1},\quad
 R_{v,n}=X_{v,n,1}+3 R_{v,n+1}.
$$
If all children are zero, both initial terms are divisible by every power of their respective primes, hence vanish. Thus a nonzero root yields an infinite branch. Conversely along any chosen path, at each active copy with value $w$ and chosen next child $n$ write $w=2^n u+3^n v'$ by Bézout and give its two children the values $u,v'$. Put the two tails above $n$ equal to zero and fill the earlier terms by the recurrences. Set unused subtrees to zero. This successive construction works because the two child copies have independent descendants.

Take separate systems for all the trees, using $X_{i,b}$ for their roots. Impose $X_{i,0}+X_{i,1}=t$ for a shared variable $t$. Then every integer $t$ extends and
$$
 X_{i,1}=t\mathbf 1_A(i)
$$
in every solution. Adjoin free variables $a,c,y_0,y_1,\ldots$. The three distinguished variables will be $t,a,c$. This entire presentation is recursive, including when $A$ is not arithmetical.

## 2. The required local embedding

Let $W_j$ be a boundary connected sum of $j$ copies of $S^2\times D^3$ and one copy of $S^3\times D^2$. Coordinates on $[W_j,S^2]$ are a column $x\in\mathbb Z^j$ of degrees and a Hopf invariant $z\in\mathbb Z$ from the three-core, since the space retracts onto a wedge. We need an embedding
$W_j\hookrightarrow\operatorname{int}W_k$ with restriction
$$
 (x,z)\longmapsto (M x,\ D z+2 Q(x)) \tag{1}
$$
for any integral $j\times k$ matrix $M$ and any homogeneous integral quadratic form $Q$ in $k$ variables. Its map on third homology is multiplication by $D$.

Here are details of the change from [Ercan, Lemma 11.3 and the proof of Theorem 11.7](https://hexagonmath.org/pdf/2612.12862v2#page=34). Use his construction first with all $k$ two-meridians retained. In the exterior model in $S^5$ the test three-sphere for a monomial meets the two labeled spanning three-balls in a Hopf link with zero individual framing, contributing twice the product of the label degrees. Orientation gives either sign. Taking connected sums in separate charts adds these terms. Using $D$ parallel copies of the three-meridian in that sum gives $Dz$ as in the cited proof. This gives disjoint two-cores and one three-core in the target with restriction $(x,Dz+2Q(x))$.

Inside this smaller handlebody retain its three-core and replace the two-cores by the row combinations of $M$. Use disjoint parallel copies in the trivial normal disks, reversing orientation as necessary. For each row take connected sums along arcs, and for a zero row use a small nullhomologous sphere. The arcs may be taken disjoint and avoiding the other cores, including the three-core, since $1+3<5$. Each new two-sphere has trivial oriented normal bundle, as the ambient manifold is spin and oriented three-plane bundles over $S^2$ are classified by $w_2$. Tubular neighborhoods joined by a tree of arcs give $W_j$. This second embedding does not change the three-core, proving (1), even for noninjective maps of second homology.

For effectiveness use the finite PL search of Ercan, §11.3. Enumerate subdivided embeddings of the standard handlebodies with locally flat boundary certificates. Check the induced homology maps and test the Hopf invariant on the three-core using the individual and pairwise sums of degree coordinates and the unit Hopf coordinate. These tests determine (1) because $\pi_3$ of a wedge of two- and three-spheres is generated by the individual Hopf maps, pairwise Whitehead products and three-sphere inclusions. The Hopf invariants are given by the integral cochain formula. The smooth embeddings above ensure termination by compatible triangulations. As in that construction one can smooth the resulting PL manifold in dimension five, keeping the initial core marks smooth. These are existence and effectiveness arguments, with no finite search result used as a hypothesis.

## 3. Encoding a single local equation

Use increasing finite parts of the presentation in §1. At stage $n\ge0$ include the marked variables and all variables used in the formulas below through index $n-1$. Include successively every remaining variable and relation, always including the variables of a relation with it. Start with just $t,a,c$ at stage zero. Let $G_n$ be the group on the stage generators modulo the stage relations and then modulo torsion. These are finite rank free abelian groups with natural maps $G_n\to G_{n+1}$, since torsion maps to torsion. Bases and transition matrices follow by integer row and column operations. Write $j_n=\operatorname{rank}G_n$. A compatible choice in $\operatorname{Hom}(G_n,\mathbb Z)$ is exactly an integer solution of the whole system. Passage to the torsion-free quotients does not change any such evaluations.

Pick one prime $p\in P$. For each $n$ choose a homogeneous integral quadratic polynomial $P_n$ in the original stage variables, with $P_0=0$, by the coefficientwise congruences
$$
 \begin{aligned}
 P_n &\equiv t a-\sum_{i<n}p^i X_{i,1}t
                 +c\sum_{i<n}p^i y_i\pmod{p^n},\\
 P_n &\equiv 0\pmod{\ell^n}\qquad(\ell\in P\setminus\{p\}).
 \end{aligned}
$$
Use only the displayed monomials. By the Chinese remainder theorem $P_{n+1}-P_n$ is divisible coefficientwise by $D^n$ in the larger polynomial ring. Take
$$
 Q_n=(P_{n+1}-P_n)/D^n
$$
and interpret it as a form on $\operatorname{Hom}(G_{n+1},\mathbb Z)$ by expressing generators in the chosen basis. Apply (1) to embed $W_{j_n}$ in $W_{j_{n+1}}$ with this $Q_n$ and the restriction matrix of the natural group map.

The union $U$ is simply connected and one-ended. Indeed every loop is in one stage and the connected boundaries allow paths in each larger stage to be routed outside the interior of a smaller stage via its boundary. Collars give the corresponding connectedness outside the closed stage. The union is spin since all mod-two two-cycles are represented in compact stages and the tangent bundle restricts to their spin tangent bundles. Direct limits give $H_3=\mathbb Z[1/D]$ and $H_2=\varinjlim G_n$. The three original sphere classes split off because each of the three unit coordinate triples extends to an integral solution of §1, giving three homomorphisms to $\mathbb Z$.

Maps to $S^2$ are possible with a given triple exactly when there are compatible homotopy classes at every stage carrying that triple. For sufficiency, successively apply homotopy extension to make the representatives agree on the preceding stage. For any fixed compatible degree sequence, the remaining condition on the Hopf coordinates is
$$
 z_0=D^n z_n+2P_n \qquad (n\ge0), \tag{2}
$$
where all polynomials are evaluated on that solution. This is equivalent to the consecutive restriction laws by subtraction and division by $D^n$.

For any $\ell\in P\setminus\{p\}$ equation (2) forces $z_0$ to be divisible by every $\ell^n$, so $z_0=0$. At $p$ it then forces the following exact equality in $\mathbb Z_p$, with $\alpha=\sum_{i\ge0}p^i\mathbf 1_A(i)$:
$$
 t(a-\alpha t)+c\sum_{i\ge0}p^i y_i=0.
$$
Indeed multiplication by two is injective even at $p=2$. Conversely this equality makes $P_n$ divisible by $p^n$, hence by $D^n$ using the other congruences. Taking $z_n=-2P_n/D^n$ proves sufficiency. The free digits $y_i$ range over all of $\mathbb Z_p$ in the sum. Consequently the exact spectrum is
$$
 \boxed{\quad (t,a,c)\text{ occurs}\quad\Longleftrightarrow\quad
 t(a-\alpha t)\in c\mathbb Z_p.\quad} \tag{3}
$$
On any individual compact stage all triples are attainable by extending the ordinary linear data and taking any Hopf coordinate there. Restriction proves the same for every compact subset containing the marks.

## 4. Degree comparison

With $t=1$ and $c=p^n$, membership at $0\le a<p^n$ selects the unique residue of $\alpha$, hence recovers all bits of $A$. Conversely for $c\ne0$ one only needs digits of $\alpha$ below valuation $v_p(c)$ to test (3). For $c=0$ either $t=0$ or one needs the literal equality $a/t=\alpha$. For a fixed irrational $\alpha$ this last equality is impossible, and for a fixed rational $\alpha$ it is an ordinary rational equality with a fixed constant. Thus the reverse Turing reduction holds for each fixed $A$, without a uniform rationality test. This proves equality of degrees.

For an arbitrary set $A$ without the effectiveness requirement simply impose $X_{i,1}=t\mathbf 1_A(i)$ directly. Everything from §2 on applies without change. No classification of all possible degrees under computable exhaustion is asserted.
