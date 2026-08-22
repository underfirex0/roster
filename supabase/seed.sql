-- Auto-generated seed data: WEXMAC TITUS prime-contractor roster

-- Generated from real research done in the ContractOps/Roster working sessions.

-- Safe to re-run: it upserts on company name.


insert into companies
  (name, role, website, phone, email, hq_city, hq_state, categories, certifications, size_flag, priority, outreach_status, notes, source)
values
  ('Active Deployment Systems, LLC', 'prime', 'activedeployment.com', NULL, NULL,
   'San Marcos', 'TX', '{"Catering","Housing","Disaster Response"}', '{}', 'Not flagged small in this notice', 'medium', 'not_contacted',
   'WEXMAC cohort: Original 59 (Sep 2025) | Contract #: N00023-25-D-0091 | Focus: Disaster/emergency temporary housing, catering, sanitation; GSA base life-support contractor | GAO bid protest B-422424 (2024) re: CBP temporary detention facility, Eagle Pass, TX. Company site describes itself as small business despite no flag in this notice — verify current size status.', 'WEXMAC TITUS award list')
on conflict do nothing;

insert into companies
  (name, role, website, phone, email, hq_city, hq_state, categories, certifications, size_flag, priority, outreach_status, notes, source)
values
  ('Acuity International LLC', 'prime', 'acuityinternational.com', '(703) 261-1110', NULL,
   'Reston', 'VA', '{"Medical"}', '{}', 'Not flagged small', 'lower', 'not_contacted',
   'WEXMAC cohort: Original 59 (Sep 2025) | Contract #: N00023-25-D-0092 | Focus: Not independently verified this session — large diversified govcon (medical, training, munitions response) by public reputation | Contact on file: Anthony "Tony" Corbi, CEO | Verify focus and site directly.', 'WEXMAC TITUS award list')
on conflict do nothing;

insert into contacts (company_id, name, title, is_primary)
select id, 'Anthony "Tony" Corbi', 'CEO', true from companies where name = 'Acuity International LLC'
on conflict do nothing;

insert into companies
  (name, role, website, phone, email, hq_city, hq_state, categories, certifications, size_flag, priority, outreach_status, notes, source)
values
  ('Apex Site Services', 'prime', 'apexsites.com', '972-920-6266', 'admin@apexsites.com',
   'Waxahachie', 'TX', '{}', '{}', 'Small business', 'medium', 'not_contacted',
   'WEXMAC cohort: Original 59 (Sep 2025) | Contract #: N00023-25-D-0093 | Focus: Not independently verified — research needed | Contact on file: Jon Garrett, CEO (per SignalHire — verify)', 'WEXMAC TITUS award list')
on conflict do nothing;

insert into contacts (company_id, name, title, is_primary)
select id, 'Jon Garrett', 'CEO (per SignalHire — verify)', true from companies where name = 'Apex Site Services'
on conflict do nothing;

insert into companies
  (name, role, website, phone, email, hq_city, hq_state, categories, certifications, size_flag, priority, outreach_status, notes, source)
values
  ('Aspen Medical USA', 'prime', 'aspenmedicalusa.com', NULL, NULL,
   'Washington', 'DC', '{"Medical","Staffing"}', '{}', 'Small business', 'medium', 'not_contacted',
   'WEXMAC cohort: Original 59 (Sep 2025) | Contract #: N00023-25-D-0094 | Focus: CONFIRMED — deployable medical services / medical staffing; US arm of Australian global healthcare provider Aspen Medical | Contact on file: Parent: Aspen Medical (Australia); global deployable healthcare services — verify current US-entity contact directly', 'WEXMAC TITUS award list')
on conflict do nothing;

insert into contacts (company_id, name, title, is_primary)
select id, 'Parent: Aspen Medical (Australia); global deployable healthcare services — verify current US-entity contact directly', '', true from companies where name = 'Aspen Medical USA'
on conflict do nothing;

insert into companies
  (name, role, website, phone, email, hq_city, hq_state, categories, certifications, size_flag, priority, outreach_status, notes, source)
values
  ('Aspetto Inc.', 'prime', 'aspetto.com', '(540) 547-8487', 'logistics@aspettoinc.com',
   'Fredericksburg', 'VA', '{}', '{"HUBZone","8(a)"}', 'Small business', 'medium', 'not_contacted',
   'WEXMAC cohort: Original 59 (Sep 2025) | Contract #: N00023-25-D-0095 | Focus: CONFIRMED — NIJ-certified body armor, ballistic gear, tactical equipment manufacturer; 8(a)/HUBZone; holds a $128M DHS/CBP body-armor IDIQ | Contact on file: Abbas Haider, Founder/CEO; Robert Davis, COO', 'WEXMAC TITUS award list')
on conflict do nothing;

insert into contacts (company_id, name, title, is_primary)
select id, 'Abbas Haider', 'Founder/CEO; Robert Davis, COO', true from companies where name = 'Aspetto Inc.'
on conflict do nothing;

insert into companies
  (name, role, website, phone, email, hq_city, hq_state, categories, certifications, size_flag, priority, outreach_status, notes, source)
values
  ('Asset Protection & Security Services LP', 'prime', 'asset-security-pro.com', '(361) 906-1552', 'ron.gates@asset-security-pro.com',
   'Corpus Christi', 'TX', '{"Security"}', '{}', 'Not flagged small', 'medium', 'not_contacted',
   'WEXMAC cohort: Original 59 (Sep 2025) | Contract #: N00023-25-D-0096 | Focus: Possibly security/guard services (name-implied) — not independently confirmed | Contact on file: Charles S. Mandel, President/Founder; Ron Gates, contact | Research needed.', 'WEXMAC TITUS award list')
on conflict do nothing;

insert into contacts (company_id, name, title, is_primary)
select id, 'Charles S. Mandel', 'President/Founder; Ron Gates, contact', true from companies where name = 'Asset Protection & Security Services LP'
on conflict do nothing;

insert into companies
  (name, role, website, phone, email, hq_city, hq_state, categories, certifications, size_flag, priority, outreach_status, notes, source)
values
  ('ATCO Frontec USA', 'prime', 'frontec.atco.com', '(833) 603-2983', NULL,
   'Houston', 'TX', '{"Lodging","Disaster Response"}', '{}', 'Not flagged small', 'lower', 'not_contacted',
   'WEXMAC cohort: Original 59 (Sep 2025) | Contract #: N00023-25-D-0097 | Focus: CONFIRMED — base camp/remote workforce lodging, facilities O&M, disaster response; part of ATCO Ltd (large Canadian parent) | Contact on file: US office: 20333 State Highway 249, Chasewood Bldg #1 Ste 200, Houston TX. Parent: ATCO Ltd (large Canadian holding company)', 'WEXMAC TITUS award list')
