import SwiftUI

struct PromptView: View {
    let prompt: String
    let NLText: String
    
    var body: some View {
        VStack(alignment: .leading) {
            Text(prompt)
                .bold()
            
            Text(NLText)
                .padding(.top)
        }
    }
}

#Preview {
    List {
        PromptView(prompt: "Dies ist eine Frage.", NLText: "Dies ist eine Anwort.")
        PromptView(prompt: "Dies ist eine lange Frage über mehrere Zeilen.", NLText: "Dies ist eine Anwort.")
        
    }
    .scrollContentBackground(.hidden) 
}
