import '../demos/algorithm_info.dart';

/// 一份多语言代码模板。
class CodeTemplate {
  const CodeTemplate({
    required this.id,
    required this.title,
    required this.english,
    required this.summary,
    required this.category,
    required this.codes,
    this.demoId,
  });

  final String id;
  final String title;
  final String english;
  final String summary;
  final DemoCategory category;

  /// 关联的演示 id；有对应演示时模板卡片会显示「查看演示」。
  final String? demoId;

  /// 语言代码 -> 源码，语言代码与 `SettingsController.templateLanguages` 对应。
  final Map<String, String> codes;

  String codeFor(String language) => codes[language] ?? codes.values.first;

  int lineCountFor(String language) => codeFor(language).split('\n').length;
}

/// 模板库：常用算法的多语言参考实现。
final List<CodeTemplate> kCodeTemplates = <CodeTemplate>[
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
    },
  ),
];
