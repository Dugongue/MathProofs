# Deterministic birthday time and a quadratic exceptional exponent on cubes

Let $k=\mathbb F_q$ be fixed and let $X,Y,Z$ all have dimension $n$. We compare trilinear forms by
$$
                   T'(gx,hy,jz)=T(x,y,z).
$$
Use inverse transposes for the natural tensor action.

**Theorem.** A deterministic algorithm without an oracle lists all comparisons in $q^{n/2}\operatorname{poly}_q(n)$ time and space on typical cubes. More precisely, for a source $T$ with independent uniform entries the following holds with probability
$$
                         1-q^{-\Omega_q(n^2)} .
$$
For **every** source in its GL orbit and every target, the list is complete. In particular this gives witnesses and counts for every simultaneous determinant triple, including special-linear TI. Even on the exceptional inputs the time bound holds and all returned maps are genuine, though some comparisons can be missing.

There is a simultaneous tradeoff for every integer $0\le u\le\lfloor n/2\rfloor$, with time $q^{n-u}\operatorname{poly}_q(n)$ and space $q^u\operatorname{poly}_q(n)$. Here and below we use ordinary random access for the stored dictionary.

The extra $q^{O_q(\sqrt n)}$ factor in [CubeProbe](CubeProbe.md) came from protecting both a chosen slice and the restrictions used to construct a complete frame. We protect only the slice. The first step shows that all labels on which frame construction fails fit inside one small linear subspace with failure probability $q^{-\Omega_q(n^2)}$. We then prove a matching tail for the supply of labels. The sampler can now demand a hit outside every such subspace, using two tapes read directly from the inputs. Only the last step uses the sampler.

## 1. Four polynomial pencils

A label is an $x\in X$ for which $M_x=T(x,-,-):Y\to Z^*$ has rank $n-12$. We take $n$ sufficiently large. Write $K_x=\ker M_x$. For every ordered independent eight-tuple $(y_1,\ldots,y_8)$ in $K_x$, form eight matrices
$$
          A_i:X/kx\to Z^*,\qquad A_i\bar w=T(w,y_i,-).
$$
Pair consecutive matrices to form four $n$-by-$(n-1)$ pencils $D_a(t)=A_{2a-1}+tA_{2a}$ in a formal variable. Using the same bases for all four pencils, take the coefficients of the following four polynomials in $Z[t]$, ordered by pair and degree.
$$
              v\longmapsto\det[D_a(t)\mid v],\qquad v\in Z^* .
$$
Require the ordered coefficient vectors to span $Z$, and require $\bigcap_i\ker A_i=0$. Call the label usable if some tuple passes both tests.

The coefficients transform by the comparison on $Z$ times a common nonzero scalar. Indeed changing the domain basis contributes one determinant, and the row action on $Z^*$ contributes its determinant and the contragredient change on the coefficient vectors. Keep the first independent vectors to form a basis, and allow all common nonzero rescalings. Polynomial determinants and their coefficients can be computed by polynomial-time linear algebra, for example interpolation over a field extension of size greater than $n$ and at most $qn$ for large $n$. The variable is formal even if $q$ is small.

In these coordinates use the echelon basis of the image of the stack of the $A_i$ to get a basis of $X/kx$. Lift as in [CubeProbe, Section 1](CubeProbe.md). Namely enumerate all $q^{12}$ preimages $y$ of the first nonzero element of $\operatorname{im}M_x$ in fixed lexicographic order. With the first basis vector $z$ such that $T(x,y,z)\ne0$, lift by the equation $T(w,y,z)=0$ and prepend $x$. The echelon basis of the flattened image of $Y$ in the resulting coordinates then gives the last basis, assuming this flattening injective. Test the flattening separately. Each usable label gives $O_q(1)$ frames in polynomial time, and the sets are transported exactly under comparisons.

### A square pencil estimate

For independent uniform $m$-square matrices $P,Q$,
$$
     \Pr(\det(P+tQ)\equiv0)
            \ \le\ C_q m q^{-m-1}.                                     \tag{1}
$$
Indeed take a nonzero polynomial kernel vector of least degree $d$. Its coefficients are independent. If their span has dimension $a$, the pencil restricted to that span has rank $b<a$ over $k(t)$. A dependence of degree at most $b$ follows by taking a nonsingular $b$-minor and clearing its determinant in the expression for one further column, with the zero-rank case immediate. Thus $d\le b<a\le d+1$. On the resulting $a=d+1$ dimensional space the combined images by $P$ and $Q$ lie in an $(a-1)$-space, by equating successive coefficients of the kernel equation including the endpoints.

