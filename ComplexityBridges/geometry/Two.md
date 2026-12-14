# Hadamard decomposition with one rank fixed at two

## 1. Statement

Given a matrix $M$ and an integer $l$, deciding whether $M=A\odot B$ with real matrices of respective ranks two and $l$ is $\exists\mathbb R$-complete under polynomial many-one reductions. The statement is unchanged for ranks at most the given bounds. Hardness holds on matrices with these simultaneous properties.

* There are $2l$ rows and all the standard basis vectors occur as columns.
* Every column has at most three nonzero entries, from $\{1,2\}$.

This concerns [Schaefer, Cardinal and Miltzow, A-Open9](https://arxiv.org/pdf/2407.18006#page=85) and [Ciaperoni, Gionis and Mannila](https://doi.org/10.1007/s10618-024-01033-y). The [Reduction Research archive](https://codingthrust.github.io/problem-reductions/open-questions/hadamard-decomposition.html) reports a candidate NP-hardness reduction at width two. We use its full-rank basis principle. The reduction here implements real arithmetic through two affine charts and proves hardness for the full existential theory of the reals. At width one, even without the full-rank promise, the upper-bound problem simply tests whether $\operatorname{rank} M\le l$ by the rank-product inequality and the all-ones factor.

Membership follows by quantifying the two factorizations with the indicated inner dimensions, imposing the product equations and requiring one-sided inverses of the factors for exact ranks. Ranks beyond matrix dimensions can be rejected in the exact case or capped for upper bounds.

## 2. Geometric interpretation

Index the coordinates of $V=\mathbb R^{2l}$ in blocks $i$ of size two with basis $L_i,R_i$. An entrywise factorization as desired gives an isomorphism
$$
 F:V\longrightarrow \mathbb R^2\otimes\mathbb R^l
$$
taking each column of $M$ to a simple tensor. Indeed the row covectors in the rank factorizations pair with the column vectors, and their tensor products give a matrix factorization through the displayed space. The row map from that space to $V$ must be invertible by full row rank. Its inverse is $F$.

For the converse we will explicitly use maps of the form
$$
 F(L_i)=a_i\otimes e_i,\qquad F(R_i)=b_i\otimes e_i
$$
with $a_i,b_i$ independent in dimension two. The rows of the inverse are simple covectors, being the corresponding dual basis on the first factor tensored with $e_i^*$ on the second. If all the columns have simple images, split each image and each inverse row into its factors and perform the two pairings separately. Their entrywise product is $M$. Both ranks attain the bounds since tensoring minimum-size factorizations gives $\operatorname{rank} M\le\operatorname{rank} A\cdot\operatorname{rank} B$.

Add $L_i+R_i$ to the standard basis columns. Independence and simplicity of the images force one of two types per block.

* Type I has a common second factor and two independent first factors.
* Type II has a common first factor and two independent second factors.

Indeed two independent simple tensors have simple sum exactly if they share a factor line. Otherwise their sum has matrix rank two in bases starting with those factor pairs. Type I blocks have second factors independent across all such blocks, by directness. A **link** between two nonzero vectors on distinct blocks is the column equal to their sum. When both blocks are of type I the link imposes exactly equality of their first projective points.

## 3. Forcing the orientation

The construction uses two families of logical blocks, called charts A and B. Both are nonempty. Replace each logical block by several physical copies. Within a copy group link corresponding $L$ positions and corresponding $R$ positions for every pair. Within each chart link all pairs of distinct physical $L$ positions. Arithmetic tests later use one distinguished copy per group.

A group has a uniform type. Indeed the second line of a type I block cannot lie in the second plane of a type II block, since otherwise the two images intersect. The two corresponding links would then force both independent first factors of the type I block parallel to the same vector.

In any type II group with at least three copies, the first line is the same throughout. Otherwise divide the copies into classes by first line. Across classes the two links force identical second planes. By comparison to another class all the planes agree, placing at least six independent vectors inside a space of dimension four. Moreover all type II groups in a chart have a common first line. If two such groups had different lines, the links on $L$ would force the second vectors at $L$ of every copy of one group parallel to the second vector at $L$ of a fixed copy in the other group. The first group would have dependent images.

Suppose $m>0$ physical blocks are type II. Quotient the second factor by the span of the $l-m$ type I second lines. This leaves dimension $m$, and the $2m$ type II basis images are still independent in the tensor product with that quotient, since the kernel was exactly the span of all type I blocks. Hence at most $m/2$ type II blocks can share any one first line. As each chart contributes at most one such line, the two charts must have equal positive numbers of type II blocks. If chart A has $n$ logical blocks, use three copies per A block and $3n+1$ copies per B block. Equal positive counts are impossible. This proves that every block has type I.

## 4. Two coordinated affine charts

Use a frame block in each chart. Link $L_A$ to $R_B$ and $R_A$ to $L_B$ on these two frames. Take a fresh point block in chart A and link its $R$ to each of $L_A+R_A$ and $L_B+R_B$, in two separate columns. Here the subscripts A and B refer to the frames. This last pair of links is necessary to coordinate the units of the two charts.

Choose first-factor coordinates $\alpha,\beta$ using the images of $L_A,R_A$ after taking out their common second factor. All chart A left positions have line $\alpha$ and all chart B left positions have line $\beta$. The B frame has first vectors proportional to $\beta,\alpha$ respectively with the **same** proportionality constant, by the link through the fresh point. In A the projective point of value $x$ is $[x\alpha+\beta]$, and in B it is $[\alpha+x\beta]$. The $R$ positions of the frames are their respective zeros and the linked unit point gives one in both charts.

Use a fresh logical block per scalar register and read the value at $R$. This always yields a finite coordinate in its chart by independence within the block. Within a chart a link between such positions imposes equality. Across charts it imposes $xy=1$, by the two expressions for the projective points. To access zero use the corresponding frame position. One in each chart can be given a separate register linked to the unit point.

In any fresh logical block the positions
$$
 R,\quad R+L,\quad R+2L
$$
have chart values $u,u+v,u+2v$ for arbitrary $u$ and $v\ne0$. This follows by scaling the shared second factor so that the first vector of $R$ is normalized as in the chart formula. Thus three separate links to these positions impose any desired midpoint relation with distinct endpoints. Each column has at most three nonzero entries with coefficient one or two. Different occurrences of one register may use the same register block since each link goes from a fresh test block to an existing register.

Conversely any consistent assignment of such coordinates and midpoint tests extends to the required isomorphism. Choose the two frames with first vectors $\alpha,\beta$ and $\beta,\alpha$. Use the normalized register positions with any nonzero slope. On test blocks use the specified initial coordinate and half the endpoint difference for the slope. Repeat the two first vectors unchanged through each copy group. Give every physical block a separate second basis vector as in §2. All links now have simple images and the inverse rows are simple.

## 5. Real arithmetic

By [the nonzero register construction](Proof.md), §2, it suffices to implement addition and multiplication with constant one, allowing a lift for every positive real assignment. In soundness only the algebraic equalities are needed, even for signed solutions. Force any intended nonzero register $x$ nonzero by a midpoint test with endpoints $x,-x$ and middle zero, introducing the opposite as a fresh register. To require $x+y=z$, use the same middle point between $z,-x$ and between $y,0$. This imposes $z-x=y$ and the endpoints are distinct for positive inputs. These operations work within either chart.

It remains to implement reciprocals in a *single* chart. For positive $x$ in chart A make a B register for $1/x$ by a cross link. A direct second cross link would return $x$ itself. Instead, a B addition of one followed by crossing back supplies the A value
$$
 g(x)=\frac{1}{1+1/x}=\frac{x}{1+x}.
$$
Every satisfying assignment has this value, since the crossings force their denominators nonzero.

For any A input $x$ take a fresh A variable $h$ and require $g(h)+g(x)=1$. Cross multiplication gives $hx=1$. Every positive $x$ admits $h=1/x>0$ with positive intermediate values. Thus a reciprocal gate admitting all positive inputs is available. A signed input such as minus one need not have a lift. Now use
$$
 1/x-1/(x+1)=1/(x^2+x)
$$
to form $x^2$ by inverting the difference and subtracting $x$. Both subtractions are encoded by addition of positive quantities. Finally impose
$$
 (x+y)^2=x^2+y^2+z+z
$$
to enforce $z=xy$. The identity is valid for every signed solution and all required intermediate magnitudes can be positive in the intended lift. Every construction has constant logical size per arithmetic operation. The duplication in §3 and all pairwise links use polynomial size. This proves the stated complexity result.
