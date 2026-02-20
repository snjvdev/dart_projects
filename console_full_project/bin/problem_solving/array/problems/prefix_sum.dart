void main() {
  print(Solution().findSumOfSubArrayWithPrefixSum([3, 1, 4, 1, 5, 9], 2, 4));
  //* DRY RUN

  //PrefixArray : [3,4,8,9,14,23]
  // 8, 14
  // formula here : arr[right] - arr[left-1];
  // 14 - 4 = 10
  // ans :10,
}

class Solution {
  int findSumOfSubArray(List<int> nums, int left, int right) {
    int ans = 0;

    for (int i = left; i < right; i++) {
      ans += nums[i];
    }

    return ans;
  }

  int findSumOfArrayFrom0toGivenNumber(List<int> nums, int find) {
    List<int> addedArray = computeArraySumValues(nums);

    return addedArray[find];
  }

  List<int> computeArraySumValues(List<int> nums) {
    List<int> ans = [];
    for (int i = 0; i < nums.length - 1; i++) {
      ans.add(nums[i] + nums[i + 1]);
    }
    return ans;
  }


List<int> prefixSum(List<int> nums){
  List<int> ans = List.filled(nums.length, 0);
  ans[0] = nums[0];

  for(int i = 1; i<nums.length; i++){
    ans[i] = ans[i-1]+nums[i];
    // ans.add(nums[i-1]+nums[i]);
  }

  return ans;

}
  int findSumOfSubArrayWithPrefixSum(List<int> nums, int left, int right) {
    List<int> addedArray = prefixSum(nums);

    return addedArray[right] - addedArray[left - 1];
  }
}
