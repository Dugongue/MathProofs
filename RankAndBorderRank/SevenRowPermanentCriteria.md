# Sufficient conditions for the seven-row permanent lower bound

Write \(P_7=\sum_{\sigma\in S_7}e_{\sigma(1)}\otimes\cdots\otimes e_{\sigma(7)}\), with one factor per row. The unrestricted geometric Segre border rank is at most 64 in every characteristic. The upper bound follows from the finite difference
\[
 t^{-6}\sum_{S\subseteq\{2,\ldots,7\}}(-1)^{6-|S|}
     \left(e_1+t\sum_{j\in S}e_j\right)^{\otimes 7}.
\]
Terms missing one of the six non-anchor labels cancel, and the specialization keeps exactly the words using all seven labels once. The following two conditions each force the full lower bound of 64. An arbitrary degeneration is still uncovered.

## A tree of two-row spans

Let \(P_7\in (K^7)^{\otimes7}\) have coefficient one on permutations and zero elsewhere. Consider a geometric degeneration to \(P_7\) through sums of \(r\) simple tensors. Choose six of the seven row slots and a tree on those slots. For each edge \(\{u,v\}\), consider the linear span of the \(r\) projected two-row products on the generic fibre.

**Theorem.** If each of the five edge spans has dimension at most \(22\), then \(r\ge 64\) in characteristics zero and two.

It is enough to prove emptiness of a proper incidence over the point \([P_7]\) in characteristic two. For the incidence, record the \(r\) ordered projective simple tensors, their projective coefficient bundle and projective sum, and one \(22\)-plane for each edge containing the relevant pair products. Also record the reduced scheme of the distinct projected six-row points in the six-row product of projective spaces. Fix the pattern of coincidences among the projected six-row points and let \(s\le r\) be the number of distinct representatives. Take the graph closure in the product with the projective length-\(s\) Hilbert scheme. There are finitely many coincidence patterns. These proper incidences can all be formed over the integers. Their images on tensor space contain every specialization of the indicated decompositions, by properness.

Suppose the incidence over \([P_7]\) has a geometric point in characteristic two. The simultaneous upper triangular Borel subgroup preserves the incidence and the line of \(P_7\), since that tensor is alternating in characteristic two. By the Borel fixed point theorem there is a fixed point in the incidence. Its marked projective row lines are all \(Ke_1\). The support of its projected finite scheme \(Z\) is fixed pointwise by the connected Borel subgroup, so it too consists entirely of the point with \(Ke_1\) in every row.

For an edge \(I=\{u,v\}\), put
\[
 H_I=\langle e_i\otimes e_j+e_j\otimes e_i \mid 1\le i<j\le7\rangle .
\]
The special \(22\)-plane contains \(H_I\), because the special flattening image is \(H_I\) and containment of the image in the recorded plane is closed. It also contains \(e_1\otimes e_1\) from the marked points. Thus it is exactly \(H_I+K(e_1\otimes e_1)\). The linear equations of this plane pull back to equations on \(Z\). This containment holds scheme-theoretically by specialization in the universal finite flat Hilbert family, because the pulled-back equations vanish on every distinct reduced point on the generic fibre.

Use the affine chart with first coordinate one in each of the six rows. On an edge, membership of its product in \(H_I+K(e_1\otimes e_1)\) equates the row coordinates on both ends and kills all products of like coordinates other than the first. The tree is connected, so the coordinate ring of \(Z\) is a quotient of
\[
 A=K[x_2,\ldots,x_7]/(x_2^2,\ldots,x_7^2).
\]
Every squarefree monomial in \(A\) can be read in the six-row multilinear degree, using different rows for its factors and the first coordinate in unused rows. The evaluation map from six-row linear tensor coordinates to \(H^0(Z,\mathcal O_Z)\) is therefore surjective.

Take a valuation specialization from the graph of decompositions to this fixed point. Its universal finite flat scheme lies in the affine chart, since its entire special support is in that chart. Surjectivity of six-row evaluation persists over the local base by Nakayama's lemma. The dual evaluation image is then a direct summand of the ambient six-row tensor space, so generic membership in the span of the projected points implies special membership in the span of \(Z\). In particular apply the covector \(e_1^\vee\) to the seventh row of the total family. Over the generic point the contraction is in the span of the projected six-row points, since its coefficients just include the seventh-row evaluations. Its reduction is the six-row permanent supported on labels \(2,\ldots,7\).

