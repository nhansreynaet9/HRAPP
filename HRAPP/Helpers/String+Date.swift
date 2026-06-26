import Foundation

extension String {

    func formattedAttendanceTime() -> String {
        let formatter = ISO8601DateFormatter()
        formatter.formatOptions = [
            .withInternetDateTime,
            .withFractionalSeconds
        ]
        return formatter.date(from: self)?
            .formatted(
                date: .omitted,
                time: .shortened
            )
        ?? "--:--"
    }

    func formattedAttendanceDate() -> String {
        let formatter = ISO8601DateFormatter()
        formatter.formatOptions = [.withInternetDateTime, .withFractionalSeconds]
        guard let date = formatter.date(from: self) else { return self }
        let display = DateFormatter()
        display.dateFormat = "EEE, dd MMM yyyy"
        return display.string(from: date)
    }
}
