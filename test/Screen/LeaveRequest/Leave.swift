import SwiftUI

struct Leave: View {
    @State private var leaveType = "Sick Leave"
    @State private var startDate = Date()
    @State private var endDate = Date()
    @State private var reason = ""
    
    let leaveTypes = [
        ("Sick", "thermometer.medium", Color.orange),
        ("Annual", "sun.max.fill", Color.blue),
        ("Casual", "person.fill", Color.green),
        ("Other", "ellipsis.circle.fill", Color.gray)
    ]
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color(.systemGroupedBackground).ignoresSafeArea()
                
                ScrollView(showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 25) {
                        
               
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Select Leave Type")
                                .font(.headline)
                                .padding(.horizontal, 5)
                            
                            ScrollView(.horizontal, showsIndicators: false) {
                                HStack(spacing: 12) {
                                    ForEach(leaveTypes, id: \.0) { type, icon, color in
                                        TypeButton(
                                            label: type,
                                            icon: icon,
                                            color: color,
                                            isSelected: leaveType == type
                                        ) {
                                            leaveType = type
                                        }
                                    }
                                }
                                .padding(.horizontal, 5)
                            }
                        }
                        
      
                        VStack(spacing: 0) {
                            DatePickerRow(title: "Start Date", date: $startDate)
                            Divider().padding(.leading, 55)
                            DatePickerRow(title: "End Date", date: $endDate)
                        }
                        .background(Color.white)
                        .cornerRadius(20)
                        
                    
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Reason")
                                .font(.headline)
                                .padding(.horizontal, 5)
                            
                            TextField("Briefly explain your leave...", text: $reason, axis: .vertical)
                                .lineLimit(4, reservesSpace: true)
                                .padding()
                                .background(Color.white)
                                .cornerRadius(20)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 20)
                                        .stroke(Color.black.opacity(0.05), lineWidth: 1)
                                )
                        }
                        
                        // 4. SUBMIT BUTTON
                        Button(action: { print("Request Sent") }) {
                            Text("Submit Request")
                                .font(.headline)
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 18)
                                .background(Color.blue.gradient)
                                .cornerRadius(20)
                                .shadow(color: .blue.opacity(0.3), radius: 10, x: 0, y: 5)
                        }
                        .padding(.top, 10)
                        
                        Spacer(minLength: 50)
                    }
                    .padding()
                }
            }
            .navigationTitle("New Request")
        }
    }
}

// MARK: - Supporting Components

struct TypeButton: View {
    let label: String
    let icon: String
    let color: Color
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            VStack(spacing: 10) {
                Image(systemName: icon)
                    .font(.title2)
                Text(label)
                    .font(.caption)
                    .fontWeight(.bold)
            }
            .frame(width: 85, height: 85)
            .background(isSelected ? color : Color.white)
            .foregroundColor(isSelected ? .white : .primary)
            .cornerRadius(20)
            .shadow(color: .black.opacity(isSelected ? 0.15 : 0.02), radius: 8, x: 0, y: 4)
        }
    }
}

struct DatePickerRow: View {
    let title: String
    @Binding var date: Date
    
    var body: some View {
        HStack {
            Image(systemName: "calendar")
                .foregroundColor(.blue)
                .frame(width: 30)
            
            Text(title)
                .fontWeight(.medium)
            
            Spacer()
            
            DatePicker("", selection: $date, displayedComponents: .date)
                .labelsHidden()
        }
        .padding()
    }
}
