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
  CodeTemplate(
    id: 'b-tree',
    title: 'B 树',
    english: 'B-Tree',
    summary: '多路平衡搜索树，节点满时分裂提升中位数',
    category: DemoCategory.structure,
    demoId: 'b-tree',
    codes: const <String, String>{
      'cpp': r'''#include <iostream>
#include <vector>
using namespace std;

// Order-4 B-tree: each node holds at most 3 keys and 4 children.
struct Node {
    vector<int> keys;
    vector<Node*> children;
    bool leaf = true;
};

class BTree {
    static const int MAX_KEYS = 3;
    Node* root = new Node();

    int lowerBound(const vector<int>& keys, int value) {
        int lo = 0, hi = (int)keys.size();
        while (lo < hi) {
            int mid = (lo + hi) / 2;
            if (keys[mid] < value) lo = mid + 1;
            else hi = mid;
        }
        return lo;
    }

    void splitChild(Node* parent, int index) {
        Node* child = parent->children[index];
        int mid = (int)child->keys.size() / 2;
        int promoted = child->keys[mid];
        Node* right = new Node();
        right->leaf = child->leaf;
        right->keys.assign(child->keys.begin() + mid + 1, child->keys.end());
        if (!child->leaf) {
            right->children.assign(child->children.begin() + mid + 1, child->children.end());
            child->children.resize(mid + 1);
        }
        child->keys.resize(mid);
        parent->keys.insert(parent->keys.begin() + index, promoted);
        parent->children.insert(parent->children.begin() + index + 1, right);
    }

public:
    void insert(int value) {
        if ((int)root->keys.size() == MAX_KEYS) {
            Node* newRoot = new Node();
            newRoot->leaf = false;
            newRoot->children.push_back(root);
            splitChild(newRoot, 0);
            root = newRoot;
        }
        Node* cur = root;
        while (!cur->leaf) {
            int i = lowerBound(cur->keys, value);
            if (i < (int)cur->keys.size() && cur->keys[i] == value) return;
            if ((int)cur->children[i]->keys.size() == MAX_KEYS) {
                splitChild(cur, i);
                i = lowerBound(cur->keys, value);
                if (i < (int)cur->keys.size() && cur->keys[i] == value) return;
            }
            cur = cur->children[i];
        }
        int pos = lowerBound(cur->keys, value);
        if (pos < (int)cur->keys.size() && cur->keys[pos] == value) return;
        cur->keys.insert(cur->keys.begin() + pos, value);
    }

    bool search(int value) const {
        Node* cur = root;
        while (cur) {
            int i = lowerBound(cur->keys, value);
            if (i < (int)cur->keys.size() && cur->keys[i] == value) return true;
            if (cur->leaf) return false;
            cur = cur->children[i];
        }
        return false;
    }
};''',
      'python':
          r'''# Order-4 B-tree: each node stores at most 3 keys and 4 children.
class Node:
    def __init__(self, leaf=True):
        self.leaf = leaf
        self.keys = []
        self.children = []


class BTree:
    MAX_KEYS = 3

    def __init__(self):
        self.root = Node()

    @staticmethod
    def lower_bound(keys, value):
        lo, hi = 0, len(keys)
        while lo < hi:
            mid = (lo + hi) // 2
            if keys[mid] < value:
                lo = mid + 1
            else:
                hi = mid
        return lo

    def split_child(self, parent, index):
        child = parent.children[index]
        mid = len(child.keys) // 2
        promoted = child.keys[mid]
        right = Node(child.leaf)
        right.keys = child.keys[mid + 1:]
        if not child.leaf:
            right.children = child.children[mid + 1:]
            child.children = child.children[:mid + 1]
        child.keys = child.keys[:mid]
        parent.keys.insert(index, promoted)
        parent.children.insert(index + 1, right)

    def insert(self, value):
        if len(self.root.keys) == self.MAX_KEYS:
            new_root = Node(leaf=False)
            new_root.children.append(self.root)
            self.split_child(new_root, 0)
            self.root = new_root
        cur = self.root
        while not cur.leaf:
            i = self.lower_bound(cur.keys, value)
            if i < len(cur.keys) and cur.keys[i] == value:
                return False
            if len(cur.children[i].keys) == self.MAX_KEYS:
                self.split_child(cur, i)
                i = self.lower_bound(cur.keys, value)
                if i < len(cur.keys) and cur.keys[i] == value:
                    return False
            cur = cur.children[i]
        pos = self.lower_bound(cur.keys, value)
        if pos < len(cur.keys) and cur.keys[pos] == value:
            return False
        cur.keys.insert(pos, value)
        return True

    def search(self, value):
        cur = self.root
        while cur is not None:
            i = self.lower_bound(cur.keys, value)
            if i < len(cur.keys) and cur.keys[i] == value:
                return True
            if cur.leaf:
                return False
            cur = cur.children[i]
        return False''',
      'java': r'''import java.util.ArrayList;
import java.util.List;

// Order-4 B-tree: each node stores at most 3 keys and 4 children.
class BTreeNode {
    List<Integer> keys = new ArrayList<>();
    List<BTreeNode> children = new ArrayList<>();
    boolean leaf;

    BTreeNode(boolean leaf) {
        this.leaf = leaf;
    }
}

public class BTree {
    private static final int MAX_KEYS = 3;
    private BTreeNode root = new BTreeNode(true);

    private int lowerBound(List<Integer> keys, int value) {
        int lo = 0;
        int hi = keys.size();
        while (lo < hi) {
            int mid = (lo + hi) / 2;
            if (keys.get(mid) < value) lo = mid + 1;
            else hi = mid;
        }
        return lo;
    }

    private void splitChild(BTreeNode parent, int index) {
        BTreeNode child = parent.children.get(index);
        int mid = child.keys.size() / 2;
        int promoted = child.keys.get(mid);
        BTreeNode right = new BTreeNode(child.leaf);
        right.keys.addAll(child.keys.subList(mid + 1, child.keys.size()));
        if (!child.leaf) {
            right.children.addAll(child.children.subList(mid + 1, child.children.size()));
            child.children = new ArrayList<>(child.children.subList(0, mid + 1));
        }
        child.keys = new ArrayList<>(child.keys.subList(0, mid));
        parent.keys.add(index, promoted);
        parent.children.add(index + 1, right);
    }

    public boolean insert(int value) {
        if (root.keys.size() == MAX_KEYS) {
            BTreeNode newRoot = new BTreeNode(false);
            newRoot.children.add(root);
            splitChild(newRoot, 0);
            root = newRoot;
        }
        BTreeNode cur = root;
        while (!cur.leaf) {
            int i = lowerBound(cur.keys, value);
            if (i < cur.keys.size() && cur.keys.get(i) == value) return false;
            if (cur.children.get(i).keys.size() == MAX_KEYS) {
                splitChild(cur, i);
                i = lowerBound(cur.keys, value);
                if (i < cur.keys.size() && cur.keys.get(i) == value) return false;
            }
            cur = cur.children.get(i);
        }
        int pos = lowerBound(cur.keys, value);
        if (pos < cur.keys.size() && cur.keys.get(pos) == value) return false;
        cur.keys.add(pos, value);
        return true;
    }

    public boolean search(int value) {
        BTreeNode cur = root;
        while (cur != null) {
            int i = lowerBound(cur.keys, value);
            if (i < cur.keys.size() && cur.keys.get(i) == value) return true;
            if (cur.leaf) return false;
            cur = cur.children.get(i);
        }
        return false;
    }
}''',
      'javascript':
          r'''// Order-4 B-tree: each node stores at most 3 keys and 4 children.
class BTreeNode {
  constructor(leaf = true) {
    this.leaf = leaf;
    this.keys = [];
    this.children = [];
  }
}

class BTree {
  constructor() {
    this.maxKeys = 3;
    this.root = new BTreeNode();
  }

  lowerBound(keys, value) {
    let lo = 0;
    let hi = keys.length;
    while (lo < hi) {
      const mid = (lo + hi) >> 1;
      if (keys[mid] < value) lo = mid + 1;
      else hi = mid;
    }
    return lo;
  }

  splitChild(parent, index) {
    const child = parent.children[index];
    const mid = child.keys.length >> 1;
    const promoted = child.keys[mid];
    const right = new BTreeNode(child.leaf);
    right.keys = child.keys.slice(mid + 1);
    if (!child.leaf) {
      right.children = child.children.slice(mid + 1);
      child.children = child.children.slice(0, mid + 1);
    }
    child.keys = child.keys.slice(0, mid);
    parent.keys.splice(index, 0, promoted);
    parent.children.splice(index + 1, 0, right);
  }

  insert(value) {
    if (this.root.keys.length === this.maxKeys) {
      const newRoot = new BTreeNode(false);
      newRoot.children.push(this.root);
      this.splitChild(newRoot, 0);
      this.root = newRoot;
    }
    let cur = this.root;
    while (!cur.leaf) {
      let i = this.lowerBound(cur.keys, value);
      if (i < cur.keys.length && cur.keys[i] === value) return false;
      if (cur.children[i].keys.length === this.maxKeys) {
        this.splitChild(cur, i);
        i = this.lowerBound(cur.keys, value);
        if (i < cur.keys.length && cur.keys[i] === value) return false;
      }
      cur = cur.children[i];
    }
    const pos = this.lowerBound(cur.keys, value);
    if (pos < cur.keys.length && cur.keys[pos] === value) return false;
    cur.keys.splice(pos, 0, value);
    return true;
  }

  search(value) {
    let cur = this.root;
    while (cur) {
      const i = this.lowerBound(cur.keys, value);
      if (i < cur.keys.length && cur.keys[i] === value) return true;
      if (cur.leaf) return false;
      cur = cur.children[i];
    }
    return false;
  }
}''',
      'go': r'''package btree

// Node is an order-4 B-tree node: at most 3 keys and 4 children.
type node struct {
	keys     []int
	children []*node
	leaf     bool
}

type btree struct {
	root *node
}

func newBTree() *btree {
	return &btree{root: &node{leaf: true}}
}

func lowerBound(keys []int, value int) int {
	lo, hi := 0, len(keys)
	for lo < hi {
		mid := (lo + hi) / 2
		if keys[mid] < value {
			lo = mid + 1
		} else {
			hi = mid
		}
	}
	return lo
}

func splitChild(parent *node, index int) {
	child := parent.children[index]
	mid := len(child.keys) / 2
	promoted := child.keys[mid]
	right := &node{leaf: child.leaf}
	right.keys = append([]int{}, child.keys[mid+1:]...)
	if !child.leaf {
		right.children = append([]*node{}, child.children[mid+1:]...)
		child.children = append([]*node{}, child.children[:mid+1]...)
	}
	child.keys = append([]int{}, child.keys[:mid]...)
	parent.keys = append(parent.keys, 0)
	copy(parent.keys[index+1:], parent.keys[index:])
	parent.keys[index] = promoted
	parent.children = append(parent.children, nil)
	copy(parent.children[index+2:], parent.children[index+1:])
	parent.children[index+1] = right
}

func (t *btree) insert(value int) bool {
	if len(t.root.keys) == 3 {
		newRoot := &node{leaf: false, children: []*node{t.root}}
		splitChild(newRoot, 0)
		t.root = newRoot
	}
	cur := t.root
	for !cur.leaf {
		i := lowerBound(cur.keys, value)
		if i < len(cur.keys) && cur.keys[i] == value {
			return false
		}
		if len(cur.children[i].keys) == 3 {
			splitChild(cur, i)
			i = lowerBound(cur.keys, value)
			if i < len(cur.keys) && cur.keys[i] == value {
				return false
			}
		}
		cur = cur.children[i]
	}
	pos := lowerBound(cur.keys, value)
	if pos < len(cur.keys) && cur.keys[pos] == value {
		return false
	}
	cur.keys = append(cur.keys, 0)
	copy(cur.keys[pos+1:], cur.keys[pos:])
	cur.keys[pos] = value
	return true
}

func (t *btree) search(value int) bool {
	cur := t.root
	for cur != nil {
		i := lowerBound(cur.keys, value)
		if i < len(cur.keys) && cur.keys[i] == value {
			return true
		}
		if cur.leaf {
			return false
		}
		cur = cur.children[i]
	}
	return false
}''',
      'php': r'''<?php
// Order-4 B-tree node with up to 3 keys and 4 children.
class BTreeNode {
    public array $keys = [];
    public array $children = [];
    public bool $leaf = true;

    public function __construct(bool $leaf = true) {
        $this->leaf = $leaf;
    }
}

class BTree {
    private const MAX_KEYS = 3;
    private BTreeNode $root;

    public function __construct() {
        $this->root = new BTreeNode();
    }

    private function lowerBound(array $keys, int $value): int {
        $lo = 0;
        $hi = count($keys);
        while ($lo < $hi) {
            $mid = intdiv($lo + $hi, 2);
            if ($keys[$mid] < $value) { $lo = $mid + 1; } else { $hi = $mid; }
        }
        return $lo;
    }

    private function splitChild(BTreeNode $parent, int $index): void {
        $child = $parent->children[$index];
        $mid = intdiv(count($child->keys), 2);
        $promoted = $child->keys[$mid];
        $right = new BTreeNode($child->leaf);
        $right->keys = array_slice($child->keys, $mid + 1);
        if (!$child->leaf) {
            $right->children = array_slice($child->children, $mid + 1);
            $child->children = array_slice($child->children, 0, $mid + 1);
        }
        $child->keys = array_slice($child->keys, 0, $mid);
        array_splice($parent->keys, $index, 0, [$promoted]);
        array_splice($parent->children, $index + 1, 0, [$right]);
    }

    public function insert(int $value): bool {
        if (count($this->root->keys) === self::MAX_KEYS) {
            $newRoot = new BTreeNode(false);
            $newRoot->children[] = $this->root;
            $this->splitChild($newRoot, 0);
            $this->root = $newRoot;
        }
        $cur = $this->root;
        while (!$cur->leaf) {
            $i = $this->lowerBound($cur->keys, $value);
            if ($i < count($cur->keys) && $cur->keys[$i] === $value) return false;
            if (count($cur->children[$i]->keys) === self::MAX_KEYS) {
                $this->splitChild($cur, $i);
                $i = $this->lowerBound($cur->keys, $value);
                if ($i < count($cur->keys) && $cur->keys[$i] === $value) return false;
            }
            $cur = $cur->children[$i];
        }
        $pos = $this->lowerBound($cur->keys, $value);
        if ($pos < count($cur->keys) && $cur->keys[$pos] === $value) return false;
        array_splice($cur->keys, $pos, 0, [$value]);
        return true;
    }

    public function search(int $value): bool {
        $cur = $this->root;
        while ($cur !== null) {
            $i = $this->lowerBound($cur->keys, $value);
            if ($i < count($cur->keys) && $cur->keys[$i] === $value) return true;
            if ($cur->leaf) return false;
            $cur = $cur->children[$i];
        }
        return false;
    }
}''',
      'typescript': r'''export type BTreeKey = number;

class BTreeNode {
  keys: BTreeKey[] = [];
  children: BTreeNode[] = [];
  constructor(public leaf: boolean = true) {}
}

export class BTree {
  private static readonly MAX_KEYS = 3;
  private root = new BTreeNode();

  private lowerBound(keys: BTreeKey[], value: BTreeKey): number {
    let lo = 0;
    let hi = keys.length;
    while (lo < hi) {
      const mid = (lo + hi) >> 1;
      if (keys[mid] < value) lo = mid + 1;
      else hi = mid;
    }
    return lo;
  }

  private splitChild(parent: BTreeNode, index: number): void {
    const child = parent.children[index];
    const mid = child.keys.length >> 1;
    const promoted = child.keys[mid];
    const right = new BTreeNode(child.leaf);
    right.keys = child.keys.slice(mid + 1);
    if (!child.leaf) {
      right.children = child.children.slice(mid + 1);
      child.children = child.children.slice(0, mid + 1);
    }
    child.keys = child.keys.slice(0, mid);
    parent.keys.splice(index, 0, promoted);
    parent.children.splice(index + 1, 0, right);
  }

  insert(value: BTreeKey): boolean {
    if (this.root.keys.length === BTree.MAX_KEYS) {
      const newRoot = new BTreeNode(false);
      newRoot.children.push(this.root);
      this.splitChild(newRoot, 0);
      this.root = newRoot;
    }
    let cur = this.root;
    while (!cur.leaf) {
      let i = this.lowerBound(cur.keys, value);
      if (i < cur.keys.length && cur.keys[i] === value) return false;
      if (cur.children[i].keys.length === BTree.MAX_KEYS) {
        this.splitChild(cur, i);
        i = this.lowerBound(cur.keys, value);
        if (i < cur.keys.length && cur.keys[i] === value) return false;
      }
      cur = cur.children[i];
    }
    const pos = this.lowerBound(cur.keys, value);
    if (pos < cur.keys.length && cur.keys[pos] === value) return false;
    cur.keys.splice(pos, 0, value);
    return true;
  }

  search(value: BTreeKey): boolean {
    let cur: BTreeNode | null = this.root;
    while (cur !== null) {
      const i = this.lowerBound(cur.keys, value);
      if (i < cur.keys.length && cur.keys[i] === value) return true;
      if (cur.leaf) return false;
      cur = cur.children[i];
    }
    return false;
  }
}''',
      'ruby': r'''# Order-4 B-tree node: at most 3 keys and 4 children.
class BTreeNode
  attr_accessor :keys, :children, :leaf

  def initialize(leaf = true)
    @leaf = leaf
    @keys = []
    @children = []
  end
end

class BTree
  MAX_KEYS = 3

  def initialize
    @root = BTreeNode.new
  end

  def lower_bound(keys, value)
    lo = 0
    hi = keys.length
    while lo < hi
      mid = (lo + hi) / 2
      if keys[mid] < value
        lo = mid + 1
      else
        hi = mid
      end
    end
    lo
  end

  def split_child(parent, index)
    child = parent.children[index]
    mid = child.keys.length / 2
    promoted = child.keys[mid]
    right = BTreeNode.new(child.leaf)
    right.keys = child.keys[mid + 1..] || []
    unless child.leaf
      right.children = child.children[mid + 1..] || []
      child.children = child.children[0, mid + 1]
    end
    child.keys = child.keys[0, mid]
    parent.keys.insert(index, promoted)
    parent.children.insert(index + 1, right)
  end

  def insert(value)
    if @root.keys.length == MAX_KEYS
      new_root = BTreeNode.new(false)
      new_root.children << @root
      split_child(new_root, 0)
      @root = new_root
    end
    cur = @root
    until cur.leaf
      i = lower_bound(cur.keys, value)
      return false if i < cur.keys.length && cur.keys[i] == value
      if cur.children[i].keys.length == MAX_KEYS
        split_child(cur, i)
        i = lower_bound(cur.keys, value)
        return false if i < cur.keys.length && cur.keys[i] == value
      end
      cur = cur.children[i]
    end
    pos = lower_bound(cur.keys, value)
    return false if pos < cur.keys.length && cur.keys[pos] == value
    cur.keys.insert(pos, value)
    true
  end

  def search(value)
    cur = @root
    while cur
      i = lower_bound(cur.keys, value)
      return true if i < cur.keys.length && cur.keys[i] == value
      return false if cur.leaf
      cur = cur.children[i]
    end
    false
  end
end''',
      'rust': r'''fn lower_bound(keys: &[i32], value: i32) -> usize {
    let mut lo = 0;
    let mut hi = keys.len();
    while lo < hi {
        let mid = (lo + hi) / 2;
        if keys[mid] < value {
            lo = mid + 1;
        } else {
            hi = mid;
        }
    }
    lo
}

struct Node {
    keys: Vec<i32>,
    children: Vec<Box<Node>>,
    leaf: bool,
}

impl Node {
    fn new(leaf: bool) -> Self {
        Node { keys: Vec::new(), children: Vec::new(), leaf }
    }
}

struct BTree {
    root: Box<Node>,
}

impl BTree {
    fn new() -> Self {
        BTree { root: Box::new(Node::new(true)) }
    }

    fn split_child(keys: &mut Vec<i32>, children: &mut Vec<Box<Node>>, index: usize) {
        let child = &mut children[index];
        let mid = child.keys.len() / 2;
        let promoted = child.keys.remove(mid);
        let right_keys = child.keys.split_off(mid);
        let right_children = if child.leaf {
            Vec::new()
        } else {
            child.children.split_off(mid + 1)
        };
        let right = Node { keys: right_keys, children: right_children, leaf: child.leaf };
        keys.insert(index, promoted);
        children.insert(index + 1, Box::new(right));
    }

    fn insert(&mut self, value: i32) -> bool {
        if self.root.keys.len() == 3 {
            let old = std::mem::replace(&mut self.root, Box::new(Node::new(false)));
            let mut children = vec![old];
            let mut keys = Vec::new();
            BTree::split_child(&mut keys, &mut children, 0);
            self.root = Box::new(Node { keys, children, leaf: false });
        }
        let mut cur = &mut self.root;
        while !cur.leaf {
            let mut i = lower_bound(&cur.keys, value);
            if i < cur.keys.len() && cur.keys[i] == value {
                return false;
            }
            if cur.children[i].keys.len() == 3 {
                let Node { keys, children, .. } = cur.as_mut();
                BTree::split_child(keys, children, i);
                i = lower_bound(keys, value);
                if i < keys.len() && keys[i] == value {
                    return false;
                }
            }
            cur = cur.children[i].as_mut();
        }
        let pos = lower_bound(&cur.keys, value);
        if pos < cur.keys.len() && cur.keys[pos] == value {
            return false;
        }
        cur.keys.insert(pos, value);
        true
    }

    fn search(&self, value: i32) -> bool {
        let mut cur = Some(&self.root);
        while let Some(node) = cur {
            let i = lower_bound(&node.keys, value);
            if i < node.keys.len() && node.keys[i] == value {
                return true;
            }
            if node.leaf {
                return false;
            }
            cur = Some(&node.children[i]);
        }
        false
    }
}''',
      'kotlin': r'''class BTreeNode(val leaf: Boolean = true) {
    val keys = mutableListOf<Int>()
    val children = mutableListOf<BTreeNode>()
}

class BTree {
    private var root = BTreeNode()
    private val maxKeys = 3

    private fun lowerBound(keys: List<Int>, value: Int): Int {
        var lo = 0
        var hi = keys.size
        while (lo < hi) {
            val mid = (lo + hi) / 2
            if (keys[mid] < value) lo = mid + 1 else hi = mid
        }
        return lo
    }

    private fun splitChild(parent: BTreeNode, index: Int) {
        val child = parent.children[index]
        val mid = child.keys.size / 2
        val promoted = child.keys[mid]
        val right = BTreeNode(child.leaf)
        right.keys.addAll(child.keys.subList(mid + 1, child.keys.size))
        if (!child.leaf) {
            right.children.addAll(child.children.subList(mid + 1, child.children.size))
            while (child.children.size > mid + 1) child.children.removeAt(child.children.size - 1)
        }
        while (child.keys.size > mid) child.keys.removeAt(child.keys.size - 1)
        parent.keys.add(index, promoted)
        parent.children.add(index + 1, right)
    }

    fun insert(value: Int): Boolean {
        if (root.keys.size == maxKeys) {
            val newRoot = BTreeNode(false)
            newRoot.children.add(root)
            splitChild(newRoot, 0)
            root = newRoot
        }
        var cur = root
        while (!cur.leaf) {
            var i = lowerBound(cur.keys, value)
            if (i < cur.keys.size && cur.keys[i] == value) return false
            if (cur.children[i].keys.size == maxKeys) {
                splitChild(cur, i)
                i = lowerBound(cur.keys, value)
                if (i < cur.keys.size && cur.keys[i] == value) return false
            }
            cur = cur.children[i]
        }
        val pos = lowerBound(cur.keys, value)
        if (pos < cur.keys.size && cur.keys[pos] == value) return false
        cur.keys.add(pos, value)
        return true
    }

    fun search(value: Int): Boolean {
        var cur: BTreeNode? = root
        while (cur != null) {
            val i = lowerBound(cur.keys, value)
            if (i < cur.keys.size && cur.keys[i] == value) return true
            if (cur.leaf) return false
            cur = cur.children[i]
        }
        return false
    }
}''',
      'swift': r'''class BTreeNode {
    var keys: [Int] = []
    var children: [BTreeNode] = []
    let leaf: Bool

    init(leaf: Bool = true) {
        self.leaf = leaf
    }
}

class BTree {
    private let maxKeys = 3
    private var root = BTreeNode()

    private func lowerBound(_ keys: [Int], _ value: Int) -> Int {
        var lo = 0
        var hi = keys.count
        while lo < hi {
            let mid = (lo + hi) / 2
            if keys[mid] < value { lo = mid + 1 } else { hi = mid }
        }
        return lo
    }

    private func splitChild(_ parent: BTreeNode, _ index: Int) {
        let child = parent.children[index]
        let mid = child.keys.count / 2
        let promoted = child.keys[mid]
        let right = BTreeNode(leaf: child.leaf)
        right.keys = Array(child.keys[(mid + 1)...])
        if !child.leaf {
            right.children = Array(child.children[(mid + 1)...])
            child.children = Array(child.children[0...mid])
        }
        child.keys = Array(child.keys[0..<mid])
        parent.keys.insert(promoted, at: index)
        parent.children.insert(right, at: index + 1)
    }

    @discardableResult
    func insert(_ value: Int) -> Bool {
        if root.keys.count == maxKeys {
            let newRoot = BTreeNode(leaf: false)
            newRoot.children.append(root)
            splitChild(newRoot, 0)
            root = newRoot
        }
        var cur = root
        while !cur.leaf {
            var i = lowerBound(cur.keys, value)
            if i < cur.keys.count && cur.keys[i] == value { return false }
            if cur.children[i].keys.count == maxKeys {
                splitChild(cur, i)
                i = lowerBound(cur.keys, value)
                if i < cur.keys.count && cur.keys[i] == value { return false }
            }
            cur = cur.children[i]
        }
        let pos = lowerBound(cur.keys, value)
        if pos < cur.keys.count && cur.keys[pos] == value { return false }
        cur.keys.insert(value, at: pos)
        return true
    }

    func search(_ value: Int) -> Bool {
        var cur: BTreeNode? = root
        while let node = cur {
            let i = lowerBound(node.keys, value)
            if i < node.keys.count && node.keys[i] == value { return true }
            if node.leaf { return false }
            cur = node.children[i]
        }
        return false
    }
}''',
    },
  ),
  CodeTemplate(
    id: 'b-plus-tree',
    title: 'B+ 树',
    english: 'B+ Tree',
    summary: '内部节点只存分隔键，叶子链表支持范围查询',
    category: DemoCategory.structure,
    demoId: 'b-plus-tree',
    codes: const <String, String>{
      'cpp': r'''#include <vector>
using namespace std;

// Order-4 B+ tree: internal nodes route, leaves hold keys and next links.
struct Node {
    vector<int> keys;
    vector<Node*> children;
    Node* next = nullptr;
    bool leaf = true;
};

class BPlusTree {
    static const int MAX_KEYS = 3;
    Node* root = new Node();

    static int lowerBound(const vector<int>& keys, int value) {
        int lo = 0, hi = (int)keys.size();
        while (lo < hi) {
            int mid = (lo + hi) / 2;
            if (keys[mid] < value) lo = mid + 1;
            else hi = mid;
        }
        return lo;
    }

    static int upperBound(const vector<int>& keys, int value) {
        int lo = 0, hi = (int)keys.size();
        while (lo < hi) {
            int mid = (lo + hi) / 2;
            if (keys[mid] <= value) lo = mid + 1;
            else hi = mid;
        }
        return lo;
    }

    static Node* splitLeaf(Node* leaf) {
        int mid = (int)leaf->keys.size() / 2;
        Node* right = new Node();
        right->keys.assign(leaf->keys.begin() + mid, leaf->keys.end());
        leaf->keys.resize(mid);
        right->next = leaf->next;
        leaf->next = right;
        return right;
    }

    static Node* splitInternal(Node* node, int& promoted) {
        int mid = (int)node->keys.size() / 2;
        promoted = node->keys[mid];
        Node* right = new Node();
        right->leaf = false;
        right->keys.assign(node->keys.begin() + mid + 1, node->keys.end());
        right->children.assign(node->children.begin() + mid + 1, node->children.end());
        node->keys.resize(mid);
        node->children.resize(mid + 1);
        return right;
    }

public:
    bool insert(int value) {
        vector<pair<Node*, int>> path;
        Node* cur = root;
        while (!cur->leaf) {
            int i = upperBound(cur->keys, value);
            path.push_back({cur, i});
            cur = cur->children[i];
        }
        int pos = lowerBound(cur->keys, value);
        if (pos < (int)cur->keys.size() && cur->keys[pos] == value) return false;
        cur->keys.insert(cur->keys.begin() + pos, value);
        Node* node = cur;
        while ((int)node->keys.size() > MAX_KEYS) {
            int promoted = 0;
            Node* right = node->leaf ? splitLeaf(node) : splitInternal(node, promoted);
            if (node->leaf) promoted = right->keys.front();
            if (path.empty()) {
                Node* newRoot = new Node();
                newRoot->leaf = false;
                newRoot->keys.push_back(promoted);
                newRoot->children = {node, right};
                root = newRoot;
                break;
            }
            auto entry = path.back();
            path.pop_back();
            Node* parent = entry.first;
            int index = entry.second;
            parent->keys.insert(parent->keys.begin() + index, promoted);
            parent->children.insert(parent->children.begin() + index + 1, right);
            node = parent;
        }
        return true;
    }

    bool search(int value) const {
        Node* cur = root;
        while (!cur->leaf) cur = cur->children[upperBound(cur->keys, value)];
        int pos = lowerBound(cur->keys, value);
        return pos < (int)cur->keys.size() && cur->keys[pos] == value;
    }

    void rangeQuery(int lo, int hi, vector<int>& out) const {
        Node* cur = root;
        while (!cur->leaf) cur = cur->children[upperBound(cur->keys, lo)];
        while (cur) {
            for (int key : cur->keys) {
                if (key >= lo && key <= hi) out.push_back(key);
            }
            if (!cur->keys.empty() && cur->keys.back() > hi) break;
            cur = cur->next;
        }
    }
};''',
      'python': r'''# Order-4 B+ tree: internal nodes route, leaves hold keys and next links.
class Node:
    def __init__(self, leaf=True):
        self.leaf = leaf
        self.keys = []
        self.children = []
        self.next = None


class BPlusTree:
    MAX_KEYS = 3

    def __init__(self):
        self.root = Node()

    @staticmethod
    def lower_bound(keys, value):
        lo, hi = 0, len(keys)
        while lo < hi:
            mid = (lo + hi) // 2
            if keys[mid] < value:
                lo = mid + 1
            else:
                hi = mid
        return lo

    @staticmethod
    def upper_bound(keys, value):
        lo, hi = 0, len(keys)
        while lo < hi:
            mid = (lo + hi) // 2
            if keys[mid] <= value:
                lo = mid + 1
            else:
                hi = mid
        return lo

    def split_leaf(self, leaf):
        mid = len(leaf.keys) // 2
        right = Node(True)
        right.keys = leaf.keys[mid:]
        leaf.keys = leaf.keys[:mid]
        right.next = leaf.next
        leaf.next = right
        return right

    def split_internal(self, node):
        mid = len(node.keys) // 2
        promoted = node.keys[mid]
        right = Node(False)
        right.keys = node.keys[mid + 1:]
        right.children = node.children[mid + 1:]
        node.keys = node.keys[:mid]
        node.children = node.children[:mid + 1]
        return right, promoted

    def insert(self, value):
        path = []
        cur = self.root
        while not cur.leaf:
            i = self.upper_bound(cur.keys, value)
            path.append((cur, i))
            cur = cur.children[i]
        pos = self.lower_bound(cur.keys, value)
        if pos < len(cur.keys) and cur.keys[pos] == value:
            return False
        cur.keys.insert(pos, value)
        node = cur
        while len(node.keys) > self.MAX_KEYS:
            if node.leaf:
                right = self.split_leaf(node)
                promoted = right.keys[0]
            else:
                right, promoted = self.split_internal(node)
            if not path:
                new_root = Node(False)
                new_root.keys = [promoted]
                new_root.children = [node, right]
                self.root = new_root
                break
            parent, index = path.pop()
            parent.keys.insert(index, promoted)
            parent.children.insert(index + 1, right)
            node = parent
        return True

    def search(self, value):
        cur = self.root
        while not cur.leaf:
            cur = cur.children[self.upper_bound(cur.keys, value)]
        pos = self.lower_bound(cur.keys, value)
        return pos < len(cur.keys) and cur.keys[pos] == value

    def range_query(self, lo, hi):
        out = []
        cur = self.root
        while not cur.leaf:
            cur = cur.children[self.upper_bound(cur.keys, lo)]
        while cur is not None:
            for key in cur.keys:
                if lo <= key <= hi:
                    out.append(key)
            if cur.keys and cur.keys[-1] > hi:
                break
            cur = cur.next
        return out''',
      'java': r'''import java.util.ArrayList;
import java.util.List;

// Order-4 B+ tree: internal nodes route, leaves hold keys and next links.
class BPlusNode {
    List<Integer> keys = new ArrayList<>();
    List<BPlusNode> children = new ArrayList<>();
    BPlusNode next;
    boolean leaf;

    BPlusNode(boolean leaf) {
        this.leaf = leaf;
    }
}

public class BPlusTree {
    private static final int MAX_KEYS = 3;
    private BPlusNode root = new BPlusNode(true);

    private static int lowerBound(List<Integer> keys, int value) {
        int lo = 0;
        int hi = keys.size();
        while (lo < hi) {
            int mid = (lo + hi) / 2;
            if (keys.get(mid) < value) lo = mid + 1;
            else hi = mid;
        }
        return lo;
    }

    private static int upperBound(List<Integer> keys, int value) {
        int lo = 0;
        int hi = keys.size();
        while (lo < hi) {
            int mid = (lo + hi) / 2;
            if (keys.get(mid) <= value) lo = mid + 1;
            else hi = mid;
        }
        return lo;
    }

    private BPlusNode splitLeaf(BPlusNode leaf) {
        int mid = leaf.keys.size() / 2;
        BPlusNode right = new BPlusNode(true);
        right.keys.addAll(leaf.keys.subList(mid, leaf.keys.size()));
        leaf.keys = new ArrayList<>(leaf.keys.subList(0, mid));
        right.next = leaf.next;
        leaf.next = right;
        return right;
    }

    private BPlusNode splitInternal(BPlusNode node, int[] promoted) {
        int mid = node.keys.size() / 2;
        promoted[0] = node.keys.get(mid);
        BPlusNode right = new BPlusNode(false);
        right.keys.addAll(node.keys.subList(mid + 1, node.keys.size()));
        right.children.addAll(node.children.subList(mid + 1, node.children.size()));
        node.keys = new ArrayList<>(node.keys.subList(0, mid));
        node.children = new ArrayList<>(node.children.subList(0, mid + 1));
        return right;
    }

    public boolean insert(int value) {
        List<BPlusNode> parents = new ArrayList<>();
        List<Integer> indexes = new ArrayList<>();
        BPlusNode cur = root;
        while (!cur.leaf) {
            int i = upperBound(cur.keys, value);
            parents.add(cur);
            indexes.add(i);
            cur = cur.children.get(i);
        }
        int pos = lowerBound(cur.keys, value);
        if (pos < cur.keys.size() && cur.keys.get(pos) == value) return false;
        cur.keys.add(pos, value);
        BPlusNode node = cur;
        while (node.keys.size() > MAX_KEYS) {
            int[] promoted = new int[1];
            BPlusNode right;
            if (node.leaf) {
                right = splitLeaf(node);
                promoted[0] = right.keys.get(0);
            } else {
                right = splitInternal(node, promoted);
            }
            if (parents.isEmpty()) {
                BPlusNode newRoot = new BPlusNode(false);
                newRoot.keys.add(promoted[0]);
                newRoot.children.add(node);
                newRoot.children.add(right);
                root = newRoot;
                break;
            }
            BPlusNode parent = parents.remove(parents.size() - 1);
            int index = indexes.remove(indexes.size() - 1);
            parent.keys.add(index, promoted[0]);
            parent.children.add(index + 1, right);
            node = parent;
        }
        return true;
    }

    public boolean search(int value) {
        BPlusNode cur = root;
        while (!cur.leaf) cur = cur.children.get(upperBound(cur.keys, value));
        int pos = lowerBound(cur.keys, value);
        return pos < cur.keys.size() && cur.keys.get(pos) == value;
    }

    public List<Integer> rangeQuery(int lo, int hi) {
        List<Integer> out = new ArrayList<>();
        BPlusNode cur = root;
        while (!cur.leaf) cur = cur.children.get(upperBound(cur.keys, lo));
        while (cur != null) {
            for (int key : cur.keys) {
                if (key >= lo && key <= hi) out.add(key);
            }
            if (!cur.keys.isEmpty() && cur.keys.get(cur.keys.size() - 1) > hi) break;
            cur = cur.next;
        }
        return out;
    }
}''',
      'javascript': r'''// Order-4 B+ tree: internal nodes route, leaves hold keys and next links.
class BPlusNode {
  constructor(leaf = true) {
    this.leaf = leaf;
    this.keys = [];
    this.children = [];
    this.next = null;
  }
}

class BPlusTree {
  constructor() {
    this.maxKeys = 3;
    this.root = new BPlusNode();
  }

  lowerBound(keys, value) {
    let lo = 0;
    let hi = keys.length;
    while (lo < hi) {
      const mid = (lo + hi) >> 1;
      if (keys[mid] < value) lo = mid + 1;
      else hi = mid;
    }
    return lo;
  }

  upperBound(keys, value) {
    let lo = 0;
    let hi = keys.length;
    while (lo < hi) {
      const mid = (lo + hi) >> 1;
      if (keys[mid] <= value) lo = mid + 1;
      else hi = mid;
    }
    return lo;
  }

  splitLeaf(leaf) {
    const mid = leaf.keys.length >> 1;
    const right = new BPlusNode(true);
    right.keys = leaf.keys.slice(mid);
    leaf.keys = leaf.keys.slice(0, mid);
    right.next = leaf.next;
    leaf.next = right;
    return right;
  }

  splitInternal(node) {
    const mid = node.keys.length >> 1;
    const promoted = node.keys[mid];
    const right = new BPlusNode(false);
    right.keys = node.keys.slice(mid + 1);
    right.children = node.children.slice(mid + 1);
    node.keys = node.keys.slice(0, mid);
    node.children = node.children.slice(0, mid + 1);
    return { right, promoted };
  }

  insert(value) {
    const path = [];
    let cur = this.root;
    while (!cur.leaf) {
      const i = this.upperBound(cur.keys, value);
      path.push({ parent: cur, index: i });
      cur = cur.children[i];
    }
    const pos = this.lowerBound(cur.keys, value);
    if (pos < cur.keys.length && cur.keys[pos] === value) return false;
    cur.keys.splice(pos, 0, value);
    let node = cur;
    while (node.keys.length > this.maxKeys) {
      let right;
      let promoted;
      if (node.leaf) {
        right = this.splitLeaf(node);
        promoted = right.keys[0];
      } else {
        const split = this.splitInternal(node);
        right = split.right;
        promoted = split.promoted;
      }
      if (path.length === 0) {
        const newRoot = new BPlusNode(false);
        newRoot.keys.push(promoted);
        newRoot.children.push(node, right);
        this.root = newRoot;
        break;
      }
      const { parent, index } = path.pop();
      parent.keys.splice(index, 0, promoted);
      parent.children.splice(index + 1, 0, right);
      node = parent;
    }
    return true;
  }

  search(value) {
    let cur = this.root;
    while (!cur.leaf) cur = cur.children[this.upperBound(cur.keys, value)];
    const pos = this.lowerBound(cur.keys, value);
    return pos < cur.keys.length && cur.keys[pos] === value;
  }

  rangeQuery(lo, hi) {
    const out = [];
    let cur = this.root;
    while (!cur.leaf) cur = cur.children[this.upperBound(cur.keys, lo)];
    while (cur) {
      for (const key of cur.keys) {
        if (key >= lo && key <= hi) out.push(key);
      }
      if (cur.keys.length > 0 && cur.keys[cur.keys.length - 1] > hi) break;
      cur = cur.next;
    }
    return out;
  }
}''',
      'go': r'''package bplustree

// Node is an order-4 B+ tree node; only leaves store real keys.
type node struct {
	keys     []int
	children []*node
	next     *node
	leaf     bool
}

type bplusTree struct {
	root *node
}

func newBPlusTree() *bplusTree {
	return &bplusTree{root: &node{leaf: true}}
}

func lowerBound(keys []int, value int) int {
	lo, hi := 0, len(keys)
	for lo < hi {
		mid := (lo + hi) / 2
		if keys[mid] < value {
			lo = mid + 1
		} else {
			hi = mid
		}
	}
	return lo
}

func upperBound(keys []int, value int) int {
	lo, hi := 0, len(keys)
	for lo < hi {
		mid := (lo + hi) / 2
		if keys[mid] <= value {
			lo = mid + 1
		} else {
			hi = mid
		}
	}
	return lo
}

func splitLeaf(leaf *node) *node {
	mid := len(leaf.keys) / 2
	right := &node{leaf: true}
	right.keys = append([]int{}, leaf.keys[mid:]...)
	leaf.keys = append([]int{}, leaf.keys[:mid]...)
	right.next = leaf.next
	leaf.next = right
	return right
}

func splitInternal(n *node) (*node, int) {
	mid := len(n.keys) / 2
	promoted := n.keys[mid]
	right := &node{leaf: false}
	right.keys = append([]int{}, n.keys[mid+1:]...)
	right.children = append([]*node{}, n.children[mid+1:]...)
	n.keys = append([]int{}, n.keys[:mid]...)
	n.children = append([]*node{}, n.children[:mid+1]...)
	return right, promoted
}

func (t *bplusTree) insert(value int) bool {
	type entry struct {
		parent *node
		index  int
	}
	path := []entry{}
	cur := t.root
	for !cur.leaf {
		i := upperBound(cur.keys, value)
		path = append(path, entry{cur, i})
		cur = cur.children[i]
	}
	pos := lowerBound(cur.keys, value)
	if pos < len(cur.keys) && cur.keys[pos] == value {
		return false
	}
	cur.keys = append(cur.keys, 0)
	copy(cur.keys[pos+1:], cur.keys[pos:])
	cur.keys[pos] = value
	node := cur
	for len(node.keys) > 3 {
		var right *node
		var promoted int
		if node.leaf {
			right = splitLeaf(node)
			promoted = right.keys[0]
		} else {
			right, promoted = splitInternal(node)
		}
		if len(path) == 0 {
			newRoot := &node{leaf: false, keys: []int{promoted}, children: []*node{node, right}}
			t.root = newRoot
			break
		}
		last := path[len(path)-1]
		path = path[:len(path)-1]
		parent := last.parent
		parent.keys = append(parent.keys, 0)
		copy(parent.keys[last.index+1:], parent.keys[last.index:])
		parent.keys[last.index] = promoted
		parent.children = append(parent.children, nil)
		copy(parent.children[last.index+2:], parent.children[last.index+1:])
		parent.children[last.index+1] = right
		node = parent
	}
	return true
}

func (t *bplusTree) search(value int) bool {
	cur := t.root
	for !cur.leaf {
		cur = cur.children[upperBound(cur.keys, value)]
	}
	pos := lowerBound(cur.keys, value)
	return pos < len(cur.keys) && cur.keys[pos] == value
}

func (t *bplusTree) rangeQuery(lo, hi int) []int {
	out := []int{}
	cur := t.root
	for !cur.leaf {
		cur = cur.children[upperBound(cur.keys, lo)]
	}
	for cur != nil {
		for _, key := range cur.keys {
			if key >= lo && key <= hi {
				out = append(out, key)
			}
		}
		if len(cur.keys) > 0 && cur.keys[len(cur.keys)-1] > hi {
			break
		}
		cur = cur.next
	}
	return out
}''',
      'php': r'''<?php
// Order-4 B+ tree node: internal nodes route, leaves hold keys and next links.
class BPlusNode {
    public array $keys = [];
    public array $children = [];
    public ?BPlusNode $next = null;
    public bool $leaf = true;

    public function __construct(bool $leaf = true) {
        $this->leaf = $leaf;
    }
}

class BPlusTree {
    private const MAX_KEYS = 3;
    private BPlusNode $root;

    public function __construct() {
        $this->root = new BPlusNode();
    }

    private static function lowerBound(array $keys, int $value): int {
        $lo = 0;
        $hi = count($keys);
        while ($lo < $hi) {
            $mid = intdiv($lo + $hi, 2);
            if ($keys[$mid] < $value) { $lo = $mid + 1; } else { $hi = $mid; }
        }
        return $lo;
    }

    private static function upperBound(array $keys, int $value): int {
        $lo = 0;
        $hi = count($keys);
        while ($lo < $hi) {
            $mid = intdiv($lo + $hi, 2);
            if ($keys[$mid] <= $value) { $lo = $mid + 1; } else { $hi = $mid; }
        }
        return $lo;
    }

    private function splitLeaf(BPlusNode $leaf): BPlusNode {
        $mid = intdiv(count($leaf->keys), 2);
        $right = new BPlusNode(true);
        $right->keys = array_slice($leaf->keys, $mid);
        $leaf->keys = array_slice($leaf->keys, 0, $mid);
        $right->next = $leaf->next;
        $leaf->next = $right;
        return $right;
    }

    private function splitInternal(BPlusNode $node): array {
        $mid = intdiv(count($node->keys), 2);
        $promoted = $node->keys[$mid];
        $right = new BPlusNode(false);
        $right->keys = array_slice($node->keys, $mid + 1);
        $right->children = array_slice($node->children, $mid + 1);
        $node->keys = array_slice($node->keys, 0, $mid);
        $node->children = array_slice($node->children, 0, $mid + 1);
        return [$right, $promoted];
    }

    public function insert(int $value): bool {
        $path = [];
        $cur = $this->root;
        while (!$cur->leaf) {
            $i = self::upperBound($cur->keys, $value);
            $path[] = [$cur, $i];
            $cur = $cur->children[$i];
        }
        $pos = self::lowerBound($cur->keys, $value);
        if ($pos < count($cur->keys) && $cur->keys[$pos] === $value) return false;
        array_splice($cur->keys, $pos, 0, [$value]);
        $node = $cur;
        while (count($node->keys) > self::MAX_KEYS) {
            if ($node->leaf) {
                $right = $this->splitLeaf($node);
                $promoted = $right->keys[0];
            } else {
                [$right, $promoted] = $this->splitInternal($node);
            }
            if (count($path) === 0) {
                $newRoot = new BPlusNode(false);
                $newRoot->keys = [$promoted];
                $newRoot->children = [$node, $right];
                $this->root = $newRoot;
                break;
            }
            [$parent, $index] = array_pop($path);
            array_splice($parent->keys, $index, 0, [$promoted]);
            array_splice($parent->children, $index + 1, 0, [$right]);
            $node = $parent;
        }
        return true;
    }

    public function search(int $value): bool {
        $cur = $this->root;
        while (!$cur->leaf) {
            $cur = $cur->children[self::upperBound($cur->keys, $value)];
        }
        $pos = self::lowerBound($cur->keys, $value);
        return $pos < count($cur->keys) && $cur->keys[$pos] === $value;
    }

    public function rangeQuery(int $lo, int $hi): array {
        $out = [];
        $cur = $this->root;
        while (!$cur->leaf) {
            $cur = $cur->children[self::upperBound($cur->keys, $lo)];
        }
        while ($cur !== null) {
            foreach ($cur->keys as $key) {
                if ($key >= $lo && $key <= $hi) $out[] = $key;
            }
            if (count($cur->keys) > 0 && $cur->keys[count($cur->keys) - 1] > $hi) break;
            $cur = $cur->next;
        }
        return $out;
    }
}''',
      'typescript': r'''export type BPlusKey = number;

class BPlusNode {
  keys: BPlusKey[] = [];
  children: BPlusNode[] = [];
  next: BPlusNode | null = null;
  constructor(public leaf: boolean = true) {}
}

export class BPlusTree {
  private static readonly MAX_KEYS = 3;
  private root = new BPlusNode();

  private lowerBound(keys: BPlusKey[], value: BPlusKey): number {
    let lo = 0;
    let hi = keys.length;
    while (lo < hi) {
      const mid = (lo + hi) >> 1;
      if (keys[mid] < value) lo = mid + 1;
      else hi = mid;
    }
    return lo;
  }

  private upperBound(keys: BPlusKey[], value: BPlusKey): number {
    let lo = 0;
    let hi = keys.length;
    while (lo < hi) {
      const mid = (lo + hi) >> 1;
      if (keys[mid] <= value) lo = mid + 1;
      else hi = mid;
    }
    return lo;
  }

  private splitLeaf(leaf: BPlusNode): BPlusNode {
    const mid = leaf.keys.length >> 1;
    const right = new BPlusNode(true);
    right.keys = leaf.keys.slice(mid);
    leaf.keys = leaf.keys.slice(0, mid);
    right.next = leaf.next;
    leaf.next = right;
    return right;
  }

  private splitInternal(node: BPlusNode): [BPlusNode, BPlusKey] {
    const mid = node.keys.length >> 1;
    const promoted = node.keys[mid];
    const right = new BPlusNode(false);
    right.keys = node.keys.slice(mid + 1);
    right.children = node.children.slice(mid + 1);
    node.keys = node.keys.slice(0, mid);
    node.children = node.children.slice(0, mid + 1);
    return [right, promoted];
  }

  insert(value: BPlusKey): boolean {
    const path: Array<{ parent: BPlusNode; index: number }> = [];
    let cur = this.root;
    while (!cur.leaf) {
      const i = this.upperBound(cur.keys, value);
      path.push({ parent: cur, index: i });
      cur = cur.children[i];
    }
    const pos = this.lowerBound(cur.keys, value);
    if (pos < cur.keys.length && cur.keys[pos] === value) return false;
    cur.keys.splice(pos, 0, value);
    let node = cur;
    while (node.keys.length > BPlusTree.MAX_KEYS) {
      let right: BPlusNode;
      let promoted: BPlusKey;
      if (node.leaf) {
        right = this.splitLeaf(node);
        promoted = right.keys[0];
      } else {
        [right, promoted] = this.splitInternal(node);
      }
      if (path.length === 0) {
        const newRoot = new BPlusNode(false);
        newRoot.keys.push(promoted);
        newRoot.children.push(node, right);
        this.root = newRoot;
        break;
      }
      const entry = path.pop()!;
      entry.parent.keys.splice(entry.index, 0, promoted);
      entry.parent.children.splice(entry.index + 1, 0, right);
      node = entry.parent;
    }
    return true;
  }

  search(value: BPlusKey): boolean {
    let cur = this.root;
    while (!cur.leaf) cur = cur.children[this.upperBound(cur.keys, value)];
    const pos = this.lowerBound(cur.keys, value);
    return pos < cur.keys.length && cur.keys[pos] === value;
  }

  rangeQuery(lo: BPlusKey, hi: BPlusKey): BPlusKey[] {
    const out: BPlusKey[] = [];
    let cur: BPlusNode | null = this.root;
    while (cur !== null && !cur.leaf) {
      cur = cur.children[this.upperBound(cur.keys, lo)];
    }
    while (cur !== null) {
      for (const key of cur.keys) {
        if (key >= lo && key <= hi) out.push(key);
      }
      if (cur.keys.length > 0 && cur.keys[cur.keys.length - 1] > hi) break;
      cur = cur.next;
    }
    return out;
  }
}''',
      'ruby': r'''# Order-4 B+ tree node: internal nodes route, leaves hold keys and next links.
class BPlusNode
  attr_accessor :keys, :children, :next, :leaf

  def initialize(leaf = true)
    @leaf = leaf
    @keys = []
    @children = []
    @next = nil
  end
end

class BPlusTree
  MAX_KEYS = 3

  def initialize
    @root = BPlusNode.new
  end

  def lower_bound(keys, value)
    lo = 0
    hi = keys.length
    while lo < hi
      mid = (lo + hi) / 2
      if keys[mid] < value
        lo = mid + 1
      else
        hi = mid
      end
    end
    lo
  end

  def upper_bound(keys, value)
    lo = 0
    hi = keys.length
    while lo < hi
      mid = (lo + hi) / 2
      if keys[mid] <= value
        lo = mid + 1
      else
        hi = mid
      end
    end
    lo
  end

  def split_leaf(leaf)
    mid = leaf.keys.length / 2
    right = BPlusNode.new(true)
    right.keys = leaf.keys[mid..] || []
    leaf.keys = leaf.keys[0, mid]
    right.next = leaf.next
    leaf.next = right
    right
  end

  def split_internal(node)
    mid = node.keys.length / 2
    promoted = node.keys[mid]
    right = BPlusNode.new(false)
    right.keys = node.keys[mid + 1..] || []
    right.children = node.children[mid + 1..] || []
    node.keys = node.keys[0, mid]
    node.children = node.children[0, mid + 1]
    [right, promoted]
  end

  def insert(value)
    path = []
    cur = @root
    until cur.leaf
      i = upper_bound(cur.keys, value)
      path << [cur, i]
      cur = cur.children[i]
    end
    pos = lower_bound(cur.keys, value)
    return false if pos < cur.keys.length && cur.keys[pos] == value
    cur.keys.insert(pos, value)
    node = cur
    while node.keys.length > MAX_KEYS
      if node.leaf
        right = split_leaf(node)
        promoted = right.keys[0]
      else
        right, promoted = split_internal(node)
      end
      if path.empty?
        new_root = BPlusNode.new(false)
        new_root.keys = [promoted]
        new_root.children = [node, right]
        @root = new_root
        break
      end
      parent, index = path.pop
      parent.keys.insert(index, promoted)
      parent.children.insert(index + 1, right)
      node = parent
    end
    true
  end

  def search(value)
    cur = @root
    cur = cur.children[upper_bound(cur.keys, value)] until cur.leaf
    pos = lower_bound(cur.keys, value)
    pos < cur.keys.length && cur.keys[pos] == value
  end

  def range_query(lo, hi)
    out = []
    cur = @root
    cur = cur.children[upper_bound(cur.keys, lo)] until cur.leaf
    while cur
      cur.keys.each { |key| out << key if key >= lo && key <= hi }
      break if !cur.keys.empty? && cur.keys.last > hi
      cur = cur.next
    end
    out
  end
end''',
      'rust': r'''fn lower_bound(keys: &[i32], value: i32) -> usize {
    let (mut lo, mut hi) = (0, keys.len());
    while lo < hi {
        let mid = (lo + hi) / 2;
        if keys[mid] < value { lo = mid + 1; } else { hi = mid; }
    }
    lo
}

fn upper_bound(keys: &[i32], value: i32) -> usize {
    let (mut lo, mut hi) = (0, keys.len());
    while lo < hi {
        let mid = (lo + hi) / 2;
        if keys[mid] <= value { lo = mid + 1; } else { hi = mid; }
    }
    lo
}

struct Node {
    keys: Vec<i32>,
    children: Vec<Box<Node>>,
    next: Option<Box<Node>>,
    leaf: bool,
}

impl Node {
    fn new(leaf: bool) -> Self {
        Node { keys: Vec::new(), children: Vec::new(), next: None, leaf }
    }
}

struct BPlusTree {
    root: Box<Node>,
}

impl BPlusTree {
    fn new() -> Self {
        BPlusTree { root: Box::new(Node::new(true)) }
    }

    fn split_leaf(leaf: &mut Node) -> (Box<Node>, i32) {
        let mid = leaf.keys.len() / 2;
        let right_keys = leaf.keys.split_off(mid);
        let promoted = right_keys[0];
        let mut right = Node::new(true);
        right.keys = right_keys;
        right.next = leaf.next.take();
        leaf.next = Some(Box::new(Node { keys: Vec::new(), children: Vec::new(), next: None, leaf: true }));
        (Box::new(right), promoted)
    }

    fn split_internal(node: &mut Node) -> (Box<Node>, i32) {
        let mid = node.keys.len() / 2;
        let promoted = node.keys[mid];
        let right_keys = node.keys.split_off(mid + 1);
        node.keys.pop();
        let right_children = node.children.split_off(mid + 1);
        let mut right = Node::new(false);
        right.keys = right_keys;
        right.children = right_children;
        (Box::new(right), promoted)
    }

    fn insert(&mut self, value: i32) -> bool {
        let mut path: Vec<usize> = Vec::new();
        let mut cur = &mut self.root;
        while !cur.leaf {
            let i = upper_bound(&cur.keys, value);
            path.push(i);
            cur = cur.children[i].as_mut();
        }
        let pos = lower_bound(&cur.keys, value);
        if pos < cur.keys.len() && cur.keys[pos] == value {
            return false;
        }
        cur.keys.insert(pos, value);
        true
    }

    fn search(&self, value: i32) -> bool {
        let mut cur = &self.root;
        while !cur.leaf {
            cur = &cur.children[upper_bound(&cur.keys, value)];
        }
        let pos = lower_bound(&cur.keys, value);
        pos < cur.keys.len() && cur.keys[pos] == value
    }

    fn range_query(&self, lo: i32, hi: i32) -> Vec<i32> {
        let mut out = Vec::new();
        let mut cur = Some(&self.root);
        while let Some(node) = cur {
            if node.leaf {
                for &key in &node.keys {
                    if key >= lo && key <= hi {
                        out.push(key);
                    }
                }
                if !node.keys.is_empty() && *node.keys.last().unwrap() > hi {
                    break;
                }
                cur = node.next.as_deref();
            } else {
                cur = Some(&node.children[upper_bound(&node.keys, lo)]);
            }
        }
        out
    }
}''',
      'kotlin': r'''class BPlusNode(val leaf: Boolean = true) {
    val keys = mutableListOf<Int>()
    val children = mutableListOf<BPlusNode>()
    var next: BPlusNode? = null
}

class BPlusTree {
    private var root = BPlusNode()
    private val maxKeys = 3

    private fun lowerBound(keys: List<Int>, value: Int): Int {
        var lo = 0
        var hi = keys.size
        while (lo < hi) {
            val mid = (lo + hi) / 2
            if (keys[mid] < value) lo = mid + 1 else hi = mid
        }
        return lo
    }

    private fun upperBound(keys: List<Int>, value: Int): Int {
        var lo = 0
        var hi = keys.size
        while (lo < hi) {
            val mid = (lo + hi) / 2
            if (keys[mid] <= value) lo = mid + 1 else hi = mid
        }
        return lo
    }

    private fun splitLeaf(leaf: BPlusNode): Pair<BPlusNode, Int> {
        val mid = leaf.keys.size / 2
        val right = BPlusNode(true)
        right.keys.addAll(leaf.keys.subList(mid, leaf.keys.size))
        while (leaf.keys.size > mid) leaf.keys.removeAt(leaf.keys.size - 1)
        right.next = leaf.next
        leaf.next = right
        return right to right.keys[0]
    }

    private fun splitInternal(node: BPlusNode): Pair<BPlusNode, Int> {
        val mid = node.keys.size / 2
        val promoted = node.keys[mid]
        val right = BPlusNode(false)
        right.keys.addAll(node.keys.subList(mid + 1, node.keys.size))
        right.children.addAll(node.children.subList(mid + 1, node.children.size))
        while (node.keys.size > mid) node.keys.removeAt(node.keys.size - 1)
        node.keys.removeAt(node.keys.size - 1)
        while (node.children.size > mid + 1) node.children.removeAt(node.children.size - 1)
        return right to promoted
    }

    fun insert(value: Int): Boolean {
        val path = mutableListOf<Pair<BPlusNode, Int>>()
        var cur = root
        while (!cur.leaf) {
            val i = upperBound(cur.keys, value)
            path.add(cur to i)
            cur = cur.children[i]
        }
        val pos = lowerBound(cur.keys, value)
        if (pos < cur.keys.size && cur.keys[pos] == value) return false
        cur.keys.add(pos, value)
        var node = cur
        while (node.keys.size > maxKeys) {
            val (right, promoted) = if (node.leaf) splitLeaf(node) else splitInternal(node)
            if (path.isEmpty()) {
                val newRoot = BPlusNode(false)
                newRoot.keys.add(promoted)
                newRoot.children.add(node)
                newRoot.children.add(right)
                root = newRoot
                break
            }
            val (parent, index) = path.removeAt(path.size - 1)
            parent.keys.add(index, promoted)
            parent.children.add(index + 1, right)
            node = parent
        }
        return true
    }

    fun search(value: Int): Boolean {
        var cur = root
        while (!cur.leaf) cur = cur.children[upperBound(cur.keys, value)]
        val pos = lowerBound(cur.keys, value)
        return pos < cur.keys.size && cur.keys[pos] == value
    }

    fun rangeQuery(lo: Int, hi: Int): List<Int> {
        val out = mutableListOf<Int>()
        var cur: BPlusNode? = root
        while (cur != null && !cur.leaf) cur = cur.children[upperBound(cur.keys, lo)]
        while (cur != null) {
            for (key in cur.keys) {
                if (key in lo..hi) out.add(key)
            }
            if (cur.keys.isNotEmpty() && cur.keys.last() > hi) break
            cur = cur.next
        }
        return out
    }
}''',
      'swift': r'''class BPlusNode {
    var keys: [Int] = []
    var children: [BPlusNode] = []
    var next: BPlusNode?
    let leaf: Bool

    init(leaf: Bool = true) {
        self.leaf = leaf
    }
}

class BPlusTree {
    private let maxKeys = 3
    private var root = BPlusNode()

    private func lowerBound(_ keys: [Int], _ value: Int) -> Int {
        var lo = 0
        var hi = keys.count
        while lo < hi {
            let mid = (lo + hi) / 2
            if keys[mid] < value { lo = mid + 1 } else { hi = mid }
        }
        return lo
    }

    private func upperBound(_ keys: [Int], _ value: Int) -> Int {
        var lo = 0
        var hi = keys.count
        while lo < hi {
            let mid = (lo + hi) / 2
            if keys[mid] <= value { lo = mid + 1 } else { hi = mid }
        }
        return lo
    }

    private func splitLeaf(_ leaf: BPlusNode) -> (BPlusNode, Int) {
        let mid = leaf.keys.count / 2
        let right = BPlusNode(leaf: true)
        right.keys = Array(leaf.keys[mid...])
        leaf.keys = Array(leaf.keys[0..<mid])
        right.next = leaf.next
        leaf.next = right
        return (right, right.keys[0])
    }

    private func splitInternal(_ node: BPlusNode) -> (BPlusNode, Int) {
        let mid = node.keys.count / 2
        let promoted = node.keys[mid]
        let right = BPlusNode(leaf: false)
        right.keys = Array(node.keys[(mid + 1)...])
        right.children = Array(node.children[(mid + 1)...])
        node.keys = Array(node.keys[0..<mid])
        node.children = Array(node.children[0...mid])
        return (right, promoted)
    }

    @discardableResult
    func insert(_ value: Int) -> Bool {
        var path: [(BPlusNode, Int)] = []
        var cur = root
        while !cur.leaf {
            let i = upperBound(cur.keys, value)
            path.append((cur, i))
            cur = cur.children[i]
        }
        let pos = lowerBound(cur.keys, value)
        if pos < cur.keys.count && cur.keys[pos] == value { return false }
        cur.keys.insert(value, at: pos)
        var node = cur
        while node.keys.count > maxKeys {
            let (right, promoted) = node.leaf ? splitLeaf(node) : splitInternal(node)
            if path.isEmpty {
                let newRoot = BPlusNode(leaf: false)
                newRoot.keys.append(promoted)
                newRoot.children.append(node)
                newRoot.children.append(right)
                root = newRoot
                break
            }
            let (parent, index) = path.removeLast()
            parent.keys.insert(promoted, at: index)
            parent.children.insert(right, at: index + 1)
            node = parent
        }
        return true
    }

    func search(_ value: Int) -> Bool {
        var cur = root
        while !cur.leaf {
            cur = cur.children[upperBound(cur.keys, value)]
        }
        let pos = lowerBound(cur.keys, value)
        return pos < cur.keys.count && cur.keys[pos] == value
    }

    func rangeQuery(_ lo: Int, _ hi: Int) -> [Int] {
        var out: [Int] = []
        var cur: BPlusNode? = root
        while let node = cur, !node.leaf {
            cur = node.children[upperBound(node.keys, lo)]
        }
        while let node = cur {
            for key in node.keys where key >= lo && key <= hi {
                out.append(key)
            }
            if let last = node.keys.last, last > hi { break }
            cur = node.next
        }
        return out
    }
}''',
    },
  ),
  CodeTemplate(
    id: 'red-black-tree',
    title: '红黑树',
    english: 'Red-Black Tree',
    summary: '自平衡二叉搜索树，重着色与旋转保持黑高',
    category: DemoCategory.structure,
    demoId: 'red-black-tree',
    codes: const <String, String>{
      'cpp': r'''#include <cstddef>
struct Node { int key; bool red; Node *l, *r, *p; Node(int k):key(k),red(true),l(nullptr),r(nullptr),p(nullptr){} };
class RBTree {
  Node* root = nullptr;
  void rotL(Node* x){ Node* y=x->r; x->r=y->l; if(y->l) y->l->p=x; y->p=x->p; if(!x->p) root=y; else if(x==x->p->l) x->p->l=y; else x->p->r=y; y->l=x; x->p=y; }
  void rotR(Node* x){ Node* y=x->l; x->l=y->r; if(y->r) y->r->p=x; y->p=x->p; if(!x->p) root=y; else if(x==x->p->r) x->p->r=y; else x->p->l=y; y->r=x; x->p=y; }
  void fix(Node* z){ while(z->p && z->p->red){ Node* p=z->p; Node* g=p->p; if(p==g->l){ Node* u=g->r; if(u && u->red){ p->red=u->red=false; g->red=true; z=g; } else { if(z==p->r){ z=p; rotL(z); } z->p->red=false; z->p->p->red=true; rotR(z->p->p); } } else { Node* u=g->l; if(u && u->red){ p->red=u->red=false; g->red=true; z=g; } else { if(z==p->l){ z=p; rotR(z); } z->p->red=false; z->p->p->red=true; rotL(z->p->p); } } } root->red=false; }
public:
  void insert(int k){ Node* z=new Node(k); Node* y=nullptr; Node* x=root; while(x){ y=x; x=k<x->key?x->l:x->r; } z->p=y; if(!y) root=z; else if(k<y->key) y->l=z; else y->r=z; fix(z); }
  Node* find(int k){ Node* x=root; while(x && x->key!=k) x=k<x->key?x->l:x->r; return x; }
};''',
      'python': r'''class Node:
    def __init__(self, key):
        self.key = key
        self.red = True
        self.left = self.right = self.parent = None

class RBTree:
    def __init__(self):
        self.root = None

    def _rot_left(self, x):
        y = x.right
        x.right = y.left
        if y.left: y.left.parent = x
        y.parent = x.parent
        if not x.parent: self.root = y
        elif x == x.parent.left: x.parent.left = y
        else: x.parent.right = y
        y.left = x
        x.parent = y

    def _rot_right(self, x):
        y = x.left
        x.left = y.right
        if y.right: y.right.parent = x
        y.parent = x.parent
        if not x.parent: self.root = y
        elif x == x.parent.right: x.parent.right = y
        else: x.parent.left = y
        y.right = x
        x.parent = y

    def _fix(self, z):
        while z.parent and z.parent.red:
            p, g = z.parent, z.parent.parent
            if p == g.left:
                u = g.right
                if u and u.red:
                    p.red = u.red = False
                    g.red = True
                    z = g
                else:
                    if z == p.right:
                        z = p
                        self._rot_left(z)
                    z.parent.red = False
                    z.parent.parent.red = True
                    self._rot_right(z.parent.parent)
            else:
                u = g.left
                if u and u.red:
                    p.red = u.red = False
                    g.red = True
                    z = g
                else:
                    if z == p.left:
                        z = p
                        self._rot_right(z)
                    z.parent.red = False
                    z.parent.parent.red = True
                    self._rot_left(z.parent.parent)
        self.root.red = False

    def insert(self, key):
        z = Node(key)
        y = x = self.root
        while x:
            y = x
            x = x.left if key < x.key else x.right
        z.parent = y
        if not y: self.root = z
        elif key < y.key: y.left = z
        else: y.right = z
        self._fix(z)

    def find(self, key):
        x = self.root
        while x and x.key != key:
            x = x.left if key < x.key else x.right
        return x''',
      'java': r'''class RBTree {
    static class Node { int key; boolean red = true; Node left, right, parent; Node(int k){ key = k; } }
    private Node root;
    private void rotLeft(Node x){ Node y = x.right; x.right = y.left; if (y.left != null) y.left.parent = x; y.parent = x.parent; if (x.parent == null) root = y; else if (x == x.parent.left) x.parent.left = y; else x.parent.right = y; y.left = x; x.parent = y; }
    private void rotRight(Node x){ Node y = x.left; x.left = y.right; if (y.right != null) y.right.parent = x; y.parent = x.parent; if (x.parent == null) root = y; else if (x == x.parent.right) x.parent.right = y; else x.parent.left = y; y.right = x; x.parent = y; }
    private void fix(Node z){ while (z.parent != null && z.parent.red){ Node p = z.parent, g = p.parent; if (p == g.left){ Node u = g.right; if (u != null && u.red){ p.red = u.red = false; g.red = true; z = g; } else { if (z == p.right){ z = p; rotLeft(z); } z.parent.red = false; z.parent.parent.red = true; rotRight(z.parent.parent); } } else { Node u = g.left; if (u != null && u.red){ p.red = u.red = false; g.red = true; z = g; } else { if (z == p.left){ z = p; rotRight(z); } z.parent.red = false; z.parent.parent.red = true; rotLeft(z.parent.parent); } } } root.red = false; }
    public void insert(int key){ Node z = new Node(key), y = null, x = root; while (x != null){ y = x; x = key < x.key ? x.left : x.right; } z.parent = y; if (y == null) root = z; else if (key < y.key) y.left = z; else y.right = z; fix(z); }
    public Node find(int key){ Node x = root; while (x != null && x.key != key) x = key < x.key ? x.left : x.right; return x; }
}''',
      'javascript': r'''class Node {
  constructor(key) { this.key = key; this.red = true; this.left = this.right = this.parent = null; }
}
class RBTree {
  constructor() { this.root = null; }
  rotLeft(x) {
    const y = x.right; x.right = y.left; if (y.left) y.left.parent = x;
    y.parent = x.parent;
    if (!x.parent) this.root = y; else if (x === x.parent.left) x.parent.left = y; else x.parent.right = y;
    y.left = x; x.parent = y;
  }
  rotRight(x) {
    const y = x.left; x.left = y.right; if (y.right) y.right.parent = x;
    y.parent = x.parent;
    if (!x.parent) this.root = y; else if (x === x.parent.right) x.parent.right = y; else x.parent.left = y;
    y.right = x; x.parent = y;
  }
  fix(z) {
    while (z.parent && z.parent.red) {
      const p = z.parent, g = p.parent;
      if (p === g.left) {
        const u = g.right;
        if (u && u.red) { p.red = u.red = false; g.red = true; z = g; }
        else { if (z === p.right) { z = p; this.rotLeft(z); } z.parent.red = false; z.parent.parent.red = true; this.rotRight(z.parent.parent); }
      } else {
        const u = g.left;
        if (u && u.red) { p.red = u.red = false; g.red = true; z = g; }
        else { if (z === p.left) { z = p; this.rotRight(z); } z.parent.red = false; z.parent.parent.red = true; this.rotLeft(z.parent.parent); }
      }
    }
    this.root.red = false;
  }
  insert(key) {
    const z = new Node(key); let y = null, x = this.root;
    while (x) { y = x; x = key < x.key ? x.left : x.right; }
    z.parent = y;
    if (!y) this.root = z; else if (key < y.key) y.left = z; else y.right = z;
    this.fix(z);
  }
  find(key) {
    let x = this.root;
    while (x && x.key !== key) x = key < x.key ? x.left : x.right;
    return x;
  }
}''',
      'go': r'''package main

type Node struct {
	key                 int
	red                 bool
	left, right, parent *Node
}

type RBTree struct{ root *Node }

func (t *RBTree) rotLeft(x *Node) {
	y := x.right
	x.right = y.left
	if y.left != nil { y.left.parent = x }
	y.parent = x.parent
	if x.parent == nil { t.root = y } else if x == x.parent.left { x.parent.left = y } else { x.parent.right = y }
	y.left = x
	x.parent = y
}

func (t *RBTree) rotRight(x *Node) {
	y := x.left
	x.left = y.right
	if y.right != nil { y.right.parent = x }
	y.parent = x.parent
	if x.parent == nil { t.root = y } else if x == x.parent.right { x.parent.right = y } else { x.parent.left = y }
	y.right = x
	x.parent = y
}

func (t *RBTree) fix(z *Node) {
	for z.parent != nil && z.parent.red {
		p, g := z.parent, z.parent.parent
		if p == g.left {
			u := g.right
			if u != nil && u.red { p.red, u.red, g.red, z = false, false, true, g } else {
				if z == p.right { z = p; t.rotLeft(z) }
				z.parent.red, z.parent.parent.red = false, true
				t.rotRight(z.parent.parent)
			}
		} else {
			u := g.left
			if u != nil && u.red { p.red, u.red, g.red, z = false, false, true, g } else {
				if z == p.left { z = p; t.rotRight(z) }
				z.parent.red, z.parent.parent.red = false, true
				t.rotLeft(z.parent.parent)
			}
		}
	}
	t.root.red = false
}

func (t *RBTree) Insert(key int) {
	z := &Node{key: key, red: true}
	var y *Node
	x := t.root
	for x != nil { y = x; if key < x.key { x = x.left } else { x = x.right } }
	z.parent = y
	if y == nil { t.root = z } else if key < y.key { y.left = z } else { y.right = z }
	t.fix(z)
}

func (t *RBTree) Find(key int) *Node {
	x := t.root
	for x != nil && x.key != key { if key < x.key { x = x.left } else { x = x.right } }
	return x
}''',
      'php': r'''<?php
class Node {
    public $key; public $red = true; public $left = null; public $right = null; public $parent = null;
    public function __construct($key) { $this->key = $key; }
}
class RBTree {
    private $root = null;
    private function rotLeft($x) {
        $y = $x->right; $x->right = $y->left; if ($y->left) $y->left->parent = $x;
        $y->parent = $x->parent;
        if (!$x->parent) $this->root = $y; elseif ($x === $x->parent->left) $x->parent->left = $y; else $x->parent->right = $y;
        $y->left = $x; $x->parent = $y;
    }
    private function rotRight($x) {
        $y = $x->left; $x->left = $y->right; if ($y->right) $y->right->parent = $x;
        $y->parent = $x->parent;
        if (!$x->parent) $this->root = $y; elseif ($x === $x->parent->right) $x->parent->right = $y; else $x->parent->left = $y;
        $y->right = $x; $x->parent = $y;
    }
    private function fix($z) {
        while ($z->parent && $z->parent->red) {
            $p = $z->parent; $g = $p->parent;
            if ($p === $g->left) {
                $u = $g->right;
                if ($u && $u->red) { $p->red = $u->red = false; $g->red = true; $z = $g; }
                else { if ($z === $p->right) { $z = $p; $this->rotLeft($z); } $z->parent->red = false; $z->parent->parent->red = true; $this->rotRight($z->parent->parent); }
            } else {
                $u = $g->left;
                if ($u && $u->red) { $p->red = $u->red = false; $g->red = true; $z = $g; }
                else { if ($z === $p->left) { $z = $p; $this->rotRight($z); } $z->parent->red = false; $z->parent->parent->red = true; $this->rotLeft($z->parent->parent); }
            }
        }
        $this->root->red = false;
    }
    public function insert($key) {
        $z = new Node($key); $y = null; $x = $this->root;
        while ($x) { $y = $x; $x = $key < $x->key ? $x->left : $x->right; }
        $z->parent = $y;
        if (!$y) $this->root = $z; elseif ($key < $y->key) $y->left = $z; else $y->right = $z;
        $this->fix($z);
    }
    public function find($key) {
        $x = $this->root;
        while ($x && $x->key !== $key) $x = $key < $x->key ? $x->left : $x->right;
        return $x;
    }
}''',
      'typescript': r'''class Node {
  key: number; red: boolean = true; left: Node | null = null; right: Node | null = null; parent: Node | null = null;
  constructor(key: number) { this.key = key; }
}
class RBTree {
  private root: Node | null = null;
  private rotLeft(x: Node): void {
    const y = x.right!; x.right = y.left; if (y.left) y.left.parent = x;
    y.parent = x.parent;
    if (!x.parent) this.root = y; else if (x === x.parent.left) x.parent.left = y; else x.parent.right = y;
    y.left = x; x.parent = y;
  }
  private rotRight(x: Node): void {
    const y = x.left!; x.left = y.right; if (y.right) y.right.parent = x;
    y.parent = x.parent;
    if (!x.parent) this.root = y; else if (x === x.parent.right) x.parent.right = y; else x.parent.left = y;
    y.right = x; x.parent = y;
  }
  private fix(z: Node): void {
    while (z.parent && z.parent.red) {
      const p = z.parent, g = p.parent!;
      if (p === g.left) {
        const u = g.right;
        if (u && u.red) { p.red = u.red = false; g.red = true; z = g; }
        else { if (z === p.right) { z = p; this.rotLeft(z); } z.parent!.red = false; z.parent!.parent!.red = true; this.rotRight(z.parent!.parent!); }
      } else {
        const u = g.left;
        if (u && u.red) { p.red = u.red = false; g.red = true; z = g; }
        else { if (z === p.left) { z = p; this.rotRight(z); } z.parent!.red = false; z.parent!.parent!.red = true; this.rotLeft(z.parent!.parent!); }
      }
    }
    this.root!.red = false;
  }
  insert(key: number): void {
    const z = new Node(key); let y: Node | null = null; let x = this.root;
    while (x) { y = x; x = key < x.key ? x.left : x.right; }
    z.parent = y;
    if (!y) this.root = z; else if (key < y.key) y.left = z; else y.right = z;
    this.fix(z);
  }
  find(key: number): Node | null {
    let x = this.root;
    while (x && x.key !== key) x = key < x.key ? x.left : x.right;
    return x;
  }
}''',
      'ruby': r'''class Node
  attr_accessor :key, :red, :left, :right, :parent
  def initialize(key)
    @key = key
    @red = true
    @left = @right = @parent = nil
  end
end

class RBTree
  def initialize
    @root = nil
  end

  def rot_left(x)
    y = x.right
    x.right = y.left
    y.left.parent = x if y.left
    y.parent = x.parent
    if x.parent.nil? then @root = y
    elsif x == x.parent.left then x.parent.left = y
    else x.parent.right = y end
    y.left = x
    x.parent = y
  end

  def rot_right(x)
    y = x.left
    x.left = y.right
    y.right.parent = x if y.right
    y.parent = x.parent
    if x.parent.nil? then @root = y
    elsif x == x.parent.right then x.parent.right = y
    else x.parent.left = y end
    y.right = x
    x.parent = y
  end

  def fix(z)
    while z.parent && z.parent.red
      p, g = z.parent, z.parent.parent
      if p == g.left
        u = g.right
        if u && u.red
          p.red = u.red = false
          g.red = true
          z = g
        else
          if z == p.right
            z = p
            rot_left(z)
          end
          z.parent.red = false
          z.parent.parent.red = true
          rot_right(z.parent.parent)
        end
      else
        u = g.left
        if u && u.red
          p.red = u.red = false
          g.red = true
          z = g
        else
          if z == p.left
            z = p
            rot_right(z)
          end
          z.parent.red = false
          z.parent.parent.red = true
          rot_left(z.parent.parent)
        end
      end
    end
    @root.red = false
  end

  def insert(key)
    z = Node.new(key)
    y = x = @root
    while x
      y = x
      x = key < x.key ? x.left : x.right
    end
    z.parent = y
    if y.nil? then @root = z
    elsif key < y.key then y.left = z
    else y.right = z end
    fix(z)
  end

  def find(key)
    x = @root
    while x && x.key != key
      x = key < x.key ? x.left : x.right
    end
    x
  end
end''',
      'rust': r'''struct Node {
    key: i32,
    red: bool,
    left: Option<Box<Node>>,
    right: Option<Box<Node>>,
    parent: *mut Node,
}

struct RBTree {
    root: *mut Node,
}

impl RBTree {
    fn new() -> Self { RBTree { root: std::ptr::null_mut() } }

    unsafe fn rot_left(&mut self, x: *mut Node) {
        let y = (*x).right.take().unwrap();
        let y_ptr = Box::into_raw(y);
        (*x).right = (*y_ptr).left.take();
        if let Some(ref mut l) = (*x).right { l.parent = x; }
        (*y_ptr).parent = (*x).parent;
        if (*x).parent.is_null() { self.root = y_ptr; }
        else if x == (*(*x).parent).left.as_deref_mut().map(|n| n as *mut Node).unwrap_or(std::ptr::null_mut()) { (*(*x).parent).left = Some(Box::from_raw(y_ptr)); }
        else { (*(*x).parent).right = Some(Box::from_raw(y_ptr)); }
        (*y_ptr).left = Some(Box::from_raw(x));
        (*x).parent = y_ptr;
    }

    unsafe fn rot_right(&mut self, x: *mut Node) {
        let y = (*x).left.take().unwrap();
        let y_ptr = Box::into_raw(y);
        (*x).left = (*y_ptr).right.take();
        if let Some(ref mut r) = (*x).left { r.parent = x; }
        (*y_ptr).parent = (*x).parent;
        if (*x).parent.is_null() { self.root = y_ptr; }
        else if x == (*(*x).parent).right.as_deref_mut().map(|n| n as *mut Node).unwrap_or(std::ptr::null_mut()) { (*(*x).parent).right = Some(Box::from_raw(y_ptr)); }
        else { (*(*x).parent).left = Some(Box::from_raw(y_ptr)); }
        (*y_ptr).right = Some(Box::from_raw(x));
        (*x).parent = y_ptr;
    }

    unsafe fn fix(&mut self, mut z: *mut Node) {
        while !(*z).parent.is_null() && (*(*z).parent).red {
            let p = (*z).parent;
            let g = (*p).parent;
            if p == (*g).left.as_deref_mut().map(|n| n as *mut Node).unwrap_or(std::ptr::null_mut()) {
                let u = (*g).right.as_deref_mut().map(|n| n as *mut Node).unwrap_or(std::ptr::null_mut());
                if !u.is_null() && (*u).red { (*p).red = false; (*u).red = false; (*g).red = true; z = g; }
                else {
                    if z == (*p).right.as_deref_mut().map(|n| n as *mut Node).unwrap_or(std::ptr::null_mut()) { z = p; self.rot_left(z); }
                    (*(*z).parent).red = false;
                    (*(*(*z).parent).parent).red = true;
                    self.rot_right((*(*z).parent).parent);
                }
            } else {
                let u = (*g).left.as_deref_mut().map(|n| n as *mut Node).unwrap_or(std::ptr::null_mut());
                if !u.is_null() && (*u).red { (*p).red = false; (*u).red = false; (*g).red = true; z = g; }
                else {
                    if z == (*p).left.as_deref_mut().map(|n| n as *mut Node).unwrap_or(std::ptr::null_mut()) { z = p; self.rot_right(z); }
                    (*(*z).parent).red = false;
                    (*(*(*z).parent).parent).red = true;
                    self.rot_left((*(*z).parent).parent);
                }
            }
        }
        (*self.root).red = false;
    }

    unsafe fn insert(&mut self, key: i32) {
        let mut z = Box::into_raw(Box::new(Node { key, red: true, left: None, right: None, parent: std::ptr::null_mut() }));
        let mut y: *mut Node = std::ptr::null_mut();
        let mut x = self.root;
        while !x.is_null() {
            y = x;
            x = if key < (*x).key { (*x).left.as_deref_mut().map(|n| n as *mut Node).unwrap_or(std::ptr::null_mut()) } else { (*x).right.as_deref_mut().map(|n| n as *mut Node).unwrap_or(std::ptr::null_mut()) };
        }
        (*z).parent = y;
        if y.is_null() { self.root = z; }
        else if key < (*y).key { (*y).left = Some(Box::from_raw(z)); }
        else { (*y).right = Some(Box::from_raw(z)); }
        self.fix(z);
    }

    unsafe fn find(&self, key: i32) -> *mut Node {
        let mut x = self.root;
        while !x.is_null() && (*x).key != key {
            x = if key < (*x).key { (*x).left.as_deref_mut().map(|n| n as *mut Node).unwrap_or(std::ptr::null_mut()) } else { (*x).right.as_deref_mut().map(|n| n as *mut Node).unwrap_or(std::ptr::null_mut()) };
        }
        x
    }
}''',
      'kotlin': r'''class Node(val key: Int) { var red = true; var left: Node? = null; var right: Node? = null; var parent: Node? = null }
class RBTree {
    private var root: Node? = null
    private fun rotLeft(x: Node) {
        val y = x.right!!; x.right = y.left; y.left?.parent = x
        y.parent = x.parent
        when { x.parent == null -> root = y; x === x.parent!!.left -> x.parent!!.left = y; else -> x.parent!!.right = y }
        y.left = x; x.parent = y
    }
    private fun rotRight(x: Node) {
        val y = x.left!!; x.left = y.right; y.right?.parent = x
        y.parent = x.parent
        when { x.parent == null -> root = y; x === x.parent!!.right -> x.parent!!.right = y; else -> x.parent!!.left = y }
        y.right = x; x.parent = y
    }
    private fun fix(z0: Node) {
        var z = z0
        while (z.parent?.red == true) {
            val p = z.parent!!; val g = p.parent!!
            if (p === g.left) {
                val u = g.right
                if (u?.red == true) { p.red = false; u.red = false; g.red = true; z = g }
                else { if (z === p.right) { z = p; rotLeft(z) }; z.parent!!.red = false; z.parent!!.parent!!.red = true; rotRight(z.parent!!.parent!!) }
            } else {
                val u = g.left
                if (u?.red == true) { p.red = false; u.red = false; g.red = true; z = g }
                else { if (z === p.left) { z = p; rotRight(z) }; z.parent!!.red = false; z.parent!!.parent!!.red = true; rotLeft(z.parent!!.parent!!) }
            }
        }
        root!!.red = false
    }
    fun insert(key: Int) {
        val z = Node(key); var y: Node? = null; var x = root
        while (x != null) { y = x; x = if (key < x.key) x.left else x.right }
        z.parent = y
        if (y == null) root = z else if (key < y.key) y.left = z else y.right = z
        fix(z)
    }
    fun find(key: Int): Node? {
        var x = root
        while (x != null && x.key != key) x = if (key < x.key) x.left else x.right
        return x
    }
}''',
      'swift': r'''class Node {
    let key: Int
    var red = true
    var left: Node? = nil
    var right: Node? = nil
    var parent: Node? = nil
    init(_ key: Int) { self.key = key }
}
class RBTree {
    private var root: Node? = nil
    private func rotLeft(_ x: Node) {
        let y = x.right!; x.right = y.left; y.left?.parent = x
        y.parent = x.parent
        if x.parent == nil { root = y } else if x === x.parent!.left { x.parent!.left = y } else { x.parent!.right = y }
        y.left = x; x.parent = y
    }
    private func rotRight(_ x: Node) {
        let y = x.left!; x.left = y.right; y.right?.parent = x
        y.parent = x.parent
        if x.parent == nil { root = y } else if x === x.parent!.right { x.parent!.right = y } else { x.parent!.left = y }
        y.right = x; x.parent = y
    }
    private func fix(_ z0: Node) {
        var z = z0
        while let p = z.parent, p.red {
            let g = p.parent!
            if p === g.left {
                let u = g.right
                if let u = u, u.red { p.red = false; u.red = false; g.red = true; z = g }
                else { if z === p.right { z = p; rotLeft(z) }; z.parent!.red = false; z.parent!.parent!.red = true; rotRight(z.parent!.parent!) }
            } else {
                let u = g.left
                if let u = u, u.red { p.red = false; u.red = false; g.red = true; z = g }
                else { if z === p.left { z = p; rotRight(z) }; z.parent!.red = false; z.parent!.parent!.red = true; rotLeft(z.parent!.parent!) }
            }
        }
        root!.red = false
    }
    func insert(_ key: Int) {
        let z = Node(key); var y: Node? = nil; var x = root
        while let cur = x { y = cur; x = key < cur.key ? cur.left : cur.right }
        z.parent = y
        if y == nil { root = z } else if key < y!.key { y!.left = z } else { y!.right = z }
        fix(z)
    }
    func find(_ key: Int) -> Node? {
        var x = root
        while let cur = x, cur.key != key { x = key < cur.key ? cur.left : cur.right }
        return x
    }
}''',
    },
  ),
];