on conflict do nothing;

insert into contacts (company_id, name, title, is_primary)
select id, 'US office: 20333 State Highway 249', 'Chasewood Bldg #1 Ste 200, Houston TX. Parent: ATCO Ltd (large Canadian holding company)', true from companies where name = 'ATCO Frontec USA'
on conflict do nothing;

insert into companies
  (name, role, website, phone, email, hq_city, hq_state, categories, certifications, size_flag, priority, outreach_status, notes, source)
values
  ('Beachview Logistics US Inc.', 'prime', 'beachviewlogistics.com', '(912) 510-3800', 'logistics@beachview.net',
   'Brunswick', 'GA', '{"Logistics"}', '{}', 'Not flagged small', 'medium', 'not_contacted',
   'WEXMAC cohort: Original 59 (Sep 2025) | Contract #: N00023-25-D-0098 | Focus: Not independently verified — name suggests logistics | Research needed.', 'WEXMAC TITUS award list')
on conflict do nothing;

insert into companies
  (name, role, website, phone, email, hq_city, hq_state, categories, certifications, size_flag, priority, outreach_status, notes, source)
values
  ('Big Jet LLC', 'prime', NULL, NULL, NULL,
   'Pittsburgh', 'PA', '{"Logistics"}', '{}', 'Small business', 'medium', 'not_contacted',
   'WEXMAC cohort: Original 59 (Sep 2025) | Contract #: N00023-25-D-0099 | Focus: Not independently verified — name suggests air charter/logistics | Contact on file: Gerald Mensah, CEO (PA state economic-development press release) | Research needed.', 'WEXMAC TITUS award list')
on conflict do nothing;

insert into contacts (company_id, name, title, is_primary)
select id, 'Gerald Mensah', 'CEO (PA state economic-development press release)', true from companies where name = 'Big Jet LLC'
on conflict do nothing;

insert into companies
  (name, role, website, phone, email, hq_city, hq_state, categories, certifications, size_flag, priority, outreach_status, notes, source)
values
  ('Bluewater Management Group', 'prime', 'bluewatergrp.com', '800-484-1157', 'sales@bluewatergrp.com',
   'Chesapeake', 'VA', '{}', '{}', 'Not flagged small', 'medium', 'not_contacted',
   'WEXMAC cohort: Original 59 (Sep 2025) | Contract #: N00023-25-D-0100 | Focus: Not independently verified | Contact on file: Debra Saunders, President/Co-Founder | Research needed.', 'WEXMAC TITUS award list')
on conflict do nothing;

insert into contacts (company_id, name, title, is_primary)
select id, 'Debra Saunders', 'President/Co-Founder', true from companies where name = 'Bluewater Management Group'
on conflict do nothing;

insert into companies
  (name, role, website, phone, email, hq_city, hq_state, categories, certifications, size_flag, priority, outreach_status, notes, source)
values
  ('CFK Services', 'prime', 'cfkservices.com', '(850) 748-2909', NULL,
   'Milton', 'FL', '{"Housing","Disaster Response"}', '{}', 'Small business', 'medium', 'not_contacted',
   'WEXMAC cohort: Original 59 (Sep 2025) | Contract #: N00023-25-D-0101 | Focus: CONFIRMED — PPE supply and disaster recovery support (base camp, FEMA temp housing, debris/vegetation management) for government agencies | Contact on file: Fadil Keranovic, Owner (CMSgt, USAF ret.)', 'WEXMAC TITUS award list')
on conflict do nothing;

insert into contacts (company_id, name, title, is_primary)
select id, 'Fadil Keranovic', 'Owner (CMSgt, USAF ret.)', true from companies where name = 'CFK Services'
on conflict do nothing;

insert into companies
  (name, role, website, phone, email, hq_city, hq_state, categories, certifications, size_flag, priority, outreach_status, notes, source)
values
  ('Cherokee Nation Government Solutions LLC', 'prime', 'cherokeefederal.com', NULL, NULL,
   'Tulsa', 'OK', '{"Logistics","Staffing"}', '{}', 'Small business (per this notice)', 'lower', 'not_contacted',
   'WEXMAC cohort: Original 59 (Sep 2025) | Contract #: N00023-25-D-0102 | Focus: Diversified tribal govcon: IT, staffing, logistics, health services (part of the larger Cherokee Nation Businesses portfolio) | Contact on file: Operates under the "Cherokee Federal" brand — verify current division contact | Large, well-resourced tribal enterprise — likely runs its own capture team.', 'WEXMAC TITUS award list')
on conflict do nothing;

insert into contacts (company_id, name, title, is_primary)
select id, 'Operates under the "Cherokee Federal" brand — verify current division contact', '', true from companies where name = 'Cherokee Nation Government Solutions LLC'
on conflict do nothing;

insert into companies
  (name, role, website, phone, email, hq_city, hq_state, categories, certifications, size_flag, priority, outreach_status, notes, source)
values
  ('Continuity Global Solutions', 'prime', 'continuitygs.com', NULL, NULL,
   'Port St. Joe', 'FL', '{"Security","Staffing"}', '{}', 'Not flagged small', 'lower', 'not_contacted',
   'WEXMAC cohort: Original 59 (Sep 2025) | Contract #: N00023-25-D-0103 | Focus: CONFIRMED — global security, staffing, linguistics, and crisis-response firm; large (~3,500 employees per PitchBook) | Contact on file: Tauqeer Khalid, CFO/Manager (SAM filing); large global security/staffing firm (~3,500 employees per PitchBook) — likely has its own capture team | Likely runs its own capture team despite small HQ address on record.', 'WEXMAC TITUS award list')
on conflict do nothing;

insert into contacts (company_id, name, title, is_primary)
select id, 'Tauqeer Khalid', 'CFO/Manager (SAM filing); large global security/staffing firm (~3,500 employees per PitchBook) — likely has its own capture team', true from companies where name = 'Continuity Global Solutions'
on conflict do nothing;

insert into companies
  (name, role, website, phone, email, hq_city, hq_state, categories, certifications, size_flag, priority, outreach_status, notes, source)
