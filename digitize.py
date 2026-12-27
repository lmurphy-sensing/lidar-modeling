"""Digitize the archived Zemax plot. Requires Pillow."""
from pathlib import Path
from statistics import median
from PIL import Image
import csv

root = Path(__file__).resolve().parent
im = Image.open(root/'paper/energy.png').convert('RGB')
assert im.size == (737, 500)
# Axis endpoints in screenshot pixels. Blue, green, red in legend order.
with (root/'radii.csv').open('w', newline='') as f:
    out = csv.writer(f)
    out.writerow(['field_deg','fraction','radius_um','row_min_um','row_max_um'])
    for field, channel in [(0,2),(14,1),(20,0)]:
        for fraction in (.5,.8,.9):
            y = round(387-288*fraction)
            values = []
            for row in range(y-2,y+3):
                xs = []
                for x in range(105,714):
                    rgb = im.getpixel((x,row))
                    if rgb[channel]-max(rgb[:channel]+rgb[channel+1:]) > 40:
                        xs.append(x)
                if xs:
                    values.append((median(xs)-104.5)*200/609)
            if len(values)<3:
                raise ValueError((field,fraction,values))
            result = [field,fraction,*[round(v,1) for v in (median(values),min(values),max(values))]]
            print(result)
            out.writerow(result)
