class Solution:
    def increasingTriplet(self, nums: List[int]) -> bool:
        n=len(nums)
        p=[0]*n
        s=[0]*n
        p[0]=nums[0]
        s[n-1]=nums[n-1]
        for i in range(1,n):
            p[i]=min(p[i-1],nums[i])
        i=n-2
        while i>0:
            s[i]=max(s[i+1],nums[i])
            i=i-1

        for i in range(1,n-1):
            if p[i-1]<nums[i] and nums[i]<s[i+1]:
                return True

        return False

