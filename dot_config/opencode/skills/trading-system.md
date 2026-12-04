name: trading-system
description: Personal trading system - Top-down analysis with RSI, MA, Order Blocks, Engulfing, PA patterns, FVG, Fractals

rules:
- Top-down analysis: always start from higher timeframe
- Entry requires multiple confluence factors
- Risk: 1% swing, 0.5% intraday
- No FOMO, no revenge trading

timeframes:
  swing:
    analyze: [month, week, day]
    entry: [day, 4h]
  intraday:
    analyze: [week, day, 4h]
    entry: [4h, 1h]
  scalp:
    analyze: [day, 1h, m15]
    entry: [m15]

analysis_steps:
  1. Higher timeframe trend direction
  2. Key support/resistance levels
  3. Order blocks at decision points
  4. Engulfing patterns at levels
  5. RSI divergence or extreme readings
  6. MA as dynamic S/R
  7. FVG as targets/magnets
  8. Fractal break and retest
  9. Multiple confluence check
  10. Risk/reward calculation

entry_checklist:
  - Higher timeframe trend aligned
  - Order block or engulfing at key level
  - RSI confirmation (divergence or extreme)
  - MA alignment
  - FVG target identified
  - Fractal break/retest confirmed
  - Minimum 3 confluence factors
  - Risk/reward > 2:1
  - Position size calculated (1% swing / 0.5% intraday)

exit_rules:
  - Take profit at FVG or next structure level
  - Stop loss below order block or fractal
  - Trail stop after 1:1 achieved
  - Partial profits at key levels

psychology:
  - No FOMO entries
  - No revenge trading after loss
  - Stick to plan
  - Document every trade
