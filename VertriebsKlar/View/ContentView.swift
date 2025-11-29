import SwiftUI

struct ContentView: View {
    @State private var titleIsVisible: Bool = true
    @State private var questionAndAnswers: [(question: String, answer: String)] = []
    
    var body: some View {
        VStack {
            if (titleIsVisible) {
                Text("Wie kann ich helfen?")
                    .font(.title)
            }
            
            List(questionAndAnswers, id: \.question) { instance in
                PromptView(prompt: instance.question, NLText: instance.answer)
            }
            .scrollContentBackground(.hidden)
            
            QuestionInputView(questionAndAnswers: $questionAndAnswers, titleIsVisible: $titleIsVisible)
            .padding()
        }
        .padding()
    }
    
}

#Preview {
    ContentView()
}

