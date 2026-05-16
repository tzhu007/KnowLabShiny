library(shiny)
library(htmltools)

# ── Song data ──────────────────────────────────────────────────────────────────
hits <- list(
  list(
    rank = 1, title = "Die With A Smile", artist = "Lady Gaga & Bruno Mars",
    album = "Die With A Smile (Single)", genre = "Pop",
    weeks = 28, emoji = "💜",
    bg = "linear-gradient(135deg,#4a0072,#1a0033)",
    pitchfork = 8.3, rolling_stone = 9.0, nme = 8.5, allmusic = 8.0,
    pitchfork_review = "A gleaming, nostalgic power ballad that lets both stars shine without overshadowing each other — effortlessly radio-ready and emotionally resonant.",
    rolling_stone_review = "Bruno and Gaga deliver career-defining chemistry. The song's sweeping chorus is the kind of moment pop music was built for.",
    nme_review = "Pure stadium spectacle. 'Die With A Smile' sounds like a final encore sung to a million lighters — euphoric and a little heartbreaking.",
    allmusic_review = "A lush, cinematic ballad that pulls from classic pop while feeling unmistakably contemporary. Both vocalists are at the top of their game."
  ),
  list(
    rank = 2, title = "APT.", artist = "ROSÉ & Bruno Mars",
    album = "rosie", genre = "Pop",
    weeks = 22, emoji = "🌹",
    bg = "linear-gradient(135deg,#8b0000,#1a0000)",
    pitchfork = 7.9, rolling_stone = 8.5, nme = 9.0, allmusic = 7.5,
    pitchfork_review = "A bubbly, sticky earworm that bends K-pop's glossy sheen around Mars's funk instincts. Irresistibly playful and surprisingly deep.",
    rolling_stone_review = "ROSÉ and Bruno Mars meet in the middle of a cross-cultural party anthem that refuses to leave your head — or your playlist.",
    nme_review = "An absolute banger. 'APT.' is the kind of song that makes you question why music ever had genres in the first place.",
    allmusic_review = "The collaboration delivers on its hype with a bright, infectious track that showcases ROSÉ's charisma and Mars's unfailing melodic sense."
  ),
  list(
    rank = 3, title = "Espresso", artist = "Sabrina Carpenter",
    album = "Short n' Sweet", genre = "Pop",
    weeks = 35, emoji = "☕",
    bg = "linear-gradient(135deg,#3d1a00,#1a0d00)",
    pitchfork = 8.1, rolling_stone = 8.0, nme = 8.8, allmusic = 8.5,
    pitchfork_review = "Carpenter's breakout single is a masterclass in modern pop poise — flirtatious, witty, and impossibly smooth. The summer's defining earworm.",
    rolling_stone_review = "Sharp songwriting, a killer hook, and a self-assurance that suggests Carpenter has been waiting years to make exactly this record.",
    nme_review = "Effortlessly cool and undeniably catchy. 'Espresso' is Sabrina Carpenter's definitive statement: she belongs at the very top of pop.",
    allmusic_review = "A perfectly brewed pop confection — sweet without being saccharine, cheeky without trying too hard. Carpenter's finest moment so far."
  ),
  list(
    rank = 4, title = "Not Like Us", artist = "Kendrick Lamar",
    album = "Not Like Us (Single)", genre = "Hip-Hop",
    weeks = 18, emoji = "👑",
    bg = "linear-gradient(135deg,#001a3d,#000d1a)",
    pitchfork = 9.2, rolling_stone = 9.5, nme = 8.9, allmusic = 9.0,
    pitchfork_review = "A seismic cultural moment disguised as a diss track. Kendrick's precision and hunger on 'Not Like Us' remind you why he's the generation's defining voice.",
    rolling_stone_review = "Ruthless, joyful, and structurally brilliant. The way Lamar turns a beef response into a neighbourhood anthem is nothing short of genius.",
    nme_review = "Kendrick doesn't just win the beef — he redraws the map. 'Not Like Us' is a once-in-a-decade statement track.",
    allmusic_review = "The clarity of Lamar's vision here is stunning. Every bar lands with intention; the production keeps the energy boiling from start to finish."
  ),
  list(
    rank = 5, title = "Good Luck, Babe!", artist = "Chappell Roan",
    album = "Good Luck, Babe! (Single)", genre = "Pop",
    weeks = 30, emoji = "🌸",
    bg = "linear-gradient(135deg,#1a003d,#00003d)",
    pitchfork = 8.6, rolling_stone = 8.2, nme = 9.1, allmusic = 8.3,
    pitchfork_review = "An emphatic, glittery declaration of self. Roan brings theatrical pop back to life with a voice and swagger that demand the spotlight.",
    rolling_stone_review = "Chappell Roan sounds like a star on the rise and a veteran all at once. 'Good Luck, Babe!' is camp, clever, and completely exhilarating.",
    nme_review = "This is what pop music should sound like. Roan's voice is a force of nature, and this song is the best thing she's done yet.",
    allmusic_review = "Dramatic in the best sense. Roan inhabits this track so completely that it's hard to imagine anyone else singing it — pure personality, pure pop."
  ),
  list(
    rank = 6, title = "Beautiful Things", artist = "Benson Boone",
    album = "Beautiful Things (Single)", genre = "Pop",
    weeks = 24, emoji = "✨",
    bg = "linear-gradient(135deg,#001a00,#001a0d)",
    pitchfork = 7.4, rolling_stone = 7.8, nme = 7.5, allmusic = 7.9,
    pitchfork_review = "Boone's falsetto is the main event, and it delivers. A straightforward but beautifully executed piece of emotional pop songwriting.",
    rolling_stone_review = "Warm, vulnerable, and strikingly well-crafted for a debut breakthrough. Boone writes with the kind of earnestness that's hard to manufacture.",
    nme_review = "Tear-jerking in the nicest way. Boone swings for stadium-sized emotion and clears it with room to spare.",
    allmusic_review = "An unexpectedly moving ballad that showcases Boone's vocal range and lyrical maturity. A promising arrival into the mainstream."
  ),
  list(
    rank = 7, title = "luther", artist = "Kendrick Lamar & SZA",
    album = "GNX", genre = "R&B",
    weeks = 14, emoji = "🎷",
    bg = "linear-gradient(135deg,#1a1a00,#0d0d00)",
    pitchfork = 8.8, rolling_stone = 8.6, nme = 8.4, allmusic = 8.7,
    pitchfork_review = "Tender and unhurried — a side of Kendrick rarely shown at this length. SZA's presence elevates an already stunning piece of R&B soul.",
    rolling_stone_review = "A late-night slow-burn that feels genuinely intimate. Lamar and SZA's chemistry is undeniable, and the Luther Vandross interpolation is inspired.",
    nme_review = "Proof that Kendrick contains multitudes. 'luther' is warm, generous, and quietly devastating — an album highlight in a field of highlights.",
    allmusic_review = "Delicate production frames two of the era's finest voices with space and care. The result is one of the most affecting songs of the year."
  ),
  list(
    rank = 8, title = "Stick Season", artist = "Noah Kahan",
    album = "Stick Season", genre = "Folk",
    weeks = 40, emoji = "🍂",
    bg = "linear-gradient(135deg,#1a0d00,#0d0800)",
    pitchfork = 7.6, rolling_stone = 8.0, nme = 7.2, allmusic = 8.1,
    pitchfork_review = "Kahan's Vermont-drenched folk-rock cuts to the bone with its specificity. 'Stick Season' is the rare regional song that transcends its geography.",
    rolling_stone_review = "A wistful, gorgeous breakup song with one of the year's most vivid settings. Kahan has a gift for making the personal feel universal.",
    nme_review = "Achingly honest indie folk with real emotional stakes. Kahan is a storyteller of the old school — every word earns its place.",
    allmusic_review = "Rootsy, raw, and remarkably self-assured. The song's longing has a texture and a smell — late-autumn New England immortalised in four minutes."
  ),
  list(
    rank = 9, title = "Levii's Jeans", artist = "Beyoncé ft. Post Malone",
    album = "Cowboy Carter", genre = "Country",
    weeks = 16, emoji = "🤠",
    bg = "linear-gradient(135deg,#1a1000,#0d0800)",
    pitchfork = 8.0, rolling_stone = 8.4, nme = 7.8, allmusic = 8.2,
    pitchfork_review = "Beyoncé's country pivot is neither a stunt nor a compromise — it's a reclamation. The Post Malone feature adds genuine grit.",
    rolling_stone_review = "Swaggering, sly, and sonically rich, 'Levii's Jeans' proves that Beyoncé can rewrite country's rules without even trying hard.",
    nme_review = "The Beyoncé x Post Malone team-up sounds completely natural, which is the highest compliment. A breezy, cool gem from Cowboy Carter.",
    allmusic_review = "Sun-drenched and effortlessly cool, this track showcases Beyoncé at her most playful. Country's gain is undeniable."
  ),
  list(
    rank = 10, title = "Harlequin", artist = "Lady Gaga",
    album = "Harlequin (Joker: Folie à Deux OST)", genre = "Pop",
    weeks = 12, emoji = "🃏",
    bg = "linear-gradient(135deg,#1a0000,#001a1a)",
    pitchfork = 7.8, rolling_stone = 7.5, nme = 8.0, allmusic = 7.6,
    pitchfork_review = "Gaga commits fully to the chaos of Harley Quinn, delivering an unhinged and theatrical vocal performance that makes this soundtrack essential.",
    rolling_stone_review = "There's nothing conventional about 'Harlequin', and that's exactly the point. Gaga as Quinn is a match made in deranged pop heaven.",
    nme_review = "Wild, gaudy, and utterly committed. Gaga sounds liberated here, and that energy makes even the album's odder moments thrilling.",
    allmusic_review = "As a musical statement it's deliberately disorienting — campy, cabaret-inflected pop that serves its cinematic purpose and then some."
  )
)