values
  ('CoreCivic Inc.', 'prime', 'corecivic.com', NULL, NULL,
   'Brentwood', 'TN', '{}', '{}', 'Not flagged small', 'lower', 'not_contacted',
   'WEXMAC cohort: Original 59 (Sep 2025) | Contract #: N00023-25-D-0104 | Focus: CONFIRMED — private prison/detention operator (NYSE: CXW; ~$2.0B revenue; ~14,000 employees) | Contact on file: Damon T. Hininger, President & CEO (public company — investor relations is the formal contact channel) | Detention/enforcement flag: Yes — private prison/detention operator, named in Senate oversight letter | Named directly in Senate oversight letter (Sens. Warren & Shaheen, Mar 2026) re: WEXMAC TITUS detention-facility use. Public company — see Detention/Enforcement flag.', 'WEXMAC TITUS award list')
on conflict do nothing;

insert into contacts (company_id, name, title, is_primary)
select id, 'Damon T. Hininger', 'President & CEO (public company — investor relations is the formal contact channel)', true from companies where name = 'CoreCivic Inc.'
on conflict do nothing;

insert into companies
  (name, role, website, phone, email, hq_city, hq_state, categories, certifications, size_flag, priority, outreach_status, notes, source)
values
  ('Cotton Commercial USA Inc.', 'prime', 'cottonholdings.com', '(877) 511-2962', NULL,
   'Katy', 'TX', '{"Disaster Response"}', '{}', 'Not flagged small', 'medium', 'not_contacted',
   'WEXMAC cohort: Original 59 (Sep 2025) | Contract #: N00023-25-D-0105 | Focus: Disaster recovery / restoration services (well-known FEMA and insurance-industry disaster recovery contractor) | Contact on file: Pete Bell, Founder/CEO (brand: Cotton Holdings / Cotton Global Disaster Solutions)', 'WEXMAC TITUS award list')
on conflict do nothing;

insert into contacts (company_id, name, title, is_primary)
select id, 'Pete Bell', 'Founder/CEO (brand: Cotton Holdings / Cotton Global Disaster Solutions)', true from companies where name = 'Cotton Commercial USA Inc.'
on conflict do nothing;

insert into companies
  (name, role, website, phone, email, hq_city, hq_state, categories, certifications, size_flag, priority, outreach_status, notes, source)
values
  ('Crisis Response Co. LLC', 'prime', 'crisisresponsecompany.com', '(817) 337-4349', NULL,
   'Southlake', 'TX', '{"Logistics","Construction"}', '{"SDVOSB","VOSB"}', 'Not flagged small', 'medium', 'not_contacted',
   'WEXMAC cohort: Original 59 (Sep 2025) | Contract #: N00023-25-D-0106 | Focus: CONFIRMED — SDVOSB; risk management, contingency logistics, military training, construction management for DOD/DOS since 2009 | Contact on file: Mariliana Akin, Director (per Buzzfile) — verify current title', 'WEXMAC TITUS award list')
on conflict do nothing;

insert into contacts (company_id, name, title, is_primary)
select id, 'Mariliana Akin', 'Director (per Buzzfile) — verify current title', true from companies where name = 'Crisis Response Co. LLC'
on conflict do nothing;

insert into companies
  (name, role, website, phone, email, hq_city, hq_state, categories, certifications, size_flag, priority, outreach_status, notes, source)
values
  ('Critical Contingency Solutions LLC', 'prime', NULL, NULL, NULL,
   'Wimberley', 'TX', '{}', '{}', 'Small business', 'medium', 'not_contacted',
   'WEXMAC cohort: Original 59 (Sep 2025) | Contract #: N00023-25-D-0107 | Focus: Not independently verified — named in press as a Central Texas WEXMAC TITUS vendor | Research needed.', 'WEXMAC TITUS award list')
on conflict do nothing;

insert into companies
  (name, role, website, phone, email, hq_city, hq_state, categories, certifications, size_flag, priority, outreach_status, notes, source)
values
  ('Disaster Management Group LLC', 'prime', 'dmgglobal.com', '(561) 723-3003', 'nate@dmgglobal.com',
   'Jupiter', 'FL', '{"Catering","Disaster Response"}', '{}', 'Not flagged small', 'medium', 'not_contacted',
   'WEXMAC cohort: Original 59 (Sep 2025) | Contract #: N00023-25-D-0108 | Focus: CONFIRMED — base camp support, catering, temporary life-support facilities for disaster response since 2006 | Contact on file: Nate Albers, Co-Founder/Owner', 'WEXMAC TITUS award list')
on conflict do nothing;

insert into contacts (company_id, name, title, is_primary)
select id, 'Nate Albers', 'Co-Founder/Owner', true from companies where name = 'Disaster Management Group LLC'
on conflict do nothing;

insert into companies
  (name, role, website, phone, email, hq_city, hq_state, categories, certifications, size_flag, priority, outreach_status, notes, source)
values
  ('DKW Communications Inc.', 'prime', 'dkwcommunications.com', '+1 (202) 355-7400', 'info@dkwcommunications.com',
   'Washington', 'DC', '{}', '{}', 'Small business', 'medium', 'not_contacted',
   'WEXMAC cohort: Original 59 (Sep 2025) | Contract #: N00023-25-D-0109 | Focus: CONFIRMED — IT/software engineering, information management, and facilities/admin services for 40+ federal agencies since 2001 | Contact on file: Darryl Washington, President & CEO', 'WEXMAC TITUS award list')
on conflict do nothing;

insert into contacts (company_id, name, title, is_primary)
select id, 'Darryl Washington', 'President & CEO', true from companies where name = 'DKW Communications Inc.'
on conflict do nothing;

insert into companies
  (name, role, website, phone, email, hq_city, hq_state, categories, certifications, size_flag, priority, outreach_status, notes, source)
values
  ('Dynamik Inc.', 'prime', 'dynamikinc.com', '(866) 820-3110 / (619) 399-3282', 'sales@dynamikinc.com',
   'San Diego', 'CA', '{"Construction"}', '{"SDVOSB","HUBZone","WOSB","VOSB","DVBE"}', 'Small business', 'medium', 'not_contacted',
   'WEXMAC cohort: Original 59 (Sep 2025) | Contract #: N00023-25-D-0110 | Focus: CONFIRMED — electrical, lighting, power, solar, EV, automation, and construction-materials sourcing/distribution/rental; SDVOSB/DVBE/WOSB/HUBZone-certified, $100M+ in sales since 2002 | Contact on file: Amy Aledo, CEO', 'WEXMAC TITUS award list')
on conflict do nothing;

insert into contacts (company_id, name, title, is_primary)
select id, 'Amy Aledo', 'CEO', true from companies where name = 'Dynamik Inc.'
on conflict do nothing;

insert into companies
  (name, role, website, phone, email, hq_city, hq_state, categories, certifications, size_flag, priority, outreach_status, notes, source)
