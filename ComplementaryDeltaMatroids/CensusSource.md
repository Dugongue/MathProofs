# Exhaustive arity-six census

Save the code as Census.cpp and compile with a C++20 compiler. The --local option checks both properties used in the global proof. [Enumeration proof](Census.md)

```cpp
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <iomanip>
#include <iostream>
#include <string>
#include <unordered_map>
#include <unordered_set>
#include <vector>

using Mask = std::uint64_t;
using SmallMask = std::uint32_t;

constexpr Mask bit(unsigned row) { return Mask{1} << row; }

unsigned pop_row(Mask& relation) {
    unsigned row = std::countr_zero(relation);
    relation &= relation - 1;
    return row;
}

Mask full_cube(unsigned arity) {
    return arity == 6 ? ~Mask{0} : bit(1U << arity) - 1;
}

struct Cube {
    struct LocalChecks {
        bool even_components = true;
        bool three_face_paths = true;
    };

    unsigned arity;
    Mask full;
    std::array<Mask, 2> parity{};
    std::array<Mask, 6> flip_low{};
    std::array<Mask, 5> swap_low{};
    std::array<std::array<std::array<Mask, 6>, 64>, 64> exchanges{};

    explicit Cube(unsigned arity_value) : arity(arity_value), full(full_cube(arity)) {
        for (unsigned row = 0; row < (1U << arity); ++row) {
            parity[std::popcount(row) % 2] |= bit(row);
            for (unsigned axis = 0; axis < arity; ++axis) {
                if (!(row & (1U << axis))) flip_low[axis] |= bit(row);
                if (axis + 1 < arity && ((row >> axis) & 3U) == 1)
                    swap_low[axis] |= bit(row);
            }
            for (unsigned difference = 0; difference < (1U << arity); ++difference) {
                for (unsigned first = 0; first < arity; ++first) {
                    for (unsigned second = 0; second < arity; ++second) {
                        if (second != first && (difference & (1U << second))) {
                            exchanges[row][difference][first] |=
                                bit(row ^ (1U << first) ^ (1U << second));
                        }
                    }
                }
            }
        }
    }

    Mask flipped(Mask relation, unsigned axis) const {
        unsigned step = 1U << axis;
        return ((relation & flip_low[axis]) << step) |
               ((relation & (full ^ flip_low[axis])) >> step);
    }

    Mask adjacent_swap(Mask relation, unsigned axis) const {
        unsigned step = 1U << axis;
        Mask low = swap_low[axis], high = low << step;
        return (relation & ~(low | high)) | ((relation & low) << step) |
               ((relation & high) >> step);
    }

    bool is_delta(Mask relation) const {
        for (Mask starts = relation; starts;) {
            unsigned start = pop_row(starts);
            for (Mask ends = relation; ends;) {
                unsigned end = pop_row(ends);
                unsigned difference = start ^ end;
                if (std::popcount(difference) <= 2) continue;
                for (unsigned left = difference; left; left &= left - 1) {
                    unsigned first = std::countr_zero(left);
                    if (!(relation & bit(start ^ (1U << first))) &&
                        !(relation & exchanges[start][difference][first])) return false;
                }
            }
        }
        return true;
    }

    // Every non-antipodal pair lies in a tested facet.
    bool antipodes_pass(Mask relation) const {
        unsigned difference = (1U << arity) - 1;
        for (unsigned start = 0; start <= difference; ++start) {
            Mask same = relation & bit(start) ? relation : full ^ relation;
            if (!(same & bit(start ^ difference))) continue;
            for (unsigned first = 0; first < arity; ++first) {
                if (!(same & bit(start ^ (1U << first))) &&
                    !(same & exchanges[start][difference][first])) return false;
            }
        }
        return true;
    }

    // A failing exchange in a partially built even cover must be repaired
    // by selecting at least one of its allowed second-flip rows.
    bool even_extension(Mask chosen, Mask allowed) const {
        Mask smallest_options = 0;
        unsigned smallest_size = arity;
        for (Mask starts = chosen; starts;) {
            unsigned start = pop_row(starts);
            for (Mask ends = chosen; ends;) {
                unsigned end = pop_row(ends);
                unsigned difference = start ^ end;
                if (std::popcount(difference) <= 2) continue;
                for (unsigned left = difference; left; left &= left - 1) {
                    unsigned first = std::countr_zero(left);
                    Mask options = exchanges[start][difference][first];
                    if (chosen & options) continue;
                    options &= allowed;
                    if (!options) return false;
                    unsigned size = std::popcount(options);
                    if (size < smallest_size) {
                        smallest_options = options;
                        smallest_size = size;
                        if (size == 1) return even_extension(chosen | options, allowed);
                    }
                }
            }
        }
        if (!smallest_options) return true;
        while (smallest_options) {
            unsigned add = pop_row(smallest_options);
            if (even_extension(chosen | bit(add), allowed)) return true;
        }
        return false;
    }

    bool coverable(Mask relation) const {
        Mask unchecked = relation;
        while (unchecked) {
            unsigned seed = std::countr_zero(unchecked);
            Mask component = bit(seed), queue = component, forbidden = 0;
            while (queue) {
                unsigned row = pop_row(queue);
                for (unsigned first = 0; first < arity; ++first) {
                    for (unsigned second = first + 1; second < arity; ++second) {
                        if ((relation & bit(row ^ (1U << first))) &&
                            (relation & bit(row ^ (1U << second)))) continue;
                        Mask neighbor = bit(row ^ (1U << first) ^ (1U << second));
                        if (!(relation & neighbor)) forbidden |= neighbor;
                        else if (!(component & neighbor)) {
                            component |= neighbor;
                            queue |= neighbor;
                        }
                    }
                }
            }
            unchecked &= ~component;
            Mask allowed = parity[std::popcount(seed) % 2] & ~forbidden;
            if (!even_extension(component, allowed)) return false;
        }
        return true;
    }

    bool are_even_neighbors(Mask relation, unsigned first, unsigned second) const {
        unsigned difference = first ^ second;
        if (std::popcount(difference) != 2) return false;
        unsigned axis = difference & (0U - difference);
        return !(relation & bit(first ^ axis)) || !(relation & bit(second ^ axis));
    }

    bool three_face_path(Mask relation, unsigned start, unsigned end) const {
        if (are_even_neighbors(relation, start, end)) return true;
        unsigned difference = start ^ end;
        unsigned first = difference & (0U - difference), second = difference ^ first;
        for (unsigned axis = 0; axis < arity; ++axis) {
            unsigned extra = 1U << axis;
            if (difference & extra) continue;
            Mask face = relation & (bit(start) | bit(end) | bit(start ^ first ^ extra) |
                                    bit(start ^ second ^ extra));
            Mask seen = bit(start), queue = seen;
            while (queue) {
                unsigned row = pop_row(queue);
                for (Mask remaining = face & ~seen; remaining;) {
                    unsigned neighbor = pop_row(remaining);
                    if (are_even_neighbors(relation, row, neighbor)) {
                        if (neighbor == end) return true;
                        seen |= bit(neighbor);
                        queue |= bit(neighbor);
                    }
                }
            }
        }
        return false;
    }

    LocalChecks local_checks(Mask relation) const {
        LocalChecks checks;
        Mask unchecked = relation;
        while (unchecked) {
            Mask component = bit(std::countr_zero(unchecked)), queue = component;
            while (queue) {
                unsigned row = pop_row(queue);
                for (Mask remaining = relation & ~component; remaining;) {
                    unsigned neighbor = pop_row(remaining);
                    if (are_even_neighbors(relation, row, neighbor)) {
                        component |= bit(neighbor);
                        queue |= bit(neighbor);
                    }
                }
            }
            unchecked &= ~component;
            checks.even_components &= even_extension(component, component);
            if (!checks.three_face_paths) continue;
            for (Mask starts = component; starts && checks.three_face_paths;) {
                unsigned start = pop_row(starts);
                for (Mask ends = starts; ends;) {
                    unsigned end = pop_row(ends);
                    if (std::popcount(start ^ end) == 2 && !three_face_path(relation, start, end)) {
                        checks.three_face_paths = false;
                        break;
                    }
                }
            }
        }
        return checks;
    }

    unsigned shared_operations(Mask relation) const {
        unsigned operations = 15;
        for (unsigned label = 0; label < 2; ++label) {
            Mask color = label ? relation : full ^ relation;
            for (Mask first = color; first && operations;) {
                unsigned x = pop_row(first);
                for (Mask second = color; second && operations;) {
                    unsigned y = pop_row(second);
                    if (!(color & bit(x & y))) operations &= ~1U;
                    if (!(color & bit(x | y))) operations &= ~2U;
                    for (Mask third = color; third && (operations & 12);) {
                        unsigned z = pop_row(third);
                        if (!(color & bit((x & y) | (x & z) | (y & z)))) operations &= ~4U;
                        if (!(color & bit(x ^ y ^ z))) operations &= ~8U;
                    }
                }
            }
        }
        return operations;
    }
};

SmallMask facet(SmallMask relation, unsigned arity, unsigned axis, bool value) {
    SmallMask projected = 0;
    unsigned split = 1U << axis;
    for (unsigned row = 0; row < (1U << arity); ++row) {
        if (bool(row & split) != value || !(relation & bit(row))) continue;
        unsigned deleted = (row & (split - 1)) | ((row >> 1) & ~(split - 1));
        projected |= SmallMask{1} << deleted;
    }
    return projected;
}

std::vector<std::array<SmallMask, 10>> all_slices(const std::vector<SmallMask>& masks,
                                                  unsigned arity) {
    std::vector<std::array<SmallMask, 10>> slices(masks.size());
    for (std::size_t index = 0; index < masks.size(); ++index) {
        for (unsigned axis = 0; axis < arity; ++axis) {
            for (unsigned value = 0; value < 2; ++value) {
                slices[index][2 * axis + value] = facet(masks[index], arity, axis, value);
            }
        }
    }
    return slices;
}

template<typename Visitor>
void scan_orbit(Mask seed, const Cube& cube, Visitor visit) {
    std::unordered_set<Mask> seen{seed};
    std::vector<Mask> queue{seed};
    auto push = [&](Mask relation) {
        if (seen.insert(relation).second) queue.push_back(relation);
    };
    for (std::size_t index = 0; index < queue.size(); ++index) {
        Mask relation = queue[index];
        visit(relation);
        push(relation ^ cube.full);
        for (unsigned axis = 0; axis < cube.arity; ++axis) {
            push(cube.flipped(relation, axis));
            if (axis + 1 < cube.arity) push(cube.adjacent_swap(relation, axis));
        }
    }
}

struct Orbit {
    std::size_t representative;
    std::uint64_t weight;
};

std::vector<Orbit> lower_orbits(const std::vector<SmallMask>& masks, const Cube& cube) {
    std::unordered_map<SmallMask, std::size_t> indices;
    for (std::size_t index = 0; index < masks.size(); ++index) indices[masks[index]] = index;
    std::vector<bool> visited(masks.size());
    std::vector<Orbit> orbits;
    for (std::size_t index = 0; index < masks.size(); ++index) {
        if (visited[index]) continue;
        std::uint64_t weight = 0;
        scan_orbit(masks[index], cube, [&](Mask relation) {
            std::size_t member = indices.at(static_cast<SmallMask>(relation));
            assert(!visited[member]);
            visited[member] = true;
            ++weight;
        });
        orbits.push_back({index, weight});
    }
    return orbits;
}

int main(int argc, char** argv) {
    bool count_only = argc > 1 && std::string(argv[1]) == "--count-only";
    bool check_local = argc > 1 && std::string(argv[1]) == "--local";
    const Cube cube4(4), cube5(5), cube6(6);
    std::vector<SmallMask> both4;
    for (SmallMask relation = 0; relation <= cube4.full; ++relation) {
        if (cube4.is_delta(relation) && cube4.is_delta(cube4.full ^ relation)) {
            both4.push_back(relation);
        }
    }
    assert(both4.size() == 1256);
    std::array<bool, 65536> admissible4{};
    for (SmallMask mask : both4) admissible4[mask] = true;

    auto projections4 = all_slices(both4, 4);
    std::vector<SmallMask> both5;
    std::uint64_t faceted5 = 0;
    for (std::size_t low = 0; low < both4.size(); ++low) {
        for (std::size_t high = 0; high < both4.size(); ++high) {
            bool facets_allowed = true;
            for (unsigned cross = 0; cross < 8; ++cross) {
                if (!admissible4[projections4[low][cross] | (projections4[high][cross] << 8)]) {
                    facets_allowed = false;
                    break;
                }
            }
            if (!facets_allowed) continue;
            ++faceted5;
            SmallMask relation = both4[low] | (both4[high] << 16);
            if (cube5.antipodes_pass(relation)) {
                assert(cube5.is_delta(relation) && cube5.is_delta(cube5.full ^ relation));
                both5.push_back(relation);
            }
        }
    }
    assert(faceted5 == 71160 && both5.size() == 71128);
    std::cout << "Arity 5 facet candidates: " << faceted5 << ", complementary delta: "
              << both5.size() << std::endl;

    auto orbits5 = lower_orbits(both5, cube5);
    std::uint64_t total_orbit_weight = 0;
    for (auto [index, weight] : orbits5) total_orbit_weight += weight;
    assert(total_orbit_weight == both5.size());
    std::cout << "Arity 5 lower-face orbits: " << orbits5.size() << std::endl;

    auto projections5 = all_slices(both5, 5);
    std::unordered_set<SmallMask> admissible5(both5.begin(), both5.end());
    std::uint64_t faceted6 = 0, both6 = 0, reps6 = 0, both_covered = 0;
    std::uint64_t exactly_one_uncovered = 0, both_uncovered = 0, unknown_class = 0;
    std::array<std::uint64_t, 33> support_counts{}, uncovered_counts{};
    unsigned minimum_support = 33, minimum_gap_support = 33;
    Mask smallest_witness = 0, smallest_gap_witness = 0;
    std::uint64_t even_component_failures = 0, three_face_failures = 0;
    Mask even_component_witness = 0, three_face_witness = 0;

    for (auto [low, weight] : orbits5) {
        for (std::size_t high = 0; high < both5.size(); ++high) {
            bool facets_allowed = true;
            for (unsigned cross = 0; cross < 10; ++cross) {
                SmallMask cross_facet = projections5[low][cross] |
                                       (projections5[high][cross] << 16);
                if (!admissible5.contains(cross_facet)) {
                    facets_allowed = false;
                    break;
                }
            }
            if (!facets_allowed) continue;
            faceted6 += weight;
            Mask relation = Mask{both5[low]} | (Mask{both5[high]} << 32);
            if (!cube6.antipodes_pass(relation)) continue;
            both6 += weight;
            ++reps6;
            unsigned support = std::min(std::popcount(relation), std::popcount(~relation));
            support_counts[support] += weight;
            if (count_only) continue;
            if (check_local) {
                auto first_checks = cube6.local_checks(relation);
                auto second_checks = cube6.local_checks(~relation);
                if (!first_checks.even_components || !second_checks.even_components) {
                    even_component_failures += weight;
                    if (!even_component_witness)
                        even_component_witness = first_checks.even_components ? ~relation : relation;
                }
                if (!first_checks.three_face_paths || !second_checks.three_face_paths) {
                    three_face_failures += weight;
                    if (!three_face_witness)
                        three_face_witness = first_checks.three_face_paths ? ~relation : relation;
                }
            }
            bool covered = cube6.coverable(relation), complement_covered = cube6.coverable(~relation);
            if (covered && complement_covered) {
                both_covered += weight;
                continue;
            }
            if (covered || complement_covered) exactly_one_uncovered += weight;
            else both_uncovered += weight;
            uncovered_counts[support] += weight;
            Mask witness = covered ? ~relation : relation;
            if (!covered && !complement_covered) witness = std::min(relation, ~relation);
            if (support < minimum_support || (support == minimum_support && witness < smallest_witness)) {
                minimum_support = support;
                smallest_witness = witness;
            }
            if (!cube6.shared_operations(relation)) {
                unknown_class += weight;
                if (support < minimum_gap_support ||
                    (support == minimum_gap_support && witness < smallest_gap_witness)) {
                    minimum_gap_support = support;
                    smallest_gap_witness = witness;
                }
            }
        }
    }

    std::cout << "Arity 6 facet candidates: " << faceted6 << "\n"
              << "Arity 6 complementary delta: " << both6 << "\n"
              << "Arity 6 enumerated upper faces over lower-face orbit reps: " << reps6 << "\n";
    if (!count_only) {
        assert(both_covered + exactly_one_uncovered + both_uncovered == both6);
        std::cout << "Both fibers coverable: " << both_covered << "\n"
                  << "Exactly one fiber not coverable: " << exactly_one_uncovered << "\n"
                  << "Both fibers not coverable: " << both_uncovered << "\n"
                  << "Noncoverable and no common Schaefer operation: " << unknown_class << "\n";
        if (minimum_support <= 32) {
            std::cout << "Minimum smaller-fiber size with noncoverable fiber: " << minimum_support
                      << ", witness 0x" << std::hex << smallest_witness << std::dec << "\n";
        }
        if (minimum_gap_support <= 32) {
            std::cout << "Minimum smaller-fiber size also lacking an operation: " << minimum_gap_support
                      << ", witness 0x" << std::hex << smallest_gap_witness << std::dec << "\n";
        }
    }
    if (check_local) {
        std::cout << "Predicates with an even component not itself even-delta: "
                  << even_component_failures << ", first witness 0x" << std::hex
                  << even_component_witness << std::dec << "\n"
                  << "Predicates with a same-component distance-two pair lacking a three-face path: "
                  << three_face_failures << ", first witness 0x" << std::hex
                  << three_face_witness << std::dec << "\n";
    }
    std::cout << "Smaller-fiber size, complementary delta, with noncoverable fiber\n";
    for (unsigned size = 0; size <= 32; ++size) {
        std::cout << size << " " << support_counts[size] << " " << uncovered_counts[size] << "\n";
    }
}
```
