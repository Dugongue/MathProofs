# Integer bilinear computation with two unipotent generators

The [scalar two-pole test](../TensorMethodsExtensions/Branches.md) used a cyclic cover. Here both generators are unipotent and their commutator subgroup is abelian. The tradeoff is a fixed vector of observations.

1. There exist two fixed upper unitriangular integer matrices $U,V$ with entries in $\{0,1\}$, a fixed integer vector $v$ and a fixed integer linear map $D$ such that
   $$\{n\in\mathbb N \mid \exists g\in\langle U,V\rangle,\quad Dgv=(0,\ldots,0,1,n)\}$$
   is computably enumerable complete. Products may use inverses. The group is nilpotent and metabelian.
2. The same complexity occurs for a fixed system $F'=(A/z+B/(z-1))F$ with strictly triangular zero-one matrices, integer initial data at $1/2$ and integer linear observations. All residues, including the one at infinity, are nilpotent. For a fixed integer $a$ and sign $\sigma$, ask whether a loop returns observations within **open max-norm distance one** of $(0,\ldots,0,a,\sigma b)$ for input $b\in\mathbb N$. Its monodromy is also metabelian and unipotent.

## An ordered word algebra

Fix $k\ge2$. Take the associative algebra on $X,Y$ with all words of length greater than $k$ and all words containing $YX$ set to zero. The basis consists of $X^iY^j$ with $i+j\le k$, including the empty word. Its size is $(k+1)(k+2)/2$. Write $J$ for the positive-degree ideal. The group $1+J$ is nilpotent by degree. The ideal spanned by mixed words squares to zero and the quotient by it is commutative. Hence commutators belong to an abelian subgroup.

Consider units $u,v'$ whose linear terms are $\lambda X,\lambda Y$ respectively with $\lambda\ne0$. Suppose every term of $u-1$ contains $X$ and every term of $v'-1$ contains $Y$. For a word in the generators and their inverses read all positive degrees below $k$ as control coordinates. When these vanish, the coefficients at

$$X^iY^{k-i},\qquad 1\le i<k,$$

range exactly over $\lambda^k\mathbb Z^{k-1}$.

**Proof.** First evaluate any word at $1+X,1+Y$. The entries are integers since inverses use a finite geometric sum. Substitution $X\mapsto u-1$, $Y\mapsto v'-1$ preserves the relations. In particular every term of $(v'-1)(u-1)$ contains the forbidden order. On degree $d$ modulo higher terms it is multiplication by $\lambda^d$. The first nonzero positive degree therefore survives and is scaled by exactly that factor. This proves inclusion. It also gives a gap of at least $|\lambda|^d$ in some coordinate at the first nonzero degree $d$.

Use $[a,b]=aba^{-1}b^{-1}$. The first possible term for the commutator of $1+C,1+D$ in degrees $c,d$ is $C_cD_d-D_dC_c$ in degree $c+d$, by subtracting the two multiplication orders and multiplying by the inverses. Begin with $[u,v']$ and bracket on the left with $u$ a total of $i-1$ times, then on the right with $v'$ a total of $k-i-1$ times. The reversed product always vanishes in the leading degree. This gives precisely $1+\lambda^kX^iY^{k-i}$. Multiplying integer powers adds the last degrees freely.

## Reading the computation

Use a fixed list of integral homogeneous bilinear forms $Q$ whose common target is $(0,\ldots,0,1,n)$, with solution set in $n$ computably enumerable complete. For specificity take a fixed [DPRM](https://www.isa-afp.org/browser_info/current/AFP/DPRM_Theorem/outline.pdf) computation for a complete set, using four squares for natural witnesses and one wire per arithmetic gate. As in the [bilinear construction](../TensorMethodsBranches/Branches.md), take two copies $x_i,y_i$ of every wire and anchors $a_0,b_0$. Require $a_0 b_0=1$ and $x_1 b_0=n$. Give target zero to $x_i b_0-a_0 y_i$, to each multiplication defect $x_i y_j-x_\ell b_0$, to each addition or constant defect expressed in $x_i b_0$ and $a_0 b_0$, and to the final output. The normalized wires $x_i b_0=a_0 y_i$ multiply to exactly $x_i y_j$. Conversely unit anchors and identical copies realize every solution. Choose $k-1$ at least the number of variables, ignoring excess coordinates.

In the discrete model use left multiplication by $1+X,1+Y$ in order of decreasing degree and take their tensor squares as $U,V$. They are zero-one upper unitriangular. Start at the tensor square of the empty word. The resulting vector is $g_0\otimes g_0$ for the algebra element $g_0$ obtained by the word. Read lower controls using the empty coordinate on the second side, and each $Q$ on the final mixed coordinates by a linear combination of product entries. The lattice statement at $\lambda=1$ gives exact equivalence. Enumeration of finite words gives the upper computability bound.

## Removing the finite sheets

Solve in the algebra over $\mathbb C$ with initial value 1,

$$G'=\left(\frac{X}{z}+\frac{Y}{z-1}\right)G.$$

Transport acts by left multiplication. Based positive loops about zero and one and their inverses generate all returns (reverse word order if needed). The positive generators have linear terms $\lambda X$ and $\lambda Y$ with $\lambda=2\pi i$, by residues. Setting $X=0$ makes the first generator trivial since its winding about one is zero. Setting $Y=0$ does the same for the second. The ordered substitution therefore applies even though the higher coefficients may involve complicated periods.

Use $F=G\otimes G$. Its residues are $L_X\otimes I+I\otimes L_X$ and the analogous expression for $Y$, with $L$ denoting left multiplication. Both are strictly upper triangular with entries zero or one because the two terms change different slots. The monodromy is an image of a subgroup of $1+J$ acting on tensor squares.

Read the same controls and forms. A hit forces all controls to vanish by the first-degree gap. The other outputs then range over $\sigma C Q(w)$ for integer $w$, where $C=(2\pi)^{2k}$ and $\sigma=(-1)^k$. Set $a$ nearest to $\sigma C$ and send $n$ to $b$ nearest to $Cn$. Transcendence makes this rounding effective. Since $C>2$, the desired lattice point is within half a unit in every coordinate and all others miss the box. For arbitrary $b$, enumerate integer $w$ and compare the resulting distances with one. This proves both assertions.

**Scope.** The method combines [Magnus expansion](https://math.rice.edu/~shelly/theses/KUZBARY-DOCUMENT-2019.pdf#page=36) with a quotient retaining only ordered words. [König, Lohrey and Zetzsche](https://arxiv.org/abs/1507.05145) treat knapsack in nilpotent groups, where the input and allowed products differ. The test here observes a projection of a group orbit. It does not ask membership in the matrix group itself. The number of generators is two, with no small bound claimed for the fixed dimension or nilpotency class. Priority is unverified.
