"""python reproduce.py /path/to/data.npz — regenerate the bundled audit CSV."""
import csv, struct, sys, zipfile, ast
from pathlib import Path

def extract(source, output):
    def values(name, count):
        with source.open(name + '.npy') as f:
            assert f.read(8) == b'\x93NUMPY\x01\x00'
            n = int.from_bytes(f.read(2), 'little')
            h = ast.literal_eval(f.read(n).decode().strip())
            assert h['descr'] == '<i8' and not h['fortran_order']
            assert h['shape'][1] == 20
            return struct.unpack('<' + str(count) + 'q', f.read(count * 8))
    n = 1000 * 20
    clicks, indexes, lengths, kinds = [values(k,n) for k in ('click','click_idx','slate_lengths','interaction_type')]
    slates = values('slate',n*25)
    with open(output,'w',newline='',encoding='utf-8') as f:
        writer = csv.writer(f)
        writer.writerow(['UserRow','Step','Channel','Depth','Rank','Outcome'])
        for j,(click,idx,length,kind) in enumerate(zip(clicks,indexes,lengths,kinds)):
            if click == 0: continue
            slate = slates[j*25:(j+1)*25]
            assert slate[0] == 1 and 1 <= length <= 26
            depth = length - 1
            known = click > 2 and 0 < idx < 25 and idx <= depth and slate[idx] == click
            outcome = 'Ranked' if known else ('NoClick' if click == 1 else 'Unresolved')
            writer.writerow([j//20+1,j%20+1,{1:'Search',2:'Recommendations',0:'Unknown'}[kind],depth,idx if known else 0,outcome])

if __name__ == '__main__':
    with zipfile.ZipFile(sys.argv[1]) as archive:
        extract(archive,Path(__file__).with_name('events.csv'))
