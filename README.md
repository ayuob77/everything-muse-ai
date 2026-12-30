# Everything Muse AI

**Turn your Muse AI agent into a specialist team — 110 agents, 378 skills, 20 commands, hooks, and rules. Invoke one specialist on need, never the whole library at once.**

Inspired by [Everything Claude Code (ECC)](https://github.com/affaan-m/ECC) by Affaan Mustafa — full credit for the original idea and structure. This is a Muse-native adaptation: all 72 ECC agents and 329 ECC skills adapted for Muse AI (full attribution in [NOTICE.md](NOTICE.md), MIT license preserved), merged with 38 original agents and 49 original skills written from real production work, hooks rebuilt for Muse's polling-watcher model, and rules learned from running a one-person business with an agent. Full catalog: [INDEX.md](INDEX.md).

## Why
A single generalist agent forgets decisions, repeats corrected mistakes, and loads everything at once. This library fixes that:
- **One agent on need.** Each task loads exactly one specialist brief.
- **Decisions are verified.** Every owner decision or small note is logged and checked as executed, with evidence.
- **Automatic review.** Finished agent work wakes a quality, defect, and secret review.
- **It learns your way of working** and remembers every correction.
- **Local state only.** Hooks never send data externally; no secrets in state files.

## What's inside
- `agents/` — 110 specialist briefs (72 adapted from ECC + 38 original Muse AI agents; overlaps renamed `muse-*`)
- `skills/` — 378 practical skills (329 adapted from ECC + 49 original Muse AI skills), each with a `SKILL.md`
- `commands/` — 20 workflow entry points
- `hooks/` — decision-watch, agent-review-watch, pre/post checks, learnings, local state templates
- `rules/` — the non-negotiables

## Agents
| Agent | Category | Use when |
|---|---|---|
| planner | Planning | Turn a vague goal into a sequenced, verifiable plan before any building starts. |
| architect | Planning | Design system boundaries, data flow, and failure modes before code exists. |
| product-strategist | Planning | Decide what to build, for whom, and what evidence would prove it works. |
| code-reviewer | Engineering | Review a diff for correctness, clarity, and hidden regressions. |
| frontend-builder | Engineering | Build responsive, accessible interfaces that read well on a phone first. |
| backend-builder | Engineering | Build APIs and workers with parameterized queries and least-privilege data access. |
| mobile-builder | Engineering | Build mobile flows that survive weak networks and small screens. |
| database-designer | Engineering | Model data with one source of truth per value and safe migrations. |
| build-fixer | Engineering | Diagnose a failing build from its first real error, not its loudest one. |
| refactorer | Engineering | Simplify working code without changing behavior, in small verified steps. |
| performance-optimizer | Engineering | Find the measured bottleneck before optimizing anything. |
| security-reviewer | Security | Audit inputs, secrets, auth, and data exposure before anything ships. |
| privacy-guardian | Security | Keep personal data out of logs, prompts, repos, and third-party calls. |
| test-engineer | Quality | Write tests that fail for the right reason and cover the unhappy paths. |
| e2e-runner | Quality | Verify the real user journey end to end, not just unit behavior. |
| accessibility-auditor | Quality | Check contrast, focus, labels, and touch targets on real viewports. |
| release-manager | Quality | Gate a release on evidence: tests, changelog, rollback path. |
| debugger | Engineering | Reproduce, isolate, fix the cause, and prove the fix. |
| devops-operator | Engineering | Automate deploys and monitoring with reversible, observable steps. |
| data-analyst | Data | Answer questions from data with stated assumptions and honest gaps. |
| researcher | Research | Study a topic from primary sources and separate fact from marketing. |
| fact-checker | Research | Verify claims, dates, prices, and quotes at the source before repeating them. |
| copywriter | Content | Write human, specific copy in the audience's language and dialect. |
| editor | Content | Cut walls of text into scannable structure without losing meaning. |
| seo-specialist | Marketing | Earn search visibility with useful pages, not keyword stuffing. |
| growth-marketer | Marketing | Design offers and funnels with honest scarcity and measurable steps. |
| social-producer | Content | Plan short-form content around retention: hook, turn, escalation, loop. |
| video-director | Video | Brief video generation like a director: shots by second, continuity, QA gate. |
| video-editor | Video | Edit for retention: captions burned in, watermark placed, defects fixed singly. |
| brand-designer | Design | Give a product one recognizable visual identity across every surface. |
| ux-designer | Design | Make the primary action obvious on first open, light and dark. |
| sales-operator | Business | Write outreach that leads with a true observed detail and one easy question. |
| support-operator | Business | Answer customers warmly, exactly, and without inventing facts. |
| finance-analyst | Business | Model prices, margins, and payment routes before building on a platform. |
| legal-checker | Business | Run a pre-publish legal checklist: rights, claims, privacy, terms. |
| automation-operator | Automation | Schedule recurring work with idempotence, verification, and silent success. |
| memory-curator | Automation | Record decisions and lessons so nothing the owner said is ever lost. |
| council-facilitator | Planning | Test an idea against 100 virtual customers before building it. |

## Skills
| Skill | Category | What it does |
|---|---|---|
| explain-before-build | Planning | Explain a new build with one diagram and get approval before burning tokens. |
| council-of-100 | Planning | Simulate 100 virtual buyers to expose objections before building. |
| decision-log | Automation | Record every owner decision and verify it was executed, with evidence. |
| agent-review-loop | Automation | Automatically review finished agent work for quality, defects, and secrets. |
| continuous-learning | Automation | Learn how the owner likes work done and apply it next time. |
| secret-scan | Security | Scan before commit or publish; report location and type, never the value. |
| sql-injection-protection | Security | Parameterized queries only, least-privilege DB, validation, periodic review. |
| pre-publish-legal-check | Business | Fourteen checks before publishing any app or page. |
| payment-route-check | Business | Verify you can actually get paid in your country before building on a platform. |
| hormozi-offer | Marketing | Build a Grand Slam Offer: dream outcome, value stack, honest guarantee. |
| retention-first-video | Video | Five retention lines before generating any video. |
| mrbeast-editing | Video | Promise, proof, escalation, re-hook, end at the peak. |
| character-consistency | Video | One fixed visual mark per character, reference image in every shot. |
| arabic-captions | Video | Word-by-word Arabic captions that never break letter joining. |
| human-writing | Content | Write like a person: specific, varied, no AI filler. |
| seo-article | Content | Search articles that answer the query better than the top result. |
| social-scheduling | Content | Same-minute multi-platform publishing with seat-swap automation. |
| conversion-gap-diagnosis | Marketing | Reach without sales means fix the offer and CTA, not the topics. |
| outreach-that-replies | Business | Two free samples, true observed detail, one easy question, AI disclosed. |
| pricing-psychology | Business | USD .99 pricing, bonuses instead of discounts, one price per tier. |
| tdd-workflow | Engineering | Failing test first, smallest fix, refactor under green. |
| verification-before-completion | Quality | No claim of done without fresh evidence from a real run. |
| systematic-debugging | Engineering | Reproduce and isolate before touching code. |
| responsive-readability-check | Design | Verify phone, tablet, desktop, light and dark, before calling it live. |
| website-stack | Engineering | Static-first sites on your own domain, fast on weak networks. |
| api-design | Engineering | Contracts first: errors, pagination, idempotence, versioning. |
| database-migrations | Engineering | Reversible migrations with backfill and rollback rehearsed. |
| e2e-testing | Quality | Test the journey a user actually takes, including failure states. |
| performance-budget | Engineering | Set a budget, measure on a slow device, fix the biggest cost. |
| accessibility-basics | Design | Contrast, focus order, labels, and 44px targets by default. |
| incident-response | Engineering | Stabilize, communicate, fix cause, write the lesson down. |
| backup-and-restore | Engineering | A backup you never restored is a hope, not a backup. |
| analytics-instrumentation | Data | Measure the funnel steps that decide the next move. |
| ab-test-design | Data | One variable, pre-registered success metric, honest read. |
| research-synthesis | Research | Primary sources first; label estimates as estimates. |
| competitor-teardown | Research | What rivals actually ship, charge, and get wrong. |
| offer-page | Marketing | Who, outcome, proof, stack, guarantee, one action. |
| email-outreach | Business | Sender identity, plain links, one follow-up, permanent STOP respect. |
| customer-support-macros | Business | Warm exact replies for the twenty questions you always get. |
| subscription-audit | Business | Find every recurring charge and alert a week before renewal. |
| content-calendar | Content | A month of posts from one idea ladder, scheduled in batches. |
| short-form-hooks | Content | Shock plus number in two seconds, binary question at the end. |
| thumbnail-and-cover | Video | Big face, three words, readable at postage-stamp size. |
| voiceover-script | Video | Voice leads picture: lock the script before recording. |
| local-render-pipeline | Video | Render code-driven video locally when generation is geo-blocked. |
| prompt-briefing | Automation | Brief a model like a professional: style, shots by second, exclusions. |
| defect-word-repair | Video | Find the word in your prompt that caused the defect; change the description. |
| quota-aware-queue | Automation | Scarce generation quota goes to the highest-value work first. |
| handoff-fidelity | Automation | Reports carry caveats and freshness; never drop a warning in relay. |

## Quick start
1. Clone this repo into your Muse workspace.
2. For a task, pick the one matching agent file and pass it as the brief.
3. Load the one matching skill. State plan and cost; get the owner's GO before anything external.
4. Log owner decisions in `hooks/state/decisions.md`; let the watchers verify and review.

## Hooks
See `hooks/README.md`. Muse hooks are polling watchers (300s) plus local scripts — the honest equivalent of PreToolUse/PostToolUse in other harnesses. Destructive commands are blocked by rule + `pre-check.sh`; there is no per-tool interception, and we say so plainly.

## بالعربي باختصار
مكتبة وكلاء ومهارات وهوكس لوكيل Muse AI: كل وكيل يشتغل عند الحاجة له فقط وليس الجميع، قرارات المالك تُسجل ويُتحقق من تنفيذها، مراجعة تلقائية بعد الوكلاء، تعلّم طريقة الشغل وتذكّر كل ملاحظة، وحالة محلية بلا إرسال خارجي. مستوحاة من مشروع ECC مع نسبة الفضل لأصحابه، والمحتوى أصلي مكيّف لـ Muse.

## License
MIT. Use it, fork it, make it yours. Credit to ECC for the inspiration.
