class Solution {
    func validPalindrome(_ s: String) -> Bool {

        let arr = Array(s)
        var i = 0
        var j = arr.count - 1

        while i < j {

            if arr[i] != arr[j] {
                return check(arr, i + 1, j) || check(arr, i, j - 1)
            }

            i += 1
            j -= 1
        }

        return true
    }

    func check(_ arr: [Character], _ i: Int, _ j: Int) -> Bool {

        var left = i
        var right = j

        while left < right {
            if arr[left] != arr[right] {
                return false
            }

            left += 1
            right -= 1
        }

        return true
    }
}