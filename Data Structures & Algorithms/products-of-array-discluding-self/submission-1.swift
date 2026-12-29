class Solution {
    func productExceptSelf(_ nums: [Int]) -> [Int] {

        var result = Array(repeating: 1, count: nums.count)

        var prefix = 1

        // Step 1: Calculate prefix products
        for i in 0..<nums.count {
            result[i] = prefix
            prefix *= nums[i]
        }

        var suffix = 1

        // Step 2: Calculate suffix products
        for i in (0..<nums.count).reversed() {
            result[i] *= suffix
            suffix *= nums[i]
        }

        return result
    }
}