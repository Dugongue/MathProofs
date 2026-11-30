"""Reproduce the rotary-audit scaling example on two simulated sweep loops."""
from fractions import Fraction
from statistics import median
from time import perf_counter

from rotary_audit import audit, load_job


def sweep_job(station_count):
    stations = {}
    transitions = []
    for prefix in ("inspection", "recheck"):
        for i in range(station_count):
            name = f"{prefix}-{i}"
            stations[name] = Fraction(i, station_count)
            data = {"id": name, "from": name, "to": f"{prefix}-{(i + 1) % station_count}",
                    "turns": Fraction(1, station_count)}
            if i in (0, station_count // 4, station_count // 2, 3 * station_count // 4):
                cost = 0 if i == 0 else 1 if i == station_count // 2 else 7
                data["handoff"] = {"center": "1/2", "half_width": "1/10", "cost": cost}
            transitions.append(data)
    return load_job({"title": "Two sweep loops (simulated)", "home_turns": "0",
                     "travel_turns": ["-3/4", "3/4"], "reserve_turns": "1/20",
                     "stations": stations, "transitions": transitions})


def main():
    for per_loop in (100, 1000, 5000):
        job = sweep_job(per_loop)
        times = []
        for _ in range(3):
            start = perf_counter()
            report = audit(job, max_handoffs=2)
            times.append(perf_counter() - start)
            assert report["search_complete"] and report["selected_cost"] == 2
            assert len(report["plan"]["handoffs"]) == 2
        print(f"{len(job.stations):>5} stations and transitions | {report['states_tested']} cut sets "
              f"| median {median(times):.3f} s | cost {report['selected_cost']}")


if __name__ == "__main__":
    main()
