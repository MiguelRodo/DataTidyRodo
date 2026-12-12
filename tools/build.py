"""Generate the GitHub Pages site from the R package, using base R and Python 3."""

from pathlib import Path
from html import escape as e
import json, csv, re, subprocess, shutil

base = Path("docs")
base.mkdir(exist_ok=True)
(base / ".nojekyll").touch()
subprocess.run(["Rscript", "--vanilla", "tools/export.R"], check=True)
for f in ["style.css", "explore.js"]:
    shutil.copyfile("tools/" + f, base / f)
repo = "https://github.com/MiguelRodo/DataTidyRodo"


def page(filename, title, body):
    (base / filename).write_text(
        f'''<!doctype html>
<html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1">
<title>{e(title)} · DataTidyRodo</title><link rel="stylesheet" href="style.css"><script defer src="explore.js"></script></head>
<body><header><nav><a class="logo" href="index.html"><span class="mark" aria-hidden="true">{"<b></b>" * 9}</span>DataTidyRodo</a><a href="index.html#catalogue">Datasets</a><a href="index.html#install">Install</a><a href="{repo}">GitHub ↗</a></nav></header><main>{body}</main><footer class="between"><span>DataTidyRodo · Miguel Rodo</span><a href="{repo}/blob/main/LICENSE">Sources and reuse ↗</a></footer></body></html>''',
        encoding="utf8",
    )


def well(title, code):
    return f'<div class="well"><div class="between"><span class="eyebrow">{title}</span><button type="button" data-copy>Copy R code</button></div><pre><code>{e(code)}</code></pre></div>'


def clean(s):
    s = re.sub(r"\\url\{[^}]*\}", "", s)
    s = re.sub(r"\\(?:code|pkg|emph|strong|samp|file|var)\{([^}]*)\}", r"\1", s)
    return " ".join(s.replace("\\%", "%").split())


def embedded(x):
    return json.dumps(x, ensure_ascii=False).replace("<", r"\u003c")


