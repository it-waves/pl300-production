# Pronunciation defect registry (AZ-305)
| Date | Term | Defect | Fix |
|---|---|---|---|
| 2026-11-27 | "AZ-305", "A M" | letter A read as article "uh" | dictionary maps letter A to phoneme /ˈA/ |
| 2026-11-27 | "9:02 AM" | read "nine: zero two" | dictionary entry "nine oh two A M" |
- 2026-11-27 L03: '6:40 PM' phonemized as 'six:forty' (colon pause) → dict entry 'six forty P M'. Rule: every clock time in narration needs a dict entry; scan for \d:\d\d before TTS.
- 2026-11-27: user rule: 'VMs' = plural of VM (vee-EMZ), 'ACLs' = A C ELZ. Dict now uses inline phonemes.

- L12 (Nov 2026): added IaaS → "eye-az", PaaS → "pass", PostgreSQL → "Postgres Q L", MySQL → "my S Q L", MariaDB → "maria D B"; phonemes verified on the engine.
- L13 (Nov 2026): "I O" drops the O in Kokoro; rephrased as "reads and writes". OLTP, SSD, vCore(s), DTU verified on the engine.

- L15: added TDE → "T D E", VBS → "V B S", RSA → "R S A" (acronyms were read as words). Checked DBA/DBAs, URI, HSM, TLS on the real G2P: fine. Avoided saying "AES" (A read as "uh").

- L16: added MongoDB → "mongo D B", DocumentDB → "document D B". Checked NoSQL, JSON, Cosmos DB, Gremlin, Cassandra, hierarchical, "R U", "six AM", "SDK", "US": fine.

- L17: no new dictionary entries; checked SMB, NFS, SFTP, SDKs, MRIs, X-rays, rehydrate/rehydration, hierarchical namespace: fine.

- L18: IOPS → "eye-ops" (was spelled I O P S); SAP HANA → "S A P Hana" (HANA was spelled out).
- L19: "R A G Z R S"/"R A G R S" A read as "uh" → explicit phonemes; "read" in "read many"/"read access" read as "red" → forced "reed".
- L20: "Scala" read "skay-la" → forced "skah-la"; "nine A M" A read as "uh" → reworded "nine in the morning".

## L21 — Recommend a solution for data analysis
- Pre-scan: ICU and IoT written as "I C U" / "I O T" in narration (avoids "ick-you"/"eye-ot"); captions map back to ICU / IoT.
- Caption defect caught in QA: "I O T" collapsed to "IOT"; added "I O T" → "IoT" to captions.py _CAP (permanent).
- "live dashboard" correctly uses adjective /lˈIv/. No "red"/letter-A defects.

## L22 — Recommend a recovery solution for Azure and hybrid workloads that meets recovery objectives
- RPO/RTO/EHR spoken letter by letter; "dreads"/"ready" flagged by the "red" scan were false positives (correct).
- Caption fix: "Mars agent" (spoken) → "MARS agent" in captions; added to captions.py _CAP (permanent).
- Portal: hid Copilot "Help me create a vault" assist row (AI mark), not service content.

## L23 — Recommend a backup and recovery solution for compute
- Caught pre-TTS: spaced "A K S" read as "uh K S"; spaced "V Ms" read as "V M S". Fix: write "AKS" and "VMs" in narration (dictionary entries already give "A K S" and "V Ems").
- Rule going forward: never space-out AKS/VMs in scripts; scan flags 'ɐ kˈA' and 'ˌɛmˈɛs'.
- Engine: softened global camera push (scale 1.012→1.042 became 1.006→1.020) so left-aligned headers (blueprint, stress test) keep their margin on long segments.

## L24 — Recommend a backup and recovery solution for databases
- BACPAC was spelled letter by letter → dictionary entry /bˈækpæk/ ("back-pack").
- MySQL read "my S Q L" → dictionary entry "my sequel" (consistent with SQL = "sequel").
- PostgreSQL left as "post-gres Q L" (official pronunciation).

## L25 — Unstructured data backup (2026-11-29)
- Thumbnail: headline at 88px overflowed the copy box → 80px; measured text right edge 693 < 740. Gate: measure the thumbnail text edge on every lesson.
- Capture c25_files: mouse cursor visible in frame → recaptured after hovering at (1279,597). Gate: hover off-frame before every capture.
- Stress scene: long test title overlapped the result stamp → shortened to "Attacker deletes account".
- Captions: "Mars agent" → "MARS agent" (added to _CAP).
- Pronunciation scan: clean (no red / uh-A / V M S hits).

