class Solution {
    func topKFrequent(_ nums: [Int], _ k: Int) -> [Int] {

        var frequency: [Int: Int] = [:]

        // Step 1: Count frequency
        for num in nums {
            frequency[num, default: 0] += 1
        }

        // Step 2: Sort by frequency
        let sorted = frequency.sorted {
            $0.value > $1.value
        }

        // Step 3: Get top K elements
        let result = sorted.prefix(k).map {
            $0.key
        }

        return result
    }
}