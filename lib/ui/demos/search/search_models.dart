import 'dart:math';

import '../widgets/demo_kit.dart';

/// 查找演示的一帧。
class SearchFrame {
  const SearchFrame({
    required this.values,
    required this.target,
    required this.comparisons,
    required this.accesses,
    required this.codeLine,
    required this.note,
    required this.scanned,
    this.lo,
    this.hi,
    this.mid,
    this.found,
    this.notFound = false,
  });

  final List<int> values;
  final int target;
  final int? lo;
  final int? hi;

  /// 当前正在比较的下标（二分中点 / 线性扫描位置）。
  final int? mid;

  /// 找到的位置。
  final int? found;

  /// 顺序扫描已经检查过的下标。
  final Set<int> scanned;

  final int comparisons;
  final int accesses;
  final int codeLine;
  final String note;
  final bool notFound;
}

class SearchSpec {
  const SearchSpec({
    required this.id,
    required this.name,
    required this.tagline,
    required this.description,
    required this.pseudo,
    required this.complexity,
    required this.requiresSorted,
    required this.buildFrames,
  });

  final String id;
  final String name;
  final String tagline;
  final String description;
  final List<String> pseudo;
  final ComplexityInfo complexity;
  final bool requiresSorted;
  final List<SearchFrame> Function(List<int> values, int target) buildFrames;
}

/// 生成 size 个互不相同的随机数（1..99）；[sorted] 为 true 时升序排列。
List<int> randomSearchArray(int size, bool sorted, [Random? rng]) {
  final random = rng ?? Random();
  final pool = List<int>.generate(99, (i) => i + 1)..shuffle(random);
  final values = pool.take(size.clamp(2, 40)).toList();
  if (sorted) values.sort();
  return values;
}

/// 随机选一个查找目标：大概率命中数组元素，小概率故意不在数组中。
int randomSearchTarget(List<int> values, [Random? rng]) {
  final random = rng ?? Random();
  if (values.isEmpty) return 0;
  if (random.nextDouble() < 0.22) {
    final excluded = values.toSet();
    final candidates = <int>[
      for (var v = 1; v <= 99; v++)
        if (!excluded.contains(v)) v,
    ];
    if (candidates.isNotEmpty) {
      return candidates[random.nextInt(candidates.length)];
    }
  }
  return values[random.nextInt(values.length)];
}

List<SearchFrame> _binarySearchFrames(List<int> values, int target) {
  final frames = <SearchFrame>[];
  var comparisons = 0;
  var accesses = 0;
  var lo = 0;
  var hi = values.length - 1;

  void add({
    int line = 0,
    String note = '',
    int? mid,
    int? found,
    bool notFound = false,
  }) {
    frames.add(
      SearchFrame(
        values: List<int>.of(values),
        target: target,
        lo: lo,
        hi: hi,
        mid: mid,
        found: found,
        scanned: const <int>{},
        comparisons: comparisons,
        accesses: accesses,
        codeLine: line,
        note: note,
        notFound: notFound,
      ),
    );
  }

  add(line: 0, note: '有序数组准备就绪，目标值 target = $target');
  while (lo <= hi) {
    final mid = (lo + hi) >> 1;
    comparisons++;
    accesses++;
    add(
      mid: mid,
      line: 2,
      note: '区间 [$lo, $hi]，计算中点 mid = $mid，a[$mid] = ${values[mid]}',
    );
    add(
      mid: mid,
      line: 3,
      note: '比较 a[$mid] = ${values[mid]} 与 target = $target',
    );
    if (values[mid] == target) {
      add(
        mid: mid,
        found: mid,
        line: 3,
        note: 'a[$mid] == target，在位置 $mid 找到目标',
      );
      return frames;
    }
    if (values[mid] < target) {
      lo = mid + 1;
      add(
        mid: mid,
        line: 4,
        note: 'a[$mid] < target，舍弃左半，lo 移到 $lo',
      );
    } else {
      hi = mid - 1;
      add(
        mid: mid,
        line: 5,
        note: 'a[$mid] > target，舍弃右半，hi 移到 $hi',
      );
    }
  }
  add(
    line: 6,
    notFound: true,
    note: '区间为空（lo > hi），数组中不存在 $target',
  );
  return frames;
}

List<SearchFrame> _linearSearchFrames(List<int> values, int target) {
  final frames = <SearchFrame>[];
  var comparisons = 0;
  var accesses = 0;
  final scanned = <int>{};

  void add({
    int line = 0,
    String note = '',
    int? mid,
    int? found,
    bool notFound = false,
  }) {
    frames.add(
      SearchFrame(
        values: List<int>.of(values),
        target: target,
        mid: mid,
        found: found,
        scanned: Set<int>.of(scanned),
        comparisons: comparisons,
        accesses: accesses,
        codeLine: line,
        note: note,
        notFound: notFound,
      ),
    );
  }

  add(line: 0, note: '数组准备就绪，目标值 target = $target');
  for (var i = 0; i < values.length; i++) {
    comparisons++;
    accesses++;
    add(
      mid: i,
      line: 1,
      note: '检查第 $i 个元素 a[$i] = ${values[i]} 是否等于 $target',
    );
    if (values[i] == target) {
      add(
        mid: i,
        found: i,
        line: 2,
        note: 'a[$i] == target，在位置 $i 找到目标',
      );
      return frames;
    }
    scanned.add(i);
  }
  add(
    line: 3,
    notFound: true,
    note: '扫描完所有元素，未找到 $target',
  );
  return frames;
}

final Map<String, SearchSpec> kSearchSpecs = <String, SearchSpec>{
  'binary-search': SearchSpec(
    id: 'binary-search',
    name: '二分查找',
    tagline: '每次比较缩小一半范围，O(log n)',
    description: '在已排序数组上，每次取中间位置与目标比较，把搜索范围缩小一半。',
    requiresSorted: true,
    pseudo: const [
      'lo = 0, hi = n - 1',
      'while lo <= hi:',
      '  mid = (lo + hi) / 2',
      '  if a[mid] == target → 找到',
      '  else if a[mid] < target → lo = mid + 1',
      '  else → hi = mid - 1',
      'return -1 // 未找到',
    ],
    complexity: const ComplexityInfo(
      [
        ComplexityEntry('最佳', 'O(1)'),
        ComplexityEntry('平均', 'O(log n)'),
        ComplexityEntry('最差', 'O(log n)'),
        ComplexityEntry('空间', 'O(1)'),
      ],
      note: '每次比较把区间长度减半，n 个元素最多只需约 log₂n 次比较；前提是数组已排序。',
    ),
    buildFrames: _binarySearchFrames,
  ),
  'linear-search': SearchSpec(
    id: 'linear-search',
    name: '线性搜索',
    tagline: '逐个扫描，不要求数组有序',
    description: '从第一个元素开始依次比较，直到找到目标或扫描完整个数组。',
    requiresSorted: false,
    pseudo: const [
      'for i = 0 到 n - 1:',
      '  if a[i] == target → 找到, return i',
      '    继续检查下一个元素',
      'return -1 // 未找到',
    ],
    complexity: const ComplexityInfo(
      [
        ComplexityEntry('最佳', 'O(1)'),
        ComplexityEntry('平均', 'O(n)'),
        ComplexityEntry('最差', 'O(n)'),
        ComplexityEntry('空间', 'O(1)'),
      ],
      note: '不要求数据有序是它相对二分查找的优势；n 个元素最坏需要比较 n 次。',
    ),
    buildFrames: _linearSearchFrames,
  ),
};
