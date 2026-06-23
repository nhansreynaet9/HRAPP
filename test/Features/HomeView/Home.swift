import SwiftUI

struct Home: View {
    @StateObject private var viewModel = AttendanceViewModel()
    
    var body: some View {
        NavigationStack {
            ZStack {
             
                LinearGradient(
                    colors: [Color(.systemGroupedBackground), Color(.systemBackground)],
                    startPoint: .top,
                    endPoint: .bottom
                )
                .ignoresSafeArea()
                
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 32) {
                        
                        VStack(spacing: 6) {
                            Text(Date().formatted(date: .omitted, time: .shortened))
                                .font(.system(size: 48, weight: .black, design: .rounded))
                                .tracking(-0.5)
                                .foregroundStyle(.primary)
                            
                            Text(Date().formatted(date: .complete, time: .omitted))
                                .font(.footnote)
                                .fontWeight(.semibold)
                                .textCase(.uppercase)
                                .tracking(1.5)
                                .foregroundStyle(.secondary)
                        }
                        .padding(.top, 28)
                        
                 
                        HStack(spacing: 16) {
                            PremiumPunchButton(
                                title: "Punch In",
                                icon: "arrow.right.to.line.compact",
                                colors: [.Theme.punchInStart, .Theme.punchInEnd],
                                isLoading: viewModel.isLoading
                            ) {
                                viewModel.punchAction(isPunchIn: true)
                            }
                            
                            PremiumPunchButton(
                                title: "Punch Out",
                                icon: "arrow.left.to.line.compact",
                                colors: [.Theme.punchOutStart, .Theme.punchOutEnd],
                                isLoading: viewModel.isLoading
                            ) {
                                viewModel.punchAction(isPunchIn: false)
                            }
                        }
                        .padding(.horizontal, 20)
                            
                            
                     
                        
                        // MARK: - Activity Section
                        VStack(alignment: .leading, spacing: 16) {
                            HStack(alignment: .lastTextBaseline) {
                                Text("My Activity")
                                    .font(.system(.title3, design: .rounded))
                                    .fontWeight(.bold)
                                    .foregroundStyle(.primary)
                                
                                Spacer()
                                
                                Text("Recent logs")
                                    .font(.caption)
                                    .fontWeight(.medium)
                                    .foregroundStyle(.secondary)
                            }
                            .padding(.horizontal, 4)
                            
                            // Glassmorphic / Card Container
                            VStack(spacing: 0) {
                                if viewModel.records.isEmpty {
                                    VStack(spacing: 12) {
                                        Image(systemName: "square.dashed")
                                            .font(.system(size: 32, weight: .light))
                                            .foregroundStyle(.secondary)
                                        Text("No records today")
                                            .font(.callout)
                                            .fontWeight(.medium)
                                            .foregroundStyle(.secondary)
                                    }
                                    .frame(maxWidth: .infinity)
                                    .padding(.vertical, 44)
                                } else {
                                    ForEach(Array(viewModel.records.prefix(5).enumerated()), id: \.element.id) { index, record in
                                        let isPresent = record.status.lowercased() == "present"
                                        
                                        ActivityRow(
                                            name: "You",
                                            time: formatTime(record.punchInTime ?? record.createdAt ?? ""),
                                            status: record.status.uppercased(),
                                            color: isPresent ? .green : .orange
                                        )
                                        .padding(.vertical, 14)
                                        .padding(.horizontal, 20)
                                        
                                        if index < min(viewModel.records.prefix(5).count - 1, 4) {
                                            Divider()
                                                .padding(.leading, 20)
                                        }
                                    }
                                }
                            }
                            .background(Color(.secondarySystemGroupedBackground))
                            .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
                            .shadow(color: Color.black.opacity(0.04), radius: 12, x: 0, y: 6)
                        }
                        .padding(.horizontal, 20)
                    }
                }
            }
            .navigationTitle("Home")
            .navigationBarTitleDisplayMode(.inline)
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

// MARK: - Premium UI Components

struct PremiumPunchButton: View {
    let title: String
    let icon: String
    let colors: [Color]
    let isLoading: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: {
            // Native haptic feedback trigger on tap
            UIImpactFeedbackGenerator(style: .medium).impactOccurred()
            action()
        }) {
            HStack(spacing: 12) {
                if isLoading {
                    ProgressView()
                        .tint(.white)
                        .scaleEffect(0.9)
                } else {
                    Image(systemName: icon)
                        .font(.system(size: 16, weight: .bold))
                }
                
                Text(title)
                    .font(.system(.body, design: .rounded))
                    .fontWeight(.bold)
                    .tracking(0.2)
            }
            .foregroundColor(.white)
            .frame(maxWidth: .infinity)
            .frame(height: 56)
            .background(
                RoundedRectangle(cornerRadius: 18, style: .continuous)
                    .fill(LinearGradient(colors: colors, startPoint: .topLeading, endPoint: .bottomTrailing))
            )
            .shadow(color: colors[0].opacity(0.35), radius: 12, x: 0, y: 6)
        }
        .buttonStyle(ScaleInteractiveStyle())
        .disabled(isLoading)
    }
}


struct ScaleInteractiveStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? 0.95 : 1.0)
            .opacity(configuration.isPressed ? 0.9 : 1.0)
            .animation(.spring(response: 0.25, dampingFraction: 0.6, blendDuration: 0), value: configuration.isPressed)
    }
}



#Preview{
    Home()
}