Count these two subspaces and require both independent matrices to obey this containment. For each $a$ the bound is a constant depending only on $q$ times
$$
        q^{a(m-a)+(a-1)(m-a+1)-2a(m-a+1)}=q^{-m-1},
$$
using the Gaussian binomial formula. Summing proves (1).

For eight independent uniform $A_i$, failure of the coefficient span requires some $0\ne v\in Z^*$ to annihilate all coefficients. Projecting each pencil modulo $kv$ then gives four independent uniform square pencils singular over $k(t)$. The stack test fails only if all eight matrices kill the same nonzero vector. Thus for a prescribed tuple under this independent law the combined failure probability is at most
$$
                  q^n(C_q n q^{-n})^4+q^{n-1}q^{-8n}
                       =q^{-3n+O_q(\log n)} .                         \tag{2}
$$

## 2. Failed labels have small span

Set $r=\lfloor n/64\rfloor$. We prove that except with probability $q^{-\Omega_q(n^2)}$ the unusable labels have span of dimension less than $r$.

Otherwise take $r$ independent unusable labels $x_i$. Greedily choose an eight-plane $H_i\le K_{x_i}$ disjoint from the sum of the previously chosen planes whenever possible, skipping an index if impossible. Put $s=\lfloor r/2\rfloor$.

**Many skips.** For a fixed independent sequence of $r$ nonzero vectors the slices are independent. Condition on the prescribed ranks, so the kernel planes are independent uniform $12$-planes. Use a fixed rule for each greedy choice. A skip requires the current kernel to meet the previous sum of dimension at most $8r$ in at least five dimensions. Counting five-planes in that sum and the probability of containing a specified one bounds the conditional probability at each step by
$$
                  O_q(1)q^{5(8r-5)-5(n-12)}
                       \le q^{-4n}
$$
for large $n$. Union over patterns of at least $s$ skips and over sequences costs at most $2^r q^{nr}q^{-4ns}=q^{-\Omega_q(n^2)}$ including this probability factor.

**Many chosen planes.** If at least $s$ choices succeed, retain $s$ of them. Union now over just $s$ independent vectors and $s$ eight-planes in direct sum. For a fixed choice require only the equations
$$
                             M_{x_i}H_i=0 .
$$
These cost probability $q^{-8ns}$. Given the equations, choose fixed ordered bases of the planes. All the induced collections of eight matrices on $X/kx_i$ are independent, each with the law of (2). In fact tensor restrictions to the $H_i$ in the second slot are independent before conditioning, and each set of equations just fixes its own first-mode column at $x_i$ to zero. Unusability requires all the prescribed tuples to fail. Dropping the remaining rank and kernel conditions is essential here. The union bound is
$$
                q^{ns}\,(q^{8n})^s\,q^{-8ns}
                        \big(q^{-3n+O_q(\log n)}\big)^s
                          =q^{-\Omega_q(n^2)} .
$$
The two cases prove the claim.

## 3. Quadratic tail for rank density

Identify $\mathcal M=\operatorname{Hom}(Y,Z^*)$ with $n$-square matrices. Let $f$ be the indicator of rank $n-12$, of mean $\mu\ge\mu_0(q)>0$ for all large $n$. For instance require $n-12$ independent initial columns with the remainder in their span.

Use normalized Fourier coefficients on the additive group of $\mathcal M$ with the entrywise pairing and a fixed nontrivial additive character of $k$. The weights $w_B=|\widehat f(B)|^2$ sum to at most one. For $B\ne0$ one has
$$
                             w_B\le(q^n-1)^{-1}.
$$
Indeed row and column invariance makes the weights constant on each dual rank orbit, which has size at least $q^n-1$ by varying a nonzero column.

Generate the first $a=\lfloor n/2\rfloor$ slices as independent uniform matrices spanning $D$. For uniform independent $V\in\mathcal M$ the conditional variance of $F_D(V)=\mathbb E_{W\in D} f(V+W)$ is
$$
                    S_D=\sum_{B\ne0,\ B\perp D}w_B .