values
  ('Ecology Mir Group LLC', 'prime', 'ecomirgroup.com', '(833) 777-7364', NULL,
   'Fairfax', 'VA', '{"Logistics","IT/Comms"}', '{}', 'Small business', 'medium', 'not_contacted',
   'WEXMAC cohort: Original 59 (Sep 2025) | Contract #: N00023-25-D-0111 | Focus: CONFIRMED — logistics, hotel/events management, fitness/office installations, defense services, IT for federal agencies | Contact on file: Adham Yusupov, Founder/CEO', 'WEXMAC TITUS award list')
on conflict do nothing;

insert into contacts (company_id, name, title, is_primary)
select id, 'Adham Yusupov', 'Founder/CEO', true from companies where name = 'Ecology Mir Group LLC'
on conflict do nothing;

insert into companies
  (name, role, website, phone, email, hq_city, hq_state, categories, certifications, size_flag, priority, outreach_status, notes, source)
values
  ('EDS Holdco LLC', 'prime', 'emergencydisasterservices.com', '(859) 255-0717', NULL,
   'Lexington', 'KY', '{"Disaster Response","Environmental"}', '{}', 'Not flagged small', 'medium', 'not_contacted',
   'WEXMAC cohort: Original 59 (Sep 2025) | Contract #: N00023-25-D-0112 | Focus: CONFIRMED — disaster/emergency shelter and environmental remediation services, DBA Emergency Disaster Services | Contact on file: Abigail "Abby" Dobson, President — DBA Emergency Disaster Services', 'WEXMAC TITUS award list')
on conflict do nothing;

insert into contacts (company_id, name, title, is_primary)
select id, 'Abigail "Abby" Dobson', 'President — DBA Emergency Disaster Services', true from companies where name = 'EDS Holdco LLC'
on conflict do nothing;

insert into companies
  (name, role, website, phone, email, hq_city, hq_state, categories, certifications, size_flag, priority, outreach_status, notes, source)
values
  ('EEC-Lukos JV LLC', 'prime', 'eec-lukosjv.com', NULL, 'contactus@eec-lukosjv.com',
   'Haines City', 'FL', '{}', '{}', 'Small business', 'medium', 'not_contacted',
   'WEXMAC cohort: Original 59 (Sep 2025) | Contract #: N00023-25-D-0113 | Focus: CONFIRMED — joint venture (ECC Solutions + Lukos LLC); Naval Special Warfare Command operations support, also holds a CDC clinical-services contract | Contact on file: Joint venture of ECC Solutions and Lukos LLC — Naval Special Warfare Command support', 'WEXMAC TITUS award list')
on conflict do nothing;

insert into contacts (company_id, name, title, is_primary)
select id, 'Joint venture of ECC Solutions and Lukos LLC — Naval Special Warfare Command support', '', true from companies where name = 'EEC-Lukos JV LLC'
on conflict do nothing;

insert into companies
  (name, role, website, phone, email, hq_city, hq_state, categories, certifications, size_flag, priority, outreach_status, notes, source)
values
  ('EFS Ebrex Inc.', 'prime', 'efs-ebrex.com', '(703) 714-6665', NULL,
   'Vienna', 'VA', '{"Logistics"}', '{}', 'Small business', 'medium', 'not_contacted',
   'WEXMAC cohort: Original 59 (Sep 2025) | Contract #: N00023-25-D-0114 | Focus: CONFIRMED — subsistence prime vendor, supply chain, fuel, and life-support logistics for remote sites in 60+ countries | Contact on file: Roger Smith, President — global subsistence prime vendor/life-support logistics, 60+ countries', 'WEXMAC TITUS award list')
on conflict do nothing;

insert into contacts (company_id, name, title, is_primary)
select id, 'Roger Smith', 'President — global subsistence prime vendor/life-support logistics, 60+ countries', true from companies where name = 'EFS Ebrex Inc.'
on conflict do nothing;

insert into companies
  (name, role, website, phone, email, hq_city, hq_state, categories, certifications, size_flag, priority, outreach_status, notes, source)
values
  ('EGA Associates LLC', 'prime', 'egaassociates.com', '(844) 554-9040', 'info@egaassociates.com',
   'Jeannette', 'PA', '{"Staffing"}', '{"SDVOSB","VOSB"}', 'Small business', 'medium', 'not_contacted',
   'WEXMAC cohort: Original 59 (Sep 2025) | Contract #: N00023-25-D-0115 | Focus: CONFIRMED — SDVOSB healthcare staffing and staff-augmentation firm serving VA, hospitals, and government agencies | Contact on file: Jeremy Mock, Founder — SDVOSB healthcare staffing/staff augmentation', 'WEXMAC TITUS award list')
on conflict do nothing;

insert into contacts (company_id, name, title, is_primary)
select id, 'Jeremy Mock', 'Founder — SDVOSB healthcare staffing/staff augmentation', true from companies where name = 'EGA Associates LLC'
on conflict do nothing;

insert into companies
  (name, role, website, phone, email, hq_city, hq_state, categories, certifications, size_flag, priority, outreach_status, notes, source)
values
  ('Environmental Chemical Corp.', 'prime', 'ecc.net', '(650) 347-1555', NULL,
   'Burlingame', 'CA', '{"Construction","Disaster Response","Environmental"}', '{}', 'Not flagged small', 'lower', 'not_contacted',
   'WEXMAC cohort: Original 59 (Sep 2025) | Contract #: N00023-25-D-0116 | Focus: CONFIRMED — design-build, construction, environmental remediation, disaster response, munitions response, employee-owned since 1985 | Contact on file: Employee-owned; ~360 employees, ~$689M revenue per Buzzfile — large established federal contractor | Large established federal contractor — likely runs its own capture team.', 'WEXMAC TITUS award list')
on conflict do nothing;

insert into contacts (company_id, name, title, is_primary)
select id, 'Employee-owned; ~360 employees', '~$689M revenue per Buzzfile — large established federal contractor', true from companies where name = 'Environmental Chemical Corp.'
on conflict do nothing;

insert into companies
  (name, role, website, phone, email, hq_city, hq_state, categories, certifications, size_flag, priority, outreach_status, notes, source)
values
  ('Environmental Earth-Wise Inc.', 'prime', NULL, NULL, NULL,
   'Baytown', 'TX', '{"Environmental"}', '{}', 'Small business', 'medium', 'not_contacted',
   'WEXMAC cohort: Original 59 (Sep 2025) | Contract #: N00023-25-D-0117 | Focus: Not independently verified — name suggests environmental services | Research needed.', 'WEXMAC TITUS award list')
on conflict do nothing;

