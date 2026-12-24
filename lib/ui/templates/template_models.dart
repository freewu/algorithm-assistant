import '../demos/algorithm_info.dart';
import 'template_extra_models.dart';
import 'template_model.dart';

export 'template_model.dart';

/// 原 9 个核心算法模板。
final List<CodeTemplate> _baseCodeTemplates = <CodeTemplate>[
  CodeTemplate(
    id: 'bubble-sort',
    title: '冒泡排序',
    english: 'Bubble Sort',
    summary: '相邻比较与交换，带提前结束优化；平均 O(n²)、空间 O(1)。',
    category: DemoCategory.sort,
    demoId: 'bubble-sort',
    codes: const <String, String>{
      'cpp': r'''#include <vector>
using namespace std;

void bubbleSort(vector<int>& a) {
    int n = (int)a.size();
    for (int i = 0; i < n - 1; ++i) {
        bool swapped = false;
        for (int j = 0; j < n - 1 - i; ++j) {
            if (a[j] > a[j + 1]) {
                swap(a[j], a[j + 1]);
                swapped = true;
            }
        }
        if (!swapped) break;
    }
}''',
      'python': r'''def bubble_sort(a):
    n = len(a)
    for i in range(n - 1):
        swapped = False
        for j in range(n - 1 - i):
            if a[j] > a[j + 1]:
                a[j], a[j + 1] = a[j + 1], a[j]
                swapped = True
        if not swapped:
            break
    return a''',
      'java': r'''public static void bubbleSort(int[] a) {
    int n = a.length;
    for (int i = 0; i < n - 1; i++) {
        boolean swapped = false;
        for (int j = 0; j < n - 1 - i; j++) {
            if (a[j] > a[j + 1]) {
                int t = a[j];
                a[j] = a[j + 1];
                a[j + 1] = t;
                swapped = true;
            }
        }
        if (!swapped) break;
    }
}''',
      'javascript': r'''function bubbleSort(a) {
  const n = a.length;
  for (let i = 0; i < n - 1; i++) {
    let swapped = false;
    for (let j = 0; j < n - 1 - i; j++) {
      if (a[j] > a[j + 1]) {
        [a[j], a[j + 1]] = [a[j + 1], a[j]];
        swapped = true;
      }
    }
    if (!swapped) break;
  }
  return a;
}''',
      'go': r'''package main

func bubbleSort(a []int) {
    n := len(a)
    for i := 0; i < n-1; i++ {
        swapped := false
        for j := 0; j < n-1-i; j++ {
            if a[j] > a[j+1] {
                a[j], a[j+1] = a[j+1], a[j]
                swapped = true
            }
        }
        if !swapped {
            break
        }
    }
}''',
      'php': r'''<?php
function bubbleSort(array &$a): void {
    $n = count($a);
    for ($i = 0; $i < $n - 1; $i++) {
        $swapped = false;
        for ($j = 0; $j < $n - 1 - $i; $j++) {
            if ($a[$j] > $a[$j + 1]) {
                [$a[$j], $a[$j + 1]] = [$a[$j + 1], $a[$j]];
                $swapped = true;
            }
        }
        if (!$swapped) break;
    }
}''',
      'typescript': r'''function bubbleSort(a: number[]): number[] {
  const n = a.length;
  for (let i = 0; i < n - 1; i++) {
    let swapped = false;
    for (let j = 0; j < n - 1 - i; j++) {
      if (a[j] > a[j + 1]) {
        [a[j], a[j + 1]] = [a[j + 1], a[j]];
        swapped = true;
      }
    }
    if (!swapped) break;
  }
  return a;
}''',
      'ruby': r'''def bubble_sort(a)
  n = a.length
  (0...n - 1).each do |i|
    swapped = false
    (0...n - 1 - i).each do |j|
      if a[j] > a[j + 1]
        a[j], a[j + 1] = a[j + 1], a[j]
        swapped = true
      end
    end
    break unless swapped
  end
  a
end''',
      'rust': r'''fn bubble_sort(a: &mut Vec<i32>) {
    let n = a.len();
    for i in 0..n.saturating_sub(1) {
        let mut swapped = false;
        for j in 0..n - 1 - i {
            if a[j] > a[j + 1] {
                a.swap(j, j + 1);
                swapped = true;
            }
        }
        if !swapped {
            break;
        }
    }
}''',
      'kotlin': r'''fun bubbleSort(a: IntArray) {
    val n = a.size
    for (i in 0 until n - 1) {
        var swapped = false
        for (j in 0 until n - 1 - i) {
            if (a[j] > a[j + 1]) {
                val t = a[j]
                a[j] = a[j + 1]
                a[j + 1] = t
                swapped = true
            }
        }
        if (!swapped) break
    }
}''',
      'swift': r'''func bubbleSort(_ a: inout [Int]) {
    let n = a.count
    for i in 0..<max(0, n - 1) {
        var swapped = false
        for j in 0..<max(0, n - 1 - i) {
            if a[j] > a[j + 1] {
                a.swapAt(j, j + 1)
                swapped = true
            }
        }
        if !swapped { break }
    }
}''',
    },
  ),
  CodeTemplate(
    id: 'quick-sort',
    title: '快速排序',
    english: 'Quick Sort',
    summary: 'Lomuto 分区 + 递归，平均 O(n log n)，原地排序。',
    category: DemoCategory.sort,
    demoId: 'quick-sort',
    codes: const <String, String>{
      'cpp': r'''#include <vector>
using namespace std;

int partition(vector<int>& a, int lo, int hi) {
    int pivot = a[hi], i = lo;
    for (int j = lo; j < hi; ++j) {
        if (a[j] < pivot) swap(a[i++], a[j]);
    }
    swap(a[i], a[hi]);
    return i;
}

void quickSort(vector<int>& a, int lo, int hi) {
    if (lo >= hi) return;
    int p = partition(a, lo, hi);
    quickSort(a, lo, p - 1);
    quickSort(a, p + 1, hi);
}''',
      'python': r'''def quick_sort(a, lo=0, hi=None):
    if hi is None:
        hi = len(a) - 1
    if lo >= hi:
        return
    pivot = a[hi]
    i = lo
    for j in range(lo, hi):
        if a[j] < pivot:
            a[i], a[j] = a[j], a[i]
            i += 1
    a[i], a[hi] = a[hi], a[i]
    quick_sort(a, lo, i - 1)
    quick_sort(a, i + 1, hi)''',
      'java': r'''public static void quickSort(int[] a, int lo, int hi) {
    if (lo >= hi) return;
    int pivot = a[hi], i = lo;
    for (int j = lo; j < hi; j++) {
        if (a[j] < pivot) {
            int t = a[i]; a[i] = a[j]; a[j] = t;
            i++;
        }
    }
    int t = a[i]; a[i] = a[hi]; a[hi] = t;
    quickSort(a, lo, i - 1);
    quickSort(a, i + 1, hi);
}''',
      'javascript': r'''function quickSort(a, lo = 0, hi = a.length - 1) {
  if (lo >= hi) return a;
  const pivot = a[hi];
  let i = lo;
  for (let j = lo; j < hi; j++) {
    if (a[j] < pivot) {
      [a[i], a[j]] = [a[j], a[i]];
      i++;
    }
  }
  [a[i], a[hi]] = [a[hi], a[i]];
  quickSort(a, lo, i - 1);
  quickSort(a, i + 1, hi);
  return a;
}''',
      'go': r'''package main

func partition(a []int, lo, hi int) int {
    pivot := a[hi]
    i := lo
    for j := lo; j < hi; j++ {
        if a[j] < pivot {
            a[i], a[j] = a[j], a[i]
            i++
        }
    }
    a[i], a[hi] = a[hi], a[i]
    return i
}

func quickSort(a []int, lo, hi int) {
    if lo >= hi {
        return
    }
    p := partition(a, lo, hi)
    quickSort(a, lo, p-1)
    quickSort(a, p+1, hi)
}''',
      'php': r'''<?php
function quickSort(array &$a, int $lo, int $hi): void {
    if ($lo >= $hi) return;
    $pivot = $a[$hi];
    $i = $lo;
    for ($j = $lo; $j < $hi; $j++) {
        if ($a[$j] < $pivot) {
            [$a[$i], $a[$j]] = [$a[$j], $a[$i]];
            $i++;
        }
    }
    [$a[$i], $a[$hi]] = [$a[$hi], $a[$i]];
    quickSort($a, $lo, $i - 1);
    quickSort($a, $i + 1, $hi);
}''',
      'typescript': r'''function quickSort(a: number[], lo = 0, hi = a.length - 1): number[] {
  if (lo >= hi) return a;
  const pivot = a[hi];
  let i = lo;
  for (let j = lo; j < hi; j++) {
    if (a[j] < pivot) {
      [a[i], a[j]] = [a[j], a[i]];
      i++;
    }
  }
  [a[i], a[hi]] = [a[hi], a[i]];
  quickSort(a, lo, i - 1);
  quickSort(a, i + 1, hi);
  return a;
}''',
      'ruby': r'''def quick_sort(a, lo = 0, hi = a.length - 1)
  return a if lo >= hi
  pivot = a[hi]
  i = lo
  (lo...hi).each do |j|
    if a[j] < pivot
      a[i], a[j] = a[j], a[i]
      i += 1
    end
  end
  a[i], a[hi] = a[hi], a[i]
  quick_sort(a, lo, i - 1)
  quick_sort(a, i + 1, hi)
  a
end''',
      'rust': r'''fn partition(a: &mut [i32], lo: usize, hi: usize) -> usize {
    let pivot = a[hi];
    let mut i = lo;
    for j in lo..hi {
        if a[j] < pivot {
            a.swap(i, j);
            i += 1;
        }
    }
    a.swap(i, hi);
    i
}

fn quick_sort(a: &mut [i32], lo: usize, hi: usize) {
    if lo >= hi {
        return;
    }
    let p = partition(a, lo, hi);
    if p > lo {
        quick_sort(a, lo, p - 1);
    }
    if p < hi {
        quick_sort(a, p + 1, hi);
    }
}''',
      'kotlin':
          r'''fun quickSort(a: IntArray, lo: Int = 0, hi: Int = a.lastIndex) {
    if (lo >= hi) return
    val pivot = a[hi]
    var i = lo
    for (j in lo until hi) {
        if (a[j] < pivot) {
            val t = a[i]
            a[i] = a[j]
            a[j] = t
            i++
        }
    }
    val t = a[i]
    a[i] = a[hi]
    a[hi] = t
    quickSort(a, lo, i - 1)
    quickSort(a, i + 1, hi)
}''',
      'swift': r'''func quickSort(_ a: inout [Int], _ lo: Int = 0, _ hi: Int? = nil) {
    let hi = hi ?? a.count - 1
    guard lo < hi else { return }
    let pivot = a[hi]
    var i = lo
    for j in lo..<hi {
        if a[j] < pivot {
            a.swapAt(i, j)
            i += 1
        }
    }
    a.swapAt(i, hi)
    if i > lo { quickSort(&a, lo, i - 1) }
    if i < hi { quickSort(&a, i + 1, hi) }
}''',
    },
  ),
  CodeTemplate(
    id: 'merge-sort',
    title: '归并排序',
    english: 'Merge Sort',
    summary: '分治拆分再合并，稳定 O(n log n)，需要 O(n) 辅助空间。',
    category: DemoCategory.sort,
    demoId: 'merge-sort',
    codes: const <String, String>{
      'cpp': r'''#include <vector>
using namespace std;

void mergeSort(vector<int>& a, vector<int>& tmp, int lo, int hi) {
    if (hi - lo <= 1) return;
    int mid = lo + (hi - lo) / 2;
    mergeSort(a, tmp, lo, mid);
    mergeSort(a, tmp, mid, hi);
    int i = lo, j = mid, k = lo;
    while (i < mid && j < hi)
        tmp[k++] = a[i] <= a[j] ? a[i++] : a[j++];
    while (i < mid) tmp[k++] = a[i++];
    while (j < hi) tmp[k++] = a[j++];
    for (int x = lo; x < hi; ++x) a[x] = tmp[x];
}''',
      'python': r'''def merge_sort(a):
    if len(a) <= 1:
        return a
    mid = len(a) // 2
    left = merge_sort(a[:mid])
    right = merge_sort(a[mid:])
    res, i, j = [], 0, 0
    while i < len(left) and j < len(right):
        if left[i] <= right[j]:
            res.append(left[i])
            i += 1
        else:
            res.append(right[j])
            j += 1
    res.extend(left[i:])
    res.extend(right[j:])
    return res''',
      'java':
          r'''public static void mergeSort(int[] a, int[] tmp, int lo, int hi) {
    if (hi - lo <= 1) return;
    int mid = (lo + hi) >>> 1;
    mergeSort(a, tmp, lo, mid);
    mergeSort(a, tmp, mid, hi);
    int i = lo, j = mid, k = lo;
    while (i < mid && j < hi)
        tmp[k++] = a[i] <= a[j] ? a[i++] : a[j++];
    while (i < mid) tmp[k++] = a[i++];
    while (j < hi) tmp[k++] = a[j++];
    for (int x = lo; x < hi; x++) a[x] = tmp[x];
}''',
      'javascript': r'''function mergeSort(a) {
  if (a.length <= 1) return a;
  const mid = Math.floor(a.length / 2);
  const left = mergeSort(a.slice(0, mid));
  const right = mergeSort(a.slice(mid));
  const res = [];
  let i = 0, j = 0;
  while (i < left.length && j < right.length) {
    if (left[i] <= right[j]) res.push(left[i++]);
    else res.push(right[j++]);
  }
  return res.concat(left.slice(i), right.slice(j));
}''',
      'go': r'''package main

func mergeSort(a []int, tmp []int, lo, hi int) {
    if hi-lo <= 1 {
        return
    }
    mid := lo + (hi-lo)/2
    mergeSort(a, tmp, lo, mid)
    mergeSort(a, tmp, mid, hi)
    i, j, k := lo, mid, lo
    for i < mid && j < hi {
        if a[i] <= a[j] {
            tmp[k] = a[i]
            i++
        } else {
            tmp[k] = a[j]
            j++
        }
        k++
    }
    for i < mid {
        tmp[k] = a[i]
        i++
        k++
    }
    for j < hi {
        tmp[k] = a[j]
        j++
        k++
    }
    for x := lo; x < hi; x++ {
        a[x] = tmp[x]
    }
}''',
      'php': r'''<?php
function mergeSort(array &$a, array &$tmp, int $lo, int $hi): void {
    if ($hi - $lo <= 1) return;
    $mid = $lo + intdiv($hi - $lo, 2);
    mergeSort($a, $tmp, $lo, $mid);
    mergeSort($a, $tmp, $mid, $hi);
    $i = $lo;
    $j = $mid;
    $k = $lo;
    while ($i < $mid && $j < $hi) {
        $tmp[$k++] = $a[$i] <= $a[$j] ? $a[$i++] : $a[$j++];
    }
    while ($i < $mid) $tmp[$k++] = $a[$i++];
    while ($j < $hi) $tmp[$k++] = $a[$j++];
    for ($x = $lo; $x < $hi; $x++) $a[$x] = $tmp[$x];
}''',
      'typescript': r'''function mergeSort(a: number[]): number[] {
  if (a.length <= 1) return a;
  const mid = Math.floor(a.length / 2);
  const left = mergeSort(a.slice(0, mid));
  const right = mergeSort(a.slice(mid));
  const res: number[] = [];
  let i = 0;
  let j = 0;
  while (i < left.length && j < right.length) {
    if (left[i] <= right[j]) res.push(left[i++]);
    else res.push(right[j++]);
  }
  return res.concat(left.slice(i), right.slice(j));
}''',
      'ruby': r'''def merge_sort(a)
  return a if a.length <= 1
  mid = a.length / 2
  left = merge_sort(a[0...mid])
  right = merge_sort(a[mid..])
  res = []
  i = 0
  j = 0
  while i < left.length && j < right.length
    if left[i] <= right[j]
      res << left[i]
      i += 1
    else
      res << right[j]
      j += 1
    end
  end
  res + left[i..] + right[j..]
end''',
      'rust': r'''fn merge_sort(a: &[i32]) -> Vec<i32> {
    if a.len() <= 1 {
        return a.to_vec();
    }
    let mid = a.len() / 2;
    let left = merge_sort(&a[..mid]);
    let right = merge_sort(&a[mid..]);
    let mut res = Vec::with_capacity(a.len());
    let (mut i, mut j) = (0, 0);
    while i < left.len() && j < right.len() {
        if left[i] <= right[j] {
            res.push(left[i]);
            i += 1;
        } else {
            res.push(right[j]);
            j += 1;
        }
    }
    res.extend_from_slice(&left[i..]);
    res.extend_from_slice(&right[j..]);
    res
}''',
      'kotlin':
          r'''fun mergeSort(a: IntArray, tmp: IntArray, lo: Int, hi: Int) {
    if (hi - lo <= 1) return
    val mid = lo + (hi - lo) / 2
    mergeSort(a, tmp, lo, mid)
    mergeSort(a, tmp, mid, hi)
    var i = lo
    var j = mid
    var k = lo
    while (i < mid && j < hi) {
        tmp[k++] = if (a[i] <= a[j]) a[i++] else a[j++]
    }
    while (i < mid) tmp[k++] = a[i++]
    while (j < hi) tmp[k++] = a[j++]
    for (x in lo until hi) a[x] = tmp[x]
}''',
      'swift': r'''func mergeSort(_ a: [Int]) -> [Int] {
    guard a.count > 1 else { return a }
    let mid = a.count / 2
    let left = mergeSort(Array(a[..<mid]))
    let right = mergeSort(Array(a[mid...]))
    var res: [Int] = []
    var i = 0
    var j = 0
    while i < left.count && j < right.count {
        if left[i] <= right[j] {
            res.append(left[i])
            i += 1
        } else {
            res.append(right[j])
            j += 1
        }
    }
    res.append(contentsOf: left[i...])
    res.append(contentsOf: right[j...])
    return res
}''',
    },
  ),
  CodeTemplate(
    id: 'binary-search',
    title: '二分查找',
    english: 'Binary Search',
    summary: '在有序数组中每次折半缩小区间，时间复杂度 O(log n)。',
    category: DemoCategory.search,
    demoId: 'binary-search',
    codes: const <String, String>{
      'cpp': r'''#include <vector>
using namespace std;

int binarySearch(const vector<int>& a, int target) {
    int lo = 0, hi = (int)a.size() - 1;
    while (lo <= hi) {
        int mid = lo + (hi - lo) / 2;
        if (a[mid] == target) return mid;
        if (a[mid] < target) lo = mid + 1;
        else hi = mid - 1;
    }
    return -1;
}''',
      'python': r'''def binary_search(a, target):
    lo, hi = 0, len(a) - 1
    while lo <= hi:
        mid = (lo + hi) // 2
        if a[mid] == target:
            return mid
        if a[mid] < target:
            lo = mid + 1
        else:
            hi = mid - 1
    return -1''',
      'java': r'''public static int binarySearch(int[] a, int target) {
    int lo = 0, hi = a.length - 1;
    while (lo <= hi) {
        int mid = lo + (hi - lo) / 2;
        if (a[mid] == target) return mid;
        if (a[mid] < target) lo = mid + 1;
        else hi = mid - 1;
    }
    return -1;
}''',
      'javascript': r'''function binarySearch(a, target) {
  let lo = 0, hi = a.length - 1;
  while (lo <= hi) {
    const mid = Math.floor((lo + hi) / 2);
    if (a[mid] === target) return mid;
    if (a[mid] < target) lo = mid + 1;
    else hi = mid - 1;
  }
  return -1;
}''',
      'go': r'''package main

func binarySearch(a []int, target int) int {
    lo, hi := 0, len(a)-1
    for lo <= hi {
        mid := lo + (hi-lo)/2
        if a[mid] == target {
            return mid
        }
        if a[mid] < target {
            lo = mid + 1
        } else {
            hi = mid - 1
        }
    }
    return -1
}''',
      'php': r'''<?php
function binarySearch(array $a, int $target): int {
    $lo = 0;
    $hi = count($a) - 1;
    while ($lo <= $hi) {
        $mid = intdiv($lo + $hi, 2);
        if ($a[$mid] === $target) return $mid;
        if ($a[$mid] < $target) $lo = $mid + 1;
        else $hi = $mid - 1;
    }
    return -1;
}''',
      'typescript':
          r'''function binarySearch(a: number[], target: number): number {
  let lo = 0;
  let hi = a.length - 1;
  while (lo <= hi) {
    const mid = Math.floor((lo + hi) / 2);
    if (a[mid] === target) return mid;
    if (a[mid] < target) lo = mid + 1;
    else hi = mid - 1;
  }
  return -1;
}''',
      'ruby': r'''def binary_search(a, target)
  lo = 0
  hi = a.length - 1
  while lo <= hi
    mid = (lo + hi) / 2
    return mid if a[mid] == target
    if a[mid] < target
      lo = mid + 1
    else
      hi = mid - 1
    end
  end
  -1
end''',
      'rust': r'''fn binary_search(a: &[i32], target: i32) -> isize {
    let (mut lo, mut hi) = (0isize, a.len() as isize - 1);
    while lo <= hi {
        let mid = lo + (hi - lo) / 2;
        let v = a[mid as usize];
        if v == target {
            return mid;
        }
        if v < target {
            lo = mid + 1;
        } else {
            hi = mid - 1;
        }
    }
    -1
}''',
      'kotlin': r'''fun binarySearch(a: IntArray, target: Int): Int {
    var lo = 0
    var hi = a.size - 1
    while (lo <= hi) {
        val mid = lo + (hi - lo) / 2
        if (a[mid] == target) return mid
        if (a[mid] < target) lo = mid + 1 else hi = mid - 1
    }
    return -1
}''',
      'swift': r'''func binarySearch(_ a: [Int], _ target: Int) -> Int {
    var lo = 0
    var hi = a.count - 1
    while lo <= hi {
        let mid = lo + (hi - lo) / 2
        if a[mid] == target { return mid }
        if a[mid] < target { lo = mid + 1 }
        else { hi = mid - 1 }
    }
    return -1
}''',
    },
  ),
  CodeTemplate(
    id: 'bfs-grid',
    title: 'BFS 网格最短路',
    english: 'BFS on Grid',
    summary: '用队列按层扩展，1 表示墙、0 表示通路，返回从起点到终点的最少步数。',
    category: DemoCategory.graph,
    demoId: 'bfs',
    codes: const <String, String>{
      'cpp': r'''#include <queue>
#include <vector>
using namespace std;

int bfsShortestPath(vector<vector<int>>& grid, int sr, int sc, int er, int ec) {
    int rows = (int)grid.size(), cols = (int)grid[0].size();
    if (grid[sr][sc] == 1 || grid[er][ec] == 1) return -1;
    vector<vector<int>> dist(rows, vector<int>(cols, -1));
    queue<pair<int, int>> q;
    q.push({sr, sc});
    dist[sr][sc] = 0;
    int dr[4] = {-1, 0, 1, 0}, dc[4] = {0, 1, 0, -1};
    while (!q.empty()) {
        auto [r, c] = q.front(); q.pop();
        if (r == er && c == ec) return dist[r][c];
        for (int d = 0; d < 4; ++d) {
            int nr = r + dr[d], nc = c + dc[d];
            if (nr < 0 || nr >= rows || nc < 0 || nc >= cols) continue;
            if (grid[nr][nc] == 1 || dist[nr][nc] != -1) continue;
            dist[nr][nc] = dist[r][c] + 1;
            q.push({nr, nc});
        }
    }
    return -1;
}''',
      'python': r'''from collections import deque

def bfs_shortest_path(grid, start, end):
    rows, cols = len(grid), len(grid[0])
    sr, sc = start
    er, ec = end
    if grid[sr][sc] == 1 or grid[er][ec] == 1:
        return -1
    dist = [[-1] * cols for _ in range(rows)]
    dist[sr][sc] = 0
    q = deque([(sr, sc)])
    dirs = [(-1, 0), (0, 1), (1, 0), (0, -1)]
    while q:
        r, c = q.popleft()
        if (r, c) == (er, ec):
            return dist[r][c]
        for dr, dc in dirs:
            nr, nc = r + dr, c + dc
            if not (0 <= nr < rows and 0 <= nc < cols):
                continue
            if grid[nr][nc] == 1 or dist[nr][nc] != -1:
                continue
            dist[nr][nc] = dist[r][c] + 1
            q.append((nr, nc))
    return -1''',
      'java': r'''import java.util.ArrayDeque;
import java.util.Arrays;
import java.util.Queue;

public static int bfsShortestPath(int[][] grid, int sr, int sc, int er, int ec) {
    int rows = grid.length, cols = grid[0].length;
    if (grid[sr][sc] == 1 || grid[er][ec] == 1) return -1;
    int[][] dist = new int[rows][cols];
    for (int[] row : dist) Arrays.fill(row, -1);
    Queue<int[]> q = new ArrayDeque<>();
    dist[sr][sc] = 0;
    q.offer(new int[]{sr, sc});
    int[] dr = {-1, 0, 1, 0}, dc = {0, 1, 0, -1};
    while (!q.isEmpty()) {
        int[] cur = q.poll();
        int r = cur[0], c = cur[1];
        if (r == er && c == ec) return dist[r][c];
        for (int d = 0; d < 4; d++) {
            int nr = r + dr[d], nc = c + dc[d];
            if (nr < 0 || nr >= rows || nc < 0 || nc >= cols) continue;
            if (grid[nr][nc] == 1 || dist[nr][nc] != -1) continue;
            dist[nr][nc] = dist[r][c] + 1;
            q.offer(new int[]{nr, nc});
        }
    }
    return -1;
}''',
      'javascript': r'''function bfsShortestPath(grid, start, end) {
  const rows = grid.length, cols = grid[0].length;
  const [sr, sc] = start;
  const [er, ec] = end;
  if (grid[sr][sc] === 1 || grid[er][ec] === 1) return -1;
  const dist = Array.from({ length: rows }, () => Array(cols).fill(-1));
  const queue = [[sr, sc]];
  dist[sr][sc] = 0;
  const dirs = [[-1, 0], [0, 1], [1, 0], [0, -1]];
  for (let head = 0; head < queue.length; head++) {
    const [r, c] = queue[head];
    if (r === er && c === ec) return dist[r][c];
    for (const [dr, dc] of dirs) {
      const nr = r + dr, nc = c + dc;
      if (nr < 0 || nr >= rows || nc < 0 || nc >= cols) continue;
      if (grid[nr][nc] === 1 || dist[nr][nc] !== -1) continue;
      dist[nr][nc] = dist[r][c] + 1;
      queue.push([nr, nc]);
    }
  }
  return -1;
}''',
      'go': r'''package main

func bfsShortestPath(grid [][]int, sr, sc, er, ec int) int {
    rows, cols := len(grid), len(grid[0])
    if grid[sr][sc] == 1 || grid[er][ec] == 1 {
        return -1
    }
    dist := make([][]int, rows)
    for i := range dist {
        dist[i] = make([]int, cols)
        for j := range dist[i] {
            dist[i][j] = -1
        }
    }
    type point struct{ r, c int }
    dist[sr][sc] = 0
    q := []point{{sr, sc}}
    dr := []int{-1, 0, 1, 0}
    dc := []int{0, 1, 0, -1}
    for len(q) > 0 {
        cur := q[0]
        q = q[1:]
        if cur.r == er && cur.c == ec {
            return dist[cur.r][cur.c]
        }
        for d := 0; d < 4; d++ {
            nr, nc := cur.r+dr[d], cur.c+dc[d]
            if nr < 0 || nr >= rows || nc < 0 || nc >= cols {
                continue
            }
            if grid[nr][nc] == 1 || dist[nr][nc] != -1 {
                continue
            }
            dist[nr][nc] = dist[cur.r][cur.c] + 1
            q = append(q, point{nr, nc})
        }
    }
    return -1
}''',
      'php': r'''<?php
function bfsShortestPath(array $grid, int $sr, int $sc, int $er, int $ec): int {
    $rows = count($grid);
    $cols = count($grid[0]);
    if ($grid[$sr][$sc] === 1 || $grid[$er][$ec] === 1) return -1;
    $dist = array_fill(0, $rows, array_fill(0, $cols, -1));
    $dist[$sr][$sc] = 0;
    $queue = [[$sr, $sc]];
    $dirs = [[-1, 0], [0, 1], [1, 0], [0, -1]];
    for ($head = 0; $head < count($queue); $head++) {
        [$r, $c] = $queue[$head];
        if ($r === $er && $c === $ec) return $dist[$r][$c];
        foreach ($dirs as [$dr, $dc]) {
            $nr = $r + $dr;
            $nc = $c + $dc;
            if ($nr < 0 || $nr >= $rows || $nc < 0 || $nc >= $cols) continue;
            if ($grid[$nr][$nc] === 1 || $dist[$nr][$nc] !== -1) continue;
            $dist[$nr][$nc] = $dist[$r][$c] + 1;
            $queue[] = [$nr, $nc];
        }
    }
    return -1;
}''',
      'typescript': r'''function bfsShortestPath(
  grid: number[][],
  start: [number, number],
  end: [number, number]
): number {
  const rows = grid.length;
  const cols = grid[0].length;
  const [sr, sc] = start;
  const [er, ec] = end;
  if (grid[sr][sc] === 1 || grid[er][ec] === 1) return -1;
  const dist = Array.from({ length: rows }, () => Array(cols).fill(-1));
  const queue: [number, number][] = [[sr, sc]];
  dist[sr][sc] = 0;
  const dirs: [number, number][] = [[-1, 0], [0, 1], [1, 0], [0, -1]];
  for (let head = 0; head < queue.length; head++) {
    const [r, c] = queue[head];
    if (r === er && c === ec) return dist[r][c];
    for (const [dr, dc] of dirs) {
      const nr = r + dr;
      const nc = c + dc;
      if (nr < 0 || nr >= rows || nc < 0 || nc >= cols) continue;
      if (grid[nr][nc] === 1 || dist[nr][nc] !== -1) continue;
      dist[nr][nc] = dist[r][c] + 1;
      queue.push([nr, nc]);
    }
  }
  return -1;
}''',
      'ruby': r'''def bfs_shortest_path(grid, start, finish)
  rows = grid.length
  cols = grid[0].length
  sr, sc = start
  er, ec = finish
  return -1 if grid[sr][sc] == 1 || grid[er][ec] == 1
  dist = Array.new(rows) { Array.new(cols, -1) }
  dist[sr][sc] = 0
  queue = [[sr, sc]]
  dirs = [[-1, 0], [0, 1], [1, 0], [0, -1]]
  head = 0
  while head < queue.length
    r, c = queue[head]
    head += 1
    return dist[r][c] if r == er && c == ec
    dirs.each do |dr, dc|
      nr = r + dr
      nc = c + dc
      next if nr < 0 || nr >= rows || nc < 0 || nc >= cols
      next if grid[nr][nc] == 1 || dist[nr][nc] != -1
      dist[nr][nc] = dist[r][c] + 1
      queue << [nr, nc]
    end
  end
  -1
end''',
      'rust': r'''use std::collections::VecDeque;

fn bfs_shortest_path(
    grid: &[Vec<i32>],
    start: (usize, usize),
    end: (usize, usize),
) -> i32 {
    let (rows, cols) = (grid.len(), grid[0].len());
    let (sr, sc) = start;
    let (er, ec) = end;
    if grid[sr][sc] == 1 || grid[er][ec] == 1 {
        return -1;
    }
    let mut dist = vec![vec![-1; cols]; rows];
    dist[sr][sc] = 0;
    let mut q = VecDeque::new();
    q.push_back((sr, sc));
    let dirs = [(-1i32, 0i32), (0, 1), (1, 0), (0, -1)];
    while let Some((r, c)) = q.pop_front() {
        if (r, c) == (er, ec) {
            return dist[r][c];
        }
        for (dr, dc) in dirs {
            let nr = r as i32 + dr;
            let nc = c as i32 + dc;
            if nr < 0 || nr >= rows as i32 || nc < 0 || nc >= cols as i32 {
                continue;
            }
            let (nr, nc) = (nr as usize, nc as usize);
            if grid[nr][nc] == 1 || dist[nr][nc] != -1 {
                continue;
            }
            dist[nr][nc] = dist[r][c] + 1;
            q.push_back((nr, nc));
        }
    }
    -1
}''',
      'kotlin': r'''import java.util.ArrayDeque

fun bfsShortestPath(
    grid: Array<IntArray>,
    start: Pair<Int, Int>,
    end: Pair<Int, Int>
): Int {
    val rows = grid.size
    val cols = grid[0].size
    val (sr, sc) = start
    val (er, ec) = end
    if (grid[sr][sc] == 1 || grid[er][ec] == 1) return -1
    val dist = Array(rows) { IntArray(cols) { -1 } }
    dist[sr][sc] = 0
    val q = ArrayDeque<Pair<Int, Int>>()
    q.add(start)
    val dirs = listOf(-1 to 0, 0 to 1, 1 to 0, 0 to -1)
    while (q.isNotEmpty()) {
        val (r, c) = q.removeFirst()
        if (r == er && c == ec) return dist[r][c]
        for ((dr, dc) in dirs) {
            val nr = r + dr
            val nc = c + dc
            if (nr < 0 || nr >= rows || nc < 0 || nc >= cols) continue
            if (grid[nr][nc] == 1 || dist[nr][nc] != -1) continue
            dist[nr][nc] = dist[r][c] + 1
            q.add(nr to nc)
        }
    }
    return -1
}''',
      'swift': r'''func bfsShortestPath(
    _ grid: [[Int]],
    _ start: (Int, Int),
    _ end: (Int, Int)
) -> Int {
    let rows = grid.count
    let cols = grid[0].count
    let (sr, sc) = start
    let (er, ec) = end
    if grid[sr][sc] == 1 || grid[er][ec] == 1 { return -1 }
    var dist = Array(
        repeating: Array(repeating: -1, count: cols),
        count: rows
    )
    dist[sr][sc] = 0
    var queue = [start]
    var head = 0
    let dirs = [(-1, 0), (0, 1), (1, 0), (0, -1)]
    while head < queue.count {
        let (r, c) = queue[head]
        head += 1
        if r == er && c == ec { return dist[r][c] }
        for (dr, dc) in dirs {
            let nr = r + dr
            let nc = c + dc
            if nr < 0 || nr >= rows || nc < 0 || nc >= cols { continue }
            if grid[nr][nc] == 1 || dist[nr][nc] != -1 { continue }
            dist[nr][nc] = dist[r][c] + 1
            queue.append((nr, nc))
        }
    }
    return -1
}''',
    },
  ),
  CodeTemplate(
    id: 'dijkstra',
    title: '迪杰斯特拉',
    english: 'Dijkstra',
    summary: '优先队列每次取出距离最小的节点并松弛邻居，求非负权图单源最短路。',
    category: DemoCategory.graph,
    demoId: 'dijkstra',
    codes: const <String, String>{
      'cpp': r'''#include <queue>
#include <vector>
using namespace std;
using PII = pair<int, int>;

vector<int> dijkstra(vector<vector<pair<int, int>>>& graph, int start) {
    int n = (int)graph.size();
    const int INF = 1e9;
    vector<int> dist(n, INF);
    priority_queue<PII, vector<PII>, greater<PII>> pq;
    dist[start] = 0;
    pq.push({0, start});
    while (!pq.empty()) {
        auto [d, u] = pq.top(); pq.pop();
        if (d > dist[u]) continue;
        for (auto [v, w] : graph[u]) {
            if (d + w < dist[v]) {
                dist[v] = d + w;
                pq.push({dist[v], v});
            }
        }
    }
    return dist;
}''',
      'python': r'''import heapq

def dijkstra(graph, start):
    n = len(graph)
    INF = float('inf')
    dist = [INF] * n
    dist[start] = 0
    pq = [(0, start)]
    while pq:
        d, u = heapq.heappop(pq)
        if d > dist[u]:
            continue
        for v, w in graph[u]:
            nd = d + w
            if nd < dist[v]:
                dist[v] = nd
                heapq.heappush(pq, (nd, v))
    return dist''',
      'java': r'''import java.util.Arrays;
import java.util.List;
import java.util.PriorityQueue;

public static int[] dijkstra(List<List<int[]>> graph, int start) {
    int n = graph.size();
    int[] dist = new int[n];
    Arrays.fill(dist, Integer.MAX_VALUE);
    dist[start] = 0;
    PriorityQueue<int[]> pq = new PriorityQueue<>((a, b) -> a[0] - b[0]);
    pq.offer(new int[]{0, start});
    while (!pq.isEmpty()) {
        int[] cur = pq.poll();
        int d = cur[0], u = cur[1];
        if (d > dist[u]) continue;
        for (int[] edge : graph.get(u)) {
            int v = edge[0], w = edge[1];
            if (d + w < dist[v]) {
                dist[v] = d + w;
                pq.offer(new int[]{dist[v], v});
            }
        }
    }
    return dist;
}''',
      'javascript': r'''function dijkstra(graph, start) {
  const n = graph.length;
  const INF = Infinity;
  const dist = Array(n).fill(INF);
  const used = Array(n).fill(false);
  dist[start] = 0;
  for (let iter = 0; iter < n; iter++) {
    let u = -1;
    for (let i = 0; i < n; i++) {
      if (!used[i] && (u === -1 || dist[i] < dist[u])) u = i;
    }
    if (u === -1 || dist[u] === INF) break;
    used[u] = true;
    for (const [v, w] of graph[u]) {
      if (dist[u] + w < dist[v]) dist[v] = dist[u] + w;
    }
  }
  return dist;
}''',
      'go': r'''package main

import "container/heap"

type edge struct{ to, weight int }
type item struct{ dist, node int }
type minHeap []item

func (h minHeap) Len() int           { return len(h) }
func (h minHeap) Less(i, j int) bool { return h[i].dist < h[j].dist }
func (h minHeap) Swap(i, j int)      { h[i], h[j] = h[j], h[i] }
func (h *minHeap) Push(x any)        { *h = append(*h, x.(item)) }
func (h *minHeap) Pop() any {
    old := *h
    n := len(old)
    it := old[n-1]
    *h = old[:n-1]
    return it
}

func dijkstra(graph [][]edge, start int) []int {
    const inf = int(1e9)
    dist := make([]int, len(graph))
    for i := range dist {
        dist[i] = inf
    }
    dist[start] = 0
    pq := &minHeap{{0, start}}
    heap.Init(pq)
    for pq.Len() > 0 {
        cur := heap.Pop(pq).(item)
        if cur.dist > dist[cur.node] {
            continue
        }
        for _, e := range graph[cur.node] {
            nd := cur.dist + e.weight
            if nd < dist[e.to] {
                dist[e.to] = nd
                heap.Push(pq, item{nd, e.to})
            }
        }
    }
    return dist
}''',
      'php': r'''<?php
function dijkstra(array $graph, int $start): array {
    $n = count($graph);
    $inf = PHP_INT_MAX;
    $dist = array_fill(0, $n, $inf);
    $used = array_fill(0, $n, false);
    $dist[$start] = 0;
    for ($iter = 0; $iter < $n; $iter++) {
        $u = -1;
        for ($i = 0; $i < $n; $i++) {
            if (!$used[$i] && ($u === -1 || $dist[$i] < $dist[$u])) {
                $u = $i;
            }
        }
        if ($u === -1 || $dist[$u] === $inf) break;
        $used[$u] = true;
        foreach ($graph[$u] as [$v, $w]) {
            if ($dist[$u] + $w < $dist[$v]) {
                $dist[$v] = $dist[$u] + $w;
            }
        }
    }
    return $dist;
}''',
      'typescript': r'''function dijkstra(graph: [number, number][][], start: number): number[] {
  const n = graph.length;
  const dist = Array(n).fill(Infinity);
  const used = Array(n).fill(false);
  dist[start] = 0;
  for (let iter = 0; iter < n; iter++) {
    let u = -1;
    for (let i = 0; i < n; i++) {
      if (!used[i] && (u === -1 || dist[i] < dist[u])) u = i;
    }
    if (u === -1 || dist[u] === Infinity) break;
    used[u] = true;
    for (const [v, w] of graph[u]) {
      if (dist[u] + w < dist[v]) dist[v] = dist[u] + w;
    }
  }
  return dist;
}''',
      'ruby': r'''def dijkstra(graph, start)
  n = graph.length
  inf = Float::INFINITY
  dist = Array.new(n, inf)
  used = Array.new(n, false)
  dist[start] = 0
  n.times do
    u = -1
    (0...n).each do |i|
      u = i if !used[i] && (u == -1 || dist[i] < dist[u])
    end
    break if u == -1 || dist[u] == inf
    used[u] = true
    graph[u].each do |v, w|
      nd = dist[u] + w
      dist[v] = nd if nd < dist[v]
    end
  end
  dist
end''',
      'rust': r'''use std::cmp::Reverse;
use std::collections::BinaryHeap;

fn dijkstra(graph: &[Vec<(usize, i32)>], start: usize) -> Vec<i32> {
    let n = graph.len();
    let inf = i32::MAX / 2;
    let mut dist = vec![inf; n];
    let mut pq = BinaryHeap::new();
    dist[start] = 0;
    pq.push(Reverse((0, start)));
    while let Some(Reverse((d, u))) = pq.pop() {
        if d > dist[u] {
            continue;
        }
        for &(v, w) in &graph[u] {
            let nd = d + w;
            if nd < dist[v] {
                dist[v] = nd;
                pq.push(Reverse((nd, v)));
            }
        }
    }
    dist
}''',
      'kotlin': r'''import java.util.PriorityQueue

fun dijkstra(graph: List<List<Pair<Int, Int>>>, start: Int): IntArray {
    val n = graph.size
    val dist = IntArray(n) { Int.MAX_VALUE }
    dist[start] = 0
    val pq = PriorityQueue<Pair<Int, Int>>(compareBy { it.first })
    pq.add(0 to start)
    while (pq.isNotEmpty()) {
        val (d, u) = pq.poll()
        if (d > dist[u]) continue
        for ((v, w) in graph[u]) {
            val nd = d + w
            if (nd < dist[v]) {
                dist[v] = nd
                pq.add(nd to v)
            }
        }
    }
    return dist
}''',
      'swift':
          r'''func dijkstra(_ graph: [[(Int, Int)]], _ start: Int) -> [Int] {
    let n = graph.count
    let inf = Int.max / 2
    var dist = Array(repeating: inf, count: n)
    var used = Array(repeating: false, count: n)
    dist[start] = 0
    for _ in 0..<n {
        var u = -1
        for i in 0..<n where !used[i] && (u == -1 || dist[i] < dist[u]) {
            u = i
        }
        if u == -1 || dist[u] == inf { break }
        used[u] = true
        for (v, w) in graph[u] {
            if dist[u] + w < dist[v] { dist[v] = dist[u] + w }
        }
    }
    return dist
}''',
    },
  ),
  CodeTemplate(
    id: 'knapsack',
    title: '0/1 背包',
    english: '0/1 Knapsack',
    summary: '二维 dp 逐格填写，dp[i][w] 表示前 i 件物品、容量 w 的最大价值。',
    category: DemoCategory.dp,
    demoId: 'knapsack',
    codes: const <String, String>{
      'cpp': r'''#include <vector>
#include <algorithm>
using namespace std;

int knapsack(const vector<int>& weight, const vector<int>& value, int W) {
    int n = (int)weight.size();
    vector<vector<int>> dp(n + 1, vector<int>(W + 1, 0));
    for (int i = 1; i <= n; ++i) {
        for (int w = 1; w <= W; ++w) {
            dp[i][w] = dp[i - 1][w];
            if (weight[i - 1] <= w) {
                dp[i][w] = max(dp[i][w],
                    dp[i - 1][w - weight[i - 1]] + value[i - 1]);
            }
        }
    }
    return dp[n][W];
}''',
      'python': r'''def knapsack(weights, values, W):
    n = len(weights)
    dp = [[0] * (W + 1) for _ in range(n + 1)]
    for i in range(1, n + 1):
        w, v = weights[i - 1], values[i - 1]
        for c in range(1, W + 1):
            dp[i][c] = dp[i - 1][c]
            if w <= c:
                dp[i][c] = max(dp[i][c], dp[i - 1][c - w] + v)
    return dp[n][W]''',
      'java': r'''public static int knapsack(int[] weight, int[] value, int W) {
    int n = weight.length;
    int[][] dp = new int[n + 1][W + 1];
    for (int i = 1; i <= n; i++) {
        for (int w = 1; w <= W; w++) {
            dp[i][w] = dp[i - 1][w];
            if (weight[i - 1] <= w) {
                dp[i][w] = Math.max(dp[i][w],
                        dp[i - 1][w - weight[i - 1]] + value[i - 1]);
            }
        }
    }
    return dp[n][W];
}''',
      'javascript': r'''function knapsack(weights, values, W) {
  const n = weights.length;
  const dp = Array.from({ length: n + 1 }, () => Array(W + 1).fill(0));
  for (let i = 1; i <= n; i++) {
    for (let w = 1; w <= W; w++) {
      dp[i][w] = dp[i - 1][w];
      if (weights[i - 1] <= w) {
        dp[i][w] = Math.max(
          dp[i][w],
          dp[i - 1][w - weights[i - 1]] + values[i - 1]
        );
      }
    }
  }
  return dp[n][W];
}''',
      'go': r'''package main

func knapsack(weights, values []int, capacity int) int {
    n := len(weights)
    dp := make([][]int, n+1)
    for i := range dp {
        dp[i] = make([]int, capacity+1)
    }
    for i := 1; i <= n; i++ {
        for w := 1; w <= capacity; w++ {
            dp[i][w] = dp[i-1][w]
            if weights[i-1] <= w {
                cand := dp[i-1][w-weights[i-1]] + values[i-1]
                if cand > dp[i][w] {
                    dp[i][w] = cand
                }
            }
        }
    }
    return dp[n][capacity]
}''',
      'php': r'''<?php
function knapsack(array $weights, array $values, int $capacity): int {
    $n = count($weights);
    $dp = array_fill(0, $n + 1, array_fill(0, $capacity + 1, 0));
    for ($i = 1; $i <= $n; $i++) {
        for ($w = 1; $w <= $capacity; $w++) {
            $dp[$i][$w] = $dp[$i - 1][$w];
            if ($weights[$i - 1] <= $w) {
                $cand = $dp[$i - 1][$w - $weights[$i - 1]] + $values[$i - 1];
                $dp[$i][$w] = max($dp[$i][$w], $cand);
            }
        }
    }
    return $dp[$n][$capacity];
}''',
      'typescript': r'''function knapsack(
  weights: number[],
  values: number[],
  capacity: number
): number {
  const n = weights.length;
  const dp = Array.from({ length: n + 1 }, () =>
    Array(capacity + 1).fill(0)
  );
  for (let i = 1; i <= n; i++) {
    for (let w = 1; w <= capacity; w++) {
      dp[i][w] = dp[i - 1][w];
      if (weights[i - 1] <= w) {
        dp[i][w] = Math.max(
          dp[i][w],
          dp[i - 1][w - weights[i - 1]] + values[i - 1]
        );
      }
    }
  }
  return dp[n][capacity];
}''',
      'ruby': r'''def knapsack(weights, values, capacity)
  n = weights.length
  dp = Array.new(n + 1) { Array.new(capacity + 1, 0) }
  (1..n).each do |i|
    (1..capacity).each do |w|
      dp[i][w] = dp[i - 1][w]
      if weights[i - 1] <= w
        cand = dp[i - 1][w - weights[i - 1]] + values[i - 1]
        dp[i][w] = [dp[i][w], cand].max
      end
    end
  end
  dp[n][capacity]
end''',
      'rust': r'''fn knapsack(weights: &[usize], values: &[i32], capacity: usize) -> i32 {
    let n = weights.len();
    let mut dp = vec![vec![0; capacity + 1]; n + 1];
    for i in 1..=n {
        for w in 1..=capacity {
            dp[i][w] = dp[i - 1][w];
            if weights[i - 1] <= w {
                dp[i][w] = dp[i][w]
                    .max(dp[i - 1][w - weights[i - 1]] + values[i - 1]);
            }
        }
    }
    dp[n][capacity]
}''',
      'kotlin': r'''fun knapsack(weights: IntArray, values: IntArray, capacity: Int): Int {
    val n = weights.size
    val dp = Array(n + 1) { IntArray(capacity + 1) }
    for (i in 1..n) {
        for (w in 1..capacity) {
            dp[i][w] = dp[i - 1][w]
            if (weights[i - 1] <= w) {
                dp[i][w] = maxOf(
                    dp[i][w],
                    dp[i - 1][w - weights[i - 1]] + values[i - 1]
                )
            }
        }
    }
    return dp[n][capacity]
}''',
      'swift': r'''func knapsack(_ weights: [Int], _ values: [Int], _ capacity: Int) -> Int {
    let n = weights.count
    var dp = Array(
        repeating: Array(repeating: 0, count: capacity + 1),
        count: n + 1
    )
    for i in 1..<n + 1 {
        for w in 1..<capacity + 1 {
            dp[i][w] = dp[i - 1][w]
            if weights[i - 1] <= w {
                dp[i][w] = max(
                    dp[i][w],
                    dp[i - 1][w - weights[i - 1]] + values[i - 1]
                )
            }
        }
    }
    return dp[n][capacity]
}''',
    },
  ),
  CodeTemplate(
    id: 'n-queens',
    title: 'N 皇后',
    english: 'N-Queens',
    summary: '按行放置 + 列/对角线冲突检测，回溯统计全部可行方案数。',
    category: DemoCategory.recursion,
    demoId: 'n-queens',
    codes: const <String, String>{
      'cpp': r'''#include <string>
#include <vector>
using namespace std;

int total = 0;

bool safe(const vector<string>& board, int r, int c) {
    int n = (int)board.size();
    for (int i = 0; i < r; ++i)
        if (board[i][c] == 'Q') return false;
    for (int i = r - 1, j = c - 1; i >= 0 && j >= 0; --i, --j)
        if (board[i][j] == 'Q') return false;
    for (int i = r - 1, j = c + 1; i >= 0 && j < n; --i, ++j)
        if (board[i][j] == 'Q') return false;
    return true;
}

void solve(vector<string>& board, int row) {
    int n = (int)board.size();
    if (row == n) {
        ++total;
        return;
    }
    for (int c = 0; c < n; ++c) {
        if (!safe(board, row, c)) continue;
        board[row][c] = 'Q';
        solve(board, row + 1);
        board[row][c] = '.';
    }
}

int totalNQueens(int n) {
    total = 0;
    vector<string> board(n, string(n, '.'));
    solve(board, 0);
    return total;
}''',
      'python': r'''def total_n_queens(n):
    cols, diag1, diag2 = set(), set(), set()
    count = 0

    def backtrack(row):
        nonlocal count
        if row == n:
            count += 1
            return
        for col in range(n):
            if col in cols or (row - col) in diag1 or (row + col) in diag2:
                continue
            cols.add(col)
            diag1.add(row - col)
            diag2.add(row + col)
            backtrack(row + 1)
            cols.remove(col)
            diag1.remove(row - col)
            diag2.remove(row + col)

    backtrack(0)
    return count''',
      'java': r'''public class NQueens {
    private int count = 0;

    public int totalNQueens(int n) {
        count = 0;
        backtrack(0, n, new boolean[n], new boolean[2 * n], new boolean[2 * n]);
        return count;
    }

    private void backtrack(int row, int n, boolean[] cols,
                           boolean[] diag1, boolean[] diag2) {
        if (row == n) {
            count++;
            return;
        }
        for (int col = 0; col < n; col++) {
            int d1 = row - col + n, d2 = row + col;
            if (cols[col] || diag1[d1] || diag2[d2]) continue;
            cols[col] = diag1[d1] = diag2[d2] = true;
            backtrack(row + 1, n, cols, diag1, diag2);
            cols[col] = diag1[d1] = diag2[d2] = false;
        }
    }
}''',
      'javascript': r'''function totalNQueens(n) {
  const cols = new Set();
  const diag1 = new Set();
  const diag2 = new Set();
  let count = 0;

  function backtrack(row) {
    if (row === n) {
      count++;
      return;
    }
    for (let col = 0; col < n; col++) {
      if (cols.has(col) || diag1.has(row - col) || diag2.has(row + col)) {
        continue;
      }
      cols.add(col);
      diag1.add(row - col);
      diag2.add(row + col);
      backtrack(row + 1);
      cols.delete(col);
      diag1.delete(row - col);
      diag2.delete(row + col);
    }
  }

  backtrack(0);
  return count;
}''',
      'go': r'''package main

func totalNQueens(n int) int {
    cols := make([]bool, n)
    diag1 := make([]bool, 2*n)
    diag2 := make([]bool, 2*n)
    count := 0
    var backtrack func(row int)
    backtrack = func(row int) {
        if row == n {
            count++
            return
        }
        for col := 0; col < n; col++ {
            d1 := row - col + n
            d2 := row + col
            if cols[col] || diag1[d1] || diag2[d2] {
                continue
            }
            cols[col], diag1[d1], diag2[d2] = true, true, true
            backtrack(row + 1)
            cols[col], diag1[d1], diag2[d2] = false, false, false
        }
    }
    backtrack(0)
    return count
}''',
      'php': r'''<?php
function totalNQueens(int $n): int {
    $cols = array_fill(0, $n, false);
    $diag1 = array_fill(0, 2 * $n, false);
    $diag2 = array_fill(0, 2 * $n, false);
    $count = 0;
    $backtrack = function (int $row) use (
        &$backtrack, &$count, $n, &$cols, &$diag1, &$diag2
    ): void {
        if ($row === $n) {
            $count++;
            return;
        }
        for ($col = 0; $col < $n; $col++) {
            $d1 = $row - $col + $n;
            $d2 = $row + $col;
            if ($cols[$col] || $diag1[$d1] || $diag2[$d2]) continue;
            $cols[$col] = $diag1[$d1] = $diag2[$d2] = true;
            $backtrack($row + 1);
            $cols[$col] = $diag1[$d1] = $diag2[$d2] = false;
        }
    };
    $backtrack(0);
    return $count;
}''',
      'typescript': r'''function totalNQueens(n: number): number {
  const cols = new Set<number>();
  const diag1 = new Set<number>();
  const diag2 = new Set<number>();
  let count = 0;
  function backtrack(row: number): void {
    if (row === n) {
      count++;
      return;
    }
    for (let col = 0; col < n; col++) {
      if (cols.has(col) || diag1.has(row - col) || diag2.has(row + col)) {
        continue;
      }
      cols.add(col);
      diag1.add(row - col);
      diag2.add(row + col);
      backtrack(row + 1);
      cols.delete(col);
      diag1.delete(row - col);
      diag2.delete(row + col);
    }
  }
  backtrack(0);
  return count;
}''',
      'ruby': r'''def total_n_queens(n)
  cols = {}
  diag1 = {}
  diag2 = {}
  count = 0
  backtrack = lambda do |row|
    if row == n
      count += 1
      next
    end
    (0...n).each do |col|
      next if cols[col] || diag1[row - col] || diag2[row + col]
      cols[col] = true
      diag1[row - col] = true
      diag2[row + col] = true
      backtrack.call(row + 1)
      cols.delete(col)
      diag1.delete(row - col)
      diag2.delete(row + col)
    end
  end
  backtrack.call(0)
  count
end''',
      'rust': r'''fn total_n_queens(n: usize) -> i32 {
    fn backtrack(
        row: usize,
        n: usize,
        cols: &mut [bool],
        diag1: &mut [bool],
        diag2: &mut [bool],
    ) -> i32 {
        if row == n {
            return 1;
        }
        let mut count = 0;
        for col in 0..n {
            let d1 = row + n - col;
            let d2 = row + col;
            if cols[col] || diag1[d1] || diag2[d2] {
                continue;
            }
            cols[col] = true;
            diag1[d1] = true;
            diag2[d2] = true;
            count += backtrack(row + 1, n, cols, diag1, diag2);
            cols[col] = false;
            diag1[d1] = false;
            diag2[d2] = false;
        }
        count
    }
    backtrack(
        0,
        n,
        &mut vec![false; n],
        &mut vec![false; 2 * n],
        &mut vec![false; 2 * n],
    )
}''',
      'kotlin': r'''fun totalNQueens(n: Int): Int {
    val cols = BooleanArray(n)
    val diag1 = BooleanArray(2 * n)
    val diag2 = BooleanArray(2 * n)
    var count = 0
    fun backtrack(row: Int) {
        if (row == n) {
            count++
            return
        }
        for (col in 0 until n) {
            val d1 = row - col + n
            val d2 = row + col
            if (cols[col] || diag1[d1] || diag2[d2]) continue
            cols[col] = true
            diag1[d1] = true
            diag2[d2] = true
            backtrack(row + 1)
            cols[col] = false
            diag1[d1] = false
            diag2[d2] = false
        }
    }
    backtrack(0)
    return count
}''',
      'swift': r'''func totalNQueens(_ n: Int) -> Int {
    var cols = Array(repeating: false, count: n)
    var diag1 = Array(repeating: false, count: 2 * n)
    var diag2 = Array(repeating: false, count: 2 * n)
    var count = 0
    func backtrack(_ row: Int) {
        if row == n {
            count += 1
            return
        }
        for col in 0..<n {
            let d1 = row - col + n
            let d2 = row + col
            if cols[col] || diag1[d1] || diag2[d2] { continue }
            cols[col] = true
            diag1[d1] = true
            diag2[d2] = true
            backtrack(row + 1)
            cols[col] = false
            diag1[d1] = false
            diag2[d2] = false
        }
    }
    backtrack(0)
    return count
}''',
    },
  ),
  CodeTemplate(
    id: 'hanoi',
    title: '汉诺塔',
    english: 'Tower of Hanoi',
    summary: '把 n 个圆盘借助辅助柱移动到目标柱，共 2ⁿ - 1 步，展示经典递归结构。',
    category: DemoCategory.recursion,
    demoId: 'hanoi',
    codes: const <String, String>{
      'cpp': r'''#include <iostream>
using namespace std;

void hanoi(int n, char from, char aux, char to) {
    if (n == 0) return;
    hanoi(n - 1, from, to, aux);
    cout << "move disk " << n << ": " << from << " -> " << to << '\n';
    hanoi(n - 1, aux, from, to);
}''',
      'python': r'''def hanoi(n, source, aux, target):
    if n == 0:
        return
    hanoi(n - 1, source, target, aux)
    print(f"move disk {n}: {source} -> {target}")
    hanoi(n - 1, aux, source, target)''',
      'java':
          r'''public static void hanoi(int n, char from, char aux, char to) {
    if (n == 0) return;
    hanoi(n - 1, from, to, aux);
    System.out.println("move disk " + n + ": " + from + " -> " + to);
    hanoi(n - 1, aux, from, to);
}''',
      'javascript': r'''function hanoi(n, from, aux, to, moves = []) {
  if (n === 0) return moves;
  hanoi(n - 1, from, to, aux, moves);
  moves.push(`move disk ${n}: ${from} -> ${to}`);
  hanoi(n - 1, aux, from, to, moves);
  return moves;
}''',
      'go': r'''package main

import "fmt"

func hanoi(n int, from, aux, to byte) {
    if n == 0 {
        return
    }
    hanoi(n-1, from, to, aux)
    fmt.Printf("move disk %d: %c -> %c\n", n, from, to)
    hanoi(n-1, aux, from, to)
}''',
      'php': r'''<?php
function hanoi(int $n, string $from, string $aux, string $to): void {
    if ($n === 0) return;
    hanoi($n - 1, $from, $to, $aux);
    echo "move disk {$n}: {$from} -> {$to}\n";
    hanoi($n - 1, $aux, $from, $to);
}''',
      'typescript': r'''function hanoi(
  n: number,
  from: string,
  aux: string,
  to: string,
  moves: string[] = []
): string[] {
  if (n === 0) return moves;
  hanoi(n - 1, from, to, aux, moves);
  moves.push(`move disk ${n}: ${from} -> ${to}`);
  hanoi(n - 1, aux, from, to, moves);
  return moves;
}''',
      'ruby': r'''def hanoi(n, source, aux, target, moves = [])
  return moves if n == 0
  hanoi(n - 1, source, target, aux, moves)
  moves << "move disk #{n}: #{source} -> #{target}"
  hanoi(n - 1, aux, source, target, moves)
  moves
end''',
      'rust': r'''fn hanoi(n: u32, from: char, aux: char, to: char, moves: &mut Vec<String>) {
    if n == 0 {
        return;
    }
    hanoi(n - 1, from, to, aux, moves);
    moves.push(format!("move disk {}: {} -> {}", n, from, to));
    hanoi(n - 1, aux, from, to, moves);
}''',
      'kotlin': r'''fun hanoi(
    n: Int,
    from: Char,
    aux: Char,
    to: Char,
    moves: MutableList<String> = mutableListOf()
) {
    if (n == 0) return
    hanoi(n - 1, from, to, aux, moves)
    moves.add("move disk $n: $from -> $to")
    hanoi(n - 1, aux, from, to, moves)
}''',
      'swift': r'''func hanoi(
    _ n: Int,
    _ from: Character,
    _ aux: Character,
    _ to: Character,
    _ moves: inout [String]
) {
    if n == 0 { return }
    hanoi(n - 1, from, to, aux, &moves)
    moves.append("move disk \(n): \(from) -> \(to)")
    hanoi(n - 1, aux, from, to, &moves)
}''',
    },
  ),
];

