# Character counts of graphical groups are universal starting at degree $q^2$

For a finite simple graph $G$, write $c_i(G,q)$ for the number of complex irreducible characters of degree $q^i$ of its graphical group over $\mathbb F_q$. [Rossmann, Question 1.10](https://arxiv.org/pdf/2107.05564#page=5) asks how these counts depend on $q$. We determine the transition from polynomial behavior to a family encoding arbitrary point counts. The transition for bipartite graphs occurs one degree later.

**Theorem.** Let $q$ range over all prime powers.

* For arbitrary graphs, $c_0$ and $c_1$ are polynomials in $q$. For bipartite graphs, so is $c_2$.
* Fix $i\ge2$ and a positive integer $r$. For any affine scheme $Y$ of finite type over $\mathbb Z$, there are finitely many simple graphs $G_j$ of the same order, each of vertex connectivity at least $r$, signs $\epsilon_j\in\{1,-1\}$, and a polynomial $P$ nonzero at every prime power, such that

$$
\sum_j \epsilon_j c_i(G_j,q)=P(q)\,\#Y(\mathbb F_q).
\tag{1}
$$

* For $i\ge3$ the graphs in (1) may all be chosen bipartite. Conversely, every $c_i$ is a polynomial multiple of a difference of affine point counts, or is identically zero.
* For each of these fixed indices in the universal range, some single graph of the indicated connectivity and type has $c_i(G,p)$ **not polynomial on residue classes** of primes $p$, even allowing finitely many exceptions.

The universality assertion is a signed-sum identity. The single-graph conclusion is existential. [Ferudun's preprint on the Möbius–Kantor configuration](https://eulersolve.org/papers/owr-8415341-012/) gives an explicit bipartite example at degree $p^3$ with dependence on residue classes modulo three, treats the small polynomial cases, and discusses a conditional non-polynomial-on-residue-classes argument via matroid realization spaces. Here a direct point-line construction avoids any assumption about realization spaces. A pair of nonorthogonal vectors lets us use projective-plane incidences already in alternating rank four.

## 1. Character degrees and alternating forms

Let $n=|V(G)|$ and let $a_i(G,q)$ count alternating $n$-by-$n$ matrices of rank $2i$ over $\mathbb F_q$ with entries zero at nonedges. An edge permits any entry, including zero. We have

$$
c_i(G,q)=q^{n-2i}a_i(G,q)
\tag{2}
$$

when $2i\le n$, and both counts vanish otherwise. We include a proof for all characteristics. The odd-characteristic rank description is recalled in [Rossmann, §1.6](https://arxiv.org/pdf/2107.05564#page=5).

Choose an ordering of the vertices. The group has coordinates $(x,z)\in\mathbb F_q^n\times\mathbb F_q^{E(G)}$ with multiplication
$(x,z)(y,w)=(x+y,z+w+(x_u y_v)_{uv\in E,\ u<v})$.
The second factor is central. Fix a nontrivial additive character $\psi$ of $\mathbb F_q$. All characters of this central subgroup are uniquely $z\mapsto\psi(\lambda\cdot z)$, since the pairing is nondegenerate. Fixing such a central character gives the quotient of the complex group algebra where these central elements act by their specified scalars. It has basis $e_x$ indexed by $\mathbb F_q^n$, since the group algebra is free over the central subgroup algebra on the coset representatives. Its multiplication satisfies

$$
e_x e_y=\psi(x^{\mathsf T}B_\lambda y)e_y e_x
$$

with $B_\lambda$ the alternating matrix of the edge labels $\lambda$.

Conjugating by the basis units shows that the center has basis $e_x$ for $x$ in the radical of $B_\lambda$. Indeed, any nonzero linear functional of $y$ has image all of $\mathbb F_q$. If the rank is $2i$, the center therefore has dimension $q^{n-2i}$. The algebra is free of rank $q^{2i}$ over its center by choosing representatives modulo the radical. It is semisimple by Maschke's theorem. Each primitive central summand thus has dimension $q^{2i}$ and is a full matrix algebra of size $q^i$ by the complex semisimple algebra structure theorem. This proves (2), since every irreducible has a unique central character on the indicated subgroup.

Rank at most $2i$ is defined by the vanishing of minors of size $2i+1$ in the edge labels. Subtracting the analogous count at rank at most $2i-1$ proves the converse point-count assertion, with the empty locus understood at negative rank.

## 2. The polynomial cases

Clearly $c_0=q^n$. For rank two, realize a matrix as the Gram matrix of a spanning list in a symplectic plane. More generally, alternating matrices of rank $2i$ are exactly the symplectic Gram matrices of spanning lists in a fixed symplectic space of dimension $2i$. Quotienting the coordinate space by the radical proves existence, and two spanning lists giving the same matrix differ by a unique symplectic isometry, since the kernel of the Gram matrix records all relations.

For the plane fix the nonempty subset $S$ of labels with nonzero vectors. Two nonzero vectors are orthogonal precisely when they lie on the same line. Hence the line assignment is constant on each connected component of the complement of $G[S]$. If there are $b$ components, the number of spanning assignments on this support, including choices of nonzero representatives, is

$$
(q-1)^{|S|}\big((q+1)^b-(q+1)\big).
$$

Sum over $S$ and divide by $|\operatorname{Sp}_2(q)|=q(q^2-1)$ for $a_1$.

For bipartite $G$ the alternating matrix has off-diagonal blocks $M,-M^{\mathsf T}$ and zero diagonal blocks, so $a_i$ counts rectangular matrices of rank $i$ on the allowed cells. In rank two write $M$ as pairings of a spanning list of vectors in the plane and a spanning list of covectors. Each matrix occurs $|\operatorname{GL}_2(q)|$ times by change of basis. Fix the nonzero row and column labels. Give each nonzero row its projective line, and each nonzero column the line that is its kernel. Forbidden cells between such labels impose equality of lines. Each side must use at least two lines. With both supports nonempty, inclusion-exclusion on the two events that a side is constant counts these assignments by a signed sum of powers of $q+1$, one factor per equivalence class of labels under the imposed equalities. Multiply by $q-1$ per nonzero label and sum over supports.

In both arguments the resulting quotient is polynomial. The denominator is a monic integer polynomial, and division leaves a proper rational remainder that is integral at all prime powers and tends to zero. It must vanish identically. Equation (2) gives the claims for characters.

## 3. Encoding affine equations by incidences

Write $Y$ as the common zero locus of finitely many integer polynomials. We use labeled projective points and lines in a plane, requiring certain incidences and nonincidences. Other pairs are unrestricted, and labels may coincide. We construct a finite list of $L$ labels with exactly

$$
|\operatorname{PGL}_3(q)|\,\#Y(\mathbb F_q)
\tag{3}
$$

realizations. Every realization has three designated points and three designated lines whose evaluation matrix, for any nonzero representatives, is diagonal with nonzero diagonal.

Use three points and three lines with precisely this diagonal pattern, meaning off-diagonal incidences and diagonal nonincidences. The points are independent and the lines are their dual coordinate lines. Choose a fourth point off all three lines. These four ordered points form a projective frame. A unique projectivity takes them to

$$
X_\infty=[1:0:0],\quad Y_\infty=[0:1:0],\quad
O=[0:0:1],\quad U=[1:1:1].
$$

Indeed the first three determine coordinates up to diagonal scaling, and the fourth fixes the ratios of those scalings. Work in this frame and the affine chart with last coordinate one. Use only joins of distinct points and intersections of distinct lines, each imposed by its two defining incidences, as follows.

* The axes and line at infinity are already specified. The vertical and horizontal through $U$ cut the axes at $E=(1,0)$ and $F=(0,1)$. Let $D$ be the point at infinity of the line $EF$, with direction $(1,-1)$.
* A variable is a point $(a,0)$ on the horizontal axis off the line at infinity. Projecting along $D$ to the vertical axis gives $(0,a)$, and the reverse transfer uses the same direction.
* For addition, the vertical through $(a,0)$ and the horizontal through $(0,b)$ meet at $(a,b)$. Projecting along $D$ to the horizontal axis gives $(a+b,0)$.
* For multiplication use the direction of the line from $E$ to $(0,b)$. The parallel through $(a,0)$ meets the vertical axis at $(0,ab)$. Transfer this back to the horizontal axis.

These operations have no exceptional input values. In particular $E$ and $(0,b)$ have distinct first coordinates, and their line is never vertical. The transfer direction is neither horizontal nor vertical in any characteristic. Each parallel is specified by an affine point and a point at infinity. Integer polynomial equations can be written as equalities of two polynomials with nonnegative coefficients, using $O,E$ for zero and one. Equality of two represented values is imposed by requiring the first point to lie on the vertical through the second. Thus each solution has a unique extension in the chosen frame, and any realization gives such a solution. This proves (3) over every finite field.

## 4. Alternating rank four and higher

Fix $i\ge2$. Use a symplectic space of dimension $2i$. We prescribe zero and nonzero Gram entries among a finite list of **old** labels. First take $i-2$ ordered pairs of anchor vectors with nonzero pairing within each pair, and zero pairings across pairs. Require all remaining old vectors to be perpendicular to these pairs. The remaining space is symplectic of dimension four. In it take one last pair $u,v$ with nonzero pairing.

Place the point labels of Section 3 in $u^\perp$ and the line labels in $v^\perp$ inside this four-space. These requirements are just zero Gram entries. The two hyperplanes pair perfectly, since the annihilator of $v^\perp$ is the line of $v$, which intersects $u^\perp$ trivially. We may therefore use them as a three-dimensional vector space and its dual. Impose the specified incidences by zero pairings and nonincidences by nonzero pairings. Require all point and line vectors to be nonzero.

The diagonal pattern of Section 3 forces the designated points to span $u^\perp$ and the designated lines to span $v^\perp$. Together these subspaces span the four-space. All old vectors therefore span the full symplectic space. Equivalently, to require a point or line vector to be nonzero, we may exclude the event that its whole Gram row **among old labels** is zero. This equivalence uses only the anchor and diagonal constraints, which already force spanning.

The number of anchor choices is

$$
(q-1)^{i-1}\frac{|\operatorname{Sp}_{2i}(q)|}{|\operatorname{Sp}_2(q)|}.
$$

Indeed, prescribe the nonzero pairings independently. Rescaling one vector in each pair produces a partial symplectic basis. The symplectic group acts transitively on these by extension to a full basis, with stabilizer the symplectic group on the residual plane. For each anchor choice, (3) counts the projective configurations and there are $(q-1)^L$ choices of representatives. Adjoin $r$ unrestricted vectors, contributing $q^{2ir}$. Divide by $|\operatorname{Sp}_{2i}(q)|$ to count distinct rank-$2i$ Gram matrices by Section 2.

Now apply inclusion-exclusion to each required nonzero entry and each excluded zero-row event. In every resulting term only zero constraints on old entries remain. All other entries are free subject to the rank condition. Each term therefore counts matrices in (2) for a graph on

$$
n=L+2(i-1)+r
$$

vertices. The $r$ extra vertices are universal and form a clique. Deleting fewer than $r$ vertices leaves at least one universal vertex, proving the connectivity assertion. Multiplying the signed matrix count by $q^{n-2i}$ and using $|\operatorname{PGL}_3(q)|/|\operatorname{Sp}_2(q)|=q^2(q^3-1)$ proves (1) with

$$
P(q)=q^{L+(2i+1)r}(q-1)^{L+i-1}(q^3-1).
$$

## 5. Bipartite graphs of rank index at least three

For the rectangular version directly pair representatives of the projective points and lines of Section 3. The resulting matrix has rank three by the designated diagonal pattern. Conversely every rank-three matrix with the specified zero and nonzero entries and no zero row or column yields such a configuration by a full rank factorization. Each matrix occurs $|\operatorname{GL}_3(q)|$ times. Thus by (3) the count is $(q-1)^{L-1}\#Y(\mathbb F_q)$.

Append a diagonal block of size $i-3$ with nonzero diagonal, requiring zeros in the other two blocks. This contributes $(q-1)^{i-3}$ and forces rank $i$. Add $r$ free rows and $r$ free columns subject to retaining rank $i$. There are $q^{ir}$ ways to add the rows in the old row space and then $q^{ir}$ ways to add the columns in the enlarged column space. Neither step can increase rank in a rank-preserving extension.

Apply inclusion-exclusion as before, testing nonzero rows and columns only within the original projective block. The resulting bipartite graphs have order $L+2(i-3)+2r$. On each side $r$ vertices are adjacent to the entire opposite side. Deleting fewer than $r$ vertices leaves such a vertex on each side, so the graph stays connected. By (2) we get

$$
P(q)=q^{L-6+(2i+2)r}(q-1)^{L+i-4}.
$$

## 6. Failure of polynomiality on residue classes

Take $Y$ given by $x^3=2$. For any modulus $M$, there are infinitely many primes $p\equiv1\bmod M$ with three solutions and infinitely many in that same class with no solutions. To see this, the splitting field of $x^3-2$ has group $S_3$ by Eisenstein irreducibility and the nonsquare discriminant $-108$. Its intersection with the $M$th cyclotomic field is abelian over $\mathbb Q$. A three-cycle and the identity both act trivially on this intersection, so each extends to the compositum acting trivially on the cyclotomic field. The [Chebotarev density theorem](https://math.mit.edu/classes/18.785/2015fa/LectureNotes25.pdf#page=6) gives infinitely many primes of each Frobenius type. Outside the ramified primes, the trivial cyclotomic action gives the asserted residue class, and the fixed roots give the stated counts.

If every graph on the left of (1) had a character count polynomial on prime residue classes outside finitely many exceptions, a common multiple of their moduli would make the signed sum a single polynomial on the class of one. That polynomial would vanish on infinitely many primes and equal $3P(p)$ on infinitely many others, which is impossible. This proves the last assertion in both ranges.
