# A hidden matrix quotient with arbitrary lifts

Let $k=\mathbb F_q$ and let $G$ be the projection of the automorphism group of a trilinear form $T$ to a mode $X$. Suppose $G$ preserves a subspace $D$ of dimension $d$ and that, in some coordinates $Q=X/D=\mathrm{Mat}_{m\times b}(k)$, its induced group $\bar G$ satisfies
$$
 \{u\mapsto A u:A\in\mathrm{SL}_m(k)\}
      \le\bar G\le
 \{u\mapsto A u B:A\in\mathrm{GL}_m(k),\ B\in\mathrm{GL}_b(k)\},
 \qquad m>3b+d .
 \tag{1}
$$
The action on $D$ and the maps from the quotient into $D$ are unrestricted.

**Theorem.** There is a deterministic reduction to ordinary three-tensor isomorphism decision that finds all determinant triples of transporters from $T$ to any given form $S$ of the same format, with one witness per triple. Its work and query count under (1) are
$$
                    q^{O(b+d)}\operatorname{poly}(L),
$$
where $L$ denotes input bit length. Queries have polynomial length. The algorithm is correct on all inputs and needs no prior knowledge of the mode, sizes, subspace or quotient identification.

We use the notation and procedures in [the hidden matrix construction](MatrixStructure.md) and [its linear-exponent refinement](MatrixLinear.md). The new steps are to split the left group in a suitable complement, recognize the quotient from marked comparisons and certify that an apparently suitable subspace is invariant.

## Splitting the left group

For this section assume (1). Every left special linear transformation on $Q$ has a lift in $G$ fixing $D$ pointwise. Indeed take the preimage of the left special linear subgroup in $G$ and inside it the kernel of the action on $D$. The projection of the latter to $\mathrm{SL}_m(k)$ is normal of index at most $|\mathrm{GL}_d(k)|$.

Here is an elementary reason why this projection is all of $\mathrm{SL}_m(k)$. A subgroup of scalars has index at least $q^{m(m-1)-2}>q^{d^2}$ by counting ordered bases. For a noncentral normal subgroup choose an element moving a line. Its commutator with a nonidentity transvection centered on that line is nonidentity and has the form $h$ with $\operatorname{rank}(h-I)\le2$. Since $m\ge4$, choose $u\ne0$ fixed by $h$ with $\operatorname{im}(h^{-1}-I)$ not contained in $ku$. Choose $f$ vanishing on $u$ but nonzero on that image. The commutator
$$
        h(I+u f)h^{-1}(I-u f)=I+u f(h^{-1}-I)
$$
is a nonidentity transvection in the normal subgroup. Conjugation gives all elementary transvections, since the conjugating determinant can be adjusted on a spare coordinate.

Choose an arbitrary linear section of $Q$ and write $X=Q\oplus D$. A lift fixing $D$ pointwise has the form
$$
                   (x,z)\longmapsto (Ax,z+C x).
$$
Let $S_A$ be the possible maps $C$ for a fixed $A\in\mathrm{SL}_m(k)$, and put $K=S_I$. Then $K$ is additive, and conjugation gives stability under right multiplication by every $A$. Taking differences with the identity gives stability under all off-diagonal scalar matrix units and by multiplication also the diagonal ones. In particular $K$ is $k$-linear. Regard a map $Q\to D$ as a row of $m$ entries in $\operatorname{Hom}(k^b,D)$, one per matrix row. The matrix units isolate and move entries, so $K=\mathcal B^m$ for a single linear subspace $\mathcal B$ of that Hom space.

Each $S_A$ is a coset of $K$ defining a row $c(A)$ over $\operatorname{Hom}(k^b,D)/\mathcal B$. Multiplication gives
$$
               c(AB)=c(A)B+c(B).
$$
For commuting $U,V$ it follows that $c(U)(V-I)=c(V)(U-I)$. Apply this to $U=I+tE_{ij}$ and $V=I+E_{kl}$ for any $k\ne j$ and $l$ distinct from $i,j,k$. The two sides occupy different columns, forcing entry $k$ of $c(U)$ to vanish. Write $u_{ij}(t)$ for its only possible nonzero entry, in column $j$.

