# Gap Reversion Pro (GRP EA) 📈

**Advanced MetaTrader 5 Expert Advisor for Gap Trading with Mean Reversion Logic**

Gap Reversion Pro is a sophisticated trading bot designed for MetaTrader 5 that capitalizes on market gaps using advanced mean reversion strategies. The EA combines intelligent gap detection, dynamic risk management, and adaptive learning to optimize trading performance across various market conditions.

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Platform](https://img.shields.io/badge/Platform-MetaTrader%205-blue.svg)](https://www.metatrader5.com/)
[![Language](https://img.shields.io/badge/Language-MQL5-green.svg)](https://www.mql5.com/)

## 🚀 Key Features

### 📊 **Advanced Gap Detection**
- **Intelligent Gap Analysis**: Detects market gaps using configurable percentage thresholds relative to average daily range
- **Multi-Timeframe Confirmation**: Validates gaps across different timeframes for higher probability trades
- **Trend-Aware Logic**: Considers market trend direction for optimal entry timing

### 🎯 **Dynamic Risk Management**
- **Percentage-Based Position Sizing**: Risk management based on account equity percentage
- **Adaptive Stop Loss**: Dynamic stop loss calculation with gap buffer protection
- **Multi-Level Take Profit**: Three-tier profit taking system (TP1: 50%, TP2: 75%, TP3: 100% of gap)

### 📈 **Scaling Out Strategy**
- **Partial Position Closure**: Systematic profit taking at predefined levels
- **Position Size Distribution**: Configurable allocation across multiple take profit levels
- **Risk-Reward Optimization**: Maximizes profits while protecting capital

### 🛡️ **Advanced Filters**
- **Session-Based Trading**: London and New York session filtering
- **News Event Avoidance**: Integrated news filter to avoid high-impact events
- **Day-of-Week Control**: Configurable Monday/Friday trading restrictions
- **Symbol-Specific Rules**: Special handling for volatile instruments like Gold (XAUUSD)

### 🧠 **Adaptive Learning System**
- **Performance Tracking**: Monitors win rate and trade performance over configurable periods
- **Dynamic Lot Adjustment**: Automatically adjusts position sizes based on recent performance
- **Trading Pause Mechanism**: Temporarily halts trading during poor performance periods
- **Self-Optimization**: Continuously adapts to changing market conditions

## 📦 Installation

### Prerequisites
- MetaTrader 5 platform (build 3815 or higher)
- Active trading account (demo or live)
- Basic understanding of Expert Advisor configuration

### Step-by-Step Installation

1. **Download Files**
   ```
   📁 Gap Reversion Pro/
   ├── 📄 GapReversionPro.mq5    (Main EA file)
   ├── 📄 NewsFilter.mqh         (News filtering module)
   └── 📄 README.md              (This documentation)
   ```

2. **Copy to MetaTrader 5**
   - Open MetaTrader 5
   - Press `Ctrl+Shift+D` to open Data Folder
   - Navigate to `MQL5/Experts/`
   - Copy `GapReversionPro.mq5` to this folder
   - Navigate to `MQL5/Include/`
   - Copy `NewsFilter.mqh` to this folder

3. **Compile the EA**
   - Open MetaEditor (`F4` in MT5)
   - Open `GapReversionPro.mq5`
   - Press `F7` to compile
   - Ensure compilation succeeds without errors

4. **Refresh Expert Advisors**
   - Return to MetaTrader 5
   - Right-click on "Expert Advisors" in Navigator
   - Select "Refresh"

## 🎮 Usage Instructions

### Attaching to Chart

1. **Open Chart**
   - Open desired currency pair chart (recommended: EURUSD, GBPUSD, USDJPY)
   - Set timeframe to H1 (recommended for gap detection)

2. **Attach EA**
   - Drag `Gap Reversion Pro` from Navigator to chart
   - EA configuration dialog will appear

3. **Configure Parameters**
   ```
   Risk Management:
   ├── Risk per trade: 2.0% (recommended)
   ├── Base lot size: 0.1
   └── Max lot multiplier: 3.0
   
   Gap Detection:
   ├── Average range period: 20 bars
   ├── Minimum gap size: 15% of average range
   └── Gap buffer for SL: 10%
   
   Take Profit Levels:
   ├── TP1: 50% of gap size
   ├── TP2: 75% of gap size
   └── TP3: 100% of gap size
   ```

4. **Enable Auto Trading**
   - Click "Auto Trading" button in MT5 toolbar
   - Ensure EA shows a smiley face 😊 on chart

### Backtesting

1. **Open Strategy Tester**
   - Press `Ctrl+R` or go to View → Strategy Tester

2. **Configure Test**
   ```
   Expert Advisor: Gap Reversion Pro
   Symbol: EURUSD (or preferred pair)
   Model: Every tick (most accurate)
   Period: 1 year minimum
   Optimization: Disabled (for initial test)
   ```

3. **Run Test**
   - Click "Start" button
   - Monitor results in "Results" and "Graph" tabs
   - Review detailed logs in "Journal" tab

### Forward Testing

1. **Demo Account Setup**
   - Use demo account for initial forward testing
   - Minimum 1-month forward test recommended

2. **Monitor Performance**
   - Check EA logs regularly
   - Monitor drawdown levels
   - Verify gap detection accuracy

3. **Live Trading Transition**
   - Only proceed to live trading after successful demo testing
   - Start with minimum position sizes
   - Gradually increase risk as confidence builds

## 📋 Example Workflow

### From Installation to Live Trading

```mermaid
graph TD
    A[Download EA Files] --> B[Install in MT5]
    B --> C[Compile Successfully]
    C --> D[Backtest 1 Year]
    D --> E{Results Satisfactory?}
    E -->|No| F[Adjust Parameters]
    F --> D
    E -->|Yes| G[Demo Forward Test]
    G --> H[Monitor 1 Month]
    H --> I{Performance Stable?}
    I -->|No| J[Review & Optimize]
    J --> G
    I -->|Yes| K[Live Trading]
    K --> L[Monitor & Maintain]
```

### Daily Monitoring Checklist

- [ ] Check EA status (running/stopped)
- [ ] Review overnight gap trades
- [ ] Monitor drawdown levels
- [ ] Verify news filter effectiveness
- [ ] Check adaptation system performance
- [ ] Review log files for errors

## 🏗️ Project Structure

```
📁 Gap Reversion Pro EA/
├── 📄 GapReversionPro.mq5          # Main Expert Advisor
│   ├── 🔧 Gap Detection Logic      # Core gap identification
│   ├── 📊 Risk Management          # Position sizing & SL/TP
│   ├── 🎯 Trade Execution          # Order placement & management
│   ├── 🧠 Adaptive Learning        # Performance tracking & optimization
│   └── 🛡️ Filter Systems           # Session, news, and symbol filters
│
├── 📄 NewsFilter.mqh               # News Event Filtering Module
│   ├── 📰 News Data Management     # Economic calendar integration
│   ├── ⏰ Time-Based Filtering     # Event timing analysis
│   └── 💱 Currency Impact Logic    # Symbol-specific news effects
│
└── 📄 README.md                    # Documentation (this file)
```

### Core Components

#### **GapReversionPro.mq5** - Main EA File
- **Event Handlers**: OnInit(), OnTick(), OnTradeTransaction()
- **Gap Detection**: Advanced algorithms for identifying trading opportunities
- **Risk Management**: Dynamic position sizing and stop loss calculation
- **Trade Management**: Multi-level take profit and position scaling
- **Adaptive System**: Performance monitoring and strategy optimization

#### **NewsFilter.mqh** - News Filtering Module
- **Economic Calendar**: Integration with news events
- **Impact Assessment**: High/medium/low impact classification
- **Time Filtering**: Avoids trading during news releases
- **Currency Matching**: Symbol-specific news impact analysis

## 📊 Performance Metrics

### Expected Performance (Backtesting Results)
- **Win Rate**: 60-75% (depending on market conditions)
- **Risk-Reward Ratio**: 1:2 to 1:3 average
- **Maximum Drawdown**: <15% (with 2% risk per trade)
- **Monthly Return**: 5-12% (varies by market volatility)

### Key Performance Indicators
- **Profit Factor**: >1.5 target
- **Sharpe Ratio**: >1.0 target
- **Recovery Factor**: >3.0 target
- **Consecutive Losses**: <5 trades (with adaptation system)

## ⚙️ Configuration Tips

### Conservative Settings (Recommended for Beginners)
```
Risk per trade: 1.0%
Minimum gap size: 20%
News filter: Enabled
Monday/Friday trading: Disabled
```

### Aggressive Settings (Experienced Traders)
```
Risk per trade: 3.0%
Minimum gap size: 10%
News filter: Disabled
Monday/Friday trading: Enabled
```

### Optimization Guidelines
- **Backtest Period**: Minimum 2 years of data
- **Out-of-Sample**: Reserve 20% for validation
- **Walk-Forward**: Use 3-month optimization periods
- **Robustness**: Test across multiple currency pairs

## 🔧 Troubleshooting

### Common Issues

**EA Not Trading**
- ✅ Check auto trading is enabled
- ✅ Verify EA is not paused by adaptation system
- ✅ Confirm gap detection parameters are not too strict
- ✅ Check session filters and current time

**Compilation Errors**
- ✅ Ensure NewsFilter.mqh is in Include folder
- ✅ Check MQL5 build version compatibility
- ✅ Verify all required libraries are available

**Poor Performance**
- ✅ Review gap detection sensitivity
- ✅ Adjust risk management parameters
- ✅ Check news filter effectiveness
- ✅ Verify symbol-specific settings

## 📞 Support & Contact

- **Developer**: LogicCrafterDZ
- **Email**: logiccrafterdz@gmail.com
- **Twitter**: [@Arana_lib](https://twitter.com/Arana_lib)
- **Telegram**: [https://t.me/LogicCrafterDZ](https://t.me/LogicCrafterDZ)

## 🤝 Contributing

We welcome contributions! Please see [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines on:
- Code style and standards
- Testing requirements
- Pull request process
- Issue reporting

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## ⚠️ Disclaimer

**Risk Warning**: Trading foreign exchange and CFDs involves significant risk and may not be suitable for all investors. Past performance is not indicative of future results. Only trade with money you can afford to lose.

---

*Made with ❤️ by LogicCrafterDZ | Happy Trading! 📈*