This special contraction yields a functional on \(H^0(Z,\mathcal O_Z)\) taking value one on \(x_2\cdots x_7\). Every nonzero ideal of \(A\) contains \(x_2\cdots x_7\). Indeed choose a monomial in a nonzero ideal element with nonzero coefficient and of minimum degree, then multiply by its squarefree complement. Every other monomial either has a repeated label in the product or would have to be a proper subset of that chosen monomial. Hence the quotient \(A\to H^0(Z,\mathcal O_Z)\) is injective. It follows that \(r\ge s=\dim A=64\), a contradiction for \(r<64\).

[Borel fixed point theorem](https://www.jmilne.org/math/Books/iAG2022.pdf#page=364) · [Specialization by valuation rings](https://stacks.math.columbia.edu/tag/01J8)

The closed inverse image of each incidence under the integer section \([P_7]\) omits characteristic two for \(r<64\). Therefore it omits the generic point as well, proving the characteristic-zero assertion. The hypothesis concerns the projected products of the summands. The argument gives no bound on those spans for an arbitrary degeneration.

### An extension at a fixed point

With \(23\)-planes in place of \(22\)-planes, the quotient of a recorded plane by \(H_I+K(e_1\otimes e_1)\) is a Borel-fixed line in
\[
 \operatorname{Sym}^2(K^7)/K e_1^2 .
\]
The only possibilities are the lines of \(e_1e_2\) and \(e_2^2\). In fact diagonal torus weights in the symmetric square are distinct, and every other weight vector is moved by a transvection. In characteristic two the transvection sending \(e_2\) to \(e_2+te_1\) fixes \(e_2^2\) modulo \(e_1^2\).

Both possibilities equate each coordinate of labels \(3,\ldots,7\) across the edge and impose the squares of those coordinates to be zero. An edge of type \(e_2^2\) also equates coordinate \(2\), while an edge of type \(e_1e_2\) instead kills the product of coordinate \(2\) at its endpoints. A \(22\)-plane has both properties. Consequently the same proof applies if a spanning tree on six rows consists of edges of type \(e_2^2\) or \(22\)-planes, and at least one further internal edge, or one edge of the tree, is of type \(e_1e_2\) or a \(22\)-plane. Equality of coordinate \(2\) then holds throughout the component, and its square vanishes on the additional edge.

More generally, at any such Borel-fixed point one can use different row trees for different labels and no a priori upper bound of \(23\) on the edge spans. In the quotient \(K^7\otimes K^7/H_I=\operatorname{Sym}^2(K^7)\), an absent weight line \(Ke_1e_j\) equates coordinate \(j\) across that edge. An absent weight line \(Ke_j^2\) kills the product of the two coordinates \(j\) across that edge. Thus the conclusion follows whenever on a common set of six rows, for each \(j\ge2\), the equality edges connect all six rows and some internal edge kills the product. This criterion uses the actual fixed-point subspaces. It gives a sufficient test for any recorded spans, with no classification needed when they are larger than \(23\).

In fact the last criterion only needs the absence tests for label \(2\). If a Borel-stable quotient contains \(e_1e_j\) for some \(j>2\), the transvection adding \(e_2\) to \(e_j\) forces it to contain \(e_1e_2\). If it contains \(e_j^2\), that same transvection forces it to contain \(e_2^2\). Thus the absence of \(e_1e_2\) along a connected six-row tree guarantees all six coordinate equalities. The absence of \(e_2^2\) on any edge internal to that component guarantees every square relation. These two tests make sense for larger pair spans as well.

The tree proof also works for \(P_n\) for every \(n\ge3\). Replace six rows by \(n-1\), the bound \(22\) by \(\binom n2+1\), and the Boolean algebra by the square-zero algebra on \(n-1\) generators. Fixing the excluded row to label \(1\) again evaluates the top squarefree monomial to one. The same argument gives \(r\ge2^{n-1}\) in characteristics zero and two under this tree hypothesis.

## An integral cluster of marked terms

Let \(R\) be a valuation ring with fraction field \(L\) and maximal ideal \(\mathfrak m\). Let \(v_{hi}\), \(1\le h\le k\), \(1\le i\le n\), be primitive row vectors whose projective reductions are the same anchor \(e_1\). Normalize the \(e_1\) coordinates to one and write \(z_{hi,j}\in\mathfrak m\) for coordinate \(j>1\). If
\[
 S_R=\sum_{h=1}^k\lambda_h v_{h1}\otimes\cdots\otimes v_{hn}
 \ \in R^{n^n},\qquad \lambda_h\in L,
\]
then every nonzero word in \(\overline{S_R}\) has at most \(k-1\) non-anchor labels. Equivalently the saturated limit of the span of the marked simple tensors lies in the multiaffine \((k-1)\)-jet space at the anchor.

Indeed, fix a word with at least \(k\) non-anchor positions, choose \(k\) distinct such rows \(i_1,\ldots,i_k\), and replace the variable at \(i_h\) by the affine form \(x_{i_h,j_h}-z_{h i_h,j_h}\). Keep the other non-anchor variables and use the anchor coordinate in the remaining slots. This multiaffine product evaluates to zero at every marked tensor. The product differs from the original coefficient functional by a linear combination of coefficient functionals with coefficients in \(\mathfrak m\). It vanishes on \(S_R\), and its reduction is the prescribed coefficient. The choice of \(\lambda_h\) and the sizes of their poles are unrestricted.

For the matrix certificate, group rows 1 and 2 by \(v\otimes w\mapsto v\wedge Dw\) and rows 3 and 4 by the analogous map with \(E\). The other three groups are singletons. Wedge multiplication in these five groups uses source degrees \((1,3,0,5,6)\) and target degrees \((3,5,1,6,7)\). Each surviving simple tensor has matrix rank at most \(\binom51\binom53\binom60\binom65\binom66=300\), by choosing a basis beginning with the vectors being wedged. Use characteristic two for the special fibre. The column masks, starting with the least significant bit for \(e_1\), are
\[
 D_0=(0,1,8,16,100,88,12),\qquad E_0=(0,1,16,92,28,112,100).
\]
Direct binary elimination gives rank \(16{,}384\) on \(P_7\). The verification below assembles the permanent by all row permutations and computes the rank without floating-point arithmetic.

Work with a Borel-normalized degeneration in which the marked lines specialize to \(Ke_1\), and the spans of the second-row lines of the first two terms, and of the fourth-row lines of the next two terms, specialize to \(\langle e_1,e_2\rangle\). Choose an integral source basis adapted to the first line and the marked two-plane in each pair. Lift each twist by sending the first adapted basis vector to zero and the second to a primitive generator of the corresponding first-slot line of the other marked term. This kills both terms in each pair and reduces to the prescribed twist. The normalized tensor and all maps are integral so the total exterior matrix has the specified special value. Suppose that a length-63 degeneration can be chosen so that a five-element subset of the surviving summands has integral sum \(S_R\) in the original tensor coordinates. Its reduction has at least three anchor factors in every word. Under the special twists, this remains at least three occurrences from \(\langle e_1,e_2\rangle\), including the occurrences within the two exterior groups, since the twists preserve this plane. The determinant-one torus with weights \(5,5,-2,-2,-2,-2,-2\) commutes with the twists, fixes the grouped permanent, and sends the marked residue to zero. Since the special matrix minus the grouped marked residue has rank at most \(54\cdot300=16200\), taking the torus limit would force the rank-16384 matrix to have rank at most 16200. Thus the five-term integrality hypothesis suffices to exclude the arc. This argument does not treat a sum that is nonintegral.

## A fixed point of the squarefree incidence at length 63

In characteristic two, let \(H_J\subset V^{\otimes J}\) be the image of the alternating inclusion of \(\Lambda^{|J|}V\); its subset basis consists of the sums of the orderings of each set of distinct labels. Let the Borel subgroup contain \(e_i\mapsto e_i+te_j\) for \(j<i\). There is a Borel-fixed tuple of spaces \(W_J\) satisfying the following conditions for \(P_7\):

1. \(\dim W_J=\min(63,7^{|J|})\).
2. \(H_J\subset W_J\).
3. Contraction in any slot carries \(W_J\) into \(W_{J\setminus\{s\}}\).

These are the squarefree incidence equations used in [Liu's five-row calculation](https://hexagonmath.org/2611.01116v1). The existence of this point does not assert membership in the variety of limits of ideals of points.

Use full spaces for one or two slots. For the other slot sets take \(W_J=H_J+\langle D_J\rangle\) where \(D_J\) is a coordinatewise lower ideal of words, defined below. Label the row slots by their global indices.

- Seven slots. Take the 64 binary words of weight at most three, where \(1\) has weight zero and \(2\) has weight one. Remove two weight-three words. This leaves 62 words.
- Six slots. The binary words of weight at most three form a lower ideal of size 42. Enlarge it to a binary lower ideal of size 56 by taking an initial segment of any linear extension of the remaining binary partial order.
- Five slots. First take every binary word and the five words having a single \(3\) and all other entries \(1\). Add five words with one \(3\) and one \(2\), choosing any five pairs of slots where the \(3\) is at the earlier slot. The result has \(32+5+5=42\) words.
- Four slots. Take every binary word and the four single-\(3\) words. Add all six words with one \(3\) at an earlier slot and one \(2\) at a later slot, then add two words with the reverse ordering of \(2,3\). The result has \(16+4+8=28\) words.
- Three slots. Take all 27 words using labels \(1,2,3\), and two words with a single \(4\) and the other two entries \(1\). The result has 29 words.

All these sets are lower ideals and their spans are Borel stable. Contractions carry \(H_J\) into \(H_{J\setminus\{s\}}\). Deleting a coordinate of a word in \(D_J\) produces a word in the appropriate lower ideal. The only compatibility requiring a restriction on the ordering of the exceptional positions is the move from five to four slots. Its five extra words have the \(3\) before the \(2\), a condition preserved by deleting any other slot. A coordinate that is itself one of these positions gives a binary or a single-\(3\) word.

For \(|J|\ge4\) each additional word uses at most three distinct labels, so the additional monomial span is disjoint from \(H_J\). For \(|J|=3\) the intersection has dimension one, from the orderings of the set \(\{1,2,3\}\). The resulting dimensions are \(1+62\), \(7+56\), \(21+42\), \(35+28\), and \(35+29-1\), respectively, each equal to 63.

## Reproducible checks

The first listing computes the exterior matrix rank and the previously used compressed ranks by exact binary elimination. The second enumerates the squarefree fixed point conditions. The Lean listing verifies the unique surviving monomial in the Boolean socle argument. The geometric arguments are written proofs.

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
```

```python
from itertools import combinations, permutations, product
from math import comb


def near(size, locations):
    indices = dict(locations)
    return tuple(indices.get(i, 1) for i in range(size))


def lower_ideal(size):
    binary = set(product((1, 2), repeat=size))
    if size == 7:
        small = {w for w in binary if w.count(2) <= 3}
        return small - set(sorted(w for w in small if w.count(2) == 3)[:2])
    if size == 6:
        small = {w for w in binary if w.count(2) <= 3}
        return small | set(sorted(binary - small, key=lambda w: (w.count(2), w))[:14])
    if size == 3:
        return set(product((1, 2, 3), repeat=3)) | {near(3, [(i, 4)]) for i in range(2)}
    positions = list(combinations(range(size), 2))
    pairs = (positions[:5] if size == 5 else positions + [(j, i) for i, j in positions[:2]])
    return (binary | {near(size, [(i, 3)]) for i in range(size)}
            | {near(size, [(i, 3), (j, 2)]) for i, j in pairs})


for size in range(3, 8):
    words = lower_ideal(size)
    overlap = sum(all(w in words for w in permutations(subset))
                  for subset in combinations(range(1, 8), size))
    assert len(words) + comb(7, size) - overlap == 63
    for w in words:
        for i, x in enumerate(w):
            for detail in range(1, x):
                assert w[:i] + (detail,) + w[i+1:] in words
            if size > 3:
                assert w[:i] + w[i+1:] in lower_ideal(size - 1)
    print(size, len(words), overlap)
```

```lean
import Mathlib.Data.Finset.Card

namespace PermanentSeven

/-- On multiplying by the complement of a minimal supported word, only that word survives. -/
theorem uniqueSubsetOfMinimalWord {ι : Type*} [DecidableEq ι]
    (support : Finset (Finset ι)) (word : Finset ι) (hword : word ∈ support)
    (hmin : ∀ other ∈ support, word.card ≤ other.card) :
    support.filter (fun other => other ⊆ word) = {word} := by
  ext other
  rw [Finset.mem_filter, Finset.mem_singleton]
  constructor
  · rintro ⟨hmem, hsubset⟩
    exact Finset.eq_of_subset_of_card_le hsubset (hmin other hmem)
  · intro h
    subst other
    exact ⟨hword, fun _ hx => hx⟩

end PermanentSeven
```