## L26 — Compute high availability (2026-11-29)
- Pronunciation scan: 8 "red" flags, all from "spread/spreads/spreading" (false positives, verified word by word).
- Captions: spelled SLA numbers split across cues ("99.9%" + "five") → cap_text now runs on the whole beat before splitting; added 99.99/99.95/99.9% and minutes mappings to _CAP.
- Scene fdzones: "update domain N" wrapped in VM boxes → 14px nowrap.
- Scene paasha: dead space at card bottoms → height 380.
- Portal s01: highlight box clipped the link under the dropdown → tightened. s02: note covered the portal banner → new notePos "mr" (middle right).
- Portal: new Create-VM preview hides availability set/scale set options → used "previous experience" for the full list.
- Browser: navigating away from a filled create form raises a native leave-page prompt that freezes the tab → open each capture in a fresh tab; tabs left for the user.

## L27 — Relational data high availability (2026-11-29)
- Pronunciation: "Read scale-out" and "equals read only" rendered as "red" in sentence context (word-level scan missed it) → added "read scale-out"/"Read scale-out"/"read only" to pron_dict; rephrased to "read-only". Gate now scans whole beats, not just single words. "already" is a false positive.
- Captions: "ninety nine point nine nine five" became "99.99% five" → cap_text now applies _CAP longest-first; added 99.995% mapping.
- Portal: SQL Database "Configure database" and MI "Configure Managed Instance" are disabled without a server/RG (would need admin credentials) → used PostgreSQL flexible server HA and MI failover-secondary screens instead.
- Portal: PostgreSQL zonal resiliency greyed out for this subscription/region → kept and narrated as a real-world check.
- Portal: search box held leftover text → cleared before capture. Cost panel icon clipped → re-framed scroll.
- Scenes sqlha/dbhamix: dead space in cards → shorter cards. s01 note overlapped cost panel → new noteCss override (custom note placement).
- Thumbnail chips overflowed → 17px text, measured ≥18px padding per chip.
- L28 (Nov 2026): nested dictionary replacement — "read access" key output was re-matched by the shorter "read" key, producing broken markup and "red". spoken() now uses placeholders so earlier replacements are never re-matched. Added global "read"/"Read" → reed (user rule: never "red"), plus LRS, ZRS, GRS, GZRS, RA, RA-GRS, RA-GZRS letter-by-letter. Captions: added 99.999%, capitalized 99.995%, 11/12/16 nines, about 25%.
- L29 (Dec 2026): "D4s" read as "dee fours" and the single letter "A" in "A for AMD" reduced to the article "uh". Added "D4s v5" → "D four S, v5" and "A for AMD" → stressed letter A. Captions keep the original "Standard D4s v5". Added caption mappings for 9 AM, 8 AM, 10,000, 24 hours, Version 2.9.
- L30 (Dec 2026): no new defects; added caption mappings for 11:40 PM, 150,000 / 400,000 / 80,000 / 20,000 / 6,000 / 2,000 IOPS, 65% / 72% / 90%, Version 3.0. IOPS confirmed as "eye-ops".

## L31 (Dec 3, 2026)
- KEDA → "Kay-da" ([Keda](/kˈAdə/)); Dapr → "Dapper"; ACR, ACI, GPU, SLA spelled as letters.
- GPUs first came out "G P ʌs"; fixed to G P [Us](/jˈuz/).
- Captions: "five to eight in the morning"→7:55 AM, "Twelve nodes"→12 nodes, "ten percent"→10%.

## L32 (Dec 3, 2026)
- SAP spelled "S A P". Gate RED flag on "ready" (ɹˈɛdi) is a false positive; checked.
- Captions: 3:12 AM, C#, 10 minutes, 24 (hours).
- L33 captions: 6 AM, 61%, 40,000, 64, 20 minutes, 2 AM, 3 AM.

## L34 (Dec 3, 2026)
- Gate RED flag on "ready" is a false positive. FIFO/DLQ appear on screen only; narration says "first in, first out" and "dead-letter queue".
- L34 captions: 9:20 AM, 312, 14 minutes, 64 KB, 10.

## L35 (Recommend an event-driven architecture)
- Checked on engine: CT (sˌitˈi), ICU (ˌIsˌijˈu), IDs (ˌIdˈiz), Avro (ˈævɹO), Kafka, idempotent, dead-lettered: all correct, no dict changes.
- Avoided on purpose: "IoT", ".dcm"/DICOM, "TTL" in narration (on screen only where shown).
- Captions: 2:47 AM, every 15 minutes, at 3:00, 13 minutes, 30 attempts, or 24 hours, up to 7/90 days, for 1 day, Version 3.5.

