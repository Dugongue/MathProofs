# Simultaneous poles in five marked summands of the seven-row permanent

Let \(P_7=\sum_{\sigma\in S_7}e_{\sigma(1)}\otimes\cdots\otimes e_{\sigma(7)}\). The statements below exclude length-63 Segre degenerations under explicit hypotheses on the chosen valuation family. They allow a five-term cluster to have a nonintegral sum. We use a discrete valuation \(\nu\), normalized on a uniformizer \(t\), with residue characteristic two. The hypotheses apply in mixed characteristic as well. Unrestricted equality remains open.

## Exterior matrix and rank budget

Set \(L=\langle e_1,e_2\rangle\). Group rows 1 and 2 by \(v\otimes w\mapsto v\wedge Dw\), and rows 3 and 4 by the analogous map with \(E\). Exterior multiplication from degrees \((1,3,0,5,6)\) to \((3,5,1,6,7)\) on the five groups contributes rank at most \(c=300\) per simple tensor. In a basis adapted to each decomposable factor, precisely the disjoint source masks survive, giving \(c=\binom51\binom53\binom60\binom65\binom66\).

The special twists have binary column masks \(D_0=(0,1,8,16,100,88,12)\) and \(E_0=(0,1,16,92,28,112,100)\), with the least significant bit for \(e_1\). Both preserve \(L\) and its coordinate complement, and send \(e_1\) to zero and \(e_2\) to \(e_1\). The resulting special matrix \(F_0\) has rank \(16{,}384\).

