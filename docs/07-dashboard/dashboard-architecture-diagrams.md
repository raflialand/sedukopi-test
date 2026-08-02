# Dashboard Architecture — Menu Performance Dashboard

## Data Pipeline & Component Architecture

```mermaid
graph TB
  subgraph Data_Sources["Data Sources (CSV)"]
    MI[menu_items.csv<br/>80 items · price · cost · category]
    OD[order_details.csv<br/>~6000 lines · item_id · qty · subtotal]
    OR[orders.csv<br/>5000 orders · date · outlet]
  end

  subgraph ETL["Python Aggregation Layer"]
    GEN[generate-dashboard-data.py]
    IS[item-summary.csv<br/>15 KPIs per item]
    CS[category-summary.csv<br/>4 categories × 6 metrics]
    MT[monthly-item-trend.csv<br/>2527 monthly rows]
    IP[item-pairs.csv<br/>Top 50 bought-together]
    BM[bcg-matrix.csv<br/>Popularity × Margin ranks]
    KP[menu-overview-kpi.csv<br/>8 summary metrics]
    T10[top10 + bottom10 items]
    UA[unavailable-items.csv<br/>10 items]
  end

  subgraph Dashboard["Menu Performance Dashboard (HTML + Chart.js)"]
    direction TB
    T1["Tab 1: Menu Overview"]
    T2["Tab 2: Category Profitability"]
    T3["Tab 3: Item Deep-Dive"]
    T4["Tab 4: Menu Rationalization"]
  end

  subgraph T1_Content[" "]
    KPI_Row["KPI Cards<br/>Total Items · Avg Price<br/>Avg Margin % · Total Revenue"]
    BCG_Scatter["BCG Scatter Plot<br/>Popularity Rank (X) vs Margin Rank (Y)<br/>Colored by Category · Sized by Revenue"]
    Top10_Table["Top 10 Revenue Table<br/>Item · Orders · Revenue · Margin %"]
  end

  subgraph T2_Content[" "]
    Cat_KPI["Per-Category KPI Cards<br/>Gross Profit · Margin % · Item Count"]
    Cat_Bar["Stacked Bar Chart<br/>Revenue vs Cost vs Gross Profit"]
    Cat_Donut["Donut Chart<br/>Revenue Share by Category"]
    Cat_Table["Category Detail Table<br/>All metrics"]
  end

  subgraph T3_Content[" "]
    Filter["Item Selector Dropdown"]
    Detail_Card["Item Detail Card<br/>Name · Price · Cost · Margin"]
    Orders_Card["Orders Card<br/>Order Count · Units Sold"]
    BCG_Card["BCG Status Card<br/>Quadrant · Ranks"]
    Trend_Line["Monthly Revenue Line Chart"]
    Pairs_Table["Frequently Bought Together<br/>Top 8 pairings"]
  end

  subgraph T4_Content[" "]
    BCG_Counts["BCG Count KPI Cards<br/>Stars · Plow Horses · Puzzles · Dogs"]
    BCG_Matrix["BCG Quadrant Matrix<br/>All 80 items colored by quadrant"]
    Bottom10["Bottom 10 Items Table<br/>Lowest order frequency"]
    Unavail["Unavailable Items Table<br/>10 items · Lost margin"]
    Price_Vol["Price vs Demand Scatter<br/>Price (X) · Order Count (Y)"]
  end

  MI & OD & OR --> GEN
  GEN --> IS & CS & MT & IP & BM & KP & T10 & UA
  IS & BM & KP & T10 --> T1
  CS --> T2
  IS & MT & IP --> T3
  BM & T10 & UA --> T4

  T1 --> T1_Content
  T2 --> T2_Content
  T3 --> T3_Content
  T4 --> T4_Content
```

---

## BCG Matrix — Menu Strategy Quadrant

```mermaid
quadrantChart
  title BCG Matrix — Menu Strategy
  x-axis "Low Popularity" --> "High Popularity"
  y-axis "Low Margin" --> "High Margin"
  quadrant-1 "Plow Horse (Bundle)"
  quadrant-2 "Star (Promote)"
  quadrant-3 "Dog (Discontinue)"
  quadrant-4 "Puzzle (Expose)"
  Club Sandwich: [0.85, 0.82]
  Croissant Almond: [0.83, 0.85]
  French Toast: [0.80, 0.81]
  Iced Mocha: [0.75, 0.78]
  Nasi Goreng Spesial: [0.70, 0.72]
  Espresso: [0.25, 0.35]
  V60: [0.30, 0.40]
  Affogato: [0.20, 0.25]
  Croissant Butter: [0.82, 0.65]
  Sandwich Ayam: [0.78, 0.60]
  Matcha Latte: [0.55, 0.70]
  Cookies Chocochip: [0.50, 0.55]
  Americano: [0.35, 0.50]
  Cold Brew: [0.40, 0.45]
```

---

## Dashboard Layout — 4 Tabs

```mermaid
graph LR
  subgraph Tab1["Tab 1 · Menu Overview"]
    K1[KPI Row<br/>4 cards] --> S1[BCG Scatter<br/>Category-colored]
    S1 --> T1T[Top 10 Table]
  end

  subgraph Tab2["Tab 2 · Category Profitability"]
    K2[Category KPIs] --> B1[Stacked Bar<br/>Rev vs Cost vs Profit]
    K2 --> D1[Donut<br/>Revenue Share]
    K2 --> T2T[Category Table]
  end

  subgraph Tab3["Tab 3 · Item Deep-Dive"]
    F3[Item Selector] --> D3[4 Detail Cards]
    D3 --> L3[Monthly Trend Line]
    D3 --> P3[Pairs Table]
  end

  subgraph Tab4["Tab 4 · Menu Rationalization"]
    K4[BCG Count KPI Row] --> B4[BCG Quadrant Matrix]
    K4 --> B10[Bottom 10 Table]
    K4 --> U4[Unavailable Items]
    K4 --> P4[Price vs Volume Scatter]
  end
```

---

## Questions Coverage

```mermaid
flowchart LR
  subgraph Q["Business Questions"]
    Q08["Q08 · Top sellers"]
    Q09["Q09 · Bottom sellers"]
    Q10["Q10 · Bought together"]
    Q11["Q11 · Margin by category"]
    Q12["Q12 · Discontinue items"]
    Q27["Q27 · Gross profit by category"]
    Q29["Q29 · Optimal pricing"]
  end

  subgraph Dash["Dashboard Tabs"]
    T1["Tab 1 · Overview"]
    T2["Tab 2 · Category"]
    T3["Tab 3 · Deep-Dive"]
    T4["Tab 4 · Rationalization"]
  end

  Q08 --> T1 & T3
  Q09 --> T4
  Q10 --> T3
  Q11 --> T2
  Q12 --> T4
  Q27 --> T2
  Q29 --> T4
```
