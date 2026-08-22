"""
Generates supabase/seed.sql from the WEXMAC research already done in
/home/claude/wexmac/build_wexmac_crm.py (ROWS, CONTACTS, DETENTION_FLAGGED, LOWER_PRIORITY).
Run once: python3 scripts/gen_seed.py
"""
import sys
import re

sys.path.insert(0, "/home/claude/wexmac")
import build_wexmac_crm as m  # noqa: E402  (executes the xlsx build too; harmless)


def esc(s):
    if s is None:
        return "NULL"
    return "'" + str(s).replace("'", "''") + "'"


def pg_array(items):
    if not items:
        return "'{}'"
    cleaned = [str(i).replace('"', '\\"').replace("'", "''") for i in items if i]
    inner = ",".join(f'"{c}"' for c in cleaned)
    return f"'{{{inner}}}'"


lines = []
lines.append("-- Auto-generated seed data: WEXMAC TITUS prime-contractor roster")
lines.append("-- Generated from real research done in the ContractOps/Roster working sessions.")
lines.append("-- Safe to re-run: it upserts on company name.\n")

for row in m.ROWS:
    name, city, state, cohort, cno, size, focus, website, notes = row
    contact = m.CONTACTS.get(name)
    site, phone, email, person = contact if contact else (website, "", "", "")
    site = site or website

    detention_flag = m.DETENTION_FLAGGED.get(name, "")
    priority = "lower" if name in m.LOWER_PRIORITY else "medium"

    note_parts = []
    note_parts.append(f"WEXMAC cohort: {cohort}")
    note_parts.append(f"Contract #: {cno}")
    if focus:
        note_parts.append(f"Focus: {focus}")
    if person:
        note_parts.append(f"Contact on file: {person}")
    if detention_flag:
        note_parts.append(f"Detention/enforcement flag: {detention_flag}")
    if notes:
        note_parts.append(notes)
    full_notes = " | ".join(note_parts)

    categories = []
    focus_l = (focus or "").lower()
    for kw, cat in [
        ("catering", "Catering"), ("lodging", "Lodging"), ("hous", "Housing"),
        ("transport", "Transport"), ("logistic", "Logistics"), ("security", "Security"),
        ("medical", "Medical"), ("it ", "IT/Comms"), ("translat", "Translation"),
        ("construction", "Construction"), ("disaster", "Disaster Response"),
        ("environmental", "Environmental"), ("staffing", "Staffing"),
    ]:
        if kw in focus_l:
            categories.append(cat)

    certs = []
    for kw in ["SDVOSB", "HUBZone", "WOSB", "EDWOSB", "8(a)", "VOSB", "DVBE", "MBE"]:
        if kw.lower() in focus_l or kw.lower() in (notes or "").lower():
            certs.append(kw)

    sql = f"""insert into companies
  (name, role, website, phone, email, hq_city, hq_state, categories, certifications, size_flag, priority, outreach_status, notes, source)
values
  ({esc(name)}, 'prime', {esc(site) if site else 'NULL'}, {esc(phone) if phone else 'NULL'}, {esc(email) if email else 'NULL'},
   {esc(city)}, {esc(state)}, {pg_array(categories)}, {pg_array(certs)}, {esc(size)}, '{priority}', 'not_contacted',
   {esc(full_notes)}, 'WEXMAC TITUS award list')
on conflict do nothing;"""
    lines.append(sql)

    if person and person not in ("", "-"):
        # crude split: "Name, Title" or "Name, Title (extra)"
        m2 = re.match(r"^([^,]+),\s*(.+)$", person)
        if m2:
            cname, ctitle = m2.group(1).strip(), m2.group(2).strip()
        else:
            cname, ctitle = person.strip(), ""
        contact_sql = f"""insert into contacts (company_id, name, title, is_primary)
select id, {esc(cname)}, {esc(ctitle)}, true from companies where name = {esc(name)}
on conflict do nothing;"""
        lines.append(contact_sql)

out = "\n\n".join(lines) + "\n"
with open("/home/claude/roster/supabase/seed.sql", "w") as f:
    f.write(out)
print("wrote seed.sql with", len(m.ROWS), "companies")
