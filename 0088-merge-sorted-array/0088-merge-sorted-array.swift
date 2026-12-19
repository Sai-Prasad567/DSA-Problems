class Solution {
    func merge(_ nums1: inout [Int], _ m: Int, _ nums2: [Int], _ n: Int) {
        var i = 0, j = 0
        let copyA = Array(nums1[0..<m])
        // print(copyA)
        while i<m && j<n {
            if copyA[i] <= nums2[j] {
                nums1[i+j] = copyA[i]
                i+=1
            }
            else {
                nums1[i+j] = nums2[j]
                j+=1
            }
        }
        while (i<m) {
            nums1[i+j] = copyA[i]
            i+=1
        }
        while (j<n) {
                nums1[i+j] = nums2[j]
                j+=1
                
        }
        print(nums1)
    }
}