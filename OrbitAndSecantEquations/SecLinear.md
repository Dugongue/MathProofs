# Exponential degree on a pencil for three-factor Segre secants

Work over an algebraically closed field $\mathbb F$. Tensor rank and border rank are taken for three ordinary tensor factors. Write $V_r$ for the reduced affine cone of border rank at most $r$.

**Theorem.** There is a fixed number $m$ such that, for every sufficiently large $r$, an affine line of tensors in format $m\times r\times r$ meets $V_r$ in a finite set of at least $2^{\Omega(r)}$ distinct points. In particular the same holds in cubic format $r\times r\times r$.

Every polynomial vanishing on $V_r$ and nonzero at **any** other point of this line has degree $2^{\Omega(r)}$ or higher. Consequently even set-theoretic defining equations require this degree. The conclusion concerns ordinary degree. Unrestricted circuits can have exponentially large degree.

The key is to count invariant planes of one endomorphism while using just a linear number of tensor coordinates per matrix side. We first give the transfer to border rank, as it also applies to other matrix data.

## 1. Alternating matrices and compression

For $d$ fixed and finite-dimensional spaces $E,F$, consider an alternating array $C_{ij}:E\to F$, $1\le i,j\le d$. Here alternating means $C_{ii}=0$ and $C_{ji}=-C_{ij}$ even in characteristic two. Call it realizable in dimension $h$ if
$$
             C_{ij}=P_iQ_j-P_jQ_i
$$
for maps $Q_i:E\to K$, $P_i:K\to F$ through an $h$-space $K$.

**Transfer.** Put $e=\dim E$, $f=\dim F$. There are tensors $\mathcal T(C)$ given by affine-linear functions of $C$, of format $(d+1)\times N\times N$ with $N=O_d(e+f)$, such that
$$
 \mathcal T(C)\in V_{N+h}
 \quad\Longleftrightarrow\quad
 C\in\overline{\{\text{arrays realizable in dimension }h\}}.
$$
Any larger $N$ works as well.

**Proof, construction and necessity.** Take $H=E\oplus L\oplus F$ of dimension $N$. On this space use the identity slice and $d$ matrices $A_i$ with just two possibly nonzero blocks
$$
                B_i:E\to L,\qquad D_i:L\to F .
$$
Require $D_iB_j-D_jB_i=-C_{ij}$. To achieve this take $d$ copies of $E$ in $L$ with $B_i$ the corresponding inclusion. Take $D_iB_j=-C_{ij}$ for $i<j$ and zero otherwise. Let $D_i$ vanish on the remaining coordinates of $L$.

On the open chart with first slice invertible, normalize by left multiplication by its inverse. A tensor of rank at most $N+h$ is a limit of ones admitting a decomposition with all first-slice coefficients nonzero, by perturbing those coefficients. After normalization the remaining matrices have the form $X\Lambda_i Y$ with $XY=I_N$ and $\Lambda_i$ diagonal on an $(N+h)$-space, using zero summands if needed. Then
$$
 -[X\Lambda_iY,X\Lambda_jY]
 =X\Lambda_i(I-YX)\Lambda_jY-X\Lambda_j(I-YX)\Lambda_iY.
$$
The idempotent $I-YX$ has rank $h$. Taking the block from $E$ to $F$ and passing to the closure proves necessity. This is the simultaneous version of the commutator argument of Strassen.

**Proof, sufficiency.** Assume first that $C$ is realizable. Extend $L$ to $L'=L\oplus K$, replacing $B_j$ by $(B_j,Q_j)^{\mathsf T}$ in block notation and $D_i$ by $(D_i,P_i)$. Write the resulting maps as $B'_j,D'_i$. The products $\beta_{ij}=D'_iB'_j$ satisfy $\beta_{ij}=\beta_{ji}$. The enlarged matrices commute.

Here is a stable diagonalization argument, since mere commutativity would be insufficient. Allow
$$
            \dim L\ \ge\ de+d(e+f)+2\binom{d+1}{2}\min(e,f).
$$
Stack the $D'_i$ vertically to get $D:L'\to F^d$ and concatenate the $B'_j$ horizontally to get $B:E^d\to L'$. By using disjoint unused parts of $L$ for a small injective perturbation of $B$ and a small surjective perturbation of $D$, assume $B$ injective and $D$ surjective without changing $DB=\beta$. It will suffice to take a limit at the end.