# ── Helpers ────────────────────────────────────────────────────────────────────
score_class <- function(s) {
  if (s >= 8.5) "score-high" else if (s >= 7.0) "score-mid" else "score-low"
}

bar_color <- function(avg) {
  if (avg >= 8.5) "#22c55e" else if (avg >= 7.0) "#eab308" else "#ef4444"
}

genre_css <- function(g) paste0("genre-", gsub("[^A-Za-z]", "-", g))

# Build a full song card as HTML
make_card <- function(song, ns) {
  avg <- mean(c(song$pitchfork, song$rolling_stone, song$nme, song$allmusic))
  avg_pct <- avg / 10 * 100

  critics <- list(
    list(name = "Pitchfork",    score = song$pitchfork,     review = song$pitchfork_review),
    list(name = "Rolling Stone", score = song$rolling_stone, review = song$rolling_stone_review),
    list(name = "NME",           score = song$nme,           review = song$nme_review),
    list(name = "AllMusic",      score = song$allmusic,      review = song$allmusic_review)
  )

  # Critic score chips
  chips <- lapply(critics, function(c) {
    tags$div(class = "critic-chip",
      tags$div(class = "critic-name", c$name),
      tags$div(class = paste("critic-score", score_class(c$score)),
               sprintf("%.1f", c$score))
    )
  })

  # Review items (shown on expand)
  review_items <- lapply(critics, function(c) {
    outlet_css <- paste0("outlet-", gsub(" ", "", c$name))
    tags$div(class = paste("review-item", outlet_css),
      tags$div(class = "review-outlet", c$name),
      tags$div(class = "review-text", paste0('"', c$review, '"'))
    )
  })

  card_id <- paste0("card_", song$rank)

  tags$div(class = "song-card", id = card_id,
    # Art header
    tags$div(class = "card-header-art",
      tags$div(class = "album-art",
        style = paste0("background:", song$bg, ";"),
        song$emoji
      ),
      tags$div(class = paste("rank-badge", if (song$rank <= 3) "top3" else ""),
               paste0("#", song$rank)),
      tags$div(class = "weeks-badge",
               paste0(song$weeks, " wks"))
    ),

    # Card body
    tags$div(class = "card-body",
      tags$p(class = "song-title", song$title),
      tags$p(class = "song-artist", song$artist),
      tags$p(class = "song-album", song$album),
      tags$span(class = paste("genre-tag", genre_css(song$genre)), song$genre),

      # Critic chips
      tags$div(class = "scores-row", chips),

      # Average score bar
      tags$div(class = "avg-score-bar",
        tags$div(class = "avg-label",
          tags$span("Avg Critic Score"),
          tags$span(sprintf("%.2f / 10", avg))
        ),
        tags$div(class = "bar-track",
          tags$div(class = "bar-fill",
            style = sprintf("width:%.1f%%;background:%s;",
                            avg_pct, bar_color(avg)))
        )
      ),

      # Reviews toggle (client-side via JS)
      tags$button(
        class = "reviews-toggle",
        onclick = sprintf("toggleReviews('%s')", card_id),
        "Read critic reviews ▾"
      ),
      tags$div(id = paste0(card_id, "_reviews"),
               style = "display:none;",
               review_items)
    )
  )
}

