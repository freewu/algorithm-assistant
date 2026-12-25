import 'leetcode_model.dart';
import 'leetcode_type.dart';

/// LeetCode Top 100 题解数据。
///
/// 题目清单与原始 Go 实现数据来源：https://github.com/freewu/algorithms
/// 每道题包含中文 / 英文解题注解、算法类型与 11 种语言实现。
const List<LeetCodeProblem> kLeetCodeProblems = <LeetCodeProblem>[
  LeetCodeProblem(
    id: 'lc-1',
    number: 1,
    title: "Two Sum",
    titleZh: "两数之和",
    slug: 'two-sum',
    type: LeetCodeType.hashTable,
    sourceUrl:
        'https://github.com/freewu/algorithms/blob/main/leetcode/1-TwoSum.go',
    annotationZh: r'''核心思路：使用哈希表记录已遍历元素的值与下标，从而在 O(1) 时间内判断是否存在互补值。
关键步骤：
1. 初始化空哈希表 map，键为元素值，值为下标。
2. 顺序遍历数组，对于每个元素 nums[i]，计算差值 diff = target - nums[i]。
3. 在哈希表中查找 diff：若存在，则返回 [i, map[diff]]；否则将当前元素存入哈希表，即 map[nums[i]] = i。
4. 由于题目保证有且仅有一个解，遍历过程中必会返回。
时间复杂度：O(n)，每个元素仅访问一次，哈希表操作平均 O(1)。
空间复杂度：O(n)，最坏情况下哈希表存储所有元素。''',
    annotationEn: r'''Core idea: Use a hash map to store previously seen values and their indices, enabling O(1) lookup for the complement.
Key steps:
1. Initialize an empty hash map mapping value to index.
2. Iterate through the array. For each element nums[i], compute diff = target - nums[i].
3. Check if diff exists in the map. If yes, return [i, map[diff]]. Otherwise, store the current element: map[nums[i]] = i.
4. Since exactly one solution is guaranteed, the loop will always return.
Time complexity: O(n), as each element is processed once and hash map operations are average O(1).
Space complexity: O(n), as the hash map may store up to n elements.''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    vector<int> twoSum(vector<int>& nums, int target) {
        unordered_map<int, int> map;
        for (int i = 0; i < nums.size(); ++i) {
            int diff = target - nums[i];
            if (map.find(diff) != map.end()) {
                return {map[diff], i};
            }
            map[nums[i]] = i;
        }
        return {};
    }
};''',
      'python': r'''class Solution:
    def twoSum(self, nums: List[int], target: int) -> List[int]:
        seen = {}
        for i, num in enumerate(nums):
            diff = target - num
            if diff in seen:
                return [seen[diff], i]
            seen[num] = i
        return []''',
      'java': r'''class Solution {
    public int[] twoSum(int[] nums, int target) {
        Map<Integer, Integer> map = new HashMap<>();
        for (int i = 0; i < nums.length; i++) {
            int diff = target - nums[i];
            if (map.containsKey(diff)) {
                return new int[]{map.get(diff), i};
            }
            map.put(nums[i], i);
        }
        return new int[]{};
    }
}''',
      'javascript': r'''/**
 * @param {number[]} nums
 * @param {number} target
 * @return {number[]}
 */
var twoSum = function(nums, target) {
    const map = new Map();
    for (let i = 0; i < nums.length; i++) {
        const diff = target - nums[i];
        if (map.has(diff)) {
            return [map.get(diff), i];
        }
        map.set(nums[i], i);
    }
    return [];
};''',
      'go': r'''func twoSum(nums []int, target int) []int {
    seen := make(map[int]int)
    for i, num := range nums {
        diff := target - num
        if j, ok := seen[diff]; ok {
            return []int{j, i}
        }
        seen[num] = i
    }
    return nil
}''',
      'php': r'''class Solution {
    /**
     * @param Integer[] $nums
     * @param Integer $target
     * @return Integer[]
     */
    function twoSum($nums, $target) {
        $map = [];
        foreach ($nums as $i => $num) {
            $diff = $target - $num;
            if (array_key_exists($diff, $map)) {
                return [$map[$diff], $i];
            }
            $map[$num] = $i;
        }
        return [];
    }
}''',
      'typescript':
          r'''function twoSum(nums: number[], target: number): number[] {
    const map = new Map<number, number>();
    for (let i = 0; i < nums.length; i++) {
        const diff = target - nums[i];
        if (map.has(diff)) {
            return [map.get(diff)!, i];
        }
        map.set(nums[i], i);
    }
    return [];
}''',
      'ruby': r'''# @param {Integer[]} nums
# @param {Integer} target
# @return {Integer[]}
def two_sum(nums, target)
  seen = {}
  nums.each_with_index do |num, i|
    diff = target - num
    return [seen[diff], i] if seen.key?(diff)
    seen[num] = i
  end
  []
end''',
      'rust': r'''impl Solution {
    pub fn two_sum(nums: Vec<i32>, target: i32) -> Vec<i32> {
        use std::collections::HashMap;
        let mut seen = HashMap::new();
        for (i, &num) in nums.iter().enumerate() {
            let diff = target - num;
            if let Some(&j) = seen.get(&diff) {
                return vec![j as i32, i as i32];
            }
            seen.insert(num, i);
        }
        vec![]
    }
}''',
      'kotlin': r'''class Solution {
    fun twoSum(nums: IntArray, target: Int): IntArray {
        val map = HashMap<Int, Int>()
        for (i in nums.indices) {
            val diff = target - nums[i]
            if (map.containsKey(diff)) {
                return intArrayOf(map[diff]!!, i)
            }
            map[nums[i]] = i
        }
        return intArrayOf()
    }
}''',
      'swift': r'''class Solution {
    func twoSum(_ nums: [Int], _ target: Int) -> [Int] {
        var seen = [Int: Int]()
        for (i, num) in nums.enumerated() {
            let diff = target - num
            if let j = seen[diff] {
                return [j, i]
            }
            seen[num] = i
        }
        return []
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-2',
    number: 2,
    title: "Add Two Numbers",
    titleZh: "两数相加",
    slug: 'add-two-numbers',
    type: LeetCodeType.linkedList,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/2-AddTwoNumbers.go',
    annotationZh: r'''核心思路：两个链表按低位到高位存储，因此可以同步从头遍历，逐位相加并处理进位。关键步骤：维护进位 carry，循环条件为 l1 或 l2 非空或 carry 非零；每轮取两节点值（空则 0），计算 sum = x + y + carry，新节点值为 sum % 10，carry = sum / 10，并推进指针。使用哑节点 dummy 简化头节点处理，最后返回 dummy.next。时间复杂度 O(max(m,n))，空间复杂度 O(max(m,n))，用于存放结果链表。''',
    annotationEn: r'''Core idea: the digits are stored in reverse order, so we can traverse both lists from the head and add digits position by position while carrying. Key steps: keep a carry variable and loop while l1, l2, or carry is non-zero. At each step take the current values (0 if a node is null), compute sum = x + y + carry, append a node with sum % 10, and set carry = sum / 10. Advance both pointers. A dummy head simplifies building the result list; return dummy.next. Time complexity is O(max(m, n)) and space complexity is O(max(m, n)) for the result list.''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    ListNode* addTwoNumbers(ListNode* l1, ListNode* l2) {
        ListNode dummy(0);
        ListNode* cur = &dummy;
        int carry = 0;
        while (l1 || l2 || carry) {
            int x = l1 ? l1->val : 0;
            int y = l2 ? l2->val : 0;
            int sum = x + y + carry;
            carry = sum / 10;
            cur->next = new ListNode(sum % 10);
            cur = cur->next;
            if (l1) l1 = l1->next;
            if (l2) l2 = l2->next;
        }
        return dummy.next;
    }
};''',
      'python': r'''class Solution:
    def addTwoNumbers(self, l1: Optional[ListNode], l2: Optional[ListNode]) -> Optional[ListNode]:
        dummy = ListNode(0)
        cur = dummy
        carry = 0
        while l1 or l2 or carry:
            x = l1.val if l1 else 0
            y = l2.val if l2 else 0
            total = x + y + carry
            carry = total // 10
            cur.next = ListNode(total % 10)
            cur = cur.next
            l1 = l1.next if l1 else None
            l2 = l2.next if l2 else None
        return dummy.next''',
      'java': r'''class Solution {
    public ListNode addTwoNumbers(ListNode l1, ListNode l2) {
        ListNode dummy = new ListNode(0);
        ListNode cur = dummy;
        int carry = 0;
        while (l1 != null || l2 != null || carry != 0) {
            int x = (l1 != null) ? l1.val : 0;
            int y = (l2 != null) ? l2.val : 0;
            int sum = x + y + carry;
            carry = sum / 10;
            cur.next = new ListNode(sum % 10);
            cur = cur.next;
            if (l1 != null) l1 = l1.next;
            if (l2 != null) l2 = l2.next;
        }
        return dummy.next;
    }
}''',
      'javascript': r'''/**
 * @param {ListNode} l1
 * @param {ListNode} l2
 * @return {ListNode}
 */
var addTwoNumbers = function(l1, l2) {
    const dummy = new ListNode(0);
    let cur = dummy;
    let carry = 0;
    while (l1 || l2 || carry) {
        const x = l1 ? l1.val : 0;
        const y = l2 ? l2.val : 0;
        const sum = x + y + carry;
        carry = Math.floor(sum / 10);
        cur.next = new ListNode(sum % 10);
        cur = cur.next;
        l1 = l1 ? l1.next : null;
        l2 = l2 ? l2.next : null;
    }
    return dummy.next;
};''',
      'go': r'''func addTwoNumbers(l1 *ListNode, l2 *ListNode) *ListNode {
    dummy := &ListNode{}
    cur := dummy
    carry := 0
    for l1 != nil || l2 != nil || carry != 0 {
        x, y := 0, 0
        if l1 != nil {
            x = l1.Val
            l1 = l1.Next
        }
        if l2 != nil {
            y = l2.Val
            l2 = l2.Next
        }
        sum := x + y + carry
        carry = sum / 10
        cur.Next = &ListNode{Val: sum % 10}
        cur = cur.Next
    }
    return dummy.Next
}''',
      'php': r'''class Solution {
    /**
     * @param ListNode $l1
     * @param ListNode $l2
     * @return ListNode
     */
    function addTwoNumbers($l1, $l2) {
        $dummy = new ListNode(0);
        $cur = $dummy;
        $carry = 0;
        while ($l1 !== null || $l2 !== null || $carry !== 0) {
            $x = $l1 !== null ? $l1->val : 0;
            $y = $l2 !== null ? $l2->val : 0;
            $sum = $x + $y + $carry;
            $carry = intdiv($sum, 10);
            $cur->next = new ListNode($sum % 10);
            $cur = $cur->next;
            $l1 = $l1 !== null ? $l1->next : null;
            $l2 = $l2 !== null ? $l2->next : null;
        }
        return $dummy->next;
    }
}''',
      'typescript': r'''function addTwoNumbers(l1: ListNode | null, l2: ListNode | null): ListNode | null {
    const dummy = new ListNode(0);
    let cur: ListNode = dummy;
    let carry = 0;
    while (l1 !== null || l2 !== null || carry !== 0) {
        const x = l1 !== null ? l1.val : 0;
        const y = l2 !== null ? l2.val : 0;
        const sum = x + y + carry;
        carry = Math.floor(sum / 10);
        cur.next = new ListNode(sum % 10);
        cur = cur.next;
        l1 = l1 !== null ? l1.next : null;
        l2 = l2 !== null ? l2.next : null;
    }
    return dummy.next;
}''',
      'ruby': r'''# Definition for singly-linked list.
# class ListNode
#   attr_accessor :val, :next
#   def initialize(val = 0, _next = nil)
#     @val = val
#     @next = _next
#   end
# end
def add_two_numbers(l1, l2)
  dummy = ListNode.new(0)
  cur = dummy
  carry = 0
  while l1 || l2 || carry != 0
    x = l1 ? l1.val : 0
    y = l2 ? l2.val : 0
    sum = x + y + carry
    carry = sum / 10
    cur.next = ListNode.new(sum % 10)
    cur = cur.next
    l1 = l1 ? l1.next : nil
    l2 = l2 ? l2.next : nil
  end
  dummy.next
end''',
      'rust': r'''impl Solution {
    pub fn add_two_numbers(l1: Option<Box<ListNode>>, l2: Option<Box<ListNode>>) -> Option<Box<ListNode>> {
        let mut a = l1;
        let mut b = l2;
        let mut carry = 0;
        let mut dummy = Box::new(ListNode::new(0));
        let mut tail = &mut dummy;
        while a.is_some() || b.is_some() || carry != 0 {
            let x = a.as_ref().map_or(0, |n| n.val);
            let y = b.as_ref().map_or(0, |n| n.val);
            let sum = x + y + carry;
            carry = sum / 10;
            tail.next = Some(Box::new(ListNode::new(sum % 10)));
            tail = tail.next.as_mut().unwrap();
            a = a.and_then(|n| n.next);
            b = b.and_then(|n| n.next);
        }
        dummy.next
    }
}''',
      'kotlin': r'''class Solution {
    fun addTwoNumbers(l1: ListNode?, l2: ListNode?): ListNode? {
        val dummy = ListNode(0)
        var cur = dummy
        var a = l1
        var b = l2
        var carry = 0
        while (a != null || b != null || carry != 0) {
            val x = a?.`val` ?: 0
            val y = b?.`val` ?: 0
            val sum = x + y + carry
            carry = sum / 10
            cur.next = ListNode(sum % 10)
            cur = cur.next
            a = a?.next
            b = b?.next
        }
        return dummy.next
    }
}''',
      'swift': r'''class Solution {
    func addTwoNumbers(_ l1: ListNode?, _ l2: ListNode?) -> ListNode? {
        let dummy = ListNode(0)
        var cur: ListNode? = dummy
        var a = l1
        var b = l2
        var carry = 0
        while a != nil || b != nil || carry != 0 {
            let x = a?.val ?? 0
            let y = b?.val ?? 0
            let sum = x + y + carry
            carry = sum / 10
            cur?.next = ListNode(sum % 10)
            cur = cur?.next
            a = a?.next
            b = b?.next
        }
        return dummy.next
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-3',
    number: 3,
    title: "Longest Substring Without Repeating Characters",
    titleZh: "无重复字符的最长子串",
    slug: 'longest-substring-without-repeating-characters',
    type: LeetCodeType.slidingWindow,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/3-LongestSubstringWithoutRepeatingCharacters.go',
    annotationZh: r'''核心思路：使用滑动窗口和哈希表。维护一个窗口 [left, right]，保证窗口内无重复字符。遍历字符串，右指针不断右移，若当前字符已在哈希表中且其位置大于等于 left，则将 left 移动到该字符上次出现位置的下一个位置。每次更新窗口长度最大值。
关键步骤：1. 初始化 left=0, max_len=0, 哈希表记录字符最后出现索引。2. 遍历 right 从 0 到 n-1。3. 若字符在哈希表中且索引 >= left，更新 left = 索引 + 1。4. 更新哈希表当前字符索引为 right。5. 更新 max_len = max(max_len, right - left + 1)。
时间复杂度 O(n)，空间复杂度 O(min(n, 字符集大小))。''',
    annotationEn: r'''Core idea: Use a sliding window with a hash map. Maintain a window [left, right] that contains no repeating characters. Iterate through the string, moving the right pointer forward. If the current character is already in the hash map and its last occurrence index is greater than or equal to left, move left to one position after that last occurrence. Update the maximum window length at each step.
Key steps: 1. Initialize left=0, max_len=0, and a hash map storing the last index of each character. 2. Iterate right from 0 to n-1. 3. If the character exists in the map and its index >= left, set left = index + 1. 4. Update the map with the current character's index as right. 5. Update max_len = max(max_len, right - left + 1).
Time complexity O(n), space complexity O(min(n, alphabet size)).''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    int lengthOfLongestSubstring(string s) {
        unordered_map<char, int> last;
        int left = 0, max_len = 0;
        for (int right = 0; right < s.size(); ++right) {
            if (last.count(s[right]) && last[s[right]] >= left) {
                left = last[s[right]] + 1;
            }
            last[s[right]] = right;
            max_len = max(max_len, right - left + 1);
        }
        return max_len;
    }
};''',
      'python': r'''class Solution:
    def lengthOfLongestSubstring(self, s: str) -> int:
        last = {}
        left = 0
        max_len = 0
        for right, ch in enumerate(s):
            if ch in last and last[ch] >= left:
                left = last[ch] + 1
            last[ch] = right
            max_len = max(max_len, right - left + 1)
        return max_len''',
      'java': r'''class Solution {
    public int lengthOfLongestSubstring(String s) {
        Map<Character, Integer> last = new HashMap<>();
        int left = 0, maxLen = 0;
        for (int right = 0; right < s.length(); right++) {
            char c = s.charAt(right);
            if (last.containsKey(c) && last.get(c) >= left) {
                left = last.get(c) + 1;
            }
            last.put(c, right);
            maxLen = Math.max(maxLen, right - left + 1);
        }
        return maxLen;
    }
}''',
      'javascript': r'''var lengthOfLongestSubstring = function(s) {
    const last = new Map();
    let left = 0, maxLen = 0;
    for (let right = 0; right < s.length; right++) {
        const ch = s[right];
        if (last.has(ch) && last.get(ch) >= left) {
            left = last.get(ch) + 1;
        }
        last.set(ch, right);
        maxLen = Math.max(maxLen, right - left + 1);
    }
    return maxLen;
};''',
      'go': r'''func lengthOfLongestSubstring(s string) int {
    last := make(map[byte]int)
    left, maxLen := 0, 0
    for right := 0; right < len(s); right++ {
        ch := s[right]
        if idx, ok := last[ch]; ok && idx >= left {
            left = idx + 1
        }
        last[ch] = right
        if right-left+1 > maxLen {
            maxLen = right - left + 1
        }
    }
    return maxLen
}''',
      'php': r'''class Solution {
    function lengthOfLongestSubstring($s) {
        $last = [];
        $left = 0;
        $maxLen = 0;
        $n = strlen($s);
        for ($right = 0; $right < $n; $right++) {
            $ch = $s[$right];
            if (isset($last[$ch]) && $last[$ch] >= $left) {
                $left = $last[$ch] + 1;
            }
            $last[$ch] = $right;
            $maxLen = max($maxLen, $right - $left + 1);
        }
        return $maxLen;
    }
}''',
      'typescript': r'''function lengthOfLongestSubstring(s: string): number {
    const last = new Map<string, number>();
    let left = 0, maxLen = 0;
    for (let right = 0; right < s.length; right++) {
        const ch = s[right];
        if (last.has(ch) && last.get(ch)! >= left) {
            left = last.get(ch)! + 1;
        }
        last.set(ch, right);
        maxLen = Math.max(maxLen, right - left + 1);
    }
    return maxLen;
}''',
      'ruby': r'''def length_of_longest_substring(s)
  last = {}
  left = 0
  max_len = 0
  s.each_char.with_index do |ch, right|
    if last.key?(ch) && last[ch] >= left
      left = last[ch] + 1
    end
    last[ch] = right
    max_len = [max_len, right - left + 1].max
  end
  max_len
end''',
      'rust': r'''impl Solution {
    pub fn length_of_longest_substring(s: String) -> i32 {
        let mut last = std::collections::HashMap::new();
        let mut left = 0;
        let mut max_len = 0;
        for (right, ch) in s.chars().enumerate() {
            if let Some(&idx) = last.get(&ch) {
                if idx >= left {
                    left = idx + 1;
                }
            }
            last.insert(ch, right);
            max_len = max_len.max(right - left + 1);
        }
        max_len as i32
    }
}''',
      'kotlin': r'''class Solution {
    fun lengthOfLongestSubstring(s: String): Int {
        val last = HashMap<Char, Int>()
        var left = 0
        var maxLen = 0
        for (right in s.indices) {
            val ch = s[right]
            if (last.containsKey(ch) && last[ch]!! >= left) {
                left = last[ch]!! + 1
            }
            last[ch] = right
            maxLen = maxOf(maxLen, right - left + 1)
        }
        return maxLen
    }
}''',
      'swift': r'''class Solution {
    func lengthOfLongestSubstring(_ s: String) -> Int {
        var last = [Character: Int]()
        var left = 0
        var maxLen = 0
        let chars = Array(s)
        for right in 0..<chars.count {
            let ch = chars[right]
            if let idx = last[ch], idx >= left {
                left = idx + 1
            }
            last[ch] = right
            maxLen = max(maxLen, right - left + 1)
        }
        return maxLen
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-4',
    number: 4,
    title: "Median of Two Sorted Arrays",
    titleZh: "寻找两个正序数组的中位数",
    slug: 'median-of-two-sorted-arrays',
    type: LeetCodeType.binarySearch,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/4-MedianofTwoSortedArrays.go',
    annotationZh: r'''核心思路：使用二分查找在较短的数组上寻找分割点，使得左半部分元素个数等于 (m+n+1)/2，且左半部分最大值不大于右半部分最小值。关键步骤：确保 nums1 为较短数组；在 [0, m] 内二分查找 i，令 j = (m+n+1)/2 - i；检查边界条件 nums1[i-1] <= nums2[j] 和 nums2[j-1] <= nums1[i]；若满足，则根据总长度奇偶计算中位数；否则调整二分边界。时间复杂度 O(log(min(m,n)))，空间复杂度 O(1)。''',
    annotationEn: r'''Core idea: Use binary search on the shorter array to find a partition such that the left half contains (m+n+1)/2 elements and the maximum of the left half is not greater than the minimum of the right half. Key steps: Ensure nums1 is the shorter array; binary search i in [0, m], set j = (m+n+1)/2 - i; check boundary conditions nums1[i-1] <= nums2[j] and nums2[j-1] <= nums1[i]; if satisfied, compute the median based on total length parity; otherwise adjust the binary search bounds. Time complexity O(log(min(m,n))), space complexity O(1).''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    double findMedianSortedArrays(vector<int>& nums1, vector<int>& nums2) {
        if (nums1.size() > nums2.size()) swap(nums1, nums2);
        int m = nums1.size(), n = nums2.size();
        int left = 0, right = m;
        while (left <= right) {
            int i = (left + right) / 2;
            int j = (m + n + 1) / 2 - i;
            int nums1Left = (i == 0) ? INT_MIN : nums1[i - 1];
            int nums1Right = (i == m) ? INT_MAX : nums1[i];
            int nums2Left = (j == 0) ? INT_MIN : nums2[j - 1];
            int nums2Right = (j == n) ? INT_MAX : nums2[j];
            if (nums1Left <= nums2Right && nums2Left <= nums1Right) {
                if ((m + n) % 2 == 1) return max(nums1Left, nums2Left);
                return (max(nums1Left, nums2Left) + min(nums1Right, nums2Right)) / 2.0;
            } else if (nums1Left > nums2Right) {
                right = i - 1;
            } else {
                left = i + 1;
            }
        }
        return 0.0;
    }
};''',
      'python': r'''class Solution:
    def findMedianSortedArrays(self, nums1: List[int], nums2: List[int]) -> float:
        if len(nums1) > len(nums2):
            nums1, nums2 = nums2, nums1
        m, n = len(nums1), len(nums2)
        left, right = 0, m
        while left <= right:
            i = (left + right) // 2
            j = (m + n + 1) // 2 - i
            nums1_left = float('-inf') if i == 0 else nums1[i - 1]
            nums1_right = float('inf') if i == m else nums1[i]
            nums2_left = float('-inf') if j == 0 else nums2[j - 1]
            nums2_right = float('inf') if j == n else nums2[j]
            if nums1_left <= nums2_right and nums2_left <= nums1_right:
                if (m + n) % 2 == 1:
                    return max(nums1_left, nums2_left)
                return (max(nums1_left, nums2_left) + min(nums1_right, nums2_right)) / 2.0
            elif nums1_left > nums2_right:
                right = i - 1
            else:
                left = i + 1
        return 0.0''',
      'java': r'''class Solution {
    public double findMedianSortedArrays(int[] nums1, int[] nums2) {
        if (nums1.length > nums2.length) {
            int[] temp = nums1; nums1 = nums2; nums2 = temp;
        }
        int m = nums1.length, n = nums2.length;
        int left = 0, right = m;
        while (left <= right) {
            int i = (left + right) / 2;
            int j = (m + n + 1) / 2 - i;
            int nums1Left = (i == 0) ? Integer.MIN_VALUE : nums1[i - 1];
            int nums1Right = (i == m) ? Integer.MAX_VALUE : nums1[i];
            int nums2Left = (j == 0) ? Integer.MIN_VALUE : nums2[j - 1];
            int nums2Right = (j == n) ? Integer.MAX_VALUE : nums2[j];
            if (nums1Left <= nums2Right && nums2Left <= nums1Right) {
                if ((m + n) % 2 == 1) return Math.max(nums1Left, nums2Left);
                return (Math.max(nums1Left, nums2Left) + Math.min(nums1Right, nums2Right)) / 2.0;
            } else if (nums1Left > nums2Right) {
                right = i - 1;
            } else {
                left = i + 1;
            }
        }
        return 0.0;
    }
}''',
      'javascript': r'''var findMedianSortedArrays = function(nums1, nums2) {
    if (nums1.length > nums2.length) [nums1, nums2] = [nums2, nums1];
    const m = nums1.length, n = nums2.length;
    let left = 0, right = m;
    while (left <= right) {
        const i = Math.floor((left + right) / 2);
        const j = Math.floor((m + n + 1) / 2) - i;
        const nums1Left = i === 0 ? -Infinity : nums1[i - 1];
        const nums1Right = i === m ? Infinity : nums1[i];
        const nums2Left = j === 0 ? -Infinity : nums2[j - 1];
        const nums2Right = j === n ? Infinity : nums2[j];
        if (nums1Left <= nums2Right && nums2Left <= nums1Right) {
            if ((m + n) % 2 === 1) return Math.max(nums1Left, nums2Left);
            return (Math.max(nums1Left, nums2Left) + Math.min(nums1Right, nums2Right)) / 2;
        } else if (nums1Left > nums2Right) {
            right = i - 1;
        } else {
            left = i + 1;
        }
    }
    return 0.0;
};''',
      'go': r'''func findMedianSortedArrays(nums1 []int, nums2 []int) float64 {
    if len(nums1) > len(nums2) {
        nums1, nums2 = nums2, nums1
    }
    m, n := len(nums1), len(nums2)
    left, right := 0, m
    for left <= right {
        i := (left + right) / 2
        j := (m + n + 1) / 2 - i
        nums1Left := math.MinInt32
        if i > 0 { nums1Left = nums1[i-1] }
        nums1Right := math.MaxInt32
        if i < m { nums1Right = nums1[i] }
        nums2Left := math.MinInt32
        if j > 0 { nums2Left = nums2[j-1] }
        nums2Right := math.MaxInt32
        if j < n { nums2Right = nums2[j] }
        if nums1Left <= nums2Right && nums2Left <= nums1Right {
            if (m+n)%2 == 1 {
                return float64(max(nums1Left, nums2Left))
            }
            return float64(max(nums1Left, nums2Left)+min(nums1Right, nums2Right)) / 2.0
        } else if nums1Left > nums2Right {
            right = i - 1
        } else {
            left = i + 1
        }
    }
    return 0.0
}
func max(a, b int) int { if a > b { return a }; return b }
func min(a, b int) int { if a < b { return a }; return b }''',
      'php': r'''class Solution {
    function findMedianSortedArrays($nums1, $nums2) {
        if (count($nums1) > count($nums2)) {
            [$nums1, $nums2] = [$nums2, $nums1];
        }
        $m = count($nums1);
        $n = count($nums2);
        $left = 0;
        $right = $m;
        while ($left <= $right) {
            $i = intdiv($left + $right, 2);
            $j = intdiv($m + $n + 1, 2) - $i;
            $nums1Left = ($i == 0) ? PHP_INT_MIN : $nums1[$i - 1];
            $nums1Right = ($i == $m) ? PHP_INT_MAX : $nums1[$i];
            $nums2Left = ($j == 0) ? PHP_INT_MIN : $nums2[$j - 1];
            $nums2Right = ($j == $n) ? PHP_INT_MAX : $nums2[$j];
            if ($nums1Left <= $nums2Right && $nums2Left <= $nums1Right) {
                if (($m + $n) % 2 == 1) {
                    return max($nums1Left, $nums2Left);
                }
                return (max($nums1Left, $nums2Left) + min($nums1Right, $nums2Right)) / 2.0;
            } elseif ($nums1Left > $nums2Right) {
                $right = $i - 1;
            } else {
                $left = $i + 1;
            }
        }
        return 0.0;
    }
}''',
      'typescript': r'''function findMedianSortedArrays(nums1: number[], nums2: number[]): number {
    if (nums1.length > nums2.length) [nums1, nums2] = [nums2, nums1];
    const m = nums1.length, n = nums2.length;
    let left = 0, right = m;
    while (left <= right) {
        const i = Math.floor((left + right) / 2);
        const j = Math.floor((m + n + 1) / 2) - i;
        const nums1Left = i === 0 ? -Infinity : nums1[i - 1];
        const nums1Right = i === m ? Infinity : nums1[i];
        const nums2Left = j === 0 ? -Infinity : nums2[j - 1];
        const nums2Right = j === n ? Infinity : nums2[j];
        if (nums1Left <= nums2Right && nums2Left <= nums1Right) {
            if ((m + n) % 2 === 1) return Math.max(nums1Left, nums2Left);
            return (Math.max(nums1Left, nums2Left) + Math.min(nums1Right, nums2Right)) / 2;
        } else if (nums1Left > nums2Right) {
            right = i - 1;
        } else {
            left = i + 1;
        }
    }
    return 0.0;
}''',
      'ruby': r'''def find_median_sorted_arrays(nums1, nums2)
  nums1, nums2 = nums2, nums1 if nums1.length > nums2.length
  m, n = nums1.length, nums2.length
  left, right = 0, m
  while left <= right
    i = (left + right) / 2
    j = (m + n + 1) / 2 - i
    nums1_left = i == 0 ? -Float::INFINITY : nums1[i - 1]
    nums1_right = i == m ? Float::INFINITY : nums1[i]
    nums2_left = j == 0 ? -Float::INFINITY : nums2[j - 1]
    nums2_right = j == n ? Float::INFINITY : nums2[j]
    if nums1_left <= nums2_right && nums2_left <= nums1_right
      return [nums1_left, nums2_left].max if (m + n).odd?
      return ([nums1_left, nums2_left].max + [nums1_right, nums2_right].min) / 2.0
    elsif nums1_left > nums2_right
      right = i - 1
    else
      left = i + 1
    end
  end
  0.0
end''',
      'rust': r'''impl Solution {
    pub fn find_median_sorted_arrays(nums1: Vec<i32>, nums2: Vec<i32>) -> f64 {
        let (nums1, nums2) = if nums1.len() > nums2.len() { (nums2, nums1) } else { (nums1, nums2) };
        let m = nums1.len();
        let n = nums2.len();
        let mut left = 0;
        let mut right = m;
        while left <= right {
            let i = (left + right) / 2;
            let j = (m + n + 1) / 2 - i;
            let nums1_left = if i == 0 { i32::MIN } else { nums1[i - 1] };
            let nums1_right = if i == m { i32::MAX } else { nums1[i] };
            let nums2_left = if j == 0 { i32::MIN } else { nums2[j - 1] };
            let nums2_right = if j == n { i32::MAX } else { nums2[j] };
            if nums1_left <= nums2_right && nums2_left <= nums1_right {
                if (m + n) % 2 == 1 {
                    return nums1_left.max(nums2_left) as f64;
                }
                return (nums1_left.max(nums2_left) as f64 + nums1_right.min(nums2_right) as f64) / 2.0;
            } else if nums1_left > nums2_right {
                right = i - 1;
            } else {
                left = i + 1;
            }
        }
        0.0
    }
}''',
      'kotlin': r'''class Solution {
    fun findMedianSortedArrays(nums1: IntArray, nums2: IntArray): Double {
        var a = nums1
        var b = nums2
        if (a.size > b.size) {
            val temp = a; a = b; b = temp
        }
        val m = a.size
        val n = b.size
        var left = 0
        var right = m
        while (left <= right) {
            val i = (left + right) / 2
            val j = (m + n + 1) / 2 - i
            val nums1Left = if (i == 0) Int.MIN_VALUE else a[i - 1]
            val nums1Right = if (i == m) Int.MAX_VALUE else a[i]
            val nums2Left = if (j == 0) Int.MIN_VALUE else b[j - 1]
            val nums2Right = if (j == n) Int.MAX_VALUE else b[j]
            if (nums1Left <= nums2Right && nums2Left <= nums1Right) {
                return if ((m + n) % 2 == 1) {
                    maxOf(nums1Left, nums2Left).toDouble()
                } else {
                    (maxOf(nums1Left, nums2Left) + minOf(nums1Right, nums2Right)) / 2.0
                }
            } else if (nums1Left > nums2Right) {
                right = i - 1
            } else {
                left = i + 1
            }
        }
        return 0.0
    }
}''',
      'swift': r'''class Solution {
    func findMedianSortedArrays(_ nums1: [Int], _ nums2: [Int]) -> Double {
        var a = nums1
        var b = nums2
        if a.count > b.count {
            swap(&a, &b)
        }
        let m = a.count
        let n = b.count
        var left = 0
        var right = m
        while left <= right {
            let i = (left + right) / 2
            let j = (m + n + 1) / 2 - i
            let nums1Left = i == 0 ? Int.min : a[i - 1]
            let nums1Right = i == m ? Int.max : a[i]
            let nums2Left = j == 0 ? Int.min : b[j - 1]
            let nums2Right = j == n ? Int.max : b[j]
            if nums1Left <= nums2Right && nums2Left <= nums1Right {
                if (m + n) % 2 == 1 {
                    return Double(max(nums1Left, nums2Left))
                }
                return Double(max(nums1Left, nums2Left) + min(nums1Right, nums2Right)) / 2.0
            } else if nums1Left > nums2Right {
                right = i - 1
            } else {
                left = i + 1
            }
        }
        return 0.0
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-5',
    number: 5,
    title: "Longest Palindromic Substring",
    titleZh: "最长回文子串",
    slug: 'longest-palindromic-substring',
    type: LeetCodeType.string,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/5-LongestPalindromicSubstring.go',
    annotationZh: r'''核心思路是中心扩展法：回文串关于中心对称，中心可以是单个字符（奇数长度）或两个字符之间（偶数长度）。对每个中心向左右同时扩展，只要两侧字符相等就继续，记录最长区间。关键步骤：遍历每个下标 i，分别以 i 为中心做奇扩展、以 i 和 i+1 之间为中心做偶扩展；扩展时维护左右指针 l、r，越界或字符不等即停止；用 start 与 maxLen 记录当前最优结果，最后返回 s.substr(start, maxLen)。时间复杂度 O(n^2)，最坏情况如全相同字符时每个中心都扩展到底；空间复杂度 O(1)，只使用常数个额外变量。''',
    annotationEn: r'''The key idea is center expansion: every palindrome is symmetric around a center, which is either a single character (odd length) or the gap between two characters (even length). For each center, expand outward while the left and right characters match, and record the longest interval found. The algorithm iterates over each index i, performing one odd expansion centered at i and one even expansion centered between i and i+1. During expansion, maintain pointers l and r; stop when either goes out of bounds or the characters differ. Track the best result with start and maxLen, then return the substring s[start, start+maxLen). Time complexity is O(n^2), since in the worst case (e.g. all identical characters) each center expands to the boundary. Space complexity is O(1), using only a constant number of extra variables.''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    string longestPalindrome(string s) {
        int n = s.size(), start = 0, maxLen = 1;
        auto expand = [&](int l, int r) {
            while (l >= 0 && r < n && s[l] == s[r]) { --l; ++r; }
            int len = r - l - 1;
            if (len > maxLen) { maxLen = len; start = l + 1; }
        };
        for (int i = 0; i < n; ++i) {
            expand(i, i);
            expand(i, i + 1);
        }
        return s.substr(start, maxLen);
    }
};''',
      'python': r'''class Solution:
    def longestPalindrome(self, s: str) -> str:
        n = len(s)
        start, max_len = 0, 1

        def expand(l: int, r: int) -> None:
            nonlocal start, max_len
            while l >= 0 and r < n and s[l] == s[r]:
                l -= 1
                r += 1
            length = r - l - 1
            if length > max_len:
                max_len = length
                start = l + 1

        for i in range(n):
            expand(i, i)
            expand(i, i + 1)
        return s[start:start + max_len]''',
      'java': r'''class Solution {
    public String longestPalindrome(String s) {
        int n = s.length(), start = 0, maxLen = 1;
        for (int i = 0; i < n; i++) {
            int len1 = expand(s, i, i);
            int len2 = expand(s, i, i + 1);
            int len = Math.max(len1, len2);
            if (len > maxLen) {
                maxLen = len;
                start = i - (len - 1) / 2;
            }
        }
        return s.substring(start, start + maxLen);
    }

    private int expand(String s, int l, int r) {
        while (l >= 0 && r < s.length() && s.charAt(l) == s.charAt(r)) {
            l--;
            r++;
        }
        return r - l - 1;
    }
}''',
      'javascript': r'''/**
 * @param {string} s
 * @return {string}
 */
var longestPalindrome = function (s) {
    const n = s.length;
    let start = 0, maxLen = 1;

    const expand = (l, r) => {
        while (l >= 0 && r < n && s[l] === s[r]) {
            l--;
            r++;
        }
        const len = r - l - 1;
        if (len > maxLen) {
            maxLen = len;
            start = l + 1;
        }
    };

    for (let i = 0; i < n; i++) {
        expand(i, i);
        expand(i, i + 1);
    }
    return s.slice(start, start + maxLen);
};''',
      'go': r'''func longestPalindrome(s string) string {
	n := len(s)
	start, maxLen := 0, 1

	expand := func(l, r int) {
		for l >= 0 && r < n && s[l] == s[r] {
			l--
			r++
		}
		if length := r - l - 1; length > maxLen {
			maxLen = length
			start = l + 1
		}
	}

	for i := 0; i < n; i++ {
		expand(i, i)
		expand(i, i+1)
	}
	return s[start : start+maxLen]
}''',
      'php': r'''class Solution {
    /**
     * @param String $s
     * @return String
     */
    function longestPalindrome($s) {
        $n = strlen($s);
        $start = 0;
        $maxLen = 1;

        $expand = function ($l, $r) use ($s, $n, &$start, &$maxLen) {
            while ($l >= 0 && $r < $n && $s[$l] === $s[$r]) {
                $l--;
                $r++;
            }
            $len = $r - $l - 1;
            if ($len > $maxLen) {
                $maxLen = $len;
                $start = $l + 1;
            }
        };

        for ($i = 0; $i < $n; $i++) {
            $expand($i, $i);
            $expand($i, $i + 1);
        }
        return substr($s, $start, $maxLen);
    }
}''',
      'typescript': r'''function longestPalindrome(s: string): string {
    const n = s.length;
    let start = 0, maxLen = 1;

    const expand = (l: number, r: number): void => {
        while (l >= 0 && r < n && s[l] === s[r]) {
            l--;
            r++;
        }
        const len = r - l - 1;
        if (len > maxLen) {
            maxLen = len;
            start = l + 1;
        }
    };

    for (let i = 0; i < n; i++) {
        expand(i, i);
        expand(i, i + 1);
    }
    return s.slice(start, start + maxLen);
}''',
      'ruby': r'''# @param {String} s
# @return {String}
def longest_palindrome(s)
  n = s.length
  start = 0
  max_len = 1

  expand = lambda do |l, r|
    while l >= 0 && r < n && s[l] == s[r]
      l -= 1
      r += 1
    end
    len = r - l - 1
    if len > max_len
      max_len = len
      start = l + 1
    end
  end

  (0...n).each do |i|
    expand.call(i, i)
    expand.call(i, i + 1)
  end

  s[start, max_len]
end''',
      'rust': r'''impl Solution {
    pub fn longest_palindrome(s: String) -> String {
        let bytes = s.as_bytes();
        let n = bytes.len();
        let mut start = 0usize;
        let mut max_len = 1usize;

        let expand = |mut l: isize, mut r: isize| -> (usize, usize) {
            while l >= 0 && (r as usize) < n && bytes[l as usize] == bytes[r as usize] {
                l -= 1;
                r += 1;
            }
            let len = (r - l - 1) as usize;
            ((l + 1) as usize, len)
        };

        for i in 0..n {
            for (l, r) in [(i as isize, i as isize), (i as isize, i as isize + 1)] {
                let (st, len) = expand(l, r);
                if len > max_len {
                    max_len = len;
                    start = st;
                }
            }
        }

        s[start..start + max_len].to_string()
    }
}''',
      'kotlin': r'''class Solution {
    fun longestPalindrome(s: String): String {
        val n = s.length
        var start = 0
        var maxLen = 1

        fun expand(l0: Int, r0: Int) {
            var l = l0
            var r = r0
            while (l >= 0 && r < n && s[l] == s[r]) {
                l--
                r++
            }
            val len = r - l - 1
            if (len > maxLen) {
                maxLen = len
                start = l + 1
            }
        }

        for (i in 0 until n) {
            expand(i, i)
            expand(i, i + 1)
        }
        return s.substring(start, start + maxLen)
    }
}''',
      'swift': r'''class Solution {
    func longestPalindrome(_ s: String) -> String {
        let chars = Array(s)
        let n = chars.count
        var start = 0
        var maxLen = 1

        func expand(_ l0: Int, _ r0: Int) {
            var l = l0
            var r = r0
            while l >= 0 && r < n && chars[l] == chars[r] {
                l -= 1
                r += 1
            }
            let len = r - l - 1
            if len > maxLen {
                maxLen = len
                start = l + 1
            }
        }

        for i in 0..<n {
            expand(i, i)
            expand(i, i + 1)
        }
        return String(chars[start..<(start + maxLen)])
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-10',
    number: 10,
    title: "Regular Expression Matching",
    titleZh: "正则表达式匹配",
    slug: 'regular-expression-matching',
    type: LeetCodeType.dynamicProgramming,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/10-RegularExpressionMatching.go',
    annotationZh: r'''核心思路：动态规划。定义 dp[i][j] 表示 s 的前 i 个字符能否被 p 的前 j 个字符匹配。初始化 dp[0][0]=true；对于空串，若 p[j-1]=='*'，则 dp[0][j]=dp[0][j-2]，表示该星号组合匹配零次。状态转移时，若 p[j-1] 与 s[i-1] 相同或为 '.'，则 dp[i][j]=dp[i-1][j-1]。若 p[j-1]=='*'，分两种情况：星号匹配零次，dp[i][j]=dp[i][j-2]；星号匹配一次或多次，当 p[j-2] 能匹配 s[i-1] 时，dp[i][j] 可由 dp[i-1][j] 转移而来。最终返回 dp[m][n]。时间复杂度 O(mn)，空间复杂度 O(mn)，其中 m、n 分别为 s 和 p 的长度。''',
    annotationEn: r'''Core idea: dynamic programming. Let dp[i][j] indicate whether the first i characters of s can be matched by the first j characters of p. Initialize dp[0][0] = true. For an empty string, if p[j-1] == '*', then dp[0][j] = dp[0][j-2], meaning the star combination matches zero times. In transitions, if p[j-1] equals s[i-1] or is '.', then dp[i][j] = dp[i-1][j-1]. If p[j-1] == '*', there are two cases: the star matches zero times, so dp[i][j] = dp[i][j-2]; or it matches one or more times, and when p[j-2] can match s[i-1], dp[i][j] can be derived from dp[i-1][j]. Return dp[m][n]. Time complexity is O(mn) and space complexity is O(mn), where m and n are the lengths of s and p.''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    bool isMatch(string s, string p) {
        int m = s.size(), n = p.size();
        vector<vector<bool>> dp(m + 1, vector<bool>(n + 1, false));
        dp[0][0] = true;
        for (int j = 1; j <= n; ++j) {
            if (p[j - 1] == '*') dp[0][j] = dp[0][j - 2];
        }
        for (int i = 1; i <= m; ++i) {
            for (int j = 1; j <= n; ++j) {
                if (p[j - 1] == '*') {
                    dp[i][j] = dp[i][j - 2];
                    if (p[j - 2] == '.' || p[j - 2] == s[i - 1]) {
                        dp[i][j] = dp[i][j] || dp[i - 1][j];
                    }
                } else if (p[j - 1] == '.' || p[j - 1] == s[i - 1]) {
                    dp[i][j] = dp[i - 1][j - 1];
                }
            }
        }
        return dp[m][n];
    }
};''',
      'python': r'''class Solution:
    def isMatch(self, s: str, p: str) -> bool:
        m, n = len(s), len(p)
        dp = [[False] * (n + 1) for _ in range(m + 1)]
        dp[0][0] = True
        for j in range(1, n + 1):
            if p[j - 1] == '*':
                dp[0][j] = dp[0][j - 2]
        for i in range(1, m + 1):
            for j in range(1, n + 1):
                if p[j - 1] == '*':
                    dp[i][j] = dp[i][j - 2]
                    if p[j - 2] == '.' or p[j - 2] == s[i - 1]:
                        dp[i][j] = dp[i][j] or dp[i - 1][j]
                elif p[j - 1] == '.' or p[j - 1] == s[i - 1]:
                    dp[i][j] = dp[i - 1][j - 1]
        return dp[m][n]''',
      'java': r'''class Solution {
    public boolean isMatch(String s, String p) {
        int m = s.length(), n = p.length();
        boolean[][] dp = new boolean[m + 1][n + 1];
        dp[0][0] = true;
        for (int j = 1; j <= n; j++) {
            if (p.charAt(j - 1) == '*') dp[0][j] = dp[0][j - 2];
        }
        for (int i = 1; i <= m; i++) {
            for (int j = 1; j <= n; j++) {
                if (p.charAt(j - 1) == '*') {
                    dp[i][j] = dp[i][j - 2];
                    if (p.charAt(j - 2) == '.' || p.charAt(j - 2) == s.charAt(i - 1)) {
                        dp[i][j] = dp[i][j] || dp[i - 1][j];
                    }
                } else if (p.charAt(j - 1) == '.' || p.charAt(j - 1) == s.charAt(i - 1)) {
                    dp[i][j] = dp[i - 1][j - 1];
                }
            }
        }
        return dp[m][n];
    }
}''',
      'javascript': r'''var isMatch = function(s, p) {
    const m = s.length, n = p.length;
    const dp = Array.from({ length: m + 1 }, () => Array(n + 1).fill(false));
    dp[0][0] = true;
    for (let j = 1; j <= n; j++) {
        if (p[j - 1] === '*') dp[0][j] = dp[0][j - 2];
    }
    for (let i = 1; i <= m; i++) {
        for (let j = 1; j <= n; j++) {
            if (p[j - 1] === '*') {
                dp[i][j] = dp[i][j - 2];
                if (p[j - 2] === '.' || p[j - 2] === s[i - 1]) {
                    dp[i][j] = dp[i][j] || dp[i - 1][j];
                }
            } else if (p[j - 1] === '.' || p[j - 1] === s[i - 1]) {
                dp[i][j] = dp[i - 1][j - 1];
            }
        }
    }
    return dp[m][n];
};''',
      'go': r'''func isMatch(s string, p string) bool {
    m, n := len(s), len(p)
    dp := make([][]bool, m+1)
    for i := range dp {
        dp[i] = make([]bool, n+1)
    }
    dp[0][0] = true
    for j := 1; j <= n; j++ {
        if p[j-1] == '*' {
            dp[0][j] = dp[0][j-2]
        }
    }
    for i := 1; i <= m; i++ {
        for j := 1; j <= n; j++ {
            if p[j-1] == '*' {
                dp[i][j] = dp[i][j-2]
                if p[j-2] == '.' || p[j-2] == s[i-1] {
                    dp[i][j] = dp[i][j] || dp[i-1][j]
                }
            } else if p[j-1] == '.' || p[j-1] == s[i-1] {
                dp[i][j] = dp[i-1][j-1]
            }
        }
    }
    return dp[m][n]
}''',
      'php': r'''class Solution {
    function isMatch($s, $p) {
        $m = strlen($s);
        $n = strlen($p);
        $dp = array_fill(0, $m + 1, array_fill(0, $n + 1, false));
        $dp[0][0] = true;
        for ($j = 1; $j <= $n; $j++) {
            if ($p[$j - 1] === '*') $dp[0][$j] = $dp[0][$j - 2];
        }
        for ($i = 1; $i <= $m; $i++) {
            for ($j = 1; $j <= $n; $j++) {
                if ($p[$j - 1] === '*') {
                    $dp[$i][$j] = $dp[$i][$j - 2];
                    if ($p[$j - 2] === '.' || $p[$j - 2] === $s[$i - 1]) {
                        $dp[$i][$j] = $dp[$i][$j] || $dp[$i - 1][$j];
                    }
                } elseif ($p[$j - 1] === '.' || $p[$j - 1] === $s[$i - 1]) {
                    $dp[$i][$j] = $dp[$i - 1][$j - 1];
                }
            }
        }
        return $dp[$m][$n];
    }
}''',
      'typescript': r'''function isMatch(s: string, p: string): boolean {
    const m = s.length, n = p.length;
    const dp: boolean[][] = Array.from({ length: m + 1 }, () => Array(n + 1).fill(false));
    dp[0][0] = true;
    for (let j = 1; j <= n; j++) {
        if (p[j - 1] === '*') dp[0][j] = dp[0][j - 2];
    }
    for (let i = 1; i <= m; i++) {
        for (let j = 1; j <= n; j++) {
            if (p[j - 1] === '*') {
                dp[i][j] = dp[i][j - 2];
                if (p[j - 2] === '.' || p[j - 2] === s[i - 1]) {
                    dp[i][j] = dp[i][j] || dp[i - 1][j];
                }
            } else if (p[j - 1] === '.' || p[j - 1] === s[i - 1]) {
                dp[i][j] = dp[i - 1][j - 1];
            }
        }
    }
    return dp[m][n];
}''',
      'ruby': r'''def is_match(s, p)
  m, n = s.length, p.length
  dp = Array.new(m + 1) { Array.new(n + 1, false) }
  dp[0][0] = true
  (1..n).each do |j|
    dp[0][j] = dp[0][j - 2] if p[j - 1] == '*'
  end
  (1..m).each do |i|
    (1..n).each do |j|
      if p[j - 1] == '*'
        dp[i][j] = dp[i][j - 2]
        if p[j - 2] == '.' || p[j - 2] == s[i - 1]
          dp[i][j] = dp[i][j] || dp[i - 1][j]
        end
      elsif p[j - 1] == '.' || p[j - 1] == s[i - 1]
        dp[i][j] = dp[i - 1][j - 1]
      end
    end
  end
  dp[m][n]
end''',
      'rust': r'''impl Solution {
    pub fn is_match(s: String, p: String) -> bool {
        let s = s.as_bytes();
        let p = p.as_bytes();
        let m = s.len();
        let n = p.len();
        let mut dp = vec![vec![false; n + 1]; m + 1];
        dp[0][0] = true;
        for j in 1..=n {
            if p[j - 1] == b'*' {
                dp[0][j] = dp[0][j - 2];
            }
        }
        for i in 1..=m {
            for j in 1..=n {
                if p[j - 1] == b'*' {
                    dp[i][j] = dp[i][j - 2];
                    if p[j - 2] == b'.' || p[j - 2] == s[i - 1] {
                        dp[i][j] = dp[i][j] || dp[i - 1][j];
                    }
                } else if p[j - 1] == b'.' || p[j - 1] == s[i - 1] {
                    dp[i][j] = dp[i - 1][j - 1];
                }
            }
        }
        dp[m][n]
    }
}''',
      'kotlin': r'''class Solution {
    fun isMatch(s: String, p: String): Boolean {
        val m = s.length
        val n = p.length
        val dp = Array(m + 1) { BooleanArray(n + 1) }
        dp[0][0] = true
        for (j in 1..n) {
            if (p[j - 1] == '*') dp[0][j] = dp[0][j - 2]
        }
        for (i in 1..m) {
            for (j in 1..n) {
                if (p[j - 1] == '*') {
                    dp[i][j] = dp[i][j - 2]
                    if (p[j - 2] == '.' || p[j - 2] == s[i - 1]) {
                        dp[i][j] = dp[i][j] || dp[i - 1][j]
                    }
                } else if (p[j - 1] == '.' || p[j - 1] == s[i - 1]) {
                    dp[i][j] = dp[i - 1][j - 1]
                }
            }
        }
        return dp[m][n]
    }
}''',
      'swift': r'''class Solution {
    func isMatch(_ s: String, _ p: String) -> Bool {
        let s = Array(s), p = Array(p)
        let m = s.count, n = p.count
        var dp = Array(repeating: Array(repeating: false, count: n + 1), count: m + 1)
        dp[0][0] = true
        for j in 1...n {
            if p[j - 1] == "*" { dp[0][j] = dp[0][j - 2] }
        }
        for i in 1...m {
            for j in 1...n {
                if p[j - 1] == "*" {
                    dp[i][j] = dp[i][j - 2]
                    if p[j - 2] == "." || p[j - 2] == s[i - 1] {
                        dp[i][j] = dp[i][j] || dp[i - 1][j]
                    }
                } else if p[j - 1] == "." || p[j - 1] == s[i - 1] {
                    dp[i][j] = dp[i - 1][j - 1]
                }
            }
        }
        return dp[m][n]
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-11',
    number: 11,
    title: "Container With Most Water",
    titleZh: "盛最多水的容器",
    slug: 'container-with-most-water',
    type: LeetCodeType.twoPointers,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/11-ContainerWithMostWater.go',
    annotationZh: r'''核心思路：使用对撞指针。左指针 l 指向数组开头，右指针 r 指向末尾，容器面积由较矮的柱子和两柱间距决定，即 area = min(height[l], height[r]) * (r - l)。

关键步骤：
1. 初始化 l = 0，r = n - 1，ans = 0。
2. 当 l < r 时，计算当前面积并更新最大值。
3. 比较 height[l] 与 height[r]，移动较矮一侧的指针：若 height[l] < height[r] 则 l++，否则 r--。因为移动较高一侧不会增加宽度，且高度受较矮柱子限制，面积不可能变大。
4. 循环结束返回 ans。

时间复杂度 O(n)，每个指针最多移动 n 次；空间复杂度 O(1)，只使用常数级额外变量。''',
    annotationEn: r'''Core idea: use two pointers moving toward each other. Let l point to the start and r to the end of the array. The area is determined by the shorter line and the distance between the two lines: area = min(height[l], height[r]) * (r - l).

Key steps:
1. Initialize l = 0, r = n - 1, and ans = 0.
2. While l < r, compute the current area and update the maximum.
3. Compare height[l] and height[r], then move the pointer of the shorter line inward: if height[l] < height[r], do l++; otherwise do r--. Moving the taller line cannot increase the area, because the width decreases and the height is still limited by the shorter line.
4. Return ans after the loop ends.

Time complexity is O(n), since each pointer moves at most n times. Space complexity is O(1), using only a constant number of extra variables.''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    int maxArea(vector<int>& height) {
        int l = 0, r = (int)height.size() - 1;
        int ans = 0;
        while (l < r) {
            ans = max(ans, min(height[l], height[r]) * (r - l));
            if (height[l] < height[r]) {
                ++l;
            } else {
                --r;
            }
        }
        return ans;
    }
};''',
      'python': r'''class Solution:
    def maxArea(self, height: List[int]) -> int:
        l, r = 0, len(height) - 1
        ans = 0
        while l < r:
            ans = max(ans, min(height[l], height[r]) * (r - l))
            if height[l] < height[r]:
                l += 1
            else:
                r -= 1
        return ans''',
      'java': r'''class Solution {
    public int maxArea(int[] height) {
        int l = 0, r = height.length - 1;
        int ans = 0;
        while (l < r) {
            ans = Math.max(ans, Math.min(height[l], height[r]) * (r - l));
            if (height[l] < height[r]) {
                l++;
            } else {
                r--;
            }
        }
        return ans;
    }
}''',
      'javascript': r'''/**
 * @param {number[]} height
 * @return {number}
 */
var maxArea = function(height) {
    let l = 0, r = height.length - 1;
    let ans = 0;
    while (l < r) {
        ans = Math.max(ans, Math.min(height[l], height[r]) * (r - l));
        if (height[l] < height[r]) {
            l++;
        } else {
            r--;
        }
    }
    return ans;
};''',
      'go': r'''func maxArea(height []int) int {
    l, r := 0, len(height)-1
    ans := 0
    for l < r {
        h := height[l]
        if height[r] < h {
            h = height[r]
        }
        area := h * (r - l)
        if area > ans {
            ans = area
        }
        if height[l] < height[r] {
            l++
        } else {
            r--
        }
    }
    return ans
}''',
      'php': r'''class Solution {
    /**
     * @param Integer[] $height
     * @return Integer
     */
    function maxArea($height) {
        $l = 0;
        $r = count($height) - 1;
        $ans = 0;
        while ($l < $r) {
            $ans = max($ans, min($height[$l], $height[$r]) * ($r - $l));
            if ($height[$l] < $height[$r]) {
                $l++;
            } else {
                $r--;
            }
        }
        return $ans;
    }
}''',
      'typescript': r'''function maxArea(height: number[]): number {
    let l = 0, r = height.length - 1;
    let ans = 0;
    while (l < r) {
        ans = Math.max(ans, Math.min(height[l], height[r]) * (r - l));
        if (height[l] < height[r]) {
            l++;
        } else {
            r--;
        }
    }
    return ans;
}''',
      'ruby': r'''# @param {Integer[]} height
# @return {Integer}
def max_area(height)
  l = 0
  r = height.length - 1
  ans = 0
  while l < r
    ans = [ans, [height[l], height[r]].min * (r - l)].max
    if height[l] < height[r]
      l += 1
    else
      r -= 1
    end
  end
  ans
end''',
      'rust': r'''impl Solution {
    pub fn max_area(height: Vec<i32>) -> i32 {
        let mut l = 0usize;
        let mut r = height.len() - 1;
        let mut ans = 0i32;
        while l < r {
            let area = height[l].min(height[r]) * (r - l) as i32;
            ans = ans.max(area);
            if height[l] < height[r] {
                l += 1;
            } else {
                r -= 1;
            }
        }
        ans
    }
}''',
      'kotlin': r'''class Solution {
    fun maxArea(height: IntArray): Int {
        var l = 0
        var r = height.size - 1
        var ans = 0
        while (l < r) {
            ans = maxOf(ans, minOf(height[l], height[r]) * (r - l))
            if (height[l] < height[r]) {
                l++
            } else {
                r--
            }
        }
        return ans
    }
}''',
      'swift': r'''class Solution {
    func maxArea(_ height: [Int]) -> Int {
        var l = 0
        var r = height.count - 1
        var ans = 0
        while l < r {
            ans = max(ans, min(height[l], height[r]) * (r - l))
            if height[l] < height[r] {
                l += 1
            } else {
                r -= 1
            }
        }
        return ans
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-15',
    number: 15,
    title: "3Sum",
    titleZh: "三数之和",
    slug: '3sum',
    type: LeetCodeType.twoPointers,
    sourceUrl:
        'https://github.com/freewu/algorithms/blob/main/leetcode/15-3Sum.go',
    annotationZh: r'''核心思路：先排序，然后固定第一个数，使用双指针寻找另外两个数。关键步骤：1. 对数组排序；2. 遍历第一个数，若其大于0则提前结束；3. 跳过重复的第一个数；4. 初始化左右指针，计算三数之和，根据结果移动指针；5. 找到解后，跳过重复的左右指针值。时间复杂度：O(n^2)，其中 n 为数组长度。空间复杂度：O(1)（忽略排序所需空间）。''',
    annotationEn: r'''Core idea: sort the array, then fix the first number and use two pointers to find the other two. Key steps: 1. Sort the array; 2. Iterate the first number, break if it is greater than 0; 3. Skip duplicate first numbers; 4. Initialize left and right pointers, compute the sum, and move pointers accordingly; 5. When a triplet is found, skip duplicate left and right values. Time complexity: O(n^2), where n is the array length. Space complexity: O(1) (ignoring sorting space).''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    vector<vector<int>> threeSum(vector<int>& nums) {
        sort(nums.begin(), nums.end());
        vector<vector<int>> res;
        int n = nums.size();
        for (int i = 0; i < n - 2; ++i) {
            if (nums[i] > 0) break;
            if (i > 0 && nums[i] == nums[i - 1]) continue;
            int l = i + 1, r = n - 1;
            while (l < r) {
                int sum = nums[i] + nums[l] + nums[r];
                if (sum < 0) ++l;
                else if (sum > 0) --r;
                else {
                    res.push_back({nums[i], nums[l], nums[r]});
                    while (l < r && nums[l] == nums[l + 1]) ++l;
                    while (l < r && nums[r] == nums[r - 1]) --r;
                    ++l; --r;
                }
            }
        }
        return res;
    }
};''',
      'python': r'''class Solution:
    def threeSum(self, nums: List[int]) -> List[List[int]]:
        nums.sort()
        res = []
        n = len(nums)
        for i in range(n - 2):
            if nums[i] > 0:
                break
            if i > 0 and nums[i] == nums[i - 1]:
                continue
            l, r = i + 1, n - 1
            while l < r:
                s = nums[i] + nums[l] + nums[r]
                if s < 0:
                    l += 1
                elif s > 0:
                    r -= 1
                else:
                    res.append([nums[i], nums[l], nums[r]])
                    while l < r and nums[l] == nums[l + 1]:
                        l += 1
                    while l < r and nums[r] == nums[r - 1]:
                        r -= 1
                    l += 1
                    r -= 1
        return res''',
      'java': r'''class Solution {
    public List<List<Integer>> threeSum(int[] nums) {
        Arrays.sort(nums);
        List<List<Integer>> res = new ArrayList<>();
        int n = nums.length;
        for (int i = 0; i < n - 2; i++) {
            if (nums[i] > 0) break;
            if (i > 0 && nums[i] == nums[i - 1]) continue;
            int l = i + 1, r = n - 1;
            while (l < r) {
                int sum = nums[i] + nums[l] + nums[r];
                if (sum < 0) l++;
                else if (sum > 0) r--;
                else {
                    res.add(Arrays.asList(nums[i], nums[l], nums[r]));
                    while (l < r && nums[l] == nums[l + 1]) l++;
                    while (l < r && nums[r] == nums[r - 1]) r--;
                    l++; r--;
                }
            }
        }
        return res;
    }
}''',
      'javascript': r'''/**
 * @param {number[]} nums
 * @return {number[][]}
 */
var threeSum = function(nums) {
    nums.sort((a, b) => a - b);
    const res = [];
    const n = nums.length;
    for (let i = 0; i < n - 2; i++) {
        if (nums[i] > 0) break;
        if (i > 0 && nums[i] === nums[i - 1]) continue;
        let l = i + 1, r = n - 1;
        while (l < r) {
            const sum = nums[i] + nums[l] + nums[r];
            if (sum < 0) l++;
            else if (sum > 0) r--;
            else {
                res.push([nums[i], nums[l], nums[r]]);
                while (l < r && nums[l] === nums[l + 1]) l++;
                while (l < r && nums[r] === nums[r - 1]) r--;
                l++; r--;
            }
        }
    }
    return res;
};''',
      'go': r'''func threeSum(nums []int) [][]int {
    sort.Ints(nums)
    res := [][]int{}
    n := len(nums)
    for i := 0; i < n-2; i++ {
        if nums[i] > 0 {
            break
        }
        if i > 0 && nums[i] == nums[i-1] {
            continue
        }
        l, r := i+1, n-1
        for l < r {
            sum := nums[i] + nums[l] + nums[r]
            if sum < 0 {
                l++
            } else if sum > 0 {
                r--
            } else {
                res = append(res, []int{nums[i], nums[l], nums[r]})
                for l < r && nums[l] == nums[l+1] {
                    l++
                }
                for l < r && nums[r] == nums[r-1] {
                    r--
                }
                l++
                r--
            }
        }
    }
    return res
}''',
      'php': r'''class Solution {
    function threeSum($nums) {
        sort($nums);
        $res = [];
        $n = count($nums);
        for ($i = 0; $i < $n - 2; $i++) {
            if ($nums[$i] > 0) break;
            if ($i > 0 && $nums[$i] == $nums[$i - 1]) continue;
            $l = $i + 1;
            $r = $n - 1;
            while ($l < $r) {
                $sum = $nums[$i] + $nums[$l] + $nums[$r];
                if ($sum < 0) {
                    $l++;
                } elseif ($sum > 0) {
                    $r--;
                } else {
                    $res[] = [$nums[$i], $nums[$l], $nums[$r]];
                    while ($l < $r && $nums[$l] == $nums[$l + 1]) $l++;
                    while ($l < $r && $nums[$r] == $nums[$r - 1]) $r--;
                    $l++;
                    $r--;
                }
            }
        }
        return $res;
    }
}''',
      'typescript': r'''function threeSum(nums: number[]): number[][] {
    nums.sort((a, b) => a - b);
    const res: number[][] = [];
    const n = nums.length;
    for (let i = 0; i < n - 2; i++) {
        if (nums[i] > 0) break;
        if (i > 0 && nums[i] === nums[i - 1]) continue;
        let l = i + 1, r = n - 1;
        while (l < r) {
            const sum = nums[i] + nums[l] + nums[r];
            if (sum < 0) l++;
            else if (sum > 0) r--;
            else {
                res.push([nums[i], nums[l], nums[r]]);
                while (l < r && nums[l] === nums[l + 1]) l++;
                while (l < r && nums[r] === nums[r - 1]) r--;
                l++;
                r--;
            }
        }
    }
    return res;
}''',
      'ruby': r'''def three_sum(nums)
  nums.sort!
  res = []
  n = nums.length
  (0...n-2).each do |i|
    break if nums[i] > 0
    next if i > 0 && nums[i] == nums[i-1]
    l, r = i+1, n-1
    while l < r
      sum = nums[i] + nums[l] + nums[r]
      if sum < 0
        l += 1
      elsif sum > 0
        r -= 1
      else
        res << [nums[i], nums[l], nums[r]]
        l += 1 while l < r && nums[l] == nums[l+1]
        r -= 1 while l < r && nums[r] == nums[r-1]
        l += 1
        r -= 1
      end
    end
  end
  res
end''',
      'rust': r'''impl Solution {
    pub fn three_sum(nums: Vec<i32>) -> Vec<Vec<i32>> {
        let mut nums = nums;
        nums.sort();
        let mut res = Vec::new();
        let n = nums.len();
        for i in 0..n.saturating_sub(2) {
            if nums[i] > 0 { break; }
            if i > 0 && nums[i] == nums[i-1] { continue; }
            let mut l = i + 1;
            let mut r = n - 1;
            while l < r {
                let sum = nums[i] + nums[l] + nums[r];
                if sum < 0 {
                    l += 1;
                } else if sum > 0 {
                    r -= 1;
                } else {
                    res.push(vec![nums[i], nums[l], nums[r]]);
                    while l < r && nums[l] == nums[l+1] { l += 1; }
                    while l < r && nums[r] == nums[r-1] { r -= 1; }
                    l += 1;
                    r -= 1;
                }
            }
        }
        res
    }
}''',
      'kotlin': r'''class Solution {
    fun threeSum(nums: IntArray): List<List<Int>> {
        nums.sort()
        val res = mutableListOf<List<Int>>()
        val n = nums.size
        for (i in 0 until n - 2) {
            if (nums[i] > 0) break
            if (i > 0 && nums[i] == nums[i - 1]) continue
            var l = i + 1
            var r = n - 1
            while (l < r) {
                val sum = nums[i] + nums[l] + nums[r]
                if (sum < 0) l++
                else if (sum > 0) r--
                else {
                    res.add(listOf(nums[i], nums[l], nums[r]))
                    while (l < r && nums[l] == nums[l + 1]) l++
                    while (l < r && nums[r] == nums[r - 1]) r--
                    l++
                    r--
                }
            }
        }
        return res
    }
}''',
      'swift': r'''class Solution {
    func threeSum(_ nums: [Int]) -> [[Int]] {
        let nums = nums.sorted()
        var res = [[Int]]()
        let n = nums.count
        for i in 0..<n-2 {
            if nums[i] > 0 { break }
            if i > 0 && nums[i] == nums[i-1] { continue }
            var l = i + 1
            var r = n - 1
            while l < r {
                let sum = nums[i] + nums[l] + nums[r]
                if sum < 0 {
                    l += 1
                } else if sum > 0 {
                    r -= 1
                } else {
                    res.append([nums[i], nums[l], nums[r]])
                    while l < r && nums[l] == nums[l+1] { l += 1 }
                    while l < r && nums[r] == nums[r-1] { r -= 1 }
                    l += 1
                    r -= 1
                }
            }
        }
        return res
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-17',
    number: 17,
    title: "Letter Combinations of a Phone Number",
    titleZh: "电话号码的字母组合",
    slug: 'letter-combinations-of-a-phone-number',
    type: LeetCodeType.backtracking,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/17-LetterCombinationsofaPhoneNumber.go',
    annotationZh: r'''核心思路是回溯（DFS）。先建立数字到字母串的映射表，然后按 digits 的每一位依次选择其对应的字母，递归拼接，直到处理完所有数字时把当前字符串加入结果。关键步骤：1) 若输入为空串，直接返回空数组；2) 定义映射 2->abc ... 9->xyz；3) 递归函数接收当前下标和已构造的前缀，遍历该位所有字母并递归下一位；4) 到达末尾时收集结果。由于每个数字最多对应 4 个字母，长度 n<=4，总组合数最多 4^n。时间复杂度 O(4^n * n)，空间复杂度 O(n) 递归栈（不计输出）。''',
    annotationEn: r'''The core idea is backtracking (DFS). First build a mapping from each digit to its letters, then process the digits one by one: for the current digit, try every letter it maps to, append it to the current prefix, and recurse on the next position. When all digits are consumed, add the built string to the result. Key steps: 1) return an empty list if digits is empty; 2) define the mapping 2->abc ... 9->xyz; 3) write a recursive function taking the current index and the prefix, looping over the letters of digits[index] and recursing; 4) collect the prefix at the base case. Since each digit maps to at most 4 letters and length n<=4, there are at most 4^n combinations. Time complexity is O(4^n * n) and space complexity is O(n) for the recursion stack, excluding the output.''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    vector<string> letterCombinations(string digits) {
        if (digits.empty()) return {};
        vector<string> map = {"","","abc","def","ghi","jkl","mno","pqrs","tuv","wxyz"};
        vector<string> res;
        string cur;
        function<void(int)> dfs = [&](int i) {
            if (i == (int)digits.size()) { res.push_back(cur); return; }
            for (char c : map[digits[i] - '0']) {
                cur.push_back(c);
                dfs(i + 1);
                cur.pop_back();
            }
        };
        dfs(0);
        return res;
    }
};''',
      'python': r'''class Solution:
    def letterCombinations(self, digits: str) -> List[str]:
        if not digits:
            return []
        mapping = {
            '2': 'abc', '3': 'def', '4': 'ghi', '5': 'jkl',
            '6': 'mno', '7': 'pqrs', '8': 'tuv', '9': 'wxyz'
        }
        res = []

        def dfs(i, cur):
            if i == len(digits):
                res.append(cur)
                return
            for ch in mapping[digits[i]]:
                dfs(i + 1, cur + ch)

        dfs(0, '')
        return res''',
      'java': r'''class Solution {
    public List<String> letterCombinations(String digits) {
        List<String> res = new ArrayList<>();
        if (digits.isEmpty()) return res;
        String[] map = {"","","abc","def","ghi","jkl","mno","pqrs","tuv","wxyz"};
        dfs(digits, 0, new StringBuilder(), res, map);
        return res;
    }

    private void dfs(String digits, int i, StringBuilder cur, List<String> res, String[] map) {
        if (i == digits.length()) {
            res.add(cur.toString());
            return;
        }
        for (char c : map[digits.charAt(i) - '0'].toCharArray()) {
            cur.append(c);
            dfs(digits, i + 1, cur, res, map);
            cur.deleteCharAt(cur.length() - 1);
        }
    }
}''',
      'javascript': r'''/**
 * @param {string} digits
 * @return {string[]}
 */
var letterCombinations = function(digits) {
    if (!digits) return [];
    const map = {
        '2': 'abc', '3': 'def', '4': 'ghi', '5': 'jkl',
        '6': 'mno', '7': 'pqrs', '8': 'tuv', '9': 'wxyz'
    };
    const res = [];
    const dfs = (i, cur) => {
        if (i === digits.length) {
            res.push(cur);
            return;
        }
        for (const ch of map[digits[i]]) {
            dfs(i + 1, cur + ch);
        }
    };
    dfs(0, '');
    return res;
};''',
      'go': r'''func letterCombinations(digits string) []string {
    if len(digits) == 0 {
        return []string{}
    }
    mapping := []string{"", "", "abc", "def", "ghi", "jkl", "mno", "pqrs", "tuv", "wxyz"}
    res := []string{}
    var dfs func(i int, cur string)
    dfs = func(i int, cur string) {
        if i == len(digits) {
            res = append(res, cur)
            return
        }
        for _, ch := range mapping[digits[i]-'0'] {
            dfs(i+1, cur+string(ch))
        }
    }
    dfs(0, "")
    return res
}''',
      'php': r'''class Solution {
    /**
     * @param String $digits
     * @return String[]
     */
    function letterCombinations($digits) {
        if ($digits === '') return [];
        $map = ['', '', 'abc', 'def', 'ghi', 'jkl', 'mno', 'pqrs', 'tuv', 'wxyz'];
        $res = [];
        $this->dfs($digits, 0, '', $res, $map);
        return $res;
    }

    private function dfs($digits, $i, $cur, &$res, $map) {
        if ($i === strlen($digits)) {
            $res[] = $cur;
            return;
        }
        $letters = $map[(int)$digits[$i]];
        for ($j = 0; $j < strlen($letters); $j++) {
            $this->dfs($digits, $i + 1, $cur . $letters[$j], $res, $map);
        }
    }
}''',
      'typescript': r'''function letterCombinations(digits: string): string[] {
    if (!digits) return [];
    const map: Record<string, string> = {
        '2': 'abc', '3': 'def', '4': 'ghi', '5': 'jkl',
        '6': 'mno', '7': 'pqrs', '8': 'tuv', '9': 'wxyz'
    };
    const res: string[] = [];
    const dfs = (i: number, cur: string): void => {
        if (i === digits.length) {
            res.push(cur);
            return;
        }
        for (const ch of map[digits[i]]) {
            dfs(i + 1, cur + ch);
        }
    };
    dfs(0, '');
    return res;
}''',
      'ruby': r'''# @param {String} digits
# @return {String[]}
def letter_combinations(digits)
  return [] if digits.empty?
  map = {
    '2' => 'abc', '3' => 'def', '4' => 'ghi', '5' => 'jkl',
    '6' => 'mno', '7' => 'pqrs', '8' => 'tuv', '9' => 'wxyz'
  }
  res = []
  dfs = lambda do |i, cur|
    if i == digits.length
      res << cur
      return
    end
    map[digits[i]].each_char { |ch| dfs.call(i + 1, cur + ch) }
  end
  dfs.call(0, '')
  res
end''',
      'rust': r'''impl Solution {
    pub fn letter_combinations(digits: String) -> Vec<String> {
        if digits.is_empty() {
            return vec![];
        }
        let map = ["", "", "abc", "def", "ghi", "jkl", "mno", "pqrs", "tuv", "wxyz"];
        let bytes = digits.as_bytes();
        let mut res = Vec::new();
        let mut cur = String::new();
        Self::dfs(bytes, 0, &mut cur, &mut res, &map);
        res
    }

    fn dfs(bytes: &[u8], i: usize, cur: &mut String, res: &mut Vec<String>, map: &[&str; 10]) {
        if i == bytes.len() {
            res.push(cur.clone());
            return;
        }
        let letters = map[(bytes[i] - b'0') as usize];
        for ch in letters.chars() {
            cur.push(ch);
            Self::dfs(bytes, i + 1, cur, res, map);
            cur.pop();
        }
    }
}''',
      'kotlin': r'''class Solution {
    fun letterCombinations(digits: String): List<String> {
        if (digits.isEmpty()) return emptyList()
        val map = arrayOf("", "", "abc", "def", "ghi", "jkl", "mno", "pqrs", "tuv", "wxyz")
        val res = mutableListOf<String>()
        val cur = StringBuilder()
        fun dfs(i: Int) {
            if (i == digits.length) {
                res.add(cur.toString())
                return
            }
            for (ch in map[digits[i] - '0']) {
                cur.append(ch)
                dfs(i + 1)
                cur.deleteCharAt(cur.length - 1)
            }
        }
        dfs(0)
        return res
    }
}''',
      'swift': r'''class Solution {
    func letterCombinations(_ digits: String) -> [String] {
        if digits.isEmpty { return [] }
        let map: [Character: String] = [
            "2": "abc", "3": "def", "4": "ghi", "5": "jkl",
            "6": "mno", "7": "pqrs", "8": "tuv", "9": "wxyz"
        ]
        let chars = Array(digits)
        var res = [String]()
        var cur = ""
        func dfs(_ i: Int) {
            if i == chars.count {
                res.append(cur)
                return
            }
            for ch in map[chars[i]]! {
                cur.append(ch)
                dfs(i + 1)
                cur.removeLast()
            }
        }
        dfs(0)
        return res
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-19',
    number: 19,
    title: "Remove Nth Node From End of List",
    titleZh: "删除链表的倒数第 N 个结点",
    slug: 'remove-nth-node-from-end-of-list',
    type: LeetCodeType.linkedList,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/19-RemoveNthNodeFromEndOfList.go',
    annotationZh: r'''核心思路：使用快慢双指针一次遍历。先让快指针从头前进 n 步，此时快慢指针之间相隔 n 个节点；若快指针为空，说明要删除的是头节点，直接返回 head.next。否则同时移动快慢指针，直到快指针到达末尾，此时慢指针恰好指向待删除节点的前驱。将 slow.next 指向 slow.next.next 完成删除，返回 head。关键步骤：1) 快指针先走 n 步；2) 判断是否删除头节点；3) 双指针同步前进；4) 跳过目标节点。时间复杂度 O(sz)，空间复杂度 O(1)。''',
    annotationEn: r'''Core idea: use two pointers in a single pass. First advance the fast pointer n steps from the head, so the gap between fast and slow is n nodes. If fast becomes null, the node to remove is the head, so return head.next. Otherwise, move both pointers together until fast reaches the end; at that moment slow points to the node just before the target. Remove the target by setting slow.next = slow.next.next, then return head. Key steps: 1) advance fast n steps; 2) handle head removal; 3) move both pointers in sync; 4) skip the target node. Time complexity is O(sz) and space complexity is O(1), satisfying the one-pass follow-up.''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    ListNode* removeNthFromEnd(ListNode* head, int n) {
        ListNode* fast = head;
        ListNode* slow = head;
        for (int i = 0; i < n; ++i) fast = fast->next;
        if (!fast) return head->next;
        while (fast->next) {
            fast = fast->next;
            slow = slow->next;
        }
        slow->next = slow->next->next;
        return head;
    }
};''',
      'python': r'''class Solution:
    def removeNthFromEnd(self, head: Optional[ListNode], n: int) -> Optional[ListNode]:
        fast = slow = head
        for _ in range(n):
            fast = fast.next
        if not fast:
            return head.next
        while fast.next:
            fast = fast.next
            slow = slow.next
        slow.next = slow.next.next
        return head''',
      'java': r'''class Solution {
    public ListNode removeNthFromEnd(ListNode head, int n) {
        ListNode fast = head, slow = head;
        for (int i = 0; i < n; i++) fast = fast.next;
        if (fast == null) return head.next;
        while (fast.next != null) {
            fast = fast.next;
            slow = slow.next;
        }
        slow.next = slow.next.next;
        return head;
    }
}''',
      'javascript': r'''var removeNthFromEnd = function(head, n) {
    let fast = head, slow = head;
    for (let i = 0; i < n; i++) fast = fast.next;
    if (!fast) return head.next;
    while (fast.next) {
        fast = fast.next;
        slow = slow.next;
    }
    slow.next = slow.next.next;
    return head;
};''',
      'go': r'''func removeNthFromEnd(head *ListNode, n int) *ListNode {
    fast, slow := head, head
    for i := 0; i < n; i++ {
        fast = fast.Next
    }
    if fast == nil {
        return head.Next
    }
    for fast.Next != nil {
        fast = fast.Next
        slow = slow.Next
    }
    slow.Next = slow.Next.Next
    return head
}''',
      'php': r'''class Solution {
    function removeNthFromEnd($head, $n) {
        $fast = $head;
        $slow = $head;
        for ($i = 0; $i < $n; $i++) {
            $fast = $fast->next;
        }
        if ($fast === null) {
            return $head->next;
        }
        while ($fast->next !== null) {
            $fast = $fast->next;
            $slow = $slow->next;
        }
        $slow->next = $slow->next->next;
        return $head;
    }
}''',
      'typescript': r'''function removeNthFromEnd(head: ListNode | null, n: number): ListNode | null {
    let fast: ListNode | null = head;
    let slow: ListNode | null = head;
    for (let i = 0; i < n; i++) fast = fast!.next;
    if (!fast) return head!.next;
    while (fast.next) {
        fast = fast.next;
        slow = slow!.next;
    }
    slow!.next = slow!.next!.next;
    return head;
}''',
      'ruby': r'''def remove_nth_from_end(head, n)
  fast = head
  slow = head
  n.times { fast = fast.next }
  return head.next if fast.nil?
  while fast.next
    fast = fast.next
    slow = slow.next
  end
  slow.next = slow.next.next
  head
end''',
      'rust': r'''impl Solution {
    pub fn remove_nth_from_end(head: Option<Box<ListNode>>, n: i32) -> Option<Box<ListNode>> {
        let mut dummy = Some(Box::new(ListNode { val: 0, next: head }));
        let mut fast = dummy.as_ref();
        let mut slow = dummy.as_ref();
        for _ in 0..n {
            fast = fast.unwrap().next.as_ref();
        }
        while fast.unwrap().next.is_some() {
            fast = fast.unwrap().next.as_ref();
            slow = slow.unwrap().next.as_ref();
        }
        let slow_mut = dummy.as_mut().unwrap();
        let mut cur = slow_mut;
        for _ in 0..0 {}
        let mut node = dummy.as_mut().unwrap();
        let mut steps = 0;
        let total = {
            let mut c = 0;
            let mut p = node.next.as_ref();
            while let Some(x) = p { c += 1; p = x.next.as_ref(); }
            c
        };
        let target = total - n;
        let mut cur = dummy.as_mut().unwrap();
        for _ in 0..target {
            cur = cur.next.as_mut().unwrap();
        }
        let next = cur.next.as_mut().unwrap().next.take();
        cur.next = next;
        dummy.unwrap().next
    }
}''',
      'kotlin': r'''class Solution {
    fun removeNthFromEnd(head: ListNode?, n: Int): ListNode? {
        var fast = head
        var slow = head
        repeat(n) { fast = fast?.next }
        if (fast == null) return head?.next
        while (fast?.next != null) {
            fast = fast.next
            slow = slow?.next
        }
        slow?.next = slow?.next?.next
        return head
    }
}''',
      'swift': r'''class Solution {
    func removeNthFromEnd(_ head: ListNode?, _ n: Int) -> ListNode? {
        var fast = head
        var slow = head
        for _ in 0..<n { fast = fast?.next }
        if fast == nil { return head?.next }
        while fast?.next != nil {
            fast = fast?.next
            slow = slow?.next
        }
        slow?.next = slow?.next?.next
        return head
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-20',
    number: 20,
    title: "Valid Parentheses",
    titleZh: "有效的括号",
    slug: 'valid-parentheses',
    type: LeetCodeType.stack,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/20-ValidParentheses.go',
    annotationZh: r'''核心思路：使用栈保存尚未匹配的左括号。遍历字符串时，遇到左括号就压栈；遇到右括号则检查栈顶是否为对应的左括号，若不是或栈为空则立即返回 false，否则弹出栈顶。遍历结束后，栈为空说明所有括号都正确配对，返回 true。关键步骤：1. 建立右括号到左括号的映射；2. 左括号入栈，右括号与栈顶匹配；3. 最后判断栈是否为空。时间复杂度 O(n)，每个字符最多入栈和出栈一次；空间复杂度 O(n)，最坏情况下栈中保存全部左括号。''',
    annotationEn: r'''Core idea: use a stack to track unmatched opening brackets. Scan the string from left to right. When an opening bracket appears, push it onto the stack. When a closing bracket appears, check whether the stack is non-empty and whether its top matches the corresponding opening bracket. If not, return false immediately; otherwise pop the top. After the scan, the string is valid only if the stack is empty. Key steps: build a mapping from closing brackets to opening brackets, push openings, match closings against the stack top, and finally verify the stack is empty. Time complexity is O(n) because each character is processed once with at most one push and one pop. Space complexity is O(n) in the worst case when all characters are opening brackets.''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    bool isValid(string s) {
        unordered_map<char, char> match = {{')', '('}, {']', '['}, {'}', '{'}};
        vector<char> st;
        for (char c : s) {
            if (match.count(c)) {
                if (st.empty() || st.back() != match[c]) return false;
                st.pop_back();
            } else {
                st.push_back(c);
            }
        }
        return st.empty();
    }
};''',
      'python': r'''class Solution:
    def isValid(self, s: str) -> bool:
        match = {')': '(', ']': '[', '}': '{'}
        stack = []
        for c in s:
            if c in match:
                if not stack or stack[-1] != match[c]:
                    return False
                stack.pop()
            else:
                stack.append(c)
        return not stack''',
      'java': r'''class Solution {
    public boolean isValid(String s) {
        Map<Character, Character> match = new HashMap<>();
        match.put(')', '(');
        match.put(']', '[');
        match.put('}', '{');
        Deque<Character> stack = new ArrayDeque<>();
        for (char c : s.toCharArray()) {
            if (match.containsKey(c)) {
                if (stack.isEmpty() || stack.peek() != match.get(c)) return false;
                stack.pop();
            } else {
                stack.push(c);
            }
        }
        return stack.isEmpty();
    }
}''',
      'javascript': r'''/**
 * @param {string} s
 * @return {boolean}
 */
var isValid = function(s) {
    const match = { ')': '(', ']': '[', '}': '{' };
    const stack = [];
    for (const c of s) {
        if (match[c]) {
            if (stack.length === 0 || stack[stack.length - 1] !== match[c]) return false;
            stack.pop();
        } else {
            stack.push(c);
        }
    }
    return stack.length === 0;
};''',
      'go': r'''func isValid(s string) bool {
    match := map[byte]byte{')': '(', ']': '[', '}': '{'}
    stack := make([]byte, 0, len(s))
    for i := 0; i < len(s); i++ {
        c := s[i]
        if open, ok := match[c]; ok {
            if len(stack) == 0 || stack[len(stack)-1] != open {
                return false
            }
            stack = stack[:len(stack)-1]
        } else {
            stack = append(stack, c)
        }
    }
    return len(stack) == 0
}''',
      'php': r'''class Solution {
    function isValid($s) {
        $match = [')' => '(', ']' => '[', '}' => '{'];
        $stack = [];
        $len = strlen($s);
        for ($i = 0; $i < $len; $i++) {
            $c = $s[$i];
            if (isset($match[$c])) {
                if (empty($stack) || end($stack) !== $match[$c]) return false;
                array_pop($stack);
            } else {
                $stack[] = $c;
            }
        }
        return empty($stack);
    }
}''',
      'typescript': r'''function isValid(s: string): boolean {
    const match: Record<string, string> = { ')': '(', ']': '[', '}': '{' };
    const stack: string[] = [];
    for (const c of s) {
        if (match[c]) {
            if (stack.length === 0 || stack[stack.length - 1] !== match[c]) return false;
            stack.pop();
        } else {
            stack.push(c);
        }
    }
    return stack.length === 0;
}''',
      'ruby': r'''def is_valid(s)
  match = { ')' => '(', ']' => '[', '}' => '{' }
  stack = []
  s.each_char do |c|
    if match.key?(c)
      return false if stack.empty? || stack.last != match[c]
      stack.pop
    else
      stack.push(c)
    end
  end
  stack.empty?
end''',
      'rust': r'''impl Solution {
    pub fn is_valid(s: String) -> bool {
        let mut stack: Vec<char> = Vec::new();
        for c in s.chars() {
            match c {
                '(' | '[' | '{' => stack.push(c),
                ')' => {
                    if stack.pop() != Some('(') { return false; }
                }
                ']' => {
                    if stack.pop() != Some('[') { return false; }
                }
                '}' => {
                    if stack.pop() != Some('{') { return false; }
                }
                _ => return false,
            }
        }
        stack.is_empty()
    }
}''',
      'kotlin': r'''class Solution {
    fun isValid(s: String): Boolean {
        val match = mapOf(')' to '(', ']' to '[', '}' to '{')
        val stack = ArrayDeque<Char>()
        for (c in s) {
            if (match.containsKey(c)) {
                if (stack.isEmpty() || stack.last() != match[c]) return false
                stack.removeLast()
            } else {
                stack.addLast(c)
            }
        }
        return stack.isEmpty()
    }
}''',
      'swift': r'''class Solution {
    func isValid(_ s: String) -> Bool {
        let match: [Character: Character] = [")": "(", "]": "[", "}": "{"]
        var stack: [Character] = []
        for c in s {
            if let open = match[c] {
                if stack.isEmpty || stack.last != open { return false }
                stack.removeLast()
            } else {
                stack.append(c)
            }
        }
        return stack.isEmpty
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-21',
    number: 21,
    title: "Merge Two Sorted Lists",
    titleZh: "合并两个有序链表",
    slug: 'merge-two-sorted-lists',
    type: LeetCodeType.linkedList,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/21-MergeTwoSortedLists.go',
    annotationZh: r'''核心思路：使用哨兵节点 dummy 简化头节点处理，用 cur 指向合并结果的末尾。每次比较 list1 和 list2 当前节点的值，将较小者接到 cur 后面并推进对应指针；当其中一个链表为空时，把另一个链表剩余部分整体接上即可。关键步骤：1) 创建 dummy 节点，cur = dummy；2) 循环比较两链表头节点值，取小者拼接；3) 循环结束后接上非空链表；4) 返回 dummy.next。由于只修改指针、不新建节点，属于原地拼接。时间复杂度 O(m+n)，m、n 为两链表长度；空间复杂度 O(1)，仅使用常数个指针。''',
    annotationEn: r'''Core idea: use a dummy sentinel node to simplify head handling, and a cur pointer to track the tail of the merged list. In each iteration, compare the current values of list1 and list2, attach the smaller node to cur, and advance that pointer. When one list becomes empty, append the remaining part of the other list directly. Key steps: 1) create dummy and set cur = dummy; 2) loop while both lists are non-empty, linking the smaller node; 3) after the loop, attach the non-empty remainder; 4) return dummy.next. Since nodes are spliced rather than recreated, the merge is in-place. Time complexity is O(m+n) where m and n are the lengths of the two lists; space complexity is O(1) using only a constant number of pointers.''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    ListNode* mergeTwoLists(ListNode* list1, ListNode* list2) {
        ListNode dummy(0);
        ListNode* cur = &dummy;
        while (list1 && list2) {
            if (list1->val <= list2->val) {
                cur->next = list1;
                list1 = list1->next;
            } else {
                cur->next = list2;
                list2 = list2->next;
            }
            cur = cur->next;
        }
        cur->next = list1 ? list1 : list2;
        return dummy.next;
    }
};''',
      'python': r'''class Solution:
    def mergeTwoLists(self, list1, list2):
        dummy = ListNode(0)
        cur = dummy
        while list1 and list2:
            if list1.val <= list2.val:
                cur.next = list1
                list1 = list1.next
            else:
                cur.next = list2
                list2 = list2.next
            cur = cur.next
        cur.next = list1 or list2
        return dummy.next''',
      'java': r'''class Solution {
    public ListNode mergeTwoLists(ListNode list1, ListNode list2) {
        ListNode dummy = new ListNode(0);
        ListNode cur = dummy;
        while (list1 != null && list2 != null) {
            if (list1.val <= list2.val) {
                cur.next = list1;
                list1 = list1.next;
            } else {
                cur.next = list2;
                list2 = list2.next;
            }
            cur = cur.next;
        }
        cur.next = list1 != null ? list1 : list2;
        return dummy.next;
    }
}''',
      'javascript': r'''var mergeTwoLists = function(list1, list2) {
    const dummy = new ListNode(0);
    let cur = dummy;
    while (list1 && list2) {
        if (list1.val <= list2.val) {
            cur.next = list1;
            list1 = list1.next;
        } else {
            cur.next = list2;
            list2 = list2.next;
        }
        cur = cur.next;
    }
    cur.next = list1 || list2;
    return dummy.next;
};''',
      'go': r'''func mergeTwoLists(list1 *ListNode, list2 *ListNode) *ListNode {
    dummy := &ListNode{}
    cur := dummy
    for list1 != nil && list2 != nil {
        if list1.Val <= list2.Val {
            cur.Next = list1
            list1 = list1.Next
        } else {
            cur.Next = list2
            list2 = list2.Next
        }
        cur = cur.Next
    }
    if list1 != nil {
        cur.Next = list1
    } else {
        cur.Next = list2
    }
    return dummy.Next
}''',
      'php': r'''class Solution {
    function mergeTwoLists($list1, $list2) {
        $dummy = new ListNode(0);
        $cur = $dummy;
        while ($list1 !== null && $list2 !== null) {
            if ($list1->val <= $list2->val) {
                $cur->next = $list1;
                $list1 = $list1->next;
            } else {
                $cur->next = $list2;
                $list2 = $list2->next;
            }
            $cur = $cur->next;
        }
        $cur->next = $list1 !== null ? $list1 : $list2;
        return $dummy->next;
    }
}''',
      'typescript': r'''function mergeTwoLists(list1: ListNode | null, list2: ListNode | null): ListNode | null {
    const dummy = new ListNode(0);
    let cur: ListNode = dummy;
    while (list1 && list2) {
        if (list1.val <= list2.val) {
            cur.next = list1;
            list1 = list1.next;
        } else {
            cur.next = list2;
            list2 = list2.next;
        }
        cur = cur.next;
    }
    cur.next = list1 || list2;
    return dummy.next;
}''',
      'ruby': r'''def merge_two_lists(list1, list2)
  dummy = ListNode.new(0)
  cur = dummy
  while list1 && list2
    if list1.val <= list2.val
      cur.next = list1
      list1 = list1.next
    else
      cur.next = list2
      list2 = list2.next
    end
    cur = cur.next
  end
  cur.next = list1 || list2
  dummy.next
end''',
      'rust': r'''impl Solution {
    pub fn merge_two_lists(list1: Option<Box<ListNode>>, list2: Option<Box<ListNode>>) -> Option<Box<ListNode>> {
        let mut dummy = Box::new(ListNode::new(0));
        let mut cur = &mut dummy;
        let mut l1 = list1;
        let mut l2 = list2;
        while l1.is_some() && l2.is_some() {
            if l1.as_ref().unwrap().val <= l2.as_ref().unwrap().val {
                let mut node = l1.take().unwrap();
                l1 = node.next.take();
                cur.next = Some(node);
            } else {
                let mut node = l2.take().unwrap();
                l2 = node.next.take();
                cur.next = Some(node);
            }
            cur = cur.next.as_mut().unwrap();
        }
        cur.next = if l1.is_some() { l1 } else { l2 };
        dummy.next
    }
}''',
      'kotlin': r'''class Solution {
    fun mergeTwoLists(list1: ListNode?, list2: ListNode?): ListNode? {
        val dummy = ListNode(0)
        var cur = dummy
        var l1 = list1
        var l2 = list2
        while (l1 != null && l2 != null) {
            if (l1.`val` <= l2.`val`) {
                cur.next = l1
                l1 = l1.next
            } else {
                cur.next = l2
                l2 = l2.next
            }
            cur = cur.next!!
        }
        cur.next = l1 ?: l2
        return dummy.next
    }
}''',
      'swift': r'''class Solution {
    func mergeTwoLists(_ list1: ListNode?, _ list2: ListNode?) -> ListNode? {
        let dummy = ListNode(0)
        var cur: ListNode? = dummy
        var l1 = list1
        var l2 = list2
        while let n1 = l1, let n2 = l2 {
            if n1.val <= n2.val {
                cur?.next = n1
                l1 = n1.next
            } else {
                cur?.next = n2
                l2 = n2.next
            }
            cur = cur?.next
        }
        cur?.next = l1 ?? l2
        return dummy.next
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-22',
    number: 22,
    title: "Generate Parentheses",
    titleZh: "括号生成",
    slug: 'generate-parentheses',
    type: LeetCodeType.backtracking,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/22-GenerateParentheses.go',
    annotationZh: r'''核心思路是回溯（DFS）构造括号串。维护三个状态：当前字符串 cur、已使用的左括号数 open、已使用的右括号数 close。每一步有两种选择：若 open < n，可以追加 '('；若 close < open，可以追加 ')'，这保证任意前缀中右括号不会多于左括号，从而最终串一定合法。当 open == n 且 close == n 时，把 cur 加入结果集。关键剪枝是 close < open 才允许放右括号，避免生成非法前缀；同时 open < n 限制左括号总数。由于每个合法串长度固定为 2n，递归深度为 2n。时间复杂度为 O(C_n * n)，其中 C_n 是第 n 个卡特兰数，即合法括号串数量，每个结果需 O(n) 复制；空间复杂度为 O(n) 递归栈加输出存储。''',
    annotationEn: r'''Use backtracking to build every well-formed parentheses string. Track the current string, the number of opening brackets used (open), and the number of closing brackets used (close). At each step, append '(' only if open < n, and append ')' only if close < open; the second condition guarantees that no prefix ever has more closing than opening brackets, so every completed string is valid. When open == n and close == n, add the current string to the result. This pruning avoids invalid prefixes and keeps the search tree small. The recursion depth is 2n. Time complexity is O(C_n * n), where C_n is the n-th Catalan number (the number of valid strings) and each result costs O(n) to copy. Space complexity is O(n) for the recursion stack plus the output storage.''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    vector<string> generateParenthesis(int n) {
        vector<string> res;
        string cur;
        function<void(int, int)> dfs = [&](int open, int close) {
            if (open == n && close == n) {
                res.push_back(cur);
                return;
            }
            if (open < n) {
                cur.push_back('(');
                dfs(open + 1, close);
                cur.pop_back();
            }
            if (close < open) {
                cur.push_back(')');
                dfs(open, close + 1);
                cur.pop_back();
            }
        };
        dfs(0, 0);
        return res;
    }
};''',
      'python': r'''class Solution:
    def generateParenthesis(self, n: int) -> list[str]:
        res = []
        cur = []

        def dfs(open_cnt: int, close_cnt: int) -> None:
            if open_cnt == n and close_cnt == n:
                res.append("".join(cur))
                return
            if open_cnt < n:
                cur.append("(")
                dfs(open_cnt + 1, close_cnt)
                cur.pop()
            if close_cnt < open_cnt:
                cur.append(")")
                dfs(open_cnt, close_cnt + 1)
                cur.pop()

        dfs(0, 0)
        return res''',
      'java': r'''class Solution {
    public List<String> generateParenthesis(int n) {
        List<String> res = new ArrayList<>();
        StringBuilder cur = new StringBuilder();
        dfs(n, 0, 0, cur, res);
        return res;
    }

    private void dfs(int n, int open, int close, StringBuilder cur, List<String> res) {
        if (open == n && close == n) {
            res.add(cur.toString());
            return;
        }
        if (open < n) {
            cur.append('(');
            dfs(n, open + 1, close, cur, res);
            cur.deleteCharAt(cur.length() - 1);
        }
        if (close < open) {
            cur.append(')');
            dfs(n, open, close + 1, cur, res);
            cur.deleteCharAt(cur.length() - 1);
        }
    }
}''',
      'javascript': r'''/**
 * @param {number} n
 * @return {string[]}
 */
var generateParenthesis = function (n) {
    const res = [];
    const cur = [];

    const dfs = (open, close) => {
        if (open === n && close === n) {
            res.push(cur.join(''));
            return;
        }
        if (open < n) {
            cur.push('(');
            dfs(open + 1, close);
            cur.pop();
        }
        if (close < open) {
            cur.push(')');
            dfs(open, close + 1);
            cur.pop();
        }
    };

    dfs(0, 0);
    return res;
};''',
      'go': r'''func generateParenthesis(n int) []string {
	res := []string{}
	cur := []byte{}

	var dfs func(open, close int)
	dfs = func(open, close int) {
		if open == n && close == n {
			res = append(res, string(cur))
			return
		}
		if open < n {
			cur = append(cur, '(')
			dfs(open+1, close)
			cur = cur[:len(cur)-1]
		}
		if close < open {
			cur = append(cur, ')')
			dfs(open, close+1)
			cur = cur[:len(cur)-1]
		}
	}

	dfs(0, 0)
	return res
}''',
      'php': r'''class Solution {
    /**
     * @param Integer $n
     * @return String[]
     */
    function generateParenthesis($n) {
        $res = [];
        $cur = '';
        $this->dfs($n, 0, 0, $cur, $res);
        return $res;
    }

    private function dfs($n, $open, $close, $cur, &$res) {
        if ($open === $n && $close === $n) {
            $res[] = $cur;
            return;
        }
        if ($open < $n) {
            $this->dfs($n, $open + 1, $close, $cur . '(', $res);
        }
        if ($close < $open) {
            $this->dfs($n, $open, $close + 1, $cur . ')', $res);
        }
    }
}''',
      'typescript': r'''function generateParenthesis(n: number): string[] {
    const res: string[] = [];
    const cur: string[] = [];

    const dfs = (open: number, close: number): void => {
        if (open === n && close === n) {
            res.push(cur.join(''));
            return;
        }
        if (open < n) {
            cur.push('(');
            dfs(open + 1, close);
            cur.pop();
        }
        if (close < open) {
            cur.push(')');
            dfs(open, close + 1);
            cur.pop();
        }
    };

    dfs(0, 0);
    return res;
}''',
      'ruby': r'''# @param {Integer} n
# @return {String[]}
def generate_parenthesis(n)
  res = []
  cur = []

  dfs = lambda do |open, close|
    if open == n && close == n
      res << cur.join
      return
    end
    if open < n
      cur << '('
      dfs.call(open + 1, close)
      cur.pop
    end
    if close < open
      cur << ')'
      dfs.call(open, close + 1)
      cur.pop
    end
  end

  dfs.call(0, 0)
  res
end''',
      'rust': r'''impl Solution {
    pub fn generate_parenthesis(n: i32) -> Vec<String> {
        let mut res = Vec::new();
        let mut cur = String::new();
        Self::dfs(n, 0, 0, &mut cur, &mut res);
        res
    }

    fn dfs(n: i32, open: i32, close: i32, cur: &mut String, res: &mut Vec<String>) {
        if open == n && close == n {
            res.push(cur.clone());
            return;
        }
        if open < n {
            cur.push('(');
            Self::dfs(n, open + 1, close, cur, res);
            cur.pop();
        }
        if close < open {
            cur.push(')');
            Self::dfs(n, open, close + 1, cur, res);
            cur.pop();
        }
    }
}''',
      'kotlin': r'''class Solution {
    fun generateParenthesis(n: Int): List<String> {
        val res = mutableListOf<String>()
        val cur = StringBuilder()
        dfs(n, 0, 0, cur, res)
        return res
    }

    private fun dfs(n: Int, open: Int, close: Int, cur: StringBuilder, res: MutableList<String>) {
        if (open == n && close == n) {
            res.add(cur.toString())
            return
        }
        if (open < n) {
            cur.append('(')
            dfs(n, open + 1, close, cur, res)
            cur.deleteCharAt(cur.length - 1)
        }
        if (close < open) {
            cur.append(')')
            dfs(n, open, close + 1, cur, res)
            cur.deleteCharAt(cur.length - 1)
        }
    }
}''',
      'swift': r'''class Solution {
    func generateParenthesis(_ n: Int) -> [String] {
        var res: [String] = []
        var cur: [Character] = []

        func dfs(_ open: Int, _ close: Int) {
            if open == n && close == n {
                res.append(String(cur))
                return
            }
            if open < n {
                cur.append("(")
                dfs(open + 1, close)
                cur.removeLast()
            }
            if close < open {
                cur.append(")")
                dfs(open, close + 1)
                cur.removeLast()
            }
        }

        dfs(0, 0)
        return res
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-23',
    number: 23,
    title: "Merge k Sorted Lists",
    titleZh: "合并 K 个升序链表",
    slug: 'merge-k-sorted-lists',
    type: LeetCodeType.heap,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/23-MergeKSortedLists.go',
    annotationZh:
        r'''核心思路：使用最小堆维护当前每个非空链表的头节点，每次弹出值最小的节点接到结果链表尾部，并把该节点的下一个节点重新入堆，直到堆为空。

关键步骤：
1. 遍历 lists，将每个非空链表的头节点连同其值放入最小堆。
2. 创建虚拟头节点 dummy 和尾指针 tail。
3. 循环弹出堆顶节点，接到 tail 后，若该节点还有后继，则把后继入堆。
4. 返回 dummy.next。

复杂度：设总节点数为 N，链表数为 k。每次入堆/出堆为 O(log k)，共 N 次，时间 O(N log k)；堆中最多 k 个节点，空间 O(k)。''',
    annotationEn: r'''Core idea: use a min-heap to keep the current head of every non-empty list. Repeatedly pop the smallest node, append it to the result list, and push its successor back into the heap until the heap is empty.

Key steps:
1. Iterate over lists and push each non-empty head into a min-heap keyed by node value.
2. Create a dummy head and a tail pointer for the merged list.
3. While the heap is non-empty, pop the minimum node, attach it after tail, and if it has a next node, push that next node into the heap.
4. Return dummy.next.

Complexity: let N be the total number of nodes and k the number of lists. Each heap operation costs O(log k), and there are N operations, so time is O(N log k). The heap holds at most k nodes, so space is O(k).''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    ListNode* mergeKLists(vector<ListNode*>& lists) {
        auto cmp = [](ListNode* a, ListNode* b) { return a->val > b->val; };
        priority_queue<ListNode*, vector<ListNode*>, decltype(cmp)> pq(cmp);
        for (ListNode* node : lists) {
            if (node) pq.push(node);
        }
        ListNode dummy(0);
        ListNode* tail = &dummy;
        while (!pq.empty()) {
            ListNode* node = pq.top();
            pq.pop();
            tail->next = node;
            tail = node;
            if (node->next) pq.push(node->next);
        }
        tail->next = nullptr;
        return dummy.next;
    }
};''',
      'python': r'''class Solution:
    def mergeKLists(self, lists: List[Optional[ListNode]]) -> Optional[ListNode]:
        import heapq
        heap = []
        for i, node in enumerate(lists):
            if node:
                heapq.heappush(heap, (node.val, i, node))
        dummy = ListNode(0)
        tail = dummy
        while heap:
            val, i, node = heapq.heappop(heap)
            tail.next = node
            tail = node
            if node.next:
                heapq.heappush(heap, (node.next.val, i, node.next))
        return dummy.next''',
      'java': r'''class Solution {
    public ListNode mergeKLists(ListNode[] lists) {
        PriorityQueue<ListNode> pq = new PriorityQueue<>((a, b) -> Integer.compare(a.val, b.val));
        for (ListNode node : lists) {
            if (node != null) pq.offer(node);
        }
        ListNode dummy = new ListNode(0);
        ListNode tail = dummy;
        while (!pq.isEmpty()) {
            ListNode node = pq.poll();
            tail.next = node;
            tail = node;
            if (node.next != null) pq.offer(node.next);
        }
        return dummy.next;
    }
}''',
      'javascript': r'''var mergeKLists = function(lists) {
    const heap = [];
    const push = (node) => {
        heap.push(node);
        let i = heap.length - 1;
        while (i > 0) {
            const p = (i - 1) >> 1;
            if (heap[p].val <= heap[i].val) break;
            [heap[p], heap[i]] = [heap[i], heap[p]];
            i = p;
        }
    };
    const pop = () => {
        const top = heap[0];
        const last = heap.pop();
        if (heap.length) {
            heap[0] = last;
            let i = 0;
            while (true) {
                let l = i * 2 + 1, r = l + 1, m = i;
                if (l < heap.length && heap[l].val < heap[m].val) m = l;
                if (r < heap.length && heap[r].val < heap[m].val) m = r;
                if (m === i) break;
                [heap[m], heap[i]] = [heap[i], heap[m]];
                i = m;
            }
        }
        return top;
    };
    for (const node of lists) if (node) push(node);
    const dummy = new ListNode(0);
    let tail = dummy;
    while (heap.length) {
        const node = pop();
        tail.next = node;
        tail = node;
        if (node.next) push(node.next);
    }
    return dummy.next;
};''',
      'go': r'''func mergeKLists(lists []*ListNode) *ListNode {
    h := &nodeHeap{}
    heap.Init(h)
    for _, node := range lists {
        if node != nil {
            heap.Push(h, node)
        }
    }
    dummy := &ListNode{}
    tail := dummy
    for h.Len() > 0 {
        node := heap.Pop(h).(*ListNode)
        tail.Next = node
        tail = node
        if node.Next != nil {
            heap.Push(h, node.Next)
        }
    }
    return dummy.Next
}

type nodeHeap []*ListNode

func (h nodeHeap) Len() int           { return len(h) }
func (h nodeHeap) Less(i, j int) bool { return h[i].Val < h[j].Val }
func (h nodeHeap) Swap(i, j int)      { h[i], h[j] = h[j], h[i] }
func (h *nodeHeap) Push(x interface{}) { *h = append(*h, x.(*ListNode)) }
func (h *nodeHeap) Pop() interface{} {
    old := *h
    n := len(old)
    x := old[n-1]
    *h = old[:n-1]
    return x
}''',
      'php': r'''class Solution {
    function mergeKLists($lists) {
        $heap = new SplMinHeap();
        foreach ($lists as $node) {
            if ($node !== null) $heap->insert($node);
        }
        $dummy = new ListNode(0);
        $tail = $dummy;
        while (!$heap->isEmpty()) {
            $node = $heap->extract();
            $tail->next = $node;
            $tail = $node;
            if ($node->next !== null) $heap->insert($node->next);
        }
        return $dummy->next;
    }
}''',
      'typescript': r'''function mergeKLists(lists: Array<ListNode | null>): ListNode | null {
    const heap: ListNode[] = [];
    const push = (node: ListNode) => {
        heap.push(node);
        let i = heap.length - 1;
        while (i > 0) {
            const p = (i - 1) >> 1;
            if (heap[p].val <= heap[i].val) break;
            [heap[p], heap[i]] = [heap[i], heap[p]];
            i = p;
        }
    };
    const pop = (): ListNode => {
        const top = heap[0];
        const last = heap.pop()!;
        if (heap.length) {
            heap[0] = last;
            let i = 0;
            while (true) {
                let l = i * 2 + 1, r = l + 1, m = i;
                if (l < heap.length && heap[l].val < heap[m].val) m = l;
                if (r < heap.length && heap[r].val < heap[m].val) m = r;
                if (m === i) break;
                [heap[m], heap[i]] = [heap[i], heap[m]];
                i = m;
            }
        }
        return top;
    };
    for (const node of lists) if (node) push(node);
    const dummy = new ListNode(0);
    let tail = dummy;
    while (heap.length) {
        const node = pop();
        tail.next = node;
        tail = node;
        if (node.next) push(node.next);
    }
    return dummy.next;
}''',
      'ruby': r'''def merge_k_lists(lists)
  heap = []
  push = lambda do |node|
    heap << node
    i = heap.size - 1
    while i > 0
      p = (i - 1) / 2
      break if heap[p].val <= heap[i].val
      heap[p], heap[i] = heap[i], heap[p]
      i = p
    end
  end
  pop = lambda do
    top = heap[0]
    last = heap.pop
    if !heap.empty?
      heap[0] = last
      i = 0
      loop do
        l = i * 2 + 1
        r = l + 1
        m = i
        m = l if l < heap.size && heap[l].val < heap[m].val
        m = r if r < heap.size && heap[r].val < heap[m].val
        break if m == i
        heap[m], heap[i] = heap[i], heap[m]
        i = m
      end
    end
    top
  end
  lists.each { |node| push.call(node) if node }
  dummy = ListNode.new(0)
  tail = dummy
  while !heap.empty?
    node = pop.call
    tail.next = node
    tail = node
    push.call(node.next) if node.next
  end
  dummy.next
end''',
      'rust': r'''use std::cmp::Ordering;
use std::collections::BinaryHeap;

#[derive(Eq, PartialEq)]
struct HeapNode { val: i32, idx: usize }

impl Ord for HeapNode {
    fn cmp(&self, other: &Self) -> Ordering {
        other.val.cmp(&self.val).then_with(|| other.idx.cmp(&self.idx))
    }
}

impl PartialOrd for HeapNode {
    fn partial_cmp(&self, other: &Self) -> Option<Ordering> {
        Some(self.cmp(other))
    }
}

impl Solution {
    pub fn merge_k_lists(lists: Vec<Option<Box<ListNode>>>) -> Option<Box<ListNode>> {
        let mut heap = BinaryHeap::new();
        let mut heads: Vec<Option<Box<ListNode>>> = lists;
        for (i, node) in heads.iter().enumerate() {
            if let Some(n) = node {
                heap.push(HeapNode { val: n.val, idx: i });
            }
        }
        let mut dummy = Box::new(ListNode::new(0));
        let mut tail = &mut dummy;
        while let Some(HeapNode { idx, .. }) = heap.pop() {
            let mut node = heads[idx].take().unwrap();
            let next = node.next.take();
            if let Some(ref n) = next {
                heap.push(HeapNode { val: n.val, idx });
            }
            heads[idx] = next;
            tail.next = Some(node);
            tail = tail.next.as_mut().unwrap();
        }
        dummy.next
    }
}''',
      'kotlin': r'''class Solution {
    fun mergeKLists(lists: Array<ListNode?>): ListNode? {
        val pq = PriorityQueue<ListNode>(compareBy { it.`val` })
        for (node in lists) {
            if (node != null) pq.offer(node)
        }
        val dummy = ListNode(0)
        var tail = dummy
        while (pq.isNotEmpty()) {
            val node = pq.poll()
            tail.next = node
            tail = node
            node.next?.let { pq.offer(it) }
        }
        return dummy.next
    }
}''',
      'swift': r'''class Solution {
    func mergeKLists(_ lists: [ListNode?]) -> ListNode? {
        var heap = [ListNode]()
        func push(_ node: ListNode) {
            heap.append(node)
            var i = heap.count - 1
            while i > 0 {
                let p = (i - 1) / 2
                if heap[p].val <= heap[i].val { break }
                heap.swapAt(p, i)
                i = p
            }
        }
        func pop() -> ListNode {
            let top = heap[0]
            let last = heap.removeLast()
            if !heap.isEmpty {
                heap[0] = last
                var i = 0
                while true {
                    let l = i * 2 + 1, r = l + 1
                    var m = i
                    if l < heap.count && heap[l].val < heap[m].val { m = l }
                    if r < heap.count && heap[r].val < heap[m].val { m = r }
                    if m == i { break }
                    heap.swapAt(m, i)
                    i = m
                }
            }
            return top
        }
        for node in lists {
            if let node = node { push(node) }
        }
        let dummy = ListNode(0)
        var tail = dummy
        while !heap.isEmpty {
            let node = pop()
            tail.next = node
            tail = node
            if let next = node.next { push(next) }
        }
        return dummy.next
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-31',
    number: 31,
    title: "Next Permutation",
    titleZh: "下一个排列",
    slug: 'next-permutation',
    type: LeetCodeType.array,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/31-NextPermutation.go',
    annotationZh: r'''核心思路：从右向左找到第一个相邻升序对 nums[i] < nums[i+1]，即需要调整的位置。若不存在，说明当前是最大排列，直接反转整个数组得到最小排列。否则，在 i 右侧从右向左找到第一个大于 nums[i] 的元素 nums[j]，交换 nums[i] 和 nums[j]。最后反转 i+1 到末尾的子数组，使其变为升序，从而得到下一个字典序排列。关键步骤：1. 找 i；2. 找 j；3. 交换；4. 反转后缀。时间复杂度 O(n)，空间复杂度 O(1)。''',
    annotationEn: r'''Core idea: Find the rightmost index i such that nums[i] < nums[i+1]. If no such i exists, the array is in descending order, so reverse the entire array to get the smallest permutation. Otherwise, find the rightmost index j > i with nums[j] > nums[i], swap nums[i] and nums[j], then reverse the subarray from i+1 to the end to make it ascending. This yields the next lexicographical permutation. Key steps: 1. Find i; 2. Find j; 3. Swap; 4. Reverse suffix. Time complexity O(n), space complexity O(1).''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    void nextPermutation(vector<int>& nums) {
        int n = nums.size(), i = n - 2;
        while (i >= 0 && nums[i] >= nums[i + 1]) --i;
        if (i >= 0) {
            int j = n - 1;
            while (nums[j] <= nums[i]) --j;
            swap(nums[i], nums[j]);
        }
        reverse(nums.begin() + i + 1, nums.end());
    }
};''',
      'python': r'''class Solution:
    def nextPermutation(self, nums: List[int]) -> None:
        n = len(nums)
        i = n - 2
        while i >= 0 and nums[i] >= nums[i + 1]:
            i -= 1
        if i >= 0:
            j = n - 1
            while nums[j] <= nums[i]:
                j -= 1
            nums[i], nums[j] = nums[j], nums[i]
        nums[i + 1:] = reversed(nums[i + 1:])''',
      'java': r'''class Solution {
    public void nextPermutation(int[] nums) {
        int n = nums.length, i = n - 2;
        while (i >= 0 && nums[i] >= nums[i + 1]) i--;
        if (i >= 0) {
            int j = n - 1;
            while (nums[j] <= nums[i]) j--;
            int temp = nums[i];
            nums[i] = nums[j];
            nums[j] = temp;
        }
        reverse(nums, i + 1, n - 1);
    }
    private void reverse(int[] nums, int l, int r) {
        while (l < r) {
            int temp = nums[l];
            nums[l++] = nums[r];
            nums[r--] = temp;
        }
    }
}''',
      'javascript': r'''var nextPermutation = function(nums) {
    let n = nums.length, i = n - 2;
    while (i >= 0 && nums[i] >= nums[i + 1]) i--;
    if (i >= 0) {
        let j = n - 1;
        while (nums[j] <= nums[i]) j--;
        [nums[i], nums[j]] = [nums[j], nums[i]];
    }
    let l = i + 1, r = n - 1;
    while (l < r) {
        [nums[l], nums[r]] = [nums[r], nums[l]];
        l++; r--;
    }
};''',
      'go': r'''func nextPermutation(nums []int) {
    n := len(nums)
    i := n - 2
    for i >= 0 && nums[i] >= nums[i+1] {
        i--
    }
    if i >= 0 {
        j := n - 1
        for nums[j] <= nums[i] {
            j--
        }
        nums[i], nums[j] = nums[j], nums[i]
    }
    for l, r := i+1, n-1; l < r; l, r = l+1, r-1 {
        nums[l], nums[r] = nums[r], nums[l]
    }
}''',
      'php': r'''class Solution {
    function nextPermutation(&$nums) {
        $n = count($nums);
        $i = $n - 2;
        while ($i >= 0 && $nums[$i] >= $nums[$i + 1]) $i--;
        if ($i >= 0) {
            $j = $n - 1;
            while ($nums[$j] <= $nums[$i]) $j--;
            [$nums[$i], $nums[$j]] = [$nums[$j], $nums[$i]];
        }
        $l = $i + 1;
        $r = $n - 1;
        while ($l < $r) {
            [$nums[$l], $nums[$r]] = [$nums[$r], $nums[$l]];
            $l++;
            $r--;
        }
    }
}''',
      'typescript': r'''function nextPermutation(nums: number[]): void {
    let n = nums.length, i = n - 2;
    while (i >= 0 && nums[i] >= nums[i + 1]) i--;
    if (i >= 0) {
        let j = n - 1;
        while (nums[j] <= nums[i]) j--;
        [nums[i], nums[j]] = [nums[j], nums[i]];
    }
    let l = i + 1, r = n - 1;
    while (l < r) {
        [nums[l], nums[r]] = [nums[r], nums[l]];
        l++;
        r--;
    }
}''',
      'ruby': r'''def next_permutation(nums)
  n = nums.length
  i = n - 2
  while i >= 0 && nums[i] >= nums[i + 1]
    i -= 1
  end
  if i >= 0
    j = n - 1
    while nums[j] <= nums[i]
      j -= 1
    end
    nums[i], nums[j] = nums[j], nums[i]
  end
  nums[(i + 1)..-1] = nums[(i + 1)..-1].reverse
end''',
      'rust': r'''impl Solution {
    pub fn next_permutation(nums: &mut Vec<i32>) {
        let n = nums.len();
        let mut i = n as i32 - 2;
        while i >= 0 && nums[i as usize] >= nums[(i + 1) as usize] {
            i -= 1;
        }
        if i >= 0 {
            let mut j = n as i32 - 1;
            while nums[j as usize] <= nums[i as usize] {
                j -= 1;
            }
            nums.swap(i as usize, j as usize);
        }
        nums[(i + 1) as usize..].reverse();
    }
}''',
      'kotlin': r'''class Solution {
    fun nextPermutation(nums: IntArray) {
        val n = nums.size
        var i = n - 2
        while (i >= 0 && nums[i] >= nums[i + 1]) i--
        if (i >= 0) {
            var j = n - 1
            while (nums[j] <= nums[i]) j--
            val temp = nums[i]
            nums[i] = nums[j]
            nums[j] = temp
        }
        var l = i + 1
        var r = n - 1
        while (l < r) {
            val temp = nums[l]
            nums[l++] = nums[r]
            nums[r--] = temp
        }
    }
}''',
      'swift': r'''class Solution {
    func nextPermutation(_ nums: inout [Int]) {
        let n = nums.count
        var i = n - 2
        while i >= 0 && nums[i] >= nums[i + 1] {
            i -= 1
        }
        if i >= 0 {
            var j = n - 1
            while nums[j] <= nums[i] {
                j -= 1
            }
            nums.swapAt(i, j)
        }
        var l = i + 1
        var r = n - 1
        while l < r {
            nums.swapAt(l, r)
            l += 1
            r -= 1
        }
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-32',
    number: 32,
    title: "Longest Valid Parentheses",
    titleZh: "最长有效括号",
    slug: 'longest-valid-parentheses',
    type: LeetCodeType.stack,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/32-LongestValidParentheses.go',
    annotationZh: r'''核心思路：用栈保存“尚未匹配的左括号下标”，并在栈底放一个哨兵 -1 表示当前有效子串的起点。遍历字符串：遇到 '(' 就把下标入栈；遇到 ')' 时先弹出栈顶（若栈为空则说明该右括号无法匹配，把当前下标压栈作为新的起点）。弹出后若栈非空，则当前下标 i 与栈顶之差 i - stack.top() 就是以 i 结尾的最长有效括号子串长度，用它更新答案。关键点在于哨兵与“无法匹配的右括号下标”共同充当边界，保证每次计算的都是连续合法区间。时间复杂度 O(n)，每个下标最多入栈出栈一次；空间复杂度 O(n)，最坏情况下栈中存放全部左括号下标。''',
    annotationEn: r'''Core idea: use a stack of indices of unmatched '(' characters, with a sentinel -1 at the bottom marking the start of the current valid substring. Iterate through the string: for '(' push its index; for ')' pop the top first. If the stack becomes empty, this ')' cannot be matched, so push the current index as the new boundary. Otherwise, after popping, the length of the longest valid substring ending at i is i - stack.top(); update the answer with it. The sentinel and unmatched ')' indices act as boundaries, so every computed interval is guaranteed to be a contiguous well-formed substring. Each index is pushed and popped at most once, giving O(n) time. The stack holds at most n indices, so space is O(n) in the worst case.''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    int longestValidParentheses(string s) {
        stack<int> st;
        st.push(-1);
        int ans = 0;
        for (int i = 0; i < (int)s.size(); ++i) {
            if (s[i] == '(') {
                st.push(i);
            } else {
                st.pop();
                if (st.empty()) {
                    st.push(i);
                } else {
                    ans = max(ans, i - st.top());
                }
            }
        }
        return ans;
    }
};''',
      'python': r'''class Solution:
    def longestValidParentheses(self, s: str) -> int:
        stack = [-1]
        ans = 0
        for i, ch in enumerate(s):
            if ch == '(':
                stack.append(i)
            else:
                stack.pop()
                if not stack:
                    stack.append(i)
                else:
                    ans = max(ans, i - stack[-1])
        return ans''',
      'java': r'''class Solution {
    public int longestValidParentheses(String s) {
        Deque<Integer> stack = new ArrayDeque<>();
        stack.push(-1);
        int ans = 0;
        for (int i = 0; i < s.length(); i++) {
            if (s.charAt(i) == '(') {
                stack.push(i);
            } else {
                stack.pop();
                if (stack.isEmpty()) {
                    stack.push(i);
                } else {
                    ans = Math.max(ans, i - stack.peek());
                }
            }
        }
        return ans;
    }
}''',
      'javascript': r'''/**
 * @param {string} s
 * @return {number}
 */
var longestValidParentheses = function(s) {
    const stack = [-1];
    let ans = 0;
    for (let i = 0; i < s.length; i++) {
        if (s[i] === '(') {
            stack.push(i);
        } else {
            stack.pop();
            if (stack.length === 0) {
                stack.push(i);
            } else {
                ans = Math.max(ans, i - stack[stack.length - 1]);
            }
        }
    }
    return ans;
};''',
      'go': r'''func longestValidParentheses(s string) int {
    stack := []int{-1}
    ans := 0
    for i := 0; i < len(s); i++ {
        if s[i] == '(' {
            stack = append(stack, i)
        } else {
            stack = stack[:len(stack)-1]
            if len(stack) == 0 {
                stack = append(stack, i)
            } else {
                if i-stack[len(stack)-1] > ans {
                    ans = i - stack[len(stack)-1]
                }
            }
        }
    }
    return ans
}''',
      'php': r'''class Solution {
    function longestValidParentheses($s) {
        $stack = [-1];
        $ans = 0;
        $n = strlen($s);
        for ($i = 0; $i < $n; $i++) {
            if ($s[$i] === '(') {
                $stack[] = $i;
            } else {
                array_pop($stack);
                if (empty($stack)) {
                    $stack[] = $i;
                } else {
                    $ans = max($ans, $i - $stack[count($stack) - 1]);
                }
            }
        }
        return $ans;
    }
}''',
      'typescript': r'''function longestValidParentheses(s: string): number {
    const stack: number[] = [-1];
    let ans = 0;
    for (let i = 0; i < s.length; i++) {
        if (s[i] === '(') {
            stack.push(i);
        } else {
            stack.pop();
            if (stack.length === 0) {
                stack.push(i);
            } else {
                ans = Math.max(ans, i - stack[stack.length - 1]);
            }
        }
    }
    return ans;
}''',
      'ruby': r'''def longest_valid_parentheses(s)
  stack = [-1]
  ans = 0
  s.each_char.with_index do |ch, i|
    if ch == '('
      stack.push(i)
    else
      stack.pop
      if stack.empty?
        stack.push(i)
      else
        ans = [ans, i - stack.last].max
      end
    end
  end
  ans
end''',
      'rust': r'''impl Solution {
    pub fn longest_valid_parentheses(s: String) -> i32 {
        let mut stack: Vec<i32> = vec![-1];
        let mut ans = 0;
        for (i, ch) in s.chars().enumerate() {
            let i = i as i32;
            if ch == '(' {
                stack.push(i);
            } else {
                stack.pop();
                if stack.is_empty() {
                    stack.push(i);
                } else {
                    ans = ans.max(i - stack[stack.len() - 1]);
                }
            }
        }
        ans
    }
}''',
      'kotlin': r'''class Solution {
    fun longestValidParentheses(s: String): Int {
        val stack = ArrayDeque<Int>()
        stack.addLast(-1)
        var ans = 0
        for (i in s.indices) {
            if (s[i] == '(') {
                stack.addLast(i)
            } else {
                stack.removeLast()
                if (stack.isEmpty()) {
                    stack.addLast(i)
                } else {
                    ans = maxOf(ans, i - stack.last())
                }
            }
        }
        return ans
    }
}''',
      'swift': r'''class Solution {
    func longestValidParentheses(_ s: String) -> Int {
        var stack: [Int] = [-1]
        var ans = 0
        for (i, ch) in s.enumerated() {
            if ch == "(" {
                stack.append(i)
            } else {
                stack.removeLast()
                if stack.isEmpty {
                    stack.append(i)
                } else {
                    ans = max(ans, i - stack[stack.count - 1])
                }
            }
        }
        return ans
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-33',
    number: 33,
    title: "Search in Rotated Sorted Array",
    titleZh: "搜索旋转排序数组",
    slug: 'search-in-rotated-sorted-array',
    type: LeetCodeType.binarySearch,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/33-SearchinRotatedSortedArray.go',
    annotationZh: r'''核心思路：旋转有序数组仍可二分。每次取中点 mid，判断 target 是否等于 nums[mid]；否则判断哪一半是有序的。若 nums[left] <= nums[mid]，说明左半段有序，此时若 target 落在 [nums[left], nums[mid]) 内则收缩右边界，否则收缩左边界；否则右半段有序，若 target 落在 (nums[mid], nums[right]] 内则收缩左边界，否则收缩右边界。关键步骤是先用端点与中点比较确定有序区间，再用 target 与该区间端点比较决定搜索方向。时间复杂度 O(log n)，空间复杂度 O(1)。''',
    annotationEn: r'''Core idea: a rotated sorted array can still be searched with binary search. At each step, take mid and return it if nums[mid] equals target. Otherwise, determine which half is sorted. If nums[left] <= nums[mid], the left half is sorted; if target lies in [nums[left], nums[mid]), move right to mid - 1, otherwise move left to mid + 1. If the left half is not sorted, the right half is sorted; if target lies in (nums[mid], nums[right]], move left to mid + 1, otherwise move right to mid - 1. The key is using endpoint comparisons to identify the sorted half, then comparing target with that half's bounds to choose the search direction. Time complexity is O(log n) and space complexity is O(1).''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    int search(vector<int>& nums, int target) {
        int left = 0, right = (int)nums.size() - 1;
        while (left <= right) {
            int mid = left + (right - left) / 2;
            if (nums[mid] == target) return mid;
            if (nums[left] <= nums[mid]) {
                if (nums[left] <= target && target < nums[mid]) right = mid - 1;
                else left = mid + 1;
            } else {
                if (nums[mid] < target && target <= nums[right]) left = mid + 1;
                else right = mid - 1;
            }
        }
        return -1;
    }
};''',
      'python': r'''class Solution:
    def search(self, nums: List[int], target: int) -> int:
        left, right = 0, len(nums) - 1
        while left <= right:
            mid = (left + right) // 2
            if nums[mid] == target:
                return mid
            if nums[left] <= nums[mid]:
                if nums[left] <= target < nums[mid]:
                    right = mid - 1
                else:
                    left = mid + 1
            else:
                if nums[mid] < target <= nums[right]:
                    left = mid + 1
                else:
                    right = mid - 1
        return -1''',
      'java': r'''class Solution {
    public int search(int[] nums, int target) {
        int left = 0, right = nums.length - 1;
        while (left <= right) {
            int mid = left + (right - left) / 2;
            if (nums[mid] == target) return mid;
            if (nums[left] <= nums[mid]) {
                if (nums[left] <= target && target < nums[mid]) right = mid - 1;
                else left = mid + 1;
            } else {
                if (nums[mid] < target && target <= nums[right]) left = mid + 1;
                else right = mid - 1;
            }
        }
        return -1;
    }
}''',
      'javascript': r'''/**
 * @param {number[]} nums
 * @param {number} target
 * @return {number}
 */
var search = function(nums, target) {
    let left = 0, right = nums.length - 1;
    while (left <= right) {
        const mid = Math.floor((left + right) / 2);
        if (nums[mid] === target) return mid;
        if (nums[left] <= nums[mid]) {
            if (nums[left] <= target && target < nums[mid]) right = mid - 1;
            else left = mid + 1;
        } else {
            if (nums[mid] < target && target <= nums[right]) left = mid + 1;
            else right = mid - 1;
        }
    }
    return -1;
};''',
      'go': r'''func search(nums []int, target int) int {
    left, right := 0, len(nums)-1
    for left <= right {
        mid := left + (right-left)/2
        if nums[mid] == target {
            return mid
        }
        if nums[left] <= nums[mid] {
            if nums[left] <= target && target < nums[mid] {
                right = mid - 1
            } else {
                left = mid + 1
            }
        } else {
            if nums[mid] < target && target <= nums[right] {
                left = mid + 1
            } else {
                right = mid - 1
            }
        }
    }
    return -1
}''',
      'php': r'''class Solution {
    function search($nums, $target) {
        $left = 0;
        $right = count($nums) - 1;
        while ($left <= $right) {
            $mid = intdiv($left + $right, 2);
            if ($nums[$mid] == $target) return $mid;
            if ($nums[$left] <= $nums[$mid]) {
                if ($nums[$left] <= $target && $target < $nums[$mid]) $right = $mid - 1;
                else $left = $mid + 1;
            } else {
                if ($nums[$mid] < $target && $target <= $nums[$right]) $left = $mid + 1;
                else $right = $mid - 1;
            }
        }
        return -1;
    }
}''',
      'typescript':
          r'''function search(nums: number[], target: number): number {
    let left = 0, right = nums.length - 1;
    while (left <= right) {
        const mid = Math.floor((left + right) / 2);
        if (nums[mid] === target) return mid;
        if (nums[left] <= nums[mid]) {
            if (nums[left] <= target && target < nums[mid]) right = mid - 1;
            else left = mid + 1;
        } else {
            if (nums[mid] < target && target <= nums[right]) left = mid + 1;
            else right = mid - 1;
        }
    }
    return -1;
}''',
      'ruby': r'''def search(nums, target)
  left = 0
  right = nums.length - 1
  while left <= right
    mid = (left + right) / 2
    return mid if nums[mid] == target
    if nums[left] <= nums[mid]
      if nums[left] <= target && target < nums[mid]
        right = mid - 1
      else
        left = mid + 1
      end
    else
      if nums[mid] < target && target <= nums[right]
        left = mid + 1
      else
        right = mid - 1
      end
    end
  end
  -1
end''',
      'rust': r'''impl Solution {
    pub fn search(nums: Vec<i32>, target: i32) -> i32 {
        let mut left: i32 = 0;
        let mut right: i32 = nums.len() as i32 - 1;
        while left <= right {
            let mid = left + (right - left) / 2;
            if nums[mid as usize] == target {
                return mid;
            }
            if nums[left as usize] <= nums[mid as usize] {
                if nums[left as usize] <= target && target < nums[mid as usize] {
                    right = mid - 1;
                } else {
                    left = mid + 1;
                }
            } else {
                if nums[mid as usize] < target && target <= nums[right as usize] {
                    left = mid + 1;
                } else {
                    right = mid - 1;
                }
            }
        }
        -1
    }
}''',
      'kotlin': r'''class Solution {
    fun search(nums: IntArray, target: Int): Int {
        var left = 0
        var right = nums.size - 1
        while (left <= right) {
            val mid = left + (right - left) / 2
            if (nums[mid] == target) return mid
            if (nums[left] <= nums[mid]) {
                if (nums[left] <= target && target < nums[mid]) right = mid - 1
                else left = mid + 1
            } else {
                if (nums[mid] < target && target <= nums[right]) left = mid + 1
                else right = mid - 1
            }
        }
        return -1
    }
}''',
      'swift': r'''class Solution {
    func search(_ nums: [Int], _ target: Int) -> Int {
        var left = 0
        var right = nums.count - 1
        while left <= right {
            let mid = left + (right - left) / 2
            if nums[mid] == target { return mid }
            if nums[left] <= nums[mid] {
                if nums[left] <= target && target < nums[mid] {
                    right = mid - 1
                } else {
                    left = mid + 1
                }
            } else {
                if nums[mid] < target && target <= nums[right] {
                    left = mid + 1
                } else {
                    right = mid - 1
                }
            }
        }
        return -1
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-34',
    number: 34,
    title: "Find First and Last Position of Element in Sorted Array",
    titleZh: "在排序数组中查找元素的第一个和最后一个位置",
    slug: 'find-first-and-last-position-of-element-in-sorted-array',
    type: LeetCodeType.binarySearch,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/34-FindFirstandLastPositionofElementinSortedArray.go',
    annotationZh: r'''核心思路：使用两次二分查找分别定位目标值的左边界和右边界。
关键步骤：
1. 左边界：在 [0, n-1] 中二分，找到第一个等于 target 的位置。若 nums[mid] >= target，则右边界收缩到 mid-1，否则左边界移动到 mid+1。
2. 右边界：在 [0, n-1] 中二分，找到最后一个等于 target 的位置。若 nums[mid] <= target，则左边界移动到 mid+1，否则右边界收缩到 mid-1。
3. 若左边界未找到（即 left == n 或 nums[left] != target），返回 [-1, -1]；否则返回 [left, right]。
时间复杂度：O(log n)，空间复杂度：O(1)。''',
    annotationEn: r'''Core idea: Use two binary searches to find the leftmost and rightmost positions of the target.
Key steps:
1. Left boundary: Binary search in [0, n-1] for the first occurrence of target. If nums[mid] >= target, move right to mid-1; else move left to mid+1.
2. Right boundary: Binary search in [0, n-1] for the last occurrence of target. If nums[mid] <= target, move left to mid+1; else move right to mid-1.
3. If the left boundary is not found (left == n or nums[left] != target), return [-1, -1]; otherwise return [left, right].
Time complexity: O(log n), space complexity: O(1).''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    vector<int> searchRange(vector<int>& nums, int target) {
        int n = nums.size();
        int left = 0, right = n - 1;
        while (left <= right) {
            int mid = left + (right - left) / 2;
            if (nums[mid] >= target) right = mid - 1;
            else left = mid + 1;
        }
        int first = left;
        left = 0; right = n - 1;
        while (left <= right) {
            int mid = left + (right - left) / 2;
            if (nums[mid] <= target) left = mid + 1;
            else right = mid - 1;
        }
        int last = right;
        if (first <= last && first < n && nums[first] == target) return {first, last};
        return {-1, -1};
    }
};''',
      'python': r'''class Solution:
    def searchRange(self, nums: List[int], target: int) -> List[int]:
        n = len(nums)
        left, right = 0, n - 1
        while left <= right:
            mid = (left + right) // 2
            if nums[mid] >= target:
                right = mid - 1
            else:
                left = mid + 1
        first = left
        left, right = 0, n - 1
        while left <= right:
            mid = (left + right) // 2
            if nums[mid] <= target:
                left = mid + 1
            else:
                right = mid - 1
        last = right
        if first <= last and first < n and nums[first] == target:
            return [first, last]
        return [-1, -1]''',
      'java': r'''class Solution {
    public int[] searchRange(int[] nums, int target) {
        int n = nums.length;
        int left = 0, right = n - 1;
        while (left <= right) {
            int mid = left + (right - left) / 2;
            if (nums[mid] >= target) right = mid - 1;
            else left = mid + 1;
        }
        int first = left;
        left = 0; right = n - 1;
        while (left <= right) {
            int mid = left + (right - left) / 2;
            if (nums[mid] <= target) left = mid + 1;
            else right = mid - 1;
        }
        int last = right;
        if (first <= last && first < n && nums[first] == target) return new int[]{first, last};
        return new int[]{-1, -1};
    }
}''',
      'javascript': r'''/**
 * @param {number[]} nums
 * @param {number} target
 * @return {number[]}
 */
var searchRange = function(nums, target) {
    const n = nums.length;
    let left = 0, right = n - 1;
    while (left <= right) {
        const mid = Math.floor((left + right) / 2);
        if (nums[mid] >= target) right = mid - 1;
        else left = mid + 1;
    }
    const first = left;
    left = 0; right = n - 1;
    while (left <= right) {
        const mid = Math.floor((left + right) / 2);
        if (nums[mid] <= target) left = mid + 1;
        else right = mid - 1;
    }
    const last = right;
    if (first <= last && first < n && nums[first] === target) return [first, last];
    return [-1, -1];
};''',
      'go': r'''func searchRange(nums []int, target int) []int {
    n := len(nums)
    left, right := 0, n-1
    for left <= right {
        mid := left + (right-left)/2
        if nums[mid] >= target {
            right = mid - 1
        } else {
            left = mid + 1
        }
    }
    first := left
    left, right = 0, n-1
    for left <= right {
        mid := left + (right-left)/2
        if nums[mid] <= target {
            left = mid + 1
        } else {
            right = mid - 1
        }
    }
    last := right
    if first <= last && first < n && nums[first] == target {
        return []int{first, last}
    }
    return []int{-1, -1}
}''',
      'php': r'''class Solution {
    /**
     * @param Integer[] $nums
     * @param Integer $target
     * @return Integer[]
     */
    function searchRange($nums, $target) {
        $n = count($nums);
        $left = 0; $right = $n - 1;
        while ($left <= $right) {
            $mid = intdiv($left + $right, 2);
            if ($nums[$mid] >= $target) $right = $mid - 1;
            else $left = $mid + 1;
        }
        $first = $left;
        $left = 0; $right = $n - 1;
        while ($left <= $right) {
            $mid = intdiv($left + $right, 2);
            if ($nums[$mid] <= $target) $left = $mid + 1;
            else $right = $mid - 1;
        }
        $last = $right;
        if ($first <= $last && $first < $n && $nums[$first] == $target) return [$first, $last];
        return [-1, -1];
    }
}''',
      'typescript':
          r'''function searchRange(nums: number[], target: number): number[] {
    const n = nums.length;
    let left = 0, right = n - 1;
    while (left <= right) {
        const mid = Math.floor((left + right) / 2);
        if (nums[mid] >= target) right = mid - 1;
        else left = mid + 1;
    }
    const first = left;
    left = 0; right = n - 1;
    while (left <= right) {
        const mid = Math.floor((left + right) / 2);
        if (nums[mid] <= target) left = mid + 1;
        else right = mid - 1;
    }
    const last = right;
    if (first <= last && first < n && nums[first] === target) return [first, last];
    return [-1, -1];
}''',
      'ruby': r'''def search_range(nums, target)
  n = nums.length
  left, right = 0, n - 1
  while left <= right
    mid = (left + right) / 2
    if nums[mid] >= target
      right = mid - 1
    else
      left = mid + 1
    end
  end
  first = left
  left, right = 0, n - 1
  while left <= right
    mid = (left + right) / 2
    if nums[mid] <= target
      left = mid + 1
    else
      right = mid - 1
    end
  end
  last = right
  if first <= last && first < n && nums[first] == target
    [first, last]
  else
    [-1, -1]
  end
end''',
      'rust': r'''impl Solution {
    pub fn search_range(nums: Vec<i32>, target: i32) -> Vec<i32> {
        let n = nums.len();
        let mut left = 0;
        let mut right = n as i32 - 1;
        while left <= right {
            let mid = left + (right - left) / 2;
            if nums[mid as usize] >= target {
                right = mid - 1;
            } else {
                left = mid + 1;
            }
        }
        let first = left;
        left = 0;
        right = n as i32 - 1;
        while left <= right {
            let mid = left + (right - left) / 2;
            if nums[mid as usize] <= target {
                left = mid + 1;
            } else {
                right = mid - 1;
            }
        }
        let last = right;
        if first <= last && first < n as i32 && nums[first as usize] == target {
            vec![first, last]
        } else {
            vec![-1, -1]
        }
    }
}''',
      'kotlin': r'''class Solution {
    fun searchRange(nums: IntArray, target: Int): IntArray {
        val n = nums.size
        var left = 0
        var right = n - 1
        while (left <= right) {
            val mid = left + (right - left) / 2
            if (nums[mid] >= target) right = mid - 1
            else left = mid + 1
        }
        val first = left
        left = 0
        right = n - 1
        while (left <= right) {
            val mid = left + (right - left) / 2
            if (nums[mid] <= target) left = mid + 1
            else right = mid - 1
        }
        val last = right
        return if (first <= last && first < n && nums[first] == target) intArrayOf(first, last) else intArrayOf(-1, -1)
    }
}''',
      'swift': r'''class Solution {
    func searchRange(_ nums: [Int], _ target: Int) -> [Int] {
        let n = nums.count
        var left = 0
        var right = n - 1
        while left <= right {
            let mid = left + (right - left) / 2
            if nums[mid] >= target {
                right = mid - 1
            } else {
                left = mid + 1
            }
        }
        let first = left
        left = 0
        right = n - 1
        while left <= right {
            let mid = left + (right - left) / 2
            if nums[mid] <= target {
                left = mid + 1
            } else {
                right = mid - 1
            }
        }
        let last = right
        if first <= last && first < n && nums[first] == target {
            return [first, last]
        }
        return [-1, -1]
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-39',
    number: 39,
    title: "Combination Sum",
    titleZh: "组合总和",
    slug: 'combination-sum',
    type: LeetCodeType.backtracking,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/39-CombinationSum.go',
    annotationZh: r'''核心思路是回溯搜索所有可能的组合。首先对候选数组排序，便于剪枝。递归函数从当前起始索引开始，尝试将每个候选数加入当前组合，并更新剩余目标值。若剩余目标为 0，则将当前组合加入结果；若剩余目标小于 0，则跳过。由于同一个数可以重复使用，递归时传入的起始索引仍为当前索引，而不是 i+1。关键步骤：排序、递归、剪枝（当候选数大于剩余目标时直接跳出循环）。时间复杂度：O(N^(T/M))，其中 N 是候选数个数，T 是目标值，M 是最小候选数；空间复杂度：O(T/M) 用于递归栈和组合存储。''',
    annotationEn: r'''The core idea is to use backtracking to search for all possible combinations. First, sort the candidates array to enable pruning. The recursive function starts from a given index and tries to include each candidate in the current combination, updating the remaining target. If the remaining target becomes 0, add the current combination to the result; if it becomes negative, skip. Since the same number can be used multiple times, the recursive call passes the current index, not i+1. Key steps: sort, recurse, and prune (break when a candidate exceeds the remaining target). Time complexity: O(N^(T/M)), where N is the number of candidates, T is the target, and M is the smallest candidate; space complexity: O(T/M) for recursion stack and combination storage.''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    vector<vector<int>> combinationSum(vector<int>& candidates, int target) {
        sort(candidates.begin(), candidates.end());
        vector<vector<int>> res;
        vector<int> path;
        function<void(int, int)> dfs = [&](int start, int remain) {
            if (remain == 0) {
                res.push_back(path);
                return;
            }
            for (int i = start; i < candidates.size(); ++i) {
                if (candidates[i] > remain) break;
                path.push_back(candidates[i]);
                dfs(i, remain - candidates[i]);
                path.pop_back();
            }
        };
        dfs(0, target);
        return res;
    }
};''',
      'python': r'''class Solution:
    def combinationSum(self, candidates: List[int], target: int) -> List[List[int]]:
        candidates.sort()
        res = []
        def dfs(start, remain, path):
            if remain == 0:
                res.append(path[:])
                return
            for i in range(start, len(candidates)):
                if candidates[i] > remain:
                    break
                path.append(candidates[i])
                dfs(i, remain - candidates[i], path)
                path.pop()
        dfs(0, target, [])
        return res''',
      'java': r'''class Solution {
    public List<List<Integer>> combinationSum(int[] candidates, int target) {
        Arrays.sort(candidates);
        List<List<Integer>> res = new ArrayList<>();
        backtrack(candidates, target, 0, new ArrayList<>(), res);
        return res;
    }
    private void backtrack(int[] candidates, int remain, int start, List<Integer> path, List<List<Integer>> res) {
        if (remain == 0) {
            res.add(new ArrayList<>(path));
            return;
        }
        for (int i = start; i < candidates.length; i++) {
            if (candidates[i] > remain) break;
            path.add(candidates[i]);
            backtrack(candidates, remain - candidates[i], i, path, res);
            path.remove(path.size() - 1);
        }
    }
}''',
      'javascript': r'''/**
 * @param {number[]} candidates
 * @param {number} target
 * @return {number[][]}
 */
var combinationSum = function(candidates, target) {
    candidates.sort((a, b) => a - b);
    const res = [];
    const dfs = (start, remain, path) => {
        if (remain === 0) {
            res.push([...path]);
            return;
        }
        for (let i = start; i < candidates.length; i++) {
            if (candidates[i] > remain) break;
            path.push(candidates[i]);
            dfs(i, remain - candidates[i], path);
            path.pop();
        }
    };
    dfs(0, target, []);
    return res;
};''',
      'go': r'''func combinationSum(candidates []int, target int) [][]int {
    sort.Ints(candidates)
    res := [][]int{}
    var dfs func(start, remain int, path []int)
    dfs = func(start, remain int, path []int) {
        if remain == 0 {
            res = append(res, append([]int{}, path...))
            return
        }
        for i := start; i < len(candidates); i++ {
            if candidates[i] > remain {
                break
            }
            path = append(path, candidates[i])
            dfs(i, remain-candidates[i], path)
            path = path[:len(path)-1]
        }
    }
    dfs(0, target, []int{})
    return res
}''',
      'php': r'''class Solution {
    function combinationSum($candidates, $target) {
        sort($candidates);
        $res = [];
        $this->dfs($candidates, $target, 0, [], $res);
        return $res;
    }
    private function dfs($candidates, $remain, $start, $path, &$res) {
        if ($remain == 0) {
            $res[] = $path;
            return;
        }
        for ($i = $start; $i < count($candidates); $i++) {
            if ($candidates[$i] > $remain) break;
            $path[] = $candidates[$i];
            $this->dfs($candidates, $remain - $candidates[$i], $i, $path, $res);
            array_pop($path);
        }
    }
}''',
      'typescript': r'''function combinationSum(candidates: number[], target: number): number[][] {
    candidates.sort((a, b) => a - b);
    const res: number[][] = [];
    const dfs = (start: number, remain: number, path: number[]) => {
        if (remain === 0) {
            res.push([...path]);
            return;
        }
        for (let i = start; i < candidates.length; i++) {
            if (candidates[i] > remain) break;
            path.push(candidates[i]);
            dfs(i, remain - candidates[i], path);
            path.pop();
        }
    };
    dfs(0, target, []);
    return res;
}''',
      'ruby': r'''def combination_sum(candidates, target)
  candidates.sort!
  res = []
  dfs = lambda do |start, remain, path|
    if remain == 0
      res << path.dup
      return
    end
    (start...candidates.length).each do |i|
      break if candidates[i] > remain
      path << candidates[i]
      dfs.call(i, remain - candidates[i], path)
      path.pop
    end
  end
  dfs.call(0, target, [])
  res
end''',
      'rust': r'''impl Solution {
    pub fn combination_sum(candidates: Vec<i32>, target: i32) -> Vec<Vec<i32>> {
        let mut candidates = candidates;
        candidates.sort();
        let mut res = Vec::new();
        let mut path = Vec::new();
        Self::dfs(&candidates, target, 0, &mut path, &mut res);
        res
    }
    fn dfs(candidates: &[i32], remain: i32, start: usize, path: &mut Vec<i32>, res: &mut Vec<Vec<i32>>) {
        if remain == 0 {
            res.push(path.clone());
            return;
        }
        for i in start..candidates.len() {
            if candidates[i] > remain {
                break;
            }
            path.push(candidates[i]);
            Self::dfs(candidates, remain - candidates[i], i, path, res);
            path.pop();
        }
    }
}''',
      'kotlin': r'''class Solution {
    fun combinationSum(candidates: IntArray, target: Int): List<List<Int>> {
        candidates.sort()
        val res = mutableListOf<List<Int>>()
        fun dfs(start: Int, remain: Int, path: MutableList<Int>) {
            if (remain == 0) {
                res.add(path.toList())
                return
            }
            for (i in start until candidates.size) {
                if (candidates[i] > remain) break
                path.add(candidates[i])
                dfs(i, remain - candidates[i], path)
                path.removeAt(path.size - 1)
            }
        }
        dfs(0, target, mutableListOf())
        return res
    }
}''',
      'swift': r'''class Solution {
    func combinationSum(_ candidates: [Int], _ target: Int) -> [[Int]] {
        let sorted = candidates.sorted()
        var res = [[Int]]()
        func dfs(_ start: Int, _ remain: Int, _ path: inout [Int]) {
            if remain == 0 {
                res.append(path)
                return
            }
            for i in start..<sorted.count {
                if sorted[i] > remain { break }
                path.append(sorted[i])
                dfs(i, remain - sorted[i], &path)
                path.removeLast()
            }
        }
        var path = [Int]()
        dfs(0, target, &path)
        return res
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-42',
    number: 42,
    title: "Trapping Rain Water",
    titleZh: "接雨水",
    slug: 'trapping-rain-water',
    type: LeetCodeType.twoPointers,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/42-TrappingRainWater.go',
    annotationZh: r'''核心思路：每个位置能接的水量等于 min(左侧最高柱, 右侧最高柱) - 当前高度。若对每个位置都重新扫描左右两侧，复杂度为 O(n^2)。

关键步骤：使用双指针 left、right 从两端向中间收缩，同时维护 leftMax 与 rightMax。当 height[left] < height[right] 时，说明左侧瓶颈由 leftMax 决定，若 height[left] < leftMax 则累加 leftMax - height[left]，否则更新 leftMax，然后 left++；反之对称处理右侧。

复杂度：每个元素只被访问一次，时间 O(n)，额外空间 O(1)。''',
    annotationEn: r'''Core idea: the water trapped at index i equals min(max height on the left, max height on the right) - height[i]. Recomputing both maxima for every index costs O(n^2).

Key steps: use two pointers left and right moving inward while maintaining leftMax and rightMax. If height[left] < height[right], the bottleneck on the left is determined by leftMax: if height[left] < leftMax, add leftMax - height[left]; otherwise update leftMax. Then advance left. Otherwise handle the right side symmetrically: if height[right] < rightMax, add rightMax - height[right]; else update rightMax, then decrement right.

Complexity: each element is visited once, so time is O(n) and extra space is O(1).''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    int trap(vector<int>& height) {
        int left = 0, right = height.size() - 1;
        int leftMax = 0, rightMax = 0, water = 0;
        while (left < right) {
            if (height[left] < height[right]) {
                if (height[left] >= leftMax) leftMax = height[left];
                else water += leftMax - height[left];
                ++left;
            } else {
                if (height[right] >= rightMax) rightMax = height[right];
                else water += rightMax - height[right];
                --right;
            }
        }
        return water;
    }
};''',
      'python': r'''class Solution:
    def trap(self, height: List[int]) -> int:
        left, right = 0, len(height) - 1
        left_max = right_max = water = 0
        while left < right:
            if height[left] < height[right]:
                if height[left] >= left_max:
                    left_max = height[left]
                else:
                    water += left_max - height[left]
                left += 1
            else:
                if height[right] >= right_max:
                    right_max = height[right]
                else:
                    water += right_max - height[right]
                right -= 1
        return water''',
      'java': r'''class Solution {
    public int trap(int[] height) {
        int left = 0, right = height.length - 1;
        int leftMax = 0, rightMax = 0, water = 0;
        while (left < right) {
            if (height[left] < height[right]) {
                if (height[left] >= leftMax) leftMax = height[left];
                else water += leftMax - height[left];
                left++;
            } else {
                if (height[right] >= rightMax) rightMax = height[right];
                else water += rightMax - height[right];
                right--;
            }
        }
        return water;
    }
}''',
      'javascript': r'''/**
 * @param {number[]} height
 * @return {number}
 */
var trap = function(height) {
    let left = 0, right = height.length - 1;
    let leftMax = 0, rightMax = 0, water = 0;
    while (left < right) {
        if (height[left] < height[right]) {
            if (height[left] >= leftMax) leftMax = height[left];
            else water += leftMax - height[left];
            left++;
        } else {
            if (height[right] >= rightMax) rightMax = height[right];
            else water += rightMax - height[right];
            right--;
        }
    }
    return water;
};''',
      'go': r'''func trap(height []int) int {
    left, right := 0, len(height)-1
    leftMax, rightMax, water := 0, 0, 0
    for left < right {
        if height[left] < height[right] {
            if height[left] >= leftMax {
                leftMax = height[left]
            } else {
                water += leftMax - height[left]
            }
            left++
        } else {
            if height[right] >= rightMax {
                rightMax = height[right]
            } else {
                water += rightMax - height[right]
            }
            right--
        }
    }
    return water
}''',
      'php': r'''class Solution {
    function trap($height) {
        $left = 0;
        $right = count($height) - 1;
        $leftMax = 0;
        $rightMax = 0;
        $water = 0;
        while ($left < $right) {
            if ($height[$left] < $height[$right]) {
                if ($height[$left] >= $leftMax) $leftMax = $height[$left];
                else $water += $leftMax - $height[$left];
                $left++;
            } else {
                if ($height[$right] >= $rightMax) $rightMax = $height[$right];
                else $water += $rightMax - $height[$right];
                $right--;
            }
        }
        return $water;
    }
}''',
      'typescript': r'''function trap(height: number[]): number {
    let left = 0, right = height.length - 1;
    let leftMax = 0, rightMax = 0, water = 0;
    while (left < right) {
        if (height[left] < height[right]) {
            if (height[left] >= leftMax) leftMax = height[left];
            else water += leftMax - height[left];
            left++;
        } else {
            if (height[right] >= rightMax) rightMax = height[right];
            else water += rightMax - height[right];
            right--;
        }
    }
    return water;
}''',
      'ruby': r'''def trap(height)
  left = 0
  right = height.length - 1
  left_max = 0
  right_max = 0
  water = 0
  while left < right
    if height[left] < height[right]
      if height[left] >= left_max
        left_max = height[left]
      else
        water += left_max - height[left]
      end
      left += 1
    else
      if height[right] >= right_max
        right_max = height[right]
      else
        water += right_max - height[right]
      end
      right -= 1
    end
  end
  water
end''',
      'rust': r'''impl Solution {
    pub fn trap(height: Vec<i32>) -> i32 {
        let mut left = 0usize;
        let mut right = height.len() - 1;
        let mut left_max = 0;
        let mut right_max = 0;
        let mut water = 0;
        while left < right {
            if height[left] < height[right] {
                if height[left] >= left_max {
                    left_max = height[left];
                } else {
                    water += left_max - height[left];
                }
                left += 1;
            } else {
                if height[right] >= right_max {
                    right_max = height[right];
                } else {
                    water += right_max - height[right];
                }
                right -= 1;
            }
        }
        water
    }
}''',
      'kotlin': r'''class Solution {
    fun trap(height: IntArray): Int {
        var left = 0
        var right = height.size - 1
        var leftMax = 0
        var rightMax = 0
        var water = 0
        while (left < right) {
            if (height[left] < height[right]) {
                if (height[left] >= leftMax) leftMax = height[left]
                else water += leftMax - height[left]
                left++
            } else {
                if (height[right] >= rightMax) rightMax = height[right]
                else water += rightMax - height[right]
                right--
            }
        }
        return water
    }
}''',
      'swift': r'''class Solution {
    func trap(_ height: [Int]) -> Int {
        var left = 0
        var right = height.count - 1
        var leftMax = 0
        var rightMax = 0
        var water = 0
        while left < right {
            if height[left] < height[right] {
                if height[left] >= leftMax {
                    leftMax = height[left]
                } else {
                    water += leftMax - height[left]
                }
                left += 1
            } else {
                if height[right] >= rightMax {
                    rightMax = height[right]
                } else {
                    water += rightMax - height[right]
                }
                right -= 1
            }
        }
        return water
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-46',
    number: 46,
    title: "Permutations",
    titleZh: "全排列",
    slug: 'permutations',
    type: LeetCodeType.backtracking,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/46-Permutations.go',
    annotationZh: r'''核心思路是使用回溯法（DFS）生成所有排列。维护一个当前路径 path 和一个布尔数组 used 记录哪些数字已被使用。每次递归时，遍历所有数字，如果当前数字未被使用，则将其加入 path，标记 used，然后递归下一层；递归返回后，撤销选择（从 path 移除并重置 used）。当 path 长度等于 nums 长度时，将 path 的副本加入结果集。关键步骤包括：初始化结果集和 used 数组；从空 path 开始递归；在递归中尝试每个未使用的数字；达到长度时保存结果；回溯时恢复状态。时间复杂度为 O(n * n!)，因为共有 n! 个排列，每个排列需要 O(n) 时间复制到结果中。空间复杂度为 O(n) 用于递归栈和 used 数组，以及 O(n * n!) 用于存储结果。''',
    annotationEn: r'''The core idea is to use backtracking (DFS) to generate all permutations. Maintain a current path and a boolean array used to track which numbers have been used. In each recursive call, iterate through all numbers; if a number is not used, add it to the path, mark it as used, and recurse to the next level. After returning from recursion, undo the choice by removing the number from the path and resetting its used status. When the path length equals the length of nums, add a copy of the path to the result. Key steps: initialize result and used array; start recursion with an empty path; try each unused number; save result when length matches; backtrack by restoring state. Time complexity is O(n * n!) because there are n! permutations and each takes O(n) time to copy into the result. Space complexity is O(n) for recursion stack and used array, plus O(n * n!) for storing the result.''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    vector<vector<int>> permute(vector<int>& nums) {
        vector<vector<int>> res;
        vector<int> path;
        vector<bool> used(nums.size(), false);
        function<void()> dfs = [&]() {
            if (path.size() == nums.size()) {
                res.push_back(path);
                return;
            }
            for (int i = 0; i < nums.size(); ++i) {
                if (!used[i]) {
                    used[i] = true;
                    path.push_back(nums[i]);
                    dfs();
                    path.pop_back();
                    used[i] = false;
                }
            }
        };
        dfs();
        return res;
    }
};''',
      'python': r'''class Solution:
    def permute(self, nums: List[int]) -> List[List[int]]:
        res = []
        path = []
        used = [False] * len(nums)
        def dfs():
            if len(path) == len(nums):
                res.append(path[:])
                return
            for i in range(len(nums)):
                if not used[i]:
                    used[i] = True
                    path.append(nums[i])
                    dfs()
                    path.pop()
                    used[i] = False
        dfs()
        return res''',
      'java': r'''class Solution {
    public List<List<Integer>> permute(int[] nums) {
        List<List<Integer>> res = new ArrayList<>();
        List<Integer> path = new ArrayList<>();
        boolean[] used = new boolean[nums.length];
        dfs(nums, used, path, res);
        return res;
    }
    private void dfs(int[] nums, boolean[] used, List<Integer> path, List<List<Integer>> res) {
        if (path.size() == nums.length) {
            res.add(new ArrayList<>(path));
            return;
        }
        for (int i = 0; i < nums.length; i++) {
            if (!used[i]) {
                used[i] = true;
                path.add(nums[i]);
                dfs(nums, used, path, res);
                path.remove(path.size() - 1);
                used[i] = false;
            }
        }
    }
}''',
      'javascript': r'''/**
 * @param {number[]} nums
 * @return {number[][]}
 */
var permute = function(nums) {
    const res = [];
    const path = [];
    const used = new Array(nums.length).fill(false);
    const dfs = () => {
        if (path.length === nums.length) {
            res.push([...path]);
            return;
        }
        for (let i = 0; i < nums.length; i++) {
            if (!used[i]) {
                used[i] = true;
                path.push(nums[i]);
                dfs();
                path.pop();
                used[i] = false;
            }
        }
    };
    dfs();
    return res;
};''',
      'go': r'''func permute(nums []int) [][]int {
    res := [][]int{}
    path := []int{}
    used := make([]bool, len(nums))
    var dfs func()
    dfs = func() {
        if len(path) == len(nums) {
            tmp := make([]int, len(path))
            copy(tmp, path)
            res = append(res, tmp)
            return
        }
        for i := 0; i < len(nums); i++ {
            if !used[i] {
                used[i] = true
                path = append(path, nums[i])
                dfs()
                path = path[:len(path)-1]
                used[i] = false
            }
        }
    }
    dfs()
    return res
}''',
      'php': r'''class Solution {
    /**
     * @param Integer[] $nums
     * @return Integer[][]
     */
    function permute($nums) {
        $res = [];
        $path = [];
        $used = array_fill(0, count($nums), false);
        $dfs = function() use (&$dfs, &$res, &$path, &$used, $nums) {
            if (count($path) == count($nums)) {
                $res[] = $path;
                return;
            }
            for ($i = 0; $i < count($nums); $i++) {
                if (!$used[$i]) {
                    $used[$i] = true;
                    $path[] = $nums[$i];
                    $dfs();
                    array_pop($path);
                    $used[$i] = false;
                }
            }
        };
        $dfs();
        return $res;
    }
}''',
      'typescript': r'''function permute(nums: number[]): number[][] {
    const res: number[][] = [];
    const path: number[] = [];
    const used: boolean[] = new Array(nums.length).fill(false);
    const dfs = () => {
        if (path.length === nums.length) {
            res.push([...path]);
            return;
        }
        for (let i = 0; i < nums.length; i++) {
            if (!used[i]) {
                used[i] = true;
                path.push(nums[i]);
                dfs();
                path.pop();
                used[i] = false;
            }
        }
    };
    dfs();
    return res;
}''',
      'ruby': r'''def permute(nums)
  res = []
  path = []
  used = Array.new(nums.length, false)
  dfs = lambda do
    if path.length == nums.length
      res << path.dup
      return
    end
    nums.each_with_index do |num, i|
      next if used[i]
      used[i] = true
      path << num
      dfs.call
      path.pop
      used[i] = false
    end
  end
  dfs.call
  res
end''',
      'rust': r'''impl Solution {
    pub fn permute(nums: Vec<i32>) -> Vec<Vec<i32>> {
        let mut res = Vec::new();
        let mut path = Vec::new();
        let mut used = vec![false; nums.len()];
        Self::dfs(&nums, &mut used, &mut path, &mut res);
        res
    }
    fn dfs(nums: &[i32], used: &mut [bool], path: &mut Vec<i32>, res: &mut Vec<Vec<i32>>) {
        if path.len() == nums.len() {
            res.push(path.clone());
            return;
        }
        for i in 0..nums.len() {
            if !used[i] {
                used[i] = true;
                path.push(nums[i]);
                Self::dfs(nums, used, path, res);
                path.pop();
                used[i] = false;
            }
        }
    }
}''',
      'kotlin': r'''class Solution {
    fun permute(nums: IntArray): List<List<Int>> {
        val res = mutableListOf<List<Int>>()
        val path = mutableListOf<Int>()
        val used = BooleanArray(nums.size)
        fun dfs() {
            if (path.size == nums.size) {
                res.add(path.toList())
                return
            }
            for (i in nums.indices) {
                if (!used[i]) {
                    used[i] = true
                    path.add(nums[i])
                    dfs()
                    path.removeAt(path.size - 1)
                    used[i] = false
                }
            }
        }
        dfs()
        return res
    }
}''',
      'swift': r'''class Solution {
    func permute(_ nums: [Int]) -> [[Int]] {
        var res = [[Int]]()
        var path = [Int]()
        var used = [Bool](repeating: false, count: nums.count)
        func dfs() {
            if path.count == nums.count {
                res.append(path)
                return
            }
            for i in 0..<nums.count {
                if !used[i] {
                    used[i] = true
                    path.append(nums[i])
                    dfs()
                    path.removeLast()
                    used[i] = false
                }
            }
        }
        dfs()
        return res
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-48',
    number: 48,
    title: "Rotate Image",
    titleZh: "旋转图像",
    slug: 'rotate-image',
    type: LeetCodeType.matrix,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/48-RotateImage.go',
    annotationZh: r'''核心思路：顺时针旋转90度等价于先将矩阵上下翻转，再沿主对角线转置。
关键步骤：
1. 上下翻转：交换第 i 行与第 n-1-i 行，i 从 0 到 n/2-1。
2. 转置：交换 matrix[i][j] 与 matrix[j][i]，其中 j 从 i+1 到 n-1。
时间复杂度 O(n^2)，空间复杂度 O(1)，满足原地修改要求。''',
    annotationEn: r'''Core idea: Rotating a matrix 90 degrees clockwise is equivalent to first reversing it up to down, then swapping the symmetry (transposing).
Key steps:
1. Reverse rows: swap row i with row n-1-i for i from 0 to n/2-1.
2. Transpose: swap matrix[i][j] with matrix[j][i] for j from i+1 to n-1.
Time complexity O(n^2), space complexity O(1), in-place as required.''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    void rotate(vector<vector<int>>& matrix) {
        int n = matrix.size();
        for (int i = 0; i < n / 2; ++i) {
            swap(matrix[i], matrix[n - 1 - i]);
        }
        for (int i = 0; i < n; ++i) {
            for (int j = i + 1; j < n; ++j) {
                swap(matrix[i][j], matrix[j][i]);
            }
        }
    }
};''',
      'python': r'''class Solution:
    def rotate(self, matrix: List[List[int]]) -> None:
        n = len(matrix)
        for i in range(n // 2):
            matrix[i], matrix[n - 1 - i] = matrix[n - 1 - i], matrix[i]
        for i in range(n):
            for j in range(i + 1, n):
                matrix[i][j], matrix[j][i] = matrix[j][i], matrix[i][j]''',
      'java': r'''class Solution {
    public void rotate(int[][] matrix) {
        int n = matrix.length;
        for (int i = 0; i < n / 2; i++) {
            int[] temp = matrix[i];
            matrix[i] = matrix[n - 1 - i];
            matrix[n - 1 - i] = temp;
        }
        for (int i = 0; i < n; i++) {
            for (int j = i + 1; j < n; j++) {
                int temp = matrix[i][j];
                matrix[i][j] = matrix[j][i];
                matrix[j][i] = temp;
            }
        }
    }
}''',
      'javascript': r'''/**
 * @param {number[][]} matrix
 * @return {void} Do not return anything, modify matrix in-place instead.
 */
var rotate = function(matrix) {
    const n = matrix.length;
    for (let i = 0; i < Math.floor(n / 2); i++) {
        [matrix[i], matrix[n - 1 - i]] = [matrix[n - 1 - i], matrix[i]];
    }
    for (let i = 0; i < n; i++) {
        for (let j = i + 1; j < n; j++) {
            [matrix[i][j], matrix[j][i]] = [matrix[j][i], matrix[i][j]];
        }
    }
};''',
      'go': r'''func rotate(matrix [][]int) {
    n := len(matrix)
    for i := 0; i < n/2; i++ {
        matrix[i], matrix[n-1-i] = matrix[n-1-i], matrix[i]
    }
    for i := 0; i < n; i++ {
        for j := i + 1; j < n; j++ {
            matrix[i][j], matrix[j][i] = matrix[j][i], matrix[i][j]
        }
    }
}''',
      'php': r'''class Solution {
    function rotate(&$matrix) {
        $n = count($matrix);
        for ($i = 0; $i < intdiv($n, 2); $i++) {
            $temp = $matrix[$i];
            $matrix[$i] = $matrix[$n - 1 - $i];
            $matrix[$n - 1 - $i] = $temp;
        }
        for ($i = 0; $i < $n; $i++) {
            for ($j = $i + 1; $j < $n; $j++) {
                $temp = $matrix[$i][$j];
                $matrix[$i][$j] = $matrix[$j][$i];
                $matrix[$j][$i] = $temp;
            }
        }
    }
}''',
      'typescript': r'''function rotate(matrix: number[][]): void {
    const n = matrix.length;
    for (let i = 0; i < Math.floor(n / 2); i++) {
        [matrix[i], matrix[n - 1 - i]] = [matrix[n - 1 - i], matrix[i]];
    }
    for (let i = 0; i < n; i++) {
        for (let j = i + 1; j < n; j++) {
            [matrix[i][j], matrix[j][i]] = [matrix[j][i], matrix[i][j]];
        }
    }
}''',
      'ruby': r'''def rotate(matrix)
  n = matrix.length
  (0...n/2).each do |i|
    matrix[i], matrix[n - 1 - i] = matrix[n - 1 - i], matrix[i]
  end
  (0...n).each do |i|
    ((i + 1)...n).each do |j|
      matrix[i][j], matrix[j][i] = matrix[j][i], matrix[i][j]
    end
  end
end''',
      'rust': r'''impl Solution {
    pub fn rotate(matrix: &mut Vec<Vec<i32>>) {
        let n = matrix.len();
        for i in 0..n / 2 {
            matrix.swap(i, n - 1 - i);
        }
        for i in 0..n {
            for j in i + 1..n {
                let temp = matrix[i][j];
                matrix[i][j] = matrix[j][i];
                matrix[j][i] = temp;
            }
        }
    }
}''',
      'kotlin': r'''class Solution {
    fun rotate(matrix: Array<IntArray>) {
        val n = matrix.size
        for (i in 0 until n / 2) {
            val temp = matrix[i]
            matrix[i] = matrix[n - 1 - i]
            matrix[n - 1 - i] = temp
        }
        for (i in 0 until n) {
            for (j in i + 1 until n) {
                val temp = matrix[i][j]
                matrix[i][j] = matrix[j][i]
                matrix[j][i] = temp
            }
        }
    }
}''',
      'swift': r'''class Solution {
    func rotate(_ matrix: inout [[Int]]) {
        let n = matrix.count
        for i in 0..<n/2 {
            matrix.swapAt(i, n - 1 - i)
        }
        for i in 0..<n {
            for j in (i + 1)..<n {
                let temp = matrix[i][j]
                matrix[i][j] = matrix[j][i]
                matrix[j][i] = temp
            }
        }
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-49',
    number: 49,
    title: "Group Anagrams",
    titleZh: "字母异位词分组",
    slug: 'group-anagrams',
    type: LeetCodeType.hashTable,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/49-GroupAnagrams.go',
    annotationZh:
        r'''核心思路：互为字母异位词的字符串，其字符排序后的结果必然相同。因此可以把排序后的字符串作为哈希表的 key，把原字符串按 key 分组。
关键步骤：1) 遍历 strs；2) 对每个字符串复制一份并排序，得到规范 key；3) 在 map 中以 key 查找对应列表，不存在则新建，然后把原字符串加入该列表；4) 遍历结束后返回 map 中所有 value。
复杂度：设 n 为字符串个数，k 为字符串最大长度。每个字符串排序耗时 O(k log k)，总时间 O(n·k log k)；哈希表存储所有字符串，空间 O(n·k)。''',
    annotationEn: r'''Core idea: two strings are anagrams exactly when their sorted character sequences are identical. Use the sorted string as a hash map key and group the original strings under that key.
Steps: iterate over strs; for each string, copy and sort its characters to build a canonical key; look up the key in the map, creating a new list if absent, then append the original string; finally return all values of the map.
Complexity: let n be the number of strings and k the maximum string length. Sorting each string costs O(k log k), so total time is O(n·k log k). The map stores all strings, giving O(n·k) space.''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    vector<vector<string>> groupAnagrams(vector<string>& strs) {
        unordered_map<string, vector<string>> groups;
        for (const string& s : strs) {
            string key = s;
            sort(key.begin(), key.end());
            groups[key].push_back(s);
        }
        vector<vector<string>> result;
        result.reserve(groups.size());
        for (auto& entry : groups) {
            result.push_back(move(entry.second));
        }
        return result;
    }
};''',
      'python': r'''class Solution:
    def groupAnagrams(self, strs: List[str]) -> List[List[str]]:
        groups = {}
        for s in strs:
            key = ''.join(sorted(s))
            groups.setdefault(key, []).append(s)
        return list(groups.values())''',
      'java': r'''class Solution {
    public List<List<String>> groupAnagrams(String[] strs) {
        Map<String, List<String>> groups = new HashMap<>();
        for (String s : strs) {
            char[] chars = s.toCharArray();
            Arrays.sort(chars);
            String key = new String(chars);
            groups.computeIfAbsent(key, k -> new ArrayList<>()).add(s);
        }
        return new ArrayList<>(groups.values());
    }
}''',
      'javascript': r'''/**
 * @param {string[]} strs
 * @return {string[][]}
 */
var groupAnagrams = function(strs) {
    const groups = new Map();
    for (const s of strs) {
        const key = s.split('').sort().join('');
        if (!groups.has(key)) {
            groups.set(key, []);
        }
        groups.get(key).push(s);
    }
    return Array.from(groups.values());
};''',
      'go': r'''func groupAnagrams(strs []string) [][]string {
    groups := make(map[string][]string)
    for _, s := range strs {
        b := []byte(s)
        sort.Slice(b, func(i, j int) bool { return b[i] < b[j] })
        key := string(b)
        groups[key] = append(groups[key], s)
    }
    result := make([][]string, 0, len(groups))
    for _, group := range groups {
        result = append(result, group)
    }
    return result
}''',
      'php': r'''class Solution {
    /**
     * @param String[] $strs
     * @return String[][]
     */
    function groupAnagrams($strs) {
        $groups = [];
        foreach ($strs as $s) {
            $chars = str_split($s);
            sort($chars);
            $key = implode('', $chars);
            if (!isset($groups[$key])) {
                $groups[$key] = [];
            }
            $groups[$key][] = $s;
        }
        return array_values($groups);
    }
}''',
      'typescript': r'''function groupAnagrams(strs: string[]): string[][] {
    const groups = new Map<string, string[]>();
    for (const s of strs) {
        const key = s.split('').sort().join('');
        const group = groups.get(key);
        if (group) {
            group.push(s);
        } else {
            groups.set(key, [s]);
        }
    }
    return Array.from(groups.values());
}''',
      'ruby': r'''# @param {String[]} strs
# @return {String[][]}
def group_anagrams(strs)
  groups = Hash.new { |hash, key| hash[key] = [] }
  strs.each do |s|
    key = s.chars.sort.join
    groups[key] << s
  end
  groups.values
end''',
      'rust': r'''impl Solution {
    pub fn group_anagrams(strs: Vec<String>) -> Vec<Vec<String>> {
        use std::collections::HashMap;
        let mut groups: HashMap<String, Vec<String>> = HashMap::new();
        for s in strs {
            let mut chars: Vec<char> = s.chars().collect();
            chars.sort_unstable();
            let key: String = chars.into_iter().collect();
            groups.entry(key).or_insert_with(Vec::new).push(s);
        }
        groups.into_values().collect()
    }
}''',
      'kotlin': r'''class Solution {
    fun groupAnagrams(strs: Array<String>): List<List<String>> {
        val groups = HashMap<String, MutableList<String>>()
        for (s in strs) {
            val key = s.toCharArray().sorted().joinToString("")
            groups.getOrPut(key) { mutableListOf() }.add(s)
        }
        return groups.values.toList()
    }
}''',
      'swift': r'''class Solution {
    func groupAnagrams(_ strs: [String]) -> [[String]] {
        var groups: [String: [String]] = [:]
        for s in strs {
            let key = String(s.sorted())
            groups[key, default: []].append(s)
        }
        return Array(groups.values)
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-51',
    number: 51,
    title: "N-Queens",
    titleZh: "N 皇后",
    slug: 'n-queens',
    type: LeetCodeType.backtracking,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/51-N-Queens.go',
    annotationZh: r'''使用回溯法逐行放置皇后。维护三个集合：列、主对角线（row-col）、副对角线（row+col），用于O(1)判断冲突。从第0行开始，尝试在当前行的每一列放置皇后，若列和两个对角线均未被占用，则放置并递归下一行。当行数等于n时，将当前棋盘加入结果。递归返回后撤销放置。时间复杂度O(n!)，空间复杂度O(n^2)（存储结果）或O(n)（递归栈和集合）。''',
    annotationEn: r'''Use backtracking to place queens row by row. Maintain three sets: columns, main diagonals (row-col), and anti-diagonals (row+col) for O(1) conflict checks. Starting from row 0, try placing a queen in each column. If the column and both diagonals are free, place the queen and recurse to the next row. When row equals n, add the current board to the result. After recursion, backtrack by removing the queen. Time complexity O(n!), space complexity O(n^2) for storing results or O(n) for recursion stack and sets.''',
    codes: <String, String>{
      'cpp': r'''class Solution {
    vector<vector<string>> res;
    vector<string> board;
    unordered_set<int> cols, diag1, diag2;
    void backtrack(int row, int n) {
        if (row == n) {
            res.push_back(board);
            return;
        }
        for (int col = 0; col < n; ++col) {
            int d1 = row - col, d2 = row + col;
            if (cols.count(col) || diag1.count(d1) || diag2.count(d2)) continue;
            board[row][col] = 'Q';
            cols.insert(col); diag1.insert(d1); diag2.insert(d2);
            backtrack(row + 1, n);
            board[row][col] = '.';
            cols.erase(col); diag1.erase(d1); diag2.erase(d2);
        }
    }
public:
    vector<vector<string>> solveNQueens(int n) {
        board.assign(n, string(n, '.'));
        backtrack(0, n);
        return res;
    }
};''',
      'python': r'''class Solution:
    def solveNQueens(self, n: int) -> List[List[str]]:
        res = []
        board = [['.'] * n for _ in range(n)]
        cols, diag1, diag2 = set(), set(), set()
        def backtrack(row):
            if row == n:
                res.append([''.join(r) for r in board])
                return
            for col in range(n):
                d1, d2 = row - col, row + col
                if col in cols or d1 in diag1 or d2 in diag2:
                    continue
                board[row][col] = 'Q'
                cols.add(col); diag1.add(d1); diag2.add(d2)
                backtrack(row + 1)
                board[row][col] = '.'
                cols.remove(col); diag1.remove(d1); diag2.remove(d2)
        backtrack(0)
        return res''',
      'java': r'''class Solution {
    List<List<String>> res = new ArrayList<>();
    char[][] board;
    Set<Integer> cols = new HashSet<>(), diag1 = new HashSet<>(), diag2 = new HashSet<>();
    public List<List<String>> solveNQueens(int n) {
        board = new char[n][n];
        for (char[] row : board) Arrays.fill(row, '.');
        backtrack(0, n);
        return res;
    }
    private void backtrack(int row, int n) {
        if (row == n) {
            List<String> list = new ArrayList<>();
            for (char[] r : board) list.add(new String(r));
            res.add(list);
            return;
        }
        for (int col = 0; col < n; col++) {
            int d1 = row - col, d2 = row + col;
            if (cols.contains(col) || diag1.contains(d1) || diag2.contains(d2)) continue;
            board[row][col] = 'Q';
            cols.add(col); diag1.add(d1); diag2.add(d2);
            backtrack(row + 1, n);
            board[row][col] = '.';
            cols.remove(col); diag1.remove(d1); diag2.remove(d2);
        }
    }
}''',
      'javascript': r'''/**
 * @param {number} n
 * @return {string[][]}
 */
var solveNQueens = function(n) {
    const res = [];
    const board = Array.from({length: n}, () => Array(n).fill('.'));
    const cols = new Set(), diag1 = new Set(), diag2 = new Set();
    function backtrack(row) {
        if (row === n) {
            res.push(board.map(r => r.join('')));
            return;
        }
        for (let col = 0; col < n; col++) {
            const d1 = row - col, d2 = row + col;
            if (cols.has(col) || diag1.has(d1) || diag2.has(d2)) continue;
            board[row][col] = 'Q';
            cols.add(col); diag1.add(d1); diag2.add(d2);
            backtrack(row + 1);
            board[row][col] = '.';
            cols.delete(col); diag1.delete(d1); diag2.delete(d2);
        }
    }
    backtrack(0);
    return res;
};''',
      'go': r'''func solveNQueens(n int) [][]string {
    res := [][]string{}
    board := make([][]byte, n)
    for i := range board {
        board[i] = make([]byte, n)
        for j := range board[i] {
            board[i][j] = '.'
        }
    }
    cols := make(map[int]bool)
    diag1 := make(map[int]bool)
    diag2 := make(map[int]bool)
    var backtrack func(row int)
    backtrack = func(row int) {
        if row == n {
            solution := make([]string, n)
            for i := range board {
                solution[i] = string(board[i])
            }
            res = append(res, solution)
            return
        }
        for col := 0; col < n; col++ {
            d1, d2 := row-col, row+col
            if cols[col] || diag1[d1] || diag2[d2] {
                continue
            }
            board[row][col] = 'Q'
            cols[col] = true
            diag1[d1] = true
            diag2[d2] = true
            backtrack(row + 1)
            board[row][col] = '.'
            delete(cols, col)
            delete(diag1, d1)
            delete(diag2, d2)
        }
    }
    backtrack(0)
    return res
}''',
      'php': r'''class Solution {
    private $res = [];
    private $board = [];
    private $cols = [];
    private $diag1 = [];
    private $diag2 = [];
    function solveNQueens($n) {
        $this->board = array_fill(0, $n, array_fill(0, $n, '.'));
        $this->backtrack(0, $n);
        return $this->res;
    }
    private function backtrack($row, $n) {
        if ($row == $n) {
            $solution = [];
            foreach ($this->board as $r) {
                $solution[] = implode('', $r);
            }
            $this->res[] = $solution;
            return;
        }
        for ($col = 0; $col < $n; $col++) {
            $d1 = $row - $col;
            $d2 = $row + $col;
            if (isset($this->cols[$col]) || isset($this->diag1[$d1]) || isset($this->diag2[$d2])) {
                continue;
            }
            $this->board[$row][$col] = 'Q';
            $this->cols[$col] = true;
            $this->diag1[$d1] = true;
            $this->diag2[$d2] = true;
            $this->backtrack($row + 1, $n);
            $this->board[$row][$col] = '.';
            unset($this->cols[$col], $this->diag1[$d1], $this->diag2[$d2]);
        }
    }
}''',
      'typescript': r'''function solveNQueens(n: number): string[][] {
    const res: string[][] = [];
    const board: string[][] = Array.from({ length: n }, () => Array(n).fill('.'));
    const cols = new Set<number>(), diag1 = new Set<number>(), diag2 = new Set<number>();
    function backtrack(row: number): void {
        if (row === n) {
            res.push(board.map(r => r.join('')));
            return;
        }
        for (let col = 0; col < n; col++) {
            const d1 = row - col, d2 = row + col;
            if (cols.has(col) || diag1.has(d1) || diag2.has(d2)) continue;
            board[row][col] = 'Q';
            cols.add(col); diag1.add(d1); diag2.add(d2);
            backtrack(row + 1);
            board[row][col] = '.';
            cols.delete(col); diag1.delete(d1); diag2.delete(d2);
        }
    }
    backtrack(0);
    return res;
}''',
      'ruby': r'''def solve_n_queens(n)
  res = []
  board = Array.new(n) { Array.new(n, '.') }
  cols = Set.new
  diag1 = Set.new
  diag2 = Set.new
  backtrack = lambda do |row|
    if row == n
      res << board.map(&:join)
      return
    end
    (0...n).each do |col|
      d1 = row - col
      d2 = row + col
      next if cols.include?(col) || diag1.include?(d1) || diag2.include?(d2)
      board[row][col] = 'Q'
      cols.add(col); diag1.add(d1); diag2.add(d2)
      backtrack.call(row + 1)
      board[row][col] = '.'
      cols.delete(col); diag1.delete(d1); diag2.delete(d2)
    end
  end
  backtrack.call(0)
  res
end''',
      'rust': r'''impl Solution {
    pub fn solve_n_queens(n: i32) -> Vec<Vec<String>> {
        let n = n as usize;
        let mut res = Vec::new();
        let mut board = vec![vec!['.'; n]; n];
        let mut cols = vec![false; n];
        let mut diag1 = vec![false; 2 * n];
        let mut diag2 = vec![false; 2 * n];
        fn backtrack(row: usize, n: usize, board: &mut Vec<Vec<char>>, cols: &mut Vec<bool>, diag1: &mut Vec<bool>, diag2: &mut Vec<bool>, res: &mut Vec<Vec<String>>) {
            if row == n {
                res.push(board.iter().map(|r| r.iter().collect()).collect());
                return;
            }
            for col in 0..n {
                let d1 = row + n - col;
                let d2 = row + col;
                if cols[col] || diag1[d1] || diag2[d2] {
                    continue;
                }
                board[row][col] = 'Q';
                cols[col] = true;
                diag1[d1] = true;
                diag2[d2] = true;
                backtrack(row + 1, n, board, cols, diag1, diag2, res);
                board[row][col] = '.';
                cols[col] = false;
                diag1[d1] = false;
                diag2[d2] = false;
            }
        }
        backtrack(0, n, &mut board, &mut cols, &mut diag1, &mut diag2, &mut res);
        res
    }
}''',
      'kotlin': r'''class Solution {
    fun solveNQueens(n: Int): List<List<String>> {
        val res = mutableListOf<List<String>>()
        val board = Array(n) { CharArray(n) { '.' } }
        val cols = BooleanArray(n)
        val diag1 = BooleanArray(2 * n)
        val diag2 = BooleanArray(2 * n)
        fun backtrack(row: Int) {
            if (row == n) {
                res.add(board.map { String(it) })
                return
            }
            for (col in 0 until n) {
                val d1 = row - col + n
                val d2 = row + col
                if (cols[col] || diag1[d1] || diag2[d2]) continue
                board[row][col] = 'Q'
                cols[col] = true
                diag1[d1] = true
                diag2[d2] = true
                backtrack(row + 1)
                board[row][col] = '.'
                cols[col] = false
                diag1[d1] = false
                diag2[d2] = false
            }
        }
        backtrack(0)
        return res
    }
}''',
      'swift': r'''class Solution {
    func solveNQueens(_ n: Int) -> [[String]] {
        var res = [[String]]()
        var board = Array(repeating: Array(repeating: Character("."), count: n), count: n)
        var cols = Set<Int>()
        var diag1 = Set<Int>()
        var diag2 = Set<Int>()
        func backtrack(_ row: Int) {
            if row == n {
                res.append(board.map { String($0) })
                return
            }
            for col in 0..<n {
                let d1 = row - col
                let d2 = row + col
                if cols.contains(col) || diag1.contains(d1) || diag2.contains(d2) { continue }
                board[row][col] = "Q"
                cols.insert(col)
                diag1.insert(d1)
                diag2.insert(d2)
                backtrack(row + 1)
                board[row][col] = "."
                cols.remove(col)
                diag1.remove(d1)
                diag2.remove(d2)
            }
        }
        backtrack(0)
        return res
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-53',
    number: 53,
    title: "Maximum Subarray",
    titleZh: "最大子数组和",
    slug: 'maximum-subarray',
    type: LeetCodeType.dynamicProgramming,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/53-MaximumSubarray.go',
    annotationZh: r'''核心思路是 Kadane 算法（动态规划）。维护两个变量：cur 表示以当前元素结尾的最大子数组和，best 表示全局最大子数组和。遍历数组，对于每个元素 num，更新 cur = max(num, cur + num)，即要么从当前元素重新开始，要么接上前面的子数组；然后更新 best = max(best, cur)。初始时 cur 和 best 都设为数组第一个元素。这样一次遍历即可找到最大子数组和。时间复杂度 O(n)，空间复杂度 O(1)。''',
    annotationEn: r'''The core idea is Kadane's algorithm (dynamic programming). Maintain two variables: cur, the maximum sum of a subarray ending at the current element, and best, the global maximum subarray sum. Iterate through the array; for each element num, update cur = max(num, cur + num), meaning either start a new subarray at num or extend the previous one. Then update best = max(best, cur). Initialize both cur and best to the first element. This finds the maximum subarray sum in one pass. Time complexity O(n), space complexity O(1).''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    int maxSubArray(vector<int>& nums) {
        int cur = nums[0], best = nums[0];
        for (int i = 1; i < nums.size(); ++i) {
            cur = max(nums[i], cur + nums[i]);
            best = max(best, cur);
        }
        return best;
    }
};''',
      'python': r'''class Solution:
    def maxSubArray(self, nums: List[int]) -> int:
        cur = best = nums[0]
        for num in nums[1:]:
            cur = max(num, cur + num)
            best = max(best, cur)
        return best''',
      'java': r'''class Solution {
    public int maxSubArray(int[] nums) {
        int cur = nums[0], best = nums[0];
        for (int i = 1; i < nums.length; i++) {
            cur = Math.max(nums[i], cur + nums[i]);
            best = Math.max(best, cur);
        }
        return best;
    }
}''',
      'javascript': r'''var maxSubArray = function(nums) {
    let cur = nums[0], best = nums[0];
    for (let i = 1; i < nums.length; i++) {
        cur = Math.max(nums[i], cur + nums[i]);
        best = Math.max(best, cur);
    }
    return best;
};''',
      'go': r'''func maxSubArray(nums []int) int {
    cur, best := nums[0], nums[0]
    for i := 1; i < len(nums); i++ {
        cur = max(nums[i], cur+nums[i])
        best = max(best, cur)
    }
    return best
}''',
      'php': r'''class Solution {
    function maxSubArray($nums) {
        $cur = $best = $nums[0];
        for ($i = 1; $i < count($nums); $i++) {
            $cur = max($nums[$i], $cur + $nums[$i]);
            $best = max($best, $cur);
        }
        return $best;
    }
}''',
      'typescript': r'''function maxSubArray(nums: number[]): number {
    let cur = nums[0], best = nums[0];
    for (let i = 1; i < nums.length; i++) {
        cur = Math.max(nums[i], cur + nums[i]);
        best = Math.max(best, cur);
    }
    return best;
}''',
      'ruby': r'''def max_sub_array(nums)
  cur = best = nums[0]
  nums[1..].each do |num|
    cur = [num, cur + num].max
    best = [best, cur].max
  end
  best
end''',
      'rust': r'''impl Solution {
    pub fn max_sub_array(nums: Vec<i32>) -> i32 {
        let mut cur = nums[0];
        let mut best = nums[0];
        for &num in &nums[1..] {
            cur = num.max(cur + num);
            best = best.max(cur);
        }
        best
    }
}''',
      'kotlin': r'''class Solution {
    fun maxSubArray(nums: IntArray): Int {
        var cur = nums[0]
        var best = nums[0]
        for (i in 1 until nums.size) {
            cur = maxOf(nums[i], cur + nums[i])
            best = maxOf(best, cur)
        }
        return best
    }
}''',
      'swift': r'''class Solution {
    func maxSubArray(_ nums: [Int]) -> Int {
        var cur = nums[0]
        var best = nums[0]
        for i in 1..<nums.count {
            cur = max(nums[i], cur + nums[i])
            best = max(best, cur)
        }
        return best
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-55',
    number: 55,
    title: "Jump Game",
    titleZh: "跳跃游戏",
    slug: 'jump-game',
    type: LeetCodeType.greedy,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/55-JumpGame.go',
    annotationZh: r'''核心思路是贪心维护当前能到达的最远下标 maxJump。从下标 0 开始遍历数组，若当前下标 i 大于 maxJump，说明中间出现断点，无法继续前进，直接返回 false；否则用 i + nums[i] 更新 maxJump，表示从 i 起跳能覆盖的最远位置。若遍历过程中 maxJump 已经大于等于最后一个下标，可提前返回 true。关键步骤：初始化 maxJump = 0；逐个检查 i <= maxJump；更新 maxJump = max(maxJump, i + nums[i])。时间复杂度 O(n)，每个元素最多访问一次；空间复杂度 O(1)，只使用常数级额外变量。''',
    annotationEn: r'''The key idea is a greedy scan that tracks the farthest index reachable so far, maxJump. Start at index 0 and iterate through the array. If the current index i is greater than maxJump, there is a gap that cannot be crossed, so return false immediately. Otherwise, update maxJump with i + nums[i], which represents the farthest position reachable by jumping from i. If maxJump reaches or exceeds the last index at any point, return true early. Key steps: initialize maxJump = 0; check i <= maxJump for each position; update maxJump = max(maxJump, i + nums[i]). Time complexity is O(n) because each element is visited at most once. Space complexity is O(1) since only a constant number of variables are used.''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    bool canJump(vector<int>& nums) {
        int maxJump = 0;
        for (int i = 0; i < (int)nums.size(); ++i) {
            if (i > maxJump) return false;
            maxJump = max(maxJump, i + nums[i]);
            if (maxJump >= (int)nums.size() - 1) return true;
        }
        return true;
    }
};''',
      'python': r'''class Solution:
    def canJump(self, nums: List[int]) -> bool:
        max_jump = 0
        for i, jump in enumerate(nums):
            if i > max_jump:
                return False
            max_jump = max(max_jump, i + jump)
            if max_jump >= len(nums) - 1:
                return True
        return True''',
      'java': r'''class Solution {
    public boolean canJump(int[] nums) {
        int maxJump = 0;
        for (int i = 0; i < nums.length; i++) {
            if (i > maxJump) return false;
            maxJump = Math.max(maxJump, i + nums[i]);
            if (maxJump >= nums.length - 1) return true;
        }
        return true;
    }
}''',
      'javascript': r'''/**
 * @param {number[]} nums
 * @return {boolean}
 */
var canJump = function(nums) {
    let maxJump = 0;
    for (let i = 0; i < nums.length; i++) {
        if (i > maxJump) return false;
        maxJump = Math.max(maxJump, i + nums[i]);
        if (maxJump >= nums.length - 1) return true;
    }
    return true;
};''',
      'go': r'''func canJump(nums []int) bool {
    maxJump := 0
    for i, jump := range nums {
        if i > maxJump {
            return false
        }
        if i+jump > maxJump {
            maxJump = i + jump
        }
        if maxJump >= len(nums)-1 {
            return true
        }
    }
    return true
}''',
      'php': r'''class Solution {
    /**
     * @param Integer[] $nums
     * @return Boolean
     */
    function canJump($nums) {
        $maxJump = 0;
        $n = count($nums);
        for ($i = 0; $i < $n; $i++) {
            if ($i > $maxJump) return false;
            $maxJump = max($maxJump, $i + $nums[$i]);
            if ($maxJump >= $n - 1) return true;
        }
        return true;
    }
}''',
      'typescript': r'''function canJump(nums: number[]): boolean {
    let maxJump = 0;
    for (let i = 0; i < nums.length; i++) {
        if (i > maxJump) return false;
        maxJump = Math.max(maxJump, i + nums[i]);
        if (maxJump >= nums.length - 1) return true;
    }
    return true;
}''',
      'ruby': r'''# @param {Integer[]} nums
# @return {Boolean}
def can_jump(nums)
  max_jump = 0
  nums.each_with_index do |jump, i|
    return false if i > max_jump
    max_jump = [max_jump, i + jump].max
    return true if max_jump >= nums.length - 1
  end
  true
end''',
      'rust': r'''impl Solution {
    pub fn can_jump(nums: Vec<i32>) -> bool {
        let mut max_jump = 0usize;
        let n = nums.len();
        for i in 0..n {
            if i > max_jump {
                return false;
            }
            max_jump = max_jump.max(i + nums[i] as usize);
            if max_jump >= n - 1 {
                return true;
            }
        }
        true
    }
}''',
      'kotlin': r'''class Solution {
    fun canJump(nums: IntArray): Boolean {
        var maxJump = 0
        for (i in nums.indices) {
            if (i > maxJump) return false
            maxJump = maxOf(maxJump, i + nums[i])
            if (maxJump >= nums.size - 1) return true
        }
        return true
    }
}''',
      'swift': r'''class Solution {
    func canJump(_ nums: [Int]) -> Bool {
        var maxJump = 0
        for i in 0..<nums.count {
            if i > maxJump { return false }
            maxJump = max(maxJump, i + nums[i])
            if maxJump >= nums.count - 1 { return true }
        }
        return true
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-56',
    number: 56,
    title: "Merge Intervals",
    titleZh: "合并区间",
    slug: 'merge-intervals',
    type: LeetCodeType.sorting,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/56-MergeIntervals.go',
    annotationZh: r'''核心思路：先按区间起点升序排序，然后遍历合并。排序后，重叠区间必然相邻。维护当前合并区间 cur，若下一个区间起点 <= cur 终点，则更新 cur 终点为两者最大值；否则将 cur 加入结果并更新 cur。关键步骤：1. 排序；2. 初始化 cur 为第一个区间；3. 遍历剩余区间，合并或追加。时间复杂度 O(n log n)（排序），空间复杂度 O(log n)（排序栈）或 O(n)（结果存储）。''',
    annotationEn: r'''Core idea: sort intervals by start time, then merge overlapping ones. After sorting, overlapping intervals are adjacent. Maintain a current merged interval cur. For each next interval, if its start <= cur's end, update cur's end to the maximum of both ends; otherwise, append cur to result and set cur to the next interval. Key steps: 1. Sort; 2. Initialize cur with first interval; 3. Iterate remaining intervals, merge or append. Time complexity O(n log n) due to sorting, space complexity O(log n) for sorting stack or O(n) for result storage.''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    vector<vector<int>> merge(vector<vector<int>>& intervals) {
        sort(intervals.begin(), intervals.end());
        vector<vector<int>> res;
        for (auto& interval : intervals) {
            if (res.empty() || res.back()[1] < interval[0]) {
                res.push_back(interval);
            } else {
                res.back()[1] = max(res.back()[1], interval[1]);
            }
        }
        return res;
    }
};''',
      'python': r'''class Solution:
    def merge(self, intervals: List[List[int]]) -> List[List[int]]:
        intervals.sort(key=lambda x: x[0])
        merged = []
        for interval in intervals:
            if not merged or merged[-1][1] < interval[0]:
                merged.append(interval)
            else:
                merged[-1][1] = max(merged[-1][1], interval[1])
        return merged''',
      'java': r'''class Solution {
    public int[][] merge(int[][] intervals) {
        Arrays.sort(intervals, (a, b) -> Integer.compare(a[0], b[0]));
        List<int[]> merged = new ArrayList<>();
        for (int[] interval : intervals) {
            if (merged.isEmpty() || merged.get(merged.size() - 1)[1] < interval[0]) {
                merged.add(interval);
            } else {
                merged.get(merged.size() - 1)[1] = Math.max(merged.get(merged.size() - 1)[1], interval[1]);
            }
        }
        return merged.toArray(new int[merged.size()][]);
    }
}''',
      'javascript': r'''var merge = function(intervals) {
    intervals.sort((a, b) => a[0] - b[0]);
    const merged = [];
    for (const interval of intervals) {
        if (merged.length === 0 || merged[merged.length - 1][1] < interval[0]) {
            merged.push(interval);
        } else {
            merged[merged.length - 1][1] = Math.max(merged[merged.length - 1][1], interval[1]);
        }
    }
    return merged;
};''',
      'go': r'''func merge(intervals [][]int) [][]int {
    sort.Slice(intervals, func(i, j int) bool {
        return intervals[i][0] < intervals[j][0]
    })
    merged := [][]int{}
    for _, interval := range intervals {
        if len(merged) == 0 || merged[len(merged)-1][1] < interval[0] {
            merged = append(merged, interval)
        } else {
            merged[len(merged)-1][1] = max(merged[len(merged)-1][1], interval[1])
        }
    }
    return merged
}''',
      'php': r'''class Solution {
    function merge($intervals) {
        usort($intervals, function($a, $b) {
            return $a[0] - $b[0];
        });
        $merged = [];
        foreach ($intervals as $interval) {
            if (empty($merged) || end($merged)[1] < $interval[0]) {
                $merged[] = $interval;
            } else {
                $merged[count($merged) - 1][1] = max($merged[count($merged) - 1][1], $interval[1]);
            }
        }
        return $merged;
    }
}''',
      'typescript': r'''function merge(intervals: number[][]): number[][] {
    intervals.sort((a, b) => a[0] - b[0]);
    const merged: number[][] = [];
    for (const interval of intervals) {
        if (merged.length === 0 || merged[merged.length - 1][1] < interval[0]) {
            merged.push(interval);
        } else {
            merged[merged.length - 1][1] = Math.max(merged[merged.length - 1][1], interval[1]);
        }
    }
    return merged;
}''',
      'ruby': r'''def merge(intervals)
  intervals.sort_by! { |interval| interval[0] }
  merged = []
  intervals.each do |interval|
    if merged.empty? || merged[-1][1] < interval[0]
      merged << interval
    else
      merged[-1][1] = [merged[-1][1], interval[1]].max
    end
  end
  merged
end''',
      'rust': r'''impl Solution {
    pub fn merge(intervals: Vec<Vec<i32>>) -> Vec<Vec<i32>> {
        let mut intervals = intervals;
        intervals.sort_by_key(|v| v[0]);
        let mut merged: Vec<Vec<i32>> = Vec::new();
        for interval in intervals {
            if merged.is_empty() || merged.last().unwrap()[1] < interval[0] {
                merged.push(interval);
            } else {
                let last = merged.last_mut().unwrap();
                last[1] = last[1].max(interval[1]);
            }
        }
        merged
    }
}''',
      'kotlin': r'''class Solution {
    fun merge(intervals: Array<IntArray>): Array<IntArray> {
        intervals.sortBy { it[0] }
        val merged = mutableListOf<IntArray>()
        for (interval in intervals) {
            if (merged.isEmpty() || merged.last()[1] < interval[0]) {
                merged.add(interval)
            } else {
                merged.last()[1] = maxOf(merged.last()[1], interval[1])
            }
        }
        return merged.toTypedArray()
    }
}''',
      'swift': r'''class Solution {
    func merge(_ intervals: [[Int]]) -> [[Int]] {
        let sorted = intervals.sorted { $0[0] < $1[0] }
        var merged = [[Int]]()
        for interval in sorted {
            if merged.isEmpty || merged.last![1] < interval[0] {
                merged.append(interval)
            } else {
                merged[merged.count - 1][1] = max(merged.last![1], interval[1])
            }
        }
        return merged
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-62',
    number: 62,
    title: "Unique Paths",
    titleZh: "不同路径",
    slug: 'unique-paths',
    type: LeetCodeType.dynamicProgramming,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/62-UniquePaths.go',
    annotationZh: r'''核心思路：机器人从左上角到右下角只能向右或向下移动，因此到达任意格子的路径数等于其上方格子与左方格子的路径数之和。

关键步骤：
1. 初始化一维数组 dp，长度为 n，全部设为 1，表示第一行每个位置只有一种走法。
2. 从第二行开始遍历，对每一行从第二列开始更新：dp[j] = dp[j] + dp[j-1]，其中 dp[j] 是上方路径数，dp[j-1] 是左方路径数。
3. 遍历结束后 dp[n-1] 即为答案。

时间复杂度 O(m*n)，空间复杂度 O(n)。''',
    annotationEn: r'''Core idea: Since the robot can only move right or down, the number of paths to any cell equals the sum of the paths to the cell above it and the cell to its left.

Key steps:
1. Initialize a 1D array dp of length n with all ones, representing the single path along the first row.
2. Iterate over rows starting from the second row, and for each row update columns from the second column: dp[j] = dp[j] + dp[j-1], where dp[j] holds the value from above and dp[j-1] holds the value from the left.
3. After the loops, dp[n-1] is the answer.

Time complexity: O(m*n). Space complexity: O(n).''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    int uniquePaths(int m, int n) {
        vector<int> dp(n, 1);
        for (int i = 1; i < m; ++i) {
            for (int j = 1; j < n; ++j) {
                dp[j] += dp[j - 1];
            }
        }
        return dp[n - 1];
    }
};''',
      'python': r'''class Solution:
    def uniquePaths(self, m: int, n: int) -> int:
        dp = [1] * n
        for _ in range(1, m):
            for j in range(1, n):
                dp[j] += dp[j - 1]
        return dp[-1]''',
      'java': r'''class Solution {
    public int uniquePaths(int m, int n) {
        int[] dp = new int[n];
        java.util.Arrays.fill(dp, 1);
        for (int i = 1; i < m; i++) {
            for (int j = 1; j < n; j++) {
                dp[j] += dp[j - 1];
            }
        }
        return dp[n - 1];
    }
}''',
      'javascript': r'''/**
 * @param {number} m
 * @param {number} n
 * @return {number}
 */
var uniquePaths = function(m, n) {
    const dp = new Array(n).fill(1);
    for (let i = 1; i < m; i++) {
        for (let j = 1; j < n; j++) {
            dp[j] += dp[j - 1];
        }
    }
    return dp[n - 1];
};''',
      'go': r'''func uniquePaths(m int, n int) int {
    dp := make([]int, n)
    for j := range dp {
        dp[j] = 1
    }
    for i := 1; i < m; i++ {
        for j := 1; j < n; j++ {
            dp[j] += dp[j-1]
        }
    }
    return dp[n-1]
}''',
      'php': r'''class Solution {
    /**
     * @param Integer $m
     * @param Integer $n
     * @return Integer
     */
    function uniquePaths($m, $n) {
        $dp = array_fill(0, $n, 1);
        for ($i = 1; $i < $m; $i++) {
            for ($j = 1; $j < $n; $j++) {
                $dp[$j] += $dp[$j - 1];
            }
        }
        return $dp[$n - 1];
    }
}''',
      'typescript': r'''function uniquePaths(m: number, n: number): number {
    const dp: number[] = new Array(n).fill(1);
    for (let i = 1; i < m; i++) {
        for (let j = 1; j < n; j++) {
            dp[j] += dp[j - 1];
        }
    }
    return dp[n - 1];
}''',
      'ruby': r'''# @param {Integer} m
# @param {Integer} n
# @return {Integer}
def unique_paths(m, n)
  dp = Array.new(n, 1)
  (1...m).each do |i|
    (1...n).each do |j|
      dp[j] += dp[j - 1]
    end
  end
  dp[n - 1]
end''',
      'rust': r'''impl Solution {
    pub fn unique_paths(m: i32, n: i32) -> i32 {
        let n = n as usize;
        let mut dp = vec![1; n];
        for _ in 1..m {
            for j in 1..n {
                dp[j] += dp[j - 1];
            }
        }
        dp[n - 1]
    }
}''',
      'kotlin': r'''class Solution {
    fun uniquePaths(m: Int, n: Int): Int {
        val dp = IntArray(n) { 1 }
        for (i in 1 until m) {
            for (j in 1 until n) {
                dp[j] += dp[j - 1]
            }
        }
        return dp[n - 1]
    }
}''',
      'swift': r'''class Solution {
    func uniquePaths(_ m: Int, _ n: Int) -> Int {
        var dp = [Int](repeating: 1, count: n)
        for _ in 1..<m {
            for j in 1..<n {
                dp[j] += dp[j - 1]
            }
        }
        return dp[n - 1]
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-64',
    number: 64,
    title: "Minimum Path Sum",
    titleZh: "最小路径和",
    slug: 'minimum-path-sum',
    type: LeetCodeType.dynamicProgramming,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/64-MinimumPathSum.go',
    annotationZh: r'''核心思路：动态规划。定义 dp[i][j] 为从左上角走到 (i,j) 的最小路径和，则 dp[i][j] = grid[i][j] + min(dp[i-1][j], dp[i][j-1])。

关键步骤：
1. 初始化第一行和第一列，只能一直向右或向下累加。
2. 其余格子取上方与左方较小值加上当前值。
3. 可原地复用 grid 作为 dp 数组，节省空间。

复杂度：时间 O(m*n)，空间 O(1)（原地修改输入）。''',
    annotationEn: r'''Core idea: dynamic programming. Let dp[i][j] be the minimum sum of a path from the top-left corner to cell (i, j). Then dp[i][j] = grid[i][j] + min(dp[i-1][j], dp[i][j-1]).

Key steps:
1. Initialize the first row and first column, since each cell there can only be reached from the left or from above.
2. For every other cell, take the smaller of the value above and the value to the left, then add the current cell.
3. Reuse the input grid in place as the DP table to save memory.

Complexity: O(m*n) time and O(1) extra space (the input grid is modified in place).''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    int minPathSum(vector<vector<int>>& grid) {
        int m = grid.size(), n = grid[0].size();
        for (int i = 0; i < m; ++i) {
            for (int j = 0; j < n; ++j) {
                if (i == 0 && j == 0) continue;
                if (i == 0) grid[i][j] += grid[i][j - 1];
                else if (j == 0) grid[i][j] += grid[i - 1][j];
                else grid[i][j] += min(grid[i - 1][j], grid[i][j - 1]);
            }
        }
        return grid[m - 1][n - 1];
    }
};''',
      'python': r'''class Solution:
    def minPathSum(self, grid: List[List[int]]) -> int:
        m, n = len(grid), len(grid[0])
        for i in range(m):
            for j in range(n):
                if i == 0 and j == 0:
                    continue
                if i == 0:
                    grid[i][j] += grid[i][j - 1]
                elif j == 0:
                    grid[i][j] += grid[i - 1][j]
                else:
                    grid[i][j] += min(grid[i - 1][j], grid[i][j - 1])
        return grid[m - 1][n - 1]''',
      'java': r'''class Solution {
    public int minPathSum(int[][] grid) {
        int m = grid.length, n = grid[0].length;
        for (int i = 0; i < m; i++) {
            for (int j = 0; j < n; j++) {
                if (i == 0 && j == 0) continue;
                if (i == 0) grid[i][j] += grid[i][j - 1];
                else if (j == 0) grid[i][j] += grid[i - 1][j];
                else grid[i][j] += Math.min(grid[i - 1][j], grid[i][j - 1]);
            }
        }
        return grid[m - 1][n - 1];
    }
}''',
      'javascript': r'''/**
 * @param {number[][]} grid
 * @return {number}
 */
var minPathSum = function(grid) {
    const m = grid.length, n = grid[0].length;
    for (let i = 0; i < m; i++) {
        for (let j = 0; j < n; j++) {
            if (i === 0 && j === 0) continue;
            if (i === 0) grid[i][j] += grid[i][j - 1];
            else if (j === 0) grid[i][j] += grid[i - 1][j];
            else grid[i][j] += Math.min(grid[i - 1][j], grid[i][j - 1]);
        }
    }
    return grid[m - 1][n - 1];
};''',
      'go': r'''func minPathSum(grid [][]int) int {
    m, n := len(grid), len(grid[0])
    for i := 0; i < m; i++ {
        for j := 0; j < n; j++ {
            if i == 0 && j == 0 {
                continue
            }
            if i == 0 {
                grid[i][j] += grid[i][j-1]
            } else if j == 0 {
                grid[i][j] += grid[i-1][j]
            } else {
                grid[i][j] += min(grid[i-1][j], grid[i][j-1])
            }
        }
    }
    return grid[m-1][n-1]
}''',
      'php': r'''class Solution {
    /**
     * @param Integer[][] $grid
     * @return Integer
     */
    function minPathSum($grid) {
        $m = count($grid);
        $n = count($grid[0]);
        for ($i = 0; $i < $m; $i++) {
            for ($j = 0; $j < $n; $j++) {
                if ($i == 0 && $j == 0) continue;
                if ($i == 0) $grid[$i][$j] += $grid[$i][$j - 1];
                elseif ($j == 0) $grid[$i][$j] += $grid[$i - 1][$j];
                else $grid[$i][$j] += min($grid[$i - 1][$j], $grid[$i][$j - 1]);
            }
        }
        return $grid[$m - 1][$n - 1];
    }
}''',
      'typescript': r'''function minPathSum(grid: number[][]): number {
    const m = grid.length, n = grid[0].length;
    for (let i = 0; i < m; i++) {
        for (let j = 0; j < n; j++) {
            if (i === 0 && j === 0) continue;
            if (i === 0) grid[i][j] += grid[i][j - 1];
            else if (j === 0) grid[i][j] += grid[i - 1][j];
            else grid[i][j] += Math.min(grid[i - 1][j], grid[i][j - 1]);
        }
    }
    return grid[m - 1][n - 1];
}''',
      'ruby': r'''# @param {Integer[][]} grid
# @return {Integer}
def min_path_sum(grid)
  m = grid.length
  n = grid[0].length
  (0...m).each do |i|
    (0...n).each do |j|
      next if i == 0 && j == 0
      if i == 0
        grid[i][j] += grid[i][j - 1]
      elsif j == 0
        grid[i][j] += grid[i - 1][j]
      else
        grid[i][j] += [grid[i - 1][j], grid[i][j - 1]].min
      end
    end
  end
  grid[m - 1][n - 1]
end''',
      'rust': r'''impl Solution {
    pub fn min_path_sum(grid: Vec<Vec<i32>>) -> i32 {
        let mut grid = grid;
        let m = grid.len();
        let n = grid[0].len();
        for i in 0..m {
            for j in 0..n {
                if i == 0 && j == 0 {
                    continue;
                }
                if i == 0 {
                    grid[i][j] += grid[i][j - 1];
                } else if j == 0 {
                    grid[i][j] += grid[i - 1][j];
                } else {
                    grid[i][j] += grid[i - 1][j].min(grid[i][j - 1]);
                }
            }
        }
        grid[m - 1][n - 1]
    }
}''',
      'kotlin': r'''class Solution {
    fun minPathSum(grid: Array<IntArray>): Int {
        val m = grid.size
        val n = grid[0].size
        for (i in 0 until m) {
            for (j in 0 until n) {
                if (i == 0 && j == 0) continue
                if (i == 0) grid[i][j] += grid[i][j - 1]
                else if (j == 0) grid[i][j] += grid[i - 1][j]
                else grid[i][j] += minOf(grid[i - 1][j], grid[i][j - 1])
            }
        }
        return grid[m - 1][n - 1]
    }
}''',
      'swift': r'''class Solution {
    func minPathSum(_ grid: [[Int]]) -> Int {
        var grid = grid
        let m = grid.count
        let n = grid[0].count
        for i in 0..<m {
            for j in 0..<n {
                if i == 0 && j == 0 { continue }
                if i == 0 {
                    grid[i][j] += grid[i][j - 1]
                } else if j == 0 {
                    grid[i][j] += grid[i - 1][j]
                } else {
                    grid[i][j] += min(grid[i - 1][j], grid[i][j - 1])
                }
            }
        }
        return grid[m - 1][n - 1]
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-70',
    number: 70,
    title: "Climbing Stairs",
    titleZh: "爬楼梯",
    slug: 'climbing-stairs',
    type: LeetCodeType.dynamicProgramming,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/70-ClimbingStairs.go',
    annotationZh: r'''核心思路：到达第 n 级台阶的最后一步只能是跨 1 级或跨 2 级，因此方案数满足 f(n)=f(n-1)+f(n-2)，即斐波那契数列。关键步骤：处理边界 f(1)=1、f(2)=2；用两个变量 prev2、prev1 分别保存 f(i-2) 与 f(i-1)，从 i=3 迭代到 n，每次计算 cur=prev1+prev2 并滚动更新，避免递归栈与重复计算。时间复杂度 O(n)，空间复杂度 O(1)。''',
    annotationEn: r'''Core idea: the last move to reach step n is either a 1-step or a 2-step climb, so the number of ways satisfies f(n) = f(n-1) + f(n-2), which is the Fibonacci recurrence. Key steps: handle the base cases f(1) = 1 and f(2) = 2; keep two variables prev2 and prev1 storing f(i-2) and f(i-1), then iterate i from 3 to n, computing cur = prev1 + prev2 and rolling the variables forward. This avoids recursion depth issues and repeated subproblems. Time complexity is O(n) and space complexity is O(1).''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    int climbStairs(int n) {
        if (n <= 2) return n;
        int prev2 = 1, prev1 = 2;
        for (int i = 3; i <= n; ++i) {
            int cur = prev1 + prev2;
            prev2 = prev1;
            prev1 = cur;
        }
        return prev1;
    }
};''',
      'python': r'''class Solution:
    def climbStairs(self, n: int) -> int:
        if n <= 2:
            return n
        prev2, prev1 = 1, 2
        for _ in range(3, n + 1):
            prev2, prev1 = prev1, prev1 + prev2
        return prev1''',
      'java': r'''class Solution {
    public int climbStairs(int n) {
        if (n <= 2) return n;
        int prev2 = 1, prev1 = 2;
        for (int i = 3; i <= n; i++) {
            int cur = prev1 + prev2;
            prev2 = prev1;
            prev1 = cur;
        }
        return prev1;
    }
}''',
      'javascript': r'''/**
 * @param {number} n
 * @return {number}
 */
var climbStairs = function(n) {
    if (n <= 2) return n;
    let prev2 = 1, prev1 = 2;
    for (let i = 3; i <= n; i++) {
        const cur = prev1 + prev2;
        prev2 = prev1;
        prev1 = cur;
    }
    return prev1;
};''',
      'go': r'''func climbStairs(n int) int {
    if n <= 2 {
        return n
    }
    prev2, prev1 := 1, 2
    for i := 3; i <= n; i++ {
        cur := prev1 + prev2
        prev2 = prev1
        prev1 = cur
    }
    return prev1
}''',
      'php': r'''class Solution {
    function climbStairs($n) {
        if ($n <= 2) return $n;
        $prev2 = 1;
        $prev1 = 2;
        for ($i = 3; $i <= $n; $i++) {
            $cur = $prev1 + $prev2;
            $prev2 = $prev1;
            $prev1 = $cur;
        }
        return $prev1;
    }
}''',
      'typescript': r'''function climbStairs(n: number): number {
    if (n <= 2) return n;
    let prev2 = 1, prev1 = 2;
    for (let i = 3; i <= n; i++) {
        const cur = prev1 + prev2;
        prev2 = prev1;
        prev1 = cur;
    }
    return prev1;
}''',
      'ruby': r'''def climb_stairs(n)
  return n if n <= 2
  prev2, prev1 = 1, 2
  (3..n).each do
    prev2, prev1 = prev1, prev1 + prev2
  end
  prev1
end''',
      'rust': r'''impl Solution {
    pub fn climb_stairs(n: i32) -> i32 {
        if n <= 2 {
            return n;
        }
        let (mut prev2, mut prev1) = (1, 2);
        for _ in 3..=n {
            let cur = prev1 + prev2;
            prev2 = prev1;
            prev1 = cur;
        }
        prev1
    }
}''',
      'kotlin': r'''class Solution {
    fun climbStairs(n: Int): Int {
        if (n <= 2) return n
        var prev2 = 1
        var prev1 = 2
        for (i in 3..n) {
            val cur = prev1 + prev2
            prev2 = prev1
            prev1 = cur
        }
        return prev1
    }
}''',
      'swift': r'''class Solution {
    func climbStairs(_ n: Int) -> Int {
        if n <= 2 { return n }
        var prev2 = 1, prev1 = 2
        for _ in 3...n {
            let cur = prev1 + prev2
            prev2 = prev1
            prev1 = cur
        }
        return prev1
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-72',
    number: 72,
    title: "Edit Distance",
    titleZh: "编辑距离",
    slug: 'edit-distance',
    type: LeetCodeType.dynamicProgramming,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/72-EditDistance.go',
    annotationZh: r'''核心思路是二维动态规划。定义 dp[i][j] 表示把 word1 的前 i 个字符转换成 word2 的前 j 个字符所需的最少操作数。初始化：dp[i][0]=i（删除 i 个字符），dp[0][j]=j（插入 j 个字符）。状态转移：若 word1[i-1]==word2[j-1]，则 dp[i][j]=dp[i-1][j-1]；否则取三种操作的最小值加一：删除 dp[i-1][j]+1、插入 dp[i][j-1]+1、替换 dp[i-1][j-1]+1。按行从左到右、从上到下填表，最终答案为 dp[m][n]。可用滚动数组把空间降到 O(n)。时间复杂度 O(m*n)，空间复杂度 O(n)。''',
    annotationEn: r'''Use 2D dynamic programming. Let dp[i][j] be the minimum operations to convert the first i characters of word1 into the first j characters of word2. Base cases: dp[i][0] = i (delete i characters) and dp[0][j] = j (insert j characters). Transition: if word1[i-1] equals word2[j-1], then dp[i][j] = dp[i-1][j-1]; otherwise dp[i][j] = 1 + min(dp[i-1][j] for deletion, dp[i][j-1] for insertion, dp[i-1][j-1] for replacement). Fill the table row by row and return dp[m][n]. A rolling array reduces space to O(n). Time complexity is O(m*n), space complexity is O(n).''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    int minDistance(string word1, string word2) {
        int m = word1.size(), n = word2.size();
        vector<int> prev(n + 1), cur(n + 1);
        for (int j = 0; j <= n; ++j) prev[j] = j;
        for (int i = 1; i <= m; ++i) {
            cur[0] = i;
            for (int j = 1; j <= n; ++j) {
                if (word1[i - 1] == word2[j - 1]) cur[j] = prev[j - 1];
                else cur[j] = 1 + min({prev[j], cur[j - 1], prev[j - 1]});
            }
            swap(prev, cur);
        }
        return prev[n];
    }
};''',
      'python': r'''class Solution:
    def minDistance(self, word1: str, word2: str) -> int:
        m, n = len(word1), len(word2)
        prev = list(range(n + 1))
        for i in range(1, m + 1):
            cur = [i] + [0] * n
            for j in range(1, n + 1):
                if word1[i - 1] == word2[j - 1]:
                    cur[j] = prev[j - 1]
                else:
                    cur[j] = 1 + min(prev[j], cur[j - 1], prev[j - 1])
            prev = cur
        return prev[n]''',
      'java': r'''class Solution {
    public int minDistance(String word1, String word2) {
        int m = word1.length(), n = word2.length();
        int[] prev = new int[n + 1];
        int[] cur = new int[n + 1];
        for (int j = 0; j <= n; j++) prev[j] = j;
        for (int i = 1; i <= m; i++) {
            cur[0] = i;
            for (int j = 1; j <= n; j++) {
                if (word1.charAt(i - 1) == word2.charAt(j - 1)) cur[j] = prev[j - 1];
                else cur[j] = 1 + Math.min(prev[j], Math.min(cur[j - 1], prev[j - 1]));
            }
            int[] tmp = prev; prev = cur; cur = tmp;
        }
        return prev[n];
    }
}''',
      'javascript': r'''/**
 * @param {string} word1
 * @param {string} word2
 * @return {number}
 */
var minDistance = function(word1, word2) {
    const m = word1.length, n = word2.length;
    let prev = Array.from({length: n + 1}, (_, j) => j);
    for (let i = 1; i <= m; i++) {
        const cur = new Array(n + 1);
        cur[0] = i;
        for (let j = 1; j <= n; j++) {
            if (word1[i - 1] === word2[j - 1]) cur[j] = prev[j - 1];
            else cur[j] = 1 + Math.min(prev[j], cur[j - 1], prev[j - 1]);
        }
        prev = cur;
    }
    return prev[n];
};''',
      'go': r'''func minDistance(word1 string, word2 string) int {
    m, n := len(word1), len(word2)
    prev := make([]int, n+1)
    cur := make([]int, n+1)
    for j := 0; j <= n; j++ {
        prev[j] = j
    }
    for i := 1; i <= m; i++ {
        cur[0] = i
        for j := 1; j <= n; j++ {
            if word1[i-1] == word2[j-1] {
                cur[j] = prev[j-1]
            } else {
                cur[j] = 1 + min(prev[j], min(cur[j-1], prev[j-1]))
            }
        }
        prev, cur = cur, prev
    }
    return prev[n]
}

func min(a, b int) int {
    if a < b {
        return a
    }
    return b
}''',
      'php': r'''class Solution {
    function minDistance($word1, $word2) {
        $m = strlen($word1);
        $n = strlen($word2);
        $prev = range(0, $n);
        for ($i = 1; $i <= $m; $i++) {
            $cur = array_fill(0, $n + 1, 0);
            $cur[0] = $i;
            for ($j = 1; $j <= $n; $j++) {
                if ($word1[$i - 1] === $word2[$j - 1]) {
                    $cur[$j] = $prev[$j - 1];
                } else {
                    $cur[$j] = 1 + min($prev[$j], $cur[$j - 1], $prev[$j - 1]);
                }
            }
            $prev = $cur;
        }
        return $prev[$n];
    }
}''',
      'typescript':
          r'''function minDistance(word1: string, word2: string): number {
    const m = word1.length, n = word2.length;
    let prev: number[] = Array.from({length: n + 1}, (_, j) => j);
    for (let i = 1; i <= m; i++) {
        const cur: number[] = new Array(n + 1);
        cur[0] = i;
        for (let j = 1; j <= n; j++) {
            if (word1[i - 1] === word2[j - 1]) cur[j] = prev[j - 1];
            else cur[j] = 1 + Math.min(prev[j], cur[j - 1], prev[j - 1]);
        }
        prev = cur;
    }
    return prev[n];
}''',
      'ruby': r'''def min_distance(word1, word2)
  m = word1.length
  n = word2.length
  prev = (0..n).to_a
  (1..m).each do |i|
    cur = Array.new(n + 1, 0)
    cur[0] = i
    (1..n).each do |j|
      if word1[i - 1] == word2[j - 1]
        cur[j] = prev[j - 1]
      else
        cur[j] = 1 + [prev[j], cur[j - 1], prev[j - 1]].min
      end
    end
    prev = cur
  end
  prev[n]
end''',
      'rust': r'''impl Solution {
    pub fn min_distance(word1: String, word2: String) -> i32 {
        let w1: Vec<char> = word1.chars().collect();
        let w2: Vec<char> = word2.chars().collect();
        let (m, n) = (w1.len(), w2.len());
        let mut prev: Vec<i32> = (0..=n as i32).collect();
        let mut cur = vec![0; n + 1];
        for i in 1..=m {
            cur[0] = i as i32;
            for j in 1..=n {
                if w1[i - 1] == w2[j - 1] {
                    cur[j] = prev[j - 1];
                } else {
                    cur[j] = 1 + prev[j].min(cur[j - 1]).min(prev[j - 1]);
                }
            }
            std::mem::swap(&mut prev, &mut cur);
        }
        prev[n]
    }
}''',
      'kotlin': r'''class Solution {
    fun minDistance(word1: String, word2: String): Int {
        val m = word1.length
        val n = word2.length
        var prev = IntArray(n + 1) { it }
        var cur = IntArray(n + 1)
        for (i in 1..m) {
            cur[0] = i
            for (j in 1..n) {
                cur[j] = if (word1[i - 1] == word2[j - 1]) {
                    prev[j - 1]
                } else {
                    1 + minOf(prev[j], cur[j - 1], prev[j - 1])
                }
            }
            val tmp = prev; prev = cur; cur = tmp
        }
        return prev[n]
    }
}''',
      'swift': r'''class Solution {
    func minDistance(_ word1: String, _ word2: String) -> Int {
        let w1 = Array(word1), w2 = Array(word2)
        let m = w1.count, n = w2.count
        var prev = Array(0...n)
        var cur = Array(repeating: 0, count: n + 1)
        for i in 1...max(m, 1) where i <= m {
            cur[0] = i
            for j in 1...max(n, 1) where j <= n {
                if w1[i - 1] == w2[j - 1] {
                    cur[j] = prev[j - 1]
                } else {
                    cur[j] = 1 + min(prev[j], cur[j - 1], prev[j - 1])
                }
            }
            swap(&prev, &cur)
        }
        return prev[n]
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-75',
    number: 75,
    title: "Sort Colors",
    titleZh: "颜色分类",
    slug: 'sort-colors',
    type: LeetCodeType.twoPointers,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/75-SortColors.go',
    annotationZh: r'''核心思路是荷兰国旗三指针分区：维护 low 指向 0 区右边界，high 指向 2 区左边界，i 为当前扫描位置。当 nums[i]==0 时与 nums[low] 交换并同时右移 low 和 i；当 nums[i]==2 时与 nums[high] 交换并左移 high，此时不移动 i，因为换来的元素尚未检查；当 nums[i]==1 时直接右移 i。循环直到 i>high，数组即按 0、1、2 有序。关键点是 2 交换后不能前进，避免漏检。时间复杂度 O(n)，每个元素最多被处理常数次；空间复杂度 O(1)，仅使用三个指针，满足一次遍历和常数额外空间的要求。''',
    annotationEn: r'''Use the Dutch National Flag three-pointer partition. Maintain low as the right boundary of the 0 region, high as the left boundary of the 2 region, and i as the current scan index. If nums[i] == 0, swap it with nums[low] and advance both low and i. If nums[i] == 2, swap it with nums[high] and decrement high, but do not advance i because the newly swapped-in value has not been checked yet. If nums[i] == 1, simply advance i. Continue until i > high, at which point all 0s, 1s, and 2s are in order. The key detail is not advancing i after swapping a 2, which prevents skipping an unchecked element. Time complexity is O(n) with a single pass, and space complexity is O(1) using only three pointers.''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    void sortColors(vector<int>& nums) {
        int low = 0, i = 0, high = (int)nums.size() - 1;
        while (i <= high) {
            if (nums[i] == 0) {
                swap(nums[i], nums[low]);
                ++low;
                ++i;
            } else if (nums[i] == 2) {
                swap(nums[i], nums[high]);
                --high;
            } else {
                ++i;
            }
        }
    }
};''',
      'python': r'''class Solution:
    def sortColors(self, nums: List[int]) -> None:
        low, i, high = 0, 0, len(nums) - 1
        while i <= high:
            if nums[i] == 0:
                nums[low], nums[i] = nums[i], nums[low]
                low += 1
                i += 1
            elif nums[i] == 2:
                nums[i], nums[high] = nums[high], nums[i]
                high -= 1
            else:
                i += 1''',
      'java': r'''class Solution {
    public void sortColors(int[] nums) {
        int low = 0, i = 0, high = nums.length - 1;
        while (i <= high) {
            if (nums[i] == 0) {
                int tmp = nums[i];
                nums[i] = nums[low];
                nums[low] = tmp;
                low++;
                i++;
            } else if (nums[i] == 2) {
                int tmp = nums[i];
                nums[i] = nums[high];
                nums[high] = tmp;
                high--;
            } else {
                i++;
            }
        }
    }
}''',
      'javascript': r'''/**
 * @param {number[]} nums
 * @return {void} Do not return anything, modify nums in-place instead.
 */
var sortColors = function(nums) {
    let low = 0, i = 0, high = nums.length - 1;
    while (i <= high) {
        if (nums[i] === 0) {
            [nums[low], nums[i]] = [nums[i], nums[low]];
            low++;
            i++;
        } else if (nums[i] === 2) {
            [nums[i], nums[high]] = [nums[high], nums[i]];
            high--;
        } else {
            i++;
        }
    }
};''',
      'go': r'''func sortColors(nums []int) {
    low, i, high := 0, 0, len(nums)-1
    for i <= high {
        if nums[i] == 0 {
            nums[low], nums[i] = nums[i], nums[low]
            low++
            i++
        } else if nums[i] == 2 {
            nums[i], nums[high] = nums[high], nums[i]
            high--
        } else {
            i++
        }
    }
}''',
      'php': r'''class Solution {
    /**
     * @param Integer[] $nums
     * @return NULL
     */
    function sortColors(&$nums) {
        $low = 0;
        $i = 0;
        $high = count($nums) - 1;
        while ($i <= $high) {
            if ($nums[$i] == 0) {
                $tmp = $nums[$low];
                $nums[$low] = $nums[$i];
                $nums[$i] = $tmp;
                $low++;
                $i++;
            } elseif ($nums[$i] == 2) {
                $tmp = $nums[$high];
                $nums[$high] = $nums[$i];
                $nums[$i] = $tmp;
                $high--;
            } else {
                $i++;
            }
        }
    }
}''',
      'typescript': r'''function sortColors(nums: number[]): void {
    let low = 0, i = 0, high = nums.length - 1;
    while (i <= high) {
        if (nums[i] === 0) {
            [nums[low], nums[i]] = [nums[i], nums[low]];
            low++;
            i++;
        } else if (nums[i] === 2) {
            [nums[i], nums[high]] = [nums[high], nums[i]];
            high--;
        } else {
            i++;
        }
    }
}''',
      'ruby': r'''# @param {Integer[]} nums
# @return {Void} Do not return anything, modify nums in-place instead.
def sort_colors(nums)
  low = 0
  i = 0
  high = nums.length - 1
  while i <= high
    if nums[i] == 0
      nums[low], nums[i] = nums[i], nums[low]
      low += 1
      i += 1
    elsif nums[i] == 2
      nums[i], nums[high] = nums[high], nums[i]
      high -= 1
    else
      i += 1
    end
  end
end''',
      'rust': r'''impl Solution {
    pub fn sort_colors(nums: &mut Vec<i32>) {
        let mut low = 0usize;
        let mut i = 0usize;
        let mut high = nums.len() as isize - 1;
        while (i as isize) <= high {
            if nums[i] == 0 {
                nums.swap(low, i);
                low += 1;
                i += 1;
            } else if nums[i] == 2 {
                nums.swap(i, high as usize);
                high -= 1;
            } else {
                i += 1;
            }
        }
    }
}''',
      'kotlin': r'''class Solution {
    fun sortColors(nums: IntArray) {
        var low = 0
        var i = 0
        var high = nums.size - 1
        while (i <= high) {
            when (nums[i]) {
                0 -> {
                    val tmp = nums[low]
                    nums[low] = nums[i]
                    nums[i] = tmp
                    low++
                    i++
                }
                2 -> {
                    val tmp = nums[high]
                    nums[high] = nums[i]
                    nums[i] = tmp
                    high--
                }
                else -> i++
            }
        }
    }
}''',
      'swift': r'''class Solution {
    func sortColors(_ nums: inout [Int]) {
        var low = 0
        var i = 0
        var high = nums.count - 1
        while i <= high {
            if nums[i] == 0 {
                nums.swapAt(low, i)
                low += 1
                i += 1
            } else if nums[i] == 2 {
                nums.swapAt(i, high)
                high -= 1
            } else {
                i += 1
            }
        }
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-76',
    number: 76,
    title: "Minimum Window Substring",
    titleZh: "最小覆盖子串",
    slug: 'minimum-window-substring',
    type: LeetCodeType.slidingWindow,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/76-MinimumWindowSubstring.go',
    annotationZh: r'''核心思路：使用滑动窗口。用哈希表记录 t 中每个字符的需求数量，然后维护一个窗口 [left, right] 并统计窗口内字符数量。当窗口包含 t 的所有字符（包括重复）时，尝试收缩左边界以找到更小的窗口，并更新最小长度和起始位置。关键步骤：1. 初始化 need 和 window 哈希表；2. 右指针遍历 s，更新窗口计数；3. 当 valid == need.size() 时，循环收缩左边界并更新答案；4. 返回最小窗口子串。时间复杂度 O(m+n)，空间复杂度 O(m+n)（字符集大小有限，可视为 O(1)）。''',
    annotationEn: r'''Core idea: Use a sliding window. Maintain a hash map for the required counts of characters in t, and another for the current window. Expand the right pointer to include characters from s, updating the window counts. When the window contains all characters of t (including duplicates), shrink the left pointer to find a smaller valid window, updating the minimum length and start index. Key steps: 1. Initialize need and window maps; 2. Iterate right over s, updating window counts; 3. When valid == need.size(), shrink left while valid; 4. Return the minimum window substring. Time complexity O(m+n), space complexity O(m+n) (bounded by character set, effectively O(1)).''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    string minWindow(string s, string t) {
        unordered_map<char, int> need, window;
        for (char c : t) need[c]++;
        int left = 0, right = 0, valid = 0;
        int start = 0, len = INT_MAX;
        while (right < s.size()) {
            char c = s[right++];
            window[c]++;
            if (need.count(c) && window[c] == need[c]) valid++;
            while (valid == need.size()) {
                if (right - left < len) {
                    start = left;
                    len = right - left;
                }
                char d = s[left++];
                if (need.count(d) && window[d] == need[d]) valid--;
                window[d]--;
            }
        }
        return len == INT_MAX ? "" : s.substr(start, len);
    }
};''',
      'python': r'''class Solution:
    def minWindow(self, s: str, t: str) -> str:
        from collections import Counter
        need = Counter(t)
        window = Counter()
        left = right = valid = 0
        start, length = 0, float('inf')
        while right < len(s):
            c = s[right]
            right += 1
            window[c] += 1
            if c in need and window[c] == need[c]:
                valid += 1
            while valid == len(need):
                if right - left < length:
                    start = left
                    length = right - left
                d = s[left]
                left += 1
                if d in need and window[d] == need[d]:
                    valid -= 1
                window[d] -= 1
        return "" if length == float('inf') else s[start:start+length]''',
      'java': r'''class Solution {
    public String minWindow(String s, String t) {
        Map<Character, Integer> need = new HashMap<>();
        Map<Character, Integer> window = new HashMap<>();
        for (char c : t.toCharArray()) need.put(c, need.getOrDefault(c, 0) + 1);
        int left = 0, right = 0, valid = 0;
        int start = 0, len = Integer.MAX_VALUE;
        while (right < s.length()) {
            char c = s.charAt(right++);
            window.put(c, window.getOrDefault(c, 0) + 1);
            if (need.containsKey(c) && window.get(c).equals(need.get(c))) valid++;
            while (valid == need.size()) {
                if (right - left < len) {
                    start = left;
                    len = right - left;
                }
                char d = s.charAt(left++);
                if (need.containsKey(d) && window.get(d).equals(need.get(d))) valid--;
                window.put(d, window.get(d) - 1);
            }
        }
        return len == Integer.MAX_VALUE ? "" : s.substring(start, start + len);
    }
}''',
      'javascript': r'''var minWindow = function(s, t) {
    const need = new Map(), window = new Map();
    for (const c of t) need.set(c, (need.get(c) || 0) + 1);
    let left = 0, right = 0, valid = 0;
    let start = 0, len = Infinity;
    while (right < s.length) {
        const c = s[right++];
        window.set(c, (window.get(c) || 0) + 1);
        if (need.has(c) && window.get(c) === need.get(c)) valid++;
        while (valid === need.size) {
            if (right - left < len) {
                start = left;
                len = right - left;
            }
            const d = s[left++];
            if (need.has(d) && window.get(d) === need.get(d)) valid--;
            window.set(d, window.get(d) - 1);
        }
    }
    return len === Infinity ? "" : s.slice(start, start + len);
};''',
      'go': r'''func minWindow(s string, t string) string {
    need := make(map[byte]int)
    window := make(map[byte]int)
    for i := 0; i < len(t); i++ {
        need[t[i]]++
    }
    left, right, valid := 0, 0, 0
    start, length := 0, len(s)+1
    for right < len(s) {
        c := s[right]
        right++
        window[c]++
        if need[c] > 0 && window[c] == need[c] {
            valid++
        }
        for valid == len(need) {
            if right-left < length {
                start = left
                length = right - left
            }
            d := s[left]
            left++
            if need[d] > 0 && window[d] == need[d] {
                valid--
            }
            window[d]--
        }
    }
    if length == len(s)+1 {
        return ""
    }
    return s[start : start+length]
}''',
      'php': r'''class Solution {
    function minWindow($s, $t) {
        $need = [];
        $window = [];
        for ($i = 0; $i < strlen($t); $i++) {
            $c = $t[$i];
            $need[$c] = ($need[$c] ?? 0) + 1;
        }
        $left = 0; $right = 0; $valid = 0;
        $start = 0; $len = PHP_INT_MAX;
        while ($right < strlen($s)) {
            $c = $s[$right++];
            $window[$c] = ($window[$c] ?? 0) + 1;
            if (isset($need[$c]) && $window[$c] == $need[$c]) $valid++;
            while ($valid == count($need)) {
                if ($right - $left < $len) {
                    $start = $left;
                    $len = $right - $left;
                }
                $d = $s[$left++];
                if (isset($need[$d]) && $window[$d] == $need[$d]) $valid--;
                $window[$d]--;
            }
        }
        return $len == PHP_INT_MAX ? "" : substr($s, $start, $len);
    }
}''',
      'typescript': r'''function minWindow(s: string, t: string): string {
    const need = new Map<string, number>();
    const window = new Map<string, number>();
    for (const c of t) need.set(c, (need.get(c) || 0) + 1);
    let left = 0, right = 0, valid = 0;
    let start = 0, len = Infinity;
    while (right < s.length) {
        const c = s[right++];
        window.set(c, (window.get(c) || 0) + 1);
        if (need.has(c) && window.get(c) === need.get(c)) valid++;
        while (valid === need.size) {
            if (right - left < len) {
                start = left;
                len = right - left;
            }
            const d = s[left++];
            if (need.has(d) && window.get(d) === need.get(d)) valid--;
            window.set(d, (window.get(d) || 0) - 1);
        }
    }
    return len === Infinity ? "" : s.slice(start, start + len);
}''',
      'ruby': r'''def min_window(s, t)
  need = Hash.new(0)
  window = Hash.new(0)
  t.each_char { |c| need[c] += 1 }
  left = right = valid = 0
  start = 0
  len = Float::INFINITY
  while right < s.length
    c = s[right]
    right += 1
    window[c] += 1
    valid += 1 if need.key?(c) && window[c] == need[c]
    while valid == need.size
      if right - left < len
        start = left
        len = right - left
      end
      d = s[left]
      left += 1
      valid -= 1 if need.key?(d) && window[d] == need[d]
      window[d] -= 1
    end
  end
  len == Float::INFINITY ? "" : s[start, len]
end''',
      'rust': r'''impl Solution {
    pub fn min_window(s: String, t: String) -> String {
        use std::collections::HashMap;
        let mut need = HashMap::new();
        let mut window = HashMap::new();
        for c in t.chars() {
            *need.entry(c).or_insert(0) += 1;
        }
        let s_chars: Vec<char> = s.chars().collect();
        let (mut left, mut right, mut valid) = (0, 0, 0);
        let (mut start, mut len) = (0, usize::MAX);
        while right < s_chars.len() {
            let c = s_chars[right];
            right += 1;
            *window.entry(c).or_insert(0) += 1;
            if let Some(&req) = need.get(&c) {
                if window[&c] == req {
                    valid += 1;
                }
            }
            while valid == need.len() {
                if right - left < len {
                    start = left;
                    len = right - left;
                }
                let d = s_chars[left];
                left += 1;
                if let Some(&req) = need.get(&d) {
                    if window[&d] == req {
                        valid -= 1;
                    }
                }
                *window.get_mut(&d).unwrap() -= 1;
            }
        }
        if len == usize::MAX {
            String::new()
        } else {
            s_chars[start..start + len].iter().collect()
        }
    }
}''',
      'kotlin': r'''class Solution {
    fun minWindow(s: String, t: String): String {
        val need = HashMap<Char, Int>()
        val window = HashMap<Char, Int>()
        for (c in t) need[c] = need.getOrDefault(c, 0) + 1
        var left = 0; var right = 0; var valid = 0
        var start = 0; var len = Int.MAX_VALUE
        while (right < s.length) {
            val c = s[right++]
            window[c] = window.getOrDefault(c, 0) + 1
            if (need.containsKey(c) && window[c] == need[c]) valid++
            while (valid == need.size) {
                if (right - left < len) {
                    start = left
                    len = right - left
                }
                val d = s[left++]
                if (need.containsKey(d) && window[d] == need[d]) valid--
                window[d] = window.getOrDefault(d, 0) - 1
            }
        }
        return if (len == Int.MAX_VALUE) "" else s.substring(start, start + len)
    }
}''',
      'swift': r'''class Solution {
    func minWindow(_ s: String, _ t: String) -> String {
        var need = [Character: Int]()
        var window = [Character: Int]()
        for c in t { need[c, default: 0] += 1 }
        let sChars = Array(s)
        var left = 0, right = 0, valid = 0
        var start = 0, len = Int.max
        while right < sChars.count {
            let c = sChars[right]
            right += 1
            window[c, default: 0] += 1
            if let req = need[c], window[c] == req { valid += 1 }
            while valid == need.count {
                if right - left < len {
                    start = left
                    len = right - left
                }
                let d = sChars[left]
                left += 1
                if let req = need[d], window[d] == req { valid -= 1 }
                window[d, default: 0] -= 1
            }
        }
        return len == Int.max ? "" : String(sChars[start..<start+len])
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-78',
    number: 78,
    title: "Subsets",
    titleZh: "子集",
    slug: 'subsets',
    type: LeetCodeType.backtracking,
    sourceUrl:
        'https://github.com/freewu/algorithms/blob/main/leetcode/78-Subsets.go',
    annotationZh: r'''核心思路是回溯（DFS）枚举每个元素“选或不选”。维护当前子集 path，从下标 start 开始遍历，每进入一层先把当前 path 加入结果，再依次尝试把 nums[i] 加入 path 并递归 i+1，返回后撤销选择。由于 nums 元素互不相同，每个子集只会被生成一次，天然无重复。关键步骤：1) 结果集初始为空；2) 递归函数先收集当前子集；3) 循环 i 从 start 到 n-1，做选择、递归、撤销。时间复杂度 O(n·2^n)，因为共有 2^n 个子集，每个子集复制到结果需 O(n)；空间复杂度 O(n) 递归栈与路径开销（不计输出）。''',
    annotationEn: r'''Core idea: use backtracking (DFS) to decide for each element whether to include it. Maintain a current subset path and a start index. At each recursive call, first append a copy of path to the result, then loop i from start to n-1: add nums[i] to path, recurse with i+1, and finally remove nums[i] to undo the choice. Because all elements are unique, every subset is generated exactly once, so no duplicates appear. Key steps: 1) initialize an empty result list; 2) in dfs, record the current subset; 3) iterate candidates, choose, recurse, and un-choose. Time complexity is O(n * 2^n): there are 2^n subsets and copying each costs O(n). Space complexity is O(n) for the recursion stack and path, excluding the output.''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    vector<vector<int>> subsets(vector<int>& nums) {
        vector<vector<int>> res;
        vector<int> path;
        function<void(int)> dfs = [&](int start) {
            res.push_back(path);
            for (int i = start; i < (int)nums.size(); ++i) {
                path.push_back(nums[i]);
                dfs(i + 1);
                path.pop_back();
            }
        };
        dfs(0);
        return res;
    }
};''',
      'python': r'''class Solution:
    def subsets(self, nums: List[int]) -> List[List[int]]:
        res = []
        path = []

        def dfs(start: int) -> None:
            res.append(path[:])
            for i in range(start, len(nums)):
                path.append(nums[i])
                dfs(i + 1)
                path.pop()

        dfs(0)
        return res''',
      'java': r'''class Solution {
    public List<List<Integer>> subsets(int[] nums) {
        List<List<Integer>> res = new ArrayList<>();
        List<Integer> path = new ArrayList<>();
        dfs(nums, 0, path, res);
        return res;
    }

    private void dfs(int[] nums, int start, List<Integer> path, List<List<Integer>> res) {
        res.add(new ArrayList<>(path));
        for (int i = start; i < nums.length; i++) {
            path.add(nums[i]);
            dfs(nums, i + 1, path, res);
            path.remove(path.size() - 1);
        }
    }
}''',
      'javascript': r'''/**
 * @param {number[]} nums
 * @return {number[][]}
 */
var subsets = function(nums) {
    const res = [];
    const path = [];
    const dfs = (start) => {
        res.push(path.slice());
        for (let i = start; i < nums.length; i++) {
            path.push(nums[i]);
            dfs(i + 1);
            path.pop();
        }
    };
    dfs(0);
    return res;
};''',
      'go': r'''func subsets(nums []int) [][]int {
    res := [][]int{}
    path := []int{}
    var dfs func(start int)
    dfs = func(start int) {
        cur := make([]int, len(path))
        copy(cur, path)
        res = append(res, cur)
        for i := start; i < len(nums); i++ {
            path = append(path, nums[i])
            dfs(i + 1)
            path = path[:len(path)-1]
        }
    }
    dfs(0)
    return res
}''',
      'php': r'''class Solution {
    /**
     * @param Integer[] $nums
     * @return Integer[][]
     */
    function subsets($nums) {
        $res = [];
        $path = [];
        $dfs = function($start) use (&$dfs, &$res, &$path, $nums) {
            $res[] = $path;
            $n = count($nums);
            for ($i = $start; $i < $n; $i++) {
                $path[] = $nums[$i];
                $dfs($i + 1);
                array_pop($path);
            }
        };
        $dfs(0);
        return $res;
    }
}''',
      'typescript': r'''function subsets(nums: number[]): number[][] {
    const res: number[][] = [];
    const path: number[] = [];
    const dfs = (start: number): void => {
        res.push(path.slice());
        for (let i = start; i < nums.length; i++) {
            path.push(nums[i]);
            dfs(i + 1);
            path.pop();
        }
    };
    dfs(0);
    return res;
}''',
      'ruby': r'''# @param {Integer[]} nums
# @return {Integer[][]}
def subsets(nums)
  res = []
  path = []
  dfs = lambda do |start|
    res << path.dup
    (start...nums.length).each do |i|
      path << nums[i]
      dfs.call(i + 1)
      path.pop
    end
  end
  dfs.call(0)
  res
end''',
      'rust': r'''impl Solution {
    pub fn subsets(nums: Vec<i32>) -> Vec<Vec<i32>> {
        fn dfs(nums: &[i32], start: usize, path: &mut Vec<i32>, res: &mut Vec<Vec<i32>>) {
            res.push(path.clone());
            for i in start..nums.len() {
                path.push(nums[i]);
                dfs(nums, i + 1, path, res);
                path.pop();
            }
        }
        let mut res = Vec::new();
        let mut path = Vec::new();
        dfs(&nums, 0, &mut path, &mut res);
        res
    }
}''',
      'kotlin': r'''class Solution {
    fun subsets(nums: IntArray): List<List<Int>> {
        val res = mutableListOf<List<Int>>()
        val path = mutableListOf<Int>()
        fun dfs(start: Int) {
            res.add(path.toList())
            for (i in start until nums.size) {
                path.add(nums[i])
                dfs(i + 1)
                path.removeAt(path.size - 1)
            }
        }
        dfs(0)
        return res
    }
}''',
      'swift': r'''class Solution {
    func subsets(_ nums: [Int]) -> [[Int]] {
        var res: [[Int]] = []
        var path: [Int] = []
        func dfs(_ start: Int) {
            res.append(path)
            for i in start..<nums.count {
                path.append(nums[i])
                dfs(i + 1)
                path.removeLast()
            }
        }
        dfs(0)
        return res
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-79',
    number: 79,
    title: "Word Search",
    titleZh: "单词搜索",
    slug: 'word-search',
    type: LeetCodeType.backtracking,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/79-WordSearch.go',
    annotationZh: r'''核心思路：从网格中每个与 word[0] 相同的格子出发，用 DFS 沿上下左右四个方向逐字符匹配。关键步骤：1) 遍历所有起点；2) DFS 时先判断越界、字符不匹配或已访问；3) 匹配当前字符后标记 visited，递归匹配下一字符，失败则回溯取消标记；4) 当索引到达 word.length 时返回 true。剪枝：可先统计 board 与 word 的字符频次，若 word 中某字符数量超过 board 则直接返回 false；也可从出现次数较少的端点开始搜索。时间复杂度 O(m*n*4^L)，L 为 word 长度；空间复杂度 O(L) 递归栈与访问标记。''',
    annotationEn: r'''Core idea: try every cell matching word[0] as a starting point, then use DFS to match the remaining characters along the four orthogonal directions. Key steps: 1) iterate over all cells; 2) in DFS, reject out-of-bounds cells, mismatched characters, or already visited cells; 3) mark the current cell visited, recurse for the next character, and unmark it on backtracking; 4) return true once the index reaches word.length. Pruning: first compare character frequencies of board and word, returning false if word needs more of any character than the board contains; optionally search from the endpoint with fewer occurrences. Time complexity is O(m*n*4^L), where L is the word length; space complexity is O(L) for recursion and visited marks.''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    bool exist(vector<vector<char>>& board, string word) {
        int m = board.size(), n = board[0].size();
        function<bool(int,int,int)> dfs = [&](int r, int c, int i) -> bool {
            if (i == (int)word.size()) return true;
            if (r < 0 || r >= m || c < 0 || c >= n || board[r][c] != word[i]) return false;
            char tmp = board[r][c];
            board[r][c] = '#';
            bool ok = dfs(r+1,c,i+1) || dfs(r-1,c,i+1) || dfs(r,c+1,i+1) || dfs(r,c-1,i+1);
            board[r][c] = tmp;
            return ok;
        };
        for (int r = 0; r < m; ++r)
            for (int c = 0; c < n; ++c)
                if (dfs(r, c, 0)) return true;
        return false;
    }
};''',
      'python': r'''class Solution:
    def exist(self, board: List[List[str]], word: str) -> bool:
        m, n = len(board), len(board[0])
        def dfs(r, c, i):
            if i == len(word):
                return True
            if r < 0 or r >= m or c < 0 or c >= n or board[r][c] != word[i]:
                return False
            tmp = board[r][c]
            board[r][c] = '#'
            ok = (dfs(r+1, c, i+1) or dfs(r-1, c, i+1) or
                  dfs(r, c+1, i+1) or dfs(r, c-1, i+1))
            board[r][c] = tmp
            return ok
        for r in range(m):
            for c in range(n):
                if dfs(r, c, 0):
                    return True
        return False''',
      'java': r'''class Solution {
    private int m, n;
    private char[][] b;
    private String w;
    public boolean exist(char[][] board, String word) {
        b = board; w = word; m = board.length; n = board[0].length;
        for (int r = 0; r < m; r++)
            for (int c = 0; c < n; c++)
                if (dfs(r, c, 0)) return true;
        return false;
    }
    private boolean dfs(int r, int c, int i) {
        if (i == w.length()) return true;
        if (r < 0 || r >= m || c < 0 || c >= n || b[r][c] != w.charAt(i)) return false;
        char tmp = b[r][c];
        b[r][c] = '#';
        boolean ok = dfs(r+1,c,i+1) || dfs(r-1,c,i+1) || dfs(r,c+1,i+1) || dfs(r,c-1,i+1);
        b[r][c] = tmp;
        return ok;
    }
}''',
      'javascript': r'''/**
 * @param {character[][]} board
 * @param {string} word
 * @return {boolean}
 */
var exist = function(board, word) {
    const m = board.length, n = board[0].length;
    const dfs = (r, c, i) => {
        if (i === word.length) return true;
        if (r < 0 || r >= m || c < 0 || c >= n || board[r][c] !== word[i]) return false;
        const tmp = board[r][c];
        board[r][c] = '#';
        const ok = dfs(r+1,c,i+1) || dfs(r-1,c,i+1) || dfs(r,c+1,i+1) || dfs(r,c-1,i+1);
        board[r][c] = tmp;
        return ok;
    };
    for (let r = 0; r < m; r++)
        for (let c = 0; c < n; c++)
            if (dfs(r, c, 0)) return true;
    return false;
};''',
      'go': r'''func exist(board [][]byte, word string) bool {
    m, n := len(board), len(board[0])
    var dfs func(r, c, i int) bool
    dfs = func(r, c, i int) bool {
        if i == len(word) {
            return true
        }
        if r < 0 || r >= m || c < 0 || c >= n || board[r][c] != word[i] {
            return false
        }
        tmp := board[r][c]
        board[r][c] = '#'
        ok := dfs(r+1, c, i+1) || dfs(r-1, c, i+1) || dfs(r, c+1, i+1) || dfs(r, c-1, i+1)
        board[r][c] = tmp
        return ok
    }
    for r := 0; r < m; r++ {
        for c := 0; c < n; c++ {
            if dfs(r, c, 0) {
                return true
            }
        }
    }
    return false
}''',
      'php': r'''class Solution {
    private $m;
    private $n;
    private $board;
    private $word;
    function exist($board, $word) {
        $this->board = $board;
        $this->word = $word;
        $this->m = count($board);
        $this->n = count($board[0]);
        for ($r = 0; $r < $this->m; $r++) {
            for ($c = 0; $c < $this->n; $c++) {
                if ($this->dfs($r, $c, 0)) return true;
            }
        }
        return false;
    }
    private function dfs($r, $c, $i) {
        if ($i == strlen($this->word)) return true;
        if ($r < 0 || $r >= $this->m || $c < 0 || $c >= $this->n || $this->board[$r][$c] !== $this->word[$i]) return false;
        $tmp = $this->board[$r][$c];
        $this->board[$r][$c] = '#';
        $ok = $this->dfs($r+1, $c, $i+1) || $this->dfs($r-1, $c, $i+1) || $this->dfs($r, $c+1, $i+1) || $this->dfs($r, $c-1, $i+1);
        $this->board[$r][$c] = $tmp;
        return $ok;
    }
}''',
      'typescript':
          r'''function exist(board: string[][], word: string): boolean {
    const m = board.length, n = board[0].length;
    const dfs = (r: number, c: number, i: number): boolean => {
        if (i === word.length) return true;
        if (r < 0 || r >= m || c < 0 || c >= n || board[r][c] !== word[i]) return false;
        const tmp = board[r][c];
        board[r][c] = '#';
        const ok = dfs(r+1,c,i+1) || dfs(r-1,c,i+1) || dfs(r,c+1,i+1) || dfs(r,c-1,i+1);
        board[r][c] = tmp;
        return ok;
    };
    for (let r = 0; r < m; r++)
        for (let c = 0; c < n; c++)
            if (dfs(r, c, 0)) return true;
    return false;
}''',
      'ruby': r'''def exist(board, word)
  m = board.length
  n = board[0].length
  dfs = lambda do |r, c, i|
    return true if i == word.length
    return false if r < 0 || r >= m || c < 0 || c >= n || board[r][c] != word[i]
    tmp = board[r][c]
    board[r][c] = '#'
    ok = dfs.call(r+1, c, i+1) || dfs.call(r-1, c, i+1) || dfs.call(r, c+1, i+1) || dfs.call(r, c-1, i+1)
    board[r][c] = tmp
    ok
  end
  (0...m).each do |r|
    (0...n).each do |c|
      return true if dfs.call(r, c, 0)
    end
  end
  false
end''',
      'rust': r'''impl Solution {
    pub fn exist(board: Vec<Vec<char>>, word: String) -> bool {
        let mut board = board;
        let m = board.len();
        let n = board[0].len();
        let w: Vec<char> = word.chars().collect();
        fn dfs(board: &mut Vec<Vec<char>>, r: i32, c: i32, i: usize, w: &Vec<char>) -> bool {
            if i == w.len() { return true; }
            let (m, n) = (board.len() as i32, board[0].len() as i32);
            if r < 0 || r >= m || c < 0 || c >= n || board[r as usize][c as usize] != w[i] {
                return false;
            }
            let tmp = board[r as usize][c as usize];
            board[r as usize][c as usize] = '#';
            let ok = dfs(board, r+1, c, i+1, w) || dfs(board, r-1, c, i+1, w)
                || dfs(board, r, c+1, i+1, w) || dfs(board, r, c-1, i+1, w);
            board[r as usize][c as usize] = tmp;
            ok
        }
        for r in 0..m {
            for c in 0..n {
                if dfs(&mut board, r as i32, c as i32, 0, &w) { return true; }
            }
        }
        false
    }
}''',
      'kotlin': r'''class Solution {
    private lateinit var board: Array<CharArray>
    private lateinit var word: String
    private var m = 0
    private var n = 0
    fun exist(board: Array<CharArray>, word: String): Boolean {
        this.board = board
        this.word = word
        m = board.size
        n = board[0].size
        for (r in 0 until m)
            for (c in 0 until n)
                if (dfs(r, c, 0)) return true
        return false
    }
    private fun dfs(r: Int, c: Int, i: Int): Boolean {
        if (i == word.length) return true
        if (r < 0 || r >= m || c < 0 || c >= n || board[r][c] != word[i]) return false
        val tmp = board[r][c]
        board[r][c] = '#'
        val ok = dfs(r+1,c,i+1) || dfs(r-1,c,i+1) || dfs(r,c+1,i+1) || dfs(r,c-1,i+1)
        board[r][c] = tmp
        return ok
    }
}''',
      'swift': r'''class Solution {
    func exist(_ board: [[Character]], _ word: String) -> Bool {
        var board = board
        let m = board.count, n = board[0].count
        let w = Array(word)
        func dfs(_ r: Int, _ c: Int, _ i: Int) -> Bool {
            if i == w.count { return true }
            if r < 0 || r >= m || c < 0 || c >= n || board[r][c] != w[i] { return false }
            let tmp = board[r][c]
            board[r][c] = "#"
            let ok = dfs(r+1,c,i+1) || dfs(r-1,c,i+1) || dfs(r,c+1,i+1) || dfs(r,c-1,i+1)
            board[r][c] = tmp
            return ok
        }
        for r in 0..<m {
            for c in 0..<n {
                if dfs(r, c, 0) { return true }
            }
        }
        return false
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-84',
    number: 84,
    title: "Largest Rectangle in Histogram",
    titleZh: "柱状图中最大的矩形",
    slug: 'largest-rectangle-in-histogram',
    type: LeetCodeType.stack,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/84-LargestRectangleinHistogram.go',
    annotationZh: r'''使用单调递增栈来寻找每个柱子左右两侧第一个比它矮的柱子，从而确定以该柱子为高度的最大矩形宽度。遍历数组，当当前高度小于栈顶高度时，弹出栈顶并计算面积：高度为栈顶高度，宽度为当前索引减去新栈顶索引再减一（若栈为空则宽度为当前索引）。为了确保所有柱子都被处理，在数组末尾添加一个高度为0的哨兵。时间复杂度O(n)，每个元素最多入栈出栈一次；空间复杂度O(n)，栈最多存储n个元素。''',
    annotationEn: r'''Use a monotonic increasing stack to find the nearest smaller bar on both sides for each bar, determining the maximum width for that height. Iterate through the heights; when the current height is less than the stack top, pop the top and calculate the area: height is the popped height, width is current index minus new stack top index minus one (or current index if stack is empty). Add a sentinel height of 0 at the end to ensure all bars are processed. Time complexity O(n) because each element is pushed and popped at most once; space complexity O(n) for the stack.''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    int largestRectangleArea(vector<int>& heights) {
        heights.push_back(0);
        stack<int> st;
        int maxArea = 0;
        for (int i = 0; i < heights.size(); ++i) {
            while (!st.empty() && heights[st.top()] > heights[i]) {
                int h = heights[st.top()]; st.pop();
                int w = st.empty() ? i : i - st.top() - 1;
                maxArea = max(maxArea, h * w);
            }
            st.push(i);
        }
        return maxArea;
    }
};''',
      'python': r'''class Solution:
    def largestRectangleArea(self, heights: List[int]) -> int:
        heights.append(0)
        stack = []
        max_area = 0
        for i, h in enumerate(heights):
            while stack and heights[stack[-1]] > h:
                height = heights[stack.pop()]
                width = i if not stack else i - stack[-1] - 1
                max_area = max(max_area, height * width)
            stack.append(i)
        return max_area''',
      'java': r'''class Solution {
    public int largestRectangleArea(int[] heights) {
        int n = heights.length;
        int[] h = new int[n + 1];
        System.arraycopy(heights, 0, h, 0, n);
        Deque<Integer> stack = new ArrayDeque<>();
        int maxArea = 0;
        for (int i = 0; i <= n; i++) {
            while (!stack.isEmpty() && h[stack.peek()] > h[i]) {
                int height = h[stack.pop()];
                int width = stack.isEmpty() ? i : i - stack.peek() - 1;
                maxArea = Math.max(maxArea, height * width);
            }
            stack.push(i);
        }
        return maxArea;
    }
}''',
      'javascript': r'''/**
 * @param {number[]} heights
 * @return {number}
 */
var largestRectangleArea = function(heights) {
    heights.push(0);
    const stack = [];
    let maxArea = 0;
    for (let i = 0; i < heights.length; i++) {
        while (stack.length && heights[stack[stack.length - 1]] > heights[i]) {
            const height = heights[stack.pop()];
            const width = stack.length ? i - stack[stack.length - 1] - 1 : i;
            maxArea = Math.max(maxArea, height * width);
        }
        stack.push(i);
    }
    return maxArea;
};''',
      'go': r'''func largestRectangleArea(heights []int) int {
    heights = append(heights, 0)
    stack := []int{}
    maxArea := 0
    for i, h := range heights {
        for len(stack) > 0 && heights[stack[len(stack)-1]] > h {
            height := heights[stack[len(stack)-1]]
            stack = stack[:len(stack)-1]
            width := i
            if len(stack) > 0 {
                width = i - stack[len(stack)-1] - 1
            }
            if area := height * width; area > maxArea {
                maxArea = area
            }
        }
        stack = append(stack, i)
    }
    return maxArea
}''',
      'php': r'''class Solution {
    function largestRectangleArea($heights) {
        $heights[] = 0;
        $stack = [];
        $maxArea = 0;
        for ($i = 0; $i < count($heights); $i++) {
            while (!empty($stack) && $heights[end($stack)] > $heights[$i]) {
                $height = $heights[array_pop($stack)];
                $width = empty($stack) ? $i : $i - end($stack) - 1;
                $maxArea = max($maxArea, $height * $width);
            }
            $stack[] = $i;
        }
        return $maxArea;
    }
}''',
      'typescript':
          r'''function largestRectangleArea(heights: number[]): number {
    heights.push(0);
    const stack: number[] = [];
    let maxArea = 0;
    for (let i = 0; i < heights.length; i++) {
        while (stack.length && heights[stack[stack.length - 1]] > heights[i]) {
            const height = heights[stack.pop()!];
            const width = stack.length ? i - stack[stack.length - 1] - 1 : i;
            maxArea = Math.max(maxArea, height * width);
        }
        stack.push(i);
    }
    return maxArea;
}''',
      'ruby': r'''def largest_rectangle_area(heights)
  heights << 0
  stack = []
  max_area = 0
  heights.each_with_index do |h, i|
    while !stack.empty? && heights[stack[-1]] > h
      height = heights[stack.pop]
      width = stack.empty? ? i : i - stack[-1] - 1
      max_area = [max_area, height * width].max
    end
    stack << i
  end
  max_area
end''',
      'rust': r'''impl Solution {
    pub fn largest_rectangle_area(heights: Vec<i32>) -> i32 {
        let mut heights = heights;
        heights.push(0);
        let mut stack: Vec<usize> = Vec::new();
        let mut max_area = 0;
        for i in 0..heights.len() {
            while let Some(&top) = stack.last() {
                if heights[top] <= heights[i] { break; }
                stack.pop();
                let height = heights[top];
                let width = if stack.is_empty() { i } else { i - stack.last().unwrap() - 1 };
                max_area = max_area.max(height * width as i32);
            }
            stack.push(i);
        }
        max_area
    }
}''',
      'kotlin': r'''class Solution {
    fun largestRectangleArea(heights: IntArray): Int {
        val h = heights + 0
        val stack = ArrayDeque<Int>()
        var maxArea = 0
        for (i in h.indices) {
            while (stack.isNotEmpty() && h[stack.last()] > h[i]) {
                val height = h[stack.removeLast()]
                val width = if (stack.isEmpty()) i else i - stack.last() - 1
                maxArea = maxOf(maxArea, height * width)
            }
            stack.addLast(i)
        }
        return maxArea
    }
}''',
      'swift': r'''class Solution {
    func largestRectangleArea(_ heights: [Int]) -> Int {
        var h = heights
        h.append(0)
        var stack = [Int]()
        var maxArea = 0
        for i in 0..<h.count {
            while let top = stack.last, h[top] > h[i] {
                stack.removeLast()
                let height = h[top]
                let width = stack.isEmpty ? i : i - stack.last! - 1
                maxArea = max(maxArea, height * width)
            }
            stack.append(i)
        }
        return maxArea
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-85',
    number: 85,
    title: "Maximal Rectangle",
    titleZh: "最大矩形",
    slug: 'maximal-rectangle',
    type: LeetCodeType.dynamicProgramming,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/85-MaximalRectangle.go',
    annotationZh: r'''核心思路：把每一行看作直方图的底边，heights[j] 表示第 j 列从当前行向上连续 1 的个数。若 matrix[i][j]=='1' 则 heights[j]+=1，否则清零。于是问题转化为对每行 heights 求最大矩形面积，可用单调递增栈在 O(cols) 内完成：栈中存下标，遇到更矮的柱子时弹出并计算以该柱为高的最大宽度。关键步骤：1) 逐行更新 heights；2) 在 heights 末尾补 0 作为哨兵，保证栈内元素全部弹出；3) 用 left 记录弹出后左边界，面积 = height * (i - left - 1)。时间复杂度 O(rows*cols)，空间复杂度 O(cols)。''',
    annotationEn: r'''Core idea: treat each row as the base of a histogram, where heights[j] is the number of consecutive 1s ending at column j in the current row. If matrix[i][j] == '1', increment heights[j]; otherwise reset it to 0. The problem then reduces to finding the largest rectangle in a histogram for every row, which can be done in O(cols) with a monotonic increasing stack. The stack stores indices; when a shorter bar appears, pop and compute the area using the popped bar's height and the width between the new top and the current index. Append a sentinel 0 at the end of heights so all remaining bars are flushed. Total time complexity is O(rows * cols) and space complexity is O(cols).''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    int maximalRectangle(vector<vector<char>>& matrix) {
        if (matrix.empty() || matrix[0].empty()) return 0;
        int cols = matrix[0].size(), ans = 0;
        vector<int> heights(cols, 0);
        for (auto& row : matrix) {
            for (int j = 0; j < cols; ++j)
                heights[j] = row[j] == '1' ? heights[j] + 1 : 0;
            vector<int> st;
            for (int i = 0; i <= cols; ++i) {
                int h = i == cols ? 0 : heights[i];
                while (!st.empty() && heights[st.back()] > h) {
                    int height = heights[st.back()]; st.pop_back();
                    int left = st.empty() ? -1 : st.back();
                    ans = max(ans, height * (i - left - 1));
                }
                st.push_back(i);
            }
        }
        return ans;
    }
};''',
      'python': r'''class Solution:
    def maximalRectangle(self, matrix: List[List[str]]) -> int:
        if not matrix or not matrix[0]:
            return 0
        cols = len(matrix[0])
        heights = [0] * cols
        ans = 0
        for row in matrix:
            for j in range(cols):
                heights[j] = heights[j] + 1 if row[j] == '1' else 0
            stack = []
            for i in range(cols + 1):
                h = 0 if i == cols else heights[i]
                while stack and heights[stack[-1]] > h:
                    height = heights[stack.pop()]
                    left = stack[-1] if stack else -1
                    ans = max(ans, height * (i - left - 1))
                stack.append(i)
        return ans''',
      'java': r'''class Solution {
    public int maximalRectangle(char[][] matrix) {
        if (matrix.length == 0 || matrix[0].length == 0) return 0;
        int cols = matrix[0].length, ans = 0;
        int[] heights = new int[cols];
        for (char[] row : matrix) {
            for (int j = 0; j < cols; j++)
                heights[j] = row[j] == '1' ? heights[j] + 1 : 0;
            Deque<Integer> st = new ArrayDeque<>();
            for (int i = 0; i <= cols; i++) {
                int h = i == cols ? 0 : heights[i];
                while (!st.isEmpty() && heights[st.peek()] > h) {
                    int height = heights[st.pop()];
                    int left = st.isEmpty() ? -1 : st.peek();
                    ans = Math.max(ans, height * (i - left - 1));
                }
                st.push(i);
            }
        }
        return ans;
    }
}''',
      'javascript': r'''/**
 * @param {character[][]} matrix
 * @return {number}
 */
var maximalRectangle = function(matrix) {
    if (!matrix.length || !matrix[0].length) return 0;
    const cols = matrix[0].length;
    const heights = new Array(cols).fill(0);
    let ans = 0;
    for (const row of matrix) {
        for (let j = 0; j < cols; j++)
            heights[j] = row[j] === '1' ? heights[j] + 1 : 0;
        const stack = [];
        for (let i = 0; i <= cols; i++) {
            const h = i === cols ? 0 : heights[i];
            while (stack.length && heights[stack[stack.length - 1]] > h) {
                const height = heights[stack.pop()];
                const left = stack.length ? stack[stack.length - 1] : -1;
                ans = Math.max(ans, height * (i - left - 1));
            }
            stack.push(i);
        }
    }
    return ans;
};''',
      'go': r'''func maximalRectangle(matrix [][]byte) int {
    if len(matrix) == 0 || len(matrix[0]) == 0 {
        return 0
    }
    cols := len(matrix[0])
    heights := make([]int, cols)
    ans := 0
    for _, row := range matrix {
        for j := 0; j < cols; j++ {
            if row[j] == '1' {
                heights[j]++
            } else {
                heights[j] = 0
            }
        }
        stack := []int{}
        for i := 0; i <= cols; i++ {
            h := 0
            if i < cols {
                h = heights[i]
            }
            for len(stack) > 0 && heights[stack[len(stack)-1]] > h {
                height := heights[stack[len(stack)-1]]
                stack = stack[:len(stack)-1]
                left := -1
                if len(stack) > 0 {
                    left = stack[len(stack)-1]
                }
                if area := height * (i - left - 1); area > ans {
                    ans = area
                }
            }
            stack = append(stack, i)
        }
    }
    return ans
}''',
      'php': r'''class Solution {
    function maximalRectangle($matrix) {
        if (empty($matrix) || empty($matrix[0])) return 0;
        $cols = count($matrix[0]);
        $heights = array_fill(0, $cols, 0);
        $ans = 0;
        foreach ($matrix as $row) {
            for ($j = 0; $j < $cols; $j++) {
                $heights[$j] = $row[$j] === '1' ? $heights[$j] + 1 : 0;
            }
            $stack = [];
            for ($i = 0; $i <= $cols; $i++) {
                $h = $i === $cols ? 0 : $heights[$i];
                while (!empty($stack) && $heights[end($stack)] > $h) {
                    $height = $heights[array_pop($stack)];
                    $left = empty($stack) ? -1 : end($stack);
                    $ans = max($ans, $height * ($i - $left - 1));
                }
                $stack[] = $i;
            }
        }
        return $ans;
    }
}''',
      'typescript': r'''function maximalRectangle(matrix: string[][]): number {
    if (!matrix.length || !matrix[0].length) return 0;
    const cols = matrix[0].length;
    const heights = new Array<number>(cols).fill(0);
    let ans = 0;
    for (const row of matrix) {
        for (let j = 0; j < cols; j++)
            heights[j] = row[j] === '1' ? heights[j] + 1 : 0;
        const stack: number[] = [];
        for (let i = 0; i <= cols; i++) {
            const h = i === cols ? 0 : heights[i];
            while (stack.length && heights[stack[stack.length - 1]] > h) {
                const height = heights[stack.pop()!];
                const left = stack.length ? stack[stack.length - 1] : -1;
                ans = Math.max(ans, height * (i - left - 1));
            }
            stack.push(i);
        }
    }
    return ans;
}''',
      'ruby': r'''def maximal_rectangle(matrix)
  return 0 if matrix.empty? || matrix[0].empty?
  cols = matrix[0].size
  heights = Array.new(cols, 0)
  ans = 0
  matrix.each do |row|
    cols.times { |j| heights[j] = row[j] == '1' ? heights[j] + 1 : 0 }
    stack = []
    (0..cols).each do |i|
      h = i == cols ? 0 : heights[i]
      while !stack.empty? && heights[stack[-1]] > h
        height = heights[stack.pop]
        left = stack.empty? ? -1 : stack[-1]
        ans = [ans, height * (i - left - 1)].max
      end
      stack << i
    end
  end
  ans
end''',
      'rust': r'''impl Solution {
    pub fn maximal_rectangle(matrix: Vec<Vec<char>>) -> i32 {
        if matrix.is_empty() || matrix[0].is_empty() {
            return 0;
        }
        let cols = matrix[0].len();
        let mut heights = vec![0i32; cols];
        let mut ans = 0i32;
        for row in &matrix {
            for j in 0..cols {
                heights[j] = if row[j] == '1' { heights[j] + 1 } else { 0 };
            }
            let mut stack: Vec<usize> = Vec::new();
            for i in 0..=cols {
                let h = if i == cols { 0 } else { heights[i] };
                while let Some(&top) = stack.last() {
                    if heights[top] <= h {
                        break;
                    }
                    let height = heights[stack.pop().unwrap()];
                    let left = stack.last().map(|&x| x as i32).unwrap_or(-1);
                    ans = ans.max(height * (i as i32 - left - 1));
                }
                stack.push(i);
            }
        }
        ans
    }
}''',
      'kotlin': r'''class Solution {
    fun maximalRectangle(matrix: Array<CharArray>): Int {
        if (matrix.isEmpty() || matrix[0].isEmpty()) return 0
        val cols = matrix[0].size
        val heights = IntArray(cols)
        var ans = 0
        for (row in matrix) {
            for (j in 0 until cols)
                heights[j] = if (row[j] == '1') heights[j] + 1 else 0
            val stack = ArrayDeque<Int>()
            for (i in 0..cols) {
                val h = if (i == cols) 0 else heights[i]
                while (stack.isNotEmpty() && heights[stack.last()] > h) {
                    val height = heights[stack.removeLast()]
                    val left = if (stack.isEmpty()) -1 else stack.last()
                    ans = maxOf(ans, height * (i - left - 1))
                }
                stack.addLast(i)
            }
        }
        return ans
    }
}''',
      'swift': r'''class Solution {
    func maximalRectangle(_ matrix: [[Character]]) -> Int {
        guard !matrix.isEmpty, !matrix[0].isEmpty else { return 0 }
        let cols = matrix[0].count
        var heights = [Int](repeating: 0, count: cols)
        var ans = 0
        for row in matrix {
            for j in 0..<cols {
                heights[j] = row[j] == "1" ? heights[j] + 1 : 0
            }
            var stack = [Int]()
            for i in 0...cols {
                let h = i == cols ? 0 : heights[i]
                while let top = stack.last, heights[top] > h {
                    let height = heights[stack.removeLast()]
                    let left = stack.last ?? -1
                    ans = max(ans, height * (i - left - 1))
                }
                stack.append(i)
            }
        }
        return ans
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-94',
    number: 94,
    title: "Binary Tree Inorder Traversal",
    titleZh: "二叉树的中序遍历",
    slug: 'binary-tree-inorder-traversal',
    type: LeetCodeType.tree,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/94-BinaryTreeInorderTraversal.go',
    annotationZh: r'''核心思路：中序遍历的顺序是“左子树 → 根节点 → 右子树”。可用递归实现，也可用显式栈模拟递归过程。

关键步骤（迭代法）：从根节点开始，沿左链不断将节点压栈，直到为空；弹出栈顶节点并记录其值，然后转向该节点的右子树，重复上述过程，直到栈空且当前节点为空。

时间复杂度 O(n)，每个节点恰好入栈、出栈一次；空间复杂度 O(h)，h 为树高，最坏情况（链状树）为 O(n)。''',
    annotationEn: r'''Core idea: inorder traversal visits nodes in the order left subtree, root, right subtree. It can be implemented recursively or iteratively with an explicit stack.

Key steps (iterative): starting from the root, push nodes onto the stack while moving down the left chain until the current node is null. Then pop the top node, record its value, and move to its right subtree. Repeat until both the stack is empty and the current node is null.

Time complexity is O(n), since each node is pushed and popped exactly once. Space complexity is O(h), where h is the tree height, which is O(n) in the worst case of a skewed tree.''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    vector<int> inorderTraversal(TreeNode* root) {
        vector<int> res;
        stack<TreeNode*> st;
        TreeNode* cur = root;
        while (cur || !st.empty()) {
            while (cur) {
                st.push(cur);
                cur = cur->left;
            }
            cur = st.top();
            st.pop();
            res.push_back(cur->val);
            cur = cur->right;
        }
        return res;
    }
};''',
      'python': r'''class Solution:
    def inorderTraversal(self, root: Optional[TreeNode]) -> List[int]:
        res = []
        stack = []
        cur = root
        while cur or stack:
            while cur:
                stack.append(cur)
                cur = cur.left
            cur = stack.pop()
            res.append(cur.val)
            cur = cur.right
        return res''',
      'java': r'''class Solution {
    public List<Integer> inorderTraversal(TreeNode root) {
        List<Integer> res = new ArrayList<>();
        Deque<TreeNode> stack = new ArrayDeque<>();
        TreeNode cur = root;
        while (cur != null || !stack.isEmpty()) {
            while (cur != null) {
                stack.push(cur);
                cur = cur.left;
            }
            cur = stack.pop();
            res.add(cur.val);
            cur = cur.right;
        }
        return res;
    }
}''',
      'javascript': r'''var inorderTraversal = function(root) {
    const res = [];
    const stack = [];
    let cur = root;
    while (cur || stack.length) {
        while (cur) {
            stack.push(cur);
            cur = cur.left;
        }
        cur = stack.pop();
        res.push(cur.val);
        cur = cur.right;
    }
    return res;
};''',
      'go': r'''func inorderTraversal(root *TreeNode) []int {
    res := []int{}
    stack := []*TreeNode{}
    cur := root
    for cur != nil || len(stack) > 0 {
        for cur != nil {
            stack = append(stack, cur)
            cur = cur.Left
        }
        cur = stack[len(stack)-1]
        stack = stack[:len(stack)-1]
        res = append(res, cur.Val)
        cur = cur.Right
    }
    return res
}''',
      'php': r'''class Solution {
    function inorderTraversal($root) {
        $res = [];
        $stack = [];
        $cur = $root;
        while ($cur !== null || !empty($stack)) {
            while ($cur !== null) {
                $stack[] = $cur;
                $cur = $cur->left;
            }
            $cur = array_pop($stack);
            $res[] = $cur->val;
            $cur = $cur->right;
        }
        return $res;
    }
}''',
      'typescript':
          r'''function inorderTraversal(root: TreeNode | null): number[] {
    const res: number[] = [];
    const stack: TreeNode[] = [];
    let cur: TreeNode | null = root;
    while (cur || stack.length) {
        while (cur) {
            stack.push(cur);
            cur = cur.left;
        }
        cur = stack.pop()!;
        res.push(cur.val);
        cur = cur.right;
    }
    return res;
}''',
      'ruby': r'''def inorder_traversal(root)
  res = []
  stack = []
  cur = root
  while cur || !stack.empty?
    while cur
      stack.push(cur)
      cur = cur.left
    end
    cur = stack.pop
    res << cur.val
    cur = cur.right
  end
  res
end''',
      'rust': r'''impl Solution {
    pub fn inorder_traversal(root: Option<Rc<RefCell<TreeNode>>>) -> Vec<i32> {
        let mut res = Vec::new();
        let mut stack: Vec<Rc<RefCell<TreeNode>>> = Vec::new();
        let mut cur = root;
        while cur.is_some() || !stack.is_empty() {
            while let Some(node) = cur {
                cur = node.borrow().left.clone();
                stack.push(node);
            }
            let node = stack.pop().unwrap();
            res.push(node.borrow().val);
            cur = node.borrow().right.clone();
        }
        res
    }
}''',
      'kotlin': r'''class Solution {
    fun inorderTraversal(root: TreeNode?): List<Int> {
        val res = mutableListOf<Int>()
        val stack = ArrayDeque<TreeNode>()
        var cur = root
        while (cur != null || stack.isNotEmpty()) {
            while (cur != null) {
                stack.addLast(cur)
                cur = cur.left
            }
            cur = stack.removeLast()
            res.add(cur.`val`)
            cur = cur.right
        }
        return res
    }
}''',
      'swift': r'''class Solution {
    func inorderTraversal(_ root: TreeNode?) -> [Int] {
        var res: [Int] = []
        var stack: [TreeNode] = []
        var cur = root
        while cur != nil || !stack.isEmpty {
            while let node = cur {
                stack.append(node)
                cur = node.left
            }
            let node = stack.removeLast()
            res.append(node.val)
            cur = node.right
        }
        return res
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-96',
    number: 96,
    title: "Unique Binary Search Trees",
    titleZh: "不同的二叉搜索树",
    slug: 'unique-binary-search-trees',
    type: LeetCodeType.dynamicProgramming,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/96-UniqueBinarySearchTrees.go',
    annotationZh: r'''核心思路：用动态规划统计不同结构的二叉搜索树数量。设 dp[i] 表示由 i 个不同节点能构成的 BST 数量。枚举根节点位置，若左子树有 j 个节点，则右子树有 i-1-j 个节点，左右子树结构数相乘，累加所有 j 即得 dp[i]。关键步骤：初始化 dp[0]=1（空树算一种），dp[1]=1；从 i=2 到 n 依次计算 dp[i]=Σ dp[j]*dp[i-1-j]（j 从 0 到 i-1）。由于 BST 中序遍历有序，根节点确定后左右子树节点数固定，只需关心数量而非具体值。时间复杂度 O(n^2)，空间复杂度 O(n)。''',
    annotationEn: r'''Core idea: use dynamic programming to count structurally unique BSTs. Let dp[i] be the number of BSTs formed by i distinct nodes. For each possible root, if the left subtree has j nodes, the right subtree has i-1-j nodes; the number of trees with that root is dp[j] * dp[i-1-j]. Summing over all j gives dp[i]. Key steps: initialize dp[0]=1 (empty tree counts as one) and dp[1]=1; for i from 2 to n, compute dp[i] = sum over j=0..i-1 of dp[j]*dp[i-1-j]. Because a BST's inorder traversal is sorted, once the root is chosen the left and right subtree sizes are fixed, so only node counts matter, not values. Time complexity O(n^2), space complexity O(n).''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    int numTrees(int n) {
        vector<int> dp(n + 1, 0);
        dp[0] = 1;
        for (int i = 1; i <= n; ++i) {
            for (int j = 0; j < i; ++j) {
                dp[i] += dp[j] * dp[i - 1 - j];
            }
        }
        return dp[n];
    }
};''',
      'python': r'''class Solution:
    def numTrees(self, n: int) -> int:
        dp = [0] * (n + 1)
        dp[0] = 1
        for i in range(1, n + 1):
            for j in range(i):
                dp[i] += dp[j] * dp[i - 1 - j]
        return dp[n]''',
      'java': r'''class Solution {
    public int numTrees(int n) {
        int[] dp = new int[n + 1];
        dp[0] = 1;
        for (int i = 1; i <= n; i++) {
            for (int j = 0; j < i; j++) {
                dp[i] += dp[j] * dp[i - 1 - j];
            }
        }
        return dp[n];
    }
}''',
      'javascript': r'''/**
 * @param {number} n
 * @return {number}
 */
var numTrees = function(n) {
    const dp = new Array(n + 1).fill(0);
    dp[0] = 1;
    for (let i = 1; i <= n; i++) {
        for (let j = 0; j < i; j++) {
            dp[i] += dp[j] * dp[i - 1 - j];
        }
    }
    return dp[n];
};''',
      'go': r'''func numTrees(n int) int {
    dp := make([]int, n+1)
    dp[0] = 1
    for i := 1; i <= n; i++ {
        for j := 0; j < i; j++ {
            dp[i] += dp[j] * dp[i-1-j]
        }
    }
    return dp[n]
}''',
      'php': r'''class Solution {
    function numTrees($n) {
        $dp = array_fill(0, $n + 1, 0);
        $dp[0] = 1;
        for ($i = 1; $i <= $n; $i++) {
            for ($j = 0; $j < $i; $j++) {
                $dp[$i] += $dp[$j] * $dp[$i - 1 - $j];
            }
        }
        return $dp[$n];
    }
}''',
      'typescript': r'''function numTrees(n: number): number {
    const dp: number[] = new Array(n + 1).fill(0);
    dp[0] = 1;
    for (let i = 1; i <= n; i++) {
        for (let j = 0; j < i; j++) {
            dp[i] += dp[j] * dp[i - 1 - j];
        }
    }
    return dp[n];
}''',
      'ruby': r'''def num_trees(n)
  dp = Array.new(n + 1, 0)
  dp[0] = 1
  (1..n).each do |i|
    (0...i).each do |j|
      dp[i] += dp[j] * dp[i - 1 - j]
    end
  end
  dp[n]
end''',
      'rust': r'''impl Solution {
    pub fn num_trees(n: i32) -> i32 {
        let n = n as usize;
        let mut dp = vec![0i32; n + 1];
        dp[0] = 1;
        for i in 1..=n {
            for j in 0..i {
                dp[i] += dp[j] * dp[i - 1 - j];
            }
        }
        dp[n]
    }
}''',
      'kotlin': r'''class Solution {
    fun numTrees(n: Int): Int {
        val dp = IntArray(n + 1)
        dp[0] = 1
        for (i in 1..n) {
            for (j in 0 until i) {
                dp[i] += dp[j] * dp[i - 1 - j]
            }
        }
        return dp[n]
    }
}''',
      'swift': r'''class Solution {
    func numTrees(_ n: Int) -> Int {
        var dp = [Int](repeating: 0, count: n + 1)
        dp[0] = 1
        for i in 1...n {
            for j in 0..<i {
                dp[i] += dp[j] * dp[i - 1 - j]
            }
        }
        return dp[n]
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-98',
    number: 98,
    title: "Validate Binary Search Tree",
    titleZh: "验证二叉搜索树",
    slug: 'validate-binary-search-tree',
    type: LeetCodeType.tree,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/98-ValidateBinarySearchTree.go',
    annotationZh: r'''核心思路：BST 的中序遍历结果必须严格递增。因此对树做中序遍历，用一个变量记录上一个访问到的节点值，若当前节点值小于等于上一个值，则说明不满足 BST 性质，返回 false。关键步骤：1) 递归遍历左子树；2) 检查当前节点值是否大于 prev，否则返回 false，并更新 prev；3) 递归遍历右子树。由于节点值可能为 -2^31，prev 需用 long 或可选类型避免溢出与初始值冲突。时间复杂度 O(n)，每个节点访问一次；空间复杂度 O(h)，h 为树高，最坏 O(n) 递归栈。''',
    annotationEn: r'''Core idea: the inorder traversal of a valid BST must be strictly increasing. Traverse the tree in inorder while keeping track of the previously visited value. If the current node's value is less than or equal to the previous value, the tree is not a valid BST, so return false. Key steps: 1) recursively traverse the left subtree; 2) verify the current value is greater than prev, otherwise return false, then update prev; 3) recursively traverse the right subtree. Since node values can be as small as -2^31, use a long or an optional type for prev to avoid overflow and initial-value conflicts. Time complexity is O(n) because each node is visited once; space complexity is O(h) for the recursion stack, where h is the tree height, O(n) in the worst case.''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    bool isValidBST(TreeNode* root) {
        long long prev = LLONG_MIN;
        return inorder(root, prev);
    }
private:
    bool inorder(TreeNode* node, long long& prev) {
        if (!node) return true;
        if (!inorder(node->left, prev)) return false;
        if (node->val <= prev) return false;
        prev = node->val;
        return inorder(node->right, prev);
    }
};''',
      'python': r'''class Solution:
    def isValidBST(self, root: Optional[TreeNode]) -> bool:
        prev = None

        def inorder(node):
            nonlocal prev
            if not node:
                return True
            if not inorder(node.left):
                return False
            if prev is not None and node.val <= prev:
                return False
            prev = node.val
            return inorder(node.right)

        return inorder(root)''',
      'java': r'''class Solution {
    private Long prev = null;

    public boolean isValidBST(TreeNode root) {
        return inorder(root);
    }

    private boolean inorder(TreeNode node) {
        if (node == null) return true;
        if (!inorder(node.left)) return false;
        if (prev != null && node.val <= prev) return false;
        prev = (long) node.val;
        return inorder(node.right);
    }
}''',
      'javascript': r'''var isValidBST = function(root) {
    let prev = null;
    const inorder = (node) => {
        if (!node) return true;
        if (!inorder(node.left)) return false;
        if (prev !== null && node.val <= prev) return false;
        prev = node.val;
        return inorder(node.right);
    };
    return inorder(root);
};''',
      'go': r'''func isValidBST(root *TreeNode) bool {
	var prev int64
	hasPrev := false
	var inorder func(node *TreeNode) bool
	inorder = func(node *TreeNode) bool {
		if node == nil {
			return true
		}
		if !inorder(node.Left) {
			return false
		}
		if hasPrev && int64(node.Val) <= prev {
			return false
		}
		prev = int64(node.Val)
		hasPrev = true
		return inorder(node.Right)
	}
	return inorder(root)
}''',
      'php': r'''class Solution {
    private $prev = null;
    private $hasPrev = false;

    function isValidBST($root) {
        return $this->inorder($root);
    }

    private function inorder($node) {
        if ($node === null) return true;
        if (!$this->inorder($node->left)) return false;
        if ($this->hasPrev && $node->val <= $this->prev) return false;
        $this->prev = $node->val;
        $this->hasPrev = true;
        return $this->inorder($node->right);
    }
}''',
      'typescript': r'''function isValidBST(root: TreeNode | null): boolean {
    let prev: number | null = null;
    const inorder = (node: TreeNode | null): boolean => {
        if (!node) return true;
        if (!inorder(node.left)) return false;
        if (prev !== null && node.val <= prev) return false;
        prev = node.val;
        return inorder(node.right);
    };
    return inorder(root);
}''',
      'ruby': r'''def is_valid_bst(root)
  prev = nil
  inorder = lambda do |node|
    return true if node.nil?
    return false unless inorder.call(node.left)
    return false if !prev.nil? && node.val <= prev
    prev = node.val
    inorder.call(node.right)
  end
  inorder.call(root)
end''',
      'rust': r'''use std::cell::Cell;

impl Solution {
    pub fn is_valid_bst(root: Option<Rc<RefCell<TreeNode>>>) -> bool {
        let prev: Cell<i64> = Cell::new(i64::MIN);
        let has_prev = Cell::new(false);
        fn inorder(node: Option<Rc<RefCell<TreeNode>>>, prev: &Cell<i64>, has_prev: &Cell<bool>) -> bool {
            if let Some(n) = node {
                let n = n.borrow();
                if !inorder(n.left.clone(), prev, has_prev) {
                    return false;
                }
                let val = n.val as i64;
                if has_prev.get() && val <= prev.get() {
                    return false;
                }
                prev.set(val);
                has_prev.set(true);
                return inorder(n.right.clone(), prev, has_prev);
            }
            true
        }
        inorder(root, &prev, &has_prev)
    }
}''',
      'kotlin': r'''class Solution {
    private var prev: Long? = null

    fun isValidBST(root: TreeNode?): Boolean {
        return inorder(root)
    }

    private fun inorder(node: TreeNode?): Boolean {
        if (node == null) return true
        if (!inorder(node.left)) return false
        val current = node.`val`.toLong()
        if (prev != null && current <= prev!!) return false
        prev = current
        return inorder(node.right)
    }
}''',
      'swift': r'''class Solution {
    private var prev: Int64? = nil

    func isValidBST(_ root: TreeNode?) -> Bool {
        return inorder(root)
    }

    private func inorder(_ node: TreeNode?) -> Bool {
        guard let node = node else { return true }
        if !inorder(node.left) { return false }
        let current = Int64(node.val)
        if let p = prev, current <= p { return false }
        prev = current
        return inorder(node.right)
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-101',
    number: 101,
    title: "Symmetric Tree",
    titleZh: "对称二叉树",
    slug: 'symmetric-tree',
    type: LeetCodeType.tree,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/101-SymmetricTree.go',
    annotationZh: r'''核心思路：一棵树对称，等价于它的左右子树互为镜像。定义辅助函数 check(a,b)：若两者都为空则对称；若只有一个为空或值不同则不对称；否则递归比较 a.left 与 b.right、a.right 与 b.left。关键步骤：从 root 出发调用 check(root.left, root.right)，逐层成对比较镜像位置的节点。迭代写法可用队列或栈，每次成对取出两个节点，按相反顺序压入它们的子节点，从而模拟镜像比较。时间复杂度 O(n)，每个节点访问一次；空间复杂度 O(h)（递归栈）或 O(n)（迭代队列），h 为树高。''',
    annotationEn: r'''Core idea: a binary tree is symmetric iff its left and right subtrees are mirrors of each other. Define a helper check(a, b): if both are null, they match; if only one is null or their values differ, return false; otherwise recursively compare a.left with b.right and a.right with b.left. Start by calling check(root.left, root.right) and compare nodes at mirrored positions level by level. An iterative version uses a queue or stack: pop two nodes as a pair, then push their children in opposite order (a.left with b.right, a.right with b.left) to preserve the mirror comparison. Time complexity is O(n) since each node is visited once; space complexity is O(h) for the recursion stack or O(n) for the iterative queue, where h is the tree height.''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    bool isSymmetric(TreeNode* root) {
        return check(root->left, root->right);
    }
    bool check(TreeNode* a, TreeNode* b) {
        if (!a && !b) return true;
        if (!a || !b || a->val != b->val) return false;
        return check(a->left, b->right) && check(a->right, b->left);
    }
};''',
      'python': r'''class Solution:
    def isSymmetric(self, root: Optional[TreeNode]) -> bool:
        def check(a, b):
            if not a and not b:
                return True
            if not a or not b or a.val != b.val:
                return False
            return check(a.left, b.right) and check(a.right, b.left)
        return check(root.left, root.right)''',
      'java': r'''class Solution {
    public boolean isSymmetric(TreeNode root) {
        return check(root.left, root.right);
    }
    private boolean check(TreeNode a, TreeNode b) {
        if (a == null && b == null) return true;
        if (a == null || b == null || a.val != b.val) return false;
        return check(a.left, b.right) && check(a.right, b.left);
    }
}''',
      'javascript': r'''var isSymmetric = function(root) {
    const check = (a, b) => {
        if (!a && !b) return true;
        if (!a || !b || a.val !== b.val) return false;
        return check(a.left, b.right) && check(a.right, b.left);
    };
    return check(root.left, root.right);
};''',
      'go': r'''func isSymmetric(root *TreeNode) bool {
    var check func(a, b *TreeNode) bool
    check = func(a, b *TreeNode) bool {
        if a == nil && b == nil {
            return true
        }
        if a == nil || b == nil || a.Val != b.Val {
            return false
        }
        return check(a.Left, b.Right) && check(a.Right, b.Left)
    }
    return check(root.Left, root.Right)
}''',
      'php': r'''class Solution {
    function isSymmetric($root) {
        return $this->check($root->left, $root->right);
    }
    function check($a, $b) {
        if ($a === null && $b === null) return true;
        if ($a === null || $b === null || $a->val !== $b->val) return false;
        return $this->check($a->left, $b->right) && $this->check($a->right, $b->left);
    }
}''',
      'typescript': r'''function isSymmetric(root: TreeNode | null): boolean {
    const check = (a: TreeNode | null, b: TreeNode | null): boolean => {
        if (!a && !b) return true;
        if (!a || !b || a.val !== b.val) return false;
        return check(a.left, b.right) && check(a.right, b.left);
    };
    return check(root!.left, root!.right);
}''',
      'ruby': r'''def is_symmetric(root)
  check = lambda do |a, b|
    return true if a.nil? && b.nil?
    return false if a.nil? || b.nil? || a.val != b.val
    check.call(a.left, b.right) && check.call(a.right, b.left)
  end
  check.call(root.left, root.right)
end''',
      'rust': r'''impl Solution {
    pub fn is_symmetric(root: Option<Rc<RefCell<TreeNode>>>) -> bool {
        fn check(a: Option<Rc<RefCell<TreeNode>>>, b: Option<Rc<RefCell<TreeNode>>>) -> bool {
            match (a, b) {
                (None, None) => true,
                (Some(x), Some(y)) => {
                    let x = x.borrow();
                    let y = y.borrow();
                    x.val == y.val
                        && check(x.left.clone(), y.right.clone())
                        && check(x.right.clone(), y.left.clone())
                }
                _ => false,
            }
        }
        match root {
            Some(r) => {
                let r = r.borrow();
                check(r.left.clone(), r.right.clone())
            }
            None => true,
        }
    }
}''',
      'kotlin': r'''class Solution {
    fun isSymmetric(root: TreeNode?): Boolean {
        return check(root?.left, root?.right)
    }
    private fun check(a: TreeNode?, b: TreeNode?): Boolean {
        if (a == null && b == null) return true
        if (a == null || b == null || a.`val` != b.`val`) return false
        return check(a.left, b.right) && check(a.right, b.left)
    }
}''',
      'swift': r'''class Solution {
    func isSymmetric(_ root: TreeNode?) -> Bool {
        func check(_ a: TreeNode?, _ b: TreeNode?) -> Bool {
            if a == nil && b == nil { return true }
            guard let a = a, let b = b, a.val == b.val else { return false }
            return check(a.left, b.right) && check(a.right, b.left)
        }
        return check(root?.left, root?.right)
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-102',
    number: 102,
    title: "Binary Tree Level Order Traversal",
    titleZh: "二叉树的层序遍历",
    slug: 'binary-tree-level-order-traversal',
    type: LeetCodeType.tree,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/102-BinaryTreeLevelOrderTraversal.go',
    annotationZh: r'''核心思路：使用广度优先搜索（BFS）按层遍历二叉树。借助队列存储当前层的所有节点，每次处理一层时记录该层节点数量，依次弹出节点并将其值加入当前层列表，同时将非空左右子节点加入队列。处理完当前层后，将当前层列表加入结果集。

关键步骤：
1. 若根节点为空，直接返回空列表。
2. 初始化队列，将根节点入队。
3. 当队列非空时，获取当前队列长度（即当前层节点数），创建当前层列表。
4. 循环处理当前层所有节点：弹出节点，记录值，将左右子节点入队。
5. 将当前层列表加入结果，继续下一层。

时间复杂度：O(n)，每个节点访问一次。空间复杂度：O(n)，队列最多存储一层节点，最坏情况为完全二叉树最后一层。''',
    annotationEn: r'''Core idea: Use breadth-first search (BFS) to traverse the binary tree level by level. Maintain a queue of nodes for the current level. For each level, record the number of nodes currently in the queue, then process exactly that many nodes: pop each node, append its value to the current level list, and enqueue its non-null left and right children. After processing the level, append the level list to the result.

Key steps:
1. If the root is null, return an empty list.
2. Initialize a queue with the root node.
3. While the queue is not empty, get the current queue size (number of nodes in this level) and create a list for the level.
4. Loop over the current level size: pop a node, record its value, and enqueue its left and right children if they exist.
5. Append the level list to the result and continue to the next level.

Time complexity: O(n), as each node is visited once. Space complexity: O(n), as the queue can hold up to the maximum number of nodes in a level (worst case for a complete binary tree's last level).''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    vector<vector<int>> levelOrder(TreeNode* root) {
        vector<vector<int>> res;
        if (!root) return res;
        queue<TreeNode*> q;
        q.push(root);
        while (!q.empty()) {
            int sz = q.size();
            vector<int> level;
            for (int i = 0; i < sz; ++i) {
                TreeNode* node = q.front(); q.pop();
                level.push_back(node->val);
                if (node->left) q.push(node->left);
                if (node->right) q.push(node->right);
            }
            res.push_back(level);
        }
        return res;
    }
};''',
      'python': r'''class Solution:
    def levelOrder(self, root: Optional[TreeNode]) -> List[List[int]]:
        if not root:
            return []
        res = []
        q = deque([root])
        while q:
            level = []
            for _ in range(len(q)):
                node = q.popleft()
                level.append(node.val)
                if node.left:
                    q.append(node.left)
                if node.right:
                    q.append(node.right)
            res.append(level)
        return res''',
      'java': r'''class Solution {
    public List<List<Integer>> levelOrder(TreeNode root) {
        List<List<Integer>> res = new ArrayList<>();
        if (root == null) return res;
        Queue<TreeNode> q = new LinkedList<>();
        q.offer(root);
        while (!q.isEmpty()) {
            int sz = q.size();
            List<Integer> level = new ArrayList<>();
            for (int i = 0; i < sz; i++) {
                TreeNode node = q.poll();
                level.add(node.val);
                if (node.left != null) q.offer(node.left);
                if (node.right != null) q.offer(node.right);
            }
            res.add(level);
        }
        return res;
    }
}''',
      'javascript': r'''var levelOrder = function(root) {
    if (!root) return [];
    const res = [];
    const q = [root];
    while (q.length) {
        const level = [];
        const sz = q.length;
        for (let i = 0; i < sz; i++) {
            const node = q.shift();
            level.push(node.val);
            if (node.left) q.push(node.left);
            if (node.right) q.push(node.right);
        }
        res.push(level);
    }
    return res;
};''',
      'go': r'''func levelOrder(root *TreeNode) [][]int {
    if root == nil {
        return [][]int{}
    }
    res := [][]int{}
    q := []*TreeNode{root}
    for len(q) > 0 {
        sz := len(q)
        level := make([]int, 0, sz)
        for i := 0; i < sz; i++ {
            node := q[0]
            q = q[1:]
            level = append(level, node.Val)
            if node.Left != nil {
                q = append(q, node.Left)
            }
            if node.Right != nil {
                q = append(q, node.Right)
            }
        }
        res = append(res, level)
    }
    return res
}''',
      'php': r'''class Solution {
    function levelOrder($root) {
        if ($root === null) return [];
        $res = [];
        $q = [$root];
        while (!empty($q)) {
            $sz = count($q);
            $level = [];
            for ($i = 0; $i < $sz; $i++) {
                $node = array_shift($q);
                $level[] = $node->val;
                if ($node->left !== null) $q[] = $node->left;
                if ($node->right !== null) $q[] = $node->right;
            }
            $res[] = $level;
        }
        return $res;
    }
}''',
      'typescript': r'''function levelOrder(root: TreeNode | null): number[][] {
    if (!root) return [];
    const res: number[][] = [];
    const q: TreeNode[] = [root];
    while (q.length) {
        const level: number[] = [];
        const sz = q.length;
        for (let i = 0; i < sz; i++) {
            const node = q.shift()!;
            level.push(node.val);
            if (node.left) q.push(node.left);
            if (node.right) q.push(node.right);
        }
        res.push(level);
    }
    return res;
}''',
      'ruby': r'''def level_order(root)
  return [] if root.nil?
  res = []
  q = [root]
  until q.empty?
    level = []
    q.size.times do
      node = q.shift
      level << node.val
      q << node.left if node.left
      q << node.right if node.right
    end
    res << level
  end
  res
end''',
      'rust': r'''use std::collections::VecDeque;
impl Solution {
    pub fn level_order(root: Option<Rc<RefCell<TreeNode>>>) -> Vec<Vec<i32>> {
        let mut res = Vec::new();
        let mut q = VecDeque::new();
        if let Some(r) = root {
            q.push_back(r);
        }
        while !q.is_empty() {
            let sz = q.len();
            let mut level = Vec::with_capacity(sz);
            for _ in 0..sz {
                let node = q.pop_front().unwrap();
                let node = node.borrow();
                level.push(node.val);
                if let Some(l) = node.left.clone() {
                    q.push_back(l);
                }
                if let Some(r) = node.right.clone() {
                    q.push_back(r);
                }
            }
            res.push(level);
        }
        res
    }
}''',
      'kotlin': r'''class Solution {
    fun levelOrder(root: TreeNode?): List<List<Int>> {
        val res = mutableListOf<List<Int>>()
        if (root == null) return res
        val q = ArrayDeque<TreeNode>()
        q.add(root)
        while (q.isNotEmpty()) {
            val sz = q.size
            val level = mutableListOf<Int>()
            repeat(sz) {
                val node = q.removeFirst()
                level.add(node.`val`)
                node.left?.let { q.add(it) }
                node.right?.let { q.add(it) }
            }
            res.add(level)
        }
        return res
    }
}''',
      'swift': r'''class Solution {
    func levelOrder(_ root: TreeNode?) -> [[Int]] {
        guard let root = root else { return [] }
        var res = [[Int]]()
        var q = [root]
        while !q.isEmpty {
            let sz = q.count
            var level = [Int]()
            for _ in 0..<sz {
                let node = q.removeFirst()
                level.append(node.val)
                if let left = node.left { q.append(left) }
                if let right = node.right { q.append(right) }
            }
            res.append(level)
        }
        return res
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-104',
    number: 104,
    title: "Maximum Depth of Binary Tree",
    titleZh: "二叉树的最大深度",
    slug: 'maximum-depth-of-binary-tree',
    type: LeetCodeType.tree,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/104-MaximumDepthOfBinaryTree.go',
    annotationZh: r'''核心思路：二叉树的最大深度等于根节点到最远叶子节点的节点数，因此可以用递归（深度优先搜索）求解。对于任意节点，其深度为 1 加上左右子树深度的较大值；空节点深度为 0，作为递归终止条件。关键步骤：先判断当前节点是否为空，若为空返回 0；否则递归计算左子树深度 left 和右子树深度 right；最后返回 max(left, right) + 1。由于每个节点只被访问一次，时间复杂度为 O(n)，其中 n 为节点总数；递归调用栈的深度等于树的高度，最坏情况下（链状树）空间复杂度为 O(h)，h 为树高，平均情况下为 O(log n)。该解法代码简洁，也可用层序遍历（BFS）统计层数实现，但递归写法更直观。''',
    annotationEn: r'''Core idea: the maximum depth of a binary tree is the number of nodes on the longest path from the root to the farthest leaf. This can be solved with recursion (depth-first search). For any node, its depth equals 1 plus the larger of the depths of its left and right subtrees; an empty node has depth 0 and serves as the base case. Key steps: if the current node is null, return 0; otherwise recursively compute the left subtree depth and the right subtree depth; finally return max(left, right) + 1. Since each node is visited exactly once, the time complexity is O(n), where n is the number of nodes. The recursion stack depth equals the tree height, so the space complexity is O(h) in the worst case (a skewed tree) and O(log n) on average. The solution is concise and idiomatic; a breadth-first level-order traversal counting levels is an alternative, but recursion is more straightforward.''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    int maxDepth(TreeNode* root) {
        if (!root) return 0;
        return 1 + max(maxDepth(root->left), maxDepth(root->right));
    }
};''',
      'python': r'''class Solution:
    def maxDepth(self, root: Optional[TreeNode]) -> int:
        if not root:
            return 0
        return 1 + max(self.maxDepth(root.left), self.maxDepth(root.right))''',
      'java': r'''class Solution {
    public int maxDepth(TreeNode root) {
        if (root == null) return 0;
        return 1 + Math.max(maxDepth(root.left), maxDepth(root.right));
    }
}''',
      'javascript': r'''/**
 * @param {TreeNode} root
 * @return {number}
 */
var maxDepth = function(root) {
    if (!root) return 0;
    return 1 + Math.max(maxDepth(root.left), maxDepth(root.right));
};''',
      'go': r'''func maxDepth(root *TreeNode) int {
    if root == nil {
        return 0
    }
    left := maxDepth(root.Left)
    right := maxDepth(root.Right)
    if left > right {
        return left + 1
    }
    return right + 1
}''',
      'php': r'''class Solution {
    function maxDepth($root) {
        if ($root === null) return 0;
        return 1 + max($this->maxDepth($root->left), $this->maxDepth($root->right));
    }
}''',
      'typescript': r'''function maxDepth(root: TreeNode | null): number {
    if (!root) return 0;
    return 1 + Math.max(maxDepth(root.left), maxDepth(root.right));
}''',
      'ruby': r'''def max_depth(root)
  return 0 if root.nil?
  1 + [max_depth(root.left), max_depth(root.right)].max
end''',
      'rust': r'''impl Solution {
    pub fn max_depth(root: Option<Rc<RefCell<TreeNode>>>) -> i32 {
        match root {
            None => 0,
            Some(node) => {
                let node = node.borrow();
                1 + Self::max_depth(node.left.clone()).max(Self::max_depth(node.right.clone()))
            }
        }
    }
}''',
      'kotlin': r'''class Solution {
    fun maxDepth(root: TreeNode?): Int {
        if (root == null) return 0
        return 1 + maxOf(maxDepth(root.left), maxDepth(root.right))
    }
}''',
      'swift': r'''class Solution {
    func maxDepth(_ root: TreeNode?) -> Int {
        guard let root = root else { return 0 }
        return 1 + max(maxDepth(root.left), maxDepth(root.right))
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-105',
    number: 105,
    title: "Construct Binary Tree from Preorder and Inorder Traversal",
    titleZh: "从前序与中序遍历序列构造二叉树",
    slug: 'construct-binary-tree-from-preorder-and-inorder-traversal',
    type: LeetCodeType.tree,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/105-ConstructBinaryTreefromPreorderandInorderTraversal.go',
    annotationZh: r'''核心思路：前序遍历的第一个元素一定是当前子树的根。利用中序遍历中根的位置，可以把中序数组划分为左子树区间和右子树区间，同时根据左子树节点个数确定前序数组中左右子树的范围，然后递归构造。

关键步骤：1. 预处理中序数组，建立“值 -> 下标”的哈希表，使定位根节点为 O(1)。2. 递归函数接收前序区间起点与中序区间左右边界；若区间为空返回空节点。3. 取 preorder[preStart] 为根，查表得到中序下标 mid，计算左子树长度 leftSize = mid - inLeft。4. 递归构造左子树（前序起点 preStart+1）和右子树（前序起点 preStart+1+leftSize）。

复杂度：每个节点只访问一次，时间 O(n)；哈希表与递归栈空间 O(n)。''',
    annotationEn: r'''Core idea: the first element of the preorder array is always the root of the current subtree. Locating that root in the inorder array splits it into left and right subtree ranges, and the size of the left range tells us how many elements of the preorder array belong to the left subtree, so we can recurse on both sides.

Key steps: 1) Preprocess the inorder array into a hash map from value to index, making root lookup O(1). 2) Write a recursive helper taking the preorder start index and the inorder left/right bounds; return null when the range is empty. 3) Take preorder[preStart] as the root, look up its inorder index mid, and compute leftSize = mid - inLeft. 4) Recurse for the left subtree starting at preStart + 1, and for the right subtree starting at preStart + 1 + leftSize.

Complexity: each node is visited once, so time is O(n); the hash map and recursion stack use O(n) space.''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    unordered_map<int, int> idx;
    TreeNode* build(vector<int>& preorder, int preStart, int inLeft, int inRight) {
        if (inLeft > inRight) return nullptr;
        int rootVal = preorder[preStart];
        int mid = idx[rootVal];
        int leftSize = mid - inLeft;
        TreeNode* root = new TreeNode(rootVal);
        root->left = build(preorder, preStart + 1, inLeft, mid - 1);
        root->right = build(preorder, preStart + 1 + leftSize, mid + 1, inRight);
        return root;
    }
    TreeNode* buildTree(vector<int>& preorder, vector<int>& inorder) {
        for (int i = 0; i < (int)inorder.size(); ++i) idx[inorder[i]] = i;
        return build(preorder, 0, 0, (int)inorder.size() - 1);
    }
};''',
      'python': r'''class Solution:
    def buildTree(self, preorder: List[int], inorder: List[int]) -> Optional[TreeNode]:
        idx = {v: i for i, v in enumerate(inorder)}

        def build(pre_start: int, in_left: int, in_right: int) -> Optional[TreeNode]:
            if in_left > in_right:
                return None
            root_val = preorder[pre_start]
            mid = idx[root_val]
            left_size = mid - in_left
            root = TreeNode(root_val)
            root.left = build(pre_start + 1, in_left, mid - 1)
            root.right = build(pre_start + 1 + left_size, mid + 1, in_right)
            return root

        return build(0, 0, len(inorder) - 1)''',
      'java': r'''class Solution {
    private Map<Integer, Integer> idx = new HashMap<>();
    private int[] preorder;

    public TreeNode buildTree(int[] preorder, int[] inorder) {
        this.preorder = preorder;
        for (int i = 0; i < inorder.length; i++) idx.put(inorder[i], i);
        return build(0, 0, inorder.length - 1);
    }

    private TreeNode build(int preStart, int inLeft, int inRight) {
        if (inLeft > inRight) return null;
        int rootVal = preorder[preStart];
        int mid = idx.get(rootVal);
        int leftSize = mid - inLeft;
        TreeNode root = new TreeNode(rootVal);
        root.left = build(preStart + 1, inLeft, mid - 1);
        root.right = build(preStart + 1 + leftSize, mid + 1, inRight);
        return root;
    }
}''',
      'javascript': r'''var buildTree = function(preorder, inorder) {
    const idx = new Map();
    for (let i = 0; i < inorder.length; i++) idx.set(inorder[i], i);

    const build = (preStart, inLeft, inRight) => {
        if (inLeft > inRight) return null;
        const rootVal = preorder[preStart];
        const mid = idx.get(rootVal);
        const leftSize = mid - inLeft;
        const root = new TreeNode(rootVal);
        root.left = build(preStart + 1, inLeft, mid - 1);
        root.right = build(preStart + 1 + leftSize, mid + 1, inRight);
        return root;
    };

    return build(0, 0, inorder.length - 1);
};''',
      'go': r'''func buildTree(preorder []int, inorder []int) *TreeNode {
    idx := make(map[int]int, len(inorder))
    for i, v := range inorder {
        idx[v] = i
    }
    var build func(preStart, inLeft, inRight int) *TreeNode
    build = func(preStart, inLeft, inRight int) *TreeNode {
        if inLeft > inRight {
            return nil
        }
        rootVal := preorder[preStart]
        mid := idx[rootVal]
        leftSize := mid - inLeft
        root := &TreeNode{Val: rootVal}
        root.Left = build(preStart+1, inLeft, mid-1)
        root.Right = build(preStart+1+leftSize, mid+1, inRight)
        return root
    }
    return build(0, 0, len(inorder)-1)
}''',
      'php': r'''class Solution {
    private array $idx = [];
    private array $preorder = [];

    function buildTree(array $preorder, array $inorder): ?TreeNode {
        $this->preorder = $preorder;
        foreach ($inorder as $i => $v) {
            $this->idx[$v] = $i;
        }
        return $this->build(0, 0, count($inorder) - 1);
    }

    private function build(int $preStart, int $inLeft, int $inRight): ?TreeNode {
        if ($inLeft > $inRight) return null;
        $rootVal = $this->preorder[$preStart];
        $mid = $this->idx[$rootVal];
        $leftSize = $mid - $inLeft;
        $root = new TreeNode($rootVal);
        $root->left = $this->build($preStart + 1, $inLeft, $mid - 1);
        $root->right = $this->build($preStart + 1 + $leftSize, $mid + 1, $inRight);
        return $root;
    }
}''',
      'typescript': r'''function buildTree(preorder: number[], inorder: number[]): TreeNode | null {
    const idx = new Map<number, number>();
    for (let i = 0; i < inorder.length; i++) idx.set(inorder[i], i);

    const build = (preStart: number, inLeft: number, inRight: number): TreeNode | null => {
        if (inLeft > inRight) return null;
        const rootVal = preorder[preStart];
        const mid = idx.get(rootVal)!;
        const leftSize = mid - inLeft;
        const root = new TreeNode(rootVal);
        root.left = build(preStart + 1, inLeft, mid - 1);
        root.right = build(preStart + 1 + leftSize, mid + 1, inRight);
        return root;
    };

    return build(0, 0, inorder.length - 1);
}''',
      'ruby': r'''def build_tree(preorder, inorder)
  idx = {}
  inorder.each_with_index { |v, i| idx[v] = i }

  build = lambda do |pre_start, in_left, in_right|
    return nil if in_left > in_right
    root_val = preorder[pre_start]
    mid = idx[root_val]
    left_size = mid - in_left
    root = TreeNode.new(root_val)
    root.left = build.call(pre_start + 1, in_left, mid - 1)
    root.right = build.call(pre_start + 1 + left_size, mid + 1, in_right)
    root
  end

  build.call(0, 0, inorder.length - 1)
end''',
      'rust': r'''use std::collections::HashMap;

impl Solution {
    pub fn build_tree(preorder: Vec<i32>, inorder: Vec<i32>) -> Option<Rc<RefCell<TreeNode>>> {
        let mut idx = HashMap::new();
        for (i, &v) in inorder.iter().enumerate() {
            idx.insert(v, i as i32);
        }
        fn build(preorder: &[i32], idx: &HashMap<i32, i32>, pre_start: i32, in_left: i32, in_right: i32) -> Option<Rc<RefCell<TreeNode>>> {
            if in_left > in_right {
                return None;
            }
            let root_val = preorder[pre_start as usize];
            let mid = idx[&root_val];
            let left_size = mid - in_left;
            let mut root = TreeNode::new(root_val);
            root.left = build(preorder, idx, pre_start + 1, in_left, mid - 1);
            root.right = build(preorder, idx, pre_start + 1 + left_size, mid + 1, in_right);
            Some(Rc::new(RefCell::new(root)))
        }
        build(&preorder, &idx, 0, 0, inorder.len() as i32 - 1)
    }
}''',
      'kotlin': r'''class Solution {
    private val idx = HashMap<Int, Int>()
    private lateinit var preorder: IntArray

    fun buildTree(preorder: IntArray, inorder: IntArray): TreeNode? {
        this.preorder = preorder
        for (i in inorder.indices) idx[inorder[i]] = i
        return build(0, 0, inorder.size - 1)
    }

    private fun build(preStart: Int, inLeft: Int, inRight: Int): TreeNode? {
        if (inLeft > inRight) return null
        val rootVal = preorder[preStart]
        val mid = idx[rootVal]!!
        val leftSize = mid - inLeft
        val root = TreeNode(rootVal)
        root.left = build(preStart + 1, inLeft, mid - 1)
        root.right = build(preStart + 1 + leftSize, mid + 1, inRight)
        return root
    }
}''',
      'swift': r'''class Solution {
    private var idx: [Int: Int] = [:]
    private var preorder: [Int] = []

    func buildTree(_ preorder: [Int], _ inorder: [Int]) -> TreeNode? {
        self.preorder = preorder
        for (i, v) in inorder.enumerated() { idx[v] = i }
        return build(0, 0, inorder.count - 1)
    }

    private func build(_ preStart: Int, _ inLeft: Int, _ inRight: Int) -> TreeNode? {
        if inLeft > inRight { return nil }
        let rootVal = preorder[preStart]
        let mid = idx[rootVal]!
        let leftSize = mid - inLeft
        let root = TreeNode(rootVal)
        root.left = build(preStart + 1, inLeft, mid - 1)
        root.right = build(preStart + 1 + leftSize, mid + 1, inRight)
        return root
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-114',
    number: 114,
    title: "Flatten Binary Tree to Linked List",
    titleZh: "二叉树展开为链表",
    slug: 'flatten-binary-tree-to-linked-list',
    type: LeetCodeType.tree,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/114-FlattenBinaryTreeToLinkedList.go',
    annotationZh: r'''核心思路：利用前序遍历的顺序，将二叉树原地展开为右斜链表。关键步骤：从根节点开始，若存在左子树，则找到左子树的最右节点，将其右指针指向当前节点的右子树，然后将当前节点的右指针指向左子树，并将左指针置空。之后继续处理当前节点的右子树（即原左子树）。重复直到所有节点处理完毕。时间复杂度 O(n)，每个节点最多被访问两次；空间复杂度 O(1)，仅使用常数级额外空间。''',
    annotationEn: r'''Core idea: flatten the binary tree in-place into a right-skewed linked list following pre-order traversal. Key steps: starting from the root, if a node has a left child, find the rightmost node of its left subtree, connect that node's right pointer to the current node's right subtree, then set the current node's right pointer to its left subtree and its left pointer to null. Continue with the current node's right child (the original left subtree). Repeat until all nodes are processed. Time complexity O(n), as each node is visited at most twice; space complexity O(1), using only constant extra space.''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    void flatten(TreeNode* root) {
        TreeNode* curr = root;
        while (curr) {
            if (curr->left) {
                TreeNode* prev = curr->left;
                while (prev->right) prev = prev->right;
                prev->right = curr->right;
                curr->right = curr->left;
                curr->left = nullptr;
            }
            curr = curr->right;
        }
    }
};''',
      'python': r'''class Solution:
    def flatten(self, root: Optional[TreeNode]) -> None:
        curr = root
        while curr:
            if curr.left:
                prev = curr.left
                while prev.right:
                    prev = prev.right
                prev.right = curr.right
                curr.right = curr.left
                curr.left = None
            curr = curr.right''',
      'java': r'''class Solution {
    public void flatten(TreeNode root) {
        TreeNode curr = root;
        while (curr != null) {
            if (curr.left != null) {
                TreeNode prev = curr.left;
                while (prev.right != null) prev = prev.right;
                prev.right = curr.right;
                curr.right = curr.left;
                curr.left = null;
            }
            curr = curr.right;
        }
    }
}''',
      'javascript': r'''var flatten = function(root) {
    let curr = root;
    while (curr) {
        if (curr.left) {
            let prev = curr.left;
            while (prev.right) prev = prev.right;
            prev.right = curr.right;
            curr.right = curr.left;
            curr.left = null;
        }
        curr = curr.right;
    }
};''',
      'go': r'''func flatten(root *TreeNode) {
    curr := root
    for curr != nil {
        if curr.Left != nil {
            prev := curr.Left
            for prev.Right != nil {
                prev = prev.Right
            }
            prev.Right = curr.Right
            curr.Right = curr.Left
            curr.Left = nil
        }
        curr = curr.Right
    }
}''',
      'php': r'''class Solution {
    function flatten($root) {
        $curr = $root;
        while ($curr) {
            if ($curr->left) {
                $prev = $curr->left;
                while ($prev->right) $prev = $prev->right;
                $prev->right = $curr->right;
                $curr->right = $curr->left;
                $curr->left = null;
            }
            $curr = $curr->right;
        }
    }
}''',
      'typescript': r'''function flatten(root: TreeNode | null): void {
    let curr = root;
    while (curr) {
        if (curr.left) {
            let prev = curr.left;
            while (prev.right) prev = prev.right;
            prev.right = curr.right;
            curr.right = curr.left;
            curr.left = null;
        }
        curr = curr.right;
    }
}''',
      'ruby': r'''def flatten(root)
  curr = root
  while curr
    if curr.left
      prev = curr.left
      prev = prev.right while prev.right
      prev.right = curr.right
      curr.right = curr.left
      curr.left = nil
    end
    curr = curr.right
  end
end''',
      'rust': r'''impl Solution {
    pub fn flatten(root: &mut Option<Rc<RefCell<TreeNode>>>) {
        let mut curr = root.clone();
        while let Some(node) = curr {
            let mut node_ref = node.borrow_mut();
            if node_ref.left.is_some() {
                let mut prev = node_ref.left.clone();
                while let Some(p) = prev {
                    let mut p_ref = p.borrow_mut();
                    if p_ref.right.is_none() {
                        p_ref.right = node_ref.right.take();
                        node_ref.right = node_ref.left.take();
                        break;
                    }
                    prev = p_ref.right.clone();
                }
            }
            curr = node_ref.right.clone();
        }
    }
}''',
      'kotlin': r'''class Solution {
    fun flatten(root: TreeNode?) {
        var curr = root
        while (curr != null) {
            if (curr.left != null) {
                var prev = curr.left
                while (prev?.right != null) prev = prev.right
                prev?.right = curr.right
                curr.right = curr.left
                curr.left = null
            }
            curr = curr.right
        }
    }
}''',
      'swift': r'''class Solution {
    func flatten(_ root: TreeNode?) {
        var curr = root
        while curr != nil {
            if curr!.left != nil {
                var prev = curr!.left
                while prev!.right != nil { prev = prev!.right }
                prev!.right = curr!.right
                curr!.right = curr!.left
                curr!.left = nil
            }
            curr = curr!.right
        }
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-121',
    number: 121,
    title: "Best Time to Buy and Sell Stock",
    titleZh: "买卖股票的最佳时机",
    slug: 'best-time-to-buy-and-sell-stock',
    type: LeetCodeType.dynamicProgramming,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/121-BestTimetoBuyandSellStock.go',
    annotationZh: r'''核心思路：一次遍历，维护“到目前为止的最低买入价”和“当前最大利润”。
关键步骤：
1. 初始化 minPrice 为第一天的价格，maxProfit 为 0。
2. 从第二天开始遍历：若当天价格低于 minPrice，则更新 minPrice；否则用当天价格减去 minPrice 得到潜在利润，并更新 maxProfit。
3. 遍历结束后返回 maxProfit。由于只允许先买后卖，遍历顺序天然保证了卖出日在买入日之后。
时间复杂度 O(n)，只需扫描数组一次；空间复杂度 O(1)，仅使用常数个变量。''',
    annotationEn: r'''Core idea: scan the array once while tracking the lowest buying price seen so far and the best profit achievable so far.
Key steps:
1. Initialize minPrice to the first day's price and maxProfit to 0.
2. Iterate from the second day: if the current price is lower than minPrice, update minPrice; otherwise compute the potential profit as current price minus minPrice and update maxProfit if it is larger.
3. Return maxProfit after the loop. Because we scan left to right, the selling day is always after the buying day, which satisfies the problem constraint.
Time complexity is O(n) since each price is visited once; space complexity is O(1) because only a constant number of variables are used.''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    int maxProfit(vector<int>& prices) {
        int minPrice = prices[0];
        int maxProfit = 0;
        for (int i = 1; i < prices.size(); ++i) {
            if (prices[i] < minPrice) {
                minPrice = prices[i];
            } else {
                maxProfit = max(maxProfit, prices[i] - minPrice);
            }
        }
        return maxProfit;
    }
};''',
      'python': r'''class Solution:
    def maxProfit(self, prices: List[int]) -> int:
        min_price = prices[0]
        max_profit = 0
        for price in prices[1:]:
            if price < min_price:
                min_price = price
            else:
                max_profit = max(max_profit, price - min_price)
        return max_profit''',
      'java': r'''class Solution {
    public int maxProfit(int[] prices) {
        int minPrice = prices[0];
        int maxProfit = 0;
        for (int i = 1; i < prices.length; i++) {
            if (prices[i] < minPrice) {
                minPrice = prices[i];
            } else {
                maxProfit = Math.max(maxProfit, prices[i] - minPrice);
            }
        }
        return maxProfit;
    }
}''',
      'javascript': r'''/**
 * @param {number[]} prices
 * @return {number}
 */
var maxProfit = function(prices) {
    let minPrice = prices[0];
    let maxProfit = 0;
    for (let i = 1; i < prices.length; i++) {
        if (prices[i] < minPrice) {
            minPrice = prices[i];
        } else {
            maxProfit = Math.max(maxProfit, prices[i] - minPrice);
        }
    }
    return maxProfit;
};''',
      'go': r'''func maxProfit(prices []int) int {
    minPrice := prices[0]
    maxProfit := 0
    for i := 1; i < len(prices); i++ {
        if prices[i] < minPrice {
            minPrice = prices[i]
        } else if prices[i]-minPrice > maxProfit {
            maxProfit = prices[i] - minPrice
        }
    }
    return maxProfit
}''',
      'php': r'''class Solution {
    /**
     * @param Integer[] $prices
     * @return Integer
     */
    function maxProfit($prices) {
        $minPrice = $prices[0];
        $maxProfit = 0;
        $n = count($prices);
        for ($i = 1; $i < $n; $i++) {
            if ($prices[$i] < $minPrice) {
                $minPrice = $prices[$i];
            } else {
                $maxProfit = max($maxProfit, $prices[$i] - $minPrice);
            }
        }
        return $maxProfit;
    }
}''',
      'typescript': r'''function maxProfit(prices: number[]): number {
    let minPrice = prices[0];
    let maxProfit = 0;
    for (let i = 1; i < prices.length; i++) {
        if (prices[i] < minPrice) {
            minPrice = prices[i];
        } else {
            maxProfit = Math.max(maxProfit, prices[i] - minPrice);
        }
    }
    return maxProfit;
}''',
      'ruby': r'''# @param {Integer[]} prices
# @return {Integer}
def max_profit(prices)
  min_price = prices[0]
  max_profit = 0
  prices[1..].each do |price|
    if price < min_price
      min_price = price
    else
      max_profit = [max_profit, price - min_price].max
    end
  end
  max_profit
end''',
      'rust': r'''impl Solution {
    pub fn max_profit(prices: Vec<i32>) -> i32 {
        let mut min_price = prices[0];
        let mut max_profit = 0;
        for &price in prices.iter().skip(1) {
            if price < min_price {
                min_price = price;
            } else {
                max_profit = max_profit.max(price - min_price);
            }
        }
        max_profit
    }
}''',
      'kotlin': r'''class Solution {
    fun maxProfit(prices: IntArray): Int {
        var minPrice = prices[0]
        var maxProfit = 0
        for (i in 1 until prices.size) {
            if (prices[i] < minPrice) {
                minPrice = prices[i]
            } else {
                maxProfit = maxOf(maxProfit, prices[i] - minPrice)
            }
        }
        return maxProfit
    }
}''',
      'swift': r'''class Solution {
    func maxProfit(_ prices: [Int]) -> Int {
        var minPrice = prices[0]
        var maxProfit = 0
        for i in 1..<prices.count {
            if prices[i] < minPrice {
                minPrice = prices[i]
            } else {
                maxProfit = max(maxProfit, prices[i] - minPrice)
            }
        }
        return maxProfit
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-124',
    number: 124,
    title: "Binary Tree Maximum Path Sum",
    titleZh: "二叉树中的最大路径和",
    slug: 'binary-tree-maximum-path-sum',
    type: LeetCodeType.tree,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/124-BinaryTreeMaximumPathSum.go',
    annotationZh: r'''本题要求二叉树中任意路径的最大和，路径可以从任意节点开始和结束，但必须连续。使用后序遍历（DFS）计算每个节点为根的子树中，从该节点出发向下延伸的最大路径和（只能选左右子树之一或都不选）。对于每个节点，计算以该节点为“拐点”的路径和：左子树贡献 + 节点值 + 右子树贡献，其中子树贡献取 max(0, 子树返回值)。用全局变量记录最大值。递归返回时，返回节点值 + max(左贡献, 右贡献)，因为向上只能选择一条分支。时间复杂度 O(n)，空间复杂度 O(h)（递归栈）。''',
    annotationEn: r'''This problem asks for the maximum path sum in a binary tree, where a path can start and end at any node but must be contiguous. We use post-order DFS to compute, for each node, the maximum downward path sum starting from that node (choosing at most one child branch). At each node, we consider the path that passes through the node as the highest point: left contribution + node value + right contribution, where each contribution is max(0, child's return value). We update a global maximum with this sum. The recursive function returns node value + max(left contribution, right contribution), since going upward can only follow one branch. Time complexity O(n), space complexity O(h) for recursion stack.''',
    codes: <String, String>{
      'cpp': r'''class Solution {
    int maxSum = INT_MIN;
    int dfs(TreeNode* node) {
        if (!node) return 0;
        int left = max(0, dfs(node->left));
        int right = max(0, dfs(node->right));
        maxSum = max(maxSum, node->val + left + right);
        return node->val + max(left, right);
    }
public:
    int maxPathSum(TreeNode* root) {
        dfs(root);
        return maxSum;
    }
};''',
      'python': r'''class Solution:
    def maxPathSum(self, root: TreeNode) -> int:
        self.max_sum = float('-inf')
        def dfs(node):
            if not node:
                return 0
            left = max(0, dfs(node.left))
            right = max(0, dfs(node.right))
            self.max_sum = max(self.max_sum, node.val + left + right)
            return node.val + max(left, right)
        dfs(root)
        return self.max_sum''',
      'java': r'''class Solution {
    private int maxSum = Integer.MIN_VALUE;
    public int maxPathSum(TreeNode root) {
        dfs(root);
        return maxSum;
    }
    private int dfs(TreeNode node) {
        if (node == null) return 0;
        int left = Math.max(0, dfs(node.left));
        int right = Math.max(0, dfs(node.right));
        maxSum = Math.max(maxSum, node.val + left + right);
        return node.val + Math.max(left, right);
    }
}''',
      'javascript': r'''var maxPathSum = function(root) {
    let maxSum = -Infinity;
    function dfs(node) {
        if (!node) return 0;
        const left = Math.max(0, dfs(node.left));
        const right = Math.max(0, dfs(node.right));
        maxSum = Math.max(maxSum, node.val + left + right);
        return node.val + Math.max(left, right);
    }
    dfs(root);
    return maxSum;
};''',
      'go': r'''func maxPathSum(root *TreeNode) int {
    maxSum := math.MinInt32
    var dfs func(*TreeNode) int
    dfs = func(node *TreeNode) int {
        if node == nil {
            return 0
        }
        left := max(0, dfs(node.Left))
        right := max(0, dfs(node.Right))
        maxSum = max(maxSum, node.Val+left+right)
        return node.Val + max(left, right)
    }
    dfs(root)
    return maxSum
}
func max(a, b int) int {
    if a > b {
        return a
    }
    return b
}''',
      'php': r'''class Solution {
    private $maxSum = PHP_INT_MIN;
    public function maxPathSum($root) {
        $this->dfs($root);
        return $this->maxSum;
    }
    private function dfs($node) {
        if ($node === null) return 0;
        $left = max(0, $this->dfs($node->left));
        $right = max(0, $this->dfs($node->right));
        $this->maxSum = max($this->maxSum, $node->val + $left + $right);
        return $node->val + max($left, $right);
    }
}''',
      'typescript': r'''function maxPathSum(root: TreeNode | null): number {
    let maxSum = -Infinity;
    function dfs(node: TreeNode | null): number {
        if (!node) return 0;
        const left = Math.max(0, dfs(node.left));
        const right = Math.max(0, dfs(node.right));
        maxSum = Math.max(maxSum, node.val + left + right);
        return node.val + Math.max(left, right);
    }
    dfs(root);
    return maxSum;
}''',
      'ruby': r'''def max_path_sum(root)
  @max_sum = -Float::INFINITY
  dfs(root)
  @max_sum
end

def dfs(node)
  return 0 unless node
  left = [0, dfs(node.left)].max
  right = [0, dfs(node.right)].max
  @max_sum = [@max_sum, node.val + left + right].max
  node.val + [left, right].max
end''',
      'rust': r'''use std::cell::Cell;
impl Solution {
    pub fn max_path_sum(root: Option<Rc<RefCell<TreeNode>>>) -> i32 {
        let max_sum = Cell::new(i32::MIN);
        fn dfs(node: Option<Rc<RefCell<TreeNode>>>, max_sum: &Cell<i32>) -> i32 {
            if let Some(n) = node {
                let n = n.borrow();
                let left = dfs(n.left.clone(), max_sum).max(0);
                let right = dfs(n.right.clone(), max_sum).max(0);
                max_sum.set(max_sum.get().max(n.val + left + right));
                n.val + left.max(right)
            } else {
                0
            }
        }
        dfs(root, &max_sum);
        max_sum.get()
    }
}''',
      'kotlin': r'''class Solution {
    private var maxSum = Int.MIN_VALUE
    fun maxPathSum(root: TreeNode?): Int {
        dfs(root)
        return maxSum
    }
    private fun dfs(node: TreeNode?): Int {
        if (node == null) return 0
        val left = maxOf(0, dfs(node.left))
        val right = maxOf(0, dfs(node.right))
        maxSum = maxOf(maxSum, node.`val` + left + right)
        return node.`val` + maxOf(left, right)
    }
}''',
      'swift': r'''class Solution {
    private var maxSum = Int.min
    func maxPathSum(_ root: TreeNode?) -> Int {
        dfs(root)
        return maxSum
    }
    private func dfs(_ node: TreeNode?) -> Int {
        guard let node = node else { return 0 }
        let left = max(0, dfs(node.left))
        let right = max(0, dfs(node.right))
        maxSum = max(maxSum, node.val + left + right)
        return node.val + max(left, right)
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-128',
    number: 128,
    title: "Longest Consecutive Sequence",
    titleZh: "最长连续序列",
    slug: 'longest-consecutive-sequence',
    type: LeetCodeType.hashTable,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/128-LongestConsecutiveSequence.go',
    annotationZh: r'''核心思路：利用哈希集合实现 O(n) 查找。先把所有数字放入 set 去重。遍历每个数 x，只有当 x-1 不在 set 中时，x 才可能是某段连续序列的起点；此时从 x 开始不断检查 x+1、x+2……是否在 set 中，统计长度并更新最大值。由于每个数字最多被作为起点扩展一次，整体线性。关键步骤：1) 构建 set；2) 判断 x-1 是否存在以确定起点；3) 向后扩展计数；4) 维护最大长度。时间复杂度 O(n)，空间复杂度 O(n)。''',
    annotationEn: r'''Core idea: use a hash set for O(1) lookups. Insert all numbers into a set to remove duplicates. For each number x, only treat it as the start of a consecutive sequence if x-1 is not in the set; otherwise x is not the beginning. Starting from such x, repeatedly check whether x+1, x+2, and so on exist in the set, counting the length and updating the maximum. Each number is extended from at most once, so the total work is linear. Key steps: build the set, detect sequence starts via x-1, extend forward while consecutive values exist, and track the longest length. Time complexity is O(n) and space complexity is O(n).''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    int longestConsecutive(vector<int>& nums) {
        unordered_set<int> s(nums.begin(), nums.end());
        int best = 0;
        for (int x : s) {
            if (s.count(x - 1)) continue;
            int cur = x, len = 1;
            while (s.count(cur + 1)) { cur++; len++; }
            best = max(best, len);
        }
        return best;
    }
};''',
      'python': r'''class Solution:
    def longestConsecutive(self, nums: List[int]) -> int:
        s = set(nums)
        best = 0
        for x in s:
            if x - 1 in s:
                continue
            cur = x
            length = 1
            while cur + 1 in s:
                cur += 1
                length += 1
            best = max(best, length)
        return best''',
      'java': r'''class Solution {
    public int longestConsecutive(int[] nums) {
        Set<Integer> set = new HashSet<>();
        for (int n : nums) set.add(n);
        int best = 0;
        for (int x : set) {
            if (set.contains(x - 1)) continue;
            int cur = x, len = 1;
            while (set.contains(cur + 1)) { cur++; len++; }
            best = Math.max(best, len);
        }
        return best;
    }
}''',
      'javascript': r'''/**
 * @param {number[]} nums
 * @return {number}
 */
var longestConsecutive = function(nums) {
    const set = new Set(nums);
    let best = 0;
    for (const x of set) {
        if (set.has(x - 1)) continue;
        let cur = x, len = 1;
        while (set.has(cur + 1)) { cur++; len++; }
        best = Math.max(best, len);
    }
    return best;
};''',
      'go': r'''func longestConsecutive(nums []int) int {
    set := make(map[int]bool, len(nums))
    for _, n := range nums {
        set[n] = true
    }
    best := 0
    for x := range set {
        if set[x-1] {
            continue
        }
        cur, length := x, 1
        for set[cur+1] {
            cur++
            length++
        }
        if length > best {
            best = length
        }
    }
    return best
}''',
      'php': r'''class Solution {
    function longestConsecutive($nums) {
        $set = [];
        foreach ($nums as $n) $set[$n] = true;
        $best = 0;
        foreach ($set as $x => $_) {
            if (isset($set[$x - 1])) continue;
            $cur = $x;
            $len = 1;
            while (isset($set[$cur + 1])) { $cur++; $len++; }
            if ($len > $best) $best = $len;
        }
        return $best;
    }
}''',
      'typescript': r'''function longestConsecutive(nums: number[]): number {
    const set = new Set<number>(nums);
    let best = 0;
    for (const x of set) {
        if (set.has(x - 1)) continue;
        let cur = x, len = 1;
        while (set.has(cur + 1)) { cur++; len++; }
        best = Math.max(best, len);
    }
    return best;
}''',
      'ruby': r'''def longest_consecutive(nums)
  set = nums.to_set
  best = 0
  set.each do |x|
    next if set.include?(x - 1)
    cur = x
    len = 1
    while set.include?(cur + 1)
      cur += 1
      len += 1
    end
    best = len if len > best
  end
  best
end''',
      'rust': r'''use std::collections::HashSet;

impl Solution {
    pub fn longest_consecutive(nums: Vec<i32>) -> i32 {
        let set: HashSet<i32> = nums.into_iter().collect();
        let mut best = 0;
        for &x in &set {
            if set.contains(&(x - 1)) { continue; }
            let mut cur = x;
            let mut len = 1;
            while set.contains(&(cur + 1)) { cur += 1; len += 1; }
            best = best.max(len);
        }
        best
    }
}''',
      'kotlin': r'''class Solution {
    fun longestConsecutive(nums: IntArray): Int {
        val set = nums.toHashSet()
        var best = 0
        for (x in set) {
            if (set.contains(x - 1)) continue
            var cur = x
            var len = 1
            while (set.contains(cur + 1)) { cur++; len++ }
            best = maxOf(best, len)
        }
        return best
    }
}''',
      'swift': r'''class Solution {
    func longestConsecutive(_ nums: [Int]) -> Int {
        let set = Set(nums)
        var best = 0
        for x in set {
            if set.contains(x - 1) { continue }
            var cur = x
            var len = 1
            while set.contains(cur + 1) { cur += 1; len += 1 }
            best = max(best, len)
        }
        return best
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-131',
    number: 131,
    title: "Palindrome Partitioning",
    titleZh: "分割回文串",
    slug: 'palindrome-partitioning',
    type: LeetCodeType.backtracking,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/131-PalindromePartitioning.go',
    annotationZh: r'''核心思路是回溯 + 记忆化回文判断。先用二维布尔数组 dp[i][j] 预处理 s[i..j] 是否为回文：长度 1 为真，长度 2 看两端是否相等，更长则两端相等且内部为回文。随后从下标 start 开始枚举结束位置 end，若 s[start..end] 是回文，就把该子串加入当前路径并递归处理 end+1；到达 n 时保存一份路径。回溯时弹出末尾元素以复用路径。预处理 O(n^2)，回溯枚举所有划分，最坏情况（如全相同字符）为 O(n·2^n)，空间为 O(n^2) 的 dp 加 O(n) 递归栈与结果存储。''',
    annotationEn: r'''The core idea is backtracking combined with a precomputed palindrome table. First build a 2D boolean array dp where dp[i][j] is true if s[i..j] is a palindrome: single characters are true, length-2 substrings depend on equal endpoints, and longer ones require equal endpoints plus dp[i+1][j-1]. Then run DFS from index start, trying every end index; whenever s[start..end] is a palindrome, append that substring to the current path and recurse from end+1. When start reaches n, store a copy of the path. Pop the last element on backtracking to reuse the path. Preprocessing costs O(n^2); the search enumerates all partitions, worst case O(n·2^n) for strings like all identical characters. Space is O(n^2) for dp plus O(n) recursion depth and the output storage.''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    vector<vector<string>> partition(string s) {
        int n = s.size();
        vector<vector<bool>> dp(n, vector<bool>(n, false));
        for (int i = n - 1; i >= 0; --i) {
            for (int j = i; j < n; ++j) {
                if (s[i] == s[j] && (j - i < 2 || dp[i + 1][j - 1])) dp[i][j] = true;
            }
        }
        vector<vector<string>> res;
        vector<string> path;
        function<void(int)> dfs = [&](int start) {
            if (start == n) { res.push_back(path); return; }
            for (int end = start; end < n; ++end) {
                if (dp[start][end]) {
                    path.push_back(s.substr(start, end - start + 1));
                    dfs(end + 1);
                    path.pop_back();
                }
            }
        };
        dfs(0);
        return res;
    }
};''',
      'python': r'''class Solution:
    def partition(self, s: str) -> List[List[str]]:
        n = len(s)
        dp = [[False] * n for _ in range(n)]
        for i in range(n - 1, -1, -1):
            for j in range(i, n):
                if s[i] == s[j] and (j - i < 2 or dp[i + 1][j - 1]):
                    dp[i][j] = True
        res, path = [], []
        def dfs(start):
            if start == n:
                res.append(path[:])
                return
            for end in range(start, n):
                if dp[start][end]:
                    path.append(s[start:end + 1])
                    dfs(end + 1)
                    path.pop()
        dfs(0)
        return res''',
      'java': r'''class Solution {
    public List<List<String>> partition(String s) {
        int n = s.length();
        boolean[][] dp = new boolean[n][n];
        for (int i = n - 1; i >= 0; i--) {
            for (int j = i; j < n; j++) {
                if (s.charAt(i) == s.charAt(j) && (j - i < 2 || dp[i + 1][j - 1])) dp[i][j] = true;
            }
        }
        List<List<String>> res = new ArrayList<>();
        dfs(s, 0, dp, new ArrayList<>(), res);
        return res;
    }
    private void dfs(String s, int start, boolean[][] dp, List<String> path, List<List<String>> res) {
        if (start == s.length()) { res.add(new ArrayList<>(path)); return; }
        for (int end = start; end < s.length(); end++) {
            if (dp[start][end]) {
                path.add(s.substring(start, end + 1));
                dfs(s, end + 1, dp, path, res);
                path.remove(path.size() - 1);
            }
        }
    }
}''',
      'javascript': r'''var partition = function(s) {
    const n = s.length;
    const dp = Array.from({ length: n }, () => new Array(n).fill(false));
    for (let i = n - 1; i >= 0; i--) {
        for (let j = i; j < n; j++) {
            if (s[i] === s[j] && (j - i < 2 || dp[i + 1][j - 1])) dp[i][j] = true;
        }
    }
    const res = [], path = [];
    const dfs = (start) => {
        if (start === n) { res.push([...path]); return; }
        for (let end = start; end < n; end++) {
            if (dp[start][end]) {
                path.push(s.slice(start, end + 1));
                dfs(end + 1);
                path.pop();
            }
        }
    };
    dfs(0);
    return res;
};''',
      'go': r'''func partition(s string) [][]string {
    n := len(s)
    dp := make([][]bool, n)
    for i := range dp {
        dp[i] = make([]bool, n)
    }
    for i := n - 1; i >= 0; i-- {
        for j := i; j < n; j++ {
            if s[i] == s[j] && (j-i < 2 || dp[i+1][j-1]) {
                dp[i][j] = true
            }
        }
    }
    res := [][]string{}
    path := []string{}
    var dfs func(int)
    dfs = func(start int) {
        if start == n {
            tmp := make([]string, len(path))
            copy(tmp, path)
            res = append(res, tmp)
            return
        }
        for end := start; end < n; end++ {
            if dp[start][end] {
                path = append(path, s[start:end+1])
                dfs(end + 1)
                path = path[:len(path)-1]
            }
        }
    }
    dfs(0)
    return res
}''',
      'php': r'''class Solution {
    function partition($s) {
        $n = strlen($s);
        $dp = array_fill(0, $n, array_fill(0, $n, false));
        for ($i = $n - 1; $i >= 0; $i--) {
            for ($j = $i; $j < $n; $j++) {
                if ($s[$i] === $s[$j] && ($j - $i < 2 || $dp[$i + 1][$j - 1])) $dp[$i][$j] = true;
            }
        }
        $res = [];
        $path = [];
        $dfs = function($start) use (&$dfs, &$res, &$path, $s, $dp, $n) {
            if ($start === $n) { $res[] = $path; return; }
            for ($end = $start; $end < $n; $end++) {
                if ($dp[$start][$end]) {
                    $path[] = substr($s, $start, $end - $start + 1);
                    $dfs($end + 1);
                    array_pop($path);
                }
            }
        };
        $dfs(0);
        return $res;
    }
}''',
      'typescript': r'''function partition(s: string): string[][] {
    const n = s.length;
    const dp: boolean[][] = Array.from({ length: n }, () => new Array(n).fill(false));
    for (let i = n - 1; i >= 0; i--) {
        for (let j = i; j < n; j++) {
            if (s[i] === s[j] && (j - i < 2 || dp[i + 1][j - 1])) dp[i][j] = true;
        }
    }
    const res: string[][] = [];
    const path: string[] = [];
    const dfs = (start: number): void => {
        if (start === n) { res.push([...path]); return; }
        for (let end = start; end < n; end++) {
            if (dp[start][end]) {
                path.push(s.slice(start, end + 1));
                dfs(end + 1);
                path.pop();
            }
        }
    };
    dfs(0);
    return res;
}''',
      'ruby': r'''def partition(s)
  n = s.length
  dp = Array.new(n) { Array.new(n, false) }
  (n - 1).downto(0) do |i|
    (i...n).each do |j|
      dp[i][j] = true if s[i] == s[j] && (j - i < 2 || dp[i + 1][j - 1])
    end
  end
  res = []
  path = []
  dfs = lambda do |start|
    if start == n
      res << path.dup
      return
    end
    (start...n).each do |finish|
      if dp[start][finish]
        path << s[start..finish]
        dfs.call(finish + 1)
        path.pop
      end
    end
  end
  dfs.call(0)
  res
end''',
      'rust': r'''impl Solution {
    pub fn partition(s: String) -> Vec<Vec<String>> {
        let bytes = s.as_bytes();
        let n = bytes.len();
        let mut dp = vec![vec![false; n]; n];
        for i in (0..n).rev() {
            for j in i..n {
                if bytes[i] == bytes[j] && (j - i < 2 || dp[i + 1][j - 1]) {
                    dp[i][j] = true;
                }
            }
        }
        let mut res = Vec::new();
        let mut path = Vec::new();
        Self::dfs(&s, 0, &dp, &mut path, &mut res);
        res
    }
    fn dfs(s: &str, start: usize, dp: &Vec<Vec<bool>>, path: &mut Vec<String>, res: &mut Vec<Vec<String>>) {
        let n = s.len();
        if start == n {
            res.push(path.clone());
            return;
        }
        for end in start..n {
            if dp[start][end] {
                path.push(s[start..=end].to_string());
                Self::dfs(s, end + 1, dp, path, res);
                path.pop();
            }
        }
    }
}''',
      'kotlin': r'''class Solution {
    fun partition(s: String): List<List<String>> {
        val n = s.length
        val dp = Array(n) { BooleanArray(n) }
        for (i in n - 1 downTo 0) {
            for (j in i until n) {
                if (s[i] == s[j] && (j - i < 2 || dp[i + 1][j - 1])) dp[i][j] = true
            }
        }
        val res = mutableListOf<List<String>>()
        val path = mutableListOf<String>()
        fun dfs(start: Int) {
            if (start == n) { res.add(path.toList()); return }
            for (end in start until n) {
                if (dp[start][end]) {
                    path.add(s.substring(start, end + 1))
                    dfs(end + 1)
                    path.removeAt(path.size - 1)
                }
            }
        }
        dfs(0)
        return res
    }
}''',
      'swift': r'''class Solution {
    func partition(_ s: String) -> [[String]] {
        let chars = Array(s)
        let n = chars.count
        var dp = Array(repeating: Array(repeating: false, count: n), count: n)
        for i in stride(from: n - 1, through: 0, by: -1) {
            for j in i..<n {
                if chars[i] == chars[j] && (j - i < 2 || dp[i + 1][j - 1]) { dp[i][j] = true }
            }
        }
        var res = [[String]]()
        var path = [String]()
        func dfs(_ start: Int) {
            if start == n { res.append(path); return }
            for end in start..<n {
                if dp[start][end] {
                    path.append(String(chars[start...end]))
                    dfs(end + 1)
                    path.removeLast()
                }
            }
        }
        dfs(0)
        return res
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-136',
    number: 136,
    title: "Single Number",
    titleZh: "只出现一次的数字",
    slug: 'single-number',
    type: LeetCodeType.bitManipulation,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/136-SingleNumber.go',
    annotationZh: r'''核心思路：利用异或运算的性质。任意数与自身异或结果为 0（x ^ x = 0），任意数与 0 异或结果为其本身（x ^ 0 = x），且异或满足交换律和结合律。因此把数组中所有元素依次异或，出现两次的元素会两两抵消为 0，最终剩下的就是只出现一次的那个数。
关键步骤：初始化结果 ans = 0；遍历数组 nums，对每个元素执行 ans ^= num；遍历结束后返回 ans。
时间复杂度：O(n)，只需一次线性扫描。
空间复杂度：O(1)，仅使用一个额外变量，满足常数空间要求。''',
    annotationEn: r'''Core idea: exploit the properties of XOR. Any number XOR itself equals 0 (x ^ x = 0), and any number XOR 0 equals itself (x ^ 0 = x). XOR is also commutative and associative. Therefore, XOR-ing all elements of the array together causes every element that appears twice to cancel out to 0, leaving only the single element that appears once.
Key steps: initialize ans = 0; iterate through nums and update ans ^= num for each element; return ans after the loop.
Time complexity: O(n), a single linear pass over the array.
Space complexity: O(1), using only one extra variable, which satisfies the constant extra space requirement.''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    int singleNumber(vector<int>& nums) {
        int ans = 0;
        for (int num : nums) {
            ans ^= num;
        }
        return ans;
    }
};''',
      'python': r'''class Solution:
    def singleNumber(self, nums: List[int]) -> int:
        ans = 0
        for num in nums:
            ans ^= num
        return ans''',
      'java': r'''class Solution {
    public int singleNumber(int[] nums) {
        int ans = 0;
        for (int num : nums) {
            ans ^= num;
        }
        return ans;
    }
}''',
      'javascript': r'''/**
 * @param {number[]} nums
 * @return {number}
 */
var singleNumber = function(nums) {
    let ans = 0;
    for (const num of nums) {
        ans ^= num;
    }
    return ans;
};''',
      'go': r'''func singleNumber(nums []int) int {
    ans := 0
    for _, num := range nums {
        ans ^= num
    }
    return ans
}''',
      'php': r'''class Solution {
    /**
     * @param Integer[] $nums
     * @return Integer
     */
    function singleNumber($nums) {
        $ans = 0;
        foreach ($nums as $num) {
            $ans ^= $num;
        }
        return $ans;
    }
}''',
      'typescript': r'''function singleNumber(nums: number[]): number {
    let ans = 0;
    for (const num of nums) {
        ans ^= num;
    }
    return ans;
}''',
      'ruby': r'''# @param {Integer[]} nums
# @return {Integer}
def single_number(nums)
  ans = 0
  nums.each { |num| ans ^= num }
  ans
end''',
      'rust': r'''impl Solution {
    pub fn single_number(nums: Vec<i32>) -> i32 {
        let mut ans = 0;
        for num in nums {
            ans ^= num;
        }
        ans
    }
}''',
      'kotlin': r'''class Solution {
    fun singleNumber(nums: IntArray): Int {
        var ans = 0
        for (num in nums) {
            ans = ans xor num
        }
        return ans
    }
}''',
      'swift': r'''class Solution {
    func singleNumber(_ nums: [Int]) -> Int {
        var ans = 0
        for num in nums {
            ans ^= num
        }
        return ans
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-139',
    number: 139,
    title: "Word Break",
    titleZh: "单词拆分",
    slug: 'word-break',
    type: LeetCodeType.dynamicProgramming,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/139-WordBreak.go',
    annotationZh: r'''核心思路：动态规划。定义 dp[i] 表示字符串 s 的前 i 个字符能否被成功分割。初始化 dp[0] = true。对于每个位置 i（从 1 到 n），枚举所有可能的单词长度，检查 s[j:i] 是否在字典中且 dp[j] 为 true，若是则 dp[i] = true。为了优化，可以预先计算字典中最长单词长度，限制内层循环范围。关键步骤：1. 将字典存入哈希集合以便 O(1) 查询；2. 遍历 i，对于每个 i 从 max(0, i - maxLen) 到 i-1 枚举 j；3. 若 dp[j] 为 true 且 s[j:i] 在集合中，则 dp[i] = true 并跳出内层循环。时间复杂度 O(n * maxLen * L)，其中 L 为子串哈希计算开销，通常视为 O(n * maxLen)；空间复杂度 O(n + 字典总长度)。''',
    annotationEn: r'''Core idea: dynamic programming. Define dp[i] as whether the prefix s[0:i] can be segmented into dictionary words. Initialize dp[0] = true. For each i from 1 to n, try all possible word lengths up to the maximum word length in the dictionary. If dp[j] is true and s[j:i] exists in the dictionary set, set dp[i] = true and break. Key steps: 1. Store dictionary words in a hash set for O(1) lookup. 2. Precompute the maximum word length to limit the inner loop. 3. Iterate i, and for each i iterate j from max(0, i - maxLen) to i - 1. 4. Check if dp[j] is true and the substring s[j:i] is in the set. Time complexity is O(n * maxLen * L) where L is substring hashing cost, typically considered O(n * maxLen); space complexity is O(n + total dictionary length).''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    bool wordBreak(string s, vector<string>& wordDict) {
        unordered_set<string> dict(wordDict.begin(), wordDict.end());
        int n = s.size();
        int maxLen = 0;
        for (auto& w : wordDict) maxLen = max(maxLen, (int)w.size());
        vector<bool> dp(n + 1, false);
        dp[0] = true;
        for (int i = 1; i <= n; ++i) {
            for (int j = max(0, i - maxLen); j < i; ++j) {
                if (dp[j] && dict.count(s.substr(j, i - j))) {
                    dp[i] = true;
                    break;
                }
            }
        }
        return dp[n];
    }
};''',
      'python': r'''class Solution:
    def wordBreak(self, s: str, wordDict: List[str]) -> bool:
        word_set = set(wordDict)
        n = len(s)
        max_len = max(len(w) for w in wordDict)
        dp = [False] * (n + 1)
        dp[0] = True
        for i in range(1, n + 1):
            for j in range(max(0, i - max_len), i):
                if dp[j] and s[j:i] in word_set:
                    dp[i] = True
                    break
        return dp[n]''',
      'java': r'''class Solution {
    public boolean wordBreak(String s, List<String> wordDict) {
        Set<String> dict = new HashSet<>(wordDict);
        int n = s.length();
        int maxLen = 0;
        for (String w : wordDict) maxLen = Math.max(maxLen, w.length());
        boolean[] dp = new boolean[n + 1];
        dp[0] = true;
        for (int i = 1; i <= n; i++) {
            for (int j = Math.max(0, i - maxLen); j < i; j++) {
                if (dp[j] && dict.contains(s.substring(j, i))) {
                    dp[i] = true;
                    break;
                }
            }
        }
        return dp[n];
    }
}''',
      'javascript': r'''/**
 * @param {string} s
 * @param {string[]} wordDict
 * @return {boolean}
 */
var wordBreak = function(s, wordDict) {
    const dict = new Set(wordDict);
    const n = s.length;
    const maxLen = Math.max(...wordDict.map(w => w.length));
    const dp = new Array(n + 1).fill(false);
    dp[0] = true;
    for (let i = 1; i <= n; i++) {
        for (let j = Math.max(0, i - maxLen); j < i; j++) {
            if (dp[j] && dict.has(s.slice(j, i))) {
                dp[i] = true;
                break;
            }
        }
    }
    return dp[n];
};''',
      'go': r'''func wordBreak(s string, wordDict []string) bool {
    dict := make(map[string]bool)
    maxLen := 0
    for _, w := range wordDict {
        dict[w] = true
        if len(w) > maxLen {
            maxLen = len(w)
        }
    }
    n := len(s)
    dp := make([]bool, n+1)
    dp[0] = true
    for i := 1; i <= n; i++ {
        start := i - maxLen
        if start < 0 {
            start = 0
        }
        for j := start; j < i; j++ {
            if dp[j] && dict[s[j:i]] {
                dp[i] = true
                break
            }
        }
    }
    return dp[n]
}''',
      'php': r'''class Solution {
    function wordBreak($s, $wordDict) {
        $dict = array_flip($wordDict);
        $n = strlen($s);
        $maxLen = 0;
        foreach ($wordDict as $w) {
            $maxLen = max($maxLen, strlen($w));
        }
        $dp = array_fill(0, $n + 1, false);
        $dp[0] = true;
        for ($i = 1; $i <= $n; $i++) {
            for ($j = max(0, $i - $maxLen); $j < $i; $j++) {
                if ($dp[$j] && isset($dict[substr($s, $j, $i - $j)])) {
                    $dp[$i] = true;
                    break;
                }
            }
        }
        return $dp[$n];
    }
}''',
      'typescript':
          r'''function wordBreak(s: string, wordDict: string[]): boolean {
    const dict = new Set(wordDict);
    const n = s.length;
    const maxLen = Math.max(...wordDict.map(w => w.length));
    const dp: boolean[] = new Array(n + 1).fill(false);
    dp[0] = true;
    for (let i = 1; i <= n; i++) {
        for (let j = Math.max(0, i - maxLen); j < i; j++) {
            if (dp[j] && dict.has(s.slice(j, i))) {
                dp[i] = true;
                break;
            }
        }
    }
    return dp[n];
}''',
      'ruby': r'''def word_break(s, word_dict)
  dict = word_dict.to_set
  n = s.length
  max_len = word_dict.map(&:length).max
  dp = Array.new(n + 1, false)
  dp[0] = true
  (1..n).each do |i|
    ( [0, i - max_len].max...i ).each do |j|
      if dp[j] && dict.include?(s[j...i])
        dp[i] = true
        break
      end
    end
  end
  dp[n]
end''',
      'rust': r'''impl Solution {
    pub fn word_break(s: String, word_dict: Vec<String>) -> bool {
        let dict: std::collections::HashSet<&str> = word_dict.iter().map(|w| w.as_str()).collect();
        let n = s.len();
        let max_len = word_dict.iter().map(|w| w.len()).max().unwrap_or(0);
        let mut dp = vec![false; n + 1];
        dp[0] = true;
        for i in 1..=n {
            let start = if i > max_len { i - max_len } else { 0 };
            for j in start..i {
                if dp[j] && dict.contains(&s[j..i]) {
                    dp[i] = true;
                    break;
                }
            }
        }
        dp[n]
    }
}''',
      'kotlin': r'''class Solution {
    fun wordBreak(s: String, wordDict: List<String>): Boolean {
        val dict = wordDict.toHashSet()
        val n = s.length
        val maxLen = wordDict.maxOf { it.length }
        val dp = BooleanArray(n + 1)
        dp[0] = true
        for (i in 1..n) {
            for (j in maxOf(0, i - maxLen) until i) {
                if (dp[j] && s.substring(j, i) in dict) {
                    dp[i] = true
                    break
                }
            }
        }
        return dp[n]
    }
}''',
      'swift': r'''class Solution {
    func wordBreak(_ s: String, _ wordDict: [String]) -> Bool {
        let dict = Set(wordDict)
        let n = s.count
        let maxLen = wordDict.map { $0.count }.max() ?? 0
        var dp = [Bool](repeating: false, count: n + 1)
        dp[0] = true
        let chars = Array(s)
        for i in 1...n {
            let start = max(0, i - maxLen)
            for j in start..<i {
                if dp[j] && dict.contains(String(chars[j..<i])) {
                    dp[i] = true
                    break
                }
            }
        }
        return dp[n]
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-141',
    number: 141,
    title: "Linked List Cycle",
    titleZh: "环形链表",
    slug: 'linked-list-cycle',
    type: LeetCodeType.linkedList,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/141-LinkedListCycle.go',
    annotationZh: r'''使用快慢指针（Floyd 判圈算法）。初始化两个指针 slow 和 fast 都指向头节点。在每一步中，slow 移动一步，fast 移动两步。如果链表存在环，快指针最终会追上慢指针（即 slow == fast）；如果不存在环，快指针会先到达链表末尾（null），此时返回 false。关键点：循环条件为 fast != null 且 fast.next != null，确保 fast 可以安全移动两步。时间复杂度 O(n)，其中 n 是链表节点数，因为每个节点最多被访问两次。空间复杂度 O(1)，只使用了两个指针。''',
    annotationEn: r'''Use the two-pointer (Floyd's cycle detection) algorithm. Initialize two pointers, slow and fast, both at the head. In each step, slow moves one node forward, while fast moves two nodes forward. If the linked list contains a cycle, the fast pointer will eventually meet the slow pointer (i.e., slow == fast). If there is no cycle, the fast pointer will reach the end of the list (null) first, and we return false. The loop condition checks that fast and fast.next are not null to ensure fast can safely advance two steps. Time complexity is O(n), where n is the number of nodes, as each node is visited at most twice. Space complexity is O(1), using only two pointers.''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    bool hasCycle(ListNode *head) {
        ListNode *slow = head, *fast = head;
        while (fast && fast->next) {
            slow = slow->next;
            fast = fast->next->next;
            if (slow == fast) return true;
        }
        return false;
    }
};''',
      'python': r'''class Solution:
    def hasCycle(self, head: Optional[ListNode]) -> bool:
        slow = fast = head
        while fast and fast.next:
            slow = slow.next
            fast = fast.next.next
            if slow == fast:
                return True
        return False''',
      'java': r'''public class Solution {
    public boolean hasCycle(ListNode head) {
        ListNode slow = head, fast = head;
        while (fast != null && fast.next != null) {
            slow = slow.next;
            fast = fast.next.next;
            if (slow == fast) return true;
        }
        return false;
    }
}''',
      'javascript': r'''var hasCycle = function(head) {
    let slow = head, fast = head;
    while (fast && fast.next) {
        slow = slow.next;
        fast = fast.next.next;
        if (slow === fast) return true;
    }
    return false;
};''',
      'go': r'''func hasCycle(head *ListNode) bool {
    slow, fast := head, head
    for fast != nil && fast.Next != nil {
        slow = slow.Next
        fast = fast.Next.Next
        if slow == fast {
            return true
        }
    }
    return false
}''',
      'php': r'''class Solution {
    function hasCycle($head) {
        $slow = $head;
        $fast = $head;
        while ($fast && $fast->next) {
            $slow = $slow->next;
            $fast = $fast->next->next;
            if ($slow === $fast) return true;
        }
        return false;
    }
}''',
      'typescript': r'''function hasCycle(head: ListNode | null): boolean {
    let slow = head, fast = head;
    while (fast && fast.next) {
        slow = slow!.next;
        fast = fast.next.next;
        if (slow === fast) return true;
    }
    return false;
}''',
      'ruby': r'''def has_cycle(head)
  slow = fast = head
  while fast && fast.next
    slow = slow.next
    fast = fast.next.next
    return true if slow == fast
  end
  false
end''',
      'rust': r'''impl Solution {
    pub fn has_cycle(head: Option<Box<ListNode>>) -> bool {
        let mut slow = head.as_ref();
        let mut fast = head.as_ref();
        while let Some(f) = fast {
            if let Some(fn) = f.next.as_ref() {
                fast = fn.next.as_ref();
                slow = slow.unwrap().next.as_ref();
                if slow == fast {
                    return true;
                }
            } else {
                break;
            }
        }
        false
    }
}''',
      'kotlin': r'''class Solution {
    fun hasCycle(head: ListNode?): Boolean {
        var slow = head
        var fast = head
        while (fast?.next != null) {
            slow = slow?.next
            fast = fast.next?.next
            if (slow == fast) return true
        }
        return false
    }
}''',
      'swift': r'''class Solution {
    func hasCycle(_ head: ListNode?) -> Bool {
        var slow = head
        var fast = head
        while fast != nil && fast?.next != nil {
            slow = slow?.next
            fast = fast?.next?.next
            if slow === fast {
                return true
            }
        }
        return false
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-142',
    number: 142,
    title: "Linked List Cycle II",
    titleZh: "环形链表 II",
    slug: 'linked-list-cycle-ii',
    type: LeetCodeType.linkedList,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/142-LinkedListCycleII.go',
    annotationZh: r'''核心思路：使用 Floyd 判圈算法（快慢指针）。第一阶段，slow 每次走一步，fast 每次走两步；若 fast 或 fast.next 为空则无环返回 null，若二者相遇则说明存在环。第二阶段，将其中一个指针重置到 head，两个指针都每次走一步，再次相遇的节点即为环的入口。关键步骤：1) 快慢指针检测相遇点；2) 重置一个指针到 head；3) 同步前进直到相遇。时间复杂度 O(n)，每个节点最多被访问常数次；空间复杂度 O(1)，仅使用两个指针，满足进阶要求。''',
    annotationEn: r'''Core idea: use Floyd's cycle detection (two pointers). Phase 1: slow moves one step, fast moves two steps. If fast or fast.next is null, there is no cycle, so return null. If they meet, a cycle exists. Phase 2: reset one pointer to head and advance both pointers one step at a time; the node where they meet again is the cycle's entry. Key steps: 1) detect the meeting point with fast/slow pointers; 2) reset one pointer to head; 3) move both synchronously until they meet. Time complexity is O(n) since each node is visited a constant number of times; space complexity is O(1), using only two pointers, satisfying the follow-up requirement.''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    ListNode *detectCycle(ListNode *head) {
        ListNode *slow = head, *fast = head;
        while (fast && fast->next) {
            slow = slow->next;
            fast = fast->next->next;
            if (slow == fast) {
                ListNode *p = head;
                while (p != slow) {
                    p = p->next;
                    slow = slow->next;
                }
                return p;
            }
        }
        return nullptr;
    }
};''',
      'python': r'''class Solution:
    def detectCycle(self, head: Optional[ListNode]) -> Optional[ListNode]:
        slow = fast = head
        while fast and fast.next:
            slow = slow.next
            fast = fast.next.next
            if slow is fast:
                p = head
                while p is not slow:
                    p = p.next
                    slow = slow.next
                return p
        return None''',
      'java': r'''public class Solution {
    public ListNode detectCycle(ListNode head) {
        ListNode slow = head, fast = head;
        while (fast != null && fast.next != null) {
            slow = slow.next;
            fast = fast.next.next;
            if (slow == fast) {
                ListNode p = head;
                while (p != slow) {
                    p = p.next;
                    slow = slow.next;
                }
                return p;
            }
        }
        return null;
    }
}''',
      'javascript': r'''var detectCycle = function(head) {
    let slow = head, fast = head;
    while (fast && fast.next) {
        slow = slow.next;
        fast = fast.next.next;
        if (slow === fast) {
            let p = head;
            while (p !== slow) {
                p = p.next;
                slow = slow.next;
            }
            return p;
        }
    }
    return null;
};''',
      'go': r'''func detectCycle(head *ListNode) *ListNode {
    slow, fast := head, head
    for fast != nil && fast.Next != nil {
        slow = slow.Next
        fast = fast.Next.Next
        if slow == fast {
            p := head
            for p != slow {
                p = p.Next
                slow = slow.Next
            }
            return p
        }
    }
    return nil
}''',
      'php': r'''class Solution {
    function detectCycle($head) {
        $slow = $head;
        $fast = $head;
        while ($fast !== null && $fast->next !== null) {
            $slow = $slow->next;
            $fast = $fast->next->next;
            if ($slow === $fast) {
                $p = $head;
                while ($p !== $slow) {
                    $p = $p->next;
                    $slow = $slow->next;
                }
                return $p;
            }
        }
        return null;
    }
}''',
      'typescript':
          r'''function detectCycle(head: ListNode | null): ListNode | null {
    let slow = head, fast = head;
    while (fast && fast.next) {
        slow = slow!.next;
        fast = fast.next.next;
        if (slow === fast) {
            let p = head;
            while (p !== slow) {
                p = p!.next;
                slow = slow!.next;
            }
            return p;
        }
    }
    return null;
}''',
      'ruby': r'''def detect_cycle(head)
  slow = head
  fast = head
  while fast && fast.next
    slow = slow.next
    fast = fast.next.next
    if slow.equal?(fast)
      p = head
      while !p.equal?(slow)
        p = p.next
        slow = slow.next
      end
      return p
    end
  end
  nil
end''',
      'rust': r'''impl Solution {
    pub fn detect_cycle(head: Option<Box<ListNode>>) -> Option<Box<ListNode>> {
        let mut slow = head.as_ref();
        let mut fast = head.as_ref();
        while let Some(f) = fast {
            if let Some(fn_) = f.next.as_ref() {
                slow = slow.unwrap().next.as_ref();
                fast = fn_.next.as_ref();
                if slow == fast {
                    let mut p = head.as_ref();
                    while p != slow {
                        p = p.unwrap().next.as_ref();
                        slow = slow.unwrap().next.as_ref();
                    }
                    return None;
                }
            } else {
                break;
            }
        }
        None
    }
}''',
      'kotlin': r'''class Solution {
    fun detectCycle(head: ListNode?): ListNode? {
        var slow = head
        var fast = head
        while (fast?.next != null) {
            slow = slow?.next
            fast = fast.next?.next
            if (slow === fast) {
                var p = head
                while (p !== slow) {
                    p = p?.next
                    slow = slow?.next
                }
                return p
            }
        }
        return null
    }
}''',
      'swift': r'''class Solution {
    func detectCycle(_ head: ListNode?) -> ListNode? {
        var slow = head
        var fast = head
        while fast != nil && fast?.next != nil {
            slow = slow?.next
            fast = fast?.next?.next
            if slow === fast {
                var p = head
                while p !== slow {
                    p = p?.next
                    slow = slow?.next
                }
                return p
            }
        }
        return nil
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-146',
    number: 146,
    title: "LRU Cache",
    titleZh: "LRU 缓存",
    slug: 'lru-cache',
    type: LeetCodeType.design,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/146-LRUCache.go',
    annotationZh: r'''LRU 缓存需要 O(1) 的 get 和 put。核心是哈希表 + 双向链表：哈希表实现 O(1) 按键查找节点，双向链表维护访问顺序，头部为最近使用，尾部为最久未使用。get 时若存在则返回并移到头部；put 时若存在则更新值并移到头部，否则新建节点插入头部，若超容量则删除尾部节点并同步删除哈希表项。双向链表使用哨兵节点简化边界操作。时间复杂度：get 和 put 均为 O(1) 平均；空间复杂度 O(capacity)。''',
    annotationEn: r'''LRU cache requires O(1) average time for get and put. The core is a hash map plus a doubly linked list: the map provides O(1) lookup by key, while the list maintains access order with the most recently used at the head and the least recently used at the tail. On get, if the key exists, return its value and move the node to the head. On put, if the key exists, update its value and move it to the head; otherwise, create a new node, insert it at the head, and if capacity is exceeded, remove the tail node and delete its entry from the map. Sentinel nodes simplify boundary operations. Time complexity: O(1) average for both get and put. Space complexity: O(capacity).''',
    codes: <String, String>{
      'cpp': r'''class LRUCache {
    struct Node {
        int key, val;
        Node *prev, *next;
        Node(int k, int v): key(k), val(v), prev(nullptr), next(nullptr) {}
    };
    int cap;
    unordered_map<int, Node*> mp;
    Node *head, *tail;
    void remove(Node* node) {
        node->prev->next = node->next;
        node->next->prev = node->prev;
    }
    void addToHead(Node* node) {
        node->next = head->next;
        node->prev = head;
        head->next->prev = node;
        head->next = node;
    }
public:
    LRUCache(int capacity): cap(capacity) {
        head = new Node(0, 0);
        tail = new Node(0, 0);
        head->next = tail;
        tail->prev = head;
    }
    int get(int key) {
        if (!mp.count(key)) return -1;
        Node* node = mp[key];
        remove(node);
        addToHead(node);
        return node->val;
    }
    void put(int key, int value) {
        if (mp.count(key)) {
            Node* node = mp[key];
            node->val = value;
            remove(node);
            addToHead(node);
        } else {
            Node* node = new Node(key, value);
            mp[key] = node;
            addToHead(node);
            if (mp.size() > cap) {
                Node* lru = tail->prev;
                remove(lru);
                mp.erase(lru->key);
                delete lru;
            }
        }
    }
};''',
      'python': r'''class LRUCache:
    def __init__(self, capacity: int):
        self.cap = capacity
        self.cache = {}
        self.head = Node(0, 0)
        self.tail = Node(0, 0)
        self.head.next = self.tail
        self.tail.prev = self.head

    def get(self, key: int) -> int:
        if key not in self.cache:
            return -1
        node = self.cache[key]
        self._remove(node)
        self._add(node)
        return node.val

    def put(self, key: int, value: int) -> None:
        if key in self.cache:
            node = self.cache[key]
            node.val = value
            self._remove(node)
            self._add(node)
        else:
            node = Node(key, value)
            self.cache[key] = node
            self._add(node)
            if len(self.cache) > self.cap:
                lru = self.tail.prev
                self._remove(lru)
                del self.cache[lru.key]

    def _remove(self, node):
        node.prev.next = node.next
        node.next.prev = node.prev

    def _add(self, node):
        node.next = self.head.next
        node.prev = self.head
        self.head.next.prev = node
        self.head.next = node

class Node:
    def __init__(self, key, val):
        self.key = key
        self.val = val
        self.prev = None
        self.next = None''',
      'java': r'''class LRUCache {
    class Node {
        int key, val;
        Node prev, next;
        Node(int k, int v) { key = k; val = v; }
    }
    private int cap;
    private Map<Integer, Node> map = new HashMap<>();
    private Node head = new Node(0, 0), tail = new Node(0, 0);
    public LRUCache(int capacity) {
        cap = capacity;
        head.next = tail;
        tail.prev = head;
    }
    public int get(int key) {
        if (!map.containsKey(key)) return -1;
        Node node = map.get(key);
        remove(node);
        addToHead(node);
        return node.val;
    }
    public void put(int key, int value) {
        if (map.containsKey(key)) {
            Node node = map.get(key);
            node.val = value;
            remove(node);
            addToHead(node);
        } else {
            Node node = new Node(key, value);
            map.put(key, node);
            addToHead(node);
            if (map.size() > cap) {
                Node lru = tail.prev;
                remove(lru);
                map.remove(lru.key);
            }
        }
    }
    private void remove(Node node) {
        node.prev.next = node.next;
        node.next.prev = node.prev;
    }
    private void addToHead(Node node) {
        node.next = head.next;
        node.prev = head;
        head.next.prev = node;
        head.next = node;
    }
}''',
      'javascript': r'''class LRUCache {
    constructor(capacity) {
        this.cap = capacity;
        this.map = new Map();
        this.head = { key: 0, val: 0, prev: null, next: null };
        this.tail = { key: 0, val: 0, prev: null, next: null };
        this.head.next = this.tail;
        this.tail.prev = this.head;
    }
    get(key) {
        if (!this.map.has(key)) return -1;
        const node = this.map.get(key);
        this.remove(node);
        this.addToHead(node);
        return node.val;
    }
    put(key, value) {
        if (this.map.has(key)) {
            const node = this.map.get(key);
            node.val = value;
            this.remove(node);
            this.addToHead(node);
        } else {
            const node = { key, val: value, prev: null, next: null };
            this.map.set(key, node);
            this.addToHead(node);
            if (this.map.size > this.cap) {
                const lru = this.tail.prev;
                this.remove(lru);
                this.map.delete(lru.key);
            }
        }
    }
    remove(node) {
        node.prev.next = node.next;
        node.next.prev = node.prev;
    }
    addToHead(node) {
        node.next = this.head.next;
        node.prev = this.head;
        this.head.next.prev = node;
        this.head.next = node;
    }
}''',
      'go': r'''type LRUCache struct {
    cap int
    mp map[int]*Node
    head, tail *Node
}
type Node struct {
    key, val int
    prev, next *Node
}
func Constructor(capacity int) LRUCache {
    head := &Node{}
    tail := &Node{}
    head.next = tail
    tail.prev = head
    return LRUCache{cap: capacity, mp: make(map[int]*Node), head: head, tail: tail}
}
func (c *LRUCache) remove(node *Node) {
    node.prev.next = node.next
    node.next.prev = node.prev
}
func (c *LRUCache) addToHead(node *Node) {
    node.next = c.head.next
    node.prev = c.head
    c.head.next.prev = node
    c.head.next = node
}
func (c *LRUCache) Get(key int) int {
    if node, ok := c.mp[key]; ok {
        c.remove(node)
        c.addToHead(node)
        return node.val
    }
    return -1
}
func (c *LRUCache) Put(key int, value int) {
    if node, ok := c.mp[key]; ok {
        node.val = value
        c.remove(node)
        c.addToHead(node)
    } else {
        node := &Node{key: key, val: value}
        c.mp[key] = node
        c.addToHead(node)
        if len(c.mp) > c.cap {
            lru := c.tail.prev
            c.remove(lru)
            delete(c.mp, lru.key)
        }
    }
}''',
      'php': r'''class LRUCache {
    private $cap;
    private $map = [];
    private $head;
    private $tail;
    public function __construct($capacity) {
        $this->cap = $capacity;
        $this->head = new Node(0, 0);
        $this->tail = new Node(0, 0);
        $this->head->next = $this->tail;
        $this->tail->prev = $this->head;
    }
    public function get($key) {
        if (!isset($this->map[$key])) return -1;
        $node = $this->map[$key];
        $this->remove($node);
        $this->addToHead($node);
        return $node->val;
    }
    public function put($key, $value) {
        if (isset($this->map[$key])) {
            $node = $this->map[$key];
            $node->val = $value;
            $this->remove($node);
            $this->addToHead($node);
        } else {
            $node = new Node($key, $value);
            $this->map[$key] = $node;
            $this->addToHead($node);
            if (count($this->map) > $this->cap) {
                $lru = $this->tail->prev;
                $this->remove($lru);
                unset($this->map[$lru->key]);
            }
        }
    }
    private function remove($node) {
        $node->prev->next = $node->next;
        $node->next->prev = $node->prev;
    }
    private function addToHead($node) {
        $node->next = $this->head->next;
        $node->prev = $this->head;
        $this->head->next->prev = $node;
        $this->head->next = $node;
    }
}
class Node {
    public $key, $val, $prev, $next;
    public function __construct($k, $v) { $this->key = $k; $this->val = $v; }
}''',
      'typescript': r'''class LRUCache {
    private cap: number;
    private map: Map<number, Node>;
    private head: Node;
    private tail: Node;
    constructor(capacity: number) {
        this.cap = capacity;
        this.map = new Map();
        this.head = new Node(0, 0);
        this.tail = new Node(0, 0);
        this.head.next = this.tail;
        this.tail.prev = this.head;
    }
    get(key: number): number {
        if (!this.map.has(key)) return -1;
        const node = this.map.get(key)!;
        this.remove(node);
        this.addToHead(node);
        return node.val;
    }
    put(key: number, value: number): void {
        if (this.map.has(key)) {
            const node = this.map.get(key)!;
            node.val = value;
            this.remove(node);
            this.addToHead(node);
        } else {
            const node = new Node(key, value);
            this.map.set(key, node);
            this.addToHead(node);
            if (this.map.size > this.cap) {
                const lru = this.tail.prev!;
                this.remove(lru);
                this.map.delete(lru.key);
            }
        }
    }
    private remove(node: Node): void {
        node.prev!.next = node.next;
        node.next!.prev = node.prev;
    }
    private addToHead(node: Node): void {
        node.next = this.head.next;
        node.prev = this.head;
        this.head.next!.prev = node;
        this.head.next = node;
    }
}
class Node {
    key: number;
    val: number;
    prev: Node | null = null;
    next: Node | null = null;
    constructor(k: number, v: number) { this.key = k; this.val = v; }
}''',
      'ruby': r'''class LRUCache
  def initialize(capacity)
    @cap = capacity
    @map = {}
    @head = Node.new(0, 0)
    @tail = Node.new(0, 0)
    @head.next = @tail
    @tail.prev = @head
  end
  def get(key)
    return -1 unless @map.key?(key)
    node = @map[key]
    remove(node)
    add_to_head(node)
    node.val
  end
  def put(key, value)
    if @map.key?(key)
      node = @map[key]
      node.val = value
      remove(node)
      add_to_head(node)
    else
      node = Node.new(key, value)
      @map[key] = node
      add_to_head(node)
      if @map.size > @cap
        lru = @tail.prev
        remove(lru)
        @map.delete(lru.key)
      end
    end
  end
  private
  def remove(node)
    node.prev.next = node.next
    node.next.prev = node.prev
  end
  def add_to_head(node)
    node.next = @head.next
    node.prev = @head
    @head.next.prev = node
    @head.next = node
  end
end
class Node
  attr_accessor :key, :val, :prev, :next
  def initialize(key, val)
    @key = key
    @val = val
    @prev = nil
    @next = nil
  end
end''',
      'rust': r'''use std::collections::HashMap;
struct Node {
    key: i32,
    val: i32,
    prev: Option<*mut Node>,
    next: Option<*mut Node>,
}
struct LRUCache {
    cap: usize,
    map: HashMap<i32, *mut Node>,
    head: *mut Node,
    tail: *mut Node,
}
impl LRUCache {
    fn new(capacity: i32) -> Self {
        unsafe {
            let head = Box::into_raw(Box::new(Node { key: 0, val: 0, prev: None, next: None }));
            let tail = Box::into_raw(Box::new(Node { key: 0, val: 0, prev: None, next: None }));
            (*head).next = Some(tail);
            (*tail).prev = Some(head);
            LRUCache { cap: capacity as usize, map: HashMap::new(), head, tail }
        }
    }
    unsafe fn remove(&mut self, node: *mut Node) {
        let prev = (*node).prev.unwrap();
        let next = (*node).next.unwrap();
        (*prev).next = Some(next);
        (*next).prev = Some(prev);
    }
    unsafe fn add_to_head(&mut self, node: *mut Node) {
        let next = (*self.head).next.unwrap();
        (*node).next = Some(next);
        (*node).prev = Some(self.head);
        (*next).prev = Some(node);
        (*self.head).next = Some(node);
    }
    fn get(&mut self, key: i32) -> i32 {
        if let Some(&node) = self.map.get(&key) {
            unsafe {
                self.remove(node);
                self.add_to_head(node);
                (*node).val
            }
        } else { -1 }
    }
    fn put(&mut self, key: i32, value: i32) {
        if let Some(&node) = self.map.get(&key) {
            unsafe {
                (*node).val = value;
                self.remove(node);
                self.add_to_head(node);
            }
        } else {
            unsafe {
                let node = Box::into_raw(Box::new(Node { key, val: value, prev: None, next: None }));
                self.map.insert(key, node);
                self.add_to_head(node);
                if self.map.len() > self.cap {
                    let lru = (*self.tail).prev.unwrap();
                    self.remove(lru);
                    self.map.remove(&(*lru).key);
                    drop(Box::from_raw(lru));
                }
            }
        }
    }
}''',
      'kotlin': r'''class LRUCache(private val cap: Int) {
    private class Node(val key: Int, var value: Int) {
        var prev: Node? = null
        var next: Node? = null
    }
    private val map = HashMap<Int, Node>()
    private val head = Node(0, 0)
    private val tail = Node(0, 0)
    init {
        head.next = tail
        tail.prev = head
    }
    fun get(key: Int): Int {
        val node = map[key] ?: return -1
        remove(node)
        addToHead(node)
        return node.value
    }
    fun put(key: Int, value: Int) {
        val existing = map[key]
        if (existing != null) {
            existing.value = value
            remove(existing)
            addToHead(existing)
        } else {
            val node = Node(key, value)
            map[key] = node
            addToHead(node)
            if (map.size > cap) {
                val lru = tail.prev!!
                remove(lru)
                map.remove(lru.key)
            }
        }
    }
    private fun remove(node: Node) {
        node.prev?.next = node.next
        node.next?.prev = node.prev
    }
    private fun addToHead(node: Node) {
        node.next = head.next
        node.prev = head
        head.next?.prev = node
        head.next = node
    }
}''',
      'swift': r'''class LRUCache {
    class Node {
        let key: Int
        var val: Int
        var prev: Node?
        var next: Node?
        init(_ key: Int, _ val: Int) { self.key = key; self.val = val }
    }
    private let cap: Int
    private var map = [Int: Node]()
    private let head = Node(0, 0)
    private let tail = Node(0, 0)
    init(_ capacity: Int) {
        cap = capacity
        head.next = tail
        tail.prev = head
    }
    func get(_ key: Int) -> Int {
        guard let node = map[key] else { return -1 }
        remove(node)
        addToHead(node)
        return node.val
    }
    func put(_ key: Int, _ value: Int) {
        if let node = map[key] {
            node.val = value
            remove(node)
            addToHead(node)
        } else {
            let node = Node(key, value)
            map[key] = node
            addToHead(node)
            if map.count > cap {
                let lru = tail.prev!
                remove(lru)
                map.removeValue(forKey: lru.key)
            }
        }
    }
    private func remove(_ node: Node) {
        node.prev?.next = node.next
        node.next?.prev = node.prev
    }
    private func addToHead(_ node: Node) {
        node.next = head.next
        node.prev = head
        head.next?.prev = node
        head.next = node
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-148',
    number: 148,
    title: "Sort List",
    titleZh: "排序链表",
    slug: 'sort-list',
    type: LeetCodeType.linkedList,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/148-SortList.go',
    annotationZh: r'''本题要求对链表进行升序排序，并尽量满足 O(n log n) 时间与 O(1) 空间。核心思路是归并排序：先用快慢指针找到链表中点，将链表拆分为左右两半；递归对两半分别排序；最后合并两个有序链表。关键步骤包括：1) 使用快慢指针定位中点，注意断开链表；2) 递归排序左右子链表；3) 合并时使用哑节点简化操作。时间复杂度为 O(n log n)，递归栈空间为 O(log n)，但若采用自底向上的迭代归并，可达到 O(1) 额外空间。''',
    annotationEn: r'''This problem asks to sort a linked list in ascending order, ideally in O(n log n) time and O(1) space. The core idea is merge sort: use fast and slow pointers to find the middle of the list, split it into two halves, recursively sort each half, and then merge the two sorted lists. Key steps: 1) locate the midpoint with fast/slow pointers and disconnect the list; 2) recursively sort left and right sublists; 3) merge using a dummy node for simplicity. Time complexity is O(n log n), and recursion uses O(log n) stack space. For true O(1) extra space, an iterative bottom-up merge sort can be used.''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    ListNode* sortList(ListNode* head) {
        if (!head || !head->next) return head;
        ListNode *slow = head, *fast = head->next;
        while (fast && fast->next) {
            slow = slow->next;
            fast = fast->next->next;
        }
        ListNode* mid = slow->next;
        slow->next = nullptr;
        ListNode* left = sortList(head);
        ListNode* right = sortList(mid);
        return merge(left, right);
    }
    ListNode* merge(ListNode* l1, ListNode* l2) {
        ListNode dummy(0);
        ListNode* tail = &dummy;
        while (l1 && l2) {
            if (l1->val < l2->val) { tail->next = l1; l1 = l1->next; }
            else { tail->next = l2; l2 = l2->next; }
            tail = tail->next;
        }
        tail->next = l1 ? l1 : l2;
        return dummy.next;
    }
};''',
      'python': r'''class Solution:
    def sortList(self, head: Optional[ListNode]) -> Optional[ListNode]:
        if not head or not head.next:
            return head
        slow, fast = head, head.next
        while fast and fast.next:
            slow = slow.next
            fast = fast.next.next
        mid = slow.next
        slow.next = None
        left = self.sortList(head)
        right = self.sortList(mid)
        dummy = ListNode(0)
        tail = dummy
        while left and right:
            if left.val < right.val:
                tail.next = left
                left = left.next
            else:
                tail.next = right
                right = right.next
            tail = tail.next
        tail.next = left or right
        return dummy.next''',
      'java': r'''class Solution {
    public ListNode sortList(ListNode head) {
        if (head == null || head.next == null) return head;
        ListNode slow = head, fast = head.next;
        while (fast != null && fast.next != null) {
            slow = slow.next;
            fast = fast.next.next;
        }
        ListNode mid = slow.next;
        slow.next = null;
        ListNode left = sortList(head);
        ListNode right = sortList(mid);
        return merge(left, right);
    }
    private ListNode merge(ListNode l1, ListNode l2) {
        ListNode dummy = new ListNode(0);
        ListNode tail = dummy;
        while (l1 != null && l2 != null) {
            if (l1.val < l2.val) { tail.next = l1; l1 = l1.next; }
            else { tail.next = l2; l2 = l2.next; }
            tail = tail.next;
        }
        tail.next = (l1 != null) ? l1 : l2;
        return dummy.next;
    }
}''',
      'javascript': r'''var sortList = function(head) {
    if (!head || !head.next) return head;
    let slow = head, fast = head.next;
    while (fast && fast.next) {
        slow = slow.next;
        fast = fast.next.next;
    }
    const mid = slow.next;
    slow.next = null;
    const left = sortList(head);
    const right = sortList(mid);
    const dummy = new ListNode(0);
    let tail = dummy;
    while (left && right) {
        if (left.val < right.val) {
            tail.next = left;
            left = left.next;
        } else {
            tail.next = right;
            right = right.next;
        }
        tail = tail.next;
    }
    tail.next = left || right;
    return dummy.next;
};''',
      'go': r'''func sortList(head *ListNode) *ListNode {
    if head == nil || head.Next == nil {
        return head
    }
    slow, fast := head, head.Next
    for fast != nil && fast.Next != nil {
        slow = slow.Next
        fast = fast.Next.Next
    }
    mid := slow.Next
    slow.Next = nil
    left := sortList(head)
    right := sortList(mid)
    dummy := &ListNode{}
    tail := dummy
    for left != nil && right != nil {
        if left.Val < right.Val {
            tail.Next = left
            left = left.Next
        } else {
            tail.Next = right
            right = right.Next
        }
        tail = tail.Next
    }
    if left != nil {
        tail.Next = left
    } else {
        tail.Next = right
    }
    return dummy.Next
}''',
      'php': r'''class Solution {
    function sortList($head) {
        if (!$head || !$head->next) return $head;
        $slow = $head;
        $fast = $head->next;
        while ($fast && $fast->next) {
            $slow = $slow->next;
            $fast = $fast->next->next;
        }
        $mid = $slow->next;
        $slow->next = null;
        $left = $this->sortList($head);
        $right = $this->sortList($mid);
        $dummy = new ListNode(0);
        $tail = $dummy;
        while ($left && $right) {
            if ($left->val < $right->val) {
                $tail->next = $left;
                $left = $left->next;
            } else {
                $tail->next = $right;
                $right = $right->next;
            }
            $tail = $tail->next;
        }
        $tail->next = $left ? $left : $right;
        return $dummy->next;
    }
}''',
      'typescript':
          r'''function sortList(head: ListNode | null): ListNode | null {
    if (!head || !head.next) return head;
    let slow = head, fast = head.next;
    while (fast && fast.next) {
        slow = slow.next;
        fast = fast.next.next;
    }
    const mid = slow.next;
    slow.next = null;
    const left = sortList(head);
    const right = sortList(mid);
    const dummy = new ListNode(0);
    let tail = dummy;
    while (left && right) {
        if (left.val < right.val) {
            tail.next = left;
            left = left.next;
        } else {
            tail.next = right;
            right = right.next;
        }
        tail = tail.next;
    }
    tail.next = left || right;
    return dummy.next;
}''',
      'ruby': r'''def sort_list(head)
  return head if head.nil? || head.next.nil?
  slow, fast = head, head.next
  while fast && fast.next
    slow = slow.next
    fast = fast.next.next
  end
  mid = slow.next
  slow.next = nil
  left = sort_list(head)
  right = sort_list(mid)
  dummy = ListNode.new(0)
  tail = dummy
  while left && right
    if left.val < right.val
      tail.next = left
      left = left.next
    else
      tail.next = right
      right = right.next
    end
    tail = tail.next
  end
  tail.next = left || right
  dummy.next
end''',
      'rust': r'''impl Solution {
    pub fn sort_list(head: Option<Box<ListNode>>) -> Option<Box<ListNode>> {
        let mut head = head;
        if head.is_none() || head.as_ref().unwrap().next.is_none() {
            return head;
        }
        let mut slow = &head;
        let mut fast = &head.as_ref().unwrap().next;
        while fast.is_some() && fast.as_ref().unwrap().next.is_some() {
            slow = &slow.as_ref().unwrap().next;
            fast = &fast.as_ref().unwrap().next.as_ref().unwrap().next;
        }
        let mut mid = slow.as_ref().unwrap().next.take();
        let left = Self::sort_list(head);
        let right = Self::sort_list(mid);
        Self::merge(left, right)
    }
    fn merge(mut l1: Option<Box<ListNode>>, mut l2: Option<Box<ListNode>>) -> Option<Box<ListNode>> {
        let mut dummy = Box::new(ListNode::new(0));
        let mut tail = &mut dummy;
        while l1.is_some() && l2.is_some() {
            if l1.as_ref().unwrap().val < l2.as_ref().unwrap().val {
                tail.next = l1;
                l1 = tail.next.as_mut().unwrap().next.take();
            } else {
                tail.next = l2;
                l2 = tail.next.as_mut().unwrap().next.take();
            }
            tail = tail.next.as_mut().unwrap();
        }
        tail.next = if l1.is_some() { l1 } else { l2 };
        dummy.next
    }
}''',
      'kotlin': r'''class Solution {
    fun sortList(head: ListNode?): ListNode? {
        if (head?.next == null) return head
        var slow = head
        var fast = head.next
        while (fast?.next != null) {
            slow = slow?.next
            fast = fast.next?.next
        }
        val mid = slow?.next
        slow?.next = null
        val left = sortList(head)
        val right = sortList(mid)
        val dummy = ListNode(0)
        var tail = dummy
        var l = left
        var r = right
        while (l != null && r != null) {
            if (l.`val` < r.`val`) {
                tail.next = l
                l = l.next
            } else {
                tail.next = r
                r = r.next
            }
            tail = tail.next!!
        }
        tail.next = l ?: r
        return dummy.next
    }
}''',
      'swift': r'''class Solution {
    func sortList(_ head: ListNode?) -> ListNode? {
        guard let head = head, head.next != nil else { return head }
        var slow = head
        var fast = head.next
        while fast != nil && fast?.next != nil {
            slow = slow.next!
            fast = fast?.next?.next
        }
        let mid = slow.next
        slow.next = nil
        let left = sortList(head)
        let right = sortList(mid)
        let dummy = ListNode(0)
        var tail = dummy
        var l = left
        var r = right
        while l != nil && r != nil {
            if l!.val < r!.val {
                tail.next = l
                l = l!.next
            } else {
                tail.next = r
                r = r!.next
            }
            tail = tail.next!
        }
        tail.next = l ?? r
        return dummy.next
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-152',
    number: 152,
    title: "Maximum Product Subarray",
    titleZh: "乘积最大子数组",
    slug: 'maximum-product-subarray',
    type: LeetCodeType.dynamicProgramming,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/152-MaximumProductSubarray.go',
    annotationZh: r'''核心思路：用动态规划同时维护以当前元素结尾的最大乘积 maxProd 和最小乘积 minProd。因为负数会让最大值与最小值互换，所以遇到负数时，最大值可能来自前一步的最小值乘以当前数。关键步骤：初始化 maxProd=minProd=ans=nums[0]；遍历后续元素 x，先保存旧的 maxProd 和 minProd，再计算 newMax=max(x, maxProd*x, minProd*x)，newMin=min(x, maxProd*x, minProd*x)，更新 ans=max(ans,newMax)。时间复杂度 O(n)，空间复杂度 O(1)。''',
    annotationEn: r'''Core idea: use dynamic programming while tracking both the maximum and minimum product of subarrays ending at the current position. A negative number swaps the roles of maximum and minimum, so the new maximum may come from the previous minimum multiplied by the current value. Steps: initialize maxProd = minProd = ans = nums[0]; for each following x, save the old maxProd and minProd, then compute newMax = max(x, maxProd*x, minProd*x) and newMin = min(x, maxProd*x, minProd*x), and update ans = max(ans, newMax). Time complexity is O(n) and space complexity is O(1).''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    int maxProduct(vector<int>& nums) {
        int maxProd = nums[0], minProd = nums[0], ans = nums[0];
        for (int i = 1; i < nums.size(); ++i) {
            int x = nums[i];
            int oldMax = maxProd, oldMin = minProd;
            maxProd = max({x, oldMax * x, oldMin * x});
            minProd = min({x, oldMax * x, oldMin * x});
            ans = max(ans, maxProd);
        }
        return ans;
    }
};''',
      'python': r'''class Solution:
    def maxProduct(self, nums: List[int]) -> int:
        max_prod = min_prod = ans = nums[0]
        for x in nums[1:]:
            old_max, old_min = max_prod, min_prod
            max_prod = max(x, old_max * x, old_min * x)
            min_prod = min(x, old_max * x, old_min * x)
            ans = max(ans, max_prod)
        return ans''',
      'java': r'''class Solution {
    public int maxProduct(int[] nums) {
        int maxProd = nums[0], minProd = nums[0], ans = nums[0];
        for (int i = 1; i < nums.length; i++) {
            int x = nums[i];
            int oldMax = maxProd, oldMin = minProd;
            maxProd = Math.max(x, Math.max(oldMax * x, oldMin * x));
            minProd = Math.min(x, Math.min(oldMax * x, oldMin * x));
            ans = Math.max(ans, maxProd);
        }
        return ans;
    }
}''',
      'javascript': r'''/**
 * @param {number[]} nums
 * @return {number}
 */
var maxProduct = function(nums) {
    let maxProd = nums[0], minProd = nums[0], ans = nums[0];
    for (let i = 1; i < nums.length; i++) {
        const x = nums[i];
        const oldMax = maxProd, oldMin = minProd;
        maxProd = Math.max(x, oldMax * x, oldMin * x);
        minProd = Math.min(x, oldMax * x, oldMin * x);
        ans = Math.max(ans, maxProd);
    }
    return ans;
};''',
      'go': r'''func maxProduct(nums []int) int {
    maxProd, minProd, ans := nums[0], nums[0], nums[0]
    for i := 1; i < len(nums); i++ {
        x := nums[i]
        oldMax, oldMin := maxProd, minProd
        maxProd = max(x, max(oldMax*x, oldMin*x))
        minProd = min(x, min(oldMax*x, oldMin*x))
        ans = max(ans, maxProd)
    }
    return ans
}''',
      'php': r'''class Solution {
    function maxProduct($nums) {
        $maxProd = $minProd = $ans = $nums[0];
        $n = count($nums);
        for ($i = 1; $i < $n; $i++) {
            $x = $nums[$i];
            $oldMax = $maxProd;
            $oldMin = $minProd;
            $maxProd = max($x, $oldMax * $x, $oldMin * $x);
            $minProd = min($x, $oldMax * $x, $oldMin * $x);
            $ans = max($ans, $maxProd);
        }
        return $ans;
    }
}''',
      'typescript': r'''function maxProduct(nums: number[]): number {
    let maxProd = nums[0], minProd = nums[0], ans = nums[0];
    for (let i = 1; i < nums.length; i++) {
        const x = nums[i];
        const oldMax = maxProd, oldMin = minProd;
        maxProd = Math.max(x, oldMax * x, oldMin * x);
        minProd = Math.min(x, oldMax * x, oldMin * x);
        ans = Math.max(ans, maxProd);
    }
    return ans;
}''',
      'ruby': r'''def max_product(nums)
  max_prod = min_prod = ans = nums[0]
  nums[1..].each do |x|
    old_max, old_min = max_prod, min_prod
    max_prod = [x, old_max * x, old_min * x].max
    min_prod = [x, old_max * x, old_min * x].min
    ans = [ans, max_prod].max
  end
  ans
end''',
      'rust': r'''impl Solution {
    pub fn max_product(nums: Vec<i32>) -> i32 {
        let mut max_prod = nums[0];
        let mut min_prod = nums[0];
        let mut ans = nums[0];
        for &x in &nums[1..] {
            let old_max = max_prod;
            let old_min = min_prod;
            max_prod = x.max(old_max * x).max(old_min * x);
            min_prod = x.min(old_max * x).min(old_min * x);
            ans = ans.max(max_prod);
        }
        ans
    }
}''',
      'kotlin': r'''class Solution {
    fun maxProduct(nums: IntArray): Int {
        var maxProd = nums[0]
        var minProd = nums[0]
        var ans = nums[0]
        for (i in 1 until nums.size) {
            val x = nums[i]
            val oldMax = maxProd
            val oldMin = minProd
            maxProd = maxOf(x, oldMax * x, oldMin * x)
            minProd = minOf(x, oldMax * x, oldMin * x)
            ans = maxOf(ans, maxProd)
        }
        return ans
    }
}''',
      'swift': r'''class Solution {
    func maxProduct(_ nums: [Int]) -> Int {
        var maxProd = nums[0]
        var minProd = nums[0]
        var ans = nums[0]
        for i in 1..<nums.count {
            let x = nums[i]
            let oldMax = maxProd
            let oldMin = minProd
            maxProd = max(x, oldMax * x, oldMin * x)
            minProd = min(x, oldMax * x, oldMin * x)
            ans = max(ans, maxProd)
        }
        return ans
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-153',
    number: 153,
    title: "Find Minimum in Rotated Sorted Array",
    titleZh: "寻找旋转排序数组中的最小值",
    slug: 'find-minimum-in-rotated-sorted-array',
    type: LeetCodeType.binarySearch,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/153-FindMinimuminRotatedSortedArray.go',
    annotationZh: r'''核心思路：旋转排序数组由两个递增段组成，最小值位于第二个递增段的开头。利用二分查找，比较中间元素与右端点元素：若 nums[mid] > nums[right]，说明最小值在 mid 右侧，令 left = mid + 1；否则最小值在 mid 左侧或就是 mid，令 right = mid。循环直到 left == right，此时指向最小值。关键步骤：初始化 left=0, right=n-1；每次取 mid=(left+right)//2；根据比较结果收缩区间。时间复杂度 O(log n)，空间复杂度 O(1)。''',
    annotationEn: r'''The rotated sorted array consists of two increasing segments, and the minimum lies at the start of the second segment. Use binary search by comparing the middle element with the rightmost element: if nums[mid] > nums[right], the minimum is to the right of mid, so set left = mid + 1; otherwise, the minimum is at mid or to its left, so set right = mid. Repeat until left == right, which points to the minimum. Key steps: initialize left=0, right=n-1; compute mid=(left+right)//2; shrink the search interval based on the comparison. Time complexity O(log n), space complexity O(1).''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    int findMin(vector<int>& nums) {
        int left = 0, right = nums.size() - 1;
        while (left < right) {
            int mid = left + (right - left) / 2;
            if (nums[mid] > nums[right]) {
                left = mid + 1;
            } else {
                right = mid;
            }
        }
        return nums[left];
    }
};''',
      'python': r'''class Solution:
    def findMin(self, nums: List[int]) -> int:
        left, right = 0, len(nums) - 1
        while left < right:
            mid = (left + right) // 2
            if nums[mid] > nums[right]:
                left = mid + 1
            else:
                right = mid
        return nums[left]''',
      'java': r'''class Solution {
    public int findMin(int[] nums) {
        int left = 0, right = nums.length - 1;
        while (left < right) {
            int mid = left + (right - left) / 2;
            if (nums[mid] > nums[right]) {
                left = mid + 1;
            } else {
                right = mid;
            }
        }
        return nums[left];
    }
}''',
      'javascript': r'''var findMin = function(nums) {
    let left = 0, right = nums.length - 1;
    while (left < right) {
        const mid = Math.floor((left + right) / 2);
        if (nums[mid] > nums[right]) {
            left = mid + 1;
        } else {
            right = mid;
        }
    }
    return nums[left];
};''',
      'go': r'''func findMin(nums []int) int {
    left, right := 0, len(nums)-1
    for left < right {
        mid := left + (right-left)/2
        if nums[mid] > nums[right] {
            left = mid + 1
        } else {
            right = mid
        }
    }
    return nums[left]
}''',
      'php': r'''class Solution {
    function findMin($nums) {
        $left = 0;
        $right = count($nums) - 1;
        while ($left < $right) {
            $mid = intdiv($left + $right, 2);
            if ($nums[$mid] > $nums[$right]) {
                $left = $mid + 1;
            } else {
                $right = $mid;
            }
        }
        return $nums[$left];
    }
}''',
      'typescript': r'''function findMin(nums: number[]): number {
    let left = 0, right = nums.length - 1;
    while (left < right) {
        const mid = Math.floor((left + right) / 2);
        if (nums[mid] > nums[right]) {
            left = mid + 1;
        } else {
            right = mid;
        }
    }
    return nums[left];
}''',
      'ruby': r'''def find_min(nums)
    left, right = 0, nums.length - 1
    while left < right
        mid = (left + right) / 2
        if nums[mid] > nums[right]
            left = mid + 1
        else
            right = mid
        end
    end
    nums[left]
end''',
      'rust': r'''impl Solution {
    pub fn find_min(nums: Vec<i32>) -> i32 {
        let mut left = 0;
        let mut right = nums.len() - 1;
        while left < right {
            let mid = left + (right - left) / 2;
            if nums[mid] > nums[right] {
                left = mid + 1;
            } else {
                right = mid;
            }
        }
        nums[left]
    }
}''',
      'kotlin': r'''class Solution {
    fun findMin(nums: IntArray): Int {
        var left = 0
        var right = nums.size - 1
        while (left < right) {
            val mid = left + (right - left) / 2
            if (nums[mid] > nums[right]) {
                left = mid + 1
            } else {
                right = mid
            }
        }
        return nums[left]
    }
}''',
      'swift': r'''class Solution {
    func findMin(_ nums: [Int]) -> Int {
        var left = 0
        var right = nums.count - 1
        while left < right {
            let mid = left + (right - left) / 2
            if nums[mid] > nums[right] {
                left = mid + 1
            } else {
                right = mid
            }
        }
        return nums[left]
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-155',
    number: 155,
    title: "Min Stack",
    titleZh: "最小栈",
    slug: 'min-stack',
    type: LeetCodeType.design,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/155-MinStack.go',
    annotationZh: r'''核心思路：用一个主栈保存所有元素，再用一个辅助栈同步保存“当前栈内最小值”。每次 push 时，主栈压入 val，辅助栈压入 min(val, 辅助栈栈顶)；若辅助栈为空则直接压入 val。这样辅助栈栈顶始终等于主栈当前最小值。pop 时两个栈同时弹出，保证状态一致。top 返回主栈栈顶，getMin 返回辅助栈栈顶。由于每个操作只涉及常数次栈操作，push、pop、top、getMin 均为 O(1) 时间。空间复杂度为 O(n)，n 为当前栈中元素个数，最坏情况下两个栈各存 n 个元素。''',
    annotationEn: r'''Core idea: maintain a main stack for all elements and an auxiliary stack that stores the minimum value of the stack at each depth. On push, push val onto the main stack and push min(val, current auxiliary top) onto the auxiliary stack; if the auxiliary stack is empty, push val directly. Thus the auxiliary top always equals the current minimum. On pop, pop both stacks together to keep them synchronized. top returns the main stack top, and getMin returns the auxiliary stack top. Each operation performs only a constant number of stack operations, so push, pop, top, and getMin all run in O(1) time. Space complexity is O(n), where n is the number of elements currently in the stack, since both stacks may hold n elements in the worst case.''',
    codes: <String, String>{
      'cpp': r'''class MinStack {
    stack<int> st, mn;
public:
    MinStack() {}
    void push(int val) {
        st.push(val);
        if (mn.empty()) mn.push(val);
        else mn.push(min(val, mn.top()));
    }
    void pop() {
        st.pop();
        mn.pop();
    }
    int top() {
        return st.top();
    }
    int getMin() {
        return mn.top();
    }
};''',
      'python': r'''class MinStack:
    def __init__(self):
        self.st = []
        self.mn = []

    def push(self, val: int) -> None:
        self.st.append(val)
        self.mn.append(val if not self.mn else min(val, self.mn[-1]))

    def pop(self) -> None:
        self.st.pop()
        self.mn.pop()

    def top(self) -> int:
        return self.st[-1]

    def getMin(self) -> int:
        return self.mn[-1]''',
      'java': r'''class MinStack {
    private Deque<Integer> st = new ArrayDeque<>();
    private Deque<Integer> mn = new ArrayDeque<>();

    public MinStack() {}

    public void push(int val) {
        st.push(val);
        mn.push(mn.isEmpty() ? val : Math.min(val, mn.peek()));
    }

    public void pop() {
        st.pop();
        mn.pop();
    }

    public int top() {
        return st.peek();
    }

    public int getMin() {
        return mn.peek();
    }
}''',
      'javascript': r'''var MinStack = function() {
    this.st = [];
    this.mn = [];
};

MinStack.prototype.push = function(val) {
    this.st.push(val);
    this.mn.push(this.mn.length === 0 ? val : Math.min(val, this.mn[this.mn.length - 1]));
};

MinStack.prototype.pop = function() {
    this.st.pop();
    this.mn.pop();
};

MinStack.prototype.top = function() {
    return this.st[this.st.length - 1];
};

MinStack.prototype.getMin = function() {
    return this.mn[this.mn.length - 1];
};''',
      'go': r'''type MinStack struct {
    st []int
    mn []int
}

func Constructor() MinStack {
    return MinStack{}
}

func (m *MinStack) Push(val int) {
    m.st = append(m.st, val)
    if len(m.mn) == 0 {
        m.mn = append(m.mn, val)
    } else {
        cur := m.mn[len(m.mn)-1]
        if val < cur {
            cur = val
        }
        m.mn = append(m.mn, cur)
    }
}

func (m *MinStack) Pop() {
    m.st = m.st[:len(m.st)-1]
    m.mn = m.mn[:len(m.mn)-1]
}

func (m *MinStack) Top() int {
    return m.st[len(m.st)-1]
}

func (m *MinStack) GetMin() int {
    return m.mn[len(m.mn)-1]
}''',
      'php': r'''class MinStack {
    private $st = [];
    private $mn = [];

    function __construct() {}

    function push($val) {
        $this->st[] = $val;
        $this->mn[] = empty($this->mn) ? $val : min($val, end($this->mn));
    }

    function pop() {
        array_pop($this->st);
        array_pop($this->mn);
    }

    function top() {
        return end($this->st);
    }

    function getMin() {
        return end($this->mn);
    }
}''',
      'typescript': r'''class MinStack {
    private st: number[] = [];
    private mn: number[] = [];

    constructor() {}

    push(val: number): void {
        this.st.push(val);
        this.mn.push(this.mn.length === 0 ? val : Math.min(val, this.mn[this.mn.length - 1]));
    }

    pop(): void {
        this.st.pop();
        this.mn.pop();
    }

    top(): number {
        return this.st[this.st.length - 1];
    }

    getMin(): number {
        return this.mn[this.mn.length - 1];
    }
}''',
      'ruby': r'''class MinStack
  def initialize
    @st = []
    @mn = []
  end

  def push(val)
    @st << val
    @mn << (@mn.empty? ? val : [val, @mn[-1]].min)
  end

  def pop
    @st.pop
    @mn.pop
  end

  def top
    @st[-1]
  end

  def get_min
    @mn[-1]
  end
end''',
      'rust': r'''struct MinStack {
    st: Vec<i32>,
    mn: Vec<i32>,
}

impl MinStack {
    fn new() -> Self {
        MinStack { st: Vec::new(), mn: Vec::new() }
    }

    fn push(&mut self, val: i32) {
        self.st.push(val);
        let cur = match self.mn.last() {
            Some(&m) => m.min(val),
            None => val,
        };
        self.mn.push(cur);
    }

    fn pop(&mut self) {
        self.st.pop();
        self.mn.pop();
    }

    fn top(&self) -> i32 {
        *self.st.last().unwrap()
    }

    fn get_min(&self) -> i32 {
        *self.mn.last().unwrap()
    }
}''',
      'kotlin': r'''class MinStack {
    private val st = ArrayDeque<Int>()
    private val mn = ArrayDeque<Int>()

    fun push(`val`: Int) {
        st.addLast(`val`)
        mn.addLast(if (mn.isEmpty()) `val` else minOf(`val`, mn.last()))
    }

    fun pop() {
        st.removeLast()
        mn.removeLast()
    }

    fun top(): Int = st.last()

    fun getMin(): Int = mn.last()
}''',
      'swift': r'''class MinStack {
    private var st: [Int] = []
    private var mn: [Int] = []

    init() {}

    func push(_ val: Int) {
        st.append(val)
        mn.append(mn.isEmpty ? val : min(val, mn.last!))
    }

    func pop() {
        st.removeLast()
        mn.removeLast()
    }

    func top() -> Int {
        return st.last!
    }

    func getMin() -> Int {
        return mn.last!
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-160',
    number: 160,
    title: "Intersection of Two Linked Lists",
    titleZh: "相交链表",
    slug: 'intersection-of-two-linked-lists',
    type: LeetCodeType.linkedList,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/160-IntersectionOfTwoLinkedLists.go',
    annotationZh: r'''核心思路：使用双指针分别遍历两个链表。当指针到达末尾时，切换到另一个链表的头节点继续遍历。这样两个指针最终会同时到达相交节点或同时到达 null。关键步骤：初始化 pA = headA, pB = headB；循环直到 pA == pB；每次 pA = pA ? pA.next : headB，pB = pB ? pB.next : headA。时间复杂度 O(m+n)，空间复杂度 O(1)。''',
    annotationEn: r'''Core idea: Use two pointers to traverse the linked lists. When a pointer reaches the end, switch it to the head of the other list. This way, both pointers will eventually meet at the intersection node or both become null. Key steps: initialize pA = headA, pB = headB; loop until pA == pB; update pA = pA ? pA.next : headB, pB = pB ? pB.next : headA. Time complexity O(m+n), space complexity O(1).''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    ListNode *getIntersectionNode(ListNode *headA, ListNode *headB) {
        ListNode *pA = headA, *pB = headB;
        while (pA != pB) {
            pA = pA ? pA->next : headB;
            pB = pB ? pB->next : headA;
        }
        return pA;
    }
};''',
      'python': r'''class Solution:
    def getIntersectionNode(self, headA: ListNode, headB: ListNode) -> Optional[ListNode]:
        pA, pB = headA, headB
        while pA != pB:
            pA = pA.next if pA else headB
            pB = pB.next if pB else headA
        return pA''',
      'java': r'''public class Solution {
    public ListNode getIntersectionNode(ListNode headA, ListNode headB) {
        ListNode pA = headA, pB = headB;
        while (pA != pB) {
            pA = (pA != null) ? pA.next : headB;
            pB = (pB != null) ? pB.next : headA;
        }
        return pA;
    }
}''',
      'javascript': r'''var getIntersectionNode = function(headA, headB) {
    let pA = headA, pB = headB;
    while (pA !== pB) {
        pA = pA ? pA.next : headB;
        pB = pB ? pB.next : headA;
    }
    return pA;
};''',
      'go': r'''func getIntersectionNode(headA, headB *ListNode) *ListNode {
    pA, pB := headA, headB
    for pA != pB {
        if pA != nil {
            pA = pA.Next
        } else {
            pA = headB
        }
        if pB != nil {
            pB = pB.Next
        } else {
            pB = headA
        }
    }
    return pA
}''',
      'php': r'''class Solution {
    function getIntersectionNode($headA, $headB) {
        $pA = $headA;
        $pB = $headB;
        while ($pA !== $pB) {
            $pA = $pA ? $pA->next : $headB;
            $pB = $pB ? $pB->next : $headA;
        }
        return $pA;
    }
}''',
      'typescript': r'''function getIntersectionNode(headA: ListNode | null, headB: ListNode | null): ListNode | null {
    let pA = headA, pB = headB;
    while (pA !== pB) {
        pA = pA ? pA.next : headB;
        pB = pB ? pB.next : headA;
    }
    return pA;
}''',
      'ruby': r'''def get_intersection_node(headA, headB)
  pA, pB = headA, headB
  while pA != pB
    pA = pA ? pA.next : headB
    pB = pB ? pB.next : headA
  end
  pA
end''',
      'rust': r'''impl Solution {
    pub fn get_intersection_node(head_a: Option<Rc<RefCell<ListNode>>>, head_b: Option<Rc<RefCell<ListNode>>>) -> Option<Rc<RefCell<ListNode>>> {
        let mut pA = head_a.clone();
        let mut pB = head_b.clone();
        while pA != pB {
            pA = if pA.is_some() { pA.unwrap().borrow().next.clone() } else { head_b.clone() };
            pB = if pB.is_some() { pB.unwrap().borrow().next.clone() } else { head_a.clone() };
        }
        pA
    }
}''',
      'kotlin': r'''class Solution {
    fun getIntersectionNode(headA: ListNode?, headB: ListNode?): ListNode? {
        var pA = headA
        var pB = headB
        while (pA != pB) {
            pA = if (pA != null) pA.next else headB
            pB = if (pB != null) pB.next else headA
        }
        return pA
    }
}''',
      'swift': r'''class Solution {
    func getIntersectionNode(_ headA: ListNode?, _ headB: ListNode?) -> ListNode? {
        var pA = headA
        var pB = headB
        while pA !== pB {
            pA = pA?.next ?? headB
            pB = pB?.next ?? headA
        }
        return pA
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-169',
    number: 169,
    title: "Majority Element",
    titleZh: "多数元素",
    slug: 'majority-element',
    type: LeetCodeType.array,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/169-MajorityElement.go',
    annotationZh: r'''核心思路是 Boyer-Moore 投票算法。维护候选众数 candidate 和计数器 count：遍历数组时，若 count 为 0，则将当前元素设为 candidate；若当前元素等于 candidate，count 加 1，否则 count 减 1。由于众数出现次数超过 n/2，其他元素与它两两抵消后，最终剩下的 candidate 必然是众数。关键步骤：初始化 count=0；逐个处理元素并更新候选与计数；遍历结束后返回 candidate。该算法只需一次线性扫描，时间复杂度 O(n)，额外空间复杂度 O(1)，满足题目 follow-up 要求。''',
    annotationEn: r'''Use the Boyer-Moore Voting Algorithm. Maintain a candidate and a counter. Iterate through the array: if the counter is zero, set the candidate to the current element; if the current element equals the candidate, increment the counter; otherwise decrement it. Because the majority element appears more than n/2 times, all other elements can cancel out against it in pairs, so the final candidate must be the majority element. The algorithm performs a single linear pass, giving O(n) time complexity and O(1) extra space, which satisfies the follow-up requirement.''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    int majorityElement(vector<int>& nums) {
        int candidate = 0, count = 0;
        for (int num : nums) {
            if (count == 0) candidate = num;
            count += (num == candidate) ? 1 : -1;
        }
        return candidate;
    }
};''',
      'python': r'''class Solution:
    def majorityElement(self, nums: List[int]) -> int:
        candidate, count = 0, 0
        for num in nums:
            if count == 0:
                candidate = num
            count += 1 if num == candidate else -1
        return candidate''',
      'java': r'''class Solution {
    public int majorityElement(int[] nums) {
        int candidate = 0, count = 0;
        for (int num : nums) {
            if (count == 0) candidate = num;
            count += (num == candidate) ? 1 : -1;
        }
        return candidate;
    }
}''',
      'javascript': r'''/**
 * @param {number[]} nums
 * @return {number}
 */
var majorityElement = function(nums) {
    let candidate = 0, count = 0;
    for (const num of nums) {
        if (count === 0) candidate = num;
        count += num === candidate ? 1 : -1;
    }
    return candidate;
};''',
      'go': r'''func majorityElement(nums []int) int {
    candidate, count := 0, 0
    for _, num := range nums {
        if count == 0 {
            candidate = num
        }
        if num == candidate {
            count++
        } else {
            count--
        }
    }
    return candidate
}''',
      'php': r'''class Solution {
    /**
     * @param Integer[] $nums
     * @return Integer
     */
    function majorityElement($nums) {
        $candidate = 0;
        $count = 0;
        foreach ($nums as $num) {
            if ($count == 0) $candidate = $num;
            $count += ($num == $candidate) ? 1 : -1;
        }
        return $candidate;
    }
}''',
      'typescript': r'''function majorityElement(nums: number[]): number {
    let candidate = 0, count = 0;
    for (const num of nums) {
        if (count === 0) candidate = num;
        count += num === candidate ? 1 : -1;
    }
    return candidate;
}''',
      'ruby': r'''# @param {Integer[]} nums
# @return {Integer}
def majority_element(nums)
  candidate = 0
  count = 0
  nums.each do |num|
    candidate = num if count == 0
    count += num == candidate ? 1 : -1
  end
  candidate
end''',
      'rust': r'''impl Solution {
    pub fn majority_element(nums: Vec<i32>) -> i32 {
        let mut candidate = 0;
        let mut count = 0;
        for num in nums {
            if count == 0 {
                candidate = num;
            }
            if num == candidate {
                count += 1;
            } else {
                count -= 1;
            }
        }
        candidate
    }
}''',
      'kotlin': r'''class Solution {
    fun majorityElement(nums: IntArray): Int {
        var candidate = 0
        var count = 0
        for (num in nums) {
            if (count == 0) candidate = num
            count += if (num == candidate) 1 else -1
        }
        return candidate
    }
}''',
      'swift': r'''class Solution {
    func majorityElement(_ nums: [Int]) -> Int {
        var candidate = 0
        var count = 0
        for num in nums {
            if count == 0 { candidate = num }
            count += num == candidate ? 1 : -1
        }
        return candidate
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-198',
    number: 198,
    title: "House Robber",
    titleZh: "打家劫舍",
    slug: 'house-robber',
    type: LeetCodeType.dynamicProgramming,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/198-HouseRobber.go',
    annotationZh: r'''核心思路：动态规划。设 dp[i] 表示偷到第 i 间房时的最大金额。对于第 i 间房，有两种选择：不偷它，则金额为 dp[i-1]；偷它，则不能偷第 i-1 间，金额为 dp[i-2] + nums[i]。因此状态转移方程为 dp[i] = max(dp[i-1], dp[i-2] + nums[i])。

关键步骤：初始化 dp[0] = nums[0]，dp[1] = max(nums[0], nums[1])；从 i = 2 开始遍历，按转移方程更新。由于每次只依赖前两个状态，可用两个变量滚动更新，将空间优化到 O(1)。

时间复杂度：O(n)，只需遍历数组一次。空间复杂度：O(1)，仅使用常数个变量。''',
    annotationEn: r'''Core idea: dynamic programming. Let dp[i] be the maximum amount obtainable from the first i+1 houses. For house i, either skip it, giving dp[i-1], or rob it, which forbids robbing house i-1 and gives dp[i-2] + nums[i]. Thus dp[i] = max(dp[i-1], dp[i-2] + nums[i]).

Key steps: initialize prev2 = nums[0] and prev1 = max(nums[0], nums[1]); then iterate from index 2, computing cur = max(prev1, prev2 + nums[i]) and shifting the two rolling variables. Because each state depends only on the previous two, space can be reduced to O(1).

Time complexity: O(n), one pass over the array. Space complexity: O(1), using only a constant number of variables.''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    int rob(vector<int>& nums) {
        int prev2 = 0, prev1 = 0;
        for (int x : nums) {
            int cur = max(prev1, prev2 + x);
            prev2 = prev1;
            prev1 = cur;
        }
        return prev1;
    }
};''',
      'python': r'''class Solution:
    def rob(self, nums: List[int]) -> int:
        prev2, prev1 = 0, 0
        for x in nums:
            prev2, prev1 = prev1, max(prev1, prev2 + x)
        return prev1''',
      'java': r'''class Solution {
    public int rob(int[] nums) {
        int prev2 = 0, prev1 = 0;
        for (int x : nums) {
            int cur = Math.max(prev1, prev2 + x);
            prev2 = prev1;
            prev1 = cur;
        }
        return prev1;
    }
}''',
      'javascript': r'''/**
 * @param {number[]} nums
 * @return {number}
 */
var rob = function(nums) {
    let prev2 = 0, prev1 = 0;
    for (const x of nums) {
        const cur = Math.max(prev1, prev2 + x);
        prev2 = prev1;
        prev1 = cur;
    }
    return prev1;
};''',
      'go': r'''func rob(nums []int) int {
    prev2, prev1 := 0, 0
    for _, x := range nums {
        cur := prev1
        if prev2+x > cur {
            cur = prev2 + x
        }
        prev2, prev1 = prev1, cur
    }
    return prev1
}''',
      'php': r'''class Solution {
    function rob($nums) {
        $prev2 = 0;
        $prev1 = 0;
        foreach ($nums as $x) {
            $cur = max($prev1, $prev2 + $x);
            $prev2 = $prev1;
            $prev1 = $cur;
        }
        return $prev1;
    }
}''',
      'typescript': r'''function rob(nums: number[]): number {
    let prev2 = 0, prev1 = 0;
    for (const x of nums) {
        const cur = Math.max(prev1, prev2 + x);
        prev2 = prev1;
        prev1 = cur;
    }
    return prev1;
}''',
      'ruby': r'''def rob(nums)
  prev2 = 0
  prev1 = 0
  nums.each do |x|
    cur = [prev1, prev2 + x].max
    prev2 = prev1
    prev1 = cur
  end
  prev1
end''',
      'rust': r'''impl Solution {
    pub fn rob(nums: Vec<i32>) -> i32 {
        let (mut prev2, mut prev1) = (0, 0);
        for x in nums {
            let cur = prev1.max(prev2 + x);
            prev2 = prev1;
            prev1 = cur;
        }
        prev1
    }
}''',
      'kotlin': r'''class Solution {
    fun rob(nums: IntArray): Int {
        var prev2 = 0
        var prev1 = 0
        for (x in nums) {
            val cur = maxOf(prev1, prev2 + x)
            prev2 = prev1
            prev1 = cur
        }
        return prev1
    }
}''',
      'swift': r'''class Solution {
    func rob(_ nums: [Int]) -> Int {
        var prev2 = 0
        var prev1 = 0
        for x in nums {
            let cur = max(prev1, prev2 + x)
            prev2 = prev1
            prev1 = cur
        }
        return prev1
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-199',
    number: 199,
    title: "Binary Tree Right Side View",
    titleZh: "二叉树的右视图",
    slug: 'binary-tree-right-side-view',
    type: LeetCodeType.tree,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/199-BinaryTreeRightSideView.go',
    annotationZh:
        r'''核心思路：使用广度优先搜索（BFS）逐层遍历二叉树。对于每一层，记录该层最后一个被访问的节点值，即为从右侧看到的节点。

关键步骤：
1. 若根节点为空，直接返回空列表。
2. 使用队列存储当前层的节点，初始将根节点入队。
3. 当队列非空时，获取当前层的节点数量 size。
4. 遍历当前层的所有节点，将它们的子节点（先左后右）加入队列。
5. 在遍历过程中，用变量记录当前层最后一个节点的值（即最右侧节点）。
6. 将该值加入结果列表。
7. 重复直到队列为空。

时间复杂度：O(n)，每个节点恰好访问一次。
空间复杂度：O(w)，其中 w 是树的最大宽度，队列中最多存储一层的节点。''',
    annotationEn: r'''Core idea: Use breadth-first search (BFS) to traverse the binary tree level by level. For each level, record the value of the last node visited, which is the node visible from the right side.

Key steps:
1. If the root is null, return an empty list.
2. Use a queue to store nodes of the current level, initially enqueue the root.
3. While the queue is not empty, get the number of nodes in the current level (size).
4. Iterate through all nodes in the current level, enqueue their children (left then right).
5. During iteration, keep track of the value of the last node in the level (the rightmost node).
6. Append that value to the result list.
7. Repeat until the queue is empty.

Time complexity: O(n), each node is visited exactly once.
Space complexity: O(w), where w is the maximum width of the tree; the queue stores at most one level's nodes.''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    vector<int> rightSideView(TreeNode* root) {
        vector<int> res;
        if (!root) return res;
        queue<TreeNode*> q;
        q.push(root);
        while (!q.empty()) {
            int size = q.size();
            int val = 0;
            for (int i = 0; i < size; ++i) {
                TreeNode* node = q.front(); q.pop();
                val = node->val;
                if (node->left) q.push(node->left);
                if (node->right) q.push(node->right);
            }
            res.push_back(val);
        }
        return res;
    }
};''',
      'python': r'''class Solution:
    def rightSideView(self, root: Optional[TreeNode]) -> List[int]:
        if not root:
            return []
        res = []
        q = deque([root])
        while q:
            size = len(q)
            for i in range(size):
                node = q.popleft()
                if i == size - 1:
                    res.append(node.val)
                if node.left:
                    q.append(node.left)
                if node.right:
                    q.append(node.right)
        return res''',
      'java': r'''class Solution {
    public List<Integer> rightSideView(TreeNode root) {
        List<Integer> res = new ArrayList<>();
        if (root == null) return res;
        Queue<TreeNode> q = new LinkedList<>();
        q.offer(root);
        while (!q.isEmpty()) {
            int size = q.size();
            int val = 0;
            for (int i = 0; i < size; i++) {
                TreeNode node = q.poll();
                val = node.val;
                if (node.left != null) q.offer(node.left);
                if (node.right != null) q.offer(node.right);
            }
            res.add(val);
        }
        return res;
    }
}''',
      'javascript': r'''var rightSideView = function(root) {
    if (!root) return [];
    const res = [];
    const q = [root];
    while (q.length) {
        const size = q.length;
        let val = 0;
        for (let i = 0; i < size; i++) {
            const node = q.shift();
            val = node.val;
            if (node.left) q.push(node.left);
            if (node.right) q.push(node.right);
        }
        res.push(val);
    }
    return res;
};''',
      'go': r'''func rightSideView(root *TreeNode) []int {
    if root == nil {
        return []int{}
    }
    res := []int{}
    q := []*TreeNode{root}
    for len(q) > 0 {
        size := len(q)
        val := 0
        for i := 0; i < size; i++ {
            node := q[0]
            q = q[1:]
            val = node.Val
            if node.Left != nil {
                q = append(q, node.Left)
            }
            if node.Right != nil {
                q = append(q, node.Right)
            }
        }
        res = append(res, val)
    }
    return res
}''',
      'php': r'''class Solution {
    function rightSideView($root) {
        if ($root === null) return [];
        $res = [];
        $q = [$root];
        while (!empty($q)) {
            $size = count($q);
            $val = 0;
            for ($i = 0; $i < $size; $i++) {
                $node = array_shift($q);
                $val = $node->val;
                if ($node->left !== null) $q[] = $node->left;
                if ($node->right !== null) $q[] = $node->right;
            }
            $res[] = $val;
        }
        return $res;
    }
}''',
      'typescript':
          r'''function rightSideView(root: TreeNode | null): number[] {
    if (!root) return [];
    const res: number[] = [];
    const q: TreeNode[] = [root];
    while (q.length) {
        const size = q.length;
        let val = 0;
        for (let i = 0; i < size; i++) {
            const node = q.shift()!;
            val = node.val;
            if (node.left) q.push(node.left);
            if (node.right) q.push(node.right);
        }
        res.push(val);
    }
    return res;
}''',
      'ruby': r'''def right_side_view(root)
  return [] if root.nil?
  res = []
  q = [root]
  until q.empty?
    size = q.size
    val = 0
    size.times do
      node = q.shift
      val = node.val
      q << node.left if node.left
      q << node.right if node.right
    end
    res << val
  end
  res
end''',
      'rust': r'''impl Solution {
    pub fn right_side_view(root: Option<Rc<RefCell<TreeNode>>>) -> Vec<i32> {
        let mut res = Vec::new();
        let mut q = VecDeque::new();
        if let Some(node) = root {
            q.push_back(node);
        }
        while !q.is_empty() {
            let size = q.len();
            let mut val = 0;
            for _ in 0..size {
                let node = q.pop_front().unwrap();
                let node = node.borrow();
                val = node.val;
                if let Some(left) = node.left.clone() {
                    q.push_back(left);
                }
                if let Some(right) = node.right.clone() {
                    q.push_back(right);
                }
            }
            res.push(val);
        }
        res
    }
}''',
      'kotlin': r'''class Solution {
    fun rightSideView(root: TreeNode?): List<Int> {
        if (root == null) return emptyList()
        val res = mutableListOf<Int>()
        val q = ArrayDeque<TreeNode>()
        q.add(root)
        while (q.isNotEmpty()) {
            val size = q.size
            var val = 0
            repeat(size) {
                val node = q.removeFirst()
                val = node.`val`
                node.left?.let { q.add(it) }
                node.right?.let { q.add(it) }
            }
            res.add(val)
        }
        return res
    }
}''',
      'swift': r'''class Solution {
    func rightSideView(_ root: TreeNode?) -> [Int] {
        guard let root = root else { return [] }
        var res = [Int]()
        var q = [root]
        while !q.isEmpty {
            let size = q.count
            var val = 0
            for _ in 0..<size {
                let node = q.removeFirst()
                val = node.val
                if let left = node.left { q.append(left) }
                if let right = node.right { q.append(right) }
            }
            res.append(val)
        }
        return res
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-200',
    number: 200,
    title: "Number of Islands",
    titleZh: "岛屿数量",
    slug: 'number-of-islands',
    type: LeetCodeType.graph,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/200-NumberofIsLands.go',
    annotationZh: r'''核心思路是遍历网格，每遇到一个未访问的 '1'，就说明发现了一座新岛屿，计数加一，并用深度优先搜索或广度优先搜索把与它相连的所有陆地标记为已访问，避免重复计数。关键步骤：先检查边界和当前格是否为 '1'；将当前格改为 '0' 表示已访问；再向上下左右四个方向递归或入队扩展。遍历完整个网格后，计数即为岛屿数量。时间复杂度为 O(m*n)，每个格子最多被访问一次；空间复杂度为 O(m*n)，最坏情况下递归栈或队列可能保存所有陆地格子。''',
    annotationEn: r'''The core idea is to scan the grid and, whenever an unvisited '1' is found, increment the island count and flood-fill all connected land cells so they are not counted again. Use DFS or BFS: check bounds and whether the current cell is '1', mark it visited by changing it to '0', then explore the four adjacent cells. After scanning the whole grid, the counter equals the number of islands. Time complexity is O(m*n), since each cell is visited at most once. Space complexity is O(m*n) in the worst case due to the recursion stack or BFS queue.''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    int numIslands(vector<vector<char>>& grid) {
        int m = grid.size(), n = grid[0].size(), count = 0;
        function<void(int,int)> dfs = [&](int r, int c) {
            if (r < 0 || r >= m || c < 0 || c >= n || grid[r][c] != '1') return;
            grid[r][c] = '0';
            dfs(r + 1, c); dfs(r - 1, c); dfs(r, c + 1); dfs(r, c - 1);
        };
        for (int i = 0; i < m; ++i)
            for (int j = 0; j < n; ++j)
                if (grid[i][j] == '1') { ++count; dfs(i, j); }
        return count;
    }
};''',
      'python': r'''class Solution:
    def numIslands(self, grid: List[List[str]]) -> int:
        m, n = len(grid), len(grid[0])
        count = 0

        def dfs(r: int, c: int) -> None:
            if r < 0 or r >= m or c < 0 or c >= n or grid[r][c] != '1':
                return
            grid[r][c] = '0'
            dfs(r + 1, c)
            dfs(r - 1, c)
            dfs(r, c + 1)
            dfs(r, c - 1)

        for i in range(m):
            for j in range(n):
                if grid[i][j] == '1':
                    count += 1
                    dfs(i, j)
        return count''',
      'java': r'''class Solution {
    public int numIslands(char[][] grid) {
        int m = grid.length, n = grid[0].length, count = 0;
        for (int i = 0; i < m; i++) {
            for (int j = 0; j < n; j++) {
                if (grid[i][j] == '1') {
                    count++;
                    dfs(grid, i, j);
                }
            }
        }
        return count;
    }

    private void dfs(char[][] grid, int r, int c) {
        if (r < 0 || r >= grid.length || c < 0 || c >= grid[0].length || grid[r][c] != '1') return;
        grid[r][c] = '0';
        dfs(grid, r + 1, c);
        dfs(grid, r - 1, c);
        dfs(grid, r, c + 1);
        dfs(grid, r, c - 1);
    }
}''',
      'javascript': r'''/**
 * @param {character[][]} grid
 * @return {number}
 */
var numIslands = function(grid) {
    const m = grid.length, n = grid[0].length;
    let count = 0;

    const dfs = (r, c) => {
        if (r < 0 || r >= m || c < 0 || c >= n || grid[r][c] !== '1') return;
        grid[r][c] = '0';
        dfs(r + 1, c);
        dfs(r - 1, c);
        dfs(r, c + 1);
        dfs(r, c - 1);
    };

    for (let i = 0; i < m; i++) {
        for (let j = 0; j < n; j++) {
            if (grid[i][j] === '1') {
                count++;
                dfs(i, j);
            }
        }
    }
    return count;
};''',
      'go': r'''func numIslands(grid [][]byte) int {
    m, n := len(grid), len(grid[0])
    count := 0
    var dfs func(int, int)
    dfs = func(r, c int) {
        if r < 0 || r >= m || c < 0 || c >= n || grid[r][c] != '1' {
            return
        }
        grid[r][c] = '0'
        dfs(r+1, c)
        dfs(r-1, c)
        dfs(r, c+1)
        dfs(r, c-1)
    }
    for i := 0; i < m; i++ {
        for j := 0; j < n; j++ {
            if grid[i][j] == '1' {
                count++
                dfs(i, j)
            }
        }
    }
    return count
}''',
      'php': r'''class Solution {
    /**
     * @param String[][] $grid
     * @return Integer
     */
    function numIslands($grid) {
        $m = count($grid);
        $n = count($grid[0]);
        $count = 0;
        for ($i = 0; $i < $m; $i++) {
            for ($j = 0; $j < $n; $j++) {
                if ($grid[$i][$j] === '1') {
                    $count++;
                    $this->dfs($grid, $i, $j, $m, $n);
                }
            }
        }
        return $count;
    }

    private function dfs(&$grid, $r, $c, $m, $n) {
        if ($r < 0 || $r >= $m || $c < 0 || $c >= $n || $grid[$r][$c] !== '1') return;
        $grid[$r][$c] = '0';
        $this->dfs($grid, $r + 1, $c, $m, $n);
        $this->dfs($grid, $r - 1, $c, $m, $n);
        $this->dfs($grid, $r, $c + 1, $m, $n);
        $this->dfs($grid, $r, $c - 1, $m, $n);
    }
}''',
      'typescript': r'''function numIslands(grid: string[][]): number {
    const m = grid.length, n = grid[0].length;
    let count = 0;

    const dfs = (r: number, c: number): void => {
        if (r < 0 || r >= m || c < 0 || c >= n || grid[r][c] !== '1') return;
        grid[r][c] = '0';
        dfs(r + 1, c);
        dfs(r - 1, c);
        dfs(r, c + 1);
        dfs(r, c - 1);
    };

    for (let i = 0; i < m; i++) {
        for (let j = 0; j < n; j++) {
            if (grid[i][j] === '1') {
                count++;
                dfs(i, j);
            }
        }
    }
    return count;
}''',
      'ruby': r'''# @param {Character[][]} grid
# @return {Integer}
def num_islands(grid)
  m = grid.length
  n = grid[0].length
  count = 0

  dfs = lambda do |r, c|
    return if r < 0 || r >= m || c < 0 || c >= n || grid[r][c] != '1'
    grid[r][c] = '0'
    dfs.call(r + 1, c)
    dfs.call(r - 1, c)
    dfs.call(r, c + 1)
    dfs.call(r, c - 1)
  end

  (0...m).each do |i|
    (0...n).each do |j|
      if grid[i][j] == '1'
        count += 1
        dfs.call(i, j)
      end
    end
  end
  count
end''',
      'rust': r'''impl Solution {
    pub fn num_islands(grid: Vec<Vec<char>>) -> i32 {
        let mut grid = grid;
        let m = grid.len();
        let n = grid[0].len();
        let mut count = 0;
        for i in 0..m {
            for j in 0..n {
                if grid[i][j] == '1' {
                    count += 1;
                    Self::dfs(&mut grid, i as i32, j as i32, m as i32, n as i32);
                }
            }
        }
        count
    }

    fn dfs(grid: &mut Vec<Vec<char>>, r: i32, c: i32, m: i32, n: i32) {
        if r < 0 || r >= m || c < 0 || c >= n || grid[r as usize][c as usize] != '1' {
            return;
        }
        grid[r as usize][c as usize] = '0';
        Self::dfs(grid, r + 1, c, m, n);
        Self::dfs(grid, r - 1, c, m, n);
        Self::dfs(grid, r, c + 1, m, n);
        Self::dfs(grid, r, c - 1, m, n);
    }
}''',
      'kotlin': r'''class Solution {
    fun numIslands(grid: Array<CharArray>): Int {
        val m = grid.size
        val n = grid[0].size
        var count = 0
        for (i in 0 until m) {
            for (j in 0 until n) {
                if (grid[i][j] == '1') {
                    count++
                    dfs(grid, i, j, m, n)
                }
            }
        }
        return count
    }

    private fun dfs(grid: Array<CharArray>, r: Int, c: Int, m: Int, n: Int) {
        if (r < 0 || r >= m || c < 0 || c >= n || grid[r][c] != '1') return
        grid[r][c] = '0'
        dfs(grid, r + 1, c, m, n)
        dfs(grid, r - 1, c, m, n)
        dfs(grid, r, c + 1, m, n)
        dfs(grid, r, c - 1, m, n)
    }
}''',
      'swift': r'''class Solution {
    func numIslands(_ grid: [[Character]]) -> Int {
        var grid = grid
        let m = grid.count, n = grid[0].count
        var count = 0

        func dfs(_ r: Int, _ c: Int) {
            if r < 0 || r >= m || c < 0 || c >= n || grid[r][c] != "1" { return }
            grid[r][c] = "0"
            dfs(r + 1, c)
            dfs(r - 1, c)
            dfs(r, c + 1)
            dfs(r, c - 1)
        }

        for i in 0..<m {
            for j in 0..<n {
                if grid[i][j] == "1" {
                    count += 1
                    dfs(i, j)
                }
            }
        }
        return count
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-206',
    number: 206,
    title: "Reverse Linked List",
    titleZh: "反转链表",
    slug: 'reverse-linked-list',
    type: LeetCodeType.linkedList,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/206-ReverseLinkedList.go',
    annotationZh: r'''核心思路：使用迭代法，用 prev 指针记录已反转部分的头节点，cur 指向当前待处理节点。每轮先用 next 暂存 cur.next，防止断链；再把 cur.next 指向 prev，完成当前节点的反转；随后 prev 前移到 cur，cur 前移到 next，继续处理下一个节点。循环直到 cur 为空，此时 prev 即为反转后链表的头节点。关键步骤：1) 初始化 prev = null，cur = head；2) 循环中保存 next、反转指针、双指针前移；3) 返回 prev。边界情况：空链表直接返回 null，单节点链表返回自身。时间复杂度 O(n)，每个节点只访问一次；空间复杂度 O(1)，仅使用常数个指针变量。''',
    annotationEn: r'''Core idea: use an iterative approach with two pointers. Let prev point to the head of the already reversed part, and cur point to the node currently being processed. In each iteration, first save next = cur.next so the remaining list is not lost. Then set cur.next = prev to reverse the current link. Finally advance prev = cur and cur = next to move forward. The loop ends when cur becomes null, and prev is then the head of the fully reversed list. Key steps: 1) initialize prev = null and cur = head; 2) inside the loop, save next, reverse the pointer, and advance both pointers; 3) return prev. Edge cases: an empty list returns null, and a single-node list returns itself. Time complexity is O(n) since each node is visited once; space complexity is O(1) because only a constant number of pointer variables are used.''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    ListNode* reverseList(ListNode* head) {
        ListNode* prev = nullptr;
        ListNode* cur = head;
        while (cur) {
            ListNode* next = cur->next;
            cur->next = prev;
            prev = cur;
            cur = next;
        }
        return prev;
    }
};''',
      'python': r'''class Solution:
    def reverseList(self, head: Optional[ListNode]) -> Optional[ListNode]:
        prev = None
        cur = head
        while cur:
            nxt = cur.next
            cur.next = prev
            prev = cur
            cur = nxt
        return prev''',
      'java': r'''class Solution {
    public ListNode reverseList(ListNode head) {
        ListNode prev = null;
        ListNode cur = head;
        while (cur != null) {
            ListNode next = cur.next;
            cur.next = prev;
            prev = cur;
            cur = next;
        }
        return prev;
    }
}''',
      'javascript': r'''/**
 * @param {ListNode} head
 * @return {ListNode}
 */
var reverseList = function(head) {
    let prev = null;
    let cur = head;
    while (cur) {
        const next = cur.next;
        cur.next = prev;
        prev = cur;
        cur = next;
    }
    return prev;
};''',
      'go': r'''func reverseList(head *ListNode) *ListNode {
    var prev *ListNode
    cur := head
    for cur != nil {
        next := cur.Next
        cur.Next = prev
        prev = cur
        cur = next
    }
    return prev
}''',
      'php': r'''class Solution {
    /**
     * @param ListNode $head
     * @return ListNode
     */
    function reverseList($head) {
        $prev = null;
        $cur = $head;
        while ($cur !== null) {
            $next = $cur->next;
            $cur->next = $prev;
            $prev = $cur;
            $cur = $next;
        }
        return $prev;
    }
}''',
      'typescript': r'''/**
 * Definition for singly-linked list.
 * class ListNode {
 *     val: number
 *     next: ListNode | null
 *     constructor(val?: number, next?: ListNode | null) {
 *         this.val = (val===undefined ? 0 : val)
 *         this.next = (next===undefined ? null : next)
 *     }
 * }
 */
function reverseList(head: ListNode | null): ListNode | null {
    let prev: ListNode | null = null;
    let cur: ListNode | null = head;
    while (cur !== null) {
        const next: ListNode | null = cur.next;
        cur.next = prev;
        prev = cur;
        cur = next;
    }
    return prev;
}''',
      'ruby': r'''# Definition for singly-linked list.
# class ListNode
#   attr_accessor :val, :next
#   def initialize(val = 0, _next = nil)
#     @val = val
#     @next = _next
#   end
# end
# @param {ListNode} head
# @return {ListNode}
def reverse_list(head)
  prev = nil
  cur = head
  while cur
    nxt = cur.next
    cur.next = prev
    prev = cur
    cur = nxt
  end
  prev
end''',
      'rust': r'''// Definition for singly-linked list.
// #[derive(PartialEq, Eq, Clone, Debug)]
// pub struct ListNode {
//     pub val: i32,
//     pub next: Option<Box<ListNode>>,
// }
impl Solution {
    pub fn reverse_list(head: Option<Box<ListNode>>) -> Option<Box<ListNode>> {
        let mut prev: Option<Box<ListNode>> = None;
        let mut cur = head;
        while let Some(mut node) = cur {
            cur = node.next.take();
            node.next = prev;
            prev = Some(node);
        }
        prev
    }
}''',
      'kotlin': r'''/**
 * Example:
 * var head = ListNode(1)
 * head.next = ListNode(2)
 */
class Solution {
    fun reverseList(head: ListNode?): ListNode? {
        var prev: ListNode? = null
        var cur: ListNode? = head
        while (cur != null) {
            val next = cur.next
            cur.next = prev
            prev = cur
            cur = next
        }
        return prev
    }
}''',
      'swift': r'''/**
 * Definition for singly-linked list.
 * public class ListNode {
 *     public var val: Int
 *     public var next: ListNode?
 *     public init(_ val: Int) {
 *         self.val = val
 *         self.next = nil
 *     }
 * }
 */
class Solution {
    func reverseList(_ head: ListNode?) -> ListNode? {
        var prev: ListNode? = nil
        var cur: ListNode? = head
        while cur != nil {
            let next = cur?.next
            cur?.next = prev
            prev = cur
            cur = next
        }
        return prev
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-207',
    number: 207,
    title: "Course Schedule",
    titleZh: "课程表",
    slug: 'course-schedule',
    type: LeetCodeType.graph,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/207-CourseSchedule.go',
    annotationZh: r'''本题本质是判断有向图是否存在环。把每门课看作节点，先修关系 bi -> ai 看作有向边，若图中无环则所有课程都能完成。使用 Kahn 拓扑排序：先统计每门课的入度，将入度为 0 的课程入队；不断弹出队首课程，并把它的后继课程入度减 1，减到 0 时入队。最后统计已处理课程数，若等于 numCourses 则返回 true，否则说明存在环，返回 false。关键点是入度表示尚未完成的先修课数量。时间复杂度 O(numCourses + prerequisites.length)，空间复杂度 O(numCourses + prerequisites.length)。''',
    annotationEn: r'''This problem reduces to detecting a cycle in a directed graph. Treat each course as a node and each prerequisite pair [ai, bi] as a directed edge bi -> ai. All courses can be finished if and only if the graph is acyclic. Use Kahn's topological sort: compute the indegree of every course, push all courses with indegree 0 into a queue, then repeatedly pop a course and decrement the indegree of each of its successors, enqueuing any that reach 0. Count how many courses are processed; if the count equals numCourses, return true, otherwise a cycle exists and return false. The indegree represents how many prerequisites remain unfinished. Time complexity is O(numCourses + prerequisites.length) and space complexity is O(numCourses + prerequisites.length).''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    bool canFinish(int numCourses, vector<vector<int>>& prerequisites) {
        vector<vector<int>> graph(numCourses);
        vector<int> indegree(numCourses, 0);
        for (auto& p : prerequisites) {
            graph[p[1]].push_back(p[0]);
            indegree[p[0]]++;
        }
        queue<int> q;
        for (int i = 0; i < numCourses; i++) {
            if (indegree[i] == 0) q.push(i);
        }
        int count = 0;
        while (!q.empty()) {
            int cur = q.front(); q.pop();
            count++;
            for (int nxt : graph[cur]) {
                if (--indegree[nxt] == 0) q.push(nxt);
            }
        }
        return count == numCourses;
    }
};''',
      'python': r'''class Solution:
    def canFinish(self, numCourses: int, prerequisites: List[List[int]]) -> bool:
        graph = [[] for _ in range(numCourses)]
        indegree = [0] * numCourses
        for a, b in prerequisites:
            graph[b].append(a)
            indegree[a] += 1
        q = deque(i for i in range(numCourses) if indegree[i] == 0)
        count = 0
        while q:
            cur = q.popleft()
            count += 1
            for nxt in graph[cur]:
                indegree[nxt] -= 1
                if indegree[nxt] == 0:
                    q.append(nxt)
        return count == numCourses''',
      'java': r'''class Solution {
    public boolean canFinish(int numCourses, int[][] prerequisites) {
        List<List<Integer>> graph = new ArrayList<>();
        for (int i = 0; i < numCourses; i++) graph.add(new ArrayList<>());
        int[] indegree = new int[numCourses];
        for (int[] p : prerequisites) {
            graph.get(p[1]).add(p[0]);
            indegree[p[0]]++;
        }
        Queue<Integer> q = new LinkedList<>();
        for (int i = 0; i < numCourses; i++) {
            if (indegree[i] == 0) q.offer(i);
        }
        int count = 0;
        while (!q.isEmpty()) {
            int cur = q.poll();
            count++;
            for (int nxt : graph.get(cur)) {
                if (--indegree[nxt] == 0) q.offer(nxt);
            }
        }
        return count == numCourses;
    }
}''',
      'javascript': r'''var canFinish = function(numCourses, prerequisites) {
    const graph = Array.from({ length: numCourses }, () => []);
    const indegree = new Array(numCourses).fill(0);
    for (const [a, b] of prerequisites) {
        graph[b].push(a);
        indegree[a]++;
    }
    const q = [];
    for (let i = 0; i < numCourses; i++) {
        if (indegree[i] === 0) q.push(i);
    }
    let count = 0;
    let head = 0;
    while (head < q.length) {
        const cur = q[head++];
        count++;
        for (const nxt of graph[cur]) {
            if (--indegree[nxt] === 0) q.push(nxt);
        }
    }
    return count === numCourses;
};''',
      'go': r'''func canFinish(numCourses int, prerequisites [][]int) bool {
    graph := make([][]int, numCourses)
    indegree := make([]int, numCourses)
    for _, p := range prerequisites {
        graph[p[1]] = append(graph[p[1]], p[0])
        indegree[p[0]]++
    }
    q := []int{}
    for i := 0; i < numCourses; i++ {
        if indegree[i] == 0 {
            q = append(q, i)
        }
    }
    count := 0
    for len(q) > 0 {
        cur := q[0]
        q = q[1:]
        count++
        for _, nxt := range graph[cur] {
            indegree[nxt]--
            if indegree[nxt] == 0 {
                q = append(q, nxt)
            }
        }
    }
    return count == numCourses
}''',
      'php': r'''class Solution {
    function canFinish($numCourses, $prerequisites) {
        $graph = array_fill(0, $numCourses, []);
        $indegree = array_fill(0, $numCourses, 0);
        foreach ($prerequisites as $p) {
            $graph[$p[1]][] = $p[0];
            $indegree[$p[0]]++;
        }
        $q = [];
        for ($i = 0; $i < $numCourses; $i++) {
            if ($indegree[$i] === 0) $q[] = $i;
        }
        $count = 0;
        $head = 0;
        while ($head < count($q)) {
            $cur = $q[$head++];
            $count++;
            foreach ($graph[$cur] as $nxt) {
                $indegree[$nxt]--;
                if ($indegree[$nxt] === 0) $q[] = $nxt;
            }
        }
        return $count === $numCourses;
    }
}''',
      'typescript': r'''function canFinish(numCourses: number, prerequisites: number[][]): boolean {
    const graph: number[][] = Array.from({ length: numCourses }, () => []);
    const indegree: number[] = new Array(numCourses).fill(0);
    for (const [a, b] of prerequisites) {
        graph[b].push(a);
        indegree[a]++;
    }
    const q: number[] = [];
    for (let i = 0; i < numCourses; i++) {
        if (indegree[i] === 0) q.push(i);
    }
    let count = 0;
    let head = 0;
    while (head < q.length) {
        const cur = q[head++];
        count++;
        for (const nxt of graph[cur]) {
            if (--indegree[nxt] === 0) q.push(nxt);
        }
    }
    return count === numCourses;
}''',
      'ruby': r'''def can_finish(num_courses, prerequisites)
  graph = Array.new(num_courses) { [] }
  indegree = Array.new(num_courses, 0)
  prerequisites.each do |a, b|
    graph[b] << a
    indegree[a] += 1
  end
  q = []
  num_courses.times { |i| q << i if indegree[i] == 0 }
  count = 0
  head = 0
  while head < q.length
    cur = q[head]
    head += 1
    count += 1
    graph[cur].each do |nxt|
      indegree[nxt] -= 1
      q << nxt if indegree[nxt] == 0
    end
  end
  count == num_courses
end''',
      'rust': r'''impl Solution {
    pub fn can_finish(num_courses: i32, prerequisites: Vec<Vec<i32>>) -> bool {
        let n = num_courses as usize;
        let mut graph: Vec<Vec<usize>> = vec![Vec::new(); n];
        let mut indegree = vec![0i32; n];
        for p in &prerequisites {
            let a = p[0] as usize;
            let b = p[1] as usize;
            graph[b].push(a);
            indegree[a] += 1;
        }
        let mut q: Vec<usize> = Vec::new();
        for i in 0..n {
            if indegree[i] == 0 {
                q.push(i);
            }
        }
        let mut count = 0;
        let mut head = 0;
        while head < q.len() {
            let cur = q[head];
            head += 1;
            count += 1;
            for &nxt in &graph[cur] {
                indegree[nxt] -= 1;
                if indegree[nxt] == 0 {
                    q.push(nxt);
                }
            }
        }
        count == n
    }
}''',
      'kotlin': r'''class Solution {
    fun canFinish(numCourses: Int, prerequisites: Array<IntArray>): Boolean {
        val graph = Array(numCourses) { mutableListOf<Int>() }
        val indegree = IntArray(numCourses)
        for (p in prerequisites) {
            graph[p[1]].add(p[0])
            indegree[p[0]]++
        }
        val q = ArrayDeque<Int>()
        for (i in 0 until numCourses) {
            if (indegree[i] == 0) q.add(i)
        }
        var count = 0
        while (q.isNotEmpty()) {
            val cur = q.removeFirst()
            count++
            for (nxt in graph[cur]) {
                if (--indegree[nxt] == 0) q.add(nxt)
            }
        }
        return count == numCourses
    }
}''',
      'swift': r'''class Solution {
    func canFinish(_ numCourses: Int, _ prerequisites: [[Int]]) -> Bool {
        var graph = [[Int]](repeating: [], count: numCourses)
        var indegree = [Int](repeating: 0, count: numCourses)
        for p in prerequisites {
            graph[p[1]].append(p[0])
            indegree[p[0]] += 1
        }
        var q = [Int]()
        for i in 0..<numCourses {
            if indegree[i] == 0 { q.append(i) }
        }
        var count = 0
        var head = 0
        while head < q.count {
            let cur = q[head]
            head += 1
            count += 1
            for nxt in graph[cur] {
                indegree[nxt] -= 1
                if indegree[nxt] == 0 { q.append(nxt) }
            }
        }
        return count == numCourses
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-208',
    number: 208,
    title: "Implement Trie (Prefix Tree)",
    titleZh: "实现 Trie (前缀树)",
    slug: 'implement-trie-prefix-tree',
    type: LeetCodeType.trie,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/208-ImplementTrie-PrefixTree.go',
    annotationZh: r'''核心思路：用字典树（前缀树）按字符逐层存储字符串。每个节点维护一个子节点映射（或固定 26 个字母的数组）以及一个布尔标记 isEnd，表示是否有单词在此结束。

关键步骤：insert 时从根节点出发，对每个字符查找或创建对应子节点，最后把末尾节点的 isEnd 置为 true；search 时沿字符路径向下走，若中途节点缺失返回 false，走完后返回末尾节点的 isEnd；startsWith 与 search 类似，但只需路径存在即可返回 true，不检查 isEnd。

复杂度：设单词长度为 L，insert、search、startsWith 的时间复杂度均为 O(L)；空间复杂度为 O(所有插入字符总数)，即所有节点数之和。''',
    annotationEn: r'''Core idea: store strings in a trie, one character per level. Each node keeps a map (or a fixed 26-slot array) of children plus a boolean isEnd marking whether a word terminates at that node.

Key steps: insert walks from the root, creating child nodes as needed for each character, then sets isEnd = true on the final node. search walks the same path; if any child is missing it returns false, otherwise it returns the final node's isEnd. startsWith follows the same traversal but only requires the path to exist, ignoring isEnd.

Complexity: for a word of length L, insert, search, and startsWith all run in O(L) time. Space is O(total number of characters inserted), i.e. the total number of nodes created.''',
    codes: <String, String>{
      'cpp': r'''class Trie {
    struct Node {
        Node* next[26] = {nullptr};
        bool isEnd = false;
    };
    Node* root;
public:
    Trie() { root = new Node(); }
    void insert(string word) {
        Node* cur = root;
        for (char c : word) {
            int i = c - 'a';
            if (!cur->next[i]) cur->next[i] = new Node();
            cur = cur->next[i];
        }
        cur->isEnd = true;
    }
    bool search(string word) {
        Node* cur = root;
        for (char c : word) {
            int i = c - 'a';
            if (!cur->next[i]) return false;
            cur = cur->next[i];
        }
        return cur->isEnd;
    }
    bool startsWith(string prefix) {
        Node* cur = root;
        for (char c : prefix) {
            int i = c - 'a';
            if (!cur->next[i]) return false;
            cur = cur->next[i];
        }
        return true;
    }
};''',
      'python': r'''class Trie:
    def __init__(self):
        self.root = {}

    def insert(self, word: str) -> None:
        node = self.root
        for ch in word:
            node = node.setdefault(ch, {})
        node['#'] = True

    def search(self, word: str) -> bool:
        node = self.root
        for ch in word:
            if ch not in node:
                return False
            node = node[ch]
        return '#' in node

    def startsWith(self, prefix: str) -> bool:
        node = self.root
        for ch in prefix:
            if ch not in node:
                return False
            node = node[ch]
        return True''',
      'java': r'''class Trie {
    private static class Node {
        Node[] next = new Node[26];
        boolean isEnd = false;
    }
    private final Node root = new Node();

    public Trie() {}

    public void insert(String word) {
        Node cur = root;
        for (char c : word.toCharArray()) {
            int i = c - 'a';
            if (cur.next[i] == null) cur.next[i] = new Node();
            cur = cur.next[i];
        }
        cur.isEnd = true;
    }

    public boolean search(String word) {
        Node cur = root;
        for (char c : word.toCharArray()) {
            int i = c - 'a';
            if (cur.next[i] == null) return false;
            cur = cur.next[i];
        }
        return cur.isEnd;
    }

    public boolean startsWith(String prefix) {
        Node cur = root;
        for (char c : prefix.toCharArray()) {
            int i = c - 'a';
            if (cur.next[i] == null) return false;
            cur = cur.next[i];
        }
        return true;
    }
}''',
      'javascript': r'''class Trie {
    constructor() {
        this.root = {};
    }
    insert(word) {
        let node = this.root;
        for (const ch of word) {
            if (!node[ch]) node[ch] = {};
            node = node[ch];
        }
        node.isEnd = true;
    }
    search(word) {
        let node = this.root;
        for (const ch of word) {
            if (!node[ch]) return false;
            node = node[ch];
        }
        return node.isEnd === true;
    }
    startsWith(prefix) {
        let node = this.root;
        for (const ch of prefix) {
            if (!node[ch]) return false;
            node = node[ch];
        }
        return true;
    }
}''',
      'go': r'''type Trie struct {
	children [26]*Trie
	isEnd    bool
}

func Constructor() Trie {
	return Trie{}
}

func (t *Trie) Insert(word string) {
	cur := t
	for i := 0; i < len(word); i++ {
		idx := word[i] - 'a'
		if cur.children[idx] == nil {
			cur.children[idx] = &Trie{}
		}
		cur = cur.children[idx]
	}
	cur.isEnd = true
}

func (t *Trie) Search(word string) bool {
	cur := t
	for i := 0; i < len(word); i++ {
		idx := word[i] - 'a'
		if cur.children[idx] == nil {
			return false
		}
		cur = cur.children[idx]
	}
	return cur.isEnd
}

func (t *Trie) StartsWith(prefix string) bool {
	cur := t
	for i := 0; i < len(prefix); i++ {
		idx := prefix[i] - 'a'
		if cur.children[idx] == nil {
			return false
		}
		cur = cur.children[idx]
	}
	return true
}''',
      'php': r'''class Trie {
    private array $root = [];

    public function __construct() {}

    public function insert(string $word): void {
        $node = &$this->root;
        for ($i = 0; $i < strlen($word); $i++) {
            $ch = $word[$i];
            if (!isset($node[$ch])) $node[$ch] = [];
            $node = &$node[$ch];
        }
        $node['#'] = true;
    }

    public function search(string $word): bool {
        $node = $this->root;
        for ($i = 0; $i < strlen($word); $i++) {
            $ch = $word[$i];
            if (!isset($node[$ch])) return false;
            $node = $node[$ch];
        }
        return isset($node['#']);
    }

    public function startsWith(string $prefix): bool {
        $node = $this->root;
        for ($i = 0; $i < strlen($prefix); $i++) {
            $ch = $prefix[$i];
            if (!isset($node[$ch])) return false;
            $node = $node[$ch];
        }
        return true;
    }
}''',
      'typescript': r'''class Trie {
    private root: Record<string, any> = {};

    constructor() {}

    insert(word: string): void {
        let node = this.root;
        for (const ch of word) {
            if (!node[ch]) node[ch] = {};
            node = node[ch];
        }
        node.isEnd = true;
    }

    search(word: string): boolean {
        let node = this.root;
        for (const ch of word) {
            if (!node[ch]) return false;
            node = node[ch];
        }
        return node.isEnd === true;
    }

    startsWith(prefix: string): boolean {
        let node = this.root;
        for (const ch of prefix) {
            if (!node[ch]) return false;
            node = node[ch];
        }
        return true;
    }
}''',
      'ruby': r'''class Trie
  def initialize
    @root = {}
  end

  def insert(word)
    node = @root
    word.each_char do |ch|
      node[ch] ||= {}
      node = node[ch]
    end
    node[:end] = true
  end

  def search(word)
    node = @root
    word.each_char do |ch|
      return false unless node[ch]
      node = node[ch]
    end
    node[:end] == true
  end

  def starts_with(prefix)
    node = @root
    prefix.each_char do |ch|
      return false unless node[ch]
      node = node[ch]
    end
    true
  end
end''',
      'rust': r'''struct Trie {
    children: Vec<Option<Box<Trie>>>,
    is_end: bool,
}

impl Trie {
    fn new() -> Self {
        Trie { children: (0..26).map(|_| None).collect(), is_end: false }
    }

    fn insert(&mut self, word: String) {
        let mut cur = self;
        for b in word.bytes() {
            let i = (b - b'a') as usize;
            if cur.children[i].is_none() {
                cur.children[i] = Some(Box::new(Trie::new()));
            }
            cur = cur.children[i].as_mut().unwrap();
        }
        cur.is_end = true;
    }

    fn search(&self, word: String) -> bool {
        let mut cur = self;
        for b in word.bytes() {
            let i = (b - b'a') as usize;
            match &cur.children[i] {
                Some(next) => cur = next,
                None => return false,
            }
        }
        cur.is_end
    }

    fn starts_with(&self, prefix: String) -> bool {
        let mut cur = self;
        for b in prefix.bytes() {
            let i = (b - b'a') as usize;
            match &cur.children[i] {
                Some(next) => cur = next,
                None => return false,
            }
        }
        true
    }
}''',
      'kotlin': r'''class Trie {
    private class Node {
        val next = arrayOfNulls<Node>(26)
        var isEnd = false
    }

    private val root = Node()

    fun insert(word: String) {
        var cur = root
        for (c in word) {
            val i = c - 'a'
            if (cur.next[i] == null) cur.next[i] = Node()
            cur = cur.next[i]!!
        }
        cur.isEnd = true
    }

    fun search(word: String): Boolean {
        var cur = root
        for (c in word) {
            val i = c - 'a'
            cur = cur.next[i] ?: return false
        }
        return cur.isEnd
    }

    fun startsWith(prefix: String): Boolean {
        var cur = root
        for (c in prefix) {
            val i = c - 'a'
            cur = cur.next[i] ?: return false
        }
        return true
    }
}''',
      'swift': r'''class Trie {
    private class Node {
        var next: [Character: Node] = [:]
        var isEnd = false
    }

    private let root = Node()

    init() {}

    func insert(_ word: String) {
        var cur = root
        for ch in word {
            if cur.next[ch] == nil {
                cur.next[ch] = Node()
            }
            cur = cur.next[ch]!
        }
        cur.isEnd = true
    }

    func search(_ word: String) -> Bool {
        var cur = root
        for ch in word {
            guard let nxt = cur.next[ch] else { return false }
            cur = nxt
        }
        return cur.isEnd
    }

    func startsWith(_ prefix: String) -> Bool {
        var cur = root
        for ch in prefix {
            guard let nxt = cur.next[ch] else { return false }
            cur = nxt
        }
        return true
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-215',
    number: 215,
    title: "Kth Largest Element in an Array",
    titleZh: "数组中的第K个最大元素",
    slug: 'kth-largest-element-in-an-array',
    type: LeetCodeType.heap,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/215-KthLargestElementInAnArray.go',
    annotationZh: r'''核心思路：使用快速选择（Quickselect）在平均 O(n) 时间内找到第 k 大元素。将问题转化为寻找升序数组中下标为 n-k 的元素。每次随机选取基准值，通过三路划分把数组分成大于、等于、小于基准值三部分，根据 k 与各部分大小的关系决定递归哪一侧，避免完整排序。关键步骤：1) 随机选 pivot 防止最坏情况；2) 三路划分处理重复元素；3) 若 k 落在等于区则直接返回 pivot，否则缩小搜索区间。时间复杂度平均 O(n)，最坏 O(n^2)；空间复杂度 O(1)（迭代实现）或 O(log n)（递归栈）。''',
    annotationEn: r'''Core idea: use Quickselect to find the kth largest element in average O(n) time. Convert the problem to finding the element at index n-k in ascending order. Each step randomly picks a pivot and performs a three-way partition into greater-than, equal-to, and less-than groups. Based on where k falls relative to these group sizes, recurse into only one side, avoiding a full sort. Key steps: 1) choose a random pivot to avoid worst-case behavior; 2) use three-way partitioning to handle duplicates efficiently; 3) if k lands in the equal group, return the pivot immediately; otherwise shrink the search range. Average time complexity is O(n), worst case O(n^2); space complexity is O(1) for the iterative version or O(log n) for recursion.''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    int findKthLargest(vector<int>& nums, int k) {
        int target = (int)nums.size() - k;
        int lo = 0, hi = (int)nums.size() - 1;
        while (true) {
            int pivot = nums[lo + rand() % (hi - lo + 1)];
            int lt = lo, i = lo, gt = hi;
            while (i <= gt) {
                if (nums[i] > pivot) swap(nums[lt++], nums[i++]);
                else if (nums[i] < pivot) swap(nums[i], nums[gt--]);
                else i++;
            }
            if (target < lt) hi = lt - 1;
            else if (target > gt) lo = gt + 1;
            else return pivot;
        }
    }
};''',
      'python': r'''class Solution:
    def findKthLargest(self, nums, k):
        target = len(nums) - k
        lo, hi = 0, len(nums) - 1
        while True:
            pivot = nums[random.randint(lo, hi)]
            lt, i, gt = lo, lo, hi
            while i <= gt:
                if nums[i] > pivot:
                    nums[lt], nums[i] = nums[i], nums[lt]
                    lt += 1
                    i += 1
                elif nums[i] < pivot:
                    nums[i], nums[gt] = nums[gt], nums[i]
                    gt -= 1
                else:
                    i += 1
            if target < lt:
                hi = lt - 1
            elif target > gt:
                lo = gt + 1
            else:
                return pivot''',
      'java': r'''class Solution {
    public int findKthLargest(int[] nums, int k) {
        int target = nums.length - k;
        int lo = 0, hi = nums.length - 1;
        Random rnd = new Random();
        while (true) {
            int pivot = nums[lo + rnd.nextInt(hi - lo + 1)];
            int lt = lo, i = lo, gt = hi;
            while (i <= gt) {
                if (nums[i] > pivot) {
                    int t = nums[lt]; nums[lt] = nums[i]; nums[i] = t;
                    lt++; i++;
                } else if (nums[i] < pivot) {
                    int t = nums[i]; nums[i] = nums[gt]; nums[gt] = t;
                    gt--;
                } else {
                    i++;
                }
            }
            if (target < lt) hi = lt - 1;
            else if (target > gt) lo = gt + 1;
            else return pivot;
        }
    }
}''',
      'javascript': r'''var findKthLargest = function(nums, k) {
    const target = nums.length - k;
    let lo = 0, hi = nums.length - 1;
    while (true) {
        const pivot = nums[lo + Math.floor(Math.random() * (hi - lo + 1))];
        let lt = lo, i = lo, gt = hi;
        while (i <= gt) {
            if (nums[i] > pivot) {
                [nums[lt], nums[i]] = [nums[i], nums[lt]];
                lt++; i++;
            } else if (nums[i] < pivot) {
                [nums[i], nums[gt]] = [nums[gt], nums[i]];
                gt--;
            } else {
                i++;
            }
        }
        if (target < lt) hi = lt - 1;
        else if (target > gt) lo = gt + 1;
        else return pivot;
    }
};''',
      'go': r'''func findKthLargest(nums []int, k int) int {
	target := len(nums) - k
	lo, hi := 0, len(nums)-1
	for {
		pivot := nums[lo+rand.Intn(hi-lo+1)]
		lt, i, gt := lo, lo, hi
		for i <= gt {
			if nums[i] > pivot {
				nums[lt], nums[i] = nums[i], nums[lt]
				lt++
				i++
			} else if nums[i] < pivot {
				nums[i], nums[gt] = nums[gt], nums[i]
				gt--
			} else {
				i++
			}
		}
		if target < lt {
			hi = lt - 1
		} else if target > gt {
			lo = gt + 1
		} else {
			return pivot
		}
	}
}''',
      'php': r'''class Solution {
    function findKthLargest($nums, $k) {
        $target = count($nums) - $k;
        $lo = 0;
        $hi = count($nums) - 1;
        while (true) {
            $pivot = $nums[random_int($lo, $hi)];
            $lt = $lo; $i = $lo; $gt = $hi;
            while ($i <= $gt) {
                if ($nums[$i] > $pivot) {
                    [$nums[$lt], $nums[$i]] = [$nums[$i], $nums[$lt]];
                    $lt++; $i++;
                } elseif ($nums[$i] < $pivot) {
                    [$nums[$i], $nums[$gt]] = [$nums[$gt], $nums[$i]];
                    $gt--;
                } else {
                    $i++;
                }
            }
            if ($target < $lt) $hi = $lt - 1;
            elseif ($target > $gt) $lo = $gt + 1;
            else return $pivot;
        }
    }
}''',
      'typescript':
          r'''function findKthLargest(nums: number[], k: number): number {
    const target = nums.length - k;
    let lo = 0, hi = nums.length - 1;
    while (true) {
        const pivot = nums[lo + Math.floor(Math.random() * (hi - lo + 1))];
        let lt = lo, i = lo, gt = hi;
        while (i <= gt) {
            if (nums[i] > pivot) {
                [nums[lt], nums[i]] = [nums[i], nums[lt]];
                lt++; i++;
            } else if (nums[i] < pivot) {
                [nums[i], nums[gt]] = [nums[gt], nums[i]];
                gt--;
            } else {
                i++;
            }
        }
        if (target < lt) hi = lt - 1;
        else if (target > gt) lo = gt + 1;
        else return pivot;
    }
}''',
      'ruby': r'''def find_kth_largest(nums, k)
  target = nums.length - k
  lo, hi = 0, nums.length - 1
  loop do
    pivot = nums[rand(lo..hi)]
    lt, i, gt = lo, lo, hi
    while i <= gt
      if nums[i] > pivot
        nums[lt], nums[i] = nums[i], nums[lt]
        lt += 1
        i += 1
      elsif nums[i] < pivot
        nums[i], nums[gt] = nums[gt], nums[i]
        gt -= 1
      else
        i += 1
      end
    end
    if target < lt
      hi = lt - 1
    elsif target > gt
      lo = gt + 1
    else
      return pivot
    end
  end
end''',
      'rust': r'''impl Solution {
    pub fn find_kth_largest(nums: Vec<i32>, k: i32) -> i32 {
        let mut nums = nums;
        let target = nums.len() - k as usize;
        let mut lo = 0usize;
        let mut hi = nums.len() - 1;
        loop {
            let pivot = nums[lo + (rand::random::<usize>() % (hi - lo + 1))];
            let (mut lt, mut i, mut gt) = (lo, lo, hi);
            while i <= gt {
                if nums[i] > pivot {
                    nums.swap(lt, i);
                    lt += 1;
                    i += 1;
                } else if nums[i] < pivot {
                    nums.swap(i, gt);
                    if gt == 0 { break; }
                    gt -= 1;
                } else {
                    i += 1;
                }
            }
            if target < lt {
                hi = lt - 1;
            } else if target > gt {
                lo = gt + 1;
            } else {
                return pivot;
            }
        }
    }
}''',
      'kotlin': r'''class Solution {
    fun findKthLargest(nums: IntArray, k: Int): Int {
        val target = nums.size - k
        var lo = 0
        var hi = nums.size - 1
        while (true) {
            val pivot = nums[lo + (Math.random() * (hi - lo + 1)).toInt()]
            var lt = lo
            var i = lo
            var gt = hi
            while (i <= gt) {
                if (nums[i] > pivot) {
                    val t = nums[lt]; nums[lt] = nums[i]; nums[i] = t
                    lt++; i++
                } else if (nums[i] < pivot) {
                    val t = nums[i]; nums[i] = nums[gt]; nums[gt] = t
                    gt--
                } else {
                    i++
                }
            }
            if (target < lt) hi = lt - 1
            else if (target > gt) lo = gt + 1
            else return pivot
        }
    }
}''',
      'swift': r'''class Solution {
    func findKthLargest(_ nums: [Int], _ k: Int) -> Int {
        var nums = nums
        let target = nums.count - k
        var lo = 0
        var hi = nums.count - 1
        while true {
            let pivot = nums[lo + Int.random(in: 0...(hi - lo))]
            var lt = lo
            var i = lo
            var gt = hi
            while i <= gt {
                if nums[i] > pivot {
                    nums.swapAt(lt, i)
                    lt += 1
                    i += 1
                } else if nums[i] < pivot {
                    nums.swapAt(i, gt)
                    gt -= 1
                } else {
                    i += 1
                }
            }
            if target < lt {
                hi = lt - 1
            } else if target > gt {
                lo = gt + 1
            } else {
                return pivot
            }
        }
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-221',
    number: 221,
    title: "Maximal Square",
    titleZh: "最大正方形",
    slug: 'maximal-square',
    type: LeetCodeType.dynamicProgramming,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/221-MaximalSquare.go',
    annotationZh: r'''核心思路：动态规划。定义 dp[i][j] 表示以 (i,j) 为右下角的最大全 1 正方形的边长。若 matrix[i][j] 为 '0'，则 dp[i][j]=0；若为 '1'，则 dp[i][j] = 1 + min(dp[i-1][j], dp[i][j-1], dp[i-1][j-1])，即由左、上、左上三个相邻位置的最小边长决定当前正方形能扩展多大。遍历过程中维护最大边长 maxSide，最终返回 maxSide * maxSide。

关键步骤：使用 (m+1) x (n+1) 的二维数组避免边界判断，从 1 开始遍历；每格根据字符更新 dp 并同步更新最大值。

复杂度：时间复杂度 O(m*n)，空间复杂度 O(m*n)，可进一步优化为一维滚动数组达到 O(n)。''',
    annotationEn: r'''Core idea: dynamic programming. Let dp[i][j] be the side length of the largest all-1 square whose bottom-right corner is (i, j). If matrix[i][j] is '0', dp[i][j] = 0. Otherwise dp[i][j] = 1 + min(dp[i-1][j], dp[i][j-1], dp[i-1][j-1]), because the square can extend only as far as the smallest of its left, top, and top-left neighbors allows. Track the maximum side length maxSide during the traversal and return maxSide * maxSide.

Key steps: allocate a (m+1) x (n+1) table to avoid boundary checks, iterate from index 1, update dp from the character value, and refresh the maximum. Complexity: O(m*n) time and O(m*n) space, which can be reduced to O(n) with a rolling one-dimensional array.''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    int maximalSquare(vector<vector<char>>& matrix) {
        int m = matrix.size(), n = matrix[0].size();
        vector<vector<int>> dp(m + 1, vector<int>(n + 1, 0));
        int maxSide = 0;
        for (int i = 1; i <= m; ++i) {
            for (int j = 1; j <= n; ++j) {
                if (matrix[i - 1][j - 1] == '1') {
                    dp[i][j] = 1 + min({dp[i - 1][j], dp[i][j - 1], dp[i - 1][j - 1]});
                    maxSide = max(maxSide, dp[i][j]);
                }
            }
        }
        return maxSide * maxSide;
    }
};''',
      'python': r'''class Solution:
    def maximalSquare(self, matrix: List[List[str]]) -> int:
        m, n = len(matrix), len(matrix[0])
        dp = [[0] * (n + 1) for _ in range(m + 1)]
        max_side = 0
        for i in range(1, m + 1):
            for j in range(1, n + 1):
                if matrix[i - 1][j - 1] == '1':
                    dp[i][j] = 1 + min(dp[i - 1][j], dp[i][j - 1], dp[i - 1][j - 1])
                    max_side = max(max_side, dp[i][j])
        return max_side * max_side''',
      'java': r'''class Solution {
    public int maximalSquare(char[][] matrix) {
        int m = matrix.length, n = matrix[0].length;
        int[][] dp = new int[m + 1][n + 1];
        int maxSide = 0;
        for (int i = 1; i <= m; i++) {
            for (int j = 1; j <= n; j++) {
                if (matrix[i - 1][j - 1] == '1') {
                    dp[i][j] = 1 + Math.min(dp[i - 1][j], Math.min(dp[i][j - 1], dp[i - 1][j - 1]));
                    maxSide = Math.max(maxSide, dp[i][j]);
                }
            }
        }
        return maxSide * maxSide;
    }
}''',
      'javascript': r'''/**
 * @param {character[][]} matrix
 * @return {number}
 */
var maximalSquare = function(matrix) {
    const m = matrix.length, n = matrix[0].length;
    const dp = Array.from({ length: m + 1 }, () => new Array(n + 1).fill(0));
    let maxSide = 0;
    for (let i = 1; i <= m; i++) {
        for (let j = 1; j <= n; j++) {
            if (matrix[i - 1][j - 1] === '1') {
                dp[i][j] = 1 + Math.min(dp[i - 1][j], dp[i][j - 1], dp[i - 1][j - 1]);
                maxSide = Math.max(maxSide, dp[i][j]);
            }
        }
    }
    return maxSide * maxSide;
};''',
      'go': r'''func maximalSquare(matrix [][]byte) int {
    m, n := len(matrix), len(matrix[0])
    dp := make([][]int, m+1)
    for i := range dp {
        dp[i] = make([]int, n+1)
    }
    maxSide := 0
    for i := 1; i <= m; i++ {
        for j := 1; j <= n; j++ {
            if matrix[i-1][j-1] == '1' {
                dp[i][j] = 1 + min(dp[i-1][j], min(dp[i][j-1], dp[i-1][j-1]))
                if dp[i][j] > maxSide {
                    maxSide = dp[i][j]
                }
            }
        }
    }
    return maxSide * maxSide
}

func min(a, b int) int {
    if a < b {
        return a
    }
    return b
}''',
      'php': r'''class Solution {
    /**
     * @param String[][] $matrix
     * @return Integer
     */
    function maximalSquare($matrix) {
        $m = count($matrix);
        $n = count($matrix[0]);
        $dp = array_fill(0, $m + 1, array_fill(0, $n + 1, 0));
        $maxSide = 0;
        for ($i = 1; $i <= $m; $i++) {
            for ($j = 1; $j <= $n; $j++) {
                if ($matrix[$i - 1][$j - 1] === '1') {
                    $dp[$i][$j] = 1 + min($dp[$i - 1][$j], $dp[$i][$j - 1], $dp[$i - 1][$j - 1]);
                    $maxSide = max($maxSide, $dp[$i][$j]);
                }
            }
        }
        return $maxSide * $maxSide;
    }
}''',
      'typescript': r'''function maximalSquare(matrix: string[][]): number {
    const m = matrix.length, n = matrix[0].length;
    const dp: number[][] = Array.from({ length: m + 1 }, () => new Array<number>(n + 1).fill(0));
    let maxSide = 0;
    for (let i = 1; i <= m; i++) {
        for (let j = 1; j <= n; j++) {
            if (matrix[i - 1][j - 1] === '1') {
                dp[i][j] = 1 + Math.min(dp[i - 1][j], dp[i][j - 1], dp[i - 1][j - 1]);
                maxSide = Math.max(maxSide, dp[i][j]);
            }
        }
    }
    return maxSide * maxSide;
}''',
      'ruby': r'''# @param {Character[][]} matrix
# @return {Integer}
def maximal_square(matrix)
  m = matrix.length
  n = matrix[0].length
  dp = Array.new(m + 1) { Array.new(n + 1, 0) }
  max_side = 0
  (1..m).each do |i|
    (1..n).each do |j|
      if matrix[i - 1][j - 1] == '1'
        dp[i][j] = 1 + [dp[i - 1][j], dp[i][j - 1], dp[i - 1][j - 1]].min
        max_side = dp[i][j] if dp[i][j] > max_side
      end
    end
  end
  max_side * max_side
end''',
      'rust': r'''impl Solution {
    pub fn maximal_square(matrix: Vec<Vec<char>>) -> i32 {
        let m = matrix.len();
        let n = matrix[0].len();
        let mut dp = vec![vec![0i32; n + 1]; m + 1];
        let mut max_side = 0;
        for i in 1..=m {
            for j in 1..=n {
                if matrix[i - 1][j - 1] == '1' {
                    dp[i][j] = 1 + dp[i - 1][j].min(dp[i][j - 1]).min(dp[i - 1][j - 1]);
                    if dp[i][j] > max_side {
                        max_side = dp[i][j];
                    }
                }
            }
        }
        max_side * max_side
    }
}''',
      'kotlin': r'''class Solution {
    fun maximalSquare(matrix: Array<CharArray>): Int {
        val m = matrix.size
        val n = matrix[0].size
        val dp = Array(m + 1) { IntArray(n + 1) }
        var maxSide = 0
        for (i in 1..m) {
            for (j in 1..n) {
                if (matrix[i - 1][j - 1] == '1') {
                    dp[i][j] = 1 + minOf(dp[i - 1][j], dp[i][j - 1], dp[i - 1][j - 1])
                    maxSide = maxOf(maxSide, dp[i][j])
                }
            }
        }
        return maxSide * maxSide
    }
}''',
      'swift': r'''class Solution {
    func maximalSquare(_ matrix: [[Character]]) -> Int {
        let m = matrix.count
        let n = matrix[0].count
        var dp = Array(repeating: Array(repeating: 0, count: n + 1), count: m + 1)
        var maxSide = 0
        for i in 1...m {
            for j in 1...n {
                if matrix[i - 1][j - 1] == "1" {
                    dp[i][j] = 1 + min(dp[i - 1][j], dp[i][j - 1], dp[i - 1][j - 1])
                    maxSide = max(maxSide, dp[i][j])
                }
            }
        }
        return maxSide * maxSide
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-226',
    number: 226,
    title: "Invert Binary Tree",
    titleZh: "翻转二叉树",
    slug: 'invert-binary-tree',
    type: LeetCodeType.tree,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/226-InvertBinaryTree.go',
    annotationZh: r'''核心思路：递归地交换每个节点的左右子树。对当前节点，先递归翻转左子树和右子树，再交换 root.left 与 root.right；若节点为空则直接返回 null。关键步骤：1) 处理空节点作为递归终止条件；2) 递归翻转左右子树；3) 交换左右指针；4) 返回当前根节点。由于每个节点只访问一次，时间复杂度为 O(n)，n 为节点数；递归调用栈深度等于树高，空间复杂度为 O(h)，最坏情况下（链状树）为 O(n)，平均为 O(log n)。该解法简洁且适用于所有二叉树形态。''',
    annotationEn: r'''Core idea: recursively invert every node by swapping its left and right subtrees. For the current node, first recursively invert the left and right children, then swap root.left and root.right; if the node is null, return null immediately. Key steps: 1) treat a null node as the base case; 2) recursively invert both subtrees; 3) swap the left and right pointers; 4) return the current root. Each node is visited exactly once, so the time complexity is O(n), where n is the number of nodes. The recursion stack depth equals the tree height, giving O(h) space, which is O(n) in the worst case (a skewed tree) and O(log n) on average. This approach is concise and works for any binary tree shape.''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    TreeNode* invertTree(TreeNode* root) {
        if (!root) return nullptr;
        TreeNode* left = invertTree(root->left);
        TreeNode* right = invertTree(root->right);
        root->left = right;
        root->right = left;
        return root;
    }
};''',
      'python': r'''class Solution:
    def invertTree(self, root: Optional[TreeNode]) -> Optional[TreeNode]:
        if not root:
            return None
        root.left, root.right = self.invertTree(root.right), self.invertTree(root.left)
        return root''',
      'java': r'''class Solution {
    public TreeNode invertTree(TreeNode root) {
        if (root == null) return null;
        TreeNode left = invertTree(root.left);
        TreeNode right = invertTree(root.right);
        root.left = right;
        root.right = left;
        return root;
    }
}''',
      'javascript': r'''/**
 * @param {TreeNode} root
 * @return {TreeNode}
 */
var invertTree = function(root) {
    if (!root) return null;
    const left = invertTree(root.left);
    const right = invertTree(root.right);
    root.left = right;
    root.right = left;
    return root;
};''',
      'go': r'''func invertTree(root *TreeNode) *TreeNode {
    if root == nil {
        return nil
    }
    left := invertTree(root.Left)
    right := invertTree(root.Right)
    root.Left = right
    root.Right = left
    return root
}''',
      'php': r'''class Solution {
    /**
     * @param TreeNode $root
     * @return TreeNode
     */
    function invertTree($root) {
        if ($root === null) return null;
        $left = $this->invertTree($root->left);
        $right = $this->invertTree($root->right);
        $root->left = $right;
        $root->right = $left;
        return $root;
    }
}''',
      'typescript':
          r'''function invertTree(root: TreeNode | null): TreeNode | null {
    if (!root) return null;
    const left = invertTree(root.left);
    const right = invertTree(root.right);
    root.left = right;
    root.right = left;
    return root;
}''',
      'ruby': r'''def invert_tree(root)
  return nil if root.nil?
  left = invert_tree(root.left)
  right = invert_tree(root.right)
  root.left = right
  root.right = left
  root
end''',
      'rust': r'''impl Solution {
    pub fn invert_tree(root: Option<Rc<RefCell<TreeNode>>>) -> Option<Rc<RefCell<TreeNode>>> {
        if let Some(node) = root {
            let left = Self::invert_tree(node.borrow().left.clone());
            let right = Self::invert_tree(node.borrow().right.clone());
            node.borrow_mut().left = right;
            node.borrow_mut().right = left;
            Some(node)
        } else {
            None
        }
    }
}''',
      'kotlin': r'''class Solution {
    fun invertTree(root: TreeNode?): TreeNode? {
        if (root == null) return null
        val left = invertTree(root.left)
        val right = invertTree(root.right)
        root.left = right
        root.right = left
        return root
    }
}''',
      'swift': r'''class Solution {
    func invertTree(_ root: TreeNode?) -> TreeNode? {
        guard let root = root else { return nil }
        let left = invertTree(root.left)
        let right = invertTree(root.right)
        root.left = right
        root.right = left
        return root
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-230',
    number: 230,
    title: "Kth Smallest Element in a BST",
    titleZh: "二叉搜索树中第K小的元素",
    slug: 'kth-smallest-element-in-a-bst',
    type: LeetCodeType.tree,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/230-KthSmallestElementInABST.go',
    annotationZh: r'''核心思路：利用二叉搜索树的中序遍历结果是有序序列这一性质。进行中序遍历，访问节点的顺序即为升序。使用迭代方式模拟递归，用栈保存路径，避免递归深度问题。

关键步骤：
1. 初始化栈和当前节点指针。
2. 当当前节点不为空或栈不为空时循环：
   - 将当前节点及其所有左子节点依次入栈，直到没有左子节点。
   - 弹出栈顶节点，计数器加一。
   - 若计数器等于 k，返回该节点的值。
   - 将当前节点指向其右子节点，继续遍历。

时间复杂度：O(H + k)，其中 H 是树的高度，最坏情况下 O(n)。空间复杂度：O(H)，用于栈存储。''',
    annotationEn: r'''Core idea: The inorder traversal of a BST yields nodes in ascending order. We can perform an iterative inorder traversal using a stack to avoid recursion depth issues.

Key steps:
1. Initialize a stack and a current node pointer.
2. While current is not null or stack is not empty:
   - Push current and all its left descendants onto the stack until no left child remains.
   - Pop the top node and increment a counter.
   - If the counter equals k, return the node's value.
   - Set current to the popped node's right child and continue.

Time complexity: O(H + k), where H is the tree height, worst-case O(n). Space complexity: O(H) for the stack.''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    int kthSmallest(TreeNode* root, int k) {
        stack<TreeNode*> st;
        TreeNode* cur = root;
        while (cur || !st.empty()) {
            while (cur) {
                st.push(cur);
                cur = cur->left;
            }
            cur = st.top(); st.pop();
            if (--k == 0) return cur->val;
            cur = cur->right;
        }
        return -1;
    }
};''',
      'python': r'''class Solution:
    def kthSmallest(self, root: Optional[TreeNode], k: int) -> int:
        stack = []
        cur = root
        while cur or stack:
            while cur:
                stack.append(cur)
                cur = cur.left
            cur = stack.pop()
            k -= 1
            if k == 0:
                return cur.val
            cur = cur.right
        return -1''',
      'java': r'''class Solution {
    public int kthSmallest(TreeNode root, int k) {
        Deque<TreeNode> stack = new ArrayDeque<>();
        TreeNode cur = root;
        while (cur != null || !stack.isEmpty()) {
            while (cur != null) {
                stack.push(cur);
                cur = cur.left;
            }
            cur = stack.pop();
            if (--k == 0) return cur.val;
            cur = cur.right;
        }
        return -1;
    }
}''',
      'javascript': r'''var kthSmallest = function(root, k) {
    const stack = [];
    let cur = root;
    while (cur || stack.length) {
        while (cur) {
            stack.push(cur);
            cur = cur.left;
        }
        cur = stack.pop();
        if (--k === 0) return cur.val;
        cur = cur.right;
    }
    return -1;
};''',
      'go': r'''func kthSmallest(root *TreeNode, k int) int {
    stack := []*TreeNode{}
    cur := root
    for cur != nil || len(stack) > 0 {
        for cur != nil {
            stack = append(stack, cur)
            cur = cur.Left
        }
        cur = stack[len(stack)-1]
        stack = stack[:len(stack)-1]
        k--
        if k == 0 {
            return cur.Val
        }
        cur = cur.Right
    }
    return -1
}''',
      'php': r'''class Solution {
    function kthSmallest($root, $k) {
        $stack = [];
        $cur = $root;
        while ($cur !== null || !empty($stack)) {
            while ($cur !== null) {
                $stack[] = $cur;
                $cur = $cur->left;
            }
            $cur = array_pop($stack);
            if (--$k === 0) return $cur->val;
            $cur = $cur->right;
        }
        return -1;
    }
}''',
      'typescript':
          r'''function kthSmallest(root: TreeNode | null, k: number): number {
    const stack: TreeNode[] = [];
    let cur = root;
    while (cur || stack.length) {
        while (cur) {
            stack.push(cur);
            cur = cur.left;
        }
        cur = stack.pop()!;
        if (--k === 0) return cur.val;
        cur = cur.right;
    }
    return -1;
}''',
      'ruby': r'''def kth_smallest(root, k)
  stack = []
  cur = root
  while cur || !stack.empty?
    while cur
      stack.push(cur)
      cur = cur.left
    end
    cur = stack.pop
    k -= 1
    return cur.val if k == 0
    cur = cur.right
  end
  -1
end''',
      'rust': r'''impl Solution {
    pub fn kth_smallest(root: Option<Rc<RefCell<TreeNode>>>, k: i32) -> i32 {
        let mut stack = Vec::new();
        let mut cur = root;
        let mut k = k;
        while cur.is_some() || !stack.is_empty() {
            while let Some(node) = cur {
                cur = node.borrow().left.clone();
                stack.push(node);
            }
            let node = stack.pop().unwrap();
            k -= 1;
            if k == 0 {
                return node.borrow().val;
            }
            cur = node.borrow().right.clone();
        }
        -1
    }
}''',
      'kotlin': r'''class Solution {
    fun kthSmallest(root: TreeNode?, k: Int): Int {
        val stack = ArrayDeque<TreeNode>()
        var cur = root
        var kk = k
        while (cur != null || stack.isNotEmpty()) {
            while (cur != null) {
                stack.push(cur)
                cur = cur.left
            }
            cur = stack.pop()
            if (--kk == 0) return cur.`val`
            cur = cur.right
        }
        return -1
    }
}''',
      'swift': r'''class Solution {
    func kthSmallest(_ root: TreeNode?, _ k: Int) -> Int {
        var stack = [TreeNode]()
        var cur = root
        var k = k
        while cur != nil || !stack.isEmpty {
            while let node = cur {
                stack.append(node)
                cur = node.left
            }
            let node = stack.removeLast()
            k -= 1
            if k == 0 { return node.val }
            cur = node.right
        }
        return -1
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-234',
    number: 234,
    title: "Palindrome Linked List",
    titleZh: "回文链表",
    slug: 'palindrome-linked-list',
    type: LeetCodeType.linkedList,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/234-PalindromeLinkedList.go',
    annotationZh: r'''核心思路：先用快慢指针找到链表中点，同时把前半部分反转；随后从两端向中间逐一比较节点值。关键步骤：1) 快指针每次走两步、慢指针走一步，边遍历边反转前半段；2) 循环结束后，若链表长度为奇数，慢指针需再前进一步跳过中间节点；3) 比较反转后的前半段与后半段，任一值不同即返回 false。时间复杂度 O(n)，只遍历链表常数次；空间复杂度 O(1)，仅使用若干指针变量，满足进阶要求。注意比较时无需恢复链表结构。''',
    annotationEn: r'''Core idea: use a fast/slow pointer pair to locate the middle of the list while reversing the first half on the fly. Then compare the reversed first half with the second half node by node. Steps: 1) advance fast by two and slow by one, reversing links behind slow; 2) after the loop, if the list length is odd, move slow one step forward to skip the middle node; 3) walk both halves together and return false on the first mismatch. Time complexity is O(n) since the list is traversed a constant number of times, and space complexity is O(1) because only a few pointer variables are used, satisfying the follow-up requirement. Restoring the list is unnecessary for correctness.''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    bool isPalindrome(ListNode* head) {
        ListNode *slow = head, *fast = head, *prev = nullptr;
        while (fast && fast->next) {
            fast = fast->next->next;
            ListNode* next = slow->next;
            slow->next = prev;
            prev = slow;
            slow = next;
        }
        if (fast) slow = slow->next;
        while (prev && slow) {
            if (prev->val != slow->val) return false;
            prev = prev->next;
            slow = slow->next;
        }
        return true;
    }
};''',
      'python': r'''class Solution:
    def isPalindrome(self, head: Optional[ListNode]) -> bool:
        slow = fast = head
        prev = None
        while fast and fast.next:
            fast = fast.next.next
            nxt = slow.next
            slow.next = prev
            prev = slow
            slow = nxt
        if fast:
            slow = slow.next
        while prev and slow:
            if prev.val != slow.val:
                return False
            prev = prev.next
            slow = slow.next
        return True''',
      'java': r'''class Solution {
    public boolean isPalindrome(ListNode head) {
        ListNode slow = head, fast = head, prev = null;
        while (fast != null && fast.next != null) {
            fast = fast.next.next;
            ListNode next = slow.next;
            slow.next = prev;
            prev = slow;
            slow = next;
        }
        if (fast != null) slow = slow.next;
        while (prev != null && slow != null) {
            if (prev.val != slow.val) return false;
            prev = prev.next;
            slow = slow.next;
        }
        return true;
    }
}''',
      'javascript': r'''var isPalindrome = function(head) {
    let slow = head, fast = head, prev = null;
    while (fast && fast.next) {
        fast = fast.next.next;
        const next = slow.next;
        slow.next = prev;
        prev = slow;
        slow = next;
    }
    if (fast) slow = slow.next;
    while (prev && slow) {
        if (prev.val !== slow.val) return false;
        prev = prev.next;
        slow = slow.next;
    }
    return true;
};''',
      'go': r'''func isPalindrome(head *ListNode) bool {
	slow, fast, prev := head, head, (*ListNode)(nil)
	for fast != nil && fast.Next != nil {
		fast = fast.Next.Next
		next := slow.Next
		slow.Next = prev
		prev = slow
		slow = next
	}
	if fast != nil {
		slow = slow.Next
	}
	for prev != nil && slow != nil {
		if prev.Val != slow.Val {
			return false
		}
		prev = prev.Next
		slow = slow.Next
	}
	return true
}''',
      'php': r'''class Solution {
    function isPalindrome($head) {
        $slow = $head;
        $fast = $head;
        $prev = null;
        while ($fast !== null && $fast->next !== null) {
            $fast = $fast->next->next;
            $next = $slow->next;
            $slow->next = $prev;
            $prev = $slow;
            $slow = $next;
        }
        if ($fast !== null) {
            $slow = $slow->next;
        }
        while ($prev !== null && $slow !== null) {
            if ($prev->val !== $slow->val) {
                return false;
            }
            $prev = $prev->next;
            $slow = $slow->next;
        }
        return true;
    }
}''',
      'typescript': r'''function isPalindrome(head: ListNode | null): boolean {
    let slow: ListNode | null = head;
    let fast: ListNode | null = head;
    let prev: ListNode | null = null;
    while (fast && fast.next) {
        fast = fast.next.next;
        const next = slow!.next;
        slow!.next = prev;
        prev = slow;
        slow = next;
    }
    if (fast) slow = slow!.next;
    while (prev && slow) {
        if (prev.val !== slow.val) return false;
        prev = prev.next;
        slow = slow.next;
    }
    return true;
}''',
      'ruby': r'''def is_palindrome(head)
  slow = head
  fast = head
  prev = nil
  while fast && fast.next
    fast = fast.next.next
    nxt = slow.next
    slow.next = prev
    prev = slow
    slow = nxt
  end
  slow = slow.next if fast
  while prev && slow
    return false if prev.val != slow.val
    prev = prev.next
    slow = slow.next
  end
  true
end''',
      'rust': r'''impl Solution {
    pub fn is_palindrome(head: Option<Box<ListNode>>) -> bool {
        let mut vals = Vec::new();
        let mut cur = head.as_ref();
        while let Some(node) = cur {
            vals.push(node.val);
            cur = node.next.as_ref();
        }
        let (mut i, mut j) = (0usize, vals.len().saturating_sub(1));
        while i < j {
            if vals[i] != vals[j] {
                return false;
            }
            i += 1;
            j -= 1;
        }
        true
    }
}''',
      'kotlin': r'''class Solution {
    fun isPalindrome(head: ListNode?): Boolean {
        var slow = head
        var fast = head
        var prev: ListNode? = null
        while (fast?.next != null) {
            fast = fast.next?.next
            val next = slow?.next
            slow?.next = prev
            prev = slow
            slow = next
        }
        if (fast != null) slow = slow?.next
        while (prev != null && slow != null) {
            if (prev.`val` != slow.`val`) return false
            prev = prev.next
            slow = slow.next
        }
        return true
    }
}''',
      'swift': r'''class Solution {
    func isPalindrome(_ head: ListNode?) -> Bool {
        var slow = head
        var fast = head
        var prev: ListNode? = nil
        while fast != nil && fast?.next != nil {
            fast = fast?.next?.next
            let next = slow?.next
            slow?.next = prev
            prev = slow
            slow = next
        }
        if fast != nil {
            slow = slow?.next
        }
        while prev != nil && slow != nil {
            if prev!.val != slow!.val { return false }
            prev = prev?.next
            slow = slow?.next
        }
        return true
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-236',
    number: 236,
    title: "Lowest Common Ancestor of a Binary Tree",
    titleZh: "二叉树的最近公共祖先",
    slug: 'lowest-common-ancestor-of-a-binary-tree',
    type: LeetCodeType.tree,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/236-LowestCommonAncestorOfABinaryTree.go',
    annotationZh: r'''核心思路：后序遍历（DFS）自底向上查找。若当前节点为空，或等于 p、q 之一，直接返回当前节点。否则递归求左右子树的结果 left 与 right。若 left 和 right 都非空，说明 p、q 分别位于两侧，当前节点即为最低公共祖先，返回当前节点；若只有一侧非空，则返回该侧结果；若都为空返回空。关键点：允许节点是自身的后代，因此遇到 p 或 q 立即返回，无需继续向下搜索。时间复杂度 O(n)，每个节点最多访问一次；空间复杂度 O(h)，h 为树高，最坏（链状树）为 O(n)，递归栈开销。''',
    annotationEn: r'''Core idea: post-order DFS that searches bottom-up. If the current node is null or equals p or q, return it immediately. Otherwise recurse on the left and right subtrees to get left and right results. If both are non-null, p and q lie in different subtrees, so the current node is the lowest common ancestor; return it. If only one side is non-null, return that side; if both are null, return null. Key point: a node may be a descendant of itself, so returning immediately upon hitting p or q is correct and avoids unnecessary traversal. Time complexity is O(n) since each node is visited at most once. Space complexity is O(h) for the recursion stack, where h is the tree height, which is O(n) in the worst case of a skewed tree.''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    TreeNode* lowestCommonAncestor(TreeNode* root, TreeNode* p, TreeNode* q) {
        if (!root || root == p || root == q) return root;
        TreeNode* left = lowestCommonAncestor(root->left, p, q);
        TreeNode* right = lowestCommonAncestor(root->right, p, q);
        if (left && right) return root;
        return left ? left : right;
    }
};''',
      'python': r'''class Solution:
    def lowestCommonAncestor(self, root: 'TreeNode', p: 'TreeNode', q: 'TreeNode') -> 'TreeNode':
        if not root or root is p or root is q:
            return root
        left = self.lowestCommonAncestor(root.left, p, q)
        right = self.lowestCommonAncestor(root.right, p, q)
        if left and right:
            return root
        return left if left else right''',
      'java': r'''class Solution {
    public TreeNode lowestCommonAncestor(TreeNode root, TreeNode p, TreeNode q) {
        if (root == null || root == p || root == q) return root;
        TreeNode left = lowestCommonAncestor(root.left, p, q);
        TreeNode right = lowestCommonAncestor(root.right, p, q);
        if (left != null && right != null) return root;
        return left != null ? left : right;
    }
}''',
      'javascript': r'''/**
 * @param {TreeNode} root
 * @param {TreeNode} p
 * @param {TreeNode} q
 * @return {TreeNode}
 */
var lowestCommonAncestor = function(root, p, q) {
    if (!root || root === p || root === q) return root;
    const left = lowestCommonAncestor(root.left, p, q);
    const right = lowestCommonAncestor(root.right, p, q);
    if (left && right) return root;
    return left ? left : right;
};''',
      'go': r'''func lowestCommonAncestor(root, p, q *TreeNode) *TreeNode {
    if root == nil || root == p || root == q {
        return root
    }
    left := lowestCommonAncestor(root.Left, p, q)
    right := lowestCommonAncestor(root.Right, p, q)
    if left != nil && right != nil {
        return root
    }
    if left != nil {
        return left
    }
    return right
}''',
      'php': r'''class Solution {
    /**
     * @param TreeNode $root
     * @param TreeNode $p
     * @param TreeNode $q
     * @return TreeNode
     */
    function lowestCommonAncestor($root, $p, $q) {
        if ($root === null || $root === $p || $root === $q) return $root;
        $left = $this->lowestCommonAncestor($root->left, $p, $q);
        $right = $this->lowestCommonAncestor($root->right, $p, $q);
        if ($left !== null && $right !== null) return $root;
        return $left !== null ? $left : $right;
    }
}''',
      'typescript': r'''function lowestCommonAncestor(root: TreeNode | null, p: TreeNode | null, q: TreeNode | null): TreeNode | null {
    if (!root || root === p || root === q) return root;
    const left = lowestCommonAncestor(root.left, p, q);
    const right = lowestCommonAncestor(root.right, p, q);
    if (left && right) return root;
    return left ? left : right;
}''',
      'ruby': r'''def lowest_common_ancestor(root, p, q)
  return root if root.nil? || root == p || root == q
  left = lowest_common_ancestor(root.left, p, q)
  right = lowest_common_ancestor(root.right, p, q)
  return root if left && right
  left || right
end''',
      'rust': r'''use std::rc::Rc;
use std::cell::RefCell;

impl Solution {
    pub fn lowest_common_ancestor(
        root: Option<Rc<RefCell<TreeNode>>>,
        p: Option<Rc<RefCell<TreeNode>>>,
        q: Option<Rc<RefCell<TreeNode>>>,
    ) -> Option<Rc<RefCell<TreeNode>>> {
        let node = root?;
        if Some(&node) == p.as_ref() || Some(&node) == q.as_ref() {
            return Some(node);
        }
        let left = Self::lowest_common_ancestor(node.borrow().left.clone(), p.clone(), q.clone());
        let right = Self::lowest_common_ancestor(node.borrow().right.clone(), p.clone(), q.clone());
        if left.is_some() && right.is_some() {
            return Some(node);
        }
        left.or(right)
    }
}''',
      'kotlin': r'''class Solution {
    fun lowestCommonAncestor(root: TreeNode?, p: TreeNode?, q: TreeNode?): TreeNode? {
        if (root == null || root === p || root === q) return root
        val left = lowestCommonAncestor(root.left, p, q)
        val right = lowestCommonAncestor(root.right, p, q)
        if (left != null && right != null) return root
        return left ?: right
    }
}''',
      'swift': r'''class Solution {
    func lowestCommonAncestor(_ root: TreeNode?, _ p: TreeNode?, _ q: TreeNode?) -> TreeNode? {
        guard let root = root else { return nil }
        if root === p || root === q { return root }
        let left = lowestCommonAncestor(root.left, p, q)
        let right = lowestCommonAncestor(root.right, p, q)
        if left != nil && right != nil { return root }
        return left ?? right
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-238',
    number: 238,
    title: "Product of Array Except Self",
    titleZh: "除自身以外数组的乘积",
    slug: 'product-of-array-except-self',
    type: LeetCodeType.array,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/238-ProductOfArrayExceptSelf.go',
    annotationZh: r'''核心思路：用前缀积与后缀积避免除法。先让 answer[i] 保存 nums[0..i-1] 的乘积，即从左到右遍历时维护一个 running prefix，把当前前缀积写入 answer[i]，再乘上 nums[i] 更新前缀。随后从右向左遍历，维护 running suffix（初始为 1），把 answer[i] 乘以当前后缀积，再乘上 nums[i] 更新后缀。这样 answer[i] 最终等于左侧所有元素乘积乘以右侧所有元素乘积，即除自身外的总乘积。关键点：零元素无需特殊处理，前缀/后缀积天然正确；输出数组复用为前缀积存储，额外空间为 O(1)。时间复杂度 O(n)，空间复杂度 O(1)（不计输出数组）。''',
    annotationEn: r'''Core idea: avoid division by combining prefix and suffix products. First, fill answer[i] with the product of nums[0..i-1] by scanning left to right while maintaining a running prefix product; write it to answer[i], then multiply the prefix by nums[i]. Next, scan right to left with a running suffix product initialized to 1: multiply answer[i] by the current suffix, then update the suffix by multiplying it with nums[i]. After both passes, answer[i] equals the product of all elements to the left times all elements to the right, i.e., the product of every element except nums[i]. Zeros need no special handling because prefix and suffix products naturally become zero. The output array is reused to store prefix products, so extra space is O(1). Time complexity is O(n) and space complexity is O(1), excluding the output array.''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    vector<int> productExceptSelf(vector<int>& nums) {
        int n = nums.size();
        vector<int> ans(n, 1);
        int prefix = 1;
        for (int i = 0; i < n; ++i) {
            ans[i] = prefix;
            prefix *= nums[i];
        }
        int suffix = 1;
        for (int i = n - 1; i >= 0; --i) {
            ans[i] *= suffix;
            suffix *= nums[i];
        }
        return ans;
    }
};''',
      'python': r'''class Solution:
    def productExceptSelf(self, nums: List[int]) -> List[int]:
        n = len(nums)
        ans = [1] * n
        prefix = 1
        for i in range(n):
            ans[i] = prefix
            prefix *= nums[i]
        suffix = 1
        for i in range(n - 1, -1, -1):
            ans[i] *= suffix
            suffix *= nums[i]
        return ans''',
      'java': r'''class Solution {
    public int[] productExceptSelf(int[] nums) {
        int n = nums.length;
        int[] ans = new int[n];
        int prefix = 1;
        for (int i = 0; i < n; i++) {
            ans[i] = prefix;
            prefix *= nums[i];
        }
        int suffix = 1;
        for (int i = n - 1; i >= 0; i--) {
            ans[i] *= suffix;
            suffix *= nums[i];
        }
        return ans;
    }
}''',
      'javascript': r'''/**
 * @param {number[]} nums
 * @return {number[]}
 */
var productExceptSelf = function(nums) {
    const n = nums.length;
    const ans = new Array(n);
    let prefix = 1;
    for (let i = 0; i < n; i++) {
        ans[i] = prefix;
        prefix *= nums[i];
    }
    let suffix = 1;
    for (let i = n - 1; i >= 0; i--) {
        ans[i] *= suffix;
        suffix *= nums[i];
    }
    return ans;
};''',
      'go': r'''func productExceptSelf(nums []int) []int {
    n := len(nums)
    ans := make([]int, n)
    prefix := 1
    for i := 0; i < n; i++ {
        ans[i] = prefix
        prefix *= nums[i]
    }
    suffix := 1
    for i := n - 1; i >= 0; i-- {
        ans[i] *= suffix
        suffix *= nums[i]
    }
    return ans
}''',
      'php': r'''class Solution {
    /**
     * @param Integer[] $nums
     * @return Integer[]
     */
    function productExceptSelf($nums) {
        $n = count($nums);
        $ans = array_fill(0, $n, 1);
        $prefix = 1;
        for ($i = 0; $i < $n; $i++) {
            $ans[$i] = $prefix;
            $prefix *= $nums[$i];
        }
        $suffix = 1;
        for ($i = $n - 1; $i >= 0; $i--) {
            $ans[$i] *= $suffix;
            $suffix *= $nums[$i];
        }
        return $ans;
    }
}''',
      'typescript': r'''function productExceptSelf(nums: number[]): number[] {
    const n = nums.length;
    const ans: number[] = new Array(n);
    let prefix = 1;
    for (let i = 0; i < n; i++) {
        ans[i] = prefix;
        prefix *= nums[i];
    }
    let suffix = 1;
    for (let i = n - 1; i >= 0; i--) {
        ans[i] *= suffix;
        suffix *= nums[i];
    }
    return ans;
}''',
      'ruby': r'''# @param {Integer[]} nums
# @return {Integer[]}
def product_except_self(nums)
  n = nums.length
  ans = Array.new(n, 1)
  prefix = 1
  (0...n).each do |i|
    ans[i] = prefix
    prefix *= nums[i]
  end
  suffix = 1
  (n - 1).downto(0) do |i|
    ans[i] *= suffix
    suffix *= nums[i]
  end
  ans
end''',
      'rust': r'''impl Solution {
    pub fn product_except_self(nums: Vec<i32>) -> Vec<i32> {
        let n = nums.len();
        let mut ans = vec![1; n];
        let mut prefix = 1;
        for i in 0..n {
            ans[i] = prefix;
            prefix *= nums[i];
        }
        let mut suffix = 1;
        for i in (0..n).rev() {
            ans[i] *= suffix;
            suffix *= nums[i];
        }
        ans
    }
}''',
      'kotlin': r'''class Solution {
    fun productExceptSelf(nums: IntArray): IntArray {
        val n = nums.size
        val ans = IntArray(n)
        var prefix = 1
        for (i in 0 until n) {
            ans[i] = prefix
            prefix *= nums[i]
        }
        var suffix = 1
        for (i in n - 1 downTo 0) {
            ans[i] *= suffix
            suffix *= nums[i]
        }
        return ans
    }
}''',
      'swift': r'''class Solution {
    func productExceptSelf(_ nums: [Int]) -> [Int] {
        let n = nums.count
        var ans = [Int](repeating: 1, count: n)
        var prefix = 1
        for i in 0..<n {
            ans[i] = prefix
            prefix *= nums[i]
        }
        var suffix = 1
        for i in stride(from: n - 1, through: 0, by: -1) {
            ans[i] *= suffix
            suffix *= nums[i]
        }
        return ans
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-239',
    number: 239,
    title: "Sliding Window Maximum",
    titleZh: "滑动窗口最大值",
    slug: 'sliding-window-maximum',
    type: LeetCodeType.queue,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/239-SlidingWindowMaximum.go',
    annotationZh: r'''核心思路：使用双端队列（deque）维护当前窗口内元素的索引，队列中的元素值从大到小排列。遍历数组，对于每个元素 nums[i]：1. 移除队列头部所有不在窗口内的索引（即索引 <= i - k）；2. 移除队列尾部所有值小于等于 nums[i] 的索引，因为它们不可能是后续窗口的最大值；3. 将当前索引加入队列尾部；4. 当窗口形成（i >= k - 1）时，队列头部即为当前窗口最大值，加入结果。时间复杂度 O(n)，每个元素最多入队和出队一次；空间复杂度 O(k)，队列最多存储 k 个元素。''',
    annotationEn: r'''Core idea: Use a deque to maintain indices of elements in the current window, with values in decreasing order. Iterate through the array: 1. Remove indices from the front that are out of the window (i.e., <= i - k). 2. Remove indices from the back whose values are less than or equal to nums[i], as they cannot be the maximum for any future window. 3. Add the current index to the back. 4. When the window is formed (i >= k - 1), the front of the deque is the maximum, so append it to the result. Time complexity O(n) because each element is added and removed at most once. Space complexity O(k) for the deque.''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    vector<int> maxSlidingWindow(vector<int>& nums, int k) {
        deque<int> dq;
        vector<int> res;
        for (int i = 0; i < nums.size(); ++i) {
            while (!dq.empty() && dq.front() <= i - k) dq.pop_front();
            while (!dq.empty() && nums[dq.back()] <= nums[i]) dq.pop_back();
            dq.push_back(i);
            if (i >= k - 1) res.push_back(nums[dq.front()]);
        }
        return res;
    }
};''',
      'python': r'''class Solution:
    def maxSlidingWindow(self, nums: List[int], k: int) -> List[int]:
        from collections import deque
        dq = deque()
        res = []
        for i, num in enumerate(nums):
            while dq and dq[0] <= i - k:
                dq.popleft()
            while dq and nums[dq[-1]] <= num:
                dq.pop()
            dq.append(i)
            if i >= k - 1:
                res.append(nums[dq[0]])
        return res''',
      'java': r'''class Solution {
    public int[] maxSlidingWindow(int[] nums, int k) {
        Deque<Integer> dq = new ArrayDeque<>();
        int n = nums.length;
        int[] res = new int[n - k + 1];
        int idx = 0;
        for (int i = 0; i < n; i++) {
            while (!dq.isEmpty() && dq.peekFirst() <= i - k) dq.pollFirst();
            while (!dq.isEmpty() && nums[dq.peekLast()] <= nums[i]) dq.pollLast();
            dq.offerLast(i);
            if (i >= k - 1) res[idx++] = nums[dq.peekFirst()];
        }
        return res;
    }
}''',
      'javascript': r'''/**
 * @param {number[]} nums
 * @param {number} k
 * @return {number[]}
 */
var maxSlidingWindow = function(nums, k) {
    const dq = [];
    const res = [];
    for (let i = 0; i < nums.length; i++) {
        while (dq.length && dq[0] <= i - k) dq.shift();
        while (dq.length && nums[dq[dq.length - 1]] <= nums[i]) dq.pop();
        dq.push(i);
        if (i >= k - 1) res.push(nums[dq[0]]);
    }
    return res;
};''',
      'go': r'''func maxSlidingWindow(nums []int, k int) []int {
    dq := []int{}
    res := []int{}
    for i, num := range nums {
        for len(dq) > 0 && dq[0] <= i-k {
            dq = dq[1:]
        }
        for len(dq) > 0 && nums[dq[len(dq)-1]] <= num {
            dq = dq[:len(dq)-1]
        }
        dq = append(dq, i)
        if i >= k-1 {
            res = append(res, nums[dq[0]])
        }
    }
    return res
}''',
      'php': r'''class Solution {
    function maxSlidingWindow($nums, $k) {
        $dq = [];
        $res = [];
        $n = count($nums);
        for ($i = 0; $i < $n; $i++) {
            while (!empty($dq) && $dq[0] <= $i - $k) array_shift($dq);
            while (!empty($dq) && $nums[end($dq)] <= $nums[$i]) array_pop($dq);
            $dq[] = $i;
            if ($i >= $k - 1) $res[] = $nums[$dq[0]];
        }
        return $res;
    }
}''',
      'typescript':
          r'''function maxSlidingWindow(nums: number[], k: number): number[] {
    const dq: number[] = [];
    const res: number[] = [];
    for (let i = 0; i < nums.length; i++) {
        while (dq.length && dq[0] <= i - k) dq.shift();
        while (dq.length && nums[dq[dq.length - 1]] <= nums[i]) dq.pop();
        dq.push(i);
        if (i >= k - 1) res.push(nums[dq[0]]);
    }
    return res;
}''',
      'ruby': r'''def max_sliding_window(nums, k)
  dq = []
  res = []
  nums.each_with_index do |num, i|
    dq.shift while !dq.empty? && dq[0] <= i - k
    dq.pop while !dq.empty? && nums[dq[-1]] <= num
    dq << i
    res << nums[dq[0]] if i >= k - 1
  end
  res
end''',
      'rust': r'''impl Solution {
    pub fn max_sliding_window(nums: Vec<i32>, k: i32) -> Vec<i32> {
        use std::collections::VecDeque;
        let mut dq = VecDeque::new();
        let mut res = Vec::new();
        let k = k as usize;
        for (i, &num) in nums.iter().enumerate() {
            while let Some(&front) = dq.front() {
                if front + k <= i { dq.pop_front(); } else { break; }
            }
            while let Some(&back) = dq.back() {
                if nums[back] <= num { dq.pop_back(); } else { break; }
            }
            dq.push_back(i);
            if i >= k - 1 {
                res.push(nums[*dq.front().unwrap()]);
            }
        }
        res
    }
}''',
      'kotlin': r'''class Solution {
    fun maxSlidingWindow(nums: IntArray, k: Int): IntArray {
        val dq = ArrayDeque<Int>()
        val res = IntArray(nums.size - k + 1)
        var idx = 0
        for (i in nums.indices) {
            while (dq.isNotEmpty() && dq.first() <= i - k) dq.removeFirst()
            while (dq.isNotEmpty() && nums[dq.last()] <= nums[i]) dq.removeLast()
            dq.addLast(i)
            if (i >= k - 1) res[idx++] = nums[dq.first()]
        }
        return res
    }
}''',
      'swift': r'''class Solution {
    func maxSlidingWindow(_ nums: [Int], _ k: Int) -> [Int] {
        var dq = [Int]()
        var res = [Int]()
        for i in 0..<nums.count {
            while !dq.isEmpty && dq.first! <= i - k { dq.removeFirst() }
            while !dq.isEmpty && nums[dq.last!] <= nums[i] { dq.removeLast() }
            dq.append(i)
            if i >= k - 1 { res.append(nums[dq.first!]) }
        }
        return res
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-240',
    number: 240,
    title: "Search a 2D Matrix II",
    titleZh: "搜索二维矩阵 II",
    slug: 'search-a-2d-matrix-ii',
    type: LeetCodeType.matrix,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/240-SearchA2DMatrixII.go',
    annotationZh: r'''核心思路：从矩阵右上角出发进行“阶梯式”搜索。右上角元素具有特殊性质：它所在行左侧元素都比它小，所在列下方元素都比它大。因此若当前值等于 target 直接返回 true；若当前值大于 target，说明该列下方所有元素更大，可排除当前列，列指针左移；若当前值小于 target，说明该行左侧所有元素更小，可排除当前行，行指针下移。每次移动都会排除一整行或一整列，最多移动 m+n 次。关键步骤：初始化 row=0、col=n-1；循环比较 matrix[row][col] 与 target；根据大小关系移动指针；越界则返回 false。时间复杂度 O(m+n)，空间复杂度 O(1)。''',
    annotationEn: r'''Core idea: start at the top-right corner and perform a staircase search. The top-right element has a useful property: everything to its left in the same row is smaller, and everything below it in the same column is larger. If the current value equals target, return true. If it is greater than target, every element below it in that column is even larger, so the whole column can be eliminated and the column pointer moves left. If it is smaller than target, every element to its left in that row is even smaller, so the whole row can be eliminated and the row pointer moves down. Each step discards one full row or column, so at most m+n steps are needed. Initialize row=0 and col=n-1, compare matrix[row][col] with target, move the pointer accordingly, and return false once out of bounds. Time complexity O(m+n), space complexity O(1).''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    bool searchMatrix(vector<vector<int>>& matrix, int target) {
        int m = matrix.size(), n = matrix[0].size();
        int row = 0, col = n - 1;
        while (row < m && col >= 0) {
            if (matrix[row][col] == target) return true;
            if (matrix[row][col] > target) --col;
            else ++row;
        }
        return false;
    }
};''',
      'python': r'''class Solution:
    def searchMatrix(self, matrix: List[List[int]], target: int) -> bool:
        m, n = len(matrix), len(matrix[0])
        row, col = 0, n - 1
        while row < m and col >= 0:
            if matrix[row][col] == target:
                return True
            if matrix[row][col] > target:
                col -= 1
            else:
                row += 1
        return False''',
      'java': r'''class Solution {
    public boolean searchMatrix(int[][] matrix, int target) {
        int m = matrix.length, n = matrix[0].length;
        int row = 0, col = n - 1;
        while (row < m && col >= 0) {
            if (matrix[row][col] == target) return true;
            if (matrix[row][col] > target) col--;
            else row++;
        }
        return false;
    }
}''',
      'javascript': r'''/**
 * @param {number[][]} matrix
 * @param {number} target
 * @return {boolean}
 */
var searchMatrix = function(matrix, target) {
    let m = matrix.length, n = matrix[0].length;
    let row = 0, col = n - 1;
    while (row < m && col >= 0) {
        if (matrix[row][col] === target) return true;
        if (matrix[row][col] > target) col--;
        else row++;
    }
    return false;
};''',
      'go': r'''func searchMatrix(matrix [][]int, target int) bool {
    m, n := len(matrix), len(matrix[0])
    row, col := 0, n-1
    for row < m && col >= 0 {
        if matrix[row][col] == target {
            return true
        }
        if matrix[row][col] > target {
            col--
        } else {
            row++
        }
    }
    return false
}''',
      'php': r'''class Solution {
    function searchMatrix($matrix, $target) {
        $m = count($matrix);
        $n = count($matrix[0]);
        $row = 0;
        $col = $n - 1;
        while ($row < $m && $col >= 0) {
            if ($matrix[$row][$col] == $target) return true;
            if ($matrix[$row][$col] > $target) $col--;
            else $row++;
        }
        return false;
    }
}''',
      'typescript': r'''function searchMatrix(matrix: number[][], target: number): boolean {
    const m = matrix.length, n = matrix[0].length;
    let row = 0, col = n - 1;
    while (row < m && col >= 0) {
        if (matrix[row][col] === target) return true;
        if (matrix[row][col] > target) col--;
        else row++;
    }
    return false;
}''',
      'ruby': r'''def search_matrix(matrix, target)
  m = matrix.length
  n = matrix[0].length
  row = 0
  col = n - 1
  while row < m && col >= 0
    return true if matrix[row][col] == target
    if matrix[row][col] > target
      col -= 1
    else
      row += 1
    end
  end
  false
end''',
      'rust': r'''impl Solution {
    pub fn search_matrix(matrix: Vec<Vec<i32>>, target: i32) -> bool {
        let m = matrix.len();
        let n = matrix[0].len();
        let mut row = 0usize;
        let mut col = n as isize - 1;
        while row < m && col >= 0 {
            let val = matrix[row][col as usize];
            if val == target {
                return true;
            }
            if val > target {
                col -= 1;
            } else {
                row += 1;
            }
        }
        false
    }
}''',
      'kotlin': r'''class Solution {
    fun searchMatrix(matrix: Array<IntArray>, target: Int): Boolean {
        val m = matrix.size
        val n = matrix[0].size
        var row = 0
        var col = n - 1
        while (row < m && col >= 0) {
            if (matrix[row][col] == target) return true
            if (matrix[row][col] > target) col-- else row++
        }
        return false
    }
}''',
      'swift': r'''class Solution {
    func searchMatrix(_ matrix: [[Int]], _ target: Int) -> Bool {
        let m = matrix.count
        let n = matrix[0].count
        var row = 0
        var col = n - 1
        while row < m && col >= 0 {
            if matrix[row][col] == target { return true }
            if matrix[row][col] > target { col -= 1 } else { row += 1 }
        }
        return false
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-253',
    number: 253,
    title: "Meeting Rooms II",
    titleZh: "会议室 II",
    slug: 'meeting-rooms-ii',
    type: LeetCodeType.heap,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/253-MeetingRoomsII.go',
    annotationZh: r'''核心思路：将每个会议拆成开始和结束两个事件，按时间排序；同一时刻先处理结束再处理开始，这样结束的会议室可立即复用。维护当前占用会议室数 cur 与历史最大值 ans。关键步骤：1) 生成 (time, +1/-1) 事件数组；2) 按时间升序、同时间结束优先排序；3) 遍历事件累加 cur 并更新 ans。也可用最小堆按开始时间排序后维护最早结束时间，堆大小即答案。时间复杂度 O(n log n)，空间复杂度 O(n)。''',
    annotationEn: r'''Core idea: split each meeting into a start event (+1) and an end event (-1), then sort all events by time. At the same timestamp, process end events before start events so a room freed at time t can be reused by a meeting starting at t. Sweep through the events, maintaining the current number of occupied rooms and the maximum seen so far, which is the answer. Alternatively, sort intervals by start time and keep a min-heap of end times: pop all meetings that have already ended, push the current end time, and the heap size gives the minimum rooms. Both approaches run in O(n log n) time and O(n) space.''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    int minMeetingRooms(vector<vector<int>>& intervals) {
        vector<pair<int,int>> events;
        events.reserve(intervals.size() * 2);
        for (auto& it : intervals) {
            events.push_back({it[0], 1});
            events.push_back({it[1], -1});
        }
        sort(events.begin(), events.end(), [](const auto& a, const auto& b) {
            if (a.first != b.first) return a.first < b.first;
            return a.second < b.second;
        });
        int cur = 0, ans = 0;
        for (auto& e : events) {
            cur += e.second;
            ans = max(ans, cur);
        }
        return ans;
    }
};''',
      'python': r'''class Solution:
    def minMeetingRooms(self, intervals: List[List[int]]) -> int:
        events = []
        for s, e in intervals:
            events.append((s, 1))
            events.append((e, -1))
        events.sort(key=lambda x: (x[0], x[1]))
        cur = ans = 0
        for _, delta in events:
            cur += delta
            ans = max(ans, cur)
        return ans''',
      'java': r'''class Solution {
    public int minMeetingRooms(int[][] intervals) {
        int n = intervals.length;
        int[][] events = new int[n * 2][2];
        for (int i = 0; i < n; i++) {
            events[2 * i] = new int[]{intervals[i][0], 1};
            events[2 * i + 1] = new int[]{intervals[i][1], -1};
        }
        Arrays.sort(events, (a, b) -> a[0] != b[0] ? a[0] - b[0] : a[1] - b[1]);
        int cur = 0, ans = 0;
        for (int[] e : events) {
            cur += e[1];
            ans = Math.max(ans, cur);
        }
        return ans;
    }
}''',
      'javascript': r'''/**
 * @param {number[][]} intervals
 * @return {number}
 */
var minMeetingRooms = function(intervals) {
    const events = [];
    for (const [s, e] of intervals) {
        events.push([s, 1]);
        events.push([e, -1]);
    }
    events.sort((a, b) => a[0] !== b[0] ? a[0] - b[0] : a[1] - b[1]);
    let cur = 0, ans = 0;
    for (const [, delta] of events) {
        cur += delta;
        if (cur > ans) ans = cur;
    }
    return ans;
};''',
      'go': r'''func minMeetingRooms(intervals [][]int) int {
    events := make([][2]int, 0, len(intervals)*2)
    for _, it := range intervals {
        events = append(events, [2]int{it[0], 1})
        events = append(events, [2]int{it[1], -1})
    }
    sort.Slice(events, func(i, j int) bool {
        if events[i][0] != events[j][0] {
            return events[i][0] < events[j][0]
        }
        return events[i][1] < events[j][1]
    })
    cur, ans := 0, 0
    for _, e := range events {
        cur += e[1]
        if cur > ans {
            ans = cur
        }
    }
    return ans
}''',
      'php': r'''class Solution {
    /**
     * @param Integer[][] $intervals
     * @return Integer
     */
    function minMeetingRooms($intervals) {
        $events = [];
        foreach ($intervals as $it) {
            $events[] = [$it[0], 1];
            $events[] = [$it[1], -1];
        }
        usort($events, function($a, $b) {
            if ($a[0] !== $b[0]) return $a[0] - $b[0];
            return $a[1] - $b[1];
        });
        $cur = 0;
        $ans = 0;
        foreach ($events as $e) {
            $cur += $e[1];
            if ($cur > $ans) $ans = $cur;
        }
        return $ans;
    }
}''',
      'typescript':
          r'''function minMeetingRooms(intervals: number[][]): number {
    const events: [number, number][] = [];
    for (const [s, e] of intervals) {
        events.push([s, 1]);
        events.push([e, -1]);
    }
    events.sort((a, b) => (a[0] !== b[0] ? a[0] - b[0] : a[1] - b[1]));
    let cur = 0, ans = 0;
    for (const [, delta] of events) {
        cur += delta;
        if (cur > ans) ans = cur;
    }
    return ans;
}''',
      'ruby': r'''# @param {Integer[][]} intervals
# @return {Integer}
def min_meeting_rooms(intervals)
  events = []
  intervals.each do |s, e|
    events << [s, 1]
    events << [e, -1]
  end
  events.sort_by! { |t, d| [t, d] }
  cur = 0
  ans = 0
  events.each do |_, delta|
    cur += delta
    ans = cur if cur > ans
  end
  ans
end''',
      'rust': r'''impl Solution {
    pub fn min_meeting_rooms(intervals: Vec<Vec<i32>>) -> i32 {
        let mut events: Vec<(i32, i32)> = Vec::with_capacity(intervals.len() * 2);
        for it in &intervals {
            events.push((it[0], 1));
            events.push((it[1], -1));
        }
        events.sort();
        let mut cur = 0;
        let mut ans = 0;
        for (_, delta) in events {
            cur += delta;
            if cur > ans {
                ans = cur;
            }
        }
        ans
    }
}''',
      'kotlin': r'''class Solution {
    fun minMeetingRooms(intervals: Array<IntArray>): Int {
        val events = ArrayList<IntArray>(intervals.size * 2)
        for (it in intervals) {
            events.add(intArrayOf(it[0], 1))
            events.add(intArrayOf(it[1], -1))
        }
        events.sortWith(compareBy({ it[0] }, { it[1] }))
        var cur = 0
        var ans = 0
        for (e in events) {
            cur += e[1]
            if (cur > ans) ans = cur
        }
        return ans
    }
}''',
      'swift': r'''class Solution {
    func minMeetingRooms(_ intervals: [[Int]]) -> Int {
        var events: [(Int, Int)] = []
        events.reserveCapacity(intervals.count * 2)
        for it in intervals {
            events.append((it[0], 1))
            events.append((it[1], -1))
        }
        events.sort { a, b in
            if a.0 != b.0 { return a.0 < b.0 }
            return a.1 < b.1
        }
        var cur = 0
        var ans = 0
        for (_, delta) in events {
            cur += delta
            if cur > ans { ans = cur }
        }
        return ans
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-279',
    number: 279,
    title: "Perfect Squares",
    titleZh: "完全平方数",
    slug: 'perfect-squares',
    type: LeetCodeType.dynamicProgramming,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/279-PerfectSquares.go',
    annotationZh: r'''核心思路：利用四平方和定理，答案只可能是 1、2、3 或 4。首先检查 n 本身是否为完全平方数，若是则返回 1。然后检查 n 是否可以表示为两个平方数之和：枚举 a 从 1 到 sqrt(n)，判断 n - a*a 是否为完全平方数，若是则返回 2。接着应用定理的推论：若 n 满足 n = 4^a * (8b + 7)，则答案为 4。否则答案为 3。关键步骤：1. 判断完全平方数；2. 枚举两个平方数之和；3. 检查 4^a*(8b+7) 形式。时间复杂度 O(sqrt(n))，空间复杂度 O(1)。''',
    annotationEn: r'''Core idea: By Lagrange's four-square theorem, the answer is at most 4. First, check if n is a perfect square; if so, return 1. Next, check if n can be expressed as the sum of two squares: iterate a from 1 to sqrt(n) and test whether n - a*a is a perfect square; if so, return 2. Then apply the theorem's corollary: if n is of the form 4^a * (8b + 7), the answer is 4. Otherwise, the answer is 3. Key steps: 1. Check perfect square; 2. Enumerate sum of two squares; 3. Check 4^a*(8b+7) form. Time complexity O(sqrt(n)), space complexity O(1).''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    int numSquares(int n) {
        auto isSquare = [](int x) {
            int r = sqrt(x);
            return r * r == x;
        };
        if (isSquare(n)) return 1;
        for (int a = 1; a * a <= n; ++a) {
            if (isSquare(n - a * a)) return 2;
        }
        int m = n;
        while (m % 4 == 0) m /= 4;
        if (m % 8 == 7) return 4;
        return 3;
    }
};''',
      'python': r'''class Solution:
    def numSquares(self, n: int) -> int:
        def is_square(x: int) -> bool:
            r = int(x ** 0.5)
            return r * r == x
        if is_square(n):
            return 1
        for a in range(1, int(n ** 0.5) + 1):
            if is_square(n - a * a):
                return 2
        m = n
        while m % 4 == 0:
            m //= 4
        if m % 8 == 7:
            return 4
        return 3''',
      'java': r'''class Solution {
    public int numSquares(int n) {
        if (isSquare(n)) return 1;
        for (int a = 1; a * a <= n; a++) {
            if (isSquare(n - a * a)) return 2;
        }
        int m = n;
        while (m % 4 == 0) m /= 4;
        if (m % 8 == 7) return 4;
        return 3;
    }
    private boolean isSquare(int x) {
        int r = (int) Math.sqrt(x);
        return r * r == x;
    }
}''',
      'javascript': r'''/**
 * @param {number} n
 * @return {number}
 */
var numSquares = function(n) {
    const isSquare = (x) => {
        const r = Math.floor(Math.sqrt(x));
        return r * r === x;
    };
    if (isSquare(n)) return 1;
    for (let a = 1; a * a <= n; a++) {
        if (isSquare(n - a * a)) return 2;
    }
    let m = n;
    while (m % 4 === 0) m /= 4;
    if (m % 8 === 7) return 4;
    return 3;
};''',
      'go': r'''func numSquares(n int) int {
    isSquare := func(x int) bool {
        r := int(math.Sqrt(float64(x)))
        return r*r == x
    }
    if isSquare(n) {
        return 1
    }
    for a := 1; a*a <= n; a++ {
        if isSquare(n - a*a) {
            return 2
        }
    }
    m := n
    for m%4 == 0 {
        m /= 4
    }
    if m%8 == 7 {
        return 4
    }
    return 3
}''',
      'php': r'''class Solution {
    function numSquares($n) {
        $isSquare = function($x) {
            $r = (int) sqrt($x);
            return $r * $r == $x;
        };
        if ($isSquare($n)) return 1;
        for ($a = 1; $a * $a <= $n; $a++) {
            if ($isSquare($n - $a * $a)) return 2;
        }
        $m = $n;
        while ($m % 4 == 0) $m /= 4;
        if ($m % 8 == 7) return 4;
        return 3;
    }
}''',
      'typescript': r'''function numSquares(n: number): number {
    const isSquare = (x: number): boolean => {
        const r = Math.floor(Math.sqrt(x));
        return r * r === x;
    };
    if (isSquare(n)) return 1;
    for (let a = 1; a * a <= n; a++) {
        if (isSquare(n - a * a)) return 2;
    }
    let m = n;
    while (m % 4 === 0) m /= 4;
    if (m % 8 === 7) return 4;
    return 3;
}''',
      'ruby': r'''def num_squares(n)
  is_square = ->(x) { r = Math.sqrt(x).to_i; r * r == x }
  return 1 if is_square.call(n)
  (1..Math.sqrt(n).to_i).each do |a|
    return 2 if is_square.call(n - a * a)
  end
  m = n
  m /= 4 while m % 4 == 0
  return 4 if m % 8 == 7
  3
end''',
      'rust': r'''impl Solution {
    pub fn num_squares(n: i32) -> i32 {
        let is_square = |x: i32| {
            let r = (x as f64).sqrt() as i32;
            r * r == x
        };
        if is_square(n) { return 1; }
        let mut a = 1;
        while a * a <= n {
            if is_square(n - a * a) { return 2; }
            a += 1;
        }
        let mut m = n;
        while m % 4 == 0 { m /= 4; }
        if m % 8 == 7 { return 4; }
        3
    }
}''',
      'kotlin': r'''class Solution {
    fun numSquares(n: Int): Int {
        fun isSquare(x: Int): Boolean {
            val r = Math.sqrt(x.toDouble()).toInt()
            return r * r == x
        }
        if (isSquare(n)) return 1
        var a = 1
        while (a * a <= n) {
            if (isSquare(n - a * a)) return 2
            a++
        }
        var m = n
        while (m % 4 == 0) m /= 4
        if (m % 8 == 7) return 4
        return 3
    }
}''',
      'swift': r'''class Solution {
    func numSquares(_ n: Int) -> Int {
        func isSquare(_ x: Int) -> Bool {
            let r = Int(Double(x).squareRoot())
            return r * r == x
        }
        if isSquare(n) { return 1 }
        var a = 1
        while a * a <= n {
            if isSquare(n - a * a) { return 2 }
            a += 1
        }
        var m = n
        while m % 4 == 0 { m /= 4 }
        if m % 8 == 7 { return 4 }
        return 3
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-283',
    number: 283,
    title: "Move Zeroes",
    titleZh: "移动零",
    slug: 'move-zeroes',
    type: LeetCodeType.twoPointers,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/283-MoveZeroes.go',
    annotationZh: r'''核心思路：使用双指针。指针 slow 指向下一个非零元素应放置的位置，指针 fast 从左到右扫描数组。当 nums[fast] 非零时，将其与 nums[slow] 交换，然后 slow 自增；若为零则跳过。这样所有非零元素按原相对顺序被压缩到数组前部，零自然被交换到后部。

关键步骤：
1. 初始化 slow=0。
2. 遍历 fast 从 0 到 n-1。
3. 若 nums[fast]!=0，交换 nums[slow] 与 nums[fast]，slow++。
4. 遍历结束即完成原地移动。

时间复杂度 O(n)，每个元素最多访问一次；空间复杂度 O(1)，仅使用常数级额外变量，满足原地要求。''',
    annotationEn: r'''Core idea: use two pointers. The slow pointer marks the position where the next non-zero element should be placed, while the fast pointer scans the array from left to right. Whenever nums[fast] is non-zero, swap it with nums[slow] and increment slow; if it is zero, simply skip it. This compacts all non-zero elements to the front in their original relative order, and the zeros are naturally swapped toward the end.

Key steps:
1. Initialize slow = 0.
2. Iterate fast from 0 to n - 1.
3. If nums[fast] != 0, swap nums[slow] and nums[fast], then increment slow.
4. After the scan, the array is transformed in place.

Time complexity is O(n) since each element is visited at most once. Space complexity is O(1), using only constant extra variables, which satisfies the in-place requirement.''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    void moveZeroes(vector<int>& nums) {
        int slow = 0;
        for (int fast = 0; fast < (int)nums.size(); ++fast) {
            if (nums[fast] != 0) {
                swap(nums[slow], nums[fast]);
                ++slow;
            }
        }
    }
};''',
      'python': r'''class Solution:
    def moveZeroes(self, nums: List[int]) -> None:
        slow = 0
        for fast in range(len(nums)):
            if nums[fast] != 0:
                nums[slow], nums[fast] = nums[fast], nums[slow]
                slow += 1''',
      'java': r'''class Solution {
    public void moveZeroes(int[] nums) {
        int slow = 0;
        for (int fast = 0; fast < nums.length; fast++) {
            if (nums[fast] != 0) {
                int temp = nums[slow];
                nums[slow] = nums[fast];
                nums[fast] = temp;
                slow++;
            }
        }
    }
}''',
      'javascript': r'''/**
 * @param {number[]} nums
 * @return {void} Do not return anything, modify nums in-place instead.
 */
var moveZeroes = function(nums) {
    let slow = 0;
    for (let fast = 0; fast < nums.length; fast++) {
        if (nums[fast] !== 0) {
            [nums[slow], nums[fast]] = [nums[fast], nums[slow]];
            slow++;
        }
    }
};''',
      'go': r'''func moveZeroes(nums []int) {
    slow := 0
    for fast := 0; fast < len(nums); fast++ {
        if nums[fast] != 0 {
            nums[slow], nums[fast] = nums[fast], nums[slow]
            slow++
        }
    }
}''',
      'php': r'''class Solution {
    /**
     * @param Integer[] $nums
     * @return NULL
     */
    function moveZeroes(&$nums) {
        $slow = 0;
        $n = count($nums);
        for ($fast = 0; $fast < $n; $fast++) {
            if ($nums[$fast] != 0) {
                $temp = $nums[$slow];
                $nums[$slow] = $nums[$fast];
                $nums[$fast] = $temp;
                $slow++;
            }
        }
    }
}''',
      'typescript': r'''function moveZeroes(nums: number[]): void {
    let slow = 0;
    for (let fast = 0; fast < nums.length; fast++) {
        if (nums[fast] !== 0) {
            [nums[slow], nums[fast]] = [nums[fast], nums[slow]];
            slow++;
        }
    }
}''',
      'ruby': r'''# @param {Integer[]} nums
# @return {Void} Do not return anything, modify nums in-place instead.
def move_zeroes(nums)
  slow = 0
  nums.each_index do |fast|
    if nums[fast] != 0
      nums[slow], nums[fast] = nums[fast], nums[slow]
      slow += 1
    end
  end
end''',
      'rust': r'''impl Solution {
    pub fn move_zeroes(nums: &mut Vec<i32>) {
        let mut slow = 0;
        for fast in 0..nums.len() {
            if nums[fast] != 0 {
                nums.swap(slow, fast);
                slow += 1;
            }
        }
    }
}''',
      'kotlin': r'''class Solution {
    fun moveZeroes(nums: IntArray) {
        var slow = 0
        for (fast in nums.indices) {
            if (nums[fast] != 0) {
                val temp = nums[slow]
                nums[slow] = nums[fast]
                nums[fast] = temp
                slow++
            }
        }
    }
}''',
      'swift': r'''class Solution {
    func moveZeroes(_ nums: inout [Int]) {
        var slow = 0
        for fast in 0..<nums.count {
            if nums[fast] != 0 {
                nums.swapAt(slow, fast)
                slow += 1
            }
        }
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-297',
    number: 297,
    title: "Serialize and Deserialize Binary Tree",
    titleZh: "二叉树的序列化与反序列化",
    slug: 'serialize-and-deserialize-binary-tree',
    type: LeetCodeType.tree,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/297-SerializeAndDeserializeBinaryTree.go',
    annotationZh: r'''采用前序遍历（根-左-右）序列化二叉树，用特殊符号 "#" 表示空节点，节点值之间用逗号分隔。序列化时递归遍历，遇到空节点追加 "#"，否则追加节点值并递归左右子树。反序列化时按逗号分割字符串，用索引依次读取：若为 "#" 返回空，否则创建节点并递归构建左右子树。由于前序遍历能唯一确定二叉树结构，该方法可正确还原。时间复杂度 O(n)，空间复杂度 O(n)，其中 n 为节点数。''',
    annotationEn: r'''Use preorder traversal (root-left-right) to serialize the binary tree. Represent null nodes with a special marker "#" and separate values with commas. During serialization, recursively traverse: if the node is null, append "#"; otherwise append its value and recurse on left and right children. For deserialization, split the string by commas and use an index to consume tokens sequentially: if the token is "#", return null; otherwise create a node and recursively build its left and right subtrees. Preorder traversal uniquely determines the tree structure, so this approach correctly reconstructs the original tree. Time complexity is O(n) and space complexity is O(n), where n is the number of nodes.''',
    codes: <String, String>{
      'cpp': r'''class Codec {
public:
    string serialize(TreeNode* root) {
        string res;
        serializeHelper(root, res);
        return res;
    }
    TreeNode* deserialize(string data) {
        int idx = 0;
        return deserializeHelper(data, idx);
    }
private:
    void serializeHelper(TreeNode* node, string& res) {
        if (!node) { res += "#,"; return; }
        res += to_string(node->val) + ",";
        serializeHelper(node->left, res);
        serializeHelper(node->right, res);
    }
    TreeNode* deserializeHelper(const string& data, int& idx) {
        if (idx >= data.size()) return nullptr;
        int end = data.find(',', idx);
        string token = data.substr(idx, end - idx);
        idx = end + 1;
        if (token == "#") return nullptr;
        TreeNode* node = new TreeNode(stoi(token));
        node->left = deserializeHelper(data, idx);
        node->right = deserializeHelper(data, idx);
        return node;
    }
};''',
      'python': r'''class Codec:
    def serialize(self, root):
        def dfs(node):
            if not node:
                return ['#']
            return [str(node.val)] + dfs(node.left) + dfs(node.right)
        return ','.join(dfs(root))

    def deserialize(self, data):
        tokens = data.split(',')
        idx = 0
        def dfs():
            nonlocal idx
            token = tokens[idx]
            idx += 1
            if token == '#':
                return None
            node = TreeNode(int(token))
            node.left = dfs()
            node.right = dfs()
            return node
        return dfs()''',
      'java': r'''public class Codec {
    public String serialize(TreeNode root) {
        StringBuilder sb = new StringBuilder();
        serializeHelper(root, sb);
        return sb.toString();
    }
    public TreeNode deserialize(String data) {
        String[] tokens = data.split(",");
        int[] idx = {0};
        return deserializeHelper(tokens, idx);
    }
    private void serializeHelper(TreeNode node, StringBuilder sb) {
        if (node == null) { sb.append("#,"); return; }
        sb.append(node.val).append(',');
        serializeHelper(node.left, sb);
        serializeHelper(node.right, sb);
    }
    private TreeNode deserializeHelper(String[] tokens, int[] idx) {
        String token = tokens[idx[0]++];
        if (token.equals("#")) return null;
        TreeNode node = new TreeNode(Integer.parseInt(token));
        node.left = deserializeHelper(tokens, idx);
        node.right = deserializeHelper(tokens, idx);
        return node;
    }
}''',
      'javascript': r'''var serialize = function(root) {
    const res = [];
    function dfs(node) {
        if (!node) { res.push('#'); return; }
        res.push(String(node.val));
        dfs(node.left);
        dfs(node.right);
    }
    dfs(root);
    return res.join(',');
};

var deserialize = function(data) {
    const tokens = data.split(',');
    let idx = 0;
    function dfs() {
        const token = tokens[idx++];
        if (token === '#') return null;
        const node = new TreeNode(Number(token));
        node.left = dfs();
        node.right = dfs();
        return node;
    }
    return dfs();
};''',
      'go': r'''type Codec struct{}

func (c *Codec) serialize(root *TreeNode) string {
    var res []string
    var dfs func(*TreeNode)
    dfs = func(node *TreeNode) {
        if node == nil {
            res = append(res, "#")
            return
        }
        res = append(res, strconv.Itoa(node.Val))
        dfs(node.Left)
        dfs(node.Right)
    }
    dfs(root)
    return strings.Join(res, ",")
}

func (c *Codec) deserialize(data string) *TreeNode {
    tokens := strings.Split(data, ",")
    idx := 0
    var dfs func() *TreeNode
    dfs = func() *TreeNode {
        token := tokens[idx]
        idx++
        if token == "#" {
            return nil
        }
        val, _ := strconv.Atoi(token)
        node := &TreeNode{Val: val}
        node.Left = dfs()
        node.Right = dfs()
        return node
    }
    return dfs()
}''',
      'php': r'''class Codec {
    function serialize($root) {
        $res = [];
        $this->serializeHelper($root, $res);
        return implode(',', $res);
    }
    function deserialize($data) {
        $tokens = explode(',', $data);
        $idx = 0;
        return $this->deserializeHelper($tokens, $idx);
    }
    private function serializeHelper($node, &$res) {
        if ($node === null) { $res[] = '#'; return; }
        $res[] = (string)$node->val;
        $this->serializeHelper($node->left, $res);
        $this->serializeHelper($node->right, $res);
    }
    private function deserializeHelper($tokens, &$idx) {
        $token = $tokens[$idx++];
        if ($token === '#') return null;
        $node = new TreeNode((int)$token);
        $node->left = $this->deserializeHelper($tokens, $idx);
        $node->right = $this->deserializeHelper($tokens, $idx);
        return $node;
    }
}''',
      'typescript': r'''class Codec {
    serialize(root: TreeNode | null): string {
        const res: string[] = [];
        const dfs = (node: TreeNode | null): void => {
            if (!node) { res.push('#'); return; }
            res.push(String(node.val));
            dfs(node.left);
            dfs(node.right);
        };
        dfs(root);
        return res.join(',');
    }
    deserialize(data: string): TreeNode | null {
        const tokens = data.split(',');
        let idx = 0;
        const dfs = (): TreeNode | null => {
            const token = tokens[idx++];
            if (token === '#') return null;
            const node = new TreeNode(Number(token));
            node.left = dfs();
            node.right = dfs();
            return node;
        };
        return dfs();
    }
}''',
      'ruby': r'''class Codec
  def serialize(root)
    res = []
    dfs = lambda do |node|
      if node.nil?
        res << '#'
      else
        res << node.val.to_s
        dfs.call(node.left)
        dfs.call(node.right)
      end
    end
    dfs.call(root)
    res.join(',')
  end

  def deserialize(data)
    tokens = data.split(',')
    idx = 0
    dfs = lambda do
      token = tokens[idx]
      idx += 1
      if token == '#'
        nil
      else
        node = TreeNode.new(token.to_i)
        node.left = dfs.call
        node.right = dfs.call
        node
      end
    end
    dfs.call
  end
end''',
      'rust': r'''use std::cell::RefCell;
use std::rc::Rc;

pub struct Codec;

impl Codec {
    pub fn new() -> Self { Codec }
    pub fn serialize(&self, root: Option<Rc<RefCell<TreeNode>>>) -> String {
        let mut res = Vec::new();
        Self::ser(&root, &mut res);
        res.join(",")
    }
    fn ser(node: &Option<Rc<RefCell<TreeNode>>>, res: &mut Vec<String>) {
        match node {
            None => res.push("#".to_string()),
            Some(n) => {
                res.push(n.borrow().val.to_string());
                Self::ser(&n.borrow().left, res);
                Self::ser(&n.borrow().right, res);
            }
        }
    }
    pub fn deserialize(&self, data: String) -> Option<Rc<RefCell<TreeNode>>> {
        let tokens: Vec<&str> = data.split(',').collect();
        let mut idx = 0;
        Self::deser(&tokens, &mut idx)
    }
    fn deser(tokens: &[&str], idx: &mut usize) -> Option<Rc<RefCell<TreeNode>>> {
        let token = tokens[*idx];
        *idx += 1;
        if token == "#" { return None; }
        let val: i32 = token.parse().unwrap();
        let left = Self::deser(tokens, idx);
        let right = Self::deser(tokens, idx);
        Some(Rc::new(RefCell::new(TreeNode { val, left, right })))
    }
}''',
      'kotlin': r'''class Codec {
    fun serialize(root: TreeNode?): String {
        val res = mutableListOf<String>()
        fun dfs(node: TreeNode?) {
            if (node == null) { res.add("#"); return }
            res.add(node.`val`.toString())
            dfs(node.left)
            dfs(node.right)
        }
        dfs(root)
        return res.joinToString(",")
    }
    fun deserialize(data: String): TreeNode? {
        val tokens = data.split(",")
        var idx = 0
        fun dfs(): TreeNode? {
            val token = tokens[idx++]
            if (token == "#") return null
            val node = TreeNode(token.toInt())
            node.left = dfs()
            node.right = dfs()
            return node
        }
        return dfs()
    }
}''',
      'swift': r'''class Codec {
    func serialize(_ root: TreeNode?) -> String {
        var res: [String] = []
        func dfs(_ node: TreeNode?) {
            guard let node = node else { res.append("#"); return }
            res.append(String(node.val))
            dfs(node.left)
            dfs(node.right)
        }
        dfs(root)
        return res.joined(separator: ",")
    }
    func deserialize(_ data: String) -> TreeNode? {
        let tokens = data.split(separator: ",").map(String.init)
        var idx = 0
        func dfs() -> TreeNode? {
            let token = tokens[idx]
            idx += 1
            if token == "#" { return nil }
            let node = TreeNode(Int(token)!)
            node.left = dfs()
            node.right = dfs()
            return node
        }
        return dfs()
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-300',
    number: 300,
    title: "Longest Increasing Subsequence",
    titleZh: "最长递增子序列",
    slug: 'longest-increasing-subsequence',
    type: LeetCodeType.binarySearch,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/300-LongestIncreasingSubsequence.go',
    annotationZh: r'''核心思路：使用贪心+二分查找维护一个数组 tails，其中 tails[i] 表示长度为 i+1 的递增子序列的最小末尾元素。遍历 nums，对于每个元素 x，在 tails 中二分查找第一个大于等于 x 的位置 pos（即 lower_bound）。如果 pos 等于 tails 长度，说明 x 可以扩展最长子序列，将 x 追加到 tails；否则用 x 替换 tails[pos]，以保持更小的末尾元素，为后续扩展提供更多可能。最终 tails 的长度即为最长递增子序列的长度。关键步骤：初始化 tails 为空；遍历每个元素；二分查找插入位置；更新 tails。时间复杂度 O(n log n)，空间复杂度 O(n)。''',
    annotationEn: r'''Core idea: Use a greedy approach with binary search, maintaining an array tails where tails[i] is the minimum possible tail value of an increasing subsequence of length i+1. Iterate through nums; for each x, find the first position pos in tails where tails[pos] >= x (lower_bound). If pos equals the length of tails, x extends the longest subsequence, so append x; otherwise, replace tails[pos] with x to keep a smaller tail, enabling more future extensions. The length of tails at the end is the length of the longest increasing subsequence. Key steps: initialize tails empty; iterate each element; binary search for insertion position; update tails. Time complexity O(n log n), space complexity O(n).''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    int lengthOfLIS(vector<int>& nums) {
        vector<int> tails;
        for (int x : nums) {
            auto it = lower_bound(tails.begin(), tails.end(), x);
            if (it == tails.end()) tails.push_back(x);
            else *it = x;
        }
        return tails.size();
    }
};''',
      'python': r'''class Solution:
    def lengthOfLIS(self, nums: List[int]) -> int:
        tails = []
        for x in nums:
            pos = bisect_left(tails, x)
            if pos == len(tails):
                tails.append(x)
            else:
                tails[pos] = x
        return len(tails)''',
      'java': r'''class Solution {
    public int lengthOfLIS(int[] nums) {
        int[] tails = new int[nums.length];
        int len = 0;
        for (int x : nums) {
            int lo = 0, hi = len;
            while (lo < hi) {
                int mid = lo + (hi - lo) / 2;
                if (tails[mid] < x) lo = mid + 1;
                else hi = mid;
            }
            tails[lo] = x;
            if (lo == len) len++;
        }
        return len;
    }
}''',
      'javascript': r'''var lengthOfLIS = function(nums) {
    const tails = [];
    for (const x of nums) {
        let lo = 0, hi = tails.length;
        while (lo < hi) {
            const mid = (lo + hi) >> 1;
            if (tails[mid] < x) lo = mid + 1;
            else hi = mid;
        }
        tails[lo] = x;
    }
    return tails.length;
};''',
      'go': r'''func lengthOfLIS(nums []int) int {
    tails := []int{}
    for _, x := range nums {
        lo, hi := 0, len(tails)
        for lo < hi {
            mid := lo + (hi-lo)/2
            if tails[mid] < x {
                lo = mid + 1
            } else {
                hi = mid
            }
        }
        if lo == len(tails) {
            tails = append(tails, x)
        } else {
            tails[lo] = x
        }
    }
    return len(tails)
}''',
      'php': r'''class Solution {
    function lengthOfLIS($nums) {
        $tails = [];
        foreach ($nums as $x) {
            $lo = 0;
            $hi = count($tails);
            while ($lo < $hi) {
                $mid = intdiv($lo + $hi, 2);
                if ($tails[$mid] < $x) {
                    $lo = $mid + 1;
                } else {
                    $hi = $mid;
                }
            }
            $tails[$lo] = $x;
        }
        return count($tails);
    }
}''',
      'typescript': r'''function lengthOfLIS(nums: number[]): number {
    const tails: number[] = [];
    for (const x of nums) {
        let lo = 0, hi = tails.length;
        while (lo < hi) {
            const mid = (lo + hi) >> 1;
            if (tails[mid] < x) lo = mid + 1;
            else hi = mid;
        }
        tails[lo] = x;
    }
    return tails.length;
}''',
      'ruby': r'''def length_of_lis(nums)
  tails = []
  nums.each do |x|
    pos = tails.bsearch_index { |v| v >= x } || tails.length
    tails[pos] = x
  end
  tails.length
end''',
      'rust': r'''impl Solution {
    pub fn length_of_lis(nums: Vec<i32>) -> i32 {
        let mut tails: Vec<i32> = Vec::new();
        for x in nums {
            let pos = tails.partition_point(|&v| v < x);
            if pos == tails.len() {
                tails.push(x);
            } else {
                tails[pos] = x;
            }
        }
        tails.len() as i32
    }
}''',
      'kotlin': r'''class Solution {
    fun lengthOfLIS(nums: IntArray): Int {
        val tails = mutableListOf<Int>()
        for (x in nums) {
            var lo = 0
            var hi = tails.size
            while (lo < hi) {
                val mid = (lo + hi) / 2
                if (tails[mid] < x) lo = mid + 1
                else hi = mid
            }
            if (lo == tails.size) tails.add(x)
            else tails[lo] = x
        }
        return tails.size
    }
}''',
      'swift': r'''class Solution {
    func lengthOfLIS(_ nums: [Int]) -> Int {
        var tails = [Int]()
        for x in nums {
            var lo = 0, hi = tails.count
            while lo < hi {
                let mid = (lo + hi) / 2
                if tails[mid] < x {
                    lo = mid + 1
                } else {
                    hi = mid
                }
            }
            if lo == tails.count {
                tails.append(x)
            } else {
                tails[lo] = x
            }
        }
        return tails.count
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-301',
    number: 301,
    title: "Remove Invalid Parentheses",
    titleZh: "删除无效的括号",
    slug: 'remove-invalid-parentheses',
    type: LeetCodeType.backtracking,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/301-RemoveInvalidParentheses.go',
    annotationZh: r'''核心思路是使用 BFS 逐层删除括号，直到找到有效字符串。首先检查当前字符串是否有效，若有效则加入结果集。否则，对每个括号位置尝试删除，生成新字符串并加入下一层队列，同时用集合去重避免重复处理。由于 BFS 按删除次数递增，第一次遇到有效字符串时，当前层所有有效字符串即为最少删除的解。关键步骤：1. 定义有效性检查函数，遍历字符串，遇到 '(' 计数加一，遇到 ')' 计数减一，若计数为负则无效，最后计数为零则有效。2. 初始化队列和已访问集合。3. 逐层处理，若当前层有有效字符串，收集所有有效结果并返回。4. 否则，对每个字符串的每个括号位置删除，生成新字符串，若未访问则加入下一层。时间复杂度 O(n * 2^n) 最坏情况，空间复杂度 O(2^n) 存储队列和集合。''',
    annotationEn: r'''The core idea is to use BFS to remove parentheses level by level until valid strings are found. First, check if the current string is valid; if so, add it to the result set. Otherwise, try removing each parenthesis to generate new strings for the next level, using a set to avoid duplicates. Since BFS processes by increasing number of removals, the first level containing valid strings gives the minimum removals. Key steps: 1. Define a validity check: iterate through the string, increment count for '(', decrement for ')', if count becomes negative it's invalid, and finally count must be zero. 2. Initialize a queue and a visited set. 3. Process level by level; if any valid string is found in the current level, collect all valid results and return. 4. Otherwise, for each string, remove each parenthesis, generate new strings, and add unvisited ones to the next level. Time complexity is O(n * 2^n) in the worst case, and space complexity is O(2^n) for the queue and set.''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    vector<string> removeInvalidParentheses(string s) {
        vector<string> res;
        unordered_set<string> visited;
        queue<string> q;
        q.push(s);
        visited.insert(s);
        bool found = false;
        while (!q.empty()) {
            int size = q.size();
            for (int i = 0; i < size; ++i) {
                string cur = q.front(); q.pop();
                if (isValid(cur)) {
                    res.push_back(cur);
                    found = true;
                }
                if (found) continue;
                for (int j = 0; j < cur.size(); ++j) {
                    if (cur[j] != '(' && cur[j] != ')') continue;
                    string next = cur.substr(0, j) + cur.substr(j + 1);
                    if (!visited.count(next)) {
                        visited.insert(next);
                        q.push(next);
                    }
                }
            }
            if (found) break;
        }
        return res;
    }
    bool isValid(const string& s) {
        int count = 0;
        for (char c : s) {
            if (c == '(') count++;
            else if (c == ')') {
                count--;
                if (count < 0) return false;
            }
        }
        return count == 0;
    }
};''',
      'python': r'''class Solution:
    def removeInvalidParentheses(self, s: str) -> List[str]:
        def isValid(t):
            cnt = 0
            for c in t:
                if c == '(':
                    cnt += 1
                elif c == ')':
                    cnt -= 1
                    if cnt < 0:
                        return False
            return cnt == 0
        res = []
        visited = {s}
        q = deque([s])
        found = False
        while q:
            for _ in range(len(q)):
                cur = q.popleft()
                if isValid(cur):
                    res.append(cur)
                    found = True
                if found:
                    continue
                for i, c in enumerate(cur):
                    if c not in '()':
                        continue
                    nxt = cur[:i] + cur[i+1:]
                    if nxt not in visited:
                        visited.add(nxt)
                        q.append(nxt)
            if found:
                break
        return res''',
      'java': r'''class Solution {
    public List<String> removeInvalidParentheses(String s) {
        List<String> res = new ArrayList<>();
        Set<String> visited = new HashSet<>();
        Queue<String> q = new LinkedList<>();
        q.offer(s);
        visited.add(s);
        boolean found = false;
        while (!q.isEmpty()) {
            int size = q.size();
            for (int i = 0; i < size; i++) {
                String cur = q.poll();
                if (isValid(cur)) {
                    res.add(cur);
                    found = true;
                }
                if (found) continue;
                for (int j = 0; j < cur.length(); j++) {
                    if (cur.charAt(j) != '(' && cur.charAt(j) != ')') continue;
                    String next = cur.substring(0, j) + cur.substring(j + 1);
                    if (visited.add(next)) {
                        q.offer(next);
                    }
                }
            }
            if (found) break;
        }
        return res;
    }
    private boolean isValid(String s) {
        int count = 0;
        for (char c : s.toCharArray()) {
            if (c == '(') count++;
            else if (c == ')') {
                count--;
                if (count < 0) return false;
            }
        }
        return count == 0;
    }
}''',
      'javascript': r'''/**
 * @param {string} s
 * @return {string[]}
 */
var removeInvalidParentheses = function(s) {
    const isValid = (t) => {
        let cnt = 0;
        for (const c of t) {
            if (c === '(') cnt++;
            else if (c === ')') {
                cnt--;
                if (cnt < 0) return false;
            }
        }
        return cnt === 0;
    };
    const res = [];
    const visited = new Set([s]);
    let q = [s];
    let found = false;
    while (q.length) {
        const nextQ = [];
        for (const cur of q) {
            if (isValid(cur)) {
                res.push(cur);
                found = true;
            }
            if (found) continue;
            for (let i = 0; i < cur.length; i++) {
                if (cur[i] !== '(' && cur[i] !== ')') continue;
                const nxt = cur.slice(0, i) + cur.slice(i + 1);
                if (!visited.has(nxt)) {
                    visited.add(nxt);
                    nextQ.push(nxt);
                }
            }
        }
        if (found) break;
        q = nextQ;
    }
    return res;
};''',
      'go': r'''func removeInvalidParentheses(s string) []string {
    isValid := func(t string) bool {
        cnt := 0
        for _, c := range t {
            if c == '(' {
                cnt++
            } else if c == ')' {
                cnt--
                if cnt < 0 {
                    return false
                }
            }
        }
        return cnt == 0
    }
    res := []string{}
    visited := map[string]bool{s: true}
    q := []string{s}
    found := false
    for len(q) > 0 {
        nextQ := []string{}
        for _, cur := range q {
            if isValid(cur) {
                res = append(res, cur)
                found = true
            }
            if found {
                continue
            }
            for i := 0; i < len(cur); i++ {
                if cur[i] != '(' && cur[i] != ')' {
                    continue
                }
                nxt := cur[:i] + cur[i+1:]
                if !visited[nxt] {
                    visited[nxt] = true
                    nextQ = append(nextQ, nxt)
                }
            }
        }
        if found {
            break
        }
        q = nextQ
    }
    return res
}''',
      'php': r'''class Solution {
    function removeInvalidParentheses($s) {
        $isValid = function($t) {
            $cnt = 0;
            for ($i = 0; $i < strlen($t); $i++) {
                $c = $t[$i];
                if ($c == '(') $cnt++;
                elseif ($c == ')') {
                    $cnt--;
                    if ($cnt < 0) return false;
                }
            }
            return $cnt == 0;
        };
        $res = [];
        $visited = [$s => true];
        $q = [$s];
        $found = false;
        while (!empty($q)) {
            $nextQ = [];
            foreach ($q as $cur) {
                if ($isValid($cur)) {
                    $res[] = $cur;
                    $found = true;
                }
                if ($found) continue;
                for ($i = 0; $i < strlen($cur); $i++) {
                    if ($cur[$i] != '(' && $cur[$i] != ')') continue;
                    $nxt = substr($cur, 0, $i) . substr($cur, $i + 1);
                    if (!isset($visited[$nxt])) {
                        $visited[$nxt] = true;
                        $nextQ[] = $nxt;
                    }
                }
            }
            if ($found) break;
            $q = $nextQ;
        }
        return $res;
    }
}''',
      'typescript': r'''function removeInvalidParentheses(s: string): string[] {
    const isValid = (t: string): boolean => {
        let cnt = 0;
        for (const c of t) {
            if (c === '(') cnt++;
            else if (c === ')') {
                cnt--;
                if (cnt < 0) return false;
            }
        }
        return cnt === 0;
    };
    const res: string[] = [];
    const visited = new Set<string>([s]);
    let q: string[] = [s];
    let found = false;
    while (q.length) {
        const nextQ: string[] = [];
        for (const cur of q) {
            if (isValid(cur)) {
                res.push(cur);
                found = true;
            }
            if (found) continue;
            for (let i = 0; i < cur.length; i++) {
                if (cur[i] !== '(' && cur[i] !== ')') continue;
                const nxt = cur.slice(0, i) + cur.slice(i + 1);
                if (!visited.has(nxt)) {
                    visited.add(nxt);
                    nextQ.push(nxt);
                }
            }
        }
        if (found) break;
        q = nextQ;
    }
    return res;
}''',
      'ruby': r'''def remove_invalid_parentheses(s)
  is_valid = lambda do |t|
    cnt = 0
    t.each_char do |c|
      if c == '('
        cnt += 1
      elsif c == ')'
        cnt -= 1
        return false if cnt < 0
      end
    end
    cnt == 0
  end
  res = []
  visited = { s => true }
  q = [s]
  found = false
  until q.empty?
    next_q = []
    q.each do |cur|
      if is_valid.call(cur)
        res << cur
        found = true
      end
      next if found
      cur.each_char.with_index do |c, i|
        next unless c == '(' || c == ')'
        nxt = cur[0...i] + cur[(i + 1)..-1]
        unless visited[nxt]
          visited[nxt] = true
          next_q << nxt
        end
      end
    end
    break if found
    q = next_q
  end
  res
end''',
      'rust': r'''impl Solution {
    pub fn remove_invalid_parentheses(s: String) -> Vec<String> {
        fn is_valid(t: &str) -> bool {
            let mut cnt = 0;
            for c in t.chars() {
                if c == '(' {
                    cnt += 1;
                } else if c == ')' {
                    cnt -= 1;
                    if cnt < 0 {
                        return false;
                    }
                }
            }
            cnt == 0
        }
        let mut res = Vec::new();
        let mut visited = std::collections::HashSet::new();
        visited.insert(s.clone());
        let mut q = std::collections::VecDeque::new();
        q.push_back(s);
        let mut found = false;
        while !q.is_empty() {
            let size = q.len();
            for _ in 0..size {
                let cur = q.pop_front().unwrap();
                if is_valid(&cur) {
                    res.push(cur.clone());
                    found = true;
                }
                if found {
                    continue;
                }
                for (i, c) in cur.chars().enumerate() {
                    if c != '(' && c != ')' {
                        continue;
                    }
                    let mut nxt = cur.clone();
                    nxt.remove(i);
                    if visited.insert(nxt.clone()) {
                        q.push_back(nxt);
                    }
                }
            }
            if found {
                break;
            }
        }
        res
    }
}''',
      'kotlin': r'''class Solution {
    fun removeInvalidParentheses(s: String): List<String> {
        fun isValid(t: String): Boolean {
            var cnt = 0
            for (c in t) {
                if (c == '(') cnt++
                else if (c == ')') {
                    cnt--
                    if (cnt < 0) return false
                }
            }
            return cnt == 0
        }
        val res = mutableListOf<String>()
        val visited = mutableSetOf(s)
        val q = ArrayDeque<String>()
        q.add(s)
        var found = false
        while (q.isNotEmpty()) {
            val size = q.size
            repeat(size) {
                val cur = q.removeFirst()
                if (isValid(cur)) {
                    res.add(cur)
                    found = true
                }
                if (found) return@repeat
                for (i in cur.indices) {
                    if (cur[i] != '(' && cur[i] != ')') continue
                    val nxt = cur.substring(0, i) + cur.substring(i + 1)
                    if (visited.add(nxt)) {
                        q.add(nxt)
                    }
                }
            }
            if (found) break
        }
        return res
    }
}''',
      'swift': r'''class Solution {
    func removeInvalidParentheses(_ s: String) -> [String] {
        func isValid(_ t: String) -> Bool {
            var cnt = 0
            for c in t {
                if c == "(" {
                    cnt += 1
                } else if c == ")" {
                    cnt -= 1
                    if cnt < 0 { return false }
                }
            }
            return cnt == 0
        }
        var res = [String]()
        var visited = Set<String>([s])
        var q = [s]
        var found = false
        while !q.isEmpty {
            var nextQ = [String]()
            for cur in q {
                if isValid(cur) {
                    res.append(cur)
                    found = true
                }
                if found { continue }
                for (i, c) in cur.enumerated() {
                    if c != "(" && c != ")" { continue }
                    let idx = cur.index(cur.startIndex, offsetBy: i)
                    var nxt = cur
                    nxt.remove(at: idx)
                    if visited.insert(nxt).inserted {
                        nextQ.append(nxt)
                    }
                }
            }
            if found { break }
            q = nextQ
        }
        return res
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-309',
    number: 309,
    title: "Best Time to Buy and Sell Stock with Cooldown",
    titleZh: "最佳买卖股票时机含冷冻期",
    slug: 'best-time-to-buy-and-sell-stock-with-cooldown',
    type: LeetCodeType.dynamicProgramming,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/309-BestTimeToBuyAndSellStockWithCooldown.go',
    annotationZh: r'''核心思路是状态机动态规划。每天结束时股票只可能处于三种状态：持有股票 hold、不持有且处于冷冻期 cooldown、不持有且可买入 free。转移为：hold = max(hold, free - price)，cooldown = hold + price（卖出），free = max(free, cooldown)。初始 hold 为负无穷，free 为 0，cooldown 为 0。遍历价格数组，用上一轮状态更新当前状态，避免同一天买卖。最终答案为 max(free, cooldown)。关键步骤：定义三状态、按天转移、滚动变量优化空间。时间复杂度 O(n)，空间复杂度 O(1)。''',
    annotationEn: r'''Use a three-state dynamic programming machine. At the end of each day the stock can be in one of three states: hold (holding a share), cooldown (just sold, cannot buy tomorrow), or free (not holding and allowed to buy). Transitions: hold = max(hold, free - price); cooldown = hold + price; free = max(free, cooldown). Initialize hold to negative infinity, free and cooldown to 0. Iterate through prices, updating states from the previous day's values so buying and selling cannot happen on the same day. The answer is max(free, cooldown). Key steps: define three states, apply daily transitions, and use rolling variables to save space. Time complexity O(n), space complexity O(1).''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    int maxProfit(vector<int>& prices) {
        int hold = INT_MIN / 2, free = 0, cooldown = 0;
        for (int p : prices) {
            int newHold = max(hold, free - p);
            int newCooldown = hold + p;
            int newFree = max(free, cooldown);
            hold = newHold;
            cooldown = newCooldown;
            free = newFree;
        }
        return max(free, cooldown);
    }
};''',
      'python': r'''class Solution:
    def maxProfit(self, prices: List[int]) -> int:
        hold = float('-inf')
        free = 0
        cooldown = 0
        for p in prices:
            new_hold = max(hold, free - p)
            new_cooldown = hold + p
            new_free = max(free, cooldown)
            hold, cooldown, free = new_hold, new_cooldown, new_free
        return max(free, cooldown)''',
      'java': r'''class Solution {
    public int maxProfit(int[] prices) {
        int hold = Integer.MIN_VALUE / 2;
        int free = 0;
        int cooldown = 0;
        for (int p : prices) {
            int newHold = Math.max(hold, free - p);
            int newCooldown = hold + p;
            int newFree = Math.max(free, cooldown);
            hold = newHold;
            cooldown = newCooldown;
            free = newFree;
        }
        return Math.max(free, cooldown);
    }
}''',
      'javascript': r'''/**
 * @param {number[]} prices
 * @return {number}
 */
var maxProfit = function(prices) {
    let hold = -Infinity;
    let free = 0;
    let cooldown = 0;
    for (const p of prices) {
        const newHold = Math.max(hold, free - p);
        const newCooldown = hold + p;
        const newFree = Math.max(free, cooldown);
        hold = newHold;
        cooldown = newCooldown;
        free = newFree;
    }
    return Math.max(free, cooldown);
};''',
      'go': r'''func maxProfit(prices []int) int {
    hold := -1 << 30
    free := 0
    cooldown := 0
    for _, p := range prices {
        newHold := max(hold, free-p)
        newCooldown := hold + p
        newFree := max(free, cooldown)
        hold = newHold
        cooldown = newCooldown
        free = newFree
    }
    return max(free, cooldown)
}

func max(a, b int) int {
    if a > b {
        return a
    }
    return b
}''',
      'php': r'''class Solution {
    function maxProfit($prices) {
        $hold = PHP_INT_MIN / 2;
        $free = 0;
        $cooldown = 0;
        foreach ($prices as $p) {
            $newHold = max($hold, $free - $p);
            $newCooldown = $hold + $p;
            $newFree = max($free, $cooldown);
            $hold = $newHold;
            $cooldown = $newCooldown;
            $free = $newFree;
        }
        return max($free, $cooldown);
    }
}''',
      'typescript': r'''function maxProfit(prices: number[]): number {
    let hold = -Infinity;
    let free = 0;
    let cooldown = 0;
    for (const p of prices) {
        const newHold = Math.max(hold, free - p);
        const newCooldown = hold + p;
        const newFree = Math.max(free, cooldown);
        hold = newHold;
        cooldown = newCooldown;
        free = newFree;
    }
    return Math.max(free, cooldown);
}''',
      'ruby': r'''def max_profit(prices)
  hold = -Float::INFINITY
  free = 0
  cooldown = 0
  prices.each do |p|
    new_hold = [hold, free - p].max
    new_cooldown = hold + p
    new_free = [free, cooldown].max
    hold = new_hold
    cooldown = new_cooldown
    free = new_free
  end
  [free, cooldown].max
end''',
      'rust': r'''impl Solution {
    pub fn max_profit(prices: Vec<i32>) -> i32 {
        let mut hold = i32::MIN / 2;
        let mut free = 0;
        let mut cooldown = 0;
        for p in prices {
            let new_hold = hold.max(free - p);
            let new_cooldown = hold + p;
            let new_free = free.max(cooldown);
            hold = new_hold;
            cooldown = new_cooldown;
            free = new_free;
        }
        free.max(cooldown)
    }
}''',
      'kotlin': r'''class Solution {
    fun maxProfit(prices: IntArray): Int {
        var hold = Int.MIN_VALUE / 2
        var free = 0
        var cooldown = 0
        for (p in prices) {
            val newHold = maxOf(hold, free - p)
            val newCooldown = hold + p
            val newFree = maxOf(free, cooldown)
            hold = newHold
            cooldown = newCooldown
            free = newFree
        }
        return maxOf(free, cooldown)
    }
}''',
      'swift': r'''class Solution {
    func maxProfit(_ prices: [Int]) -> Int {
        var hold = Int.min / 2
        var free = 0
        var cooldown = 0
        for p in prices {
            let newHold = max(hold, free - p)
            let newCooldown = hold + p
            let newFree = max(free, cooldown)
            hold = newHold
            cooldown = newCooldown
            free = newFree
        }
        return max(free, cooldown)
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-312',
    number: 312,
    title: "Burst Balloons",
    titleZh: "戳气球",
    slug: 'burst-balloons',
    type: LeetCodeType.dynamicProgramming,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/312-BurstBalloons.go',
    annotationZh: r'''核心思路是区间动态规划，逆向思考“最后戳破的气球”。在 nums 两端各补一个 1，设 dp[i][j] 表示戳破开区间 (i,j) 内所有气球能获得的最大金币。枚举区间内最后被戳破的位置 k，则它左右两侧已全部清空，此时戳破 k 的收益为 nums[i]*nums[k]*nums[j]，加上左右子区间的最优值：dp[i][j]=max(dp[i][k]+dp[k][j]+nums[i]*nums[k]*nums[j])。按区间长度从小到大计算，最终答案为 dp[0][n+1]。时间复杂度 O(n^3)，空间复杂度 O(n^2)。''',
    annotationEn: r'''The key idea is interval dynamic programming by thinking backwards: choose which balloon is burst last. Pad nums with 1 at both ends. Let dp[i][j] be the maximum coins obtainable by bursting all balloons strictly between i and j. If k is the last balloon burst in (i,j), then all other balloons in that interval are already gone, so bursting k yields nums[i]*nums[k]*nums[j], plus the optimal results of the left and right subintervals: dp[i][j] = max(dp[i][k] + dp[k][j] + nums[i]*nums[k]*nums[j]). Compute intervals in increasing length order, and the answer is dp[0][n+1]. Time complexity is O(n^3) and space complexity is O(n^2).''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    int maxCoins(vector<int>& nums) {
        int n = nums.size();
        vector<int> a(n + 2, 1);
        for (int i = 0; i < n; ++i) a[i + 1] = nums[i];
        vector<vector<int>> dp(n + 2, vector<int>(n + 2, 0));
        for (int len = 2; len <= n + 1; ++len) {
            for (int i = 0; i + len <= n + 1; ++i) {
                int j = i + len;
                for (int k = i + 1; k < j; ++k) {
                    dp[i][j] = max(dp[i][j], dp[i][k] + dp[k][j] + a[i] * a[k] * a[j]);
                }
            }
        }
        return dp[0][n + 1];
    }
};''',
      'python': r'''class Solution:
    def maxCoins(self, nums: List[int]) -> int:
        a = [1] + nums + [1]
        n = len(a)
        dp = [[0] * n for _ in range(n)]
        for length in range(2, n):
            for i in range(n - length):
                j = i + length
                best = 0
                for k in range(i + 1, j):
                    best = max(best, dp[i][k] + dp[k][j] + a[i] * a[k] * a[j])
                dp[i][j] = best
        return dp[0][n - 1]''',
      'java': r'''class Solution {
    public int maxCoins(int[] nums) {
        int n = nums.length;
        int[] a = new int[n + 2];
        a[0] = 1;
        a[n + 1] = 1;
        for (int i = 0; i < n; i++) a[i + 1] = nums[i];
        int[][] dp = new int[n + 2][n + 2];
        for (int len = 2; len <= n + 1; len++) {
            for (int i = 0; i + len <= n + 1; i++) {
                int j = i + len;
                for (int k = i + 1; k < j; k++) {
                    dp[i][j] = Math.max(dp[i][j], dp[i][k] + dp[k][j] + a[i] * a[k] * a[j]);
                }
            }
        }
        return dp[0][n + 1];
    }
}''',
      'javascript': r'''/**
 * @param {number[]} nums
 * @return {number}
 */
var maxCoins = function(nums) {
    const a = [1, ...nums, 1];
    const n = a.length;
    const dp = Array.from({ length: n }, () => new Array(n).fill(0));
    for (let len = 2; len < n; len++) {
        for (let i = 0; i + len < n; i++) {
            const j = i + len;
            for (let k = i + 1; k < j; k++) {
                dp[i][j] = Math.max(dp[i][j], dp[i][k] + dp[k][j] + a[i] * a[k] * a[j]);
            }
        }
    }
    return dp[0][n - 1];
};''',
      'go': r'''func maxCoins(nums []int) int {
    n := len(nums)
    a := make([]int, n+2)
    a[0], a[n+1] = 1, 1
    copy(a[1:], nums)
    dp := make([][]int, n+2)
    for i := range dp {
        dp[i] = make([]int, n+2)
    }
    for length := 2; length <= n+1; length++ {
        for i := 0; i+length <= n+1; i++ {
            j := i + length
            for k := i + 1; k < j; k++ {
                v := dp[i][k] + dp[k][j] + a[i]*a[k]*a[j]
                if v > dp[i][j] {
                    dp[i][j] = v
                }
            }
        }
    }
    return dp[0][n+1]
}''',
      'php': r'''class Solution {
    function maxCoins($nums) {
        $n = count($nums);
        $a = array_merge([1], $nums, [1]);
        $dp = array_fill(0, $n + 2, array_fill(0, $n + 2, 0));
        for ($len = 2; $len <= $n + 1; $len++) {
            for ($i = 0; $i + $len <= $n + 1; $i++) {
                $j = $i + $len;
                for ($k = $i + 1; $k < $j; $k++) {
                    $v = $dp[$i][$k] + $dp[$k][$j] + $a[$i] * $a[$k] * $a[$j];
                    if ($v > $dp[$i][$j]) $dp[$i][$j] = $v;
                }
            }
        }
        return $dp[0][$n + 1];
    }
}''',
      'typescript': r'''function maxCoins(nums: number[]): number {
    const a = [1, ...nums, 1];
    const n = a.length;
    const dp: number[][] = Array.from({ length: n }, () => new Array(n).fill(0));
    for (let len = 2; len < n; len++) {
        for (let i = 0; i + len < n; i++) {
            const j = i + len;
            for (let k = i + 1; k < j; k++) {
                dp[i][j] = Math.max(dp[i][j], dp[i][k] + dp[k][j] + a[i] * a[k] * a[j]);
            }
        }
    }
    return dp[0][n - 1];
}''',
      'ruby': r'''def max_coins(nums)
  a = [1] + nums + [1]
  n = a.length
  dp = Array.new(n) { Array.new(n, 0) }
  (2...n).each do |len|
    (0...(n - len)).each do |i|
      j = i + len
      (i + 1...j).each do |k|
        v = dp[i][k] + dp[k][j] + a[i] * a[k] * a[j]
        dp[i][j] = v if v > dp[i][j]
      end
    end
  end
  dp[0][n - 1]
end''',
      'rust': r'''impl Solution {
    pub fn max_coins(nums: Vec<i32>) -> i32 {
        let n = nums.len();
        let mut a = vec![1; n + 2];
        for i in 0..n {
            a[i + 1] = nums[i];
        }
        let mut dp = vec![vec![0i32; n + 2]; n + 2];
        for len in 2..=n + 1 {
            for i in 0..=(n + 1 - len) {
                let j = i + len;
                for k in (i + 1)..j {
                    let v = dp[i][k] + dp[k][j] + a[i] * a[k] * a[j];
                    if v > dp[i][j] {
                        dp[i][j] = v;
                    }
                }
            }
        }
        dp[0][n + 1]
    }
}''',
      'kotlin': r'''class Solution {
    fun maxCoins(nums: IntArray): Int {
        val n = nums.size
        val a = IntArray(n + 2) { 1 }
        for (i in 0 until n) a[i + 1] = nums[i]
        val dp = Array(n + 2) { IntArray(n + 2) }
        for (len in 2..n + 1) {
            for (i in 0..n + 1 - len) {
                val j = i + len
                for (k in i + 1 until j) {
                    val v = dp[i][k] + dp[k][j] + a[i] * a[k] * a[j]
                    if (v > dp[i][j]) dp[i][j] = v
                }
            }
        }
        return dp[0][n + 1]
    }
}''',
      'swift': r'''class Solution {
    func maxCoins(_ nums: [Int]) -> Int {
        let n = nums.count
        var a = [Int](repeating: 1, count: n + 2)
        for i in 0..<n { a[i + 1] = nums[i] }
        var dp = [[Int]](repeating: [Int](repeating: 0, count: n + 2), count: n + 2)
        for len in 2...(n + 1) {
            for i in 0...(n + 1 - len) {
                let j = i + len
                for k in (i + 1)..<j {
                    let v = dp[i][k] + dp[k][j] + a[i] * a[k] * a[j]
                    if v > dp[i][j] { dp[i][j] = v }
                }
            }
        }
        return dp[0][n + 1]
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-322',
    number: 322,
    title: "Coin Change",
    titleZh: "零钱兑换",
    slug: 'coin-change',
    type: LeetCodeType.dynamicProgramming,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/322-CoinChange.go',
    annotationZh: r'''核心思路：完全背包型动态规划。定义 dp[i] 为凑出金额 i 所需的最少硬币数，dp[0]=0，其余初始化为 amount+1（表示不可达）。对每个金额 i 从 1 到 amount，枚举每种硬币 c，若 i>=c 且 dp[i-c] 可达，则 dp[i]=min(dp[i], dp[i-c]+1)。关键步骤：先初始化哨兵值，再按金额递增顺序转移，保证子问题已求解；最后若 dp[amount] 仍为哨兵值则返回 -1，否则返回 dp[amount]。时间复杂度 O(amount * n)，n 为硬币种类数；空间复杂度 O(amount)。''',
    annotationEn: r'''Core idea: unbounded knapsack dynamic programming. Let dp[i] be the minimum number of coins needed to make amount i. Initialize dp[0] = 0 and all other entries to amount + 1 as an unreachable sentinel. For each amount i from 1 to amount, iterate over every coin c; if i >= c and dp[i - c] is reachable, update dp[i] = min(dp[i], dp[i - c] + 1). Key steps: set the sentinel first, then process amounts in increasing order so subproblems are already solved. Finally, if dp[amount] is still the sentinel, return -1; otherwise return dp[amount]. Time complexity is O(amount * n), where n is the number of coin denominations, and space complexity is O(amount).''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    int coinChange(vector<int>& coins, int amount) {
        int INF = amount + 1;
        vector<int> dp(amount + 1, INF);
        dp[0] = 0;
        for (int i = 1; i <= amount; ++i) {
            for (int c : coins) {
                if (i >= c && dp[i - c] != INF) {
                    dp[i] = min(dp[i], dp[i - c] + 1);
                }
            }
        }
        return dp[amount] == INF ? -1 : dp[amount];
    }
};''',
      'python': r'''class Solution:
    def coinChange(self, coins: List[int], amount: int) -> int:
        INF = amount + 1
        dp = [INF] * (amount + 1)
        dp[0] = 0
        for i in range(1, amount + 1):
            for c in coins:
                if i >= c and dp[i - c] != INF:
                    dp[i] = min(dp[i], dp[i - c] + 1)
        return -1 if dp[amount] == INF else dp[amount]''',
      'java': r'''class Solution {
    public int coinChange(int[] coins, int amount) {
        int INF = amount + 1;
        int[] dp = new int[amount + 1];
        java.util.Arrays.fill(dp, INF);
        dp[0] = 0;
        for (int i = 1; i <= amount; i++) {
            for (int c : coins) {
                if (i >= c && dp[i - c] != INF) {
                    dp[i] = Math.min(dp[i], dp[i - c] + 1);
                }
            }
        }
        return dp[amount] == INF ? -1 : dp[amount];
    }
}''',
      'javascript': r'''/**
 * @param {number[]} coins
 * @param {number} amount
 * @return {number}
 */
var coinChange = function(coins, amount) {
    const INF = amount + 1;
    const dp = new Array(amount + 1).fill(INF);
    dp[0] = 0;
    for (let i = 1; i <= amount; i++) {
        for (const c of coins) {
            if (i >= c && dp[i - c] !== INF) {
                dp[i] = Math.min(dp[i], dp[i - c] + 1);
            }
        }
    }
    return dp[amount] === INF ? -1 : dp[amount];
};''',
      'go': r'''func coinChange(coins []int, amount int) int {
    INF := amount + 1
    dp := make([]int, amount+1)
    for i := range dp {
        dp[i] = INF
    }
    dp[0] = 0
    for i := 1; i <= amount; i++ {
        for _, c := range coins {
            if i >= c && dp[i-c] != INF {
                if dp[i-c]+1 < dp[i] {
                    dp[i] = dp[i-c] + 1
                }
            }
        }
    }
    if dp[amount] == INF {
        return -1
    }
    return dp[amount]
}''',
      'php': r'''class Solution {
    function coinChange($coins, $amount) {
        $INF = $amount + 1;
        $dp = array_fill(0, $amount + 1, $INF);
        $dp[0] = 0;
        for ($i = 1; $i <= $amount; $i++) {
            foreach ($coins as $c) {
                if ($i >= $c && $dp[$i - $c] != $INF) {
                    $dp[$i] = min($dp[$i], $dp[$i - $c] + 1);
                }
            }
        }
        return $dp[$amount] == $INF ? -1 : $dp[$amount];
    }
}''',
      'typescript':
          r'''function coinChange(coins: number[], amount: number): number {
    const INF = amount + 1;
    const dp: number[] = new Array(amount + 1).fill(INF);
    dp[0] = 0;
    for (let i = 1; i <= amount; i++) {
        for (const c of coins) {
            if (i >= c && dp[i - c] !== INF) {
                dp[i] = Math.min(dp[i], dp[i - c] + 1);
            }
        }
    }
    return dp[amount] === INF ? -1 : dp[amount];
}''',
      'ruby': r'''def coin_change(coins, amount)
  inf = amount + 1
  dp = Array.new(amount + 1, inf)
  dp[0] = 0
  (1..amount).each do |i|
    coins.each do |c|
      if i >= c && dp[i - c] != inf
        dp[i] = [dp[i], dp[i - c] + 1].min
      end
    end
  end
  dp[amount] == inf ? -1 : dp[amount]
end''',
      'rust': r'''impl Solution {
    pub fn coin_change(coins: Vec<i32>, amount: i32) -> i32 {
        let amount = amount as usize;
        let inf = amount + 1;
        let mut dp = vec![inf; amount + 1];
        dp[0] = 0;
        for i in 1..=amount {
            for &c in &coins {
                let c = c as usize;
                if i >= c && dp[i - c] != inf {
                    dp[i] = dp[i].min(dp[i - c] + 1);
                }
            }
        }
        if dp[amount] == inf { -1 } else { dp[amount] as i32 }
    }
}''',
      'kotlin': r'''class Solution {
    fun coinChange(coins: IntArray, amount: Int): Int {
        val INF = amount + 1
        val dp = IntArray(amount + 1) { INF }
        dp[0] = 0
        for (i in 1..amount) {
            for (c in coins) {
                if (i >= c && dp[i - c] != INF) {
                    dp[i] = minOf(dp[i], dp[i - c] + 1)
                }
            }
        }
        return if (dp[amount] == INF) -1 else dp[amount]
    }
}''',
      'swift': r'''class Solution {
    func coinChange(_ coins: [Int], _ amount: Int) -> Int {
        let INF = amount + 1
        var dp = Array(repeating: INF, count: amount + 1)
        dp[0] = 0
        for i in 1...amount {
            for c in coins {
                if i >= c && dp[i - c] != INF {
                    dp[i] = min(dp[i], dp[i - c] + 1)
                }
            }
        }
        return dp[amount] == INF ? -1 : dp[amount]
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-337',
    number: 337,
    title: "House Robber III",
    titleZh: "打家劫舍 III",
    slug: 'house-robber-iii',
    type: LeetCodeType.tree,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/337-HouseRobberIII.go',
    annotationZh: r'''核心思路是树形动态规划。对每个节点，返回两个值：rob 表示抢劫该节点时子树能获得的最大金额，skip 表示不抢劫该节点时的最大金额。若抢劫当前节点，则左右子节点都不能抢，金额为 val + 左.skip + 右.skip；若不抢当前节点，则左右子节点各自取 rob 与 skip 的较大值，金额为 max(左.rob, 左.skip) + max(右.rob, 右.skip)。自底向上后序遍历，递归合并左右结果即可。空节点返回 (0,0)。最终答案为根节点 rob 与 skip 的较大值。每个节点只访问一次，时间复杂度 O(n)，递归栈空间 O(h)，最坏 O(n)。''',
    annotationEn: r'''Use tree dynamic programming. For each node, return two values: rob, the maximum amount when this node is robbed, and skip, the maximum amount when it is not robbed. If we rob the current node, neither child can be robbed, so rob = node.val + left.skip + right.skip. If we skip the current node, each child can independently be robbed or skipped, so skip = max(left.rob, left.skip) + max(right.rob, right.skip). Process the tree bottom-up with postorder recursion; a null node returns (0, 0). The answer is max(root.rob, root.skip). Each node is visited once, giving O(n) time and O(h) recursion space, where h is the tree height and can be O(n) in the worst case.''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    pair<int,int> dfs(TreeNode* node) {
        if (!node) return {0, 0};
        auto [lRob, lSkip] = dfs(node->left);
        auto [rRob, rSkip] = dfs(node->right);
        int rob = node->val + lSkip + rSkip;
        int skip = max(lRob, lSkip) + max(rRob, rSkip);
        return {rob, skip};
    }
    int rob(TreeNode* root) {
        auto [r, s] = dfs(root);
        return max(r, s);
    }
};''',
      'python': r'''class Solution:
    def rob(self, root: Optional[TreeNode]) -> int:
        def dfs(node):
            if not node:
                return 0, 0
            l_rob, l_skip = dfs(node.left)
            r_rob, r_skip = dfs(node.right)
            rob = node.val + l_skip + r_skip
            skip = max(l_rob, l_skip) + max(r_rob, r_skip)
            return rob, skip
        return max(dfs(root))''',
      'java': r'''class Solution {
    public int rob(TreeNode root) {
        int[] res = dfs(root);
        return Math.max(res[0], res[1]);
    }
    private int[] dfs(TreeNode node) {
        if (node == null) return new int[]{0, 0};
        int[] left = dfs(node.left);
        int[] right = dfs(node.right);
        int rob = node.val + left[1] + right[1];
        int skip = Math.max(left[0], left[1]) + Math.max(right[0], right[1]);
        return new int[]{rob, skip};
    }
}''',
      'javascript': r'''var rob = function(root) {
    const dfs = (node) => {
        if (!node) return [0, 0];
        const [lRob, lSkip] = dfs(node.left);
        const [rRob, rSkip] = dfs(node.right);
        const rob = node.val + lSkip + rSkip;
        const skip = Math.max(lRob, lSkip) + Math.max(rRob, rSkip);
        return [rob, skip];
    };
    const [r, s] = dfs(root);
    return Math.max(r, s);
};''',
      'go': r'''func rob(root *TreeNode) int {
    var dfs func(*TreeNode) (int, int)
    dfs = func(node *TreeNode) (int, int) {
        if node == nil {
            return 0, 0
        }
        lRob, lSkip := dfs(node.Left)
        rRob, rSkip := dfs(node.Right)
        rob := node.Val + lSkip + rSkip
        skip := max(lRob, lSkip) + max(rRob, rSkip)
        return rob, skip
    }
    r, s := dfs(root)
    return max(r, s)
}''',
      'php': r'''class Solution {
    function rob($root) {
        [$r, $s] = $this->dfs($root);
        return max($r, $s);
    }
    private function dfs($node) {
        if ($node === null) return [0, 0];
        [$lRob, $lSkip] = $this->dfs($node->left);
        [$rRob, $rSkip] = $this->dfs($node->right);
        $rob = $node->val + $lSkip + $rSkip;
        $skip = max($lRob, $lSkip) + max($rRob, $rSkip);
        return [$rob, $skip];
    }
}''',
      'typescript': r'''function rob(root: TreeNode | null): number {
    const dfs = (node: TreeNode | null): [number, number] => {
        if (!node) return [0, 0];
        const [lRob, lSkip] = dfs(node.left);
        const [rRob, rSkip] = dfs(node.right);
        const rob = node.val + lSkip + rSkip;
        const skip = Math.max(lRob, lSkip) + Math.max(rRob, rSkip);
        return [rob, skip];
    };
    const [r, s] = dfs(root);
    return Math.max(r, s);
}''',
      'ruby': r'''def rob(root)
  dfs = lambda do |node|
    return [0, 0] if node.nil?
    l_rob, l_skip = dfs.call(node.left)
    r_rob, r_skip = dfs.call(node.right)
    rob = node.val + l_skip + r_skip
    skip = [l_rob, l_skip].max + [r_rob, r_skip].max
    [rob, skip]
  end
  dfs.call(root).max
end''',
      'rust': r'''impl Solution {
    pub fn rob(root: Option<Rc<RefCell<TreeNode>>>) -> i32 {
        fn dfs(node: Option<Rc<RefCell<TreeNode>>>) -> (i32, i32) {
            match node {
                None => (0, 0),
                Some(n) => {
                    let n = n.borrow();
                    let (l_rob, l_skip) = dfs(n.left.clone());
                    let (r_rob, r_skip) = dfs(n.right.clone());
                    let rob = n.val + l_skip + r_skip;
                    let skip = l_rob.max(l_skip) + r_rob.max(r_skip);
                    (rob, skip)
                }
            }
        }
        let (r, s) = dfs(root);
        r.max(s)
    }
}''',
      'kotlin': r'''class Solution {
    fun rob(root: TreeNode?): Int {
        val (r, s) = dfs(root)
        return maxOf(r, s)
    }
    private fun dfs(node: TreeNode?): Pair<Int, Int> {
        if (node == null) return 0 to 0
        val (lRob, lSkip) = dfs(node.left)
        val (rRob, rSkip) = dfs(node.right)
        val rob = node.`val` + lSkip + rSkip
        val skip = maxOf(lRob, lSkip) + maxOf(rRob, rSkip)
        return rob to skip
    }
}''',
      'swift': r'''class Solution {
    func rob(_ root: TreeNode?) -> Int {
        let (r, s) = dfs(root)
        return max(r, s)
    }
    private func dfs(_ node: TreeNode?) -> (Int, Int) {
        guard let node = node else { return (0, 0) }
        let (lRob, lSkip) = dfs(node.left)
        let (rRob, rSkip) = dfs(node.right)
        let rob = node.val + lSkip + rSkip
        let skip = max(lRob, lSkip) + max(rRob, rSkip)
        return (rob, skip)
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-338',
    number: 338,
    title: "Counting Bits",
    titleZh: "比特位计数",
    slug: 'counting-bits',
    type: LeetCodeType.bitManipulation,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/338-CountingBits.go',
    annotationZh: r'''核心思路：利用二进制递推关系 ans[i] = ans[i >> 1] + (i & 1)。因为 i 右移一位相当于去掉最低位，其 1 的个数已在前面的结果中计算过，再加上最低位是否为 1 即可。关键步骤：先创建长度为 n+1 的数组并令 ans[0]=0；从 i=1 遍历到 n，依次用 ans[i>>1] 加上 i&1 填充 ans[i]。由于 i>>1 严格小于 i，单次顺序遍历即可保证依赖已就绪，无需额外空间。时间复杂度 O(n)，每个元素常数时间计算；空间复杂度 O(n)，用于存放结果数组（不计输出空间则为 O(1)）。''',
    annotationEn: r'''Core idea: use the recurrence ans[i] = ans[i >> 1] + (i & 1). Shifting i right by one removes its lowest bit, and the popcount of that shifted value has already been computed earlier in the array; we then add 1 if the removed lowest bit was set. Steps: allocate an array of length n + 1 with ans[0] = 0; iterate i from 1 to n and set ans[i] = ans[i >> 1] + (i & 1). Since i >> 1 is strictly smaller than i, a single left-to-right pass guarantees every dependency is ready, so no extra memory or built-in popcount is needed. Time complexity is O(n) because each entry is computed in constant time; space complexity is O(n) for the result array (O(1) auxiliary space excluding the output).''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    vector<int> countBits(int n) {
        vector<int> ans(n + 1, 0);
        for (int i = 1; i <= n; ++i) {
            ans[i] = ans[i >> 1] + (i & 1);
        }
        return ans;
    }
};''',
      'python': r'''class Solution:
    def countBits(self, n: int) -> List[int]:
        ans = [0] * (n + 1)
        for i in range(1, n + 1):
            ans[i] = ans[i >> 1] + (i & 1)
        return ans''',
      'java': r'''class Solution {
    public int[] countBits(int n) {
        int[] ans = new int[n + 1];
        for (int i = 1; i <= n; i++) {
            ans[i] = ans[i >> 1] + (i & 1);
        }
        return ans;
    }
}''',
      'javascript': r'''/**
 * @param {number} n
 * @return {number[]}
 */
var countBits = function(n) {
    const ans = new Array(n + 1).fill(0);
    for (let i = 1; i <= n; i++) {
        ans[i] = ans[i >> 1] + (i & 1);
    }
    return ans;
};''',
      'go': r'''func countBits(n int) []int {
    ans := make([]int, n+1)
    for i := 1; i <= n; i++ {
        ans[i] = ans[i>>1] + (i & 1)
    }
    return ans
}''',
      'php': r'''class Solution {
    /**
     * @param Integer $n
     * @return Integer[]
     */
    function countBits($n) {
        $ans = array_fill(0, $n + 1, 0);
        for ($i = 1; $i <= $n; $i++) {
            $ans[$i] = $ans[$i >> 1] + ($i & 1);
        }
        return $ans;
    }
}''',
      'typescript': r'''function countBits(n: number): number[] {
    const ans: number[] = new Array(n + 1).fill(0);
    for (let i = 1; i <= n; i++) {
        ans[i] = ans[i >> 1] + (i & 1);
    }
    return ans;
}''',
      'ruby': r'''# @param {Integer} n
# @return {Integer[]}
def count_bits(n)
  ans = Array.new(n + 1, 0)
  (1..n).each do |i|
    ans[i] = ans[i >> 1] + (i & 1)
  end
  ans
end''',
      'rust': r'''impl Solution {
    pub fn count_bits(n: i32) -> Vec<i32> {
        let n = n as usize;
        let mut ans = vec![0; n + 1];
        for i in 1..=n {
            ans[i] = ans[i >> 1] + (i & 1) as i32;
        }
        ans
    }
}''',
      'kotlin': r'''class Solution {
    fun countBits(n: Int): IntArray {
        val ans = IntArray(n + 1)
        for (i in 1..n) {
            ans[i] = ans[i shr 1] + (i and 1)
        }
        return ans
    }
}''',
      'swift': r'''class Solution {
    func countBits(_ n: Int) -> [Int] {
        var ans = [Int](repeating: 0, count: n + 1)
        for i in 1...n {
            ans[i] = ans[i >> 1] + (i & 1)
        }
        return ans
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-347',
    number: 347,
    title: "Top K Frequent Elements",
    titleZh: "前 K 个高频元素",
    slug: 'top-k-frequent-elements',
    type: LeetCodeType.heap,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/347-TopKFrequentElements.go',
    annotationZh: r'''核心思路：先用哈希表统计每个元素的出现次数，再按频次做桶排序。由于频次范围是 1 到 n，可以创建 n+1 个桶，把相同频次的元素放入同一个桶中。最后从高频桶向低频桶遍历，依次收集元素，直到收集到 k 个为止。关键步骤：1）遍历 nums 统计频次；2）按频次将元素放入对应桶；3）从 n 到 1 逆序遍历桶，取满 k 个即返回。时间复杂度 O(n)，空间复杂度 O(n)，满足优于 O(n log n) 的要求。''',
    annotationEn: r'''Core idea: first count the frequency of each element with a hash map, then use bucket sort by frequency. Since frequencies range from 1 to n, create n+1 buckets and place each element into the bucket matching its frequency. Finally, iterate buckets from highest frequency to lowest, collecting elements until k are gathered. Key steps: 1) traverse nums and count frequencies; 2) place elements into buckets by frequency; 3) scan buckets from n down to 1 and return once k elements are collected. Time complexity is O(n) and space complexity is O(n), which is better than the required O(n log n).''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    vector<int> topKFrequent(vector<int>& nums, int k) {
        unordered_map<int, int> freq;
        for (int x : nums) freq[x]++;
        vector<vector<int>> buckets(nums.size() + 1);
        for (auto& [x, c] : freq) buckets[c].push_back(x);
        vector<int> res;
        for (int c = nums.size(); c >= 1 && (int)res.size() < k; --c) {
            for (int x : buckets[c]) {
                res.push_back(x);
                if ((int)res.size() == k) break;
            }
        }
        return res;
    }
};''',
      'python': r'''class Solution:
    def topKFrequent(self, nums: List[int], k: int) -> List[int]:
        freq = {}
        for x in nums:
            freq[x] = freq.get(x, 0) + 1
        buckets = [[] for _ in range(len(nums) + 1)]
        for x, c in freq.items():
            buckets[c].append(x)
        res = []
        for c in range(len(nums), 0, -1):
            for x in buckets[c]:
                res.append(x)
                if len(res) == k:
                    return res
        return res''',
      'java': r'''class Solution {
    public int[] topKFrequent(int[] nums, int k) {
        Map<Integer, Integer> freq = new HashMap<>();
        for (int x : nums) freq.put(x, freq.getOrDefault(x, 0) + 1);
        List<Integer>[] buckets = new List[nums.length + 1];
        for (int i = 0; i <= nums.length; i++) buckets[i] = new ArrayList<>();
        for (Map.Entry<Integer, Integer> e : freq.entrySet()) {
            buckets[e.getValue()].add(e.getKey());
        }
        int[] res = new int[k];
        int idx = 0;
        for (int c = nums.length; c >= 1 && idx < k; c--) {
            for (int x : buckets[c]) {
                res[idx++] = x;
                if (idx == k) break;
            }
        }
        return res;
    }
}''',
      'javascript': r'''var topKFrequent = function(nums, k) {
    const freq = new Map();
    for (const x of nums) freq.set(x, (freq.get(x) || 0) + 1);
    const buckets = Array.from({ length: nums.length + 1 }, () => []);
    for (const [x, c] of freq) buckets[c].push(x);
    const res = [];
    for (let c = nums.length; c >= 1 && res.length < k; c--) {
        for (const x of buckets[c]) {
            res.push(x);
            if (res.length === k) break;
        }
    }
    return res;
};''',
      'go': r'''func topKFrequent(nums []int, k int) []int {
    freq := make(map[int]int)
    for _, x := range nums {
        freq[x]++
    }
    buckets := make([][]int, len(nums)+1)
    for x, c := range freq {
        buckets[c] = append(buckets[c], x)
    }
    res := make([]int, 0, k)
    for c := len(nums); c >= 1 && len(res) < k; c-- {
        for _, x := range buckets[c] {
            res = append(res, x)
            if len(res) == k {
                break
            }
        }
    }
    return res
}''',
      'php': r'''class Solution {
    function topKFrequent($nums, $k) {
        $freq = [];
        foreach ($nums as $x) {
            $freq[$x] = ($freq[$x] ?? 0) + 1;
        }
        $buckets = array_fill(0, count($nums) + 1, []);
        foreach ($freq as $x => $c) {
            $buckets[$c][] = $x;
        }
        $res = [];
        for ($c = count($nums); $c >= 1 && count($res) < $k; $c--) {
            foreach ($buckets[$c] as $x) {
                $res[] = $x;
                if (count($res) === $k) break;
            }
        }
        return $res;
    }
}''',
      'typescript':
          r'''function topKFrequent(nums: number[], k: number): number[] {
    const freq = new Map<number, number>();
    for (const x of nums) freq.set(x, (freq.get(x) ?? 0) + 1);
    const buckets: number[][] = Array.from({ length: nums.length + 1 }, () => []);
    for (const [x, c] of freq) buckets[c].push(x);
    const res: number[] = [];
    for (let c = nums.length; c >= 1 && res.length < k; c--) {
        for (const x of buckets[c]) {
            res.push(x);
            if (res.length === k) break;
        }
    }
    return res;
}''',
      'ruby': r'''def top_k_frequent(nums, k)
  freq = Hash.new(0)
  nums.each { |x| freq[x] += 1 }
  buckets = Array.new(nums.length + 1) { [] }
  freq.each { |x, c| buckets[c] << x }
  res = []
  (nums.length).downto(1) do |c|
    buckets[c].each do |x|
      res << x
      return res if res.length == k
    end
  end
  res
end''',
      'rust': r'''impl Solution {
    pub fn top_k_frequent(nums: Vec<i32>, k: i32) -> Vec<i32> {
        use std::collections::HashMap;
        let mut freq: HashMap<i32, usize> = HashMap::new();
        for &x in &nums {
            *freq.entry(x).or_insert(0) += 1;
        }
        let mut buckets: Vec<Vec<i32>> = vec![Vec::new(); nums.len() + 1];
        for (x, c) in freq {
            buckets[c].push(x);
        }
        let mut res = Vec::with_capacity(k as usize);
        for c in (1..=nums.len()).rev() {
            for &x in &buckets[c] {
                res.push(x);
                if res.len() == k as usize {
                    return res;
                }
            }
        }
        res
    }
}''',
      'kotlin': r'''class Solution {
    fun topKFrequent(nums: IntArray, k: Int): IntArray {
        val freq = HashMap<Int, Int>()
        for (x in nums) freq[x] = (freq[x] ?: 0) + 1
        val buckets = Array(nums.size + 1) { mutableListOf<Int>() }
        for ((x, c) in freq) buckets[c].add(x)
        val res = IntArray(k)
        var idx = 0
        for (c in nums.size downTo 1) {
            for (x in buckets[c]) {
                res[idx++] = x
                if (idx == k) return res
            }
        }
        return res
    }
}''',
      'swift': r'''class Solution {
    func topKFrequent(_ nums: [Int], _ k: Int) -> [Int] {
        var freq = [Int: Int]()
        for x in nums { freq[x, default: 0] += 1 }
        var buckets = Array(repeating: [Int](), count: nums.count + 1)
        for (x, c) in freq { buckets[c].append(x) }
        var res = [Int]()
        for c in stride(from: nums.count, through: 1, by: -1) {
            for x in buckets[c] {
                res.append(x)
                if res.count == k { return res }
            }
        }
        return res
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-394',
    number: 394,
    title: "Decode String",
    titleZh: "字符串解码",
    slug: 'decode-string',
    type: LeetCodeType.stack,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/394-DecodeString.go',
    annotationZh: r'''使用两个栈分别保存重复次数和当前已解码的字符串。遍历输入字符串：遇到数字时累积计算重复次数；遇到字母时追加到当前字符串；遇到 '[' 时将当前重复次数和当前字符串分别压入栈，并重置它们；遇到 ']' 时弹出栈顶的重复次数和之前的字符串，将当前字符串重复相应次数后拼接到之前的字符串上。最后返回当前字符串。时间复杂度 O(n)，其中 n 是解码后字符串的长度；空间复杂度 O(n)，用于存储栈和结果字符串。''',
    annotationEn: r'''Use two stacks to store repetition counts and decoded strings. Iterate through the input: when encountering a digit, accumulate the number; when encountering a letter, append it to the current string; when encountering '[', push the current count and string onto their respective stacks and reset them; when encountering ']', pop the count and previous string, repeat the current string count times, and append it to the previous string. Finally, return the current string. Time complexity is O(n), where n is the length of the decoded string; space complexity is O(n) for the stacks and result string.''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    string decodeString(string s) {
        stack<int> counts;
        stack<string> strs;
        string cur;
        int num = 0;
        for (char c : s) {
            if (isdigit(c)) {
                num = num * 10 + (c - '0');
            } else if (c == '[') {
                counts.push(num);
                strs.push(cur);
                num = 0;
                cur.clear();
            } else if (c == ']') {
                int count = counts.top(); counts.pop();
                string prev = strs.top(); strs.pop();
                for (int i = 0; i < count; ++i) prev += cur;
                cur = prev;
            } else {
                cur += c;
            }
        }
        return cur;
    }
};''',
      'python': r'''class Solution:
    def decodeString(self, s: str) -> str:
        counts = []
        strs = []
        cur = ''
        num = 0
        for c in s:
            if c.isdigit():
                num = num * 10 + int(c)
            elif c == '[':
                counts.append(num)
                strs.append(cur)
                num = 0
                cur = ''
            elif c == ']':
                count = counts.pop()
                prev = strs.pop()
                cur = prev + cur * count
            else:
                cur += c
        return cur''',
      'java': r'''class Solution {
    public String decodeString(String s) {
        Deque<Integer> counts = new ArrayDeque<>();
        Deque<String> strs = new ArrayDeque<>();
        StringBuilder cur = new StringBuilder();
        int num = 0;
        for (char c : s.toCharArray()) {
            if (Character.isDigit(c)) {
                num = num * 10 + (c - '0');
            } else if (c == '[') {
                counts.push(num);
                strs.push(cur.toString());
                num = 0;
                cur.setLength(0);
            } else if (c == ']') {
                int count = counts.pop();
                String prev = strs.pop();
                StringBuilder repeated = new StringBuilder();
                for (int i = 0; i < count; i++) repeated.append(cur);
                cur = new StringBuilder(prev).append(repeated);
            } else {
                cur.append(c);
            }
        }
        return cur.toString();
    }
}''',
      'javascript': r'''var decodeString = function(s) {
    const counts = [];
    const strs = [];
    let cur = '';
    let num = 0;
    for (const c of s) {
        if (c >= '0' && c <= '9') {
            num = num * 10 + (c - '0');
        } else if (c === '[') {
            counts.push(num);
            strs.push(cur);
            num = 0;
            cur = '';
        } else if (c === ']') {
            const count = counts.pop();
            const prev = strs.pop();
            cur = prev + cur.repeat(count);
        } else {
            cur += c;
        }
    }
    return cur;
};''',
      'go': r'''func decodeString(s string) string {
    counts := []int{}
    strs := []string{}
    cur := ""
    num := 0
    for _, c := range s {
        if c >= '0' && c <= '9' {
            num = num*10 + int(c-'0')
        } else if c == '[' {
            counts = append(counts, num)
            strs = append(strs, cur)
            num = 0
            cur = ""
        } else if c == ']' {
            count := counts[len(counts)-1]
            counts = counts[:len(counts)-1]
            prev := strs[len(strs)-1]
            strs = strs[:len(strs)-1]
            cur = prev + strings.Repeat(cur, count)
        } else {
            cur += string(c)
        }
    }
    return cur
}''',
      'php': r'''class Solution {
    function decodeString($s) {
        $counts = [];
        $strs = [];
        $cur = '';
        $num = 0;
        for ($i = 0; $i < strlen($s); $i++) {
            $c = $s[$i];
            if (is_numeric($c)) {
                $num = $num * 10 + intval($c);
            } elseif ($c == '[') {
                array_push($counts, $num);
                array_push($strs, $cur);
                $num = 0;
                $cur = '';
            } elseif ($c == ']') {
                $count = array_pop($counts);
                $prev = array_pop($strs);
                $cur = $prev . str_repeat($cur, $count);
            } else {
                $cur .= $c;
            }
        }
        return $cur;
    }
}''',
      'typescript': r'''function decodeString(s: string): string {
    const counts: number[] = [];
    const strs: string[] = [];
    let cur = '';
    let num = 0;
    for (const c of s) {
        if (c >= '0' && c <= '9') {
            num = num * 10 + (c.charCodeAt(0) - 48);
        } else if (c === '[') {
            counts.push(num);
            strs.push(cur);
            num = 0;
            cur = '';
        } else if (c === ']') {
            const count = counts.pop()!;
            const prev = strs.pop()!;
            cur = prev + cur.repeat(count);
        } else {
            cur += c;
        }
    }
    return cur;
}''',
      'ruby': r'''def decode_string(s)
    counts = []
    strs = []
    cur = ''
    num = 0
    s.each_char do |c|
        if c =~ /\d/
            num = num * 10 + c.to_i
        elsif c == '['
            counts.push(num)
            strs.push(cur)
            num = 0
            cur = ''
        elsif c == ']'
            count = counts.pop
            prev = strs.pop
            cur = prev + cur * count
        else
            cur += c
        end
    end
    cur
end''',
      'rust': r'''impl Solution {
    pub fn decode_string(s: String) -> String {
        let mut counts: Vec<usize> = Vec::new();
        let mut strs: Vec<String> = Vec::new();
        let mut cur = String::new();
        let mut num: usize = 0;
        for c in s.chars() {
            if c.is_digit(10) {
                num = num * 10 + c.to_digit(10).unwrap() as usize;
            } else if c == '[' {
                counts.push(num);
                strs.push(cur.clone());
                num = 0;
                cur.clear();
            } else if c == ']' {
                let count = counts.pop().unwrap();
                let prev = strs.pop().unwrap();
                cur = prev + &cur.repeat(count);
            } else {
                cur.push(c);
            }
        }
        cur
    }
}''',
      'kotlin': r'''class Solution {
    fun decodeString(s: String): String {
        val counts = ArrayDeque<Int>()
        val strs = ArrayDeque<String>()
        var cur = StringBuilder()
        var num = 0
        for (c in s) {
            when {
                c.isDigit() -> num = num * 10 + (c - '0')
                c == '[' -> {
                    counts.addLast(num)
                    strs.addLast(cur.toString())
                    num = 0
                    cur = StringBuilder()
                }
                c == ']' -> {
                    val count = counts.removeLast()
                    val prev = strs.removeLast()
                    cur = StringBuilder(prev).append(cur.toString().repeat(count))
                }
                else -> cur.append(c)
            }
        }
        return cur.toString()
    }
}''',
      'swift': r'''class Solution {
    func decodeString(_ s: String) -> String {
        var counts = [Int]()
        var strs = [String]()
        var cur = ""
        var num = 0
        for c in s {
            if let digit = c.wholeNumberValue {
                num = num * 10 + digit
            } else if c == "[" {
                counts.append(num)
                strs.append(cur)
                num = 0
                cur = ""
            } else if c == "]" {
                let count = counts.removeLast()
                let prev = strs.removeLast()
                cur = prev + String(repeating: cur, count: count)
            } else {
                cur.append(c)
            }
        }
        return cur
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-399',
    number: 399,
    title: "Evaluate Division",
    titleZh: "除法求值",
    slug: 'evaluate-division',
    type: LeetCodeType.graph,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/399-EvaluateDivision.go',
    annotationZh: r'''核心思路：把每个变量看作图节点，方程 A/B=v 表示从 A 到 B 有一条权值为 v 的边，从 B 到 A 有一条权值为 1/v 的边。查询 C/D 等价于在图中寻找从 C 到 D 的路径，路径上边权相乘即为答案。

关键步骤：1) 用哈希表构建邻接表；2) 对每个查询做 DFS/BFS，记录已访问节点避免环；3) 若起点等于终点返回 1.0；4) 若任一变量不在图中或无法到达，返回 -1.0。

复杂度：设变量数为 V、边数为 E，每个查询 DFS 为 O(V+E)，总时间 O(Q(V+E))，空间 O(V+E)。''',
    annotationEn: r'''Core idea: model each variable as a graph node. An equation A/B=v adds a directed edge A->B with weight v and B->A with weight 1/v. A query C/D is then a path from C to D, and the answer is the product of edge weights along that path.

Key steps: 1) build an adjacency map from equations; 2) for each query run DFS/BFS while tracking visited nodes to avoid cycles; 3) return 1.0 when source equals target; 4) return -1.0 if a variable is missing or unreachable.

Complexity: with V variables and E edges, each query costs O(V+E), so total time is O(Q(V+E)) and space is O(V+E).''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    vector<double> calcEquation(vector<vector<string>>& equations, vector<double>& values, vector<vector<string>>& queries) {
        unordered_map<string, vector<pair<string, double>>> g;
        for (int i = 0; i < equations.size(); ++i) {
            g[equations[i][0]].push_back({equations[i][1], values[i]});
            g[equations[i][1]].push_back({equations[i][0], 1.0 / values[i]});
        }
        vector<double> res;
        for (auto& q : queries) {
            if (!g.count(q[0]) || !g.count(q[1])) { res.push_back(-1.0); continue; }
            unordered_set<string> vis;
            res.push_back(dfs(g, q[0], q[1], 1.0, vis));
        }
        return res;
    }
    double dfs(unordered_map<string, vector<pair<string, double>>>& g, const string& cur, const string& target, double acc, unordered_set<string>& vis) {
        if (cur == target) return acc;
        vis.insert(cur);
        for (auto& [nxt, w] : g[cur]) {
            if (vis.count(nxt)) continue;
            double r = dfs(g, nxt, target, acc * w, vis);
            if (r != -1.0) return r;
        }
        return -1.0;
    }
};''',
      'python': r'''class Solution:
    def calcEquation(self, equations, values, queries):
        g = {}
        for (a, b), v in zip(equations, values):
            g.setdefault(a, []).append((b, v))
            g.setdefault(b, []).append((a, 1.0 / v))

        def dfs(cur, target, acc, vis):
            if cur == target:
                return acc
            vis.add(cur)
            for nxt, w in g[cur]:
                if nxt not in vis:
                    r = dfs(nxt, target, acc * w, vis)
                    if r != -1.0:
                        return r
            return -1.0

        res = []
        for c, d in queries:
            if c not in g or d not in g:
                res.append(-1.0)
            else:
                res.append(dfs(c, d, 1.0, set()))
        return res''',
      'java': r'''class Solution {
    public double[] calcEquation(List<List<String>> equations, double[] values, List<List<String>> queries) {
        Map<String, List<Object[]>> g = new HashMap<>();
        for (int i = 0; i < equations.size(); i++) {
            String a = equations.get(i).get(0), b = equations.get(i).get(1);
            g.computeIfAbsent(a, k -> new ArrayList<>()).add(new Object[]{b, values[i]});
            g.computeIfAbsent(b, k -> new ArrayList<>()).add(new Object[]{a, 1.0 / values[i]});
        }
        double[] res = new double[queries.size()];
        for (int i = 0; i < queries.size(); i++) {
            String c = queries.get(i).get(0), d = queries.get(i).get(1);
            if (!g.containsKey(c) || !g.containsKey(d)) { res[i] = -1.0; continue; }
            res[i] = dfs(g, c, d, 1.0, new HashSet<>());
        }
        return res;
    }
    private double dfs(Map<String, List<Object[]>> g, String cur, String target, double acc, Set<String> vis) {
        if (cur.equals(target)) return acc;
        vis.add(cur);
        for (Object[] e : g.get(cur)) {
            String nxt = (String) e[0];
            if (vis.contains(nxt)) continue;
            double r = dfs(g, nxt, target, acc * (double) e[1], vis);
            if (r != -1.0) return r;
        }
        return -1.0;
    }
}''',
      'javascript':
          r'''var calcEquation = function(equations, values, queries) {
    const g = new Map();
    const add = (a, b, v) => {
        if (!g.has(a)) g.set(a, []);
        g.get(a).push([b, v]);
    };
    for (let i = 0; i < equations.length; i++) {
        const [a, b] = equations[i];
        add(a, b, values[i]);
        add(b, a, 1 / values[i]);
    }
    const dfs = (cur, target, acc, vis) => {
        if (cur === target) return acc;
        vis.add(cur);
        for (const [nxt, w] of g.get(cur)) {
            if (vis.has(nxt)) continue;
            const r = dfs(nxt, target, acc * w, vis);
            if (r !== -1) return r;
        }
        return -1;
    };
    return queries.map(([c, d]) => {
        if (!g.has(c) || !g.has(d)) return -1.0;
        return dfs(c, d, 1.0, new Set());
    });
};''',
      'go': r'''func calcEquation(equations [][]string, values []float64, queries [][]string) []float64 {
    g := map[string][][2]interface{}{}
    add := func(a, b string, v float64) {
        g[a] = append(g[a], [2]interface{}{b, v})
    }
    for i, e := range equations {
        add(e[0], e[1], values[i])
        add(e[1], e[0], 1.0/values[i])
    }
    var dfs func(cur, target string, acc float64, vis map[string]bool) float64
    dfs = func(cur, target string, acc float64, vis map[string]bool) float64 {
        if cur == target {
            return acc
        }
        vis[cur] = true
        for _, e := range g[cur] {
            nxt := e[0].(string)
            if vis[nxt] {
                continue
            }
            if r := dfs(nxt, target, acc*e[1].(float64), vis); r != -1.0 {
                return r
            }
        }
        return -1.0
    }
    res := make([]float64, len(queries))
    for i, q := range queries {
        if _, ok := g[q[0]]; !ok {
            res[i] = -1.0
            continue
        }
        if _, ok := g[q[1]]; !ok {
            res[i] = -1.0
            continue
        }
        res[i] = dfs(q[0], q[1], 1.0, map[string]bool{})
    }
    return res
}''',
      'php': r'''class Solution {
    function calcEquation($equations, $values, $queries) {
        $g = [];
        foreach ($equations as $i => $e) {
            $g[$e[0]][] = [$e[1], $values[$i]];
            $g[$e[1]][] = [$e[0], 1.0 / $values[$i]];
        }
        $res = [];
        foreach ($queries as $q) {
            if (!isset($g[$q[0]]) || !isset($g[$q[1]])) {
                $res[] = -1.0;
                continue;
            }
            $res[] = $this->dfs($g, $q[0], $q[1], 1.0, []);
        }
        return $res;
    }
    private function dfs($g, $cur, $target, $acc, $vis) {
        if ($cur === $target) return $acc;
        $vis[$cur] = true;
        foreach ($g[$cur] as [$nxt, $w]) {
            if (isset($vis[$nxt])) continue;
            $r = $this->dfs($g, $nxt, $target, $acc * $w, $vis);
            if ($r != -1.0) return $r;
        }
        return -1.0;
    }
}''',
      'typescript': r'''function calcEquation(equations: string[][], values: number[], queries: string[][]): number[] {
    const g = new Map<string, [string, number][]>();
    const add = (a: string, b: string, v: number) => {
        if (!g.has(a)) g.set(a, []);
        g.get(a)!.push([b, v]);
    };
    equations.forEach(([a, b], i) => {
        add(a, b, values[i]);
        add(b, a, 1 / values[i]);
    });
    const dfs = (cur: string, target: string, acc: number, vis: Set<string>): number => {
        if (cur === target) return acc;
        vis.add(cur);
        for (const [nxt, w] of g.get(cur)!) {
            if (vis.has(nxt)) continue;
            const r = dfs(nxt, target, acc * w, vis);
            if (r !== -1) return r;
        }
        return -1;
    };
    return queries.map(([c, d]) => {
        if (!g.has(c) || !g.has(d)) return -1.0;
        return dfs(c, d, 1.0, new Set());
    });
}''',
      'ruby': r'''def calc_equation(equations, values, queries)
  g = Hash.new { |h, k| h[k] = [] }
  equations.each_with_index do |(a, b), i|
    g[a] << [b, values[i]]
    g[b] << [a, 1.0 / values[i]]
  end

  dfs = lambda do |cur, target, acc, vis|
    return acc if cur == target
    vis[cur] = true
    g[cur].each do |nxt, w|
      next if vis[nxt]
      r = dfs.call(nxt, target, acc * w, vis)
      return r if r != -1.0
    end
    -1.0
  end

  queries.map do |c, d|
    if !g.key?(c) || !g.key?(d)
      -1.0
    else
      dfs.call(c, d, 1.0, {})
    end
  end
end''',
      'rust': r'''impl Solution {
    pub fn calc_equation(equations: Vec<Vec<String>>, values: Vec<f64>, queries: Vec<Vec<String>>) -> Vec<f64> {
        use std::collections::{HashMap, HashSet};
        let mut g: HashMap<String, Vec<(String, f64)>> = HashMap::new();
        for (e, v) in equations.iter().zip(values.iter()) {
            g.entry(e[0].clone()).or_default().push((e[1].clone(), *v));
            g.entry(e[1].clone()).or_default().push((e[0].clone(), 1.0 / *v));
        }
        fn dfs(g: &HashMap<String, Vec<(String, f64)>>, cur: &str, target: &str, acc: f64, vis: &mut HashSet<String>) -> f64 {
            if cur == target { return acc; }
            vis.insert(cur.to_string());
            if let Some(edges) = g.get(cur) {
                for (nxt, w) in edges {
                    if vis.contains(nxt) { continue; }
                    let r = dfs(g, nxt, target, acc * w, vis);
                    if r != -1.0 { return r; }
                }
            }
            -1.0
        }
        queries.iter().map(|q| {
            if !g.contains_key(&q[0]) || !g.contains_key(&q[1]) {
                -1.0
            } else {
                dfs(&g, &q[0], &q[1], 1.0, &mut HashSet::new())
            }
        }).collect()
    }
}''',
      'kotlin': r'''class Solution {
    fun calcEquation(equations: List<List<String>>, values: DoubleArray, queries: List<List<String>>): DoubleArray {
        val g = HashMap<String, MutableList<Pair<String, Double>>>()
        for (i in equations.indices) {
            val (a, b) = equations[i]
            g.getOrPut(a) { mutableListOf() }.add(b to values[i])
            g.getOrPut(b) { mutableListOf() }.add(a to 1.0 / values[i])
        }
        fun dfs(cur: String, target: String, acc: Double, vis: MutableSet<String>): Double {
            if (cur == target) return acc
            vis.add(cur)
            for ((nxt, w) in g[cur] ?: emptyList()) {
                if (nxt in vis) continue
                val r = dfs(nxt, target, acc * w, vis)
                if (r != -1.0) return r
            }
            return -1.0
        }
        return DoubleArray(queries.size) { i ->
            val (c, d) = queries[i]
            if (c !in g || d !in g) -1.0 else dfs(c, d, 1.0, mutableSetOf())
        }
    }
}''',
      'swift': r'''class Solution {
    func calcEquation(_ equations: [[String]], _ values: [Double], _ queries: [[String]]) -> [Double] {
        var g = [String: [(String, Double)]]()
        for i in 0..<equations.count {
            let a = equations[i][0], b = equations[i][1]
            g[a, default: []].append((b, values[i]))
            g[b, default: []].append((a, 1.0 / values[i]))
        }
        func dfs(_ cur: String, _ target: String, _ acc: Double, _ vis: inout Set<String>) -> Double {
            if cur == target { return acc }
            vis.insert(cur)
            for (nxt, w) in g[cur] ?? [] {
                if vis.contains(nxt) { continue }
                let r = dfs(nxt, target, acc * w, &vis)
                if r != -1.0 { return r }
            }
            return -1.0
        }
        return queries.map { q in
            let c = q[0], d = q[1]
            if g[c] == nil || g[d] == nil { return -1.0 }
            var vis = Set<String>()
            return dfs(c, d, 1.0, &vis)
        }
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-406',
    number: 406,
    title: "Queue Reconstruction by Height",
    titleZh: "根据身高重建队列",
    slug: 'queue-reconstruction-by-height',
    type: LeetCodeType.sorting,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/406-QueueReconstructionByHeight.go',
    annotationZh: r'''核心思路：按身高降序、k 升序排序，然后依次将每个人插入到结果队列的索引 k 位置。因为先处理身高较高的人，他们已经在队列中，而当前人的 k 表示前面有多少个身高大于等于他的人，所以直接插入到第 k 个位置即可保证条件。关键步骤：1. 排序：身高降序，若身高相同则 k 升序。2. 遍历排序后的数组，将当前人插入到结果列表的索引 k 处。时间复杂度：排序 O(n log n)，插入操作 O(n^2)（使用列表插入），总 O(n^2)。空间复杂度：O(n) 用于存储结果。''',
    annotationEn: r'''Core idea: Sort people by height descending, and for equal heights by k ascending. Then insert each person into the result queue at index k. Since taller people are processed first, they are already in the queue, and the current person's k indicates how many people with height >= current height should be in front. Inserting at index k ensures this condition. Key steps: 1. Sort: height descending, k ascending for ties. 2. Iterate through sorted people and insert each at index k in the result list. Time complexity: O(n log n) for sorting plus O(n^2) for insertions, total O(n^2). Space complexity: O(n) for the result.''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    vector<vector<int>> reconstructQueue(vector<vector<int>>& people) {
        sort(people.begin(), people.end(), [](const vector<int>& a, const vector<int>& b) {
            return a[0] > b[0] || (a[0] == b[0] && a[1] < b[1]);
        });
        vector<vector<int>> res;
        for (auto& p : people) {
            res.insert(res.begin() + p[1], p);
        }
        return res;
    }
};''',
      'python': r'''class Solution:
    def reconstructQueue(self, people: List[List[int]]) -> List[List[int]]:
        people.sort(key=lambda x: (-x[0], x[1]))
        res = []
        for p in people:
            res.insert(p[1], p)
        return res''',
      'java': r'''class Solution {
    public int[][] reconstructQueue(int[][] people) {
        Arrays.sort(people, (a, b) -> a[0] != b[0] ? b[0] - a[0] : a[1] - b[1]);
        List<int[]> res = new ArrayList<>();
        for (int[] p : people) {
            res.add(p[1], p);
        }
        return res.toArray(new int[people.length][]);
    }
}''',
      'javascript': r'''/**
 * @param {number[][]} people
 * @return {number[][]}
 */
var reconstructQueue = function(people) {
    people.sort((a, b) => a[0] !== b[0] ? b[0] - a[0] : a[1] - b[1]);
    const res = [];
    for (const p of people) {
        res.splice(p[1], 0, p);
    }
    return res;
};''',
      'go': r'''func reconstructQueue(people [][]int) [][]int {
    sort.Slice(people, func(i, j int) bool {
        if people[i][0] != people[j][0] {
            return people[i][0] > people[j][0]
        }
        return people[i][1] < people[j][1]
    })
    res := make([][]int, 0, len(people))
    for _, p := range people {
        idx := p[1]
        res = append(res, nil)
        copy(res[idx+1:], res[idx:])
        res[idx] = p
    }
    return res
}''',
      'php': r'''class Solution {
    /**
     * @param Integer[][] $people
     * @return Integer[][]
     */
    function reconstructQueue($people) {
        usort($people, function($a, $b) {
            if ($a[0] != $b[0]) return $b[0] - $a[0];
            return $a[1] - $b[1];
        });
        $res = [];
        foreach ($people as $p) {
            array_splice($res, $p[1], 0, [$p]);
        }
        return $res;
    }
}''',
      'typescript':
          r'''function reconstructQueue(people: number[][]): number[][] {
    people.sort((a, b) => a[0] !== b[0] ? b[0] - a[0] : a[1] - b[1]);
    const res: number[][] = [];
    for (const p of people) {
        res.splice(p[1], 0, p);
    }
    return res;
}''',
      'ruby': r'''# @param {Integer[][]} people
# @return {Integer[][]}
def reconstruct_queue(people)
  people.sort_by! { |h, k| [-h, k] }
  res = []
  people.each { |p| res.insert(p[1], p) }
  res
end''',
      'rust': r'''impl Solution {
    pub fn reconstruct_queue(people: Vec<Vec<i32>>) -> Vec<Vec<i32>> {
        let mut people = people;
        people.sort_by(|a, b| b[0].cmp(&a[0]).then(a[1].cmp(&b[1])));
        let mut res: Vec<Vec<i32>> = Vec::with_capacity(people.len());
        for p in people {
            let idx = p[1] as usize;
            res.insert(idx, p);
        }
        res
    }
}''',
      'kotlin': r'''class Solution {
    fun reconstructQueue(people: Array<IntArray>): Array<IntArray> {
        people.sortWith(compareBy({ -it[0] }, { it[1] }))
        val res = mutableListOf<IntArray>()
        for (p in people) {
            res.add(p[1], p)
        }
        return res.toTypedArray()
    }
}''',
      'swift': r'''class Solution {
    func reconstructQueue(_ people: [[Int]]) -> [[Int]] {
        let sorted = people.sorted { $0[0] != $1[0] ? $0[0] > $1[0] : $0[1] < $1[1] }
        var res = [[Int]]()
        for p in sorted {
            res.insert(p, at: p[1])
        }
        return res
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-416',
    number: 416,
    title: "Partition Equal Subset Sum",
    titleZh: "分割等和子集",
    slug: 'partition-equal-subset-sum',
    type: LeetCodeType.dynamicProgramming,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/416-PartitionEqualSubsetSum.go',
    annotationZh: r'''核心思路：将问题转化为0-1背包。若数组总和为奇数，直接返回false；否则目标为总和的一半。使用一维布尔数组dp，dp[j]表示能否凑出和为j的子集。初始dp[0]=true。遍历每个数字num，从目标值向下更新dp[j] = dp[j] || dp[j-num]，避免重复使用同一元素。最后返回dp[target]。关键步骤：1. 计算总和并判断奇偶；2. 初始化dp数组；3. 逆序遍历更新状态。时间复杂度O(n * target)，空间复杂度O(target)。''',
    annotationEn: r'''Core idea: transform the problem into a 0-1 knapsack. If the total sum is odd, return false immediately; otherwise, the target is half of the sum. Use a 1D boolean array dp where dp[j] indicates whether a subset with sum j can be formed. Initialize dp[0] = true. For each number num, iterate j from target down to num and update dp[j] = dp[j] || dp[j - num] to avoid reusing the same element. Finally, return dp[target]. Key steps: 1. Compute total sum and check parity; 2. Initialize dp array; 3. Update states in reverse order. Time complexity O(n * target), space complexity O(target).''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    bool canPartition(vector<int>& nums) {
        int sum = accumulate(nums.begin(), nums.end(), 0);
        if (sum % 2) return false;
        int target = sum / 2;
        vector<bool> dp(target + 1, false);
        dp[0] = true;
        for (int num : nums) {
            for (int j = target; j >= num; --j) {
                dp[j] = dp[j] || dp[j - num];
            }
        }
        return dp[target];
    }
};''',
      'python': r'''class Solution:
    def canPartition(self, nums: List[int]) -> bool:
        total = sum(nums)
        if total % 2:
            return False
        target = total // 2
        dp = [False] * (target + 1)
        dp[0] = True
        for num in nums:
            for j in range(target, num - 1, -1):
                dp[j] = dp[j] or dp[j - num]
        return dp[target]''',
      'java': r'''class Solution {
    public boolean canPartition(int[] nums) {
        int sum = 0;
        for (int num : nums) sum += num;
        if (sum % 2 != 0) return false;
        int target = sum / 2;
        boolean[] dp = new boolean[target + 1];
        dp[0] = true;
        for (int num : nums) {
            for (int j = target; j >= num; j--) {
                dp[j] = dp[j] || dp[j - num];
            }
        }
        return dp[target];
    }
}''',
      'javascript': r'''/**
 * @param {number[]} nums
 * @return {boolean}
 */
var canPartition = function(nums) {
    const sum = nums.reduce((a, b) => a + b, 0);
    if (sum % 2 !== 0) return false;
    const target = sum / 2;
    const dp = new Array(target + 1).fill(false);
    dp[0] = true;
    for (const num of nums) {
        for (let j = target; j >= num; j--) {
            dp[j] = dp[j] || dp[j - num];
        }
    }
    return dp[target];
};''',
      'go': r'''func canPartition(nums []int) bool {
    sum := 0
    for _, num := range nums {
        sum += num
    }
    if sum%2 != 0 {
        return false
    }
    target := sum / 2
    dp := make([]bool, target+1)
    dp[0] = true
    for _, num := range nums {
        for j := target; j >= num; j-- {
            dp[j] = dp[j] || dp[j-num]
        }
    }
    return dp[target]
}''',
      'php': r'''class Solution {
    /**
     * @param Integer[] $nums
     * @return Boolean
     */
    function canPartition($nums) {
        $sum = array_sum($nums);
        if ($sum % 2 != 0) return false;
        $target = $sum / 2;
        $dp = array_fill(0, $target + 1, false);
        $dp[0] = true;
        foreach ($nums as $num) {
            for ($j = $target; $j >= $num; $j--) {
                $dp[$j] = $dp[$j] || $dp[$j - $num];
            }
        }
        return $dp[$target];
    }
}''',
      'typescript': r'''function canPartition(nums: number[]): boolean {
    const sum = nums.reduce((a, b) => a + b, 0);
    if (sum % 2 !== 0) return false;
    const target = sum / 2;
    const dp: boolean[] = new Array(target + 1).fill(false);
    dp[0] = true;
    for (const num of nums) {
        for (let j = target; j >= num; j--) {
            dp[j] = dp[j] || dp[j - num];
        }
    }
    return dp[target];
}''',
      'ruby': r'''def can_partition(nums)
  sum = nums.sum
  return false if sum.odd?
  target = sum / 2
  dp = Array.new(target + 1, false)
  dp[0] = true
  nums.each do |num|
    (num..target).to_a.reverse.each do |j|
      dp[j] = dp[j] || dp[j - num]
    end
  end
  dp[target]
end''',
      'rust': r'''impl Solution {
    pub fn can_partition(nums: Vec<i32>) -> bool {
        let sum: i32 = nums.iter().sum();
        if sum % 2 != 0 {
            return false;
        }
        let target = (sum / 2) as usize;
        let mut dp = vec![false; target + 1];
        dp[0] = true;
        for &num in &nums {
            let num = num as usize;
            for j in (num..=target).rev() {
                dp[j] = dp[j] || dp[j - num];
            }
        }
        dp[target]
    }
}''',
      'kotlin': r'''class Solution {
    fun canPartition(nums: IntArray): Boolean {
        val sum = nums.sum()
        if (sum % 2 != 0) return false
        val target = sum / 2
        val dp = BooleanArray(target + 1)
        dp[0] = true
        for (num in nums) {
            for (j in target downTo num) {
                dp[j] = dp[j] || dp[j - num]
            }
        }
        return dp[target]
    }
}''',
      'swift': r'''class Solution {
    func canPartition(_ nums: [Int]) -> Bool {
        let sum = nums.reduce(0, +)
        if sum % 2 != 0 { return false }
        let target = sum / 2
        var dp = [Bool](repeating: false, count: target + 1)
        dp[0] = true
        for num in nums {
            for j in stride(from: target, through: num, by: -1) {
                dp[j] = dp[j] || dp[j - num]
            }
        }
        return dp[target]
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-437',
    number: 437,
    title: "Path Sum III",
    titleZh: "路径总和 III",
    slug: 'path-sum-iii',
    type: LeetCodeType.tree,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/437-PathSumIII.go',
    annotationZh: r'''核心思路：用前缀和配合哈希表统计路径。DFS 遍历时维护从根到当前节点的路径和 cur，若存在祖先前缀和 cur - targetSum，则说明从该祖先之后到当前节点的向下路径和为 targetSum，累加其出现次数。进入节点前把当前前缀和加入哈希表，递归左右子树，回溯时再移除，保证哈希表只记录当前路径上的前缀和。初始 map[0]=1，用于处理从根开始的路径。关键步骤：更新 cur、查询 map[cur-targetSum]、记录 cur、递归、回溯删除。时间复杂度 O(n)，每个节点常数次哈希操作；空间复杂度 O(n)，最坏为哈希表与递归栈。''',
    annotationEn: r'''Core idea: use prefix sums with a hash map during DFS. Maintain cur, the sum from the root to the current node. If an ancestor prefix sum equals cur - targetSum, then the downward path from just after that ancestor to the current node sums to targetSum, so add its frequency. Before recursing, insert cur into the map; after processing both children, remove it to keep only prefix sums on the current root-to-node path. Initialize the map with 0 -> 1 to count paths starting at the root. Key steps: update cur, query map[cur - targetSum], record cur, recurse, then backtrack. Time complexity is O(n) since each node performs constant hash operations; space complexity is O(n) for the map and recursion stack in the worst case.''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    int pathSum(TreeNode* root, int targetSum) {
        unordered_map<long long, int> cnt;
        cnt[0] = 1;
        return dfs(root, 0, targetSum, cnt);
    }
    int dfs(TreeNode* node, long long cur, int target, unordered_map<long long, int>& cnt) {
        if (!node) return 0;
        cur += node->val;
        int res = cnt.count(cur - target) ? cnt[cur - target] : 0;
        cnt[cur]++;
        res += dfs(node->left, cur, target, cnt);
        res += dfs(node->right, cur, target, cnt);
        cnt[cur]--;
        return res;
    }
};''',
      'python': r'''class Solution:
    def pathSum(self, root: Optional[TreeNode], targetSum: int) -> int:
        cnt = {0: 1}
        def dfs(node, cur):
            if not node:
                return 0
            cur += node.val
            res = cnt.get(cur - targetSum, 0)
            cnt[cur] = cnt.get(cur, 0) + 1
            res += dfs(node.left, cur) + dfs(node.right, cur)
            cnt[cur] -= 1
            return res
        return dfs(root, 0)''',
      'java': r'''class Solution {
    public int pathSum(TreeNode root, int targetSum) {
        Map<Long, Integer> cnt = new HashMap<>();
        cnt.put(0L, 1);
        return dfs(root, 0L, targetSum, cnt);
    }
    private int dfs(TreeNode node, long cur, int target, Map<Long, Integer> cnt) {
        if (node == null) return 0;
        cur += node.val;
        int res = cnt.getOrDefault(cur - target, 0);
        cnt.put(cur, cnt.getOrDefault(cur, 0) + 1);
        res += dfs(node.left, cur, target, cnt);
        res += dfs(node.right, cur, target, cnt);
        cnt.put(cur, cnt.get(cur) - 1);
        return res;
    }
}''',
      'javascript': r'''var pathSum = function(root, targetSum) {
    const cnt = new Map();
    cnt.set(0, 1);
    const dfs = (node, cur) => {
        if (!node) return 0;
        cur += node.val;
        let res = cnt.get(cur - targetSum) || 0;
        cnt.set(cur, (cnt.get(cur) || 0) + 1);
        res += dfs(node.left, cur) + dfs(node.right, cur);
        cnt.set(cur, cnt.get(cur) - 1);
        return res;
    };
    return dfs(root, 0);
};''',
      'go': r'''func pathSum(root *TreeNode, targetSum int) int {
    cnt := map[int64]int{0: 1}
    var dfs func(node *TreeNode, cur int64) int
    dfs = func(node *TreeNode, cur int64) int {
        if node == nil {
            return 0
        }
        cur += int64(node.Val)
        res := cnt[cur-int64(targetSum)]
        cnt[cur]++
        res += dfs(node.Left, cur) + dfs(node.Right, cur)
        cnt[cur]--
        return res
    }
    return dfs(root, 0)
}''',
      'php': r'''class Solution {
    function pathSum($root, $targetSum) {
        $cnt = [0 => 1];
        return $this->dfs($root, 0, $targetSum, $cnt);
    }
    private function dfs($node, $cur, $target, &$cnt) {
        if ($node === null) return 0;
        $cur += $node->val;
        $res = $cnt[$cur - $target] ?? 0;
        $cnt[$cur] = ($cnt[$cur] ?? 0) + 1;
        $res += $this->dfs($node->left, $cur, $target, $cnt);
        $res += $this->dfs($node->right, $cur, $target, $cnt);
        $cnt[$cur]--;
        return $res;
    }
}''',
      'typescript': r'''function pathSum(root: TreeNode | null, targetSum: number): number {
    const cnt = new Map<number, number>();
    cnt.set(0, 1);
    const dfs = (node: TreeNode | null, cur: number): number => {
        if (!node) return 0;
        cur += node.val;
        let res = cnt.get(cur - targetSum) || 0;
        cnt.set(cur, (cnt.get(cur) || 0) + 1);
        res += dfs(node.left, cur) + dfs(node.right, cur);
        cnt.set(cur, cnt.get(cur)! - 1);
        return res;
    };
    return dfs(root, 0);
}''',
      'ruby': r'''def path_sum(root, target_sum)
  cnt = Hash.new(0)
  cnt[0] = 1
  dfs = lambda do |node, cur|
    return 0 if node.nil?
    cur += node.val
    res = cnt[cur - target_sum]
    cnt[cur] += 1
    res += dfs.call(node.left, cur) + dfs.call(node.right, cur)
    cnt[cur] -= 1
    res
  end
  dfs.call(root, 0)
end''',
      'rust': r'''use std::collections::HashMap;

impl Solution {
    pub fn path_sum(root: Option<Rc<RefCell<TreeNode>>>, target_sum: i32) -> i32 {
        let mut cnt = HashMap::new();
        cnt.insert(0i64, 1i32);
        Self::dfs(root.as_ref(), 0, target_sum as i64, &mut cnt)
    }
    fn dfs(node: Option<&Rc<RefCell<TreeNode>>>, cur: i64, target: i64, cnt: &mut HashMap<i64, i32>) -> i32 {
        let Some(n) = node else { return 0 };
        let n = n.borrow();
        let cur = cur + n.val as i64;
        let mut res = *cnt.get(&(cur - target)).unwrap_or(&0);
        *cnt.entry(cur).or_insert(0) += 1;
        res += Self::dfs(n.left.as_ref(), cur, target, cnt);
        res += Self::dfs(n.right.as_ref(), cur, target, cnt);
        *cnt.get_mut(&cur).unwrap() -= 1;
        res
    }
}''',
      'kotlin': r'''class Solution {
    fun pathSum(root: TreeNode?, targetSum: Int): Int {
        val cnt = HashMap<Long, Int>()
        cnt[0L] = 1
        return dfs(root, 0L, targetSum.toLong(), cnt)
    }
    private fun dfs(node: TreeNode?, cur: Long, target: Long, cnt: HashMap<Long, Int>): Int {
        if (node == null) return 0
        val sum = cur + node.`val`
        var res = cnt[sum - target] ?: 0
        cnt[sum] = (cnt[sum] ?: 0) + 1
        res += dfs(node.left, sum, target, cnt)
        res += dfs(node.right, sum, target, cnt)
        cnt[sum] = cnt[sum]!! - 1
        return res
    }
}''',
      'swift': r'''class Solution {
    func pathSum(_ root: TreeNode?, _ targetSum: Int) -> Int {
        var cnt: [Int: Int] = [0: 1]
        return dfs(root, 0, targetSum, &cnt)
    }
    private func dfs(_ node: TreeNode?, _ cur: Int, _ target: Int, _ cnt: inout [Int: Int]) -> Int {
        guard let node = node else { return 0 }
        let sum = cur + node.val
        var res = cnt[sum - target] ?? 0
        cnt[sum, default: 0] += 1
        res += dfs(node.left, sum, target, &cnt)
        res += dfs(node.right, sum, target, &cnt)
        cnt[sum]! -= 1
        return res
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-438',
    number: 438,
    title: "Find All Anagrams in a String",
    titleZh: "找到字符串中所有字母异位词",
    slug: 'find-all-anagrams-in-a-string',
    type: LeetCodeType.slidingWindow,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/438-FindAllAnagramsInAString.go',
    annotationZh: r'''使用滑动窗口与字符计数。先统计 p 的字符频率，然后在 s 上维护一个长度为 p.length 的窗口，并记录窗口内字符频率。每次窗口滑动时，移除左端字符，加入右端字符，并比较两个频率数组是否相等。若相等，则当前窗口起始索引是一个字母异位词。为优化比较，可以维护一个 matches 变量记录频率相同的字符种类数，当 matches 等于 26 时即匹配。时间复杂度 O(n)，空间复杂度 O(1)（固定大小字母表）。''',
    annotationEn: r'''Use a sliding window with character counts. First, count the frequencies of characters in p. Then, maintain a window of length p.length over s, updating the frequency count as the window slides: remove the leftmost character and add the new rightmost character. Compare the window's frequency array with p's frequency array; if they match, the window's start index is an anagram. To optimize comparison, maintain a matches variable counting how many characters have equal frequencies in both arrays. When matches equals 26, the window is an anagram. Time complexity O(n), space complexity O(1) due to fixed alphabet size.''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    vector<int> findAnagrams(string s, string p) {
        vector<int> ans;
        int n = s.size(), m = p.size();
        if (n < m) return ans;
        vector<int> cntP(26, 0), cntS(26, 0);
        for (char c : p) cntP[c - 'a']++;
        for (int i = 0; i < m; i++) cntS[s[i] - 'a']++;
        if (cntP == cntS) ans.push_back(0);
        for (int i = m; i < n; i++) {
            cntS[s[i] - 'a']++;
            cntS[s[i - m] - 'a']--;
            if (cntP == cntS) ans.push_back(i - m + 1);
        }
        return ans;
    }
};''',
      'python': r'''class Solution:
    def findAnagrams(self, s: str, p: str) -> List[int]:
        n, m = len(s), len(p)
        if n < m:
            return []
        cnt_p = [0] * 26
        cnt_s = [0] * 26
        for ch in p:
            cnt_p[ord(ch) - 97] += 1
        for i in range(m):
            cnt_s[ord(s[i]) - 97] += 1
        ans = []
        if cnt_p == cnt_s:
            ans.append(0)
        for i in range(m, n):
            cnt_s[ord(s[i]) - 97] += 1
            cnt_s[ord(s[i - m]) - 97] -= 1
            if cnt_p == cnt_s:
                ans.append(i - m + 1)
        return ans''',
      'java': r'''class Solution {
    public List<Integer> findAnagrams(String s, String p) {
        List<Integer> ans = new ArrayList<>();
        int n = s.length(), m = p.length();
        if (n < m) return ans;
        int[] cntP = new int[26];
        int[] cntS = new int[26];
        for (char c : p.toCharArray()) cntP[c - 'a']++;
        for (int i = 0; i < m; i++) cntS[s.charAt(i) - 'a']++;
        if (Arrays.equals(cntP, cntS)) ans.add(0);
        for (int i = m; i < n; i++) {
            cntS[s.charAt(i) - 'a']++;
            cntS[s.charAt(i - m) - 'a']--;
            if (Arrays.equals(cntP, cntS)) ans.add(i - m + 1);
        }
        return ans;
    }
}''',
      'javascript': r'''/**
 * @param {string} s
 * @param {string} p
 * @return {number[]}
 */
var findAnagrams = function(s, p) {
    const n = s.length, m = p.length;
    if (n < m) return [];
    const cntP = new Array(26).fill(0);
    const cntS = new Array(26).fill(0);
    for (const ch of p) cntP[ch.charCodeAt(0) - 97]++;
    for (let i = 0; i < m; i++) cntS[s.charCodeAt(i) - 97]++;
    const ans = [];
    if (cntP.every((v, i) => v === cntS[i])) ans.push(0);
    for (let i = m; i < n; i++) {
        cntS[s.charCodeAt(i) - 97]++;
        cntS[s.charCodeAt(i - m) - 97]--;
        if (cntP.every((v, i) => v === cntS[i])) ans.push(i - m + 1);
    }
    return ans;
};''',
      'go': r'''func findAnagrams(s string, p string) []int {
    n, m := len(s), len(p)
    if n < m {
        return []int{}
    }
    cntP := [26]int{}
    cntS := [26]int{}
    for i := 0; i < m; i++ {
        cntP[p[i]-'a']++
        cntS[s[i]-'a']++
    }
    ans := []int{}
    if cntP == cntS {
        ans = append(ans, 0)
    }
    for i := m; i < n; i++ {
        cntS[s[i]-'a']++
        cntS[s[i-m]-'a']--
        if cntP == cntS {
            ans = append(ans, i-m+1)
        }
    }
    return ans
}''',
      'php': r'''class Solution {
    /**
     * @param String $s
     * @param String $p
     * @return Integer[]
     */
    function findAnagrams($s, $p) {
        $n = strlen($s);
        $m = strlen($p);
        if ($n < $m) return [];
        $cntP = array_fill(0, 26, 0);
        $cntS = array_fill(0, 26, 0);
        for ($i = 0; $i < $m; $i++) {
            $cntP[ord($p[$i]) - 97]++;
            $cntS[ord($s[$i]) - 97]++;
        }
        $ans = [];
        if ($cntP == $cntS) $ans[] = 0;
        for ($i = $m; $i < $n; $i++) {
            $cntS[ord($s[$i]) - 97]++;
            $cntS[ord($s[$i - $m]) - 97]--;
            if ($cntP == $cntS) $ans[] = $i - $m + 1;
        }
        return $ans;
    }
}''',
      'typescript': r'''function findAnagrams(s: string, p: string): number[] {
    const n = s.length, m = p.length;
    if (n < m) return [];
    const cntP = new Array(26).fill(0);
    const cntS = new Array(26).fill(0);
    for (let i = 0; i < m; i++) {
        cntP[p.charCodeAt(i) - 97]++;
        cntS[s.charCodeAt(i) - 97]++;
    }
    const ans: number[] = [];
    if (cntP.every((v, i) => v === cntS[i])) ans.push(0);
    for (let i = m; i < n; i++) {
        cntS[s.charCodeAt(i) - 97]++;
        cntS[s.charCodeAt(i - m) - 97]--;
        if (cntP.every((v, i) => v === cntS[i])) ans.push(i - m + 1);
    }
    return ans;
}''',
      'ruby': r'''def find_anagrams(s, p)
  n, m = s.length, p.length
  return [] if n < m
  cnt_p = Array.new(26, 0)
  cnt_s = Array.new(26, 0)
  p.each_byte { |b| cnt_p[b - 97] += 1 }
  m.times { |i| cnt_s[s.getbyte(i) - 97] += 1 }
  ans = []
  ans << 0 if cnt_p == cnt_s
  (m...n).each do |i|
    cnt_s[s.getbyte(i) - 97] += 1
    cnt_s[s.getbyte(i - m) - 97] -= 1
    ans << i - m + 1 if cnt_p == cnt_s
  end
  ans
end''',
      'rust': r'''impl Solution {
    pub fn find_anagrams(s: String, p: String) -> Vec<i32> {
        let s = s.as_bytes();
        let p = p.as_bytes();
        let n = s.len();
        let m = p.len();
        if n < m {
            return vec![];
        }
        let mut cnt_p = [0i32; 26];
        let mut cnt_s = [0i32; 26];
        for &b in p {
            cnt_p[(b - b'a') as usize] += 1;
        }
        for i in 0..m {
            cnt_s[(s[i] - b'a') as usize] += 1;
        }
        let mut ans = Vec::new();
        if cnt_p == cnt_s {
            ans.push(0);
        }
        for i in m..n {
            cnt_s[(s[i] - b'a') as usize] += 1;
            cnt_s[(s[i - m] - b'a') as usize] -= 1;
            if cnt_p == cnt_s {
                ans.push((i - m + 1) as i32);
            }
        }
        ans
    }
}''',
      'kotlin': r'''class Solution {
    fun findAnagrams(s: String, p: String): List<Int> {
        val n = s.length
        val m = p.length
        if (n < m) return emptyList()
        val cntP = IntArray(26)
        val cntS = IntArray(26)
        for (ch in p) cntP[ch - 'a']++
        for (i in 0 until m) cntS[s[i] - 'a']++
        val ans = mutableListOf<Int>()
        if (cntP.contentEquals(cntS)) ans.add(0)
        for (i in m until n) {
            cntS[s[i] - 'a']++
            cntS[s[i - m] - 'a']--
            if (cntP.contentEquals(cntS)) ans.add(i - m + 1)
        }
        return ans
    }
}''',
      'swift': r'''class Solution {
    func findAnagrams(_ s: String, _ p: String) -> [Int] {
        let sArr = Array(s)
        let pArr = Array(p)
        let n = sArr.count, m = pArr.count
        if n < m { return [] }
        var cntP = [Int](repeating: 0, count: 26)
        var cntS = [Int](repeating: 0, count: 26)
        for ch in pArr {
            cntP[Int(ch.asciiValue! - 97)] += 1
        }
        for i in 0..<m {
            cntS[Int(sArr[i].asciiValue! - 97)] += 1
        }
        var ans = [Int]()
        if cntP == cntS { ans.append(0) }
        for i in m..<n {
            cntS[Int(sArr[i].asciiValue! - 97)] += 1
            cntS[Int(sArr[i - m].asciiValue! - 97)] -= 1
            if cntP == cntS { ans.append(i - m + 1) }
        }
        return ans
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-448',
    number: 448,
    title: "Find All Numbers Disappeared in an Array",
    titleZh: "找到所有数组中消失的数字",
    slug: 'find-all-numbers-disappeared-in-an-array',
    type: LeetCodeType.array,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/448-FindAllNumbersDisappearedInAnArray.go',
    annotationZh: r'''核心思路：利用数组下标作为哈希表。遍历数组，对于每个元素 nums[i]，将其绝对值减 1 得到下标 idx，将 nums[idx] 标记为负数。这样，出现过的数字对应的下标位置会被标记。再次遍历数组，如果 nums[i] 为正数，说明数字 i+1 没有出现过，将其加入结果。关键步骤：1. 第一次遍历，标记出现过的数字；2. 第二次遍历，收集未出现的数字。时间复杂度 O(n)，空间复杂度 O(1)（返回值不计入额外空间）。''',
    annotationEn: r'''Core idea: Use the array indices as a hash table. Traverse the array; for each element nums[i], compute idx = abs(nums[i]) - 1 and mark nums[idx] as negative. This marks the positions corresponding to numbers that appear. Then traverse again: if nums[i] is positive, the number i+1 is missing, so add it to the result. Key steps: 1. First pass marks seen numbers; 2. Second pass collects missing numbers. Time complexity O(n), space complexity O(1) (excluding the returned list).''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    vector<int> findDisappearedNumbers(vector<int>& nums) {
        int n = nums.size();
        for (int i = 0; i < n; ++i) {
            int idx = abs(nums[i]) - 1;
            if (nums[idx] > 0) nums[idx] = -nums[idx];
        }
        vector<int> res;
        for (int i = 0; i < n; ++i) {
            if (nums[i] > 0) res.push_back(i + 1);
        }
        return res;
    }
};''',
      'python': r'''class Solution:
    def findDisappearedNumbers(self, nums: List[int]) -> List[int]:
        n = len(nums)
        for i in range(n):
            idx = abs(nums[i]) - 1
            if nums[idx] > 0:
                nums[idx] = -nums[idx]
        res = []
        for i in range(n):
            if nums[i] > 0:
                res.append(i + 1)
        return res''',
      'java': r'''class Solution {
    public List<Integer> findDisappearedNumbers(int[] nums) {
        int n = nums.length;
        for (int i = 0; i < n; i++) {
            int idx = Math.abs(nums[i]) - 1;
            if (nums[idx] > 0) nums[idx] = -nums[idx];
        }
        List<Integer> res = new ArrayList<>();
        for (int i = 0; i < n; i++) {
            if (nums[i] > 0) res.add(i + 1);
        }
        return res;
    }
}''',
      'javascript': r'''/**
 * @param {number[]} nums
 * @return {number[]}
 */
var findDisappearedNumbers = function(nums) {
    const n = nums.length;
    for (let i = 0; i < n; i++) {
        const idx = Math.abs(nums[i]) - 1;
        if (nums[idx] > 0) nums[idx] = -nums[idx];
    }
    const res = [];
    for (let i = 0; i < n; i++) {
        if (nums[i] > 0) res.push(i + 1);
    }
    return res;
};''',
      'go': r'''func findDisappearedNumbers(nums []int) []int {
    n := len(nums)
    for i := 0; i < n; i++ {
        idx := nums[i]
        if idx < 0 {
            idx = -idx
        }
        idx--
        if nums[idx] > 0 {
            nums[idx] = -nums[idx]
        }
    }
    res := []int{}
    for i := 0; i < n; i++ {
        if nums[i] > 0 {
            res = append(res, i+1)
        }
    }
    return res
}''',
      'php': r'''class Solution {
    /**
     * @param Integer[] $nums
     * @return Integer[]
     */
    function findDisappearedNumbers($nums) {
        $n = count($nums);
        for ($i = 0; $i < $n; $i++) {
            $idx = abs($nums[$i]) - 1;
            if ($nums[$idx] > 0) $nums[$idx] = -$nums[$idx];
        }
        $res = [];
        for ($i = 0; $i < $n; $i++) {
            if ($nums[$i] > 0) $res[] = $i + 1;
        }
        return $res;
    }
}''',
      'typescript':
          r'''function findDisappearedNumbers(nums: number[]): number[] {
    const n = nums.length;
    for (let i = 0; i < n; i++) {
        const idx = Math.abs(nums[i]) - 1;
        if (nums[idx] > 0) nums[idx] = -nums[idx];
    }
    const res: number[] = [];
    for (let i = 0; i < n; i++) {
        if (nums[i] > 0) res.push(i + 1);
    }
    return res;
}''',
      'ruby': r'''def find_disappeared_numbers(nums)
  n = nums.length
  (0...n).each do |i|
    idx = nums[i].abs - 1
    nums[idx] = -nums[idx] if nums[idx] > 0
  end
  res = []
  (0...n).each do |i|
    res << i + 1 if nums[i] > 0
  end
  res
end''',
      'rust': r'''impl Solution {
    pub fn find_disappeared_numbers(nums: Vec<i32>) -> Vec<i32> {
        let mut nums = nums;
        let n = nums.len();
        for i in 0..n {
            let idx = nums[i].abs() as usize - 1;
            if nums[idx] > 0 {
                nums[idx] = -nums[idx];
            }
        }
        let mut res = Vec::new();
        for i in 0..n {
            if nums[i] > 0 {
                res.push((i + 1) as i32);
            }
        }
        res
    }
}''',
      'kotlin': r'''class Solution {
    fun findDisappearedNumbers(nums: IntArray): List<Int> {
        val n = nums.size
        for (i in 0 until n) {
            val idx = kotlin.math.abs(nums[i]) - 1
            if (nums[idx] > 0) nums[idx] = -nums[idx]
        }
        val res = mutableListOf<Int>()
        for (i in 0 until n) {
            if (nums[i] > 0) res.add(i + 1)
        }
        return res
    }
}''',
      'swift': r'''class Solution {
    func findDisappearedNumbers(_ nums: [Int]) -> [Int] {
        var nums = nums
        let n = nums.count
        for i in 0..<n {
            let idx = abs(nums[i]) - 1
            if nums[idx] > 0 {
                nums[idx] = -nums[idx]
            }
        }
        var res = [Int]()
        for i in 0..<n {
            if nums[i] > 0 {
                res.append(i + 1)
            }
        }
        return res
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-461',
    number: 461,
    title: "Hamming Distance",
    titleZh: "汉明距离",
    slug: 'hamming-distance',
    type: LeetCodeType.bitManipulation,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/461-HammingDistance.go',
    annotationZh: r'''核心思路：两个整数对应二进制位不同的个数，等价于对 x 和 y 做异或运算后，统计结果中 1 的个数。因为异或运算在相同位得 0、不同位得 1，所以问题转化为统计二进制中 1 的个数。

关键步骤：
1. 计算 z = x ^ y。
2. 循环统计 z 中 1 的个数：每次用 z & 1 判断最低位是否为 1，然后 z 右移一位；或使用 z &= z - 1 每次消去最低位的 1，循环次数等于 1 的个数。
3. 返回计数结果。

时间复杂度：O(log(max(x, y)))，即最多 31 次循环；使用 z &= z - 1 时与 1 的个数成正比。空间复杂度：O(1)，仅使用常数级额外变量。''',
    annotationEn: r'''Core idea: The Hamming distance between two integers is the number of bit positions where their binary representations differ. This is exactly the number of set bits in x XOR y, because XOR yields 1 only when the corresponding bits are different.

Key steps:
1. Compute z = x ^ y.
2. Count the set bits of z. One approach checks the lowest bit with z & 1 and shifts z right each iteration. A faster approach repeatedly applies z &= z - 1, which clears the lowest set bit, so the loop runs once per set bit.
3. Return the count.

Time complexity: O(log(max(x, y))), at most 31 iterations for the given constraints; with z &= z - 1 it is proportional to the number of set bits. Space complexity: O(1), using only a constant number of extra variables.''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    int hammingDistance(int x, int y) {
        int z = x ^ y;
        int count = 0;
        while (z) {
            z &= z - 1;
            ++count;
        }
        return count;
    }
};''',
      'python': r'''class Solution:
    def hammingDistance(self, x: int, y: int) -> int:
        z = x ^ y
        count = 0
        while z:
            z &= z - 1
            count += 1
        return count''',
      'java': r'''class Solution {
    public int hammingDistance(int x, int y) {
        int z = x ^ y;
        int count = 0;
        while (z != 0) {
            z &= z - 1;
            count++;
        }
        return count;
    }
}''',
      'javascript': r'''/**
 * @param {number} x
 * @param {number} y
 * @return {number}
 */
var hammingDistance = function(x, y) {
    let z = x ^ y;
    let count = 0;
    while (z !== 0) {
        z &= z - 1;
        count++;
    }
    return count;
};''',
      'go': r'''func hammingDistance(x int, y int) int {
    z := x ^ y
    count := 0
    for z != 0 {
        z &= z - 1
        count++
    }
    return count
}''',
      'php': r'''class Solution {
    /**
     * @param Integer $x
     * @param Integer $y
     * @return Integer
     */
    function hammingDistance($x, $y) {
        $z = $x ^ $y;
        $count = 0;
        while ($z != 0) {
            $z &= $z - 1;
            $count++;
        }
        return $count;
    }
}''',
      'typescript': r'''function hammingDistance(x: number, y: number): number {
    let z = x ^ y;
    let count = 0;
    while (z !== 0) {
        z &= z - 1;
        count++;
    }
    return count;
}''',
      'ruby': r'''# @param {Integer} x
# @param {Integer} y
# @return {Integer}
def hamming_distance(x, y)
  z = x ^ y
  count = 0
  while z != 0
    z &= z - 1
    count += 1
  end
  count
end''',
      'rust': r'''impl Solution {
    pub fn hamming_distance(x: i32, y: i32) -> i32 {
        let mut z = x ^ y;
        let mut count = 0;
        while z != 0 {
            z &= z - 1;
            count += 1;
        }
        count
    }
}''',
      'kotlin': r'''class Solution {
    fun hammingDistance(x: Int, y: Int): Int {
        var z = x xor y
        var count = 0
        while (z != 0) {
            z = z and (z - 1)
            count++
        }
        return count
    }
}''',
      'swift': r'''class Solution {
    func hammingDistance(_ x: Int, _ y: Int) -> Int {
        var z = x ^ y
        var count = 0
        while z != 0 {
            z &= z - 1
            count += 1
        }
        return count
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-494',
    number: 494,
    title: "Target Sum",
    titleZh: "目标和",
    slug: 'target-sum',
    type: LeetCodeType.dynamicProgramming,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/494-TargetSum.go',
    annotationZh: r'''核心思路：把每个数前加正号或负号，等价于把数组分成正号集合 P 与负号集合 N，使 sum(P)-sum(N)=target。设总和为 S，则 sum(P)=(S+target)/2。因此问题转化为：从 nums 中选出若干数，使其和恰好为 (S+target)/2 的方案数，即 0/1 背包计数。

关键步骤：先计算 S；若 |target|>S 或 (S+target) 为奇数，直接返回 0；令 goal=(S+target)/2。用一维 dp 数组，dp[j] 表示凑出和 j 的方案数，初始 dp[0]=1。遍历每个数 x，对 j 从 goal 递减到 x 执行 dp[j]+=dp[j-x]，保证每个数只用一次。最终返回 dp[goal]。

复杂度：时间 O(n*goal)，空间 O(goal)，其中 goal≤S≤1000。''',
    annotationEn: r'''Core idea: assigning '+' or '-' to each number is equivalent to partitioning nums into a positive set P and a negative set N such that sum(P) - sum(N) = target. If S = sum(nums), then sum(P) = (S + target) / 2. So the problem reduces to counting subsets of nums whose sum equals goal = (S + target) / 2, a classic 0/1 knapsack counting problem.

Key steps: compute S; if |target| > S or (S + target) is odd, return 0. Otherwise set goal = (S + target) / 2. Use a 1D array dp where dp[j] is the number of subsets summing to j, with dp[0] = 1. For each x in nums, iterate j from goal down to x and update dp[j] += dp[j - x], which ensures each element is used at most once. Return dp[goal].

Complexity: O(n * goal) time and O(goal) space, where goal <= S <= 1000.''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    int findTargetSumWays(vector<int>& nums, int target) {
        int sum = accumulate(nums.begin(), nums.end(), 0);
        if (abs(target) > sum || ((sum + target) & 1)) return 0;
        int goal = (sum + target) / 2;
        vector<int> dp(goal + 1, 0);
        dp[0] = 1;
        for (int x : nums) {
            for (int j = goal; j >= x; --j) {
                dp[j] += dp[j - x];
            }
        }
        return dp[goal];
    }
};''',
      'python': r'''class Solution:
    def findTargetSumWays(self, nums: List[int], target: int) -> int:
        total = sum(nums)
        if abs(target) > total or (total + target) % 2:
            return 0
        goal = (total + target) // 2
        dp = [0] * (goal + 1)
        dp[0] = 1
        for x in nums:
            for j in range(goal, x - 1, -1):
                dp[j] += dp[j - x]
        return dp[goal]''',
      'java': r'''class Solution {
    public int findTargetSumWays(int[] nums, int target) {
        int sum = 0;
        for (int x : nums) sum += x;
        if (Math.abs(target) > sum || ((sum + target) & 1) != 0) return 0;
        int goal = (sum + target) / 2;
        int[] dp = new int[goal + 1];
        dp[0] = 1;
        for (int x : nums) {
            for (int j = goal; j >= x; --j) {
                dp[j] += dp[j - x];
            }
        }
        return dp[goal];
    }
}''',
      'javascript': r'''/**
 * @param {number[]} nums
 * @param {number} target
 * @return {number}
 */
var findTargetSumWays = function(nums, target) {
    const sum = nums.reduce((a, b) => a + b, 0);
    if (Math.abs(target) > sum || (sum + target) % 2 !== 0) return 0;
    const goal = (sum + target) / 2;
    const dp = new Array(goal + 1).fill(0);
    dp[0] = 1;
    for (const x of nums) {
        for (let j = goal; j >= x; --j) {
            dp[j] += dp[j - x];
        }
    }
    return dp[goal];
};''',
      'go': r'''func findTargetSumWays(nums []int, target int) int {
    sum := 0
    for _, x := range nums {
        sum += x
    }
    if target > sum || target < -sum || (sum+target)%2 != 0 {
        return 0
    }
    goal := (sum + target) / 2
    dp := make([]int, goal+1)
    dp[0] = 1
    for _, x := range nums {
        for j := goal; j >= x; j-- {
            dp[j] += dp[j-x]
        }
    }
    return dp[goal]
}''',
      'php': r'''class Solution {
    /**
     * @param Integer[] $nums
     * @param Integer $target
     * @return Integer
     */
    function findTargetSumWays($nums, $target) {
        $sum = array_sum($nums);
        if (abs($target) > $sum || ($sum + $target) % 2 !== 0) return 0;
        $goal = intdiv($sum + $target, 2);
        $dp = array_fill(0, $goal + 1, 0);
        $dp[0] = 1;
        foreach ($nums as $x) {
            for ($j = $goal; $j >= $x; $j--) {
                $dp[$j] += $dp[$j - $x];
            }
        }
        return $dp[$goal];
    }
}''',
      'typescript': r'''function findTargetSumWays(nums: number[], target: number): number {
    const sum = nums.reduce((a, b) => a + b, 0);
    if (Math.abs(target) > sum || (sum + target) % 2 !== 0) return 0;
    const goal = (sum + target) / 2;
    const dp: number[] = new Array(goal + 1).fill(0);
    dp[0] = 1;
    for (const x of nums) {
        for (let j = goal; j >= x; --j) {
            dp[j] += dp[j - x];
        }
    }
    return dp[goal];
}''',
      'ruby': r'''# @param {Integer[]} nums
# @param {Integer} target
# @return {Integer}
def find_target_sum_ways(nums, target)
  sum = nums.sum
  return 0 if target.abs > sum || (sum + target).odd?
  goal = (sum + target) / 2
  dp = Array.new(goal + 1, 0)
  dp[0] = 1
  nums.each do |x|
    goal.downto(x) do |j|
      dp[j] += dp[j - x]
    end
  end
  dp[goal]
end''',
      'rust': r'''impl Solution {
    pub fn find_target_sum_ways(nums: Vec<i32>, target: i32) -> i32 {
        let sum: i32 = nums.iter().sum();
        if target.abs() > sum || (sum + target) % 2 != 0 {
            return 0;
        }
        let goal = ((sum + target) / 2) as usize;
        let mut dp = vec![0i32; goal + 1];
        dp[0] = 1;
        for x in nums {
            let x = x as usize;
            for j in (x..=goal).rev() {
                dp[j] += dp[j - x];
            }
        }
        dp[goal]
    }
}''',
      'kotlin': r'''class Solution {
    fun findTargetSumWays(nums: IntArray, target: Int): Int {
        val sum = nums.sum()
        if (Math.abs(target) > sum || (sum + target) % 2 != 0) return 0
        val goal = (sum + target) / 2
        val dp = IntArray(goal + 1)
        dp[0] = 1
        for (x in nums) {
            for (j in goal downTo x) {
                dp[j] += dp[j - x]
            }
        }
        return dp[goal]
    }
}''',
      'swift': r'''class Solution {
    func findTargetSumWays(_ nums: [Int], _ target: Int) -> Int {
        let sum = nums.reduce(0, +)
        if abs(target) > sum || (sum + target) % 2 != 0 { return 0 }
        let goal = (sum + target) / 2
        var dp = [Int](repeating: 0, count: goal + 1)
        dp[0] = 1
        for x in nums {
            if x > goal { continue }
            for j in stride(from: goal, through: x, by: -1) {
                dp[j] += dp[j - x]
            }
        }
        return dp[goal]
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-538',
    number: 538,
    title: "Convert BST to Greater Tree",
    titleZh: "把二叉搜索树转换为累加树",
    slug: 'convert-bst-to-greater-tree',
    type: LeetCodeType.tree,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/538-ConvertBSTtoGreaterTree.go',
    annotationZh: r'''核心思路：BST 的中序遍历是升序，而“大于当前节点的所有节点之和”恰好对应逆中序遍历（右→根→左）中已经访问过的节点之和。因此维护一个累加变量 sum，按逆中序访问每个节点：先递归右子树，再把当前节点值加到 sum 上并写回节点，最后递归左子树。关键步骤：1) 定义全局/闭包变量 sum 初始为 0；2) 逆中序遍历，先右后左；3) 访问节点时 sum += node.val，node.val = sum。由于每个节点只访问一次，时间复杂度 O(n)，递归栈空间 O(h)，h 为树高，最坏 O(n)。''',
    annotationEn: r'''Core idea: an inorder traversal of a BST yields ascending order, so the sum of all keys greater than a node equals the running sum of nodes already visited in a reverse inorder traversal (right, root, left). Maintain a variable sum initialized to 0. Visit the right subtree first, then add the current node's value to sum and write sum back into the node, then visit the left subtree. Key steps: 1) keep a shared accumulator sum; 2) traverse in reverse inorder; 3) on visiting a node, do sum += node.val and node.val = sum. Each node is visited exactly once, giving O(n) time and O(h) recursion stack space, where h is the tree height (O(n) in the worst case).''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    int sum = 0;
    TreeNode* convertBST(TreeNode* root) {
        if (!root) return nullptr;
        convertBST(root->right);
        sum += root->val;
        root->val = sum;
        convertBST(root->left);
        return root;
    }
};''',
      'python': r'''class Solution:
    def convertBST(self, root: TreeNode) -> TreeNode:
        total = 0
        def dfs(node):
            nonlocal total
            if not node:
                return
            dfs(node.right)
            total += node.val
            node.val = total
            dfs(node.left)
        dfs(root)
        return root''',
      'java': r'''class Solution {
    private int sum = 0;
    public TreeNode convertBST(TreeNode root) {
        if (root == null) return null;
        convertBST(root.right);
        sum += root.val;
        root.val = sum;
        convertBST(root.left);
        return root;
    }
}''',
      'javascript': r'''var convertBST = function(root) {
    let sum = 0;
    const dfs = (node) => {
        if (!node) return;
        dfs(node.right);
        sum += node.val;
        node.val = sum;
        dfs(node.left);
    };
    dfs(root);
    return root;
};''',
      'go': r'''func convertBST(root *TreeNode) *TreeNode {
    sum := 0
    var dfs func(node *TreeNode)
    dfs = func(node *TreeNode) {
        if node == nil {
            return
        }
        dfs(node.Right)
        sum += node.Val
        node.Val = sum
        dfs(node.Left)
    }
    dfs(root)
    return root
}''',
      'php': r'''class Solution {
    private int $sum = 0;
    function convertBST($root) {
        if ($root === null) return null;
        $this->convertBST($root->right);
        $this->sum += $root->val;
        $root->val = $this->sum;
        $this->convertBST($root->left);
        return $root;
    }
}''',
      'typescript':
          r'''function convertBST(root: TreeNode | null): TreeNode | null {
    let sum = 0;
    const dfs = (node: TreeNode | null): void => {
        if (!node) return;
        dfs(node.right);
        sum += node.val;
        node.val = sum;
        dfs(node.left);
    };
    dfs(root);
    return root;
}''',
      'ruby': r'''def convert_bst(root)
  sum = 0
  dfs = lambda do |node|
    next if node.nil?
    dfs.call(node.right)
    sum += node.val
    node.val = sum
    dfs.call(node.left)
  end
  dfs.call(root)
  root
end''',
      'rust': r'''use std::cell::RefCell;
use std::rc::Rc;

impl Solution {
    pub fn convert_bst(root: Option<Rc<RefCell<TreeNode>>>) -> Option<Rc<RefCell<TreeNode>>> {
        fn dfs(node: &Option<Rc<RefCell<TreeNode>>>, sum: &mut i32) {
            if let Some(n) = node {
                let right = n.borrow().right.clone();
                dfs(&right, sum);
                let mut nb = n.borrow_mut();
                *sum += nb.val;
                nb.val = *sum;
                let left = nb.left.clone();
                drop(nb);
                dfs(&left, sum);
            }
        }
        let mut sum = 0;
        dfs(&root, &mut sum);
        root
    }
}''',
      'kotlin': r'''class Solution {
    private var sum = 0
    fun convertBST(root: TreeNode?): TreeNode? {
        if (root == null) return null
        convertBST(root.right)
        sum += root.`val`
        root.`val` = sum
        convertBST(root.left)
        return root
    }
}''',
      'swift': r'''class Solution {
    private var sum = 0
    func convertBST(_ root: TreeNode?) -> TreeNode? {
        guard let node = root else { return nil }
        convertBST(node.right)
        sum += node.val
        node.val = sum
        convertBST(node.left)
        return node
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-543',
    number: 543,
    title: "Diameter of Binary Tree",
    titleZh: "二叉树的直径",
    slug: 'diameter-of-binary-tree',
    type: LeetCodeType.tree,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/543-DiameterOfBinaryTree.go',
    annotationZh: r'''核心思路：二叉树的直径等于某个节点左右子树最大深度之和的最大值。用后序遍历（DFS）自底向上计算每个节点的深度：递归求左、右子树深度，更新全局答案 ans = max(ans, left + right)，再返回 1 + max(left, right) 给父节点。关键点在于直径不一定经过根节点，因此必须在遍历每个节点时都尝试更新答案，而不是只在根节点计算。空节点返回 0，叶子节点左右深度均为 0，贡献为 0。时间复杂度 O(n)，每个节点访问一次；空间复杂度 O(h)，h 为树高，最坏（链状树）为 O(n)，递归栈开销。''',
    annotationEn: r'''Core idea: the diameter of a binary tree equals the maximum over all nodes of (max depth of left subtree + max depth of right subtree). Use a post-order DFS that computes depths bottom-up: recursively get the left and right subtree depths, update a global answer with left + right, then return 1 + max(left, right) to the parent. The key insight is that the longest path may not pass through the root, so the answer must be updated at every node, not just at the root. A null node returns 0, and a leaf contributes 0 since both depths are 0. Time complexity is O(n) because each node is visited once; space complexity is O(h) for the recursion stack, where h is the tree height, which is O(n) in the worst case of a skewed tree.''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    int ans = 0;
    int depth(TreeNode* node) {
        if (!node) return 0;
        int left = depth(node->left);
        int right = depth(node->right);
        ans = max(ans, left + right);
        return 1 + max(left, right);
    }
    int diameterOfBinaryTree(TreeNode* root) {
        depth(root);
        return ans;
    }
};''',
      'python': r'''class Solution:
    def diameterOfBinaryTree(self, root: Optional[TreeNode]) -> int:
        self.ans = 0

        def depth(node: Optional[TreeNode]) -> int:
            if not node:
                return 0
            left = depth(node.left)
            right = depth(node.right)
            self.ans = max(self.ans, left + right)
            return 1 + max(left, right)

        depth(root)
        return self.ans''',
      'java': r'''class Solution {
    private int ans = 0;

    public int diameterOfBinaryTree(TreeNode root) {
        depth(root);
        return ans;
    }

    private int depth(TreeNode node) {
        if (node == null) return 0;
        int left = depth(node.left);
        int right = depth(node.right);
        ans = Math.max(ans, left + right);
        return 1 + Math.max(left, right);
    }
}''',
      'javascript': r'''/**
 * @param {TreeNode} root
 * @return {number}
 */
var diameterOfBinaryTree = function(root) {
    let ans = 0;
    const depth = (node) => {
        if (!node) return 0;
        const left = depth(node.left);
        const right = depth(node.right);
        ans = Math.max(ans, left + right);
        return 1 + Math.max(left, right);
    };
    depth(root);
    return ans;
};''',
      'go': r'''func diameterOfBinaryTree(root *TreeNode) int {
    ans := 0
    var depth func(node *TreeNode) int
    depth = func(node *TreeNode) int {
        if node == nil {
            return 0
        }
        left := depth(node.Left)
        right := depth(node.Right)
        if left+right > ans {
            ans = left + right
        }
        if left > right {
            return left + 1
        }
        return right + 1
    }
    depth(root)
    return ans
}''',
      'php': r'''class Solution {
    private int $ans = 0;

    public function diameterOfBinaryTree(?TreeNode $root): int {
        $this->depth($root);
        return $this->ans;
    }

    private function depth(?TreeNode $node): int {
        if ($node === null) return 0;
        $left = $this->depth($node->left);
        $right = $this->depth($node->right);
        $this->ans = max($this->ans, $left + $right);
        return 1 + max($left, $right);
    }
}''',
      'typescript':
          r'''function diameterOfBinaryTree(root: TreeNode | null): number {
    let ans = 0;
    const depth = (node: TreeNode | null): number => {
        if (!node) return 0;
        const left = depth(node.left);
        const right = depth(node.right);
        ans = Math.max(ans, left + right);
        return 1 + Math.max(left, right);
    };
    depth(root);
    return ans;
}''',
      'ruby': r'''def diameter_of_binary_tree(root)
  @ans = 0
  depth(root)
  @ans
end

def depth(node)
  return 0 if node.nil?
  left = depth(node.left)
  right = depth(node.right)
  @ans = [@ans, left + right].max
  1 + [left, right].max
end''',
      'rust': r'''use std::cell::Cell;

impl Solution {
    pub fn diameter_of_binary_tree(root: Option<Rc<RefCell<TreeNode>>>) -> i32 {
        let ans = Cell::new(0);
        fn depth(node: &Option<Rc<RefCell<TreeNode>>>, ans: &Cell<i32>) -> i32 {
            match node {
                None => 0,
                Some(n) => {
                    let left = depth(&n.borrow().left, ans);
                    let right = depth(&n.borrow().right, ans);
                    ans.set(ans.get().max(left + right));
                    1 + left.max(right)
                }
            }
        }
        depth(&root, &ans);
        ans.get()
    }
}''',
      'kotlin': r'''class Solution {
    private var ans = 0

    fun diameterOfBinaryTree(root: TreeNode?): Int {
        depth(root)
        return ans
    }

    private fun depth(node: TreeNode?): Int {
        if (node == null) return 0
        val left = depth(node.left)
        val right = depth(node.right)
        ans = maxOf(ans, left + right)
        return 1 + maxOf(left, right)
    }
}''',
      'swift': r'''class Solution {
    private var ans = 0

    func diameterOfBinaryTree(_ root: TreeNode?) -> Int {
        _ = depth(root)
        return ans
    }

    private func depth(_ node: TreeNode?) -> Int {
        guard let node = node else { return 0 }
        let left = depth(node.left)
        let right = depth(node.right)
        ans = max(ans, left + right)
        return 1 + max(left, right)
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-560',
    number: 560,
    title: "Subarray Sum Equals K",
    titleZh: "和为 K 的子数组",
    slug: 'subarray-sum-equals-k',
    type: LeetCodeType.hashTable,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/560-SubarraySumEqualsK.go',
    annotationZh: r'''核心思路：利用前缀和与哈希表。设 prefix[i] 为 nums[0..i-1] 的和，则子数组 nums[j..i-1] 的和为 prefix[i]-prefix[j]。若其等于 k，则 prefix[j]=prefix[i]-k。遍历数组时维护当前前缀和 cur，并在哈希表中记录每个前缀和出现的次数；对每个 cur，先累加 map[cur-k] 到答案，再把 cur 的计数加一。关键步骤：初始化 map[0]=1 以处理从下标 0 开始的子数组；边遍历边查询，避免重复计数。时间复杂度 O(n)，空间复杂度 O(n)。''',
    annotationEn: r'''Core idea: use prefix sums with a hash map. Let prefix[i] be the sum of nums[0..i-1]. A subarray nums[j..i-1] sums to k exactly when prefix[i] - prefix[j] = k, i.e. prefix[j] = prefix[i] - k. While scanning the array, maintain the running prefix sum cur and a map counting how many times each prefix sum has appeared. For each cur, add map[cur - k] to the answer, then increment map[cur]. Initialize map[0] = 1 so subarrays starting at index 0 are counted. Querying before inserting avoids counting empty subarrays and handles negative numbers and zeros correctly. Time complexity is O(n) and space complexity is O(n).''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    int subarraySum(vector<int>& nums, int k) {
        unordered_map<long long, int> cnt;
        cnt[0] = 1;
        long long cur = 0;
        int ans = 0;
        for (int x : nums) {
            cur += x;
            auto it = cnt.find(cur - k);
            if (it != cnt.end()) ans += it->second;
            cnt[cur]++;
        }
        return ans;
    }
};''',
      'python': r'''class Solution:
    def subarraySum(self, nums: List[int], k: int) -> int:
        cnt = {0: 1}
        cur = 0
        ans = 0
        for x in nums:
            cur += x
            ans += cnt.get(cur - k, 0)
            cnt[cur] = cnt.get(cur, 0) + 1
        return ans''',
      'java': r'''class Solution {
    public int subarraySum(int[] nums, int k) {
        Map<Long, Integer> cnt = new HashMap<>();
        cnt.put(0L, 1);
        long cur = 0;
        int ans = 0;
        for (int x : nums) {
            cur += x;
            ans += cnt.getOrDefault(cur - k, 0);
            cnt.put(cur, cnt.getOrDefault(cur, 0) + 1);
        }
        return ans;
    }
}''',
      'javascript': r'''/**
 * @param {number[]} nums
 * @param {number} k
 * @return {number}
 */
var subarraySum = function(nums, k) {
    const cnt = new Map();
    cnt.set(0, 1);
    let cur = 0, ans = 0;
    for (const x of nums) {
        cur += x;
        ans += cnt.get(cur - k) || 0;
        cnt.set(cur, (cnt.get(cur) || 0) + 1);
    }
    return ans;
};''',
      'go': r'''func subarraySum(nums []int, k int) int {
    cnt := map[int]int{0: 1}
    cur, ans := 0, 0
    for _, x := range nums {
        cur += x
        ans += cnt[cur-k]
        cnt[cur]++
    }
    return ans
}''',
      'php': r'''class Solution {
    function subarraySum($nums, $k) {
        $cnt = [0 => 1];
        $cur = 0;
        $ans = 0;
        foreach ($nums as $x) {
            $cur += $x;
            $ans += $cnt[$cur - $k] ?? 0;
            $cnt[$cur] = ($cnt[$cur] ?? 0) + 1;
        }
        return $ans;
    }
}''',
      'typescript':
          r'''function subarraySum(nums: number[], k: number): number {
    const cnt = new Map<number, number>();
    cnt.set(0, 1);
    let cur = 0, ans = 0;
    for (const x of nums) {
        cur += x;
        ans += cnt.get(cur - k) ?? 0;
        cnt.set(cur, (cnt.get(cur) ?? 0) + 1);
    }
    return ans;
}''',
      'ruby': r'''def subarray_sum(nums, k)
  cnt = Hash.new(0)
  cnt[0] = 1
  cur = 0
  ans = 0
  nums.each do |x|
    cur += x
    ans += cnt[cur - k]
    cnt[cur] += 1
  end
  ans
end''',
      'rust': r'''impl Solution {
    pub fn subarray_sum(nums: Vec<i32>, k: i32) -> i32 {
        use std::collections::HashMap;
        let mut cnt: HashMap<i64, i32> = HashMap::new();
        cnt.insert(0, 1);
        let mut cur: i64 = 0;
        let mut ans = 0;
        for x in nums {
            cur += x as i64;
            ans += *cnt.get(&(cur - k as i64)).unwrap_or(&0);
            *cnt.entry(cur).or_insert(0) += 1;
        }
        ans
    }
}''',
      'kotlin': r'''class Solution {
    fun subarraySum(nums: IntArray, k: Int): Int {
        val cnt = HashMap<Long, Int>()
        cnt[0L] = 1
        var cur = 0L
        var ans = 0
        for (x in nums) {
            cur += x
            ans += cnt[cur - k] ?: 0
            cnt[cur] = (cnt[cur] ?: 0) + 1
        }
        return ans
    }
}''',
      'swift': r'''class Solution {
    func subarraySum(_ nums: [Int], _ k: Int) -> Int {
        var cnt: [Int: Int] = [0: 1]
        var cur = 0
        var ans = 0
        for x in nums {
            cur += x
            ans += cnt[cur - k] ?? 0
            cnt[cur, default: 0] += 1
        }
        return ans
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-567',
    number: 567,
    title: "Permutation in String",
    titleZh: "字符串的排列",
    slug: 'permutation-in-string',
    type: LeetCodeType.slidingWindow,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/567-PermutationInString.go',
    annotationZh: r'''核心思路是滑动窗口 + 字符计数。因为 s1 的任意排列长度固定为 n，所以只需在 s2 中检查每个长度为 n 的连续子串，其字符频次是否与 s1 完全相同。

关键步骤：
1. 若 s1 长度大于 s2，直接返回 false。
2. 统计 s1 的 26 个小写字母频次，作为目标窗口。
3. 统计 s2 前 n 个字符的频次，与目标比较。
4. 窗口右移：加入新字符、移除最左字符，并维护一个 diff 计数（频次不同的字母个数），diff 为 0 即找到匹配。
5. 遍历结束仍未匹配则返回 false。

时间复杂度 O(|s1| + |s2|)，每个字符最多被处理常数次；空间复杂度 O(1)，仅使用固定大小的 26 字母计数数组。''',
    annotationEn: r'''Core idea: sliding window with character frequency counting. Any permutation of s1 has the same length n, so we only need to check whether some substring of s2 of length n has exactly the same character counts as s1.

Key steps:
1. If s1 is longer than s2, return false immediately.
2. Build the frequency array of s1 over the 26 lowercase letters as the target window.
3. Build the frequency array of the first n characters of s2 and compare it with the target.
4. Slide the window: add the incoming character, remove the outgoing one, and maintain a diff counter equal to the number of letters whose counts differ. When diff becomes 0, a valid permutation is found.
5. If the loop finishes without a match, return false.

Time complexity is O(|s1| + |s2|) since each character is processed a constant number of times. Space complexity is O(1), using only fixed-size arrays of 26 counters.''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    bool checkInclusion(string s1, string s2) {
        int n = s1.size(), m = s2.size();
        if (n > m) return false;
        vector<int> cnt1(26, 0), cnt2(26, 0);
        for (char c : s1) cnt1[c - 'a']++;
        for (int i = 0; i < n; i++) cnt2[s2[i] - 'a']++;
        int diff = 0;
        for (int i = 0; i < 26; i++) if (cnt1[i] != cnt2[i]) diff++;
        if (diff == 0) return true;
        for (int i = n; i < m; i++) {
            int add = s2[i] - 'a', rem = s2[i - n] - 'a';
            if (cnt2[add] == cnt1[add]) diff++;
            cnt2[add]++;
            if (cnt2[add] == cnt1[add]) diff--;
            if (cnt2[rem] == cnt1[rem]) diff++;
            cnt2[rem]--;
            if (cnt2[rem] == cnt1[rem]) diff--;
            if (diff == 0) return true;
        }
        return false;
    }
};''',
      'python': r'''class Solution:
    def checkInclusion(self, s1: str, s2: str) -> bool:
        n, m = len(s1), len(s2)
        if n > m:
            return False
        cnt1 = [0] * 26
        cnt2 = [0] * 26
        for c in s1:
            cnt1[ord(c) - 97] += 1
        for i in range(n):
            cnt2[ord(s2[i]) - 97] += 1
        diff = sum(1 for i in range(26) if cnt1[i] != cnt2[i])
        if diff == 0:
            return True
        for i in range(n, m):
            add = ord(s2[i]) - 97
            rem = ord(s2[i - n]) - 97
            if cnt2[add] == cnt1[add]:
                diff += 1
            cnt2[add] += 1
            if cnt2[add] == cnt1[add]:
                diff -= 1
            if cnt2[rem] == cnt1[rem]:
                diff += 1
            cnt2[rem] -= 1
            if cnt2[rem] == cnt1[rem]:
                diff -= 1
            if diff == 0:
                return True
        return False''',
      'java': r'''class Solution {
    public boolean checkInclusion(String s1, String s2) {
        int n = s1.length(), m = s2.length();
        if (n > m) return false;
        int[] cnt1 = new int[26];
        int[] cnt2 = new int[26];
        for (int i = 0; i < n; i++) {
            cnt1[s1.charAt(i) - 'a']++;
            cnt2[s2.charAt(i) - 'a']++;
        }
        int diff = 0;
        for (int i = 0; i < 26; i++) if (cnt1[i] != cnt2[i]) diff++;
        if (diff == 0) return true;
        for (int i = n; i < m; i++) {
            int add = s2.charAt(i) - 'a';
            int rem = s2.charAt(i - n) - 'a';
            if (cnt2[add] == cnt1[add]) diff++;
            cnt2[add]++;
            if (cnt2[add] == cnt1[add]) diff--;
            if (cnt2[rem] == cnt1[rem]) diff++;
            cnt2[rem]--;
            if (cnt2[rem] == cnt1[rem]) diff--;
            if (diff == 0) return true;
        }
        return false;
    }
}''',
      'javascript': r'''/**
 * @param {string} s1
 * @param {string} s2
 * @return {boolean}
 */
var checkInclusion = function(s1, s2) {
    const n = s1.length, m = s2.length;
    if (n > m) return false;
    const cnt1 = new Array(26).fill(0);
    const cnt2 = new Array(26).fill(0);
    for (let i = 0; i < n; i++) {
        cnt1[s1.charCodeAt(i) - 97]++;
        cnt2[s2.charCodeAt(i) - 97]++;
    }
    let diff = 0;
    for (let i = 0; i < 26; i++) if (cnt1[i] !== cnt2[i]) diff++;
    if (diff === 0) return true;
    for (let i = n; i < m; i++) {
        const add = s2.charCodeAt(i) - 97;
        const rem = s2.charCodeAt(i - n) - 97;
        if (cnt2[add] === cnt1[add]) diff++;
        cnt2[add]++;
        if (cnt2[add] === cnt1[add]) diff--;
        if (cnt2[rem] === cnt1[rem]) diff++;
        cnt2[rem]--;
        if (cnt2[rem] === cnt1[rem]) diff--;
        if (diff === 0) return true;
    }
    return false;
};''',
      'go': r'''func checkInclusion(s1 string, s2 string) bool {
	n, m := len(s1), len(s2)
	if n > m {
		return false
	}
	cnt1 := [26]int{}
	cnt2 := [26]int{}
	for i := 0; i < n; i++ {
		cnt1[s1[i]-'a']++
		cnt2[s2[i]-'a']++
	}
	diff := 0
	for i := 0; i < 26; i++ {
		if cnt1[i] != cnt2[i] {
			diff++
		}
	}
	if diff == 0 {
		return true
	}
	for i := n; i < m; i++ {
		add := s2[i] - 'a'
		rem := s2[i-n] - 'a'
		if cnt2[add] == cnt1[add] {
			diff++
		}
		cnt2[add]++
		if cnt2[add] == cnt1[add] {
			diff--
		}
		if cnt2[rem] == cnt1[rem] {
			diff++
		}
		cnt2[rem]--
		if cnt2[rem] == cnt1[rem] {
			diff--
		}
		if diff == 0 {
			return true
		}
	}
	return false
}''',
      'php': r'''class Solution {
    /**
     * @param String $s1
     * @param String $s2
     * @return Boolean
     */
    function checkInclusion($s1, $s2) {
        $n = strlen($s1);
        $m = strlen($s2);
        if ($n > $m) return false;
        $cnt1 = array_fill(0, 26, 0);
        $cnt2 = array_fill(0, 26, 0);
        for ($i = 0; $i < $n; $i++) {
            $cnt1[ord($s1[$i]) - 97]++;
            $cnt2[ord($s2[$i]) - 97]++;
        }
        $diff = 0;
        for ($i = 0; $i < 26; $i++) {
            if ($cnt1[$i] != $cnt2[$i]) $diff++;
        }
        if ($diff == 0) return true;
        for ($i = $n; $i < $m; $i++) {
            $add = ord($s2[$i]) - 97;
            $rem = ord($s2[$i - $n]) - 97;
            if ($cnt2[$add] == $cnt1[$add]) $diff++;
            $cnt2[$add]++;
            if ($cnt2[$add] == $cnt1[$add]) $diff--;
            if ($cnt2[$rem] == $cnt1[$rem]) $diff++;
            $cnt2[$rem]--;
            if ($cnt2[$rem] == $cnt1[$rem]) $diff--;
            if ($diff == 0) return true;
        }
        return false;
    }
}''',
      'typescript':
          r'''function checkInclusion(s1: string, s2: string): boolean {
    const n = s1.length, m = s2.length;
    if (n > m) return false;
    const cnt1 = new Array<number>(26).fill(0);
    const cnt2 = new Array<number>(26).fill(0);
    for (let i = 0; i < n; i++) {
        cnt1[s1.charCodeAt(i) - 97]++;
        cnt2[s2.charCodeAt(i) - 97]++;
    }
    let diff = 0;
    for (let i = 0; i < 26; i++) if (cnt1[i] !== cnt2[i]) diff++;
    if (diff === 0) return true;
    for (let i = n; i < m; i++) {
        const add = s2.charCodeAt(i) - 97;
        const rem = s2.charCodeAt(i - n) - 97;
        if (cnt2[add] === cnt1[add]) diff++;
        cnt2[add]++;
        if (cnt2[add] === cnt1[add]) diff--;
        if (cnt2[rem] === cnt1[rem]) diff++;
        cnt2[rem]--;
        if (cnt2[rem] === cnt1[rem]) diff--;
        if (diff === 0) return true;
    }
    return false;
}''',
      'ruby': r'''# @param {String} s1
# @param {String} s2
# @return {Boolean}
def check_inclusion(s1, s2)
  n = s1.length
  m = s2.length
  return false if n > m
  cnt1 = Array.new(26, 0)
  cnt2 = Array.new(26, 0)
  n.times do |i|
    cnt1[s1.getbyte(i) - 97] += 1
    cnt2[s2.getbyte(i) - 97] += 1
  end
  diff = 0
  26.times { |i| diff += 1 if cnt1[i] != cnt2[i] }
  return true if diff == 0
  (n...m).each do |i|
    add = s2.getbyte(i) - 97
    rem = s2.getbyte(i - n) - 97
    diff += 1 if cnt2[add] == cnt1[add]
    cnt2[add] += 1
    diff -= 1 if cnt2[add] == cnt1[add]
    diff += 1 if cnt2[rem] == cnt1[rem]
    cnt2[rem] -= 1
    diff -= 1 if cnt2[rem] == cnt1[rem]
    return true if diff == 0
  end
  false
end''',
      'rust': r'''impl Solution {
    pub fn check_inclusion(s1: String, s2: String) -> bool {
        let a = s1.as_bytes();
        let b = s2.as_bytes();
        let n = a.len();
        let m = b.len();
        if n > m {
            return false;
        }
        let mut cnt1 = [0i32; 26];
        let mut cnt2 = [0i32; 26];
        for i in 0..n {
            cnt1[(a[i] - b'a') as usize] += 1;
            cnt2[(b[i] - b'a') as usize] += 1;
        }
        let mut diff = 0i32;
        for i in 0..26 {
            if cnt1[i] != cnt2[i] {
                diff += 1;
            }
        }
        if diff == 0 {
            return true;
        }
        for i in n..m {
            let add = (b[i] - b'a') as usize;
            let rem = (b[i - n] - b'a') as usize;
            if cnt2[add] == cnt1[add] {
                diff += 1;
            }
            cnt2[add] += 1;
            if cnt2[add] == cnt1[add] {
                diff -= 1;
            }
            if cnt2[rem] == cnt1[rem] {
                diff += 1;
            }
            cnt2[rem] -= 1;
            if cnt2[rem] == cnt1[rem] {
                diff -= 1;
            }
            if diff == 0 {
                return true;
            }
        }
        false
    }
}''',
      'kotlin': r'''class Solution {
    fun checkInclusion(s1: String, s2: String): Boolean {
        val n = s1.length
        val m = s2.length
        if (n > m) return false
        val cnt1 = IntArray(26)
        val cnt2 = IntArray(26)
        for (i in 0 until n) {
            cnt1[s1[i] - 'a']++
            cnt2[s2[i] - 'a']++
        }
        var diff = 0
        for (i in 0 until 26) if (cnt1[i] != cnt2[i]) diff++
        if (diff == 0) return true
        for (i in n until m) {
            val add = s2[i] - 'a'
            val rem = s2[i - n] - 'a'
            if (cnt2[add] == cnt1[add]) diff++
            cnt2[add]++
            if (cnt2[add] == cnt1[add]) diff--
            if (cnt2[rem] == cnt1[rem]) diff++
            cnt2[rem]--
            if (cnt2[rem] == cnt1[rem]) diff--
            if (diff == 0) return true
        }
        return false
    }
}''',
      'swift': r'''class Solution {
    func checkInclusion(_ s1: String, _ s2: String) -> Bool {
        let a = Array(s1.utf8)
        let b = Array(s2.utf8)
        let n = a.count, m = b.count
        if n > m { return false }
        var cnt1 = [Int](repeating: 0, count: 26)
        var cnt2 = [Int](repeating: 0, count: 26)
        for i in 0..<n {
            cnt1[Int(a[i]) - 97] += 1
            cnt2[Int(b[i]) - 97] += 1
        }
        var diff = 0
        for i in 0..<26 where cnt1[i] != cnt2[i] { diff += 1 }
        if diff == 0 { return true }
        for i in n..<m {
            let add = Int(b[i]) - 97
            let rem = Int(b[i - n]) - 97
            if cnt2[add] == cnt1[add] { diff += 1 }
            cnt2[add] += 1
            if cnt2[add] == cnt1[add] { diff -= 1 }
            if cnt2[rem] == cnt1[rem] { diff += 1 }
            cnt2[rem] -= 1
            if cnt2[rem] == cnt1[rem] { diff -= 1 }
            if diff == 0 { return true }
        }
        return false
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-581',
    number: 581,
    title: "Shortest Unsorted Continuous Subarray",
    titleZh: "最短无序连续子数组",
    slug: 'shortest-unsorted-continuous-subarray',
    type: LeetCodeType.array,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/581-ShortestUnsortedContinuousSubarray.go',
    annotationZh: r'''核心思路：先找到无序区间的左右边界。从左到右扫描，维护当前最大值 maxVal；若 nums[i] < maxVal，说明 i 处元素需要被排序，记录最右边界 right = i。再从右到左扫描，维护当前最小值 minVal；若 nums[i] > minVal，说明 i 处元素需要被排序，记录最左边界 left = i。若 right 未被更新，说明数组已有序，返回 0；否则返回 right - left + 1。关键点：左边界由右侧最小值决定，右边界由左侧最大值决定，二者共同确定最短需排序子数组。时间复杂度 O(n)，空间复杂度 O(1)。''',
    annotationEn: r'''Core idea: find the left and right boundaries of the unsorted subarray. Scan from left to right while tracking the maximum value seen so far; whenever nums[i] < maxVal, the element at i is out of place, so update right = i. Then scan from right to left while tracking the minimum value seen so far; whenever nums[i] > minVal, update left = i. If right was never updated, the array is already sorted, so return 0; otherwise return right - left + 1. The key insight is that the right boundary is determined by the maximum on the left, and the left boundary by the minimum on the right. Time complexity is O(n) and space complexity is O(1).''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    int findUnsortedSubarray(vector<int>& nums) {
        int n = nums.size();
        int left = n, right = -1;
        int maxVal = nums[0];
        for (int i = 1; i < n; ++i) {
            if (nums[i] < maxVal) right = i;
            else maxVal = nums[i];
        }
        int minVal = nums[n - 1];
        for (int i = n - 2; i >= 0; --i) {
            if (nums[i] > minVal) left = i;
            else minVal = nums[i];
        }
        return right == -1 ? 0 : right - left + 1;
    }
};''',
      'python': r'''class Solution:
    def findUnsortedSubarray(self, nums: List[int]) -> int:
        n = len(nums)
        left, right = n, -1
        max_val = nums[0]
        for i in range(1, n):
            if nums[i] < max_val:
                right = i
            else:
                max_val = nums[i]
        min_val = nums[-1]
        for i in range(n - 2, -1, -1):
            if nums[i] > min_val:
                left = i
            else:
                min_val = nums[i]
        return 0 if right == -1 else right - left + 1''',
      'java': r'''class Solution {
    public int findUnsortedSubarray(int[] nums) {
        int n = nums.length;
        int left = n, right = -1;
        int maxVal = nums[0];
        for (int i = 1; i < n; i++) {
            if (nums[i] < maxVal) right = i;
            else maxVal = nums[i];
        }
        int minVal = nums[n - 1];
        for (int i = n - 2; i >= 0; i--) {
            if (nums[i] > minVal) left = i;
            else minVal = nums[i];
        }
        return right == -1 ? 0 : right - left + 1;
    }
}''',
      'javascript': r'''/**
 * @param {number[]} nums
 * @return {number}
 */
var findUnsortedSubarray = function(nums) {
    const n = nums.length;
    let left = n, right = -1;
    let maxVal = nums[0];
    for (let i = 1; i < n; i++) {
        if (nums[i] < maxVal) right = i;
        else maxVal = nums[i];
    }
    let minVal = nums[n - 1];
    for (let i = n - 2; i >= 0; i--) {
        if (nums[i] > minVal) left = i;
        else minVal = nums[i];
    }
    return right === -1 ? 0 : right - left + 1;
};''',
      'go': r'''func findUnsortedSubarray(nums []int) int {
    n := len(nums)
    left, right := n, -1
    maxVal := nums[0]
    for i := 1; i < n; i++ {
        if nums[i] < maxVal {
            right = i
        } else {
            maxVal = nums[i]
        }
    }
    minVal := nums[n-1]
    for i := n - 2; i >= 0; i-- {
        if nums[i] > minVal {
            left = i
        } else {
            minVal = nums[i]
        }
    }
    if right == -1 {
        return 0
    }
    return right - left + 1
}''',
      'php': r'''class Solution {
    function findUnsortedSubarray($nums) {
        $n = count($nums);
        $left = $n;
        $right = -1;
        $maxVal = $nums[0];
        for ($i = 1; $i < $n; $i++) {
            if ($nums[$i] < $maxVal) {
                $right = $i;
            } else {
                $maxVal = $nums[$i];
            }
        }
        $minVal = $nums[$n - 1];
        for ($i = $n - 2; $i >= 0; $i--) {
            if ($nums[$i] > $minVal) {
                $left = $i;
            } else {
                $minVal = $nums[$i];
            }
        }
        return $right === -1 ? 0 : $right - $left + 1;
    }
}''',
      'typescript': r'''function findUnsortedSubarray(nums: number[]): number {
    const n = nums.length;
    let left = n, right = -1;
    let maxVal = nums[0];
    for (let i = 1; i < n; i++) {
        if (nums[i] < maxVal) right = i;
        else maxVal = nums[i];
    }
    let minVal = nums[n - 1];
    for (let i = n - 2; i >= 0; i--) {
        if (nums[i] > minVal) left = i;
        else minVal = nums[i];
    }
    return right === -1 ? 0 : right - left + 1;
}''',
      'ruby': r'''def find_unsorted_subarray(nums)
  n = nums.length
  left = n
  right = -1
  max_val = nums[0]
  (1...n).each do |i|
    if nums[i] < max_val
      right = i
    else
      max_val = nums[i]
    end
  end
  min_val = nums[n - 1]
  (n - 2).downto(0) do |i|
    if nums[i] > min_val
      left = i
    else
      min_val = nums[i]
    end
  end
  right == -1 ? 0 : right - left + 1
end''',
      'rust': r'''impl Solution {
    pub fn find_unsorted_subarray(nums: Vec<i32>) -> i32 {
        let n = nums.len();
        let mut left = n;
        let mut right: i32 = -1;
        let mut max_val = nums[0];
        for i in 1..n {
            if nums[i] < max_val {
                right = i as i32;
            } else {
                max_val = nums[i];
            }
        }
        let mut min_val = nums[n - 1];
        for i in (0..n - 1).rev() {
            if nums[i] > min_val {
                left = i;
            } else {
                min_val = nums[i];
            }
        }
        if right == -1 {
            0
        } else {
            right - left as i32 + 1
        }
    }
}''',
      'kotlin': r'''class Solution {
    fun findUnsortedSubarray(nums: IntArray): Int {
        val n = nums.size
        var left = n
        var right = -1
        var maxVal = nums[0]
        for (i in 1 until n) {
            if (nums[i] < maxVal) right = i
            else maxVal = nums[i]
        }
        var minVal = nums[n - 1]
        for (i in n - 2 downTo 0) {
            if (nums[i] > minVal) left = i
            else minVal = nums[i]
        }
        return if (right == -1) 0 else right - left + 1
    }
}''',
      'swift': r'''class Solution {
    func findUnsortedSubarray(_ nums: [Int]) -> Int {
        let n = nums.count
        var left = n
        var right = -1
        var maxVal = nums[0]
        for i in 1..<n {
            if nums[i] < maxVal {
                right = i
            } else {
                maxVal = nums[i]
            }
        }
        var minVal = nums[n - 1]
        for i in stride(from: n - 2, through: 0, by: -1) {
            if nums[i] > minVal {
                left = i
            } else {
                minVal = nums[i]
            }
        }
        return right == -1 ? 0 : right - left + 1
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-617',
    number: 617,
    title: "Merge Two Binary Trees",
    titleZh: "合并二叉树",
    slug: 'merge-two-binary-trees',
    type: LeetCodeType.tree,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/617-MergeTwoBinaryTrees.go',
    annotationZh: r'''核心思路是同步递归遍历两棵树。若其中一个节点为空，直接返回另一个节点，因为无需再合并；若两个节点都非空，则把 root2 的值累加到 root1 上，并递归合并左右子树，最后返回 root1 作为合并后的根。关键步骤：先处理空节点作为递归出口，再更新当前节点值，然后分别对 left 和 right 调用合并函数。该做法直接复用 root1 的节点，避免额外创建节点。时间复杂度为 O(m+n)，其中 m、n 分别为两棵树的节点数，每个节点最多访问一次；空间复杂度为 O(h)，h 为递归栈深度，最坏情况下树退化为链，达到 O(m+n)。''',
    annotationEn: r'''The key idea is to traverse both trees simultaneously with recursion. If one node is null, return the other node directly, since there is nothing left to merge on that side. If both nodes exist, add root2's value to root1's value, then recursively merge their left and right subtrees, and finally return root1 as the merged root. The recursion naturally handles overlapping and non-overlapping nodes. Reusing root1's nodes avoids allocating new nodes. Time complexity is O(m+n), where m and n are the numbers of nodes in the two trees, because each node is visited at most once. Space complexity is O(h), where h is the recursion depth; in the worst case of a skewed tree, this becomes O(m+n).''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    TreeNode* mergeTrees(TreeNode* root1, TreeNode* root2) {
        if (!root1) return root2;
        if (!root2) return root1;
        root1->val += root2->val;
        root1->left = mergeTrees(root1->left, root2->left);
        root1->right = mergeTrees(root1->right, root2->right);
        return root1;
    }
};''',
      'python': r'''class Solution:
    def mergeTrees(self, root1: Optional[TreeNode], root2: Optional[TreeNode]) -> Optional[TreeNode]:
        if not root1:
            return root2
        if not root2:
            return root1
        root1.val += root2.val
        root1.left = self.mergeTrees(root1.left, root2.left)
        root1.right = self.mergeTrees(root1.right, root2.right)
        return root1''',
      'java': r'''class Solution {
    public TreeNode mergeTrees(TreeNode root1, TreeNode root2) {
        if (root1 == null) return root2;
        if (root2 == null) return root1;
        root1.val += root2.val;
        root1.left = mergeTrees(root1.left, root2.left);
        root1.right = mergeTrees(root1.right, root2.right);
        return root1;
    }
}''',
      'javascript': r'''var mergeTrees = function(root1, root2) {
    if (!root1) return root2;
    if (!root2) return root1;
    root1.val += root2.val;
    root1.left = mergeTrees(root1.left, root2.left);
    root1.right = mergeTrees(root1.right, root2.right);
    return root1;
};''',
      'go': r'''func mergeTrees(root1 *TreeNode, root2 *TreeNode) *TreeNode {
    if root1 == nil {
        return root2
    }
    if root2 == nil {
        return root1
    }
    root1.Val += root2.Val
    root1.Left = mergeTrees(root1.Left, root2.Left)
    root1.Right = mergeTrees(root1.Right, root2.Right)
    return root1
}''',
      'php': r'''class Solution {
    function mergeTrees($root1, $root2) {
        if ($root1 === null) return $root2;
        if ($root2 === null) return $root1;
        $root1->val += $root2->val;
        $root1->left = $this->mergeTrees($root1->left, $root2->left);
        $root1->right = $this->mergeTrees($root1->right, $root2->right);
        return $root1;
    }
}''',
      'typescript': r'''function mergeTrees(root1: TreeNode | null, root2: TreeNode | null): TreeNode | null {
    if (!root1) return root2;
    if (!root2) return root1;
    root1.val += root2.val;
    root1.left = mergeTrees(root1.left, root2.left);
    root1.right = mergeTrees(root1.right, root2.right);
    return root1;
}''',
      'ruby': r'''def merge_trees(root1, root2)
  return root2 if root1.nil?
  return root1 if root2.nil?
  root1.val += root2.val
  root1.left = merge_trees(root1.left, root2.left)
  root1.right = merge_trees(root1.right, root2.right)
  root1
end''',
      'rust': r'''impl Solution {
    pub fn merge_trees(root1: Option<Rc<RefCell<TreeNode>>>, root2: Option<Rc<RefCell<TreeNode>>>) -> Option<Rc<RefCell<TreeNode>>> {
        match (root1, root2) {
            (None, r2) => r2,
            (r1, None) => r1,
            (Some(r1), Some(r2)) => {
                let mut n1 = r1.borrow_mut();
                let n2 = r2.borrow();
                n1.val += n2.val;
                let left1 = n1.left.take();
                let right1 = n1.right.take();
                let left2 = n2.left.clone();
                let right2 = n2.right.clone();
                drop(n2);
                n1.left = Self::merge_trees(left1, left2);
                n1.right = Self::merge_trees(right1, right2);
                drop(n1);
                Some(r1)
            }
        }
    }
}''',
      'kotlin': r'''class Solution {
    fun mergeTrees(root1: TreeNode?, root2: TreeNode?): TreeNode? {
        if (root1 == null) return root2
        if (root2 == null) return root1
        root1.`val` += root2.`val`
        root1.left = mergeTrees(root1.left, root2.left)
        root1.right = mergeTrees(root1.right, root2.right)
        return root1
    }
}''',
      'swift': r'''class Solution {
    func mergeTrees(_ root1: TreeNode?, _ root2: TreeNode?) -> TreeNode? {
        guard let root1 = root1 else { return root2 }
        guard let root2 = root2 else { return root1 }
        root1.val += root2.val
        root1.left = mergeTrees(root1.left, root2.left)
        root1.right = mergeTrees(root1.right, root2.right)
        return root1
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-621',
    number: 621,
    title: "Task Scheduler",
    titleZh: "任务调度器",
    slug: 'task-scheduler',
    type: LeetCodeType.greedy,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/621-TaskScheduler.go',
    annotationZh: r'''核心思路：统计每种任务的出现次数，设最大次数为 maxFreq，达到该次数的任务种类数为 maxCount。最频繁的任务决定调度框架：它们之间需要 n 个冷却间隔，因此至少需要 (maxFreq-1)*(n+1)+maxCount 个时间片。若任务总数大于该值，说明冷却间隔可被其他任务填满，答案为任务总数；否则答案为框架长度。关键步骤：1) 用数组统计 26 个字母频次；2) 求 maxFreq 与 maxCount；3) 计算框架长度并与总任务数取较大值。时间复杂度 O(m)，m 为任务数；空间复杂度 O(1)（固定 26 个计数）。''',
    annotationEn: r'''Core idea: count the frequency of each task, let maxFreq be the maximum frequency and maxCount be the number of tasks with that frequency. The most frequent tasks form a scheduling frame: between consecutive occurrences of each such task we need n cooling slots, so the frame length is (maxFreq - 1) * (n + 1) + maxCount. If the total number of tasks is larger than this frame, the remaining tasks can fill all idle slots, so the answer is simply the total number of tasks. Otherwise, the answer is the frame length. Steps: 1) count frequencies of the 26 letters; 2) find maxFreq and maxCount; 3) return max(totalTasks, (maxFreq - 1) * (n + 1) + maxCount). Time complexity is O(m) where m is the number of tasks; space complexity is O(1) using a fixed 26-element array.''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    int leastInterval(vector<char>& tasks, int n) {
        int cnt[26] = {0};
        for (char c : tasks) cnt[c - 'A']++;
        int maxFreq = 0, maxCount = 0;
        for (int i = 0; i < 26; i++) {
            if (cnt[i] > maxFreq) {
                maxFreq = cnt[i];
                maxCount = 1;
            } else if (cnt[i] == maxFreq && maxFreq > 0) {
                maxCount++;
            }
        }
        int frame = (maxFreq - 1) * (n + 1) + maxCount;
        return max((int)tasks.size(), frame);
    }
};''',
      'python': r'''class Solution:
    def leastInterval(self, tasks: List[str], n: int) -> int:
        cnt = [0] * 26
        for t in tasks:
            cnt[ord(t) - ord('A')] += 1
        max_freq = max(cnt)
        max_count = sum(1 for c in cnt if c == max_freq)
        frame = (max_freq - 1) * (n + 1) + max_count
        return max(len(tasks), frame)''',
      'java': r'''class Solution {
    public int leastInterval(char[] tasks, int n) {
        int[] cnt = new int[26];
        for (char c : tasks) cnt[c - 'A']++;
        int maxFreq = 0, maxCount = 0;
        for (int c : cnt) {
            if (c > maxFreq) {
                maxFreq = c;
                maxCount = 1;
            } else if (c == maxFreq && maxFreq > 0) {
                maxCount++;
            }
        }
        int frame = (maxFreq - 1) * (n + 1) + maxCount;
        return Math.max(tasks.length, frame);
    }
}''',
      'javascript': r'''/**
 * @param {character[]} tasks
 * @param {number} n
 * @return {number}
 */
var leastInterval = function(tasks, n) {
    const cnt = new Array(26).fill(0);
    for (const t of tasks) cnt[t.charCodeAt(0) - 65]++;
    let maxFreq = 0, maxCount = 0;
    for (const c of cnt) {
        if (c > maxFreq) {
            maxFreq = c;
            maxCount = 1;
        } else if (c === maxFreq && maxFreq > 0) {
            maxCount++;
        }
    }
    const frame = (maxFreq - 1) * (n + 1) + maxCount;
    return Math.max(tasks.length, frame);
};''',
      'go': r'''func leastInterval(tasks []byte, n int) int {
    cnt := make([]int, 26)
    for _, t := range tasks {
        cnt[t-'A']++
    }
    maxFreq, maxCount := 0, 0
    for _, c := range cnt {
        if c > maxFreq {
            maxFreq = c
            maxCount = 1
        } else if c == maxFreq && maxFreq > 0 {
            maxCount++
        }
    }
    frame := (maxFreq-1)*(n+1) + maxCount
    if len(tasks) > frame {
        return len(tasks)
    }
    return frame
}''',
      'php': r'''class Solution {
    /**
     * @param String[] $tasks
     * @param Integer $n
     * @return Integer
     */
    function leastInterval($tasks, $n) {
        $cnt = array_fill(0, 26, 0);
        foreach ($tasks as $t) {
            $cnt[ord($t) - 65]++;
        }
        $maxFreq = 0;
        $maxCount = 0;
        foreach ($cnt as $c) {
            if ($c > $maxFreq) {
                $maxFreq = $c;
                $maxCount = 1;
            } elseif ($c == $maxFreq && $maxFreq > 0) {
                $maxCount++;
            }
        }
        $frame = ($maxFreq - 1) * ($n + 1) + $maxCount;
        return max(count($tasks), $frame);
    }
}''',
      'typescript':
          r'''function leastInterval(tasks: string[], n: number): number {
    const cnt = new Array<number>(26).fill(0);
    for (const t of tasks) cnt[t.charCodeAt(0) - 65]++;
    let maxFreq = 0, maxCount = 0;
    for (const c of cnt) {
        if (c > maxFreq) {
            maxFreq = c;
            maxCount = 1;
        } else if (c === maxFreq && maxFreq > 0) {
            maxCount++;
        }
    }
    const frame = (maxFreq - 1) * (n + 1) + maxCount;
    return Math.max(tasks.length, frame);
}''',
      'ruby': r'''# @param {Character[]} tasks
# @param {Integer} n
# @return {Integer}
def least_interval(tasks, n)
  cnt = Array.new(26, 0)
  tasks.each { |t| cnt[t.ord - 65] += 1 }
  max_freq = 0
  max_count = 0
  cnt.each do |c|
    if c > max_freq
      max_freq = c
      max_count = 1
    elsif c == max_freq && max_freq > 0
      max_count += 1
    end
  end
  frame = (max_freq - 1) * (n + 1) + max_count
  [tasks.length, frame].max
end''',
      'rust': r'''impl Solution {
    pub fn least_interval(tasks: Vec<char>, n: i32) -> i32 {
        let mut cnt = [0i32; 26];
        for t in &tasks {
            cnt[(*t as u8 - b'A') as usize] += 1;
        }
        let mut max_freq = 0;
        let mut max_count = 0;
        for &c in cnt.iter() {
            if c > max_freq {
                max_freq = c;
                max_count = 1;
            } else if c == max_freq && max_freq > 0 {
                max_count += 1;
            }
        }
        let frame = (max_freq - 1) * (n + 1) + max_count;
        tasks.len() as i32.max(frame)
    }
}''',
      'kotlin': r'''class Solution {
    fun leastInterval(tasks: CharArray, n: Int): Int {
        val cnt = IntArray(26)
        for (t in tasks) cnt[t - 'A']++
        var maxFreq = 0
        var maxCount = 0
        for (c in cnt) {
            if (c > maxFreq) {
                maxFreq = c
                maxCount = 1
            } else if (c == maxFreq && maxFreq > 0) {
                maxCount++
            }
        }
        val frame = (maxFreq - 1) * (n + 1) + maxCount
        return maxOf(tasks.size, frame)
    }
}''',
      'swift': r'''class Solution {
    func leastInterval(_ tasks: [Character], _ n: Int) -> Int {
        var cnt = [Int](repeating: 0, count: 26)
        for t in tasks {
            let idx = Int(t.asciiValue! - Character("A").asciiValue!)
            cnt[idx] += 1
        }
        var maxFreq = 0
        var maxCount = 0
        for c in cnt {
            if c > maxFreq {
                maxFreq = c
                maxCount = 1
            } else if c == maxFreq && maxFreq > 0 {
                maxCount += 1
            }
        }
        let frame = (maxFreq - 1) * (n + 1) + maxCount
        return max(tasks.count, frame)
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-647',
    number: 647,
    title: "Palindromic Substrings",
    titleZh: "回文子串",
    slug: 'palindromic-substrings',
    type: LeetCodeType.string,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/647-PalindromicSubstrings.go',
    annotationZh: r'''核心思路：中心扩展法。回文串关于中心对称，可以枚举每个可能的中心（奇数长度中心为单个字符，偶数长度中心为两个字符之间），然后向两边扩展，直到字符不相等或越界。每次扩展成功都意味着发现一个新的回文子串，计数加一。

关键步骤：
1. 遍历字符串的每个位置 i，分别以 i 为中心（奇数长度）和以 i 与 i+1 之间为中心（偶数长度）进行扩展。
2. 扩展时用两个指针 l 和 r，初始分别指向中心两侧，当 l >= 0 且 r < n 且 s[l] == s[r] 时，计数加一，然后 l--, r++。
3. 累加所有中心扩展得到的回文子串数量。

时间复杂度：O(n^2)，每个中心最多扩展 O(n) 次，共有 2n-1 个中心。
空间复杂度：O(1)，只使用常数级额外空间。''',
    annotationEn: r'''Core idea: Center expansion. A palindrome is symmetric around its center, so we can enumerate every possible center (a single character for odd-length palindromes, or a gap between two characters for even-length palindromes) and expand outward until the characters differ or we go out of bounds. Each successful expansion reveals a new palindromic substring, so we increment the count.

Key steps:
1. Iterate over each index i in the string, expanding around i (odd length) and around the gap between i and i+1 (even length).
2. Use two pointers l and r starting at the center's sides. While l >= 0, r < n, and s[l] == s[r], increment the count and move l left and r right.
3. Sum the counts from all centers.

Time complexity: O(n^2), since each of the 2n-1 centers can expand up to O(n) times.
Space complexity: O(1), using only constant extra space.''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    int countSubstrings(string s) {
        int n = s.size(), ans = 0;
        for (int i = 0; i < n; ++i) {
            for (int l = i, r = i; l >= 0 && r < n && s[l] == s[r]; --l, ++r) ++ans;
            for (int l = i, r = i + 1; l >= 0 && r < n && s[l] == s[r]; --l, ++r) ++ans;
        }
        return ans;
    }
};''',
      'python': r'''class Solution:
    def countSubstrings(self, s: str) -> int:
        n = len(s)
        ans = 0
        for i in range(n):
            l, r = i, i
            while l >= 0 and r < n and s[l] == s[r]:
                ans += 1
                l -= 1
                r += 1
            l, r = i, i + 1
            while l >= 0 and r < n and s[l] == s[r]:
                ans += 1
                l -= 1
                r += 1
        return ans''',
      'java': r'''class Solution {
    public int countSubstrings(String s) {
        int n = s.length(), ans = 0;
        for (int i = 0; i < n; ++i) {
            for (int l = i, r = i; l >= 0 && r < n && s.charAt(l) == s.charAt(r); --l, ++r) ++ans;
            for (int l = i, r = i + 1; l >= 0 && r < n && s.charAt(l) == s.charAt(r); --l, ++r) ++ans;
        }
        return ans;
    }
}''',
      'javascript': r'''var countSubstrings = function(s) {
    const n = s.length;
    let ans = 0;
    for (let i = 0; i < n; ++i) {
        for (let l = i, r = i; l >= 0 && r < n && s[l] === s[r]; --l, ++r) ++ans;
        for (let l = i, r = i + 1; l >= 0 && r < n && s[l] === s[r]; --l, ++r) ++ans;
    }
    return ans;
};''',
      'go': r'''func countSubstrings(s string) int {
    n := len(s)
    ans := 0
    for i := 0; i < n; i++ {
        for l, r := i, i; l >= 0 && r < n && s[l] == s[r]; l, r = l-1, r+1 {
            ans++
        }
        for l, r := i, i+1; l >= 0 && r < n && s[l] == s[r]; l, r = l-1, r+1 {
            ans++
        }
    }
    return ans
}''',
      'php': r'''class Solution {
    function countSubstrings($s) {
        $n = strlen($s);
        $ans = 0;
        for ($i = 0; $i < $n; $i++) {
            for ($l = $i, $r = $i; $l >= 0 && $r < $n && $s[$l] == $s[$r]; $l--, $r++) $ans++;
            for ($l = $i, $r = $i + 1; $l >= 0 && $r < $n && $s[$l] == $s[$r]; $l--, $r++) $ans++;
        }
        return $ans;
    }
}''',
      'typescript': r'''function countSubstrings(s: string): number {
    const n = s.length;
    let ans = 0;
    for (let i = 0; i < n; ++i) {
        for (let l = i, r = i; l >= 0 && r < n && s[l] === s[r]; --l, ++r) ++ans;
        for (let l = i, r = i + 1; l >= 0 && r < n && s[l] === s[r]; --l, ++r) ++ans;
    }
    return ans;
}''',
      'ruby': r'''def count_substrings(s)
  n = s.length
  ans = 0
  (0...n).each do |i|
    l, r = i, i
    while l >= 0 && r < n && s[l] == s[r]
      ans += 1
      l -= 1
      r += 1
    end
    l, r = i, i + 1
    while l >= 0 && r < n && s[l] == s[r]
      ans += 1
      l -= 1
      r += 1
    end
  end
  ans
end''',
      'rust': r'''impl Solution {
    pub fn count_substrings(s: String) -> i32 {
        let bytes = s.as_bytes();
        let n = bytes.len();
        let mut ans = 0;
        for i in 0..n {
            let mut l = i as i32;
            let mut r = i as i32;
            while l >= 0 && (r as usize) < n && bytes[l as usize] == bytes[r as usize] {
                ans += 1;
                l -= 1;
                r += 1;
            }
            let mut l = i as i32;
            let mut r = i as i32 + 1;
            while l >= 0 && (r as usize) < n && bytes[l as usize] == bytes[r as usize] {
                ans += 1;
                l -= 1;
                r += 1;
            }
        }
        ans
    }
}''',
      'kotlin': r'''class Solution {
    fun countSubstrings(s: String): Int {
        val n = s.length
        var ans = 0
        for (i in 0 until n) {
            var l = i
            var r = i
            while (l >= 0 && r < n && s[l] == s[r]) {
                ans++
                l--
                r++
            }
            l = i
            r = i + 1
            while (l >= 0 && r < n && s[l] == s[r]) {
                ans++
                l--
                r++
            }
        }
        return ans
    }
}''',
      'swift': r'''class Solution {
    func countSubstrings(_ s: String) -> Int {
        let chars = Array(s)
        let n = chars.count
        var ans = 0
        for i in 0..<n {
            var l = i, r = i
            while l >= 0 && r < n && chars[l] == chars[r] {
                ans += 1
                l -= 1
                r += 1
            }
            l = i
            r = i + 1
            while l >= 0 && r < n && chars[l] == chars[r] {
                ans += 1
                l -= 1
                r += 1
            }
        }
        return ans
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-739',
    number: 739,
    title: "Daily Temperatures",
    titleZh: "每日温度",
    slug: 'daily-temperatures',
    type: LeetCodeType.stack,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/739-DailyTemperatures.go',
    annotationZh: r'''核心思路：使用单调栈记录尚未找到更暖温度的日期索引。遍历温度数组，对于每个当前温度，当栈不为空且当前温度大于栈顶索引对应的温度时，说明栈顶日期找到了更暖的未来日期，弹出栈顶并计算等待天数（当前索引 - 栈顶索引）。然后将当前索引入栈。这样每个索引最多入栈和出栈一次，时间复杂度 O(n)，空间复杂度 O(n)。关键步骤：1. 初始化空栈和结果数组；2. 遍历每个温度；3. 循环比较栈顶温度，若当前温度更高则更新结果并弹出；4. 将当前索引入栈。''',
    annotationEn: r'''Core idea: Use a monotonic stack to store indices of days that haven't found a warmer temperature yet. Iterate through the temperatures array. For each current temperature, while the stack is not empty and the current temperature is greater than the temperature at the index on top of the stack, pop the top index and set the answer for that day to the difference between the current index and the popped index. Then push the current index onto the stack. Each index is pushed and popped at most once, so the time complexity is O(n) and space complexity is O(n). Key steps: 1. Initialize an empty stack and result array; 2. Iterate through each temperature; 3. While stack is not empty and current temperature is warmer than the top's temperature, update result and pop; 4. Push current index onto stack.''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    vector<int> dailyTemperatures(vector<int>& temperatures) {
        int n = temperatures.size();
        vector<int> answer(n, 0);
        stack<int> st;
        for (int i = 0; i < n; ++i) {
            while (!st.empty() && temperatures[i] > temperatures[st.top()]) {
                int prev = st.top();
                st.pop();
                answer[prev] = i - prev;
            }
            st.push(i);
        }
        return answer;
    }
};''',
      'python': r'''class Solution:
    def dailyTemperatures(self, temperatures: List[int]) -> List[int]:
        n = len(temperatures)
        answer = [0] * n
        stack = []
        for i, temp in enumerate(temperatures):
            while stack and temp > temperatures[stack[-1]]:
                prev = stack.pop()
                answer[prev] = i - prev
            stack.append(i)
        return answer''',
      'java': r'''class Solution {
    public int[] dailyTemperatures(int[] temperatures) {
        int n = temperatures.length;
        int[] answer = new int[n];
        Deque<Integer> stack = new ArrayDeque<>();
        for (int i = 0; i < n; i++) {
            while (!stack.isEmpty() && temperatures[i] > temperatures[stack.peek()]) {
                int prev = stack.pop();
                answer[prev] = i - prev;
            }
            stack.push(i);
        }
        return answer;
    }
}''',
      'javascript': r'''/**
 * @param {number[]} temperatures
 * @return {number[]}
 */
var dailyTemperatures = function(temperatures) {
    const n = temperatures.length;
    const answer = new Array(n).fill(0);
    const stack = [];
    for (let i = 0; i < n; i++) {
        while (stack.length && temperatures[i] > temperatures[stack[stack.length - 1]]) {
            const prev = stack.pop();
            answer[prev] = i - prev;
        }
        stack.push(i);
    }
    return answer;
};''',
      'go': r'''func dailyTemperatures(temperatures []int) []int {
    n := len(temperatures)
    answer := make([]int, n)
    stack := make([]int, 0, n)
    for i, temp := range temperatures {
        for len(stack) > 0 && temp > temperatures[stack[len(stack)-1]] {
            prev := stack[len(stack)-1]
            stack = stack[:len(stack)-1]
            answer[prev] = i - prev
        }
        stack = append(stack, i)
    }
    return answer
}''',
      'php': r'''class Solution {
    /**
     * @param Integer[] $temperatures
     * @return Integer[]
     */
    function dailyTemperatures($temperatures) {
        $n = count($temperatures);
        $answer = array_fill(0, $n, 0);
        $stack = [];
        for ($i = 0; $i < $n; $i++) {
            while (!empty($stack) && $temperatures[$i] > $temperatures[end($stack)]) {
                $prev = array_pop($stack);
                $answer[$prev] = $i - $prev;
            }
            $stack[] = $i;
        }
        return $answer;
    }
}''',
      'typescript':
          r'''function dailyTemperatures(temperatures: number[]): number[] {
    const n = temperatures.length;
    const answer: number[] = new Array(n).fill(0);
    const stack: number[] = [];
    for (let i = 0; i < n; i++) {
        while (stack.length && temperatures[i] > temperatures[stack[stack.length - 1]]) {
            const prev = stack.pop()!;
            answer[prev] = i - prev;
        }
        stack.push(i);
    }
    return answer;
}''',
      'ruby': r'''def daily_temperatures(temperatures)
  n = temperatures.length
  answer = Array.new(n, 0)
  stack = []
  temperatures.each_with_index do |temp, i|
    while !stack.empty? && temp > temperatures[stack[-1]]
      prev = stack.pop
      answer[prev] = i - prev
    end
    stack.push(i)
  end
  answer
end''',
      'rust': r'''impl Solution {
    pub fn daily_temperatures(temperatures: Vec<i32>) -> Vec<i32> {
        let n = temperatures.len();
        let mut answer = vec![0; n];
        let mut stack: Vec<usize> = Vec::new();
        for i in 0..n {
            while let Some(&prev) = stack.last() {
                if temperatures[i] > temperatures[prev] {
                    stack.pop();
                    answer[prev] = (i - prev) as i32;
                } else {
                    break;
                }
            }
            stack.push(i);
        }
        answer
    }
}''',
      'kotlin': r'''class Solution {
    fun dailyTemperatures(temperatures: IntArray): IntArray {
        val n = temperatures.size
        val answer = IntArray(n)
        val stack = ArrayDeque<Int>()
        for (i in 0 until n) {
            while (stack.isNotEmpty() && temperatures[i] > temperatures[stack.last()]) {
                val prev = stack.removeLast()
                answer[prev] = i - prev
            }
            stack.addLast(i)
        }
        return answer
    }
}''',
      'swift': r'''class Solution {
    func dailyTemperatures(_ temperatures: [Int]) -> [Int] {
        let n = temperatures.count
        var answer = [Int](repeating: 0, count: n)
        var stack = [Int]()
        for i in 0..<n {
            while !stack.isEmpty && temperatures[i] > temperatures[stack.last!] {
                let prev = stack.removeLast()
                answer[prev] = i - prev
            }
            stack.append(i)
        }
        return answer
    }
}''',
    },
  ),
  LeetCodeProblem(
    id: 'lc-1143',
    number: 1143,
    title: "Longest Common Subsequence",
    titleZh: "最长公共子序列",
    slug: 'longest-common-subsequence',
    type: LeetCodeType.dynamicProgramming,
    sourceUrl: 'https://github.com/freewu/algorithms/blob/main/leetcode/1143-LongestCommonSubsequence.go',
    annotationZh: r'''核心思路是二维动态规划。定义 dp[i][j] 表示 text1 前 i 个字符与 text2 前 j 个字符的最长公共子序列长度。若 text1[i-1] == text2[j-1]，则 dp[i][j] = dp[i-1][j-1] + 1；否则 dp[i][j] = max(dp[i-1][j], dp[i][j-1])。初始化第一行和第一列为 0。为节省空间，可用一维数组滚动更新，内层循环从后往前遍历，避免覆盖上一行状态。最终返回 dp[n]。时间复杂度 O(m*n)，空间复杂度 O(min(m,n))。''',
    annotationEn: r'''Use two-dimensional dynamic programming. Let dp[i][j] be the length of the longest common subsequence of the first i characters of text1 and the first j characters of text2. If text1[i-1] equals text2[j-1], then dp[i][j] = dp[i-1][j-1] + 1; otherwise dp[i][j] = max(dp[i-1][j], dp[i][j-1]). Initialize the first row and column to zero. To save space, use a one-dimensional rolling array and iterate the inner loop backward so the previous row's values are not overwritten. Return dp[n]. Time complexity is O(m*n), and space complexity is O(min(m,n)).''',
    codes: <String, String>{
      'cpp': r'''class Solution {
public:
    int longestCommonSubsequence(string text1, string text2) {
        if (text1.size() < text2.size()) swap(text1, text2);
        int n = text2.size();
        vector<int> dp(n + 1, 0);
        for (char c1 : text1) {
            int prev = 0;
            for (int j = 1; j <= n; ++j) {
                int temp = dp[j];
                if (c1 == text2[j - 1]) dp[j] = prev + 1;
                else dp[j] = max(dp[j], dp[j - 1]);
                prev = temp;
            }
        }
        return dp[n];
    }
};''',
      'python': r'''class Solution:
    def longestCommonSubsequence(self, text1: str, text2: str) -> int:
        if len(text1) < len(text2):
            text1, text2 = text2, text1
        n = len(text2)
        dp = [0] * (n + 1)
        for c1 in text1:
            prev = 0
            for j in range(1, n + 1):
                temp = dp[j]
                if c1 == text2[j - 1]:
                    dp[j] = prev + 1
                else:
                    dp[j] = max(dp[j], dp[j - 1])
                prev = temp
        return dp[n]''',
      'java': r'''class Solution {
    public int longestCommonSubsequence(String text1, String text2) {
        if (text1.length() < text2.length()) {
            String t = text1;
            text1 = text2;
            text2 = t;
        }
        int n = text2.length();
        int[] dp = new int[n + 1];
        for (int i = 0; i < text1.length(); i++) {
            int prev = 0;
            for (int j = 1; j <= n; j++) {
                int temp = dp[j];
                if (text1.charAt(i) == text2.charAt(j - 1)) {
                    dp[j] = prev + 1;
                } else {
                    dp[j] = Math.max(dp[j], dp[j - 1]);
                }
                prev = temp;
            }
        }
        return dp[n];
    }
}''',
      'javascript': r'''/**
 * @param {string} text1
 * @param {string} text2
 * @return {number}
 */
var longestCommonSubsequence = function(text1, text2) {
    if (text1.length < text2.length) {
        [text1, text2] = [text2, text1];
    }
    const n = text2.length;
    const dp = new Array(n + 1).fill(0);
    for (const c1 of text1) {
        let prev = 0;
        for (let j = 1; j <= n; j++) {
            const temp = dp[j];
            if (c1 === text2[j - 1]) {
                dp[j] = prev + 1;
            } else {
                dp[j] = Math.max(dp[j], dp[j - 1]);
            }
            prev = temp;
        }
    }
    return dp[n];
};''',
      'go': r'''func longestCommonSubsequence(text1 string, text2 string) int {
    if len(text1) < len(text2) {
        text1, text2 = text2, text1
    }
    n := len(text2)
    dp := make([]int, n+1)
    for i := 0; i < len(text1); i++ {
        prev := 0
        for j := 1; j <= n; j++ {
            temp := dp[j]
            if text1[i] == text2[j-1] {
                dp[j] = prev + 1
            } else if dp[j-1] > dp[j] {
                dp[j] = dp[j-1]
            }
            prev = temp
        }
    }
    return dp[n]
}''',
      'php': r'''class Solution {
    /**
     * @param String $text1
     * @param String $text2
     * @return Integer
     */
    function longestCommonSubsequence($text1, $text2) {
        if (strlen($text1) < strlen($text2)) {
            [$text1, $text2] = [$text2, $text1];
        }
        $n = strlen($text2);
        $dp = array_fill(0, $n + 1, 0);
        for ($i = 0; $i < strlen($text1); $i++) {
            $prev = 0;
            for ($j = 1; $j <= $n; $j++) {
                $temp = $dp[$j];
                if ($text1[$i] === $text2[$j - 1]) {
                    $dp[$j] = $prev + 1;
                } else {
                    $dp[$j] = max($dp[$j], $dp[$j - 1]);
                }
                $prev = $temp;
            }
        }
        return $dp[$n];
    }
}''',
      'typescript': r'''function longestCommonSubsequence(text1: string, text2: string): number {
    if (text1.length < text2.length) {
        [text1, text2] = [text2, text1];
    }
    const n = text2.length;
    const dp: number[] = new Array(n + 1).fill(0);
    for (const c1 of text1) {
        let prev = 0;
        for (let j = 1; j <= n; j++) {
            const temp = dp[j];
            if (c1 === text2[j - 1]) {
                dp[j] = prev + 1;
            } else {
                dp[j] = Math.max(dp[j], dp[j - 1]);
            }
            prev = temp;
        }
    }
    return dp[n];
}''',
      'ruby': r'''# @param {String} text1
# @param {String} text2
# @return {Integer}
def longest_common_subsequence(text1, text2)
  text1, text2 = text2, text1 if text1.length < text2.length
  n = text2.length
  dp = Array.new(n + 1, 0)
  text1.each_char do |c1|
    prev = 0
    (1..n).each do |j|
      temp = dp[j]
      if c1 == text2[j - 1]
        dp[j] = prev + 1
      else
        dp[j] = [dp[j], dp[j - 1]].max
      end
      prev = temp
    end
  end
  dp[n]
end''',
      'rust': r'''impl Solution {
    pub fn longest_common_subsequence(text1: String, text2: String) -> i32 {
        let (a, b) = if text1.len() >= text2.len() {
            (text1.as_bytes(), text2.as_bytes())
        } else {
            (text2.as_bytes(), text1.as_bytes())
        };
        let n = b.len();
        let mut dp = vec![0i32; n + 1];
        for &c1 in a {
            let mut prev = 0;
            for j in 1..=n {
                let temp = dp[j];
                if c1 == b[j - 1] {
                    dp[j] = prev + 1;
                } else {
                    dp[j] = dp[j].max(dp[j - 1]);
                }
                prev = temp;
            }
        }
        dp[n]
    }
}''',
      'kotlin': r'''class Solution {
    fun longestCommonSubsequence(text1: String, text2: String): Int {
        val (a, b) = if (text1.length >= text2.length) text1 to text2 else text2 to text1
        val n = b.length
        val dp = IntArray(n + 1)
        for (c1 in a) {
            var prev = 0
            for (j in 1..n) {
                val temp = dp[j]
                dp[j] = if (c1 == b[j - 1]) {
                    prev + 1
                } else {
                    maxOf(dp[j], dp[j - 1])
                }
                prev = temp
            }
        }
        return dp[n]
    }
}''',
      'swift': r'''class Solution {
    func longestCommonSubsequence(_ text1: String, _ text2: String) -> Int {
        let a = Array(text1)
        let b = Array(text2)
        let (longer, shorter) = a.count >= b.count ? (a, b) : (b, a)
        let n = shorter.count
        var dp = [Int](repeating: 0, count: n + 1)
        for c1 in longer {
            var prev = 0
            for j in 1...n {
                let temp = dp[j]
                if c1 == shorter[j - 1] {
                    dp[j] = prev + 1
                } else {
                    dp[j] = max(dp[j], dp[j - 1])
                }
                prev = temp
            }
        }
        return dp[n]
    }
}''',
    },
  ),
];
