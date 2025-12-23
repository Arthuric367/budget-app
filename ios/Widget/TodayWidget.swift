import WidgetKit
import SwiftUI

struct Provider: TimelineProvider {
    func placeholder(in context: Context) -> SimpleEntry {
        SimpleEntry(date: Date(), totalSpending: 0.0)
    }

    func getSnapshot(in context: Context, completion: @escaping (SimpleEntry) -> ()) {
        let entry = SimpleEntry(date: Date(), totalSpending: 154.20)
        completion(entry)
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<Entry>) -> ()) {
        // In a real app, fetch from shared local storage or Supabase
        let entry = SimpleEntry(date: Date(), totalSpending: 154.20)
        let timeline = Timeline(entries: [entry], policy: .atEnd)
        completion(timeline)
    }
}

struct SimpleEntry: TimelineEntry {
    let date: Date
    let totalSpending: Double
}

struct TodayWidgetEntryView : View {
    var entry: Provider.Entry

    var body: some View {
        VStack(alignment: .leading) {
            Text("Today's Spending")
                .font(.caption)
                .foregroundColor(.secondary)
            
            Text("HKD \(entry.totalSpending, specifier: "%.2f")")
                .font(.system(.title2, design: .rounded))
                .bold()
                .foregroundColor(.blue)
            
            Spacer()
            
            HStack {
                Image(systemName: "creditcard.fill")
                Text("Budget App")
            }
            .font(.system(size: 10))
            .foregroundColor(.secondary)
        }
        .padding()
    }
}

@main
struct TodayWidget: Widget {
    let kind: String = "TodayWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: Provider()) { entry in
            TodayWidgetEntryView(entry: entry)
        }
        .configurationDisplayName("Daily Budget")
        .description("Keep track of your spending throughout the day.")
        .supportedFamilies([.systemSmall])
    }
}
