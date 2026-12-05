# Powers of two and the row permanent

Let $P_n=\sum_{\sigma\in S_n} e_{\sigma(1)}\otimes\cdots\otimes e_{\sigma(n)}$, and let $b_n$ be its geometric Segre border rank, with one independently variable factor for each row. The conjecture is $b_n=2^{n-1}$. We prove this formula for a class of Laurent-series decompositions in every size, give a row-grouping inequality for unrestricted border rank, and prove the unrestricted seven-row bound $60\le b_7\le64$ in characteristics zero and two.

The literature distinguishes the rank models. Han proves the conjectured value for border Waring rank in characteristic zero. Liu gives the ordinary tensor rank in characteristic different from two, and the five-row Segre border rank in characteristics zero and two. Han, Ju and Kim give the characteristic-zero lower bound 55 at seven rows. [Han](https://arxiv.org/abs/2609.09141) · [Liu on ordinary rank](https://hexagonmath.org/2611.01113v1) · [Liu on five rows](https://hexagonmath.org/2611.01116v1) · [Han, Ju and Kim, Theorem 5.6](https://arxiv.org/html/2503.12032v1)

## An exact formula under a pole-order bound

Work over $K[[t]]$ for any field $K$. Normalize the coefficient of $e_1$ in each row vector to one, absorbing the scalars into the summand weights. Consider all decompositions

$$
T(t)=\sum_{s=1}^r\lambda_s(t)\bigotimes_{i=1}^n
\left(e_1+\sum_{j=2}^n u_{sij}(t)e_j\right),
\qquad T(t)\in (K^n)^{\otimes n}[[t]],\quad T(0)=P_n .
$$

**Theorem 1.** Suppose that for some positive integer $a$, every $u_{sij}$ belongs to $t^a K[[t]]$ and every $\lambda_s$ belongs to $t^{-(n+1)a}K[[t]]$. Then $r\ge2^{n-1}$. Equality is attainable. If $u_{sij}(t)=t c_{sij}$ with arbitrary constants chosen independently for every summand, row and column, the same sharp bound holds for **arbitrary** Laurent-series weights.

**Proof.** Index a square matrix by two subsets $S,T$ of $\{2,\dots,n\}$. Write $S=\{s_1<\cdots<s_p\}$ and $T=\{h_1<\cdots<h_q\}$. In term $\ell$ put

$$
L_{S\ell}=\prod_{i=1}^p u_{\ell,i,s_i},
\qquad R_{\ell T}=\prod_{i=1}^q u_{\ell,n-q+i,h_i},
\qquad M=L\,\operatorname{diag}(\lambda_\ell)\,R .
$$

Its rank over $K((t))$ is at most $r$. If $p+q\le n$, the first $p$ and last $q$ row positions are disjoint, so $M_{ST}$ is an actual coefficient of $T(t)$ with every unused row set to label one. This coefficient is integral. If $p+q<n-1$, at least two rows have label one and its reduction is zero. If $p+q=n-1$, its reduction is one exactly when $T=S^c$.

The only entries outside this argument have $p+q\ge n+1$. Each term contributing to such an entry has valuation at least $(p+q)a-(n+1)a\ge0$, even when a row position appears twice. Thus all of $M$ is integral. Replace the column label $T$ by $U=T^c$ and order rows and columns by subset size. The reduction vanishes for $|S|<|U|$ and equals the identity within each equal-size block. Its determinant after this reordering is one. It follows that $r\ge2^{n-1}$.

For straight lines, keep only $\alpha_\ell=[t^{-(n-1)}]\lambda_\ell$ and replace each weight by $t^{-(n-1)}\alpha_\ell$. For a word with $k$ non-anchor labels the product of its row coordinates in each term is exactly $t^k$ times a constant. If $k<n-1$, integrality of the original tensor forces its coefficient at degree $k-(n-1)$ to vanish. If $k=n-1$, the same extraction gives precisely the target coefficient. The replacement tends to zero on every word with $k=n$. It therefore gives an integral decomposition with the same limit and with pole order at most $n-1$, to which the first part applies.

For equality, use the $2^{n-1}$ terms

$$
t^{-(n-1)}\sum_{S\subseteq\{2,\ldots,n\}}(-1)^{n-1-|S|}
\left(e_1+t\sum_{j\in S}e_j\right)^{\otimes n}.
$$

Inclusion–exclusion keeps just the words using all $n-1$ non-anchor labels. At degree $n-1$ before division, each label including the anchor occurs once. This also proves the unrestricted upper bound over every field. $\square$

The proof works whenever the entries with overlapping row positions extend integrally. A general Segre degeneration can have higher-order changes in the row vectors and larger poles in the weights. Integrality of the original tensor controls the disjoint-row entries. Establishing the unrestricted formula requires an argument for these other degenerations as well.

## An unconditional row-grouping inequality

For a composition $n=k_1+\cdots+k_m$ with $m\ge2$, let $Q$ be the $m$-factor tensor with basis entries indexed by subsets $I_j\subseteq[n]$ of size $k_j$. Its coefficient is one when the subsets partition $[n]$ and zero otherwise. In every characteristic,

$$
b_n\ \ge\ \underline R(Q)+\sum_{j=1}^m(b_{k_j}-1).
$$

To prove this, embed each subset space as the span $H_j$ of the sums of all orderings of each $I_j$ in the corresponding group of row slots. Then $P_n$ is the image of $Q$ under the tensor product of these embeddings. Every nonzero element of $H_j$ has row border rank at least $b_{k_j}$: project every row onto the coordinates of any subset with nonzero coefficient. The projected tensor is a scalar multiple of $P_{k_j}$.

In a generic length-$r$ decomposition approaching $P_n$, assign disjoint sets of $b_{k_j}-1$ marked terms to the groups. If there are fewer terms, assign all of them, using at most this capacity per group. The limiting span $W_j$ of the assigned products in group $j$ consists of tensors of border rank at most the number of assigned products. Indeed every vector in the limit span is the specialization of a vector in the generic span, by extending a basis of the Grassmannian tautological bundle over a valuation ring. Thus $W_j\cap H_j=0$. Project group $j$ by a map that vanishes on $W_j$ and inverts the embedding on $H_j$. Lift it to an integral map vanishing on the generic marked span by using an adapted basis. Each marked term vanishes exactly in its assigned group. The projected sum specializes to $Q$, which is nonzero, and every surviving generic term is simple across the groups. This gives the inequality, including the case in which assigning every term would leave an empty sum.

In particular $b_n\ge\binom nk+b_k+b_{n-k}-2$. The ordinary middle matrix flattening and the upper bound above also give $\lim_{n\to\infty} b_n^{1/n}=2$. Neither statement establishes exact doubling at every step.

## An unrestricted seven-row lower bound

**Theorem 2.** The geometric Segre border rank of $P_7$ is between 60 and 64 in characteristics zero and two. These bounds also hold away from a finite set of odd primes.

Group rows 1 and 2 by $a\otimes b\mapsto a\wedge Db$ and rows 3 and 4 by $a\otimes b\mapsto a\wedge Eb$. Leave rows 5, 6 and 7 as singletons. Write $F_{D,E}(T)$ for exterior multiplication by this grouped tensor from multidegree $(1,3,0,5,6)$ to $(3,5,1,6,7)$. The square matrix has side 36015. On any nonzero grouped product of two decomposable bivectors and three vectors, its rank is

$$
c=\binom51\binom53\binom60\binom65\binom66=300.
$$

This follows by choosing a basis adapted to the vector or plane separately in each exterior factor. The source basis masks disjoint from the added masks map bijectively onto an image basis.

Over $\mathbb F_2$ specify the two endomorphisms $D_0,E_0$ by their seven column masks with the least significant bit representing $e_1$:

$$
D_0=(0,1,8,16,100,88,12),\qquad E_0=(0,1,16,92,28,112,100).
$$

Both maps send $e_1$ to zero and $e_2$ to $e_1$. They preserve $\langle e_3,\ldots,e_7\rangle$, with $D_0e_3=e_4$ and $E_0e_3=e_5$. Put $F=F_{D_0,E_0}(P_7)$ and write $M(q)$ for multiplication by an already grouped tensor. For

$$
q_{jh}=(e_1\wedge e_j)\otimes(e_1\wedge e_h)\otimes e_1^{\otimes3},
$$

the full rank is 16384, and the ranks of $F$ from $\ker M(q_{jh})$ to $\operatorname{coker}M(q_{jh})$ are as follows.

| | $h=2$ | $h=5$ |
|---|---:|---:|
| $j=2$ | 16032 | 16082 |
| $j=4$ | 16090 | 16121 |

The verifier below computes these five ranks by elimination over $\mathbb F_2$. We explain why these four choices cover the pole case.

**The five marked terms.** Assume a length-59 border decomposition. Form the projective incidence of 59 ordered Segre points, coefficients up to common scale, their projective sum, and the following flags. For the first pair of rows write $(a_\ell,b_\ell)$ for the vectors in term $\ell$. Record the flag generated successively by $(b_1,b_2,b_5)$ and the flag generated by $(a_2,a_5)$ in their natural orders. For the second row pair use the same construction with term numbers $(3,4,5)$ in place of $(1,2,5)$. Take the graph on the open set with expected flag dimensions and nonzero sum, and its reduced closure over $\mathbb Z$. To record coefficients invariantly use the projectivization of the direct sum of the 59 tautological tensor lines. The graph closure is integral and projective over tensor space. Its closed image contains the secant in every fibre: the defining open is dense in each space of decomposition parameters, and its graph lies in the chosen Zariski closure over the integers.

If the geometric fibre of this incidence over $[P_7]\bmod2$ is nonempty, the upper triangular Borel subgroup has a fixed point in it. Indeed the permanent in characteristic two is the alternating determinant tensor, so the common action preserves its projective class. All recorded lines at the fixed point are $ke_1$ and all recorded $d$-planes are the standard initial $d$-planes. Take a valuation ring $R$ witnessing specialization from the generic point of the graph closure to this point, extending residue and fraction fields if necessary. Its fraction field carries an actual decomposition and its residue field $k$ has characteristic two. A projective unit coordinate normalizes the tensor to have reduction $P_7$. This also allows mixed-characteristic lifts. [Stacks Project, Lemma 26.20.4](https://stacks.math.columbia.edu/tag/01J8)

For the first row pair choose an integral domain basis adapted to its three source flags and reducing to the standard basis. Choose a primitive vector on $a_2$ reducing to $e_1$. Define $D$ on the first three domain basis vectors by zero, that primitive vector, and $e_4$, respectively, and lift the remaining columns of $D_0$ arbitrarily. This kills term 1 in the grouped map because $Db_1=0$ and term 2 because $Db_2\in a_2$. The third source flag contains $b_5$. Consequently $a_5$ and $Db_5$ both lie in the integral three-plane $\langle a_2,a_5\rangle_R+Re_4$, where the first summand denotes the recorded plane. Its reduction is $\langle e_1,e_2,e_4\rangle$. The same construction for $E$, with $e_5$ as the third image, kills terms 3 and 4 and puts the second marked bivector of term 5 in a plane contained on reduction in $\langle e_1,e_2,e_5\rangle$. These constructions use split flags over the valuation ring and preserve the prescribed reductions $D_0,E_0$.

The full matrix of the normalized sum is now integral, reduces to $F$, and has at most 55 generic products left. If the fifth term also vanishes, its rank on reduction is at most $54c=16200$, already impossible. Otherwise write that term as $\lambda M(q_R)$, normalizing both of its bivectors and its three vectors to primitive integral representatives. Each limiting marked plane contains $e_1$, since it contains the corresponding marked first-row line. Its second direction modulo $e_1$ lies in $\langle e_2,e_4\rangle$ for the first plane and $\langle e_2,e_5\rangle$ for the second. The three remaining lines are $ke_1$. The generic difference between the full integral matrix and $\lambda M(q_R)$ has rank at most 16200.

**Finite coefficient.** If $\lambda\in R$, reduction gives $\operatorname{rank}(F-\bar\lambda M(\bar q))\le16200$. The torus $\operatorname{diag}(s^5,s^5,s^{-2},s^{-2},s^{-2},s^{-2},s^{-2})$ has determinant one and commutes with both twists. It fixes the grouped permanent. Every component of $\bar q$ contains at least five occurrences from the first two coordinates, one from each plane and one from each remaining row. Its torus weight is positive, so it tends to zero. Closedness would give $\operatorname{rank} F\le16200$, contradicting 16384.

**Pole.** Otherwise $\lambda^{-1}$ belongs to the maximal ideal. The generic and reduced simple matrices both have rank 300. A unit minor permits integral source and target operations putting $M(q_R)$ in the form $\operatorname{diag}(I_{300},0)$. Write the full integral matrix in these bases as $\left(\begin{smallmatrix}A&B\\ C&H\end{smallmatrix}\right)$. The inverse of $A-\lambda I$ has entries in the maximal ideal. Eliminating the leading block of the difference over the fraction field shows

$$
\operatorname{rank}\!\left(H-C(A-\lambda I)^{-1}B\right)\le16200-300=15900.
$$

This matrix reduces to the intrinsic map from $\ker M(\bar q)$ to $\operatorname{coker}M(\bar q)$ induced by $F$. The same torus distinguishes the two allowed second directions in each plane. Its limit sends the two lines in the respective quotients to one of the four pairs in the table. Along this degeneration the simple rank is constant, so the kernels and cokernels are vector bundles and the compression rank bound is closed. Every entry of the table exceeds 15900, a contradiction.

The characteristic-two fibre is therefore empty. Pull the closed image back along the integer section $[P_7]$. Its inverse image omits 2, and hence the generic point, and is contained in a finite set of odd primes. This proves the lower bound in the stated characteristics. The upper bound is the inclusion–exclusion formula in Theorem 1. $\square$

## Reproducing the seven-row certificate

The C++20 code sums the 5040 permutations. It assembles the exterior matrix in the subset basis, combines repeated entries in characteristic two and performs binary Gaussian elimination. The two distinguished coordinates have the same weight and the other five have a second common weight. These weights split the elimination into independent blocks. For each of the four marked products, deleting source masks disjoint in every factor restricts to its kernel. Deleting target masks containing the added mask in every factor quotients by its image.

~~~cpp
// Compile with a C++20 compiler. No external libraries.
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <utility>
#include <vector>

using Masks = std::array<int, 5>;
using Byte = std::uint8_t;
const Masks domain{1,3,0,5,6}, range{3,5,1,6,7};
std::array<std::vector<int>, 8> subsets;
int subset_index[128], weight[128];

void initialize() {
    for (unsigned m=0; m<128; ++m) {
        auto& slice=subsets[std::popcount(m)];
        subset_index[m]=static_cast<int>(slice.size());
        slice.push_back(m);
        for (int i=0; i<7; ++i) if ((m>>i)&1)
            weight[m] += i<2 ? 1 : 16;
    }
}

int index_of(const Masks& tuple, const Masks& degrees) {
    int index=0;
    for (int g=0; g<5; ++g)
        index=index*static_cast<int>(subsets[degrees[g]].size())+subset_index[tuple[g]];
    return index;
}

std::vector<Masks> basis(const Masks& degrees) {
    std::vector<Masks> result;
    Masks m{};
    auto visit=[&](auto&& self,int g)->void {
        if (g==5) { result.push_back(m); return; }
        for (int mask:subsets[degrees[g]]) { m[g]=mask; self(self,g+1); }
    };
    visit(visit,0);
    return result;
}

int tuple_weight(const Masks& t) {
    int w=0;
    for (int m:t) w+=weight[m];
    return w;
}

using Column=std::vector<std::pair<int,Byte>>;
std::vector<Column> assemble(std::size_t ncolumns) {
    const int coeff[2][7]={
        {0,1,8,16,100,88,12},
        {0,1,16,92,28,112,100}
    };
    std::array<int,7> p{0,1,2,3,4,5,6};
    std::vector<Column> mat(ncolumns);
    do {for(int mask1=coeff[0][p[1]]&~(1<<p[0]);mask1;mask1&=mask1-1)
        for(int mask2=coeff[1][p[3]]&~(1<<p[2]);mask2;mask2&=mask2-1){
        // Each selected binary summand contributes one to its matrix entry.
        int v=1;
        Masks add{(1<<p[0])|(mask1&-mask1),(1<<p[2])|(mask2&-mask2),
                    1<<p[4],1<<p[5],1<<p[6]};
        Masks s{},t{};
        auto visit=[&](auto&& self,int g)->void {
            if (g==5) {
                mat[index_of(s,domain)].emplace_back(index_of(t,range),v);
                return;
            }
            for (int m:subsets[domain[g]]) if (!(m&add[g])) {
                s[g]=m; t[g]=m|add[g]; self(self,g+1);
            }
        };
        visit(visit,0);
    }} while (std::next_permutation(p.begin(),p.end()));
    return mat;
}

struct Block { std::vector<int> columns,rows; };
int block_rank(const std::vector<Column>& mat,const Block& b,const std::vector<int>& loc,
               const std::vector<bool>& omit_col,const std::vector<bool>& omit_row) {
    int rank=0, n=static_cast<int>(b.rows.size());
    // Gaussian elimination over F2, storing 64 binary rows in each word.
    const int words=(n+63)/64;
    std::vector<std::vector<uint64_t>> pivot(n);
    for(int c:b.columns)if(!omit_col[c]){
       std::vector<uint64_t> v(words);
       for(auto [i,a]:mat[c])if(!omit_row[i])v[loc[i]/64]^=uint64_t(1)<<(loc[i]%64);
       for(int w=0;w<words;w++)while(v[w]){
          int j=w*64+std::countr_zero(v[w]);
          if(pivot[j].empty()){pivot[j]=std::move(v);rank++;goto next;}
          for(int z=w;z<words;z++)v[z]^=pivot[j][z];
       }next:;
    }
    return rank;
}

int main() {
    initialize();
    const auto src=basis(domain), dst=basis(range);
    assert(src.size()==36015 && dst.size()==36015);
    const auto mat=assemble(src.size());
    std::map<int,Block> blocks;
    std::vector<int> loc(dst.size());
    for (int i=0;i<(int)dst.size();++i) {
        auto& rows=blocks[tuple_weight(dst[i])].rows;
        loc[i]=static_cast<int>(rows.size()); rows.push_back(i);
    }
    for (int i=0;i<(int)src.size();++i) {
        int w=tuple_weight(src[i])+weight[127];
        blocks[w].columns.push_back(i);
        for (auto [j,a]:mat[i]) assert(tuple_weight(dst[j])==w);
    }
    std::vector<bool> omit_col(src.size()), omit_row(dst.size());
    std::map<int,int> raw_blocks;
    int raw=0;
    for (const auto& [w,b]:blocks) {
        raw_blocks[w]=block_rank(mat,b,loc,omit_col,omit_row);
        raw+=raw_blocks[w];
    }
    std::cout<<"Full rank "<<raw<<'\n';
    assert(raw==16384);
    int minimum=raw;
    for (int j:{1,3}) for (int h:{1,4}) {
        Masks q{1|(1<<j),1|(1<<h),1,1,1};
        for (int i=0;i<(int)src.size();++i) {
            bool active=true;
            for (int g=0;g<5;++g) active &= !(q[g]&src[i][g]);
            omit_col[i]=active;
        }
        for (int i=0;i<(int)dst.size();++i) {
            bool image=true;
            for (int g=0;g<5;++g) image &= (q[g]&dst[i][g])==q[g];
            omit_row[i]=image;
        }
        assert(std::count(omit_col.begin(),omit_col.end(),true)==300);
        assert(std::count(omit_row.begin(),omit_row.end(),true)==300);
        int total=0;
        for (const auto& [w,b]:blocks) {
            bool changed=std::any_of(b.rows.begin(),b.rows.end(),[&](int i){return omit_row[i];})
                      || std::any_of(b.columns.begin(),b.columns.end(),[&](int i){return omit_col[i];});
            total+=changed ? block_rank(mat,b,loc,omit_col,omit_row) : raw_blocks[w];
        }
        minimum=std::min(minimum,total);
        std::cout<<total<<(h==4?'\n':' ');
    }
    std::cout<<"Minimum of four compressions "<<minimum<<'\n';
    assert(minimum==16032);
    
}
~~~
