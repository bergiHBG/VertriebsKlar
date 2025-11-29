import Foundation

struct Answer: Codable {
    let intent: String
    let answer: String
    
    static func loadAll(fromFile fileName: String = "answers", withExtension ext: String = "json", bundle: Bundle = .main) -> [Answer] {
        let url = bundle.url(forResource: fileName, withExtension: ext)!
        
        let data = try! Data(contentsOf: url)
        let decoder = JSONDecoder()
        
        return try! decoder.decode([Answer].self, from: data)
    }
}