insert into companies
  (name, role, website, phone, email, hq_city, hq_state, categories, certifications, size_flag, priority, outreach_status, notes, source)
values
  ('GenStrong LLC', 'prime', NULL, NULL, NULL,
   'Wilmington', 'NC', '{}', '{}', 'Not flagged small', 'medium', 'not_contacted',
   'WEXMAC cohort: Original 59 (Sep 2025) | Contract #: N00023-25-D-0118 | Focus: Not independently verified | Research needed.', 'WEXMAC TITUS award list')
on conflict do nothing;

insert into companies
  (name, role, website, phone, email, hq_city, hq_state, categories, certifications, size_flag, priority, outreach_status, notes, source)
values
  ('Gothams LLC', 'prime', NULL, NULL, NULL,
   'Austin', 'TX', '{"Logistics","Disaster Response"}', '{}', 'Not flagged small', 'medium', 'not_contacted',
   'WEXMAC cohort: Original 59 (Sep 2025) | Contract #: N00023-25-D-0119 | Focus: CONFIRMED — disaster-response logistics; holds a Florida state term contract for "Food, Water, and Ice for Emergency Operations" | A partner of the company was separately reported pitching an unrelated Gaza-logistics initiative to the White House (Feb 2026) — unrelated to WEXMAC TITUS work itself, but raised the firm''s public profile.', 'WEXMAC TITUS award list')
on conflict do nothing;

insert into companies
  (name, role, website, phone, email, hq_city, hq_state, categories, certifications, size_flag, priority, outreach_status, notes, source)
values
  ('Hikina 2 Komohana Consulting Inc.', 'prime', NULL, NULL, NULL,
   'Boulder', 'CO', '{}', '{}', 'Small business', 'medium', 'not_contacted',
   'WEXMAC cohort: Original 59 (Sep 2025) | Contract #: N00023-25-D-0120 | Focus: Not independently verified | Research needed.', 'WEXMAC TITUS award list')
on conflict do nothing;

insert into companies
  (name, role, website, phone, email, hq_city, hq_state, categories, certifications, size_flag, priority, outreach_status, notes, source)
values
  ('Industrial Tent Systems LLC', 'prime', NULL, NULL, NULL,
   'Houston', 'TX', '{}', '{}', 'Not flagged small', 'medium', 'not_contacted',
   'WEXMAC cohort: Original 59 (Sep 2025) | Contract #: N00023-25-D-0121 | Focus: Temporary structures / tent systems (self-descriptive name; not independently confirmed further)', 'WEXMAC TITUS award list')
on conflict do nothing;

insert into companies
  (name, role, website, phone, email, hq_city, hq_state, categories, certifications, size_flag, priority, outreach_status, notes, source)
values
  ('InnoVis JV LLC', 'prime', NULL, NULL, NULL,
   'Washington', 'DC', '{}', '{}', 'Small business', 'medium', 'not_contacted',
   'WEXMAC cohort: Original 59 (Sep 2025) | Contract #: N00023-25-D-0122 | Focus: Not independently verified — joint venture | Research needed.', 'WEXMAC TITUS award list')
on conflict do nothing;

insert into companies
  (name, role, website, phone, email, hq_city, hq_state, categories, certifications, size_flag, priority, outreach_status, notes, source)
values
  ('Kastel Enterprises MK LLC', 'prime', NULL, NULL, NULL,
   'Mobile', 'AL', '{}', '{}', 'Small business', 'medium', 'not_contacted',
   'WEXMAC cohort: Original 59 (Sep 2025) | Contract #: N00023-25-D-0123 | Focus: Not independently verified | Research needed.', 'WEXMAC TITUS award list')
on conflict do nothing;

insert into companies
  (name, role, website, phone, email, hq_city, hq_state, categories, certifications, size_flag, priority, outreach_status, notes, source)
values
  ('KPB Services LLC', 'prime', NULL, NULL, NULL,
   'Holton', 'KS', '{}', '{}', 'Small business', 'medium', 'not_contacted',
   'WEXMAC cohort: Original 59 (Sep 2025) | Contract #: N00023-25-D-0124 | Focus: Not independently verified | Research needed.', 'WEXMAC TITUS award list')
on conflict do nothing;

insert into companies
  (name, role, website, phone, email, hq_city, hq_state, categories, certifications, size_flag, priority, outreach_status, notes, source)
values
  ('KTC Solutions LLC', 'prime', NULL, NULL, NULL,
   'Houston', 'TX', '{}', '{}', 'Not flagged small', 'medium', 'not_contacted',
   'WEXMAC cohort: Original 59 (Sep 2025) | Contract #: N00023-25-D-0125 | Focus: Facility management, equipment rentals, and life support services for remote/complex environments; ~20 years experience per company profile | Contact on file: Mohammed Khudairi, listed contact (D&B) — small business est. 2020, facility mgmt/life support focus; no confirmed site/phone | Established 2020 per business records.', 'WEXMAC TITUS award list')
on conflict do nothing;

insert into contacts (company_id, name, title, is_primary)
select id, 'Mohammed Khudairi', 'listed contact (D&B) — small business est. 2020, facility mgmt/life support focus; no confirmed site/phone', true from companies where name = 'KTC Solutions LLC'
on conflict do nothing;

insert into companies
  (name, role, website, phone, email, hq_city, hq_state, categories, certifications, size_flag, priority, outreach_status, notes, source)
values
  ('LEMOINE Disaster Recovery LLC', 'prime', NULL, NULL, NULL,
   'Lafayette', 'LA', '{"Construction","Disaster Response"}', '{}', 'Not flagged small', 'medium', 'not_contacted',
   'WEXMAC cohort: Original 59 (Sep 2025) | Contract #: N00023-25-D-0126 | Focus: Disaster recovery / construction (The Lemoine Company is a known Gulf Coast construction & disaster-recovery firm)', 'WEXMAC TITUS award list')
on conflict do nothing;

insert into companies
  (name, role, website, phone, email, hq_city, hq_state, categories, certifications, size_flag, priority, outreach_status, notes, source)
values
  ('MCS Government Services LLC', 'prime', NULL, NULL, NULL,
   'Lewisville', 'TX', '{}', '{}', 'Not flagged small', 'medium', 'not_contacted',
   'WEXMAC cohort: Original 59 (Sep 2025) | Contract #: N00023-25-D-0127 | Focus: Not independently verified | Research needed.', 'WEXMAC TITUS award list')
on conflict do nothing;

insert into companies
  (name, role, website, phone, email, hq_city, hq_state, categories, certifications, size_flag, priority, outreach_status, notes, source)
