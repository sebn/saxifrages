\version "2.25.32"
\language "français"

\header {
  title = "Coco"
  composer = "Lucky Chops"
  arranger = "Arr. Saxifrages"
  tagline = #f
}

threeHits = {
  \drummode {
    <sn sn>8 8 8
  }
}

mainGroove = {
  \drummode {
    <<
      \relative { hh8 8 8 8 }
      \\
      \relative { bd4 sn8 bd8 }
    >>
  }
}

mainGrooveWithCrash = {
  \drummode {
    <<
      \relative { cymc8 hh8 8 8 }
      \\
      \relative { bd4 sn8 bd8 }
    >>
  }
}

mainGrooveTwoHits = {
  \drummode {
    <<
      \relative { hh8 8 8 8 }
      \\
      \relative { bd4 sn8 8 }
    >>
  }
}

mainGrooveThreeHits = {
  \drummode {
    <<
      \relative { hh8 <sn sn>8 8 8 }
      \\
      \relative { bd8 sn8 8 8 }
    >>
  }
}

breakToBassGroove = {
  \drummode {
    <<
      \relative {
        hh8 sn16 16
        \textMark "Med. tom"
        tomfh8 8
      }
      \\
      \relative { }
    >>
  }
}

% Lines

mainLineCrashNoHits = {
  \repeat percent 4 {
    \repeat unfold 2 {
      \mainGroove
    }
  }
}

mainLineTwoHits = {
  \repeat percent 3 {
    \repeat unfold 2 {
      \mainGroove
    }
  }
  \mainGroove
  \mainGrooveTwoHits
}

mainLineCrashTwoHits = {
  \repeat percent 3 {
    \mainGrooveWithCrash
    \mainGroove
  }
  \mainGroove
  \mainGrooveTwoHits
}

mainLineThreeHits = {
  \repeat percent 3 {
    \repeat unfold 2 {
      \mainGroove
    }
  }
  \mainGroove
  \mainGrooveThreeHits
}

mainLineToBassLine = {
  \repeat percent 3 {
    \repeat unfold 2 { \mainGroove }
  }
  \mainGroove
  \breakToBassGroove
}

bassLine = {
  \drummode {
    \textMark "Bass tom"
    \repeat percent 4 {
      <<
        \relative { toml4 4 4 4 }
        \\
        \relative { bd4 4 4 4 }
      >>
    }
  }
}

bassLineStronger = {
  \drummode {
    \textMark "Med. tom + bass tom"
    \repeat percent 2 {
      <<
        \relative { tomfh4 4 4 4 }
        \\
        \relative { <bd toml>4 4 4 4 }
      >>
    }
    \textMark "Snare + bass tom"
    <<
      \relative { sn4 4 4 4 8 8 8 8 8 8 8 8 }
      \\
      \relative { <bd toml>4 4 4 4 4 4 4 4 }
    >>
  }
}

\score {
  \layout {
    #(layout-set-staff-size 24)
  }

  \new DrumStaff <<
    \time 4/4
    \tempo 4 = 128
    \set DrumStaff.drumStyleTable = #agostini-drums-style
    
    \drummode {
      \textMark "Intro"
      r2 r8 \threeHits \mainLineTwoHits \break
      \repeat volta 2 {
        \relative {
          \mainLineThreeHits \break \bar "||"
          
          \textMark "Main theme"
          \repeat percent 3 { \mainLineCrashTwoHits \break } \break
          \mainLineToBassLine \break \bar "||"
  
          \bassLine \break
          \bassLineStronger \break \bar "||"
  
          \mainLineCrashTwoHits
          \break
          \repeat percent 3 {
            \repeat unfold 2 { \mainGroove }
          }
        }
        \alternative {
          \volta 1 { \mainGroove \mainGroove \break }
          \volta 2 { \mainGroove \breakToBassGroove }
        }
      }
      <<
        \relative { cymr1:32 ~ }
        \\
        \relative { bd1 }
      >>
      \bar "|."
    }
  >>
}
