import 'dart:math';

import '../widgets/demo_kit.dart';

/// 归并排序辅助数组的当前状态（展示 left / right 指针与写入位置）。
class MergeAux {
  const MergeAux({
    required this.left,
    required this.right,
    required this.i,
    required this.j,
    required this.writePos,
    required this.base,
  });

  final List<int> left;
  final List<int> right;

  /// 左半部分下一个待取元素下标。
  final int i;

  /// 右半部分下一个待取元素下标。
  final int j;

  /// 下一个写入主数组的下标。
  final int writePos;

  /// 本次归并区间在主数组中的起点。
  final int base;
}

/// 排序演示的一帧：数组快照 + 高亮 + 计数 + 伪代码行。
class SortFrame {
  const SortFrame({
    required this.values,
    required this.sorted,
    required this.comparisons,
    required this.writes,
    required this.accesses,
    required this.codeLine,
    required this.note,
    this.compareA,
    this.compareB,
    this.swapA,
    this.swapB,
    this.pivot,
    this.rangeLo,
    this.rangeHi,
    this.merge,
  });

  final List<int> values;

  /// 已经确定最终位置的元素下标。
  final Set<int> sorted;

  final int comparisons;
  final int writes;
  final int accesses;
  final int codeLine;
  final String note;

  final int? compareA;
  final int? compareB;
  final int? swapA;
  final int? swapB;
  final int? pivot;

  /// 当前递归 / 处理的子区间。
  final int? rangeLo;
  final int? rangeHi;

  /// 归并排序的辅助数组状态。
  final MergeAux? merge;
}

/// 一种排序算法的完整定义。
class SortSpec {
  const SortSpec({
    required this.id,
    required this.name,
    required this.tagline,
    required this.description,
    required this.pseudo,
    required this.complexity,
    required this.buildFrames,
  });

  final String id;
  final String name;
  final String tagline;
  final String description;
  final List<String> pseudo;
  final ComplexityInfo complexity;
  final List<SortFrame> Function(List<int> input) buildFrames;
}

/// 生成 size 个互不相同的随机数（1..99）。
List<int> randomSortArray(int size, [Random? rng]) {
  final random = rng ?? Random();
  final pool = List<int>.generate(99, (i) => i + 1)..shuffle(random);
  return pool.take(size.clamp(2, 40)).toList();
}

class _Recorder {
  _Recorder(List<int> input) : a = List<int>.of(input);

  final List<int> a;
  final List<SortFrame> frames = <SortFrame>[];
  int comparisons = 0;
  int writes = 0;
  int accesses = 0;
  final Set<int> sorted = <int>{};
  int? rangeLo;
  int? rangeHi;

  void add({
    int? compareA,
    int? compareB,
    int? swapA,
    int? swapB,
    int? pivot,
    int line = 0,
    String note = '',
    MergeAux? merge,
  }) {
    frames.add(
      SortFrame(
        values: List<int>.of(a),
        sorted: Set<int>.of(sorted),
        comparisons: comparisons,
        writes: writes,
        accesses: accesses,
        codeLine: line,
        note: note,
        compareA: compareA,
        compareB: compareB,
        swapA: swapA,
        swapB: swapB,
        pivot: pivot,
        rangeLo: rangeLo,
        rangeHi: rangeHi,
        merge: merge,
      ),
    );
  }

  void swapAt(int i, int j) {
    final temp = a[i];
    a[i] = a[j];
    a[j] = temp;
    writes += 2;
    accesses += 2;
  }
}

List<SortFrame> _bubbleSort(List<int> input) {
  final r = _Recorder(input);
  final n = r.a.length;
  r.rangeLo = 0;
  r.rangeHi = n - 1;
  r.add(line: 0, note: '准备开始冒泡排序');
  for (var i = 0; i < n - 1; i++) {
    var swapped = false;
    r.rangeLo = 0;
    r.rangeHi = n - 1 - i;
    for (var j = 0; j < n - 1 - i; j++) {
      r.comparisons++;
      r.accesses += 2;
      r.add(
        compareA: j,
        compareB: j + 1,
        line: 2,
        note: '比较 a[$j]=${r.a[j]} 与 a[${j + 1}]=${r.a[j + 1]}',
      );
      if (r.a[j] > r.a[j + 1]) {
        r.swapAt(j, j + 1);
        swapped = true;
        r.add(
          swapA: j,
          swapB: j + 1,
          line: 3,
          note: '交换 a[$j] 与 a[${j + 1}]',
        );
      }
    }
    r.sorted.add(n - 1 - i);
    r.add(
      line: 4,
      note: '第 ${i + 1} 轮结束，a[${n - 1 - i}] 已就位',
    );
    if (!swapped) {
      for (var k = 0; k < n - 1 - i; k++) {
        r.sorted.add(k);
      }
      r.add(line: 4, note: '本轮没有发生交换，提前结束');
      break;
    }
  }
  r.rangeLo = null;
  r.rangeHi = null;
  for (var k = 0; k < n; k++) {
    r.sorted.add(k);
  }
  r.add(line: 5, note: '排序完成');
  return r.frames;
}