Write
$$
           \beta_{ij}=\sum_p w_{pi}w_{pj}x_p y_p ,
 \qquad w_p\in \mathbb F^d,\ x_p\in F,\ y_p\in E^*,
 \qquad \sum_p w_{pi}x_p y_p=0 .
$$
Indeed the symmetric scalar matrices are spanned by $ww^{\mathsf T}$ for coordinate vectors and their pairwise sums. Each matrix coefficient in this basis has rank at most $\min(e,f)$. Split every term with vector $w$ into two with vectors $w,cw$, for $c\ne0,1$, multiplying the two rank-one matrices by constants $\lambda,\mu$ satisfying $\lambda+c^2\mu=1$, $\lambda+c\mu=0$. This works in all characteristics. Add at most $d(e+f)$ terms with $x_p=0$ or $y_p=0$ to make the maps
$$
         \widetilde B_j=(w_{pj} y_p)_p,\qquad
         \widetilde D_i=(w_{pi} x_p)_p
$$
jointly injective and jointly surjective in the concatenated and stacked senses, respectively. The first display gives rows, the second columns. Fill out to $\dim L'$ by zero terms.

The two factorizations of $\beta$ are related by a change of basis on $L'$. Indeed the isomorphism $Bv\mapsto \widetilde Bv$ identifies the intersections of the two images with the respective kernels of $D,\widetilde D$. Extend it to an isomorphism on those kernels, then lift a common basis of a complement of the image of $\beta$ in $F^d$. This gives the required change of basis.

Use the tilded form and add diagonal entries $\epsilon w_{pi}$ to the middle block of each enlarged matrix. For $\epsilon\ne0$ the middle basis vectors $e_p$ give simultaneous eigenvectors $(0,e_p,x_p/\epsilon)$. All of $F$ is a common zero eigenspace in the sense that every matrix kills it. Vectors
$$
                   (v,-(y_p v)_p/\epsilon,0),\quad v\in E,
$$
are also killed, by the first-moment identity. These vectors give a common eigenbasis. Thus the enlarged tensor with identity slice has border rank at most $N+h$. Projecting back to $H$ on both matrix sides gives the desired tensor. Closedness and the affine-linear construction give sufficiency throughout the closure. $\square$

## 2. Encoding an invariant subspace

Fix an $h$-space $K$, and identify $H_0=X\oplus Y$ with $K\oplus K$. Use $E=H_0\oplus E_+$ and $F=H_0\oplus F_+$. Fix endomorphisms $a,d_0$ of $K$ and put $g=a-d_0$. (The number of indices is still denoted by $d$.) Fix maps $L:K\to F_+$ and $R:E_+\to K$.

The desired subspace is the graph $\{(Ay,y): y\in K\}$ of an endomorphism $A$ satisfying
$$
                  d_0 A=Aa,\qquad LA=0,\qquad AR=0.
$$
Assume also $a(\operatorname{im}R)\subseteq\operatorname{im}R$. We want invariance under a distinguished operator and a list of auxiliary operators on $H_0$,
$$
             N_J=\begin{pmatrix}e_J&f_J\\g&h_J\end{pmatrix},
 \qquad      N_i=\begin{pmatrix}e_i&f_i\\0&h_i\end{pmatrix}
 \quad (i\in\mathcal I),
$$
where $a h_i=h_i a$ for each auxiliary operator. The symbol $h_i$ denotes a matrix.

We construct an alternating array on indices $1,2,J,\mathcal I,p,q$. Its entries are affine-linear in the $f_i$ and $f_J$ for fixed other data. For now list the blocks from $H_0$ to $H_0$. Set $C_{21}=I$, $C_{j2}=N_j$ and
$$
 C_{j1}=
 \begin{pmatrix}a_j&h_j-e_j\\0&d_j\end{pmatrix}
 \qquad(j\in\{J\}\cup\mathcal I),
