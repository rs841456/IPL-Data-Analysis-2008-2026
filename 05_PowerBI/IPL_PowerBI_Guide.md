# IPL Power BI Dashboard - Complete Setup Guide
## Data: 2008-2026 | 1,243 Matches | 19 Seasons

---

## 📁 STEP 1: DATA IMPORT

1. Power BI Desktop kholo
2. **Home → Get Data → Text/CSV**
3. File select karo: `IPL_2008_2026_Merged_Clean.csv`
4. **Transform Data** click karo (Power Query Editor khulegaa)

---

## 🔧 STEP 2: POWER QUERY TRANSFORMATIONS

### A. Date Column Fix
- `date` column select karo
- **Transform → Data Type → Date** set karo

### B. Season Sorting Column (Add)
- **Add Column → Custom Column**
- Name: `Season_Year`
- Formula:
```
= if Text.Contains([season], "/") then Text.Start([season], 4) else [season]
```

### C. Umpires Table Banana (Page 4 ke liye)
1. Left panel mein IPL_Data right-click → **Duplicate**
2. Rename karo: `Umpires_Table`
3. Sirf ye columns rakho: `match_number`, `umpire1`, `umpire2`
4. `umpire1` aur `umpire2` select karo → **Transform → Unpivot Columns**
5. `Value` column rename karo → `Umpire_Name`
6. `Attribute` column delete karo

### D. Close & Apply
- **Home → Close & Apply**

---

## 📊 STEP 3: DAX MEASURES ADD KARO

**Home → New Measure** karke DAX_Measures.txt se ek ek measure paste karo.

Measures ko organize karo - **New Table** banao sirf measures ke liye:
- Right-click Fields panel → **New Table**
- Name: `_Measures`
- Phir sabhi measures isme move karo

---

## 🎨 STEP 4: THEME APPLY KARO

1. **View → Themes → Browse for themes**
2. Ya manually colors set karo:
   - Primary: `#003B6F` (Navy Blue)
   - Accent: `#F7A800` (Gold)
   - Background: `#001F3F` (Dark Navy)
   - Text: `#FFFFFF` (White)

---

## 📄 PAGE 1: EXECUTIVE DASHBOARD

### Setup Steps:

**1. Page naam karo:** Right-click tab → Rename → "Executive Dashboard"

**2. Background set karo:**
- Canvas Background: Dark Navy `#001F3F`
- Transparency: 0%

**3. KPI Cards (Top Row) - 5 cards:**

| Card | Measure | Icon |
|------|---------|------|
| Total Matches | `Total Matches` | Cricket ball |
| Total Seasons | `Total Seasons` | Calendar |
| Total Teams | `Total Teams` | Shield |
| Total Cities | `Total Cities` | Map pin |
| Total Venues | `Total Venues` | Stadium |

Card settings:
- Background: `#003B6F`
- Font: White, Bold, 24px value, 12px label
- Border: 1px `#F7A800`
- Border radius: 8px

**4. Charts:**

**Team Wise Wins (Bar Chart):**
- Visual: Clustered Bar Chart
- Y-axis: `winner` column
- X-axis: `Total Matches` measure
- Sort: Descending by wins
- Color: Gradient Blue to Gold
- Title: "🏆 Team Wise Wins"

**Season Wise Matches (Line Chart):**
- Visual: Line Chart
- X-axis: `season`
- Y-axis: `Total Matches`
- Line color: `#F7A800`
- Data labels: ON
- Title: "📅 Season Wise Match Count"

**Toss Decision (Donut Chart):**
- Visual: Donut Chart
- Values: `toss_decision` column count
- Colors: Bat = Gold, Field = Blue
- Title: "🪙 Toss Decision Split"
- Legend: Bottom

**Match Type (Card/Badge):**
- Since all matches are T20, show as a single Card
- Value: "T20" (fixed text)
- Or show Result Types breakdown (complete/tie/no result)
- Visual: Pie Chart with `result_type`

**5. Slicers (Right Panel):**

```
Season Slicer:
- Field: season
- Style: Dropdown
- Title: "📅 Season"

Team Slicer:
- Field: team1
- Style: Dropdown  
- Title: "🏏 Team"

City Slicer:
- Field: city
- Style: Dropdown
- Title: "🌆 City"

Venue Slicer:
- Field: venue
- Style: Dropdown
- Title: "🏟️ Venue"
```

---

## 📄 PAGE 2: TEAM ANALYSIS

**1. Page naam:** "Team Analysis"

**2. Visuals:**

**Top Winning Teams (Horizontal Bar):**
- Visual: Bar Chart (Horizontal)
- Y: winner
- X: [Team Wins] measure
- Top N filter: 10 teams
- Color rule: Mumbai Indians = Blue, CSK = Yellow, KKR = Purple
- Title: "🥇 Top Winning Teams (All Time)"

**Total Runs by Team (Column Chart):**
- Visual: Clustered Column Chart
- X: team1
- Y: [Total Runs Team1]
- Add second series: team2 → [Total Runs Team2]
- Title: "📊 Total Runs Scored by Team"

**Team1 vs Team2 Runs (Matrix/Table):**
- Visual: Matrix
- Rows: team1
- Columns: team2
- Values: [Total Matches]
- Conditional formatting: Heatmap (white to dark blue)
- Title: "⚔️ Head to Head Matches"

