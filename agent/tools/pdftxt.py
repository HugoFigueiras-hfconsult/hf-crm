"""Text aus einer PDF ziehen, ohne Zusatzbibliotheken.

Aufruf: python -I agent/tools/pdftxt.py <datei.pdf> [max_zeichen]
Entpackt die Textströme (FlateDecode) und gibt die Textbausteine (Tj/TJ) aus.
Reicht für Portal-PDFs (Tarifnamen, Beiträge, Merkmale). Umlaute erscheinen je nach
Schriftkodierung als Ersatzzeichen.
"""
import re
import sys
import zlib


def main() -> None:
    path = sys.argv[1]
    limit = int(sys.argv[2]) if len(sys.argv) > 2 else 20000
    data = open(path, "rb").read()
    pages = len(re.findall(rb"/Type\s*/Page[^s]", data))
    parts = []
    for m in re.finditer(rb"stream\r?\n(.*?)\r?\nendstream", data, re.S):
        raw = m.group(1)
        try:
            raw = zlib.decompress(raw)
        except Exception:
            continue
        for single, array in re.findall(rb"\((.*?)\)\s*Tj|\[(.*?)\]\s*TJ", raw, re.S):
            chunk = single or re.sub(rb"\)\s*-?\d+\.?\d*\s*\(", b"", array)
            parts.append(chunk.decode("latin-1", "replace"))
    text = " ".join(parts)
    sys.stdout.reconfigure(encoding="utf-8")
    print(f"Seiten: {pages} · Zeichen: {len(text)}")
    print(text[:limit])


if __name__ == "__main__":
    main()
