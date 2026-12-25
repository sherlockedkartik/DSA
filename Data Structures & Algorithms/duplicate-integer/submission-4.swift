class Solution {
    func hasDuplicate(_ nums: [Int]) -> Bool {
        let numsorted = nums.sorted()
        let n = numsorted.count
        var i = 0

        while i<n-1 {
            if(numsorted[i]==numsorted[i+1]){
                return true
            }
             i+=1
        }
        return false

    }
}