Work after four exact marked removals. To arrange these, record the second-slot line of term 1 and its span with that of term 2, and the corresponding fourth-slot flag for terms 3 and 4. At a simultaneous upper triangular Borel fixed point these flags reduce to the standard \(Ke_1\subset L\), and all marked first-row lines reduce to \(Ke_1\). Lift \(D_0\) in a source basis adapted to its flag, sending the first vector to zero and the second to a primitive representative of the first-slot line of term 2. Lift \(E_0\) in the same way for terms 3 and 4. The four terms vanish exactly. The requisite flags may be recorded in a proper graph incidence before applying the Borel fixed point theorem to the alternating tensor in characteristic two. [Borel fixed point theorem](https://www.jmilne.org/math/Books/iAG2022.pdf#page=364)

Let \(F_R\) be the integral total exterior matrix, \(S_R\) the original tensor sum of five other marked terms, and \(Q_R\) its exterior matrix. A length-63 degeneration gives \(\operatorname{rank}(F_R-Q_R)\le(63-4-5)c=16{,}200\). Set \(q_{22}=(e_1\wedge e_2)^{\otimes 2}\otimes e_1^{\otimes 3}\). The compression of \(F_0\) from the kernel to the cokernel of exterior multiplication by \(q_{22}\) has rank \(16{,}032\). The matrix calculations below use exact binary elimination.

## A pole estimate from two-row spans

Record planes of dimension at most five containing the projected pair products of the five marks. At a Borel fixed point each plane is Borel-stable. None has a nonzero coordinate with both labels outside \(L\). The diagonal torus isolates that weight. For an equal-label weight \(aa\), lowering \(a\) to both labels \(1,2\) yields six nonzero weight components \(aa,a1,a2,11,12,22\). For a distinct-label weight \(ab\), individually lowering \(a\) and \(b\) to \(1\) or \(2\), and jointly lowering to \(1\) and \(2\), yields \(ab,1b,2b,1a,2a,12\). The two orientations of the final word have different ordered positions, so a nonzero orientation survives. In each case six distinct weights contradict the dimension bound.

Let \(\delta>0\) be an order such that all high-high functionals restricted to the recorded lifted pair planes are divisible by order \(\delta\). Require also that the off-diagonal \(L\)-to-complement and complement-to-\(L\) blocks of the two twists have order at least \(\delta\). Let \(\eta>0\) bound the order of the error of the operated total tensor from its special value, using an integral lift supported on words with two low labels. In the discrete normalization one can always take \(\delta=\eta=1\) in these data. If the pole order \(p>0\) of the actual sum \(S_R\) satisfies
\[
 p<\min(2\delta,2\eta),
\]
then the arc is excluded. In particular an original five-term sum with a simple pole is excluded in these Borel-normalized data, even when its individual scalar coefficients have higher poles.

For a word with \(h\) labels outside \(L\), pair up \(\lfloor h/2\rfloor\) disjoint pairs of such slots. Replace each high-high coordinate functional by one with coefficients of order \(\delta\) that agrees on the marked projected products. This is possible by restriction to the recorded direct-summand plane followed by extension by zero on a complement. Their disjoint product gives the same evaluation on each marked product, and therefore on \(S_R\). Its valuation is at least \(\delta\lfloor h/2\rfloor-p\). This bound persists after applying the twists, since each transition from a low to a high label contributes order \(\delta\).

Choose \(p/4<\tau<\min(\eta/2,(3\delta-p)/2)\), with \(\tau\) rational, and ramify to realize its powers. Multiply the operated coefficient with \(h\) high labels by \(t^{\tau(5-h)}\) using the common determinant-one diagonal action. The special tensor has five high labels, and the error retains positive order because the worst negative shift is \(-2\tau\). The marked sum now has positive order in every coefficient, since
\(\delta\lfloor h/2\rfloor-p+\tau(5-h)>0\) for \(0\le h\le7\). The restrictive lower inequalities are at \(h=1,3\), the restrictive upper inequality is at \(h=7\), and \(h=5\) uses \(p<2\delta\). The scaled residual therefore specializes to \(F_0\), contradicting the rank budget.

### The first graded pole direction

One can also record all the three-row projections of the marked span. None of their reductions has a nonzero vector of weight \(22a\) for \(a\ge3\). Write \(c_i\) for the coefficient that puts \(a\) in position \(i\). Lowering \(2\) toward \(1\) gives the three distinct nonzero weights containing \(a\). Lowering \(a\) to \(1\) gives a nonzero \(122\). If \(\sum_i c_i\ne0\), lowering \(a\) to \(2\) gives \(222\). Otherwise lowering \(2\) in \(122\) gives \(112\), with coefficients \(\sum_{i\ne j}c_i=-c_j\), so this component is nonzero. The anchor word supplies a sixth weight, contradicting the dimension bound.

These projected conditions imply that the special original span maps into the single line \(Kq_{22}\) under the two twists. Its words have at most one high label by the pair-plane estimate. A word with one high label and at least two labels \(2\) is excluded by the triple-plane estimate. An all-low word survives the twists only if \(22\) occurs in both pairs. A word with five non-anchor slots vanishes in the special original span: assign one of those slots to each marked point, subtract that point's coordinate value times the anchor coordinate in its assigned slot, and multiply the five modified coordinate forms with the other row coordinates. This functional vanishes on the marked span and reduces to the original word functional. Therefore an all-low surviving word has anchor in the three singleton slots. A word with one high label in a pair would need at least two labels \(2\) in the other pair. A word with one high singleton would need four labels \(2\) in the pairs. The one-high cases are therefore killed. The result controls the first normalized pole direction when its image is nonzero. The saturated span after grouping can still have more directions.

For example, take \(y_i=e_1+a_i t e_2+a_i^4t^N e_3\) for five distinct nonzero \(a_i\) and \(N>4\), and consider the five points \(y_i^{\otimes7}\). Vandermonde combinations, divided by \(t^j\) for \(0\le j\le4\), specialize to the binary divided coefficients of \((e_1+z e_2)^{\otimes7}\) through degree four. These five coefficients are independent and their grouped special image is \(Kq_{22}\). With the constant twists, the \(e_1\wedge e_2\) coordinate on each pair is \(a_i^2t^2\). Multiply the two coordinates by singleton coordinates with powers of \(a_i\) equal to \(0,1,2,3,4\), using zero through three second-label occurrences and one third-label occurrence. After removing row powers of \(t\) and column factors \(a_i^4\), the resulting matrix is Vandermonde. The grouped generic span has dimension five. Thus even a leading line equal to \(Kq_{22}\) leaves four further directions to control.

## A common-plane criterion for deeper simultaneous poles

Suppose the five primitive grouped products specialize to \(q_{22}\). Require that their two planes and three lines agree with the factors of \(q_{22}\) modulo order \(d>0\). Normalize their \(q_{22}\) coefficients to one, and denote the resulting scalar weights by \(\lambda_i\). Let \(h=\max_i(-\nu(\lambda_i))>0\). If \(\Lambda=\sum_i\lambda_i\) has pole order exactly \(h\) and
\[
 h<\min(5d,\,2d+3\eta/2),
\]
then the arc is excluded. This handles depth \(1,2,3\) when \(d,\eta\ge1\), and permits larger orders when the contacts and error orders are larger.

Use the 300 pivot columns of \(M(q_{22})\) whose masks are all disjoint from its factors, with matching pivot rows their unions with the factors. In these bases a normalized term has matrix
\[
 M(q_i)=\begin{pmatrix}I&V_i\\U_i&U_iV_i\end{pmatrix}.
\]
The pivot block is exactly the identity since its entries can only use the \(q_{22}\) word. The bottom-right formula follows from rank 300. Both off-diagonal blocks have positive order. Define the low shift \(\ell\) of an entry to be the number of low labels of its target basis vector minus that of its source. In the Grassmann charts of the two planes and the affine charts of the singleton lines, each lost low label costs order at least \(d\). Therefore each entry of \(U_i,V_i\) has valuation at least \(\max(d,d(7-\ell))\).

Set \(U=\sum_i\lambda_i U_i\), \(V=\sum_i\lambda_i V_i\), and \(C=\sum_i\lambda_i U_iV_i-UV/\Lambda\). In a product through the pivot block, its matching row and column differ in low count by seven. Thus shifts \(\ell_1,\ell_2\) compose to \(\ell=\ell_1+\ell_2-7\), and
\[
 \nu(C_\ell)\ge\max(2d,d(7-\ell))-h.
\]
Choose a rational \(\tau\) with
\[
\max(0,(h-2d)/3)<\tau<\min(d,\eta/2,h/5).
\]
Scale by the diagonal torus above, equivalently multiplying entries of shift \(\ell\) by \(t^{\tau(\ell-2)}\). The total matrix remains integral and reduces to \(F_0\). The marked pivot block is still a scalar pole because \(5\tau<h\). Dividing each scaled off-diagonal block by that same scalar gives positive valuation, since any loss of low shift is offset by \(d>\tau\). The scaled \(C\) also has positive valuation. The lower bound \(\max(2d,d(7-\ell))-h+\tau(\ell-2)\) is minimized at \(\ell=5\), where it is \(2d-h+3\tau>0\).

Integral block row and column operations using those two divided off-diagonal blocks put the scaled marked sum in diagonal block form, with bottom block reducing to zero. The operations are identities on reduction. The residual pivot block is invertible with inverse of positive order, so the Schur complement reduces to the compression of \(F_0\) by \(q_{22}\) of rank \(16{,}032\). The residual rank is at least \(300+16{,}032>16{,}200\).

## Arbitrary pole orders with three shared grouped factors

Suppose five surviving marked products share their two grouped bivector planes and their sixth-row line exactly on the generic fibre. Require these common factors to reduce to
\[
 e_1\wedge(\alpha e_2+\beta e_4),\qquad
 e_1\wedge(\gamma e_2+\delta' e_5),\qquad e_1 ,
\]
with the two parenthesized vectors nonzero. Also require that the fifth- and seventh-row lines of all five marks are contained in integral direct summands reducing to \(E_5=\langle e_1,\ldots,e_5\rangle\). These specialized flag shapes can be obtained by recording the flagged planes and containing five-planes, as in the four-term removal. In the first row pair one records the plane spanned by the first-slot line of term 2 and that of one common-factor representative, and the span of the second-slot lines of terms 1 and 2 and that representative. Use the analogous flags for the second pair with terms 3 and 4. Sending the third vector of the adapted source basis to \(e_4\) and \(e_5\), respectively, gives the displayed constraints after primitive normalization of the bivectors. The exact generic sharing is an additional hypothesis on the chosen lifts.

Under these hypotheses length 63 is impossible, with arbitrary pole orders and arbitrary cancellation among the five scalar coefficients.

Choose primitive representatives of the three common factors. With the tensor factors rearranged, the marked matrix is \(A_R\otimes B_R\), where \(A_R\) is wedge multiplication by those common factors and has generic and special rank 300. The Laurent matrix \(B_R\) maps the seventh-row exterior source to the fifth-row target. Its coimage and image are supported in the designated five-planes, identifying seventh-row vectors with source covectors by top exterior product. Use integral bases splitting \(A_R\) and put \(B_R\) into Smith form within the two designated supports. Let \(s\) count its Smith entries of negative valuation.

**Two or more negative entries.** Retain the \(300s\) polar pivot columns and rows together with the columns outside the full designated coimage support and the rows outside the full designated image support. In the residual matrix the polar block is an integral block minus an invertible Laurent diagonal with all entries of negative valuation. Its inverse has positive order, and its off-diagonal blocks are integral. Hence the Schur complement reduces to the compression of \(F_0\) outside the full designated supports. Those supports each have dimension \(1500\). The determinant-one torus with weights \((5,5,-2,-2,-2,-2,-2)\) fixes \(F_0\), preserves \(E_5\), and reduces each marked plane to one of its two coordinate choices. Dimensions of the compressed source and target remain constant. At the four choices the exact compressed ranks are

| Second label of first plane | Second label of second plane | Rank |
|---:|---:|---:|
| 2 | 2 | 15,752 |
| 2 | 5 | 15,888 |
| 4 | 2 | 15,978 |
| 4 | 5 | 15,967 |

By closedness of the upper rank conditions, the original compression has rank at least \(15{,}752\). Therefore the residual rank is at least \(300s+15{,}752\ge16{,}352\), above the budget.

**Zero or one negative entry.** Any integral part of the marked matrix has strictly positive relative weight for the same torus, because the two common bivectors and sixth row together contribute at least three low labels. With zero negative entries this alone gives the contradiction by specializing and taking the torus limit. With one negative entry, split off its primitive simple matrix by the Smith bases. Its rank is 300, and its pole forces the special compression of \(F_0\) minus the finite residue by this simple matrix to have rank at most \(15{,}900\). The torus removes the finite residue. In the limit the two bivectors have the coordinate choices above, and each polar singleton line lies either in \(L\) or in \(\langle e_3,e_4,e_5\rangle\). All such compressions have rank at least \(15{,}939\), giving the contradiction.

For the last bound, start with the exact ranks \(R_w\) of the torus-weight blocks of \(F_0\). For each of the 16 choices of two coordinate bivectors and two singleton support spaces, compress on both sides by the full selected singleton support spaces and evaluate the resulting ranks \(R'_w\). This larger deletion lower-bounds the rank after deleting only the particular polar line on each side. Independently, let \(a_w,b_w\) be the source codimension and target dimension removed by the actual two lines in block \(w\). These dimensions depend only on the weights of the lines and can be counted on a coordinate representative of each selected space. Then \(\max(R'_w,R_w-a_w-b_w)\) lower-bounds that block after actual compression. Summing gives the certified bound \(15{,}939\) uniformly. In the machine check the four bivector choices give respective minimum bounds \(15{,}939\), \(16{,}009\), \(16{,}077\) and \(16{,}118\).

The same proof permits a marked matrix \(Q_R=A_R\otimes B_R+J_R\) with an integral error \(J_R\) of strictly positive relative weight on reduction. Subtract \(J_R\) from the integral total before Smith reduction. The special rank tests remain valid after the final torus limit, which kills \(\bar J_R\). For example, the three common factors can approximate each of the marks to order strictly greater than the pole order of that mark. Replacing them then gives an error of positive valuation and retains the same \(B_R\) with no restriction on its pole orders.

### Only two shared grouped factors

If the two bivector planes are shared but the sixth-row line varies across the marks, factor out just the common two-plane matrix, of rank \(5\cdot10=50\). The remaining matrix is the exterior operator on the three singleton groups from degrees \((0,5,6)\) to \((1,6,7)\). Assume the fifth- and seventh-row lines again lie in lifted \(E_5\), and the sixth-row lines lie in a lifted \(E_d=\langle e_1,\ldots,e_d\rangle\). The same polar-pivot argument excludes a length-63 degeneration if the singleton operator has at least the following numbers of negative Smith entries.

| \(d\) | Minimum full-support compression rank | Sufficient negative entries |
|---:|---:|---:|
| 2 | 15,315 | 18 |
| 3 | 15,237 | 20 |
| 4 | 15,149 | 22 |
| 5 | 15,057 | 23 |

For the compression, the sixth-row source support keeps every degree-five mask disjoint from at least one allowed label. Its target support keeps every degree-six mask containing at least one allowed label. The analogous masks for rows five and seven are determined by \(E_5\) as before. Exact elimination gives the minimum over the four coordinate bivector choices. Each negative entry contributes 50 independent pivots, so adding that contribution to the listed compression exceeds \(16{,}200\). This test places no bound on their negative orders.

When \(d=2\) and \(\beta\ne0\) in the first common bivector \(e_1\wedge(\alpha e_2+\beta e_4)\), every pole count can be excluded. In a lifted basis of \(E_2\), write \(X,Y\) for the two matrix coefficients indexed by the sixth-row label. Splitting the sixth exterior spaces by their degree in \(E_2\) decomposes the singleton operator into a vertical stack of \(X,Y\) up to order and sign, and five copies of the horizontal stack. Call their negative counts \(s_v,s_h\). The polar pivot count of the whole matrix is \(50(s_v+5s_h)\). If the singleton matrix has a pole then both stacks do, since they contain all entries of \(X,Y\). The integral Smith remainder is supported on the same vertical and horizontal blocks. Each such block adds one low label in row six, and the two common bivectors add at least two more. The fifth and seventh rows add a nonnegative low shift, so the remainder vanishes under the torus. In the absence of poles this also directly gives the contradiction.

Now specialize the polar support subspaces by the same torus. Their weights are determined by the sixth-row exterior sector and by whether the fifth-row label or seventh-row complementary label lies in \(E_2\) or in \(\langle e_3,e_4,e_5\rangle\). Before taking the five horizontal copies, the possible dimensions in these two choices are bounded by the following capacities.

| Stack | Source capacities | Target capacities |
|---|---|---|
| Vertical | \(2,3\) | \(4,6\) |
| Horizontal | \(4,6\) | \(2,3\) |

For example, the vertical block starts at degree zero in \(E_2\) in row six and ends at degree one. The horizontal block starts at degree one and ends at degree two. In every output the degree-seven wedge in row seven contributes two more low labels. For a pair of source and target polar counts in those capacities, convolve with the low-count distributions of the two common bivector operators. This gives a possible total deleted dimension in each weight. On each block the loss of rank is bounded by the smaller of that dimension and the loss from deleting the entire designated supports. Enumerating \(1\le s_v,s_h\le5\) and all permitted dimension pairs gives minimum margins \(34\) and \(20\) over the budget for the two coordinate limits with first plane \(\langle e_1,e_4\rangle\). These are exactly the two limits allowed when \(\beta\ne0\). The calculation uses the lower bound from the resulting compression plus \(50(s_v+5s_h)\).

## A test using only an invertible minor

One can test simultaneous poles directly without identifying their Smith directions. Choose an invertible target minor of \(F_R\) of size \(m=16{,}384\) with unit determinant, and use \(A\) for its matrix. Factor the marked sum restricted to that minor as \(XY\) through a space of dimension at most 1500. This uses the rank-300 factorization of each of its five summands over the fraction field. Put \(G=YA^{-1}X\). If the primitive reduction of \(\det(uI-G)\) has root multiplicity at \(u=1\) at most 183, then the residual rank is at least \(16{,}201\), proving exclusion. Here primitive reduction means scaling all coefficients by the same power of \(t\) so that their minimum valuation is zero, then reducing.

Indeed \(A^{-1}X\) and \(Y\) give inverse isomorphisms between \(\ker(I-G)\) and \(\ker(I-A^{-1}XY)\), so the latter dimension is at most the algebraic multiplicity of \(1\) for \(G\). Each factor \(u-1\) in the characteristic polynomial over the fraction field must survive in the primitive reduction, since division by the monic \(u-1\) has integral quotient when applied to a divisible integral polynomial. Thus the claimed multiplicity bound suffices regardless of individual pole orders.

There is also a test from the blocks of that minor. Choose its bases so that the special matrix is block diagonal with identity blocks, one from each selected torus weight. Blocks of total size \(m'>16200\) suffice. Write \(H_{ji}\) for the residual block from source \(i\) to target \(j\), and assume each diagonal reduces to the identity. Give edge \(i\to j\) for \(i\ne j\) the minimum valuation of its entries, omitting an identically zero block. If every directed cycle has positive total valuation, the residual rank is at least \(m'\). Indeed rational row and column scaling exponents \(a_j,-a_i\) can then make every off-diagonal valuation positive. To construct them subtract a sufficiently small positive rational from each edge weight so that no cycle is negative. Shortest path distances from a new source supply feasible potentials after reversing their signs. After ramification and scaling, the residual minor has identity reduction. This test allows arbitrarily deep entries wherever their cycle constraints hold.

## Verification

The first four listings give exact matrix calculations over the binary field. Compile each independently with a C++20 compiler. The final listing checks arithmetic consequences of the pole and rank estimates in Lean. The valuation and exterior arguments are written proofs.

### Uniform rank bound in the single-pole case

```cpp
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


    const std::vector<bool> zero_col(src.size()), zero_row(dst.size());
    int minimum=raw;
    for (int j:{1,3}) for (int h:{1,4}) {
      for (int source_type:{0,1}) for (int target_type:{0,1}) {
          const int first=1|(1<<j), second=1|(1<<h);
          const int src_rep=source_type==0?1:4, dst_rep=target_type==0?1:4;
          const int src_lab=source_type==0?3:28, dst_lab=target_type==0?3:28;
          std::vector<bool> single_col(src.size()), single_row(dst.size());
          for (int i=0;i<(int)src.size();++i) {
              const auto &m=src[i];
              const bool shared=!(first&m[0]) && !(second&m[1]) && !(m[3]&1);
              omit_col[i]=shared && (src_lab&~m[4]);
              single_col[i]=shared && (src_rep&~m[4]);
          }
          for (int i=0;i<(int)dst.size();++i) {
              const auto &m=dst[i];
              const bool shared=((first&m[0])==first) && ((second&m[1])==second) && (m[3]&1);
              omit_row[i]=shared && (dst_lab&m[2]);
              single_row[i]=shared && (dst_rep&m[2]);
          }
          assert(std::count(single_col.begin(),single_col.end(),true)==300);
          assert(std::count(single_row.begin(),single_row.end(),true)==300);
          int total=0, broad_only=0;
          for (const auto& [w,b]:blocks) {
              const int base=raw_blocks[w];
              const int a=std::count_if(b.rows.begin(),b.rows.end(),[&](int i){return single_row[i];});
              const int d=std::count_if(b.columns.begin(),b.columns.end(),[&](int i){return single_col[i];});
              if(a==0 && d==0) {total+=base;broad_only+=base;continue;}
              const int both=block_rank(mat,b,loc,omit_col,omit_row);
              broad_only+=std::max(both,base-a-d);
              const int left=a?block_rank(mat,b,loc,zero_col,omit_row):base;
              const int right=d?block_rank(mat,b,loc,omit_col,zero_row):base;
              total+=std::max(both,base-std::min(a,base-left)-std::min(d,base-right));
          }
          std::cout<<j+1<<' '<<h+1<<' '<<source_type<<' '<<target_type
                   <<" rank ≥ "<<total<<" broad only "<<broad_only<<'\n';
          minimum=std::min(minimum,total);
      }
    }
    std::cout<<"Uniform minimum bound "<<minimum<<'\n';
}
```

### Full-support compression for three common factors

```cpp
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

int block_rank(const std::vector<Column>& mat,const Block& b,
               const std::vector<int>& loc,const std::vector<bool>& omit_col,
               const std::vector<bool>& omit_row) {
    int length=0;
    int words=(int(b.columns.size())+63)/64;
    std::vector<std::vector<uint64_t>> rows(b.rows.size(),std::vector<uint64_t>(words));
    for(int c:b.columns) if(!omit_col[c]) {
        for(auto [r,x]:mat[c]) if(!omit_row[r]) {
            if(x)rows[loc[r]][length/64]^=uint64_t(1)<<(length%64);
        }
        ++length;
    }
    int result=0;
    std::vector<int> basis(length,-1);
    for(int r=0;r<(int)b.rows.size();++r) {
        for(int word=words-1;word>=0;--word) {
            while(rows[r][word]!=0) {
                int pivot=word*64+(63-std::countl_zero(rows[r][word]));
                int existing=basis[pivot];
                if(existing<0) {
                    basis[pivot]=r;
                    ++result;
                    goto next_row;
                }
                for(int w=0;w<=word;++w)rows[r][w]^=rows[existing][w];
            }
        }
      next_row:;
    }
    return result;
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

    for (int dimension=5;dimension<=5;++dimension) {
      const int active_labels=(1<<dimension)-1;
      int minimum=raw;
      for (int j:{1,3}) for (int h:{1,4}) {
          const int first=1|(1<<j), second=1|(1<<h);
          for (int i=0;i<(int)src.size();++i) {
              const auto &m=src[i];
              omit_col[i]=!(first&m[0]) && !(second&m[1]) &&
                          !(m[3]&1) && (active_labels&~m[4]);
          }
          for (int i=0;i<(int)dst.size();++i) {
              const auto &m=dst[i];
              omit_row[i]=((first&m[0])==first) && ((second&m[1])==second) &&
                          (m[3]&1) && (active_labels&m[2]);
          }
          assert(std::count(omit_col.begin(),omit_col.end(),true)==300*dimension);
          assert(std::count(omit_row.begin(),omit_row.end(),true)==300*dimension);
          int total=0;
          for (const auto& [w,b]:blocks) {
              bool changed=std::any_of(b.rows.begin(),b.rows.end(),[&](int i){return omit_row[i];})
                        || std::any_of(b.columns.begin(),b.columns.end(),[&](int i){return omit_col[i];});
              total+=changed ? block_rank(mat,b,loc,omit_col,omit_row) : raw_blocks[w];
          }
          minimum=std::min(minimum,total);
          std::cout<<total<<(h==4?'\n':' ');
      }
      std::cout<<"Dimension "<<dimension<<", minimum "<<minimum
               <<", required strictly greater than "<<16200-300*dimension<<'\n';
    }
}
```

### Full-support compression for two common factors

```cpp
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

    for (int dimension=1;dimension<=5;++dimension) {
      const int active_labels=31, sixth_labels=(1<<dimension)-1;
      int minimum=raw;
      for (int j:{1,3}) for (int h:{1,4}) {
          const int first=1|(1<<j), second=1|(1<<h);
          for (int i=0;i<(int)src.size();++i) {
              const auto &m=src[i];
              omit_col[i]=!(first&m[0]) && !(second&m[1]) &&
                          (sixth_labels&~m[3]) && (active_labels&~m[4]);
          }
          for (int i=0;i<(int)dst.size();++i) {
              const auto &m=dst[i];
              omit_row[i]=((first&m[0])==first) && ((second&m[1])==second) &&
                          (sixth_labels&m[3]) && (active_labels&m[2]);
          }
          int total=0;
          for (const auto& [w,b]:blocks) {
              bool changed=std::any_of(b.rows.begin(),b.rows.end(),[&](int i){return omit_row[i];})
                        || std::any_of(b.columns.begin(),b.columns.end(),[&](int i){return omit_col[i];});
              total+=changed ? block_rank(mat,b,loc,omit_col,omit_row) : raw_blocks[w];
          }
          minimum=std::min(minimum,total);
          std::cout<<total<<(h==4?'\n':' ');
      }
      std::cout<<"Dimension "<<dimension<<", minimum "<<minimum
               <<", sufficient negative singleton Smith count "<<(16200-minimum)/50+1<<'\n';
    }
}
```

### Weight-block compression for a two-dimensional sixth-row span

```cpp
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


    std::map<int,int> worst;
    for (int j:{1,3}) for (int h:{1,4}) {
      const int first=1|(1<<j), second=1|(1<<h);
      std::array<int,5> sc{}, dc{};
      for(int x:subsets[domain[0]])if(!(x&first))
        for(int y:subsets[domain[1]])if(!(y&second))
          ++sc[std::popcount(unsigned(x&3))+std::popcount(unsigned(y&3))];
      for(int x:subsets[range[0]])if((x&first)==first)
        for(int y:subsets[range[1]])if((y&second)==second)
          ++dc[std::popcount(unsigned(x&3))+std::popcount(unsigned(y&3))];
      for (int i=0;i<(int)src.size();++i) {
          const auto &m=src[i];
          omit_col[i]=!(first&m[0]) && !(second&m[1]) &&
                      (3&~m[3]) && (31&~m[4]);
      }
      for (int i=0;i<(int)dst.size();++i) {
          const auto &m=dst[i];
          omit_row[i]=((first&m[0])==first) && ((second&m[1])==second) &&
                      (3&m[3]) && (31&m[2]);
      }
      std::map<int,int> loss;
      for (const auto& [w,b]:blocks) {
          const int base=raw_blocks[w];
          if(base==0)continue;
          const int both=block_rank(mat,b,loc,omit_col,omit_row);
          loss[w]=base-both;
      }
      int minimum=raw;
      for (int sh=1;sh<=5;++sh)for(int sv=1;sv<=5;++sv){
        int s=5*sh+sv;
        for(int sh_s=std::max(0,sh-6);sh_s<=std::min(sh,4);++sh_s)
          for(int sh_d=std::max(0,sh-3);sh_d<=std::min(sh,2);++sh_d)
           for(int sv_s=std::max(0,sv-3);sv_s<=std::min(sv,2);++sv_s)
            for(int sv_d=std::max(0,sv-6);sv_d<=std::min(sv,4);++sv_d) {
              std::map<int,int> cap;
              for(int a=0;a<5;++a){
                // For the source the weight key includes the two permanent E2 labels.
                cap[352-15*(a+2+2)]+=sc[a]*5*sh_s;
                cap[352-15*(a+3+2)]+=sc[a]*5*(sh-sh_s);
                cap[352-15*(a+1+2)]+=sc[a]*sv_s;
                cap[352-15*(a+2+2)]+=sc[a]*(sv-sv_s);
                cap[352-15*(a+5)]+=dc[a]*5*sh_d;
                cap[352-15*(a+4)]+=dc[a]*5*(sh-sh_d);
                cap[352-15*(a+4)]+=dc[a]*sv_d;
                cap[352-15*(a+3)]+=dc[a]*(sv-sv_d);
              }
              int cmp=raw;
              for(auto [w,z]:loss)cmp-=std::min(z,cap[w]);
              int margin=cmp+50*s-16200;
              auto it=worst.try_emplace(s,margin).first;it->second=std::min(it->second,margin);
              minimum=std::min(minimum,margin);
            }
      }
      std::cout<<j+1<<' '<<h+1<<" minimum margin "<<minimum<<'\n';
    }
    for(auto [s,z]:worst)std::cout<<s<<' '<<z<<'\n';
}
```

### Integer weight and rank budgets

```lean
import Mathlib.Data.Nat.Choose.Basic
import Lean.Elab.Tactic.Omega

namespace PermanentSevenPoles

/-- At the special value 1/3 of the torus slope, a simple pole is damped in every degree. -/
theorem simplePoleWeight (h : ℕ) (hh : h ≤ 7) :
    h + 3 < 3 * (h / 2) + 5 := by
  omega

/-- The maximum negative weight shift preserves any error of at least unit order. -/
theorem simplePoleError (h : ℕ) (hh : h ≤ 7) :
    h < 3 + 5 := by
  omega

/-- The total rank budgets in the nonpolar, one-pole and multiple-pole cases. -/
theorem smithBudget (s rank : ℕ) (h :
    (s = 0 ∧ 16384 ≤ rank) ∨
    (s = 1 ∧ 15939 ≤ rank) ∨
    (2 ≤ s ∧ 15752 ≤ rank)) :
    16200 < 300 * s + rank := by
  omega

end PermanentSevenPoles
```
