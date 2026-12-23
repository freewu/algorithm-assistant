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
        r.add(swapA: j, swapB: j + 1, line: 3, note: '交换 a[$j] 与 a[${j + 1}]');
      }
    }
    r.sorted.add(n - 1 - i);
    r.add(line: 4, note: '第 ${i + 1} 轮结束，a[${n - 1 - i}] 已就位');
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
        r.add(compareA: min, line: 3, note: '发现更小值，最小下标更新为 $min');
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
    r.add(line: 2, note: '拆分区间 [$lo, $hi] → [$lo, $mid] 与 [${mid + 1}, $hi]');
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
          r.add(compareA: j, pivot: hi, line: 4, note: 'a[$j] < 基准，i 前进');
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

List<SortFrame> _shellSort(List<int> input) {
  final r = _Recorder(input);
  final n = r.a.length;
  r.rangeLo = 0;
  r.rangeHi = n - 1;
  r.add(line: 0, note: '准备开始希尔排序');
  var gap = n ~/ 2;
  while (gap > 0) {
    r.add(line: 1, note: '当前增量 gap = $gap');
    for (var i = gap; i < n; i++) {
      final temp = r.a[i];
      var j = i;
      r.rangeLo = i - gap;
      r.rangeHi = i;
      r.add(compareA: i, line: 2, note: '取出 a[$i] = $temp，按增量 $gap 分组插入');
      while (j >= gap) {
        r.comparisons++;
        r.accesses += 2;
        r.add(
          compareA: j - gap,
          compareB: j,
          line: 3,
          note: '比较 a[${j - gap}]=${r.a[j - gap]} 与 $temp',
        );
        if (r.a[j - gap] <= temp) break;
        r.a[j] = r.a[j - gap];
        r.writes++;
        r.accesses += 2;
        r.add(swapA: j, line: 4, note: 'a[$j] 后移为 ${r.a[j]}');
        j -= gap;
      }
      r.a[j] = temp;
      r.writes++;
      r.add(swapA: j, line: 5, note: '把 $temp 放入 a[$j]');
    }
    gap ~/= 2;
  }
  r.rangeLo = null;
  r.rangeHi = null;
  for (var k = 0; k < n; k++) {
    r.sorted.add(k);
  }
  r.add(line: 6, note: '排序完成');
  return r.frames;
}