values
  ('Monmouth Solutions Inc.', 'prime', NULL, NULL, NULL,
   'Lowell', 'MA', '{}', '{}', 'Small business', 'medium', 'not_contacted',
   'WEXMAC cohort: Original 59 (Sep 2025) | Contract #: N00023-25-D-0128 | Focus: Not independently verified | Research needed.', 'WEXMAC TITUS award list')
on conflict do nothing;

insert into companies
  (name, role, website, phone, email, hq_city, hq_state, categories, certifications, size_flag, priority, outreach_status, notes, source)
values
  ('Octagon Industries Inc.', 'prime', NULL, NULL, NULL,
   'San Antonio', 'TX', '{}', '{}', 'Small business', 'medium', 'not_contacted',
   'WEXMAC cohort: Original 59 (Sep 2025) | Contract #: N00023-25-D-0129 | Focus: Not independently verified — named in press as a Central Texas WEXMAC TITUS vendor | Research needed.', 'WEXMAC TITUS award list')
on conflict do nothing;

insert into companies
  (name, role, website, phone, email, hq_city, hq_state, categories, certifications, size_flag, priority, outreach_status, notes, source)
values
  ('Parker Tide LLC', 'prime', NULL, NULL, NULL,
   'Washington', 'DC', '{}', '{"8(a)"}', 'Small business', 'medium', 'not_contacted',
   'WEXMAC cohort: Original 59 (Sep 2025) | Contract #: N00023-25-D-0130 | Focus: Not independently verified — naming pattern common among Alaska Native Corporation-affiliated 8(a) entities | Research needed.', 'WEXMAC TITUS award list')
on conflict do nothing;

insert into companies
  (name, role, website, phone, email, hq_city, hq_state, categories, certifications, size_flag, priority, outreach_status, notes, source)
values
  ('Parsons Government Services Inc.', 'prime', 'parsons.com', NULL, NULL,
   'Centreville', 'VA', '{"Logistics"}', '{}', 'Not flagged small', 'lower', 'not_contacted',
   'WEXMAC cohort: Original 59 (Sep 2025) | Contract #: N00023-25-D-0131 | Focus: CONFIRMED — large public engineering / infrastructure / logistics corporation (NYSE: PSN) | Contact on file: Public company (NYSE: PSN) — approach via Parsons'' capture/business-development org, not general contact | Large public company — likely runs its own capture team; still worth approaching for regional execution gaps.', 'WEXMAC TITUS award list')
on conflict do nothing;

insert into contacts (company_id, name, title, is_primary)
select id, 'Public company (NYSE: PSN) — approach via Parsons'' capture/business-development org', 'not general contact', true from companies where name = 'Parsons Government Services Inc.'
on conflict do nothing;

insert into companies
  (name, role, website, phone, email, hq_city, hq_state, categories, certifications, size_flag, priority, outreach_status, notes, source)
values
  ('Pegasus Support Services LLC', 'prime', NULL, NULL, NULL,
   'Woodstock', 'GA', '{}', '{}', 'Not flagged small', 'medium', 'not_contacted',
   'WEXMAC cohort: Original 59 (Sep 2025) | Contract #: N00023-25-D-0132 | Focus: Not independently verified | Research needed.', 'WEXMAC TITUS award list')
on conflict do nothing;

insert into companies
  (name, role, website, phone, email, hq_city, hq_state, categories, certifications, size_flag, priority, outreach_status, notes, source)
values
  ('Rapid Deployment Inc.', 'prime', NULL, NULL, NULL,
   'Mobile', 'AL', '{}', '{}', 'Not flagged small', 'medium', 'not_contacted',
   'WEXMAC cohort: Original 59 (Sep 2025) | Contract #: N00023-25-D-0133 | Focus: Not independently verified — self-descriptive name | Research needed.', 'WEXMAC TITUS award list')
on conflict do nothing;

insert into companies
  (name, role, website, phone, email, hq_city, hq_state, categories, certifications, size_flag, priority, outreach_status, notes, source)
values
  ('Recana Solutions LLC', 'prime', NULL, NULL, NULL,
   'Houston', 'TX', '{}', '{}', 'Not flagged small', 'medium', 'not_contacted',
   'WEXMAC cohort: Original 59 (Sep 2025) | Contract #: N00023-25-D-0134 | Focus: Not independently verified | Research needed.', 'WEXMAC TITUS award list')
on conflict do nothing;

insert into companies
  (name, role, website, phone, email, hq_city, hq_state, categories, certifications, size_flag, priority, outreach_status, notes, source)
values
  ('Responsive Deployment, LLC', 'prime', NULL, NULL, NULL,
   'Mckinney', 'TX', '{}', '{}', 'Small business', 'medium', 'not_contacted',
   'WEXMAC cohort: Original 59 (Sep 2025) | Contract #: N00023-25-D-0135 | Focus: Not independently verified | Research needed.', 'WEXMAC TITUS award list')
on conflict do nothing;

insert into companies
  (name, role, website, phone, email, hq_city, hq_state, categories, certifications, size_flag, priority, outreach_status, notes, source)
values
  ('Rockwell American Services Ltd.', 'prime', NULL, NULL, NULL,
   'Terrebonne', 'OR', '{}', '{}', 'Small business', 'medium', 'not_contacted',
   'WEXMAC cohort: Original 59 (Sep 2025) | Contract #: N00023-25-D-0136 | Focus: Not independently verified | Research needed.', 'WEXMAC TITUS award list')
on conflict do nothing;

insert into companies
  (name, role, website, phone, email, hq_city, hq_state, categories, certifications, size_flag, priority, outreach_status, notes, source)
values
  ('Safety & Security International', 'prime', NULL, NULL, NULL,
   'Greensboro', 'NC', '{"Security"}', '{}', 'Not flagged small', 'medium', 'not_contacted',
   'WEXMAC cohort: Original 59 (Sep 2025) | Contract #: N00023-25-D-0137 | Focus: Possibly security services (self-descriptive) — not independently confirmed further | Research needed.', 'WEXMAC TITUS award list')
on conflict do nothing;

insert into companies
  (name, role, website, phone, email, hq_city, hq_state, categories, certifications, size_flag, priority, outreach_status, notes, source)
values
  ('SAKOM Services WI LLC', 'prime', NULL, NULL, NULL,
   'Shawano', 'WI', '{}', '{}', 'Small business', 'medium', 'not_contacted',
   'WEXMAC cohort: Original 59 (Sep 2025) | Contract #: N00023-25-D-0138 | Focus: Not independently verified | Research needed.', 'WEXMAC TITUS award list')
on conflict do nothing;

