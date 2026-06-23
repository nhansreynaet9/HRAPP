//
//  AiAsistant.swift
//  test
//
//  Created by Sreynaet.NHAN on 25/5/26.
//

import SwiftUI

struct AdminAIAssistantView: View {

    @State private var question  = ""
    @State private var messages: [(role: String, text: String)] = []
    @State private var isLoading = false

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {

                ScrollViewReader { proxy in
                    ScrollView {
                        LazyVStack(spacing: 12) {
                            if messages.isEmpty {
                                VStack(spacing: 12) {
                                    Image(systemName: "brain.head.profile")
                                        .font(.system(size: 52))
                                        .foregroundColor(.blue.opacity(0.6))
                                    Text("Ask me anything")
                                        .font(.system(size: 18, weight: .semibold, design: .rounded))
                                    Text("I can help with HR, attendance, and business questions.")
                                        .font(.system(.subheadline, design: .rounded))
                                        .foregroundColor(.secondary)
                                        .multilineTextAlignment(.center)
                                        .padding(.horizontal, 32)
                                }
                                .padding(.top, 60)
                            }

                            ForEach(Array(messages.enumerated()), id: \.offset) { index, msg in
                                ChatBubble(role: msg.role, text: msg.text)
                                    .id(index)
                            }

                            if isLoading {
                                HStack {
                                    ProgressView()
                                        .padding(12)
                                        .background(Color(.systemGray6))
                                        .clipShape(RoundedRectangle(cornerRadius: 16))
                                    Spacer()
                                }
                                .padding(.horizontal)
                                .id("loading")
                            }
                        }
                        .padding(.vertical, 16)
                    }
                    .onChange(of: messages.count) { count in
                        withAnimation {
                            proxy.scrollTo(count - 1, anchor: .bottom)
                        }
                    }
                }

                Divider()

                HStack(spacing: 12) {
                    TextField("Ask a question...", text: $question, axis: .vertical)
                        .font(.system(.body, design: .rounded))
                        .lineLimit(1...4)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 12)
                        .background(Color(.systemGray6))
                        .clipShape(RoundedRectangle(cornerRadius: 20))

                    Button(action: sendMessage) {
                        Image(systemName: "arrow.up.circle.fill")
                            .font(.system(size: 36))
                            .foregroundColor(question.isEmpty || isLoading ? .gray : .blue)
                    }
                    .disabled(question.isEmpty || isLoading)
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 12)
                .background(Color(.systemBackground))
            }
            .navigationTitle("AI Assistant")
            .navigationBarTitleDisplayMode(.inline)
        }
    }

    private func sendMessage() {
        let q = question.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !q.isEmpty else { return }

        messages.append((role: "user", text: q))
        question  = ""
        isLoading = true

        Task { @MainActor in
            do {
                let answer = try await AdminService.shared.askAssistant(question: q)
                messages.append((role: "assistant", text: answer))
            } catch {
                messages.append((role: "assistant", text: "❌ \(error.localizedDescription)"))
            }
            isLoading = false
        }
    }
}

struct ChatBubble: View {
    let role: String
    let text: String

    var isUser: Bool { role == "user" }

    var body: some View {
        HStack {
            if isUser { Spacer() }
            Text(text)
                .font(.system(.body, design: .rounded))
                .padding(.horizontal, 16)
                .padding(.vertical, 12)
                .background(isUser ? Color.blue : Color(.systemGray6))
                .foregroundColor(isUser ? .white : .primary)
                .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
                .frame(maxWidth: 280, alignment: isUser ? .trailing : .leading)
            if !isUser { Spacer() }
        }
        .padding(.horizontal, 16)
    }
}

#Preview { AdminAIAssistantView() }
