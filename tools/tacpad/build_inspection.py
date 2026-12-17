"""Stretch only the stable portion of the R3 wrist check for nine-second testing."""
from pathlib import Path
from struct import pack_into, unpack_from

anims = Path(__file__).resolve().parents[2] / "addons/62stb_compat_tcp_tacpad/anims"
clip = bytearray((anims / "wrist_check.rtm").read_bytes())
frames, bones = unpack_from("<II", clip, 20)
start = 28 + 32 * bones
step = 4 + 80 * bones
assert clip[:8] == b"RTM_0101" and (frames, bones) == (91, 67)
assert len(clip) == start + frames * step
for i in range(frames):
    offset = start + i * step
    assert abs(unpack_from("<f", clip, offset)[0] - i / 90) < 1e-6
    # One second up, seven reading, one down. All bone matrices stay intact.
    ticks = i + 6 * min(30, max(0, i - 30))
    pack_into("<f", clip, offset, ticks / 270)
(anims / "wrist_inspect.rtm").write_bytes(clip)
