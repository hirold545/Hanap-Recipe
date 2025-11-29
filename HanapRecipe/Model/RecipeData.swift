import Foundation

struct RecipeData: Codable {
    let results : [Recipe]
}

struct Recipe: Codable {
    let title: String
    let id: Int
    let image: String
}