List<SortFrame> _combSort(List<int> input) {
  final r = _Recorder(input);
  final n = r.a.length;
  r.rangeLo = 0;
  r.rangeHi = n - 1;
  r.add(line: 0, note: '准备开始梳排序');
  var gap = n;
  var swapped = true;
  while (gap > 1 || swapped) {
    gap = (gap / 1.3).floor();
    if (gap < 1) gap = 1;
    swapped = false;
    r.add(line: 1, note: '收缩间距 gap = $gap');
    for (var i = 0; i + gap < n; i++) {
      r.comparisons++;
      r.accesses += 2;
      r.add(
        compareA: i,
        compareB: i + gap,
        line: 2,
        note: '比较 a[$i]=${r.a[i]} 与 a[${i + gap}]=${r.a[i + gap]}',
      );
      if (r.a[i] > r.a[i + gap]) {
        r.swapAt(i, i + gap);
        swapped = true;
        r.add(
          swapA: i,
          swapB: i + gap,
          line: 3,
          note: '交换 a[$i] 与 a[${i + gap}]',
        );
      }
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

List<SortFrame> _cycleSort(List<int> input) {
  final r = _Recorder(input);
  final n = r.a.length;
  r.rangeLo = 0;
  r.rangeHi = n - 1;
  r.add(line: 0, note: '准备开始循环排序（原地最小写入）');
  for (var start = 0; start < n - 1; start++) {
    var item = r.a[start];
    var pos = start;
    r.add(line: 1, compareA: start, note: '从 start=$start 开始寻找元素 $item 的最终位置');
    for (var i = start + 1; i < n; i++) {
      r.comparisons++;
      r.accesses += 2;
      r.add(
        compareA: i,
        compareB: start,
        line: 2,
        note: 'a[$i]=${r.a[i]} ${r.a[i] < item ? '<' : '>='} $item',
      );
      if (r.a[i] < item) pos++;
    }
    if (pos == start) {
      r.sorted.add(start);
      r.add(line: 3, note: '$item 已在正确位置');
      continue;
    }
    while (item == r.a[pos]) {
      pos++;
    }
    final temp = r.a[pos];
    r.a[pos] = item;
    r.writes++;
    r.add(swapA: pos, line: 4, note: '把 $item 写入最终位置 a[$pos]');
    item = temp;
    r.rangeLo = start;
    while (pos != start) {
      pos = start;
      for (var i = start + 1; i < n; i++) {
        r.comparisons++;
        r.accesses += 2;
        r.add(compareA: i, line: 2, note: '为 $item 统计小于它的元素个数');
        if (r.a[i] < item) pos++;
      }
      while (item == r.a[pos]) {
        pos++;
      }
      final next = r.a[pos];
      r.a[pos] = item;
      r.writes++;
      r.add(swapA: pos, line: 4, note: '把 $item 写入最终位置 a[$pos]');
      item = next;
    }
    r.sorted.add(start);
    r.add(line: 5, note: '第 ${start + 1} 个循环完成');
  }
  r.rangeLo = null;
  r.rangeHi = null;
  for (var k = 0; k < n; k++) {
    r.sorted.add(k);
  }
  r.add(line: 6, note: '排序完成');
  return r.frames;
}

List<SortFrame> _pancakeSort(List<int> input) {
  final r = _Recorder(input);
  final n = r.a.length;

  void flip(int k) {
    r.add(line: 3, note: '翻转前缀 a[0..$k]');
    var left = 0;
    var right = k;
    while (left < right) {
      r.swapAt(left, right);
      r.add(
        swapA: left,
        swapB: right,
        line: 4,
        note: '交换 a[$left] 与 a[$right]',
      );
      left++;
      right--;
    }
  }

  r.rangeLo = 0;
  r.rangeHi = n - 1;
  r.add(line: 0, note: '准备开始煎饼排序');
  for (var end = n - 1; end > 0; end--) {
    r.rangeLo = 0;
    r.rangeHi = end;
    var maxIdx = 0;
    r.add(line: 1, note: '在前 ${end + 1} 个元素中找最大值');
    for (var i = 1; i <= end; i++) {
      r.comparisons++;
      r.accesses += 2;
      r.add(
        compareA: i,
        compareB: maxIdx,
        line: 1,
        note: '比较 a[$i]=${r.a[i]} 与当前最大 a[$maxIdx]=${r.a[maxIdx]}',
      );
      if (r.a[i] > r.a[maxIdx]) maxIdx = i;
    }
    if (maxIdx == end) {
      r.sorted.add(end);
      r.add(line: 5, note: '最大值已在末尾 a[$end]');
      continue;
    }
    flip(maxIdx);
    flip(end);
    r.sorted.add(end);
    r.add(line: 5, note: '最大值 ${r.a[end]} 已翻转到 a[$end]');
  }
  r.sorted.add(0);
  r.rangeLo = null;
  r.rangeHi = null;
  r.add(line: 6, note: '排序完成');
  return r.frames;
}

List<SortFrame> _countingSort(List<int> input) {
  final r = _Recorder(input);
  final n = r.a.length;
  final maxValue = r.a.reduce((a, b) => a > b ? a : b);
  final counts = List<int>.filled(maxValue + 1, 0);
  r.rangeLo = 0;
  r.rangeHi = n - 1;
  r.add(line: 0, note: '建立计数数组，长度 ${maxValue + 1}');
  for (var i = 0; i < n; i++) {
    counts[r.a[i]]++;
    r.accesses++;
    r.add(
      compareA: i,
      line: 1,
      note: '统计 a[$i] = ${r.a[i]}，counts[${r.a[i]}] = ${counts[r.a[i]]}',
    );
  }
  var write = 0;
  final output = List<int>.filled(n, 0);
  for (var value = 0; value <= maxValue; value++) {
    while (counts[value] > 0) {
      output[write] = value;
      counts[value]--;
      r.writes++;
      write++;
    }
    if (write > 0) {
      r.add(line: 2, note: '按值从小到大输出，已写入 $write 个元素');
    }
  }
  r.rangeLo = null;
  r.rangeHi = null;
  for (var i = 0; i < n; i++) {
    r.a[i] = output[i];
    r.sorted.add(i);
    r.add(line: 3, note: '把 ${output[i]} 写回 a[$i]');
  }
  r.add(line: 4, note: '计数排序完成');
  return r.frames;
}

List<SortFrame> _bucketSort(List<int> input) {
  final r = _Recorder(input);
  final n = r.a.length;
  final maxValue = r.a.reduce((a, b) => a > b ? a : b);
  final bucketCount = 5;
  final buckets = List<List<int>>.generate(bucketCount, (_) => <int>[]);
  r.rangeLo = 0;
  r.rangeHi = n - 1;
  r.add(line: 0, note: '把元素分配到 $bucketCount 个桶中');
  for (var i = 0; i < n; i++) {
    final value = r.a[i];
    final bucket = ((value * bucketCount) ~/ (maxValue + 1)).clamp(
      0,
      bucketCount - 1,
    );
    buckets[bucket].add(value);
    r.accesses++;
    r.add(
      line: 1,
      note: 'a[$i] = $value 放入桶 $bucket（桶内 ${buckets[bucket].join(', ')}）',
    );
  }
  var write = 0;
  r.rangeLo = null;
  r.rangeHi = null;
  for (var b = 0; b < bucketCount; b++) {
    final bucket = buckets[b];
    bucket.sort();
    r.add(line: 2, note: '桶 $b 排序后为 [${bucket.join(', ')}]');
    for (final value in bucket) {
      r.a[write] = value;
      r.writes++;
      r.add(swapA: write, line: 3, note: '将 $value 写回 a[$write]');
      write++;
    }
  }
  for (var i = 0; i < n; i++) {
    r.sorted.add(i);
  }
  r.add(line: 4, note: '桶排序完成');
  return r.frames;
}

List<SortFrame> _radixSort(List<int> input) {
  final r = _Recorder(input);
  final n = r.a.length;
  final maxValue = r.a.reduce((a, b) => a > b ? a : b);
  r.rangeLo = 0;
  r.rangeHi = n - 1;
  r.add(line: 0, note: '准备开始基数排序（LSD）');
  var exp = 1;
  while (maxValue ~/ exp > 0) {
    final output = List<int>.filled(n, 0);
    final counts = List<int>.filled(10, 0);
    r.add(
      line: 1,
      note:
          '按第 ${exp == 1
              ? 1
              : exp == 10
              ? 2
              : 3} 位（exp = $exp）排序',
    );
    for (var i = 0; i < n; i++) {
      final digit = (r.a[i] ~/ exp) % 10;
      counts[digit]++;
      r.accesses++;
      r.add(compareA: i, line: 1, note: 'a[$i] = ${r.a[i]} 的当前位数字是 $digit');
    }
    for (var i = 1; i < 10; i++) {
      counts[i] += counts[i - 1];
    }
    for (var i = n - 1; i >= 0; i--) {
      final digit = (r.a[i] ~/ exp) % 10;
      counts[digit]--;
      output[counts[digit]] = r.a[i];
      r.accesses++;
    }
    for (var i = 0; i < n; i++) {
      r.a[i] = output[i];
      r.writes++;
      r.add(swapA: i, line: 2, note: '按当前位稳定写回 a[$i] = ${output[i]}');
    }
    exp *= 10;
  }
  r.rangeLo = null;
  r.rangeHi = null;
  for (var k = 0; k < n; k++) {
    r.sorted.add(k);
  }
  r.add(line: 3, note: '基数排序完成');
  return r.frames;
}

List<SortFrame> _pigeonholeSort(List<int> input) {
  final r = _Recorder(input);
  final n = r.a.length;
  final minValue = r.a.reduce((a, b) => a < b ? a : b);
  final maxValue = r.a.reduce((a, b) => a > b ? a : b);
  final range = maxValue - minValue + 1;
  final holes = List<int>.filled(range, 0);
  r.rangeLo = 0;
  r.rangeHi = n - 1;
  r.add(line: 0, note: '值域 [$minValue, $maxValue]，共 $range 个鸽巢');
  for (var i = 0; i < n; i++) {
    final value = r.a[i];
    holes[value - minValue] = value;
    r.accesses++;
    r.add(
      compareA: i,
      line: 1,
      note: '把 a[$i] = $value 放入第 ${value - minValue} 号鸽巢',
    );
  }
  var write = 0;
  r.rangeLo = null;
  r.rangeHi = null;
  for (var i = 0; i < range; i++) {
    if (holes[i] == 0) continue;
    r.a[write] = holes[i];
    r.writes++;
    r.add(swapA: write, line: 2, note: '按鸽巢顺序写回 a[$write] = ${holes[i]}');
    write++;
  }
  for (var k = 0; k < n; k++) {
    r.sorted.add(k);
  }
  r.add(line: 3, note: '鸽巢排序完成');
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
    complexity: const ComplexityInfo([
      ComplexityEntry('最佳', 'O(n)'),
      ComplexityEntry('平均', 'O(n²)'),
      ComplexityEntry('最差', 'O(n²)'),
      ComplexityEntry('空间', 'O(1)'),
      ComplexityEntry('稳定', '是'),
    ], note: '通过相邻元素比较与交换完成排序；带提前结束优化时，已有序数组只需一趟扫描。'),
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
    complexity: const ComplexityInfo([
      ComplexityEntry('最佳', 'O(n²)'),
      ComplexityEntry('平均', 'O(n²)'),
      ComplexityEntry('最差', 'O(n²)'),
      ComplexityEntry('空间', 'O(1)'),
      ComplexityEntry('稳定', '否'),
    ], note: '无论数据是否有序都比较 O(n²) 次，但交换最多 n-1 次，适合写操作代价高的场景。'),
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
    complexity: const ComplexityInfo([
      ComplexityEntry('最佳', 'O(n)'),
      ComplexityEntry('平均', 'O(n²)'),
      ComplexityEntry('最差', 'O(n²)'),
      ComplexityEntry('空间', 'O(1)'),
      ComplexityEntry('稳定', '是'),
    ], note: '对几乎有序的数据接近线性时间，也是希尔排序与归并排序小数组优化里的常用子过程。'),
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
    complexity: const ComplexityInfo([
      ComplexityEntry('最佳', 'O(n log n)'),
      ComplexityEntry('平均', 'O(n log n)'),
      ComplexityEntry('最差', 'O(n log n)'),
      ComplexityEntry('空间', 'O(n)'),
      ComplexityEntry('稳定', '是'),
    ], note: '拆分与合并全过程透明可见；稳定且最坏情况也有保证，代价是需要 O(n) 辅助空间。'),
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
    complexity: const ComplexityInfo([
      ComplexityEntry('最佳', 'O(n log n)'),
      ComplexityEntry('平均', 'O(n log n)'),
      ComplexityEntry('最差', 'O(n²)'),
      ComplexityEntry('空间', 'O(log n)'),
      ComplexityEntry('稳定', '否'),
    ], note: '本演示采用取末尾元素为基准的 Lomuto 分区；已排序数组会退化为 O(n²)，实际实现常随机选基准。'),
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
    complexity: const ComplexityInfo([
      ComplexityEntry('最佳', 'O(n log n)'),
      ComplexityEntry('平均', 'O(n log n)'),
      ComplexityEntry('最差', 'O(n log n)'),
      ComplexityEntry('空间', 'O(1)'),
      ComplexityEntry('稳定', '否'),
    ], note: '建堆 O(n)，之后 n 次取堆顶各 O(log n)；原地排序且最坏情况有保证，缺点是不稳定、缓存局部性略差。'),
    buildFrames: _heapSort,
  ),
  'shell-sort': SortSpec(
    id: 'shell-sort',
    name: '希尔排序',
    tagline: '按增量分组插入排序',
    description: '按逐渐缩小的增量 gap 把数组分成若干子序列分别插入排序，最后 gap=1 时完成整体排序。',
    pseudo: const [
      'gap = n / 2',
      'while gap > 0:',
      '  for i = gap 到 n-1:',
      '    temp = a[i]; j = i',
      '    while j >= gap 且 a[j-gap] > temp:',
      '      a[j] = a[j-gap]; j -= gap',
      '    a[j] = temp',
      '  gap = gap / 2',
      '排序完成',
    ],
    complexity: const ComplexityInfo([
      ComplexityEntry('最佳', 'O(n log n)'),
      ComplexityEntry('平均', 'O(n^1.3)'),
      ComplexityEntry('最差', 'O(n²)'),
      ComplexityEntry('空间', 'O(1)'),
      ComplexityEntry('稳定', '否'),
    ], note: '增量序列会影响实际复杂度；它是插入排序的改进版，让元素先大步接近最终位置，减少最后移动次数。'),
    buildFrames: _shellSort,
  ),
  'comb-sort': SortSpec(
    id: 'comb-sort',
    name: '梳排序',
    tagline: '用缩小的间距消除小元素尾巴',
    description: '像梳子一样按较大间距比较并交换元素，每一轮把间距除以 1.3，最后以间距 1 做冒泡收尾。',
    pseudo: const [
      'gap = n; swapped = true',
      'while gap > 1 或 swapped:',
      '  gap = floor(gap / 1.3); if gap < 1: gap = 1',
      '  swapped = false',
      '  for i = 0 到 n-gap-1:',
      '    if a[i] > a[i+gap]: 交换; swapped = true',
      '排序完成',
    ],
    complexity: const ComplexityInfo([
      ComplexityEntry('最佳', 'O(n log n)'),
      ComplexityEntry('平均', 'O(n² / 2^p)'),
      ComplexityEntry('最差', 'O(n²)'),
      ComplexityEntry('空间', 'O(1)'),
      ComplexityEntry('稳定', '否'),
    ], note: '通过 1.3 的收缩因子先消除数组尾部的小元素，减少冒泡排序最坏情况下的长距离移动。'),
    buildFrames: _combSort,
  ),
  'cycle-sort': SortSpec(
    id: 'cycle-sort',
    name: '循环排序',
    tagline: '每个元素只写一次的原地排序',
    description: '把元素放到它最终应该在的位置，并沿着循环逐个放置，理论上写入次数最少。',
    pseudo: const [
      'for start = 0 到 n-2:',
      '  item = a[start]; pos = start',
      '  for i = start+1 到 n-1:',
      '    if a[i] < item: pos++',
      '  若 pos != start: 交换 item 与 a[pos]',
      '  沿循环继续放置直到回到 start',
      '标记该循环完成',
      '排序完成',
    ],
    complexity: const ComplexityInfo([
      ComplexityEntry('最佳', 'O(n²)'),
      ComplexityEntry('平均', 'O(n²)'),
      ComplexityEntry('最差', 'O(n²)'),
      ComplexityEntry('空间', 'O(1)'),
      ComplexityEntry('稳定', '否'),
    ], note: '循环排序最小化写入次数，适合写入代价昂贵的存储；代价是比较次数固定为 O(n²)。'),
    buildFrames: _cycleSort,
  ),
  'pancake-sort': SortSpec(
    id: 'pancake-sort',
    name: '煎饼排序',
    tagline: '只用翻转操作完成排序',
    description: '每次找到未排序部分的最大值，先用一次前缀翻转把它移到开头，再翻转整个未排序前缀放到末尾。',
    pseudo: const [
      'for end = n-1 到 1:',
      '  maxIdx = 前 end+1 个元素中最大值的下标',
      '  若 maxIdx == end: 继续',
      '  flip(maxIdx)  // 翻到开头',
      '  flip(end)    // 翻到末尾',
      '标记 a[end] 已就位',
      '排序完成',
    ],
    complexity: const ComplexityInfo([
      ComplexityEntry('最佳', 'O(n)'),
      ComplexityEntry('平均', 'O(n log n)'),
      ComplexityEntry('最差', 'O(n²)'),
      ComplexityEntry('空间', 'O(1)'),
      ComplexityEntry('稳定', '否'),
    ], note: '煎饼排序用两次前缀翻转把当前最大值放到末尾，常用于讨论翻转次数下界与 NP-hard 变体。'),
    buildFrames: _pancakeSort,
  ),
  'counting-sort': SortSpec(
    id: 'counting-sort',
    name: '计数排序',
    tagline: '统计每个值的出现次数',
    description: '用计数数组统计每个整数出现的次数，再按值从小到大依次输出，适合值域较小的整数数据。',
    pseudo: const [
      'counts = 长度为 max+1 的全 0 数组',
      'for x in a: counts[x]++',
      'for value = 0 到 max:',
      '  while counts[value] > 0:',
      '    输出 value; counts[value]--',
      '把输出写回原数组',
      '排序完成',
    ],
    complexity: const ComplexityInfo([
      ComplexityEntry('最佳', 'O(n + k)'),
      ComplexityEntry('平均', 'O(n + k)'),
      ComplexityEntry('最差', 'O(n + k)'),
      ComplexityEntry('空间', 'O(k)'),
      ComplexityEntry('稳定', '是'),
    ], note: 'k 为值域大小；当 k 远小于 n log n 时非常快，但值域过大时计数数组会浪费大量空间。'),
    buildFrames: _countingSort,
  ),
  'bucket-sort': SortSpec(
    id: 'bucket-sort',
    name: '桶排序',
    tagline: '分桶后各桶分别排序',
    description: '把元素按值域映射到若干桶中，对每个桶单独排序，再按桶顺序写回原数组。',
    pseudo: const [
      '创建 m 个空桶',
      'for x in a:',
      '  bucket = floor(x * m / (max + 1))',
      '  buckets[bucket].add(x)',
      '对每个桶内部排序',
      '按桶顺序依次写回原数组',
      '排序完成',
    ],
    complexity: const ComplexityInfo([
      ComplexityEntry('最佳', 'O(n + k)'),
      ComplexityEntry('平均', 'O(n + k)'),
      ComplexityEntry('最差', 'O(n²)'),
      ComplexityEntry('空间', 'O(n + k)'),
      ComplexityEntry('稳定', '是'),
    ], note: '桶排序的性能取决于数据分布是否均匀；桶内可用插入排序，桶数量与值域映射需要合理选择。'),
    buildFrames: _bucketSort,
  ),
  'radix-sort': SortSpec(
    id: 'radix-sort',
    name: '基数排序',
    tagline: '按每一位稳定排序（LSD）',
    description: '从最低位开始，对每一位执行稳定的计数排序，经过最多 d 轮后所有整数自然有序。',
    pseudo: const [
      'exp = 1',
      'while max / exp > 0:',
      '  counts = 10 位计数器',
      '  统计 a[i] 的当前位 (a[i] / exp) % 10',
      '  按当前位稳定分配到输出数组',
      '  写回 a，exp = exp * 10',
      '排序完成',
    ],
    complexity: const ComplexityInfo([
      ComplexityEntry('最佳', 'O(d(n + b))'),
      ComplexityEntry('平均', 'O(d(n + b))'),
      ComplexityEntry('最差', 'O(d(n + b))'),
      ComplexityEntry('空间', 'O(n + b)'),
      ComplexityEntry('稳定', '是'),
    ], note: 'd 为最大数的位数，b 为基数（十进制时 b=10）；每一轮必须使用稳定排序才能保证最终结果正确。'),
    buildFrames: _radixSort,
  ),
  'pigeonhole-sort': SortSpec(
    id: 'pigeonhole-sort',
    name: '鸽巢排序',
    tagline: '值域内每个值准备一个鸽巢',
    description: '当待排序整数落在连续值域 [min, max] 内时，为每个可能的值准备一个位置，直接放入并顺序读出。',
    pseudo: const [
      'holes = 长度为 max-min+1 的数组',
      'for x in a:',
      '  holes[x - min] = x',
      'for hole in holes:',
      '  若非空: 依次写回数组',
      '排序完成',
    ],
    complexity: const ComplexityInfo([
      ComplexityEntry('最佳', 'O(n + range)'),
      ComplexityEntry('平均', 'O(n + range)'),
      ComplexityEntry('最差', 'O(n + range)'),
      ComplexityEntry('空间', 'O(range)'),
      ComplexityEntry('稳定', '是'),
    ], note: '鸽巢排序是计数排序的简化版，要求值域 range 不大；若 range 远大于 n 则空间与时间都会退化。'),
    buildFrames: _pigeonholeSort,
  ),
};
