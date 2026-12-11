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
  ;; the projects on this site, where they were part of what I built myself, and
  ;; so do RAG, LLM inference, PyTorch, Hugging Face Transformers, vLLM, FAISS
  ;; and Streamlit (KV Cache Lab and the Student Admin Assistant's RAG part).
  '(("AI & data"
     "LLM agents" "LLM evaluation" "RAG" "LLM inference (KV cache)" "Text-to-SQL"
     "Semantic modeling" "Snowflake Cortex Analyst" "Snowflake Cortex Agents"
     "Claude on Amazon Bedrock")
    ("Languages & frameworks"
     "Python" "SQL" "TypeScript" "Rust" "PyTorch" "Hugging Face Transformers"
     "Next.js" "FastAPI" "React" "Common Lisp")
    ("Infrastructure & tools"
     "Docker" "vLLM" "FAISS" "Neo4j" "Streamlit" "Google Cloud Run" "Vercel"
     "Supabase" "n8n" "Git"))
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
     :summary "GPA 4.0 / 4.0. Machine learning, natural language processing, computer vision, stochastic processes, algorithms, big data systems.")))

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
    (:name "KV Cache Lab"
     :slug "kv-cache-lab"
     :url "https://kv-cache-lab.streamlit.app"
     :featured t
     :blurb "How much of its memory can a language model forget? A hand-written transformer engine comparing five KV cache compression methods."
     :summary "An individual NLP project on making language models cheaper to run. I wrote the forward pass of Qwen2.5-0.5B by hand to control every byte of its KV cache, then compared five compression methods, two baselines and vLLM on 120 long-document questions. Rounding the cache to 4 bits, with keys grouped per channel, answers as well as the full cache in 18% of its memory."
     :tags ("PyTorch" "Transformers" "vLLM" "Streamlit" "Docker")
     :links (("Live website" "https://kv-cache-lab.streamlit.app")
             ("Code" "https://github.com/victorhenz241-eng/kv-cache-compression")
             ("Report" "https://github.com/victorhenz241-eng/kv-cache-compression/blob/main/report.pdf"))
     :stats (("93.3%" "accuracy at 4 bits, keys per channel (full cache: 91.7%)")
             ("18%" "of the full 32-bit cache, about 36% of a 16-bit one")
             ("120" "test questions, 1,000 to 4,000 tokens long")
             ("5" "compression methods, all written by hand"))
     :live ("Live website" "https://kv-cache-lab.streamlit.app")
     ;; The card shows the report's picture of what each method keeps, padded to
     ;; the card's shape. Without the file, it would show the :stat instead.
     :card (:image "media/kv-cache-lab-card.png"
            :alt "Five rows of small squares, one per method, showing which tokens of a prompt each one still holds when the question is asked.")
     :stat ("18%" "of the memory, same accuracy")
     :sections
     (("The question"
       "When a language model reads a text, every layer stores a key and a value for every token, so later tokens can look back at them without recomputing them. This store is the KV cache. It grows with every token, and on long documents it, not computation, is what limits how many users a GPU can serve: for Llama-3.1-8B it is about 131 kB per token in 16-bit, so 4.2 GB for a 32,000-token document."
       "So how much of that memory can a model drop, or blur, before it stops answering correctly?")
      ("What I built"
       "I wrote the forward pass of Qwen2.5-0.5B-Instruct by hand: RMSNorm, rotary positions, grouped-query attention over the cache, the MLP. Hugging Face only loads the weights and serves as a reference, and with the full cache my engine reproduces its logits and answers token for token (tested)."
       "On top of it, five ways to shrink the cache: a sliding window that keeps the first and the most recent tokens (StreamingLLM), eviction of the tokens that got the least attention (H2O), eviction guided by the question (SnapKV), and rounding to 8 or 4 bits with the newest tokens kept exact (KIVI), with keys grouped per token or per channel."
       "The tests are needle-in-a-haystack questions: a 5-digit number hidden at a known depth in a 1,000 to 4,000-token document, sometimes among decoys. Knowing where the answer sits makes every error explainable: did the cache throw the answer away, or keep it and the model still failed?"
       "A Streamlit website explains the project in nine pages, with interactive results, real wrong answers and a demo where you pick a method and a budget and watch which words the cache still remembers.")
      ("What I found"
       "Rounding to 4 bits with keys grouped per channel answers 93.3% of the questions with 18% of a 32-bit cache, as accurate as the full cache (91.7%). The same 4 bits with keys grouped per token falls to 31.7%: how the numbers are grouped matters as much as how many bits they get."
       "At a 25% budget, eviction that decides while reading throws the answer away before the question arrives and gets 20.0% right. SnapKV, which waits for the question, gets 79.2%, but it must hold the whole text in memory before it can choose. Two thirds of the 1,082 wrong answers come from an evicted answer, and perplexity, the usual quality measure, barely notices these failures."
       "vLLM, the production serving engine, gives the same verdict as my full cache on every question, with a first token 40 times faster.")
      ("How I tested it"
       "Settings were tuned on 60 validation questions, and every reported number comes from 120 separate test questions, with 95% bootstrap intervals and exact McNemar tests between methods on the same questions. A script sorts each wrong answer by its cause: answer evicted, a decoy's number, corrupted digits, or answer kept but still wrong."
       "The project runs with one Makefile, in Docker, with unit tests on a tiny random model and linting, as the course asked.")
      ("Stack"
       "Python and PyTorch, Hugging Face Transformers for the weights and as a reference, vLLM on an NVIDIA T4 in Google Colab, Streamlit, Docker, Make, pytest and ruff."))
     ;; The experiment as a picture, drawn by pages.lisp (DIAGRAM-SVG).
     :diagram
     (:heading "The setup"
      :after "What I built"
      :flow :right
      :title "KV Cache Lab setup"
      :caption "The engine reads the document in chunks and stores keys and values in the cache; each method either drops tokens from it or rounds what it keeps. The question is answered from whatever is left."
      :nodes ((doc    :at (0 1) :label "Long document" :note "1,000 – 4,000 tokens")
              (engine :at (1 1) :label "My engine" :note "Qwen2.5-0.5B")
              (cache  :at (2 1) :label "KV cache" :note "keys + values")
              (evict  :at (2 0) :label "Evict" :note "window · H2O · SnapKV")
              (round  :at (2 2) :label "Round" :note "8 or 4 bits · KIVI")
              (answer :at (3 1) :label "Answer" :note "the 5-digit number"))
      :edges ((doc -> engine "chunks")
              (engine -> cache "store")
              (evict -> cache "drop")
              (round -> cache "shrink")
              (cache -> answer "what's left"))
      :pulse (doc engine cache answer))
     ;; Figures from the report (report/make_figures.py), each one a part of
     ;; its own, placed after the part named by :after.
     :figures
     ((:file "media/kv-cache-lab/what-each-method-keeps.png"
       :heading "What each method keeps"
       :after "The setup"
       :alt "Five rows of squares, one per method, for a 60-token prompt at a 25% budget. Full cache: every token kept. Sliding window: the first few and the last tokens. Heavy hitters: the first tokens and a recent block. SnapKV: scattered tokens, including the needle. 4-bit: every token kept but rounded. The needle sits in the middle; only the full cache, SnapKV and 4-bit still hold it."
       :caption "A cartoon of each method's rule, not the real model: what the cache still holds when the question arrives, for a 60-token prompt at a 25% budget. The orange box is the needle.")
      (:file "media/kv-cache-lab/results.png"
       :heading "The results"
       :after "What I found"
       :alt "Two charts. Left: accuracy against memory while answering. 4-bit with keys per channel and 8-bit sit top left, near 93% accuracy at under 30% memory, level with the full cache at 100%. Window and H2O sit low, near 0 to 20%. SnapKV climbs from 52% at 12.5% to 91% at 50%. Right: accuracy by needle position at a 25% budget: window and H2O are at 0% until the needle is at the very end, where they reach 100%."
       :caption "Left: accuracy against the memory used while answering, with 95% intervals; a hollow dot on a dashed line is SnapKV's peak while reading. Right: accuracy by where the needle sits, at a 25% budget. From the report.")
      (:file "media/kv-cache-lab/wrong-answers.png"
       :heading "Where the wrong answers come from"
       :after "The results"
       :alt "Horizontal bars of wrong answers out of 120 per method, colored by cause. Window and H2O errors are almost all 'needle evicted'. 4-bit per token mostly gives no number at all. SnapKV errors are mostly corrupted digits. The full cache, 8-bit and 4-bit per channel have 8 to 10 wrong answers each, mostly a decoy's number."
       :caption "Wrong answers of each test run, sorted automatically by cause. From the report.")))
    (:name "Event-Market Graph"
     :slug "event-market-graph"          ; a :slug means "give this project its own page"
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
    (:name "Student Admin Assistant"
     :slug "student-admin-assistant"
     :url "https://huggingface.co/spaces/jawadmallat/student-admin-assistant"
     :featured t
     :blurb "An assistant that answers international students' questions about French paperwork from official guides, and refuses when they don't hold the answer. I built the RAG pipeline."
     :summary "A 4-person team project: an AI assistant that answers international students' questions about French administrative procedures in English, cites the official guide it used, and says so when the guides don't hold the answer. I built the retrieval-augmented generation (RAG) pipeline."
     :tags ("RAG" "FAISS" "Hugging Face" "Qwen2.5" "team of 4")
     :live ("Live app" "https://huggingface.co/spaces/jawadmallat/student-admin-assistant")
     :links (("Live app" "https://huggingface.co/spaces/jawadmallat/student-admin-assistant")
             ("Code" "https://github.com/guschingedgar/student-admin-assistant"))
     :stats (("73" "official Service-Public guides, in French")
             ("3" "checks before an answer is shown")
             ("7 / 10" "new answerable questions passed the automatic check")
             ("4 / 5" "unanswerable new questions refused"))
     :sections
     (("The problem"
       "International students in France face visas, residence permits, housing aid, health insurance and bank accounts, and the official answers are spread over French government guides. A chatbot that answers confidently from memory can be wrong about exactly the rules that matter."
       "So the assistant answers only from the official guides, says which one it used, and refuses when they don't contain the answer.")
      ("My part"
       "We were four: Edgar built the corpus and test sets, Jawad the app and its Hugging Face Space, Adem a fine-tuned classifier that tags each question's procedure type. I built the RAG pipeline that writes the answer.")
      ("How it works"
       "Each guide is cut at its headings into passages, and every passage starts with its heading path, so a figure like \"2 months\" still says when it applies. A multilingual embedding model (e5-base) puts English questions and French passages in the same space, stored in a FAISS index, and a cross-encoder re-scores the best candidates."
       "Three checks stand between the model and the student. If the best passage scores below a threshold chosen on practice questions, the assistant refuses without calling the model at all. The model (Qwen2.5-1.5B) can itself answer that the passages don't say. And every amount or multi-digit number in its answer must appear in the passages, or the answer is refused.")
      ("How well it works"
       "Every choice was made on practice questions, and the test set was run exactly once, with the settings frozen. The first version got 6 of 15 answerable test questions right and 4 partly right, and refused 3 of the 5 it should have. Every failure has a written cause: a threshold slightly too high, an English word the French guides don't use, or the small model misreading the right passage."
       "Since a test question can't be reused once seen, the next versions were checked on new questions written beforehand. Version 3 added a dictionary of the guides' official terms and keyword search alongside the vectors. On the last 15 new questions it found the right guide for 9 of the 10 answerable ones, 7 answers passed the automatic check (right guide, in English, every key fact), and it refused 4 of the 5 it should have; read by hand, a few answers still state a wrong rule. An earlier set of new questions gave only 2 or 3 correct out of 10, so with so few questions the numbers move a lot. What is left is mostly the 1.5B model misreading correct passages."
       "One fix that improved retrieval was not kept: it answered more questions, but some of them wrongly. For this kind of assistant, a refusal is safer than a wrong answer.")
      ("Stack"
       "Python, sentence-transformers (e5-base), a bge cross-encoder, BM25, FAISS, Qwen2.5-1.5B-Instruct with Hugging Face Transformers, on a T4 in Google Colab; the app runs on Gradio in a Hugging Face Space."))
     ;; The pipeline as a picture, drawn by pages.lisp (DIAGRAM-SVG). Without a
     ;; picture or a :stat, the home page card shows a small copy of it.
     :diagram
     (:heading "The pipeline"
      :after "How it works"
      :flow :right
      :title "Student Admin Assistant RAG pipeline"
      :caption "Simplified. Gates 2 and 3 (the model's own refusal, and the check on figures) run between the model and the answer."
      :nodes ((guides   :at (0 0) :label "73 guides" :note "Service-Public")
              (question :at (0 2) :label "Question" :note "in English")
              (index    :at (1 0) :label "FAISS index" :note "e5-base passages")
              (search   :at (1 2) :label "Search" :note "vectors + keywords")
              (rescore  :at (2 2) :label "Re-score" :note "cross-encoder")
              (gate     :at (2 1) :label "Gate 1" :note "confident enough?")
              (refuse   :at (3 2) :label "Refusal" :note "model never called")
              (llm      :at (3 1) :label "Qwen2.5-1.5B" :note "top 4 passages")
              (answer   :at (3 0) :label "Answer" :note "+ official source"))
      :edges ((guides -> index "embed")
              (index -> search)
              (question -> search)
              (search -> rescore "top 20")
              (rescore -> gate)
              (gate -> refuse "too low")
              (gate -> llm "yes")
              (llm -> answer))
      :pulse (question search rescore gate llm answer))
     :figures
     ((:file "media/student-admin-assistant/refusal-threshold.png"
       :heading "Choosing when to refuse"
       :after "The pipeline"
       :alt "Two charts. Left: histogram of the best retrieval score for 309 answerable and 23 no-answer practice questions; the no-answer ones pile up near 0, the answerable ones spread up to 1, and a dashed line marks the threshold just above 0. Right: as the threshold rises, the share of answerable questions kept falls from 1 to 0 while the share of no-answer questions refused jumps to about 0.9 almost at once."
       :caption "How Gate 1's threshold was chosen, on practice questions only (first version). Questions the guides can't answer score near zero, so a low cut-off refuses 91% of them while keeping 83% of the answerable ones.")))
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