## L36 (Recommend a solution for API integration)
- Checked on engine: APIs (A P Is), API, SLA, Entra I D, "Standard v2" (vee two), 429 read as "four twenty nine". No dict changes.
- Avoided in narration: "VNet" (said "virtual network"), "JWT" (said "token").
- Captions: 10:05 AM, 9,000 calls, 100 calls, 429, version 3.2, 99.95%, 99.99%, 12 APIs, rate-limit-by-key, Version 3.6.
- Portal: APIM tier table scaled to 80% via a transform on the portal frame so all 8 tiers fit; tier-name chips added as a video overlay on the networking-rows frame (portal pixels untouched).

## L37 (Recommend a caching solution for applications)
- DEFECT FIXED: "Redis" was ɹᵻdiz ("reh-DEEZ"); added dict entry Redis → /ɹˈɛdɪs/ ("RED-iss"). Viewers see "Redis" in captions.
- Checked: cache-aside, eviction, Entra I D, Azure SQL ("sequel"), Front Door, Lagos, "time to live" (liv). NVMe kept on screen only.

## L38 (Recommend an application configuration management solution)
- Checked: sentinel, Key Vault, hierarchy, managed identity, "Max Slots", behaviour, App Configuration, SLA. No dict changes, gate flagged 0.
- Captions: 5:40 PM, 14 apps, 40-minute, 50%, 100%, 8/16/48 by label, release/snapshot 2.4, 1,000 requests, Version 3.8.

## L39 (Recommend an automated deployment solution for applications)
- DEFECT AVOIDED: "what-if" was phonemized with a dash glitch (wˌʌt—ɪf); narration uses "what if", captions restore "what-if".
- DEFECT AVOIDED: spaced "A K S" read "uh K S"; use "AKS" (engine spells A K S correctly).
- Checked: CI/CD (C I C D), Bicep (BY-sep), GitHub Actions, Terraform, canary, workload identity federation, T L S, "N A". Gate CAPS flags on CI/CD were false positives.
- Captions: 10:10 PM, 12 minutes, TLS 1.2 / 1.0, version 42, 10%/90%, 20 slots, N/A, Version 3.9.

## L40 (Evaluate a migration solution that leverages the Microsoft Cloud Adoption Framework for Azure)
- DEFECT FIXED: "rearchitect" was ɹˈɪɹʧIɾəkt ("reer-chitect"); added dict entries Rearchitect/rearchitect/Rearchitecting/rearchitecting → /ɹiˈɑɹkɪtˌɛkt/ ("ree-ARK-i-tekt").
- Checked: CAF (C A F), Azure Catalyst, Azure Arc, replatform, rehost, SaaS ("sass"), CRM, MRI, tenant, Corp. Gate RED flags were adjective "ready" (correct).
- Captions: 8:30, 400 servers, 40%, 20%, 300 milliseconds, 2027, Version 4.0, Lesson 41/43.

## L41 (Evaluate on-premises servers, data, and applications for migration)
- DEFECT FIXED: "ASP.NET" read "asp-net"; and spelled "A S P" read "uh S P". Added dict entry ASP.NET → /ˈA ˈɛs pˈi dˈɑt nˈɛt/ ("A S P dot net").
- Checked: RVTools (R V tools), Hyper-V, AKS, TCP, CSV, agentless, ninety fifth percentile, fourteen thirty three, one point three.
- Captions: 2:00 PM, 2023, 60 servers, 16 cores, 6%, 95th percentile, 1.3, 310/55/20/15, port 1433, 2026, 20%/80%, Version 4.1.

## L42 (Recommend a solution for migrating workloads to IaaS and PaaS)
- DEFECT FIXED: "ESXi" read "eskzi" → dict /ˌiˌɛsˌɛksˈI/ ("E S X i"); "vSAN" read letter by letter → dict /vˈisˌæn/ ("vee-san").
- Checked: vCenter, NSX, VMware HCX, HCX vMotion, Hyper-V, IIS, Tomcat, AKS, Mobility service agent.
- Captions: 11 PM, 6 hours, 40 Linux VMs, 180 VMs, 8 weeks, Version 4.2, Lesson 41.
- L43: checked MySQL (/mˈI sˈikwəl/), PostgreSQL (Postgres Q L), ERP, URL, DMS, CLI, vCore(s), "Read this banner" (reed), "readable". No new dictionary entries needed. On-screen "mongodump/mongorestore" avoided in narration ("native dump and restore tools").
- L43 VISUAL DEFECT FOUND (not pronunciation): cold2 scene mapped messages to beats 2-4 and the final line to beat 5, but cold opens since L12 have 4-5 beats, so the final line never appeared (L12-L42), and in 4-beat opens (L17-L34, L38-L42) message 3 never appeared either. Engine fixed in L43 to map by beat count.

