import React, { useState, useEffect } from "react";

// Mobile‑first, TailwindCSS styling. No external UI libs required.
// Replace CALENDLY_URL and YT_URL with your links.
const CALENDLY_URL =
  "https://calendly.com/your-handle/30min?hide_event_type_details=1&hide_gdpr_banner=1&background_color=ffffff&text_color=111827&primary_color=111827";
const YT_URL = "https://www.youtube.com/embed/dQw4w9WgXcQ"; // placeholder

export default function LandingMetaRetention() {
  const [open, setOpen] = useState(false);
  const [stickyVisible, setStickyVisible] = useState(true);

  useEffect(() => {
    const onScroll = () => {
      // Hide sticky bar near footer
      const footer = document.getElementById("footer");
      if (!footer) return;
      const rect = footer.getBoundingClientRect();
      setStickyVisible(rect.top > window.innerHeight - 120);
    };
    window.addEventListener("scroll", onScroll);
    return () => window.removeEventListener("scroll", onScroll);
  }, []);

  return (
    <div className="min-h-screen bg-white text-neutral-900">
      {/* Announcement / Trust Bar */}
      <div className="w-full bg-neutral-900 text-white text-sm px-4 py-2 flex items-center justify-center gap-2">
        <span className="inline-flex h-2 w-2 rounded-full bg-emerald-400 animate-pulse" />
        <p className="font-medium">Limited 1:1 slots this week • Live on Zoom/Google Meet • Book & pay via Calendly</p>
      </div>

      {/* Header */}
      <header className="sticky top-0 z-30 backdrop-blur bg-white/80 border-b border-neutral-100">
        <div className="max-w-6xl mx-auto px-4 py-3 flex items-center justify-between">
          <div className="flex items-center gap-3">
            <div className="h-8 w-8 rounded-xl bg-neutral-900 text-white grid place-items-center font-bold">DG</div>
            <div className="leading-tight">
              <div className="font-semibold">Deepak Gupta</div>
              <div className="text-xs text-neutral-500">Performance Marketing & Retention</div>
            </div>
          </div>
          <nav className="hidden sm:flex items-center gap-6 text-sm text-neutral-700">
            <a href="#proof" className="hover:text-neutral-900">Proof</a>
            <a href="#offer" className="hover:text-neutral-900">What You Get</a>
            <a href="#content" className="hover:text-neutral-900">Content</a>
            <a href="#doubts" className="hover:text-neutral-900">Doubt‑Buster</a>
            <a href="#book" className="hover:text-neutral-900">Book</a>
          </nav>
          <button onClick={() => setOpen(true)} className="hidden sm:inline-flex items-center gap-2 rounded-xl bg-neutral-900 px-4 py-2 text-white text-sm font-semibold">
            Book 1:1 • 30m + 15m Q&A
          </button>
        </div>
      </header>

      {/* Hero */}
      <section className="max-w-6xl mx-auto px-4 pt-8 pb-6">
        <div className="grid md:grid-cols-2 gap-8 items-center">
          <div>
            <div className="inline-flex items-center gap-2 rounded-full border border-neutral-200 px-3 py-1 text-xs text-neutral-600 mb-3">
              <span className="h-1.5 w-1.5 rounded-full bg-emerald-500" /> High‑Intent, CRO‑led Growth
            </div>
            <h1 className="text-3xl leading-tight sm:text-4xl md:text-5xl font-extrabold tracking-tight">
              Scale Profits with <span className="underline underline-offset-4 decoration-emerald-400">Meta Ads</span> +
              <br className="hidden sm:block" />
              <span className="underline underline-offset-4 decoration-emerald-400">Retention</span> that Compounds
            </h1>
            <p className="mt-4 text-neutral-700 text-base sm:text-lg">
              4+ years. ₹6Cr+ ad spend managed. ₹30Cr+ revenue influenced. Multi‑category: fashion, wellness, apparel, nutrition, games/cards, real estate. Worked closely with folks at boAt, ASICS & HealthifyMe. Retention via WhatsApp & Email with avg <b>+30% AOV</b> and <b>~30% repeat rate</b>.
            </p>
            <div className="mt-6 flex flex-col sm:flex-row gap-3">
              <button onClick={() => setOpen(true)} className="inline-flex items-center justify-center rounded-2xl bg-neutral-900 px-5 py-3 text-white font-semibold">
                Book 1:1 Now
              </button>
              <a href="#content" className="inline-flex items-center justify-center rounded-2xl border border-neutral-300 px-5 py-3 font-semibold text-neutral-900">
                See How I Work
              </a>
            </div>
            <div className="mt-3 text-xs text-neutral-500">No fluff. Actionable fixes in the first session or don’t continue—simple.</div>
          </div>

          {/* Right: Social Proof Card */}
          <div className="bg-neutral-50 border border-neutral-200 rounded-3xl p-5 md:p-6">
            <div className="grid grid-cols-2 gap-4 text-center">
              <ProofStat kpi="₹6Cr+" label="Ad Spend Managed" />
              <ProofStat kpi="₹30Cr+" label="Revenue Influenced" />
              <ProofStat kpi="+30%" label="Avg AOV Uplift" />
              <ProofStat kpi="~30%" label="Avg Repeat Rate" />
            </div>
            <div className="mt-5 rounded-2xl bg-white border border-neutral-200 p-4">
              <p className="text-sm text-neutral-700">
                <b>Playbooks I bring:</b> Creative angles that convert, funnel math, CRO checklists, lifecycle flows (WhatsApp & Email), media plan & budget pacing, and crystal‑clear dashboards.
              </p>
            </div>
          </div>
        </div>
      </section>

      {/* Offer / What you get */}
      <section id="offer" className="max-w-6xl mx-auto px-4 py-8">
        <h2 className="text-2xl sm:text-3xl font-bold tracking-tight">What You’ll Get in the 1:1</h2>
        <ul className="mt-4 grid sm:grid-cols-2 gap-3">
          {[
            "Audit of Ad Account (Meta/Google) + Retention stack",
            "CRO Sweep: landing, PDP, cart, checkout – prioritized fixes",
            "Creative Planner: hooks, scripts, static angles, UGC briefs",
            "Metrics Model: CAC, MER, payback, contribution, iROAS",
            "Lifecycle Map: WhatsApp & Email flows that actually sell",
            "90‑Day Growth Plan: quick wins (7 days) + compounding levers",
            "Tracking sanity: events, attribution, duplication checks",
            "All notes + action items shared same day"
          ].map((item) => (
            <li key={item} className="flex items-start gap-3 rounded-2xl border border-neutral-200 p-3">
              <CheckIcon />
              <span className="text-sm sm:text-base text-neutral-800">{item}</span>
            </li>
          ))}
        </ul>
      </section>

      {/* Content / Show, don’t tell */}
      <section id="content" className="max-w-6xl mx-auto px-4 py-8">
        <div className="grid md:grid-cols-2 gap-6 items-start">
          <div>
            <h3 className="text-xl sm:text-2xl font-bold">Watch a 3‑min Breakdown</h3>
            <p className="mt-2 text-sm text-neutral-600">Short loom on how I diagnose leaks & craft a compounding plan.</p>
            <div className="mt-4 aspect-video rounded-2xl overflow-hidden border border-neutral-200">
              <iframe
                className="w-full h-full"
                src={YT_URL}
                title="Deepak – Meta+Retention Overview"
                allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share"
                allowFullScreen
              />
            </div>
          </div>
          <div>
            <h3 className="text-xl sm:text-2xl font-bold">Mini Case Snapshots</h3>
            <div className="mt-4 grid gap-4">
              <CaseTile title="Fashion – AOV up 28%, MER from 2.1 → 3.0" bullets={["Scaled winners, fixed PDP trust, bundles", "Abandoned cart WhatsApp nudge +3.8% CR"]} />
              <CaseTile title="Nutrition – 35% repeat in 60 days" bullets={["PMax + Lifecycle email with 3 NPS hooks", "Cross‑sell recipes → 1.4x LTV"]} />
              <CaseTile title="Cards/Game – CPA down 26%" bullets={["Hook testing on reels + static proof ads", "LP focus: rules + demo GIF = bounce ↓"]} />
            </div>
            <p className="mt-3 text-xs text-neutral-500">Worked closely with folks at boAt, ASICS & HealthifyMe. No logos shown due to NDAs.</p>
          </div>
        </div>
      </section>

      {/* CRO Doubt‑Buster – objection handling */}
      <section id="doubts" className="max-w-6xl mx-auto px-4 py-8">
        <h2 className="text-2xl sm:text-3xl font-bold tracking-tight">CRO Doubt‑Buster: Get Clarity Before You Book</h2>
        <div className="mt-4 grid md:grid-cols-2 gap-4">
          {doubts.map((d, i) => (
            <details key={i} className="group rounded-2xl border border-neutral-200 p-4 open:shadow-sm">
              <summary className="cursor-pointer list-none flex items-center justify-between">
                <span className="font-semibold text-neutral-900 pr-4">{d.q}</span>
                <span className="text-neutral-400 group-open:rotate-180 transition-transform">▾</span>
              </summary>
              <p className="mt-2 text-sm text-neutral-700">{d.a}</p>
            </details>
          ))}
        </div>
      </section>

      {/* Proof strip */}
      <section id="proof" className="max-w-6xl mx-auto px-4 py-6">
        <div className="rounded-3xl border border-neutral-200 p-4 bg-neutral-50 grid sm:grid-cols-4 gap-3 text-center">
          <ProofPill text="4+ years hands‑on" />
          <ProofPill text="₹6Cr+ ad spend" />
          <ProofPill text="₹30Cr+ revenue influenced" />
          <ProofPill text="Retention: +30% AOV / ~30% repeat" />
        </div>
      </section>

      {/* How it works */}
      <section className="max-w-6xl mx-auto px-4 py-8">
        <h2 className="text-2xl sm:text-3xl font-bold tracking-tight">How Booking Works</h2>
        <ol className="mt-4 grid md:grid-cols-3 gap-4">
          <Step n={1} title="Pick a slot" desc="Tap ‘Book 1:1’, choose time in Calendly, and complete payment." />
          <Step n={2} title="Answer 5 prompts" desc="Share ad account/Shopify links, current KPIs & bottlenecks." />
          <Step n={3} title="Get the plan" desc="Live audit + doc with prioritized fixes within 24 hours." />
        </ol>
      </section>

      {/* Booking */}
      <section id="book" className="max-w-6xl mx-auto px-4 py-8">
        <div className="rounded-3xl border border-neutral-200 overflow-hidden">
          <div className="p-5 sm:p-6 bg-neutral-900 text-white">
            <h3 className="text-xl sm:text-2xl font-bold">Ready to Reduce CAC & Grow Profits?</h3>
            <p className="mt-1 text-sm text-neutral-200">Book a 30‑min 1:1 (+15‑min Q&A). High‑intent founders only.</p>
            <button onClick={() => setOpen(true)} className="mt-4 inline-flex items-center rounded-xl bg-white text-neutral-900 font-semibold px-4 py-2">
              See Available Times
            </button>
          </div>
          <div className="p-4 bg-white text-sm text-neutral-700">
            Prefer WhatsApp first? <a className="font-semibold underline" href="https://wa.me/919999999999" target="_blank" rel="noreferrer">Message me</a>.
          </div>
        </div>
      </section>

      {/* Footer */}
      <footer id="footer" className="max-w-6xl mx-auto px-4 py-10 text-sm text-neutral-600">
        <div className="flex flex-col sm:flex-row gap-3 sm:items-center sm:justify-between">
          <div>© {new Date().getFullYear()} Deepak Gupta — Performance Marketing & Retention</div>
          <div className="flex items-center gap-4">
            <a href="#doubts" className="hover:text-neutral-900">FAQs</a>
            <a href="#proof" className="hover:text-neutral-900">Proof</a>
            <a href="#book" className="hover:text-neutral-900">Book</a>
          </div>
        </div>
      </footer>

      {/* Sticky mobile CTA */}
      {stickyVisible && (
        <div className="fixed bottom-0 inset-x-0 z-40 sm:hidden">
          <div className="mx-3 mb-3 rounded-2xl border border-neutral-200 bg-white shadow-lg p-3 flex items-center justify-between">
            <div className="text-xs leading-tight text-neutral-700">
              <div className="font-semibold text-neutral-900">Book 1:1 • 30m + 15m Q&A</div>
              <div>Meta Ads + Retention</div>
            </div>
            <button onClick={() => setOpen(true)} className="rounded-xl bg-neutral-900 text-white font-semibold px-3 py-2">
              Check Slots
            </button>
          </div>
        </div>
      )}

      {/* Calendly Modal */}
      {open && (
        <div className="fixed inset-0 z-50 bg-black/50 backdrop-blur-sm flex items-center justify-center p-4" role="dialog" aria-modal="true">
          <div className="w-full max-w-3xl rounded-2xl bg-white overflow-hidden">
            <div className="flex items-center justify-between border-b border-neutral-200 px-4 py-3">
              <div className="font-semibold">Book & Pay — 1:1 Strategy Session</div>
              <button onClick={() => setOpen(false)} className="text-neutral-500 hover:text-neutral-900" aria-label="Close">✕</button>
            </div>
            <div className="h-[70vh]">
              <iframe
                title="Calendly Inline"
                className="w-full h-full"
                src={CALENDLY_URL}
                frameBorder={0}
              />
            </div>
          </div>
        </div>
      )}
    </div>
  );
}

