
class Solution {
    func isValidSudoku(_ board: [[Character]]) -> Bool {

        var rows = Array(repeating: Set<Character>(), count: 9)
        var cols = Array(repeating: Set<Character>(), count: 9)
        var boxes = Array(repeating: Set<Character>(), count: 9)

        for i in 0..<9 {
            for j in 0..<9 {

                let num = board[i][j]

                if num == "." {
                    continue
                }

                // Check row
                if rows[i].contains(num) {
                    return false
                }

                // Check column
                if cols[j].contains(num) {
                    return false
                }

                // Find 3x3 box index
                let boxIndex = (i / 3) * 3 + (j / 3)

                if boxes[boxIndex].contains(num) {
                    return false
                }

                // Insert number
                rows[i].insert(num)
                cols[j].insert(num)
                boxes[boxIndex].insert(num)
            }
        }

        return true
    }
}
