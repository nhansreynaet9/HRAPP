import SwiftUI

struct Home: View {
    @StateObject private var viewModel = AttendanceViewModel()
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color(.systemGroupedBackground).ignoresSafeArea()
                
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 25) {
                    
                        VStack(spacing: 10) {
                            Text(Date().formatted(date: .omitted, time: .shortened))
                                .font(.system(size: 42, weight: .bold, design: .rounded))
                            Text(Date().formatted(date: .complete, time: .omitted))
                                .font(.subheadline).foregroundColor(.secondary)
                        }
                        .padding(.top, 20)
                        
           
                        HStack(spacing: 20) {
                            PunchButton(title: "Punch In", icon: "arrow.right.to.line.compact", color: .green, isLoading: viewModel.isLoading) {
                                viewModel.punchAction(isPunchIn: true)
                            }
                            PunchButton(title: "Punch Out", icon: "arrow.left.to.line.compact", color: .orange, isLoading: viewModel.isLoading) {
                                viewModel.punchAction(isPunchIn: false)
                            }
                        }
                        .padding(.horizontal)
                        
                   
                        VStack(alignment: .leading, spacing: 15) {
                            Text("My Activity").font(.headline).padding(.horizontal, 5)
                            VStack(spacing: 0) {
                                if viewModel.records.isEmpty {
                                    Text("No records today").foregroundColor(.secondary).padding(.vertical, 30)
                                } else {
                                    ForEach(viewModel.records.prefix(5)) { record in
                                        ActivityRow(
                                            name: "You",
                                            time: formatTime(record.punchInTime ?? record.createdAt ?? ""),
                                            status: record.status.uppercased(),
                                            color: record.status.lowercased() == "present" ? .green : .orange
                                        )
                                    }
                                }
                            }
                            .background(Color.white).cornerRadius(24)
                        }
                        .padding(.horizontal)
                    }
                }
            }
            .navigationTitle("Home")
            .onAppear { viewModel.fetchHistory() }
            .alert("Attendance", isPresented: Binding(
                get: { viewModel.alertMessage != nil },
                set: { _ in viewModel.alertMessage = nil }
            )) {
                Button("OK", role: .cancel) { }
            } message: {
                Text(viewModel.alertMessage ?? "")
            }
        }
    }
    
    private func formatTime(_ dateString: String) -> String {
        let f = ISO8601DateFormatter()
        f.formatOptions = [.withInternetDateTime, .withFractionalSeconds]
        return f.date(from: dateString)?.formatted(date: .omitted, time: .shortened) ?? "--:--"
    }
}
