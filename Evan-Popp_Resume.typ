// 1. Page Setup & Background Color
#set page(
  paper: "us-letter",
  margin: (x: 0.5in, y: 0.5in),
  fill: rgb("#f4f1ea") 
)

// 2. Package Imports (UPDATED)
#import "@preview/fontawesome:0.6.2": *  // Updated to 0.4.0 to fix the locate error
#import "@preview/cades:0.3.1": qr-code  // Swapped to your preferred QR package

// 3. Exact Color & Font Definitions (UPDATED)
#let name-color = rgb("#342129")   
#let text-color = rgb("#333333")   
#let title-color = rgb("#3e3e3e")  
#let qr-color = rgb("#008c3a")     
#let line-color = rgb("#81b1a7")   

// Swapped to natively supported Typst fonts
#let serif-font = ("PT Serif")
#let sans-font = ("Roboto")

// Set base document text
#set text(font: serif-font, fill: text-color, size: 9.9pt)

// Match the bullet point indentation from your design
#set list(indent: 9.9pt, body-indent: 6pt)

//#show link: underline

// ==========================================
// HELPER FUNCTIONS (Keep your code clean)
// ==========================================

// 1. Formats the dark plum section titles
#let section-title(title) = {
  v(-8pt) // Pulls the title upwards closer to the dividing line above it
  text(font: sans-font, size: 14pt, fill: name-color, tracking: 1pt)[#upper(title)]
  v(-4pt)  // Shrinks the gap below the title before the content starts
}

// 2. Draws the teal divider lines
#let section-divider() = {
  line(length: 100%, stroke: 1.2pt + line-color)
}

// 3. Aligns the institution/dates and formats the subtitles/bullets
#let resume-entry(title, date, subtitle, body: none) = {
  block(width: 100%, breakable: false)[
    #grid(
      columns: (1fr, auto),
      align: (left, right),
      title,
      date
    )
    #v(-6pt)
    #text(fill: text-color)[#subtitle]
    #if body != none [
      #v(-4pt)
      #body
    ]
  ]
}

// 4. Header Layout Grid
#grid(
  columns: (1.5fr, auto, 1fr),
  gutter: 20pt,
  align: (left + horizon, left + horizon, right + horizon),
  
  // LEFT COLUMN
  [
    #text(font: serif-font, size: 30pt, fill: name-color, weight: "regular")[Evan Popp] \
    #v(2pt)
    #text(font: sans-font, size: 12pt, fill: title-color, weight: "bold", tracking: 0.5pt)[
      ELECTRICAL ENGINEER \
      (PHOTONICS)
    ]
  ],
  
  // MIDDLE COLUMN
  [
    #grid(
      columns: (auto, auto),
      gutter: 12pt,
      align: (center + horizon, left + horizon),
      
      fa-envelope(), [
        #link("mailto:contact@evanpopp.me")[
          #text(fill: rgb("#0066cc"))[contact\@evanpopp.me]
        ]
      ],
      fa-github(), [
        #link("https://github.com/evanpopp")[
          #text(fill: rgb("#0066cc"))[/evanpopp]
        ]
      ],
      fa-globe(), [
        #link("https://evanpopp.me")[
          #text(fill: rgb("#0066cc"))[evanpopp.me]
        ]
      ]
    )
  ],

// RIGHT COLUMN
  [
    #qr-code("https://evanpopp.me", color: qr-color, width: 2.2cm)
  ]
)
  #v(2pt)
  #line(length: 100%, stroke: 1.2pt + line-color)

// ==========================================
// SUMMARY
// ==========================================
#section-title("Summary")

#text(font: serif-font, size: 10.5pt, fill: text-color)[
  I am an electrical engineer specializing in photonics, specifically with fiber optics and electro-optics. \ However, I also have a wide range of engineering experience from high-power electronics, high-speed PCB design, basic mechanical design, coding and working in a lab environment. 
]

#section-divider()

// ==========================================
// EDUCATION HISTORY
// ==========================================
#section-title("Education History")

#resume-entry(
  [*University of California, San Diego (UCSD)*],
  [Sep 2025 - Dec 2026],
  [Master of Science: Electrical Engineering (Photonics)]
)

#resume-entry(
  [*University of California, San Diego (UCSD)*],
  [Aug 2020 - Jun 2023],
  [Bachelor of Science: Electrical Engineering (Photonics)]
)

#section-divider()


// ==========================================
// EXPERIENCE
// ==========================================
#section-title("Experience")

#resume-entry(
  [*University of California, San Diego (UCSD)*],
  [Sep 2025 - Jun 2026],
  [Graduate Student Researcher],
  body: [
    - Researching novel methods of modulating the optical emission of plasmonic nano-antennas.
    - Research includes: FDTD simulations, 2D heterostructures and electron tunneling.
  ]
)

#resume-entry(
  [*Vector Atomic* - Pleasanton, CA],
  [Sep 2023 - Aug 2025],
  [R&D Engineer],
  body: [
    - Developed piezoelectric laser wavelength tuning drivers used for atomic clock frequency locking.
    - Designed prototype interface circuits used for laser pumps, liquid lenses, and photodiodes.
    - Designed acoustic and mechanical isolation for laser frequency noise improvements.
    - Assembled and tested CW laser systems and electrical designs in a lab environment.
  ]
)

#resume-entry(
  [*Ametek Programmable Power* - San Diego, CA],
  [Aug 2020 - Aug 2023],
  [Electrical Engineering Intern],
  body: [
    - Developed analog sensors, control circuitry and PCB's for power supplies up to 45kW.
    - Modified and designed sheet metal chassis, CNC machined bus bars, and high-power magnetics.
    - Tested high-power electrical components for production and R&D projects.
  ]
)

#resume-entry(
  [*Intelligence Support Battalion, USMC Reserves* - San Diego, CA],
  [Jun 2015 - Aug 2022],
  [Small Arms Technician/Armory Chief, Sergeant (E-5)],
  body: [
    - Held accountable for the custody and maintenance of small arms and equipment worth \$500k+.
  ]
)

#section-divider()


// ==========================================
// PUBLICATIONS
// ==========================================
#section-title("Publications")

- Martin Boyd, Jamil Abo-Shaeer, ..., *Evan Popp*, et al. "Optical timekeeping in the field", Proc. SPIE PC13392, Quantum Sensing, Imaging, and Precision Metrology III, PC133922W (19 Mar 2025); #link("https://doi.org/10.1117/12.3053395")[#underline(stroke: 1pt)[https://doi.org/10.1117/12.3053395]]
- Martin Boyd, Jamil Abo-Shaeer, ..., *Evan Popp*, et al. "An all-optical three-node timing network: molecular iodine clocks linked via frequency-comb-based time transfer" (in review)

#section-divider()


// ==========================================
// SKILLS
// ==========================================
#section-title("Skills")

#grid(
  columns: (1fr, 1fr),
  gutter: 15pt,
  [
    - Electro-optical interface design
    - Fiber optic system assembly and testing
    - Mixed-signal circuit and PCB design (CID)
  ],
  [
    - Python, C
    - Sheet metal, CNC, 3D prints (CSWA)
    - Optical and electronic lab equipment
  ]
)