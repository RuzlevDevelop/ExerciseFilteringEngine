
import Foundation
extension String {

    func containsIgnoringYo(_ other: String) -> Bool {
        func normalize(_ s: String) -> String {
            s
                .replacingOccurrences(of: "ё", with: "е")
                .replacingOccurrences(of: "Ё", with: "Е")
                .lowercased()
        }
        return normalize(self).contains(normalize(other))
    }
}

