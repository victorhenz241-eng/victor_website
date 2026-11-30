;;;; content.lisp — everything about YOU lives here, as plain Lisp data.
;;;;
;;;; This is the only file you need to touch to change the text on the site.
;;;; Everything marked TODO is a placeholder: rewrite it in your own words.
;;;; Anything set to NIL is simply not shown.
;;;;
;;;; The repo is public, so comments here are public too: keep private notes
;;;; (phone number, drafts) out of this file.

(in-package #:victor-site)

(defparameter *name* "Victor Henz")

(defparameter *domain* nil
  "Your custom domain, e.g. \"victorhenz.com\". Leave NIL until you've bought it
and pointed it at GitHub Pages — the build then writes the CNAME file for you.")

(defparameter *base-path* (if *domain* "/" "/victor_website/")
  "Where the site lives on its server. Without a domain, GitHub Pages serves it under
the repo's name (github.io/victor_website/); with a domain it sits at the root.
Only the 404 page uses this: normal pages keep relative links, which work anywhere.")

(defparameter *pages-origin* "https://victorhenz241-eng.github.io"
  "The GitHub Pages address of your account. Until *domain* is set, the site lives
at this address followed by *base-path*. Only the link-preview picture uses it:
apps like LinkedIn need that picture's full address, a relative one won't do.")

(defparameter *eyebrow* "AI engineering · CentraleSupélec × ESSEC"
  "The small monospace line above the big headline.")

(defparameter *headline*
  '("Hi, I'm Victor." (:br) "Welcome to my " (:em "website") ".")
  "The big serif headline. Notice it's an HTML tree, not a string: that's how
the italic part gets its own <em> tag, and (:br) breaks the line. Lisp data and HTML are the same thing here.")

(defparameter *intro*
  "AI engineering student with a 4.0 GPA. I built and shipped two AI tools used in production at Canal+, and won first place among 120 participants at the Secure Horizons 2026 hackathon with a 4-person team. I'm looking for a Summer 2027 internship in applied AI or data science in New York or San Francisco. Based in Washington, DC from January 2027."
  "Also used as the page's meta description, the snippet search engines show.")

(defparameter *about*
  '("I like building things."
    "I'm fascinated by AI and how fast it's moving. Every week the tools get a little better, and the world quietly rearranges itself around them. I don't just want to watch that happen: I want to help build it, one useful tool at a time."
    "On this site you'll find what I've built, where I've worked, and what keeps me busy away from the keyboard. Enjoy!")
  "Each string becomes one paragraph.")

(defparameter *about-photo*
  '(:file "media/portrait.jpg"
    :alt "Portrait of Victor Henz, smiling, in a dark blazer and white shirt.")
  "A portrait beside the About text. It only appears once the file exists in static/;
until then the section is text only. :alt describes it for people who can't see it.")

(defparameter *links*
  '(("GitHub"   "https://github.com/victorhenz241-eng")
    ("LinkedIn" "https://www.linkedin.com/in/victor-henz-158471267/")
    ("Email"    "mailto:victor.henz@essec.edu") ; mailto: makes the link open an email
    ;; static/cv.pdf is the public copy, without the phone number. Everything in
    ;; static/ is public, so never put the full version there.
    ("CV"       "cv.pdf"))
  "(label url) pairs. Links with a NIL url are hidden.")

(defparameter *experience*
  '((:role "AI Engineer Intern"
     :org "Canal+ · Benelux Central Europe (BCE)"
     :place "Luxembourg"
     :dates "May – Aug 2026"
     :summary "Built and shipped two internal AI apps (Next.js, Cloud Run) that let Canal+ leadership and editorial teams query company data in natural language. Designed the Snowflake Cortex Analyst semantic layer, and built a text-to-SQL microservice (FastAPI, Docker) that moved the curation agent onto the group's internal AI platform, scoring 35/36 (97%) on an automated eval suite. The Canal+ group CEO asked for a live demo.")
    (:role "Co-founder & Developer"
     :org "Parsed"
     :place "Luxembourg"
     :dates "Jan – Jun 2025"
     :summary "Co-founded, with my brother Vivien, an AI news app personalized to each user's profession and location, and launched it on the App Store. Built the personalization engine and a political-bias detector, back when AI coding tools were still early. Grew it to 2,000+ users, with coverage in the Luxembourg press. The app is no longer live, but building it, launching it and trying to sell it taught me more about products than anything before."))
  "Newest first, one plist per role.")

(defparameter *skills*
  ;; Each list is (group skill skill ...). The first two groups' skills come from
  ;; the CV; Claude, Neo4j, React, Rust, Supabase, n8n and Common Lisp come from
  ;; the projects on this site, where they were part of what I built myself.
  '(("AI & data"
     "LLM agents" "LLM evaluation" "Text-to-SQL" "Semantic modeling"
     "Snowflake Cortex Analyst" "Snowflake Cortex Agents" "Claude on Amazon Bedrock")
    ("Languages & frameworks"
     "Python" "SQL" "TypeScript" "Rust" "Next.js" "FastAPI" "React" "Common Lisp")
    ("Infrastructure & tools"
     "Docker" "Neo4j" "Google Cloud Run" "Vercel" "Supabase" "n8n" "Git"))
  "The toolbox, grouped so a reader can scan it in a few seconds.")

