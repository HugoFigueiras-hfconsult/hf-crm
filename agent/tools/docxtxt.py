"""Text aus einer Word-Datei (.docx) ziehen, z. B. aus einem Teams-Transkript.

Aufruf: python -I agent/tools/docxtxt.py <datei.docx> [max_zeichen]
Liest word/document.xml und gibt den Text absatzweise aus. Bilder werden ignoriert.
"""
import re
import sys
import zipfile
from html import unescape


def main() -> None:
    path = sys.argv[1]
    limit = int(sys.argv[2]) if len(sys.argv) > 2 else 200000
    with zipfile.ZipFile(path) as z:
        xml = z.read("word/document.xml").decode("utf-8")
    paragraphs = []
    for p in re.findall(r"<w:p[ >].*?</w:p>", xml, re.S):
        texts = re.findall(r"<w:t[^>]*>(.*?)</w:t>", p, re.S)
        line = unescape("".join(texts)).strip()
        if line:
            paragraphs.append(line)
    text = "\n".join(paragraphs)
    sys.stdout.reconfigure(encoding="utf-8")
    print(f"Absätze: {len(paragraphs)} · Zeichen: {len(text)}")
    print(text[:limit])


if __name__ == "__main__":
    main()
