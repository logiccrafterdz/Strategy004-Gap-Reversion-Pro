# Contributing to Gap Reversion Pro EA 🤝

Thank you for your interest in contributing to Gap Reversion Pro! We welcome contributions from the trading and development community to help improve this Expert Advisor and make it more robust for everyone.

## 📋 Table of Contents

- [Getting Started](#getting-started)
- [Development Setup](#development-setup)
- [Branching Strategy](#branching-strategy)
- [Code Style Guidelines](#code-style-guidelines)
- [Testing Requirements](#testing-requirements)
- [Submitting Changes](#submitting-changes)
- [Issue Reporting](#issue-reporting)
- [Pull Request Process](#pull-request-process)
- [Community Guidelines](#community-guidelines)

## 🚀 Getting Started

### Prerequisites

Before contributing, ensure you have:

- **MetaTrader 5** (latest version)
- **MetaEditor** (included with MT5)
- **Git** for version control
- **Basic MQL5 knowledge**
- **Trading experience** (recommended)

### Fork and Clone Repository

1. **Fork the Repository**
   ```bash
   # Click "Fork" button on GitHub repository page
   ```

2. **Clone Your Fork**
   ```bash
   git clone https://github.com/YOUR_USERNAME/gap-reversion-pro.git
   cd gap-reversion-pro
   ```

3. **Add Upstream Remote**
   ```bash
   git remote add upstream https://github.com/LogicCrafterDZ/gap-reversion-pro.git
   ```

4. **Verify Remotes**
   ```bash
   git remote -v
   # origin    https://github.com/YOUR_USERNAME/gap-reversion-pro.git (fetch)
   # origin    https://github.com/YOUR_USERNAME/gap-reversion-pro.git (push)
   # upstream  https://github.com/LogicCrafterDZ/gap-reversion-pro.git (fetch)
   # upstream  https://github.com/LogicCrafterDZ/gap-reversion-pro.git (push)
   ```

## 🛠️ Development Setup

### MetaTrader 5 Configuration

1. **Install Files**
   ```
   📁 MetaTrader 5/MQL5/
   ├── 📁 Experts/
   │   └── 📄 GapReversionPro.mq5
   ├── 📁 Include/
   │   └── 📄 NewsFilter.mqh
   └── 📁 Scripts/ (for testing utilities)
   ```

2. **Compile and Test**
   - Open MetaEditor
   - Load `GapReversionPro.mq5`
   - Press `F7` to compile
   - Ensure zero errors and warnings

3. **Development Environment**
   - Use consistent indentation (4 spaces)
   - Enable syntax highlighting
   - Configure auto-completion
   - Set up error checking

## 🌿 Branching Strategy

We follow a **Git Flow** branching model:

### Branch Types

```
main
├── develop
│   ├── feature/gap-detection-improvement
│   ├── feature/news-filter-enhancement
│   └── feature/adaptive-learning-v2
├── hotfix/critical-bug-fix
└── release/v1.1.0
```

### Branch Naming Convention

- **Feature branches**: `feature/descriptive-name`
- **Bug fixes**: `bugfix/issue-description`
- **Hotfixes**: `hotfix/critical-issue`
- **Releases**: `release/vX.Y.Z`

### Workflow

1. **Create Feature Branch**
   ```bash
   git checkout develop
   git pull upstream develop
   git checkout -b feature/your-feature-name
   ```

2. **Make Changes**
   ```bash
   # Make your changes
   git add .
   git commit -m "feat: add new gap detection algorithm"
   ```

3. **Push and Create PR**
   ```bash
   git push origin feature/your-feature-name
   # Create Pull Request on GitHub
   ```

## 📝 Code Style Guidelines

### MQL5 Coding Standards

#### **Naming Conventions**

```mql5
// Variables: camelCase
double currentPrice;
int tradeCount;
bool isValidSignal;

// Constants: UPPER_SNAKE_CASE
#define MAX_TRADES 10
#define DEFAULT_RISK 2.0

// Functions: PascalCase
bool IsValidTradingSession();
double CalculatePositionSize();
void ProcessTradeSignal();

// Input parameters: InpPascalCase
input double InpRiskPercent = 2.0;
input int InpMaxTrades = 5;

// Global variables: camelCase with descriptive names
CTrade trade;
CPositionInfo position;
double lastGapSize;
```

#### **Code Formatting**

```mql5
// Function structure
bool IsValidGap(double gapSize, double threshold) {
    // Clear spacing and indentation
    if(gapSize <= 0) {
        Print("Invalid gap size: ", gapSize);
        return false;
    }
    
    // Logical grouping with comments
    double minGapSize = threshold * CalculateAverageRange();
    bool isSignificant = (gapSize >= minGapSize);
    
    // Clear return logic
    return isSignificant;
}
```

#### **Documentation Standards**

```mql5
//+------------------------------------------------------------------+
//| Calculate position size based on risk and confidence            |
//| Parameters:                                                      |
//|   - confidence: Trading confidence score (0.0 to 1.0)          |
//|   - riskPercent: Risk percentage of account equity              |
//| Returns: Calculated lot size for the trade                      |
//+------------------------------------------------------------------+
double CalculatePositionSize(double confidence, double riskPercent) {
    // Implementation with clear comments
    double accountEquity = AccountInfoDouble(ACCOUNT_EQUITY);
    double riskAmount = accountEquity * riskPercent / 100.0;
    
    // Apply confidence multiplier
    double adjustedRisk = riskAmount * confidence;
    
    return NormalizeDouble(adjustedRisk / 1000.0, 2); // Simplified calculation
}
```

### **Best Practices**

#### ✅ **DO**
- Use meaningful variable and function names
- Add comprehensive comments for complex logic
- Handle all error conditions gracefully
- Use consistent indentation (4 spaces)
- Group related functionality together
- Validate all input parameters
- Log important events and errors

#### ❌ **DON'T**
- Use single-letter variable names (except for loops)
- Leave commented-out code in commits
- Ignore compiler warnings
- Use magic numbers without constants
- Create functions longer than 50 lines
- Mix different coding styles in the same file

## 🧪 Testing Requirements

### **Mandatory Testing**

Before submitting any changes, ensure:

#### **1. Compilation Testing**
```bash
# Must compile without errors or warnings
✅ Zero compilation errors
✅ Zero compilation warnings
✅ All includes resolved correctly
```

#### **2. Backtesting Requirements**
```bash
# Minimum backtesting standards
✅ 1-year backtest on EURUSD H1
✅ 6-month backtest on GBPUSD H1
✅ 3-month backtest on USDJPY H1
✅ Test with different spread conditions
✅ Verify all take profit levels work
✅ Confirm stop loss functionality
```

#### **3. Forward Testing**
```bash
# Demo account testing
✅ Minimum 2-week demo testing
✅ Monitor for memory leaks
✅ Check log file for errors
✅ Verify news filter effectiveness
✅ Test adaptation system behavior
```

### **Testing Checklist**

Create a testing report with:

- [ ] **Compilation Results**: Screenshots of successful compilation
- [ ] **Backtest Results**: Performance metrics and equity curves
- [ ] **Forward Test Results**: Demo account performance logs
- [ ] **Error Testing**: Handling of invalid inputs and edge cases
- [ ] **Memory Usage**: No memory leaks or excessive resource usage
- [ ] **Log Analysis**: Clean log files without errors or warnings

### **Performance Benchmarks**

Your changes should maintain or improve:

- **Win Rate**: ≥60%
- **Profit Factor**: ≥1.5
- **Maximum Drawdown**: ≤15%
- **Recovery Factor**: ≥3.0

## 📤 Submitting Changes

### **Commit Message Format**

Use conventional commit format:

```bash
<type>(<scope>): <description>

[optional body]

[optional footer]
```

#### **Types**
- `feat`: New feature
- `fix`: Bug fix
- `docs`: Documentation changes
- `style`: Code style changes
- `refactor`: Code refactoring
- `test`: Adding or updating tests
- `chore`: Maintenance tasks

#### **Examples**
```bash
feat(gap-detection): improve gap size calculation accuracy

- Enhanced average range calculation with volatility adjustment
- Added support for different timeframe confirmations
- Improved gap validation logic for weekend gaps

Closes #123
```

```bash
fix(news-filter): resolve timezone handling for news events

- Fixed UTC to broker time conversion
- Added support for daylight saving time changes
- Improved news event matching accuracy

Fixes #456
```

## 🐛 Issue Reporting

### **Before Creating an Issue**

1. **Search Existing Issues**: Check if the issue already exists
2. **Test Latest Version**: Ensure you're using the latest code
3. **Reproduce the Problem**: Confirm the issue is reproducible
4. **Gather Information**: Collect relevant logs and screenshots

### **Issue Template**

```markdown
## Issue Description
Brief description of the problem

## Steps to Reproduce
1. Step one
2. Step two
3. Step three

## Expected Behavior
What should happen

## Actual Behavior
What actually happens

## Environment
- MetaTrader 5 Build: [e.g., 3815]
- Broker: [e.g., IC Markets]
- Symbol: [e.g., EURUSD]
- Timeframe: [e.g., H1]
- EA Version: [e.g., v1.0.0]

## Screenshots/Logs
[Attach relevant screenshots or log files]

## Additional Context
Any other relevant information
```

### **Issue Labels**

- `bug`: Something isn't working
- `enhancement`: New feature or improvement
- `documentation`: Documentation related
- `question`: Further information needed
- `help wanted`: Community help requested
- `good first issue`: Good for newcomers

## 🔄 Pull Request Process

### **PR Checklist**

Before submitting a Pull Request:

- [ ] **Code Quality**
  - [ ] Follows coding standards
  - [ ] Includes comprehensive comments
  - [ ] No compiler warnings or errors
  - [ ] Functions are well-documented

- [ ] **Testing**
  - [ ] All tests pass
  - [ ] Backtesting completed successfully
  - [ ] Forward testing on demo account
  - [ ] Performance benchmarks met

- [ ] **Documentation**
  - [ ] README updated if needed
  - [ ] Code comments added/updated
  - [ ] Change log entry added

- [ ] **Git Hygiene**
  - [ ] Commits are atomic and well-described
  - [ ] Branch is up-to-date with develop
  - [ ] No merge conflicts

### **PR Template**

```markdown
## Description
Brief description of changes made

## Type of Change
- [ ] Bug fix (non-breaking change that fixes an issue)
- [ ] New feature (non-breaking change that adds functionality)
- [ ] Breaking change (fix or feature that causes existing functionality to change)
- [ ] Documentation update

## Testing
- [ ] Compilation successful
- [ ] Backtesting completed
- [ ] Forward testing completed
- [ ] All benchmarks met

## Screenshots
[If applicable, add screenshots of results]

## Checklist
- [ ] My code follows the project's style guidelines
- [ ] I have performed a self-review of my code
- [ ] I have commented my code, particularly in hard-to-understand areas
- [ ] I have made corresponding changes to the documentation
- [ ] My changes generate no new warnings
- [ ] I have added tests that prove my fix is effective or that my feature works
```

### **Review Process**

1. **Automated Checks**: CI/CD pipeline runs basic checks
2. **Code Review**: Maintainers review code quality and logic
3. **Testing Review**: Verify testing results and benchmarks
4. **Documentation Review**: Check documentation updates
5. **Final Approval**: Maintainer approves and merges

## 👥 Community Guidelines

### **Code of Conduct**

- **Be Respectful**: Treat all contributors with respect
- **Be Constructive**: Provide helpful feedback and suggestions
- **Be Patient**: Remember that everyone has different experience levels
- **Be Collaborative**: Work together to improve the project

### **Communication Channels**

- **GitHub Issues**: Bug reports and feature requests
- **GitHub Discussions**: General questions and ideas
- **Telegram**: [@LogicCrafterDZ](https://t.me/LogicCrafterDZ) - Quick questions
- **Email**: logiccrafterdz@gmail.com - Private matters

### **Recognition**

Contributors will be recognized in:
- **README.md**: Contributors section
- **Release Notes**: Major contribution acknowledgments
- **Hall of Fame**: Top contributors showcase

## 🎯 Areas for Contribution

We especially welcome contributions in:

### **High Priority**
- **Gap Detection Algorithms**: Improve accuracy and reduce false signals
- **Risk Management**: Enhanced position sizing and drawdown control
- **News Filter**: Better economic calendar integration
- **Performance Optimization**: Reduce resource usage and improve speed

### **Medium Priority**
- **Multi-Timeframe Analysis**: Cross-timeframe confirmation
- **Machine Learning**: Adaptive parameter optimization
- **Backtesting Tools**: Enhanced testing utilities
- **Documentation**: Tutorials and examples

### **Low Priority**
- **UI Improvements**: Better parameter organization
- **Logging**: Enhanced debugging and monitoring
- **Code Refactoring**: Improve code structure and maintainability

## 📚 Resources

### **Learning Resources**
- [MQL5 Documentation](https://www.mql5.com/en/docs)
- [MetaTrader 5 Help](https://www.metatrader5.com/en/help)
- [Git Workflow Guide](https://www.atlassian.com/git/tutorials/comparing-workflows/gitflow-workflow)

### **Development Tools**
- [MetaEditor](https://www.metatrader5.com/en/automated-trading/metaeditor) - Official IDE
- [Visual Studio Code](https://code.visualstudio.com/) - Alternative editor
- [Git](https://git-scm.com/) - Version control

## 🙏 Thank You

Thank you for contributing to Gap Reversion Pro EA! Your efforts help make this project better for the entire trading community.

---

**Questions?** Feel free to reach out through any of our communication channels. We're here to help! 🚀

*Happy Coding and Happy Trading! 📈*