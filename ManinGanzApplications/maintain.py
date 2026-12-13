"""Update a 1,000-question catalogue from a reviewed JSON batch or rebuild its views."""
import csv
import io
import json
import re
import sys
from collections import Counter
from datetime import date
from html import escape
from pathlib import Path
from tempfile import NamedTemporaryFile
from urllib.parse import urlsplit

ROOT = Path(__file__).resolve().parent
DB = ROOT / 'Catalogue.json'
KEYS = 'tier field area title question why evidence note source year url alt'.split()
HEAD = ['Priority tier','Field','Topic','Problem','Question','Why it matters',
        'Evidence level','Status note','Source','Source year or live','Source URL','Further reading URL']
TIERS = ['Landmark','Field priority','Focused problem']


def check(ok, message):
    if not ok:
        raise ValueError(message)


def url(value):
    parts = urlsplit(value)
    return parts.scheme == 'https' and parts.hostname and not parts.username


def validate(d):
    active, archive, pool = d['active'], d['retired'], d['reserve']
    check(len(active) == 1000, 'Expected 1,000 active questions')
    published = active + archive
    ids = {r['id'] for r in published}
    check(ids == set(range(1,len(published)+1)), 'Missing or repeated ID')
    check(all(r['label']==f"{r['id']:04d}" for r in published), 'ID label mismatch')
    check({r['replacement'] for r in archive} == set(range(1001,len(published)+1)),
          'Incomplete replacement history')
    for r in archive:
        p = r['proof']
        check(r['replacement']>r['id'] and r['summary'].strip(), 'Invalid event')
        check(r['kind'] in ('Draft','External'), 'Use Draft or External for complete answers')
        check(url(p) or (re.fullmatch(r'[\w-]+\.(md|html|pdf)',p) and (ROOT/p).is_file()),
              f'Missing proof or invalid URL {p}')
    for r in pool:
        check(set(r)==set(KEYS), 'Reserve rows should contain exactly '+', '.join(KEYS))
    rows = published + pool
    for r in rows:
        check(all(isinstance(r[k],str) and (r[k].strip() or k in ('area','why','alt')) for k in KEYS),
              f"Incomplete entry {r.get('title')}")
        check(r['tier'] in TIERS and (r['tier']!='Landmark' or r['why'].strip()), 'Check tier and rationale')
        check(url(r['url']) and (not r['alt'] or url(r['alt'])), f"Check sources for {r['title']}")
    for k in ('title','question','url'):
        seen = set()
        for r in rows:
            norm = ' '.join(r[k].casefold().split()) if k!='url' else r[k].rstrip('/')
            check(norm not in seen, f'Duplicate {k} for '+r['title'])
            seen.add(norm)


def update(d, batch):
    check(set(batch)<= {'date','add','retire'}, 'Unexpected batch field')
    today = batch['date']
    check(date.fromisoformat(today)>=date.fromisoformat(d['date']), 'Out-of-order date')
    d['date'] = today
    d['reserve'].extend(batch.get('add',[]))
    validate(d)
    batch_rows = batch.get('retire',[])
    check(len(batch_rows)<=len(d['reserve']), 'Source more replacements before closing these entries')
    remaining = {r['id']:r for r in d['active']}
    fresh = []
    for old,kind,summary,proof in batch_rows:
        check(type(old) is int and old in remaining, f'Inactive or repeated ID {old}')
        n = 1001 + len(d['retired'])
        oldrow = remaining.pop(old)
        d['retired'].append(dict(oldrow,kind=kind,summary=summary,proof=proof,replacement=n,closed=today))
        fresh.append(dict(d['reserve'].pop(0),id=n,label=f'{n:04d}',added=today))
    d['active'] = list(remaining.values()) + fresh
    validate(d)


def csv_view(d, key):
    buf = io.StringIO(newline='')
    writer = csv.writer(buf)
    ids = [] if key=='reserve' else ['id']
    extra = ['kind','summary','proof','replacement','closed'] if key=='retired' else []
    writer.writerow((['ID'] if ids else [])+HEAD+[k.title() for k in extra]+['Catalogue date'])
    for r in d[key]:
        writer.writerow([r[k] for k in ids+KEYS+extra]+[d['date']])
    return '\ufeff'+buf.getvalue()


def browser(d):
    a, h = d['active'], d['retired']
    tiers = Counter(r['tier'] for r in a)
    archive = []
    for r in reversed(h):
        label = r['label']
        n = f"{r['replacement']:04d}"
        dest = r['proof']
        if dest.endswith('.md') and (ROOT/'Reader.html').exists():
            anchor = dest[:-3]
            if f'<article id="{anchor}">' in (ROOT/'Reader.html').read_text('utf8'):
                dest = 'Reader.html#'+anchor
        statement = r.get('math') or escape(r['question'])
        archive.append(f"""<article id="p{label}"><a class="num" href="#p{label}">{label}</a>
<div class="text"><div class="meta">{escape(r['closed'])} · {escape(r['field'])}</div>
<h2>{escape(r['title'])}</h2><p>{statement}</p><p class="why">{escape(r['summary'])}</p></div>
<aside><span class="tag">{r['kind']}</span><br><a href="{escape(dest)}">Read answer ↗</a><br>
<a href="{escape(r['url'])}">Original question ↗</a><br><a href="#p{n}">Replacement {n}</a></aside></article>""")
    parts = dict(DATE=d['date'],RESERVE=len(d['reserve']),TOTAL=len(h),
                 DRAFTS=sum(r['kind']=='Draft' for r in h),EXTERNAL=sum(r['kind']=='External' for r in h),
                 FIELDS=len(set(r['field'] for r in a)),LANDMARKS=tiers[TIERS[0]],
                 PRIORITIES=tiers[TIERS[1]],FOCUSED=tiers[TIERS[2]],ARCHIVE='\n'.join(archive),
                 ROWS=json.dumps(a,ensure_ascii=False,separators=(',',':')).replace('<',r'\u003c'))
    return re.sub(r'__([A-Z]+)__',lambda m:str(parts[m[1]]),d['template'])


def save(d):
    views = {DB:json.dumps(d,ensure_ascii=False,indent=1)+'\n',
             ROOT/'Current-1000.csv':csv_view(d,'active'), ROOT/'Archive.csv':csv_view(d,'retired'),
             ROOT/'Reserve.csv':csv_view(d,'reserve'), ROOT/'Current-1000.html':browser(d)}
    staged = {}
    try:
        for target, content in views.items():
            with NamedTemporaryFile('w',dir=ROOT,delete=False,encoding='utf8',newline='') as f:
                staged[target]=Path(f.name)
                f.write(content)
        # The canonical file is always a complete transaction. Views can be regenerated from it.
        for target, tmp in staged.items():
            tmp.replace(target)
    finally:
        for path in staged.values():
            path.unlink(missing_ok=True)


def main():
    check(len(sys.argv)<=2, 'Usage: python maintain.py [batch.json]')
    lock = ROOT/'.catalogue.lock'
    lock.touch(exist_ok=False)
    try:
        d=json.loads(DB.read_text('utf8'))
        validate(d)
        if len(sys.argv)==2:
            update(d,json.loads(Path(sys.argv[1]).read_text('utf-8-sig')))
        save(d)
        print({k:len(d[k]) for k in ('active','retired','reserve')})
    finally:
        lock.unlink()


if __name__=='__main__':
    main()

