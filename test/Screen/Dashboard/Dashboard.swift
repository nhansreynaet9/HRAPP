import SwiftUI

struct Dashboard: View {
    @StateObject private var viewModel = AttendanceViewModel()
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    
                    let currentStats = makeStats(from: viewModel.records)
                    
                    LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 15) {
                        StatCard(title: "Present", value: "\(currentStats.present)", icon: "checkmark.circle.fill", color: .green)
                        StatCard(title: "Absent", value: "\(currentStats.absent)", icon: "xmark.circle.fill", color: .red)
                        StatCard(title: "Late", value: "\(currentStats.late)", icon: "clock.fill", color: .orange)
                        StatCard(title: "Rate", value: currentStats.rate, icon: "chart.line.uptrend.xyaxis", color: .blue)
                    }
                    .padding(.horizontal)

                   
                    VStack(alignment: .leading) {
                        Text("Recent Activity")
                            .font(.headline)
                            .padding(.horizontal)
                        
                        if viewModel.records.isEmpty {
                            Text("No records found")
                                .foregroundColor(.secondary)
                                .padding()
                        } else {
                            VStack(spacing: 0) {
                                ForEach(viewModel.records.prefix(10)) { record in
                                    ActivityRow(
                                        name: "Attendance",
                                        time: formatDisplayDate(record),
                                        status: record.status,
                                        color: colorForStatus(record.status)
                                    )
                                    if record.id != viewModel.records.prefix(10).last?.id { Divider() }
                                }
                            }
                            .background(Color.white)
                            .cornerRadius(15)
                            .padding(.horizontal)
                        }
                            
                        
                    }
                }
                .padding(.vertical)
                
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Dashboard")
            .onAppear { viewModel.fetchHistory() }
            .refreshable { viewModel.fetchHistory() }
        }
       
        
    }
    
  
    private func formatDisplayDate(_ record: AttendanceRecord) -> String {
        let rawDate = record.punchInTime ?? record.createdAt ?? record.date ?? ""
        if rawDate.isEmpty { return "N/A" }
        
        let isoFormatter = ISO8601DateFormatter()
        isoFormatter.formatOptions = [.withInternetDateTime, .withFractionalSeconds]
        
        if let date = isoFormatter.date(from: rawDate) {
            return date.formatted(date: .abbreviated, time: .shortened)
        }
        return rawDate
    }

    private func makeStats(from records: [AttendanceRecord]) -> AttendanceStats {
        let present = records.filter { $0.status.lowercased() == "present" }.count
        let absent = records.filter { $0.status.lowercased() == "absent" }.count
        let late = records.filter { $0.status.lowercased() == "late" }.count
        let total = records.count
        let percentage = total > 0 ? Int(round((Double(present) / Double(total)) * 100.0)) : 0
        return AttendanceStats(present: present, absent: absent, late: late, rate: "\(percentage)%")
    }

    private func colorForStatus(_ status: String) -> Color {
        switch status.lowercased() {
            case "present": return .green
            case "late": return .orange
            case "absent": return .red
            default: return .gray
        }
    }
}

struct AttendanceStats {
    let present: Int; let absent: Int; let late: Int; let rate: String
}
#Preview {
    Dashboard()
}
