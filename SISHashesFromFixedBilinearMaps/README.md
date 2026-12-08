# SIS hashes from a fixed bilinear map

Status: **written proof, not independently audited.**

Fix a nonzero bilinear map B: Z^m × Z^n → Z^p. In a bounded bilinear system (Manin's language) public random data can only sit in the coefficients. With the right unknowns forced to a frame, the system computes the **B-hash**

  h_W(u_1, …, u_r) = ( Σ_i B(u_i, w_{qi}) )_{q ≤ s} mod q,  u_i ∈ [−N, N]^m,

with key W = (w_{qi}). This package determines exactly when the B-hash is Ajtai's SIS hash, and proves a worst-case-to-average-case lower bound for every left-nondegenerate B. It also identifies the regimes where the hash is trivially broken.

| # | Statement | Status |
|---|---|---|
| 1.1 | For a uniform key, the hash matrix is exactly uniform iff B is *V-surjective* (the flattening along V has rank pm mod q). Then B-SIS = SIS_{ps, mr}: collision resistant assuming worst-case SIVP_γ in dimension ps. | PROVED (reduction); hardness CONDITIONAL on SIVP_γ |
| 1.2 | The seed's key form w_{qi} = Σ_j a_{ij}^{(q)} v_j, with r_R ≥ n + k right vectors, is q^{−k}/(q−1)-close to a uniform key. | PROVED |
| ex. | Trace forms Tr(uv) of orders, and symmetric forms uᵀGv with q ∤ det G, are V-surjective: they give unstructured SIS. The discriminant matters only through q ∤ disc. | PROVED |
| 2.1 | A nonzero left radical gives a constant-size solution for every key. The mod-q radical lattice has fixed dimension and is tested exactly. | PROVED (attack) |
| 2.2 | **Every left-nondegenerate B:** breaking B-SIS with probability ε gives an SIS_{s, ρr} solver with probability ε/p (Smith form of one coordinate form). So the hash is collision resistant assuming worst-case SIVP_γ in dimension s. | PROVED (reduction); hardness CONDITIONAL |
| 2.3 | Upper bounds: B-SIS has SIS dimension at most ps. If some short u₀ makes B(u₀, ·) rank one, B-SIS reduces to SIS_{s,r}. For multiplication in Z[x]/(x^d − 1) this happens, so dimension s is tight. | PROVED |
| 3.1 | The seed as literally stated (a, v uniform, r_L = r_R, s ≥ r_L r_R) is degenerate: the kernel splits into r_L copies of a fixed-dimension lattice and is solved exactly in polynomial time. | PROVED; seed KILLED in that regime |

**Single strongest statement.** For every fixed bilinear map B with zero left radical, the B-hash with a uniform key is collision resistant assuming worst-case SIVP_{Õ(β√s)}. For V-surjective B it is literally Ajtai's function in dimension ps.

**Known versus new.** The worst-case-to-average-case theorem for SIS (Ajtai; Micciancio–Regev; Gentry–Peikert–Vaikuntanathan; Micciancio–Peikert) is KNOWN and used as a black box. The LWE counterpart of a hash defined by an arbitrary bilinear map (order-three tensor) is KNOWN: Peikert–Pepin, "Algebraically structured LWE, revisited". The V-surjectivity criterion, the Smith-form lower bound for every fixed B, the tightness example and the degeneracy of the seed regime were not found in the literature. They are elementary.

**Weakest step.** Fact 0.1 (GPV) is quoted with its standard parameter conditions. Theorem 2.2 loses a factor p in probability and a constant C_B in the norm; this matters only if B grows with the security parameter.

**Barriers.** The worst-case base is SIVP_γ with γ ≥ √s, and the corresponding GapSVP_{√n} lies in NP ∩ coNP (Aharonov–Regev), so it is not NP-hard unless NP ⊆ coNP. So nothing here conflicts with Feigenbaum–Fortnow or Bogdanov–Trevisan. The NP-hardness of bounded B-systems (FeasibleManinBilinearSystems) lives on different, rigid instances and plays no role.

**Open.** (i) The exact effective SIS dimension of the B-hash, between s and ps, as an invariant of the tensor B. (ii) Whether keys with fewer right vectors than n (r_R < n), but s < r_L r_R, still give hard instances.

**Credits.** M. Ajtai; D. Micciancio, O. Regev; C. Gentry, C. Peikert, V. Vaikuntanathan; D. Micciancio, C. Peikert; D. Aharonov, O. Regev; C. Peikert, Z. Pepin; H. W. Lenstra Jr.; R. Kannan; F. Manin (bilinear systems).

Companion packages: ModuleSISFromMultiplicationAndTraceMaps, RankOneSISAndBilinearSystemsWithBothSidesShort, IntegerBoxVersusModularBilinearSystems, FeasibleManinBilinearSystems.