List<SortFrame> _selectionSort(List<int> input) {
  final r = _Recorder(input);
  final n = r.a.length;
  r.rangeLo = 0;
  r.rangeHi = n - 1;
  r.add(line: 0, note: '准备开始选择排序');
  for (var i = 0; i < n - 1; i++) {
    var min = i;
    r.rangeLo = i;
    r.rangeHi = n - 1;
    r.add(line: 1, compareA: min, note: '第 ${i + 1} 轮：假设 a[$i] 最小');
    for (var j = i + 1; j < n; j++) {
      r.comparisons++;
      r.accesses += 2;
      r.add(
        compareA: j,
        compareB: min,
        line: 3,
        note: '比较 a[$j]=${r.a[j]} 与当前最小 a[$min]=${r.a[min]}',
      );
      if (r.a[j] < r.a[min]) {
        min = j;
        r.add(
          compareA: min,
          line: 3,
          note: '发现更小值，最小下标更新为 $min',
        );
      }
    }
    if (min != i) {
      r.swapAt(i, min);
      r.add(swapA: i, swapB: min, line: 4, note: '交换 a[$i] 与 a[$min]');
    } else {
      r.add(line: 4, note: 'a[$i] 已经在正确位置');
    }
    r.sorted.add(i);
    r.add(line: 5, note: 'a[$i] 已就位');
  }
  r.rangeLo = null;
  r.rangeHi = null;
  for (var k = 0; k < n; k++) {
    r.sorted.add(k);
  }
  r.add(line: 5, note: '排序完成');
  return r.frames;
}

List<SortFrame> _insertionSort(List<int> input) {
  final r = _Recorder(input);
  final n = r.a.length;
  r.rangeLo = 0;
  r.rangeHi = 0;
  r.add(line: 0, note: '准备开始插入排序');
  for (var i = 1; i < n; i++) {
    final key = r.a[i];
    r.rangeLo = 0;
    r.rangeHi = i;
    r.add(compareA: i, line: 1, note: '取出 key = a[$i] = $key');
    var j = i - 1;
    while (j >= 0) {
      r.comparisons++;
      r.accesses += 2;
      r.add(
        compareA: j,
        compareB: j + 1,
        line: 3,
        note: '比较 a[$j]=${r.a[j]} 与 key=$key',
      );
      if (r.a[j] <= key) break;
      r.a[j + 1] = r.a[j];
      r.writes++;
      r.accesses += 2;
      r.add(
        swapA: j + 1,
        swapB: j,
        line: 4,
        note: 'a[${j + 1}] 后移为 ${r.a[j + 1]}',
      );
      j--;
    }
    r.a[j + 1] = key;
    r.writes++;
    r.add(swapA: j + 1, line: 6, note: '把 key = $key 放入 a[${j + 1}]');
  }
  r.rangeLo = null;
  r.rangeHi = null;
  for (var k = 0; k < n; k++) {
    r.sorted.add(k);
  }
  r.add(line: 7, note: '排序完成');
  return r.frames;
}

