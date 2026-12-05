# FourFaceLocalization.cpp

<!-- proof-file: FourFaceLocalization.cpp -->
<!-- proof-sha256: 3d2d9346de98c678501e7d01d99795b905c305dcff0656cec2db70fd2410d89a -->

~~~~cpp
#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <limits>
#include <unordered_map>
#include <unordered_set>
#include <vector>

using Table = std::uint64_t;
using Facet = std::uint32_t;
constexpr unsigned EVEN = 1, BRIDGE = 2, BOTH = EVEN | BRIDGE;

constexpr Table bit(int x) { return Table{1} << x; }
int color(Table table, int x) { return (table & bit(x)) != 0; }

int remove_row(Table &mask) {
    const int row = std::countr_zero(mask);
    mask &= mask - 1;
    return row;
}

bool delta_through(Table table, int dimension, int limit) {
    const int size = 1 << dimension;
    for (int x = 0; x < size; ++x) {
        for (int y = 0; y < size; ++y) {
            const int diff = x ^ y;
            const int distance = std::popcount(static_cast<unsigned>(diff));
            if (distance < 3 || distance > limit || color(table, x) != color(table, y)) continue;
            for (Table axes = diff; axes != 0;) {
                const int axis = 1 << remove_row(axes);
                if (color(table, x ^ axis) == color(table, x)) continue;
                bool exchanged = false;
                for (Table partners = diff ^ axis; partners != 0;) {
                    const int partner = 1 << remove_row(partners);
                    if (color(table, x ^ axis ^ partner) == color(table, x)) {
                        exchanged = true;
                        break;
                    }
                }
                if (!exchanged) return false;
            }
        }
    }
    return true;
}

struct Failure {
    int x = -1, y = -1, axis = -1;
};

struct Checks {
    Failure even, bridge;
    unsigned flags() const {
        return (even.x < 0 ? EVEN : 0) | (bridge.x < 0 ? BRIDGE : 0);
    }
};

bool short_witness(Table table, int x, int y, int size) {
    const int a = (x ^ y) & -(x ^ y);
    const int b = x ^ y ^ a;
    const int c = color(table, x);
    if (color(table, x ^ a) != c || color(table, x ^ b) != c) return true;
    for (int d = 1; d < size; d *= 2) {
        if (d == a || d == b) continue;
        if (color(table, x ^ d) == c || color(table, y ^ d) == c) continue;
        if (color(table, x ^ a ^ d) == c || color(table, x ^ b ^ d) == c) return true;
    }
    return false;
}

Checks check_components(Table table, int dimension) {
    const int size = 1 << dimension;
    const Table cube = size == 64 ? std::numeric_limits<Table>::max() : bit(size) - 1;
    Table remaining = cube;
    Checks result;
    while (remaining != 0) {
        Table frontier = bit(std::countr_zero(remaining)), component = frontier;
        while (frontier != 0) {
            const int x = remove_row(frontier);
            for (int axis = 1; axis < size; axis *= 2) {
                const int y = x ^ axis;
                if ((component & bit(y)) == 0 && color(table, x) != color(table, y)) {
                    component |= bit(y);
                    frontier |= bit(y);
                }
            }
        }
        remaining &= ~component;
        for (Table xs = component; xs != 0;) {
            const int x = remove_row(xs);
            Table same = component & (color(table, x) ? table : ~table);
            for (; same != 0;) {
                const int y = remove_row(same);
                const int diff = x ^ y;
                if (diff == 0) continue;
                if (std::has_single_bit(static_cast<unsigned>(diff & (diff - 1)))) {
                    if (result.bridge.x < 0 && x < y && !short_witness(table, x, y, size))
                        result.bridge = {x, y, -1};
                    continue;
                }
                if (result.even.x >= 0) continue;
                for (Table axes = diff; axes != 0;) {
                    const int axis = 1 << remove_row(axes);
                    bool exchanged = false;
                    for (Table partners = diff ^ axis; partners != 0;) {
                        const int partner = 1 << remove_row(partners);
                        if ((component & bit(x ^ axis ^ partner)) != 0) {
                            exchanged = true;
                            break;
                        }
                    }
                    if (!exchanged) {
                        result.even = {x, y, axis};
                        break;
                    }
                }
            }
        }
    }
    return result;
}

Facet pin(Table table, int dimension, int axis, bool side) {
    Facet low = 0;
    const int mask = axis - 1;
    for (int x = 0; x < (1 << (dimension - 1)); ++x) {
        const int row = (x & mask) | ((x & ~mask) << 1) | (side ? axis : 0);
        low |= static_cast<Facet>(color(table, row)) << x;
    }
    return low;
}

struct Tally {
    std::array<std::uint64_t, 4> count{};
    std::array<std::array<std::uint64_t, 4>, 4> result{};
    std::array<std::array<Table, 4>, 4> first{};
    std::array<std::array<Checks, 4>, 4> witnesses{};
    void add(unsigned premise, Table table, Checks checks) {
        ++count.at(premise);
        if (result.at(premise).at(checks.flags())++ == 0) {
            first.at(premise).at(checks.flags()) = table;
            witnesses.at(premise).at(checks.flags()) = checks;
        }
    }
    void show(int dimension) const {
        for (unsigned premise = 0; premise <= BOTH; ++premise) {
            if (count[premise] == 0) continue;
            std::printf("n=%d premise=%u checked=%llu", dimension, premise,
                        static_cast<unsigned long long>(count[premise]));
            for (unsigned actual = 0; actual <= BOTH; ++actual)
                std::printf(" outcome%u=%llu", actual,
                            static_cast<unsigned long long>(result[premise][actual]));
            std::puts("");
            for (unsigned actual = 0; actual < BOTH; ++actual) {
                if (result[premise][actual] == 0 || premise == 0) continue;
                const auto &w = witnesses[premise][actual];
                std::printf("  witness outcome=%u table=%016llx even_failure=(%d,%d,%d) bridge_failure=(%d,%d)\n",
                            actual, static_cast<unsigned long long>(first[premise][actual]),
                            w.even.x, w.even.y, w.even.axis, w.bridge.x, w.bridge.y);
            }
        }
    }
};

