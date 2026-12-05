# An independent arity-six check

This standalone C++20 program uses a different orbit reduction and checks both local properties on both output colors. The final component and bridge counters summarize the checks. [Enumeration proof for the weighted census](Census.md)

```cpp
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <limits>
#include <unordered_set>
#include <utility>
#include <vector>

using Mask = std::uint64_t;
using Facet = std::uint32_t;

constexpr Mask bit(int row) { return Mask{1} << row; }
bool contains(Mask family, int row) { return (family & bit(row)) != 0; }
int pop(Mask family) { return std::popcount(family); }

template<class Action>
void each(Mask rows, Action act) {
    while (rows != 0) {
        const int row = std::countr_zero(rows);
        rows &= rows - 1;
        act(row);
    }
}

struct BridgeCounts {
    std::uint64_t pairs = 0, direct = 0, face = 0, fail = 0;
};

struct CoverCounts {
    std::uint64_t component = 0, parity_section = 0, maximal_allowed = 0, search = 0;
};

struct Cube {
    explicit Cube(int dim) : n(dim), rows(1 << dim), full(~Mask{0} >> (64 - rows)) {
        for (int x = 0; x < rows; ++x) {
            parity[pop(x) % 2] |= bit(x);
            for (int i = 0; i < n; ++i) {
                for (int j = i + 1; j < n; ++j) {
                    Mask target = bit(x ^ (1 << i) ^ (1 << j));
                    second[x][i] |= target;
                    second[x][j] |= target;
                }
            }
            for (int y = 0; y < rows; ++y) {
                const int diff = x ^ y;
                for (int i = 0; i < n; ++i) {
                    if ((diff & (1 << i)) == 0) continue;
                    for (int j = 0; j < n; ++j) {
                        if (j != i && (diff & (1 << j)) != 0)
                            step[x][y][i] |= bit(x ^ (1 << i) ^ (1 << j));
                    }
                }
            }
        }
    }

    bool both_delta(Mask mask) const {
        for (int x = 0; x < rows; ++x) {
            Mask same = contains(mask, x) ? mask : full ^ mask;
            Mask targets = same;
            while (targets != 0) {
                const int y = std::countr_zero(targets);
                targets &= targets - 1;
                int diff = x ^ y;
                while (diff != 0) {
                    const int i = std::countr_zero(static_cast<unsigned>(diff));
                    diff &= diff - 1;
                    if (((step[x][y][i] | bit(x ^ (1 << i))) & same) == 0)
                        return false;
                }
            }
        }
        return true;
    }

    bool antipodes_pass(Mask mask) const {
        for (int x = 0; x < rows; ++x) {
            const int y = x ^ (rows - 1);
            if (contains(mask, x) != contains(mask, y)) continue;
            Mask same = contains(mask, x) ? mask : full ^ mask;
            for (int i = 0; i < n; ++i) {
                if (((second[x][i] | bit(x ^ (1 << i))) & same) == 0)
                    return false;
            }
        }
        return true;
    }

    // Return a smallest available witness set for an unfulfilled exchange.
    // The all-ones sentinel means no exchange obligation is unfulfilled.
    Mask exchange_candidates(Mask chosen, Mask allowed) const {
        Mask best = ~Mask{0};
        int best_count = 65;
        for (Mask left = chosen; left != 0; left &= left - 1) {
            const int x = std::countr_zero(left);
            for (Mask right = chosen; right != 0; right &= right - 1) {
                const int y = std::countr_zero(right);
                int diff = x ^ y;
                if (pop(diff) <= 2) continue;
                while (diff != 0) {
                    const int i = std::countr_zero(static_cast<unsigned>(diff));
                    diff &= diff - 1;
                    Mask steps = step[x][y][i];
                    if ((steps & chosen) != 0) continue;
                    Mask candidates = steps & allowed;
                    int count = pop(candidates);
                    if (count < best_count) {
                        best = candidates;
                        best_count = count;
                        if (count == 0) return 0;
                    }
                }
            }
        }
        return best;
    }

    bool cover_dfs(Mask chosen, Mask allowed, std::unordered_set<Mask>& failed) const {
        if (failed.contains(chosen)) return false;
        Mask candidates = exchange_candidates(chosen, allowed);
        if (candidates == ~Mask{0}) return true;
        while (candidates != 0) {
            Mask add = candidates & (0 - candidates);
            candidates ^= add;
            if (cover_dfs(chosen | add, allowed, failed)) return true;
        }
        failed.insert(chosen);
        return false;
    }

    bool local_bridge(Mask mask, int x, int y, BridgeCounts& counts) const {
        int diff = x ^ y;
        int i = std::countr_zero(static_cast<unsigned>(diff));
        int j = std::countr_zero(static_cast<unsigned>(diff ^ (1 << i)));
        auto neighbors = [this, mask](int u) {
            Mask result = 0;
            for (int k = 0; k < n; ++k)
                if (!contains(mask, u ^ (1 << k))) result |= second[u][k];
            return result & mask;
        };
        ++counts.pairs;
        if (contains(neighbors(x), y)) {
            ++counts.direct;
            return true;
        }
        for (int k = 0; k < n; ++k) {
            if (k == i || k == j) continue;
            Mask face = bit(x) | bit(y) | bit(x ^ (1 << i) ^ (1 << k))
                        | bit(x ^ (1 << j) ^ (1 << k));
            Mask reached = bit(x), todo = reached;
            while (todo != 0) {
                int z = std::countr_zero(todo);
                todo &= todo - 1;
                Mask next = neighbors(z) & face & ~reached;
                reached |= next;
                todo |= next;
            }
            if (contains(reached, y)) {
                ++counts.face;
                return true;
            }
        }
        ++counts.fail;
        if (counts.fail == 1) {
            std::printf("First local bridge failure: mask %016llx endpoints %d,%d\n",
                        (unsigned long long)mask, x, y);
        }
        return false;
    }

    bool coverable(Mask mask, Mask& bad_component, Mask& bad_allowed, CoverCounts& counts, BridgeCounts& bridges) const {
        Mask remaining = mask;
        while (remaining != 0) {
            const int seed = std::countr_zero(remaining);
            Mask reached = bit(seed), todo = reached, forbidden = 0;
            while (todo != 0) {
                const int x = std::countr_zero(todo);
                todo &= todo - 1;
                Mask constrained = 0;
                for (int i = 0; i < n; ++i) {
                    if (!contains(mask, x ^ (1 << i))) constrained |= second[x][i];
                }
                const Mask next = constrained & mask & ~reached;
                reached |= next;
                todo |= next;
                forbidden |= constrained & ~mask;
            }
            remaining &= ~reached;
            for (Mask left = reached; left != 0; left &= left - 1) {
                int x = std::countr_zero(left);
                for (Mask right = left & (left - 1); right != 0; right &= right - 1) {
                    int y = std::countr_zero(right);
                    if (pop(x ^ y) == 2) local_bridge(mask, x, y, bridges);
                }
            }
            if (exchange_candidates(reached, reached) == ~Mask{0}) {
                ++counts.component;
                continue;
            }
            const Mask allowed = parity[pop(seed) % 2] & ~forbidden;
            const Mask same_parity = mask & allowed;
            if (exchange_candidates(same_parity, same_parity) == ~Mask{0}) {
                ++counts.parity_section;
                continue;
            }
            if (exchange_candidates(allowed, allowed) == ~Mask{0}) {
                ++counts.maximal_allowed;
                continue;
            }
            ++counts.search;
            std::unordered_set<Mask> failed;
            if (!cover_dfs(reached, allowed, failed)) {
                bad_component = reached;
                bad_allowed = allowed;
                return false;
            }
        }
        return true;
    }

    int n, rows;
    Mask full, parity[2]{}, second[64][6]{}, step[64][64][6]{};
};

std::vector<Facet> generate5() {
    const Cube cube4(4), cube5(5);
    std::array<bool, 65536> valid4{};
    std::vector<Facet> small;
    for (Facet mask = 0; mask < valid4.size(); ++mask) {
        if (cube4.both_delta(mask)) {
            valid4[mask] = true;
            small.push_back(mask);
        }
    }
    assert(small.size() == 1256);
    struct Half {
        Facet mask = 0;
        std::array<Facet, 8> slices{};
    };
    std::vector<Half> halves;
    for (Facet mask : small) {
        Half half;
        half.mask = mask;
        each(mask, [&](int x) {
            for (int i = 0; i < 4; ++i) {
                const int side = (x >> i) & 1;
                const int projected = (x & ((1 << i) - 1)) | ((x >> (i + 1)) << i);
                half.slices[2 * i + side] |= Facet{1} << projected;
            }
        });
        halves.push_back(half);
    }
    std::vector<Facet> result;
    unsigned facet_count = 0;
    for (const Half& low : halves) {
        for (const Half& high : halves) {
            bool good = true;
            for (int j = 0; j < 8; ++j) {
                if (!valid4[low.slices[j] | (high.slices[j] << 8)]) {
                    good = false;
                    break;
                }
            }
            if (!good) continue;
            ++facet_count;
            Facet mask = low.mask | (high.mask << 16);
            if (cube5.antipodes_pass(mask)) result.push_back(mask);
        }
    }
    assert(facet_count == 71160);
    assert(result.size() == 71128);
    return result;
}

Facet permute5(Facet mask, int generator) {
    Facet moved = 0;
    each(mask, [&](int x) {
        int y = x;
        if (generator < 5) {
            y ^= 1 << generator;
        } else {
            int coordinate = generator - 5;
            int pair = (x >> coordinate) & 3;
            if (pair == 1 || pair == 2) y ^= 3 << coordinate;
        }
        moved |= Facet{1} << y;
    });
    return moved;
}

struct Half6 {
    Facet mask;
    int weight;
    std::array<Facet, 10> slices;
};

int main() {
    auto masks5 = generate5();
    std::sort(masks5.begin(), masks5.end(), [](Facet a, Facet b) {
        return std::pair(pop(a), a) < std::pair(pop(b), b);
    });
    const std::unordered_set<Facet> valid5(masks5.begin(), masks5.end());
    std::unordered_set<Facet> seen;
    std::vector<Facet> representatives;
    for (Facet mask : masks5) {
        if (!seen.insert(mask).second) continue;
        representatives.push_back(mask);
        std::vector<Facet> orbit{mask};
        for (std::size_t p = 0; p < orbit.size(); ++p) {
            for (int k = 0; k < 9; ++k) {
                auto moved = permute5(orbit[p], k);
                if (seen.insert(moved).second) orbit.push_back(moved);
            }
        }
    }
    assert(seen == valid5);
    std::printf("Five facets = %zu, low facet representatives = %zu\n", masks5.size(), representatives.size());
    std::fflush(stdout);

    auto make_half = [](Facet mask) {
        Half6 half{mask, pop(mask), {}};
        each(mask, [&](int x) {
            for (int i = 0; i < 5; ++i) {
                const int side = (x >> i) & 1;
                const int projected = (x & ((1 << i) - 1)) | ((x >> (i + 1)) << i);
                half.slices[2 * i + side] |= Facet{1} << projected;
            }
        });
        return half;
    };
    std::vector<Half6> all;
    for (Facet mask : masks5) all.push_back(make_half(mask));

    Cube cube6(6);
    std::uint64_t facets_pass = 0, delta_pass = 0;
    CoverCounts cover_counts;
    BridgeCounts bridge_counts;
    int best = 33;
    unsigned progress = 0;
    for (Facet low_mask : representatives) {
        Half6 low = make_half(low_mask);
        if (2 * low.weight >= best) break;
        for (const Half6& high : all) {
            if (high.weight < low.weight) continue;
            int weight = low.weight + high.weight;
            if (weight >= best) break;
            bool good = true;
            for (int j = 0; j < 10; ++j) {
                Facet joint = low.slices[j] | (high.slices[j] << 16);
                if (!valid5.contains(joint)) {
                    good = false;
                    break;
                }
            }
            if (!good) continue;
            ++facets_pass;
            Mask mask = low.mask | (Mask{high.mask} << 32);
            if (!cube6.antipodes_pass(mask)) continue;
            ++delta_pass;
            Mask component, allowed;
            for (int color = 0; color <= 1; ++color) {
                const Mask tested = color == 0 ? mask : ~mask;
                if (!cube6.coverable(tested, component, allowed, cover_counts, bridge_counts)) {
                    std::printf("Noncoverable: smaller weight %d; tested weight %d; "
                                "mask %016llx component %016llx allowed %016llx\n",
                            weight, pop(tested), (unsigned long long)tested,
                            (unsigned long long)component, (unsigned long long)allowed);
                    std::fflush(stdout);
                    best = weight;
                    break;
                }
            }
        }
        ++progress;
        if (progress % 50 == 0) {
            std::printf("Progress %u; low facet weight %d; facets %llu; both-delta %llu\n",
                         progress, low.weight, (unsigned long long)facets_pass,
                         (unsigned long long)delta_pass);
            std::fflush(stdout);
        }
    }
    std::printf("Local bridges: pairs %llu, direct %llu, within a third coordinate %llu, failures %llu\n",
                (unsigned long long)bridge_counts.pairs, (unsigned long long)bridge_counts.direct,
                (unsigned long long)bridge_counts.face, (unsigned long long)bridge_counts.fail);
    std::printf("Cover methods, in order: component %llu, parity section %llu, maximal allowed %llu, exhaustive search %llu\n",
                (unsigned long long)cover_counts.component, (unsigned long long)cover_counts.parity_section,
                (unsigned long long)cover_counts.maximal_allowed, (unsigned long long)cover_counts.search);
    std::printf("Finished; progress %u; facets %llu; both-delta %llu; min weight %d\n",
                progress, (unsigned long long)facets_pass, (unsigned long long)delta_pass, best);
}
```