List<SortFrame> _mergeSort(List<int> input) {
  final r = _Recorder(input);
  final n = r.a.length;

  void sortRange(int lo, int hi) {
    if (lo >= hi) return;
    final mid = (lo + hi) >> 1;
    r.rangeLo = lo;
    r.rangeHi = hi;
    r.add(
      line: 2,
      note: '拆分区间 [$lo, $hi] → [$lo, $mid] 与 [${mid + 1}, $hi]',
    );
    sortRange(lo, mid);
    sortRange(mid + 1, hi);

    final left = r.a.sublist(lo, mid + 1);
    final right = r.a.sublist(mid + 1, hi + 1);
    r.rangeLo = lo;
    r.rangeHi = hi;
    var i = 0;
    var j = 0;
    var k = lo;

    MergeAux aux(int ni, int nj, int write) => MergeAux(
      left: left,
      right: right,
      i: ni,
      j: nj,
      writePos: write,
      base: lo,
    );

    r.add(
      line: 3,
      note: '合并两个有序子数组 [$lo..$mid] 与 [${mid + 1}..$hi]',
      merge: aux(i, j, k),
    );
    while (i < left.length && j < right.length) {
      r.comparisons++;
      r.accesses += 2;
      r.add(
        line: 4,
        note: '比较 left[$i]=${left[i]} 与 right[$j]=${right[j]}',
        merge: aux(i, j, k),
      );
      if (left[i] <= right[j]) {
        r.a[k] = left[i];
        i++;
      } else {
        r.a[k] = right[j];
        j++;
      }
      r.writes++;
      r.accesses += 2;
      r.add(
        swapA: k,
        line: 5,
        note: '把 ${r.a[k]} 写入 a[$k]',
        merge: aux(i, j, k + 1),
      );
      k++;
    }
    while (i < left.length) {
      r.a[k] = left[i];
      i++;
      r.writes++;
      r.add(
        swapA: k,
        line: 5,
        note: '左半边剩余 ${r.a[k]} 写入 a[$k]',
        merge: aux(i, j, k + 1),
      );
      k++;
    }
    while (j < right.length) {
      r.a[k] = right[j];
      j++;
      r.writes++;
      r.add(
        swapA: k,
        line: 5,
        note: '右半边剩余 ${r.a[k]} 写入 a[$k]',
        merge: aux(i, j, k + 1),
      );
      k++;
    }
    r.add(line: 5, note: '区间 [$lo, $hi] 合并完成');
  }

  r.rangeLo = 0;
  r.rangeHi = n - 1;
  r.add(line: 0, note: '准备开始归并排序');
  sortRange(0, n - 1);
  r.rangeLo = null;
  r.rangeHi = null;
  for (var k = 0; k < n; k++) {
    r.sorted.add(k);
  }
  r.add(line: 5, note: '排序完成');
  return r.frames;
}

List<SortFrame> _quickSort(List<int> input) {
  final r = _Recorder(input);
  final n = r.a.length;

  void quick(int lo, int hi) {
    if (lo > hi) return;
    if (lo == hi) {
      r.sorted.add(lo);
      return;
    }
    r.rangeLo = lo;
    r.rangeHi = hi;
    final pivotValue = r.a[hi];
    r.add(
      line: 2,
      pivot: hi,
      note: '区间 [$lo, $hi]，取基准 pivot = a[$hi] = $pivotValue',
    );
    var i = lo;
    for (var j = lo; j < hi; j++) {
      r.comparisons++;
      r.accesses += 2;
      r.add(
        compareA: j,
        compareB: hi,
        pivot: hi,
        line: 4,
        note: '比较 a[$j]=${r.a[j]} 与基准 $pivotValue',
      );
      if (r.a[j] < pivotValue) {
        if (i != j) {
          r.swapAt(i, j);
          r.add(
            swapA: i,
            swapB: j,
            pivot: hi,
            line: 4,
            note: 'a[$j] < 基准，交换 a[$i] 与 a[$j]',
          );
        } else {
          r.add(
            compareA: j,
            pivot: hi,
            line: 4,
            note: 'a[$j] < 基准，i 前进',
          );
        }
        i++;
      }
    }
    r.swapAt(i, hi);
    r.sorted.add(i);
    r.add(
      swapA: i,
      swapB: hi,
      pivot: i,
      line: 5,
      note: '基准 $pivotValue 放到最终位置 a[$i]',
    );
    quick(lo, i - 1);
    quick(i + 1, hi);
  }

  r.rangeLo = 0;
  r.rangeHi = n - 1;
  r.add(line: 0, note: '准备开始快速排序');
  quick(0, n - 1);
  r.rangeLo = null;
  r.rangeHi = null;
  for (var k = 0; k < n; k++) {
    r.sorted.add(k);
  }
  r.add(line: 6, note: '排序完成');
  return r.frames;
}

