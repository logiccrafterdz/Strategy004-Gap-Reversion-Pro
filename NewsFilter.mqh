//+------------------------------------------------------------------+
//|                                                   NewsFilter.mqh |
//|                                  Copyright 2024, MetaQuotes Ltd. |
//|                                             https://www.mql5.com |
//+------------------------------------------------------------------+
#property copyright "Copyright 2024, MetaQuotes Ltd."
#property link      "https://www.mql5.com"

//+------------------------------------------------------------------+
//| News Filter Class                                                |
//+------------------------------------------------------------------+
class CNewsFilter {
private:
    struct NewsEvent {
        datetime time;
        string   currency;
        string   event;
        int      impact;  // 1=Low, 2=Medium, 3=High
    };
    
    NewsEvent newsEvents[];
    int       newsCount;
    bool      newsDataLoaded;
    
public:
    CNewsFilter();
    ~CNewsFilter();
    
    bool LoadNewsData();
    bool IsHighImpactNewsNear(string symbol, int hoursAhead = 2);
    bool IsNewsTime(datetime checkTime, string symbol, int hoursBuffer = 2);
    void UpdateNewsData();
    
private:
    string GetBaseCurrency(string symbol);
    string GetQuoteCurrency(string symbol);
    bool   IsSymbolAffected(string symbol, string newsCurrency);
};

//+------------------------------------------------------------------+
//| Constructor                                                      |
//+------------------------------------------------------------------+
CNewsFilter::CNewsFilter() {
    newsCount = 0;
    newsDataLoaded = false;
    ArrayResize(newsEvents, 100); // Initial size
}

//+------------------------------------------------------------------+
//| Destructor                                                       |
//+------------------------------------------------------------------+
CNewsFilter::~CNewsFilter() {
    ArrayFree(newsEvents);
}

//+------------------------------------------------------------------+
//| Load news data (simplified implementation)                      |
//+------------------------------------------------------------------+
bool CNewsFilter::LoadNewsData() {
    // In a real implementation, this would load from:
    // 1. Economic calendar API
    // 2. News feed
    // 3. Cached news data file
    
    // For demonstration, we'll create some sample high-impact events
    newsCount = 0;
    
    // Sample news events (in real implementation, load from external source)
    MqlDateTime dt;
    TimeToStruct(TimeCurrent(), dt);
    
    // Add some common high-impact news times
    // NFP (First Friday of month at 8:30 EST)
    if(dt.day_of_week == 5 && dt.day <= 7) {
        dt.hour = 13; // 8:30 EST = 13:30 GMT
        dt.min = 30;
        dt.sec = 0;
        
        newsEvents[newsCount].time = StructToTime(dt);
        newsEvents[newsCount].currency = "USD";
        newsEvents[newsCount].event = "Non-Farm Payrolls";
        newsEvents[newsCount].impact = 3; // High impact
        newsCount++;
    }
    
    // FOMC meetings (typically 2:00 PM EST on meeting days)
    // This is a simplified check - in reality, you'd have a calendar
    if(dt.day_of_week == 3) { // Wednesday
        dt.hour = 19; // 2:00 PM EST = 19:00 GMT
        dt.min = 0;
        dt.sec = 0;
        
        newsEvents[newsCount].time = StructToTime(dt);
        newsEvents[newsCount].currency = "USD";
        newsEvents[newsCount].event = "FOMC Rate Decision";
        newsEvents[newsCount].impact = 3; // High impact
        newsCount++;
    }
    
    // ECB meetings (typically 12:45 GMT on meeting days)
    if(dt.day_of_week == 4) { // Thursday
        dt.hour = 12;
        dt.min = 45;
        dt.sec = 0;
        
        newsEvents[newsCount].time = StructToTime(dt);
        newsEvents[newsCount].currency = "EUR";
        newsEvents[newsCount].event = "ECB Rate Decision";
        newsEvents[newsCount].impact = 3; // High impact
        newsCount++;
    }
    
    newsDataLoaded = true;
    return true;
}

//+------------------------------------------------------------------+
//| Check if high-impact news is near                              |
//+------------------------------------------------------------------+
bool CNewsFilter::IsHighImpactNewsNear(string symbol, int hoursAhead = 2) {
    if(!newsDataLoaded) {
        LoadNewsData();
    }
    
    datetime currentTime = TimeCurrent();
    datetime checkUntil = currentTime + hoursAhead * 3600;
    
    for(int i = 0; i < newsCount; i++) {
        // Check if news is within the time window
        if(newsEvents[i].time >= currentTime && newsEvents[i].time <= checkUntil) {
            // Check if news affects this symbol
            if(IsSymbolAffected(symbol, newsEvents[i].currency)) {
                // Check if it's high impact
                if(newsEvents[i].impact >= 3) {
                    Print("High-impact news detected: ", newsEvents[i].event, 
                          " at ", TimeToString(newsEvents[i].time));
                    return true;
                }
            }
        }
    }
    
    return false;
}

//+------------------------------------------------------------------+
//| Check if specific time has news                                 |
//+------------------------------------------------------------------+
bool CNewsFilter::IsNewsTime(datetime checkTime, string symbol, int hoursBuffer = 2) {
    if(!newsDataLoaded) {
        LoadNewsData();
    }
    
    datetime bufferStart = checkTime - hoursBuffer * 3600;
    datetime bufferEnd = checkTime + hoursBuffer * 3600;
    
    for(int i = 0; i < newsCount; i++) {
        if(newsEvents[i].time >= bufferStart && newsEvents[i].time <= bufferEnd) {
            if(IsSymbolAffected(symbol, newsEvents[i].currency)) {
                if(newsEvents[i].impact >= 3) {
                    return true;
                }
            }
        }
    }
    
    return false;
}

//+------------------------------------------------------------------+
//| Update news data                                                |
//+------------------------------------------------------------------+
void CNewsFilter::UpdateNewsData() {
    // Reload news data
    LoadNewsData();
}

//+------------------------------------------------------------------+
//| Get base currency from symbol                                   |
//+------------------------------------------------------------------+
string CNewsFilter::GetBaseCurrency(string symbol) {
    if(StringLen(symbol) >= 6) {
        return StringSubstr(symbol, 0, 3);
    }
    return "";
}

//+------------------------------------------------------------------+
//| Get quote currency from symbol                                  |
//+------------------------------------------------------------------+
string CNewsFilter::GetQuoteCurrency(string symbol) {
    if(StringLen(symbol) >= 6) {
        return StringSubstr(symbol, 3, 3);
    }
    return "";
}

//+------------------------------------------------------------------+
//| Check if symbol is affected by news currency                   |
//+------------------------------------------------------------------+
bool CNewsFilter::IsSymbolAffected(string symbol, string newsCurrency) {
    string baseCurrency = GetBaseCurrency(symbol);
    string quoteCurrency = GetQuoteCurrency(symbol);
    
    // Check if news currency matches either base or quote currency
    if(baseCurrency == newsCurrency || quoteCurrency == newsCurrency) {
        return true;
    }
    
    // Special cases for indices and commodities
    if(newsCurrency == "USD") {
        // USD news affects most symbols
        if(StringFind(symbol, "USD") >= 0) return true;
        if(StringFind(symbol, "US") >= 0) return true;  // US30, US500, etc.
        if(StringFind(symbol, "XAU") >= 0) return true; // Gold
        if(StringFind(symbol, "WTI") >= 0) return true; // Oil
    }
    
    return false;
}

//+------------------------------------------------------------------+