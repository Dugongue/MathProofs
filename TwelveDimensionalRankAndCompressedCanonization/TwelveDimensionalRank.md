# Dimension-twelve ordinary rank for five AND gates

All standalone claims below use their stated hypotheses. At rank eight the preceding dimension reduction leaves effective dimension twelve. The positive rank-two case is now excluded for every codimension-one contraction quotient, with or without variation from its common radical. The remaining positive-pivot case can have a nine-dimensional quotient with generic cross rank three and no available local cap. Proofs below also handle several distinct compatibility regimes without a positive rank-two member.

## New proofs

### A four-block cap on the nine-dimensional contraction model

Let \(V\) be four-dimensional over \(\mathbb F_2\), let \(z\in\bigwedge^2V\) be a nonzero decomposable bivector, and put \(P_0=\operatorname{supp}(z)\), the two-dimensional plane spanned by its factors. Write \(J\) for the five-dimensional annihilator of \(z\) in \(\bigwedge^2 V^*\). Consider quadratic compatibility equations and a quadratic map on an affine domain of direction \(V\oplus J\), with feasible image in \(A^m\), where \(A=\{(x,y,xy):x,y\in\mathbb F_2\}\). Suppose the combined ordinary polar rank is at most six, all polars vanish on \(J\times J\), and the cross of each scalar polar is a contraction on \(J\) by some \(v\in V\). The derivative of any scalar coordinate or constraint along \(J\), at selector \(p\in V\), therefore has the form
\[
 D(p)=\lambda+p\wedge v\bmod\langle z\rangle
 \quad\text{in }J^*=\bigwedge^2 V/\langle z\rangle .
\]

**Theorem.** For \(m=4\), the feasible image has at most \(160=10\cdot2^4\) labels. There is no bound on the number of compatibility equations. In particular, in the effective dimension-twelve rank-eight problem for five AND gates, a positively biased rank-two pivot is impossible if its radical has rank six and its common-radical quotient has this decomposable codimension-one contraction model. This conclusion includes an active restricted radical, and requires no alignment of the two pivot selector rows.

#### Derivative zeros and pairwise dependence

If \(v\ne0\), wedging by \(v\) has kernel \(\langle v\rangle\) and image \(v\wedge V\) of dimension three. Reduction modulo \(\langle z\rangle\) drops this dimension by one exactly when \(v\in P_0\). Thus a derivative function of nonzero parameter has at most four zeros for \(v\in P_0\), and at most two for \(v\notin P_0\). A nonzero function with zero parameter has no zeros.

In this model two independent derivative functions evaluate as dependent at at most eight selectors. Indeed their three nonzero combinations cover all points of dependence by their zero sets. If the parameter map on their span has rank zero, none has zeros. If it has rank one, one derivative is constant while the other two have at most four zeros each. If the parameter map has rank two and its image is not \(P_0\), two or more of its parameters lie outside \(P_0\), giving at most \(2+2+4=8\). In the remaining case all three nonzero parameters are in \(P_0\). The three zero sets are empty or affine planes parallel to \(P_0\). If all three exist, they are equal. In fact, writing the two independent parameters \(v,w\) and the three zero representatives \(p_1,p_2,p_3\), the sum relation gives
\[
 (p_1+p_3)\wedge v=(p_2+p_3)\wedge w\bmod z.
\]
The images of \(v\wedge V\) and \(w\wedge V\) intersect trivially modulo \(z=v\wedge w\), so both sides vanish and the three planes coincide. If one is empty, the two other planes cover at most eight selectors.

Let \(\mathcal D\) denote the image of the compatibility space in the space of derivative functions. Pure selector constraints are its kernel. At each inhabited selector, the feasible set is affine of dimension \(5-r_p\), where \(r_p\) is the evaluation rank of \(\mathcal D\) there. Its output is affine in \(A^4\) and therefore has at most sixteen labels, or at most eight if \(r_p\ge2\). In particular ten inhabited selectors suffice.

#### Compatibility spaces of dimension other than two

Write \(c\) for the dimension of the compatibility space. If the feasible set is nonempty, the \(c\)-dimensional sign expansion gives
\[
 |S|=2^{9-c}\left(1+\sum_{q\ne0}\beta(q)\right)
\]
with \(\beta(q)\) the normalized sign mean. A rank-\(2s\) quadratic has sign mean zero or \(\pm2^{-s}\), by squaring the sign sum and summing first over translations in its radical. A positive rank-two quadratic must be pure selector in this model. A nonzero cross parameter gives cross rank at least two and thus alternating rank at least four. With zero cross parameter, \(J\) lies in its polar radical and positive mean implies that its derivative vanishes along \(J\).

If \(c\ge4\) and there is no positive rank-two constraint, every nonzero bias is at most \(1/4\) and the mass is at most \(2^9(1/4+3/(4\cdot2^4))=152\). If \(c=3\), a mass above 160 requires \(\sum\beta(q)>3/2\). No cross parameter of a compatibility function can lie outside \(P_0\): otherwise at least four would lie outside that plane, each of rank at least six and bias at most \(1/8\), violating the required sum. The parameter map of a three-space into \(P_0\) has a nonzero kernel function. Its bias must be positive, since even one nonpositive bias gives total at most \(6/4=3/2\). It is pure selector because it has zero cross parameter and nonzero bias. It is therefore of rank four with positive bias, and its selector zero set has size ten. This gives the cap 160.

If \(c\ge3\) and there is a positive rank-two compatibility constraint, its pure selector equation gives at most twelve occupied selectors. If there is a second independent pure selector constraint, there are at most ten. To see this, put the first one in the affine form \(ab\) on \(V\). The other constraint, if it has nonzero quadratic part in the remaining two variables, removes at least one point from each \((a,b)\)-slice. Otherwise it is affine on each slice, removing at least two points from one slice unless it vanishes identically on all three slices. The latter would make it a multiple of \(ab\). If there is just one pure selector constraint then \(\dim \mathcal D\ge2\), so the pairwise dependence bound shows there are at most eight selectors of evaluation rank at most one. Thus at most \(8\cdot16+4\cdot8=160\) labels occur.

For \(c=0\), the sign expansion with the four visible point conditions gives image cap \(2^{4+3}=128\). The point conditions exist because each point indicator on \(A\) is the restriction of an affine function. For \(c=1\) without a positive rank-two quadratic, including the one compatibility condition gives the image cap \(2^{4+3}(1+1/4)=160\). If the only equation is positive rank two, the feasible selectors are twelve, with all \(J\) directions available on each. Any two independent derivative functions in one visible block would then evaluate as dependent on twelve selectors, contrary to the bound of eight. Thus each visible block has a fixed direction whenever active. Its fixed nonzero difference specifies one edge of \(A\). Fully active selectors collectively give at most sixteen labels, and other selectors at most eight each, completing this case.

#### Two independent compatibility equations

If the two-space is pure selector, or contains a pure selector function other than a positive rank-two quadratic, there are at most ten inhabited selectors whenever its image could exceed 160, by the pure-selector argument above. The remaining cases are the following.

- Both derivative functions are independent. The evaluation rank is at most one on at most eight selectors. Let \(T\) be the occupied selector set and \(L\) the subset on which the evaluation rank is at most one. A putative image above 160 requires \(|T|+|L|\ge21\) by the affine image caps, and therefore \(|T|\ge13\).
- The pure kernel has dimension one and is generated by a positive rank-two constraint. Its zero set permits twelve selectors, with one remaining nonzero derivative function \(L_0\). A putative image above 160 requires at least eleven occupied selectors.

Here is the finite derivative fact used to treat these cases. It concerns only the nine-dimensional function space \(p\mapsto\lambda+p\wedge v\bmod z\). For a subspace \(\mathcal D\) of derivative functions, identify function classes modulo \(\mathcal D\), and at each selector identify their values modulo \(\mathcal D(p)\). Call two distinct nonzero function classes pointwise dependent on \(T\) if their values there are linearly dependent. The statements verified below are:

1. In the two-dimensional case meeting the cardinality requirements, there are no pointwise dependent pairs.
2. In the one-dimensional case, all values at each occupied \(p\) of classes belonging to pointwise dependent pairs span dimension at most two.

For a visible AND block, its three derivative function classes evaluate with rank at most one on every inhabited selector, because the image of the feasible affine direction is an affine subset of \(A\). If their function-class span has dimension at most one, they have fixed binary coefficients multiplying one function class. Their output direction when active is then a fixed nonzero binary three-vector, so it specifies one fixed edge in \(A\). In the two-dimensional compatibility case, the finite fact forces every block to use such a fixed edge. In the one-dimensional case, any nonzero class from a block whose function-class span has dimension at least two belongs to a pointwise dependent pair. At any inhabited selector where the affine image has sixteen points, its image direction has rank four. Since all these paired directions span dimension at most two, at least two blocks must use fixed edges globally.

In the two-dimensional compatibility case, fully active selectors together give at most sixteen labels and all other selectors have image at most eight, giving at most \(16+15\cdot8<160\) if any selector is fully active. In the one-dimensional case, all selectors with sixteen image points together give at most \(2^2 4^2=64\) labels, due to the two fixed edges. Each of the at most eleven other selectors contributes at most eight, so the total is at most \(64+11\cdot8<160\). When no selector contributes sixteen labels the bound is immediate. This concludes the image bound subject to the following finite verification.

##### Finite verification

Use the ordered bivector basis \(e_{12},e_{13},e_{14},e_{23},e_{24},e_{34}\), with \(z=e_{12}\). A derivative is encoded as an integer with its five offset bits in positions 1 through 5, its four parameter bits starting at position 6, and bit 0 zero. In the two-dimensional case the cross-parameter plane or line is normalized by changes of basis preserving \(P_0\). A line is either in \(P_0\) or outside it. A plane meets \(P_0\) in dimension zero, one, or two. These are complete lists of orbits: choose a basis of the intersection, extend one in \(P_0\), and choose adapted lifts of a quotient basis. Every offset is tested, with representatives modulo the constant kernel for a cross-parameter line. The occupied set in this case is obtained by omitting up to three selectors. In the one-dimensional case all nonzero derivative generators are tested and the forbidden affine plane of the positive rank-two selector quadratic is translated to a linear plane, then normalized by its intersection dimension with \(P_0\). Translation changes only the arbitrary offsets. From the twelve allowed selectors we may omit at most one further point.

The following standalone C++17 checker exhausts exactly those cases. The spaces satisfying the cardinality requirements and their total dependent pair counts are respectively \(990,5940,528\) and zero in each of the successful two-dimensional normalization types. The other three types have no spaces meeting the requirements. For the three one-dimensional types, each has \(6643\) tested cases, with \(4212,585,351\) pairs in total, and maximum spanning ranks respectively \(2,2,1\). Each rank test uses the least integer representative of an evaluation class, and so is at least as strong as the corresponding quotient rank test.
```cpp
#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <vector>
int wedge(int v, int p) {
    int result = 0, k = 0;
    for (int i = 0; i < 4; ++i)
        for (int j = i + 1; j < 4; ++j)
            result |= ((((v >> i & 1) & (p >> j & 1))
                    ^ ((v >> j & 1) & (p >> i & 1)))) << k++;
    return result & 62;
}
int count_bits(unsigned x) { int n=0; while(x) { x &= x-1; ++n; } return n; }
int val(int f,int p){ return (f&62)^wedge(f>>6,p);}
using Values=std::array<int,16>;

struct Stats {
    int spaces=0, hits=0, max_min_rank=0, max_rank=0, count_exception=0;
    int total_pairs=0;
};
Stats stats[10];
int rank_dirs(uint64_t mask) {
    int b[6]={},r=0;
    for (int i=1;i<64;++i) if((mask>>i)&1) {
        int x=i;
        for(int j=5;j>=0;--j) if((x>>j)&1){
            if(b[j]) x^=b[j]; else { b[j]=x; ++r; break;}
        }
    }
    return r;
}
void check_one(int t, int a,int b,int forbid_mask) {
    auto &s=stats[t];
    s.spaces++;
    int low=0, subset=(~forbid_mask)&65535;
    for(int p=0;p<16;++p){
        int x=val(a,p),y=val(b,p);
        if(!x||!y||x==y)low|=1<<p;
    }
    if(b!=0 && (count_bits((unsigned)(low&subset))<5 || count_bits((unsigned)subset)+count_bits((unsigned)(low&subset))<21)) return;
    s.hits++;
    std::vector<Values> rows;
    for(int f=2;f<1024;f+=2){
        if(f>std::min({f^a,f^b,f^a^b}) || f==a || f==b || f==(a^b)) continue;
        Values r;
        for(int p=0;p<16;++p){
            int x=val(f,p), c=val(a,p), d=val(b,p);
            r[p]=std::min({x,x^c,x^d,x^c^d});
        }
        rows.push_back(r);
    }
    std::array<uint64_t,16> flex{};
    for(size_t i=0;i<rows.size();i++)
        for(size_t j=i+1;j<rows.size();j++) {
            bool ok=true;
            for(int p=0;p<16;p++) if((subset>>p)&1)
                if(rows[i][p]&&rows[j][p]&&rows[i][p]!=rows[j][p])
                    {ok=false;break;}
            if(!ok) continue;
            s.total_pairs++;
            for(int p=0;p<16;p++) if((subset>>p)&1)
                flex[p]|=uint64_t{1}<<(rows[i][p]|rows[j][p]);
        }
    int least=100;
    for(int p=0;p<16;++p) if((subset>>p)&1 && ((low>>p)&1)){
        int rank=rank_dirs(flex[p]);
        least=std::min(least,rank);
        s.max_rank=std::max(s.max_rank,rank);
    }
    s.max_min_rank=std::max(s.max_min_rank,least);
    if(least>2) {
        s.count_exception++;
        if(s.count_exception==1)std::cout<<"Example "<<t<<" "<<a<<" "<<b<<"\n";
    }
}
void check(int t,int a,int b,int omit) {
    check_one(t,a,b,omit);
    for(int p=0;p<16;p++) {
        if((omit>>p)&1) continue;
        check_one(t,a,b,omit|(1<<p));
        if(b==0) continue;
        for(int q=p+1;q<16;q++) {
            check_one(t,a,b,(1<<p)|(1<<q));
            for(int r=q+1;r<16;r++)check_one(t,a,b,(1<<p)|(1<<q)|(1<<r));
        }
    }
}
int main() {
    for(int a=2;a<64;a+=2)
        for(int b=a+2;b<64;b+=2)
            if(b<(a^b))check(0,a,b,0);
    for(int a=2;a<64;a+=2)
        for(int b=0;b<64;b+=2)
            if(b<(a^b)){check(1,a,b|64,0);check(2,a,b|256,0);}
    for(int a=0;a<64;a+=2)for(int b=0;b<64;b+=2) {
        check(3,a|64,b|128,0);
        check(4,a|64,b|256,0);
        check(5,a|256,b|512,0);
    }
    for(int a=2;a<1024;a+=2) {
        check(6,a,0,(1<<0)|(1<<1)|(1<<2)|(1<<3));
        check(7,a,0,(1<<0)|(1<<1)|(1<<4)|(1<<5));
        check(8,a,0,(1<<0)|(1<<4)|(1<<8)|(1<<12));
    }
    for(int t=0;t<9;t++){
        auto s=stats[t];
        if ((t<6 && s.total_pairs!=0) || (t>=6 && s.max_rank>2)) return 1;
        std::cout << t<<" spaces "<<s.spaces<<" hits "<<s.hits<<" pairs "<<s.total_pairs
        <<" maxmin "<<s.max_min_rank<<" max "<<s.max_rank<<" excl "<<s.count_exception<<"\n";
    }
}

```

#### Consequence for an active restricted radical

Consider a full presentation of \(A^5\) with a positive rank-two compatibility pivot \(q=ab\). Restrict to each of the three affine cosets of \(H=\ker a\cap\ker b\) on which \(q\) vanishes. Assume \(H\) has ordinary rank six, a one-dimensional common radical \(K\), and the restricted quotient belongs to the nine-dimensional contraction model in the theorem. Fix any one of these three cosets. Along \(K\), compatibility and visible derivatives are linear and independent of the base point. Write \(L\) for the compatibility derivative along \(K\). A linear right inverse to \(L\), extended from its image, gives the compatibility equations and a quadratic visible representative on the quotient domain. All their polars belong to the restricted quotient pencil. Any visible block in which \(\ker L\) contributes a nonzero direction uses a fixed edge throughout the coset. Removing these active blocks costs a factor at most two per block and gives an exact quadratic representative for the remaining blocks.

If there is one active block, the four-block bound in this note gives at most \(2\cdot160=320\) labels. If there are at least two, the fixed edges bound the whole coset by \(2^2 4^3=256\). With no active block the local quotient has five blocks and also contributes at most 320. Indeed any nonzero compatibility derivative is nonzero on at least twelve selectors, so the cap is \(12\cdot16+4\cdot32=320\). If all constraints are pure selectors, ten occupied selectors suffice; with no constraint the usual five-block sign expansion gives at most 256. Otherwise with more than ten occupied selectors there is one positive rank-two selector equation and at most twelve occupied selectors. By the pairwise dependence bound, each block then has one global fixed edge whenever active. Fully active selectors contribute at most thirty-two labels together and each other selector at most sixteen, giving at most 224.

Thus the three feasible \(H\)-cosets contribute at most 960 labels, below \(4^5=1024\). The argument works for any of their affine constants and any combination of active restricted-radical directions, without aligning the selector cross rows.

### Exclusions from fixed edges on the three rank-two pivot slices

Put \(A=\{(x,y,xy):x,y\in\mathbb F_2\}\). Suppose a quadratic image in \(A^5\) is formed on three affine slices, each with combined ordinary polar rank at most six. A block restricts a slice to an edge if its set of visible values on that slice lies in a specified two-point subset of \(A\). An empty slice can be assigned any edge.

**Theorem.** The union of the three slice images is smaller than \(A^5\) in each of the following cases.

1. Every slice restricts the **same block** to an edge.
2. One can choose a restricted block from each slice with the three chosen blocks distinct.
3. At least two slices restrict two or more blocks to edges.
4. Two slices restrict the same block to the **same edge**, even if the third slice has no edge restriction.

For a positively biased rank-two compatibility pivot of a rank-eight presentation these hypotheses apply to its three feasible selector cosets. In particular, the edge restrictions can be read from the visible derivative of any common polar radical of the restricted pencil. When a radical direction is in the kernel of the linear compatibility derivative on a coset, any nonzero projected difference in one block fixes the unique unordered pair with that difference.

**Proof.** A rank-six slice cannot cover all \(4^4\) labels of a four-block projection. Indeed such a projection, if surjective, would itself be a quadratic presentation of \(A^4\) of rank at most six. Add four triples of fresh linear output coordinates and equations identifying them with the quadratic projection, leaving the ordinary polar rank unchanged. This contradicts the four-AND rank theorem in the appendix.

In case 1 the three edges have only six incidences among the four values of the common block. Some value occurs in at most one edge. For exact coverage there must be a slice using it, and the four-block projection of that single slice must then be all of \(A^4\), which is impossible. In case 2 choose a visible value outside the specified edge in each of the three distinct coordinates. Any label with those choices is absent from all three slices.

In case 3 each of the two slices with two edge restrictions has at most \(2^2\,4^3=256\) labels. The rank-six image bound gives at most \(15\cdot2^5=480\) labels in the third. The sum is \(992<1024\). In case 4 the third slice would have to cover all \(2\cdot4^4=512\) labels whose value in that block lies outside the common edge, again exceeding \(480\).

For the pivot application, its compatibility polynomial vanishes on exactly three cosets of its polar radical. Restricting the combined pencil to this radical drops ordinary rank by at least two, by the Schur complement. On any coset, the difference of quadratic maps along a direction in the common polar radical is constant. If it is in the compatibility kernel, both endpoints are feasible whenever one is. Projecting that difference to a nonzero coordinate block, affine independence of \(A\) forces the same unordered pair at every feasible point.

### Small radical pivots in dimension nine

Let \(A=\{(x,y,xy):x,y\in\mathbb F_2\}\). Consider a quadratic map on a nine-dimensional binary affine domain, with image in \(A^h\) on a quadratic zero set. The full effective polar pencil has zero common radical, contains the polars of the equations and of the map, and has ordinary generic rank at most six. We use the rank-four image estimate that an ordinary rank-four quadratic image in \(A^h\) has at most \(5\cdot2^h\) labels.

**Theorem.** Suppose one of the compatibility equations has polar rank two and positive mean sign. Write \(L\) for the radical of its polar. If the full pencil restricted to \(L\) has ordinary rank at most two, or if it has rank four and the common radical of the restriction has dimension at least two, the image has at most \(10\cdot2^h\) labels. This is 320 labels for \(h=5\) and 160 for \(h=4\).

For \(h=5\) there is another sufficient condition not requiring the rank test on \(L\). If there are at least two independent compatibility equations, the image has at most 320 labels. More generally, the bound holds whenever there is no positively biased rank-two compatibility equation. If there are at least three independent equations and a positive rank-two equation, the cap improves to 288 labels.

#### The binary hyperplane

A quadratic of polar rank \(2r\) has mean sign zero or \(\pm2^{-r}\). Squaring the sign average and summing over differences of the two arguments retains only the radical, where a linear character remains. In particular, a positive rank-two equation is the indicator of one affine coset of its polar radical: bias \(1/2\) means that it is one on exactly one of the four cosets. Its zero set consists of three \(L\)-cosets, and \(\dim L=7\). The ordinary rank of the full restriction to \(L\) is at most four by pivoting on the rank-two compatibility polar. In detail, add an independent scalar \(t\) times a generic form to that polar, pivot on its nonsingular two-dimensional block, and use the restriction to \(L\) as the first-order Schur complement.

If the restriction has rank at most two, its image on each coset is at most \(2^{h+1}\). This elementary rank-two image bound also allows residual compatibility. A rank-two polar space either has a fixed common covector factor or all its supports lie in a fixed three-dimensional covector space. The supports are decomposable two-planes, and any two must intersect because disjoint supports yield a rank-four sum. If two intersect in a line omitted by a third, the three lie in their span of dimension three; any other support outside that span would have to meet the first two in the omitted line and therefore miss the third. This proves the dichotomy. With a fixed factor one splits into two affine slices on which all quadratics are affine, each with image at most \(2^h\) by affine independence of \(A\). In the three-dimensional support case, remove the common radical. Its affine derivative gives the same visible direction in each inhabited radical coset. Nonzero coordinate projections of this direction determine fixed edges of \(A\) by uniqueness of a pair with a given difference. If \(j\) blocks have zero projection of the direction, the image is bounded by \(2^{h-j}\min(8,4^j)\le2^{h+1}\). Thus all three \(L\)-cosets contribute at most \(6\cdot2^h\).

It remains that \(L\) has generic rank four. Choose a complement of \(L\) of dimension two. Pivot on an invertible four-dimensional block of the generic restriction to \(L\), retaining its generic radical \(D\) in the residual blocks. The residual alternating form has rank at most two and vanishes on \(D\times D\), so the two selector cross rows into \(D\) have rank at most one: two independent crosses would create a rank-four submatrix. Let \(D_0\subset D\) be the common radical of the full restriction to \(L\), assumed to have binary dimension at least two.

The two cross rows restricted to \(D_0\) form a binary rectangular matrix space of ordinary rank at most one. A linear space of matrices of rank at most one has a fixed image line or a fixed functional line. Indeed, if two matrices have independent image lines but independent functional lines, their sum has rank two. Two matrices with independent image lines therefore share the functional line, and comparison with both forces the same line for the entire space. The fixed functional line would leave a nonzero fixed vector of \(D_0\) pairing trivially with both selectors over all pencil members, hence in the full common radical. This is excluded.

The fixed image line instead gives a nonzero binary selector direction whose cross to \(D_0\) is identically zero. The cross space on \(D_0\) is nonzero because of the zero full common radical. Thus another selector row is nonzero on \(D_0\) at the generic point. The rank-one condition on the rows into the full generic \(D\) forces the first row to vanish on all of \(D\). On the binary hyperplane obtained by adding just that selector direction to \(L\), the restriction has rank at most four: after the same four-dimensional pivot the remainder is zero on \(D\) and has zero cross with the added direction. The two affine cosets of this hyperplane have total image at most \(2\cdot5\cdot2^h\) by the rank-four image estimate. This proves the first claim.

#### Counts when the output has five blocks

If no rank-two compatibility function is positively biased, all nonzero compatibility biases are at most \(1/4\). For at least two independent constraints, expansion of the feasible indicator gives total feasible count at most \(2^9(1/4+3/16)=224\). For zero or one constraint, use the fiber expansion. Each visible fiber needs one quadratic point indicator per output block, obtained from an affine coordinate function on \(A\). Each nonempty fiber on nine bits with \(c\) original constraints and rank at most six has size at least \(2^{9-c-5-3}\) because every scalar sign sum is a multiple of \(2^{9-3}\); if the exponent is negative the same lower bound follows from integrality. The image count is consequently at most \(2^{5+3}(1+\sum_{q\ne0}\beta(q))\). This is at most 320 for \(c\le1\).

Suppose there is a positive rank-two equation \(ab=0\), with \(a,b\) binary affine selector bits. Before other constraints there are 384 feasible points in the three affine spaces of dimension seven. The restrictions of every other compatibility quadratic to these three spaces have the same quadratic polar. If some residual equation has nonzero polar, a nonzero rank gives at least one quarter of the points with value one in every slice by the sign bound. It removes at least 96 points in total. If all residual polars are zero, all their restrictions are affine. Any nonzero quadratic vanishing identically on all three feasible selector slices is a multiple of \(ab\): writing its free quadratic, free linear, and selector coefficients shows that the degree-at-most-two remainder can only be the coefficient of \(ab\). Thus at least one additional independent compatibility equation is nonzero affine on at least one slice and removes at least 64 points. For two further independent equations, either at least two slices have a nontrivial affine restriction, removing at least 128 points, or all the residual equations are supported on just one slice. On that slice two independent affine restrictions either give an inconsistent system or a codimension-two feasible subspace, removing at least 96 points. This proves the stated mass bounds 320 and 288. The image is no larger than the feasible mass.

#### Scope after an outer rank-two pivot

Suppose a twelve-dimensional \(A^5\) problem with ordinary rank at most eight has a positive rank-two compatibility pivot. Its three affine feasible pivot cosets have a common ten-dimensional direction with generic rank at most six. If its common radical is a line, on each coset eliminate that line by a linear right inverse to the constraint derivative. If its feasible derivative is visible, each visible block in which it is nonzero has one fixed edge, since the difference identifies an unordered pair in \(A\). If at least two blocks are active this directly caps the coset image at \(2^2\,4^3=256\). If exactly one is active, the four remaining blocks are represented by a quadratic map on the effective nine-space. The first theorem applies there and multiplying by the active edge size two gives at most 320 labels, under its stated rank hypotheses. If no block is active the same bounds apply directly to the five-block image. Therefore if each outer coset is covered by these local sufficient cases, the three cosets contribute at most 960 labels and ordinary rank eight is excluded.

### A bound for separated local rank-six pencils

Let \(A=\{(x,y,xy):x,y\in\mathbb F_2\}\). Suppose a quadratic map takes a feasible set in a binary direct sum \(P\oplus Z\) into \(A^h\), and its combined pencil with the constraints has no mixed polar terms between \(P\) and \(Z\). Suppose its restrictions to \(P,Z\) have ordinary ranks at most four and two, respectively. If the feasible set is a Cartesian product of quadratic zero sets on the two summands, the image has at most \(10\cdot2^h\) labels.

In particular this bound holds with no compatibility equations, or with only one independent compatibility equation whose polar rank is two and whose mean sign is positive. It applies to a pencil that is a direct sum of three rank-two pencils by combining two of the summands.

**Proof.** Write the map on its Cartesian domain as \(F(u)+G(v)\), since zero mixed polars mean no mixed quadratic monomials. In each visible block, the sum of the two sets of block values lies in \(A\). If both vary, take any nonzero difference in each summand. Two distinct differences would give an affine plane of four distinct points in \(A\), which is impossible by affine independence. Thus all differences in both varying sets agree. Such a block has at most two visible labels. Blocks where both summands are constant give one label. Count these types together by an upper factor \(2^j\), where \(j\) is their combined number.

Each other block obtains all variation from exactly one summand. Suppose the two summands supply \(h_P,h_Z\) such blocks. Translate those coordinates by the constant contributions from the other summand. They are now quadratic images in \(A^{h_P}\) and \(A^{h_Z}\) on the respective feasible sets, with combined polar ranks at most four and two. The rank-four and rank-two image bounds give at most \(5\cdot2^{h_P}\) and \(2\cdot2^{h_Z}\) labels. Multiplication and \(j+h_P+h_Z=h\) give the asserted bound.

If there is just one independent positively biased rank-two equation, its polar lives on only one summand because ranks of the two diagonal blocks add. Positive bias makes the quadratic constant along its polar radical, which contains the other summand. It therefore gives a Cartesian product as required.

### Two maximal-mass bounds on exterior hyperplanes

Let \(W=\mathbb F_2^5\), \(P=\bigwedge^2W\), and \(A=\{(x,y,xy):x,y\in\mathbb F_2\}\). For \(v\in W\) put \(q_v(p)=\operatorname{vol}(v\wedge\gamma_2(p))\), where \(\gamma_2\) is the divided exterior square with four-coordinate Pfaffians as its entries. Its polar \(B_v\) is the wedge-volume form of rank six for \(v\ne0\). It has radical \(v\wedge W\) and bias \(1/8\) when \(v\ne0\), by taking \(v\) to a coordinate vector and computing three disjoint products.

On an affine hyperplane \(H=\{p\colon\ell(p)=\epsilon\}\), consider two independent quadratic compatibility functions whose polars are restrictions from this exterior pencil. Suppose their common zero set is \(S\), and \(\Phi(S)\subseteq A^4\) for a quadratic map whose coordinate polars likewise restrict from the exterior pencil. Regard \(\ell\) as an alternating two-form on \(W\).

**Theorem.**
- If \(\ell\) has rank four, the compatibility polar map is injective, and \(|S|=192\), then \(|\Phi(S)|\le128\).
- If \(\ell\) has rank two and \(|S|=224\), then \(|\Phi(S)|\le148\).

#### Normalization of the two equations

Since restriction to a hyperplane lowers alternating rank by at most two, the restriction map on these polars is injective. On the cut the rank of a nonzero \(B_v\) is four exactly when \(v\in\operatorname{rad}\ell\). Indeed this means the equation of the cut annihilates \(v\wedge W\), so the image of its direction in the six-dimensional symplectic quotient is a hyperplane. Otherwise that image is the whole quotient and rank remains six.

For a scalar quadratic \(f\) on \(P\), its conditional bias on \(H\) is \(\beta_P(f)+(-1)^\epsilon\beta_P(f+\ell)\), by expanding the hyperplane indicator. If the restricted rank is six and bias positive, exactly one of the two ambient lifts \(f,f+\ell+\epsilon\) is positive. If the restricted rank is four and bias positive, both are positive, since the sum must equal \(1/4\) and an ambient bias is at most \(1/8\). A rank-four \(\ell\) has a one-dimensional radical. For \(|S|=192\) the three nonzero compatibility biases on \(H\) sum to \(1/2\), by expanding their zero indicator on the 512-point cut. With injective polar map, the only possibility is one positive bias \(1/4\) (parameter the nonzero element of \(\operatorname{rad}\ell\)) and two positive biases \(1/8\). Pick the ambient lifts of the latter two and use their sum to lift the former, so all three ambient members are positive. In the rank-two \(\ell\) case, mass \(224\) requires all three biases \(1/4\); then any linear choice of lifts is positive.

Write the resulting ambient equations as \(q_v+\lambda(v)+c(v)\) on a two-dimensional parameter space \(E\), with linear parts \(\lambda(v)\). Positive bias implies \(\lambda(v)(v\wedge w)=0\) for all \(w\in W\), by the radical sign-sum criterion. Thus \(\lambda(v)(x\wedge y)\) extends to an alternating trilinear form from \(v\in E\) to all \(v\in W\). This follows by polarization for two arguments in \(E\), while triples with no argument in \(E\) may be assigned arbitrarily in a basis extending one of \(E\). The perfect volume pairing between \(\bigwedge^2W\) and \(\bigwedge^3W\) realizes that trilinear form by a common translation of \(p\). This removes the linear terms of both lifts, and positivity makes the remaining constants zero. The cut stays parallel with equation \(\ell=\epsilon'\), for some possibly changed constant.

For a nonzero \(v\in E\cap\operatorname{rad}\ell\), write \(\ell=B_v(t,-)\) on the complementary four-dimensional bivector space. In a binary symplectic basis for \(\ell\) on this four-space, its volume-dual representing bivector \(t\) is the sum of the complementary basis wedges if \(\ell\) has rank four, or a single wedge if it has rank two. Thus \(q_v(t)=1\) or \(0\), respectively. The identity \(q_v(p+t)=q_v(p)+B_v(t,p)+q_v(t)\) shows that \(\beta_P(q_v+\ell)=(-1)^{q_v(t)}/8\). The required positive bias \(1/4\) on the cut gives \(\epsilon'=1\) for rank-four \(\ell\) and \(\epsilon'=0\) for rank-two \(\ell\).

#### Counts and affine maps on the decomposable part

Every decomposable bivector satisfies both normalized equations \(q_v=0\), so the decomposables on the indicated cut are contained in \(S\). For rank-four \(\ell\), the cut \(\ell=1\) contains \(30\cdot16/6=80\) decomposables: there are thirty choices of \(x\) with nonzero \(\ell(x,-)\), sixteen choices of \(y\) satisfying \(\ell(x,y)=1\), and six ordered bases per two-plane. For rank-two \(\ell=p_{45}\), the cut \(\ell=0\) contains \(156-64=92\): there are 156 decomposables including zero, and the 64 with \(p_{45}=1\) are the graphs over the \(45\)-plane of the \(2^6\) maps to its three-dimensional complement.

Each coordinate of \(\Phi\) agrees with an affine function on these decomposables. Indeed its polar on \(H\) equals a restricted \(B_v\), and its difference from \(q_v|_H\) is affine, while \(q_v\) vanishes on decomposables. On either cut, no two affine binary functions can give three or four distinct pairs while their product is again affine on that set. Here is a complete finite check of this assertion. It enumerates all affine restrictions with value zero at a chosen point, since adding constants preserves both the number of pairs and whether the product is affine. For two distinct nonzero such restrictions their pair values necessarily have cardinality at least three: both take nonzero values, they differ, and the common point has pair \(00\). Conversely, checking all distinct nonzero restrictions tests every potential counterexample. The product would have value zero at the chosen point and therefore would itself appear among the normalized restrictions.

```python
from itertools import combinations

edges = list(combinations(range(5), 2))
index = {edge: i for i, edge in enumerate(edges)}

def pfaffian(p, a, b, c, d):
    def edge(i, j):
        return (p >> index[(i, j)]) & 1

    return ((edge(a, b) & edge(c, d))
            ^ (edge(a, c) & edge(b, d))
            ^ (edge(a, d) & edge(b, c)))

def affine_masks(points):
    masks = set()
    for coefficients in range(1024):
        mask = 0
        for i, p in enumerate(points):
            mask |= (((coefficients & (p ^ points[0])).bit_count() & 1) << i)
        masks.add(mask)
    return masks

decomposable = [p for p in range(1024)
                if all(pfaffian(p, *I) == 0
                       for I in combinations(range(5), 4))]
assert len(decomposable) == 156

for cut, value, count in [(129, 1, 80), (512, 0, 92)]:
    points = [p for p in decomposable if ((p & cut).bit_count() & 1) == value]
    assert len(points) == count
    masks = affine_masks(points)
    assert all((f & g) not in masks for f, g in combinations(masks - {0}, 2))
```

Each AND block therefore takes at most two labels on the decomposable part (the two coordinate functions and their product satisfy the tested condition). Four blocks contribute at most 16 labels there. Outside it, the feasible point count gives the remaining bounds \(16+192-80=128\) and \(16+224-92=148\).

### Five compatibility equations cannot include a rank-eight polar

Let \(A=\{(x,y,xy):x,y\in\mathbb F_2\}\). Consider an exact quadratic presentation of \(A^5\) in effective dimension twelve. Let \(C\) be its effective compatibility space, meaning the span of quadratic constraints on the quotient by the common polar radical. Its effective feasible set has a quadratic visible map onto \(A^5\). Suppose \(\dim C=5\), that \(C\) contains no nonconstant affine function, and that no rank-two member of \(C\) has positive sign bias.

**Theorem.** Under these hypotheses \(C\) has binary polar upper rank at most six. In particular, an ordinary-rank-eight five-gate presentation in this regime cannot have a rank-eight effective compatibility equation. This holds for any number of auxiliary variables and does not assume a common isotropic subspace.

#### Compatibility bias and paired supports

A quadratic \(f\) with polar rank \(2r\) has bias \(\beta(f)=\mathbb E(-1)^f\) equal to zero or \(\pm2^{-r}\). Squaring the average and translating its second input by the first cancels every difference outside the radical, and the restriction of the quadratic to the radical, after subtracting its value at zero, is linear. Thus a nonzero bias also means that \(f\) is constant on every coset of its polar radical. The exact image requires at least 1024 feasible points in a 4096-point effective source, so its density is at least \(1/4\). Fourier expansion of the common zero indicator of \(C\) gives the deficit budget
\[
 \sum_{f\in C\setminus\{0\}}\bigl(\tfrac14-\beta(f)\bigr)\le \tfrac34 .
\]
The terms are nonnegative by the rank-two hypothesis and nonemptiness. The polar map on \(C\) is injective because a nonzero affine function is excluded and a nonzero constant is inconsistent with feasibility.

Suppose a quadratic \(q\in C\) has polar \(Q\) of rank eight. It costs at least \(3/16\) of deficit. Pair the compatibility functions by translation by \(q\). Call a pair other than \(\{0,q\}\) regular if both members are rank four with positive bias. Every other pair uses at least \(1/8\) of deficit, since each nonzero member not of the indicated type has bias at most \(1/8\). Consequently there are at most four nonregular pairs apart from \(\{0,q\}\).

Write \(W\) for the eight-dimensional covector support of \(Q\). If \(f,f+q\) is a regular pair, their two polar supports have dimension four, and their sum contains \(W\). Hence the supports are disjoint and their sum is exactly \(W\). In particular both of their polars are supported on \(W\). If the linear map from \(C\) taking the polar modulo \(\bigwedge^2 W\) were nonzero, it would factor through \(C/\langle q\rangle\) and would be nonzero on at least eight vectors of that four-dimensional quotient. Each such vector gives a nonregular pair, a contradiction. Thus all compatibility polars are supported on \(W\).

#### Idempotent supports

Work on the eight-dimensional quotient by \(\operatorname{ann}(W)\), where \(Q\) is nondegenerate. Identify each compatibility polar \(B\) with the endomorphism \(M_B=Q^{-1}B\), which is self-adjoint for \(Q\). The resulting linear space \(\mathcal M\) has dimension five and contains the identity \(I\). For a regular pair, \(M_B\) and \(M_B+I\) have ranks four, and their kernels are disjoint. Those two kernels therefore span the quotient and exhibit \(M_B\) as an idempotent.

The Boolean coefficient function
\[
 F\colon\mathcal M\longrightarrow\operatorname{End}(W^*),\qquad F(M)=M^2+M
\]
has degree at most two in each coordinate. It vanishes on all regular pairs and on \(\{0,I\}\), so its support has at most eight points. A nonzero scalar Boolean quadratic on five variables has weight at least eight, by the bias formula. If equality holds, its bias is \(1/2\), so it has rank two and is the indicator of one affine coset of its codimension-two radical. If \(F\) is nonzero, every nonzero coordinate of \(F\) therefore has exactly the same support, an affine codimension-two coset not containing zero. Write \(F(M)=g(M)T_0\), with \(T_0\) a fixed nonzero matrix and \(g\) that coset indicator.

Let \(\mathcal T\) be the three-dimensional direction of this affine coset. It is the polar radical of \(g\), and \(g=0\) on \(\mathcal T\). Polarizing \(F\) gives
\[
 MN+NM=B_g(M,N)T_0 .
\]
Thus the elements of \(\mathcal T\) are commuting idempotents and commute with every element of \(\mathcal M\). They give a simultaneous binary eigenspace decomposition of the eight-dimensional symplectic quotient. Because the endomorphisms are self-adjoint, distinct joint eigenspaces are orthogonal for \(Q\), so each nonzero joint eigenspace is symplectic and has even positive dimension. There are at least three such spaces, since the joint eigenvalue map on the three-dimensional \(\mathcal T\) is injective, and there are at most four.

If there are four, they are all two-dimensional. Every element of \(\mathcal M\) preserves them, by commutation with \(\mathcal T\). An endomorphism \(Q^{-1}B\) on a symplectic two-space with \(B\) alternating is scalar. Hence \(\dim\mathcal M\le4\), a contradiction. If there are three, their dimensions are two, two, and four. The eigenvalue map from \(\mathcal T\) onto the three scalar entries is an isomorphism. In particular \(\mathcal M\) contains the two distinct projections onto the two-dimensional summands. Their compatibility polars have rank two and their complements, obtained by adding \(Q\), have rank six. The two resulting pairs contribute at least \(2(1/4+1/8)=3/4\) of deficit before the contribution of \(q\), a contradiction.

Finally, if \(F=0\), all of \(\mathcal M\) consists of commuting idempotents, since polarization of \(F\) gives pairwise commutators. The simultaneous orthogonal eigenspace decomposition would have at least five nonzero even-dimensional summands to accommodate \(\dim\mathcal M=5\), impossible in dimension eight. All cases contradict the existence of \(Q\).

### Four compatibility equations with a rank-eight polar have common support

Consider an exact quadratic presentation of \(A^5\) of ordinary rank at most eight and effective dimension twelve, where \(A=\{(x,y,xy):x,y\in\mathbb F_2\}\). Assume its effective compatibility space \(C\) has dimension four, has no nonconstant affine function, and has no positively biased rank-two member. If a compatibility polar \(Q\) has rank eight, then every compatibility polar is supported on the eight-dimensional covector support \(W\) of \(Q\).

Here the support of a polar is its row space as a subspace of the covectors. The theorem uses only the exact image and the usual effective reduction to a compatibility zero set with a quadratic visible map. It gives a further sufficient criterion for the rank-ten bound: under these hypotheses, compatibility support larger than eight is impossible when a compatibility polar of rank eight occurs.

#### Four pairs from the same affine class

Write \(\beta(f)=\mathbb E(-1)^{f(x)}\). The normalized bias of a scalar quadratic of rank \(2s\) is zero or \(\pm2^{-s}\), by translation cancellation after squaring the sign sum. Every nonzero compatibility mean is at most \(1/4\) here, since nonzero constants are inconsistent. Density at least \(1/4\) follows from surjectivity in dimension twelve, so expansion of the compatibility indicator gives total deficit \(\sum_{0\ne f\in C}(1/4-\beta(f))\le3/4\).

Choose \(q\in C\) with polar \(Q\). Measure deficits in units of \(1/16\): \(q\) costs at least three. Pair \(C\) by translation by \(q\), and call a pair other than \(\{0,q\}\) regular when both polars have rank four and both biases are \(1/4\). Other pairs cost at least two units, so there are at most four such pairs. The polar supports of a regular pair must be two complementary four-spaces whose sum is \(W\), since their sum contains \(\operatorname{supp}(Q)\).

Suppose the linear projection of the compatibility polar space modulo \(\bigwedge^2 W\) were nonzero. This map factors through \(C/\langle q\rangle\), on which its nonzero values occur on at least four of the eight classes. Hence there are exactly four nonregular pairs. The kernel in \(C\) has dimension three, denoted \(L\). All pairs in \(L\) except \(\{0,q\}\) are regular. There remain at most nine deficit units for the four nonregular pairs, so each consists of one regular-type member of rank four and bias \(1/4\) and one member of rank six or eight. Indeed any two nonregular-type members would cost at least four in that pair, and a rank-four or lower nonregular-type member costs at least four alone. Of the four high-rank members at most one has rank eight, as each such row costs at least three. All eight members of one affine translate of \(L\) constitute these four pairs.

#### The four symplectic atoms of \(L\)

Work on the eight-dimensional vector quotient where \(Q\) is nondegenerate. The polars of \(L\) are supported on \(W\); write \(M=Q^{-1}B\) for the associated self-adjoint endomorphisms. For a regular pair, \(M\) and \(M+I\) each have rank four with disjoint four-dimensional kernels. Thus \(M\) is an idempotent, and this also holds for \(0,I\). Since every element of \(L\) is idempotent, polarization of \(M^2+M=0\) makes these endomorphisms commute. They are simultaneously diagonalizable with binary eigenvalues. Their distinct nonzero joint eigenspaces are pairwise orthogonal under \(Q\) by self-adjointness, hence each is symplectic. The eigenvalue map embeds the three-dimensional \(L\) into at least three binary scalar coordinates. If there are exactly three symplectic summands, the map onto those coordinates is an isomorphism, and the dimensions are two, two, and four. A projection onto one of the two-spaces would then have rank two, contrary to regularity. Thus there are four summands of dimension two. The image of \(L\) in their scalar entries consists of \(0\), the all-ones word, and six words of weight two, since all its remaining polars have rank four. It is exactly the even-weight code. In what follows a mask refers to this four-coordinate selector of the symplectic summands.

#### The fixed cross map of the affine class

Split the effective direction space as \(U\oplus H\), with \(H=\operatorname{rad}(Q)\) and \(U\) the eight-dimensional complement just used. The whole pencil vanishes on \(H\times H\): in \(Q+tB\) for a generic member \(B\), the eight-dimensional \(U\)-pivot saturates the ordinary rank, and the first-order Schur complement on \(H\) is \(tB|_H\). Every member of the nonregular affine class has the same nonzero cross block \(X\) between \(H\) and \(U\), since all polars in \(L\) are supported on \(W=H^\perp\). Let \(k=\operatorname{rank}X\) and take its selector kernel \(K=\ker X^{\mathsf T}\subset U\). Any alternating form in this class has rank \(2k\) plus the rank of its selector form restricted to \(K\). This follows by eliminating \(k\) independent cross pairs, which leaves the pairings on \(K\) unchanged, as its vectors pair trivially with all cross pivot vectors in \(H\). There are rank-four members, so \(1\le k\le2\).

If \(k=2\), all four rank-four choices have zero restriction on \(K\). The linear restriction map from \(L\) to alternating forms on \(K\) then has a kernel of dimension at least two. It does not kill \(Q\), since \(K\) has dimension six in the nondegenerate symplectic eight-space \(U\) and cannot be isotropic for \(Q\). Choose two independent kernel masks. Both have weight two and they are not complements because their sum cannot equal \(I\). Each mask is nondegenerate on its pair of two-dimensional summands and zero on the other two. Its vanishing on \(K\) forces the projection of \(K\) to that four-space to be isotropic and thus of dimension at most two. The complementary four-space is therefore contained in \(K\). The complementary four-spaces of the two masks together contain three of the two-dimensional atoms, so they span \(K\). But one of the selected atoms of each mask belongs to \(K\), contradicting that it vanishes there. 

Let \(k=1\). Then \(K\) is a hyperplane in \(U\), and \(Q|_K\) has rank six with radical the line \(R_K\). Choose three rank-four members in the affine class whose \(Q\)-partners have rank six. Their restrictions \(D_1,D_2,D_3\) to \(K\) have rank two, and the corresponding partners have restricted rank four. The supports of \(D_i\) and \(D_i+Q|_K\) together contain the six-dimensional support of \(Q|_K\), so both lie in that support. In particular the two independent differences \(D_1+D_2,D_1+D_3\), coming from weight-two masks in \(L\), annihilate \(R_K\). For each such mask \(M\), this says \(QM r\) belongs to \(\operatorname{ann}(K)=\langle Qr\rangle\) for a nonzero \(r\in R_K\), or \(Mr\in\langle r\rangle\). The two masks are not complements, because their sum is another difference of low members from distinct translation pairs. Two distinct noncomplementary two-element masks distinguish the four atoms by their joint eigenvalues. Thus \(R_K\) is in a single atom. Consequently \(K/R_K\) identifies with the remaining three symplectic two-spaces, and the restrictions of \(L\) to it are all the diagonal toggles on those three atoms, by the even-weight code.

The restriction of every member in the affine class vanishes on \(R_K\), since one restricted member does and all differences in \(L\) do. On the quotient \(K/R_K\) we consequently obtain eight translates of a fixed rank-two alternating form \(D\) by all diagonal toggles on three atoms. There can be at most three rank-two translates. To prove this, first a toggle of all three atoms has rank six and cannot give a rank-two difference of \(D\) and another rank-two form. A toggle of two can give rank two only if \(\operatorname{supp}(D)\) lies in those two atoms, since their four-dimensional support would have to equal the sum of two rank-two supports. A toggle of a single atom can give rank two only if its plane meets the support of \(D\). If \(D\) is supported on one atom, it equals that atom's unique nonzero alternating form, and the assertion is immediate. If \(D\)'s support is contained in two atoms, there is at most one possible two-atom toggle. There are at most two possible single toggles, and if both work then the support of \(D\) is generated by one covector in each of the two atoms. In this latter case adding the two-atom toggle preserves rank four on their sum: the two covectors have zero inverse symplectic pairing for the two-atom form, so the determinant is multiplied by \((1+0)^2\) by the two-column determinant formula. Thus there are at most two allowable nonzero toggles. If the support is contained in no two atoms, no two-atom toggle works, and at most two of the three single planes can meet the support because it has dimension two. Including the zero toggle gives the claimed bound in all cases.

There were four rank-four members in the original affine class, so their restrictions would give four rank-two translates. This contradiction finishes the case \(k=1\) and proves the common-support assertion.

### Five equations on an isotropic codimension-two direction

Let an exact Boolean quadratic presentation of \(A^m\), with \(A=\{(x,y,xy):x,y\in\mathbb F_2\}\), have effective dimension \(n\le2m+2\). Suppose its effective compatibility space \(C\) has dimension five, there is no positively biased rank-two compatibility function, and the compatibility polars have a common isotropic subspace of codimension two. Then the ordinary generic rank of the full presentation is at least \(2m\). The common isotropic condition is on the compatibility equations, not on the output polars.

#### Deficit and affine selector slices

The effective feasible set \(S\) carries a quadratic representative of its visible map, with all relevant polars in the full effective pencil. The reduction follows by splitting off the common radical in the original equation domain: the equations there have fixed linear derivative \(L\), the visible projection kills \(\ker L\) because it has no nonzero translation stabilizer on \(A^m\), and a linear right inverse of \(L\) on its image constructs the quadratic representative on an effective complement.

Surjectivity gives \(\delta=|S|/2^n\ge1/4\). For a scalar quadratic \(q\) of polar rank \(2r\) its bias \(\beta(q)=\mathbb E(-1)^q\) is zero or \(\pm2^{-r}\), by translation cancellation in the squared sign sum. No nonzero constant is feasible. Hence \(\beta(q)\le1/4\) for all \(0\ne q\in C\), and \(\beta(q)\le0\) if its polar rank is at most two. Expanding the common zero indicator gives \(\sum_{q\ne0}(1/4-\beta(q))\le3/4\). At most three nonzero compatibility functions therefore have polar rank at most two.

Let \(H\) be the commonly isotropic codimension-two subspace. On its four affine cosets, each compatibility restriction is affine. At selector \(z\), let \(k_z\) be the rank of the derivative map from \(C\) to \(H^*\) and let \(K_z\) be its kernel, of dimension \(5-k_z\). Any coset containing a feasible point is called inhabited. Its feasible points form an affine set of density \(2^{-k_z}\) there. Thus the sum of these densities over inhabited cosets is at least one.

For distinct selectors \(z,z'\), each function in \(K_z\cap K_{z'}\) has polar rank at most two. Its cross block between the two selector directions and \(H\) annihilates the nonzero selector difference, so that block has rank at most one. Since the \(H,H\) block vanishes, rank zero of the cross leaves at most the two-dimensional selector block. For cross rank one, eliminate one alternating cross pivot and the remaining selector has dimension one, giving rank at most two again. Thus \(\dim(K_z\cap K_{z'})\le2\), and \(k_z+k_{z'}\ge3\).

Also, a nonzero function cannot belong to all three kernels for three distinct inhabited selectors. Its derivative as a function of the two selector bits is affine. Vanishing at three selectors makes its derivative zero at all four, so the quadratic depends only on the two selector bits. It vanishes at the three inhabited selectors. If nonzero it is the indicator of the fourth, which has polar rank two and positive bias, excluded by hypothesis.

#### An entire feasible coset and the rank conclusion

Let \(z\) be an inhabited selector of minimum \(k_z\). If the minimum is one, every other inhabited \(k_{z'}\) is at least two. If two other inhabited selectors had rank two, their intersections with \(K_z\) would each have dimension at least two. Each then exhausts the three nonzero functions of rank at most two, giving a nonzero common member at three inhabited selectors, a contradiction. Thus at most one additional inhabited selector has rank two. The density sum is bounded above by \(1/2+1/4+2/8=1\), and reaching one requires four inhabited cosets with ranks \(1,2,3,3\). The intersection from the rank-one and rank-two selectors again exhausts the three low-rank functions, and intersecting the rank-one kernel with either rank-three kernel gives a nonzero member by dimension. It belongs to the same low-rank set, a prohibited member common to three inhabited selectors.

If the minimum is at least two, reaching density sum one forces all four cosets to be inhabited with rank two. Each of the six pair intersections is nonzero by dimension. Their chosen nonzero members of rank at most two would have to be distinct, since any shared member between distinct pairs belongs to at least three inhabited selectors. This is impossible with at most three such functions.

Hence some inhabited \(k_z=0\), giving an entire feasible affine coset. Every other inhabited coset has rank \(k_{z'}\ge3\) and therefore has at most \(2^{n-5}\) feasible points. If the ordinary generic rank were at most \(2m-2\), the full feasible affine coset would have image size at most \(2^{2m-1}\). Indeed an \(A\)-point indicator is affine on that block's affine span, so an output fiber adds \(m\) quadratic equations on that coset. Expanding their signs and using the rank bound gives the uniform fiber lower bound \(2^{\dim H-m-(m-1)}\), with nonemptiness supplying the bound if the exponent is negative. This yields the stated image cap on the full coset. Thus the entire image has at most
\[
 2^{2m-1}+3\cdot 2^{n-5}\le (1/2+3/8)\,4^m<4^m,
\]
a contradiction.

### Compatibility of binary upper rank four on seven or more covectors

Let an exact quadratic presentation of \(A^5\), with \(A=\{(x,y,xy):x,y\in\mathbb F_2\}\), have effective dimension twelve. Suppose its effective compatibility space \(C\) has dimension five, no nonconstant affine function, no positively biased rank-two function, and every binary compatibility polar has rank at most four. If the combined covector support of the compatibility polars has dimension at least seven, then the full ordinary rank is at least ten.

#### Why the compatibility pencil has ordinary rank four

For completeness, if a binary alternating pencil has binary upper rank at most four but ordinary rank at least six, its support is at most six. Write \(\gamma_i(M)\) for the exterior Pfaffian divided power whose coordinates are the principal \(2i\)-Pfaffians. These are the terms in the expansion of \(M^{\wedge i}/i!\) over the integer coefficient ring before reducing modulo two. In particular \(\gamma_2(M)\) is the volume form on the covector support of a rank-four form. The cubic \(\gamma_3(\sum_j x_j M_j)\) vanishes on every binary point but is a nonzero generic polynomial if ordinary rank is at least six. Coefficient comparison after Boolean reduction gives zero square-free cubic coefficients, zero \(x_i^3\) coefficients, and equal \(x_i^2x_j,x_ix_j^2\) coefficients. The first statement gives \(A\wedge B\wedge D=0\) for all members \(A,B,D\), by multilinearity and the vanishing of wedge squares of two-forms. The nonzero generic polynomial supplies a pair with
\[
 \gamma_2(A)\wedge B=\gamma_2(B)\wedge A\ne0 .
\]
Their rank-four supports intersect in dimension two. Indeed in coordinates adapted to their intersection of dimension \(k\), the two displayed terms have respective degrees \((k,4-k,2)\) and \((k,2,4-k)\) in the intersection and the two complementary support directions. Their common support \(W_6\) has dimension six. Since the exterior projection of each polar onto its support modulo the intersection is nonzero, split this exterior pair off by eliminating its cross terms. In a suitable binary basis this gives \(A=E_1+E_2\), \(B=E_1+E_3\), where the \(E_i\) are the exterior products of three disjoint covector pairs, with \(E_1\) the pair on the intersection. Wedging any covector of \(W_6\) by \(A\wedge B=E_1E_2+E_1E_3+E_2E_3\) gives the basis five-form omitting its paired covector, so this wedge map is injective. Choose any complementary covector space to \(W_6\). In \(A\wedge B\wedge D=0\), the components of complementary degree one and two then force the corresponding components of \(D\) to vanish. All polars are supported on \(W_6\).

Thus the current compatibility pencil has ordinary rank at most four. Its feasible density is at least \(1/4\). For each scalar quadratic \(q\) with polar rank \(2r\) the sign bias \(\beta(q)=\mathbb E(-1)^q\) is zero or \(\pm 2^{-r}\), by squaring the sign sum and canceling translations outside the polar radical. Expansion of its compatibility zero indicator gives
\[
 \sum_{q\ne0}\bigl(1/4-\beta(q)\bigr)\le3/4.
\]
Every nonzero term's bias is at most \(1/4\), and at most three nonzero compatibility functions have rank at most two. In particular there is a binary rank-four compatibility form \(Q\).

#### A codimension-two isotropic subspace or a two-equation reduction

Let \(H=\operatorname{rad}(Q)\) and take a four-dimensional complement \(U\). Pivoting \(Q+tB\) for a generic compatibility form \(B\) and new parameter \(t\) gives \(B|_H=0\) and \(X^{\mathsf T}Q_U^{-1}X=0\) at the first and second Schur orders. Here \(X:H\to U^*\) is the generic cross block. Its generic image is isotropic in the nondegenerate symplectic four-space \(U^*\) and has rank at most two. Denote the collective cross image by \(I\).

A common kernel for the cross space on \(H\) of codimension at most two would give compatibility covector support at most six. Exclude that alternative. By the classification of binary rectangular spaces of upper rank two, their alternatives are fixed image dimension at most two, common kernel codimension at most two, a fixed image line for a fixed domain hyperplane (the \((1,1)\) compression), or the exceptional models supported on three rows and columns. In the compression case, either the entire hyperplane is in the kernel, or the fixed line belongs to the generic image. Isotropy then puts every image into its symplectic perpendicular, a three-space. When cross rank is at most one, all rank-one matrices either have the same row line or the same column line, since two with independent rows and columns would have rank-two sum. If the cross domain has dimension at most two the common-kernel case is immediate. Consequently \(\dim I\le3\). [De Séguins Pazzis, Theorem 3.5](https://arxiv.org/abs/1405.1575)

If \(\dim I=2\) and generic cross rank is two, let \(G=H+\operatorname{ann}(I)\), of codimension two. It is commonly isotropic: after eliminating two independent cross pairs the remaining selector block on \(\operatorname{ann}(I)\) must be zero by the ordinary rank-four bound. Elimination preserves this block because these selector directions pair trivially with the pivot directions in \(H\). The five-equation codimension-two isotropic theorem then gives the asserted lower bound. If \(\dim I=2\) but cross rank is one, a common kernel of codimension one follows from the rank-one alternatives and contradicts the support hypothesis. If \(\dim I=0\), the entire compatibility pencil is supported on four covectors, also impossible. If \(\dim I=1\), the compatibility pencil restricted to the hyperplane \(H+\operatorname{ann}(I)\) is supported on at most three covectors.

For \(\dim I=3\), the induced symplectic form on \(I\) has a one-dimensional radical \(I_0\). The generic isotropic image projects to rank at most one in \(I/I_0\), and these projections have collective image two-dimensional. Thus the rank-one alternatives provide a fixed hyperplane \(H_0\subset H\) mapped into \(I_0\). Its generic image is nonzero by the common-kernel support exclusion. The hyperplane \(G=H+\operatorname{ann}(I_0)\) restricts the compatibility pencil to rank at most two: \(H_0\) lies in its radical and one vector there pairs nontrivially with the omitted selector direction, giving a two-rank pivot beyond the rank on \(G\). For an alternating pencil of rank at most two, the rank-two covector support planes intersect pairwise. If they share a line, its annihilator in \(G\) gives a codimension-two common isotropic subspace, and the five-equation result applies. Otherwise their collective support has dimension at most three: take a pair of distinct support planes and one support omitting their intersection line. This third support is spanned by its intersections with the first two, and an additional support outside the resulting three-space could only meet the original two along the omitted line. If the restriction on \(G\) is zero, any hyperplane of \(G\) works. Thus the only remaining type is again a hyperplane restriction supported on at most three covectors.

For such a hyperplane \(G\), the map from \(C\) to restricted polars has image dimension at most three. Its kernel \(D\) consists of functions whose full polar is zero on \(G\times G\) and hence has rank at most two. From the deficit count \(D\) has dimension at most two, so the dimensions are forced to be three and two. The three nonzero members of \(D\) consume the entire deficit and have bias zero; every other nonzero compatibility function has bias \(1/4\). The feasible density is exactly \(1/4\).

Evaluate all compatibility functions on any effective point and call the vector of values its syndrome \(s\in C^*\). For a nonzero syndrome annihilating \(D\), Fourier inversion gives its probability as zero: the sum of all nonzero characters at \(s\) is \(-1\), and the three omitted biases in \(D\) subtract another \(3/4\) from \(1-1/4\). Thus among attained syndromes, the only one annihilating \(D\) is zero. Its two basis equations already define the same feasible set. Retain those two equations and adjoin new linear-output coordinates constrained to equal the original quadratic output functions. Their polar forms belong to the former full pencil, so rank does not increase. Their independent linear output variables lie in the common radical, so the new effective compatibility dimension is at most two. The two-equation theorem gives rank at least ten, completing the proof.

### Five equations on at most five support covectors

Suppose an exact quadratic presentation of \(A^5\), with \(A=\{(x,y,xy):x,y\in\mathbb F_2\}\), has effective dimension at most twelve. Assume its effective compatibility space \(C\) has dimension five, the support of its polar forms has dimension at most five, and no rank-two compatibility function has positive sign bias. Then its ordinary generic rank is at least ten.

#### Finite syndrome counts

Write \(n\) for the effective dimension, \(S\) for the compatibility zero set, and \(\delta=|S|/2^n\). The effective quadratic visible map projects \(S\) onto exactly \(A^5\), so \(\delta\ge1/4\). A quadratic of polar rank \(2r\) has sign bias zero or \(\pm2^{-r}\), by squaring its sign sum and canceling translations outside the polar radical. No nonzero compatibility equation is constant, by feasibility. Each nonzero \(q\in C\) therefore has bias \(\beta(q)\le1/4\). Expanding the compatibility zero indicator gives
\[
 \sum_{q\ne0}\bigl(1/4-\beta(q)\bigr)\le3/4.
\]
In particular at most three nonzero compatibility functions have zero bias.

Let \(K\) annihilate the common compatibility covector support, and let \(d\le5\) be its codimension. The linear map from \(C\) to its affine derivatives along \(K\) must vanish. Otherwise at least sixteen compatibility functions would have a nonzero derivative along \(K\), giving zero bias by translating by an appropriate vector of \(K\). Thus all compatibility functions factor through \(d\) selector coordinates. On that quotient \(\delta\) is a multiple of \(2^{-d}\), and the same Fourier bound gives \(1/4\le\delta\le1/4+3/128\). This forces \(\delta=1/4\) (and \(d\ge2\)).

For a selector point let its syndrome be the evaluation functional in \(C^*\), a binary space of dimension five. Write \(M_s\) for the number of selector points with syndrome \(s\). Put \(\epsilon_q=1/4-\beta(q)\) for nonzero \(q\); their sum is \(3/4\). At any nonzero syndrome, Fourier inversion gives
\[
 M_s = 2^{d-5}\left(3/4-\sum_{q\ne0}\epsilon_q(-1)^{s(q)}\right)
 \le \tfrac32\,2^{d-5}.
\]
If \(d<5\), every nonzero syndrome would have multiplicity zero, incompatible with \(\delta=1/4\). If \(d=5\), exactly eight of the 32 selector points have syndrome zero. Every other syndrome has multiplicity zero or one by the displayed bound. Thus 24 nonzero syndromes occur and a set \(M\) of seven nonzero syndromes is missing.

For \(q\ne0\) in \(C\), the sign sum over all 32 possible syndromes is zero. Reinstating the eight copies of zero and omitting the missing syndromes gives
\[
 \beta(q) = \frac{7-\sum_{s\in M}(-1)^{s(q)}}{32}\ge0.
\]
The covector support dimension five bounds all binary polar ranks by four, so the only allowed biases are zero and \(1/4\). Equality to zero means exactly that \(q\) annihilates \(M\). The total deficit \(3/4\) implies that there are three such nonzero equations, hence they form a two-dimensional subspace \(D\le C\). Its syndrome annihilator has dimension three and its seven nonzero points must be the entire missing set \(M\). Therefore the only attained syndrome which annihilates \(D\) is zero. Two independent members of \(D\) define the same feasible set \(S\).

#### Rank consequence

Keep those two equations on the effective source and impose equality of new linear-output coordinates to the existing quadratic visible map. This is an exact projection presentation with the same image and rank at most the original rank. Its independent linear output directions lie in the common radical and eliminate all output-identification equations from the effective compatibility system. Its effective compatibility dimension is therefore at most two. The established two-compatibility theorem gives rank at least ten, as required.

## Appendix. Earlier rank theorems and dimension reduction

### Rank eight for five AND gates in effective dimensions twelve and thirteen

Let \(A=\{(x,y,xy):x,y\in\mathbb F_2\}\). Ordinary generic rank is rank over the rational function field of the coefficients of an alternating polar pencil. A quadratic presentation of \(A^5\) is a common zero set of binary quadratic equations with a linear projection onto precisely \(A^5\). Auxiliary variables are unrestricted.

The earlier effective-dimension reduction leaves dimensions twelve and thirteen for an ordinary-rank-eight presentation. The new results exclude the following cases.

- At dimension twelve, a binary rank-eight pivot with primitive alternating cross space onto a symplectic six-space is impossible when there is no positively biased rank-two compatibility equation. Any algebraic common isotropic seven-space also yields a binary one, which proves rank ten by the affine-box theorem. In particular, the earlier construction of an isotropic space in the primitive transpose-alternating rank-three cross case gives dimension at least seven when the pivot radical has dimension four, so that case closes. Further positive rank-two pivot configurations are excluded in the codimension-one contraction model, including the case of an invisible common radical.
- At dimension thirteen, the remaining cross type splits over the binary field into a ten-dimensional rank-six exterior pencil and a three-dimensional alternating pencil. In the absence of an affine compatibility equation, the split case is impossible. The nonpositive case follows by a Fourier deficit count. The positive rank-two case follows by treating every possible dimension of the exterior compatibility syndrome. Any affine compatibility equation reduces the presentation to effective dimension at most twelve.
- At dimension thirteen, any positively biased rank-two compatibility quadratic whose radical gives the ten-dimensional contraction model after removing its one-dimensional common radical excludes rank eight. This holds even when that radical contributes visible variation.
- For the rank-six exterior summand, decomposable bivectors give explicit image deficits in four high-mass compatibility fibers. The bounds hold for any number of visible AND blocks.

The proofs below include the character, affine-fiber, and low-rank matrix-space arguments needed in the current cases. The appendix reproduces the earlier effective-dimension reduction and image bounds used in the deductions. Some finite lemmas are supplied with exact executable checks. The unrestricted five-gate rank bound remains open. Any rank-eight counterexample now has a rank-eight presentation in effective dimension twelve.

**Effective-dimension reduction.** If the unrestricted rank-ten bound fails for five gates, there is a rank-eight presentation in effective dimension exactly twelve, having no nonconstant affine compatibility equation. Its effective density is between \(1/4\) inclusive and \(1/2\) exclusive, and it has at least three independent compatibility equations.

Indeed, the earlier rank-six image bound excludes ordinary rank at most six and the earlier dimension theorem limits an ordinary-rank-eight candidate to dimensions twelve or thirteen. A fixed binary covector in the generic row space was already excluded. In dimension thirteen the earlier cross classification leaves exactly the symplectic-six type, which Part IV splits into \(P\oplus Z\). If there is no positively biased rank-two compatibility equation, Part V forces an affine one. If there is a positively biased rank-two compatibility equation, its polar vanishes on \(P\), because nonzero \(P\)-polars have rank six. Its affine derivative on \(P\) vanishes as well, since nonzero bias forces the derivative to vanish on the polar radical. Thus the positive equation depends only on \(Z\), and Parts VI and VII exclude every exterior compatibility dimension in this case.

An affine compatibility equation permits restriction to its zero hyperplane without changing the feasible output. To make a linear projection presentation on that hyperplane, introduce output coordinates related by equations to the restricted quadratic visible map. This cannot raise ordinary rank. Effective dimension is at most twelve, and the earlier rank and dimension lower bounds force rank eight and effective dimension exactly twelve. A further affine compatibility would give dimension at most eleven, already excluded. The earlier two-compatibility and density theorems give the stated equation count and strict upper density, while \(1024\) distinct labels on \(2^{12}\) points give the lower density.

#### Part I. Binary descent for an isotropic seven-space in effective dimension twelve

**Theorem.** Let \(\mathcal B\) be a linear pencil of binary alternating forms on a twelve-dimensional vector space \(V\), with zero common radical. Assume its generic row space contains no nonzero fixed binary covector. If the scalar extension to an algebraic closure admits a commonly isotropic seven-dimensional space, then the binary pencil admits one as well. No uniqueness hypothesis is needed.

**Proof.** Work first over the algebraic closure \(k\). The generic row space of the full pencil cannot contain a nonzero fixed vector even over \(k\): requiring such a candidate row to belong to that generic row space is a homogeneous system of linear coefficient equations over \(\mathbb F_2\), obtained from the augmented minors. A nonzero \(k\)-solution would imply a nonzero binary solution.

For a commonly isotropic seven-space \(J\), the cross space from \(J\) to the dual of \(V/J\) has zero common kernel, since a vector in its common kernel already pairs trivially with \(J\). Its generic image contains no fixed nonzero vector, since those cross rows belong to the full generic row space. These properties are inherited by cross restriction to any fixed subspace of \(J\).

We recall the following small-rank consequence of the operator-space classification. A linear space of cross matrices with zero common kernel and with no nonzero fixed generic image vector has domain dimension at most one if its rank is at most one, and at most three if its rank is at most two. For rank one, a linear rank-one family of outer products either shares a fixed image line or shares a functional line, as taking the sum of two with independent lines on both sides would give rank two. For rank two, if restricting to a hyperplane lowers its rank, the rank-one bound applies on that hyperplane. Otherwise reduce the target to the collective image. No quotient by a target line lowers rank, since such a line would lie in the generic image. The resulting rank-two space is primitive, so is the alternating three-by-three operator space. [De Séguins Pazzis, Local linear dependence seen through duality II, Theorem 5.5](https://arxiv.org/abs/1306.5722)

Take any second commonly isotropic seven-space \(J'\) and let \(d\) be the dimension of its projection in \(V/J\). Then \(J\cap J'\) has dimension \(7-d\). Its cross maps land in the annihilator of the projection of \(J'\), a fixed space of dimension \(5-d\), because vectors in the intersection pair trivially with \(J'\). If \(d\le4\), their generic rank is at most \(4-d\), since a generic image equal to that entire fixed space would contain fixed vectors. If \(d=5\) the cross maps are zero. Thus \(d=2\) would give rank at most two on dimension five, \(d=3\) would give rank at most one on dimension four, and \(d=4,5\) would give rank zero on a positive-dimensional domain. Each contradicts the rank bounds or the zero common kernel. Consequently any two such seven-spaces meet in dimension at least six.

The Frobenius orbit of \(J\) is finite because its coefficients lie in a finite extension of \(\mathbb F_2\). If the orbit has just one member, its unique reduced echelon matrix is Frobenius-invariant, so \(J\) is binary. Otherwise pick distinct members \(J_1,J_2\), and write \(S=J_1\cap J_2\) and \(T=J_1+J_2\) of dimensions six and eight. Every orbit member \(J_3\) either contains \(S\) or is contained in \(T\). To see this, if \(J_3\) fails to contain \(S\), its two intersections with \(J_1,J_2\) are six-dimensional with intersection of dimension five. Their sum is \(J_3\) and lies in \(T\). If a member contains \(S\) but is outside \(T\), it meets \(T\) exactly in \(S\), so could not meet a member contained in \(T\) but omitting \(S\) in dimension six. Thus either every orbit member contains \(S\), or every member is contained in \(T\).

In the first case the intersection of the entire orbit is \(S\), and the sum of the entire orbit is a space \(T'\) of dimension at least eight. Both are Frobenius-invariant and hence binary. The space \(S\) pairs trivially with every orbit member under every form, so it pairs trivially with \(T'\). Extending \(S\) by any binary line from \(T'/S\) yields a binary commonly isotropic seven-space.

In the second case the entire orbit spans \(T\), so \(T\) is binary. Each restricted form on \(T\) has both \(J_1,J_2\) as isotropic hyperplanes. It has rank at most two, and if nonzero its support plane contains both independent hyperplane normals: this is exactly the condition for a decomposable alternating form to vanish on either hyperplane. Thus the entire restricted pencil is supported on at most two covectors. If it is zero, any binary seven-space in \(T\) works. Otherwise its common radical is binary of dimension six, and extension by any binary line in the two-dimensional quotient gives a binary seven-space isotropic for the pencil. This completes the descent.

#### Part II. Excluding the primitive alternating cross case at effective dimension twelve

Let \(A=\{(x,y,xy):x,y\in\mathbb F_2\}\). Consider a quadratic presentation with linear projection onto exactly \(A^5\), ordinary polar rank eight, and effective dimension twelve. The effective direction space omits the common radical of all original equation polars. The compatibility space is the span \(C\) of the quadratic constraints on the effective domain. Write \(c=\dim C\).

**Theorem.** Suppose \(c\ge3\), no rank-two compatibility quadratic has positive bias, and there is a binary rank-eight polar \(Q\) in the full pencil with the following cross structure. Write \(H=\operatorname{rad}(Q)\), of dimension four, and choose a complement \(U\), of dimension eight. The cross space from \(H\) to \(U^*\) is of alternating kind with collective image \(E_0\) of dimension six symplectic for \(Q_U^{-1}\). This means that, up to binary identifications, the cross maps are \(h\mapsto v\wedge h\) into \(E_0=\bigwedge^2 H\) for every parameter \(v\in H\), and are zero in a complementary target. Then no such presentation exists.

The required binary identification also follows if the cross space is of the indicated alternating kind over an algebraic closure for a binary \(Q\). In fact the collective image \(E_0\) is already binary. The space of cross operators has dimension four, and a linear parameter-to-kernel map is characterized by the polynomial identity that its image vector is killed by the corresponding cross operator. Over the algebraic closure the solutions form a line: after a wedge identification, a solution preserves each parameter line, hence is scalar. The coefficient equations are binary, so a nonzero binary solution exists and is an isomorphism. Pairing the resulting parameter with an argument in \(H\) gives an alternating bilinear map \(H\times H\to E_0\), yielding the binary exterior-square isomorphism.

#### Effective equations and restriction geometry

To obtain effective coordinates, split the original quadratic equation domain into a complement and its common polar radical \(D\). The equation vector has the form \(q(u)+Ld\) with \(L\) linear on \(D\). The visible image of \(\ker L\) stabilizes \(A^5\) by translation. In an affinely independent four-point set every nonzero difference determines a unique unordered pair, so the stabilizer is trivial. A linear right inverse to \(L\) on its image, extended to the equation-value space, gives a quadratic visible representative on the effective complement. Its polar forms and the compatibility polars obtained by annihilating \(\operatorname{im}L\) belong to the full effective pencil. Denote the visible representative by \(\Phi\) and the common zero set of \(C\) by \(S\).

For an \(N\)-dimensional affine source with \(b\) independent quadratic constraints and an image in \(A^m\), a combined ordinary polar rank at most \(2r\) gives the fiber lower bound \(2^{N-b-m-r}\). This follows by expanding the constraint indicators, together with one affine point-indicator equality composed with the quadratic map per visible block. The sign sum of a quadratic of polar rank \(2s\) is zero or \(\pm2^{N-s}\). To see this, square the sign sum and sum first over translations in the original variable. Only the polar radical survives, where the function after subtracting its value at zero is linear. A nonzero bias also implies a zero derivative along the polar radical. The expansion proves divisibility by \(2^{N-b-m-r}\) when the exponent is nonnegative, and nonemptiness supplies the same lower bound when that exponent is negative. Thus on an unconstrained affine source, the image size is at most \(2^{m+r}\). For one constraint \(f\) the corresponding cap is \(2^{m+r}(1+\beta(f))\), where \(\beta(f)=\mathbb E(-1)^f\).

Use \(U=U_E\oplus F\), with \(\dim U_E=6\), \(\dim F=2\), dual to the symplectic splitting of \(U^*\) as \(E_0\) and its symplectic perpendicular. Selector coordinates are denoted by \((p,z)\in E_0^*\oplus F\), with \(p\) regarded as an alternating form on \(H\). The polar rank of a member of the pencil with nonzero cross parameter is at least six: three independent cross pairs give six alternating ranks. For an effective quadratic \(f\) with cross parameter \(v\), its derivative along \(H\) at selector \((p,z)\) is the row
\[
 \lambda_f+\iota_v p\in H^*,
 \qquad (\iota_v p)(h)=p(v,h),
\]
for a fixed \(\lambda_f\). The map \(p\mapsto\iota_v p\) for \(v\ne0\) has rank three, so any specified value occurs in zero or eight of the 64 base selectors \(p\). A simultaneous specification for two independent parameters occurs in zero or two base selectors, since the kernel then consists of forms on a two-dimensional quotient.

The whole pencil vanishes on \(H\times H\). This follows from the first-order Schur complement of \(Q+tB\) at its nonsingular constant block for generic \(B\); the constant block already has rank eight. For every generic nonzero cross parameter \(v\), the selector kernel is \(K_E(v)\oplus F\), where \(K_E(v)\subset U_E\) annihilates \(v\wedge H\). The selector restriction on this kernel has rank at most two after eliminating three alternating cross pivots. Such elimination leaves the kernel pairings unchanged, as these selectors pair to zero with all pivot vectors in \(H\). The form \(Q_U\) vanishes on \(K_E(v)\) and has a nondegenerate block on \(F\) orthogonal to \(U_E\). For two vectors in \(K_E(v)\) and a symplectic pair in \(F\), the four-dimensional Pfaffian on these vectors after adding \(tQ\) must vanish. Its coefficient of \(t\) is the \(B\)-pairing of the two vectors in \(K_E(v)\). This proves that the generic restriction of the full pencil to \(U_E\oplus H\) has rank at most six. Furthermore, if a binary pencil element \(B_0\) has cross parameter zero, adding an independent multiple of \(B_0\) does not change the kernel, and the same identity gives \(B_0|_{K_E(v)\times K_E(v)}=0\) for every \(v\).

The inverse symplectic form on \(E_0\) pulls back to the nonzero four-volume pairing on \(\bigwedge^2H\). Indeed its value on \((v\wedge x,v\wedge y)\) is zero by the second-order Schur identity for \(Q+tB\), and the resulting four-linear form is alternating. It is nonzero by the symplectic hypothesis and nondegenerate on the exterior square. Under the resulting identification \(U_E\simeq\bigwedge^2 H\), \(K_E(v)\) is identified with \(v\wedge H\). An alternating \(B_0\) with zero cross parameter thus induces a four-linear form on \(H\) alternating for the same reason, since it vanishes on \(K_E(v)\) for all \(v\). Its \(U_E,U_E\) block is either zero or a nondegenerate six-dimensional volume pairing. In particular, every compatibility quadratic of rank at most four and cross parameter zero is affine in \(p\) at each fixed \(z\).

We will also use that on the affine locus \(\iota_v p=d\), with all \(H\) and \(F\) coordinates unrestricted and \(v\ne0\), the full pencil has restricted rank at most six. The selector direction there has dimension five and annihilates \(v\wedge H\). A generic projected cross image has rank at most two, since \(w\wedge H\) intersects \(v\wedge H\) in the line \(\langle v\wedge w\rangle\) when \(v,w\) are independent. After taking two cross pairs the residual selector dimension is at most three when the cross rank is two, giving at most two further alternating ranks. For lower cross rank the total bound also holds by evenness and the selector dimension five.

#### Compatibility count and zero cross parameters

Let \(\delta=|S|/2^{12}\). Surjectivity gives \(\delta\ge1/4\). Every nonzero compatibility function has bias at most \(1/4\) under the hypothesis, since a nonzero constant function cannot vanish on \(S\). The Fourier expansion of the compatibility zero indicator gives
\[
 \sum_{q\ne0}\bigl(1/4-\beta(q)\bigr)\le3/4.
\]
In particular at most three compatibility functions have bias zero, and at most six can have rank at least six. If \(c\ge4\) the cross map from \(C\) to \(H\) is zero, since a nonzero such map would give at least \(2^{c-1}\) functions of rank at least six. For any \(c\ge3\) with zero compatibility cross map, all affine \(H\)-derivatives vanish, otherwise at least \(2^{c-1}\ge4\) nonzero compatibility functions would have zero bias. Thus in this case \(S\) is a union of entire affine \(H\)-cosets, with selector set \(S_U\) satisfying
\[
 64\le |S_U|\le 2^8\bigl(1/4+(3/4)2^{-c}\bigr)\le88 .
\]

On every feasible selector the three output-coordinate derivatives along \(H\) in a fixed block have rank at most one. Indeed the output is affine on the feasible \(H\)-coset and takes values in the affinely independent four points \(A\). There are at least 16 distinct feasible base selectors \(p\), because each has at most four spare \(z\)-selectors.

Suppose two of the derivative rows of one block have independent nonzero parameters \(v,w\). Dependence at a feasible \(p\) requires that one of those rows or their sum vanish, giving three zones with at most eight base selectors each. Pairwise intersections of the zones all equal the common zero set, of size at most two. If the third row has parameter outside \(\langle v,w\rangle\), then in each zone it must be zero or equal the active common row. Each option is a pair of independent contraction equalities, giving at most two points per option. The selectors where both original rows vanish impose no dependence condition on the third row. There are at most two of those, so the total bound is fourteen. If the third row's parameter is in \(\langle v,w\rangle\) but its affine offset differs from that of the corresponding linear combination of the first two rows, the nonzero common row in any zone must equal that fixed offset difference. Each zone then gives at most two points, and the common zero set has size at most two, again insufficient.

It follows that the active image directions of this block are among the three nonzero vectors of a two-dimensional binary plane. The six valid nonzero edge differences of \(A\) are distinct, leaving precisely one nonzero vector which is not an edge difference. If all three vectors in the plane are valid, their sum zero makes their edges a triangle: a sum of an even subset of distinct affinely independent vertices cannot be zero, so every vertex degree is even in the three edges. The fourth vertex can appear only when both independent derivative rows vanish. This is at most two base selectors, or eight selectors with their spare \(z\)-values. Those selectors produce at most \(8\cdot16=128\) labels, but fixing that vertex in the exact image requires \(4^4=256\). If one of the three directions is invalid, feasible \(p\) lie in just the other two zones. Having at least 16 requires two disjoint eight-point fibers and all four spare \(z\)-values on each. Thus \(S\) itself is a union of two affine domains of the form \(\iota_v p=d\). Their restricted rank is at most six as proved above, so together they yield at most \(2\cdot2^{5+3}=512\) labels, again too few.

Therefore each block has cross-parameter span at most one. If it has one nonzero parameter \(v\), two derivatives with this parameter and different offsets can be dependent only if one vanishes. This confines feasible base selectors to two fibers of \(p\mapsto\iota_v p\). A nonzero constant row in a block with a nonconstant row equally confines \(p\) to two fibers, because the nonconstant row must be zero or equal that constant. In both cases at least 16 feasible base selectors forces all 16 points of these two fibers and all spare values. The union of two distinct parallel fibers is affine over the binary field, so \(S\) would be an affine set, whose image has at most \(2^{5+4}=512\) labels. Hence in every remaining block the nonzero active direction is fixed: constant rows give a fixed direction, and a nonzero common parameter gives identical nonconstant rows and otherwise zero rows.

Each block therefore uses one fixed edge when active. Choose any edge for a block that is never active. There are \(2^5=32\) visible labels whose five coordinates are all outside their respective fixed edges. Each such label needs a selector where all blocks are inactive, which contributes just one label. The total image is at most \(32+(88-32)16=928\). This excludes the entire zero compatibility cross case.

#### Three compatibility equations with nonzero cross map

The remaining \(c=3\) case has rank one or two for the map from \(C\) to \(H\), since rank three would force seven high-rank compatibility polars.

Suppose this map has rank two, with image the plane \(P\subset H\). The six high-rank compatibility functions exhaust the deficit budget and all have bias \(1/8\), while the single nonzero kernel function \(q_{\rm low}\) has bias \(1/4\) and rank four. It has zero \(H\)-derivative by its nonzero bias and zero cross. The high functions for a fixed nonzero \(v\in P\) therefore have the same derivative-zero locus \(T_v\). On every selector in \(T_v\) both high functions are identically zero on the \(H\)-coset: their mean bias attains \(1/8\), and only the at most one eighth of selectors with derivative zero can contribute to that bias. Their difference \(q_{\rm low}\) vanishes on the full locus.

The offset \(\lambda(v)\) of the common derivative depends linearly on \(v\) on \(P\). Since its zero locus exists for every nonzero \(v\in P\), \(\lambda(v)(v)=0\). Evaluating at two independent parameters and their sum shows that the pairing is alternating on \(P\), and it extends to an alternating form on \(H\) by completing a basis. A single translation of \(p\) therefore makes every \(T_v\) a linear locus \(\iota_v p=0\). For each fixed spare \(z\), \(q_{\rm low}\) is affine in \(p\) by the restriction geometry. The three subspaces \(T_v\) span the selector hyperplane \(p(v_1,v_2)=0\) for a basis \(v_1,v_2\) of \(P\), since the intersection of the annihilator planes \(v\wedge H\) is \(\langle v_1\wedge v_2\rangle\). Thus \(q_{\rm low}\) vanishes on that whole hyperplane for every spare value \(z\). A quadratic vanishing on a hyperplane has polar rank at most two, by the alternating block form with a zero hyperplane block. This contradicts its rank four.

Suppose the compatibility cross map has rank one, with nonzero parameter \(v\). Four high functions have rank at least six and each costs at least \(1/8\) of deficit. The two-dimensional kernel \(C_0\) has zero affine \(H\)-derivative, because otherwise two low functions would have zero bias, costing another \(1/2\). All high functions have the same derivative on \(H\). At least one has positive bias, since otherwise the three low biases of at most \(1/4\) could not give density at least \(1/4\). Translate \(p\) so their shared derivative is \(\mu=\iota_v p\), with zero locus \(T\). Any high function of bias \(1/8\) vanishes on every full \(H\)-coset over \(T\), as off \(T\) its sign average is zero and \(T\) occupies only one eighth of the selectors.

If all four high functions have bias \(1/8\), the entire affine locus over \(T\) is feasible. This is because the highs vanish there, and their differences span \(C_0\). Its rank is at most six by the restriction geometry, so its image has size at most 256. The low feasible selector set has at most \(2^8(1+(3/4))/4=112\) points by the bias bound, of which the 32 selectors of \(T\) have already been counted. Outside \(T\) each remaining selector has at most eight feasible \(H\)-points because \(\mu\ne0\). This gives at most \(256+80\cdot8=896\) labels.

Suppose the four high functions do not all have bias \(1/8\). At most two can have that bias, since three highs which vanish on \(T\) force the fourth to vanish by addition. Then their total bias is at most \(3/8\), since rank at least six and at most eight leaves the next possible bias at most \(1/16\). Thus \(|S|\le1088\).

All three nonzero low functions now have rank four and bias \(1/4\). Indeed the alternating \(U_E,U_E\) block of any low is a scalar volume pairing by the restriction geometry. If this scalar map on \(C_0\) were nonzero, two low polars would have rank at least six, costing an additional \(1/4\) of deficit together with the high baseline \(1/2\). This would leave no room for a high with bias below \(1/8\). Thus all low polars have zero \(U_E,U_E\) block and rank at most four, since their remaining support consists of cross terms into a two-dimensional spare space and the spare alternating block. A low function of nonpositive bias would again cost the remaining \(1/4\). Hence each low has positive bias, which can only be \(1/4\) under the rank-two hypothesis.

For each low function \(q\), its derivative on \(U_E\) at spare selector \(z\) is an affine covector with injective linear part as a function of \(z\). Indeed the cross rank between \(U_E\) and \(F\) must be two, because the \(U_E,U_E\) block is zero and the full rank is four. As \(q\) has positive bias \(1/4\), this derivative vanishes at exactly one spare selector \(z(q)\), and \(q\) is identically zero there. For the three nonzero low functions, the three roots \(z(q)\) are either all equal or all distinct, by addition.

If the roots are equal, fix the common spare selector. All low functions vanish identically, so there is just one remaining high equation on the ten-dimensional affine space with directions \(U_E\oplus H\). Its normalized bias is between \(-1/8\) and \(1/8\), as only the eight base selectors \(p\) with derivative \(\mu=0\) can contribute. Its feasible set has at least \(2^{10}(1-1/8)/2=448\) points. The combined rank on this affine space is at most six by the restriction geometry, so its image has at most \((1+1/8)2^{5+3}=288\) labels by the single-constraint bound. Thus the total image of \(S\) has at most \(|S|-160\le928\) labels.

If the roots are distinct, choose independent low functions \(q_1,q_2\). At \(z(q_2)\) and \(z(q_1+q_2)\) the two low constraints reduce to \(q_1=0\). The resulting hyperplanes in the 64-point \(p\)-space have distinct nonzero normals by injectivity of the affine derivative as a function of \(z\). Their union has 48 points. On all of them outside the eight base points with \(\mu=0\), the high equation is solvable on the \(H\)-coset. Thus feasible selectors project to at least 40 distinct base points \(p\).

On any feasible selector the derivative direction of a visible block is determined by its three affine rows \(\lambda_i+\iota_{w_i}p\) in the quotient \(H^*/\langle\mu\rangle\). This quotient accounts for the one \(H\)-constraint: the feasible \(H\) directions are \(\ker\mu\), including all of \(H\) if \(\mu=0\). Since the output in each block is affine on these feasible directions, the three quotient rows have rank at most one there. Normalize representatives of the parameters \(w_i\) modulo \(\langle v\rangle\) by choosing any complement of that line. Two distinct nonzero normalized row functions can be dependent in the quotient on at most 38 base selectors. To prove this, dependence of rows \(R,S\) means at least one of \(R,S,R+S\) belongs to \(\{0,\mu\}\). A constant nonzero row can belong to that set on at most eight points, all in the one possible fiber \(\mu=R\). For a nonconstant normalized row \(d+\iota_w p\), with \(w\) independent of \(v\), either equality to \(0\) or to \(\mu\) requires \(\mu(w)=d(v)\) by evaluating on \(v\). At fixed \(\mu\) each equality has at most two solutions in \(p\), by the simultaneous contraction rank. If \(d(v)=1\), evaluating on \(w\) shows at most one of the two equalities is possible. There are then at most eight points, from four possible values of \(\mu\). If \(d(v)=0\), three nonzero values of \(\mu\) can contribute four each, and \(\mu=0\) contributes at most two since both equalities coincide. This gives at most 14 points. Thus a triple containing a constant nonzero row covers at most \(8+14+14=36\) points.

If all three rows are nonconstant and some offset evaluates to one on \(v\), exactly two offsets do, giving at most \(8+8+14=30\) points. Finally, if all three offsets evaluate to zero there, the first two parameters \(w,w'\) are independent modulo \(v\), since the third normalized row is nonconstant. Outside the common annihilator line of \(w,w'\) in the three-dimensional \(\mu\)-space, exactly one of \(\mu(w),\mu(w'),\mu(w+w')\) equals zero. The six such values of \(\mu\) supply at most four points each. The one nonzero value in the common annihilator can supply at most its whole eight-point fiber, and \(\mu=0\) at most six points from the three rows. The resulting bound is \(6\cdot4+8+6=38\), as claimed.
Since the presentation has at least 40 feasible base points, each block has only identical nonzero normalized row functions, with the other rows zero. This gives one fixed edge each time that block is active. As before the 32 labels outside all five edges require at least 32 entirely inactive selectors, each contributing one label. Every such selector has at least eight feasible points, since its affine \(H\)-constraint has rank at most one. Thus the image has size at most \(|S|-7\cdot32\le864\). This last contradiction completes the proof.

#### Part III. A twelve-dimensional exclusion using codimension-one contraction

Let \(A=\{(x,y,xy):x,y\in\mathbb F_2\}\). All domains are binary, and ordinary rank is rank at the generic point of an alternating pencil. An effective presentation has zero common polar radical. The proofs below use the effective-coordinate construction of the quadratic visible map and the rank-six cap \(15\cdot2^m\) for a quadratic map with image contained in \(A^m\). In particular, the two cosets of a hyperplane of restricted rank at most six can contribute at most 960 labels to \(A^5\).

**Theorem.** Consider an effective twelve-dimensional presentation of \(A^5\) with a positively biased rank-two compatibility quadratic \(ab\). Put \(H=\ker a\cap\ker b\). Suppose that \(H\) has restricted ordinary rank six and a one-dimensional common polar radical \(K\), and its nine-dimensional quotient carries a codimension-one contraction model. This means there is a decomposition \(H=V\oplus J_0\oplus K\) with \(\dim V=4\), \(J_0\subset\bigwedge^2 V^*\) a five-space, and restricted cross maps on \(J_0\) given by all contractions by \(v\in V\). Write \(z\ne0\) for the bivector annihilating \(J_0\).

The full ordinary rank is at least ten in any of the following cases.

- The visible derivative along the feasible \(K\) directions vanishes separately in each of the three feasible \(H\)-cosets.
- The bivector \(z\) is nondecomposable.
- The bivector \(z\) is decomposable and the two selector rows crossed with \(K\), as linear forms on the pencil parameters, do not span the pullback via \(v\) of the annihilator of the two-dimensional support of \(z\).

The codimension-one contraction hypothesis itself is automatic if the rank-six quotient has no fixed nonzero generic row and admits a rank-six pivot over an algebraic closure whose cross block has generic rank two.

#### A local cap when the common radical is invisible

On any affine domain with direction \(V\oplus J_0\), scalar derivatives on \(J_0\) have the form
\[
 p\mapsto \lambda+p\wedge v\bmod z .
\]
A nonzero derivative function of this form vanishes at at most four selectors, since wedging with nonzero \(v\) has rank three and reduction modulo a line lowers the rank by at most one. For a map with image in \(A^5\), if some compatibility derivative function is nonzero, at least twelve selectors have a nonzero evaluated derivative. At those selectors the feasible affine dimension is at most four, hence the image has at most sixteen labels. At each of the other selectors its affine image has at most thirty-two labels. The total is at most \(12\cdot16+4\cdot32=320\).

If all compatibility derivatives vanish identically, the constraints depend only on \(p\). Ten occupied selectors suffice for a cap of 320. With no constraints the rank-six sign expansion for five visible point indicators gives at most \(2^{5+3}=256\) labels. With more than ten occupied selectors and a nonzero pure selector constraint, there can only be one independent constraint and it is a positively biased rank-two quadratic, so at most twelve selectors are occupied. To see the dimension statement, put the first constraint in affine coordinates as \(ab\) on \(V\). Any independent pure selector constraint either has a nonzero free quadratic part on all three feasible \((a,b)\)-slices, costing at least one point in each, or is affine on the slices, costing at least two points in some slice. In the latter case identically vanishing on all three slices would make it a multiple of \(ab\).

On these at least eleven occupied selectors, a visible block has scalar derivative evaluations of rank at most one. Two independent derivative functions cannot be pointwise dependent at eleven selectors. Its three nonzero combinations each have at most four zeros. If any has at most two, their union has at most ten points. Otherwise all three zero sets have four points and all their cross parameters are nonzero. The two independent cross parameters, \(v,w\), must satisfy \(z=v\wedge w\): for a four-point zero set the quotient by \(z\) must lower the rank of wedging by the parameter, so \(z\) belongs to \(v\wedge V\) and \(w\wedge V\). The three zero sets are affine planes with common direction \(\langle v,w\rangle\). If their representatives are \(p_1,p_2,p_3\), the sum of the functions gives
\[
 (p_1+p_3)\wedge v=(p_2+p_3)\wedge w\bmod z.
\]
The images of \(v\wedge V\) and \(w\wedge V\) intersect trivially modulo \(z\), so the planes are identical. This proves the claimed impossibility.

Thus each block uses a globally fixed edge whenever active, by uniqueness of the unordered pair for a nonzero difference in \(A\). The fully active selectors together contribute at most \(2^5\) labels, and each of the remaining, non-fully-active selectors contributes at most \(2^4\). There are at most twelve selectors and the total is bounded by 224. This proves the local cap 320. When \(K\) is invisible on the feasible affine directions, a linear right inverse to the constraint derivative along \(K\) descends the visible map to a quadratic map, so this cap applies in each of the three feasible \(H\)-cosets. Their total is at most 960.

#### Aligning the selector rows modulo the bivector

Suppose now the full rank is at most eight. Let \(B\) be the generic form and \(D=\operatorname{rad}(B|_H)\) its generic restricted radical. With \(K=\langle k\rangle\), the selector crosses on \(k\) give linear forms \(l_a,l_b\) in the pencil parameters. These are independent. Indeed a nonsingular block of order six on \(H\) leaves residual rank at most two, so the two selector cross rows into \(D\) are proportional. If both crosses on \(k\) vanish, \(K\) is in the full common radical. If one binary combination vanishes on \(k\) and another is nonzero there, the first combination vanishes on all \(D\), giving a hyperplane of restricted rank at most six. Both are excluded.

Let \(g_a,g_b\) be linear-parameter lifts to \(\bigwedge^2V\) of the selector rows crossed with \(J_0\). Since \(D\) contains the kernel of the generic contraction on \(J_0\), the proportionality yields the polynomial relation
\[
 v\wedge(l_b g_a+l_a g_b)\in\langle v\wedge z\rangle
\]
over the parameter field. Here the annihilator of the contraction kernel in \(J_0^*=\bigwedge^2 V/\langle z\rangle\) is the image of \(v\wedge V\).

If \(z\) is nondecomposable, the linear map \(v\mapsto v\wedge z\) is injective, as is seen in the basis \(z=e_1\wedge e_2+e_3\wedge e_4\). Its rank restricted to either parameter hyperplane \(l_a=0\) or \(l_b=0\) is at least three. For decomposable \(z\), this linear map has kernel the support plane of \(z\) and rank two. Its rank on a parameter hyperplane drops to one precisely when the defining linear form belongs to the pullback of the support annihilator. If the span of \(l_a,l_b\) differs from this pullback plane, it has two independent linear forms outside that plane. We may take the selector directions giving those two forms, translating the affine selector coordinates so the forbidden point is still \((1,1)\). This preserves \(ab\) as indicator of that point on the selector quotient. Thus in either of the stated alignment cases we may assume both restricted ranks for \(v\mapsto v\wedge z\) are at least two.

Reduce the displayed polynomial relation modulo \(l_a\); use its coordinate cross-products with \(v\wedge z\) to express the proportion without denominators. Since \(l_b\) stays nonzero, \(v\wedge g_a\) is proportional to \(v\wedge z\) in the quotient field. Two independent coordinates of \(v\wedge z\) are coprime linear polynomials. Hence their common proportion is a linear polynomial: each divides the corresponding coordinate of \(v\wedge g_a\) by the cross-product relation. Subtract that polynomial times \(z\) from \(g_a\); the wedge by \(v\) now vanishes. The image of \(v\) on \(l_a=0\) has dimension at least three. A linear map \(g\) with \(v\wedge g=0\) on such an image is \(v\wedge w_a\) for a constant vector \(w_a\): on nonzero \(v\) use \(\ker(v\wedge-)=v\wedge V\); first factor through \(v\) by intersecting these kernels across three independent \(v\)'s, then compare a basis and its pair sums. In detail, writing \(g(v_i)=v_i\wedge w_i\), the sums imply \(w_i+w_j\in\langle v_i,v_j\rangle\), so all \(w_i\) agree with a single \(w_a\) away from their own \(i\)-th basis coordinate. Thus \(g_a=v\wedge w_a+l_ac_a\bmod z\), and likewise \(g_b=v\wedge w_b+l_bc_b\bmod z\).

Substitution makes \(v\wedge(c_a+c_b)\) proportional to \(v\wedge z\) for all parameters. The same coprime coordinate argument makes the ratio constant, since now both sides are linear in the parameters. It follows that \(c_a=c_b\bmod z\), using surjectivity of \(v\). Replace \(J_0\) by the graph of this common covector into \(K\) and shift the selector directions by \(w_a,w_b\) in \(V\). This removes both selector crosses into \(J_0\). All derivatives on \(J_0\) consequently depend only on \(p\in V\).

#### Saturation and the one-dimensional derivative check

As a result, the at most six feasible affine cells at any fixed \(p\), indexed by the three \((a,b)\) choices and the \(K\) bit, all have the same feasible direction and visible image direction \(E_p\) along \(J_0\). If \(k_p\) visible blocks are active in this direction they each use a fixed edge at \(p\), and the inactive block-label tuples are at most six. Thus at most \(2^{k_p}\min(6,4^{5-k_p})\le64\) labels occur at \(p\). Full coverage forces all sixteen selectors to attain 64 with four active blocks. Also \(\dim E_p=4\): if it were at most three, the sixteen active tuple choices for each of the four inactive labels would take at least eight cells in total. Since \(\dim J_0=5\), the compatibility derivative evaluation rank at every \(p\) is at most one. A nonzero derivative function vanishes at at most four selectors as above; if the space of derivative functions has dimension \(d\ge2\), zero-incidence counting gives
\[
 16(2^{d-1}-1)\le4(2^d-1),
\]
which fails. Thus its dimension is at most one.

The finite assertion now needed is the one-dimensional version of the derivative pair check. In the nine-dimensional function space \(p\mapsto\lambda+p\wedge v\bmod z\), quotient by any one-dimensional subspace of derivative functions. A pair of distinct nonzero classes that becomes dependent at all sixteen selectors will be called pointwise dependent. For either possible bivector rank of \(z\), the nonzero evaluated classes occurring in such pairs span at most one direction at each selector. In fact a rank-four \(z\) allows no such pairs and a rank-two \(z\) allows 27 pairs across the 511 possible one-spaces. A complete checker follows.

```python
from itertools import combinations
ij = tuple(combinations(range(4), 2))

def wedge(v, p):
    answer = 0
    for k, (i, j) in enumerate(ij):
        vi, vj = (v >> i) & 1, (v >> j) & 1
        pi, pj = (p >> i) & 1, (p >> j) & 1
        answer += ((vi & pj) ^ (vj & pi)) << k
    return answer

values = [[(f & 63) ^ wedge(f >> 6, p) for p in range(16)]
          for f in range(1024)]
for z, expected in [(1, 27), (33, 0)]:
    total = spaces = 0
    for d in range(1, 1024):
        if d >= (d ^ z):
            continue
        spaces += 1
        rows = [f for f in range(1,1024)
                if f < min(f ^ d, f ^ z, f ^ d ^ z)]
        assert len(rows) == 255
        evals = []
        for p in range(16):
            y = values[d][p]
            evals.append([min(x, x ^ z, x ^ y, x ^ z ^ y)
                          for x in (values[f][p] for f in rows)])
        masks = [[0] * 64 for p in range(16)]
        for p in range(16):
            for i, x in enumerate(evals[p]):
                masks[p][x] |= 1 << i
        flexible = [set() for p in range(16)]
        full = (1 << len(rows)) - 1
        for i, f in enumerate(rows):
            possible = full ^ ((1 << (i+1)) - 1)
            for p in range(16):
                x = evals[p][i]
                if x:
                    possible &= masks[p][0] | masks[p][x]
                if not possible:
                    break
            total += possible.bit_count()
            while possible:
                bit = possible & -possible
                j = bit.bit_length()-1
                possible ^= bit
                for p in range(16):
                    x, y = evals[p][i], evals[p][j]
                    if x or y:
                        flexible[p].add(x or y)
        assert all(len(s) <= 1 for s in flexible)
    assert spaces == 511 and total == expected
    print(z, spaces, total)
```

The checker represents function offsets in the first six binary positions and the parameter in the last four, then uses least integer representatives modulo both the fixed constant function \(z\) and a derivative generator. It normalizes \(z\) to \(e_1\wedge e_2\) or \(e_1\wedge e_2+e_3\wedge e_4\), the two normal forms up to change of basis for a nonzero alternating bivector on a four-space. \(z=1\) and \(z=33\) are their bit encodings. At each selector the evaluation representatives are reduced by the two corresponding values as well. Potential partners are exactly those with zero or equal evaluation whenever the first row's evaluation is nonzero. For every fixed derivative one-space, the singleton-direction test is stronger than a dimension-one check in the evaluation quotient.

When the derivative space has dimension zero, two independent functions cannot be pointwise dependent on all sixteen selectors: zero sets of their three nonzero combinations contain at most twelve selectors. In either dimension, each block whose three coordinate derivatives span at most one function class has a globally fixed edge whenever active. The evaluated directions for all other blocks lie in one common line at each \(p\), by the finite check and the fact that any nonzero class from such a block belongs to a pointwise dependent pair. Hence at least two blocks have globally fixed edges: otherwise four or more blocks together contribute at most one derivative direction, and the remaining block adds at most one, contradicting \(\dim E_p=4\). Choosing two labels outside those two fixed edges yields an uncovered visible tuple, since exactly one block is inactive at any \(p\). This excludes rank eight.

#### Obtaining codimension-one contraction at effective dimension nine

Here we give the structural implication in the theorem. Extend to an algebraic closure \(k\) and choose the specified rank-six pivot \(Q\), with direction decomposition \(U\oplus H_0\) where \(H_0=\operatorname{rad}Q\) and \(\dim U=6,\ \dim H_0=3\). The Schur complement argument for \(Q+tB\) shows that \(H_0\) is commonly isotropic and the generic cross image \(X:H_0\to U^*\) is isotropic for \(Q_U^{-1}\). Its common kernel is zero. Also its generic image contains no nonzero fixed vector: such a vector extends to the full generic row space by zero on \(H_0\), and the linear coefficient equations for fixed-row membership descend to the binary field.

By assumption \(X\) has ordinary rank two. Its restriction to any domain hyperplane retains rank two, since a rank-one pencil on a two-dimensional domain must have common kernel or a fixed generic image line. The generic image condition also forbids any target quotient rank drop after reducing the target. Thus it is primitive, and the primitive upper-rank-two classification over the algebraic closure identifies it with the alternating \(3\times3\) pencil: \(X(h)=v\wedge h\), with collective image \(E=\bigwedge^2 H_0\) and parameter \(v\in H_0\). We use also the classical upper-rank-three primitive classification from [De Seguins Pazzis, Local linear dependence seen through duality II, Theorems 5.5 and 5.8](https://arxiv.org/abs/1306.5722): the pencil or its transpose is \(h\mapsto\varphi(v\wedge h)\) in a four-dimensional domain with \(\varphi\) a surjection from its exterior square to the reduced target.

The space \(E\) is Lagrangian for \(Q_U^{-1}\): every two bivectors in dimension three have a common factor and belong to one isotropic \(v\wedge H_0\). Set \(U_0=\operatorname{ann}E\subset U\). The generic kernel of \(X^{\mathsf T}\) in \(U\) is a four-space \(U_0+\langle y\rangle\) where \(y\bmod U_0\) corresponds to \(v\) under the volume identification \(E^*\cong H_0\). Thus \(Q_U\) pairs \(y\) with \(U_0\) by the covector \(v\), after a fixed identification of the three-space \(U_0\). The cross rank two contributes four to the full generic rank, so the restriction of the selector block to \(\ker X^{\mathsf T}\) has rank at most two. This holds after adding an independent multiple \(tQ\), since the cross block stays fixed. The order-four Pfaffian coefficient at \(t\) gives \(v\wedge A|_{U_0}=0\), where \(A\) is the generic selector form. The elementary wedge identity for linear parameter families then gives \(A|_{U_0}=c\wedge v\) for a fixed covector \(c\). One can see this by identifying the selector two-form with a three-vector using volume: if \(r\) is its linear coefficient vector, \(v\cdot r=0\) implies \(r=Mv\) with a fixed alternating matrix by coefficient comparison, and such an \(M\) is the cross-product matrix for \(c\). In particular \(H_0\) together with any fixed two-plane in \(\ker c\subset U_0\) is a commonly isotropic five-space \(J_0\) over \(k\).

The cross pencil on that \(J_0\) has zero common kernel and no nonzero fixed generic image. It has ordinary rank three: elementary rank-one classification and the primitive rank-two classification bound the domain of rank at most two by three under these conditions. A rank drop on a domain hyperplane would therefore bound the domain by four. Its collective target has dimension four, since a three-dimensional collective image would be fixed. The primitive upper-rank-three classification now shows that the cross pencil is the dual of an exterior-square quotient from a four-space. Equivalently, on \(J_0\) it is contraction restricted to a five-space of alternating forms on the quotient \(V\), which has dimension four.

Any other commonly isotropic five-space projects to \(V\) in some dimension \(d\). Its intersection with \(J_0\) has dimension \(5-d\), and each form there annihilates the \(d\)-dimensional projection since all cross parameters occur. Thus \(5-d\le\binom{4-d}{2}\), impossible for \(1\le d\le4\). Uniqueness makes \(J_0\) binary by Frobenius invariance of its reduced row-echelon matrix. For the binary cross-operator space \(W\) of dimension four, linear maps \(f:W\to V\) satisfying \(X(b)^{\mathsf T}f(b)=0\) are specified by binary homogeneous coefficient equations. Over \(k\) this space of maps is a line containing an isomorphism: relative to the contraction identification, every such map preserves each generic parameter line, and therefore is scalar. A nonzero binary solution is consequently an isomorphism. Pairing \(X(b)(h)\) with \(f(b')\) gives alternating forms in \(b,b'\), and injectivity in \(h\) follows from the zero common kernel. This realizes the binary \(J_0\) as a codimension-one subspace of \(\bigwedge^2V^*\) with all contractions, as required.

#### Part IV. Binary splitting of the thirteen-dimensional symplectic-six cross case

Let \(\mathcal B\) be a binary alternating pencil on a thirteen-dimensional vector space \(V\), with zero common radical, ordinary rank eight and no nonzero fixed binary covector in its generic row space. Work over an algebraic closure \(k\), choose a rank-eight pivot \(Q\), and decompose \(V_k=U\oplus H\) with \(H=\operatorname{rad}Q\), \(\dim U=8\) and \(\dim H=5\). Suppose the cross pencil \(X\colon H\to U^*\) has ordinary rank four and there is a hyperplane \(H_0\subset H\) whose cross restriction is of alternating kind onto a symplectic six-dimensional collective image \(E\subset U^*\). Here alternating kind means that the restriction has the form \(h\mapsto\phi(v\wedge h)\) for a fixed linear map \(\phi\colon\bigwedge^2H_0\to E\), with \(v\) ranging over \(H_0\) as a surjective linear function of the pencil parameters. The symplectic form on \(U^*\) is \(Q_U^{-1}\).

**Theorem.** There is a binary direct sum \(V=P\oplus Z\), of dimensions ten and three, such that \(\mathcal B(P,Z)=0\). The restriction to \(P\) is a five-dimensional space of constant nonzero rank six. Over \(k\) it is the wedge-volume pencil on \(\bigwedge^2k^5\). The restriction to \(Z\) is the full three-dimensional alternating space.

In particular any quadratic compatibility functions and quadratic output map with polars in this pencil can be written as sums of functions on \(P\) and on \(Z\). The defining constraints can still couple the two factors.

#### Normalizing the cross blocks

Write \(W=H_0\). The Schur complement of the \(U\)-block of \(Q+tB\), for a generic pencil element \(B\) independent of \(t\), shows that \(H\) is commonly isotropic and the generic cross image is isotropic for \(Q_U^{-1}\). Pulling the inverse form back along \(\phi\) gives a pairing of two bivectors by a volume form on \(W\): it vanishes on \((v\wedge h,v\wedge h')\), so the corresponding four-linear form vanishes whenever any two arguments coincide. It is nonzero by the symplectic hypothesis and \(\dim W=4\).

Use that pairing to identify the six corresponding selectors \(U_6\subset U\) with \(\bigwedge^2W\) and take the complementary symplectic two-dimensional space \(T\) in \(U\). Write \(H=W\oplus k h_0\). The \(E\)-component of the cross column of \(h_0\), in these coordinates, belongs to \(v\wedge W\), since it pairs trivially with that Lagrangian. This component \(F\) has degree one in the independent pencil coefficients and satisfies \(v\wedge F=0\). It follows that \(F=v\wedge u_0\) for a fixed \(u_0\in W\). Replace \(h_0\) by \(h_0+u_0\). Its remaining cross column on \(T\) is a covector \(w\), also a linear function of the coefficients. Its collective image is \(T^*\). Generic rank four makes it nonzero, and a fixed image line in \(T^*\) would be a fixed vector in the generic row space. Such a vector over \(k\) would give a binary one: append the fixed row to the generic full matrix and impose its row-space membership by vanishing of nine-row minors. Comparing coefficients gives homogeneous linear equations over \(\mathbb F_2\) on the fixed row.

For clarity, the elementary polynomial fact used here and below is that when \(v_1,\ldots,v_4\) are independent variables, \(v\wedge F=0\) implies \(F=v\wedge L\) for a bivector-valued polynomial \(F\), with \(L\) one degree lower when \(F\) is homogeneous. The three-index equations give \(v_1F_{ij}=v_iF_{1j}+v_jF_{1i}\) for \(i,j\ne1\). Reducing modulo \(v_1\) and using coprime distinct indeterminates \(v_i,v_j\) gives \(F_{1i}=v_i d\) modulo \(v_1\) for one common polynomial \(d\) in the other variables. Set \(L_1=d\) and \(L_i=(F_{1i}+v_i d)/v_1\). The three-index equation gives the formula for the other components.

#### Removing the selector mixed block

The generic kernel of \(X^{\mathsf T}\) on the selectors is now \((v\wedge W)\oplus k\ell(w)\), where \(\ell\colon T^*\to T\) is any fixed linear isomorphism with \(w(\ell(w))=0\). The selector block vanishes on this kernel because four cross pivots already contribute rank eight. Indeed, the kernel vectors pair trivially with the pivot vectors in \(H\), so eliminating those pivots leaves their mutual pairings unchanged.

Identify \(U_6^*\) with \(\bigwedge^2 W\) by the volume pairing. Let \(M\colon T\to \bigwedge^2 W\) be the mixed block of the selectors. Vanishing on the kernel gives \(M\ell(w)\in v\wedge W\). The polynomial fact gives \(M\ell(w)=v\wedge L\) with \(L\) linear in the pencil coefficients. On the coefficient subspace \(\ker w\), \(v\wedge L=0\), and the image of \(v\) there has dimension at least two. Comparing independent values of \(v\) and their sum shows that \(L\) on \(\ker w\) is a common scalar multiple of \(v\). At a parameter where \(v=0\), comparison with two independent values also proves \(L=0\). Subtract that scalar multiple from \(L\), which does not change its wedge with \(v\). The resulting \(L\) factors through \(w\). Shearing \(T\) by the fixed map to \(W\) that sends \(\ell(w)\) to \(L(w)\) removes this term. For the remaining mixed block \(M'\), \(M'\ell(w)=0\). The two coordinates of \(w\) are independent parameters, so the two-column equation gives \(M'=c\,w\) for a fixed bivector \(c\). Shearing \(U_6\) by \(h_0\) according to the covector represented by \(c\) removes \(M'\). Neither shear changes the normalized cross pencil. The latter shear does not change the \(U_6\)-block because \(h_0\) pairs trivially with \(U_6\).

The \(U_6\)-block \(A(v,s)\) vanishes on pairs in \(v\wedge W\), with \(s\) denoting parameters independent of \(v\). Each coefficient in \(s\) evaluated on two bivectors is an alternating four-form on \(W\), by the same repeated-argument test as for the volume pairing. It is therefore a scalar volume form. The remaining \(v\)-linear block can be removed by a fixed shear \(U_6\to W\). The following coefficient calculation verifies that it is so. There are 60 coefficients (four parameters times 15 alternating entries). Vanishing on pairs \(v\wedge e_i,v\wedge e_j\) gives equations of rank 36. The 24 elementary coordinate shears give 24 independent solutions, hence every solution is a shear. Both computations use binary coefficients and are unchanged by scalar extension.

```python
from itertools import combinations

pairs = list(combinations(range(4), 2))
loc = {p: i for i, p in enumerate(pairs)}
block_pairs = list(combinations(range(6), 2))
b_loc = {p: i for i, p in enumerate(block_pairs)}

def wedge_i(a, b):
    return loc[tuple(sorted((a, b)))]

def block_i(a, b):
    return b_loc[tuple(sorted((a, b)))]

def rank(rows):
    pivots = {}
    for x in rows:
        while x:
            j = x.bit_length() - 1
            if j not in pivots:
                pivots[j] = x
                break
            x ^= pivots[j]
    return len(pivots)

rows = []
for h, j in combinations(range(4), 2):
    by_monomial = {}
    for ell in range(4):
        for a in range(4):
            if a == h:
                continue
            for b in range(4):
                if b == j:
                    continue
                p, q = wedge_i(a, h), wedge_i(b, j)
                if p == q:
                    continue
                mon = tuple(sorted((ell, a, b)))
                bit = 1 << (15 * ell + block_i(p, q))
                by_monomial[mon] = by_monomial.get(mon, 0) ^ bit
    rows.extend(by_monomial.values())

shears = []
for src in range(6):
    for dst in range(4):
        mask = 0
        for ell in range(4):
            for p, q in block_pairs:
                x = (p == src and len({ell, dst, *pairs[q]}) == 4)
                y = (q == src and len({ell, dst, *pairs[p]}) == 4)
                if x ^ y:
                    mask ^= 1 << (15 * ell + block_i(p, q))
        shears.append(mask)

assert rank(rows) == 36
assert rank(shears) == 24
assert all((x & y).bit_count() % 2 == 0 for x in rows for y in shears)
```

The two terms per shear are the pairings contributed by adding one \(W\)-direction to a selector basis vector, with the other argument a bivector in \(U_6\). The shear preserves zero mixed block since \(T\) pairs trivially with \(W\).

The resulting orthogonal direct sum for the whole pencil is \(P_k=U_6\oplus W\), \(Z_k=T\oplus k h_0\). Identify \(P_k\) with \(\bigwedge^2(W\oplus k e)\) by sending \(h\in W\) to \(h\wedge e\). Its forms are the top volume applied to \(a\wedge u\wedge u'\), with \(a=v+\tau e\) and \(\tau\) the scalar of the \(U_6\)-volume block. The parameter \((v,\tau)\) is onto: \(v\) is onto and the original \(Q\) has \(v=0,\tau\ne0\). Every nonzero \(a\) in dimension five gives polar rank six since the radical is \(a\wedge k^5\) and the quotient is the nondegenerate wedge pairing of bivectors on a four-dimensional complement. On \(Z_k\) the cross covectors \(w\) are onto, and the original \(Q\), with \(w=0\), has a nonzero \(T\)-block. Hence this restriction is full.

#### Descent to the binary field

The summand \(Z_k\) is exactly the set of vectors \(x\) for which the linear evaluation map \(B\mapsto B(x,-)\) has rank at most two. On \(Z_k\), evaluation lands among the covectors on that three-space vanishing at \(x\). If the \(P_k\)-component \(u\) is nonzero, projection of the evaluation map to \(P_k^*\) has rank at least three: the map \(a\mapsto a\wedge u\) has kernel dimension at most two. Indeed, \(a\wedge u=0\) for \(a\ne0\) implies \(u=a\wedge b\) by decomposing relative to \(k a\). For nonzero decomposable \(u\) this kernel is its two-dimensional support, and for nondecomposable \(u\) the kernel is zero. This proves the intrinsic characterization of \(Z_k\).

The other summand is its common orthogonal under all forms, since the full alternating space on \(Z_k\) has zero common radical. Both intrinsic summands are fixed by Frobenius. Their reduced row-echelon matrices are therefore binary, giving \(P,Z\) over \(\mathbb F_2\). Restriction and scalar extension commute, and polar rank is preserved by scalar extension. This gives the asserted rank and dimension over the binary field. Finally, a Boolean quadratic on a binary direct sum whose polar mixed block is zero has no mixed monomials in corresponding coordinates. This proves the claimed additivity of functions on \(P,Z\).

#### A binary wedge identification

The wedge coordinates on \(P\) can also be chosen over \(\mathbb F_2\). Let \(W_5\) be the five-dimensional restriction of the binary pencil to \(P\), and write \(B_a\) for its member with parameter \(a\in W_5\). Impose on an unknown linear map \(L\colon\bigwedge^2W_5\to P\) the polynomial identities
\[
 B_a(L(a\wedge b),-)=B_b(L(a\wedge b),-)=0
 \qquad(a,b\in W_5).
\]
The equations in the entries of \(L\) are linear over \(\mathbb F_2\). Over the algebraic closure the standard wedge identification solves them. In those coordinates, for any independent \(a,b\), the intersection of the two polar radicals is the single line \(k(a\wedge b)\). Therefore any other solution becomes an endomorphism of \(\bigwedge^2 W_{5,k}\) preserving every decomposable line. The basis wedge lines make this map diagonal. The lines of \(e_i\wedge(e_j+e_\ell)\) identify the diagonal entries for two pairs sharing an index, and chains of such pairs identify all entries. The solution space over \(k\) is thus one-dimensional and its nonzero members are invertible. It follows that a nonzero binary solution exists and is invertible. With this binary identification the five-slot coefficient tensor is the nonzero volume form on \(W_5\): over \(k\) it is a nonzero scalar multiple of volume and all coefficients are binary.

#### Part V. The binary split case without a positive rank-two constraint

Let a quadratic image equal \(A^5\), where \(A=\{(x,y,xy):x,y\in\mathbb F_2\}\). Suppose its effective source is a binary direct sum \(P\oplus Z\) of dimensions ten and three, the combined polar pencil is zero on mixed pairs, every nonzero restriction of a member to \(P\) has rank six, and the restrictions to \(Z\) have rank at most two. Assume ordinary rank at most eight. Then there must be a positively biased compatibility equation of rank two or a nonconstant affine compatibility equation. An affine compatibility equation can be eliminated by restriction to its zero hyperplane, preserving the exact visible image and leaving effective dimension at most twelve.

**Proof.** Denote the independent compatibility space by \(C\), with \(c=\dim C\), and its feasible density by \(\delta\). Mean sign is denoted \(\beta(q)=\mathbb E(-1)^q\). The rank-six support and three-dimensional support are separated, so nonzero polar ranks are \(2,6,8\). Suppose there is no positive mean of rank two and no nonconstant affine compatibility equation (no nonzero constant equation can occur). All nonzero compatibility means are at most \(1/8\). Also the polar map on \(C\) is injective.

On 13 effective bits the exact image gives \(\delta\ge1/8\). Expanding the zero indicator gives
\[
 2^c\delta=1+\sum_{0\ne q\in C}\beta(q).
\]
Each visible fiber needs five additional quadratic conditions given by affine point indicators of its blocks. Expanding this fiber conjunction in signs gives the lower bound \(2^{13-c-5-4}\) on any nonempty fiber: every scalar sign sum is a multiple of \(2^{13-4}\). When the exponent is negative, use the lower bound one instead. Thus the visible image has size at most \(512\cdot 2^c\delta\). If \(c\le3\), this is bounded by \(512(1+7/8)=960\). Otherwise \(c\ge4\), and the summed budget of deficits from \(1/8\) is
\[
 \sum_{0\ne q\in C}(1/8-\beta(q))\le7/8 .
\]
Measure deficits in units \(1/16\). A rank-eight row costs at least one unit, a row with zero bias costs two, and each pure \(Z\)-polar nonzero row costs at least two given no positive rank-two bias.

Let \(a,b\) be the ranks of the projections of the compatibility polar space to its \(P,Z\) factors. Then \(a+b\ge c\) by injectivity and \(b\le3\). If \(a=0\), injectivity gives \(c\le3\). If \(b=0\), every \(Z\)-part is affine. If any such part is nonconstant, at least half the equations have zero bias, which costs more than 14 units. Thus the compatibility set is a Cartesian product. On it the map is a sum of independent functions. Each block draws its variation from one summand: two unequal nonzero differences would give a parallelogram in \(A\), while shared differences only give a two-point output. The \(P\)-side cannot provide four full blocks by the rank-six image theorem, and the \(Z\)-side cannot provide two full blocks on at most eight points. This rules out \(b=0\).

For \(a,b>0\), the number of rank-eight rows is
\[
 2^c-2^{c-a}-2^{c-b}+1 .
\]
When \(c\ge5\) it is at least 15. To check this, use \(a\ge c-b\), then for \(b\in\{1,2,3\}\) the lower bounds are respectively \(2^{c-1}-1,\ 3\cdot2^{c-2}-3,\ 7\cdot2^{c-3}-7\), all at least 15. We are left with \(c=4\). Here pure \(Z\)-polar rows contribute at least another \(2(2^{4-a}-1)\) deficit units. Combining both counts rules out \(a\le2\), as the smallest totals for \(a=1\) and \(a=2\) respecting \(a+b\ge4\) are 21 and 15. It also rules out \(a=3,b=3\), with a total of 15. The only remaining pairs are \((3,1),(3,2),(4,1),(4,2),(4,3)\).

For all five pairs, the additive \(Z\)-parts of the compatibility functions, modulo constants, factor through the \(Z\)-polar projection. In fact, a nonconstant affine \(Z\)-part in its kernel would make at least \(2^{3-b}\) rows of that kernel have zero bias. Those rows have zero \(Z\)-polar and are distinct from rank-eight and pure \(Z\)-polar rows. The added deficit \(2\cdot2^{3-b}\) exceeds the available budget in each pair. Therefore away from the zero polar type, each \(Z\)-polar class has a common \(Z\)-part, after putting constants into the \(P\)-parts. Each of those common forms has nonzero sign bias. Otherwise all rank-eight rows in its class would have zero bias instead of the maximum \(1/16\). The class has \(2^{4-b}\) rows, at most one of which can be pure \(Z\) (because \(a\ge3\)), and the resulting extra deficit exceeds the budget in all five pairs. Their \(Z\)-bias magnitudes are consequently exactly \(1/2\).

When \(b=3\), this is impossible already on the \(Z\)-side: inverse Fourier expansion of the syndrome count at any value gives \(1\) plus one-half the sum of seven signs, not an integer. When \(b=2\), the syndrome groups have sizes \(5,1,1,1\). Indeed their counts are \(2\) plus a signed sum of three signs. If the product of the signs is negative then one syndrome has count \(-1\); otherwise there is one count 5 and three counts 1. When \(b=1\), the groups have sizes 6 and 2.

Let \(a'\) be the dimension of the \(P\)-parts of the compatibility functions modulo constants, so \(a\le a'\le4\). If \(a'=3\), a nonzero equation has constant \(P\)-part. On \(Z\) alone its nonpositive bias permits at most four selector strings. Each such selector fixes three independent conditions on the ten \(P\)-bits. Their feasible mass, by sign expansion and maximum nonzero bias \(1/8\) on \(P\), is at most \(2^7(1+7/8)=240\). Thus at most \(4\cdot240=960\) visible labels occur.

If \(a'=4\), each \(Z\)-syndrome fixes four independent \(P\)-conditions. Write \(M_t\) for the mass of its prescribed \(P\)-fiber, so \(M_t\le2^6(1+15/8)=184\). For \(b=1\), the two prescribed \(P\) targets form an affine line, so the two fibers together are defined by three independent conditions and \(M_0+M_1\le240\). For \(b=2\), the four targets form an affine plane, so the union is defined by two independent conditions and \(\sum_t M_t\le352\). These statements follow because the \(Z\)-parts factor through their polar projection and every \(Z\)-syndrome occurs, so the prescribed target sets are translates of the dual of that projection. The sign expansion is valid for these conditions, even if a selected fiber is empty.

For the largest \(Z\)-group of size five or six, its label set has the form \(F(P_0)+G(Z_0)\). If any block takes at most two labels, its size is at most 512. Otherwise every block takes at least three values and only one of the two summands can vary in each block: unequal nonzero differences would give a parallelogram in \(A\), and coincident differences yield at most two labels. If \(Z_0\) supplies two or more varying blocks it gives at most \(|Z_0|4^3\le384\) labels. Otherwise the group gives at most \(4M_0\). For \(b=1\) the other group contributes at most \(2M_1\), so the total is bounded by \(\max(512+2\cdot184,\,2\cdot240+2\cdot184)=880\). For \(b=2\) the other three groups are singletons, giving total at most \(\max(512+352,\,352+3\cdot184)=904\). Both fall short of 1024. This exhausts the cases and proves the result.

#### Part VI. Compatibility syndromes in the separated exterior model

Let \(A=\{(x,y,xy):x,y\in\mathbb F_2\}\). Suppose a binary quadratic presentation of \(A^5\) has an effective domain \(P\oplus Z\) with \(\dim P=10,\ \dim Z=3\). All pencil forms have zero cross block between \(P\) and \(Z\), and every nonzero binary polar on \(P\) in this pencil has rank six. Suppose some compatibility equation is a positively biased rank-two quadratic supported on \(Z\). Hence at most six choices of \(z\in Z\) can be feasible. Write \(c_P\) for the dimension of the restrictions of the compatibility quadratics to \(P\), modulo constants.

**Theorem.** If \(c_P\le2\) or \(c_P\ge4\), no such presentation has ordinary rank at most eight. There is no bound on the number of independent full-domain compatibility equations.

The result covers all groupings of the occupied \(Z\)-selectors by their pure \(P\) compatibility target. It allows additional affine constraints on \(P\) or \(Z\). Assume that the full ordinary rank is at most eight. The ordinary rank on \(P\) is then at most six, since the blocks are separated and the positive rank-two equation has nonzero polar on \(Z\). We first treat \(c_P=2\).

#### Fibers of the two-dimensional compatibility space

There are no mixed quadratic terms between \(P\) and \(Z\), so each compatibility equation and each coordinate of the visible map is a sum of a function of \(p\in P\) and a function of \(z\in Z\). Write the visible map as \(F(p)+G(z)\). Let \(f_1,f_2\) represent a basis of the compatibility restrictions to \(P\) modulo constants. For every feasible selector choice \(z\), the feasible \(P\)-set is exactly one set
\[
 P_t=\{p\in P:f_1(p)=t_1,\ f_2(p)=t_2\}
\]
for \(t\in\mathbb F_2^2\). Repeated selector choices with the same target form a group. Write \(M_t=|P_t|\) and \(g_t\) for the size of an occupied group. We have \(\sum_t M_t=1024\), at most four occupied targets, and \(\sum_t g_t\le6\).

For the rank-six pencil on \(P\), a nonconstant quadratic has ambient sign mean at most \(1/8\). It has mean zero if its polar vanishes, and otherwise its mean is \(0,\pm1/8\). This follows by squaring the sign sum and averaging the inner linear characters; only translations in the polar radical remain. For any feasible locus in \(P\) given by \(c\) independent compatibility equations, an exact visible fiber for \(h\) AND blocks has size at least \(2^{10-c-h-3}\) when nonempty. Fixing each block label uses one additional quadratic point indicator, since the four points of \(A\) are affinely independent. Expanding all equations into signs and applying the same rank-six sign-sum calculation gives that divisibility, or the lower bound one when the exponent is negative. In particular under two constraints the image of four projected blocks has size at most \(M_t/2\). Also, under three independent constraints the total feasible mass is at most \(2^7(1+7/8)=240\).

#### Full blocks and transfer of indicator signs

For a fixed feasible selector \(z\) of target \(t\), call a block full if all four labels occur as \(p\) ranges through \(P_t\). In a full block let \(f_y^z\) be the quadratic obtained by composing its visible triple with the affine indicator \(d_y\) of \(y\in A\). Let \(C_t\) denote the two-space spanned by \(f_1+t_1,f_2+t_2\). For every \(q\in C_t\), the quadratic \(f_y^z+q\) is nonconstant on \(P_t\) and therefore has ambient mean sign at most \(1/8\). In the indicator expansion for \(P_t\), each of the four conditional means \(\mathbb E_{P_t}(-1)^{f_y^z}\) is at most \(1/(8\delta_t)\) with \(\delta_t=M_t/1024\). Their average is \(1/2\), since exactly one \(f_y^z\) equals one at every feasible point. Consequently a full block requires \(M_t\le256\).

There are two implications of this bound.

**A target with mass above 256.** If an occupied target has \(M_t>256\), in each of its blocks there is a missing label \(y\) at any fixed selector in that group. The corresponding function \(f_y^z\) vanishes on \(P_t\). It lies in \(C_t\), since otherwise adding it would give three independent constraints with the same feasible mass \(M_t>240\), contrary to the rank-six bound. On any other fixed selector \(z'\), the corresponding \(f_y^{z'}\) differs from \(f_y^z\) by a constant: \(d_y\) is affine and the shift \(G(z')-G(z)\) is constant in \(p\). It follows that this indicator is constant on every target fiber \(P_{t'}\). A block with a constant label indicator has range of size at most three. Since the argument picked a missing indicator in each block, no block is full at any occupied selector.

**A target with mass exactly 256.** Suppose there is another occupied target and a full block on a target of mass 256. The average conditional mean \(1/2\) saturates the bound \(1/(8\delta_t)=1/2\), so all four means attain that bound. For each label \(y\), equality in the indicator expansion forces
\[
 \mathbb E_{p\in P}(-1)^{f_y^z(p)+q(p)}=1/8\qquad(q\in C_t).
\]
For any different target \(t'\), the indicator expansion of its fiber inserts the nontrivial coefficient character on \(C_t\) determined by \(t'-t\). Its signed sum of these four equal numbers is zero. Thus \(f_y^z\) has conditional sign mean zero on \(P_{t'}\) for every \(y\). Replacing \(z\) by an occupied selector \(z'\) in that target changes each \(f_y^z\) only by a constant, preserving zero sign mean. All four label indicators would now have frequency \(1/2\) on \(P_{t'}\), contradicting that their frequencies sum to one. A target of mass 256 therefore has no full block when more than one target is occupied.

#### Counting groups

If an occupied target has mass above 256, every single selector has image at most 243, by the first implication. For a group of size \(g\), if some visible block has constant base range and nonconstant shifts within the group, project away this block. Its removed label is fixed per selector and the remaining four blocks have at most \(3^4=81\) labels each selector, giving cap \(81g\). Otherwise any block with varying shifts uses the same edge across the group. Indeed its base range has two distinct points, so a nonzero shift difference requires a two-point base edge and exchanges those labels. If at least one block varies, the whole group thus lies in a product with that two-point edge and at most three labels in each other block, giving cap 162. If no shifts vary, the cap is 243. In either case the group gives at most \(81\max(g,3)\) labels. Since there are at most four groups and \(\sum g\le6\), one has \(\sum\max(g,3)\le12\): if a group has size at least four, at most two other groups are present and their total charge is at most six; otherwise each charge is three. Thus the image is at most 972, a contradiction.

Suppose next that all occupied masses are at most 256 and there is more than one occupied target. On a singleton group, mass below 256 implies mass at most 224, since the two-constraint sign expansion makes \(M_t\) a multiple of 32. At mass 256 no block is full by the second implication, so a singleton group has at most 243 labels in either case. A group of size \(g\ge2\) with coincident shifts contributes at most \(M_t\le256\). If a varying shift occurs in a constant-base block, projecting it away gives at most \(gM_t/2\le128g\) labels by the four-block fiber bound. In the remaining case the varying shifts only toggle fixed edges. If they vary in at least two blocks, the group is in a product with two edges, giving at most \(2^2 4^3=256\le128g\) labels. If they vary in exactly one block, the other blocks have identical shifts across the group. Their projected image has at most \(M_t/2\) labels and multiplying by the two-point edge gives at most \(M_t\le128g\).

If at most three targets are occupied, the sum of the singleton and larger-group bounds is strictly below 1024. When at least one larger group occurs there are at most two singleton groups, so the sum is at most \(128\cdot6+2(243-128)=998\). When all groups are singletons their bound is at most \(3\cdot243\). If all four targets are occupied, their masses sum to 1024 and are all at most 256, hence each is 256. Every block at every selector then lacks a full range, and the same \(81\sum\max(g,3)\le972\) bound applies.

Finally, with just one occupied target, the feasible set is a Cartesian product \(P_t\times G_Z\) for some set of at most six selectors \(G_Z\). A block whose output covers \(A\) must take its variation from only one summand in \(F(p)+G(z)\): if both vary, either distinct nonzero differences put a parallelogram in \(A\), or all differences coincide and the range has at most two points. Exact surjectivity would then require the independent product of the selector-supplied blocks to occur already among at most six selector values, so at most one block can be supplied by the selector. At least four independent AND blocks would be supplied by the rank-six \(P\)-map. Its image has at most \(15\cdot2^4=240<256\) labels on those four blocks by the rank-six bound, a contradiction. This finishes the theorem.

#### Other dimensions of the effective \(P\)-conditions

The one-target Cartesian argument applies to every \(c_P\), so assume at least two targets are occupied. For \(c_P\le1\) this forces \(c_P=1\) and both targets occupied. Since their masses sum to 1024, one has mass at least 512. Its outputs have no full block by the conditional sign argument. Each missing indicator is in the one-dimensional compatibility space on that fiber, since two constraints of rank at most six would bound the mass by \(2^8(1+3/8)=352\). Thus the same propagation of constant indicators shows that no block is full at any occupied selector. The group bound \(81\max(g,3)\) applies as before, and at most two groups with combined multiplicity at most six contribute at most \(81(5+3)=648\) labels.

For \(c_P\ge5\), each \(P\)-target mass is at most
\[
 2^{10-c_P}\bigl(1+(2^{c_P}-1)/8\bigr)\le 156.
\]
The feasibility sign expansion uses at most the sign mean \(1/8\) for every nonconstant scalar combination. Nonzero constants in a target constraint space would make that target empty. Hence all occupied selectors together contribute at most \(6\cdot156=936\) points.

For \(c_P=4\), each target mass is at most \(2^6(1+15/8)=184\). For any two distinct targets their union in \(P\) is defined by three independent constraints: the affine line joining the two target vectors is the common zero set of three independent affine functions of the target vector. Its mass is at most \(2^7(1+7/8)=240\). Let \(M\) be the greatest occupied mass, with multiplicity \(g\le5\) since at least one different target is occupied. If \(M\le120\), the total mass over occupied selectors is at most \(6\cdot120=720\). Otherwise all other occupied masses are at most \(240-M\), and the total is at most
\[
 gM+(6-g)(240-M).
\]
For \(g\le3\) the expression is nonincreasing in \(M\), so at most 720. For \(g=4\) or \(g=5\) it is increasing, so its maximum is 848 or 976 respectively, at \(M=184\). All these bounds exclude exact coverage. This leaves \(c_P=3\) outside the theorem's scope.

#### Part VII. Three exterior compatibility syndromes in the split dimension-thirteen case

Use the exterior pencil on a ten-dimensional space \(P=\bigwedge^2 W\) with \(\dim W=5\), as in the exterior-slice theorem. Let \(Z\) be a binary three-space. Suppose all compatibility quadratics and all visible-coordinate quadratics split additively across \(P\oplus Z\), with their \(P\)-polars in the exterior pencil. The visible map is denoted \(F(p)+G(z)\). Assume there is a positively biased rank-two compatibility quadratic that depends only on \(Z\), and the dimension of the \(P\)-parts of all compatibility functions, modulo constants, is exactly three.

**Theorem.** The feasible image contained in \(A^5\) under these hypotheses cannot be the whole of \(A^5\).

The positive rank-two equation confines \(z\) to six possible strings. At each admissible \(z\) the conditions on \(P\) fix one prescribed syndrome \(t\) of three independent scalar quadratics modulo constants. Discard any \(z\)'s which are inconsistent because of the pure \(Z\)-constraints. Group the rest by their \(P\)-syndrome. If \(P_t\) is its \(P\)-fiber and \(Z_t\) its group of selectors, feasibility on this group is the Cartesian product \(P_t\times Z_t\). Put \(M_t=|P_t|\), \(g_t=|Z_t|\), so \(\sum_tg_t\le6\). Only nonempty groups with nonempty \(P_t\) contribute.

Each mass \(M_t\) is a multiple of \(16\) and at most \(240\). In fact, the Fourier coefficients of the three syndrome functions, in normalized units, are \(1\) at zero and \(\epsilon_q/8\) otherwise, where \(\epsilon_q\in\{-1,0,1\}\). A nonconstant affine lift has zero bias, and any polar other than zero has rank six. Hence
\[
 M_t=128+16\sum_{q\ne0}\epsilon_q(-1)^{q\cdot t}.
\]
Two distinct syndromes together lie on an affine line of the syndrome space, so their two masses sum to at most \(352\). This follows by summing the expansion over the line, which retains three nonzero terms and gives \(256+32\sum \epsilon_q(-1)^{q\cdot t}\le352\). Three distinct syndromes have total mass at most \(528\). Their differences span a plane. Exactly one nonzero character in the sum has absolute coefficient \(3\), and the other six have absolute coefficient \(1\). In particular if at least two of the \(\epsilon_q\) are zero, the sum of any three masses is at most \(384+16(3+4)=496\).

A visible projection of a single \(P_t\) to \(h\) of the AND blocks has at most \(2^{h-4}M_t\) labels. Indeed the \(P\)-pencil has rank at most six. A fiber needs three compatibility equations and one pulled-back affine point-indicator equality per specified block, giving fiber size at least \(2^{10-3-h-3}=2^{4-h}\) by the sign expansion. This also supplies the inequality when the lower bound is below one. When \(h=5\) we can instead use the point count \(M_t\).

If \(G\) varies in a visible block on a selector group, but that block has at least three visible values in the group image, then \(F\) is constant on that block throughout \(P_t\). To prove this, the range in that block is a sum of independent sets of binary vectors inside \(A\); two unequal nonzero difference vectors in its two summands yield a four-point affine plane, impossible in \(A\). If all nonzero differences of both summands coincide, the range has size at most two. We will also use that \(g\) fixed \(Z\)-strings with no variation on a block have just a common constant shift there. Dropping the blocks where \(G\) varies allows us to apply the preceding \(P_t\) image bounds by fixing each \(Z\)-string individually.

#### Groups of size at most two

If all \(g_t\le2\), their total contribution is at most twice the sum of the three largest \(P\)-masses. If at least two signs \(\epsilon_q\) are zero this is at most \(992\). The other two sign cases satisfy this bound as well.

If no sign is zero, the polar image has dimension three, and every affine offset of a lift annihilates its polar radical. The common translation by a bivector from the exterior-slice proof removes the offsets, leaving the constants of the lifts linear in the polar parameter. The seven signs are therefore a character on their parameter space. The masses are \(240\) at one syndrome and \(112\) at the other seven, giving the bound \(928\).

If exactly one sign is zero, the polar map cannot be injective. Its radical-invariance status \(\lambda(q)(v(q)\wedge w)=0\) is quadratic in the three coefficients \(q\) for each \(w\). It holds on at least seven of eight choices and hence everywhere, because a single-point support requires degree three. Under injectivity this would give no zero sign. Thus there is one nonzero affine kernel row and the polar image has dimension two. Translate as in the exterior-slice theorem to remove the linear offsets of its section. The affine kernel row is supported on \(\bigwedge^2(W/E)\), where \(E\) is the polar image, and its linear part has a decomposable representative under every nonzero \(B_v\) with \(v\in E\). Consequently its addition changes the bias signs exactly by its own constant, while the signs on the section are another character. The six nonzero signs are therefore a character on their support. Changing the distinguished syndrome removes this character. The masses, by the displayed formula with six positive signs and one zero, are \(224\) at one syndrome, \(128\) at four, and \(96\) at three. Twice the sum of its three largest masses is \(960\).

#### A group of size at least four

If there is just one occupied group the whole feasible set is Cartesian. To supply the full product, each block must come entirely from one factor. The \(Z\)-factor on at most six inputs supplies at most one full block and the \(P\)-factor of rank six cannot supply four. This uses the four-gate rank lower bound, or its rank-six image cap.

If the largest group has size \(g=4\) or \(5\), first suppose its image has at most \(512\) points. At most two \(Z\)-strings lie outside, each contributing at most \(240\) labels. The total is at most \(992\). Otherwise every block of the big group has at least three values and hence is supplied by one factor. There must be exactly one \(Z\)-varying block \(i\): none would give at most \(240\) labels, and two or more would give at most \(6\cdot4^3=384\) by counting \(Z\)-values and the remaining \(P\)-blocks. The big group has at most \(4M_0\) labels, where \(M_0\) is its \(P\)-mass.

On the other four blocks the big group's \(P\)-map cannot attain all \(256\) labels by the rank-six bound. Fix a missing four-block tuple. Every label in block \(i\) over that tuple must come from the outside \(Z\)-strings. If there are two such strings, their within-string differences in the visible \(i\)-block span dimension at least two. If one supplies three or more labels this follows from affine independence. Otherwise both must supply disjoint two-element edges of \(A\), and their differences are distinct. If there is just one outside string, it supplies all four labels and their differences span dimension three.

Each affine function of the visible \(i\)-block gives a quadratic in \(P\) constant on the big group's \(P\)-fiber, since that block is \(Z\)-only there. The varying directions just found at the outside strings ensure that at least two such functions, modulo constants and the original three constraints, are independent. Otherwise the dimension of differences on any fixed \(P\)-syndrome, and of all their spans, is at most one. With one outside string the same argument gives three independent functions. Thus the big fiber's mass is at most \(2^{10-5}(1+31/8)=156\) with two outside strings, or \(2^{10-6}(1+63/8)=142\) with one.

When there are two outside strings at one syndrome, their total contributes at most twice the remaining mass. The two distinct masses sum to at most \(352\), giving at most \(4M_0+2(352-M_0)\le1016\). If the two outside strings come from distinct syndromes, their masses together are at most \(352\), giving at most \(4\cdot156+352=976\). With just one outside string the bound is \(4\cdot142+240=808\). This excludes every group of size at least four.

#### A largest group of size three

With two groups of size three, if one is constant in \(G\) then the two contribute at most \(3M_0+M_1\le832\), using the pair bound and \(M_0\le240\). If both groups have \(G\)-variation, each has some block with at most three marginal labels. Indeed if both factors vary in such a block the marginal has size at most two, and otherwise the \(Z\)-summand supplies at most its three values. If these two restricted blocks differ, choose a tuple outside the restrictions of both. If they agree, covering all \(A^5\) entails an exclusive value of that block in one of the groups, because both marginal sets are proper. Holding this exclusive value fixed, that group must supply the full product on the other four blocks. Any \(Z\)-variation in them would give a proper marginal, so the entire four-product must come from \(P\), which is impossible at rank six.

All other patterns with a group of size three are dominated by group counts \((3,2,1)\) or \((3,1,1,1)\). Their outside mass bounds are \(592\) or \(528\), respectively, counting fixed \(Z\)-strings individually. For the first this uses \(2M_1+M_2\le352+240\), and for the second the three-target bound. If the largest group is constant in \(G\), its cap is \(240\). If \(G\) varies in at least two blocks, there are three possibilities. With at least two \(Z\)-only blocks, dropping two of them gives at most \(M_0/2\) labels per fixed \(Z\)-string and hence at most \(360\) for the group. With no \(Z\)-only blocks, two of the mixed blocks have marginal size at most two, giving \(2^2\cdot4^3=256\) labels. With exactly one \(Z\)-only varying block and at least one mixed block, their marginal sizes are at most three and two, giving \(3\cdot2\cdot4^3=384\) labels. All of these, and the constant case, fall short of \(1024\) after adding the outside bounds.

Suppose \(G\) varies in exactly one block \(i\). If its marginal has at most two values the group contributes at most \(2M_0\). For the pattern \((3,2,1)\) the total then satisfies \(2M_0+2M_1+M_2\le944\) by the pair bound for \(M_0,M_1\). For \((3,1,1,1)\) it is at most \(480+528=1008\). The only other possibility is that this block is \(Z\)-only with three values in the group. A missing four-block tuple of the \(P\)-map leaves all four \(i\) labels to be supplied by at most three outside \(Z\)-strings. Thus at least one outside \(P\)-fiber has a nonzero visible difference in block \(i\). Some scalar coordinate function of \(F_i\) is independent of the three \(P\)-constraints modulo constants, and is constant on the big group's fiber. This adds a fourth independent constraint, giving \(M_0\le184\) and hence \(M_0\le176\) by the multiple of \(16\).

If \(M_0=176\) or \(160\), the four-constraint exterior-slice bounds give at most \(100\) or \(132\) labels on the other four blocks of the big group. The group then contributes at most \(396\) labels. This is strictly insufficient even with the larger outside bound \(592\). Otherwise \(M_0\le144\). In the \((3,1,1,1)\) pattern we get at most \(432+528=960\). In the \((3,2,1)\) pattern if \(M_0\le112\) the bound is \(336+592=928\). For \(112<M_0\le144\), use \(M_1\le352-M_0\) and \(M_1+M_2\le352\). The total is then at most \(3M_0+2M_1+M_2\le704+2M_0\le992\). This excludes the final patterns and proves the theorem.

#### Part VIII. A rank-eight exclusion for the aligned contraction case

Let \(A=\{(x,y,xy):x,y\in\mathbb F_2\}\). Work over \(\mathbb F_2\) throughout. In a quadratic presentation of \(A^5\), the effective domain is the quotient by the common radical of the original equation polars. Ordinary rank is computed over the rational function field of the pencil coefficients.

**Theorem.** Suppose an effective thirteen-dimensional presentation of \(A^5\) has a positively biased rank-two compatibility quadratic \(q\), and let \(H\) be its polar radical. If \(H\) has ordinary restricted rank six and the restricted pencil is the ten-dimensional contraction model after quotienting by its one-dimensional common radical, the ordinary rank of the presentation is at least ten. There is no restriction on the number of other compatibility equations. The common radical of the restricted pencil may contribute to the projected labels.

The contraction hypothesis says that \(H=V\oplus J_0\oplus K\), where \(\dim V=4,\ J_0=\bigwedge^2 V^*\), and \(K\) is the one-dimensional radical of the restricted pencil. The forms vanish on \(J_0\times J_0\) and their cross maps \(J_0\to V^*\) are contractions by vectors \(v\in V\), with the pencil parameter map onto \(V\).

#### Aligning the two eliminated selector directions

In the effective domain the visible map is quadratic. In the original domain write the equations relative to a complement of the common radical as \(f(x)+Lh=0\) with \(L\) linear. The visible image of \(\ker L\) stabilizes \(A^5\) under translation, hence vanishes, since a nonzero difference between two points of \(A\) specifies one unordered pair. A linear right inverse on \(\operatorname{im}L\) gives the visible map on the effective complement. The remaining compatibility equations and visible coordinate polars belong to the effective pencil.

The positively biased \(q\) is a product of two affine bits \(a,b\), by the sign sum formula on its polar quotient. The zero set permits \((a,b)=00,01,10\). We call the two chosen complementary directions to \(H\) the \(a,b\) directions. Suppose the full ordinary rank is at most eight. A binary hyperplane of restricted rank at most six is impossible: each of its two cosets has image at most \(15\cdot2^5\) by the rank-six image bound, so the union would have at most 960 labels.

Let \(B\) be a generic pencil element and let \(D\) be the radical of \(B|_H\) over the parameter field. Eliminating a nonsingular rank-six block on \(H\) leaves rank at most two on \(D\) and the two selector directions. Its \(D,D\) block vanishes. The two selector cross rows on \(D\) are therefore proportional, since two independent cross rows into a zero diagonal block would give a nonzero alternating minor of order four. For a fixed generator \(k\) of \(K\), let \(l_a,l_b\) be the selector cross values on \(k\). These are linearly independent binary linear forms in the original pencil parameters. If both vanish then \(k\) belongs to the common radical of the full effective pencil. If precisely a nonzero binary combination vanishes, that selector direction has zero cross row on all of \(D\) by proportionality and the nonzero cross on \(k\) of the other row. Adding that binary direction to \(H\) gives the forbidden hyperplane of rank at most six.

Let \(g_a,g_b\in\bigwedge^2 V\) denote the cross rows of the full generic \(B\) from these selectors to \(J_0\); their coordinates are linear in the parameters. The subspace of \(J_0\) consisting of forms annihilating the generic \(v\) belongs to \(D\), and its annihilator in \(J_0^*\) is \(v\wedge V\). Proportionality of the residual cross rows on \(D\) gives
\[
 v\wedge(l_b g_a+l_a g_b)=0 .
\]
Reduce this equation in the polynomial ring modulo \(l_a\). Since \(l_b\) is nonzero in the quotient, we obtain \(v\wedge g_a=0\) there. The image of the linear parameter map \(v\) on \(l_a=0\) has dimension at least three. For any linear map \(g\) to \(\bigwedge^2 V\) with \(v\wedge g=0\) and with \(v\)-image of dimension at least three, one has \(g=v\wedge w\) for some fixed \(w\in V\). Indeed, when \(v\ne0\), the kernel of wedging by \(v\) on \(\bigwedge^2 V\) is \(v\wedge V\), by a basis containing \(v\). Translating a parameter by a vector in \(\ker v\) places its \(g\)-value in every \(v\wedge V\), whose intersection across three independent \(v\)'s is zero. Thus \(g\) factors through the image of \(v\). On basis elements \(v_i\) write \(g(v_i)=v_i\wedge w_i\). The identity for \(v_i+v_j\) gives \(w_i+w_j\in\langle v_i,v_j\rangle\). Extending the basis to \(V\), the coefficients of the \(w_i\) in each coordinate position agree across the indices other than that position. These coefficients define a single vector \(w\).

It follows that \(g_a=v\wedge w_a+l_a c_a\) with constant \(w_a,c_a\), and the same reasoning applies to \(b\). Substitution gives \(v\wedge(c_a+c_b)=0\) on all parameters, since \(l_al_b\) is a nonzero polynomial. Surjectivity of \(v\) gives \(c_a=c_b=c\). Replace the complement \(J_0\) of \(K\) by the graph \(h\mapsto h+c(h)k\), and replace the chosen selector directions by their translates by \(w_a,w_b\) in \(V\). In these coordinates the cross blocks from both selectors to \(J_0\) vanish. The \(J_0\)-cross with \(V\) is unchanged, and the \(J_0\)-cross with \(K\) remains zero.

#### Saturated image at each of sixteen selectors

Fix a selector \(p\in V\). There are at most six affine cells indexed by \((a,b)\in\{00,01,10\}\) and the bit in \(K\), with domain direction \(J_0\). Every scalar derivative on \(J_0\) in these cells depends only on \(p\), because both selector cross blocks and the \(K\)-cross just discussed vanish. Hence on each nonempty feasible cell at fixed \(p\), the feasible direction in \(J_0\) is the same compatibility derivative kernel. Its visible image direction, denoted \(E_p\), is also the same. An active visible block, meaning one with nonzero projection of \(E_p\), uses the same two-point edge of \(A\) across cells at this \(p\). The difference of its two labels specifies that edge uniquely. If \(k_p\) blocks are active, the number of labels at \(p\) is at most
\[
 2^{k_p}\min(6,4^{5-k_p})\le64.
\]
The cases \(k_p=0,1,2,3,4,5\) give caps \(6,12,24,48,64,32\), respectively. Exact coverage of \(4^5=1024\) labels forces equality at all sixteen values of \(p\), with \(k_p=4\). In particular every \(p\) is inhabited. The unique inactive block must take all four labels at that selector, and each label in it must contribute all sixteen combinations in the other four blocks. If \(\dim E_p\le3\), any one cell gives at most eight such combinations and has one fixed label in the inactive block. The required coverage would need at least eight cells, but only six are available. Thus \(\dim E_p=4\).

Let \(\mathcal D\) be the binary space of compatibility derivative functions on \(J_0\). They have form \(p\mapsto\lambda+p\wedge v\in J_0^*=\bigwedge^2 V\). The evaluation rank at \(p\) is at most two, since its kernel in the six-dimensional \(J_0\) has visible image dimension four. A nonzero such derivative function has at most two zeros: if its \(v\) is nonzero, wedging with \(v\) has kernel \(\langle v\rangle\), and otherwise the function is a nonzero constant. For \(d=\dim\mathcal D\ge3\), counting zero incidences over \(p\) and all nonzero functions gives
\[
 16(2^{d-2}-1)\le2(2^d-1),
\]
which is impossible for \(d\ge3\). Hence \(d\le2\).

#### Pointwise collinearity of derivative functions

Write \(\mathcal F\) for the ten-dimensional space of all derivative functions \(p\mapsto\lambda+p\wedge v\). For a subspace \(\mathcal D\) of dimension two, evaluate function classes in \(\mathcal F/\mathcal D\) at a selector \(p\) modulo \(\mathcal D(p)\). Call an unordered pair of distinct nonzero classes pointwise dependent if their evaluations are linearly dependent at every selector.

**Finite lemma.** For any \(\mathcal D\) of dimension two, at each selector the nonzero evaluations of all classes belonging to any pointwise dependent pair span a space of dimension at most one. If the parameter \(v\) is nonzero for some element of \(\mathcal D\), there are no pointwise dependent pairs.

Here is a complete finite checker. It normalizes the cross-parameter rank \(e\) of \(\mathcal D\) to \(0,1,2\). For rank zero a basis consists of the smallest two integers spanning its constant two-space. For rank one a basis consists of a nonzero offset \(\mu\) and a row with cross parameter the first coordinate vector. Its offset can be taken to be the smallest representative modulo \(\mu\). For rank two take cross parameters the first two coordinate vectors and let their offsets range over all possibilities. These choices cover every \(\mathcal D\) up to an invertible linear change of the selector coordinates and corresponding change on its exterior square. At each \(p\), the checker chooses the least integer representative of a coset modulo \(\mathcal D(p)\). A family of such representatives spanning a line spans at most a line in the quotient. The pointwise dependent pairs in the three cases number \(315,0,0\), and the maximum representative-span dimensions are \(1,0,0\).

```python
from itertools import combinations
positions = list(combinations(range(4), 2))

def wedge(v, p):
    value = 0
    for k, (i, j) in enumerate(positions):
        a, b = (v >> i) & 1, (v >> j) & 1
        x, y = (p >> i) & 1, (p >> j) & 1
        value |= ((a & y) ^ (b & x)) << k
    return value

values = [[(f & 63) ^ wedge(f >> 6, p) for p in range(16)]
          for f in range(1024)]
cases = [
    ((a, b) for a in range(1, 64) for b in range(a + 1, 64)
     if b < (a ^ b)),
    ((a, b | 64) for a in range(1, 64) for b in range(64)
     if b < (a ^ b)),
    ((a | 64, b | 128) for a in range(64) for b in range(64)),
]
for e, spaces in enumerate(cases):
    total_spaces = total_pairs = 0
    for a, b in spaces:
        total_spaces += 1
        reps = [f for f in range(1, 1024)
                if f < min(f ^ a, f ^ b, f ^ a ^ b)]
        assert len(reps) == 255
        evals = []
        for p in range(16):
            x, y = values[a][p], values[b][p]
            evals.append([
                min(z, z ^ x, z ^ y, z ^ x ^ y)
                for z in (values[f][p] for f in reps)
            ])
        masks = [[0] * 64 for _ in range(16)]
        for p in range(16):
            for i, x in enumerate(evals[p]):
                masks[p][x] |= 1 << i
        nonzero_dir = [set() for _ in range(16)]
        full = (1 << 255) - 1
        for i in range(255):
            valid = full ^ ((1 << (i + 1)) - 1)
            for p in range(16):
                x = evals[p][i]
                if x:
                    valid &= masks[p][0] | masks[p][x]
                if not valid:
                    break
            total_pairs += valid.bit_count()
            while valid:
                bit = valid & -valid
                j = bit.bit_length() - 1
                valid ^= bit
                for p in range(16):
                    x, y = evals[p][i], evals[p][j]
                    if x or y:
                        nonzero_dir[p].add(x or y)
        assert all(len(s) <= 1 for s in nonzero_dir)
    assert total_spaces == [651, 2016, 4096][e]
    assert total_pairs == [315, 0, 0][e]
    print(e, total_spaces, total_pairs)
```

The lemma also gives absence of independent pointwise dependent pairs if \(\dim\mathcal D<2\). Given a pair independent modulo \(\mathcal D\), extend \(\mathcal D\) to a two-space taking new parameters outside the parameter span of \(\mathcal D\) and the pair. The pair remains independent modulo the enlargement, the cross rank of the enlargement is positive, and pointwise dependence survives quotienting further. There are enough parameters: the span of the pair and a space of dimension one has parameter rank at most three, and when two new parameters are needed the initial span has rank at most two. This contradicts the finite lemma.

For each visible block, its three coordinate derivative functions modulo \(\mathcal D\) span a space of classes whose evaluation at every \(p\) has dimension at most one. If this space of classes has dimension at most one, the block uses a fixed output edge globally whenever active: its three derivatives are fixed binary multiples of a single function class. Otherwise any nonzero class from this block belongs to a pointwise dependent pair, and at each \(p\) the derivative directions of all such blocks are accounted for by the one-dimensional span in the finite lemma. In particular, if there are at least four blocks of the latter type, their combined directions on the compatibility kernel at each \(p\) have rank at most one. The remaining block adds at most one, in conflict with \(\dim E_p=4\). Thus at least two blocks have a globally fixed edge whenever active. Set both these blocks to labels outside their respective fixed edges, choosing an arbitrary edge if a block is never active. At each \(p\) at most one block is inactive, so the pair of chosen labels cannot occur simultaneously. This contradicts exact coverage, and proves the theorem.

#### Part IX. Image bounds from decomposable bivectors in a rank-six exterior pencil

Let \(W\) be a binary vector space of dimension five, let \(P=\bigwedge^2 W\), and fix a nonzero volume form \(\omega\) on \(W\). The rank-six exterior pencil on \(P\) has polar forms
\[
 B_v(p,p')=\omega(v\wedge p\wedge p')\qquad (v\in W).
\]
Every nonzero member has rank six and radical \(v\wedge W\): in a basis with \(v\) first, the remaining six bivector coordinates on the four complementary directions pair in three disjoint complementary pairs. A quadratic \(\Phi\) with coordinate polars in this pencil can be written coordinatewise as a linear combination of the scalar Plücker quadratics and affine functions. Here the scalar Plücker quadratic associated with \(v\) is \(q_v(p)=\omega(v\wedge\gamma_2(p))\), where \(\gamma_2(p)\) is the bivector's divided exterior square. Its coefficients are the four-coordinate Pfaffians. In particular it vanishes on every decomposable bivector. Its bias is \(1/8\) for \(v\ne0\), since in the six complementary coordinates it is a sum of three disjoint products.

**Theorem.** Let \(S\subseteq P\) be the common zero set of a three-dimensional space of Boolean quadratic functions with polars in this exterior pencil. Let \(\Phi\) be quadratic with coordinate polars in the same pencil and \(\Phi(S)\subseteq A^m\), where \(A=\{(x,y,xy):x,y\in\mathbb F_2\}\). Then:
\[
 |S|=240\ \Longrightarrow\ |\Phi(S)|\le 2^m+84,
 \qquad
 |S|=224\ \Longrightarrow\ |\Phi(S)|\le 2^m+132 .
\]
These are local image bounds for a rank-six component. Translating the target of each visible block also preserves the statement, since output translations do not change polars.

#### Quadratic vanishing on decomposable points

Write the bivector coordinates as \(p_{ij}\). Let \(D\) be the set of decomposable bivectors, including zero. A Boolean quadratic vanishing on \(D\) is a linear combination of the five scalar Plücker quadratics. To prove this, express the polynomial in its square-free form. Testing zero and all coordinate basis bivectors makes its constant and linear coefficients vanish. The sum of two basis bivectors whose edges share an index is decomposable, so its mixed coefficient is zero. For four distinct indices the only remaining possible terms are the three disjoint matchings. The decomposable bivectors \((e_i+e_j)\wedge(e_k+e_l)\) and their permutations compare pairs of these coefficients, forcing them all equal. This is precisely a multiple of the corresponding Plücker quadratic for each four-set.

The same argument on the affine space \(p_{45}=0\) shows that a Boolean quadratic there vanishing on \(D'=D\cap\{p_{45}=0\}\) is a linear combination of the restricted Plücker quadratics. Zero, the remaining coordinate basis vectors, and sums of shared-index edges still give the first comparisons. A four-set not containing both \(4,5\) is unchanged. A four-set containing both has just two surviving matchings, compared by \((e_4+e_5)\wedge(e_i+e_j)\), which has \(p_{45}=0\). Every nonzero restricted Plücker polar has rank at least four, since a nonzero member of the original pencil has rank six and restriction to a hyperplane drops rank by at most two.

On \(D\) or \(D'\), every coordinate of \(\Phi\) agrees with an affine function on the respective ambient space. If a visible triple on one of these sets has the form \((x,y,z)\) with \(xy=z\), then the affine representatives satisfy a degree-two vanishing relation \(xy+z\) of polar rank at most two. The preceding vanishing descriptions force its polar to be zero. Thus the linear parts of \(x,y\) are dependent, and the block has at most two possible labels on the decomposable part. The image of a whole decomposable part is therefore bounded by \(2^m\).

#### Normalizing positive compatibility functions

For a binary quadratic its bias is zero or has magnitude \(2^{-r}\) where its polar rank is \(2r\). Indeed the squared sign sum, after changing to the difference of the two arguments, retains only the radical and its linear character. In particular nonzero bias forces the quadratic to have zero derivative on its polar radical.

Suppose the compatibility polar image is a subspace \(E\subseteq W\), with an \(E\)-indexed linear choice of lifts \(f_v=q_v+\lambda_v+c_v\). Here \(\lambda_v\) is linear on \(P\) and \(c_v\) is constant. If every \(f_v\) for nonzero \(v\) has positive bias, then \(\lambda_v(v\wedge w)=0\) for all \(w\in W\). These identities make \((v,w_1,w_2)\mapsto\lambda_v(w_1\wedge w_2)\) the restriction of an alternating trilinear form on \(W\). To see this, choose a basis extending one of \(E\) and prescribe the coefficients on distinct triples with an index in \(E\). Prescribing the same triple using two indices in \(E\) gives the same value, by expanding the radical condition for their sum. All coefficients for triples entirely outside \(E\) can be set arbitrarily. The pairing with \(\omega\) identifies an alternating three-form on \(W\) with a bivector \(p_0\in P\). Hence after translating \(p\) by \(p_0\) the lifts have no remaining linear part. Positive bias and \(\beta(q_v)=1/8\) then make every remaining constant zero. Translation changes output maps only by affine parts, so we may use these normalized coordinates.

#### The two high-mass cases

Expand the indicator of the three compatibility equations over their eight linear combinations. Each nonzero function has bias in \(\{-1/8,0,1/8\}\), as a nonzero constant one would make \(S\) empty. If \(|S|=240\), all seven biases must be \(1/8\). The polar image then has dimension three and the normalization puts all of \(D\) inside \(S\). The number of decomposable bivectors is
\[
 1+\frac{(2^5-1)(2^5-2)}{6}=156 ,
\]
counting each nonzero two-plane by its six ordered bases. The \(240-156=84\) other points contribute at most that many additional labels, giving the first bound.

If \(|S|=224\), six biases are \(1/8\) and one is zero. The polar map cannot be injective. Otherwise the condition \(\lambda_v(v\wedge w)=0\), for each fixed \(w\), is a Boolean polynomial of degree at most two in three parameters, and holds on at least seven of the eight inputs, counting zero. A nonzero such polynomial cannot be supported at a single input, since a point indicator has degree three. Thus the condition would hold on all inputs. Every nonzero polar has rank six, so the seventh quadratic would also have nonzero bias, a contradiction.

The polar image now has dimension two and there is a single nonzero affine compatibility function \(f_0=\lambda_0+c_0\). The two lifts of each nonzero \(v\) are positive, so their difference \(f_0\) has zero derivative on \(v\wedge W\), for all \(v\in E\). Thus \(\lambda_0\) descends to the second exterior power of the three-dimensional quotient \(W/E\). It is nonzero, and in a binary basis \(e_1,e_2\) of \(E\) extended by \(e_3,e_4,e_5\), we may arrange that it is the coordinate \(p_{45}\): a nonzero alternating form on a three-space has rank two and a basis with just one paired coordinate. Choose a linear splitting of the lifts indexed by \(E\). Its nonzero members have positive bias. Normalize these lifts by a translation as above. For any nonzero \(v\in E\), choose a companion \(v'\in E\) with \(v,v'\) independent. The polar pairing of \(q_v\) with the decomposable vector \(v'\wedge e_3\) is precisely \(\lambda_0\). Translating \(q_v\) by this decomposable vector adds \(\lambda_0\) with zero constant, so \(q_v+\lambda_0\) has positive bias. Since \(q_v+f_0\) also has positive bias, the remaining constant in \(f_0\) is zero.

Consequently \(S\) contains all \(D'\). There are \(64\) decomposable bivectors with \(p_{45}=1\), each uniquely written as \((e_4+u)\wedge(e_5+v)\) with \(u,v\in\langle e_1,e_2,e_3\rangle\): the two-plane projects isomorphically to \(\langle e_4,e_5\rangle\). Hence \(D'\) has \(156-64=92\) points, and at most \(224-92=132\) feasible points lie outside it. The decomposable part contributes at most \(2^m\) labels, proving the second bound.

#### Four constraints of mass 176 or 160

For a four-dimensional compatibility space, suppose the feasible set has size \(176\) or \(160\). The same arguments give
\[
 |S|=176\ \Longrightarrow\ |\Phi(S)|\le 2^m+84,
 \qquad
 |S|=160\ \Longrightarrow\ |\Phi(S)|\le 2^m+116 .
\]
Here is the normalization and the decomposable calculation for these two cases.

Every nonzero compatibility bias is in \(\{-1/8,0,1/8\}\). The character expansion expresses the two masses as \(64+8\sum_{q\ne0}\epsilon_q\), where \(\epsilon_q\in\{-1,0,1\}\) records each bias. The sum is \(14\) or \(12\), respectively. Thus the zero and negative bias counts are either \((1,0)\) for size \(176\), or \((3,0),(1,1)\) for size \(160\). Express each scalar compatibility quadratic, for \(q\) in its four-dimensional coefficient space, as \(q_{v(q)}+\lambda(q)+c(q)\). For each \(w\in W\) the status equation \(\lambda(q)(v(q)\wedge w)=0\) is of Boolean degree at most two in the coefficients. It holds for every nonzero-biased member and for every affine member with \(v(q)=0\). Thus it has at most three exceptions, and hence has none. Indeed a nonzero Boolean polynomial of degree at most two on four bits has at least four nonzero evaluations. One proof splits on a variable and uses the induction bound on its nonzero derivative of degree at most one, or uses the two identical sections when the variable is absent. It follows that the zero-bias members are exactly the nonzero affine kernel of \(q\mapsto v(q)\).

All affine rows \(\lambda_0\) in that kernel annihilate \(E\wedge W\), where \(E\) is the polar image. Choose any linear section of \(E\) in the compatibility space. The common translation constructed above from the alternating trilinear form removes the linear terms of its lifts. Its construction uses radical invariance alone. The remaining constants on the section are a linear function of \(v\). Every nonzero affine kernel row descends to \(\bigwedge^2(W/E)\). Here \(\dim(W/E)\le3\), so every such nonzero row specifies one paired coordinate in a suitable quotient basis. For any \(v\ne0\) in \(E\), represent that row under \(B_v\) by the wedge of the two complementary basis vectors to the specified pair in \(W/\langle v\rangle\). This is decomposable and has \(q_v\)-value zero. Hence adding a kernel row to a canonical \(q_v\) preserves the sign of its bias before adding its constant. It follows that when all nonaffine biases are positive, the lifted constants and all affine kernel constants vanish in the translated coordinates.

For size \(176\) there is exactly one nonzero affine row, the image \(E\) has dimension three, and all nonaffine biases are positive. The normalized constraints include \(p_{45}=0\) in suitable coordinates on \(W/E\). All of the \(92\) decomposables on that coordinate cut are feasible. The argument for \(D'\) gives image at most \(2^m+176-92\).

For size \(160\), the case with one affine zero-bias row and one negative bias is impossible. The polar image would have dimension three. If the sole affine row had constant one after normalization, toggling it would produce one negative sign in each of seven pairs. If it had constant zero, each pair would have the same sign and a nontrivial constant character on the rank-three polar image would produce eight negative signs. Neither allows exactly one negative. Thus there are three affine zero-bias rows, spanning dimension two, and all twelve nonaffine biases are positive. Now \(E\) has dimension two and \(W/E\) has dimension three. The two independent alternating covectors on its bivectors can be put in the form of coordinates \(p_{35},p_{45}\). Indeed any two independent alternating forms on a three-space have intersecting support planes with a common line. All decomposables on the cut \(p_{35}=p_{45}=0\) are then feasible.

There are \(60\) such decomposables. Besides zero, the supporting plane can project to the complement of \(E\) with dimension zero, one, or two. Projection dimension zero gives the unique plane \(E\). For dimension one there are seven image lines, three kernel lines in \(E\), and two possible lifts for each choice, giving \(42\) planes. For dimension two the only allowed image plane is \(\langle e_3,e_4\rangle\). The \(16\) graphs of maps to \(E\) give all lifts. Exactly these \(16\) points have \(p_{34}=1\).

On the cut \(p_{35}=p_{45}=0\), the degree-two vanishing ideal of these decomposables is again spanned by the restricted Plücker quadratics. As before the constant, linear and shared-index coefficients vanish. Within each four-set any two surviving disjoint matchings can be compared by the decomposable sum of their four edges, which uses only those surviving edges. This leaves at most the one common coefficient on the surviving matchings of each four-set. A restricted Plücker polar can have rank at most two only if both cut covectors belong to the row space of the original \(B_v\), or if \(v=0\). To verify this, pass to the rank-six symplectic quotient. The projected cut has codimension equal to the dimension of the intersection of the cut covector span with the row space. A restriction to codimension one drops symplectic rank by at most two. Membership of both \(p_{35},p_{45}\) in the row space means that they both annihilate \(v\wedge W\), so \(v\in\langle e_1,e_2\rangle=E\). The corresponding restricted nonzero Plücker polars are polarizations of \(p_{25}p_{34}\), \(p_{15}p_{34}\), and their sum. They share the linear factor \(p_{34}\).

For each AND block, the affine witnesses \(x,y,z\) on the decomposables therefore satisfy that \(xy+z\) has polar zero or has the common factor \(p_{34}\). Restricting further to \(p_{34}=0\) makes the linear parts of \(x,y\) dependent. The \(44\) decomposables in that extra cut yield at most \(2^m\) labels, the \(16\) other decomposables at most \(16\), and the \(160-60=100\) nondecomposable points at most \(100\). This gives \(2^m+116\), as claimed.

#### Appendix. Ordinary rank eight and five independent AND gates

Put \(A=\{(x,y,xy):x,y\in\mathbb F_2\}\). An exact quadratic presentation of \(A^m\) is a Boolean quadratic solution set with linear image \(A^m\), allowing any number of auxiliary coordinates or equations. Ordinary generic rank is the rank of the alternating polar pencil over the rational function field in its coefficients.

The following bounds hold.

- With a common binary isotropic subspace of codimension at most \(m\), an exact presentation of \(A^m\) has ordinary rank \(2m\), for every \(m\). An affine-box argument also gives a quantitative image deficit below that rank.
- A quadratic image contained in \(A^m\) under a combined polar pencil of ordinary rank at most eight has at most \(45\cdot 2^m\) points. This proves ordinary rank at least ten for six or more independent AND gates.
- For five independent AND gates, ordinary rank eight is impossible at effective dimension at most eleven or at least fourteen. It is also impossible with at most two effective compatibility equations, or when a nonzero fixed binary covector lies in the generic row space. Thus a rank-eight presentation would require effective dimension twelve or thirteen and at least three compatibility equations. The classical cross-space classification gives more structure at dimension thirteen.

The effective dimension is the codimension of the equation pencil's common radical. The effective compatibility equations are the constraints remaining after eliminating the linear equation contributions from that radical.

The universal rank-six image bound already excludes ordinary rank below eight for five gates. The five-gate argument combines the dimension bound in Part II with the density and compatibility results in Part III, using the earlier four-gate rank bound reproduced in the appendix. Parts IV through VI give additional image and pivot bounds. The unrestricted five-gate case remains open.

The five-block local rank-six contraction bound is 320 labels. In particular, it rules out a five-gate rank-eight presentation at effective dimension twelve if there is a positively biased rank-two compatibility equation whose polar radical has zero common radical for the restricted pencil.

#### Part I. Exact ordinary rank from an isotropic subspace of codimension \(m\)

Let \(A=\{(x,y,xy):x,y\in\mathbb F_2\}\). A quadratic presentation of \(A^m\) consists of a Boolean quadratic system with a linear map from its solution set onto precisely \(A^m\). All vector spaces and all auxiliary dimensions are finite.

**Theorem.** If the defining polars of such a presentation have a simultaneous isotropic subspace of codimension at most \(m\), their ordinary generic rank is exactly \(2m\). The result holds for every \(m\) and does not assume a bound on the number of equations or auxiliary variables.

Write the original direction space as \(V=U\oplus J\), with \(J\) commonly isotropic and \(k=\dim U\le m\). The equations are affine on each of the \(2^k\) cosets of \(J\). The feasible part of a coset is affine or empty, so its visible image is affine or empty. An affine subset of \(A^m\) has at most \(2^m\) points. Indeed its image in each block is affine, and the four elements of \(A\) are affinely independent, so each block image has at most two elements. Surjectivity forces \(k=m\). It also forces every selector coset to be inhabited, with visible image a full Cartesian product of \(m\) two-element subsets of \(A\), and makes those images pairwise disjoint.

Fix one distinguished label \(a_i\in A\) in each block \(1\le i\le m\). For a set of \(t\) specified blocks, the number of image boxes whose edges contain all \(t\) distinguished labels is \(2^{m-t}\). To see this, count the \(4^{m-t}\) visible labels with those \(t\) coordinates specified. Each such box contains exactly \(2^{m-t}\) of them, and boxes partition the visible graph. Inclusion-exclusion shows that exactly one box omits the distinguished label in every block, because
\[
  \sum_{t=0}^m(-1)^t\binom mt\,2^{m-t}=(2-1)^m=1 .
\]

For each block choose the affine function on its three coordinates that agrees with the indicator of \(a_i\) on \(A\). Compose the sum of these functions with the original linear visible map, taking the sum in \(\mathbb F_2\), to get an affine function \(f\) on \(V\). On the feasible part of a coset \(x+J\), the derivative of \(f\) along the feasible directions is zero exactly when that box omits every distinguished label. If a box includes a distinguished label, changing that block between its two edge points and holding the other blocks fixed toggles the sum. Both points lift to the same feasible affine slice, so the derivative is nonzero. The converse is immediate when no distinguished label occurs.

Let the defining quadratics be \(q_1,\dots,q_s\). On a selector coset the feasible direction space is the common kernel of their linear derivatives on \(J\). The derivative of \(f\) annihilates that kernel exactly when it is in the span of these derivatives. On the unique selector \(x_0\) omitting all labels, choose a binary combination \(q\) of the defining equations whose derivative on \(J\) equals that of \(f\). The derivative of \(f+q\) on \(J\) is zero at \(x_0\). It cannot be zero at any other selector because then the same affine function \(f\) would be constant on another feasible slice.

The derivative of \(f+q\) at selector \(x\), as a row on \(J\), is an affine function of \(x\). Its linear part is the cross block \(x\mapsto B_q(x,\cdot)|_J\). Uniqueness of the zero forces this linear map to be injective on the \(m\)-dimensional \(U\). Because \(J\) is isotropic for \(B_q\), this cross rank \(m\) gives rank at least \(2m\) for \(B_q\): take \(m\) independent columns from the cross block and pivot on their alternating paired block with \(U\). This binary specialization lower-bounds the ordinary generic rank. Common isotropy in codimension \(m\) also bounds the generic rank above by \(2m\), by the block matrix with zero \(J\)-by-\(J\) block. Thus the rank is exactly \(2m\).

In particular, every ordinary rank-deficient presentation of \(A^m\) must have simultaneous isotropic codimension at least \(m+1\). The result gives a sufficient condition for exact ordinary rank even when the presentation has many more effective coordinates than the ordinary graph equations.

#### A consequence without an isotropic hypothesis

Every alternating pencil of ordinary generic rank \(R\) has a commonly isotropic binary subspace of codimension at most \(R\). Here is a short proof of the fact used for this consequence. Choose a nonzero binary form \(M\) in the pencil and restrict to its radical. In \(M+tB\) with independent generic \(B\), the nonsingular block of \(M\) is a principal pivot, and the first-order term of the Schur complement is \(t B\) restricted to that radical. Thus the generic rank drops by at least the rank of \(M\), which also equals the codimension lost. Repeat until the restricted pencil is zero. The total lost codimension is at most \(R\).

For \(m\ge1\), a quadratic presentation of \(A^m\) therefore has ordinary rank strictly greater than \(m\). Otherwise its isotropic codimension is at most \(m\), and the preceding theorem would give rank \(2m>m\). By evenness, the bound is \(R\ge 2\lfloor m/2\rfloor+2\).

#### A quantitative image deficit

The same argument bounds a proper quadratic image. Let \(S\) be the common zero set of binary quadratics and \(\Phi(S)\subseteq A^m\) for a quadratic map \(\Phi\), where \(m\ge1\). Suppose the combined polar pencil has a common isotropic subspace \(J\) of codimension at most \(m\), and its ordinary rank is at most \(2m-2\). Then
\[
 |\Phi(S)|\le 4^m-2^{m-1}.
\]
If there are exactly \(2^m\) selector cosets and every coset image has \(2^m\) points, the bound improves to \(4^m-2^m\).

For smaller isotropic codimension, the sum of the per-coset capacities is at most \(2^{2m-1}\). At codimension \(m\), each coset image has size a power of two or is empty, since the map and the equations are affine there. If one image has fewer than \(2^m\) points, its capacity deficit is at least \(2^{m-1}\) and the first bound follows.

Now suppose every coset image is a full edge box \(B_x\). Denote by \(B_x^\complement\) the product of the complementary pair in each block, so this notation refers to complementing each factor. Any visible tuple \(a\in A^m\) that belongs to exactly one of the boxes \(B_x^\complement\) would give exactly one feasible selector on whose image the sum of the \(m\) point indicators of \(a\) is constant. On its affine coset, choose a combination \(q\) canceling the derivative on \(J\), as in the exact argument. This time the pulled-back sum of point indicators can be quadratic, but its polar is in the combined pencil. The derivative of that sum plus \(q\) has a nontrivial kernel in its linear dependence on the selector, since the cross rank is at most \(m-1\). Thus it has a second zero selector, which contradicts uniqueness. No point is in exactly one complementary box.

For each \(a\in A^m\), let \(k'_a\) count its complementary boxes. Their total multiplicity is \(4^m\), since there are \(2^m\) boxes of size \(2^m\). The only possible multiplicities are zero or at least two, so \(\sum_a\binom{k'_a}{2}\ge 4^m/2\). Complementing two pairs in a four-point block preserves the size of their intersection. Hence complementing all factors preserves pairwise intersection sizes of boxes. If \(k_a\) counts the original boxes, then
\[
  \sum_a\binom{k_a}{2}=\sum_a\binom{k'_a}{2}\ge 4^m/2.
\]
For \(k_a>0\), \(\binom{k_a}{2}\le 2^{m-1}(k_a-1)\), since \(k_a\le 2^m\). The original total multiplicity is \(4^m\), so \(\sum_{a:k_a>0}(k_a-1)=4^m-|\Phi(S)|\). Together the inequalities give the claimed deficit of at least \(2^m\).

#### Part II. A rank-eight effective dimension reduction

**Theorem.** Suppose a binary alternating pencil of ordinary rank eight has zero common radical and its generic row space contains no nonzero fixed binary covector. Its dimension is at most fifteen. At effective dimension at least fourteen the pencil has a binary commonly isotropic subspace of codimension five. Thus, for a quadratic image equal to \(A^5\), the second range is excluded by the affine-box theorem.

Suppose the effective dimension is thirteen. Over the algebraic closure choose any rank-eight pivot \(Q\) in the extended pencil, and form the cross pencil out of its radical. The rank-three cross case is excluded for an \(A^5\) image. In the rank-four cross case, the rank-drop hyperplane in the pivot radical has either a primitive transpose-alternating cross pencil, which is again excluded for an \(A^5\) image, or an alternating-kind cross pencil onto a symplectic six-dimensional space.

##### Setting up the cross pencil

Pass to an algebraic closure \(k\) of \(\mathbb F_2\). There is a rank-eight specialization \(Q\) because a nonzero generic principal minor remains a nonzero polynomial over the infinite field \(k\). Write the extended direction space as \(U\oplus H\), where \(H=\operatorname{rad}Q\) and \(\dim U=8\). For an independent generic pencil element \(B\), pivot on the nonsingular \(U\)-block of \(Q+tB\). The Schur complement vanishes since the ordinary rank is eight. Its coefficients of \(t\) and \(t^2\) give
\[
 B|_{H\times H}=0,\qquad X^{\mathsf T}Q_U^{-1}X=0,
\]
where \(X:H\to U^*\) is the cross block of \(B\). Thus \(H\) is commonly isotropic and the generic image of \(X\) is isotropic for the symplectic form \(Q_U^{-1}\) on \(U^*\). In particular \(\operatorname{rank}X\le4\).

The cross space has zero common kernel: a vector in its common kernel already pairs to zero with \(H\) and hence is in the common radical of the full pencil. Its generic image cannot contain a nonzero fixed vector over \(k\). Such a vector, extended as zero on \(H\), would belong to the generic row space of the full pencil, since it is in the span of the rows obtained by pairing with \(H\). Appending a fixed row to the generic full matrix, the vanishing of every nine-row minor is a system of homogeneous linear equations on the fixed row after comparing parameter coefficients. Those linear equations are defined over \(\mathbb F_2\). A nonzero solution over \(k\) would therefore give a nonzero binary covector in the generic row space, contrary to the hypothesis.

Use the following consequences of primitive matrix-space classification over \(k\). A rectangular space is reduced if it has zero common kernel and full collective image in its target. It is primitive if, in addition, neither restricting to a fixed domain hyperplane nor quotienting the target by a fixed line can lower its ordinary rank. Over an infinite field ordinary rank is the upper rank used in those classifications. Reduced primitive rank two is the alternating three-by-three space. Reduced primitive rank three is of alternating kind or its transpose, with four-dimensional source in the alternating-kind orientation and target of dimension between four and six. In the alternating-kind orientation the maps have form \(h\mapsto\phi(v\wedge h)\), where \(v\) ranges over the source and \(\phi\) is onto the reduced target. A reduced primitive rank-four space with target dimension greater than six is of alternating kind, with source dimension five. [De Séguins Pazzis, Theorems 5.5 and 5.8 and Corollary 5.14](https://arxiv.org/abs/1306.5722)

For any cross space with these properties of zero common kernel and no fixed vector in the generic image, rank at most one gives domain dimension at most one. In fact, a rank-one matrix space either has a fixed image line or all matrices share one row line: two independent image lines force the same row line by taking sums. Rank two gives domain dimension at most three. If a hyperplane drops rank, the restriction to it still has zero common kernel and no fixed generic image, so its dimension is at most one. Otherwise reduce the target to the collective image. A quotient by a fixed line cannot drop rank because this would place that line in the generic image. The reduced space is therefore primitive and has domain dimension three. Rank three similarly gives domain dimension at most six: a hyperplane drop gives dimension at most four, and the reduced primitive rank-three classification covers the other case.

If the cross rank is four, its generic image is Lagrangian. Any proper fixed collective image \(E\subset U^*\) would then yield a fixed nonzero vector in every generic cross image, since \(E^\perp\subseteq(\operatorname{im}X)^\perp=\operatorname{im}X\). Thus the target \(U^*\) is already reduced. In the primitive case, the rank-four result makes the space of alternating kind with source \(H\) of dimension five. Pull \(Q_U^{-1}\) back by \(\phi:\bigwedge^2H\to U^*\). Isotropy of every \(v\wedge H\) shows that
\[
 (v_1,v_2,v_3,v_4)\longmapsto
  Q_U^{-1}\bigl(\phi(v_1\wedge v_2),\phi(v_3\wedge v_4)\bigr)
\]
is alternating in its four arguments: it vanishes when any two arguments coincide, either by the wedge or by isotropy. On a five-dimensional space a nonzero four-form is a volume form on a four-dimensional quotient. For instance this follows by contracting a five-dimensional volume form with a nonzero vector and completing that vector to a basis. Its induced pairing on \(\bigwedge^2H\) has rank six, since it pairs complementary two-subsets on the four-dimensional quotient. But the pullback pairing through the surjection \(\phi\) onto a symplectic eight-space has rank eight. The primitive case is impossible. The nonprimitive case must drop cross rank on a fixed domain hyperplane, of dimension at most six by the rank-three argument. This gives \(\dim H\le7\), proving dimension at most fifteen.

##### Finding a codimension-five common isotropic space

Suppose \(\dim H\ge6\). If the cross rank is at most three, it must be rank three and reduced primitive: a rank drop on a domain hyperplane would force \(\dim H\le4\). Its source has dimension at least six, so it is the transpose of an alternating-kind space with collective image \(E_0\) of dimension four. If the cross rank is four, take the rank-drop hyperplane \(H_0\subset H\) just established. The restriction to \(H_0\) has rank three, because its domain has dimension at least five. It is reduced primitive after restricting its target to the collective image, since a further hyperplane drop would force \(\dim H_0\le4\). Here too its domain dimension exceeds four, so it is the transpose of alternating kind and has a four-dimensional collective image \(E_0\). In both cases the generic rank-three image in \(E_0\) is the hyperplane annihilated by a parameter \(v\in E_0^*\), with the map from the original coefficients to \(v\) linear and onto.

The space \(E_0\) must be Lagrangian for \(Q_U^{-1}\). Indeed, it contains a generic isotropic hyperplane of dimension three. If its restricted form had rank two, the radical of dimension two would lie in every isotropic hyperplane. A rank-four form on \(E_0\) would not admit an isotropic hyperplane at all. The former would give fixed generic image vectors, which have been excluded, so the form vanishes entirely on \(E_0\). Put \(U_0=\operatorname{ann}(E_0)\subseteq U\), of dimension four. The inverse symplectic pairing identifies \(E_0\) with \(U_0\).

In the cross rank-four case choose \(h_0\) complementary to \(H_0\) in \(H\). The covector on \(E_0\) given by pairing \(X(h_0)\) against \(E_0\) under \(Q_U^{-1}\) vanishes on the generic hyperplane \(\ker v\), so is proportional to \(v\). Since both covectors are linear in the parameters and \(v\) ranges over all \(E_0^*\), the scalar of proportionality is constant. To see this, compare independent parameter values of \(v\) and their sum, then compare translates by a parameter in its kernel. The scalar is nonzero, since otherwise the cross image would be contained in the fixed \(E_0\), contrary to collective image equal to \(U^*\). Rescale \(h_0\) so the pairing on \(U_0\) is \(v\) in the corresponding coordinates.

The rank-four cross already contributes eight to the full generic rank, so the selector block of \(B\) restricted to the kernel of \(X^{\mathsf T}\) vanishes. This follows by pivoting on four independent cross pairings and observing that the selector vectors in the kernel have zero pairings with the pivot vectors in \(H\). In particular \(B|_{U_0\times U_0}\) vanishes on \(\ker v\) there. If a linearly parameterized alternating form \(D\) vanishes on the kernel of a surjective linear covector parameter \(v\), it is \(c\wedge v\) for a fixed \(c\). In coordinates the condition is \(v\wedge D=0\). Write \(v=\sum_i v_i e_i^*\). Products of a \(v_i\) with the complementary parameters force every complementary coefficient of \(D\) to vanish. The \(v_i^2\) coefficients show that the coefficient of \(v_i\) in \(D\) is \(e_i^*\wedge c_i\). The \(v_iv_j\) coefficients make \(c_i,c_j\) agree outside indices \(i,j\). Their common entry away from each index defines \(c\), proving the assertion. Therefore on \(U_0\oplus H\) the form is
\[
 (c+h_0^*)\wedge v .
\]
The kernel of \(c+h_0^*\) there is a commonly isotropic subspace \(J\) of codimension five in the full space.

In the cross rank-three case the generic selector kernel is \(U_0+\langle \ell(v)\rangle\) for any linear lift \(\ell(v)\) of \(v\in E_0^*\simeq U/U_0\). Pivoting on three cross pairings leaves an alternating form of rank at most two on that kernel. Add a free parameter multiple of \(Q\) to \(B\), which does not change the cross pairings. On the same kernel \(Q\) vanishes on \(U_0\times U_0\), and its pairing of \(\ell(v)\) with \(U_0\) is the covector \(v\) under the symplectic identification. The coefficient of the new parameter in each four-dimensional Pfaffian on three vectors of \(U_0\) and \(\ell(v)\) forces
\[
 v\wedge B|_{U_0\times U_0}=0.
\]
The coefficient argument just given yields \(B|_{U_0\times U_0}=c\wedge v\). Since all \(X(H)\) are in \(E_0\), all of \(H\) pairs trivially with \(U_0\). Then \(H+\ker c\) in \(H+U_0\) is commonly isotropic of codimension at most five. If necessary take a codimension-five subspace of it.

##### Binary descent

The constructed \(J\) is binary even though the pivot argument used \(k\). This descent works for any commonly isotropic codimension-five \(J\) with \(\dim J\ge8\) in the current rank-eight pencil. Consider its cross map to the dual of the five-dimensional quotient \(V\). Its generic image has no nonzero fixed vector, and its common kernel is zero, by the same full-row-space argument used with \(H\). Its rank is at most four by isotropy, and the rank-three dimension bound excludes rank at most three. No domain hyperplane can lower this rank, since a hyperplane has dimension at least seven. The collective image must have dimension five or the rank-four generic image would be fixed. Consequently the cross space is primitive. Apply the rank-four primitive theorem to its transpose, whose target dimension is \(\dim J\ge8\). The resulting alternating-kind description on the five-dimensional quotient identifies \(J\) with a subspace of \(\bigwedge^2 V^*\), and the cross maps on \(J\) are contractions by all \(v\in V\). This identification is obtained by dualizing the surjection from \(\bigwedge^2 V\) to \(J^*\) in the alternating-kind description.

If \(J'\) is another commonly isotropic subspace of dimension \(\dim J\), let its projection to \(V\) have dimension \(d\). Each \(h\in J\cap J'\) annihilates that projection as an alternating form on \(V\): pair \(h\) with a lift from \(J'\) under all cross parameters. Hence \(\dim(J\cap J')\le\binom{5-d}{2}\). On the other hand it equals \(\dim J-d\), which is greater for every \(1\le d\le5\) when \(\dim J\ge8\). Thus \(d=0\) and \(J\) is unique. The binary pencil is preserved by the Frobenius automorphism of \(k\), so uniqueness preserves \(J\). Its unique reduced echelon basis matrix is fixed entrywise and has entries in \(\mathbb F_2\). The affine-box theorem now applies in the binary presentation.

##### The dimension-thirteen cases

When \(\dim H=5\) and \(\operatorname{rank}X=3\), its reduced space is still primitive transpose-alternating by the rank-drop and source-dimension arguments. The rank-three construction and binary descent above apply without a change. If \(\operatorname{rank}X=4\), the rank-drop hyperplane \(H_0\) has dimension four and its cross rank is three. Its reduced space is primitive, so either of the two rank-three types may occur. In the transpose-alternating case the preceding rank-four construction and descent again apply.

In the alternating-kind orientation on \(H_0\), let \(E_0\) be its collective image and write \(X_0(v)(h)=\phi(v\wedge h)\). The pullback of \(Q_U^{-1}\) to \(\bigwedge^2 H_0\) is an alternating four-form by the preceding isotropy argument. A nonzero four-form here gives a pairing of rank six, so \(E_0\) is then six-dimensional and symplectic. Otherwise \(E_0\) is isotropic, and must be four-dimensional: dimension three would give a fixed generic image and greater than four is impossible. In that latter case, define \(\rho\in E_0^*\) by pairing the extra column \(X(h_0)\) against \(E_0\). Its generic value is nonzero, since otherwise the cross image would be contained in \(E_0\) and fixed. It annihilates \(X_0(v)(H_0)\) by isotropy. Moreover \(\rho\) depends only on \(v\): for a parameter variation preserving \(v\), its difference annihilates \(X_0(v)(H_0)\) for every \(v\), so vanishes on their collective span \(E_0\). The pullback \(\phi^*\rho(v)\) gives an alternating three-form on \(H_0\) by evaluation on \(h\wedge h'\); it vanishes if any of \(v,h,h'\) agree. A nonzero three-form on a four-dimensional space is a volume form on a three-dimensional quotient. Hence the linear map \(v\mapsto\rho(v)\) has image dimension at most three. Every generic hyperplane \(X_0(v)(H_0)=\ker \rho(v)\) in \(E_0\) therefore contains a fixed nonzero vector, a contradiction. Thus the alternating-kind orientation necessarily has symplectic six-dimensional collective image. ∎

#### Application with the rank-six image bound

The rank-six image theorem, proved in Appendix A, bounds any quadratic image in \(A^m\) from a combined pencil of rank at most six by \(15\cdot2^m\). For a projection presentation of \(A^5\), first eliminate the common polar radical. If the directions are written \(u+h\) with \(h\) in the common radical, the equations become \(q(u)+Lh=0\). The visible image of \(\ker L\) stabilizes \(A^5\) under translations, hence is zero: in each block a nonzero difference identifies just one pair of points. A linear right inverse of \(L\) gives a quadratic visible map on the effective compatibility set, with every relevant polar in the effective pencil.

A fixed binary covector in the generic row space gives a binary hyperplane of restricted rank six. In the symplectic quotient of the generic form, the hyperplane is the perpendicular of a nonzero vector, so its restricted rank is six. Its two affine cosets have total image at most \(30\cdot2^5=960\) by the rank-six bound. This falls short of the required \(1024\) labels. Thus the rank-eight dimension theorem applies, and the affine-box theorem excludes effective dimensions fourteen and fifteen. Consequently the already established rank-six image bound and the results here reduce the five-gate rank-eight case to effective dimension at most thirteen, with the stated further structure in dimension thirteen.

#### Part III. A rank increase from visible indicators and the two-compatibility theorem

Let \(A=\{(x,y,xy):x,y\in\mathbb F_2\}\subset\mathbb F_2^3\). A quadratic presentation of \(A^m\) consists of a finite system of Boolean quadratic equations on a finite-dimensional binary vector space and a linear projection whose image on its solution set is exactly \(A^m\). The ordinary rank of its pencil of alternating polar forms is the rank over the rational function field in the pencil coefficients.

**Theorem.** Suppose every quadratic presentation of \(A^{m-1}\) has ordinary rank at least \(2(m-1)\), where \(m\ge5\). A quadratic presentation of \(A^m\) has ordinary rank at least \(2m\) in any of these cases:

- Its effective feasible density is at least \(1/2\).
- Its effective compatibility space has dimension at most two.
- Its effective dimension is at most \(2m+1\).

In particular, the four-gate rank-eight theorem gives ordinary rank ten for five gates in each stated case. The argument applies with arbitrary auxiliary variables. It also gives a proof criterion for arbitrary \(m\): a positive or negative nonzero sign mean for a rank-two lift of a nonconstant affine visible function, up to adding an effective compatibility function, increases the \((m-1)\)-gate lower bound by two.

#### Effective equations, fibers, and the rank increase

Write the original space as \(U\oplus D\), with \(D\) the common radical of the equation polars. The equation vector then has the form \(q(u)+L d\) for a fixed linear map \(L\). Let \(C\) be the span of the functions obtained by applying the annihilator of \(\operatorname{im}L\) to \(q\). Put \(n=\dim U\), \(c=\dim C\), and let \(S\subseteq U\) be the common zero set of \(C\), with density \(\delta=|S|/2^n\). The visible image of \(\ker L\) stabilizes \(A^m\) under translations. Each block's four points are affinely independent, so their pairwise differences distinguish the unordered pairs, and no nonzero translation can stabilize \(A\). Thus the visible image of \(\ker L\) is zero. Choosing a linear right inverse for \(L\) on its image, extended to the entire equation-value space, gives a quadratic map \(\Phi\) on \(U\) whose image on \(S\) is exactly \(A^m\). The polars of \(\Phi\) and \(C\) belong to the original effective pencil.

Write \(\beta(f)=\mathbb E_{u\in U}(-1)^{f(u)}\). A quadratic with polar rank \(2r\) has bias zero or \(\pm 2^{-r}\). Indeed, squaring the sign sum and changing the second summation variable to the difference of the two variables leaves only differences in the radical, by linear character cancellation. The normalized restriction to the radical is linear, so its sign mean is zero unless that restriction is trivial. A nonzero bias also implies that the function is constant on each coset of its radical. In particular a rank-two quadratic with nonzero bias has one of its two level sets equal to a single affine coset of its polar radical.

On an \(N\)-dimensional affine space, if the ordinary polar rank of the combined equations and output map is at most \(2s\), each fiber over a visible point in \(A^m\) has at least \(2^{N-c-m-s}\) points, where here \(c\) is the number of independent constraints on that space. To see this, an equality to one point in \(A\) on each block is one affine point-indicator equality, since \(A\) is affinely independent. Compose it with the quadratic visible map. Expanding the sign indicators for these \(c+m\) equations gives a positive fiber size divisible by \(2^{N-c-m-s}\) when the exponent is nonnegative. If it is negative the lower bound follows from nonemptiness. An unconstrained affine source of ordinary output rank at most \(2s\) therefore produces at most \(2^{m+s}\) labels in \(A^m\).

If the pencil contains a rank-two polar \(P\), the restriction to \(\operatorname{rad}(P)\) drops ordinary rank by at least two. For a generic pencil form \(M\), take \(P+tM\) and pivot its nonsingular two-dimensional constant block. The first-order Schur complement on \(\operatorname{rad}(P)\) is \(tM|_{\operatorname{rad}(P)}\). A nonzero minor of the restriction then yields a nonzero lowest-order term in the corresponding Schur complement minor. Ordinary rank does not increase under any of the restrictions used here.

Let \(\ell\) be an affine function on the visible space that is nonconstant on \(A^m\), and \(q\in C\). If \(f=\ell\circ\Phi+q\) has polar rank two and nonzero bias, one level of \(f\) is a single radical coset. On \(S\), \(f=\ell\circ\Phi\). Some block contributes a nonconstant affine function to \(\ell\). For either output bit of \(\ell\), each assignment of labels in the other blocks extends to a label tuple of that level by choosing that one block. Hence the corresponding radical coset, together with the original constraints, gives a quadratic presentation of \(A^{m-1}\). One can introduce an output variable for each remaining coordinate and impose its equality to the quadratic map on the coset. This makes the projection linear and adds only polars already in the restricted pencil. The lower bound for \(m-1\) blocks and the two-rank drop give ordinary rank at least \(2m\).

Thus in a hypothetical rank below \(2m\), each such \(f\) has \(|\beta(f)|\le1/4\): rank-two forms of nonzero bias have been excluded, rank-zero nonconstant functions have bias zero, and rank at least four has magnitude at most \(1/4\). Fix a visible block and let \(f_z\) be its four pulled-back affine point indicators. The conditional sign means of \(f_z\) on \(S\) average to \(1/2\), since one indicator equals one and three equal zero at each feasible point. Also
\[
 \mathbb E[(-1)^{f_z}\mid S]=\frac{1}{2^c\delta}\sum_{q\in C}\beta(f_z+q)
 \le \frac{1}{4\delta}.
\]
Consequently \(\delta\le1/2\). At equality every term in every one of these four sums is \(1/4\), for each visible block. Thus every lift \(f_z+q\) has rank four and positive bias. This excludes density greater than \(1/2\) and gives the equality condition used below.

#### Two compatibility equations

For ordinary rank at most \(2m-2\), the fiber bound on \(U\) gives \(\delta\ge2^{1-c}\). Thus \(c\le1\) is impossible: \(c=0\) would require density at least two, and \(c=1\) would force a nonzero function in \(C\) to vanish on all of \(U\). If \(c=2\), it follows from the preceding density upper bound that \(\delta=1/2\), each visible fiber has size
\[
 E=2^{n-2m-1},
\]
and each of the three nonzero compatibility biases together sum to one. The displayed fiber unit is an integer since \(|S|\ge4^m\).

The polar map is injective on \(C\). In fact, a nonzero affine compatibility equation would permit restriction to its zero hyperplane, leaving at most one compatibility equation and preserving the exact image. Applying the fiber bound there again either forces density at least two or forces a nonzero compatibility function to vanish identically. A constant one compatibility equation is inconsistent with nonemptiness.

The three nonzero compatibility polars have rank two or four. Some rank-two form has positive bias because three biases at most \(1/4\) cannot sum to one. If a rank-six or higher form occurs, then the other form in its sum with the rank-two form has rank at least four, so the total bias is at most \(1/8+1/4+1/2<1\). If all three have rank two, their supports intersect pairwise, because disjoint supports give a sum of rank four. Take a positive rank-two equation and partition its zero set into the three cosets of its radical. All compatibility equations restrict to affine functions there, because their support planes intersect the support of the pivot form. The feasible portion of each coset is affine, retains pencil rank at most \(2m-4\), and has at most \(2^{2m-2}\) visible labels by the unconstrained affine bound. Three such images are insufficient. If two forms have rank two and their sum rank four, their support planes are disjoint and both biases must be positive. Each equation is a product of two affine bits. The joint zero set then has density \(9/16\), contrary to the density upper bound.

It remains that the compatibility space consists of a rank-two form \(D_0\) and two rank-four forms \(Q,Q+D_0\), all positively biased. Write the rank-two equation as \(ab=0\) in affine coordinates. In expressions for polar forms below coordinate letters denote their linear parts. The support of \(D_0\) meets that of \(Q\), since otherwise \(Q+D_0\) would have rank six.

First suppose the two-dimensional support of \(D_0\) lies in the four-dimensional support of \(Q\). The covectors \(a,b\) are isotropic for the inverse symplectic form of \(Q\) on that support. Indeed the determinant of \(Q+ a\wedge b\) equals that of \(Q\) times \((1+a^{\mathsf T}Q^{-1}b)^2\), by the rank-two determinant identity. Both forms are nonsingular on the support, hence \(a^{\mathsf T}Q^{-1}b=0\). Extending \(a,b\) to dual symplectic pairs gives the polar \(a\wedge u+b\wedge v\). The quadratic equation depends only on these four coordinates by its nonzero bias, so translating companion coordinates brings it to \((a+\alpha)u+(b+\gamma)v+\epsilon\). The bias is \((-1)^\epsilon/4\) after summing on \(u,v\), so \(\epsilon=0\). The bias after adding \(ab\) forces \(\alpha\gamma=0\) by the same summation. The entire affine coset \(a=\alpha,b=\gamma\) is then feasible. By the common fiber size \(E\), this coset contains at least \(2^{2m-1}\) labels. By the two-rank pivot drop and affine bound its image has at most \(2^{2m-2}\), a contradiction.

Now suppose the support intersection is a line. Take \(a\) along that line and complete the polar to \(Q=a\wedge w+u\wedge v\) in four covectors. The rank-two equation may still be written \(ab=0\), with \(b\) independent of that support. By the nonzero bias the other equation has no affine dependence outside its support. After translating \(u,v,w\) it has form \((a+\alpha)w+uv+\epsilon\), with \(\epsilon=0\) from positive bias. After adding \(ab\), change \(w\) to \(w+b\). The expression becomes \((a+\alpha)(w+b)+uv+\alpha b\). The last term forces zero bias unless \(\alpha=0\), since \(b\) is independent of the new support. Thus the compatibility equations are precisely
\[
 ab=0,\qquad aw+uv=0,
\]
with five independent affine coordinates.

Let \(W=\langle a,b,u,v,w\rangle\) in the dual space. We prove that the polar \(F\) of every visible point indicator vanishes on \(W^\perp\times W^\perp\). Let \(T\subset U^*\) be the support of \(F\), of dimension four by bias saturation. The supports of \(F\) and \(Q\), and of \(F\) and \(Q+D_0\), each intersect in dimension at least two, since their sums have rank four. More generally, for two alternating forms of ranks \(r_1,r_2\) with support intersection dimension \(k\), their sum has rank at least \(r_1+r_2-2k\): work modulo the annihilator of the combined supports, and send a radical vector of the sum to its common image under the two forms. This map into the intersection is injective, so the radical has dimension at most \(k\). Also \(T\) meets the rank-two support of \(D_0\), since \(F+D_0\) has rank four and disjointness would give rank six.

If \(T\cap W\) has dimension at least three, the exterior projection of \(F\) to \(\bigwedge^2(U^*/W)\) already vanishes. Otherwise \(T\cap W=I\) is a plane. By the two intersection bounds it belongs to the intersection of the supports of \(Q=a\wedge w+u\wedge v\) and \(Q+D_0=a\wedge(w+b)+u\wedge v\), which is \(\langle a,u,v\rangle\). Its nonzero intersection with \(\langle a,b\rangle\) implies \(I=\langle a,l\rangle\), with \(l\) a nonzero linear combination of \(u,v\) modulo \(a\). Therefore \(Q\) has zero exterior projection modulo \(I\). Choose complementary covector pairs \(L\) and \(M\) to \(I\) in the respective supports of \(Q\) and \(F\). The form \(Q\) on \(I+L\) has zero \(L,L\) block, so its \(I,L\) cross block is invertible by rank four. If the \(M,M\) block of \(F\) were nonzero, it would be an invertible alternating two-dimensional block. Pivot it in \(F+Q\). The remaining \(I+L\) matrix would retain the invertible cross block and the zero \(L,L\) block, since the correction is confined to \(I,I\). This gives rank six for \(F+Q\), a contradiction. Hence \(F\) has zero exterior projection modulo \(W\), as claimed.

The four affine point indicators of each block span all affine functions of that block, so all visible coordinate polars also vanish on \(W^\perp\times W^\perp\). Each of the feasible five-coordinate selector cosets is entirely feasible and the visible map is affine there. The selector system has \(12\) solutions at \(a=0\), from \(uv=0\) and the free \(b,w\), and \(4\) at \(a=1\), from \(b=0,w=uv\). It follows that the total visible image has size at most \(16\cdot2^m<4^m\) for \(m\ge5\). This completes the two-compatibility case.

#### Density at least one half with three or more equations

The preceding argument reduces density at least \(1/2\) to equality. The cases \(c\le2\) have been settled. A nonconstant affine compatibility equation confines \(S\) to its zero hyperplane. Density \(1/2\) makes that entire hyperplane feasible, and its image would exceed the affine bound. Thus the compatibility polar map is injective.

The Fourier expansion of the compatibility zero indicator gives
\[
 \sum_{q\ne 0}\bigl(\tfrac12-\beta(q)\bigr)=\tfrac12.
\]
Every summand is nonnegative. A rank-six or higher form costs at least \(3/8\), which leaves at most \(1/8\) for all other rows. This would make every other nonzero form have rank two and bias \(1/2\). The high-rank row, being the sum of two distinct other nonzero rows, would have rank at most four. Consequently there are only ranks two and four, with at most two rank-four members. If all ranks are two the positive rank-two pivot argument from the preceding section applies to all compatibility functions.

Otherwise fix a rank-four form \(P\) of support \(W_4\). Whenever \(B,B+P\) both have rank two, the sum of their supports contains \(W_4\) and has dimension at most four, so both are supported on \(W_4\). Aside from the pair \(\{0,P\}\), at most one pair for translation by \(P\) is exceptional. If there is a second rank-four form \(Q\), choose a row \(B\) outside \(\langle P,Q\rangle\), possible since \(c\ge3\). Both \(B\) and \(B+Q\) are in ordinary pairs of rank-two elements, so both are supported on \(W_4\). Therefore \(Q\) and the remaining exceptional row \(Q+P\) are supported there also. Thus the whole compatibility pencil has support in four covectors.

Its four-dimensional Pfaffian is a nonzero Boolean polynomial of degree at most two on \(c\) parameters, taking value one precisely at the rank-four members. A nonzero Boolean polynomial of degree at most \(d\) has at least \(2^{c-d}\) nonzero values: split by a variable and use induction on the coefficient of that variable if nonzero, or on the two identical sections otherwise. Hence \(c=3\) and exactly two members \(P,Q\) have rank four. Their deficits account for all \(1/2\), and every other nonzero row is positively biased of rank two.

Translation by \(P+Q\) interchanges the two rank-four rows, hence preserves the Pfaffian. In a basis where \(P+Q=e_1\wedge e_2\), its difference on translation is exactly the \(34\) coefficient, by the four-dimensional Pfaffian formula. Therefore every compatibility polar vanishes on the radical of \(P+Q\). The positive rank-two pivot argument now gives at most \(3\cdot2^{2m-2}<4^m\) labels. This finishes the density case. When \(n\le 2m+1\), surjectivity implies \(|S|\ge4^m\) and therefore \(\delta\ge1/2\), so the effective-dimension claim follows as well.

##### Many compatibility equations on a codimension-two isotropic direction

Let \(S\) be the effective feasible domain of a Boolean quadratic presentation of \(A^m\), where \(A=\{(x,y,xy):x,y\in\mathbb F_2\}\). Write \(n\) for the effective dimension and \(C\) for the vector space of compatibility functions, with \(c=\dim C\). A subspace of the effective direction space is commonly isotropic for \(C\) if all compatibility polars vanish on its square.

**Theorem.** Suppose \(n\le2m+2\), \(c\ge6\), every compatibility quadratic of polar rank two has nonpositive sign bias, and there is a codimension-two subspace commonly isotropic for \(C\). Then the ordinary generic polar rank of the full presentation is at least \(2m\). This applies independently of the rank of the visible-coordinate pencil on the commonly isotropic subspace.

**Proof.** The reduction to an effective feasible set gives a quadratic visible map \(\Phi:S\to A^m\) with exact image, as proved in the visible-indicator argument. Let \(\delta=|S|/2^n\), so surjectivity and the dimension bound give \(\delta\ge1/4\). No nonzero constant belongs to \(C\) by nonemptiness. By the quadratic sign-sum formula, every nonzero compatibility bias \(\beta(q)\) is at most \(1/4\), and for a form of rank at most two it is at most zero. Expanding the compatibility indicators gives
\[
 \sum_{q\ne 0}(1/4-\beta(q))=2^{c}(1/4-\delta)+3/4\le3/4.
\]
Thus at most three nonzero functions in \(C\) have polar rank at most two.

Let \(H\) be the commonly isotropic subspace of codimension two. Each compatibility restriction to any of its four affine cosets \(z+H\) is affine. Write \(k_z\) for the rank of the map from \(C\) to \(H^*\) given by the affine linear part on that coset, and \(K_z\le C\) for its kernel. If \(q\in K_z\cap K_{z'}\) for distinct selectors \(z,z'\), the polar pairs the nonzero selector difference \(z+z'\) trivially with \(H\). Since \(H\) is isotropic, its cross block with the two selector directions has rank at most one. Its full polar rank is at most two: if the cross rank is one, eliminate one alternating pivot using the cross pair, and the remaining selector kernel has dimension one and zero restricted alternating form. If the cross rank is zero, only the alternating two-selector block remains. Therefore every vector in \(K_z\cap K_{z'}\) has polar rank at most two. The intersection has dimension at most two by the preceding count, which proves
\[
 k_z+k_{z'}\ge c-2 \qquad (z\ne z').
\]
An inhabited coset has feasible proportion \(2^{-k_z}\), as its affine compatibility conditions are consistent. The density hypothesis therefore gives
\[
 \sum_{z\mid S\cap(z+H)\ne\varnothing}2^{-k_z}\ \ge\ 1.
\]

Take an inhabited coset with smallest \(k_z\). If this minimum is one, all other inhabited cosets have rank at least \(c-3\ge3\), and the sum is at most \(1/2+3/8<1\). If the minimum is at least two, the sum is at most \(1\). Equality would require all four cosets to be inhabited and all \(k_z=2\), possible in the rank-pair inequality only if \(c=6\). In that case each pair intersection of the \(K_z\) has dimension exactly two, so its three nonzero vectors are the three low-rank compatibility functions. The pair intersections therefore all coincide. Any nonzero function in this common intersection has zero derivative on every coset and hence is identically zero there by the presence of a feasible point. This contradicts the choice of a nonzero function.

Thus some inhabited coset has \(k_z=0\), and the whole coset is feasible. Every other inhabited coset has at most \(2^{n-2-(c-2)}=2^{n-c}\) feasible points by the pair rank inequality. If the full ordinary rank were at most \(2m-2\), the unconstrained affine image bound would give at most \(2^{2m-1}\) labels in the full feasible coset. The total image would have at most
\[
 2^{2m-1}+3\cdot2^{n-c}\le (1/2+3/16)4^m<4^m.
\]
This would contradict exact coverage.

##### Six or more compatibility equations at effective dimension \(2m+2\)

The compatibility covector support is the span of the row spaces of its binary polar forms. Its dimension equals the codimension of their common radical. The compatibility pencil may have smaller rank than the full pencil of the presentation.

**Theorem.** Suppose \(n\le 2m+2\), \(c\ge6\), and there is no rank-two compatibility function of positive bias. Then the ordinary rank of a quadratic presentation of \(A^m\) is at least \(2m\) in any of the following cases: the compatibility covector support has dimension at least seven, \(c\ge7\), or \(m\ge5\) and the ordinary lower bound \(2(m-1)\) is known for \(m-1\) gates. In particular, the five-gate rank-ten lower bound holds throughout the stated regime.

#### Compatibility rank from the density

Exact coverage gives \(\delta\ge1/4\). As in the other compatibility theorem, the total bias deficit
\[
 \sum_{q\ne0}\bigl(1/4-\beta(q)\bigr)
\]
is at most \(3/4\). Thus at most three nonzero compatibility functions have polar rank at most two. At most six have rank at least six, because each of the latter costs at least \(1/8\). If a binary polar of rank at least six occurred, some principal six-dimensional Pfaffian would be a nonzero Boolean polynomial in the \(c\) compatibility coefficients, of degree at most three. Any such polynomial is nonzero at at least \(2^{c-3}\ge8\) coefficient choices. To prove the weight lower bound, split a Boolean polynomial by a variable and induct on the nonzero derivative in that variable, or use the two identical sections when the variable is absent. The Pfaffian conclusion contradicts the limit of six high-rank choices. Thus every binary compatibility polar has rank at most four.

We first handle compatibility covector support of dimension greater than six. The binary specialization result proved in Appendix B states that a pencil with binary upper rank at most four and ordinary rank at least six is supported on at most six covectors. Thus in this case the ordinary compatibility rank is at most four. There is a rank-four binary form \(Q\) in the compatibility pencil, since \(c\ge6\) and there are at most three nonzero compatibility functions of polar rank at most two.

#### A codimension-two isotropic subspace

Write \(H=\operatorname{rad}(Q)\) and choose a four-dimensional complement \(U\). In \(Q+tB\), with \(B\) generic in the compatibility pencil, the Schur complement of the invertible constant block on \(U\) is zero. Its coefficient of \(t\) gives \(B|_H=0\). Its coefficient of \(t^2\) gives \(X^{\mathsf T}Q_U^{-1}X=0\), where \(X:H\to U^*\) is the generic cross block. Thus the image is isotropic over the rational function field in the inverse symplectic form, with generic rank at most two.

Write \(I\subset U^*\) for the collective image of the binary cross matrices. A common kernel in \(H\) of codimension at most two would give compatibility support at most six, so we may exclude this case. The classification of upper-rank-two rectangular spaces gives a fixed image of dimension at most two, a common kernel of codimension at most two, one of the exceptions supported on three rows and three columns, or a compression
\[
 X=e\otimes\alpha+ f\otimes l
\]
with \(e,l\) fixed. In the last case \(X(\ker l)\) lies in the fixed line of \(e\). If this image vanishes generically the common kernel has codimension at most one. Otherwise \(e\) belongs to the generic isotropic image, and all coefficient images lie in the fixed hyperplane perpendicular to \(e\). Spaces of cross rank at most one satisfy the simpler fixed-image-line or common-kernel-hyperplane alternatives: any two rank-one outer products with independent image lines and independent functional lines would sum to rank two. The small domain case \(\dim H\le2\) immediately gives the common-kernel exclusion. Altogether \(\dim I\le3\). [De Séguins Pazzis, Theorem 3.5](https://arxiv.org/abs/1405.1575)

If \(\dim I=2\), the preceding rank-one classification and the common-kernel exclusion imply generic cross rank two. Then \(I\) is the entire generic cross image. After pivoting two independent cross pairs, the remaining \(B\)-restriction to \(H+\operatorname{ann}(I)\) must vanish: the \(H,H\) block is zero, the cross terms from \(\operatorname{ann}(I)\) are zero, and any nonzero restricted selector block would yield additional rank. Hence \(H+\operatorname{ann}(I)\) is a binary codimension-two commonly isotropic subspace. If \(I=0\), the full compatibility support already lies in four covectors, contrary to the hypothesis.

If \(\dim I=1\), all polars restricted to the binary hyperplane \(H+\operatorname{ann}(I)\) are supported on its three selector covectors. In general, a restriction of the whole compatibility pencil to a hyperplane which is supported on at most three covectors is impossible here. Indeed its polar image dimension is at most three, and the kernel of this restriction map on \(C\) consists of functions whose full polars vanish on that hyperplane and hence have rank at most two. That kernel has dimension at most two by the bias count. It would give \(c\le5\).

Finally let \(\dim I=3\). The induced form on \(I\) has rank two, since a nondegenerate symplectic four-space has maximal isotropic dimension two. Write \(I_0\) for its one-dimensional radical.

The generic cross image in the quotient \(I/I_0\) has rank at most one by isotropy for the induced nondegenerate form. Its collective image is the whole two-dimensional quotient, so by the rank-one classification a fixed hyperplane \(H_0\subset H\) maps into \(I_0\) for all cross matrices. If the generic \(X(H_0)\) is zero, the common-kernel alternative contradicts the support hypothesis. Otherwise \(X(H_0)=I_0\) generically. Take the binary hyperplane \(G=H+\operatorname{ann}(I_0)\). The subspace \(H_0\) is in the radical of the restriction to \(G\), and one vector of \(H_0\) pairs nontrivially with the omitted selector direction. Pivoting this pair does not change the remaining restricted block on \(G\), because the selected vector in \(H_0\) pairs trivially with all of \(G\). The ordinary rank on \(G\) is therefore at most two.

In a binary linear space of alternating forms of upper rank two, the supports of the nonzero forms are intersecting planes. They either share a line or all lie in one three-space. To see the second alternative, take two distinct supports and a third not containing their intersection line. This third support belongs to the three-space spanned by the first two. Any additional support outside that three-space could meet both first supports only along the omitted line, and would miss the third. Apply this dichotomy on \(G\). Support on three covectors would force \(c\le5\) as above. In the common-line case, the annihilator in \(G\) of the common covector is commonly isotropic for \(C\) and has codimension two in the full direction space. If the restriction on \(G\) is zero, any hyperplane inside \(G\) works. This establishes the desired common isotropic subspace in every remaining case. The preceding codimension-two theorem now gives the ordinary rank bound.

#### Compatibility support on at most six coordinates

Let \(d\le6\) be the compatibility covector support dimension and let \(K\) be its annihilator. Every compatibility quadratic has a fixed affine derivative on \(K\). If the derivative map from \(C\) to \(K^*\) were nonzero, at least \(2^{c-1}\) compatibility functions would have nonzero derivative along \(K\). All would have bias zero, by cancellation along that direction. But the total deficit at most \(3/4\) permits only three zero biases. Thus all compatibility quadratics descend to the binary quotient of dimension \(d\).

The density on that quotient lies between \(1/4\) and \(1/4+(3/4)2^{-c}\) by the sign bounds, and is an integer multiple of \(2^{-d}\). Since \(d\le6\le c\), it follows that the density is exactly \(1/4\). In particular \(d\ge2\) and the nonzero compatibility deficits \(\epsilon_q=1/4-\beta(q)\) have sum \(3/4\). With a basis of \(C\), every selector point in the quotient gives a syndrome in \(\mathbb F_2^c\), its vector of compatibility values. Let \(M_s\) be the number of points of syndrome \(s\). For \(s\ne 0\), Fourier inversion gives
\[
 M_s=2^{d-c}\left(\tfrac34-\sum_{q\ne0}\epsilon_q(-1)^{\langle q,s\rangle}\right)
 \le \tfrac32\,2^{d-c},
\]
where the pairing evaluates the coefficient vector of \(q\) on \(s\). For \(d<c\) this is strictly less than one, so every syndrome would be zero. That contradicts \(\delta=1/4\). Hence \(d=c=6\), establishing the claim for \(c\ge7\).

In the remaining \(d=c=6\) case each nonzero syndrome multiplicity is zero or one, and the zero syndrome has multiplicity \(16\). Thus exactly \(48\) nonzero syndromes occur and the missing set \(M\) consists of \(15\) nonzero syndromes. A nonzero coefficient \(q\) pairs with all \(64\) syndromes with sign sum zero, so its bias is
\[
 \beta(q)=\frac{15-\sum_{s\in M}(-1)^{\langle q,s\rangle}}{64}\ge0.
\]
With binary polar rank at most four and no positively biased rank-two function, the only allowed values are \(0,1/4\). Equality to zero occurs exactly when \(q\) annihilates \(M\). The total deficit \(3/4\) therefore implies that the three nonzero zero-bias functions span the two-dimensional annihilator of \(M\). Their common syndrome kernel is a four-dimensional subspace. Its \(15\) nonzero elements must be exactly \(M\), as each element of \(M\) lies in it. Consequently two independent zero-bias compatibility functions already have precisely the original effective feasible zero set: their only jointly zero syndrome among attained syndromes is zero.

Retain just those two quadratic functions on the effective coordinates, and express the original quadratic visible map using new linear-output coordinates constrained to equal its coordinate functions. This gives a new quadratic presentation with exactly the original visible image. The newly introduced coordinates enter these equations only linearly, so the ordinary rank is at most the original rank. Its effective compatibility dimension is at most two, because every equation identifying a visible coordinate has an independent linear output coordinate and these one-coordinate directions lie in the common radical. The two-compatibility theorem applies under the stated \(m-1\) hypothesis. This proves the remaining case.

#### Part IV. A universal image bound for ordinary rank eight

Let \(A=\{(x,y,xy):x,y\in\mathbb F_2\}\). The combined polar pencil of a quadratic image includes the polar forms both of the defining equations of the source set and of the coordinates of the output map.

**Theorem.** Suppose a binary quadratic map \(\Phi\) takes the common zero set \(S\) of any finite family of quadratic equations into \(A^m\). If the ordinary generic rank of its combined polar pencil is at most eight, then
\[
 |\Phi(S)|\le 45\cdot2^m.
\]
In particular, a Boolean quadratic system projecting linearly onto six or more independent AND gates has ordinary generic rank at least ten, with arbitrary auxiliary coordinates and defining equations.

**Proof.** We use the rank-six image bound \(15\cdot2^m\) and the rank-eight dimension and common-isotropic-subspace theorem. The latter shows that a rank-eight pencil with zero common radical and no fixed binary covector in the generic row space has dimension at most fifteen, and has a binary common isotropic subspace of codimension five if the dimension is at least fourteen.

The rank-six image bound already covers rank at most six, so assume exactly eight. An empty \(S\) has empty image. Otherwise split off the common polar radical \(D\). The derivative along \(D\) of each defining equation and each output coordinate is linear and independent of the base point. On each inhabited \(D\)-coset the solutions form a translate of the fixed kernel of the equation derivative on \(D\). Their images are affine with a fixed direction \(E\), the image of that kernel under the output derivative. A nonzero difference between two points of \(A\) determines its unordered pair uniquely. Thus every block on which \(E\) projects nontrivially uses the same pair in all inhabited cosets. Let \(h\) be the number of blocks on which \(E\) projects trivially. The original image size is at most \(2^{m-h}\) times the label count in these \(h\) blocks.

The \(h\)-block label is unique on each inhabited coset. On an effective complement of \(D\), feasibility is expressed by quadratic compatibility equations obtained by applying the annihilator of the image of the equation derivative to the original equation values. A linear right inverse to the equation derivative on its image, extended to the full equation-value space, gives a quadratic representative of the unique \(h\)-block label. The original effective pencil has zero common radical and contains both the compatibility polars and the representative output polars. We keep this full pencil for the rank and dimension estimates. It is enough to bound the effective label count \(I\) by \(45\cdot2^h\).

For \(h\le5\), \(I\le4^h\le32\cdot2^h\). Assume \(h\ge6\). A nonzero fixed binary covector in the generic row space gives a hyperplane of restricted rank six. Indeed, in the eight-dimensional symplectic quotient the restriction to the perpendicular hyperplane of a nonzero vector has rank six. The rank-six image bound on both affine cosets then gives \(I\le30\cdot2^h\).

With no such covector, use the rank-eight dimension theorem. At effective dimension fourteen or fifteen there is a binary common isotropic subspace of codimension five. The equations and map are affine on its 32 cosets. An affine subset of \(A^h\) has at most \(2^h\) points by affine independence of the four points of \(A\), giving \(I\le32\cdot2^h\). It remains to treat effective dimension \(n\le13\).

Let \(c\) be the dimension of the effective compatibility functions. If a compatibility equation has polar rank two and positive mean sign, its zero set consists of three affine cosets of its polar radical. The rank-eight pencil restricts to rank at most six on that radical. This follows by pivoting on the rank-two compatibility form plus an independent indeterminate times a generic full-pencil member: the first-order Schur-complement term is the restriction of that member to the radical. Thus the rank-six image bound on the three cosets gives \(I\le45\cdot2^h\).

In the remaining case every nonzero compatibility function has mean sign at most \(1/4\). A rank-\(2s\) binary quadratic has sign mean zero or \(\pm2^{-s}\), as seen by squaring the mean, summing over translations, and retaining only the linear character sum on the polar radical. A nonzero constant compatibility function is impossible because the feasible set is nonempty. Expanding the zero-set indicator over the compatibility space gives density
\[
 \delta\le2^{-c}\bigl(1+(2^c-1)/4\bigr).
\]
A visible fiber is specified by the compatibility equations and \(h\) additional quadratic conditions, one for each block: the indicator of its designated point on \(A\) is the restriction of an affine function. The same sign expansion for the fiber shows that its cardinality is a multiple of \(2^{n-c-h-4}\) whenever this power has nonnegative exponent, since every sign sum is a multiple of \(2^{n-4}\). In all cases a nonempty fiber has at least \(2^{n-c-h-4}\) points, using integrality if the exponent is negative. Thus when \(c\le3\),
\[
 I\le 2^{h+4}(1+(2^c-1)/4)=2^h(12+4\cdot2^c)\le44\cdot2^h .
\]
When \(c\ge4\), the feasible point count itself gives
\[
 I\le2^{13}\bigl(1/4+3/(4\cdot16)\bigr)=2432
     <45\cdot2^6\le45\cdot2^h.
\]
Restoring the factor \(2^{m-h}\) proves the image bound. A product of six AND graphs requires \(4^6=4096\) distinct labels, greater than \(45\cdot2^6=2880\), and the same inequality holds for every \(m\ge6\). Alternating ranks are even. ∎

#### Part V. Rank-eight quadratic projections with a positive rank-two pivot

Let \(A=\{(x,y,xy):x,y\in\mathbb F_2\}\). The effective space of a quadratic presentation of \(A^m\) is the quotient of its equation domain by the common radical of the equation polars. On an effective complement the feasible domain is defined by the compatibility quadratics, and its visible map is quadratic. Ordinary rank means the rank with independent indeterminates as polar pencil coefficients.

**Theorem.** Suppose that \(m\ge5\) and the ordinary rank is at most eight. If the effective compatibility space contains a rank-two quadratic of positive sign mean, the effective dimension is at most thirteen. If the compatibility space has dimension two, the effective dimension is at most twelve. There is no restriction on the number of auxiliary variables. Moreover, if any hyperplane of the effective domain has ordinary restricted rank at most six, there is no such presentation, with no hypothesis on the compatibility space.

We give the reduction and the rank-six structure facts used by the proof below. In particular the conclusion at dimension thirteen uses the binary contraction structure, not a finite search.

#### Effective coordinates, fiber counts and rank drops

On a splitting of the equation domain as an effective complement plus the common radical, the equation vector is \(q(x)+Lh\) for a linear map \(L\). The visible image of \(\ker L\) is a translation stabilizer of \(A^m\), and hence zero. Indeed the four points of \(A\) are affinely independent and a nonzero difference determines at most one unordered pair in \(A\). A linear right inverse of \(L\) on its image gives the claimed quadratic visible map on the effective complement, using the compatibility equations obtained by annihilating \(\operatorname{im}L\). Its polar coordinates and the compatibility polars belong to the effective pencil.

For an affine space of dimension \(N\), a quadratic of rank \(2s\) has normalized sign mean \(0\) or \(\pm 2^{-s}\). Squaring the sign sum reduces the inner sum to translations in the polar radical. The restriction there after subtracting the value at zero is linear; it either gives cancellation or all equal signs. In particular nonzero sign mean implies invariance along the polar radical. A positive rank-two quadratic is the indicator of one of the four cosets of that radical.

If \(c\) compatibility quadratics span the constraint space on an affine domain and the combined ordinary rank is at most \(2r\), fixing a visible point in each AND block uses \(m\) quadratic conditions: a point indicator on \(A\) is the restriction of an affine function. The expansion into signed sums shows that every nonempty visible fiber has cardinality at least \(2^{N-c-m-r}\). When this power of two is less than one the statement follows from nonemptiness. Thus, writing \(\delta\) for feasible density, the number of labels is at most \(2^{m+r+c}\delta\). In particular a single compatibility quadratic \(f\) gives at most \((1+\mathbb E(-1)^f)2^{m+r}\), and an affine domain with no compatibility equations gives at most \(2^{m+r}\).

If \(Q\) is a binary pencil element of rank \(2s\), perturb by a generic element as \(Q+tB\). Eliminating its nonsingular \(2s\)-block leaves \(tB|_{\operatorname{rad}Q}\) to first order in \(t\). Hence the rank bound on the restriction to the radical is smaller by \(2s\). Also, a fixed nonzero binary covector in the generic row space defines a hyperplane on which the rank decreases by two. On the symplectic quotient of the generic form, this hyperplane has a one-dimensional radical.

#### Rank-six ingredients

The rank-four image bound is \(5\cdot2^m\), and the rank-six image bound is \(15\cdot2^m\). These bounds apply to any quadratic map from an affine domain with quadratic compatibility equations, with image contained in \(A^m\), provided all their polars belong to the pencil of the stated rank. The local argument below applies the rank-four bound even when that pencil is larger than the span of the constrained coordinates.

We need the following rank-only structure statement for a six-ranked alternating pencil. If the common radical is zero and no nonzero fixed binary covector lies in the generic row space, the effective dimension is at most ten. At dimension ten, either all nonzero binary members have rank six or there is a binary common isotropic subspace \(J\) of dimension six. In the latter case, with \(V\) the four-dimensional quotient, there is a binary identification \(J=\bigwedge^2 V^*\) in which the cross block family consists of all contractions by \(v\in V\). For clarity, here is a proof of the structure statement, independent of any surjectivity assumption.

Extend the field to an algebraic closure and choose a rank-six pencil element \(Q\). Write the space as \(U+H\) with \(H=\operatorname{rad}Q\) and \(\dim U=6\). The Schur complement of \(Q+tB\) gives \(B|_H=0\) to first order and \(X^{\mathsf T}Q_U^{-1}X=0\) to second order, where \(X\) is the generic cross block from \(H\) to \(U^*\). Thus \(X\) has rank at most three, has zero common kernel, and its image is isotropic for the inverse symplectic form. The generic image has no nonzero fixed vector. Such a vector extended by zero on \(H\) would belong to the full generic row space. The fixed-row condition is given by the coefficients of the augmented minors and is a homogeneous linear system over \(\mathbb F_2\). A solution over the algebraic closure would imply a binary solution.

We use the primitive operator-space classifications of upper ranks two and three. Over the algebraic closure, after reducing the target to its collective image, primitive rank two has the alternating \(3\)-by-\(3\) form. Primitive rank three is of alternating kind or its transpose: the alternating kind is \(h\mapsto\varphi(v\wedge h)\) with four-dimensional domain and a linear surjection \(\varphi\) from its exterior square to the collective image. A reduced pencil is primitive when neither a domain hyperplane nor a one-dimensional target quotient decreases its generic rank. These are the classical classifications of Atkinson in the form presented in [De Seguins Pazzis, Local linear dependence seen through duality II, Theorems 5.5 and 5.8](https://arxiv.org/abs/1306.5722).

Here target quotients cannot lower the cross rank, since that requires a fixed vector in the generic image. A rank-one rectangular space consists of outer products. Two independent column directions force their row directions to be proportional, by the rank of the sum, and comparing with those two forces a common row line throughout. Thus rank one with no common kernel and no fixed generic image has domain dimension at most one. Rank two with the same properties has domain dimension at most three, either by restriction to a hyperplane of rank one or by its primitive classification. If the rank-three cross space loses rank on a hyperplane, this bounds the domain dimension by four. If primitive and of alternating kind, its domain dimension is four. In the remaining transposed primitive case the collective target has dimension four in \(U^*\), with two-dimensional annihilator \(R\subset U\). Over the function field, the selector kernel \(\ker X^{\mathsf T}\) contains \(R\) and projects onto the variable parameter line in \(U/R\). Since the cross rank already contributes six, the selector form vanishes on this kernel. The same holds after adding an independent multiple of \(Q\), so \(Q\) itself vanishes there. The variable lines span \(U/R\), forcing \(R\) into the radical of \(Q_U\), a contradiction. This proves \(\dim H\le4\).

In dimension ten, a primitive cross space must thus be of alternating kind on four-dimensional \(H\). Pull back \(Q_U^{-1}\) via \(\varphi\) to \(\bigwedge^2H\). The resulting four-linear form vanishes when any two arguments agree, by the wedge within one pair and isotropy on all \(v\wedge H\) between pairs. Hence it is a scalar volume form. If zero, the collective image is isotropic of dimension at most three and the generic image is fixed. Otherwise the volume pairing is nonsingular on \(\bigwedge^2H\), so \(\varphi\) is an isomorphism. Each nonzero cross parameter then gives rank six. A pencil element with cross block zero must vanish on the selector kernels for all \(v\) by the independent-parameter argument. Using \(Q_U^{-1}\) to identify those kernels with \(v\wedge H\), its selector form is another scalar volume pairing. Thus it is a multiple of \(Q\), and all nonzero binary members have rank six.

In the nonprimitive dimension-ten case let \(D\subset H\) be a hyperplane with cross rank two. The pencil on \(D\) is primitive, since a further domain restriction reducing rank would give a rank-one pencil with two-dimensional domain, and a target quotient cannot lower rank. It is thus \(h\mapsto v\wedge h\) from \(D\) to \(E=\bigwedge^2D\subset U^*\), with \(v\) varying over \(D\). The fixed space \(E\) is Lagrangian: in dimension three each pair of two-forms is in \(v\wedge D\) for a common \(v\), because their two support planes meet. Write \(U_0=\operatorname{ann}E\subset U\) and take \(h_0\) complementary to \(D\) in \(H\). By isotropy the cross value \(X(h_0)\) paired against \(E\) by \(Q_U^{-1}\) is proportional to \(v\) in volume coordinates, since it annihilates \(v\wedge D\). The scalar is fixed by linearity in the pencil coefficients: compare independent \(v\)'s, their sum and translates by the parameter kernel. It is nonzero, since otherwise the whole generic image equals \(E\). Choose coordinates on \(U_0\) so that the pairing with \(h_0\) is \(v\).

The selector form on \(U_0\) vanishes on \(\ker v\) because this is in the kernel of the rank-three cross transpose. Represent that alternating form by a vector \(w\) via the three-dimensional volume form. Then \(v\cdot w=0\) as a polynomial identity. The entries of \(w\) are linear in pencil coefficients, so comparison of coefficients makes \(w=Mv\) for a fixed alternating three-by-three matrix \(M\). Such an \(M\) is represented by one vector \(c\) through the three-dimensional volume form; hence the selector form on \(U_0\) is \(c^*\wedge v\). Since \(D\) is orthogonal to \(U_0+H\), the whole restriction to \(U_0+H\) is the simple wedge \((c^*+h_0^*)\wedge v\), where \(h_0^*\) is one on \(h_0\) and zero on \(U_0+D\). Its six-dimensional hyperplane \(J=\ker(c^*+h_0^*)\) is commonly isotropic.

The cross space on \(J\) has no common kernel and no fixed generic image, as before. Its rank is three, and no rank drop occurs on a domain hyperplane since this would bound the domain by four. Its collective image has dimension four, since dimension three would make the image fixed. Thus it is primitive, and the only applicable rank-three classification with domain dimension six and target dimension four is the transposed alternating type, with exterior-square map an isomorphism. It is therefore the contraction model on \(\bigwedge^2 V^*\) over the algebraic closure. To descend \(J\), any other commonly isotropic six-space with quotient image dimension \(d\) would meet \(J\) in dimension \(6-d\). Each form in this intersection annihilates the \(d\)-dimensional image, since all contraction parameters occur. It would have to satisfy \(6-d\le\binom{4-d}{2}\), impossible for \(1\le d\le4\). So \(J\) is unique and its reduced row-echelon coordinates are Frobenius-invariant, hence binary. To descend the identification, write \(W\) for the binary space of cross operators. The linear maps \(f:W\to V\) satisfying \(X(b)^{\mathsf T}f(b)=0\) form a one-dimensional space over the algebraic closure: after using one contraction identification any such map preserves every parameter line, hence is scalar. The coefficient equations on \(f\) are binary, so there is a nonzero binary solution and it is invertible. Pairing \(X(b)(h)\) with \(f(b')\) now identifies \(h\in J\) with an alternating form on \(W\); injectivity and equality of dimensions make this a binary isomorphism. This proves the asserted structure.

For reference, the rank-six image bound follows from that structure and the rank-four bound. Remove a common radical of the combined pencil. Along each inhabited coset, the image direction is fixed and every block with nonzero direction uses a fixed edge. Removing those active blocks costs at most a factor \(2\) per block and gives a quadratic representative by a linear right inverse, as in the effective reduction. Let \(h\) be the remaining number of blocks; \(h\le3\) is immediate. With a fixed generic binary row, the two hyperplane cosets each have rank at most four, for a total at most \(10\cdot2^h\). Otherwise the dimension is at most ten. For dimension at most nine, a positively biased rank-two constraint gives three rank-four affine domains, totaling \(15\cdot2^h\). Without one, all nonzero compatibility sign means are at most \(1/4\). With at most two equations the fiber bound is at most \(14\cdot2^h\); with at least three equations the mass is at most \(2^9(1/4+3/(4\cdot 2^3))=176\). At dimension ten in the primitive case all nonzero means are at most \(1/8\). In the contraction case an uninhabited selector gives a cap \(15\cdot2^h\) by affine images on the other selectors. If all selectors are inhabited, the derivative of a compatibility equation on a selector \(p\) is \(\lambda+p\wedge v\). For nonzero \(v\) it is zero on at most two selectors. For zero \(v\) it must be a nonzero constant derivative, since otherwise the equation would be constant on every inhabited selector and thus identically zero. This gives all nonzero means at most \(1/8\). With at most three equations the fiber bound is at most \(2^h(7+2^3)=15\cdot2^h\); with at least four the mass is at most \(2^{10}(1/8+7/(8\cdot2^4))=184\). Both mass bounds are at most \(15\cdot2^h\) for \(h\ge4\), proving the stated cap.

#### Bounding the effective dimension

A hyperplane of ordinary rank at most six excludes the presentation, since the two affine cosets give at most \(30\cdot2^m<4^m\). For a positive rank-two compatibility quadratic, take affine coordinates with \(q=ab\), and set \(H=\ker a\cap\ker b\) in the effective domain. Its three feasible cosets have ordinary restricted rank at most six. If that rank is at most four their combined cap is \(15\cdot2^m\). If it is six and the restricted generic row space contains a nonzero fixed binary covector, each coset splits in two rank-four domains, with combined cap \(30\cdot2^m\). Both cases are impossible.

We are left with rank six on \(H\), without a fixed binary row. Let \(K\) be the common radical of the restricted pencil on \(H\). The rank-only statement above gives \(\dim(H/K)\le10\). By pivoting out the generic rank-six block of the pencil on \(H\), the residual alternating form has rank at most two on the two selector directions and \(D=\operatorname{rad}(B|_H)\) over the parameter field. Its block on \(D\) is zero, hence the two selector rows crossed into \(D\) are proportional. Restrict them to \(K\). They now give a binary linear space of cross matrices of rank at most one. If these restrictions vanish, \(K\) is in the common radical of the full pencil, so \(K=0\). If they have a common column line, some fixed binary selector direction has zero cross row on \(K\). Another selector row is nonzero there by assumption. Proportionality then makes the chosen fixed selector row zero on all of \(D\), yielding an effective binary hyperplane containing \(H\) of restricted rank six. This was excluded. The outer-product argument in the rank-six proof leaves a common row line in \(K^*\). Its annihilator in \(K\) lies in the full common radical, so \(\dim K\le1\). Thus the effective dimension is \(\dim(H/K)+\dim K+2\le13\).

#### Improving the bound with two compatibility equations

Suppose that the compatibility space is spanned by \(q=ab\) and an independent quadratic \(f\), and that the effective dimension is thirteen. The preceding proof gives \(\dim(H/K)=10\) and \(\dim K=1\). The global fiber bound at rank at most eight and \(c=2\) forces feasible density at least \(2^{m-6}\); since \(m\ge5\), the density is at least \(1/2\). The three \(H\)-cosets with \(ab=0\) are the only feasible ones. If the polar rank of \(f|_H\) is zero, each feasible coset cuts down to an affine domain of rank at most six. The combined image cap is then \(24\cdot2^m<4^m\). If the polar rank of \(f|_H\) is at least four, on each \(H\)-coset its bias is at most \(1/4\), giving image cap \(3(1+1/4)2^{m+3}=30\cdot2^m<4^m\). Thus the polar rank is two. On the three \(H\)-cosets, the biases of \(f\) are among \(0,\pm1/2\). Their sum is at least one, because the global density is \((3+\sum\beta)/8\). There are either three positive biases or two positive biases and one zero bias.

The rank-six pencil on \(H/K\) cannot be of the constant-rank-six kind, since it includes the binary rank-two polar of \(f|_H\). Hence it has the contraction description. Lift its commonly isotropic six-space to \(J\subset H\), so \(\dim J=7\) and the selector quotient is \(V=H/J\) of dimension four. A rank-two form must have zero contraction parameter: a nonzero contraction has cross rank three and hence alternating rank at least six. In a positive-bias \(H\)-coset, \(f\) consequently descends to the selector and is constant along \(J\). There are exactly twelve selectors where it vanishes, since it has positive rank-two bias.

On one of these \(H\)-cosets consider the visible map. On every feasible \(J\)-coset its outputs are affine, so in each block its image has size at most two. For each scalar coordinate in a block, the derivative on \(J\) at selector \(p\) is of the form \(\lambda+p\wedge v\), with the wedge component pulled back by \(J\to J/K\). Because the output lies in \(A\), the three derivatives in one block have rank at most one at each of the twelve feasible selectors. Two such rows with distinct nonzero cross parameters \(v,w\) can be dependent only if one is zero or their sum is zero. Each of these three situations holds at at most two selectors, since the corresponding cross parameter is nonzero. This cannot account for twelve selectors. A row of nonzero cross parameter and a nonzero constant row can be dependent at at most four selectors, by the same argument. Two rows with the same nonzero cross parameter and distinct offsets can be dependent at at most four selectors, since dependence requires one row to vanish. Thus on all twelve selectors the rows in a block are either all constant, or all identical when nonzero as affine row functions, with the other rows identically zero.

It follows that each block has a fixed visible edge whenever it is active. For constant rows its nonzero image direction is fixed. In the other case its nonzero image direction is fixed by the set of scalar coordinates sharing the common derivative. A nonzero difference between two points of \(A\) specifies their edge uniquely. All selectors on which every block is active then contribute at most \(2^m\) labels together. At each other selector an inactive block is constant on that affine coset, so the image has at most \(2^{m-1}\) labels. Summing gives at most \(7\cdot2^m\) labels from the \(H\)-coset with positive bias. A zero-bias \(H\)-coset has at most \(2^{m+3}\) by the fiber bound. Across the three \(H\)-cosets the total is at most \(22\cdot2^m<4^m\). This excludes effective dimension thirteen in the two-equation case.

#### Part VI. Image bounds on the ten-dimensional contraction model

Let \(V\) be four-dimensional over \(\mathbb F_2\), let \(J=\bigwedge^2V^*\), and write a ten-dimensional affine domain as \(V\oplus J\). Consider quadratic compatibility equations and a quadratic map with feasible image in \(A^m\), where \(A=\{(x,y,xy):x,y\in\mathbb F_2\}\). Assume the combined ordinary polar rank is at most six, all polars vanish on \(J\times J\), and all cross maps on \(J\) are contractions by vectors of \(V\). Equivalently, every scalar derivative on \(J\) in the coset with selector \(p\in V\) is of the form
\[
 F(p)=\lambda+p\wedge v\in J^*=\bigwedge^2V
\]
with binary fixed \(\lambda,v\). We allow arbitrary constant and affine parts of the quadratics.

**Theorem.** For \(m=5\) the feasible image has at most \(320=10\cdot2^5\) labels. More generally, for any \(m\), if there are at least eleven inhabited selectors and a nonzero compatibility equation depending only on the selector, and if the compatibility derivative space on \(J\) has dimension at most one, the image has size at most \(7\cdot2^m\).

#### Bounding the selector count

An affine subset of \(A^m\) has at most \(2^m\) elements: the projection onto each block is affine, and each copy of \(A\) consists of four affinely independent points. Thus ten inhabited selectors immediately give the first result.

Assume there are at least eleven inhabited selectors. Let \(\mathcal C\) be the vector space of compatibility equations, and let \(\mathcal D\) be its image in the vector space of derivative functions \(F\), with \(d=\dim\mathcal D\). The kernel consists of compatibility quadratics depending only on the selector. Every nonzero member in the kernel must have a zero set of at least eleven points in \(V\). The sign mean of a quadratic with polar rank \(2s\) is zero or \(\pm2^{-s}\), by squaring the sign sum and summing over translations in its polar radical. A nonzero rank-four quadratic has at most ten zeros and a nonconstant affine function has eight zeros. Hence a nonzero equation in the kernel is positively biased, of rank two, with twelve zeros. In affine coordinates it is \(ab\): its sign sum is nonzero so it descends to the two-dimensional quotient by its radical, and equals one on just one of the four cosets.

The kernel has dimension at most one. Indeed, an independent pure selector quadratic cannot vanish on all twelve zeros of \(ab\): coefficient comparison on the three feasible \((a,b)\) values shows that the only degree-two functions vanishing there are multiples of \(ab\). If the independent quadratic has a nonzero quadratic part in the two remaining selector variables, that part is the same on the three \((a,b)\)-slices, so the quadratic is nonzero at least once in each of them. Otherwise it is affine on each slice, and is nonzero on at least two points of one slice. Either way the two constraints would give at most ten occupied selectors, a contradiction.

For \(d\ge2\), there are at most four selectors at which evaluation of \(\mathcal D\) has rank at most one. A nonzero derivative function has at most two zeros: if \(v\ne0\), the map \(p\mapsto p\wedge v\) has one-dimensional kernel, and if \(v=0\) the derivative function is a nonzero constant. For \(d\ge3\), every selector of evaluation rank at most one lies in the zeros of at least \(2^{d-1}-1\) nonzero derivative functions. Counting all zero incidences gives at most
\[
 \left\lfloor\frac{2(2^d-1)}{2^{d-1}-1}\right\rfloor\le4
\]
such selectors. If \(d=2\), there are three possible derivative zero lines. If fewer than three exist, their union has at most four points. Otherwise the cross parameters \(v_1,v_2,v_1+v_2\) are all nonzero. Write the first two offsets as \(\lambda_i=p_i\wedge v_i\). The existence of a zero line for their sum gives
\[
 (v_1+v_2)\wedge(\lambda_1+\lambda_2)=
 v_1\wedge v_2\wedge(p_1+p_2)=0 .
\]
Hence \(p_1+p_2\) lies in the span of \(v_1,v_2\), so the two lines meet. The sum line also passes through the intersection. The three lines thus cover at most four points.

For \(m=5\), a selector with evaluation rank at least two has feasible affine dimension at most four, hence image size at most sixteen. The other selectors have image size at most thirty-two. Summing the caps gives \(16\cdot16+4\cdot16=320\).

#### One derivative equation with a pure selector constraint

Suppose \(d=1\) and the kernel is nonzero. Write \(L\) for the nonzero member of \(\mathcal D\), with its lift to a compatibility equation. On an inhabited selector the direction of the feasible affine set in \(J\) is \(\ker L(p)\), even when \(L(p)=0\). For two coordinate derivative functions \(F,G\) from one visible block, the evaluated triple \((L,F,G)\) has rank at most two at every inhabited selector. Indeed, the image in that block is an affine subset of \(A\), so the restrictions of the coordinate derivatives to \(\ker L(p)\) span at most one dimension.

**Claim.** Three linearly independent affine derivative functions \(L,F,G\) of the specified wedge form cannot be pointwise dependent at eleven or more selectors. In their three-dimensional function span, pointwise dependence occurs exactly where one of the seven nonzero functions vanishes. Let \(e\) be the dimension of their cross parameter space.

If \(e\le1\), at most four functions have nonzero cross parameter, so there are at most eight such selectors. If \(e=3\) and eleven selectors are covered, at least six of the seven functions must have a zero line. Regard the offsets \(\lambda(v)\) as a linear map on their three-dimensional cross parameter space \(E\). The function \(v\mapsto v\wedge\lambda(v)\) is a vector-valued Boolean polynomial of degree at most two. It vanishes on zero and on each cross parameter with a line, thus at least seven of the eight points. A nonzero Boolean polynomial of degree at most two on three bits cannot be supported on one point, since the indicator of one point contains the degree-three monomial in its unique multilinear expression. Therefore all lines exist. In that case there is a fixed \(p_0\) with \(\lambda(v)=p_0\wedge v\) for every \(v\in E\). To see this, extend a basis \(v_i\) of \(E\) to a basis of \(V\) and choose \(p_i\) with \(\lambda(v_i)=p_i\wedge v_i\). Existence of lines for \(v_i+v_j\) gives \(p_i+p_j\in\langle v_i,v_j\rangle\). For each coordinate position, the relevant coefficients of all \(p_i\) with a different index consequently agree. These values define \(p_0\), and \(p_i-p_0\) is in \(\langle v_i\rangle\), as required. The union of the seven concurrent lines lies in the eight-point affine space \(p_0+E\), too small.

If \(e=2\), at least eleven covered selectors forces all six functions of nonzero cross parameter to have zero lines. Let the one nonzero function of cross parameter zero have constant offset \(\mu\ne0\). The two functions over each \(v\ne0\) have offsets differing by \(\mu\), hence \(\mu\in v\wedge V\) for each of the three nonzero \(v\) in the two-plane \(E\). In a basis extending \(v_1,v_2\) of \(E\), this puts \(\mu=v_1\wedge v_2\). Modulo the line \(\langle\mu\rangle\), the two zero lines over each \(v\) now give one affine coset of \(E\): the map \(p\mapsto p\wedge v\bmod\mu\) has kernel \(E\). The two images \((v_1\wedge V)/\langle\mu\rangle\) and \((v_2\wedge V)/\langle\mu\rangle\) intersect trivially. If the three zero cosets have representatives \(p_1,p_2,p_3\), the relation on offsets gives
\[
 (p_1+p_3)\wedge v_1=(p_2+p_3)\wedge v_2\bmod\mu .
\]
Both sides must vanish, so the three cosets coincide. Their union has four points, again a contradiction. This proves the claim.

It follows that the three coordinate derivative functions in each visible block, taken modulo the fixed line of functions generated by \(L\), span at most one dimension over \(\mathbb F_2\). Thus each visible block has one fixed output direction whenever its derivative on a feasible selector is nonzero. Since each nonzero difference of two points of \(A\) determines the unordered pair uniquely, a block uses the same edge whenever active. The selectors on which all blocks are active contribute at most \(2^m\) labels together. Each remaining selector contributes at most \(2^{m-1}\), because an inactive block is constant on that selector's feasible coset. There are at most twelve inhabited selectors by the pure selector constraint, giving total at most \(7\cdot2^m\).

The same conclusion for \(d=0\) and a pure selector constraint follows from the two-row version of the argument. Two independent derivative functions can be evaluated as dependent only on the union of the zero sets of the three nonzero linear combinations. Each zero set has at most two points. With at least eleven inhabited selectors this is impossible, so each block again has one fixed direction whenever active.

#### Zero or one derivative equation without a pure selector constraint

If \(d=0\) and the kernel is zero there are no compatibility equations. A visible fiber on the affine domain needs \(m\) quadratic point indicators, so by the sign expansion its size is at least \(2^{10-m-3}\) when nonempty. For any \(m\) where this bound is below one the lower bound is automatic. Therefore the image has at most \(2^{m+3}\) labels.

If \(d=1\) and the kernel is zero there is one compatibility equation \(q\). Its derivative on \(J\) is zero on at most two selectors, so its total sign mean is at most \(1/8\). As each visible fiber now also fixes the one constraint, the same count gives at most \((1+1/8)2^{m+3}=9\cdot2^m\) labels. Both cases finish the five-block bound.

#### Application to a five-AND presentation

Suppose a rank-eight presentation of \(A^5\) has a positively biased rank-two compatibility equation \(q\). Its zeros are the three affine cosets of the polar radical \(H\) of \(q\), and restriction to \(H\) has ordinary rank at most six by pivoting on \(q\), as in the preceding note. If its rank is at most four, the three image caps \(5\cdot2^5\) already suffice. If its rank is six with a fixed binary generic row, split each of those three cosets into two rank-four domains, which likewise gives \(30\cdot2^5\) labels in total.

Suppose the rank on \(H\) is six, with no fixed binary generic row, and its effective dimension is ten after removing its common radical \(K\). If \(K=0\), the local maps use these ten coordinates directly. The same local reduction works when \(K\ne0\) if the visible derivative along \(K\cap\ker L\) is zero on each of the three \(H\)-cosets, where \(L\) is the derivative of the compatibility equation vector along \(K\) on that coset. In that case the visible map descends to a quadratic map via a linear right inverse to \(L\), and its polar forms remain in the descended pencil.

For the contraction kind, the theorem gives local image at most 320. For the other kind from the rank-six structure theorem, every nonzero binary polar in the pencil has rank six. If no visible block has all four labels, the image size is at most \(3^5=243\). Otherwise pick the four indicator functions of the labels in a full block, say \(g_y\). For each \(y\) and each compatibility combination \(f\), the quadratic \(g_y+f\) is nonconstant on the feasible set, so its ambient sign mean is at most \(1/8\): if its polar is zero the nonconstant affine function has mean zero. On the feasible set, the average over \(y\) of the four sign means of \(g_y\) is \(1/2\), since just one indicator is one. Expand the feasibility indicator as the average of all compatibility signs. Dividing by the feasible density \(\delta\), the four conditional means are each at most \(1/(8\delta)\). Hence \(\delta\le1/4\) and the local affine domain of dimension ten contributes at most 256 labels. In all cases the three local images have size totaling at most \(960<4^5\). In particular this excludes effective dimension twelve whenever there is a positive rank-two compatibility quadratic whose polar radical has zero common radical for the restricted pencil, even with arbitrarily many other compatibility equations.

#### Appendix A. Ordinary rank eight for four independent AND gates

**Theorem.** Let \(V\) be any finite-dimensional binary vector space, let \(S_0\subseteq V\) be the common zero set of any finite system of Boolean quadratic equations, and let \(\pi\) be linear with
\[
 \pi(S_0)=\{(x,y,xy):x,y\in\mathbb F_2\}^4.
\]
The ordinary generic rank of the pencil of alternating polar forms of the defining quadratics is at least eight. The bound is sharp, with no limit on the number of auxiliary coordinates or effective compatibility equations.

Ordinary generic rank is rank over the rational function field in the pencil coefficients. The proof uses the cited classifications of low-rank matrix spaces and an exhaustive local image calculation with independent replays. The finite calculation is included in full in Part I. The dimension and contraction results are proved in Part II.

#### Assembly of the rank theorem

Let \(A=\{(x,y,xy):x,y\in\mathbb F_2\}\). Write the original source as \(V=T\oplus H\), where \(H\) is the common radical of all the defining polars. The equations at \(u+h\) take the form \(q(u)+Lh=0\) with \(L\) linear. The visible image of \(\ker L\) stabilizes \(A^4\) under translations. The four points of \(A\) are affinely independent, so each nonzero difference identifies one unordered pair and no nonzero translation can stabilize \(A\). Thus the visible image of \(\ker L\) is zero. The effective feasible domain \(S\subseteq T\) is defined by compatibility equations with values obtained by applying the annihilator of \(\operatorname{im}L\) to \(q\). A linear right inverse to \(L\) on its image, extended to the equation-value space, gives a quadratic visible map \(\Phi\) on \(T\) with \(\Phi(S)=A^4\). All these polar forms belong to the effective pencil.

Write \(n=\dim T\), \(c\) for the dimension of the compatibility equations, and \(\delta=|S|/2^n\). Suppose the ordinary rank is less than eight. Part I bounds the image of a rank-four pencil by \(5\cdot 2^4\), so the only remaining rank is six. The sign expansion proved in Part I shows that every nonempty visible fiber has size at least \(2^{n-c-7}\): there are \(c\) compatibility conditions and four affine point indicators, each composed with one visible block, and the half-rank is three. Summing over \(4^4\) distinct labels gives
\[
 \delta\ \ge\ 2^{1-c}.
\]
In particular \(c\ge2\), since a nonzero compatibility equation excludes at least one effective point.

Part II shows \(n\le10\). For \(n\le9\), surjectivity forces \(\delta\ge1/2\). If none of the nonzero compatibility equations has positive mean sign and polar rank two, each has mean sign at most \(1/4\). Expanding the indicator of \(S\) in the \(c\)-dimensional compatibility space yields
\[
 \delta\ \le\ 2^{-c}\bigl(1+(2^c-1)/4\bigr)\ \le\ 7/16 .
\]
This is incompatible with \(\delta\ge1/2\). Thus some compatibility equation has rank two and positive mean sign. Its zero set is the union of three affine cosets of its polar radical. By the first-order Schur argument in Part I the generic rank drops by at least two on that radical. The image on each coset is at most \(5\cdot16\); their union has at most \(240\) labels, short of \(256\). This excludes \(n\le9\).

If \(n=10\), Part II proves there is a binary six-dimensional commonly isotropic subspace \(J\), and the cross pencil on \(J\) consists of contractions of \(\bigwedge^2 (T/J)^*\) by its four-dimensional quotient. All sixteen \(J\)-cosets are inhabited by \(S\). For a compatibility quadratic \(f\), take its cross parameter \(v\in T/J\) under this description. On the selector coset \(x+J\), \(f\) is affine and its derivative on \(J\), after identifying \(J^*=\bigwedge^2(T/J)\), is \(\lambda+x\wedge v\) for a fixed \(\lambda\). If \(v\ne0\), the map \(x\mapsto x\wedge v\) has one-dimensional kernel, so the derivative is zero on at most two of the sixteen cosets. If \(v=0\) and the derivative is zero, \(f\) is constant on every coset, hence vanishes identically because each coset is inhabited. Thus a nonzero \(f\) has sign mean at most \(1/8\): an affine restriction of nonzero derivative has mean zero, and each of the at most two constant cosets contributes at most \(1/16\). Consequently
\[
 \tfrac14\ \le\ \delta\ \le\ 2^{-c}\bigl(1+(2^c-1)/8\bigr),
\]
where the lower bound follows from 256 visible labels. This inequality gives \(2^c\le7\), so \(c\le2\). But the upper bound multiplied by \(2^c\) is then strictly less than two, contradicting the fiber divisor bound \(2^c\delta\ge2\). This excludes \(n=10\) and proves the theorem.

For sharpness, use the four defining equations \(z_i+x_iy_i=0\) on twelve bits and project to all twelve bits. The generic alternating matrix has four disjoint nonsingular two-dimensional blocks on the pairs \(x_i,y_i\), and its rank is eight.

#### Part I. A rank-four image bound and four-AND rank-six exclusions

Work over \(\mathbb F_2\). Write \(A=\{(x,y,xy):x,y\in\mathbb F_2\}\). Let \(S\) be a simultaneous zero set of Boolean quadratics on an affine space, and let \(\Phi\) be a quadratic map whose image on \(S\) lies in \(A^m\). Include the polars of the constraints and all coordinates of \(\Phi\) in the combined pencil. Its ordinary rank is the rank of a generic linear combination over the rational function field in its coefficients.

**Theorem.** A combined pencil of ordinary rank at most four has \(|\Phi(S)|\le5\cdot2^m\). Consequently a Boolean quadratic system projecting linearly onto four independent AND gates has ordinary rank at least eight whenever its effective compatibility constraints contain a rank-two quadratic with positive sign mean. This allows arbitrarily many other compatibility constraints and auxiliary variables.

#### Preliminaries

On an \(n\)-dimensional affine domain a quadratic \(q\) of polar rank \(2s\) has sign mean \(\beta(q)=0\) or \(\pm2^{-s}\). Indeed, square the mean and use a translation by \(v\) for one summation variable. The inner linear character average vanishes unless \(v\) lies in the polar radical. On that radical, \(q(v)+q(0)\) is linear, so the remaining sum is zero or \(2^{n-2s}\) before normalizing by \(2^n\). In the nonzero case \(q(v+x)=q(x)\) for all \(v\) in the radical. In particular, a positively biased rank-two quadratic is the indicator of one of the four cosets of its polar radical and is a product of two affine bits.

If a quadratic system has \(d\) independent constraints and all combinations have polar rank at most \(2s\), expand its zero indicator as the mean of all sign functions. Every nonempty zero set has size at least \(2^{n-d-s}\). This follows by divisibility when the exponent is nonnegative and by integrality otherwise. A visible fiber on \(S\) requires one more constraint per visible block, since an indicator of a point of \(A\) is the restriction of an affine function on the three visible coordinates. In particular, if the constraint span has dimension \(c\) and has no positively biased nonzero function, \(|S|\le 2^{n-c}\) and \(|\Phi(S)|\le 2^{m+s}\).

An affine subset of \(A^m\) has at most \(2^m\) points. Indeed, the four points of \(A\) are affinely independent. Also, any nonzero difference between two points of \(A\) determines the unordered pair uniquely. Consequently, whenever affine images of several slices all have the same fixed direction, every visible block on which that direction is nonzero uses the same fixed pair in all inhabited slices.

More generally, let \(D\) be a subspace in the common radical of the combined pencil. Along \(D\), the constraints and the output have fixed linear derivatives, independent of the base point. In a feasible \(D\)-coset the feasible points are an affine translate of the kernel of the constraint derivative. Hence all inhabited cosets have visible images with one fixed direction \(E\). If \(h\) of the \(m\) blocks have zero projection of \(E\) and at most \(N\) cosets are inhabited, the number of visible values is at most
\[
  2^{m-h}\min(N,4^h).
\]
For the inactive blocks, membership in \(A^h\) and the constancy on each coset give the two bounds in the minimum.

A rank-two pencil either has a common linear factor in its nonzero alternating forms or is supported on a fixed three-dimensional covector space. Indeed, each nonzero polar is a decomposable alternating product. Its support plane meets the support plane of every other polar, because two disjoint supports give a sum of rank four. If two distinct planes intersect in a line, and a third omits that line, then the three lie in the same three-space. A fourth plane outside that three-space could meet the first two only in their common line and would miss the third. In the common-factor case the two cosets of the annihilator hyperplane are affine domains for all equations and the output, so \(|\Phi(S)|\le 2^{m+1}\). In the three-space case the common radical has codimension at most three, and the preceding bound with \(N=8\) gives the same result. A rank-zero pencil gives \(|\Phi(S)|\le 2^m\).

Two elementary rank facts will be used. First, if the pencil contains a polar \(M\) of rank \(2d\), its restriction to the radical of \(M\) has ordinary rank at most \(R-2d\), where \(R\) is the full ordinary rank. Take a generic pencil element \(B\) and form \(M+tB\) with independent \(t\). Pivot on the nonsingular principal block of \(M\). The first-order term of the Schur complement is \(tB\) restricted to the radical. Any nonzero minor there gives a corresponding nonzero leading term. Second, if \(W\) is commonly isotropic and \(V=U\oplus W\), let \(X:W\to U^*\) be the generic cross block. Its rank is at most \(R/2\), since \(d\) independent cross-pairings yield an alternating nonsingular principal block of size \(2d\). If a fixed subspace \(W_0\subset W\) maps into a fixed \(d\)-space \(D_0\subset U^*\) and the generic image of \(W_0\) spans \(D_0\), then the restriction to \(\operatorname{ann}(D_0)\oplus W\) has rank at most \(R-2d\). Indeed \(W_0\) is in the radical of the restriction and its independent cross-pairings with the omitted \(d\) directions add \(2d\) to the rank.

We use the classification of binary linear spaces of rectangular matrices of upper rank two. Its alternatives are fixed image dimension at most two, fixed common kernel codimension at most two, a compression \(X=e\otimes\alpha+f\otimes\ell\) with \(e,\ell\) fixed, or a reduced exceptional space supported on three rows and three columns. Of the primitive exceptions, only the full alternating \(3\times3\) space has generic rank at most two. In a primitive subspace of the trace-zero triangular exception, the diagonal parameters \(a,b\) are independent and the generic determinant is \(ab(a+b)\). The other two nonalternating exceptions have nonzero generic determinants, directly from the displayed matrices in the source. For rank-one matrix spaces the elementary alternatives are fixed image line or fixed functional line. For that assertion, two rank-one matrices with independent image lines must have the same row line, as otherwise their sum has rank two. Comparing any other matrix with those two forces this row line throughout. [De Séguins Pazzis, Theorem 3.5 and Notation 1](https://arxiv.org/abs/1405.1575)

#### A positively biased rank-four constraint

Let \(q\) have rank four and positive sign mean. Its radical \(H\) is commonly isotropic by the rank drop, and \(q\) descends to the four-dimensional complement \(U\). It has ten zero values there. With \(M=B_q\), the Schur complement in \(M+tB\) vanishes. Its quadratic term in \(t\) is \(X^{\mathsf T}M^{-1}X\), where \(X:H\to U^*\) is the generic cross block and \(M^{-1}\) is restricted to \(U^*\). Thus the generic cross image is symplectically isotropic and has dimension at most two.

When the dimension of the cross domain is at most two, the common-kernel alternative below is immediate. In the other cases the rectangular classification gives either a fixed proper span \(I\subset U^*\) of all cross images or a common kernel of codimension at most two in \(H\). In the exceptional cases the common image has dimension at most three. In the compression case, use \(H_0=\ker\ell\). If \(X(H_0)\) is generically zero, this is a common kernel of codimension one. Otherwise \(e\) belongs to the generic cross image. Isotropy puts the whole generic image, and hence all coefficient images, in the fixed symplectic orthogonal hyperplane of \(e\). This proves the two alternatives. The common-kernel case has a common polar radical of codimension at most six. There are at most \(40\) inhabited cosets, since \(q\) has zero fraction \(5/8\). The fixed-direction bound gives at most \(5\cdot2^m\).

If \(\dim I=3\), the induced symplectic form on \(I\) has a one-dimensional radical line. Modulo that line the cross matrices have rank at most one. Their images cannot all be in a fixed line, since the full images span \(I\). Hence there is a fixed hyperplane in \(H\) whose generic image lies in the radical line. Either it is a common kernel or its image is generically the entire radical line. In the latter case the second rank fact gives a hyperplane restriction of rank at most two. Its two affine cosets have combined image at most \(2\cdot2^{m+1}\).

If \(\dim I\le2\), put \(F=\operatorname{ann}(I)\subset U\). If \(\dim F=2\) and \(F\) is symplectic, \(I\) is also symplectic for \(M^{-1}\). The generic cross rank is then at most one, so either \(\dim I\le1\) or there is a common kernel of codimension one. Otherwise \(F\) contains a two-dimensional isotropic subspace for \(q\). Write \(P\) for such a subspace. On each of the four \(P\)-cosets in \(U\), \(q\) is affine. The number of feasible selector points is therefore \(0,2,\) or \(4\) before any other constraints. Two points lift to one affine domain with zero restricted pencil, while four points lift to an affine domain of rank at most two, since all cross terms from \(P\) to \(H\) vanish. The image bound in either case is at most \(2^m\) times half the selector count. Summing over the ten selector points gives \(5\cdot2^m\).

#### A positively biased rank-two constraint

Choose affine coordinates \(a,b\) with \(q=ab\) and let \(H\) be its radical. The restricted pencil on \(H\) has rank at most two. If it has a common covector factor there, choose a commonly isotropic \(W\subseteq H\) of codimension one in \(H\). If the restriction is zero, use \(W=H\). Thus the dimension of a complement \(U\) to \(W\) is at most three. With cross block \(X:W\to U^*\), apply the second rank fact and the rectangular classification. If \(\dim W\le 2\), whole polar support has dimension at most five and no classification is needed.

If the cross images have proper span in \(U^*\), a nonzero direction \(u\in U\) crosses trivially with \(W\). When \(\dim U=3\), the six \(q=0\) selector points contain at least two disjoint \(u\)-lines. To see this, a direction with nonzero \((a,b)\)-component occurs between two of the three allowed pairs, each with two values of the third coordinate. A direction with zero \((a,b)\)-component occurs at each allowed pair. Their lifts and the remaining single selector lifts are at most four affine domains with zero pencil. When \(\dim U=2\) there are just three selectors, which also gives the required bound. A common cross kernel of codimension at most two gives whole common polar support of dimension at most five. At most \(24\) cosets are inhabited since \(q\) has zero fraction \(3/4\). The fixed-direction bound gives \(4\cdot2^m\). In a compression \(X=e\otimes\alpha+f\otimes\ell\), either \(\ker\ell\) is common cross kernel or its generic image spans the line of \(e\). The latter gives a hyperplane restriction of rank at most two and image at most \(4\cdot2^m\). The same arguments cover cross rank at most one by the rank-one alternatives. In the remaining case the reduced cross pencil is the alternating \(3\times3\) space and whole common polar support has dimension at most six. Any invertible change on the three selector coordinates preserves this normal form by a matching change on the three free coordinates, using congruence of alternating matrices. Therefore we may keep \(q=ab\).

It remains to consider the case where the pencil on \(H\) has no common factor. Its support is then a fixed three-space, and its restriction on a three-dimensional complement of the common radical \(J\subset H\) is the full alternating pencil. Work over the parameter field and denote by \(k=(k_1,k_2,k_3)\) the generic kernel vector on this complement. Its components are independent linear forms in the parameters. Pivoting the rank-two block on this complement leaves rank at most two, so the cross rows from \(a,b\) into the remaining radical \(\langle k\rangle+J\) have joint rank at most one.

If the cross rows on \(J\) vanish altogether, the full common polar support has dimension at most five. If their images on \(J\) span a fixed line in the selector dual space, there is one fixed nonzero selector direction whose cross row vanishes on \(J\). The joint rank-one property and the other nonzero row on \(J\) force that direction to pair trivially with \(\langle k\rangle+J\). The hyperplane adding only this selector direction to \(H\) has rank at most two. The remaining possibility by the rank-one classification gives a common kernel of codimension one in \(J\). Remove that common radical temporarily. Write \(t\) for the one remaining coordinate from \(J\), so the effective support has dimension six. Write \(l_1,l_2\) for the two cross coefficients with \(t\) and \(R_1,R_2\) for the cross rows with the three-space. The coefficient image on \(J\) spans the full selector dual plane, so \(l_1,l_2\) are independent. The generic rank-one conclusion says
\[
 l_2(R_1 k)+l_1(R_2 k)=0.
\]
In the polynomial ring, the two independent linear forms are coprime. It follows that \(R_i k=l_i d\) for a single homogeneous linear form \(d\).

If \(d\) lies in the span of \(k_i\), a linear change of \(t\) by a function on the three-space makes \(R_i k=0\). Any row with linear entries satisfying this identity has the form \(k^{\mathsf T}C\) for a constant alternating \(3\times 3\) matrix \(C\), by comparison of monomials in the independent \(k_i\) and the other parameter coordinates. Such a row is also the pairing of a fixed three-space vector with the generic alternating form on that three-space. Thus adding a fixed three-space vector to each selector direction kills both rows. The full pencil is supported on two disjoint alternating three-spaces, with \(q=ab\) in the first.

Otherwise evaluation modulo \((k_1,k_2,k_3)\) shows that \(l_i\) are in the span of the \(k_i\). Choose the three-space basis with \(k_1=l_1,k_2=l_2\). Denote its coordinates by \(x,y,z\). Subtracting \(d\) times the first and second coordinate rows, respectively, reduces \(R_i k=l_i d\) to the zero identity just handled. After the same fixed adjustments, the remaining pencil is generated by the polars of
\[
 ab,\qquad yz+at,\qquad zx+bt,\qquad xy,\qquad ax+by.
\]
Thus every case still to be bounded is supported on one of three explicit six-coordinate models: alternating cross, disjoint alternating three-spaces, and the displayed mixed model.

#### Output bounds in six-coordinate support

Split off a common polar radical \(D\), retaining six coordinates and equations with \(q=ab\) among them. Let \(L\) be the fixed constraint derivative along \(D\). Applying the annihilator of \(\operatorname{im} L\) to the constraints gives effective compatibility on the six coordinates, including \(q\). Choosing a linear right inverse for \(L\) on its image and extending it linearly gives a quadratic representative of the output on each inhabited \(D\)-coset. Its polars are linear combinations of the original polars, so remain in the stated model. Directions along \(D\) act through the fixed derivative of \(\Phi\) on \(\ker L\). The fixed-direction bound with \(N=48\) gives \(|\Phi(S)|\le 5\cdot2^m\) except possibly when exactly three blocks are inactive. Only these three blocks then need consideration, since the other blocks each use a fixed pair.

Suppose there is another independent effective compatibility equation \(f\) in addition to \(q\). Its restriction to the three allowed \((a,b)\)-cosets has the same quadratic part in the four free variables on each. If that polar is nonzero, \(f=1\) on at least four points of each coset by the sign formula. Otherwise its restrictions are affine. If every restriction vanished identically, coefficient comparison at the three \((a,b)\)-points gives \(f\in\langle ab\rangle\). Thus at least one restriction is a nonzero affine function, and excludes at least eight points. In either case at most \(40\) feasible six-coordinate points remain. This suffices for the three inactive blocks.

When only \(q=ab\) is imposed, the three-block map is defined on the entire 48-point set. For such a domain, a single output block induces a partition of those points by its labels in \(A\). A common refinement of any three single-block partitions with at least two of them having at most three cells, or any one having at most two, has at most 36 cells. It suffices to bound refinements of two distinct four-cell partitions and one partition of three or four cells. Repeating a four-cell partition gives at most 16 cells.

The following exhaustive finite lemma checks the three six-coordinate cases. It works directly with Boolean functions on the 48 feasible inputs and verifies the count rather than sampling partitions. A scalar function from the model is a linear combination of the listed quadratics and all affine polynomials. Represent its truth table by a mask. For a block with coordinate truth tables \(x,y,z\), the condition of being in \(A\) is exactly \(z=x\mathbin{\&}y\). Thus to list all its partitions, it suffices to take each pair \(x,y\) in the scalar function space for which \(x\mathbin{\&}y\) also lies there. The cells corresponding to input pairs \(11,10,01,00\) are respectively \(z,x+z,y+z,1+x+y+z\), with addition as XOR. The common refinement is given by nonempty intersections of cells. The table records all four-cell partitions and the number of triples exceeding 40 cells after omitting repetitions and using the product bound above.

| Six-coordinate pencil | Four-cell partitions | Refinements exceeding 40 cells |
| --- | ---: | ---: |
| Alternating cross | 185 | 0 |
| Disjoint alternating three-spaces | 170 | 0 |
| Mixed | 2 | 0 |

Here is a standalone verification of every entry. Integers in each mask use the increasing binary order of the source vectors, with coordinates indexed from zero. The names \((a,b,t,x,y,z)\) are used for the six coordinates; in the alternating cross case \((a,b,t)\) is the selector triple.
```python
from itertools import combinations, combinations_with_replacement

inputs = [v for v in range(64) if v & 3 != 3]
whole = (1 << len(inputs)) - 1
variables = [
    sum(((v >> j) & 1) << i for i, v in enumerate(inputs))
    for j in range(6)
]
a, b, t, x, y, z = variables

models = [
    (
        (a & b, a & t, b & t,
         (a & y) ^ (b & x), (a & z) ^ (t & x), (b & z) ^ (t & y)),
        185,
    ),
    ((a & b, a & t, b & t, x & y, x & z, y & z), 170),
    ((a & b, (y & z) ^ (a & t), (z & x) ^ (b & t),
      x & y, (a & x) ^ (b & y)), 2),
]

for quadratics, expected_four in models:
    space = {0}
    for generator in [whole, *variables, *quadratics]:
        space |= {mask ^ generator for mask in space}

    partitions = set()
    for left, right in combinations_with_replacement(sorted(space), 2):
        product = left & right
        if product not in space:
            continue
        cells = (product, left ^ product, right ^ product,
                 whole ^ left ^ right ^ product)
        partition = tuple(sorted(cell for cell in cells if cell))
        if len(partition) >= 3:
            partitions.add(partition)
    four = sorted(partition for partition in partitions if len(partition) == 4)
    assert len(four) == expected_four

    for left, right in combinations(four, 2):
        joined = tuple(a & b for a in left for b in right if a & b)
        if len(joined) * 4 <= 40:
            continue
        for third in partitions:
            if len(joined) * len(third) <= 40:
                continue
            assert sum(bool(a & b) for a in joined for b in third) <= 40
    print(expected_four)

```

Thus the three inactive blocks have at most 40 outputs, giving the general \(5\cdot2^m\) bound. The case with no positively biased constraint was already covered by sign counting.

#### Application to the original projected AND problem

For a system of quadratic equations with linear projection onto \(A^m\), decompose the original source into an effective complement and the common radical \(D\) of the original equation polars. The equations have the form \(q(u)+Lw=0\), with \(w\in D\) and \(L\) linear. The visible image of \(\ker L\) stabilizes \(A^m\) by translation, so is zero by affine independence of \(A\). Each feasible complement coordinate therefore has a unique visible label. Applying a linear right inverse of \(L\) gives a quadratic representative map for that label, with its polars and the effective compatibility polars all in the restricted original pencil.

Now assume \(m=4\) and ordinary rank at most six. If a positively biased rank-two compatibility quadratic exists, its zero set is three cosets of its polar radical. On each coset the rank drops by two, so the rank-four image bound applies to the restricted constraints and visible map. Their union has at most \(3\cdot5\cdot16=240\) values, below the required 256. This proves the ordinary rank bound eight in the stated regime. In particular it applies to either normal form \((ab,uv)\) or \((ab,uv+aw)\), since both contain \(ab\).

#### Part II. A ten-dimensional reduction for ordinary rank six

Work over \(\mathbb F_2\), and let \(A=\{(x,y,xy):x,y\in\mathbb F_2\}\). A quadratic presentation of \(A^4\) means a common zero set of binary quadratics whose linear projection is exactly \(A^4\). Its polar pencil is the linear space of alternating forms obtained from the defining quadratics. Ordinary rank is the rank of a generic pencil matrix over the rational function field in its coefficients. Effective dimension is the codimension of the common radical of the pencil.

**Theorem.** Every quadratic presentation of \(A^4\) of ordinary rank six has effective dimension at most ten. Consequently, every such presentation of effective dimension at least eleven has ordinary rank at least eight. There is no bound on the number of defining equations or auxiliary coordinates.

**Proof.** We first give the two ingredients used to connect the quadratic presentation to an alternating pencil.

Choose a complement to the common radical. In these effective coordinates \(x\), the original equation vector has the form \(q(x)+Lh\), where \(h\) ranges through the common radical and \(L\) is linear. Write \(S\) for the set of \(x\) for which \(q(x)\) belongs to the image of \(L\). The image of \(\ker L\) under visible projection is a translation stabilizer of \(A^4\), hence zero. In fact the four elements of \(A\) are affinely independent, so the difference of two distinct points determines the unordered pair uniquely. A linear right inverse of \(L\) on its image, extended to the equation-value space, therefore defines a quadratic map \(\Phi\) from the complement with \(\Phi(S)=A^4\). The polars of its coordinate functions and of the compatibility equations defining \(S\) belong to the effective pencil.

The second ingredient is that a binary hyperplane on which the effective pencil has ordinary rank at most four excludes rank six for any presentation of \(A^4\). We give the image bound underlying this step. Let \(S'\) be a common zero set of quadratics on an affine \(N\)-space, let \(\Psi(S')\subseteq A^m\), and suppose the combined polar pencil of the equations and quadratic map has ordinary rank at most \(2r\). A visible fiber uses one more quadratic equality per block: compose \(\Psi\) with the affine function that restricts on \(A\) to the desired point indicator. If \(c\) is the dimension of the equations, each nonempty fiber has size at least \(2^{N-c-m-r}\). To see this, a quadratic of polar rank \(2s\) has sign sum \(0\) or \(\pm2^{N-s}\), by squaring the sum and summing first over translations. Only the polar radical survives, where the normalized quadratic is linear. Expanding the indicators of \(c+m\) equations then gives divisibility by \(2^{N-c-m-r}\) when that exponent is nonnegative. For a negative exponent the same expression is a lower bound.

A combined rank-two pencil has image size at most \(2^{m+1}\), even with compatibility equations. Its nonzero polar supports are pairwise intersecting two-dimensional covector spaces. They either share a fixed line, or lie in a fixed three-dimensional space. Indeed, if two supports meet in a line omitted by a third, the third is spanned by its intersections with both, and any further support outside their three-space could meet both first supports only in the omitted line. In the common-line case, restrict to its two affine level sets. The equations and outputs are affine on each, and an affine subset of \(A^m\) has size at most \(2^m\). In the fixed-three-space case, the annihilator of that space is in the common radical. On each inhabited coset the visible affine image has the same direction \(E\), since both the compatibility and output derivatives along the common radical are fixed. Each block with nonzero projection of \(E\) must use the same edge of \(A\) on every inhabited coset, by uniqueness of the difference. If \(j\) blocks have zero projection of \(E\), at most \(2^{m-j}\min(8,4^j)\le 2^{m+1}\) labels are possible.

A combined rank-four pencil has image size at most \(7\cdot2^m\). If all nonzero compatibility equations have nonpositive sign mean, its feasible density is at most \(2^{-c}\), so the fiber lower bound gives at most \(2^{m+2}\). A positive-mean rank-two compatibility equation has three feasible cosets of its polar radical. Restriction to that radical lowers ordinary rank by at least two by the Schur complement calculation given below. The rank-two bound on each coset gives at most \(3\cdot2^{m+1}\). There remains a positive-mean rank-four compatibility equation with polar \(M\). Its radical \(J\) is isotropic for the combined pencil by the same calculation. The cross matrix from \(J\) into the dual of a four-dimensional complement has generic isotropic image for the inverse form of \(M\), so has ordinary rank at most two. The binary upper-rank-two classification shows that either its collective image is proper or its common kernel has codimension at most two. To check this consequence, the compression spaces either already have one of those properties, or have matrices of form \(e\otimes\alpha+f\otimes\ell\) with \(e,\ell\) fixed. The latter case has common kernel of codimension at most one if every \(\alpha\) is a multiple of \(\ell\). Otherwise the generic image contains \(e\), so isotropy puts all images in the fixed hyperplane perpendicular to \(e\). The exceptional spaces all have collective image of dimension at most three. Rank one follows from the elementary outer-product criterion, and a domain of dimension at most two already gives the kernel case. [De Séguins Pazzis, Theorem 3.5](https://arxiv.org/abs/1405.1575)

In the proper image case, some nonzero complement direction is orthogonal to all cross pairings. The positive-mean rank-four compatibility equation has ten zero points on this four-dimensional complement. For any nonzero direction \(v\), six of these points are paired with another zero in direction \(v\): expand the two zero indicators and use that the derivative is a nonconstant affine function. The zeros therefore partition into three such affine lines and four singletons. On their seven lifts the polars all vanish, giving the bound \(7\cdot2^m\). In the common-kernel case that kernel lies in the common radical of the full pencil and has codimension at most six. At most \(40\) of its cosets satisfy the rank-four compatibility equation, whose zero fraction is \(5/8\). The fixed-direction count used in the rank-two case gives \(2^{m-j}\min(40,4^j)\le 5\cdot 2^m\). Applying the rank-four bound on the two cosets of a binary hyperplane gives at most \(14\cdot2^4=224\) labels, less than \(256\). Applying it on the whole source also excludes ordinary rank at most four.

We now prove the dimension bound for rank six. The operator-space argument uses a zero common radical and the absence of a nonzero fixed binary covector in the generic row space. These conditions will also suffice for the matrix-structure statements used in Part III. Extend scalars to an algebraic closure \(k\) of \(\mathbb F_2\) and pick a rank-six matrix \(Q\) from the pencil, possible over the infinite field \(k\). Write the effective space as \(U\oplus H\), with \(H=\operatorname{rad}(Q)\) and \(\dim U=6\). For an independent generic matrix \(B\) the Schur complement of the nonsingular \(U\)-block in \(Q+tB\) must vanish, since the rank is at most six. Its coefficient of \(t\) is \(B|_H\), so \(H\) is isotropic for the full pencil. For the generic cross map \(X\colon H\to U^*\) its coefficient of \(t^2\) is \(X^{\mathsf T}Q_U^{-1}X\). Consequently the image of \(X\) is isotropic in the symplectic six-space \(U^*\), and \(\operatorname{rank}X\le 3\). The common kernel of the cross maps is zero because a vector in that kernel would lie in the common radical of the effective pencil.

No nonzero fixed \(k\)-vector belongs to the image of the generic \(X\). Indeed, its extension by zero on \(H\) would belong to the generic row space of \(B\): the rows obtained by pairing vectors of \(H\) with \(B\) give exactly the cross image. The condition that a fixed covector lies in the generic full row space is specified by augmenting the generic binary-coefficient matrix by a row and requiring all seven-row minors to vanish. Coefficient comparison in the generic parameters gives homogeneous linear equations over \(\mathbb F_2\) on the fixed row. Existence of a nonzero solution over \(k\) therefore implies a nonzero binary solution. Its kernel is a binary hyperplane containing the generic radical of \(B\), so has restricted rank four. To see the rank drop, pass to the symplectic quotient of \(B\). The hyperplane becomes the orthogonal hyperplane of a nonzero vector, and its restricted radical has dimension one. This contradicts the image bound.

We use two facts about operator spaces over \(k\). A reduced space has zero common kernel and collective image equal to its target. A reduced space is primitive when its upper rank drops neither by restricting its domain to a hyperplane nor by quotienting its target by a line. For the upper-rank-two primitive classification, the largest field size avoids the exceptional binary spaces, and the sole primitive type is the three-dimensional alternating matrix space on a three-dimensional domain. For upper rank three over \(k\), the primitive space or its transpose has the form \(h\mapsto\varphi(v\wedge h)\), where \(v\) varies through a four-dimensional space and \(\varphi\) is a fixed surjection from its second exterior power to the target. [De Séguins Pazzis, Local linear dependence seen through duality II, Theorems 5.5 and 5.8](https://arxiv.org/abs/1306.5722)

Consider first any generic rectangular pencil of rank at most two with zero common kernel and no nonzero fixed vector in its generic image. Reducing the target to the collective image preserves both properties. Rank one forces domain dimension at most one: two nonzero rank-one matrices of incompatible row and column directions would sum to rank two, so either there is a fixed image line or all matrices vanish on one fixed hyperplane. If rank two drops upon restricting to a hyperplane, the restricted pencil still has no common kernel and no fixed generic image, so that hyperplane has dimension at most one. If no such drop occurs, quotient by a fixed target line also cannot lower generic rank, by the condition on fixed vectors. The rank-two primitive classification gives domain dimension three. Thus in all cases the domain has dimension at most three.

It follows that when \(\operatorname{rank}X\le 2\), \(\dim H\le 3\), and when \(\operatorname{rank}X=3\) drops on a domain hyperplane, \(\dim H\le4\). Otherwise, reduce the target to the collective image of the cross maps. The resulting rank-three pencil is primitive, so Atkinson's classification applies. If it is of alternating kind, its domain has dimension four. In the transpose case the reduced target has dimension four. Its fixed annihilator \(R_0\subset U\) has dimension two. The generic selector kernel \(\ker(X^{\mathsf T})\) contains \(R_0\), and modulo \(R_0\) is the line of the generic operator's parameter \(v\) in the four-dimensional source of the alternating-kind transpose. Indeed the generic rank is three and the alternating map kills \(v\). These generic lines span \(U/R_0\).

In the transpose case, the cross rank is three, so it already contributes six to the full rank. The selector block of \(B\) must vanish on \(\ker(X^{\mathsf T})\). To check this, pair three independent selector directions with three directions of \(H\) and eliminate that alternating principal block. The selector directions in \(\ker(X^{\mathsf T})\) are orthogonal to the pivot directions in \(H\), so elimination preserves their mutual pairings. Now add an independent multiple of \(Q\) to \(B\). The cross map is unchanged, so \(Q_U\) must itself vanish on \(\ker(X^{\mathsf T})\). Each element of \(R_0\) then pairs trivially with \(R_0\) and the generic line modulo \(R_0\). Since those lines span the quotient, this would give a nonzero radical for the nonsingular \(Q_U\). Thus the transpose case is impossible. We have proved \(\dim H\le4\) and the effective dimension bound \(\dim U+\dim H\le10\).

#### Structure at effective dimension ten

**Theorem.** In any ordinary-rank-six quadratic presentation of \(A^4\) with effective dimension ten, there is a unique binary six-dimensional subspace \(J\) isotropic for all pencil forms. If \(V\) denotes the four-dimensional quotient, there is a binary identification \(J=\bigwedge^2 V^*\) under which the space of cross maps consists of all contractions by \(v\in V\). All sixteen binary \(J\)-cosets are inhabited. Their visible images partition \(A^4\) into sixteen Cartesian products of four two-point edges.

**Proof.** Keep \(Q,U,H,X,k\) from the first theorem. Now \(\dim H=4\). If \(X\) is primitive, the preceding proof shows it has alternating kind. Thus \(X(v)(h)=\varphi(v\wedge h)\) for a linear map \(\varphi\) from \(\bigwedge^2 H\) to \(U^*\). Pull back the inverse form \(Q_U^{-1}\) under \(\varphi\). Its value on \((v\wedge h,v\wedge k_1)\) is zero by isotropy. The multilinear four-slot form
\[
 (a,b,c,d)\ \longmapsto\ Q_U^{-1}\bigl(\varphi(a\wedge b),\varphi(c\wedge d)\bigr)
\]
is therefore alternating: it vanishes when two adjacent slots in a pair agree by the wedge, and when one slot from each pair agrees by the stated isotropy. It is a scalar times the four-dimensional volume form. If that scalar is zero, the collective cross image is isotropic, with dimension at most three. Generic rank three would then make its generic image fixed, which has already been excluded. Otherwise the volume pairing is nondegenerate on \(\bigwedge^2 H\), as is seen by pairing complementary two-subsets of a basis, so \(\varphi\) is an isomorphism.

For any nonzero \(v\), wedge with \(v\) now has rank three, giving rank six of the full alternating matrix by its cross block. If a pencil element has zero cross block, its \(U\)-block vanishes on every selector kernel of \(X(v)^{\mathsf T}\), by adding an independent multiple of that pencil element to the generic form. The symplectic identification \(Q_U^{-1}\) takes the Lagrangian cross image to its annihilator in \(U\). Therefore, after transport to \(\bigwedge^2 H\), the \(U\)-block of such a pencil element again gives an alternating four-slot form by the same argument. It is a scalar multiple of the volume pairing and hence of \(Q_U\) after transporting back. We conclude that every nonzero full pencil matrix over \(k\) has rank six.

This constant rank conclusion contradicts the existence of the presentation. Let \(c\) be the dimension of the effective compatibility equations and \(\delta\) the feasible density. For one fixed visible block, let \(f_y\) be its four quadratic point indicators, obtained from affine functions on \(A\) as before. For every \(y\) and compatibility equation \(q\), the polynomial \(f_y+q\) is nonconstant on \(S\) by surjectivity. Its sign mean is at most \(1/8\), since it has rank six when its polar is nonzero and mean zero when affine. The conditional sign means of the \(f_y\) on \(S\) average to \(1/2\). Expanding the compatibility zero indicators gives \(\delta\le 1/4\). Surjectivity in dimension ten gives \(\delta\ge 1/4\), so equality holds and \(\Phi|_S\) is bijective. Also no nonzero compatibility function is constant, and each has sign mean at most \(1/8\). Thus
\[
 \tfrac14\le 2^{-c}\bigl(1+(2^c-1)/8\bigr),
\]
which forces \(c\le2\). The sign sum on \(S\) of the sum of the four visible products is exactly \(2^4\) by bijectivity, because each block contributes three positive signs and one negative sign. Its expansion over the \(c\) compatibility equations is divisible by \(2^{10-3-c}\) since each scalar term has rank at most six. The exponent is at least five, a contradiction.

It remains that \(X\) has ordinary rank three and restricts to rank two on a three-dimensional hyperplane \(D\subset H\). The reduced restriction \(X|_D\) has zero common kernel and no fixed generic image vector. Its rank cannot drop on a further hyperplane since that would be a two-dimensional rank-one space with these same two properties. Its target cannot be quotiented by a line to drop rank by the condition on fixed vectors, so it is primitive. The rank-two classification identifies it with the alternating three-dimensional operator space. In particular, its collective image \(E_0\) has dimension three and, after choosing bases, \(X|_D\) is the map \(h\mapsto v\wedge h\), where \(v\) ranges over the three-dimensional \(D\), and \(E_0=\bigwedge^2 D\). The subspace \(E_0\) is isotropic for \(Q_U^{-1}\). Every two nonzero bivectors in dimension three are decomposable and their support planes meet in a line, making them elements of \(v\wedge D\) for a common \(v\). The latter spaces are isotropic for all \(v\).

Take \(h_0\) complementary to \(D\) in \(H\) and put \(U_0=\operatorname{ann}(E_0)\subset U\), a three-dimensional space. The pairing of \(X(h_0)\) against \(E_0\) under \(Q_U^{-1}\) is proportional, in volume coordinates \(E_0^*\simeq D\), to \(v\), since it annihilates \(v\wedge D\). Both this pairing and \(v\) are linear in the pencil coefficients. Hence the proportionality is by one fixed scalar: compare two independent values of the surjective parameter \(v\), and compare their translates by an element of its parameter kernel. The scalar is nonzero, since otherwise all cross images lie in the Lagrangian \(E_0\), making the generic cross image of rank three fixed. Via \(Q_U^{-1}(E_0)=U_0\), we may therefore use coordinates on \(U_0\) in which \(h_0\) pairs with \(U_0\) by the linear covector \(v\) after rescaling.

The generic form restricted to \(U_0\) vanishes on \(\ker v\), because that subspace lies in the selector kernel of \(X^{\mathsf T}\). In volume coordinates on \(U_0\), its alternating block is represented by a vector \(r\) linear in the coefficients. The vanishing says \(v\cdot r=0\). Comparing coefficients of the three independent entries of \(v\) and of the complementary parameters forces \(r=Mv\) for a fixed alternating three-by-three matrix \(M\). Every such \(M\) is the cross-product matrix for a fixed vector \(c\). Expanding determinants therefore shows that the \(U_0\)-block is the wedge of the fixed covector \(c^*\) with \(v\), where \(c^*\) is the associated coordinate row. On \(U_0+H\), the whole pencil is \((c^*+h_0^*)\wedge v\), with \(h_0^*\) one on \(h_0\) and zero on \(U_0+D\). Its restriction to the six-dimensional hyperplane \(J=\ker(c^*+h_0^*)\) of \(U_0+H\) vanishes.

A descent argument makes \(J\) binary and identifies its cross maps. For the cross space \(X'\) on \(J\) into the dual of the four-dimensional quotient, the common kernel is zero and its generic image has no fixed nonzero vector by the same arguments as for \(X\). Thus \(X'\) has ordinary rank three (the rank-two case has domain dimension at most three), and all domain hyperplanes retain rank three (otherwise the domain has dimension at most four). The collective target must have dimension four because dimension three would make the image fixed. The space is primitive, and only the transpose alternating-kind classification can apply to a six-dimensional domain. Since the domain has dimension six, the exterior-power map in that classification is invertible. Thus over \(k\) all cross maps of \(X'\) are contractions of \(J=\bigwedge^2 V^*\) by vectors in the quotient \(V\).

To prove that \(J\) is intrinsic, suppose \(J'\) is another common isotropic six-dimensional space, and its projection to \(V\) has dimension \(d\). Each \(h\in J\cap J'\), regarded as an alternating form on \(V\), vanishes when one argument lies in that projection: pair \(h\) with \(J'\) under every cross map and allow its parameter to run through \(V\). Therefore \(6-d=\dim(J\cap J')\le\binom{4-d}{2}\). This is impossible for \(d=1,2,3,4\), so \(J'=J\). Its reduced row-echelon matrix is invariant under Frobenius, hence has binary entries.

Let \(W\) be the binary space of cross maps of \(X'\), of dimension four. Over \(k\), the contraction description gives an isomorphism \(f_0\) from \(W\) to \(V\) such that \(X'(b)^{\mathsf T} f_0(b)=0\) for all \(b\in W\). This polynomial identity imposes homogeneous linear equations over \(\mathbb F_2\) on \(f_0\). Over \(k\) all solutions are scalar multiples of \(f_0\), since the generic kernel is its parameter line and a fixed linear transformation preserving every line is scalar. Thus a nonzero binary solution \(f\) exists and is an isomorphism. For each \(h\in J\), the bilinear form on \(W\) obtained by pairing \(X'(b)(h)\) with \(f(b')\) is alternating by the identity on the diagonal. This identification of \(J\) with all alternating forms on \(W\simeq V\) is injective by zero common kernel and surjective by dimension. This proves the contraction claim over \(\mathbb F_2\).

Finally the compatibility equations and visible map restrict to affine functions on each \(J\)-coset. Each visible image is affine, so has at most \(16\) elements of \(A^4\). There are sixteen cosets and the total image has \(256\) labels. Thus all bounds are attained and the images are pairwise disjoint. An affine subset attains \(16\) only if its four projections each have size two, and it is then their full Cartesian product. This proves the stated partition.

#### Exclusion at effective dimension ten

**Theorem.** At effective dimension at least ten, every quadratic presentation of \(A^4\) has ordinary rank at least eight.

**Proof.** Only dimension ten remains by the first theorem. Suppose its rank is six, and use the binary \(J\) of the preceding theorem. Identify its quotient with the four-dimensional binary space \(V\). The effective compatibility space \(C\) has dimension \(c\). On the coset with selector \(x\in V\), the derivative along \(J\) of a compatibility function \(q\) is the covector
\[
 \lambda_x(q)=\lambda_0(q)+x\wedge v(q)\ \in\ \bigwedge^2V=J^*,
\]
where \(v(q)\) is its binary cross parameter. In fact the derivative is affine linear in the coset selector, with linear term given by the cross map just identified.

Each of the sixteen cosets has a feasible affine domain mapping onto sixteen labels. Its dimension must be at least four. Since the ambient coset has dimension six, \(\lambda_x\) has rank at most two on \(C\) for each \(x\). For every nonzero \(q\in C\), its derivative is zero on at most two cosets. If \(v(q)\ne0\), wedge with that vector has one-dimensional kernel, so the equation \(\lambda_x(q)=0\) has either zero or two solutions \(x\). If \(v(q)=0\), a zero derivative would make \(q\) constant on each coset. Every coset is inhabited, so these constants would all be zero and \(q\) would be the zero function.

Count pairs \((x,q)\) for which \(q\ne0\) and \(\lambda_x(q)=0\). If \(c\ge3\), the rank bound gives at least \(16(2^{c-2}-1)\) such pairs, and the per-equation bound gives at most \(2(2^c-1)\). The lower bound is strictly larger for \(c\ge3\), so \(c\le2\). Since any nonzero compatibility equation has zero derivative on at most two cosets, its mean sign is at most \(1/8\), by canceling the sign sum on the other cosets. The density of feasibility is at most \(2^{-c}(1+(2^c-1)/8)\). The fiber lower bound for rank six yields density at least \(2^{1-c}\) because there are \(256\) visible labels. These two inequalities contradict each other when \(c\le2\). Thus dimension ten is also excluded.

#### Part III. A universal image bound for ordinary rank six

This is the image-counting consequence of the rank-four bound in Part I and the rank-six structure proof in Part II.

**Theorem.** Let \(A=\{(x,y,xy):x,y\in\mathbb F_2\}\). Let \(S\) be the common zero set of any finite system of Boolean quadratic equations on an affine space, and let \(\Phi\) be a quadratic map with \(\Phi(S)\subseteq A^m\). If the ordinary generic rank of the combined polar pencil of the equations and the coordinates of \(\Phi\) is at most six, then
\[
  |\Phi(S)|\le 15\cdot 2^m.
\]
In particular, ordinary rank six cannot present four independent AND gates, with arbitrary auxiliary variables.

**Proof.** The rank-four bound gives the result directly when the rank is at most four, so suppose the generic rank is exactly six. Also assume \(S\ne\varnothing\).

First split off the common polar radical \(D\). The equation and output derivatives along \(D\) are linear and independent of the base point. Write \(L\) for the derivative of the equation vector along \(D\). On each inhabited \(D\)-coset the solutions form a translate of \(\ker L\), and their visible image has the same direction \(E\), the image of \(\ker L\) under the output derivative. When \(E\) projects nontrivially to a block, every inhabited coset uses the same edge of \(A\) in that block. Indeed, a nonzero difference determines its unordered pair in \(A\) uniquely. Let \(h\) be the number of remaining blocks. The image size is at most \(2^{m-h}\) times the image size on these \(h\) blocks. If \(h\le3\) this gives at most \(2^{m+h}\le8\cdot 2^m\). Suppose \(h\ge4\).

In a complement to \(D\), write \(n\) for the effective dimension. The feasible set in that complement is the zero set of the quadratic compatibility functions obtained by annihilating \(\operatorname{im}L\) in the equation-value space. A linear right inverse on \(\operatorname{im}L\), extended to the entire equation-value space, gives a quadratic map on the complement for the \(h\) remaining blocks. The value on each inhabited coset is well-defined because its direction \(E\) projects to zero on these blocks. The original combined polar pencil descends to the complement, retains ordinary rank six, and has zero common radical there. It contains the polars of the new constraints and of the \(h\)-block map. It therefore suffices to show that this map has at most \(15\cdot2^h\) labels.

If the rank-six generic row space of the effective pencil contains a nonzero fixed binary covector, its kernel is a hyperplane on which the ordinary rank drops to four. In the six-dimensional symplectic quotient of the generic form, that hyperplane is the perpendicular of a nonzero vector. The restriction has one-dimensional radical there and rank four. The two affine cosets give at most \(2\cdot5\cdot2^h=10\cdot2^h\) labels by Part I.

Otherwise apply the rank-only structure argument of Part II to this effective pencil. Its hypotheses are ordinary rank six, zero common radical, and absence of a fixed binary covector in the generic row space. It gives \(n\le 10\). At \(n=10\), its primitive case gives a pencil all of whose nonzero binary members have rank six. Its other case gives a common isotropic subspace \(J\) of dimension six, a four-dimensional quotient \(V\), and binary coordinates \(J=\bigwedge^2 V^*\) in which every cross map is contraction by some \(v\in V\). Here we use the matrix-structure statements before imposing surjectivity or deriving saturation of the \(J\)-cosets.

Let \(c\) be the dimension of the compatibility functions on the effective domain. The sign mean \(\beta(q)=\mathbb E(-1)^{q}\) of a Boolean quadratic of rank \(2s\) is zero or \(\pm2^{-s}\). Thus the feasible density \(\delta\) satisfies
\[
  2^c\delta=1+\sum_{q\ne 0}\beta(q),
\]
where the sum is over that compatibility space. No nonzero constant belongs to the compatibility space because the feasible set is nonempty. Any visible fiber has at least \(2^{n-c-h-3}\) points: expand the signs of its \(c\) compatibility conditions and one point-indicator condition per visible block, and every sign sum is divisible by \(2^{n-3}\) when that quantity is integral. If the displayed fiber bound is below one, it follows simply from nonemptiness. Write \(I\) for the number of visible labels. We have
\[
  I\le 2^{h+3}\left(1+\sum_{q\ne 0}\beta(q)\right)
  \quad\text{and}\quad
  I\le 2^n\delta .
\]

If \(n\le9\) and a compatibility equation has rank two and positive bias, its zero set is the union of three affine cosets of its polar radical. Restriction to that radical has ordinary rank at most four by the Schur-complement pivot on the rank-two form. The three cosets give at most \(3\cdot5\cdot2^h=15\cdot2^h\) labels. Otherwise all nonzero compatibility biases are at most \(1/4\). For \(c\le2\), the fiber bound gives
\[
  I \le 2^h(6+2^{c+1})\le14\cdot2^h .
\]
For \(c\ge3\), the feasible mass bound gives
\[
  I \le 2^9(1/4+3/(4\cdot2^c))\le176<15\cdot2^h.
\]

Now let \(n=10\). In the primitive case every nonzero compatibility function has bias at most \(1/8\), because its polar is rank six or the function is nonconstant affine. In the other case, all functions restrict to affine functions on each \(J\)-coset. If some coset is empty of feasible points, at most 15 cosets contribute, each giving an affine image of size at most \(2^h\). Suppose all 16 cosets are inhabited. For a compatibility function \(q\), the derivative on \(J\) on the coset with parameter \(p\in V\) has the form
\[
  \lambda_q+v_q\wedge p\in\bigwedge^2 V = J^*
\]
for a fixed \(\lambda_q\in J^*\) and the cross parameter \(v_q\in V\). If \(v_q\ne0\), this derivative vanishes on at most two cosets, since \(p\mapsto v_q\wedge p\) has one-dimensional kernel. On all other cosets the sign average is zero, so \(\beta(q)\le2/16=1/8\). If \(v_q=0\) and \(\lambda_q\ne0\), every coset has sign average zero. If both vanish, then \(q\) is constant on each coset, and it vanishes on all of them since each contains a feasible point. Thus every nonzero compatibility bias is at most \(1/8\) in either structural case that remains.

When \(c\le3\) the fiber bound now gives
\[
  I\le2^h(7+2^c)\le15\cdot2^h .
\]
When \(c\ge4\) the feasible mass bound gives
\[
  I \le 2^{10}(1/8+7/(8\cdot2^c))\le184<15\cdot2^h .
\]
Multiplying by the factor for the discarded blocks proves the claim. Four AND gates require \(4^4=256>15\cdot 2^4=240\) labels. Since alternating forms have even rank, every exact presentation has ordinary generic rank at least eight. The usual four disjoint AND equations attain eight.

#### Appendix B. When generic rank six has no binary rank-six member

**Theorem.** Let \(\mathcal B\) be a binary linear space of alternating forms on a finite-dimensional vector space \(V\). If every binary member has rank at most four and the ordinary generic rank is at least six, there is a fixed six-dimensional subspace \(W\subseteq V^*\) such that \(\mathcal B\subseteq\bigwedge^2 W\). In particular the ordinary generic rank is exactly six. Consequently a quadratic presentation of four independent AND gates with arbitrary auxiliary variables and ordinary generic rank six must contain a binary linear combination of its polar forms of rank six.

#### The Pfaffian identity over the binary field

View the alternating forms as elements of \(\bigwedge^2 V^*\). For \(j=2,3\), write \(\gamma_j(F)\in\bigwedge^{2j}V^*\) for the form whose coordinates are the principal \(2j\)-Pfaffians of \(F\). These are the divided powers: in a basis write \(F\) as a sum of its basis two-form terms and sum the wedges of all unordered \(j\)-subsets of those terms. The formula is independent of basis. For example, it holds over the integers after multiplying by \(j!\) and comparing with \(F^{\wedge j}\), so the polynomial identities descend to characteristic two. In particular \(\gamma_2(F)\) is the volume form of the covector support of a binary rank-four form. If the rank is lower, it is zero. These facts also follow by an alternating symplectic basis.

Choose a binary basis \(F_1,\dots,F_k\) of the space. The homogeneous cubic
\[
 \gamma_3\left(\sum_i t_i F_i\right)
\]
is nonzero as a polynomial, since a generic alternating form of rank at least six has a nonzero six-dimensional principal Pfaffian. It vanishes at every binary point. Its \(t_i^3\) coefficients vanish by testing the single directions. For \(i\ne j\), the coefficients of \(t_i^2t_j\) and \(t_it_j^2\) must coincide, since these are all the remaining terms on the pair and testing \(t_i=t_j=1\) gives zero. Every squarefree cubic coefficient vanishes, since the squarefree monomials are independent as functions on the binary cube and the two terms from each pair cancel on that cube. The coefficient of a squarefree cubic term for three distinct forms is their wedge product. It follows by multilinearity that
\[
 A\wedge B\wedge C=0\qquad(A,B,C\in\mathcal B).
\]
In expanding this last identity, repeated basis indices give zero because the wedge square of any two-form vanishes in characteristic two.

As the homogeneous cubic polynomial is nonzero, a pair \(A,B\) of basis members has nonzero equal repeated-index coefficients
\[
 \gamma_2(A)\wedge B=\gamma_2(B)\wedge A\ne0.
\]
Both forms have rank four. Let their covector supports be \(P,Q\), and put \(I=P\cap Q\). Choose complementary spaces to \(I\) in \(P,Q\). In the multigrading by these three spaces the left side of the displayed equality has degrees \((\dim I,4-\dim I,2)\), since the volume of \(P\) kills every term of \(B\) with a factor from \(I\). The degrees of the right side are \((\dim I,2,4-\dim I)\). Nonzero equality forces \(\dim I=2\), and \(W=P+Q\) has dimension six.

#### The fixed covector support

Take a binary basis \(i,j\) of \(I\). The projections of \(A,B\) to the exterior squares of \(P/I,Q/I\) are nonzero by the preceding equality. Each of those quotients has dimension two. Choose bases \(u,v\) and \(s,t\) lifting bases of the two quotients, and adjust the lifts by elements of \(I\) to absorb all mixed terms in their respective forms. The remaining contribution in \(\bigwedge^2 I\) is nonzero in both forms, by rank four, and hence equals \(i\wedge j\) in each. This gives
\[
 A=i\wedge j+u\wedge v,\qquad B=i\wedge j+s\wedge t .
\]
Write \(E_1=i\wedge j\), \(E_2=u\wedge v\), \(E_3=s\wedge t\). Then \(A\wedge B=E_1\wedge E_2+E_1\wedge E_3+E_2\wedge E_3\). Wedging with this four-form maps \(W\) bijectively to \(\bigwedge^5W\): each of the six basis vectors maps to the basis five-form missing just its paired basis vector.

Choose a complement \(Z\) of \(W\) in \(V^*\) and decompose a form \(C\) in \(\mathcal B\) by its \(Z\)-degree zero, one, and two. The \(Z\)-degree-one component of \(A\wedge B\wedge C=0\) makes the \(Z\)-degree-one part of \(C\) zero by the wedge bijection just proved. The \(Z\)-degree-two component makes the \(Z\)-degree-two part of \(C\) zero, since multiplication by a fixed nonzero element of \(\bigwedge^4W\) is injective on \(\bigwedge^2Z\). Thus \(C\in\bigwedge^2W\). This proves the theorem.

#### Consequence for projected AND graphs

Let \(A_0=\{(x,y,xy):x,y\in\mathbb F_2\}\). Consider any quadratic system whose solution image under a linear map is \(A_0^4\). Write its direction space as \(V=T\oplus H\) where \(H\) is the common polar radical. The equation vector at \(u+h\) has form \(q(u)+Lh\) for a fixed linear map \(L\). The visible projection of \(\ker L\) stabilizes \(A_0^4\) by translation. It is zero, because the four points of \(A_0\) are affinely independent and a nonzero difference identifies at most one unordered pair. Therefore each effective coordinate \(u\in T\) gives at most one visible point. In particular \(\dim T\ge 8\).

If the generic rank is six but no binary member has rank six, the theorem gives \(\operatorname{codim}H\le6\), contradicting \(\dim T\ge8\). The rank-six case therefore admits a binary specialization of full rank, with no assumption on compatibility dimension.
