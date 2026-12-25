class Solution {
    func longestCommonPrefix(_ strs: [String]) -> String {

        if strs.isEmpty {
            return ""
        }

        let first = Array(strs[0])

        var result = ""

        for i in 0..<first.count {
            for str in strs {
                let chars = Array(str)

                if i >= chars.count || chars[i] != first[i] {
                    return result
                }
            }

            result.append(first[i])
        }

        return result
    }
}