$$
Here the orthogonality is $k$-linear, since $D$ is closed under $k$-multiplication and the additive character is nontrivial. This formula follows by averaging each character and using Parseval.

Take $b=\lfloor n/4\rfloor$. If $S_D\ge q^{-n/8}$, the sum of products of weights over ordered linearly independent $b$-tuples in $D^\perp$ is at least $(q^{-n/8}/2)^b$. At each step the nonzero vectors in the previous span have weight at most $q^b/(q^n-1)$ in total. But the expectation of this sum is at most $q^{-ab}$, since every prescribed independent tuple costs this probability against the $a$ independent slices. Hence
$$
                    \Pr(S_D\ge q^{-n/8})\le
                           q^{-ab}(2q^{n/8})^b=q^{-\Omega(n^2)} .
$$

On the complementary event, Chebyshev gives
$\Pr(F_D(V)<\mu/2\mid D)\le 4q^{-n/8}/\mu^2$. Take $n-a$ independent remaining slices, so the event that all their individual translates have averages below $\mu/2$ costs $q^{-\Omega_q(n^2)}$ including the exceptional $D$.

To see why this controls the whole cube, randomly change the basis of the remaining $n-a$ input directions, keeping their span. This preserves the joint distribution. For any fixed cube with label density below $\mu/8$, at least three quarters of the vectors in that remaining space give translates of average below $\mu/2$, since their average of averages is the label density. The first $a$ input directions map uniformly onto $D$ even in case of dependence. A random ordered basis of the remaining space lies entirely in this large subset with probability at least $4^{-(n-a)}$, since any proper span excludes at most half the space from the next draw. Consequently the probability of label density below $\mu/8$ is at most $4^{n-a} q^{-\Omega_q(n^2)}=q^{-\Omega_q(n^2)}$.

## 4. Sampling with the two cubes as tapes

We detail the changes to [CubeProbe, Sections 3–4](CubeProbe.md). For fixed $g:X\to X'$ invertible and fixed $E\subseteq X$ of cardinality at least $q^{n-B}$, with constant integer $B$, generate lists of lengths
$$
                  L_1=q^{u+B+3},\qquad L_2=q^{n-u}
$$
by independent random affine Toeplitz maps as there. Within each list the vectors are pairwise independent and uniform. The count of matches $(x,gx)$ with $x\in E$ has mean $m=L_1L_2|E|/q^{2n}\ge q^3$ and variance at most $m(1+(L_1+L_2)/q^n)$, by counting pairs sharing an index. For all sufficiently large $n$ both lengths are at most $q^n$ and the miss probability is below $1/2$.

The product expander walk of [CubeProbe, Section 3](CubeProbe.md), using [Hoory, Linial and Wigderson, Construction 8.1 and Theorem 8.2](https://webusers.imj-prg.fr/~julien.marche/Ref_GL_GT/LinialHooryWigderson_expander_survey.pdf#page=65), gives miss probability at most $q^{-10n^2}$ with $O_q(n^2)$ trials from two independent tapes of $d n^2$ uniform symbols each for some constant integer $d$ depending only on $q$. The constant is independent of $B$, since the trial seeds still use at most $3n$ symbols each and the miss bound is uniform. In brief, the lazy product walk has nonconstant norm $\rho<1$ bounded away from one, and its compression to the bad pairs has norm at most $(1+\rho)/2$. Repeat a constant times $n^2$ steps.

**Deterministic choices.** On the source enumerate every hyperplane $A$ of the span of the first $d+1$ coordinate covectors in $X^*$. On the target enumerate every hyperplane $A'$ of the span of the first $2d+1$ coordinate covectors in $(X')^*$. Use fixed echelon bases extended deterministically to full bases. Read the coefficients on all $d$ basis indices of $A$ on the source, and enumerate every selection of $d$ indices of $A'$ on the target. In each case take **all** second and third indices, giving exactly the tape lengths required. The numbers of choices depend only on $q$. Sample on each side by the procedure above and retain usable labels for the frame search.

