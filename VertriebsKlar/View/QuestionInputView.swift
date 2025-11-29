//
//  QuestionInputView.swift
//  VertriebsKlar
//
//  Created by Patrick Bergmann on 06.10.25.
//

import SwiftUI

struct QuestionInputView: View {
    @State private var textInput: String = ""
    @Binding var questionAndAnswers: [(question: String, answer: String)]
    @Binding var titleIsVisible: Bool
    @FocusState private var isFocused: Bool

    var body: some View {
        HStack(spacing: 8) {
            TextField("Schreibe eine Nachricht …", text: $textInput, axis: .vertical)
                .textFieldStyle(.roundedBorder)
                .submitLabel(.send)
                .onSubmit(send)
                .focused($isFocused)
                .frame(maxWidth: .infinity)

            Button(action: send) {
                Image(systemName: "arrow.up.circle.fill")
                    .font(.title2)
            }
            .buttonStyle(.borderedProminent)
            .labelStyle(.iconOnly)
            .padding(.trailing, 4)
            .disabled(textInput.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
        }
        .padding(.horizontal)
    }

    private func send() {
        let trimmed = textInput.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }

        questionAndAnswers.append((question: trimmed, answer: TaggerUtil.getAnswer(text: trimmed)))

        withAnimation {
            titleIsVisible = questionAndAnswers.isEmpty
        }

        textInput = ""
        isFocused = true // Cursor im Feld lassen
    }
}


#Preview {
    QuestionInputView(questionAndAnswers: .constant([(question: "String", answer: "String")]), titleIsVisible: .constant(false))
}