List<SortFrame> _heapSort(List<int> input) {
  final r = _Recorder(input);
  final n = r.a.length;

  void siftDown(int root, int end) {
    var i = root;
    while (true) {
      final child = 2 * i + 1;
      if (child > end) break;
      var larger = child;
      if (child + 1 <= end) {
        r.comparisons++;
        r.accesses += 2;
        r.add(
          compareA: child,
          compareB: child + 1,
          line: 2,
          note:
              '比较左右子节点 a[$child]=${r.a[child]} 与 a[${child + 1}]=${r.a[child + 1]}',
        );
        if (r.a[child + 1] > r.a[child]) larger = child + 1;
      }
      r.comparisons++;
      r.accesses += 2;
      r.add(
        compareA: i,
        compareB: larger,
        line: 2,
        note: '比较父节点 a[$i]=${r.a[i]} 与较大子节点 a[$larger]=${r.a[larger]}',
      );
      if (r.a[i] >= r.a[larger]) break;
      r.swapAt(i, larger);
      r.add(
        swapA: i,
        swapB: larger,
        line: 3,
        note: '父节点小于子节点，交换 a[$i] 与 a[$larger]',
      );
      i = larger;
    }
  }

  r.rangeLo = 0;
  r.rangeHi = n - 1;
  r.add(line: 0, note: '开始构建最大堆');
  for (var i = (n >> 1) - 1; i >= 0; i--) {
    r.add(line: 1, note: '从 i=$i 开始向下调整');
    siftDown(i, n - 1);
  }
  r.add(line: 0, note: '最大堆构建完成');
  for (var end = n - 1; end > 0; end--) {
    r.swapAt(0, end);
    r.sorted.add(end);
    r.rangeHi = end - 1;
    r.add(
      swapA: 0,
      swapB: end,
      line: 4,
      note: '堆顶最大值 ${r.a[end]} 交换到末尾 a[$end]',
    );
    siftDown(0, end - 1);
  }
  r.sorted.add(0);
  r.rangeLo = null;
  r.rangeHi = null;
  r.add(line: 6, note: '排序完成');
  return r.frames;
}

