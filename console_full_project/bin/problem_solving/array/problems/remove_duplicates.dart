void main() {
  print(Solution().removeDuplicates([0, 0, 1, 1, 1, 2, 2, 3, 3, 4]));
}

class Solution {
  List<int> ans = [];

  int removeDuplicates(List<int> nums) {
    int k = 0;

    int n = nums.length;

    for (int i = 0; i < n; i++) {
      for (int j = 0; j < n; j++) {}
    }

    return k;
  }
}


// need to remove the duplicactes from an array for 
//I/P: [[0,0,1,1,1,2,2,3,3,4]] -> k = 5,  duplicates here are ([0,1,2,3,4]). Input is in ascending Order, means -> need to use an Two Pointer Array Algorithm.
// O/P : 5, [0,1,2,3,4,_,_,_,_,_] 