insert into companies
  (name, role, website, phone, email, hq_city, hq_state, categories, certifications, size_flag, priority, outreach_status, notes, source)
values
  ('SK2 LLC', 'prime', 'sk2llc.com', '(512) 710-4866', NULL,
   'San Juan', 'PR', '{}', '{}', 'Small business', 'medium', 'not_contacted',
   'WEXMAC cohort: Original 59 (Sep 2025) | Contract #: N00023-25-D-0139 | Focus: CONFIRMED — federal contractor delivering base camp operations, detention facility support, and facilities O&M for DHS, ICE, DOD | Contact on file: Own site explicitly advertises detention-facility support for DHS/ICE — see Detention/Enforcement flag | Detention/enforcement flag: Yes — company''s own website explicitly advertises "detention facility support" for DHS/ICE clients | Company''s own site names detention-facility support directly.', 'WEXMAC TITUS award list')
on conflict do nothing;

insert into contacts (company_id, name, title, is_primary)
select id, 'Own site explicitly advertises detention-facility support for DHS/ICE — see Detention/Enforcement flag', '', true from companies where name = 'SK2 LLC'
on conflict do nothing;

insert into companies
  (name, role, website, phone, email, hq_city, hq_state, categories, certifications, size_flag, priority, outreach_status, notes, source)
values
  ('SLSCO Ltd.', 'prime', 'slsco.com', '(713) 880-8411', NULL,
   'Galveston', 'TX', '{"Construction","Disaster Response"}', '{}', 'Not flagged small', 'medium', 'not_contacted',
   'WEXMAC cohort: Original 59 (Sep 2025) | Contract #: N00023-25-D-0140 | Focus: Disaster recovery & construction (SLSCO is a well-known federal disaster-recovery / border-infrastructure construction contractor) | Contact on file: Sullivan family ownership (Todd P. Sullivan, William W. Sullivan per TX filings) — verify current title holder', 'WEXMAC TITUS award list')
on conflict do nothing;

insert into contacts (company_id, name, title, is_primary)
select id, 'Sullivan family ownership (Todd P. Sullivan', 'William W. Sullivan per TX filings) — verify current title holder', true from companies where name = 'SLSCO Ltd.'
on conflict do nothing;

insert into companies
  (name, role, website, phone, email, hq_city, hq_state, categories, certifications, size_flag, priority, outreach_status, notes, source)
values
  ('SOC LLC', 'prime', NULL, NULL, NULL,
   'Chantilly', 'VA', '{"Security"}', '{}', 'Not flagged small', 'medium', 'not_contacted',
   'WEXMAC cohort: Original 59 (Sep 2025) | Contract #: N00023-25-D-0141 | Focus: CONFIRMED — private security services; subsidiary of Day & Zimmermann | Detention/enforcement flag: Reported adjacent — private security subsidiary of Day & Zimmermann | Named in independent reporting on WEXMAC TITUS''s security/detention-adjacent contractor base — see Detention/Enforcement flag.', 'WEXMAC TITUS award list')
on conflict do nothing;

insert into companies
  (name, role, website, phone, email, hq_city, hq_state, categories, certifications, size_flag, priority, outreach_status, notes, source)
values
  ('SOS International LLC', 'prime', 'sosi.com', NULL, NULL,
   'Reston', 'VA', '{}', '{}', 'Not flagged small', 'medium', 'not_contacted',
   'WEXMAC cohort: Original 59 (Sep 2025) | Contract #: N00023-25-D-0142 | Focus: CONFIRMED — defense intelligence, linguist & analytical services firm ("SOSi") | Contact on file: Defense-intelligence firm ("SOSi") — approach via corporate BD, not general contact | Detention/enforcement flag: Reported adjacent — separate ICE data/skip-tracing contract per independent reporting | Independent reporting (The Lever) described a separate SOSi contract with ICE for data/"skip-tracing" services — see Detention/Enforcement flag.', 'WEXMAC TITUS award list')
on conflict do nothing;

insert into contacts (company_id, name, title, is_primary)
select id, 'Defense-intelligence firm ("SOSi") — approach via corporate BD', 'not general contact', true from companies where name = 'SOS International LLC'
on conflict do nothing;

insert into companies
  (name, role, website, phone, email, hq_city, hq_state, categories, certifications, size_flag, priority, outreach_status, notes, source)
values
  ('Target Logistics Management LLC', 'prime', 'targetlodging.com', '(800) 832-4242', NULL,
   'The Woodlands', 'TX', '{"Housing"}', '{}', 'Not flagged small', 'lower', 'not_contacted',
   'WEXMAC cohort: Original 59 (Sep 2025) | Contract #: N00023-25-D-0143 | Focus: CONFIRMED — public company (Nasdaq: TH, as "Target Hospitality"); workforce/remote-camp housing operator; federal award record shows a direct DHS/ICE detention task order | Contact on file: Brad Archer, President & CEO; parent is Target Hospitality (Nasdaq: TH) — public company | Detention/enforcement flag: Yes — federal award record shows a direct DHS/ICE task order for "emergency detention and related services for aliens in Immigration and Customs Enforcement custody"; also operates the Dilley, TX family detention facility | Publicly traded parent — likely runs its own capture team despite being on this list.', 'WEXMAC TITUS award list')
on conflict do nothing;

insert into contacts (company_id, name, title, is_primary)
select id, 'Brad Archer', 'President & CEO; parent is Target Hospitality (Nasdaq: TH) — public company', true from companies where name = 'Target Logistics Management LLC'
on conflict do nothing;

insert into companies
  (name, role, website, phone, email, hq_city, hq_state, categories, certifications, size_flag, priority, outreach_status, notes, source)
values
  ('Taylors International Services Inc.', 'prime', NULL, NULL, NULL,
   'Lafayette', 'LA', '{}', '{}', 'Not flagged small', 'medium', 'not_contacted',
   'WEXMAC cohort: Original 59 (Sep 2025) | Contract #: N00023-25-D-0144 | Focus: Not independently verified this session — historically a base-ops/life-support contractor by public reputation | Verify current focus.', 'WEXMAC TITUS award list')
on conflict do nothing;

insert into companies
  (name, role, website, phone, email, hq_city, hq_state, categories, certifications, size_flag, priority, outreach_status, notes, source)
values
  ('Team Housing Solutions', 'prime', NULL, NULL, NULL,
   'New Braunfels', 'TX', '{"Housing"}', '{}', 'Not flagged small', 'medium', 'not_contacted',
   'WEXMAC cohort: Original 59 (Sep 2025) | Contract #: N00023-25-D-0145 | Focus: Workforce/remote camp housing (self-descriptive) — named in press as a Central Texas WEXMAC TITUS vendor', 'WEXMAC TITUS award list')