# ── UI ─────────────────────────────────────────────────────────────────────────
ui <- fluidPage(
  tags$head(
    tags$link(rel = "stylesheet", href = "style.css"),
    tags$title("Music Hits — Critic Reviews"),
    tags$meta(name = "viewport", content = "width=device-width, initial-scale=1"),
    # Inline JS for accordion toggle
    tags$script(HTML("
      function toggleReviews(cardId) {
        var el = document.getElementById(cardId + '_reviews');
        var btn = document.querySelector('#' + cardId + ' .reviews-toggle');
        if (el.style.display === 'none') {
          el.style.display = 'block';
          btn.textContent = 'Hide critic reviews ▴';
        } else {
          el.style.display = 'none';
          btn.textContent = 'Read critic reviews ▾';
        }
      }
    "))
  ),

  # Hero
  tags$div(class = "hero",
    tags$h1("Music Hits"),
    tags$p(class = "subtitle", "Critic Reviews · May 2025")
  ),

  # Filter bar
  tags$div(class = "filter-bar",
    tags$div(
      tags$label("Genre"),
      selectInput("genre_filter", label = NULL,
                  choices = c("All Genres", "Pop", "Hip-Hop", "R&B",
                              "Rock", "Folk", "Country", "Electronic"),
                  selected = "All Genres", width = "160px")
    ),
    tags$div(
      tags$label("Sort by"),
      selectInput("sort_by", label = NULL,
                  choices = c("Chart Rank" = "rank",
                              "Avg Critic Score" = "avg",
                              "Weeks on Chart" = "weeks"),
                  selected = "rank", width = "180px")
    ),
    tags$div(
      tags$label("Min Critic Score"),
      selectInput("min_score", label = NULL,
                  choices = c("Any" = "0", "7.0+" = "7",
                              "8.0+" = "8", "8.5+" = "8.5", "9.0+" = "9"),
                  selected = "0", width = "140px")
    )
  ),

  # Stats bar
  uiOutput("stats_bar"),

  # Song grid
  tags$div(class = "hits-grid",
    uiOutput("song_cards")
  ),

  # Footer
  tags$div(class = "page-footer",
    "Music Hits · Critic Reviews  ·  Data curated for demonstration purposes  ·  May 2025"
  )
)

# ── Server ─────────────────────────────────────────────────────────────────────
server <- function(input, output, session) {

  filtered_hits <- reactive({
    genre <- input$genre_filter
    sort_col <- input$sort_by
    min_s <- as.numeric(input$min_score)

    result <- hits

    # Genre filter
    if (genre != "All Genres") {
      result <- Filter(function(s) s$genre == genre, result)
    }

    # Min score filter
    if (min_s > 0) {
      result <- Filter(function(s) {
        avg <- mean(c(s$pitchfork, s$rolling_stone, s$nme, s$allmusic))
        avg >= min_s
      }, result)
    }

    # Sort
    if (sort_col == "avg") {
      result <- result[order(sapply(result, function(s)
        -mean(c(s$pitchfork, s$rolling_stone, s$nme, s$allmusic))))]
    } else if (sort_col == "weeks") {
      result <- result[order(sapply(result, function(s) -s$weeks))]
    } else {
      result <- result[order(sapply(result, function(s) s$rank))]
    }

    result
  })

  output$stats_bar <- renderUI({
    songs <- filtered_hits()
    n <- length(songs)
    if (n == 0) return(NULL)

    avgs <- sapply(songs, function(s)
      mean(c(s$pitchfork, s$rolling_stone, s$nme, s$allmusic)))
    top_avg <- max(avgs)
    total_weeks <- sum(sapply(songs, function(s) s$weeks))

    tags$div(class = "stats-bar",
      tags$div(class = "stat-box",
        tags$div(class = "stat-value", n),
        tags$div(class = "stat-label", "Songs Shown")
      ),
      tags$div(class = "stat-box",
        tags$div(class = "stat-value", sprintf("%.1f", mean(avgs))),
        tags$div(class = "stat-label", "Avg Critic Score")
      ),
      tags$div(class = "stat-box",
        tags$div(class = "stat-value", sprintf("%.1f", top_avg)),
        tags$div(class = "stat-label", "Highest Score")
      ),
      tags$div(class = "stat-box",
        tags$div(class = "stat-value", total_weeks),
        tags$div(class = "stat-label", "Total Chart Weeks")
      )
    )
  })

  output$song_cards <- renderUI({
    songs <- filtered_hits()
    if (length(songs) == 0) {
      return(tags$p(style = "color:#666;text-align:center;padding:40px;",
                    "No songs match the current filters."))
    }
    lapply(songs, make_card)
  })
}

shinyApp(ui, server)
