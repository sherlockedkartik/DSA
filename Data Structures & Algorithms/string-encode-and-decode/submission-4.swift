class Solution {

    func encode(_ strs: [String]) -> String {
        var result = ""

        for str in strs {
            result += str + "*&^"
        }

        return result
    }

    func decode(_ str: String) -> [String] {

        if str.isEmpty {
            return []
        }

        var result = str.components(separatedBy: "*&^")
        result.removeLast()

        return result
    }
}