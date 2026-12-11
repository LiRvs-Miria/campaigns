import subprocess, sys, os
cid, src, dst = sys.argv[1], sys.argv[2], sys.argv[3]
HERE = os.path.dirname(os.path.abspath(__file__))
pred = os.path.join(HERE, "..", "test", f"{cid}.sh")
def interesting(lines):
    p = dst + ".try"
    with open(p, "w") as f: f.writelines(lines)
    r = subprocess.run([pred, p], capture_output=True)
    os.remove(p)
    return r.returncode != 0
lines = open(src).readlines()
assert interesting(lines), "seed not interesting"
n = len(lines)
chunk = max(1, n // 2)
while chunk >= 1:
    i = 0
    while i < len(lines):
        cand = lines[:i] + lines[i+chunk:]
        if len(cand) < len(lines) and interesting(cand):
            lines = cand
        else:
            i += chunk
    if chunk == 1: break
    chunk = max(1, chunk // 2)
with open(dst, "w") as f: f.writelines(lines)
print(f"{cid}: {n} -> {len(lines)} lines, {os.path.getsize(dst)} bytes")