topics = json.load(open("tools/topics.json"))
catalogue = list(csv.DictReader(open("inst/datasets.csv", encoding="utf8")))
cards = []
for entry in sorted(catalogue, key=lambda x: x["title"].lower()):
    n = entry["name"]
    title = entry["title"]
    topic = topics[n]
    rd = Path("man", n + ".Rd").read_text()

    def section(key):
        part = rd.split("\\" + key + "{", 1)[1]
        depth = 1
        for i, c in enumerate(part):
            if c == "{":
                depth += 1
            if c == "}":
                depth -= 1
            if not depth:
                return part[:i]
        raise ValueError(n)

    desc = clean(section("description"))
    fmt = section("format")
    intro = clean(fmt.split("\\describe")[0])
    src = clean(section("source"))
    url = re.search(r"\\url\{([^}]+)\}", section("source"))
    if url:
        src += " "
    with open("tools/site-cache/" + n + ".csv", encoding="utf8", newline="") as f:
        reader = csv.reader(f)
        fields = next(reader)
        rows = list(reader)
    types = Path("tools/site-cache/" + n + ".types").read_text().splitlines()
    definitions = {
        m[0]: clean(m[1])
        for m in re.findall(
            r"\\item\{\\code\{([^}]+)\}\}\{((?:[^{}]|\{[^{}]*\})*)\}", fmt
        )
    }
    if n == "data_tidy_malaria":
        definitions.update(
            pid="Synthetic participant identifier.",
            severity="Simulated severity score on a continuous scale.",
            sex="Simulated sex category.",
        )
        definitions.update(
            {
                k: "Simulated gene measurement " + k[5:] + " in arbitrary units."
                for k in fields
                if k.startswith("gene_")
            }
        )
    if n == "corr_mat_profit":
        definitions = {
            k: "Row measure, using the same order as the columns."
            if i == 0
            else "Correlation with " + k + "."
            for i, k in enumerate(fields)
        }
    assert set(fields) == set(definitions), (n, fields, definitions)
    assert len(rows) == int(entry["rows"])
    fieldrows = "".join(
        f"<tr><td>{e(k)}</td><td>{e(t)}</td><td>{e(definitions[k])}</td></tr>"
        for k, t in zip(fields, types)
    )
    measure = f"{entry['rows']} rows · {entry['columns']} columns"
    tag = f'<span class="tag" data-t="{topic}">{topic}</span>'
    haystack = e(
        " ".join([n, title, topic, desc, *fields, *definitions.values()]).lower()
    )
    cards.append(
        f'<a class="card" href="{n}.html" data-topic="{topic}" data-text="{haystack}">{tag}<h3>{e(title)}</h3><p>{e(desc)}</p><div class="between"><div><code>{n}</code><br>{measure}</div><span class="arrow" aria-hidden="true">→</span></div></a>'
    )
    load = well("Load in R", f'data("{n}", package = "DataTidyRodo")\nhead({n})')
    link = f'<a href="{e(url[1])}">Source file ↗</a>' if url else ""
    extra = (
        '<p class="hint">Display labels identify the measures. The R matrix itself has no row or column names.</p>'
        if n == "corr_mat_profit"
        else ""
    )
    page(
        n + ".html",
        title,
        f'''<a class="breadcrumb" href="index.html#catalogue">← All datasets</a>
 {tag}<h1>{e(title)}</h1><p class="lead">{e(desc)}</p><p>{e(intro)}</p>
 <div class="navline"><a href="#preview-title">Browse rows</a><a href="#dictionary">Column guide</a><a href="#source">Source</a></div>
 {load}
 <section><h2 id="preview-title">Browse rows</h2>{extra}
 <div class="tools"><input type="search" id="find" aria-label="Find values" placeholder="Find a value…"><select id="column" aria-label="Choose column"><option value="">All columns</option></select><button id="clear">Clear</button></div>
 <div class="scroll" tabindex="0" aria-label="Dataset rows"><table id="preview"><thead><tr><th>#</th>{"".join("<th>" + e(k) + "</th>" for k in fields)}</tr></thead><tbody></tbody></table></div>
 <div class="between"><span class="hint" id="range" aria-live="polite"></span><div class="tools"><button id="prev">Previous</button><button id="next">Next</button></div></div>
 <script type="application/json" id="fields">{embedded(fields)}</script><script type="application/json" id="rows">{embedded(rows)}</script></section>
 <section><h2 id="dictionary">Column guide</h2><input type="search" id="variable" class="dict-filter" placeholder="Find a column or definition…" aria-label="Filter column definitions"><p id="no-fields" hidden>No matching columns.</p><div class="scroll" tabindex="0" aria-label="Column definitions"><table class="dict"><thead><tr><th>Name</th><th>R type</th><th>Meaning</th></tr></thead><tbody>{fieldrows}</tbody></table></div></section>
 <section class="source" id="source"><h2>Source and reuse</h2><p>{e(src)}{link}</p><a href="{repo}/blob/main/man/{n}.Rd">R documentation ↗</a> · <a href="{repo}/blob/main/LICENSE">Reuse terms ↗</a></section>''',
    )
options = "".join(f"<option>{k}</option>" for k in sorted(set(topics.values())))
install = well(
    "Install from GitHub",
    'install.packages("remotes")\nremotes::install_github(\n  "MiguelRodo/DataTidyRodo"\n)',
)
page(
    "index.html",
    "Dataset catalogue",
    f"""<div class="hero" id="install"><div><div class="eyebrow">R package · {len(cards)} datasets</div><h1>Dataset catalogue</h1><p class="lead">Browse the teaching collection by topic or variable. Open a dataset to see its rows, column definitions, source and R code.</p></div>{install}</div>
<div id="catalogue" class="tools"><input type="search" id="search" aria-label="Search datasets" placeholder="Search datasets and variables…"><select id="topic" aria-label="Filter by topic"><option value="">All topics</option>{options}</select><small id="count" aria-live="polite"></small></div>
<div id="empty" hidden>No matching datasets. <button id="reset">Reset filters</button></div>
<div class="grid">{"".join(cards)}</div>""",
)
