"""Search the founder's Dzongkha reference books (see docs/DZONGKHA_REFERENCE.md).

The books are NOT in this public repository. Put the three PDFs in one folder (default: $DZREF, else
<scratchpad>/dzref) with these names, then run:
    dictionary.pdf  - DDC Dzongkha-English (Pocket) Dictionary, 2nd ed., 2013
    grammar.pdf     - Karma Tshering & G. van Driem, The Grammar of Dzongkha (2019)

  python3 scripts/me/session-tools/dzref.py dict <word or English>   # dictionary entries, with PDF page
  python3 scripts/me/session-tools/dzref.py gram <word or term>      # grammar passages, with PDF page
  python3 scripts/me/session-tools/dzref.py page dict|gram <pdf page>   # render that page to PNG to look at it

Text is extracted once (pdftotext -raw) into <folder>/*.raw.txt. Cite the PRINTED page (shown as 'p.').
If dictionary.tagged.txt (from the private repository) is in the folder it is used: its damaged letters are repaired
and the marks are written out ([HON], [HONFORM], [OPP], [SYN], [ALSO], [SHORT]). Without it, the raw PDF text drops
stacked letters (རོང་ཁ for རྫོང་ཁ) and loses the marks: confirm on the page image ('page' mode).
"""
import os, re, subprocess, sys

D = os.environ.get('DZREF') or '/tmp/claude-0/-home-user-SOMA-PREPARATIONS-/0bd4e93e-965e-5d59-8f92-3f48621e7a2f/scratchpad/dzref'
TIB = re.compile(r'^[\u0F00-\u0FFF]')
OFFSET = {'dictionary': 13, 'grammar': 10}  # printed page = pdf page - offset


def pages(name):
    pdf, txt = os.path.join(D, name + '.pdf'), os.path.join(D, name + '.raw.txt')
    for better in (('dictionary.tagged.txt', 'dictionary.clean.txt') if name == 'dictionary' else ('grammar.txt',)):
        if os.path.exists(os.path.join(D, better)):
            return open(os.path.join(D, better), encoding='utf-8').read().split('\f')
    if not os.path.exists(txt):
        if not os.path.exists(pdf):
            sys.exit(f'{pdf} not found: get the books from the private reference repository (docs/DZONGKHA_REFERENCE.md) '
                     'or ask the founder to send them again.')
        subprocess.run(['pdftotext', '-raw', pdf, txt], check=True, stderr=subprocess.DEVNULL)
    return open(txt, encoding='utf-8').read().split('\f')


def entries():
    """Dictionary entries: a line starting in Dzongkha script begins an entry; following lines continue it."""
    for p, page in enumerate(pages('dictionary'), 1):
        cur = None
        for line in page.splitlines():
            if TIB.match(line) and re.search(r'\b(noun|verb|adj|adv|pron|part|interj|conj|postp|num|HON)\b', line):
                if cur:
                    yield p, cur
                cur = line.strip()
            elif cur and line.strip():
                cur += ' ' + line.strip()
        if cur:
            yield p, cur


def main():
    if len(sys.argv) < 2:
        sys.exit(__doc__)
    try:
        import signal
        signal.signal(signal.SIGPIPE, signal.SIG_DFL)
    except Exception:
        pass
    mode, term = sys.argv[1], ' '.join(sys.argv[2:])
    if mode == 'dict':
        hits = [(p, e) for p, e in entries() if term.lower() in e.lower()]
        hits.sort(key=lambda h: (not h[1].startswith(term), len(h[1])))
        for p, e in hits[:40]:
            print(f'[p.{p - OFFSET["dictionary"]}, pdf {p}] {e}')
        print(f'-- {len(hits)} entries')
    elif mode == 'page':
        book = {'dict': 'dictionary', 'gram': 'grammar'}[sys.argv[2]]
        p = int(sys.argv[3])
        out = os.path.join(D, f'{book}-{p}')
        subprocess.run(['pdftoppm', '-r', '150', '-f', str(p), '-l', str(p), '-png', '-singlefile',
                        os.path.join(D, book + '.pdf'), out], check=True)
        print(out + '.png')
    elif mode == 'gram':
        n = 0
        for p, page in enumerate(pages('grammar'), 1):
            lines = page.splitlines()
            for k, line in enumerate(lines):
                if term.lower() in line.lower():
                    para = ' '.join(lines[max(0, k - 2):k + 4])
                    n += 1
                    if n <= 25:
                        print(f'[p.{p - OFFSET["grammar"]}, pdf {p}] ' + re.sub(r'\s+', ' ', para)[:600] + '\n')
        print(f'-- {n} passages')
    else:
        sys.exit(__doc__)


if __name__ == '__main__':
    main()
