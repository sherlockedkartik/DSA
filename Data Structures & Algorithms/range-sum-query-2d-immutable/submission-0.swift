
class NumMatrix {

    private var prefix: [[Int]]

    init(_ matrix: [[Int]]) {

        let rows = matrix.count
        let cols = matrix[0].count

        prefix = Array(
            repeating: Array(repeating: 0, count: cols + 1),
            count: rows + 1
        )

        // Build 2D prefix sum
        for i in 1...rows {
            for j in 1...cols {

                prefix[i][j] =
                    matrix[i - 1][j - 1]
                    + prefix[i - 1][j]
                    + prefix[i][j - 1]
                    - prefix[i - 1][j - 1]
            }
        }
    }

    func sumRegion(
        _ row1: Int,
        _ col1: Int,
        _ row2: Int,
        _ col2: Int
    ) -> Int {

        return prefix[row2 + 1][col2 + 1]
             - prefix[row1][col2 + 1]
             - prefix[row2 + 1][col1]
             + prefix[row1][col1]
    }
}