(defparameter *languages*
  '(("French" "mother tongue")
    ("English" "bilingual")
    ("German" "proficient")
    ("Luxembourgish" "proficient"))
  "(language level) pairs, in the CV's words.")

(defparameter *education*
  '((:role "Exchange semester"
     :org "George Washington University"
     :place "Washington, D.C."
     :dates "Jan – May 2027"
     :summary nil)
    (:role "BSc AIDAMS — AI, Data & Management Sciences"
     :org "CentraleSupélec × ESSEC Business School"
     :place "France"
     :dates "2024 – 2028"
     :summary "GPA 4.0 / 4.0. Machine learning, computer vision, stochastic processes, algorithms, big data systems.")))

(defparameter *outside-work*
  '((:what "Track and field"
     :dates "2021 – present"
     :text "Represented Luxembourg in the 1500m at the European Youth Olympic Festival. National U18 champion in cross country and the 800m; runner-up at the senior indoor 800m nationals.")
    (:what "Football"
     :dates "2010 – 2024"
     :text "Over a decade at a high level with Racing FC Union Luxembourg. MVP at NECIS Varsity in Amsterdam (2023).")
    (:what "Class representative, AIDAMS"
     :dates "2024 – present"
     :text "Led a formal petition to the administration on how the GPA is computed.")
    (:what "Founder, ELA Charity Week"
     :dates "2023"
     :text "Launched my school's first charity week, which raised €1,200+ for the ELA."))
  "Sport and leadership, shown small under Education: a human detail, not a headline.")

(defparameter *outside-media*
  ;; A photo and a 4-second silent loop from the same day on the track. Like every
  ;; picture on the site, each one shows only once its file exists in static/.
  '(:photo (:file "media/outside-running.jpg"
            :alt "Victor on a blue running track in the red and light-blue Luxembourg team kit, bib number 82.")
    :video (:file "media/outside-running-finish.mp4"
            :poster "media/outside-running-finish-poster.jpg"
            :alt "Filmed from the stands: runners in the light-blue Luxembourg kit come down the home straight, and Victor, bib 82, crosses the finish line.")
    :caption "On the track, June 2024.")
  "The pictures beside the Outside work list. :alt describes each one.")

(defparameter *projects-intro* "Here are some of my projects."
  "The line under the Projects label. The cards are a selection, not everything.")