$$
where $(a_J,d_J)=(a,d_0)$ and $(a_i,d_i)=(0,0)$ for $i\in\mathcal I$. For $i,l\in\mathcal I$ set
$$
 C_{il}=\begin{pmatrix}0&e_i h_l-e_l h_i\\0&0\end{pmatrix},
 \qquad
 C_{Ji}=\begin{pmatrix}
  -e_i a & e_J h_i-e_i h_J-f_i a\\0&-d_0 h_i
 \end{pmatrix}.
$$
All these entries are zero elsewhere. The remaining blocks are defined by
$$
 \begin{array}{llll}
 C_{p1}=(0,L), & C_{p2}=(-L,0), &
 C_{pJ}=(-La,-Lh_J), & C_{pi}=(0,-Lh_i),\\
 C_{1q}=\binom{R}{0}, & C_{2q}=\binom{0}{R}, &
 C_{Jq}=\binom{-e_J R}{d_0 R}, & C_{iq}=\binom{-e_i R}{0}.
 \end{array}
$$
The first row is from $H_0$ to $F_+$ and the second from $E_+$ to $H_0$. Finally $C_{pq}=LR$ from $E_+$ to $F_+$. Extend by zero blocks and alternation.

**Graph criterion.**

* Any graph as above gives a realization in dimension $h$.
* If the array belongs to the closure of the realizable arrays, there is an invariant $h$-plane $W\subset H_0$ for all $N_j$ with
$$
                 0\oplus\operatorname{im}R\ \subseteq W
                 \ \subseteq\ \ker L\oplus Y.
$$
No graph assumption is needed in this direction.

**Proof.** In the first direction take
$$
 P_1=\binom I0,\quad P_2=\binom A I,\quad
 Q_1=(0,I),\quad Q_2=(-I,A),\quad
 P_j=\binom{A a_j-e_j}{d_j},\quad Q_j=(-a_j,Aa_j-h_j)
$$
on the main blocks. Extend these by zeros. Take $P_p=L$ into the extra rows, $Q_q=R$ on the extra columns and $P_q=Q_p=0$. Invariance says
$$
              f_j=A(a_j-d_j)A+A h_j-e_j A.
$$
Multiplying gives the specified blocks. In particular the only potentially variable part of the upper right block of $C_{Ji}$ is $e_i A a-A a h_i=-f_i a$. The extra blocks use $LA=AR=AaR=0$.

For the second direction work in the open set of arrays whose block $C_{21}:H_0\to H_0$ is invertible. In any realization the full $C_{21}$ has rank at most $2h$, so on the closure it has rank exactly $2h$ in this open set. By regular row and column operations normalize $C_{21}$ to the identity on the main block and zero elsewhere. These operations, applied to every entry, preserve realizability and are the identity at the displayed array. The images of $P_1,P_2$ for a normalized realization sum directly to $H_0$, and $Q_1,Q_2$ vanish on $E_+$. Also
$$
             Q_2P_2=0
$$
by applying $P_2 Q_1-P_1 Q_2$ to $P_2$. Hence $W=\operatorname{im}P_2$ is invariant under the main blocks of all $C_{j2}$, since $C_{j2}P_2=-P_2Q_jP_2$. The extra columns of $C_{2q}$ land in $W$, and the extra rows of $C_{p2}$ kill $W$. These are closed incidence conditions on the normalized data and a Grassmannian. Properness gives a $W$ at the limit, as asserted. $\square$

## 3. Exactly a central binomial coefficient of parameters

Fix $k\ge1$. Use five summands indexed by $0,*,1,2,\infty$ in $H_0$, with dimensions
$$
\begin{array}{c|ccccc}
s&0&*&1&2&\infty\\ \hline
\dim X_s&1&k&k&k&0\\
\dim Y_s&0&1&k&k&k .
\end{array}
$$
Thus $h=3k+1$ and $H_s=X_s\oplus Y_s$ in this table, with the full direct sum denoted by $H_0^{\rm tot}$ to disambiguate the index $0$ from the earlier notation for the whole space.

Identify copies of $K$ so the corresponding coordinate groups match as follows,
$$
                X_0\to Y_*,\qquad X_*\to Y_\infty,\qquad
                X_1\to Y_2,\qquad X_2\to Y_1 .