function ProofStat({ kpi, label }: { kpi: string; label: string }) {
  return (
    <div className="rounded-2xl bg-white border border-neutral-200 p-4">
      <div className="text-2xl font-extrabold">{kpi}</div>
      <div className="mt-1 text-xs text-neutral-600">{label}</div>
    </div>
  );
}

function ProofPill({ text }: { text: string }) {
  return (
    <div className="rounded-xl bg-white border border-neutral-200 px-3 py-2 text-sm font-medium text-neutral-800 text-center">
      {text}
    </div>
  );
}

function Step({ n, title, desc }: { n: number; title: string; desc: string }) {
  return (
    <li className="rounded-2xl border border-neutral-200 p-4">
      <div className="flex items-center gap-3">
        <div className="h-8 w-8 rounded-full bg-neutral-900 text-white grid place-items-center font-bold">{n}</div>
        <div className="font-semibold">{title}</div>
      </div>
      <p className="mt-2 text-sm text-neutral-700">{desc}</p>
    </li>
  );
}

function CaseTile({ title, bullets }: { title: string; bullets: string[] }) {
  return (
    <div className="rounded-2xl border border-neutral-200 p-4">
      <div className="font-semibold">{title}</div>
      <ul className="mt-2 space-y-1 list-disc pl-5 text-sm text-neutral-700">
        {bullets.map((b) => (
          <li key={b}>{b}</li>
        ))}
      </ul>
    </div>
  );
}