(defparameter *projects*
  ;; Strongest first: a recruiter may only read the first card or two.
  ;; :featured  gets a bigger card on the home page
  ;; :blurb     the one line on the card (the case-study page shows :summary)
  ;; :card      what fills the top of the card: (:video file :poster file) or
  ;;            (:image file :alt "..."), shown only once the file exists.
  ;;            Without it, or until then, the card draws something from the
  ;;            project's own data instead (:stat, :funnel or :diagram).
  '((:name "Cut the Line"
     :slug "cut-the-line"
     :url "https://github.com/Coachbet/projet_utopia"
     :featured t
     :blurb "Real-time protection against phone scams and AI-cloned voices. 1st of 120 at the Secure Horizons 2026 hackathon."
     :summary "Won first place and the €7,000 prize among 120 participants at the Secure Horizons 2026 hackathon (ESSEC), with a 4-person team. We built a product that detects phone scams and AI-cloned voices while the call is happening."
     :tags ("hackathon winner" "Claude" "Twilio" "FastAPI" "wav2vec2")
     :links (("Code" "https://github.com/Coachbet/projet_utopia"))
     :stats (("1st" "of 120 participants, Secure Horizons 2026")
             ("€7,000" "prize")
             ("4" "people on the team"))
     ;; The card's still (shown under reduced motion) is a frame of the loop
     ;; itself, at 7.6 s: all four signals lit and the score at 89, "Danger".
     :card (:video "media/cut-the-line-card.mp4" :poster "media/cut-the-line-card-poster.jpg")
     :stat ("1st" "of 120")
     ;; The demo we made, with sound. Plays only when you press play.
     :video (:file "media/cut-the-line-demo.mp4"
             :poster "media/cut-the-line-poster.jpg"
             :sound t
             :caption "The product demo (1 min 10 s, with sound).")
     ;; Photos from the event: every .jpg in static/media/cut-the-line/, sorted by
     ;; name. One description per photo, in the same order. No photos, no section.
     :gallery (:folder "media/cut-the-line/"
               :heading "At the hackathon"
               :alts ("Our team on stage after the results, under a screen that reads: Cut the Line, winner of Secure Horizons 2026."
                      "Pitching the business model on stage."
                      "The team at work on laptops around a table during the hackathon."))
     :sections
     (("The challenge"
       "Phone scams aimed at older people follow the same script: a relative in trouble, a fake bank advisor or a fake police officer, pushing for an urgent payment and asking to keep it secret. A few seconds of public audio are now enough to clone a voice, and the number on screen can be spoofed."
       "Spam filters act before the call and bank checks act after the payment. Nothing protects the conversation itself.")
      ("What we built"
       "Cut the Line sits on the call path of the person it protects. Calls from people in their contact book pass through untouched: they are never listened to. An unknown caller first hears that the call is being analyzed. Only then does live transcription start, and four weighted signals feed a risk score."
       "The response is graduated: a warning on the screen, then a spoken warning only the callee hears and a text to the real relative, then the caller is put on hold. There is no automatic hang-up, by design: a false alarm on a real family emergency would be serious."
       "At any moment the callee can ask for an identity check. A 4-digit code is texted to the number the contact book holds for the claimed relative, never to the number on screen. A cloned voice on a spoofed number never receives it.")
      ("My part"
       "It was a team project, and I built the scoring side: the four risk signals, the scoring engine with its circuit breakers, and the live dashboard."
       "I tuned the content analyzer (Claude on Amazon Bedrock) against failures we measured on degraded phone speech, added French number normalization, and added a signal for when the real contact answers NO to \"is that you calling?\". I also integrated the two halves of the codebase into one shared event contract.")
      ("The pitch"
       "We pitched the product and its business plan, a paid subscription for all age groups, to a jury of industry professionals that included KPMG's Head of AI.")
      ("Stack"
       "Python 3.12 and FastAPI in a hexagonal architecture, Twilio (Media Streams, Conference, Voice JS SDK), Amazon Transcribe streaming, Claude on Amazon Bedrock, wav2vec2 for synthetic voices, SQLite for call metadata.")
      ("Result"
       "First place among 120 participants at the Secure Horizons 2026 hackathon at ESSEC, in October 2026, and the €7,000 prize. Built in 36 hours, chosen by 12 jury members."))
     ;; The score, drawn like the other diagrams (see DIAGRAM-SVG). The weights and
     ;; thresholds are the real ones from the project's README.
     :diagram
     (:heading "The score"
      :after "My part"
      :flow :right
      :title "Cut the Line risk score"
      :caption "Four weighted signals make one score; the score picks the response. Circuit breakers keep a strong signal from being averaged away, and a synthetic voice alone can never push the score above 64."
      :nodes ((content    :at (0 0) :label "Claude content" :note "weight 45")
              (keywords   :at (0 1) :label "Keywords" :note "weight 20")
              (voice      :at (0 2) :label "Synthetic voice" :note "weight 20")
              (reputation :at (0 3) :label "Reputation" :note "weight 15")
              (score      :at (1 1.5) :label "Risk score" :note "0 – 100")
              (caution    :at (2 0.5) :label "Caution" :note "40 – 64")
              (alert      :at (2 1.5) :label "Alert" :note "65 – 84")
              (hold       :at (2 2.5) :label "Intervention" :note "85 and up"))
      :edges ((content -> score)
              (keywords -> score)
              (voice -> score)
              (reputation -> score)
              (score -> caution "on screen")
              (score -> alert "warn + text")
              (score -> hold "on hold"))
      :pulse (content score hold)))
    (:name "Event-Market Graph"
     :slug "event-market-graph"           ; a :slug means "give this project its own page"
     :url "https://event-market-graph-ten.vercel.app"
     :featured t
     :blurb "A Neo4j knowledge graph linking geopolitical events to market moves, walked by a LangGraph agent."
     :summary "A Neo4j knowledge graph linking geopolitical events to market moves, with a LangGraph agent that walks it. 5-person team project: I built the animated React frontend and the Docker infrastructure."
     :tags ("Neo4j" "LangGraph" "React" "Docker")
     ;; A 9-second silent loop for the home page card: the agent walking the graph,
     ;; cut from a screen recording of the live demo. Without the file, the card
     ;; would show a small copy of the schema diagram below instead.
     :card (:video "media/event-market-card.mp4" :poster "media/event-market-card-poster.jpg")
     :links (("Live demo" "https://event-market-graph-ten.vercel.app")
             ("Code" "https://github.com/victorhenz241-eng/graphdb-event-market"))
     :stats (("6" "market series: Brent, WTI, EURUSD, USDJPY, US 10Y, VIX")
             ("~4,500" "geopolitical and central-bank events")
             ("880" "daily price points")
             ("6 months" "of events and prices, Feb – Jul 2026"))
     ;; A screen recording of the live demo replaying one agent run. It is silent
     ;; (no :sound), so it loops while it's on screen, like the card videos; the
     ;; page adds a "Live demo" link after the caption.
     :video (:file "media/event-market-demo.mp4"
             :poster "media/event-market-poster.jpg"
             :caption "A recorded replay of the live demo. The agent answers: \"What was Brent's largest daily move in the last 90 days, and which events came just before it?\""
             ;; :alt names the video for screen readers; the caption is for everyone.
             :alt "Screen recording of the Event-Market Graph demo: the agent answers \"What was Brent's largest daily move in the last 90 days?\" (crude oil rose 11.9% on 23 July) while the graph nodes and paths it walks light up.")
     ;; Each section is (heading paragraph paragraph ...).
     :sections
     (("The question"
       "When oil or the VIX jumps, what happened in the days before? Geopolitical events and market prices live in separate datasets. This project puts them in one Neo4j graph, where events and prices meet on a shared trading-day node.")
      ("What I built"
       "The frontend is a React page that lays the graph out as a timeline: markets on top, trading days in the middle, events, themes and countries below. When the agent answers a question, each step appears as it happens, the nodes it touches light up and the edges it walks are animated."
       "The infrastructure runs the whole stack with Docker Compose: Neo4j with Graph Data Science, a local Ollama model, the API and an Nginx reverse proxy. Every port is bound to localhost, the proxy rate-limits requests, and asking the model needs an API key.")
      ("How it works"
       "Events come from GDELT and from central-bank rate decisions; prices come from FRED. The API computes correlations, candidate events for a move, shortest paths and PageRank. A LangGraph agent answers questions in plain English and shows the graph paths and the Cypher it used.")
      ("Safety by design"
       "Every correlation is labeled a hypothesis, never a cause. Asked to \"delete all the events\", the model wrote a DELETE query; it was rejected before reaching Neo4j, which the API opens read-only anyway."
       "The public demo is a replay-only build with no backend, so nothing on it can reach the API, the model or the database."))
     ;; The schema as a picture, drawn by pages.lisp (DIAGRAM-SVG):
     ;;   :at (column row)    where a box sits on a grid; here rows run top to
     ;;                       bottom, like the frontend: markets, days, events
     ;;   (a -> b "LABEL")    an arrow from box a to box b
     ;; The names are the real ones from the project's graph contract.
     :diagram
     (:heading "The graph"
      :after "How it works"
      :flow :down
      :title "Event-Market Graph schema"
      :caption "Six of the graph's eight node labels, with their real relationship names."
      :nodes ((series  :at (1 0) :label "PriceSeries" :note "VIX, Brent, WTI…")
              (claim   :at (0 1) :label "Claim" :note "proposed relation")
              (day     :at (1 1) :label "TradingDay" :note "one node per date")
              (event   :at (1 2) :label "Event" :note "GDELT · Fed · ECB")
              (country :at (0 3) :label "Country" :note "ISO alpha-3")
              (theme   :at (2 3) :label "Theme" :note "CAMEO · monetary"))
      ;; :label-at moves a label along its arrow (0 = start, 1 = end; 0.5 if
      ;; not given) when it would sit on top of another one.
      :edges ((series -> day "PRICE_ON")
              (event -> day "ON_DAY")
              (event -> theme "HAS_THEME" :label-at 0.25)
              (event -> country "OCCURRED_IN" :label-at 0.25)
              (theme -> series "CORRELATES_WITH" :label-at 0.4)
              (claim -> series "ABOUT_SERIES" :label-at 0.3)
              (claim -> event "ABOUT_EVENT" :label-at 0.3))
      ;; An example walk, lit up one step at a time like the agent in the frontend.
      ;; It shows the kind of path the agent follows; it is not real data.
      :walk ((series "A move in a price series, say the VIX")
             (day "the TradingDay it happened on")
             (event "the events linked to that day")
             (theme "and the Theme of each event"))))
    (:name "Internship Radar"
     :slug "internship-radar"
     :url "https://github.com/victorhenz241-eng/internship-finder"
     :featured t
     :blurb "Scans ~16,000 internship listings every night and surfaces the ~300 strong matches, for about €0 a month."
     :summary "Scans ~16,000 internship listings every night and surfaces the strong matches: about 300 of the 1,375 roles in its inbox, as of October 2026. Six n8n workflows, a Rust dedup service and a Next.js app, for about €0 a month."
     :tags ("n8n" "Next.js" "Supabase" "Rust")
     :links (("Code" "https://github.com/victorhenz241-eng/internship-finder"))
     :stats (("~16,000" "listings scanned")
             ("1,375" "roles in the inbox")
             ("6" "n8n workflows")
             ("≈ €0" "a month, all free tiers"))
     ;; An 8.5-second silent loop for the home page card: a role opens with its
     ;; fit score, goes into the pipeline, and the pipeline board appears. Cut from
     ;; a screen recording of the live app, with every company and person name
     ;; blurred (the original, unblurred recording is not published).
     :card (:video "media/internship-radar-card.mp4" :poster "media/internship-radar-card-poster.jpg")
     ;; The edited demo (25 s): inbox, eligibility, filters, a role's fit score,
     ;; the pipeline, then the people search. Silent (no :sound), so it loops
     ;; while it's on screen, with a Pause button, like Event-Market's.
     :video (:file "media/internship-radar-demo.mp4"
             :poster "media/internship-radar-poster.jpg"
             :caption "Recorded in the live app. Company and contact names are blurred."
             :alt "Screen recording of the Internship Radar app: the inbox of scored roles, the eligibility check, the filters, a role's fit score, the pipeline board and the people search. Company and contact names are blurred.")
     :sections
     (("The problem"
       "Finding an internship has two hard parts. Aggregators list thousands of postings and most don't fit one person. And cold applications go through applicant-tracking systems where nothing comes back. The best channel is a warm contact at the company.")
      ("What I built"
       "Automations that run overnight with no one present: they fetch listings, score them against a fixed profile with an LLM, check eligibility (reading the full job description when the posting is on Greenhouse or Lever), and fold duplicates through a small Rust service. Everything lands in one Postgres table on Supabase."
       "A Next.js web app is the main thing I use. It reads that table, lets me triage quickly, tracks each role through a pipeline, searches for people at the company and drafts outreach text. A Telegram bot with an AI agent answers questions about the table.")
      ("Two rules that shape it"
       "The automations write, the app updates a few columns, and nothing is ever deleted: a dismissed role stays in the table so the next night's sweep doesn't add it back."
       "The LinkedIn part stays manual. The app prepares text and tracks threads, but never sends a message, never connects and never fetches a LinkedIn page, because automating LinkedIn gets accounts restricted.")
      ("Stack"
       "Self-hosted n8n in Docker on a Google Cloud VM behind Caddy, a Rust dedup service, Groq for the LLM, Supabase (Postgres, auth, row-level security) and Next.js on Vercel."))
     ;; The real funnel, counted in the live app in October 2026: the same numbers
     ;; the demo video shows (no company names). The bars
     ;; grow when they scroll into view (FUNNEL in pages.lisp). Each step is
     ;; (shown-value count label): COUNT sets the bar's length.
     :funnel
     (:heading "The funnel"
      :after "What I built"
      :caption "Counted in the live app, as of October 2026: the numbers in the demo video. Bar lengths use a log scale, so the small steps stay visible."
      :steps (("~16,000" 16000 "listings scanned")
              ("1,375" 1375 "in the inbox")
              ("~300" 300 "strong matches")
              ("20" 20 "in the pipeline")
              ("7" 7 "applications sent")))
     ;; The architecture as a picture, drawn by pages.lisp (DIAGRAM-SVG):
     ;;   :at (column row)    where a box sits on a grid; columns run left to right
     ;;   (a -> b "label")    an arrow from box a to box b, with what travels on it
     ;;   (a <-> b "label")   an arrow both ways
     ;; Arrows are drawn in the order written, so the list reads as the flow.
     ;; :pulse is the main pipeline: small dots travel along it, box to box.
     :diagram
     (:heading "Architecture"
      :after "What I built"
      :flow :right
      :title "Internship Radar architecture"
      :caption "Simplified from the architecture map in the project's README."
      :nodes ((listings :at (0 0) :label "SimplifyJobs" :note "~16k postings")
              (boards   :at (0 1) :label "Job-board APIs" :note "Greenhouse, Lever")
              (sweep    :at (1 0) :label "Sweep" :note "n8n · daily 02:00")
              (enrich   :at (1 1) :label "Enrich" :note "n8n · every 3 h")
              (dedup    :at (1 2) :label "Dedup" :note "n8n · daily 02:30")
              (groq     :at (2 0) :label "Groq LLM" :note "gpt-oss-120b")
              (db       :at (2 1) :label "Postgres" :note "Supabase · RLS")
              (rust     :at (2 2) :label "Rust dedup" :note "Docker, same VM")
              (app      :at (3 1) :label "Next.js app" :note "on Vercel")
              (bot      :at (3 2) :label "Telegram bot" :note "n8n · AI agent"))
      :edges ((listings -> sweep "JSON")
              (boards -> enrich "job text")
              (sweep -> groq "score")
              (enrich -> groq)
              (sweep -> db "insert")
              (enrich -> db "eligibility")
              (dedup <-> rust "all rows")
              (dedup -> db "groups")
              (db -> app "roles")
              (app -> groq "drafts")
              (db -> bot "reads"))
      :pulse (listings sweep db app)))
    (:name "Virgile"
     :slug "virgile"
     ;; No :url or :links: the repo is private for now, and a link to it would be a 404.
     :blurb "Being built. A quiet helper on an older person's Mac: point at anything and ask out loud, and scam pages are stopped before the click."
     :summary "Being built. A quiet helper on an older person's Mac: point at anything on the screen and ask, and scams are stopped before the click."
     :tags ("being built" "Python" "macOS" "Chrome extension" "Claude")
     :stats (("WIP" "being built right now")
             ("75–90" "the age of the people it is built for"))
     :stat ("WIP" "being built")
     :sections
     (("What it does"
       "Virgile is built for someone aged 75 to 90 who is not at ease with computers. It does two things."
       "Point and ask. Point at anything on the screen, hold Ctrl for about half a second, ask out loud or say nothing, and let go. A short answer appears in a small bubble beside the pointer, is read aloud, and the exact thing is outlined. Virgile never clicks or types for the person."
       "Protection, without being asked. In Chrome it stops fake virus alerts, look-alike addresses, fake login pages, notification bait and fake \"technician\" pages. On the Mac it stops remote-control tools. It says why in one sentence, with one big button.")
      ("How it decides"
       "Fixed rules decide what is dangerous, never an AI model. A page the rules mark as dangerous stays dangerous: no model, no page text and no setting can lower it. A model is asked only when the rules are unsure, and it can only raise the alarm."
       "Everything a model writes passes a filter before it is shown or spoken. And if Virgile cannot see the screen, it says so: it never says \"all is well\" about a screen it did not see.")
      ("For the family"
       "A status window says in one look whether Virgile works and what is missing, and lets the family pause it or switch a part off. Virgile sends no message to anyone and keeps no picture of the screen.")
      ("Come back soon"
       "Virgile is still being built. Come back soon to see how it is going.")))
    (:name "This website"
     :url "https://github.com/victorhenz241-eng/victor_website"
     :blurb "Generated by Common Lisp, with a tiny HTML renderer written from scratch. No framework."
     :summary "Generated by Common Lisp, including a small HTML renderer written from scratch. No framework."
     :tags ("Common Lisp" "CSS" "vanilla JS")
     ;; :lines-of-lisp = "count them during the build" (the same number as the footer).
     :stat :lines-of-lisp))
  "The projects worth asking about in an interview.")

(defparameter *contact-line* "Let's build something.")