For distinct $i,j,k$, write $U_{ij}(t)=I+t E_{ij}$. Applying the row identity to
$$
   U_{ij}(t)U_{jk}(s)=U_{jk}(s)U_{ij}(t)U_{ik}(ts)
$$
gives $u_{ik}(ts)=s u_{ij}(t)$. Hence $u_{ij}(1)$ is independent of $j$ and $u_{ij}(t)=t u_{ij}(1)$. Choose a row $P$ of maps with these classes $u_{ij}(1)$ in entries $i$. Then $P(A-I)\in S_A$ for all elementary generators. Taking these lifts together gives the full left special linear group on the graph of $P$, fixing $D$ pointwise.

### Finding the complement once the quotient is known

Use marked self-comparisons specifying the quotient map $A$ and identity on $D$. To prescribe a coordinate $f(Cx)=a$, specify the image of the chosen lift of $x$ modulo the subspace $\ker f$ in $D$, with $f$ a coordinate functional on $D$. Thus one can test partial coordinate assignments and find a point of each nonempty $S_A$ by successive completion.

Compute $K$ as follows. Given a known subspace of $K$, fix to zero a set of coordinates on which that subspace projects bijectively onto the whole coordinate space of that size. Try value one separately at each other coordinate. A successful completion enlarges the subspace. If none succeeds, subtraction of a vector of the known space and scalar closure show equality with $K$. Having obtained $K$ and one point of each $S_A$ for the elementary generators, solve the linear conditions $P(A-I)\in S_A$. Under (1) these are consistent. In every trial verify the resulting generators on the graph directly by prescribing their full first matrices. All steps take time polynomial in $q$ and the input length.

## Locating the quotient

Continue to assume (1). In the proof use a splitting just established. The algorithm initially has access only to $X$. A frame means vectors whose quotient matrices have jointly independent columns. Let $M$ be the combined column span and $r=m-\dim M$. Write $\pi_M u$ for the quotient matrix of $u$ further reduced modulo $M$ in its codomain.

Use a trace list in $X$ with affine-subspace error $\epsilon=q^{-10(b+d)}/16$. For $r>2b+d$, a vector $z$ extends the frame exactly when the pointwise frame stabilizer can send it to more than a fraction $q^{-d}/2$ of this list. Indeed the list fraction of nonextensions is at most
$$
               \frac{q^b-1}{q-1}(q^{-r}+\epsilon)<q^{-d}/3
$$
by checking each line in the common domain. A nonextension stays a nonextension by (1). For an extension, its orbit includes every extension with the same component in $D$ under the splitting, by the left special linear subgroup fixing $M$ pointwise. The list fraction with this fixed component is at least $q^{-d}-\epsilon$, proving the threshold.

For $2b+d<r\le 4b+d$, recover $W_M=\ker\pi_M$ by the affine counting procedure of [the refinement](MatrixLinear.md). The nonextension oracle remains the union of $(q^b-1)/(q-1)$ kernel events, each of codimension $r$ and with pairwise joint codimension $2r$. The same proof with ambient dimension $\dim X$ uses $q^{O(b+d)}\operatorname{poly}(L)$ work, since $r>2b$.

For validating candidate kernels in that procedure use translation. A specified $u$ belongs to $W_M$ if and only if all list entries $z$ have the same extension status as $z+u$. Indeed for $u\notin W_M$, choose $a$ with $\pi_M u(a)\ne0$. At least a fraction $q^{-r}-\epsilon$ satisfy $\pi_M z(a)=0$, whereas those satisfying this constraint with $\pi_M(z+u)$ noninjective have fraction at most
$$
                \frac{q^b-1}{q-1}(q^{-2r}+\epsilon)<q^{-r}-\epsilon .
$$
A kernel line of $\pi_M(z+u)$ must differ from $k a$, giving the two independent constraints. Testing a basis and checking the dimension suffices.

