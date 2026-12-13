# Rectangular matrix spaces in the middle dimensions

**Research note.** Fix $C\ge1$, let $n\le b\le Cn$, set $N=nb$ and work over $k=\mathbb F_q$. For an $m$-plane $S$ in $\operatorname{Hom}(k^n,k^b)$ and an arbitrary target $S'$ of the same dimension, the problem is to list all pairs $(P,Q)$ of invertible matrices such that $PSQ^{-1}=S'$.

**Theorem.** A deterministic algorithm is exact on every pair. Its bit time for a uniform source satisfies
$$
\mathbb E_S\max_{\substack{T\simeq S,\ \text{basis of }T\\
                         S',\ \text{basis of }S'}}\operatorname{time}(T,S')
\ \le\ q^{\,m(N-m)/(2b^2)+O_C(n)}
\qquad (\min(m,N-m)\ge r_0=\lceil 2b/n\rceil).
$$
At every dimension $0\le m\le N$ the same estimate holds for decision and one witness. In the tensor format $n,b,m$ with three independent basis changes, the same estimate holds for uniform tensors and arbitrary targets, for full listing if $r_0\le m\le N/2$ and for decision with one witness throughout $0\le m\le N$. The field is in standard coordinates. The lower cutoff in the listing assertion matters for rectangular matrices. Even for a pair of slices, if $b>2n$ the images leave at least $b-2n$ unused dimensions on which the stabilizer can act freely.

The earlier square argument in *Exact deterministic comparison through the middle matrix-space dimensions*, §7, used recursive rectangular frames with an $O_q(n^{3/2})$ exponent overhead. We keep its domain marks and recovery by sections. A square linear operator on rectangular matrices now gives frames in one step. At $b=n$ and $m=N/2$ the exponent becomes $N/8+O(n)$. The leading term remains quadratic in $n$.

## 1. A square operator on rectangular matrices

Take $D,E$ of dimensions $p,b$ with $n/2\le p\le n$. Put $t=\lceil32(C+1)\rceil$. Given $2t$ maps $A_i,B_i:D\to E$, define
$$
F: \operatorname{Hom}(E,D)\longrightarrow\operatorname{Hom}(D,E),
\qquad F(X)=\sum_{i=1}^t A_i X B_i .
$$
The dimensions agree. Under changes of basis, $X$ transforms in the reverse direction to the input maps.

For independent uniform input maps,
$$
\mathbb E|\ker F|=O_C(1).
\tag{1}
$$
We use $q^{j(s-j)}\le{s\brack j}_q\le4q^{j(s-j)}$, by the Gaussian product formula. Fix $X$ of rank $a>0$. The vertical stack of $XB_i$ in coordinates of $\operatorname{im} X$ is a uniform $ta$ by $p$ matrix. Given rank $j$, the independent horizontal stack of the $A_i$ kills it with probability $q^{-bj}$. Counting $X$ by image and the stack by rank, their contribution at $a,j$ is at most $16q^H$, where
$$
H=a(b+p-a)-(ta-j)(p-j)-bj.
$$
If $ta\ge b+p$, writing $z=p-j$ gives
$$
H=-(p-a)(b-a)-(ta-p-b)z-z^2\le -(p-a)^2-z^2.
$$
Otherwise $a<n/32$. For $j\ge3a$ we have $H\le-ab$. For $j<3a$, $p-j\ge n/4$ and $(ta-j)(p-j)\ge(t-3)an/4$, again giving $H\le-ab$. Summing and including zero proves (1). Hence $\Pr(\dim\ker F>n)\le q^{-n/2}$ for large $n$.

## 2. Frames from a linear number of slices

Write $K=10(1+C^2)$ and choose the integer $L=\lceil10^5 Kt\rceil$. Given a subspace $R\subseteq\operatorname{Hom}(D,E)$ of dimension $s$ with $Ln\le s\le(L+C+1)n$, we produce a list of ordered bases for $D$ and $E$ in time $q^{O_C(n)}$. All choices commute with arbitrary changes of bases. For uniform $R$ the probability of an empty list is at most $q^{-2Kn^2}$ for large $n$.

* Try every ordered choice of the $2t$ maps in $R$. Keep those with $\dim\ker F\le n$. Form $H_F=F^{-1}(R)$ by linear algebra. Its dimension is at most $s+n$.
* Try all $X_1,X_2\in H_F$ whose images together span $D$. For $i=1,2$ try $G_i=X_1 C_i+X_2 C'_i$ with all four maps $C_i,C'_i$ in $R$.
* Starting from every nonzero vector of $D$, apply $G_1,G_2$ in order to retained vectors in queue order, retaining independent vectors until the queue ends or they form a basis. In the latter case try every ordered $t$-tuple of members of $R$ and retain independent images of this basis in map order and then vector order. Output the two bases whenever the images span $E$.

This gives the cost and equivariance. For the probability estimate, use $s$ independent uniform ambient matrices, conditioning on their linear independence only at the end at cost at most four. Divide them into four successive blocks of at least $\lfloor Ln/4\rfloor$ samples each.

1. In the first block use disjoint groups of $2t$ until the nullity cap holds. Each failure costs probability at most $q^{-n/2}$ by (1).
2. Fix that $F$. Project the second block onto the cokernel of $F$ and condition on these projections. A basis of linear dependencies of the projections, chosen using only the projections, gives at least $\lfloor Ln/4\rfloor-n$ independent uniform samples in $\operatorname{im}F$ by taking the corresponding combinations of the original matrices. Indeed the unrestricted parts are independent uniform in $\operatorname{im}F$, and the combinations have full row rank. Lifting each sample independently and uniformly along $F$ gives independent uniform maps $E\to D$ in $H_F$. For each disjoint pair the probability of missing a direction in the combined image is at most $q^{p-2b}\le q^{-n}$ by counting annihilating functionals. Random lifts here only prove existence among enumerated choices.
3. Fix a spanning pair from the second block. Each group of four fresh samples in the third gives two independent uniform endomorphisms of $D$, since the horizontal concatenation of the $X_i$ is surjective. Failure of the queue from any nonzero start implies a common invariant proper nonzero subspace. Its probability is at most $4\sum_{j=1}^{p-1}q^{-j(p-j)}\le q^{-n/3}$ for large $n$.
4. Each group of $t$ maps in the fourth block fails to span $E$ with its images with probability at most $q^{b-tp}\le q^{-n}$.

At every stage there are at least $Ln/(10t)$ disjoint trials for large $n$. The bounds are conditional on the preceding successful choices. Taking the union of the four exhaustion events and conditioning as stated proves the claim.

## 3. Marking and recovering the remaining columns

Annihilators in the coordinate pairing interchange $m$ and $N-m$, replacing the two factors by their inverse transposes. Assume $m\le N/2$, and for now $m\ge(L+1)b$. Write $X=k^n$, $E=k^b$ and set
$$
d=\lfloor(m-Ln)/b\rfloor,\qquad p=n-d,\qquad l=m-bd.
$$
Then $p\ge n/2$ and $Ln\le l<Ln+b$.

On each side of the comparison, list the $d$-spaces $U$ inside one fixed $\lceil(n+d)/2\rceil$-space of $X$. Every $Q$ transports at least one source mark to a target mark, since the larger spaces after transport intersect in dimension at least $d$. Each list has size at most
$$
4q^{d(n-d)/2+O(n)}\le q^{\,m(N-m)/(2b^2)+O(n)}
$$
by $d\le m/b\le n/2$. Row echelon enumeration has polynomial overhead per entry.

At a mark put $D=X/U$, $Z=S|_U\subseteq\operatorname{Hom}(U,E)$ and $R=\{M\in S:M U=0\}\subseteq\operatorname{Hom}(D,E)$. Put $e=\operatorname{codim} Z$ in its displayed ambient space, so $\dim R=l+e$. Skip the mark if $e>\lfloor n/2\rfloor$. Try all frames of §2 for $D,E$.

For any section $\sigma:D\to X$ the space $S$ gives a well-defined graph map
$$
G: Z\to\operatorname{Hom}(D,E)/R,\qquad
G(Y)=M\sigma\bmod R,\quad M\in S,\ M|_U=Y .
$$
Changing section by $J:D\to U$ adds $YJ\bmod R$. For each nonzero $v\in E$ in coordinate order of the frame form
$$
E_v=\{u\in U^*:v\otimes u\in Z\},\qquad
u\mapsto G(v\otimes u)\bmod(R+v\otimes D^*).
$$
This last map is section independent. Skip $v$ if the map is noninjective. For every retained $v$, use elimination in the framed quotient coordinates to select the reduced row echelon basis of its image and pull that basis back to $E_v$. Keep the first independent vectors over the accumulated lists, requiring them to span $U^*$. Their dual basis frames $U$.

The span condition always holds when the vectors $v$ for which $S$ contains a nonzero matrix with image $kv$ together span a space of dimension less than $b-e$. Indeed noninjectivity implies the presence of such a matrix by subtracting a member of $R$. For each fixed $u$, the constraint $v\otimes u\in Z$ imposes at most $e$ linear equations on $v$, so some admissible $v$ lies outside the bad span.

In these frames choose the lexicographically least graph map over changes of section, using a reduced basis of $Z$ and fixed elimination coordinates modulo $R$. This is minimization on a linear affine space by successive coordinate fixing. Keep one minimizing section. The record is the reduced row echelon basis of $S$ in the resulting bases of $E$ and $X$, using the basis of $U$ followed by the lifted basis of $D$. It depends only on the framed $R,Z$ and the minimized map, so transported frame choices yield equal records.

Matching two records yields an actual transporter by matching bases. For all transporters consistent with these frames, allow a shear $D\to U$ on the target while keeping the range, subspace and quotient maps fixed. Graph agreement is linear in the shear, and every solution is invertible as a domain change by block triangularity. Enumerate the solutions. The cost per mark before matching is $q^{O_C(n)}$.

If any listed source mark lacks a record, exhaust all ambient pairs. Otherwise sort and match all records. Every transporter is found by the mark intersection property. Check the outputs and remove duplicates. For a fixed source occurrence and actual transporter the target mark is fixed, with at most $q^{O_C(n)}$ target occurrences. Each shear solution gives a distinct map for a given match. Thus total time outside the exhaustive branch is at most the claimed bound times $1+|\operatorname{Stab}(S)|$.

## 4. Exceptional events and stabilizers

For a fixed $U$, sample $m$ independent uniform matrices and condition on linear independence at cost at most four. Counting $h=\lfloor n/2\rfloor$ independent annihilator directions as a subspace gives
$$
\Pr(e>h)\le16q^{-h(l+h)}.
$$
Conditional on $e$, $R$ is uniform in its Grassmannian by invariance under all ambient linear transformations preserving the kernel of restriction. Union over all $\le4q^{n^2/4}$ marks in $X$ in these bounds and §2. For the bad span condition in §3, dimension at least $b-e$ under the cap would give $j=\lceil 10K\rceil$ independent rank-one matrices for sufficiently large $n$, by choosing independent image directions. Their existence costs probability at most $4q^{j(n+b)-j(N-m)}$ by rank factorization and subspace containment. Together the exceptions have probability at most $q^{-Kn^2}$, invariantly bounding the event of fallback in any presentation. Exhaustion costs at most $q^{b^2+n^2}$ times a polynomial and hence has negligible mean.

For the stabilizer estimate, fix a pair with at least one nonscalar factor and let $B$ denote its tensor product action on the matrix space. The codimension $a$ of a largest geometric eigenspace is at least $n$, by triangularizing the opposite invertible factor and using the diagonal blocks. If $a<N/2$, the eigenvalue $\theta$ is rational by Frobenius. Put $j=\dim(B-\theta I)S$. Invariance implies intersections of dimensions at least $m-j,j$ with the kernel and image respectively. For a fixed $f$-space the probability of intersection in dimension at least $u$ is at most $16q^{-u(N-m-f+u)}$ by counting $u$-spaces. Thus the two costs in the exponent are $(m-j)(a-j)$ and $j(N-m-a+j)$. The first is at least $ma/4$ for $j\le\min(m,a)/2$, and otherwise the second is at least $ma/8$ since $N-m-a+j\ge N/4$ in that case.

For $a\ge N/2$, model $S$ by a full column rank $N$ by $m$ matrix $A$. Invariance gives $BA=AJ$ for some $m$ by $m$ matrix $J$. If $m\le N/4$, triangularizing $J$ yields at least $ma$ equations against $q^{m^2}$ choices. Otherwise, for a matrix $H$ let $z_H$ be its centralizer dimension. Over a splitting field this equals the sum of squares of the counts of blocks at each eigenvalue of size at least $i$, summed over $i\ge1$ and eigenvalues. Indeed each pair of Jordan blocks with matching eigenvalues contributes the lesser size to the intertwining dimension, and unmatched pairs contribute zero. Thus $z_B\le N(N-a)$, and the dimension of $BA=AJ$ is at most $\sqrt{z_Bz_J}$ by Cauchy–Schwarz.

There are $q^{O(m)}$ rational similarity classes by counting lists of monic invariant factors. Each has size at most $q^{m^2-z_J+m}$ since the determinant on the centralizer is nonzero at identity and has degree $m$. A polynomial function of degree at most $m$ nonzero somewhere has support fraction at least $q^{-m}$ by reducing powers via $x^q=x$ and inducting on variables with the leading coefficient of each occurring variable. Therefore the probability summed over $J$ is at most
$$
q^{-m(N-m)+\max_J(\sqrt{z_Bz_J}-z_J)+O(m)}
\le q^{-m(N-m)+N^2/8+O(m)}.
$$
Here $m(N-m)\ge3N^2/16$. In all ranges summing over at most $q^{b^2+n^2}$ nonscalar pairs is negligible because $m\ge(L+1)b$. Scalar pairs contribute at most $q^2$.

## 5. Narrow spaces

For $r_0\le m<(L+1)b$ take any ordered $r_0$ members of a source basis. Try every ordered independent target tuple of this length inside the target space. For each tuple solve the linear equations $P A_i=A'_i Q$ in unrestricted matrix pairs. Skip a solution space if its dimension differs from that of the source endomorphism space $P A_i=A_i Q$, since any invertible solution would identify the two spaces by composition. Enumerate the remaining solutions, keeping invertible pairs giving equivalences on the full spaces.

To make this independent of the source presentation, first minimize the source endomorphism dimension over independent tuples in the source space. This and the target loop cost $q^{O_C(n)}$ times a polynomial before enumerating solutions. The expected size of the minimizing space is at most four times the unconditioned expected endomorphism count for $r_0$ independent uniform ambient matrices, by first taking a random ordered basis of the source and undoing conditioning on independence. For fixed $P,Q$, put $D_0=\dim\{A:PA=AQ\}$. The Jordan calculation in §4 gives
$$
D_0\le \sqrt{z_Pz_Q}\le \tfrac12((n/b)z_P+(b/n)z_Q).
$$
Grouping $P,Q$ by similarity classes as in §4, the exponent in the expected count apart from $O_C(n)$ is at most
$$
b^2-z_P+n^2-z_Q-r_0(N-D_0)
\le (1-r_0n/(2b))(b^2-z_P)
    +(1-r_0b/(2n))(n^2-z_Q)\le0.
$$
This proves the required mean estimate.

For $m<r_0$ and decision with a witness, enumerate all target bases at cost $q^{O_C(1)}$. It remains to compare two ordered systems of linear maps by independent domain and range changes. Here is an elementary deterministic $q^{O_C(n)}$ method, included to cover small fields. Regard such systems as representations with two vector spaces and the prescribed arrows. A morphism is a pair of linear maps commuting with the arrows. Morphism spaces, including endomorphism algebras, are found by linear equations on the two spaces.

Let the systems be $A,B$ of matching dimensions and let $W$ be the direct sum of the two vertex spaces of $A$. If $W=0$ we are done. Otherwise find a minimal nonzero subspace $U$ invariant under $\operatorname{End}(A)$ by trying the spans $\operatorname{End}(A)v$ for all nonzero $v\in W$ and minimizing dimension. Every nonzero member of $U$ generates it. Take bases of morphisms $f:A\to B$ and $g:B\to A$. Some composite $gf$ must act nontrivially on $U$ if $A\simeq B$, since then the identity is a linear combination of such composites. If none does, reject. Otherwise choose $v\in U$ with $gfv\ne0$ and solve for $a\in\operatorname{End}(A)$ with $agfv=v$. Put $h=ag$.

Split $A$ into the stable image and stable kernel of $hf$, and $B$ similarly for $fh$, using powers of exponent at least the total dimension. These are direct sums of representations because the endomorphisms commute with all arrows. On the stable images $f$ is an isomorphism, with inverse obtained from $h$ and the inverse of $hf$ there. Indeed $f,h$ exchange the stable images and the two composites are invertible on them. This splits off a nonzero common summand. Recurse on the kernels, rejecting unequal vertex dimensions, and combine the isomorphisms.

For completeness, cancellation here follows by decomposing each representation into indecomposables by successive splittings. Endomorphisms of an indecomposable are invertible or nilpotent by the same stable image decomposition. Nonunits are closed under sums, since if two summed to a unit, multiplying by its inverse on the left would express $1=x+y$ for two nonunits, impossible as $1-x$ is invertible for nilpotent $x$. Given two decompositions of a common representation, project from a summand of the first through each summand of the second and back. The sum is identity so one composite is a unit. Then the corresponding projection onto that second summand is split injective, hence an isomorphism by indecomposability. Replacing the latter summand by the former keeps a direct sum with the same complement. Quotienting by it and inducting gives uniqueness with multiplicities and thus cancellation. The recursion has at most $n+b$ steps.

## 6. Tensors and kernel charges

Represent a tensor by its pencil $A:k^m\to \operatorname{Hom}(k^n,k^b)$. The comparison equations are $P A(x)=A'(gx)Q$ with $P,Q,g$ invertible, using dual coordinates where necessary. Reject unequal pencil ranks. Conditional on kernel dimension $j$, the image is a uniform $u=m-j$ plane. Counting killed subspaces gives
$$
\Pr(j)\le 4q^{-j(N-m+j)} .
$$
Any image equivalence lifts by matching kernels and lifts of bases, and all lifts can be enumerated by trying at most $q^{mj}$ differences with image in the target kernel. The function $B(m)=m(N-m)/(2b^2)$ has absolute slope at most $1/2$ on $[0,N]$. For decision with one witness we use a single lift, so after factoring out $q^{B(m)+O_C(n)}$ the sum is bounded by a constant times $\sum_{j\ge0}q^{j/2-j^2}$. For listing with $m\le N/2$ and $u\ge r_0$ the same sum suffices even after counting all lifts, since $N-2m\ge0$.

For $u<r_0\le m$ we bound the average size of the full image transporter list by averaging before conditioning the $u$ basis maps on independence. Enumerate all $q^{O_C(1)}$ possible ordered target bases and use the dimension check of §5 on the entire tuple. This gives cost bounded by $q^{O_C(n)}$ times the mean endomorphism count for $u$ unrestricted random slices. This count is at most $q^{(r_0-u)N+O_C(n)}$ since deleting $r_0-u$ matrix equations increases each term in the expectation in §5 by at most $q^{(r_0-u)N}$. This also works for an empty tuple. Including the kernel probability and lifts gives exponent at most
$$
(r_0-u)N-j(N-2m+j)+O_C(n).
$$
When $m\le 4r_0$, $r_0-u\le j$ gives the result. When $4r_0<m\le N/2$, $j>3r_0$ and $N-2m+j=N-m-u\ge N/2-r_0>N/3$ for large $n$. Thus this exponent also fits the claimed bound. The estimates hold after arbitrary source changes and target choices. Exhaustive search handles bounded $n$ with the constant depending on $C$.

## 7. Canonical representatives in polynomial space

Suppose $(L+1)b\le\min(m,N-m)$. A deterministic algorithm returns a canonical representative of the matrix space and a change of bases to it on every input, using polynomial working space. Its mean bit time with arbitrary source presentation is at most
$$
q^{\,m(N-m)/b^2+O_C(n)} .
$$
Indeed use the same deterministic choice between the space and its annihilator at a given dimension. Enumerate **all** $d$-spaces as marks, with $d$ as in §3 after the dimension choice. Stream the records one at a time and retain the least, together with its bases. The set of records is invariant under all basis changes because all marks are included. The retained matrix space in the selected coordinates belongs to the orbit, and taking the annihilator back when needed gives the claimed representative. If no records exist, choose the least reduced basis over the full orbit by exhaustive enumeration. Absence of records is invariant and its probability is bounded by §4. The number of marks is at most $4q^{d(n-d)}$ and every nested loop of §2 and §3 can retain just its current choices. This proves the estimate. The same result holds for injective tensor pencils drawn uniformly subject to injectivity, by choosing the reduced ordered basis of the canonical image for the labels.

## 8. Scope

At fixed field size the bound is subexponential in the original width when $m/N\to1$ and $n\to\infty$ with bounded aspect ratio. It leaves the fixed-field $q^{o(m)}$ question open when both $m$ and $N-m$ are proportional to $N$. The mark count itself limits this method. If two universal lists of $d$-spaces guarantee a match under every domain change, averaging the number of matches over $\mathrm{GL}_n(k)$ shows that their size product is at least $ {n\brack d}_q$. The two lists in §3 attain this lower bound up to $q^{O(n)}$. A smaller leading exponent would require a different choice of marks or a way to avoid explicitly processing universal lists of this dimension.
