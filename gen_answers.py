# -*- coding: utf-8 -*-
"""Generate 800x800 plate images + answer-reveal RGBA images for the iOS app,
replicating the web tool's masking math exactly."""
import os
import numpy as np
from PIL import Image, ImageDraw, ImageFont

PS = 800
APP = os.path.expanduser("~/workspace/se-mang-ipa/SeMangBeiTu")
WEB = os.path.expanduser("~/workspace/ts-spaces/se-ruo-bei-tu-gong-ju/assets/plates")
FONT = "/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf"

NUM_ANSWERS = {
    1: "12", 2: "8", 3: "6", 4: "29", 5: "57", 6: "5", 7: "3", 8: "15",
    9: "74", 10: "2", 11: "6", 12: "97", 13: "45", 14: "5", 15: "7",
    16: "16", 17: "73", 18: None, 19: None, 20: None, 21: None,
    22: "26", 23: "42", 24: "35", 25: "96",
}

def fg_of(rgb):
    a = rgb.astype(np.int16)
    mx = a.max(axis=2)
    mn = a.min(axis=2)
    return np.clip((mx - mn - 25) / 60.0, 0, 1)

def digit_mask(text):
    maxlen = len(text)
    if maxlen <= 2:
        fs = int(PS * 0.52)
    elif maxlen == 3:
        fs = int(PS * 0.385)
    elif maxlen <= 5:
        fs = int(PS * 0.25)
    else:
        fs = int(PS * 0.175)
    font = ImageFont.truetype(FONT, fs)
    probe = ImageDraw.Draw(Image.new("L", (8, 8)))
    w = probe.textlength(text, font=font)
    if w > PS * 0.8:
        fs = int(fs * (PS * 0.8) / w)
        font = ImageFont.truetype(FONT, fs)
    sw = max(1, int(fs * 0.10))
    img = Image.new("L", (PS, PS), 0)
    d = ImageDraw.Draw(img)
    d.text((PS / 2, PS / 2), text, font=font, fill=255,
           stroke_width=sw, stroke_fill=255, anchor="mm")
    return np.asarray(img).astype(np.float32) / 255.0

def make_answer(plate800_rgb, m):
    fg = fg_of(plate800_rgb)
    keep = m * (0.12 + 0.88 * fg)
    alpha = np.round(255 * keep).astype(np.uint8)
    out = np.dstack([plate800_rgb, alpha])
    return Image.fromarray(out, "RGBA")

def load800(path):
    im = Image.open(path).convert("RGB")
    if im.size != (PS, PS):
        im = im.resize((PS, PS), Image.LANCZOS)
    return im

# --- plates 1..38 ---
for n in range(1, 39):
    plate = load800(os.path.join(APP, "ishihara-38-test-plates-%d.png" % n))
    plate.save(os.path.join(APP, "ishihara-38-test-plates-%d.png" % n))
    rgb = np.asarray(plate)
    if n >= 26:
        lm = Image.open(os.path.join(WEB, "plate-%d-mask.png" % n)).convert("L")
        if lm.size != (PS, PS):
            lm = lm.resize((PS, PS), Image.LANCZOS)
        m = np.asarray(lm).astype(np.float32) / 255.0
    elif NUM_ANSWERS[n] is not None:
        m = digit_mask(NUM_ANSWERS[n])
    else:
        m = np.zeros((PS, PS), dtype=np.float32)  # 18-21: reveal nothing
    ans = make_answer(rgb, m)
    ans.save(os.path.join(APP, "answer-%d.png" % n))
    print("plate", n, "done")

# --- animals 1..10 ---
for n in range(1, 11):
    plate = load800(os.path.join(WEB, "animal-%d.png" % n))
    plate.save(os.path.join(APP, "animal-%d.png" % n))
    rgb = np.asarray(plate)
    lm = Image.open(os.path.join(WEB, "animal-%d-mask.png" % n)).convert("L")
    if lm.size != (PS, PS):
        lm = lm.resize((PS, PS), Image.LANCZOS)
    m = np.asarray(lm).astype(np.float32) / 255.0
    ans = make_answer(rgb, m)
    ans.save(os.path.join(APP, "animal-answer-%d.png" % n))
    print("animal", n, "done")

# --- previews: full reveal (answer over white) for spot checks ---
prev_dir = "/tmp/plate-preview"
os.makedirs(prev_dir, exist_ok=True)
def preview(name, plate_path, ans_path):
    base = Image.new("RGBA", (PS, PS), (255, 255, 255, 255))
    ans = Image.open(ans_path)
    base.alpha_composite(ans)
    base.convert("RGB").resize((400, 400)).save(os.path.join(prev_dir, name + "-full.png"))
    # 50% crossfade: plate at 50% over answer-over-white
    plate = Image.open(plate_path).convert("RGBA")
    plate.putalpha(128)
    mid = Image.new("RGBA", (PS, PS), (255, 255, 255, 255))
    mid.alpha_composite(ans)
    mid.alpha_composite(plate)
    mid.convert("RGB").resize((400, 400)).save(os.path.join(prev_dir, name + "-half.png"))

for n in (1, 9, 18, 22, 26, 30):
    preview("plate%d" % n,
            os.path.join(APP, "ishihara-38-test-plates-%d.png" % n),
            os.path.join(APP, "answer-%d.png" % n))
preview("animal1", os.path.join(APP, "animal-1.png"), os.path.join(APP, "animal-answer-1.png"))
print("previews in", prev_dir)