**Independence for each fixed obstruction.** Fix two basis changes of a uniform cube producing the displayed copies and inducing the comparison $(g,h,j)$. Also fix the two hyperplanes and any subspace $R\le X$ of dimension $r$. Use
$$
 E=\{x\notin R: \ \operatorname{rank} M_x=n-12,\quad
                        x\in A^\perp,\ gx\in (A')^\perp\}.
$$
There is a target index choice, depending only on these fixed linear data, for which the tapes are independent uniform conditionally on $E$.

Indeed write $G=(g^{-1})^*$ and let $P:X^*\to k^d$ read the selected source coordinates. Choose a $d$-plane $U\le A'$ killed by $PG^{-1}$, which is possible since $\dim A'=2d$. Take a nonsingular row minor on $U$ in the $A'$ basis as the target index set. Source perturbations in $A\otimes Y^*\otimes Z^*$ vary the entire first tape bijectively. Target perturbations in $U\otimes (Y')^*\otimes (Z')^*$ vary the second tape bijectively and leave the first tape unchanged after pulling back. Their sum in common coordinates therefore maps invertibly onto the pair of tapes by a block triangular map. Throughout every coset the slices at all vectors satisfying the two annihilations remain unchanged, so $E$ is constant. Conditioning on the coset proves the claim by uniformity.

It matters that $R$ is fixed for this calculation. In particular we have not conditioned on the frame test or on the subspace spanned by its failures.

**Simultaneous conclusion.** Take the union bound over at most $q^{6n^2}$ pairs of basis changes, at most $q^{n^2}$ choices of $R$, all $u$ and the constant number of hyperplane pairs. The probability that any $E$ has at least $q^{n-B}$ members but the specified tapes miss is $q^{-\Omega(n^2)}$.

On the events of Sections 2 and 3 we can now take $R$ containing every unusable label. Both events are invariant under basis changes by their definitions. Outside $R$ at least $(\mu_0/16)q^n$ labels remain for large $n$. Every one satisfies the two annihilation conditions for some hyperplane pair, since evaluation at one vector imposes at most one equation on each block. Thus a constant $B=B(q,d)$ suffices by pigeonholing. This proves a usable hit for every induced comparison. Every possible comparison between two copies arises from some pair of basis changes of the original cube.

## 5. Completion and scope

Store deduplicated source frames indexed by the complete form in those coordinates. Stream the target trials and test equal keys, recovering comparisons by matching the frames. On each key cap the stored source frames at $(q-1)^2$ and cap the total list of distinct comparisons at this same number. As in [CubeProbe, Section 2](CubeProbe.md), the source flattening is injective and its only stabilizer elements are product-one scalar triples except with probability $q^{-n^2+O_q(n)}$. Under that condition each key has at most this many source frames and the caps lose nothing. The flattening test can return an empty list on failure. A nonisomorphic target can never match a key. This proves the theorem with the stated resource bounds. The finitely many small dimensions may use exhaustive comparison.

**An always-correct consequence for ordinary search.** With an ordinary TI decision oracle one can ask for just one unrestricted comparison, with exact correctness for every input, deterministic expected time $q^{n/2}\operatorname{poly}_q(n)$ over the source and at most $1+q^{-\Omega_q(n^2)}$ expected oracle calls. First run the algorithm at the balanced memory choice. If it returns nothing ask ordinary TI. Further queries are needed only on an affirmative answer. Greedily pin the images of successive basis vectors, trying at most $q^n$ candidates for each of $3n$ vectors and testing extendibility. Bundle pins in each mode into one map from a space fixed by a first vector and forward shift, then use [Chen, Grochow, Qiao, Tang and Zhang, Theorem 4.1](https://arxiv.org/html/2306.03135v2#S4). This fallback has probability $q^{-\Omega_q(n^2)}$, even for a target chosen adaptively from the source. An unrestricted comparison alone does not certify that the determinant list is complete.

For context on the birthday exponent see [Narayanan, Qiao and Tang](https://opencryptology.org/2024/368) and [Couvreur and Levrat](https://opencryptology.org/2025/596). Compare [Li, Li, Qiao, Tao and Wang, Section 1.3](https://arxiv.org/pdf/2604.00591#page=8) for independent entries. [CubeProbe, Section 5](CubeProbe.md) discusses the shared indices in [OpenAI's Arithmetic tensor geometry](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Arithmetic-tensor-geometry-December-11-2026/paper.pdf) and the role of non-equivariant choices. The present improvement uses a formal determinant in one variable and exact independence on linear cosets. Its running time remains exponential, leaving [the general reduction question](https://arxiv.org/html/2306.03135v2#S1.SS5) open.