For a full-rank quotient matrix represented by $x$, start a frame with $x$ and extend until $2b+d<r\le3b+d$. If there is only one member, recover $W_M$ directly. Otherwise omit each member other than $x$ separately and intersect the resulting spaces. In each call $r\le4b+d$. This recovers the inverse image $W_x$ of all matrices mapping into the column span of the quotient of $x$.

Choose $x,y$ forming a two-member frame using the extension test. Then
$$
                          D=W_x\cap W_y .
$$
The query for $y$ is available since $m-b>2b+d$. On $X/D$ all the required image spaces $W_x/D$ can now be computed using arbitrary lifts. The list of vectors extending $(x)$ spans $X$, since its fraction exceeds $1-q^{-d}/3$ whereas any hyperplane has fraction at most $1/q+\epsilon$. Thus the graph and matrix-unit construction of the linked papers recovers the quotient coordinates. Apply the complement computation at both ends.

## Certifying the invariant subspace

Now discard the hypothesis (1). Suppose the split left group has been verified in the candidate source coordinates $X=Q\oplus D$. To certify that $G$ preserves the candidate $D$, reject if any element can send
$$
                 (0,z)\longmapsto (a\otimes w,z)
$$
for some $z\in D$ and nonzero $a\in k^m,w\in k^b$, using $Q=k^m\otimes k^b$. One fixed nonzero $a$ suffices by transitivity of the split left group. These tests cost $q^{O(b+d)}$ ordinary comparisons.

To prove completeness, suppose $gD\ne D$ for $g\in G$. Its projection into $Q$ has positive dimension at most $d<m$. Such a space cannot be invariant under all left elementary transformations, since their algebra contains all first-factor matrix units and any nonzero invariant space therefore has dimension at least $m$. Choose one split elementary transformation $h$ moving $gD$. Then $t=g^{-1}hg$ moves $D$, with $\operatorname{rank}(t-I)=b$. Choose $z$ such that the projection $u$ of $t(0,z)$ to $Q$ is nonzero. Choose a functional $\ell$ on $k^m$ with $w=(\ell\otimes I_b)u\ne0$. Take nonzero $a$ with
$$
             \ell(a)=0,\qquad (t-I)(a\otimes w,0)=0 .
$$
These are at most $b+1$ scalar constraints. Conjugating the split left action of $I_m+a\ell$ by $t$, with $t$ applied first, sends $(0,z)$ to $(a\otimes w,z)$. This proves the test.

## Completion and trial bounds

After certifying invariance at the source, apply the rank-one to rank-two tests of [the refinement](MatrixLinear.md) on its quotient using quotient marks. They certify the upper inclusion there. Seek one product-form transporter carrying the candidate source $D$ onto the target $D$, with prescribed normalized left factor on the quotient and variable right factor as in that paper. If none exists for any left determinant, reject. Otherwise every transporter carries the candidate subspaces to each other and has product form on their quotients, by the certified source properties. The verified split target group permits the same determinant-preserving normalization as before.

For each feasible comparison complete the right factor on the quotient by pinning its row-vector action, then complete the action on $D$ and lift the quotient basis images one vector at a time. These steps cost at most $q^b$ or $q^d$ choices per vector. Use the same chain with identity left factor in self-comparisons to generate the projected subgroup with that normalization. Fixed first matrices and kernel determinants are treated by [the special linear block algorithm](../TensorQuotientSearch/HiddenBlock.md). The resulting witnesses cover every attainable triple.

Try all modes and candidate sizes in order of increasing $b+d$, with $\dim X=mb+d$ and $m>3b+d$. Reject inconsistent data or missing choices throughout, keeping all dimensions and loops within the displayed bounds, and use the unnormalized search after exhausting the trials. Under (1) the splitting, recovery and verification steps succeed at the latest at the promised sizes, since an ordinary isomorphism transports the same structure to the other end. Early success is safe by the explicit certificates. This proves the stated bound and correctness. $\square$
