"""The same events twice: once as a batch, once as a stream with a 5-minute window."""
# (minute the reading arrived, temperature)
EVENTS = [(0, 21), (1, 22), (3, 21), (6, 22), (7, 78), (9, 81), (11, 80), (12, 24), (16, 22), (18, 21)]
WINDOW = 5

print("Batch: wait for the end, then process everything together")
temps = [t for _, t in EVENTS]
print(f"   ready at minute {EVENTS[-1][0] + 1}: average {sum(temps) / len(temps):.1f}, highest {max(temps)}")

print(f"Stream: a result for every {WINDOW}-minute window, as soon as it closes")
start, inside = 0, []
for minute, temp in EVENTS + [(20, None)]:
    while minute >= start + WINDOW:
        if inside:
            avg = sum(inside) / len(inside)
            print(f"   ready at minute {start + WINDOW:>2}: average {avg:.1f}" + ("   ALERT" if avg > 50 else ""))
        start, inside = start + WINDOW, []
    if temp is not None:
        inside.append(temp)
