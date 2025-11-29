import Foundation

protocol RecipeManagerDelegate{
    func didUpdateRecipe(_ recipeManager: RecipeManager, recipe: [RecipeModel])
    func didFailedWithError(error: Error)
}

struct RecipeManager {
    let recipeURL = "https://api.spoonacular.com/recipes/complexSearch?apiKey=b359737da6c74eb6ba76af1bc6b04207"
    
    var delegate: RecipeManagerDelegate?
    
    func fetchRecipe(recipeName: String) {
        let urlString = "\(recipeURL)&query=\(recipeName)"
        performRequest(with: urlString)
    }
    
    func performRequest(with urlString: String) {
        //1. Create a URL
        
        if let url = URL(string: urlString) {
            let session = URLSession(configuration: .default)
            let task = session.dataTask(with: url) { data, response, error in
                if error != nil{
                    print(error!)
                    return
                }
                
                if let safeData = data {
                    if let recipe = self.parseJSON(with: safeData) {
                        self.delegate?.didUpdateRecipe(self, recipe: recipe)
                    }
                }
                
            }
            
            task.resume()
        }
    }
    
    func parseJSON(with recipeData: Data) -> [RecipeModel]? {
        let decoder = JSONDecoder()
        do {
            let decoderData = try decoder.decode(RecipeData.self, from: recipeData)
            let recipeModel = decoderData.results.map { recipe in
                RecipeModel(title: recipe.title, id: recipe.id, imageUrl: recipe.image)
            }
            return recipeModel
        } catch {
            print(error)
            return nil
        }
    }
}
