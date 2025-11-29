import NaturalLanguage

class TaggerUtil {
    private static let answers: [Answer] = Answer.loadAll()
    
    public static func getAnswer(text: String) -> String {
        var answer: String = "Ich kann leider keine passende Antwort zu dieser Frage finden."
        
        let url = Bundle.main.url(forResource: "FinanceDomainGazetteer", withExtension: "mlmodelc")!

        let gazetteer = try! NLGazetteer(contentsOf: url)
        let scheme = NLTagScheme(rawValue: "FinanceDomainGazetteer")
        let options: NLTagger.Options = [.omitPunctuation, .omitWhitespace]
        
        let tagger = NLTagger(tagSchemes: [scheme])
        tagger.setLanguage(.german, range: text.startIndex..<text.endIndex)
        tagger.string = text
        tagger.setGazetteers([gazetteer], for: scheme)

        tagger.enumerateTags(in: text.startIndex..<text.endIndex, unit: .word, scheme: scheme, options: options) { tag, tokenRange in
            if let tag = tag {
                print("\(text[tokenRange]): \(tag.rawValue)")
                for element in answers {
                    if element.intent == tag.rawValue {
                        answer = element.answer
                    }
                }
            }
            return true
        }
        
        return answer
    }
}