**Toss Winner Analysis (Stacked Bar):**
- Visual: Stacked Bar Chart
- Y: toss_winner
- X: Count
- Legend: Won match vs Lost match (after toss)
- Colors: Win = Green `#00B050`, Loss = Red `#FF0000`
- Title: "🪙 Toss Winner - Did They Win the Match?"

---

## 📄 PAGE 3: VENUE & CITY ANALYSIS

**1. Page naam:** "Venue & City Analysis"

**2. Visuals:**

**Venue Wise Matches (Bar Chart):**
- Visual: Horizontal Bar Chart
- Y: venue
- X: [Matches at Venue]
- Top N: 15 venues
- Title: "🏟️ Top Venues by Matches Hosted"

**City Wise Matches (Map or Bar):**
- Visual: Filled Map OR Horizontal Bar
- Location: city
- Size/Color: [Matches in City]
- Map bubble color: Gold gradient
- Title: "🌆 City Wise Match Distribution"
- Note: For map, set location type to "City" in formatting

**Highest Scoring Venue (Bar Chart):**
- Visual: Bar Chart
- Y: venue
- X: [Avg Total Runs at Venue]
- Sort: Descending
- Data labels: ON
- Title: "💥 Highest Scoring Venues (Avg Total Runs)"

**Winning Margin Analysis (Column Chart):**
- Visual: Clustered Column
- Two series:
  - [Avg Win by Runs] - Gold bars
  - [Avg Win by Wickets] - Blue bars
- Group by: season or team
- Title: "📐 Average Winning Margin"
- Add: Small cards showing overall avg runs margin & wickets margin

---

## 📄 PAGE 4: PLAYER ANALYSIS

**1. Page naam:** "Player Analysis"

**2. Visuals:**

**Player of Match Awards (Horizontal Bar):**
- Visual: Horizontal Bar Chart
- Y: player_of_match
- X: Count (COUNTROWS)
- Top N filter: 15 players
- Conditional formatting: Gradient based on count
- Title: "🌟 Most Player of the Match Awards"
- Add data labels showing exact count

**Top Players Summary Table:**
- Visual: Table
- Columns:
  - player_of_match (rename: Player)
  - Count of awards (rename: Awards)
  - % of Total Awards = DIVIDE([Player Awards], [Total Awards]) * 100
- Sort: Awards DESC
- Alternate row color: Light Blue

**Match Referee Analysis (Bar Chart):**
- Visual: Horizontal Bar Chart
- Y: match_referee
- X: Count
- Top N: 10 referees
- Title: "👨‍⚖️ Match Referees - Matches Officiated"
- Color: Purple `#7B2FBE`

**Umpire Analysis (from Umpires_Table):**
- Connect: Umpires_Table[Umpire_Name]
- Visual: Horizontal Bar Chart
- Top 15 umpires by match count
- Title: "🏳️ Top Umpires by Matches"
- Color: Teal/Cyan

---

## 🔗 STEP 5: PAGE NAVIGATION BUTTONS

Har page mein navigation buttons add karo:

1. **Insert → Buttons → Blank**
2. Button text: "🏠 Home" / "👥 Teams" / "🏟️ Venues" / "👤 Players"
3. Action: Page Navigation → select page
4. Style: Background `#003B6F`, Text white, Hover `#F7A800`
5. Sabhi pages mein same buttons copy-paste karo

---

## 💡 PRO TIPS

### Performance Tips:
- Relationships check karo: Model View mein dekho ki koi unwanted relationship na ho
- Date table alag se banana better hota hai
- Slicers mein "Single Select" mode consider karo

### Visual Tips:
- Sabhi charts mein consistent font use karo: **Segoe UI**
- Chart titles bold aur 14px se kam na ho
- Grid lines OFF karo sabhi charts mein (cleaner look)
- Y-axis labels OFF karo jab data labels ON hon

### Slicer Sync:
- **View → Sync Slicers** - Season slicer sabhi pages pe apply karo
- Team slicer ko Page 2 tak limited rakho

---

## 📊 FINAL CHECKLIST

- [x] Data imported & transformed
- [x] Date column correct type hai
- [x] Umpires table created
- [x] All 32 DAX measures added
- [x] Page 1: Executive Dashboard ✅
- [x] Page 2: Team Analysis ✅
- [x] Page 3: Venue & City Analysis ✅
- [x] Page 4: Player Analysis ✅
- [x] Navigation buttons added
- [x] Theme colors applied
- [x] Slicers synced across pages
- [x] File saved as: IPL_Dashboard.pbix

---

## 📁 FOLDER STRUCTURE

```
05_PowerBI/
├── IPL_Dashboard.pbix          ← Main Dashboard File
├── DAX_Measures.txt            ← Ye file (saare measures)
├── IPL_PowerBI_Guide.md        ← Ye guide
└── Dashboard_Screenshots/
    ├── Home_Page.png
    ├── Team_Analysis.png
    ├── Venue_Analysis.png
    └── Player_Analysis.png
```

**File save karo:** File → Save As → `IPL_Dashboard.pbix`

---

*Dashboard ready! IPL 2008-2026 ka poora data ek jagah 🏏*