on conflict do nothing;

insert into companies
  (name, role, website, phone, email, hq_city, hq_state, categories, certifications, size_flag, priority, outreach_status, notes, source)
values
  ('Trigent Solutions Inc.', 'prime', NULL, NULL, NULL,
   'Chantilly', 'VA', '{}', '{}', 'Small business', 'medium', 'not_contacted',
   'WEXMAC cohort: Original 59 (Sep 2025) | Contract #: N00023-25-D-0146 | Focus: Not independently verified | Research needed.', 'WEXMAC TITUS award list')
on conflict do nothing;

insert into companies
  (name, role, website, phone, email, hq_city, hq_state, categories, certifications, size_flag, priority, outreach_status, notes, source)
values
  ('Universal Protection Service LP', 'prime', NULL, NULL, NULL,
   'Conshohocken', 'PA', '{"Security"}', '{}', 'Not flagged small', 'lower', 'not_contacted',
   'WEXMAC cohort: Original 59 (Sep 2025) | Contract #: N00023-25-D-0147 | Focus: Security guard services — operating entity of Allied Universal, one of the largest security-services companies in the US | Large established company — likely runs its own capture team.', 'WEXMAC TITUS award list')
on conflict do nothing;

insert into companies
  (name, role, website, phone, email, hq_city, hq_state, categories, certifications, size_flag, priority, outreach_status, notes, source)
values
  ('USA Up Star LLC', 'prime', NULL, NULL, NULL,
   'Greenwood', 'IN', '{}', '{}', 'Not flagged small', 'medium', 'not_contacted',
   'WEXMAC cohort: Original 59 (Sep 2025) | Contract #: N00023-25-D-0148 | Focus: Not independently verified | Research needed.', 'WEXMAC TITUS award list')
on conflict do nothing;

insert into companies
  (name, role, website, phone, email, hq_city, hq_state, categories, certifications, size_flag, priority, outreach_status, notes, source)
values
  ('Vision Quest Solutions Inc.', 'prime', NULL, NULL, NULL,
   'Hot Springs', 'SD', '{}', '{}', 'Small business', 'medium', 'not_contacted',
   'WEXMAC cohort: Original 59 (Sep 2025) | Contract #: N00023-25-D-0149 | Focus: Not independently verified | Research needed.', 'WEXMAC TITUS award list')
on conflict do nothing;

insert into companies
  (name, role, website, phone, email, hq_city, hq_state, categories, certifications, size_flag, priority, outreach_status, notes, source)
values
  ('701C LLC', 'prime', NULL, NULL, NULL,
   'Sterling', 'VA', '{}', '{}', 'Small business', 'medium', 'not_contacted',
   'WEXMAC cohort: On-ramp 7 (Oct 2025) | Contract #: N00023-25-D-0150 | Focus: Not independently verified | Research needed.', 'WEXMAC TITUS award list')
on conflict do nothing;

insert into companies
  (name, role, website, phone, email, hq_city, hq_state, categories, certifications, size_flag, priority, outreach_status, notes, source)
values
  ('Anovaeon LLC', 'prime', NULL, NULL, NULL,
   'San Antonio', 'TX', '{}', '{}', 'Small business', 'medium', 'not_contacted',
   'WEXMAC cohort: On-ramp 7 (Oct 2025) | Contract #: N00023-25-D-0151 | Focus: Not independently verified — named in press as a Central Texas WEXMAC TITUS vendor | Research needed.', 'WEXMAC TITUS award list')
on conflict do nothing;

insert into companies
  (name, role, website, phone, email, hq_city, hq_state, categories, certifications, size_flag, priority, outreach_status, notes, source)
values
  ('Guardian 6 Solutions LLC', 'prime', NULL, NULL, NULL,
   'Cedar Hill', 'TX', '{"Security"}', '{}', 'Small business', 'medium', 'not_contacted',
   'WEXMAC cohort: On-ramp 7 (Oct 2025) | Contract #: N00023-25-D-0152 | Focus: Possibly security services (name-implied) — not independently confirmed | Research needed.', 'WEXMAC TITUS award list')
on conflict do nothing;

insert into companies
  (name, role, website, phone, email, hq_city, hq_state, categories, certifications, size_flag, priority, outreach_status, notes, source)
values
  ('KDP Global Enterprises LLC', 'prime', NULL, NULL, NULL,
   'Hollywood', 'FL', '{}', '{}', 'Small business', 'medium', 'not_contacted',
   'WEXMAC cohort: On-ramp 7 (Oct 2025) | Contract #: N00023-25-D-0153 | Focus: Not independently verified | Research needed.', 'WEXMAC TITUS award list')
on conflict do nothing;

insert into companies
  (name, role, website, phone, email, hq_city, hq_state, categories, certifications, size_flag, priority, outreach_status, notes, source)
values
  ('ResponseForce1, LLC', 'prime', NULL, NULL, NULL,
   'Fort Walton Beach', 'FL', '{}', '{}', 'Small business', 'medium', 'not_contacted',
   'WEXMAC cohort: On-ramp 7 (Oct 2025) | Contract #: N00023-25-D-0154 | Focus: Possibly emergency response (name-implied) — not independently confirmed | Research needed.', 'WEXMAC TITUS award list')
on conflict do nothing;

insert into companies
  (name, role, website, phone, email, hq_city, hq_state, categories, certifications, size_flag, priority, outreach_status, notes, source)
values
  ('SGK Global Services, LLC', 'prime', NULL, NULL, NULL,
   'Stafford', 'TX', '{}', '{}', 'Small business', 'medium', 'not_contacted',
   'WEXMAC cohort: On-ramp 7 (Oct 2025) | Contract #: N00023-25-D-0155 | Focus: Not independently verified | Research needed.', 'WEXMAC TITUS award list')
on conflict do nothing;

insert into companies
  (name, role, website, phone, email, hq_city, hq_state, categories, certifications, size_flag, priority, outreach_status, notes, source)
values
  ('Worldwide Employee Housing Solutions', 'prime', NULL, NULL, NULL,
   'Seguin', 'TX', '{"Housing"}', '{}', 'Small business', 'medium', 'not_contacted',
   'WEXMAC cohort: On-ramp 7 (Oct 2025) | Contract #: N00023-25-D-0156 | Focus: Workforce housing (self-descriptive) — named in press as a Central Texas WEXMAC TITUS vendor | Research needed.', 'WEXMAC TITUS award list')
on conflict do nothing;