struct Five {
    Facet table;
    unsigned premise;
    int weight;
    std::array<Facet, 10> pinned{};
};

Five describe(Facet table, unsigned premise) {
    Five entry{table, premise, std::popcount(table), {}};
    for (unsigned k = 0; k < 5; ++k) {
        entry.pinned[2 * k] = pin(table, 5, 1 << k, false);
        entry.pinned[2 * k + 1] = pin(table, 5, 1 << k, true);
    }
    return entry;
}

std::vector<std::array<int, 32>> axis_permutations() {
    std::vector<std::array<int, 32>> result;
    std::array<int, 5> permutation{1, 2, 4, 8, 16};
    do {
        std::array<int, 32> map{};
        for (int x = 0; x < 32; ++x)
            for (unsigned k = 0; k < 5; ++k)
                if (x & (1 << k)) map[x] |= permutation[k];
        result.push_back(map);
    } while (std::next_permutation(permutation.begin(), permutation.end()));
    return result;
}

std::vector<Five> low_representatives(const std::vector<Five> &valid) {
    const auto permutations = axis_permutations();
    std::unordered_set<Facet> seen;
    std::vector<Five> representatives;
    for (const Five &entry : valid) {
        if (seen.contains(entry.table)) continue;
        representatives.push_back(entry);
        for (const auto &map : permutations) {
            for (int translate = 0; translate < 32; ++translate) {
                Facet shifted = 0;
                for (Table bits = entry.table; bits != 0;) {
                    const int x = remove_row(bits);
                    shifted |= Facet{1} << (map[x] ^ translate);
                }
                seen.insert(shifted);
            }
        }
    }
    return representatives;
}

int main() {
    std::array<unsigned, 65536> four{};
    std::vector<Facet> valid_four;
    Tally tally_four;
    int full_delta_four = 0, exceptional_even = 0;
    for (Facet table = 0; table < four.size(); ++table) {
        if (!delta_through(table, 4, 3)) continue;
        const Checks checks = check_components(table, 4);
        const unsigned flags = checks.flags();
        tally_four.add(flags, table, checks);
        if (delta_through(table, 4, 4)) {
            ++full_delta_four;
        } else if (flags & EVEN) {
            ++exceptional_even;
            Table minority = table;
            if (std::popcount(minority) > 8) minority ^= 65535;
            if (std::popcount(minority) != 2) return EXIT_FAILURE;
            const int a = remove_row(minority), b = remove_row(minority);
            if ((a ^ b) != 15) return EXIT_FAILURE;
        }
        four[table] = flags;
        if (flags != 0) valid_four.push_back(table);
    }
    tally_four.show(4);
    std::printf("full_delta_four=%d exceptional_even_four=%d\n", full_delta_four, exceptional_even);

    Tally tally_five;
    std::vector<Five> valid_five;
    std::unordered_map<Facet, unsigned> five_flags;
    for (Facet upper : valid_four) {
        for (Facet lower : valid_four) {
            const Facet table = lower | (upper << 16);
            unsigned premise = four[upper] & four[lower];
            for (int axis = 1; axis < 16 && premise != 0; axis *= 2) {
                premise &= four[pin(table, 5, axis, false)];
                premise &= four[pin(table, 5, axis, true)];
            }
            if (premise == 0) continue;
            valid_five.push_back(describe(table, premise));
            five_flags.emplace(table, premise);
            tally_five.add(premise, table, check_components(table, 5));
        }
    }
    tally_five.show(5);

    const auto reps = low_representatives(valid_five);
    std::printf("five_facet_orbits=%zu\n", reps.size());
    Tally tally_six;
    for (const Five &lower : reps) {
        if (lower.weight > 16) continue;
        for (const Five &upper : valid_five) {
            if (lower.weight > upper.weight || lower.weight + upper.weight > 32) continue;
            unsigned premise = lower.premise & upper.premise;
            for (unsigned side = 0; side < lower.pinned.size() && premise != 0; ++side) {
                const Facet face = lower.pinned[side] | (upper.pinned[side] << 16);
                const auto it = five_flags.find(face);
                premise &= it == five_flags.end() ? 0 : it->second;
            }
            if (premise == 0) continue;
            const Table table = lower.table | (Table{upper.table} << 32);
            tally_six.add(premise, table, check_components(table, 6));
        }
    }
    tally_six.show(6);

    if (tally_four.count != std::array<std::uint64_t, 4>{288, 0, 256, 1272} ||
        tally_five.count != std::array<std::uint64_t, 4>{0, 0, 100000, 73608} ||
        tally_six.count != std::array<std::uint64_t, 4>{0, 0, 534277, 141560} ||
        full_delta_four != 1256 || exceptional_even != 16)
        return EXIT_FAILURE;
    for (const Tally &tally : {tally_five, tally_six}) {
        for (unsigned premise : {EVEN, BOTH})
            for (unsigned actual = 0; actual < BOTH; ++actual)
                if (tally.result[premise][actual] != 0) return EXIT_FAILURE;
        if (tally.result[BRIDGE][BRIDGE] != tally.count[BRIDGE]) return EXIT_FAILURE;
    }
}
~~~~
