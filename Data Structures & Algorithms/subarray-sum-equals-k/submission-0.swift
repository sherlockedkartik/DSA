class Solution {
    func subarraySum(_ nums: [Int], _ k: Int) -> Int {

        var map = [Int: Int]()
        map[0] = 1

        var sum = 0
        var count = 0

        for num in nums {
            sum += num

            let remaining = sum - k

            if let freq = map[remaining] {
                count += freq
            }

            map[sum, default: 0] += 1
        }

        return count
    }
}