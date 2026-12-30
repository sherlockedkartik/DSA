class Solution {
    func longestConsecutive(_ nums: [Int]) -> Int {

        let numSet = Set(nums)
        var longest = 0

        for num in numSet {

            // Check if this number starts a sequence
            if !numSet.contains(num - 1) {

                var currentNum = num
                var count = 1

                while numSet.contains(currentNum + 1) {
                    currentNum += 1
                    count += 1
                }

                longest = max(longest, count)
            }
        }

        return longest
    }
}