# OddGeodesic.cpp

<!-- proof-file: OddGeodesic.cpp -->
<!-- proof-sha256: ec626c242aaab4b3a4121dee52c13d1d2e8173c3dc80b36bcdd56b9fdaecab63 -->

~~~~cpp
// Exhaustive pruning of shortest red-center paths in the eight-cube.
#include <array>
#include <bit>
#include <bitset>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <stdexcept>
#include <string>

namespace {
constexpr int n = 8;
constexpr int full = 255;
constexpr int start = 4;
constexpr int end = 11;
constexpr int max_edges = 20;
using Set = std::bitset<256>;

struct State {
    Set red;
    Set absent;
};

std::array<Set, 256> near;
std::array<Set, n> pinned_zero;
std::array<int, max_edges + 1> rows{};
std::array<int, max_edges> moves{};
std::array<std::uint64_t, max_edges + 1> visits{}, candidates{};
std::uint64_t nodes = 0;
std::uint64_t max_nodes = 0;
int lower = 9;
bool stopped = false;
int output_limit = 1000;
int emitted = 0;

int weight(int x) {
    return std::popcount(static_cast<unsigned>(x));
}

Set component(const Set& red, int x) {
    Set found;
    Set frontier;
    found.set(x);
    frontier.set(x);
    while (frontier.any()) {
        Set next;
        for (std::size_t u = frontier._Find_first(); u < 256; u = frontier._Find_next(u)) {
            next |= near[u];
        }
        frontier = next & red & ~found;
        found |= frontier;
    }
    return found;
}

std::array<int, 256> distances(const Set& red) {
    std::array<int, 256> distance;
    distance.fill(max_edges + 1);
    Set found;
    Set frontier;
    found.set(start);
    frontier.set(start);
    for (int d = 0; frontier.any(); ++d) {
        Set next;
        for (std::size_t u = frontier._Find_first(); u < 256; u = frontier._Find_next(u)) {
            distance[u] = d;
            next |= near[u];
        }
        frontier = next & red & ~found;
        found |= frontier;
    }
    return distance;
}

bool pin_consistent(const Set& red) {
    for (int a = 4; a < n; ++a) {
        if (component(red & pinned_zero[a], start).test(end)) {
            return false;
        }
    }
    return true;
}

bool normalized_helpers(State& st) {
    for (int a = 4; a < n; ++a) {
        const int x = 1 << a;
        const int y = x ^ 3;
        if (st.red.test(x)) {
            st.absent.set(y);
        }
        if (st.red.test(y)) {
            st.absent.set(x);
        }
    }
    return (st.red & st.absent).none();
}

bool check_two_step(State& st, int x, int y) {
    const int delta = x ^ y;
    const Set mids = near[x] & near[y];
    const Set available = mids & ~st.absent;
    const auto count = available.count();
    // A good four-face with connected red antipodes needs either an
    // antipodal pair of red middles or at least three red middles.
    if (count < 2) {
        return false;
    }
    Set paired;
    for (std::size_t u = available._Find_first(); u < 256; u = available._Find_next(u)) {
        if (available.test(u ^ delta)) {
            paired.set(u);
        }
    }
    if (count == 2 && paired.none()) {
        return false;
    }
    if (count == 2 || (count == 3 && paired.none())) {
        st.red |= available;
    } else if (count == 3) {
        st.red |= paired;
    }
    return (st.red & st.absent).none();
}

bool propagate(State& st, int j) {
    const int y = rows[j];
    int span = 0;
    for (int i = j - 1; i >= 0; --i) {
        span |= moves[i];
        const int x = rows[i];
        const int d = weight(x ^ y);
        const int gap = j - i;
        if (gap > 1 && d < 4) {
            return false;
        }
        if (gap < 3 || d != 4) {
            continue;
        }
        st.absent |= near[x] & near[y];
        const int outside = span ^ (x ^ y);
        if (gap == 3) {
            // The twelve blue pairs need their unique available helper.
            if (weight(outside) != 1) {
                return false;
            }
            for (int a = 1; a <= full; a <<= 1) {
                if ((x ^ y) & a) {
                    st.red.set(x ^ a ^ outside);
                    st.red.set(y ^ a ^ outside);
                }
            }
        } else if (span != full) {
            return false;
        }
    }
    if (!normalized_helpers(st)) {
        return false;
    }
    Set old;
    do {
        old = st.red;
        for (int i = 0; i + 2 <= j; ++i) {
            if (!check_two_step(st, rows[i], rows[i + 2])) {
                return false;
            }
        }
        if (!normalized_helpers(st)) {
            return false;
        }
    } while (old != st.red);
    return true;
}

bool canonical_pair(int seen, int step) {
    constexpr std::array<int, 2> groups{3, 240};
    for (int group : groups) {
        const int new_axes = group & step & ~seen;
        for (int a = 1; a <= full; a <<= 1) {
            if (new_axes & a & group) {
                if ((group & (a - 1) & ~seen & ~step) != 0) {
                    return false;
                }
            }
        }
    }
    return true;
}

void print_candidate(const State& st, int depth) {
    for (int i = 0; i <= depth; ++i) {
        std::cout << rows[i] << ' ';
    }
    std::cout << '|';
    for (std::size_t i = st.red._Find_first(); i < 256; i = st.red._Find_next(i)) {
        std::cout << ' ' << i;
    }
    std::cout << '|';
    for (std::size_t i = st.absent._Find_first(); i < 256; i = st.absent._Find_next(i)) {
        std::cout << ' ' << i;
    }
    std::cout << '\n';
}

void search(const State& st, int depth, int seen, int limit) {
    if (stopped) {
        return;
    }
    if (max_nodes != 0 && nodes == max_nodes) {
        stopped = true;
        return;
    }
    ++nodes;
    ++visits[depth];
    const int x = rows[depth];
    if (x == end) {
        if (depth >= lower && seen == full) {
            ++candidates[depth];
            if (emitted < output_limit) {
                print_candidate(st, depth);
                ++emitted;
            }
        }
        return;
    }
    if (depth >= limit || depth == max_edges) {
        return;
    }
    const int missing = full ^ seen;
    const int required_flips = weight(x ^ end) + 2 * weight(missing & ~(x ^ end));
    if (required_flips > 2 * (limit - depth)) {
        return;
    }
    const bool end_adjacent = near[x].test(end);
    for (std::size_t y = near[x]._Find_first(); y < 256; y = near[x]._Find_next(y)) {
        if (end_adjacent && static_cast<int>(y) != end) {
            continue;
        }
        if (st.absent.test(y)) {
            continue;
        }
        const int step = x ^ static_cast<int>(y);
        if (!canonical_pair(seen, step)) {
            continue;
        }
        rows[depth + 1] = static_cast<int>(y);
        moves[depth] = step;
        State candidate = st;
        candidate.red.set(y);
        if (!propagate(candidate, depth + 1)) {
            continue;
        }
        const auto dist = distances(candidate.red);
        if (dist[y] != depth + 1 ||
            (dist[end] <= max_edges && (dist[end] < lower || !pin_consistent(candidate.red)))) {
            continue;
        }
        search(candidate, depth + 1, seen | step, std::min(limit, dist[end]));
        if (stopped) {
            return;
        }
    }
}

}  // namespace