## L44 (Recommend a solution for migrating unstructured data)
- DEFECT FIXED: "SATA" read letter by letter → dict /sˈɑɾə/ ("sah-tuh").
- Checked: USB, AES, NFS, SMB, AWS S3, AzCopy, Azure Arc, Data Box 120/525 (spoken "one twenty", "five twenty five"), "two-year-old".

## L45 (Recommend a connectivity solution that connects Azure resources to the internet)
- DEFECT FIXED: "NAT" spelled out → dict /nˈæt/ ("nat"); "SNAT" → /ˈɛsnˌæt/ ("ess-nat"); "IPv6" produced no audio → dict "I P v six".
- Checked: StandardV2 ("standard V two"), SKU (S K U), WAF (W A F), CDN, TLS, SSH, TCP, UDP, HTTP, FQDN, anycast, IPs, VMs.

## L46 (Recommend a connectivity solution that connects Azure resources to on-premises networks)
- DEFECT FIXED: "VpnGw1AZ"/"VpnGw2AZ" read "az" as a word → dict "V P N G W one/two A Z"; "IPsec" read "I sec" → "I P sec"; "MACsec" read "ma-see-sec" → "mac sec"; "IKEv2" read "ike-v two" → "I K E v two".
- Checked: GatewaySubnet, BGP, SD-WAN, SSTP, OpenVPN, RADIUS, Entra ID, MFA, FastPath, ExpressRoute, Metro, non-AZ.

## L47 (Dec 4, 2026)
- Added ErGw1AZ/ErGw2AZ/ErGw3AZ ("E R G W n A Z"), ErGwScale ("E R G W scale"), SR-IOV ("S R I O V"), vCPUs ("V C P Use", not "V C P us").
- Captions: "five past eight" -> 8:05 AM; gateway Gbps figures mapped to numerals.

## L48 (Dec 4, 2026)
- Checked DDoS ("dee-doss"), NSGs ("N S Gees"), FQDN, IDPS, SAS, WAF (letter by letter), URL: all fine on the engine, no new entries.
- Portal: hid the "AI Security (preview)" row on the firewall page to honour the no-"AI"-marks rule; grab.sh now detects halves by the blue header pixel.

## L49 (Dec 4, 2026)
- "HA" (HA ports) was read as the word "ha"; added HA -> "H A".

## QA videos (Dec 2026)
- Added MB/s, Gbps, ApplicationIntent=ReadOnly, vCore(s), kestrel.local, brightwell.local, kv-lumora-prod for the Practice Exam Explained videos.
- Added IDPS, OPENROWSET, OLTP, HCX, RDMA, MPI, SSISDB, DWUs, Standard_E16ads_v5, denyWriteAndDelete, denyDelete, daysAfterLastAccessTimeGreaterThan, enableAutoTierToHotFromCool, BlobCreated; single-letter hot-area rows now spoken as 'the letter X'.
- Exam 3: 'were last read'/'they're read again'/'was last read' -> red; verb 'records'/'record' (exemption records, records latency, logs record flows) forced to ɹəkˈɔɹd; 'setting lives in' -> livs.
- L02: "app dot powerbi dot com" was read "power-bye" → script now says "app dot power B I dot com" (caption shows app.powerbi.com). Added PPU ("P P U"), iOS ("I O S").
- 2026-12-05 PL-300 L02: "TMDL" and "CEO" were missing from pron_dict before TTS; added as "T M D L" / "C E O", regenerated the cold and desktop segments.
- 2026-12-05 PL-300 L03 (recap) and L04 (title, three, sketch): "KPIs" was hand-written as "K P Is", which bypasses pron_dict ("KPIs" -> "K P eyes") and risks "is". Fixed by writing "KPIs" and letting the dictionary handle it; both videos re-rendered and re-uploaded. Rule: never hand-spell plural acronyms; use the dictionary entry.
