## PREFIX SUM PROBLEMS.

1. Find sum from index L to R.
2. Find sum of Subarray many times.
3. Range sum Queries.


## sum from index L to R.

int totalFromGivenIndex(indexStart, indexEnd,  List<int> nums){
    int n = nums.length;
int sum = 0;
    for(int i = indexStart ; i<=indexEnd; i++){
        sum += nums[i];
    }
    return sum;
}

## Find Sum of Subarray many times.

int sumOfSubArray(){

}

## Range of sum Queries.

int rangeOfSumQueries(){

}