int main(int argc, char** argv) {
    if (argc > 1) {
        lower = std::stoi(argv[1]);
    }
    if (argc > 2) {
        max_nodes = std::stoull(argv[2]);
    }
    if (argc > 3) {
        output_limit = std::stoi(argv[3]);
    }
    int limit = max_edges;
    if (argc > 4) {
        limit = std::stoi(argv[4]);
    }
    if (lower < 1 || limit < lower || limit > max_edges) {
        throw std::invalid_argument("need 1 <= lower <= limit <= 20");
    }
    for (int x = 0; x <= full; ++x) {
        for (int a = 0; a < n; ++a) {
            if (!(x & (1 << a))) {
                pinned_zero[a].set(x);
            }
            for (int b = a + 1; b < n; ++b) {
                near[x].set(x ^ (1 << a) ^ (1 << b));
            }
        }
    }
    rows[0] = start;
    State st;
    st.red.set(start).set(end);
    st.absent.set(1).set(2).set(7).set(8);
    const auto then = std::chrono::steady_clock::now();
    search(st, 0, 0, limit);
    for (int i = 0; i <= limit; ++i) {
        std::cerr << i << " visits " << visits[i] << " candidates " << candidates[i] << '\n';
    }
    const auto elapsed = std::chrono::duration<double>(std::chrono::steady_clock::now() - then).count();
    std::cerr << "nodes " << nodes << " stopped " << stopped << " emitted " << emitted
              << " seconds " << elapsed << '\n';
}
~~~~