/// 模板库：核心模板 + 由演示清单补全的全部算法模板。
final List<CodeTemplate> kCodeTemplates = <CodeTemplate>[
  ..._baseCodeTemplates,
  ...kExtraCodeTemplates,
  CodeTemplate(
    id: 'skip-list',
    title: '跳表',
    english: 'Skip List',
    summary: '多层索引链表，查找插入平均 O(log n)；用抛硬币为节点随机分配层高，再从最高层逐层下降。',
    category: DemoCategory.structure,
    demoId: 'skip-list',
    codes: const <String, String>{
      'cpp': r'''#include <vector>
#include <cstdlib>
using namespace std;
// Node holds value and forward pointers; update[] tracks predecessors per level.
struct SkipNode { int val; vector<SkipNode*> next; SkipNode(int v,int l):val(v),next(l,nullptr){} };
class SkipList {
  static const int maxLevel=4; SkipNode* head;
  int randomLevel(){ int l=1; while(l<maxLevel && rand()%2) l++; return l; }
public:
  SkipList(){ head=new SkipNode(-1,maxLevel); }
  void insert(int v){
    vector<SkipNode*> upd(maxLevel,nullptr); SkipNode* cur=head;
    for(int i=maxLevel-1;i>=0;i--){ while(cur->next[i] && cur->next[i]->val<v) cur=cur->next[i]; upd[i]=cur; }
    int l=randomLevel(); SkipNode* n=new SkipNode(v,l);
    for(int i=0;i<l;i++){ n->next[i]=upd[i]->next[i]; upd[i]->next[i]=n; }
  }
  bool search(int v){
    SkipNode* cur=head;
    for(int i=maxLevel-1;i>=0;i--) while(cur->next[i] && cur->next[i]->val<v) cur=cur->next[i];
    cur=cur->next[0]; return cur && cur->val==v;
  }
  bool erase(int v){
    vector<SkipNode*> upd(maxLevel,nullptr); SkipNode* cur=head;
    for(int i=maxLevel-1;i>=0;i--){ while(cur->next[i] && cur->next[i]->val<v) cur=cur->next[i]; upd[i]=cur; }
    cur=cur->next[0]; if(!cur || cur->val!=v) return false;
    for(int i=0;i<maxLevel;i++) if(upd[i]->next[i]==cur) upd[i]->next[i]=cur->next[i];
    delete cur; return true;
  }
};''',
      'python': r'''import random
# Node stores value and forward list; update[] holds predecessors per level.
class SkipNode:
    def __init__(self, val, level):
        self.val = val
        self.next = [None] * level

class SkipList:
    MAX_LEVEL = 4
    def __init__(self):
        self.head = SkipNode(-1, self.MAX_LEVEL)

    def random_level(self):
        lvl = 1
        while lvl < self.MAX_LEVEL and random.random() < 0.5:
            lvl += 1
        return lvl

    def insert(self, val):
        upd = [None] * self.MAX_LEVEL
        cur = self.head
        for i in range(self.MAX_LEVEL - 1, -1, -1):
            while cur.next[i] and cur.next[i].val < val:
                cur = cur.next[i]
            upd[i] = cur
        node = SkipNode(val, self.random_level())
        for i in range(len(node.next)):
            node.next[i] = upd[i].next[i]
            upd[i].next[i] = node

    def search(self, val):
        cur = self.head
        for i in range(self.MAX_LEVEL - 1, -1, -1):
            while cur.next[i] and cur.next[i].val < val:
                cur = cur.next[i]
        cur = cur.next[0]
        return cur is not None and cur.val == val

    def delete(self, val):
        upd = [None] * self.MAX_LEVEL
        cur = self.head
        for i in range(self.MAX_LEVEL - 1, -1, -1):
            while cur.next[i] and cur.next[i].val < val:
                cur = cur.next[i]
            upd[i] = cur
        cur = cur.next[0]
        if cur is None or cur.val != val:
            return False
        for i in range(self.MAX_LEVEL):
            if upd[i].next[i] is cur:
                upd[i].next[i] = cur.next[i]
        return True''',
      'java': r'''import java.util.Random;
// Node holds value and forward array; update[] tracks predecessors per level.
class SkipNode { int val; SkipNode[] next; SkipNode(int v,int l){val=v;next=new SkipNode[l];} }
public class SkipList {
  static final int MAX_LEVEL=4; SkipNode head; Random rnd=new Random();
  SkipList(){ head=new SkipNode(-1,MAX_LEVEL); }
  int randomLevel(){ int l=1; while(l<MAX_LEVEL && rnd.nextBoolean()) l++; return l; }
  void insert(int v){
    SkipNode[] upd=new SkipNode[MAX_LEVEL]; SkipNode cur=head;
    for(int i=MAX_LEVEL-1;i>=0;i--){ while(cur.next[i]!=null && cur.next[i].val<v) cur=cur.next[i]; upd[i]=cur; }
    SkipNode n=new SkipNode(v,randomLevel());
    for(int i=0;i<n.next.length;i++){ n.next[i]=upd[i].next[i]; upd[i].next[i]=n; }
  }
  boolean search(int v){
    SkipNode cur=head;
    for(int i=MAX_LEVEL-1;i>=0;i--) while(cur.next[i]!=null && cur.next[i].val<v) cur=cur.next[i];
    cur=cur.next[0]; return cur!=null && cur.val==v;
  }
  boolean delete(int v){
    SkipNode[] upd=new SkipNode[MAX_LEVEL]; SkipNode cur=head;
    for(int i=MAX_LEVEL-1;i>=0;i--){ while(cur.next[i]!=null && cur.next[i].val<v) cur=cur.next[i]; upd[i]=cur; }
    cur=cur.next[0]; if(cur==null || cur.val!=v) return false;
    for(int i=0;i<MAX_LEVEL;i++) if(upd[i].next[i]==cur) upd[i].next[i]=cur.next[i];
    return true;
  }
}''',
      'javascript': r'''// Node holds value and forward array; update[] tracks predecessors per level.
class SkipNode {
  constructor(val, level) { this.val = val; this.next = new Array(level).fill(null); }
}
class SkipList {
  constructor() { this.MAX_LEVEL = 4; this.head = new SkipNode(-1, this.MAX_LEVEL); }
  randomLevel() {
    let l = 1;
    while (l < this.MAX_LEVEL && Math.random() < 0.5) l++;
    return l;
  }
  insert(val) {
    const upd = new Array(this.MAX_LEVEL).fill(null);
    let cur = this.head;
    for (let i = this.MAX_LEVEL - 1; i >= 0; i--) {
      while (cur.next[i] && cur.next[i].val < val) cur = cur.next[i];
      upd[i] = cur;
    }
    const node = new SkipNode(val, this.randomLevel());
    for (let i = 0; i < node.next.length; i++) {
      node.next[i] = upd[i].next[i];
      upd[i].next[i] = node;
    }
  }
  search(val) {
    let cur = this.head;
    for (let i = this.MAX_LEVEL - 1; i >= 0; i--)
      while (cur.next[i] && cur.next[i].val < val) cur = cur.next[i];
    cur = cur.next[0];
    return cur !== null && cur.val === val;
  }
  delete(val) {
    const upd = new Array(this.MAX_LEVEL).fill(null);
    let cur = this.head;
    for (let i = this.MAX_LEVEL - 1; i >= 0; i--) {
      while (cur.next[i] && cur.next[i].val < val) cur = cur.next[i];
      upd[i] = cur;
    }
    cur = cur.next[0];
    if (!cur || cur.val !== val) return false;
    for (let i = 0; i < this.MAX_LEVEL; i++)
      if (upd[i].next[i] === cur) upd[i].next[i] = cur.next[i];
    return true;
  }
}''',
      'go': r'''package main
import "math/rand"
// Node holds value and forward slice; update[] tracks predecessors per level.
type SkipNode struct { val int; next []*SkipNode }
type SkipList struct { head *SkipNode; maxLevel int }
func NewSkipList() *SkipList {
	return &SkipList{head: &SkipNode{val: -1, next: make([]*SkipNode, 4)}, maxLevel: 4}
}
func (s *SkipList) randomLevel() int {
	l := 1
	for l < s.maxLevel && rand.Intn(2) == 1 { l++ }
	return l
}
func (s *SkipList) Insert(v int) {
	upd := make([]*SkipNode, s.maxLevel)
	cur := s.head
	for i := s.maxLevel - 1; i >= 0; i-- {
		for cur.next[i] != nil && cur.next[i].val < v { cur = cur.next[i] }
		upd[i] = cur
	}
	n := &SkipNode{val: v, next: make([]*SkipNode, s.randomLevel())}
	for i := range n.next { n.next[i] = upd[i].next[i]; upd[i].next[i] = n }
}
func (s *SkipList) Search(v int) bool {
	cur := s.head
	for i := s.maxLevel - 1; i >= 0; i-- {
		for cur.next[i] != nil && cur.next[i].val < v { cur = cur.next[i] }
	}
	cur = cur.next[0]
	return cur != nil && cur.val == v
}
func (s *SkipList) Delete(v int) bool {
	upd := make([]*SkipNode, s.maxLevel)
	cur := s.head
	for i := s.maxLevel - 1; i >= 0; i-- {
		for cur.next[i] != nil && cur.next[i].val < v { cur = cur.next[i] }
		upd[i] = cur
	}
	cur = cur.next[0]
	if cur == nil || cur.val != v { return false }
	for i := 0; i < s.maxLevel; i++ { if upd[i].next[i] == cur { upd[i].next[i] = cur.next[i] } }
	return true
}''',
      'php': r'''<?php
// Node holds value and forward array; update[] tracks predecessors per level.
class SkipNode {
  public $val; public $next;
  function __construct($v, $l) { $this->val = $v; $this->next = array_fill(0, $l, null); }
}
class SkipList {
  const MAX_LEVEL = 4; private $head;
  function __construct() { $this->head = new SkipNode(-1, self::MAX_LEVEL); }
  function randomLevel() {
    $l = 1; while ($l < self::MAX_LEVEL && mt_rand(0, 1) === 1) $l++; return $l;
  }
  function insert($v) {
    $upd = array_fill(0, self::MAX_LEVEL, null); $cur = $this->head;
    for ($i = self::MAX_LEVEL - 1; $i >= 0; $i--) {
      while ($cur->next[$i] !== null && $cur->next[$i]->val < $v) $cur = $cur->next[$i];
      $upd[$i] = $cur;
    }
    $n = new SkipNode($v, $this->randomLevel());
    for ($i = 0; $i < count($n->next); $i++) { $n->next[$i] = $upd[$i]->next[$i]; $upd[$i]->next[$i] = $n; }
  }
  function search($v) {
    $cur = $this->head;
    for ($i = self::MAX_LEVEL - 1; $i >= 0; $i--)
      while ($cur->next[$i] !== null && $cur->next[$i]->val < $v) $cur = $cur->next[$i];
    $cur = $cur->next[0]; return $cur !== null && $cur->val === $v;
  }
  function delete($v) {
    $upd = array_fill(0, self::MAX_LEVEL, null); $cur = $this->head;
    for ($i = self::MAX_LEVEL - 1; $i >= 0; $i--) {
      while ($cur->next[$i] !== null && $cur->next[$i]->val < $v) $cur = $cur->next[$i];
      $upd[$i] = $cur;
    }
    $cur = $cur->next[0]; if ($cur === null || $cur->val !== $v) return false;
    for ($i = 0; $i < self::MAX_LEVEL; $i++) if ($upd[$i]->next[$i] === $cur) $upd[$i]->next[$i] = $cur->next[$i];
    return true;
  }
}''',
      'typescript': r'''// Node holds value and forward array; update[] tracks predecessors per level.
class SkipNode {
  val: number; next: (SkipNode | null)[];
  constructor(val: number, level: number) { this.val = val; this.next = new Array(level).fill(null); }
}
class SkipList {
  private readonly MAX_LEVEL = 4;
  private head: SkipNode;
  constructor() { this.head = new SkipNode(-1, this.MAX_LEVEL); }
  private randomLevel(): number {
    let l = 1;
    while (l < this.MAX_LEVEL && Math.random() < 0.5) l++;
    return l;
  }
  insert(val: number): void {
    const upd: SkipNode[] = new Array(this.MAX_LEVEL);
    let cur = this.head;
    for (let i = this.MAX_LEVEL - 1; i >= 0; i--) {
      while (cur.next[i] && cur.next[i]!.val < val) cur = cur.next[i]!;
      upd[i] = cur;
    }
    const node = new SkipNode(val, this.randomLevel());
    for (let i = 0; i < node.next.length; i++) {
      node.next[i] = upd[i].next[i];
      upd[i].next[i] = node;
    }
  }
  search(val: number): boolean {
    let cur = this.head;
    for (let i = this.MAX_LEVEL - 1; i >= 0; i--)
      while (cur.next[i] && cur.next[i]!.val < val) cur = cur.next[i]!;
    cur = cur.next[0]!;
    return cur !== null && cur.val === val;
  }
  delete(val: number): boolean {
    const upd: SkipNode[] = new Array(this.MAX_LEVEL);
    let cur = this.head;
    for (let i = this.MAX_LEVEL - 1; i >= 0; i--) {
      while (cur.next[i] && cur.next[i]!.val < val) cur = cur.next[i]!;
      upd[i] = cur;
    }
    cur = cur.next[0]!;
    if (!cur || cur.val !== val) return false;
    for (let i = 0; i < this.MAX_LEVEL; i++)
      if (upd[i].next[i] === cur) upd[i].next[i] = cur.next[i];
    return true;
  }
}''',
      'ruby': r'''# Node holds value and forward array; update[] tracks predecessors per level.
class SkipNode
  attr_accessor :val, :next
  def initialize(val, level)
    @val = val
    @next = Array.new(level, nil)
  end
end
class SkipList
  MAX_LEVEL = 4
  def initialize
    @head = SkipNode.new(-1, MAX_LEVEL)
  end
  def random_level
    l = 1
    l += 1 while l < MAX_LEVEL && rand < 0.5
    l
  end
  def insert(val)
    upd = Array.new(MAX_LEVEL, nil)
    cur = @head
    (MAX_LEVEL - 1).downto(0) do |i|
      cur = cur.next[i] while cur.next[i] && cur.next[i].val < val
      upd[i] = cur
    end
    node = SkipNode.new(val, random_level)
    node.next.each_index do |i|
      node.next[i] = upd[i].next[i]
      upd[i].next[i] = node
    end
  end
  def search(val)
    cur = @head
    (MAX_LEVEL - 1).downto(0) { |i| cur = cur.next[i] while cur.next[i] && cur.next[i].val < val }
    cur = cur.next[0]
    !cur.nil? && cur.val == val
  end
  def delete(val)
    upd = Array.new(MAX_LEVEL, nil)
    cur = @head
    (MAX_LEVEL - 1).downto(0) do |i|
      cur = cur.next[i] while cur.next[i] && cur.next[i].val < val
      upd[i] = cur
    end
    cur = cur.next[0]
    return false if cur.nil? || cur.val != val
    MAX_LEVEL.times { |i| upd[i].next[i] = cur.next[i] if upd[i].next[i] == cur }
    true
  end
end''',
      'rust': r'''// Node holds value and forward Vec; update[] tracks predecessors per level.
struct SkipNode { val: i32, next: Vec<Option<usize>> }
struct SkipList { nodes: Vec<SkipNode>, max_level: usize }
impl SkipList {
    fn new() -> Self {
        let head = SkipNode { val: i32::MIN, next: vec![None; 4] };
        SkipList { nodes: vec![head], max_level: 4 }
    }
    fn random_level(&self) -> usize {
        let mut l = 1;
        while l < self.max_level && rand::random::<bool>() { l += 1; }
        l
    }
    fn insert(&mut self, v: i32) {
        let mut upd = vec![0usize; self.max_level];
        let mut cur = 0usize;
        for i in (0..self.max_level).rev() {
            while let Some(n) = self.nodes[cur].next[i] {
                if self.nodes[n].val < v { cur = n; } else { break; }
            }
            upd[i] = cur;
        }
        let lvl = self.random_level();
        let idx = self.nodes.len();
        self.nodes.push(SkipNode { val: v, next: vec![None; lvl] });
        for i in 0..lvl { self.nodes[idx].next[i] = self.nodes[upd[i]].next[i]; self.nodes[upd[i]].next[i] = Some(idx); }
    }
    fn search(&self, v: i32) -> bool {
        let mut cur = 0usize;
        for i in (0..self.max_level).rev() {
            while let Some(n) = self.nodes[cur].next[i] { if self.nodes[n].val < v { cur = n; } else { break; } }
        }
        matches!(self.nodes[cur].next[0], Some(n) if self.nodes[n].val == v)
    }
    fn delete(&mut self, v: i32) -> bool {
        let mut upd = vec![0usize; self.max_level];
        let mut cur = 0usize;
        for i in (0..self.max_level).rev() {
            while let Some(n) = self.nodes[cur].next[i] { if self.nodes[n].val < v { cur = n; } else { break; } }
            upd[i] = cur;
        }
        let target = match self.nodes[cur].next[0] { Some(n) if self.nodes[n].val == v => n, _ => return false };
        for i in 0..self.max_level { if self.nodes[upd[i]].next[i] == Some(target) { self.nodes[upd[i]].next[i] = self.nodes[target].next[i]; } }
        true
    }
}''',
      'kotlin': r'''import kotlin.random.Random
// Node holds value and forward array; update[] tracks predecessors per level.
class SkipNode(val value: Int, level: Int) { val next = arrayOfNulls<SkipNode>(level) }
class SkipList {
    private val maxLevel = 4
    private val head = SkipNode(-1, maxLevel)
    private fun randomLevel(): Int {
        var l = 1
        while (l < maxLevel && Random.nextBoolean()) l++
        return l
    }
    fun insert(v: Int) {
        val upd = arrayOfNulls<SkipNode>(maxLevel)
        var cur = head
        for (i in maxLevel - 1 downTo 0) {
            while (cur.next[i] != null && cur.next[i]!!.value < v) cur = cur.next[i]!!
            upd[i] = cur
        }
        val node = SkipNode(v, randomLevel())
        for (i in node.next.indices) { node.next[i] = upd[i]!!.next[i]; upd[i]!!.next[i] = node }
    }
    fun search(v: Int): Boolean {
        var cur = head
        for (i in maxLevel - 1 downTo 0) while (cur.next[i] != null && cur.next[i]!!.value < v) cur = cur.next[i]!!
        cur = cur.next[0] ?: return false
        return cur.value == v
    }
    fun delete(v: Int): Boolean {
        val upd = arrayOfNulls<SkipNode>(maxLevel)
        var cur = head
        for (i in maxLevel - 1 downTo 0) {
            while (cur.next[i] != null && cur.next[i]!!.value < v) cur = cur.next[i]!!
            upd[i] = cur
        }
        cur = cur.next[0] ?: return false
        if (cur.value != v) return false
        for (i in 0 until maxLevel) if (upd[i]!!.next[i] === cur) upd[i]!!.next[i] = cur.next[i]
        return true
    }
}''',
      'swift': r'''import Foundation
// Node holds value and forward array; update[] tracks predecessors per level.
class SkipNode {
    let val: Int
    var next: [SkipNode?]
    init(_ val: Int, _ level: Int) { self.val = val; self.next = Array(repeating: nil, count: level) }
}
class SkipList {
    let maxLevel = 4
    let head: SkipNode
    init() { head = SkipNode(-1, 4) }
    func randomLevel() -> Int {
        var l = 1
        while l < maxLevel && Bool.random() { l += 1 }
        return l
    }
    func insert(_ v: Int) {
        var upd = [SkipNode?](repeating: nil, count: maxLevel)
        var cur = head
        for i in stride(from: maxLevel - 1, through: 0, by: -1) {
            while let n = cur.next[i], n.val < v { cur = n }
            upd[i] = cur
        }
        let node = SkipNode(v, randomLevel())
        for i in 0..<node.next.count { node.next[i] = upd[i]!.next[i]; upd[i]!.next[i] = node }
    }
    func search(_ v: Int) -> Bool {
        var cur = head
        for i in stride(from: maxLevel - 1, through: 0, by: -1) {
            while let n = cur.next[i], n.val < v { cur = n }
        }
        guard let n = cur.next[0] else { return false }
        return n.val == v
    }
    func delete(_ v: Int) -> Bool {
        var upd = [SkipNode?](repeating: nil, count: maxLevel)
        var cur = head
        for i in stride(from: maxLevel - 1, through: 0, by: -1) {
            while let n = cur.next[i], n.val < v { cur = n }
            upd[i] = cur
        }
        guard let target = cur.next[0], target.val == v else { return false }
        for i in 0..<maxLevel where upd[i]!.next[i] === target { upd[i]!.next[i] = target.next[i] }
        return true
    }
}''',
    },
  ),
  CodeTemplate(
    id: 'trie',
    title: '字典树（Trie）',
    english: 'Trie (Prefix Tree)',
    summary: '公共前缀树，插入查找均为 O(L)',
    category: DemoCategory.structure,
    demoId: 'trie',
    codes: const <String, String>{
      'cpp': r'''#include <array>
#include <string>
using namespace std;

// Node stores 26 children and a word-end flag.
struct TrieNode {
    bool isEnd = false;
    array<TrieNode*, 26> next{};
    TrieNode() { next.fill(nullptr); }
};

class Trie {
    TrieNode* root;

    TrieNode* walk(const string& text) const {
        TrieNode* node = root;
        for (char ch : text) {
            int idx = ch - 'a';
            if (idx < 0 || idx >= 26 || !node->next[idx]) return nullptr;
            node = node->next[idx];
        }
        return node;
    }

    bool remove(TrieNode*& node, const string& word, int depth) {
        if (!node) return false;
        if (depth == (int)word.size()) {
            if (!node->isEnd) return false;
            node->isEnd = false;
        } else {
            int idx = word[depth] - 'a';
            if (idx < 0 || idx >= 26 || !remove(node->next[idx], word, depth + 1)) {
                return false;
            }
        }
        bool empty = !node->isEnd;
        for (TrieNode* child : node->next) {
            if (child) empty = false;
        }
        if (empty && depth > 0) {
            delete node;
            node = nullptr;
        }
        return true;
    }

public:
    Trie() : root(new TrieNode()) {}

    void insert(const string& word) {
        TrieNode* node = root;
        for (char ch : word) {
            int idx = ch - 'a';
            if (!node->next[idx]) node->next[idx] = new TrieNode();
            node = node->next[idx];
        }
        node->isEnd = true;
    }

    bool search(const string& word) const {
        TrieNode* node = walk(word);
        return node && node->isEnd;
    }

    bool startsWith(const string& prefix) const {
        return walk(prefix) != nullptr;
    }

    bool erase(const string& word) {
        return remove(root, word, 0);
    }
};''',
      'python':
          r'''# Node stores children keyed by character and a word-end flag.
class TrieNode:
    def __init__(self):
        self.children = {}
        self.is_end = False


class Trie:
    def __init__(self):
        self.root = TrieNode()

    def insert(self, word):
        node = self.root
        for ch in word:
            node = node.children.setdefault(ch, TrieNode())
        node.is_end = True

    def search(self, word):
        node = self._walk(word)
        return node is not None and node.is_end

    def starts_with(self, prefix):
        return self._walk(prefix) is not None

    def delete(self, word):
        def remove(node, depth):
            if depth == len(word):
                if not node.is_end:
                    return False
                node.is_end = False
            else:
                ch = word[depth]
                child = node.children.get(ch)
                if child is None or not remove(child, depth + 1):
                    return False
                if not child.children and not child.is_end:
                    del node.children[ch]
            return True

        return remove(self.root, 0)

    def _walk(self, text):
        node = self.root
        for ch in text:
            node = node.children.get(ch)
            if node is None:
                return None
        return node''',
      'java': r'''import java.util.HashMap;
import java.util.Map;

// Node stores children by character and marks the end of a word.
class TrieNode {
    Map<Character, TrieNode> children = new HashMap<>();
    boolean isEnd = false;
}

public class Trie {
    private final TrieNode root = new TrieNode();

    public void insert(String word) {
        TrieNode node = root;
        for (char ch : word.toCharArray()) {
            node = node.children.computeIfAbsent(ch, k -> new TrieNode());
        }
        node.isEnd = true;
    }

    public boolean search(String word) {
        TrieNode node = walk(word);
        return node != null && node.isEnd;
    }

    public boolean startsWith(String prefix) {
        return walk(prefix) != null;
    }

    public boolean delete(String word) {
        return remove(root, word, 0);
    }

    private TrieNode walk(String text) {
        TrieNode node = root;
        for (char ch : text.toCharArray()) {
            node = node.children.get(ch);
            if (node == null) return null;
        }
        return node;
    }

    private boolean remove(TrieNode node, String word, int depth) {
        if (depth == word.length()) {
            if (!node.isEnd) return false;
            node.isEnd = false;
        } else {
            char ch = word.charAt(depth);
            TrieNode child = node.children.get(ch);
            if (child == null || !remove(child, word, depth + 1)) {
                return false;
            }
            if (child.children.isEmpty() && !child.isEnd) {
                node.children.remove(ch);
            }
        }
        return true;
    }
}''',
      'javascript':
          r'''// Node stores children by character and marks the end of a word.
class TrieNode {
  constructor() {
    this.children = new Map();
    this.isEnd = false;
  }
}

class Trie {
  constructor() {
    this.root = new TrieNode();
  }

  insert(word) {
    let node = this.root;
    for (const ch of word) {
      if (!node.children.has(ch)) {
        node.children.set(ch, new TrieNode());
      }
      node = node.children.get(ch);
    }
    node.isEnd = true;
  }

  search(word) {
    const node = this.walk(word);
    return node !== null && node.isEnd;
  }

  startsWith(prefix) {
    return this.walk(prefix) !== null;
  }

  delete(word) {
    const remove = (node, depth) => {
      if (depth === word.length) {
        if (!node.isEnd) return false;
        node.isEnd = false;
      } else {
        const ch = word[depth];
        const child = node.children.get(ch);
        if (!child || !remove(child, depth + 1)) return false;
        if (child.children.size === 0 && !child.isEnd) {
          node.children.delete(ch);
        }
      }
      return true;
    };
    return remove(this.root, 0);
  }

  walk(text) {
    let node = this.root;
    for (const ch of text) {
      node = node.children.get(ch);
      if (!node) return null;
    }
    return node;
  }
}''',
      'go': r'''package main

// Node stores children keyed by character and a word-end flag.
type TrieNode struct {
	children map[rune]*TrieNode
	isEnd    bool
}

type Trie struct {
	root *TrieNode
}

func NewTrie() *Trie {
	return &Trie{root: &TrieNode{children: map[rune]*TrieNode{}}}
}

func (t *Trie) Insert(word string) {
	node := t.root
	for _, ch := range word {
		if node.children[ch] == nil {
			node.children[ch] = &TrieNode{children: map[rune]*TrieNode{}}
		}
		node = node.children[ch]
	}
	node.isEnd = true
}

func (t *Trie) walk(text string) *TrieNode {
	node := t.root
	for _, ch := range text {
		node = node.children[ch]
		if node == nil {
			return nil
		}
	}
	return node
}

func (t *Trie) Search(word string) bool {
	node := t.walk(word)
	return node != nil && node.isEnd
}

func (t *Trie) StartsWith(prefix string) bool {
	return t.walk(prefix) != nil
}

func (t *Trie) Delete(word string) bool {
	runes := []rune(word)
	var remove func(*TrieNode, int) bool
	remove = func(node *TrieNode, depth int) bool {
		if depth == len(runes) {
			if !node.isEnd {
				return false
			}
			node.isEnd = false
		} else {
			ch := runes[depth]
			child := node.children[ch]
			if child == nil || !remove(child, depth+1) {
				return false
			}
			if len(child.children) == 0 && !child.isEnd {
				delete(node.children, ch)
			}
		}
		return true
	}
	return remove(t.root, 0)
}''',
      'php': r'''<?php
// Node keeps children indexed by character and a word-end flag.
class TrieNode {
    public array $children = [];
    public bool $isEnd = false;
}

class Trie {
    private TrieNode $root;

    public function __construct() {
        $this->root = new TrieNode();
    }

    public function insert(string $word): void {
        $node = $this->root;
        for ($i = 0; $i < strlen($word); $i++) {
            $ch = $word[$i];
            if (!isset($node->children[$ch])) {
                $node->children[$ch] = new TrieNode();
            }
            $node = $node->children[$ch];
        }
        $node->isEnd = true;
    }

    public function search(string $word): bool {
        $node = $this->walk($word);
        return $node !== null && $node->isEnd;
    }

    public function startsWith(string $prefix): bool {
        return $this->walk($prefix) !== null;
    }

    public function delete(string $word): bool {
        $remove = function (?TrieNode $node, int $depth) use (&$remove, $word): bool {
            if ($node === null) return false;
            if ($depth === strlen($word)) {
                if (!$node->isEnd) return false;
                $node->isEnd = false;
            } else {
                $ch = $word[$depth];
                if (!isset($node->children[$ch]) || !$remove($node->children[$ch], $depth + 1)) {
                    return false;
                }
                if (empty($node->children[$ch]->children) && !$node->children[$ch]->isEnd) {
                    unset($node->children[$ch]);
                }
            }
            return true;
        };
        return $remove($this->root, 0);
    }

    private function walk(string $text): ?TrieNode {
        $node = $this->root;
        for ($i = 0; $i < strlen($text); $i++) {
            $ch = $text[$i];
            if (!isset($node->children[$ch])) return null;
            $node = $node->children[$ch];
        }
        return $node;
    }
}''',
      'typescript':
          r'''// Node stores children by character and marks the end of a word.
class TrieNode {
  children = new Map<string, TrieNode>();
  isEnd = false;
}

class Trie {
  private root = new TrieNode();

  insert(word: string): void {
    let node = this.root;
    for (const ch of word) {
      let child = node.children.get(ch);
      if (!child) {
        child = new TrieNode();
        node.children.set(ch, child);
      }
      node = child;
    }
    node.isEnd = true;
  }

  search(word: string): boolean {
    const node = this.walk(word);
    return node !== null && node.isEnd;
  }

  startsWith(prefix: string): boolean {
    return this.walk(prefix) !== null;
  }

  delete(word: string): boolean {
    const remove = (node: TrieNode, depth: number): boolean => {
      if (depth === word.length) {
        if (!node.isEnd) return false;
        node.isEnd = false;
      } else {
        const ch = word[depth];
        const child = node.children.get(ch);
        if (!child || !remove(child, depth + 1)) return false;
        if (child.children.size === 0 && !child.isEnd) {
          node.children.delete(ch);
        }
      }
      return true;
    };
    return remove(this.root, 0);
  }

  private walk(text: string): TrieNode | null {
    let node: TrieNode | null = this.root;
    for (const ch of text) {
      if (!node) return null;
      node = node.children.get(ch) ?? null;
    }
    return node;
  }
}''',
      'ruby': r'''# Node stores children keyed by character and a word-end flag.
class TrieNode
  attr_reader :children
  attr_accessor :is_end

  def initialize
    @children = {}
    @is_end = false
  end
end

class Trie
  def initialize
    @root = TrieNode.new
  end

  def insert(word)
    node = @root
    word.each_char do |ch|
      node.children[ch] ||= TrieNode.new
      node = node.children[ch]
    end
    node.is_end = true
  end

  def search(word)
    node = walk(word)
    !node.nil? && node.is_end
  end

  def starts_with(prefix)
    !walk(prefix).nil?
  end

  def delete(word)
    remove(@root, word, 0)
  end

  private

  def walk(text)
    node = @root
    text.each_char do |ch|
      node = node.children[ch]
      return nil if node.nil?
    end
    node
  end

  def remove(node, word, depth)
    if depth == word.length
      return false unless node.is_end
      node.is_end = false
    else
      ch = word[depth]
      child = node.children[ch]
      return false if child.nil? || !remove(child, word, depth + 1)
      node.children.delete(ch) if child.children.empty? && !child.is_end
    end
    true
  end
end''',
      'rust': r'''use std::collections::HashMap;

// Node stores children keyed by character and a word-end flag.
#[derive(Default)]
struct TrieNode {
    children: HashMap<char, TrieNode>,
    is_end: bool,
}

struct Trie {
    root: TrieNode,
}

impl Trie {
    fn new() -> Self {
        Trie { root: TrieNode::default() }
    }

    fn insert(&mut self, word: &str) {
        let mut node = &mut self.root;
        for ch in word.chars() {
            node = node.children.entry(ch).or_insert_with(TrieNode::default);
        }
        node.is_end = true;
    }

    fn search(&self, word: &str) -> bool {
        self.walk(word).map_or(false, |node| node.is_end)
    }

    fn starts_with(&self, prefix: &str) -> bool {
        self.walk(prefix).is_some()
    }

    fn delete(&mut self, word: &str) -> bool {
        let chars: Vec<char> = word.chars().collect();
        Self::remove(&mut self.root, &chars, 0)
    }

    fn walk(&self, text: &str) -> Option<&TrieNode> {
        let mut node = &self.root;
        for ch in text.chars() {
            node = node.children.get(&ch)?;
        }
        Some(node)
    }

    fn remove(node: &mut TrieNode, chars: &[char], depth: usize) -> bool {
        if depth == chars.len() {
            if !node.is_end {
                return false;
            }
            node.is_end = false;
        } else {
            let ch = chars[depth];
            let Some(child) = node.children.get_mut(&ch) else {
                return false;
            };
            if !Self::remove(child, chars, depth + 1) {
                return false;
            }
            if child.children.is_empty() && !child.is_end {
                node.children.remove(&ch);
            }
        }
        true
    }
}''',
      'kotlin':
          r'''// Node stores children by character and marks the end of a word.
class TrieNode {
    val children = HashMap<Char, TrieNode>()
    var isEnd = false
}

class Trie {
    private val root = TrieNode()

    fun insert(word: String) {
        var node = root
        for (ch in word) {
            node = node.children.getOrPut(ch) { TrieNode() }
        }
        node.isEnd = true
    }

    fun search(word: String): Boolean {
        val node = walk(word)
        return node != null && node.isEnd
    }

    fun startsWith(prefix: String): Boolean = walk(prefix) != null

    fun delete(word: String): Boolean = remove(root, word, 0)

    private fun walk(text: String): TrieNode? {
        var node: TrieNode? = root
        for (ch in text) {
            node = node?.children?.get(ch)
            if (node == null) return null
        }
        return node
    }

    private fun remove(node: TrieNode, word: String, depth: Int): Boolean {
        if (depth == word.length) {
            if (!node.isEnd) return false
            node.isEnd = false
        } else {
            val ch = word[depth]
            val child = node.children[ch] ?: return false
            if (!remove(child, word, depth + 1)) return false
            if (child.children.isEmpty() && !child.isEnd) {
                node.children.remove(ch)
            }
        }
        return true
    }
}''',
      'swift':
          r'''// Node stores children by character and marks the end of a word.
class TrieNode {
    var children: [Character: TrieNode] = [:]
    var isEnd = false
}

class Trie {
    private let root = TrieNode()

    func insert(_ word: String) {
        var node = root
        for ch in word {
            if let next = node.children[ch] {
                node = next
            } else {
                let next = TrieNode()
                node.children[ch] = next
                node = next
            }
        }
        node.isEnd = true
    }

    func search(_ word: String) -> Bool {
        guard let node = walk(word) else { return false }
        return node.isEnd
    }

    func startsWith(_ prefix: String) -> Bool {
        return walk(prefix) != nil
    }

    func delete(_ word: String) -> Bool {
        return remove(root, Array(word), 0)
    }

    private func walk(_ text: String) -> TrieNode? {
        var node: TrieNode? = root
        for ch in text {
            node = node?.children[ch]
            if node == nil { return nil }
        }
        return node
    }

    private func remove(_ node: TrieNode, _ chars: [Character], _ depth: Int) -> Bool {
        if depth == chars.count {
            if !node.isEnd { return false }
            node.isEnd = false
        } else {
            let ch = chars[depth]
            guard let child = node.children[ch], remove(child, chars, depth + 1) else {
                return false
            }
            if child.children.isEmpty && !child.isEnd {
                node.children.removeValue(forKey: ch)
            }
        }
        return true
    }
}''',
    },
  ),
];