final Map<String, SortSpec> kSortSpecs = <String, SortSpec>{
  'bubble-sort': SortSpec(
    id: 'bubble-sort',
    name: '冒泡排序',
    tagline: '相邻比较，最大值逐轮冒泡到末尾',
    description: '重复遍历数组，比较相邻元素并交换顺序错误的元素对；每轮结束后最大值就位。',
    pseudo: const [
      'for i = 0 到 n-2:',
      '  swapped = false',
      '    if a[j] > a[j+1]:',
      '      swap a[j], a[j+1]; swapped = true',
      '  若本轮未发生交换 → 提前结束',
      '排序完成',
    ],
    complexity: const ComplexityInfo(
      [
        ComplexityEntry('最佳', 'O(n)'),
        ComplexityEntry('平均', 'O(n²)'),
        ComplexityEntry('最差', 'O(n²)'),
        ComplexityEntry('空间', 'O(1)'),
        ComplexityEntry('稳定', '是'),
      ],
      note: '通过相邻元素比较与交换完成排序；带提前结束优化时，已有序数组只需一趟扫描。',
    ),
    buildFrames: _bubbleSort,
  ),
  'selection-sort': SortSpec(
    id: 'selection-sort',
    name: '选择排序',
    tagline: '每轮选出最小值，交换次数最少',
    description: '每一轮从未排序区间中选出最小元素，放到已排序区间的末尾。',
    pseudo: const [
      'for i = 0 到 n-2:',
      '  min = i',
      '  for j = i+1 到 n-1:',
      '    if a[j] < a[min]: min = j',
      '  swap a[i], a[min]',
      'a[i] 就位，继续下一轮',
    ],
    complexity: const ComplexityInfo(
      [
        ComplexityEntry('最佳', 'O(n²)'),
        ComplexityEntry('平均', 'O(n²)'),
        ComplexityEntry('最差', 'O(n²)'),
        ComplexityEntry('空间', 'O(1)'),
        ComplexityEntry('稳定', '否'),
      ],
      note: '无论数据是否有序都比较 O(n²) 次，但交换最多 n-1 次，适合写操作代价高的场景。',
    ),
    buildFrames: _selectionSort,
  ),
  'insertion-sort': SortSpec(
    id: 'insertion-sort',
    name: '插入排序',
    tagline: '逐步插入有序区，近乎有序时接近线性',
    description: '逐个取出元素插入左侧已排序区间，较大的元素依次后移腾出位置。',
    pseudo: const [
      'for i = 1 到 n-1:',
      '  key = a[i]',
      '  j = i - 1',
      '  while j >= 0 且 a[j] > key:',
      '    a[j+1] = a[j]',
      '    j--',
      '  a[j+1] = key',
      '排序完成',
    ],
    complexity: const ComplexityInfo(
      [
        ComplexityEntry('最佳', 'O(n)'),
        ComplexityEntry('平均', 'O(n²)'),
        ComplexityEntry('最差', 'O(n²)'),
        ComplexityEntry('空间', 'O(1)'),
        ComplexityEntry('稳定', '是'),
      ],
      note: '对几乎有序的数据接近线性时间，也是希尔排序与归并排序小数组优化里的常用子过程。',
    ),
    buildFrames: _insertionSort,
  ),
  'merge-sort': SortSpec(
    id: 'merge-sort',
    name: '归并排序',
    tagline: '分治拆半再合并，稳定 O(n log n)',
    description: '把数组递归拆成两半分别排序，再将两个有序子数组合并为一个有序数组。',
    pseudo: const [
      'mergeSort(lo, hi):',
      '  if lo >= hi: return',
      '  mid = (lo + hi) / 2',
      '  mergeSort(lo, mid); mergeSort(mid+1, hi)',
      '  比较左右两半的前端元素',
      '  把较小者依次写回原数组',
    ],
    complexity: const ComplexityInfo(
      [
        ComplexityEntry('最佳', 'O(n log n)'),
        ComplexityEntry('平均', 'O(n log n)'),
        ComplexityEntry('最差', 'O(n log n)'),
        ComplexityEntry('空间', 'O(n)'),
        ComplexityEntry('稳定', '是'),
      ],
      note: '拆分与合并全过程透明可见；稳定且最坏情况也有保证，代价是需要 O(n) 辅助空间。',
    ),
    buildFrames: _mergeSort,
  ),
  'quick-sort': SortSpec(
    id: 'quick-sort',
    name: '快速排序',
    tagline: '选基准分区，平均性能最优',
    description: '选取基准元素将数组划分为小于和大于两部分，再递归排序左右子区间。',
    pseudo: const [
      'quickSort(lo, hi):',
      '  if lo >= hi: return',
      '  pivot = a[hi]; i = lo',
      '  for j = lo 到 hi-1:',
      '    if a[j] < pivot: swap a[i], a[j]; i++',
      '  swap a[i], a[hi] // 基准就位',
      '递归左右两侧，排序完成',
    ],
    complexity: const ComplexityInfo(
      [
        ComplexityEntry('最佳', 'O(n log n)'),
        ComplexityEntry('平均', 'O(n log n)'),
        ComplexityEntry('最差', 'O(n²)'),
        ComplexityEntry('空间', 'O(log n)'),
        ComplexityEntry('稳定', '否'),
      ],
      note: '本演示采用取末尾元素为基准的 Lomuto 分区；已排序数组会退化为 O(n²)，实际实现常随机选基准。',
    ),
    buildFrames: _quickSort,
  ),
  'heap-sort': SortSpec(
    id: 'heap-sort',
    name: '堆排序',
    tagline: '最大堆原地排序，最坏也稳定 O(n log n)',
    description: '先把数组调整为最大堆，再反复把堆顶最大值交换到末尾并向下调整。',
    pseudo: const [
      '构建最大堆：for i = n/2-1 到 0',
      '  siftDown(i, end)',
      '    比较父节点与较大子节点',
      '    若父节点 < 子节点：交换并继续下沉',
      '交换堆顶 a[0] 与末尾 a[end]',
      '  堆范围缩小，siftDown(0, end-1)',
      '排序完成',
    ],
    complexity: const ComplexityInfo(
      [
        ComplexityEntry('最佳', 'O(n log n)'),
        ComplexityEntry('平均', 'O(n log n)'),
        ComplexityEntry('最差', 'O(n log n)'),
        ComplexityEntry('空间', 'O(1)'),
        ComplexityEntry('稳定', '否'),
      ],
      note: '建堆 O(n)，之后 n 次取堆顶各 O(log n)；原地排序且最坏情况有保证，缺点是不稳定、缓存局部性略差。',
    ),
    buildFrames: _heapSort,
  ),
};