$$
Give $0,*,1,2,\infty$ scalar labels with only $*$ and $1$ sharing a label. Let $d_0$ act on $X_s$ by its label and $a$ on $Y_s$ by its label. Then the lower left block $g=a-d_0$ acts by isomorphisms on the four displayed pairs. The identifications of matching coordinate groups can be chosen independently, so **any** four isomorphisms can be prescribed this way. Take $L$ the projection to $X_0$ and $R$ the inclusion of $Y_\infty$.

Use among the $N_i$ the five projectors onto the summands, which meet the required commutation condition. For $N_J$ take the isomorphisms $X_0\to Y_*$ and $X_*\to Y_\infty$ above, and two isomorphisms
$$
              U:H_1\to H_2,\qquad V:H_2\to H_1
$$
with invertible lower left blocks, using those blocks for the last two identifications. No other components occur.

Use two more auxiliary operators, each zero on summands other than $H_*$.

* The first sends $(x,b)\in X_*\oplus Y_*\simeq \mathbb F^{k}\oplus \mathbb F$ to $(x,b y_0)\in X_1\oplus Y_1$, identifying $X_*$ with $X_1$ and taking a fixed nonzero $y_0\in Y_1$. Here and below coordinate spaces are over the given field.
* The second sends $(x,b)$ to $\ell(x)-tb$ in $X_0$ for a fixed nonzero linear functional $\ell$.

The first has lower right block commuting with $a$ because $*$ and $1$ have the same label. The second has lower right block zero.

Choose $U,V$ so $VU$ has $2k$ distinct eigenvalues and all its invariant $k$-planes $Z$ are graphs over $Y_1$, with $UZ$ graphs over $Y_2$. Require also that for $Z=\operatorname{graph}(A_Z)$ the scalars
$$
                         \ell(A_Z y_0)
$$
are pairwise distinct. These are simultaneous nonempty open conditions. Indeed first choose an ordered eigenbasis in $H_1$ and distinct nonzero eigenvalues. For each subset of size $k$ the projection condition is a nonzero minor test. For each pair of distinct subsets place a basis vector unique to the first at $(0,y_0)$ and one unique to the second at $(x_0,y_0)$ with $\ell(x_0)=1$. Complete the two subsets by lifting the same remaining basis of $Y_1$, matching their common vectors and using independent differences in $X_1$ for the other unmatched pairs. This is possible since the number of unmatched pairs including the first is at most $k$. Extend their union to a basis. This proves the separation condition for each pair is nonempty, so irreducibility gives a simultaneous choice. Finally for this endomorphism $M$ take $U$ general and $V=MU^{-1}$. The two lower left blocks are invertible on nonempty open sets and each $UZ$ is transverse to $X_2$ on a nonempty open set.

**Counting.** Any plane $W$ supplied by the closure part of the graph criterion splits into $W_s$ by the projectors, with $W_0=0$ and $W_\infty=Y_\infty$. The isomorphisms in both directions imply $W_2=UW_1$ and $VU W_1=W_1$. Hence
$$
                  2\dim W_1+\dim W_*=2k+1 .
$$
In particular $\dim W_1\le k$. Every invariant subspace of dimension at most $k$ is contained in an invariant $k$-plane, by simple spectrum. Thus $W_1$ is transverse in the sense $W_1\cap X_1=0$. The first extra operator embeds $W_*$ into $W_1$ with projection to $Y_1$ of dimension at most one. Therefore $\dim W_*=1$ and $\dim W_1=k$. The two extra operators now force $t=\ell(A_{W_1}y_0)$.

Conversely choose any such invariant $k$-plane $Z$. Take $W_1=Z$, $W_2=UZ$, $W_*$ the span of $(A_Zy_0,1)$ and the prescribed end summands. The sum is invariant and is the graph of a map $A$ which respects the labels, has zero $X_0$ component and kills $Y_\infty$. This gives a realization at the stated scalar.

The transfer therefore gives exactly $\binom{2k}{k}$ parameters. There are $d=12$ indices, counting $1,2,J$, seven auxiliary operators and $p,q$. Both $e$ and $f$ are $O(k)$. Take $k=\lfloor c r\rfloor$ with any sufficiently small fixed $c>0$ and $N=r-h$. This meets the stable size requirement for all sufficiently large $r$. Zero padding the two matrix sides from $N$ to $r$ preserves border rank by inclusion and projection. Taking $m=13$ proves the theorem. $\square$