function CheckIcon() {
  return (
    <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="currentColor" className="h-5 w-5 text-emerald-600 mt-0.5">
      <path fillRule="evenodd" d="M2.25 12c0-5.385 4.365-9.75 9.75-9.75s9.75 4.365 9.75 9.75-4.365 9.75-9.75 9.75S2.25 17.385 2.25 12zm13.36-2.59a.75.75 0 10-1.22-.86l-4.2 5.95-2.07-2.07a.75.75 0 10-1.06 1.06l2.75 2.75c.33.33.86.29 1.13-.09l4.67-6.74z" clipRule="evenodd" />
    </svg>
  );
}

const doubts = [
  {
    q: "Is this for my category? (fashion, wellness, nutrition, games/cards, real estate)",
    a: "Yes. I’ve scaled across these categories. Frameworks stay same, hypotheses differ. We’ll adapt creatives, offers, and lifecycle flows to your buying cycle."
  },
  {
    q: "What will I walk away with?",
    a: "A prioritized punch‑list (quick wins + compounding levers), creative plan, funnel fixes, and a 90‑day roadmap. You’ll know exactly what to execute next."
  },
  {
    q: "Do you also fix retention?",
    a: "Absolutely. WhatsApp + Email flows (welcome, abandon, win‑back, cross‑sell) with messaging that sells, not spams—mapped to your SKUs and AOV tiers."
  },
  {
    q: "We tried agencies before—why will this work?",
    a: "Because we align on math. We set targets (MER/CAC/payback), fix tracking, then test high‑impact creatives. No vanity metrics, only ROI math."
  },
  {
    q: "How is payment handled?",
    a: "Directly inside Calendly during booking (cards/UPI via provider). You get instant confirmation + calendar invite."
  },
  {
    q: "What access do you need?",
    a: "View‑only ad account, GA4/Shopify, and sample creatives. If not possible before call, we do a screen‑share audit live."
  },
  {
    q: "Will you share templates?",
    a: "Yes—CRO checklists, creative briefs, and flow maps so your team can execute fast."
  },
  {
    q: "What if I’m not satisfied?",
    a: "Tell me within 24 hours—we’ll either fix gaps immediately or I’ll comp an additional working session to close the loop."
  }
];
