import '../demos/algorithm_info.dart';
import 'template_model.dart';

/// 演示目录中有、原模板库缺失的算法模板（由演示清单补全）。
final List<CodeTemplate> kExtraCodeTemplates = <CodeTemplate>[
  CodeTemplate(
    id: 'selection-sort',
    title: '选择排序',
    english: 'Selection Sort',
    summary: '每轮选出最小值，交换次数最少',
    category: DemoCategory.sort,
    demoId: 'selection-sort',
    codes: <String, String>{
      'cpp': r'''
#include <vector>
#include <utility>

void selectionSort(std::vector<int>& a) {
    int n = static_cast<int>(a.size());
    for (int i = 0; i < n - 1; ++i) {
        int minIdx = i;
        for (int j = i + 1; j < n; ++j) {
            if (a[j] < a[minIdx]) minIdx = j;
        }
        if (minIdx != i) std::swap(a[i], a[minIdx]);
    }
}
''',
      'python': r'''
def selection_sort(a):
    n = len(a)
    for i in range(n - 1):
        min_idx = i
        for j in range(i + 1, n):
            if a[j] < a[min_idx]:
                min_idx = j
        if min_idx != i:
            a[i], a[min_idx] = a[min_idx], a[i]
    return a
''',
      'java': r'''
public class SelectionSort {
    public static void selectionSort(int[] a) {
        int n = a.length;
        for (int i = 0; i < n - 1; i++) {
            int minIdx = i;
            for (int j = i + 1; j < n; j++) {
                if (a[j] < a[minIdx]) minIdx = j;
            }
            if (minIdx != i) {
                int tmp = a[i];
                a[i] = a[minIdx];
                a[minIdx] = tmp;
            }
        }
    }
}
''',
      'javascript': r'''
function selectionSort(a) {
  const n = a.length;
  for (let i = 0; i < n - 1; i++) {
    let minIdx = i;
    for (let j = i + 1; j < n; j++) {
      if (a[j] < a[minIdx]) minIdx = j;
    }
    if (minIdx !== i) {
      [a[i], a[minIdx]] = [a[minIdx], a[i]];
    }
  }
  return a;
}
''',
      'go': r'''
package main

func selectionSort(a []int) []int {
	n := len(a)
	for i := 0; i < n-1; i++ {
		minIdx := i
		for j := i + 1; j < n; j++ {
			if a[j] < a[minIdx] {
				minIdx = j
			}
		}
		if minIdx != i {
			a[i], a[minIdx] = a[minIdx], a[i]
		}
	}
	return a
}
''',
      'php': r'''
<?php
function selectionSort(array $a): array {
    $n = count($a);
    for ($i = 0; $i < $n - 1; $i++) {
        $minIdx = $i;
        for ($j = $i + 1; $j < $n; $j++) {
            if ($a[$j] < $a[$minIdx]) {
                $minIdx = $j;
            }
        }
        if ($minIdx !== $i) {
            $tmp = $a[$i];
            $a[$i] = $a[$minIdx];
            $a[$minIdx] = $tmp;
        }
    }
    return $a;
}
''',
      'typescript': r'''
function selectionSort(a: number[]): number[] {
  const n = a.length;
  for (let i = 0; i < n - 1; i++) {
    let minIdx = i;
    for (let j = i + 1; j < n; j++) {
      if (a[j] < a[minIdx]) minIdx = j;
    }
    if (minIdx !== i) {
      [a[i], a[minIdx]] = [a[minIdx], a[i]];
    }
  }
  return a;
}
''',
      'ruby': r'''
def selection_sort(a)
  n = a.length
  (0...n - 1).each do |i|
    min_idx = i
    ((i + 1)...n).each do |j|
      min_idx = j if a[j] < a[min_idx]
    end
    a[i], a[min_idx] = a[min_idx], a[i] if min_idx != i
  end
  a
end
''',
      'rust': r'''
fn selection_sort(a: &mut Vec<i32>) {
    let n = a.len();
    for i in 0..n.saturating_sub(1) {
        let mut min_idx = i;
        for j in (i + 1)..n {
            if a[j] < a[min_idx] {
                min_idx = j;
            }
        }
        if min_idx != i {
            a.swap(i, min_idx);
        }
    }
}
''',
      'kotlin': r'''
fun selectionSort(a: IntArray): IntArray {
    val n = a.size
    for (i in 0 until n - 1) {
        var minIdx = i
        for (j in i + 1 until n) {
            if (a[j] < a[minIdx]) minIdx = j
        }
        if (minIdx != i) {
            val tmp = a[i]
            a[i] = a[minIdx]
            a[minIdx] = tmp
        }
    }
    return a
}
''',
      'swift': r'''
func selectionSort(_ a: inout [Int]) {
    let n = a.count
    for i in 0..<(n - 1) {
        var minIdx = i
        for j in (i + 1)..<n {
            if a[j] < a[minIdx] {
                minIdx = j
            }
        }
        if minIdx != i {
            a.swapAt(i, minIdx)
        }
    }
}
''',
    },
  ),
  CodeTemplate(
    id: 'insertion-sort',
    title: '插入排序',
    english: 'Insertion Sort',
    summary: '逐步插入有序区，近乎有序时接近线性',
    category: DemoCategory.sort,
    demoId: 'insertion-sort',
    codes: <String, String>{
      'cpp': r'''
#include <vector>
using namespace std;

void insertionSort(vector<int>& a) {
    for (int i = 1; i < (int)a.size(); i++) {
        int key = a[i];
        int j = i - 1;
        while (j >= 0 && a[j] > key) {
            a[j + 1] = a[j];
            j--;
        }
        a[j + 1] = key;
    }
}
''',
      'python': r'''
def insertion_sort(a):
    for i in range(1, len(a)):
        key = a[i]
        j = i - 1
        while j >= 0 and a[j] > key:
            a[j + 1] = a[j]
            j -= 1
        a[j + 1] = key
    return a
''',
      'java': r'''
public class InsertionSort {
    public static void insertionSort(int[] a) {
        for (int i = 1; i < a.length; i++) {
            int key = a[i];
            int j = i - 1;
            while (j >= 0 && a[j] > key) {
                a[j + 1] = a[j];
                j--;
            }
            a[j + 1] = key;
        }
    }
}
''',
      'javascript': r'''
function insertionSort(a) {
  for (let i = 1; i < a.length; i++) {
    const key = a[i];
    let j = i - 1;
    while (j >= 0 && a[j] > key) {
      a[j + 1] = a[j];
      j--;
    }
    a[j + 1] = key;
  }
  return a;
}
''',
      'go': r'''
package main

func insertionSort(a []int) []int {
	for i := 1; i < len(a); i++ {
		key := a[i]
		j := i - 1
		for j >= 0 && a[j] > key {
			a[j+1] = a[j]
			j--
		}
		a[j+1] = key
	}
	return a
}
''',
      'php': r'''
<?php
function insertionSort(array $a): array {
    $n = count($a);
    for ($i = 1; $i < $n; $i++) {
        $key = $a[$i];
        $j = $i - 1;
        while ($j >= 0 && $a[$j] > $key) {
            $a[$j + 1] = $a[$j];
            $j--;
        }
        $a[$j + 1] = $key;
    }
    return $a;
}
''',
      'typescript': r'''
function insertionSort(a: number[]): number[] {
  for (let i = 1; i < a.length; i++) {
    const key = a[i];
    let j = i - 1;
    while (j >= 0 && a[j] > key) {
      a[j + 1] = a[j];
      j--;
    }
    a[j + 1] = key;
  }
  return a;
}
''',
      'ruby': r'''
def insertion_sort(a)
  (1...a.length).each do |i|
    key = a[i]
    j = i - 1
    while j >= 0 && a[j] > key
      a[j + 1] = a[j]
      j -= 1
    end
    a[j + 1] = key
  end
  a
end
''',
      'rust': r'''
fn insertion_sort(a: &mut Vec<i32>) {
    for i in 1..a.len() {
        let key = a[i];
        let mut j = i as isize - 1;
        while j >= 0 && a[j as usize] > key {
            a[(j + 1) as usize] = a[j as usize];
            j -= 1;
        }
        a[(j + 1) as usize] = key;
    }
}
''',
      'kotlin': r'''
fun insertionSort(a: IntArray): IntArray {
    for (i in 1 until a.size) {
        val key = a[i]
        var j = i - 1
        while (j >= 0 && a[j] > key) {
            a[j + 1] = a[j]
            j--
        }
        a[j + 1] = key
    }
    return a
}
''',
      'swift': r'''
func insertionSort(_ a: inout [Int]) {
    for i in 1..<a.count {
        let key = a[i]
        var j = i - 1
        while j >= 0 && a[j] > key {
            a[j + 1] = a[j]
            j -= 1
        }
        a[j + 1] = key
    }
}
''',
    },
  ),
  CodeTemplate(
    id: 'heap-sort',
    title: '堆排序',
    english: 'Heap Sort',
    summary: '最大堆原地排序，最坏也稳定 O(n log n)',
    category: DemoCategory.sort,
    demoId: 'heap-sort',
    codes: <String, String>{
      'cpp': r'''
#include <vector>
#include <utility>

void siftDown(std::vector<int>& a, int i, int n) {
    while (true) {
        int l = 2 * i + 1;
        if (l >= n) return;
        int m = l;
        if (l + 1 < n && a[l + 1] > a[l]) m = l + 1;
        if (a[i] >= a[m]) return;
        std::swap(a[i], a[m]);
        i = m;
    }
}

void heapSort(std::vector<int>& a) {
    int n = (int)a.size();
    for (int i = n / 2 - 1; i >= 0; --i) siftDown(a, i, n);
    for (int end = n - 1; end > 0; --end) {
        std::swap(a[0], a[end]);
        siftDown(a, 0, end);
    }
}
''',
      'python': r'''
def sift_down(a, i, n):
    while True:
        l = 2 * i + 1
        if l >= n:
            return
        m = l
        if l + 1 < n and a[l + 1] > a[l]:
            m = l + 1
        if a[i] >= a[m]:
            return
        a[i], a[m] = a[m], a[i]
        i = m


def heap_sort(a):
    n = len(a)
    for i in range(n // 2 - 1, -1, -1):
        sift_down(a, i, n)
    for end in range(n - 1, 0, -1):
        a[0], a[end] = a[end], a[0]
        sift_down(a, 0, end)
    return a
''',
      'java': r'''
class HeapSort {
    static void siftDown(int[] a, int i, int n) {
        while (true) {
            int l = 2 * i + 1;
            if (l >= n) return;
            int m = l;
            if (l + 1 < n && a[l + 1] > a[l]) m = l + 1;
            if (a[i] >= a[m]) return;
            int t = a[i]; a[i] = a[m]; a[m] = t;
            i = m;
        }
    }

    static void heapSort(int[] a) {
        int n = a.length;
        for (int i = n / 2 - 1; i >= 0; i--) siftDown(a, i, n);
        for (int end = n - 1; end > 0; end--) {
            int t = a[0]; a[0] = a[end]; a[end] = t;
            siftDown(a, 0, end);
        }
    }
}
''',
      'javascript': r'''
function siftDown(a, i, n) {
  while (true) {
    const l = 2 * i + 1;
    if (l >= n) return;
    let m = l;
    if (l + 1 < n && a[l + 1] > a[l]) m = l + 1;
    if (a[i] >= a[m]) return;
    [a[i], a[m]] = [a[m], a[i]];
    i = m;
  }
}

function heapSort(a) {
  const n = a.length;
  for (let i = Math.floor(n / 2) - 1; i >= 0; i--) siftDown(a, i, n);
  for (let end = n - 1; end > 0; end--) {
    [a[0], a[end]] = [a[end], a[0]];
    siftDown(a, 0, end);
  }
  return a;
}
''',
      'go': r'''
package main

func siftDown(a []int, i, n int) {
	for {
		l := 2*i + 1
		if l >= n {
			return
		}
		m := l
		if r := l + 1; r < n && a[r] > a[l] {
			m = r
		}
		if a[i] >= a[m] {
			return
		}
		a[i], a[m] = a[m], a[i]
		i = m
	}
}

func heapSort(a []int) {
	n := len(a)
	for i := n/2 - 1; i >= 0; i-- {
		siftDown(a, i, n)
	}
	for end := n - 1; end > 0; end-- {
		a[0], a[end] = a[end], a[0]
		siftDown(a, 0, end)
	}
}
''',
      'php': r'''
<?php
function siftDown(array &$a, int $i, int $n): void {
    while (true) {
        $l = 2 * $i + 1;
        if ($l >= $n) return;
        $m = $l;
        if ($l + 1 < $n && $a[$l + 1] > $a[$l]) $m = $l + 1;
        if ($a[$i] >= $a[$m]) return;
        [$a[$i], $a[$m]] = [$a[$m], $a[$i]];
        $i = $m;
    }
}

function heapSort(array &$a): void {
    $n = count($a);
    for ($i = intdiv($n, 2) - 1; $i >= 0; $i--) {
        siftDown($a, $i, $n);
    }
    for ($end = $n - 1; $end > 0; $end--) {
        [$a[0], $a[$end]] = [$a[$end], $a[0]];
        siftDown($a, 0, $end);
    }
}
''',
      'typescript': r'''
function siftDown(a: number[], i: number, n: number): void {
  while (true) {
    const l = 2 * i + 1;
    if (l >= n) return;
    let m = l;
    if (l + 1 < n && a[l + 1] > a[l]) m = l + 1;
    if (a[i] >= a[m]) return;
    [a[i], a[m]] = [a[m], a[i]];
    i = m;
  }
}

function heapSort(a: number[]): number[] {
  const n = a.length;
  for (let i = Math.floor(n / 2) - 1; i >= 0; i--) siftDown(a, i, n);
  for (let end = n - 1; end > 0; end--) {
    [a[0], a[end]] = [a[end], a[0]];
    siftDown(a, 0, end);
  }
  return a;
}
''',
      'ruby': r'''
def sift_down(a, i, n)
  loop do
    l = 2 * i + 1
    break if l >= n
    m = l
    m = l + 1 if l + 1 < n && a[l + 1] > a[l]
    break if a[i] >= a[m]
    a[i], a[m] = a[m], a[i]
    i = m
  end
end

def heap_sort(a)
  n = a.length
  (n / 2 - 1).downto(0) { |i| sift_down(a, i, n) }
  (n - 1).downto(1) do |e|
    a[0], a[e] = a[e], a[0]
    sift_down(a, 0, e)
  end
  a
end
''',
      'rust': r'''
fn sift_down(a: &mut [i32], mut i: usize, n: usize) {
    loop {
        let l = 2 * i + 1;
        if l >= n {
            return;
        }
        let mut m = l;
        if l + 1 < n && a[l + 1] > a[l] {
            m = l + 1;
        }
        if a[i] >= a[m] {
            return;
        }
        a.swap(i, m);
        i = m;
    }
}

fn heap_sort(a: &mut [i32]) {
    let n = a.len();
    if n < 2 {
        return;
    }
    for i in (0..n / 2).rev() {
        sift_down(a, i, n);
    }
    for end in (1..n).rev() {
        a.swap(0, end);
        sift_down(a, 0, end);
    }
}
''',
      'kotlin': r'''
fun siftDown(a: IntArray, start: Int, n: Int) {
    var i = start
    while (true) {
        val l = 2 * i + 1
        if (l >= n) return
        var m = l
        if (l + 1 < n && a[l + 1] > a[l]) m = l + 1
        if (a[i] >= a[m]) return
        val t = a[i]; a[i] = a[m]; a[m] = t
        i = m
    }
}

fun heapSort(a: IntArray) {
    val n = a.size
    for (i in n / 2 - 1 downTo 0) siftDown(a, i, n)
    for (end in n - 1 downTo 1) {
        val t = a[0]; a[0] = a[end]; a[end] = t
        siftDown(a, 0, end)
    }
}
''',
      'swift': r'''
func siftDown(_ a: inout [Int], _ start: Int, _ n: Int) {
    var i = start
    while true {
        let l = 2 * i + 1
        if l >= n { return }
        var m = l
        if l + 1 < n && a[l + 1] > a[l] { m = l + 1 }
        if a[i] >= a[m] { return }
        a.swapAt(i, m)
        i = m
    }
}

func heapSort(_ a: inout [Int]) {
    let n = a.count
    if n < 2 { return }
    for i in stride(from: n / 2 - 1, through: 0, by: -1) {
        siftDown(&a, i, n)
    }
    for end in stride(from: n - 1, through: 1, by: -1) {
        a.swapAt(0, end)
        siftDown(&a, 0, end)
    }
}
''',
    },
  ),
  CodeTemplate(
    id: 'linear-search',
    title: '线性搜索',
    english: 'Linear Search',
    summary: '逐个扫描，不要求数组有序',
    category: DemoCategory.search,
    demoId: 'linear-search',
    codes: <String, String>{
      'cpp': r'''
#include <vector>

int linearSearch(const std::vector<int>& arr, int target) {
    for (size_t i = 0; i < arr.size(); ++i) {
        if (arr[i] == target) return static_cast<int>(i);
    }
    return -1;
}
''',
      'python': r'''
def linear_search(arr, target):
    for i, v in enumerate(arr):
        if v == target:
            return i
    return -1
''',
      'java': r'''
class LinearSearch {
    static int linearSearch(int[] arr, int target) {
        for (int i = 0; i < arr.length; i++) {
            if (arr[i] == target) return i;
        }
        return -1;
    }
}
''',
      'javascript': r'''
function linearSearch(arr, target) {
  for (let i = 0; i < arr.length; i++) {
    if (arr[i] === target) return i;
  }
  return -1;
}
''',
      'go': r'''
package main

func linearSearch(arr []int, target int) int {
	for i, v := range arr {
		if v == target {
			return i
		}
	}
	return -1
}
''',
      'php': r'''
<?php
function linearSearch($arr, $target) {
    foreach ($arr as $i => $v) {
        if ($v === $target) {
            return $i;
        }
    }
    return -1;
}
''',
      'typescript': r'''
function linearSearch(arr: number[], target: number): number {
  for (let i = 0; i < arr.length; i++) {
    if (arr[i] === target) return i;
  }
  return -1;
}
''',
      'ruby': r'''
def linear_search(arr, target)
  arr.each_with_index do |v, i|
    return i if v == target
  end
  -1
end
''',
      'rust': r'''
fn linear_search(arr: &[i32], target: i32) -> i32 {
    for (i, &v) in arr.iter().enumerate() {
        if v == target {
            return i as i32;
        }
    }
    -1
}
''',
      'kotlin': r'''
fun linearSearch(arr: IntArray, target: Int): Int {
    for (i in arr.indices) {
        if (arr[i] == target) return i
    }
    return -1
}
''',
      'swift': r'''
func linearSearch(_ arr: [Int], _ target: Int) -> Int {
    for (i, v) in arr.enumerated() {
        if v == target { return i }
    }
    return -1
}
''',
    },
  ),
  CodeTemplate(
    id: 'stack',
    title: '堆栈',
    english: 'Stack',
    summary: '后进先出，压栈 / 弹栈 / 查看栈顶',
    category: DemoCategory.structure,
    demoId: 'stack',
    codes: <String, String>{
      'cpp': r'''
#include <vector>
#include <optional>

template <typename T>
class Stack {
    std::vector<T> items;
public:
    void push(const T& v) { items.push_back(v); }
    std::optional<T> pop() {
        if (items.empty()) return std::nullopt;
        T v = items.back();
        items.pop_back();
        return v;
    }
    std::optional<T> peek() const {
        if (items.empty()) return std::nullopt;
        return items.back();
    }
    bool isEmpty() const { return items.empty(); }
};
''',
      'python': r'''
class Stack:
    def __init__(self):
        self.items = []

    def push(self, v):
        self.items.append(v)

    def pop(self):
        return self.items.pop() if self.items else None

    def peek(self):
        return self.items[-1] if self.items else None

    def is_empty(self):
        return len(self.items) == 0
''',
      'java': r'''
import java.util.ArrayList;
import java.util.List;

public class Stack<T> {
    private final List<T> items = new ArrayList<>();

    public void push(T v) {
        items.add(v);
    }

    public T pop() {
        return items.isEmpty() ? null : items.remove(items.size() - 1);
    }

    public T peek() {
        return items.isEmpty() ? null : items.get(items.size() - 1);
    }

    public boolean isEmpty() {
        return items.isEmpty();
    }
}
''',
      'javascript': r'''
class Stack {
  constructor() {
    this.items = [];
  }

  push(v) {
    this.items.push(v);
  }

  pop() {
    return this.items.length ? this.items.pop() : undefined;
  }

  peek() {
    return this.items.length ? this.items[this.items.length - 1] : undefined;
  }

  isEmpty() {
    return this.items.length === 0;
  }
}
''',
      'go': r'''
package main

type Stack struct {
	items []int
}

func (s *Stack) Push(v int) {
	s.items = append(s.items, v)
}

func (s *Stack) Pop() (int, bool) {
	if len(s.items) == 0 {
		return 0, false
	}
	v := s.items[len(s.items)-1]
	s.items = s.items[:len(s.items)-1]
	return v, true
}

func (s *Stack) Peek() (int, bool) {
	if len(s.items) == 0 {
		return 0, false
	}
	return s.items[len(s.items)-1], true
}

func (s *Stack) IsEmpty() bool {
	return len(s.items) == 0
}
''',
      'php': r'''
<?php
class Stack {
    private array $items = [];

    public function push($v): void {
        $this->items[] = $v;
    }

    public function pop() {
        if (empty($this->items)) {
            return null;
        }
        return array_pop($this->items);
    }

    public function peek() {
        if (empty($this->items)) {
            return null;
        }
        return $this->items[count($this->items) - 1];
    }

    public function isEmpty(): bool {
        return empty($this->items);
    }
}
''',
      'typescript': r'''
class Stack<T> {
  private items: T[] = [];

  push(v: T): void {
    this.items.push(v);
  }

  pop(): T | undefined {
    return this.items.length ? this.items.pop() : undefined;
  }

  peek(): T | undefined {
    return this.items.length ? this.items[this.items.length - 1] : undefined;
  }

  isEmpty(): boolean {
    return this.items.length === 0;
  }
}
''',
      'ruby': r'''
class Stack
  def initialize
    @items = []
  end

  def push(v)
    @items.push(v)
  end

  def pop
    @items.pop
  end

  def peek
    @items.last
  end

  def empty?
    @items.empty?
  end
end
''',
      'rust': r'''
struct Stack<T> {
    items: Vec<T>,
}

impl<T> Stack<T> {
    fn new() -> Self {
        Stack { items: Vec::new() }
    }

    fn push(&mut self, v: T) {
        self.items.push(v);
    }

    fn pop(&mut self) -> Option<T> {
        self.items.pop()
    }

    fn peek(&self) -> Option<&T> {
        self.items.last()
    }

    fn is_empty(&self) -> bool {
        self.items.is_empty()
    }
}
''',
      'kotlin': r'''
class Stack<T> {
    private val items = mutableListOf<T>()

    fun push(v: T) {
        items.add(v)
    }

    fun pop(): T? {
        return if (items.isEmpty()) null else items.removeAt(items.size - 1)
    }

    fun peek(): T? {
        return items.lastOrNull()
    }

    fun isEmpty(): Boolean {
        return items.isEmpty()
    }
}
''',
      'swift': r'''
class Stack<T> {
    private var items: [T] = []

    func push(_ v: T) {
        items.append(v)
    }

    func pop() -> T? {
        return items.popLast()
    }

    func peek() -> T? {
        return items.last
    }

    func isEmpty() -> Bool {
        return items.isEmpty
    }
}
''',
    },
  ),
  CodeTemplate(
    id: 'queue',
    title: '队列',
    english: 'Queue',
    summary: '先进先出，入队 / 出队 / 查看队首',
    category: DemoCategory.structure,
    demoId: 'queue',
    codes: <String, String>{
      'cpp': r'''
#include <deque>
#include <optional>

class Queue {
    std::deque<int> items;
public:
    void enqueue(int v) { items.push_back(v); }
    std::optional<int> dequeue() {
        if (items.empty()) return std::nullopt;
        int v = items.front();
        items.pop_front();
        return v;
    }
    std::optional<int> front() const {
        if (items.empty()) return std::nullopt;
        return items.front();
    }
    bool isEmpty() const { return items.empty(); }
};
''',
      'python': r'''
class Queue:
    def __init__(self):
        self.items = []

    def enqueue(self, v):
        self.items.append(v)

    def dequeue(self):
        if not self.items:
            return None
        return self.items.pop(0)

    def front(self):
        return self.items[0] if self.items else None

    def is_empty(self):
        return len(self.items) == 0
''',
      'java': r'''
import java.util.ArrayDeque;
import java.util.Deque;

class Queue {
    private final Deque<Integer> items = new ArrayDeque<>();

    public void enqueue(int v) {
        items.addLast(v);
    }

    public Integer dequeue() {
        return items.isEmpty() ? null : items.removeFirst();
    }

    public Integer front() {
        return items.peekFirst();
    }

    public boolean isEmpty() {
        return items.isEmpty();
    }
}
''',
      'javascript': r'''
class Queue {
  constructor() {
    this.items = [];
  }
  enqueue(v) {
    this.items.push(v);
  }
  dequeue() {
    if (this.items.length === 0) return null;
    return this.items.shift();
  }
  front() {
    return this.items.length === 0 ? null : this.items[0];
  }
  isEmpty() {
    return this.items.length === 0;
  }
}
''',
      'go': r'''
package main

type Queue struct {
	items []int
}

func (q *Queue) Enqueue(v int) {
	q.items = append(q.items, v)
}

func (q *Queue) Dequeue() (int, bool) {
	if len(q.items) == 0 {
		return 0, false
	}
	v := q.items[0]
	q.items = q.items[1:]
	return v, true
}

func (q *Queue) Front() (int, bool) {
	if len(q.items) == 0 {
		return 0, false
	}
	return q.items[0], true
}

func (q *Queue) IsEmpty() bool {
	return len(q.items) == 0
}
''',
      'php': r'''
<?php
class Queue {
    private array $items = [];

    public function enqueue(int $v): void {
        $this->items[] = $v;
    }

    public function dequeue(): ?int {
        if (empty($this->items)) return null;
        return array_shift($this->items);
    }

    public function front(): ?int {
        if (empty($this->items)) return null;
        return $this->items[0];
    }

    public function isEmpty(): bool {
        return empty($this->items);
    }
}
''',
      'typescript': r'''
class Queue {
  private items: number[] = [];
  enqueue(v: number): void {
    this.items.push(v);
  }
  dequeue(): number | null {
    if (this.items.length === 0) return null;
    return this.items.shift() as number;
  }
  front(): number | null {
    return this.items.length === 0 ? null : this.items[0];
  }
  isEmpty(): boolean {
    return this.items.length === 0;
  }
}
''',
      'ruby': r'''
class Queue
  def initialize
    @items = []
  end

  def enqueue(v)
    @items.push(v)
  end

  def dequeue
    @items.shift
  end

  def front
    @items.first
  end

  def empty?
    @items.empty?
  end
end
''',
      'rust': r'''
use std::collections::VecDeque;

struct Queue {
    items: VecDeque<i32>,
}

impl Queue {
    fn new() -> Self {
        Queue { items: VecDeque::new() }
    }
    fn enqueue(&mut self, v: i32) {
        self.items.push_back(v);
    }
    fn dequeue(&mut self) -> Option<i32> {
        self.items.pop_front()
    }
    fn front(&self) -> Option<i32> {
        self.items.front().copied()
    }
    fn is_empty(&self) -> bool {
        self.items.is_empty()
    }
}
''',
      'kotlin': r'''
class Queue {
    private val items = ArrayDeque<Int>()

    fun enqueue(v: Int) {
        items.addLast(v)
    }

    fun dequeue(): Int? {
        return if (items.isEmpty()) null else items.removeFirst()
    }

    fun front(): Int? {
        return items.firstOrNull()
    }

    fun isEmpty(): Boolean {
        return items.isEmpty()
    }
}
''',
      'swift': r'''
class Queue {
    private var items: [Int] = []

    func enqueue(_ v: Int) {
        items.append(v)
    }

    func dequeue() -> Int? {
        if items.isEmpty { return nil }
        return items.removeFirst()
    }

    func front() -> Int? {
        return items.first
    }

    func isEmpty() -> Bool {
        return items.isEmpty
    }
}
''',
    },
  ),
  CodeTemplate(
    id: 'linked-list',
    title: '链表',
    english: 'Linked List',
    summary: '节点与指针，头插 / 尾插 / 查找 / 删除',
    category: DemoCategory.structure,
    demoId: 'linked-list',
    codes: <String, String>{
      'cpp': r'''
#include <iostream>

struct Node {
    int val;
    Node* next;
    Node(int v) : val(v), next(nullptr) {}
};

class LinkedList {
public:
    Node* head = nullptr;
    int size = 0;

    void pushFront(int v) {
        Node* n = new Node(v);
        n->next = head;
        head = n;
        size++;
    }

    void pushBack(int v) {
        Node* n = new Node(v);
        size++;
        if (!head) { head = n; return; }
        Node* cur = head;
        while (cur->next) cur = cur->next;
        cur->next = n;
    }

    Node* find(int v) {
        for (Node* cur = head; cur; cur = cur->next)
            if (cur->val == v) return cur;
        return nullptr;
    }

    bool remove(int v) {
        if (!head) return false;
        if (head->val == v) {
            Node* t = head;
            head = head->next;
            delete t;
            size--;
            return true;
        }
        for (Node* cur = head; cur->next; cur = cur->next) {
            if (cur->next->val == v) {
                Node* t = cur->next;
                cur->next = t->next;
                delete t;
                size--;
                return true;
            }
        }
        return false;
    }
};
''',
      'python': r'''
class Node:
    def __init__(self, val):
        self.val = val
        self.next = None


class LinkedList:
    def __init__(self):
        self.head = None
        self.size = 0

    def push_front(self, v):
        n = Node(v)
        n.next = self.head
        self.head = n
        self.size += 1

    def push_back(self, v):
        n = Node(v)
        self.size += 1
        if self.head is None:
            self.head = n
            return
        cur = self.head
        while cur.next:
            cur = cur.next
        cur.next = n

    def find(self, v):
        cur = self.head
        while cur:
            if cur.val == v:
                return cur
            cur = cur.next
        return None

    def remove(self, v):
        if self.head is None:
            return False
        if self.head.val == v:
            self.head = self.head.next
            self.size -= 1
            return True
        cur = self.head
        while cur.next:
            if cur.next.val == v:
                cur.next = cur.next.next
                self.size -= 1
                return True
            cur = cur.next
        return False
''',
      'java': r'''
class Node {
    int val;
    Node next;
    Node(int val) { this.val = val; }
}

class LinkedList {
    Node head;
    int size;

    void pushFront(int v) {
        Node n = new Node(v);
        n.next = head;
        head = n;
        size++;
    }

    void pushBack(int v) {
        Node n = new Node(v);
        size++;
        if (head == null) { head = n; return; }
        Node cur = head;
        while (cur.next != null) cur = cur.next;
        cur.next = n;
    }

    Node find(int v) {
        for (Node cur = head; cur != null; cur = cur.next)
            if (cur.val == v) return cur;
        return null;
    }

    boolean remove(int v) {
        if (head == null) return false;
        if (head.val == v) { head = head.next; size--; return true; }
        for (Node cur = head; cur.next != null; cur = cur.next) {
            if (cur.next.val == v) {
                cur.next = cur.next.next;
                size--;
                return true;
            }
        }
        return false;
    }
}
''',
      'javascript': r'''
class Node {
  constructor(val) {
    this.val = val;
    this.next = null;
  }
}

class LinkedList {
  constructor() {
    this.head = null;
    this.size = 0;
  }

  pushFront(v) {
    const n = new Node(v);
    n.next = this.head;
    this.head = n;
    this.size++;
  }

  pushBack(v) {
    const n = new Node(v);
    this.size++;
    if (!this.head) {
      this.head = n;
      return;
    }
    let cur = this.head;
    while (cur.next) cur = cur.next;
    cur.next = n;
  }

  find(v) {
    let cur = this.head;
    while (cur) {
      if (cur.val === v) return cur;
      cur = cur.next;
    }
    return null;
  }

  remove(v) {
    if (!this.head) return false;
    if (this.head.val === v) {
      this.head = this.head.next;
      this.size--;
      return true;
    }
    let cur = this.head;
    while (cur.next) {
      if (cur.next.val === v) {
        cur.next = cur.next.next;
        this.size--;
        return true;
      }
      cur = cur.next;
    }
    return false;
  }
}
''',
      'go': r'''
package main

type Node struct {
	Val  int
	Next *Node
}

type LinkedList struct {
	Head *Node
	Size int
}

func (l *LinkedList) PushFront(v int) {
	l.Head = &Node{Val: v, Next: l.Head}
	l.Size++
}

func (l *LinkedList) PushBack(v int) {
	n := &Node{Val: v}
	l.Size++
	if l.Head == nil {
		l.Head = n
		return
	}
	cur := l.Head
	for cur.Next != nil {
		cur = cur.Next
	}
	cur.Next = n
}

func (l *LinkedList) Find(v int) *Node {
	for cur := l.Head; cur != nil; cur = cur.Next {
		if cur.Val == v {
			return cur
		}
	}
	return nil
}

func (l *LinkedList) Remove(v int) bool {
	if l.Head == nil {
		return false
	}
	if l.Head.Val == v {
		l.Head = l.Head.Next
		l.Size--
		return true
	}
	cur := l.Head
	for cur.Next != nil {
		if cur.Next.Val == v {
			cur.Next = cur.Next.Next
			l.Size--
			return true
		}
		cur = cur.Next
	}
	return false
}
''',
      'php': r'''
<?php
class Node {
    public $val;
    public $next;
    public function __construct($val) { $this->val = $val; $this->next = null; }
}

class LinkedList {
    public $head = null;
    public $size = 0;

    public function pushFront($v) {
        $n = new Node($v);
        $n->next = $this->head;
        $this->head = $n;
        $this->size++;
    }

    public function pushBack($v) {
        $n = new Node($v);
        $this->size++;
        if ($this->head === null) { $this->head = $n; return; }
        $cur = $this->head;
        while ($cur->next !== null) { $cur = $cur->next; }
        $cur->next = $n;
    }

    public function find($v) {
        $cur = $this->head;
        while ($cur !== null) {
            if ($cur->val === $v) { return $cur; }
            $cur = $cur->next;
        }
        return null;
    }

    public function remove($v) {
        if ($this->head === null) { return false; }
        if ($this->head->val === $v) { $this->head = $this->head->next; $this->size--; return true; }
        $cur = $this->head;
        while ($cur->next !== null) {
            if ($cur->next->val === $v) { $cur->next = $cur->next->next; $this->size--; return true; }
            $cur = $cur->next;
        }
        return false;
    }
}
''',
      'typescript': r'''
class Node {
  val: number;
  next: Node | null;
  constructor(val: number) {
    this.val = val;
    this.next = null;
  }
}

class LinkedList {
  head: Node | null = null;
  size = 0;

  pushFront(v: number): void {
    const n = new Node(v);
    n.next = this.head;
    this.head = n;
    this.size++;
  }

  pushBack(v: number): void {
    const n = new Node(v);
    this.size++;
    if (!this.head) {
      this.head = n;
      return;
    }
    let cur = this.head;
    while (cur.next) cur = cur.next;
    cur.next = n;
  }

  find(v: number): Node | null {
    let cur = this.head;
    while (cur) {
      if (cur.val === v) return cur;
      cur = cur.next;
    }
    return null;
  }

  remove(v: number): boolean {
    if (!this.head) return false;
    if (this.head.val === v) {
      this.head = this.head.next;
      this.size--;
      return true;
    }
    let cur = this.head;
    while (cur.next) {
      if (cur.next.val === v) {
        cur.next = cur.next.next;
        this.size--;
        return true;
      }
      cur = cur.next;
    }
    return false;
  }
}
''',
      'ruby': r'''
class Node
  attr_accessor :val, :next
  def initialize(val)
    @val = val
    @next = nil
  end
end

class LinkedList
  attr_reader :size
  attr_accessor :head

  def initialize
    @head = nil
    @size = 0
  end

  def push_front(v)
    n = Node.new(v)
    n.next = @head
    @head = n
    @size += 1
  end

  def push_back(v)
    n = Node.new(v)
    @size += 1
    if @head.nil?
      @head = n
      return
    end
    cur = @head
    cur = cur.next while cur.next
    cur.next = n
  end

  def find(v)
    cur = @head
    while cur
      return cur if cur.val == v
      cur = cur.next
    end
    nil
  end

  def remove(v)
    return false if @head.nil?
    if @head.val == v
      @head = @head.next
      @size -= 1
      return true
    end
    cur = @head
    while cur.next
      if cur.next.val == v
        cur.next = cur.next.next
        @size -= 1
        return true
      end
      cur = cur.next
    end
    false
  end
end
''',
      'rust': r'''
struct Node {
    val: i32,
    next: Option<Box<Node>>,
}

struct LinkedList {
    head: Option<Box<Node>>,
    size: usize,
}

impl LinkedList {
    fn new() -> Self {
        LinkedList { head: None, size: 0 }
    }

    fn push_front(&mut self, v: i32) {
        let n = Box::new(Node { val: v, next: self.head.take() });
        self.head = Some(n);
        self.size += 1;
    }

    fn push_back(&mut self, v: i32) {
        let mut cur = &mut self.head;
        while let Some(node) = cur {
            cur = &mut node.next;
        }
        *cur = Some(Box::new(Node { val: v, next: None }));
        self.size += 1;
    }

    fn find(&self, v: i32) -> bool {
        let mut cur = &self.head;
        while let Some(node) = cur {
            if node.val == v {
                return true;
            }
            cur = &node.next;
        }
        false
    }

    fn remove(&mut self, v: i32) -> bool {
        let mut cur = &mut self.head;
        while let Some(node) = cur {
            if node.val == v {
                *cur = node.next.take();
                self.size -= 1;
                return true;
            }
            cur = &mut node.next;
        }
        false
    }
}
''',
      'kotlin': r'''
class Node(val value: Int) {
    var next: Node? = null
}

class LinkedList {
    var head: Node? = null
        private set
    var size: Int = 0
        private set

    fun pushFront(v: Int) {
        val n = Node(v)
        n.next = head
        head = n
        size++
    }

    fun pushBack(v: Int) {
        val n = Node(v)
        size++
        if (head == null) {
            head = n
            return
        }
        var cur = head
        while (cur?.next != null) cur = cur.next
        cur?.next = n
    }

    fun find(v: Int): Node? {
        var cur = head
        while (cur != null) {
            if (cur.value == v) return cur
            cur = cur.next
        }
        return null
    }

    fun remove(v: Int): Boolean {
        if (head == null) return false
        if (head?.value == v) {
            head = head?.next
            size--
            return true
        }
        var cur = head
        while (cur?.next != null) {
            if (cur.next?.value == v) {
                cur.next = cur.next?.next
                size--
                return true
            }
            cur = cur.next
        }
        return false
    }
}
''',
      'swift': r'''
class Node {
    var val: Int
    var next: Node?
    init(_ val: Int) {
        self.val = val
        self.next = nil
    }
}

class LinkedList {
    var head: Node?
    var size: Int

    init() {
        head = nil
        size = 0
    }

    func pushFront(_ v: Int) {
        let n = Node(v)
        n.next = head
        head = n
        size += 1
    }

    func pushBack(_ v: Int) {
        let n = Node(v)
        size += 1
        guard var cur = head else {
            head = n
            return
        }
        while let nxt = cur.next { cur = nxt }
        cur.next = n
    }

    func find(_ v: Int) -> Node? {
        var cur = head
        while let node = cur {
            if node.val == v { return node }
            cur = node.next
        }
        return nil
    }

    func remove(_ v: Int) -> Bool {
        guard let h = head else { return false }
        if h.val == v {
            head = h.next
            size -= 1
            return true
        }
        var cur = h
        while let nxt = cur.next {
            if nxt.val == v {
                cur.next = nxt.next
                size -= 1
                return true
            }
            cur = nxt
        }
        return false
    }
}
''',
    },
  ),
  CodeTemplate(
    id: 'bst',
    title: '二叉搜索树',
    english: 'Binary Search Tree',
    summary: '左小右大，插入 / 查找 / 删除',
    category: DemoCategory.structure,
    demoId: 'bst',
    codes: <String, String>{
      'cpp': r'''
#include <cstddef>

struct Node {
    int val;
    Node *left, *right;
    Node(int v) : val(v), left(nullptr), right(nullptr) {}
};

Node* insert(Node* root, int v) {
    if (!root) return new Node(v);
    if (v < root->val) root->left = insert(root->left, v);
    else if (v > root->val) root->right = insert(root->right, v);
    return root;
}

Node* search(Node* root, int v) {
    while (root) {
        if (v == root->val) return root;
        root = v < root->val ? root->left : root->right;
    }
    return nullptr;
}

Node* remove(Node* root, int v) {
    if (!root) return nullptr;
    if (v < root->val) root->left = remove(root->left, v);
    else if (v > root->val) root->right = remove(root->right, v);
    else {
        if (!root->left) return root->right;
        if (!root->right) return root->left;
        Node* m = root->right;
        while (m->left) m = m->left;
        root->val = m->val;
        root->right = remove(root->right, m->val);
    }
    return root;
}
''',
      'python': r'''
class Node:
    def __init__(self, val):
        self.val = val
        self.left = None
        self.right = None

def insert(root, v):
    if root is None:
        return Node(v)
    if v < root.val:
        root.left = insert(root.left, v)
    elif v > root.val:
        root.right = insert(root.right, v)
    return root

def search(root, v):
    while root:
        if v == root.val:
            return root
        root = root.left if v < root.val else root.right
    return None

def delete(root, v):
    if root is None:
        return None
    if v < root.val:
        root.left = delete(root.left, v)
    elif v > root.val:
        root.right = delete(root.right, v)
    else:
        if root.left is None:
            return root.right
        if root.right is None:
            return root.left
        m = root.right
        while m.left:
            m = m.left
        root.val = m.val
        root.right = delete(root.right, m.val)
    return root
''',
      'java': r'''
class Node {
    int val;
    Node left, right;
    Node(int v) { val = v; }
}

class BST {
    Node insert(Node root, int v) {
        if (root == null) return new Node(v);
        if (v < root.val) root.left = insert(root.left, v);
        else if (v > root.val) root.right = insert(root.right, v);
        return root;
    }

    Node search(Node root, int v) {
        while (root != null) {
            if (v == root.val) return root;
            root = v < root.val ? root.left : root.right;
        }
        return null;
    }

    Node delete(Node root, int v) {
        if (root == null) return null;
        if (v < root.val) root.left = delete(root.left, v);
        else if (v > root.val) root.right = delete(root.right, v);
        else {
            if (root.left == null) return root.right;
            if (root.right == null) return root.left;
            Node m = root.right;
            while (m.left != null) m = m.left;
            root.val = m.val;
            root.right = delete(root.right, m.val);
        }
        return root;
    }
}
''',
      'javascript': r'''
class Node {
  constructor(val) {
    this.val = val;
    this.left = null;
    this.right = null;
  }
}

function insert(root, v) {
  if (!root) return new Node(v);
  if (v < root.val) root.left = insert(root.left, v);
  else if (v > root.val) root.right = insert(root.right, v);
  return root;
}

function search(root, v) {
  while (root) {
    if (v === root.val) return root;
    root = v < root.val ? root.left : root.right;
  }
  return null;
}

function remove(root, v) {
  if (!root) return null;
  if (v < root.val) root.left = remove(root.left, v);
  else if (v > root.val) root.right = remove(root.right, v);
  else {
    if (!root.left) return root.right;
    if (!root.right) return root.left;
    let m = root.right;
    while (m.left) m = m.left;
    root.val = m.val;
    root.right = remove(root.right, m.val);
  }
  return root;
}
''',
      'go': r'''
package main

type Node struct {
	Val         int
	Left, Right *Node
}

func Insert(root *Node, v int) *Node {
	if root == nil {
		return &Node{Val: v}
	}
	if v < root.Val {
		root.Left = Insert(root.Left, v)
	} else if v > root.Val {
		root.Right = Insert(root.Right, v)
	}
	return root
}

func Search(root *Node, v int) *Node {
	for root != nil {
		if v == root.Val {
			return root
		}
		if v < root.Val {
			root = root.Left
		} else {
			root = root.Right
		}
	}
	return nil
}

func Delete(root *Node, v int) *Node {
	if root == nil {
		return nil
	}
	if v < root.Val {
		root.Left = Delete(root.Left, v)
	} else if v > root.Val {
		root.Right = Delete(root.Right, v)
	} else {
		if root.Left == nil {
			return root.Right
		}
		if root.Right == nil {
			return root.Left
		}
		m := root.Right
		for m.Left != nil {
			m = m.Left
		}
		root.Val = m.Val
		root.Right = Delete(root.Right, m.Val)
	}
	return root
}
''',
      'php': r'''
<?php
class Node {
    public $val;
    public $left = null;
    public $right = null;
    public function __construct($v) { $this->val = $v; }
}

function insert($root, $v) {
    if ($root === null) return new Node($v);
    if ($v < $root->val) $root->left = insert($root->left, $v);
    elseif ($v > $root->val) $root->right = insert($root->right, $v);
    return $root;
}

function search($root, $v) {
    while ($root !== null) {
        if ($v === $root->val) return $root;
        $root = $v < $root->val ? $root->left : $root->right;
    }
    return null;
}

function deleteNode($root, $v) {
    if ($root === null) return null;
    if ($v < $root->val) $root->left = deleteNode($root->left, $v);
    elseif ($v > $root->val) $root->right = deleteNode($root->right, $v);
    else {
        if ($root->left === null) return $root->right;
        if ($root->right === null) return $root->left;
        $m = $root->right;
        while ($m->left !== null) $m = $m->left;
        $root->val = $m->val;
        $root->right = deleteNode($root->right, $m->val);
    }
    return $root;
}
''',
      'typescript': r'''
class Node {
  val: number;
  left: Node | null = null;
  right: Node | null = null;
  constructor(val: number) { this.val = val; }
}

function insert(root: Node | null, v: number): Node {
  if (!root) return new Node(v);
  if (v < root.val) root.left = insert(root.left, v);
  else if (v > root.val) root.right = insert(root.right, v);
  return root;
}

function search(root: Node | null, v: number): Node | null {
  while (root) {
    if (v === root.val) return root;
    root = v < root.val ? root.left : root.right;
  }
  return null;
}

function remove(root: Node | null, v: number): Node | null {
  if (!root) return null;
  if (v < root.val) root.left = remove(root.left, v);
  else if (v > root.val) root.right = remove(root.right, v);
  else {
    if (!root.left) return root.right;
    if (!root.right) return root.left;
    let m = root.right;
    while (m.left) m = m.left;
    root.val = m.val;
    root.right = remove(root.right, m.val);
  }
  return root;
}
''',
      'ruby': r'''
class Node
  attr_accessor :val, :left, :right
  def initialize(v)
    @val = v
    @left = nil
    @right = nil
  end
end

def insert(root, v)
  return Node.new(v) if root.nil?
  if v < root.val
    root.left = insert(root.left, v)
  elsif v > root.val
    root.right = insert(root.right, v)
  end
  root
end

def search(root, v)
  while root
    return root if v == root.val
    root = v < root.val ? root.left : root.right
  end
  nil
end

def delete_node(root, v)
  return nil if root.nil?
  if v < root.val
    root.left = delete_node(root.left, v)
  elsif v > root.val
    root.right = delete_node(root.right, v)
  else
    return root.right if root.left.nil?
    return root.left if root.right.nil?
    m = root.right
    m = m.left while m.left
    root.val = m.val
    root.right = delete_node(root.right, m.val)
  end
  root
end
''',
      'rust': r'''
struct Node {
    val: i32,
    left: Option<Box<Node>>,
    right: Option<Box<Node>>,
}

fn insert(root: Option<Box<Node>>, v: i32) -> Option<Box<Node>> {
    match root {
        None => Some(Box::new(Node { val: v, left: None, right: None })),
        Some(mut n) => {
            if v < n.val { n.left = insert(n.left, v); }
            else if v > n.val { n.right = insert(n.right, v); }
            Some(n)
        }
    }
}

fn search(root: &Option<Box<Node>>, v: i32) -> bool {
    let mut cur = root;
    while let Some(n) = cur {
        if v == n.val { return true; }
        cur = if v < n.val { &n.left } else { &n.right };
    }
    false
}

fn delete(root: Option<Box<Node>>, v: i32) -> Option<Box<Node>> {
    match root {
        None => None,
        Some(mut n) => {
            if v < n.val { n.left = delete(n.left, v); Some(n) }
            else if v > n.val { n.right = delete(n.right, v); Some(n) }
            else {
                if n.left.is_none() { return n.right; }
                if n.right.is_none() { return n.left; }
                let mut m = n.right.as_ref().unwrap();
                while let Some(l) = &m.left { m = l; }
                let mv = m.val;
                n.val = mv;
                n.right = delete(n.right, mv);
                Some(n)
            }
        }
    }
}
''',
      'kotlin': r'''
class Node(var value: Int) {
    var left: Node? = null
    var right: Node? = null
}

fun insert(root: Node?, v: Int): Node {
    if (root == null) return Node(v)
    if (v < root.value) root.left = insert(root.left, v)
    else if (v > root.value) root.right = insert(root.right, v)
    return root
}

fun search(root: Node?, v: Int): Node? {
    var cur = root
    while (cur != null) {
        if (v == cur.value) return cur
        cur = if (v < cur.value) cur.left else cur.right
    }
    return null
}

fun delete(root: Node?, v: Int): Node? {
    if (root == null) return null
    if (v < root.value) root.left = delete(root.left, v)
    else if (v > root.value) root.right = delete(root.right, v)
    else {
        if (root.left == null) return root.right
        if (root.right == null) return root.left
        var m = root.right!!
        while (m.left != null) m = m.left!!
        root.value = m.value
        root.right = delete(root.right, m.value)
    }
    return root
}
''',
      'swift': r'''
class Node {
    var val: Int
    var left: Node?
    var right: Node?
    init(_ v: Int) { val = v }
}

func insert(_ root: Node?, _ v: Int) -> Node {
    guard let root = root else { return Node(v) }
    if v < root.val { root.left = insert(root.left, v) }
    else if v > root.val { root.right = insert(root.right, v) }
    return root
}

func search(_ root: Node?, _ v: Int) -> Node? {
    var cur = root
    while let node = cur {
        if v == node.val { return node }
        cur = v < node.val ? node.left : node.right
    }
    return nil
}

func delete(_ root: Node?, _ v: Int) -> Node? {
    guard let root = root else { return nil }
    if v < root.val { root.left = delete(root.left, v) }
    else if v > root.val { root.right = delete(root.right, v) }
    else {
        if root.left == nil { return root.right }
        if root.right == nil { return root.left }
        var m = root.right!
        while let l = m.left { m = l }
        root.val = m.val
        root.right = delete(root.right, m.val)
    }
    return root
}
''',
    },
  ),
  CodeTemplate(
    id: 'binary-heap',
    title: '二叉堆',
    english: 'Binary Heap',
    summary: '完全二叉树，插入上浮与提取最大值',
    category: DemoCategory.structure,
    demoId: 'binary-heap',
    codes: <String, String>{
      'cpp': r'''
#include <vector>
#include <algorithm>

class MaxHeap {
    std::vector<int> a;
public:
    void push(int v) {
        a.push_back(v);
        int i = (int)a.size() - 1;
        while (i > 0) {
            int p = (i - 1) / 2;
            if (a[p] >= a[i]) break;
            std::swap(a[p], a[i]);
            i = p;
        }
    }
    int pop() {
        if (a.empty()) return -1;
        int top = a[0];
        a[0] = a.back();
        a.pop_back();
        int i = 0, n = (int)a.size();
        while (true) {
            int l = 2 * i + 1, r = 2 * i + 2, m = i;
            if (l < n && a[l] > a[m]) m = l;
            if (r < n && a[r] > a[m]) m = r;
            if (m == i) break;
            std::swap(a[i], a[m]);
            i = m;
        }
        return top;
    }
};
''',
      'python': r'''
class MaxHeap:
    def __init__(self):
        self.a = []

    def push(self, v):
        self.a.append(v)
        i = len(self.a) - 1
        while i > 0:
            p = (i - 1) // 2
            if self.a[p] >= self.a[i]:
                break
            self.a[p], self.a[i] = self.a[i], self.a[p]
            i = p

    def pop(self):
        if not self.a:
            return None
        top = self.a[0]
        self.a[0] = self.a.pop()
        i = 0
        while True:
            l, r, m = 2 * i + 1, 2 * i + 2, i
            if l < len(self.a) and self.a[l] > self.a[m]:
                m = l
            if r < len(self.a) and self.a[r] > self.a[m]:
                m = r
            if m == i:
                break
            self.a[i], self.a[m] = self.a[m], self.a[i]
            i = m
        return top
''',
      'java': r'''
import java.util.ArrayList;

class MaxHeap {
    private ArrayList<Integer> a = new ArrayList<>();
    public void push(int v) {
        a.add(v);
        int i = a.size() - 1;
        while (i > 0) {
            int p = (i - 1) / 2;
            if (a.get(p) >= a.get(i)) break;
            int t = a.get(p); a.set(p, a.get(i)); a.set(i, t);
            i = p;
        }
    }
    public Integer pop() {
        if (a.isEmpty()) return null;
        int top = a.get(0);
        a.set(0, a.remove(a.size() - 1));
        int i = 0;
        while (true) {
            int l = 2 * i + 1, r = 2 * i + 2, m = i;
            if (l < a.size() && a.get(l) > a.get(m)) m = l;
            if (r < a.size() && a.get(r) > a.get(m)) m = r;
            if (m == i) break;
            int t = a.get(i); a.set(i, a.get(m)); a.set(m, t);
            i = m;
        }
        return top;
    }
}
''',
      'javascript': r'''
class MaxHeap {
  constructor() { this.a = []; }
  push(v) {
    this.a.push(v);
    let i = this.a.length - 1;
    while (i > 0) {
      const p = (i - 1) >> 1;
      if (this.a[p] >= this.a[i]) break;
      [this.a[p], this.a[i]] = [this.a[i], this.a[p]];
      i = p;
    }
  }
  pop() {
    const n = this.a.length;
    if (n === 0) return null;
    const top = this.a[0];
    this.a[0] = this.a[n - 1];
    this.a.pop();
    let i = 0;
    while (true) {
      const l = 2 * i + 1, r = 2 * i + 2;
      let m = i;
      if (l < this.a.length && this.a[l] > this.a[m]) m = l;
      if (r < this.a.length && this.a[r] > this.a[m]) m = r;
      if (m === i) break;
      [this.a[i], this.a[m]] = [this.a[m], this.a[i]];
      i = m;
    }
    return top;
  }
}
''',
      'go': r'''
package main

type MaxHeap struct{ a []int }

func (h *MaxHeap) Push(v int) {
	h.a = append(h.a, v)
	i := len(h.a) - 1
	for i > 0 {
		p := (i - 1) / 2
		if h.a[p] >= h.a[i] {
			break
		}
		h.a[p], h.a[i] = h.a[i], h.a[p]
		i = p
	}
}

func (h *MaxHeap) Pop() int {
	n := len(h.a)
	if n == 0 {
		return 0
	}
	top := h.a[0]
	h.a[0] = h.a[n-1]
	h.a = h.a[:n-1]
	i := 0
	for {
		l, r, m := 2*i+1, 2*i+2, i
		if l < len(h.a) && h.a[l] > h.a[m] {
			m = l
		}
		if r < len(h.a) && h.a[r] > h.a[m] {
			m = r
		}
		if m == i {
			break
		}
		h.a[i], h.a[m] = h.a[m], h.a[i]
		i = m
	}
	return top
}
''',
      'php': r'''
<?php
class MaxHeap {
    private array $a = [];
    public function push(int $v): void {
        $this->a[] = $v;
        $i = count($this->a) - 1;
        while ($i > 0) {
            $p = intdiv($i - 1, 2);
            if ($this->a[$p] >= $this->a[$i]) break;
            [$this->a[$p], $this->a[$i]] = [$this->a[$i], $this->a[$p]];
            $i = $p;
        }
    }
    public function pop(): ?int {
        $n = count($this->a);
        if ($n === 0) return null;
        $top = $this->a[0];
        $this->a[0] = $this->a[$n - 1];
        array_pop($this->a);
        $i = 0;
        while (true) {
            $l = 2 * $i + 1; $r = 2 * $i + 2; $m = $i;
            if ($l < count($this->a) && $this->a[$l] > $this->a[$m]) $m = $l;
            if ($r < count($this->a) && $this->a[$r] > $this->a[$m]) $m = $r;
            if ($m === $i) break;
            [$this->a[$i], $this->a[$m]] = [$this->a[$m], $this->a[$i]];
            $i = $m;
        }
        return $top;
    }
}
''',
      'typescript': r'''
class MaxHeap {
  private a: number[] = [];
  push(v: number): void {
    this.a.push(v);
    let i = this.a.length - 1;
    while (i > 0) {
      const p = (i - 1) >> 1;
      if (this.a[p] >= this.a[i]) break;
      [this.a[p], this.a[i]] = [this.a[i], this.a[p]];
      i = p;
    }
  }
  pop(): number | null {
    const n = this.a.length;
    if (n === 0) return null;
    const top = this.a[0];
    this.a[0] = this.a[n - 1];
    this.a.pop();
    let i = 0;
    while (true) {
      const l = 2 * i + 1, r = 2 * i + 2;
      let m = i;
      if (l < this.a.length && this.a[l] > this.a[m]) m = l;
      if (r < this.a.length && this.a[r] > this.a[m]) m = r;
      if (m === i) break;
      [this.a[i], this.a[m]] = [this.a[m], this.a[i]];
      i = m;
    }
    return top;
  }
}
''',
      'ruby': r'''
class MaxHeap
  def initialize
    @a = []
  end

  def push(v)
    @a << v
    i = @a.size - 1
    while i > 0
      p = (i - 1) / 2
      break if @a[p] >= @a[i]
      @a[p], @a[i] = @a[i], @a[p]
      i = p
    end
  end

  def pop
    return nil if @a.empty?
    top = @a[0]
    @a[0] = @a.pop
    i = 0
    loop do
      l = 2 * i + 1
      r = 2 * i + 2
      m = i
      m = l if l < @a.size && @a[l] > @a[m]
      m = r if r < @a.size && @a[r] > @a[m]
      break if m == i
      @a[i], @a[m] = @a[m], @a[i]
      i = m
    end
    top
  end
end
''',
      'rust': r'''
struct MaxHeap { a: Vec<i32> }

impl MaxHeap {
    fn new() -> Self { MaxHeap { a: Vec::new() } }
    fn push(&mut self, v: i32) {
        self.a.push(v);
        let mut i = self.a.len() - 1;
        while i > 0 {
            let p = (i - 1) / 2;
            if self.a[p] >= self.a[i] { break; }
            self.a.swap(p, i);
            i = p;
        }
    }
    fn pop(&mut self) -> Option<i32> {
        if self.a.is_empty() { return None; }
        let top = self.a[0];
        let last = self.a.pop().unwrap();
        if !self.a.is_empty() {
            self.a[0] = last;
            let mut i = 0;
            loop {
                let (l, r) = (2 * i + 1, 2 * i + 2);
                let mut m = i;
                if l < self.a.len() && self.a[l] > self.a[m] { m = l; }
                if r < self.a.len() && self.a[r] > self.a[m] { m = r; }
                if m == i { break; }
                self.a.swap(i, m);
                i = m;
            }
        }
        Some(top)
    }
}
''',
      'kotlin': r'''
class MaxHeap {
    private val a = ArrayList<Int>()
    fun push(v: Int) {
        a.add(v)
        var i = a.size - 1
        while (i > 0) {
            val p = (i - 1) / 2
            if (a[p] >= a[i]) break
            val t = a[p]; a[p] = a[i]; a[i] = t
            i = p
        }
    }
    fun pop(): Int? {
        if (a.isEmpty()) return null
        val top = a[0]
        a[0] = a.removeAt(a.size - 1)
        var i = 0
        while (true) {
            val l = 2 * i + 1; val r = 2 * i + 2
            var m = i
            if (l < a.size && a[l] > a[m]) m = l
            if (r < a.size && a[r] > a[m]) m = r
            if (m == i) break
            val t = a[i]; a[i] = a[m]; a[m] = t
            i = m
        }
        return top
    }
}
''',
      'swift': r'''
class MaxHeap {
    private var a: [Int] = []
    func push(_ v: Int) {
        a.append(v)
        var i = a.count - 1
        while i > 0 {
            let p = (i - 1) / 2
            if a[p] >= a[i] { break }
            a.swapAt(p, i)
            i = p
        }
    }
    func pop() -> Int? {
        if a.isEmpty { return nil }
        let top = a[0]
        a[0] = a.removeLast()
        var i = 0
        while true {
            let l = 2 * i + 1, r = 2 * i + 2
            var m = i
            if l < a.count && a[l] > a[m] { m = l }
            if r < a.count && a[r] > a[m] { m = r }
            if m == i { break }
            a.swapAt(i, m)
            i = m
        }
        return top
    }
}
''',
    },
  ),
  CodeTemplate(
    id: 'dynamic-array',
    title: '动态数组',
    english: 'Dynamic Array',
    summary: '连续内存，自动扩容与插入删除',
    category: DemoCategory.structure,
    demoId: 'dynamic-array',
    codes: <String, String>{
      'cpp': r'''
#include <vector>

class DynArray {
    std::vector<int> data;
    int size;
    void grow() {
        if (size < (int)data.size()) return;
        std::vector<int> next(data.size() * 2, 0);
        for (int i = 0; i < size; i++) next[i] = data[i];
        data = next;
    }
public:
    DynArray() : data(4, 0), size(0) {}
    int get(int i) const { return data[i]; }
    void append(int v) { grow(); data[size++] = v; }
    void insert(int i, int v) {
        grow();
        for (int j = size; j > i; j--) data[j] = data[j - 1];
        data[i] = v; size++;
    }
    void remove(int i) {
        for (int j = i; j < size - 1; j++) data[j] = data[j + 1];
        size--;
    }
};
''',
      'python': r'''
class DynArray:
    def __init__(self):
        self.data = [0] * 4
        self.size = 0

    def _grow(self):
        if self.size < len(self.data):
            return
        nxt = [0] * (len(self.data) * 2)
        for i in range(self.size):
            nxt[i] = self.data[i]
        self.data = nxt

    def get(self, i):
        return self.data[i]

    def append(self, v):
        self._grow()
        self.data[self.size] = v
        self.size += 1

    def insert(self, i, v):
        self._grow()
        for j in range(self.size, i, -1):
            self.data[j] = self.data[j - 1]
        self.data[i] = v
        self.size += 1

    def remove(self, i):
        for j in range(i, self.size - 1):
            self.data[j] = self.data[j + 1]
        self.size -= 1
''',
      'java': r'''
class DynArray {
    private int[] data = new int[4];
    private int size = 0;

    private void grow() {
        if (size < data.length) return;
        int[] next = new int[data.length * 2];
        for (int i = 0; i < size; i++) next[i] = data[i];
        data = next;
    }

    public int get(int i) { return data[i]; }

    public void append(int v) {
        grow();
        data[size++] = v;
    }

    public void insert(int i, int v) {
        grow();
        for (int j = size; j > i; j--) data[j] = data[j - 1];
        data[i] = v;
        size++;
    }

    public void remove(int i) {
        for (int j = i; j < size - 1; j++) data[j] = data[j + 1];
        size--;
    }
}
''',
      'javascript': r'''
class DynArray {
  constructor() {
    this.data = new Array(4).fill(0);
    this.size = 0;
  }
  grow() {
    if (this.size < this.data.length) return;
    const next = new Array(this.data.length * 2).fill(0);
    for (let i = 0; i < this.size; i++) next[i] = this.data[i];
    this.data = next;
  }
  get(i) { return this.data[i]; }
  append(v) {
    this.grow();
    this.data[this.size++] = v;
  }
  insert(i, v) {
    this.grow();
    for (let j = this.size; j > i; j--) this.data[j] = this.data[j - 1];
    this.data[i] = v;
    this.size++;
  }
  remove(i) {
    for (let j = i; j < this.size - 1; j++) this.data[j] = this.data[j + 1];
    this.size--;
  }
}
''',
      'go': r'''
package main

type DynArray struct {
	data []int
	size int
}

func NewDynArray() *DynArray { return &DynArray{data: make([]int, 0, 4)} }

func (a *DynArray) grow() {
	if a.size < len(a.data) {
		return
	}
	next := make([]int, len(a.data)*2)
	copy(next, a.data)
	a.data = next
}

func (a *DynArray) Get(i int) int { return a.data[i] }

func (a *DynArray) Append(v int) {
	a.grow()
	a.data[a.size] = v
	a.size++
}

func (a *DynArray) Insert(i, v int) {
	a.grow()
	for j := a.size; j > i; j-- {
		a.data[j] = a.data[j-1]
	}
	a.data[i] = v
	a.size++
}

func (a *DynArray) Remove(i int) {
	for j := i; j < a.size-1; j++ {
		a.data[j] = a.data[j+1]
	}
	a.size--
}
''',
      'php': r'''
<?php
class DynArray {
    private array $data = [];
    private int $size = 0;

    public function get(int $i): int { return $this->data[$i]; }

    private function grow(): void {
        if ($this->size < count($this->data)) return;
        $next = array_fill(0, max(4, count($this->data) * 2), 0);
        for ($i = 0; $i < $this->size; $i++) $next[$i] = $this->data[$i];
        $this->data = $next;
    }

    public function append(int $v): void {
        $this->grow();
        $this->data[$this->size++] = $v;
    }

    public function insert(int $i, int $v): void {
        $this->grow();
        for ($j = $this->size; $j > $i; $j--) $this->data[$j] = $this->data[$j - 1];
        $this->data[$i] = $v;
        $this->size++;
    }

    public function remove(int $i): void {
        for ($j = $i; $j < $this->size - 1; $j++) $this->data[$j] = $this->data[$j + 1];
        $this->size--;
    }
}
''',
      'typescript': r'''
class DynArray {
  private data: number[] = new Array(4).fill(0);
  private size: number = 0;

  private grow(): void {
    if (this.size < this.data.length) return;
    const next: number[] = new Array(this.data.length * 2).fill(0);
    for (let i = 0; i < this.size; i++) next[i] = this.data[i];
    this.data = next;
  }

  get(i: number): number { return this.data[i]; }

  append(v: number): void {
    this.grow();
    this.data[this.size++] = v;
  }

  insert(i: number, v: number): void {
    this.grow();
    for (let j = this.size; j > i; j--) this.data[j] = this.data[j - 1];
    this.data[i] = v;
    this.size++;
  }

  remove(i: number): void {
    for (let j = i; j < this.size - 1; j++) this.data[j] = this.data[j + 1];
    this.size--;
  }
}
''',
      'ruby': r'''
class DynArray
  def initialize
    @data = Array.new(4, 0)
    @size = 0
  end

  def get(i)
    @data[i]
  end

  def grow
    return if @size < @data.length
    nxt = Array.new(@data.length * 2, 0)
    @size.times { |i| nxt[i] = @data[i] }
    @data = nxt
  end

  def append(v)
    grow
    @data[@size] = v
    @size += 1
  end

  def insert(i, v)
    grow
    j = @size
    while j > i
      @data[j] = @data[j - 1]
      j -= 1
    end
    @data[i] = v
    @size += 1
  end

  def remove(i)
    j = i
    while j < @size - 1
      @data[j] = @data[j + 1]
      j += 1
    end
    @size -= 1
  end
end
''',
      'rust': r'''
pub struct DynArray {
    data: Vec<i32>,
    size: usize,
}

impl DynArray {
    pub fn new() -> Self {
        DynArray { data: vec![0; 4], size: 0 }
    }
    fn grow(&mut self) {
        if self.size < self.data.len() { return; }
        let mut next = vec![0; self.data.len() * 2];
        for i in 0..self.size { next[i] = self.data[i]; }
        self.data = next;
    }
    pub fn get(&self, i: usize) -> i32 { self.data[i] }
    pub fn append(&mut self, v: i32) {
        self.grow();
        self.data[self.size] = v;
        self.size += 1;
    }
    pub fn insert(&mut self, i: usize, v: i32) {
        self.grow();
        let mut j = self.size;
        while j > i { self.data[j] = self.data[j - 1]; j -= 1; }
        self.data[i] = v;
        self.size += 1;
    }
    pub fn remove(&mut self, i: usize) {
        let mut j = i;
        while j + 1 < self.size { self.data[j] = self.data[j + 1]; j += 1; }
        self.size -= 1;
    }
}
''',
      'kotlin': r'''
class DynArray {
    private var data = IntArray(4)
    private var size = 0

    private fun grow() {
        if (size < data.size) return
        val next = IntArray(data.size * 2)
        for (i in 0 until size) next[i] = data[i]
        data = next
    }

    fun get(i: Int): Int = data[i]

    fun append(v: Int) {
        grow()
        data[size++] = v
    }

    fun insert(i: Int, v: Int) {
        grow()
        for (j in size downTo i + 1) data[j] = data[j - 1]
        data[i] = v
        size++
    }

    fun remove(i: Int) {
        for (j in i until size - 1) data[j] = data[j + 1]
        size--
    }
}
''',
      'swift': r'''
class DynArray {
    private var data: [Int] = Array(repeating: 0, count: 4)
    private var size: Int = 0

    private func grow() {
        if size < data.count { return }
        var next = Array(repeating: 0, count: data.count * 2)
        for i in 0..<size { next[i] = data[i] }
        data = next
    }

    func get(_ i: Int) -> Int { return data[i] }

    func append(_ v: Int) {
        grow()
        data[size] = v
        size += 1
    }

    func insert(_ i: Int, _ v: Int) {
        grow()
        var j = size
        while j > i { data[j] = data[j - 1]; j -= 1 }
        data[i] = v
        size += 1
    }

    func remove(_ i: Int) {
        var j = i
        while j < size - 1 { data[j] = data[j + 1]; j += 1 }
        size -= 1
    }
}
''',
    },
  ),
  CodeTemplate(
    id: 'deque',
    title: '双端队列',
    english: 'Deque',
    summary: '两端都能入队出队',
    category: DemoCategory.structure,
    demoId: 'deque',
    codes: <String, String>{
      'cpp': r'''
#include <deque>
#include <optional>

class Deque {
    std::deque<int> items;
public:
    void pushFront(int v) { items.push_front(v); }
    void pushBack(int v) { items.push_back(v); }
    std::optional<int> popFront() {
        if (items.empty()) return std::nullopt;
        int v = items.front(); items.pop_front(); return v;
    }
    std::optional<int> popBack() {
        if (items.empty()) return std::nullopt;
        int v = items.back(); items.pop_back(); return v;
    }
    int size() const { return (int)items.size(); }
};
''',
      'python': r'''
class Deque:
    def __init__(self):
        self.items = []

    def push_front(self, v):
        self.items.insert(0, v)

    def push_back(self, v):
        self.items.append(v)

    def pop_front(self):
        return self.items.pop(0) if self.items else None

    def pop_back(self):
        return self.items.pop() if self.items else None

    def size(self):
        return len(self.items)
''',
      'java': r'''
import java.util.ArrayDeque;

class Deque {
    private final ArrayDeque<Integer> items = new ArrayDeque<>();
    public void pushFront(int v) { items.addFirst(v); }
    public void pushBack(int v) { items.addLast(v); }
    public Integer popFront() { return items.isEmpty() ? null : items.removeFirst(); }
    public Integer popBack() { return items.isEmpty() ? null : items.removeLast(); }
    public int size() { return items.size(); }

    public static void main(String[] args) {
        Deque d = new Deque();
        d.pushBack(1); d.pushFront(0); d.pushBack(2);
        System.out.println(d.popFront() + " " + d.popBack() + " " + d.size());
    }
}
''',
      'javascript': r'''
class Deque {
  constructor() { this.items = []; }
  pushFront(v) { this.items.unshift(v); }
  pushBack(v) { this.items.push(v); }
  popFront() { return this.items.length ? this.items.shift() : null; }
  popBack() { return this.items.length ? this.items.pop() : null; }
  size() { return this.items.length; }
}

function demo() {
  const d = new Deque();
  d.pushBack(1); d.pushFront(0); d.pushBack(2);
  return [d.popFront(), d.popBack(), d.size()];
}
''',
      'go': r'''
package main

type Deque struct {
	items []int
}

func (d *Deque) PushFront(v int) { d.items = append([]int{v}, d.items...) }
func (d *Deque) PushBack(v int)  { d.items = append(d.items, v) }
func (d *Deque) PopFront() (int, bool) {
	if len(d.items) == 0 { return 0, false }
	v := d.items[0]
	d.items = d.items[1:]
	return v, true
}
func (d *Deque) PopBack() (int, bool) {
	if len(d.items) == 0 { return 0, false }
	v := d.items[len(d.items)-1]
	d.items = d.items[:len(d.items)-1]
	return v, true
}
func (d *Deque) Size() int { return len(d.items) }
''',
      'php': r'''
<?php
class Deque {
    private array $items = [];
    public function pushFront($v): void { array_unshift($this->items, $v); }
    public function pushBack($v): void { $this->items[] = $v; }
    public function popFront() {
        if (empty($this->items)) return null;
        return array_shift($this->items);
    }
    public function popBack() {
        if (empty($this->items)) return null;
        return array_pop($this->items);
    }
    public function size(): int { return count($this->items); }
}
''',
      'typescript': r'''
class Deque<T> {
  private items: T[] = [];
  pushFront(v: T): void { this.items.unshift(v); }
  pushBack(v: T): void { this.items.push(v); }
  popFront(): T | null { return this.items.length ? this.items.shift()! : null; }
  popBack(): T | null { return this.items.length ? this.items.pop()! : null; }
  size(): number { return this.items.length; }
}

function demo(): [number | null, number | null, number] {
  const d = new Deque<number>();
  d.pushBack(1); d.pushFront(0); d.pushBack(2);
  return [d.popFront(), d.popBack(), d.size()];
}
''',
      'ruby': r'''
class Deque
  def initialize
    @items = []
  end
  def push_front(v)
    @items.unshift(v)
  end
  def push_back(v)
    @items.push(v)
  end
  def pop_front
    @items.shift
  end
  def pop_back
    @items.pop
  end
  def size
    @items.length
  end
end
''',
      'rust': r'''
struct Deque { items: Vec<i32> }

impl Deque {
    fn new() -> Self { Deque { items: Vec::new() } }
    fn push_front(&mut self, v: i32) { self.items.insert(0, v); }
    fn push_back(&mut self, v: i32) { self.items.push(v); }
    fn pop_front(&mut self) -> Option<i32> {
        if self.items.is_empty() { None } else { Some(self.items.remove(0)) }
    }
    fn pop_back(&mut self) -> Option<i32> { self.items.pop() }
    fn size(&self) -> usize { self.items.len() }
}
''',
      'kotlin': r'''
class Deque {
    private val items = ArrayDeque<Int>()
    fun pushFront(v: Int) { items.addFirst(v) }
    fun pushBack(v: Int) { items.addLast(v) }
    fun popFront(): Int? = if (items.isEmpty()) null else items.removeFirst()
    fun popBack(): Int? = if (items.isEmpty()) null else items.removeLast()
    fun size(): Int = items.size
}

fun demo(): List<Int?> {
    val d = Deque()
    d.pushBack(1); d.pushFront(0); d.pushBack(2)
    return listOf(d.popFront(), d.popBack(), d.size())
}
''',
      'swift': r'''
class Deque {
    private var items: [Int] = []
    func pushFront(_ v: Int) { items.insert(v, at: 0) }
    func pushBack(_ v: Int) { items.append(v) }
    func popFront() -> Int? { items.isEmpty ? nil : items.removeFirst() }
    func popBack() -> Int? { items.isEmpty ? nil : items.removeLast() }
    func size() -> Int { items.count }
}

func demo() -> [Int?] {
    let d = Deque()
    d.pushBack(1); d.pushFront(0); d.pushBack(2)
    return [d.popFront(), d.popBack(), d.size()]
}
''',
    },
  ),
  CodeTemplate(
    id: 'doubly-linked-list',
    title: '双向链表',
    english: 'Doubly Linked List',
    summary: '前后指针，双向遍历与头尾操作',
    category: DemoCategory.structure,
    demoId: 'doubly-linked-list',
    codes: <String, String>{
      'cpp': r'''
#include <vector>

struct Node {
    int val;
    Node *prev = nullptr, *next = nullptr;
    Node(int v) : val(v) {}
};

class DLL {
public:
    Node *head = nullptr, *tail = nullptr;
    int size = 0;

    void pushFront(int v) {
        Node *n = new Node(v);
        n->next = head;
        if (head) head->prev = n; else tail = n;
        head = n;
        size++;
    }

    void pushBack(int v) {
        Node *n = new Node(v);
        n->prev = tail;
        if (tail) tail->next = n; else head = n;
        tail = n;
        size++;
    }

    void remove(Node *n) {
        if (n->prev) n->prev->next = n->next; else head = n->next;
        if (n->next) n->next->prev = n->prev; else tail = n->prev;
        size--;
    }

    Node *find(int v) {
        for (Node *n = head; n; n = n->next) if (n->val == v) return n;
        return nullptr;
    }

    std::vector<int> reverse() {
        std::vector<int> out;
        for (Node *n = tail; n; n = n->prev) out.push_back(n->val);
        return out;
    }
};
''',
      'python': r'''
class Node:
    def __init__(self, val):
        self.val = val
        self.prev = None
        self.next = None


class DLL:
    def __init__(self):
        self.head = None
        self.tail = None
        self.size = 0

    def push_front(self, v):
        n = Node(v)
        n.next = self.head
        if self.head:
            self.head.prev = n
        else:
            self.tail = n
        self.head = n
        self.size += 1

    def push_back(self, v):
        n = Node(v)
        n.prev = self.tail
        if self.tail:
            self.tail.next = n
        else:
            self.head = n
        self.tail = n
        self.size += 1

    def remove(self, n):
        if n.prev:
            n.prev.next = n.next
        else:
            self.head = n.next
        if n.next:
            n.next.prev = n.prev
        else:
            self.tail = n.prev
        self.size -= 1

    def find(self, v):
        cur = self.head
        while cur:
            if cur.val == v:
                return cur
            cur = cur.next
        return None

    def reverse(self):
        out = []
        cur = self.tail
        while cur:
            out.append(cur.val)
            cur = cur.prev
        return out
''',
      'java': r'''
class Node {
    int val;
    Node prev, next;
    Node(int v) { val = v; }
}

class DLL {
    Node head, tail;
    int size = 0;

    void pushFront(int v) {
        Node n = new Node(v);
        n.next = head;
        if (head != null) head.prev = n; else tail = n;
        head = n;
        size++;
    }

    void pushBack(int v) {
        Node n = new Node(v);
        n.prev = tail;
        if (tail != null) tail.next = n; else head = n;
        tail = n;
        size++;
    }

    void remove(Node n) {
        if (n.prev != null) n.prev.next = n.next; else head = n.next;
        if (n.next != null) n.next.prev = n.prev; else tail = n.prev;
        size--;
    }

    Node find(int v) {
        for (Node n = head; n != null; n = n.next) if (n.val == v) return n;
        return null;
    }

    int[] reverse() {
        int[] out = new int[size];
        int i = 0;
        for (Node n = tail; n != null; n = n.prev) out[i++] = n.val;
        return out;
    }
}
''',
      'javascript': r'''
class Node {
  constructor(val) {
    this.val = val;
    this.prev = null;
    this.next = null;
  }
}

class DLL {
  constructor() {
    this.head = null;
    this.tail = null;
    this.size = 0;
  }

  pushFront(v) {
    const n = new Node(v);
    n.next = this.head;
    if (this.head) this.head.prev = n;
    else this.tail = n;
    this.head = n;
    this.size++;
  }

  pushBack(v) {
    const n = new Node(v);
    n.prev = this.tail;
    if (this.tail) this.tail.next = n;
    else this.head = n;
    this.tail = n;
    this.size++;
  }

  remove(n) {
    if (n.prev) n.prev.next = n.next;
    else this.head = n.next;
    if (n.next) n.next.prev = n.prev;
    else this.tail = n.prev;
    this.size--;
  }

  find(v) {
    for (let n = this.head; n; n = n.next) if (n.val === v) return n;
    return null;
  }

  reverse() {
    const out = [];
    for (let n = this.tail; n; n = n.prev) out.push(n.val);
    return out;
  }
}
''',
      'go': r'''
package main

type Node struct {
	Val        int
	Prev, Next *Node
}

type DLL struct {
	Head, Tail *Node
	Size       int
}

func (d *DLL) PushFront(v int) {
	n := &Node{Val: v, Next: d.Head}
	if d.Head != nil {
		d.Head.Prev = n
	} else {
		d.Tail = n
	}
	d.Head = n
	d.Size++
}

func (d *DLL) PushBack(v int) {
	n := &Node{Val: v, Prev: d.Tail}
	if d.Tail != nil {
		d.Tail.Next = n
	} else {
		d.Head = n
	}
	d.Tail = n
	d.Size++
}

func (d *DLL) Remove(n *Node) {
	if n.Prev != nil {
		n.Prev.Next = n.Next
	} else {
		d.Head = n.Next
	}
	if n.Next != nil {
		n.Next.Prev = n.Prev
	} else {
		d.Tail = n.Prev
	}
	d.Size--
}

func (d *DLL) Find(v int) *Node {
	for n := d.Head; n != nil; n = n.Next {
		if n.Val == v {
			return n
		}
	}
	return nil
}

func (d *DLL) Reverse() []int {
	var out []int
	for n := d.Tail; n != nil; n = n.Prev {
		out = append(out, n.Val)
	}
	return out
}
''',
      'php': r'''
<?php
class Node {
    public $val;
    public $prev = null;
    public $next = null;
    public function __construct($v) { $this->val = $v; }
}

class DLL {
    public $head = null;
    public $tail = null;
    public $size = 0;

    public function pushFront($v) {
        $n = new Node($v);
        $n->next = $this->head;
        if ($this->head) $this->head->prev = $n; else $this->tail = $n;
        $this->head = $n;
        $this->size++;
    }

    public function pushBack($v) {
        $n = new Node($v);
        $n->prev = $this->tail;
        if ($this->tail) $this->tail->next = $n; else $this->head = $n;
        $this->tail = $n;
        $this->size++;
    }

    public function remove($n) {
        if ($n->prev) $n->prev->next = $n->next; else $this->head = $n->next;
        if ($n->next) $n->next->prev = $n->prev; else $this->tail = $n->prev;
        $this->size--;
    }

    public function find($v) {
        for ($n = $this->head; $n; $n = $n->next) {
            if ($n->val === $v) return $n;
        }
        return null;
    }

    public function reverse() {
        $out = [];
        for ($n = $this->tail; $n; $n = $n->prev) $out[] = $n->val;
        return $out;
    }
}
''',
      'typescript': r'''
class Node {
  val: number;
  prev: Node | null = null;
  next: Node | null = null;
  constructor(val: number) { this.val = val; }
}

class DLL {
  head: Node | null = null;
  tail: Node | null = null;
  size = 0;

  pushFront(v: number): void {
    const n = new Node(v);
    n.next = this.head;
    if (this.head) this.head.prev = n; else this.tail = n;
    this.head = n;
    this.size++;
  }

  pushBack(v: number): void {
    const n = new Node(v);
    n.prev = this.tail;
    if (this.tail) this.tail.next = n; else this.head = n;
    this.tail = n;
    this.size++;
  }

  remove(n: Node): void {
    if (n.prev) n.prev.next = n.next; else this.head = n.next;
    if (n.next) n.next.prev = n.prev; else this.tail = n.prev;
    this.size--;
  }

  find(v: number): Node | null {
    for (let n = this.head; n; n = n.next) if (n.val === v) return n;
    return null;
  }

  reverse(): number[] {
    const out: number[] = [];
    for (let n = this.tail; n; n = n.prev) out.push(n.val);
    return out;
  }
}
''',
      'ruby': r'''
class Node
  attr_accessor :val, :prev, :next
  def initialize(val)
    @val = val
    @prev = nil
    @next = nil
  end
end

class DLL
  attr_reader :size
  attr_accessor :head, :tail
  def initialize
    @head = nil
    @tail = nil
    @size = 0
  end

  def push_front(v)
    n = Node.new(v)
    n.next = @head
    @head ? @head.prev = n : @tail = n
    @head = n
    @size += 1
  end

  def push_back(v)
    n = Node.new(v)
    n.prev = @tail
    @tail ? @tail.next = n : @head = n
    @tail = n
    @size += 1
  end

  def remove(n)
    n.prev ? n.prev.next = n.next : @head = n.next
    n.next ? n.next.prev = n.prev : @tail = n.prev
    @size -= 1
  end

  def find(v)
    n = @head
    while n
      return n if n.val == v
      n = n.next
    end
    nil
  end

  def reverse
    out = []
    n = @tail
    while n
      out << n.val
      n = n.prev
    end
    out
  end
end
''',
      'rust': r'''
struct Node {
    val: i32,
    prev: Option<usize>,
    next: Option<usize>,
}

struct DLL {
    nodes: Vec<Node>,
    head: Option<usize>,
    tail: Option<usize>,
    size: usize,
}

impl DLL {
    fn new() -> Self {
        DLL { nodes: Vec::new(), head: None, tail: None, size: 0 }
    }

    fn push_front(&mut self, v: i32) {
        let idx = self.nodes.len();
        self.nodes.push(Node { val: v, prev: None, next: self.head });
        match self.head {
            Some(h) => self.nodes[h].prev = Some(idx),
            None => self.tail = Some(idx),
        }
        self.head = Some(idx);
        self.size += 1;
    }

    fn push_back(&mut self, v: i32) {
        let idx = self.nodes.len();
        self.nodes.push(Node { val: v, prev: self.tail, next: None });
        match self.tail {
            Some(t) => self.nodes[t].next = Some(idx),
            None => self.head = Some(idx),
        }
        self.tail = Some(idx);
        self.size += 1;
    }

    fn remove(&mut self, idx: usize) {
        let (p, n) = (self.nodes[idx].prev, self.nodes[idx].next);
        match p { Some(p) => self.nodes[p].next = n, None => self.head = n }
        match n { Some(n) => self.nodes[n].prev = p, None => self.tail = p }
        self.size -= 1;
    }

    fn find(&self, v: i32) -> Option<usize> {
        let mut cur = self.head;
        while let Some(i) = cur {
            if self.nodes[i].val == v { return Some(i); }
            cur = self.nodes[i].next;
        }
        None
    }

    fn reverse(&self) -> Vec<i32> {
        let mut out = Vec::new();
        let mut cur = self.tail;
        while let Some(i) = cur {
            out.push(self.nodes[i].val);
            cur = self.nodes[i].prev;
        }
        out
    }
}
''',
      'kotlin': r'''
class Node(val value: Int) {
    var prev: Node? = null
    var next: Node? = null
}

class DLL {
    var head: Node? = null
    var tail: Node? = null
    var size: Int = 0

    fun pushFront(v: Int) {
        val n = Node(v)
        n.next = head
        if (head != null) head!!.prev = n else tail = n
        head = n
        size++
    }

    fun pushBack(v: Int) {
        val n = Node(v)
        n.prev = tail
        if (tail != null) tail!!.next = n else head = n
        tail = n
        size++
    }

    fun remove(n: Node) {
        if (n.prev != null) n.prev!!.next = n.next else head = n.next
        if (n.next != null) n.next!!.prev = n.prev else tail = n.prev
        size--
    }

    fun find(v: Int): Node? {
        var cur = head
        while (cur != null) {
            if (cur.value == v) return cur
            cur = cur.next
        }
        return null
    }

    fun reverse(): List<Int> {
        val out = mutableListOf<Int>()
        var cur = tail
        while (cur != null) {
            out.add(cur.value)
            cur = cur.prev
        }
        return out
    }
}
''',
      'swift': r'''
class Node {
    let val: Int
    var prev: Node?
    var next: Node?
    init(_ val: Int) { self.val = val }
}

class DLL {
    var head: Node?
    var tail: Node?
    var size: Int = 0

    func pushFront(_ v: Int) {
        let n = Node(v)
        n.next = head
        if let h = head { h.prev = n } else { tail = n }
        head = n
        size += 1
    }

    func pushBack(_ v: Int) {
        let n = Node(v)
        n.prev = tail
        if let t = tail { t.next = n } else { head = n }
        tail = n
        size += 1
    }

    func remove(_ n: Node) {
        if let p = n.prev { p.next = n.next } else { head = n.next }
        if let x = n.next { x.prev = n.prev } else { tail = n.prev }
        size -= 1
    }

    func find(_ v: Int) -> Node? {
        var cur = head
        while let c = cur {
            if c.val == v { return c }
            cur = c.next
        }
        return nil
    }

    func reverse() -> [Int] {
        var out: [Int] = []
        var cur = tail
        while let c = cur {
            out.append(c.val)
            cur = c.prev
        }
        return out
    }
}
''',
    },
  ),
  CodeTemplate(
    id: 'hash-table',
    title: '哈希表',
    english: 'Hash Table',
    summary: '哈希函数 + 链地址法解决冲突',
    category: DemoCategory.structure,
    demoId: 'hash-table',
    codes: <String, String>{
      'cpp': r'''
#include <vector>
#include <utility>
using namespace std;

class HashTable {
    int m;
    vector<vector<pair<int,int>>> buckets;
    int hash(int k) const { return ((k % m) + m) % m; }
public:
    HashTable(int m) : m(m), buckets(m) {}
    void insert(int k, int v) {
        auto &b = buckets[hash(k)];
        for (auto &e : b) if (e.first == k) { e.second = v; return; }
        b.push_back({k, v});
    }
    bool find(int k, int &out) const {
        for (auto &e : buckets[hash(k)]) if (e.first == k) { out = e.second; return true; }
        return false;
    }
    bool erase(int k) {
        auto &b = buckets[hash(k)];
        for (size_t i = 0; i < b.size(); ++i) {
            if (b[i].first == k) { b.erase(b.begin() + i); return true; }
        }
        return false;
    }
};
''',
      'python': r'''
class HashTable:
    def __init__(self, m):
        self.m = m
        self.buckets = [[] for _ in range(m)]

    def _hash(self, k):
        return ((k % self.m) + self.m) % self.m

    def insert(self, k, v):
        b = self.buckets[self._hash(k)]
        for e in b:
            if e[0] == k:
                e[1] = v
                return
        b.append([k, v])

    def find(self, k):
        for e in self.buckets[self._hash(k)]:
            if e[0] == k:
                return e[1]
        return None

    def delete(self, k):
        b = self.buckets[self._hash(k)]
        for i, e in enumerate(b):
            if e[0] == k:
                b.pop(i)
                return True
        return False
''',
      'java': r'''
import java.util.*;

class HashTable {
    private final int m;
    private final List<List<int[]>> buckets;
    HashTable(int m) {
        this.m = m;
        this.buckets = new ArrayList<>();
        for (int i = 0; i < m; i++) buckets.add(new ArrayList<>());
    }
    private int hash(int k) { return ((k % m) + m) % m; }
    void insert(int k, int v) {
        List<int[]> b = buckets.get(hash(k));
        for (int[] e : b) if (e[0] == k) { e[1] = v; return; }
        b.add(new int[]{k, v});
    }
    Integer find(int k) {
        for (int[] e : buckets.get(hash(k))) if (e[0] == k) return e[1];
        return null;
    }
    boolean delete(int k) {
        List<int[]> b = buckets.get(hash(k));
        for (int i = 0; i < b.size(); i++) {
            if (b.get(i)[0] == k) { b.remove(i); return true; }
        }
        return false;
    }
}
''',
      'javascript': r'''
class HashTable {
  constructor(m) {
    this.m = m;
    this.buckets = Array.from({ length: m }, () => []);
  }
  hash(k) {
    return ((k % this.m) + this.m) % this.m;
  }
  insert(k, v) {
    const b = this.buckets[this.hash(k)];
    for (const e of b) {
      if (e[0] === k) { e[1] = v; return; }
    }
    b.push([k, v]);
  }
  find(k) {
    for (const e of this.buckets[this.hash(k)]) {
      if (e[0] === k) return e[1];
    }
    return null;
  }
  delete(k) {
    const b = this.buckets[this.hash(k)];
    const i = b.findIndex(e => e[0] === k);
    if (i === -1) return false;
    b.splice(i, 1);
    return true;
  }
}
''',
      'go': r'''
package main

type Node struct {
	Key  int
	Val  int
	Next *Node
}

type HashTable struct {
	Buckets []*Node
	M       int
}

func NewHashTable(m int) *HashTable {
	return &HashTable{Buckets: make([]*Node, m), M: m}
}

func (h *HashTable) hash(k int) int { return ((k % h.M) + h.M) % h.M }

func (h *HashTable) Insert(k, v int) {
	i := h.hash(k)
	for n := h.Buckets[i]; n != nil; n = n.Next {
		if n.Key == k {
			n.Val = v
			return
		}
	}
	h.Buckets[i] = &Node{Key: k, Val: v, Next: h.Buckets[i]}
}

func (h *HashTable) Find(k int) (int, bool) {
	for n := h.Buckets[h.hash(k)]; n != nil; n = n.Next {
		if n.Key == k {
			return n.Val, true
		}
	}
	return 0, false
}

func (h *HashTable) Delete(k int) bool {
	i := h.hash(k)
	var prev *Node
	for n := h.Buckets[i]; n != nil; prev, n = n, n.Next {
		if n.Key == k {
			if prev == nil {
				h.Buckets[i] = n.Next
			} else {
				prev.Next = n.Next
			}
			return true
		}
	}
	return false
}
''',
      'php': r'''
<?php
class HashTable {
    private array $buckets;
    private int $m;
    public function __construct(int $m) {
        $this->m = $m;
        $this->buckets = array_fill(0, $m, []);
    }
    private function hash(int $k): int {
        return (($k % $this->m) + $this->m) % $this->m;
    }
    public function insert(int $k, int $v): void {
        $i = $this->hash($k);
        foreach ($this->buckets[$i] as $idx => $pair) {
            if ($pair[0] === $k) { $this->buckets[$i][$idx][1] = $v; return; }
        }
        $this->buckets[$i][] = [$k, $v];
    }
    public function find(int $k): ?int {
        foreach ($this->buckets[$this->hash($k)] as $pair) {
            if ($pair[0] === $k) return $pair[1];
        }
        return null;
    }
    public function delete(int $k): bool {
        $i = $this->hash($k);
        foreach ($this->buckets[$i] as $idx => $pair) {
            if ($pair[0] === $k) { array_splice($this->buckets[$i], $idx, 1); return true; }
        }
        return false;
    }
}
''',
      'typescript': r'''
class HashTable {
  private buckets: [number, number][][];
  private m: number;
  constructor(m: number) {
    this.m = m;
    this.buckets = Array.from({ length: m }, () => []);
  }
  private hash(k: number): number {
    return ((k % this.m) + this.m) % this.m;
  }
  insert(k: number, v: number): void {
    const b = this.buckets[this.hash(k)];
    for (const e of b) {
      if (e[0] === k) { e[1] = v; return; }
    }
    b.push([k, v]);
  }
  find(k: number): number | null {
    for (const e of this.buckets[this.hash(k)]) {
      if (e[0] === k) return e[1];
    }
    return null;
  }
  delete(k: number): boolean {
    const b = this.buckets[this.hash(k)];
    const i = b.findIndex(e => e[0] === k);
    if (i === -1) return false;
    b.splice(i, 1);
    return true;
  }
}
''',
      'ruby': r'''
class HashTable
  def initialize(m)
    @m = m
    @buckets = Array.new(m) { [] }
  end

  def hash(k)
    ((k % @m) + @m) % @m
  end

  def insert(k, v)
    b = @buckets[hash(k)]
    b.each { |e| if e[0] == k then e[1] = v; return end }
    b << [k, v]
  end

  def find(k)
    @buckets[hash(k)].each { |e| return e[1] if e[0] == k }
    nil
  end

  def delete(k)
    b = @buckets[hash(k)]
    i = b.index { |e| e[0] == k }
    return false unless i
    b.delete_at(i)
    true
  end
end
''',
      'rust': r'''
struct HashTable {
    buckets: Vec<Vec<(i32, i32)>>,
    m: usize,
}

impl HashTable {
    fn new(m: usize) -> Self {
        HashTable { buckets: vec![Vec::new(); m], m }
    }
    fn hash(&self, k: i32) -> usize {
        (((k % self.m as i32) + self.m as i32) % self.m as i32) as usize
    }
    fn insert(&mut self, k: i32, v: i32) {
        let i = self.hash(k);
        for e in self.buckets[i].iter_mut() {
            if e.0 == k { e.1 = v; return; }
        }
        self.buckets[i].push((k, v));
    }
    fn find(&self, k: i32) -> Option<i32> {
        self.buckets[self.hash(k)].iter().find(|e| e.0 == k).map(|e| e.1)
    }
    fn delete(&mut self, k: i32) -> bool {
        let i = self.hash(k);
        if let Some(p) = self.buckets[i].iter().position(|e| e.0 == k) {
            self.buckets[i].remove(p);
            true
        } else {
            false
        }
    }
}
''',
      'kotlin': r'''
class HashTable(private val m: Int) {
    private val buckets = Array(m) { mutableListOf<Pair<Int, Int>>() }
    private fun hash(k: Int): Int = ((k % m) + m) % m
    fun insert(k: Int, v: Int) {
        val b = buckets[hash(k)]
        for (i in b.indices) {
            if (b[i].first == k) { b[i] = k to v; return }
        }
        b.add(k to v)
    }
    fun find(k: Int): Int? {
        for (e in buckets[hash(k)]) if (e.first == k) return e.second
        return null
    }
    fun delete(k: Int): Boolean {
        val b = buckets[hash(k)]
        val i = b.indexOfFirst { it.first == k }
        if (i == -1) return false
        b.removeAt(i)
        return true
    }
}
''',
      'swift': r'''
class HashTable {
    private var buckets: [[(Int, Int)]]
    private let m: Int
    init(_ m: Int) {
        self.m = m
        self.buckets = Array(repeating: [], count: m)
    }
    private func hash(_ k: Int) -> Int {
        return ((k % m) + m) % m
    }
    func insert(_ k: Int, _ v: Int) {
        let i = hash(k)
        for j in 0..<buckets[i].count {
            if buckets[i][j].0 == k { buckets[i][j].1 = v; return }
        }
        buckets[i].append((k, v))
    }
    func find(_ k: Int) -> Int? {
        for e in buckets[hash(k)] where e.0 == k { return e.1 }
        return nil
    }
    func delete(_ k: Int) -> Bool {
        let i = hash(k)
        guard let p = buckets[i].firstIndex(where: { $0.0 == k }) else { return false }
        buckets[i].remove(at: p)
        return true
    }
}
''',
    },
  ),
  CodeTemplate(
    id: 'union-find',
    title: '并查集',
    english: 'Union-Find (DSU)',
    summary: '路径压缩 + 按大小合并',
    category: DemoCategory.structure,
    demoId: 'union-find',
    codes: <String, String>{
      'cpp': r'''
#include <vector>
#include <numeric>
#include <algorithm>

class DSU {
    std::vector<int> parent, sz;
    int cnt;
public:
    explicit DSU(int n) : parent(n), sz(n, 1), cnt(n) {
        std::iota(parent.begin(), parent.end(), 0);
    }
    int find(int x) {
        while (parent[x] != x) {
            parent[x] = parent[parent[x]];
            x = parent[x];
        }
        return x;
    }
    bool unite(int a, int b) {
        int ra = find(a), rb = find(b);
        if (ra == rb) return false;
        if (sz[ra] < sz[rb]) std::swap(ra, rb);
        parent[rb] = ra;
        sz[ra] += sz[rb];
        --cnt;
        return true;
    }
    int components() const { return cnt; }
};
''',
      'python': r'''
class DSU:
    def __init__(self, n):
        self.parent = list(range(n))
        self.size = [1] * n
        self.count = n

    def find(self, x):
        while self.parent[x] != x:
            self.parent[x] = self.parent[self.parent[x]]
            x = self.parent[x]
        return x

    def union(self, a, b):
        ra, rb = self.find(a), self.find(b)
        if ra == rb:
            return False
        if self.size[ra] < self.size[rb]:
            ra, rb = rb, ra
        self.parent[rb] = ra
        self.size[ra] += self.size[rb]
        self.count -= 1
        return True

    def components(self):
        return self.count
''',
      'java': r'''
class DSU {
    private int[] parent;
    private int[] size;
    private int count;

    DSU(int n) {
        parent = new int[n];
        size = new int[n];
        for (int i = 0; i < n; i++) { parent[i] = i; size[i] = 1; }
        count = n;
    }

    int find(int x) {
        while (parent[x] != x) {
            parent[x] = parent[parent[x]];
            x = parent[x];
        }
        return x;
    }

    boolean union(int a, int b) {
        int ra = find(a), rb = find(b);
        if (ra == rb) return false;
        if (size[ra] < size[rb]) { int t = ra; ra = rb; rb = t; }
        parent[rb] = ra;
        size[ra] += size[rb];
        count--;
        return true;
    }

    int components() { return count; }
}
''',
      'javascript': r'''
class DSU {
  constructor(n) {
    this.parent = Array.from({ length: n }, (_, i) => i);
    this.size = new Array(n).fill(1);
    this.count = n;
  }
  find(x) {
    while (this.parent[x] !== x) {
      this.parent[x] = this.parent[this.parent[x]];
      x = this.parent[x];
    }
    return x;
  }
  union(a, b) {
    let ra = this.find(a), rb = this.find(b);
    if (ra === rb) return false;
    if (this.size[ra] < this.size[rb]) [ra, rb] = [rb, ra];
    this.parent[rb] = ra;
    this.size[ra] += this.size[rb];
    this.count--;
    return true;
  }
  components() { return this.count; }
}
''',
      'go': r'''
package main

type DSU struct {
	parent []int
	size   []int
	count  int
}

func NewDSU(n int) *DSU {
	p := make([]int, n)
	s := make([]int, n)
	for i := range p {
		p[i] = i
		s[i] = 1
	}
	return &DSU{parent: p, size: s, count: n}
}

func (d *DSU) Find(x int) int {
	for d.parent[x] != x {
		d.parent[x] = d.parent[d.parent[x]]
		x = d.parent[x]
	}
	return x
}

func (d *DSU) Union(a, b int) bool {
	ra, rb := d.Find(a), d.Find(b)
	if ra == rb {
		return false
	}
	if d.size[ra] < d.size[rb] {
		ra, rb = rb, ra
	}
	d.parent[rb] = ra
	d.size[ra] += d.size[rb]
	d.count--
	return true
}

func (d *DSU) Components() int { return d.count }
''',
      'php': r'''
<?php
class DSU {
    private array $parent;
    private array $size;
    private int $count;

    public function __construct(int $n) {
        $this->parent = range(0, $n - 1);
        $this->size = array_fill(0, $n, 1);
        $this->count = $n;
    }

    public function find(int $x): int {
        while ($this->parent[$x] !== $x) {
            $this->parent[$x] = $this->parent[$this->parent[$x]];
            $x = $this->parent[$x];
        }
        return $x;
    }

    public function union(int $a, int $b): bool {
        $ra = $this->find($a);
        $rb = $this->find($b);
        if ($ra === $rb) return false;
        if ($this->size[$ra] < $this->size[$rb]) { $t = $ra; $ra = $rb; $rb = $t; }
        $this->parent[$rb] = $ra;
        $this->size[$ra] += $this->size[$rb];
        $this->count--;
        return true;
    }

    public function components(): int { return $this->count; }
}
''',
      'typescript': r'''
class DSU {
  parent: number[];
  size: number[];
  count: number;
  constructor(n: number) {
    this.parent = Array.from({ length: n }, (_, i) => i);
    this.size = new Array<number>(n).fill(1);
    this.count = n;
  }
  find(x: number): number {
    while (this.parent[x] !== x) {
      this.parent[x] = this.parent[this.parent[x]];
      x = this.parent[x];
    }
    return x;
  }
  union(a: number, b: number): boolean {
    let ra = this.find(a), rb = this.find(b);
    if (ra === rb) return false;
    if (this.size[ra] < this.size[rb]) { const t = ra; ra = rb; rb = t; }
    this.parent[rb] = ra;
    this.size[ra] += this.size[rb];
    this.count--;
    return true;
  }
  components(): number { return this.count; }
}
''',
      'ruby': r'''
class DSU
  attr_reader :count

  def initialize(n)
    @parent = (0...n).to_a
    @size = Array.new(n, 1)
    @count = n
  end

  def find(x)
    while @parent[x] != x
      @parent[x] = @parent[@parent[x]]
      x = @parent[x]
    end
    x
  end

  def union(a, b)
    ra = find(a)
    rb = find(b)
    return false if ra == rb
    ra, rb = rb, ra if @size[ra] < @size[rb]
    @parent[rb] = ra
    @size[ra] += @size[rb]
    @count -= 1
    true
  end
end
''',
      'rust': r'''
struct Dsu {
    parent: Vec<usize>,
    size: Vec<usize>,
    count: usize,
}

impl Dsu {
    fn new(n: usize) -> Self {
        Dsu { parent: (0..n).collect(), size: vec![1; n], count: n }
    }
    fn find(&mut self, mut x: usize) -> usize {
        while self.parent[x] != x {
            self.parent[x] = self.parent[self.parent[x]];
            x = self.parent[x];
        }
        x
    }
    fn union(&mut self, a: usize, b: usize) -> bool {
        let (mut ra, mut rb) = (self.find(a), self.find(b));
        if ra == rb { return false; }
        if self.size[ra] < self.size[rb] { std::mem::swap(&mut ra, &mut rb); }
        self.parent[rb] = ra;
        self.size[ra] += self.size[rb];
        self.count -= 1;
        true
    }
    fn components(&self) -> usize { self.count }
}
''',
      'kotlin': r'''
class DSU(n: Int) {
    private val parent = IntArray(n) { it }
    private val size = IntArray(n) { 1 }
    var count: Int = n
        private set

    fun find(x: Int): Int {
        var cur = x
        while (parent[cur] != cur) {
            parent[cur] = parent[parent[cur]]
            cur = parent[cur]
        }
        return cur
    }

    fun union(a: Int, b: Int): Boolean {
        var ra = find(a)
        var rb = find(b)
        if (ra == rb) return false
        if (size[ra] < size[rb]) { val t = ra; ra = rb; rb = t }
        parent[rb] = ra
        size[ra] += size[rb]
        count--
        return true
    }
}
''',
      'swift': r'''
class DSU {
    private var parent: [Int]
    private var size: [Int]
    private(set) var count: Int

    init(_ n: Int) {
        parent = Array(0..<n)
        size = Array(repeating: 1, count: n)
        count = n
    }

    func find(_ x: Int) -> Int {
        var cur = x
        while parent[cur] != cur {
            parent[cur] = parent[parent[cur]]
            cur = parent[cur]
        }
        return cur
    }

    func union(_ a: Int, _ b: Int) -> Bool {
        var ra = find(a), rb = find(b)
        if ra == rb { return false }
        if size[ra] < size[rb] { swap(&ra, &rb) }
        parent[rb] = ra
        size[ra] += size[rb]
        count -= 1
        return true
    }
}
''',
    },
  ),
  CodeTemplate(
    id: 'fenwick-tree',
    title: '树状数组',
    english: 'Fenwick Tree',
    summary: '单点更新 + 前缀和查询，O(log n)',
    category: DemoCategory.structure,
    demoId: 'fenwick-tree',
    codes: <String, String>{
      'cpp': r'''
#include <vector>
using namespace std;

class Fenwick {
    vector<long long> tree;
    int n;
public:
    Fenwick(int n) : tree(n + 1, 0), n(n) {}
    void add(int i, long long delta) {
        for (; i <= n; i += i & -i) tree[i] += delta;
    }
    long long sum(int i) const {
        long long s = 0;
        for (; i > 0; i -= i & -i) s += tree[i];
        return s;
    }
};
''',
      'python': r'''
class Fenwick:
    def __init__(self, n):
        self.n = n
        self.tree = [0] * (n + 1)

    def add(self, i, delta):
        while i <= self.n:
            self.tree[i] += delta
            i += i & -i

    def sum(self, i):
        s = 0
        while i > 0:
            s += self.tree[i]
            i -= i & -i
        return s
''',
      'java': r'''
class Fenwick {
    private long[] tree;
    private int n;

    Fenwick(int n) {
        this.n = n;
        this.tree = new long[n + 1];
    }

    void add(int i, long delta) {
        for (; i <= n; i += i & -i) tree[i] += delta;
    }

    long sum(int i) {
        long s = 0;
        for (; i > 0; i -= i & -i) s += tree[i];
        return s;
    }
}
''',
      'javascript': r'''
class Fenwick {
  constructor(n) {
    this.n = n;
    this.tree = new Array(n + 1).fill(0);
  }
  add(i, delta) {
    for (; i <= this.n; i += i & -i) {
      this.tree[i] += delta;
    }
  }
  sum(i) {
    let s = 0;
    for (; i > 0; i -= i & -i) {
      s += this.tree[i];
    }
    return s;
  }
}
''',
      'go': r'''
package main

type Fenwick struct {
	tree []int
	n    int
}

func NewFenwick(n int) *Fenwick {
	return &Fenwick{tree: make([]int, n+1), n: n}
}

func (f *Fenwick) Add(i, delta int) {
	for ; i <= f.n; i += i & -i {
		f.tree[i] += delta
	}
}

func (f *Fenwick) Sum(i int) int {
	s := 0
	for ; i > 0; i -= i & -i {
		s += f.tree[i]
	}
	return s
}
''',
      'php': r'''
<?php
class Fenwick {
    private array $tree;
    private int $n;
    public function __construct(int $n) {
        $this->n = $n;
        $this->tree = array_fill(0, $n + 1, 0);
    }
    public function add(int $i, int $delta): void {
        for (; $i <= $this->n; $i += $i & -$i) {
            $this->tree[$i] += $delta;
        }
    }
    public function sum(int $i): int {
        $s = 0;
        for (; $i > 0; $i -= $i & -$i) {
            $s += $this->tree[$i];
        }
        return $s;
    }
}
''',
      'typescript': r'''
class Fenwick {
  private tree: number[];
  private n: number;
  constructor(n: number) {
    this.n = n;
    this.tree = new Array(n + 1).fill(0);
  }
  add(i: number, delta: number): void {
    for (; i <= this.n; i += i & -i) {
      this.tree[i] += delta;
    }
  }
  sum(i: number): number {
    let s = 0;
    for (; i > 0; i -= i & -i) {
      s += this.tree[i];
    }
    return s;
  }
}
''',
      'ruby': r'''
class Fenwick
  def initialize(n)
    @n = n
    @tree = Array.new(n + 1, 0)
  end

  def add(i, delta)
    while i <= @n
      @tree[i] += delta
      i += i & -i
    end
  end

  def sum(i)
    s = 0
    while i > 0
      s += @tree[i]
      i -= i & -i
    end
    s
  end
end
''',
      'rust': r'''
pub struct Fenwick {
    tree: Vec<i64>,
    n: usize,
}

impl Fenwick {
    pub fn new(n: usize) -> Self {
        Fenwick { tree: vec![0; n + 1], n }
    }
    pub fn add(&mut self, mut i: usize, delta: i64) {
        while i <= self.n {
            self.tree[i] += delta;
            i += i & i.wrapping_neg();
        }
    }
    pub fn sum(&self, mut i: usize) -> i64 {
        let mut s = 0;
        while i > 0 {
            s += self.tree[i];
            i -= i & i.wrapping_neg();
        }
        s
    }
}
''',
      'kotlin': r'''
class Fenwick(private val n: Int) {
    private val tree = IntArray(n + 1)

    fun add(i: Int, delta: Int) {
        var idx = i
        while (idx <= n) {
            tree[idx] += delta
            idx += idx and -idx
        }
    }

    fun sum(i: Int): Int {
        var idx = i
        var s = 0
        while (idx > 0) {
            s += tree[idx]
            idx -= idx and -idx
        }
        return s
    }
}
''',
      'swift': r'''
class Fenwick {
    private var tree: [Int]
    private let n: Int

    init(_ n: Int) {
        self.n = n
        self.tree = Array(repeating: 0, count: n + 1)
    }

    func add(_ i: Int, _ delta: Int) {
        var idx = i
        while idx <= n {
            tree[idx] += delta
            idx += idx & -idx
        }
    }

    func sum(_ i: Int) -> Int {
        var idx = i
        var s = 0
        while idx > 0 {
            s += tree[idx]
            idx -= idx & -idx
        }
        return s
    }
}
''',
    },
  ),
  CodeTemplate(
    id: 'segment-tree',
    title: '线段树',
    english: 'Segment Tree',
    summary: '区间查询 + 单点更新，O(log n)',
    category: DemoCategory.structure,
    demoId: 'segment-tree',
    codes: <String, String>{
      'cpp': r'''
#include <vector>
using namespace std;

class SegTree {
    vector<int> tree;
    int n;
    void build(int node, int l, int r, const vector<int>& nums) {
        if (l == r) { tree[node] = nums[l]; return; }
        int mid = (l + r) / 2;
        build(node * 2, l, mid, nums);
        build(node * 2 + 1, mid + 1, r, nums);
        tree[node] = tree[node * 2] + tree[node * 2 + 1];
    }
    void upd(int node, int l, int r, int idx, int val) {
        if (l == r) { tree[node] = val; return; }
        int mid = (l + r) / 2;
        if (idx <= mid) upd(node * 2, l, mid, idx, val);
        else upd(node * 2 + 1, mid + 1, r, idx, val);
        tree[node] = tree[node * 2] + tree[node * 2 + 1];
    }
    int qry(int node, int l, int r, int ql, int qr) const {
        if (ql <= l && r <= qr) return tree[node];
        int mid = (l + r) / 2, res = 0;
        if (ql <= mid) res += qry(node * 2, l, mid, ql, qr);
        if (qr > mid) res += qry(node * 2 + 1, mid + 1, r, ql, qr);
        return res;
    }
public:
    SegTree(const vector<int>& nums) : n(nums.size()), tree(4 * nums.size(), 0) { build(1, 0, n - 1, nums); }
    void update(int idx, int val) { upd(1, 0, n - 1, idx, val); }
    int query(int ql, int qr) const { return qry(1, 0, n - 1, ql, qr); }
};
''',
      'python': r'''
class SegTree:
    def __init__(self, nums):
        self.n = len(nums)
        self.tree = [0] * (4 * self.n)
        self._build(1, 0, self.n - 1, nums)

    def _build(self, node, l, r, nums):
        if l == r:
            self.tree[node] = nums[l]
            return
        mid = (l + r) // 2
        self._build(node * 2, l, mid, nums)
        self._build(node * 2 + 1, mid + 1, r, nums)
        self.tree[node] = self.tree[node * 2] + self.tree[node * 2 + 1]

    def update(self, idx, val):
        self._upd(1, 0, self.n - 1, idx, val)

    def _upd(self, node, l, r, idx, val):
        if l == r:
            self.tree[node] = val
            return
        mid = (l + r) // 2
        if idx <= mid:
            self._upd(node * 2, l, mid, idx, val)
        else:
            self._upd(node * 2 + 1, mid + 1, r, idx, val)
        self.tree[node] = self.tree[node * 2] + self.tree[node * 2 + 1]

    def query(self, ql, qr):
        return self._qry(1, 0, self.n - 1, ql, qr)

    def _qry(self, node, l, r, ql, qr):
        if ql <= l and r <= qr:
            return self.tree[node]
        mid = (l + r) // 2
        res = 0
        if ql <= mid:
            res += self._qry(node * 2, l, mid, ql, qr)
        if qr > mid:
            res += self._qry(node * 2 + 1, mid + 1, r, ql, qr)
        return res
''',
      'java': r'''
class SegTree {
    private int[] tree;
    private int n;
    public SegTree(int[] nums) {
        n = nums.length;
        tree = new int[4 * n];
        build(1, 0, n - 1, nums);
    }
    private void build(int node, int l, int r, int[] nums) {
        if (l == r) { tree[node] = nums[l]; return; }
        int mid = (l + r) / 2;
        build(node * 2, l, mid, nums);
        build(node * 2 + 1, mid + 1, r, nums);
        tree[node] = tree[node * 2] + tree[node * 2 + 1];
    }
    public void update(int idx, int val) { upd(1, 0, n - 1, idx, val); }
    private void upd(int node, int l, int r, int idx, int val) {
        if (l == r) { tree[node] = val; return; }
        int mid = (l + r) / 2;
        if (idx <= mid) upd(node * 2, l, mid, idx, val);
        else upd(node * 2 + 1, mid + 1, r, idx, val);
        tree[node] = tree[node * 2] + tree[node * 2 + 1];
    }
    public int query(int ql, int qr) { return qry(1, 0, n - 1, ql, qr); }
    private int qry(int node, int l, int r, int ql, int qr) {
        if (ql <= l && r <= qr) return tree[node];
        int mid = (l + r) / 2, res = 0;
        if (ql <= mid) res += qry(node * 2, l, mid, ql, qr);
        if (qr > mid) res += qry(node * 2 + 1, mid + 1, r, ql, qr);
        return res;
    }
}
''',
      'javascript': r'''
class SegTree {
  constructor(nums) {
    this.n = nums.length;
    this.tree = new Array(4 * this.n).fill(0);
    this.build(1, 0, this.n - 1, nums);
  }
  build(node, l, r, nums) {
    if (l === r) { this.tree[node] = nums[l]; return; }
    const mid = (l + r) >> 1;
    this.build(node * 2, l, mid, nums);
    this.build(node * 2 + 1, mid + 1, r, nums);
    this.tree[node] = this.tree[node * 2] + this.tree[node * 2 + 1];
  }
  update(idx, val) { this.upd(1, 0, this.n - 1, idx, val); }
  upd(node, l, r, idx, val) {
    if (l === r) { this.tree[node] = val; return; }
    const mid = (l + r) >> 1;
    if (idx <= mid) this.upd(node * 2, l, mid, idx, val);
    else this.upd(node * 2 + 1, mid + 1, r, idx, val);
    this.tree[node] = this.tree[node * 2] + this.tree[node * 2 + 1];
  }
  query(ql, qr) { return this.qry(1, 0, this.n - 1, ql, qr); }
  qry(node, l, r, ql, qr) {
    if (ql <= l && r <= qr) return this.tree[node];
    const mid = (l + r) >> 1;
    let res = 0;
    if (ql <= mid) res += this.qry(node * 2, l, mid, ql, qr);
    if (qr > mid) res += this.qry(node * 2 + 1, mid + 1, r, ql, qr);
    return res;
  }
}
''',
      'go': r'''
package main

type SegTree struct {
	tree []int
	n    int
}

func NewSegTree(nums []int) *SegTree {
	n := len(nums)
	t := make([]int, 4*n)
	var build func(node, l, r int)
	build = func(node, l, r int) {
		if l == r {
			t[node] = nums[l]
			return
		}
		mid := (l + r) / 2
		build(node*2, l, mid)
		build(node*2+1, mid+1, r)
		t[node] = t[node*2] + t[node*2+1]
	}
	build(1, 0, n-1)
	return &SegTree{tree: t, n: n}
}

func (s *SegTree) Update(idx, val int) {
	var upd func(node, l, r int)
	upd = func(node, l, r int) {
		if l == r {
			s.tree[node] = val
			return
		}
		mid := (l + r) / 2
		if idx <= mid {
			upd(node*2, l, mid)
		} else {
			upd(node*2+1, mid+1, r)
		}
		s.tree[node] = s.tree[node*2] + s.tree[node*2+1]
	}
	upd(1, 0, s.n-1)
}

func (s *SegTree) Query(ql, qr int) int {
	var q func(node, l, r int) int
	q = func(node, l, r int) int {
		if ql <= l && r <= qr {
			return s.tree[node]
		}
		mid := (l + r) / 2
		res := 0
		if ql <= mid {
			res += q(node*2, l, mid)
		}
		if qr > mid {
			res += q(node*2+1, mid+1, r)
		}
		return res
	}
	return q(1, 0, s.n-1)
}
''',
      'php': r'''
<?php
class SegTree {
    private $tree;
    private $n;
    public function __construct($nums) {
        $this->n = count($nums);
        $this->tree = array_fill(0, 4 * $this->n, 0);
        $this->build(1, 0, $this->n - 1, $nums);
    }
    private function build($node, $l, $r, $nums) {
        if ($l == $r) { $this->tree[$node] = $nums[$l]; return; }
        $mid = intdiv($l + $r, 2);
        $this->build($node * 2, $l, $mid, $nums);
        $this->build($node * 2 + 1, $mid + 1, $r, $nums);
        $this->tree[$node] = $this->tree[$node * 2] + $this->tree[$node * 2 + 1];
    }
    public function update($idx, $val) { $this->upd(1, 0, $this->n - 1, $idx, $val); }
    private function upd($node, $l, $r, $idx, $val) {
        if ($l == $r) { $this->tree[$node] = $val; return; }
        $mid = intdiv($l + $r, 2);
        if ($idx <= $mid) $this->upd($node * 2, $l, $mid, $idx, $val);
        else $this->upd($node * 2 + 1, $mid + 1, $r, $idx, $val);
        $this->tree[$node] = $this->tree[$node * 2] + $this->tree[$node * 2 + 1];
    }
    public function query($ql, $qr) { return $this->qry(1, 0, $this->n - 1, $ql, $qr); }
    private function qry($node, $l, $r, $ql, $qr) {
        if ($ql <= $l && $r <= $qr) return $this->tree[$node];
        $mid = intdiv($l + $r, 2);
        $res = 0;
        if ($ql <= $mid) $res += $this->qry($node * 2, $l, $mid, $ql, $qr);
        if ($qr > $mid) $res += $this->qry($node * 2 + 1, $mid + 1, $r, $ql, $qr);
        return $res;
    }
}
''',
      'typescript': r'''
class SegTree {
  private tree: number[];
  private n: number;
  constructor(nums: number[]) {
    this.n = nums.length;
    this.tree = new Array(4 * this.n).fill(0);
    this.build(1, 0, this.n - 1, nums);
  }
  private build(node: number, l: number, r: number, nums: number[]): void {
    if (l === r) { this.tree[node] = nums[l]; return; }
    const mid = (l + r) >> 1;
    this.build(node * 2, l, mid, nums);
    this.build(node * 2 + 1, mid + 1, r, nums);
    this.tree[node] = this.tree[node * 2] + this.tree[node * 2 + 1];
  }
  update(idx: number, val: number): void { this.upd(1, 0, this.n - 1, idx, val); }
  private upd(node: number, l: number, r: number, idx: number, val: number): void {
    if (l === r) { this.tree[node] = val; return; }
    const mid = (l + r) >> 1;
    if (idx <= mid) this.upd(node * 2, l, mid, idx, val);
    else this.upd(node * 2 + 1, mid + 1, r, idx, val);
    this.tree[node] = this.tree[node * 2] + this.tree[node * 2 + 1];
  }
  query(ql: number, qr: number): number { return this.qry(1, 0, this.n - 1, ql, qr); }
  private qry(node: number, l: number, r: number, ql: number, qr: number): number {
    if (ql <= l && r <= qr) return this.tree[node];
    const mid = (l + r) >> 1;
    let res = 0;
    if (ql <= mid) res += this.qry(node * 2, l, mid, ql, qr);
    if (qr > mid) res += this.qry(node * 2 + 1, mid + 1, r, ql, qr);
    return res;
  }
}
''',
      'ruby': r'''
class SegTree
  def initialize(nums)
    @n = nums.length
    @tree = Array.new(4 * @n, 0)
    build(1, 0, @n - 1, nums)
  end
  def build(node, l, r, nums)
    if l == r
      @tree[node] = nums[l]
      return
    end
    mid = (l + r) / 2
    build(node * 2, l, mid, nums)
    build(node * 2 + 1, mid + 1, r, nums)
    @tree[node] = @tree[node * 2] + @tree[node * 2 + 1]
  end
  def update(idx, val)
    upd(1, 0, @n - 1, idx, val)
  end
  def upd(node, l, r, idx, val)
    if l == r
      @tree[node] = val
      return
    end
    mid = (l + r) / 2
    idx <= mid ? upd(node * 2, l, mid, idx, val) : upd(node * 2 + 1, mid + 1, r, idx, val)
    @tree[node] = @tree[node * 2] + @tree[node * 2 + 1]
  end
  def query(ql, qr)
    qry(1, 0, @n - 1, ql, qr)
  end
  def qry(node, l, r, ql, qr)
    return @tree[node] if ql <= l && r <= qr
    mid = (l + r) / 2
    res = 0
    res += qry(node * 2, l, mid, ql, qr) if ql <= mid
    res += qry(node * 2 + 1, mid + 1, r, ql, qr) if qr > mid
    res
  end
end
''',
      'rust': r'''
struct SegTree {
    tree: Vec<i64>,
    n: usize,
}

impl SegTree {
    fn new(nums: &[i64]) -> Self {
        let n = nums.len();
        let mut st = SegTree { tree: vec![0; 4 * n], n };
        st.build(1, 0, n - 1, nums);
        st
    }
    fn build(&mut self, node: usize, l: usize, r: usize, nums: &[i64]) {
        if l == r { self.tree[node] = nums[l]; return; }
        let mid = (l + r) / 2;
        self.build(node * 2, l, mid, nums);
        self.build(node * 2 + 1, mid + 1, r, nums);
        self.tree[node] = self.tree[node * 2] + self.tree[node * 2 + 1];
    }
    fn update(&mut self, idx: usize, val: i64) { self.upd(1, 0, self.n - 1, idx, val); }
    fn upd(&mut self, node: usize, l: usize, r: usize, idx: usize, val: i64) {
        if l == r { self.tree[node] = val; return; }
        let mid = (l + r) / 2;
        if idx <= mid { self.upd(node * 2, l, mid, idx, val); }
        else { self.upd(node * 2 + 1, mid + 1, r, idx, val); }
        self.tree[node] = self.tree[node * 2] + self.tree[node * 2 + 1];
    }
    fn query(&self, ql: usize, qr: usize) -> i64 { self.qry(1, 0, self.n - 1, ql, qr) }
    fn qry(&self, node: usize, l: usize, r: usize, ql: usize, qr: usize) -> i64 {
        if ql <= l && r <= qr { return self.tree[node]; }
        let mid = (l + r) / 2;
        let mut res = 0;
        if ql <= mid { res += self.qry(node * 2, l, mid, ql, qr); }
        if qr > mid { res += self.qry(node * 2 + 1, mid + 1, r, ql, qr); }
        res
    }
}
''',
      'kotlin': r'''
class SegTree(nums: IntArray) {
    private val n = nums.size
    private val tree = IntArray(4 * n)
    init { build(1, 0, n - 1, nums) }
    private fun build(node: Int, l: Int, r: Int, nums: IntArray) {
        if (l == r) { tree[node] = nums[l]; return }
        val mid = (l + r) / 2
        build(node * 2, l, mid, nums)
        build(node * 2 + 1, mid + 1, r, nums)
        tree[node] = tree[node * 2] + tree[node * 2 + 1]
    }
    fun update(idx: Int, value: Int) = upd(1, 0, n - 1, idx, value)
    private fun upd(node: Int, l: Int, r: Int, idx: Int, value: Int) {
        if (l == r) { tree[node] = value; return }
        val mid = (l + r) / 2
        if (idx <= mid) upd(node * 2, l, mid, idx, value) else upd(node * 2 + 1, mid + 1, r, idx, value)
        tree[node] = tree[node * 2] + tree[node * 2 + 1]
    }
    fun query(ql: Int, qr: Int): Int = qry(1, 0, n - 1, ql, qr)
    private fun qry(node: Int, l: Int, r: Int, ql: Int, qr: Int): Int {
        if (ql <= l && r <= qr) return tree[node]
        val mid = (l + r) / 2
        var res = 0
        if (ql <= mid) res += qry(node * 2, l, mid, ql, qr)
        if (qr > mid) res += qry(node * 2 + 1, mid + 1, r, ql, qr)
        return res
    }
}
''',
      'swift': r'''
class SegTree {
    private var tree: [Int]
    private let n: Int
    init(_ nums: [Int]) {
        n = nums.count
        tree = Array(repeating: 0, count: 4 * n)
        build(1, 0, n - 1, nums)
    }
    private func build(_ node: Int, _ l: Int, _ r: Int, _ nums: [Int]) {
        if l == r { tree[node] = nums[l]; return }
        let mid = (l + r) / 2
        build(node * 2, l, mid, nums)
        build(node * 2 + 1, mid + 1, r, nums)
        tree[node] = tree[node * 2] + tree[node * 2 + 1]
    }
    func update(_ idx: Int, _ val: Int) { upd(1, 0, n - 1, idx, val) }
    private func upd(_ node: Int, _ l: Int, _ r: Int, _ idx: Int, _ val: Int) {
        if l == r { tree[node] = val; return }
        let mid = (l + r) / 2
        if idx <= mid { upd(node * 2, l, mid, idx, val) } else { upd(node * 2 + 1, mid + 1, r, idx, val) }
        tree[node] = tree[node * 2] + tree[node * 2 + 1]
    }
    func query(_ ql: Int, _ qr: Int) -> Int { qry(1, 0, n - 1, ql, qr) }
    private func qry(_ node: Int, _ l: Int, _ r: Int, _ ql: Int, _ qr: Int) -> Int {
        if ql <= l && r <= qr { return tree[node] }
        let mid = (l + r) / 2
        var res = 0
        if ql <= mid { res += qry(node * 2, l, mid, ql, qr) }
        if qr > mid { res += qry(node * 2 + 1, mid + 1, r, ql, qr) }
        return res
    }
}
''',
    },
  ),
  CodeTemplate(
    id: 'avl-tree',
    title: 'AVL 树',
    english: 'AVL Tree',
    summary: '自平衡二叉搜索树，四种旋转',
    category: DemoCategory.structure,
    demoId: 'avl-tree',
    codes: <String, String>{
      'cpp': r'''
#include <algorithm>
struct Node {
    int key, height;
    Node *left, *right;
    Node(int k) : key(k), height(1), left(nullptr), right(nullptr) {}
};
int h(Node* n) { return n ? n->height : 0; }
void update(Node* n) { n->height = std::max(h(n->left), h(n->right)) + 1; }
int balance(Node* n) { return h(n->left) - h(n->right); }
Node* rotateRight(Node* y) {
    Node* x = y->left;
    y->left = x->right;
    x->right = y;
    update(y); update(x);
    return x;
}
Node* rotateLeft(Node* x) {
    Node* y = x->right;
    x->right = y->left;
    y->left = x;
    update(x); update(y);
    return y;
}
Node* insert(Node* n, int key) {
    if (!n) return new Node(key);
    if (key < n->key) n->left = insert(n->left, key);
    else if (key > n->key) n->right = insert(n->right, key);
    else return n;
    update(n);
    int b = balance(n);
    if (b > 1 && key < n->left->key) return rotateRight(n);
    if (b < -1 && key > n->right->key) return rotateLeft(n);
    if (b > 1 && key > n->left->key) { n->left = rotateLeft(n->left); return rotateRight(n); }
    if (b < -1 && key < n->right->key) { n->right = rotateRight(n->right); return rotateLeft(n); }
    return n;
}
''',
      'python': r'''
class Node:
    def __init__(self, key):
        self.key = key
        self.height = 1
        self.left = None
        self.right = None

def h(n):
    return n.height if n else 0

def update(n):
    n.height = max(h(n.left), h(n.right)) + 1

def balance(n):
    return h(n.left) - h(n.right)

def rotate_right(y):
    x = y.left
    y.left = x.right
    x.right = y
    update(y)
    update(x)
    return x

def rotate_left(x):
    y = x.right
    x.right = y.left
    y.left = x
    update(x)
    update(y)
    return y

def insert(n, key):
    if n is None:
        return Node(key)
    if key < n.key:
        n.left = insert(n.left, key)
    elif key > n.key:
        n.right = insert(n.right, key)
    else:
        return n
    update(n)
    b = balance(n)
    if b > 1 and key < n.left.key:
        return rotate_right(n)
    if b < -1 and key > n.right.key:
        return rotate_left(n)
    if b > 1 and key > n.left.key:
        n.left = rotate_left(n.left)
        return rotate_right(n)
    if b < -1 and key < n.right.key:
        n.right = rotate_right(n.right)
        return rotate_left(n)
    return n
''',
      'java': r'''
class Node {
    int key, height;
    Node left, right;
    Node(int key) { this.key = key; this.height = 1; }
}
class AVL {
    static int h(Node n) { return n == null ? 0 : n.height; }
    static void update(Node n) { n.height = Math.max(h(n.left), h(n.right)) + 1; }
    static int balance(Node n) { return h(n.left) - h(n.right); }
    static Node rotateRight(Node y) {
        Node x = y.left;
        y.left = x.right;
        x.right = y;
        update(y); update(x);
        return x;
    }
    static Node rotateLeft(Node x) {
        Node y = x.right;
        x.right = y.left;
        y.left = x;
        update(x); update(y);
        return y;
    }
    static Node insert(Node n, int key) {
        if (n == null) return new Node(key);
        if (key < n.key) n.left = insert(n.left, key);
        else if (key > n.key) n.right = insert(n.right, key);
        else return n;
        update(n);
        int b = balance(n);
        if (b > 1 && key < n.left.key) return rotateRight(n);
        if (b < -1 && key > n.right.key) return rotateLeft(n);
        if (b > 1 && key > n.left.key) { n.left = rotateLeft(n.left); return rotateRight(n); }
        if (b < -1 && key < n.right.key) { n.right = rotateRight(n.right); return rotateLeft(n); }
        return n;
    }
}
''',
      'javascript': r'''
class Node {
  constructor(key) { this.key = key; this.height = 1; this.left = null; this.right = null; }
}
const h = n => (n ? n.height : 0);
const update = n => { n.height = Math.max(h(n.left), h(n.right)) + 1; };
const balance = n => h(n.left) - h(n.right);
function rotateRight(y) {
  const x = y.left; y.left = x.right; x.right = y;
  update(y); update(x); return x;
}
function rotateLeft(x) {
  const y = x.right; x.right = y.left; y.left = x;
  update(x); update(y); return y;
}
function insert(n, key) {
  if (!n) return new Node(key);
  if (key < n.key) n.left = insert(n.left, key);
  else if (key > n.key) n.right = insert(n.right, key);
  else return n;
  update(n);
  const b = balance(n);
  if (b > 1 && key < n.left.key) return rotateRight(n);
  if (b < -1 && key > n.right.key) return rotateLeft(n);
  if (b > 1 && key > n.left.key) { n.left = rotateLeft(n.left); return rotateRight(n); }
  if (b < -1 && key < n.right.key) { n.right = rotateRight(n.right); return rotateLeft(n); }
  return n;
}
''',
      'go': r'''
package main

type Node struct {
	Key, Height int
	Left, Right *Node
}

func h(n *Node) int {
	if n == nil {
		return 0
	}
	return n.Height
}

func update(n *Node) {
	lh, rh := h(n.Left), h(n.Right)
	if lh > rh {
		n.Height = lh + 1
	} else {
		n.Height = rh + 1
	}
}

func balance(n *Node) int { return h(n.Left) - h(n.Right) }

func rotateRight(y *Node) *Node {
	x := y.Left
	y.Left = x.Right
	x.Right = y
	update(y)
	update(x)
	return x
}

func rotateLeft(x *Node) *Node {
	y := x.Right
	x.Right = y.Left
	y.Left = x
	update(x)
	update(y)
	return y
}

func insert(n *Node, key int) *Node {
	if n == nil {
		return &Node{Key: key, Height: 1}
	}
	if key < n.Key {
		n.Left = insert(n.Left, key)
	} else if key > n.Key {
		n.Right = insert(n.Right, key)
	} else {
		return n
	}
	update(n)
	b := balance(n)
	if b > 1 && key < n.Left.Key {
		return rotateRight(n)
	}
	if b < -1 && key > n.Right.Key {
		return rotateLeft(n)
	}
	if b > 1 && key > n.Left.Key {
		n.Left = rotateLeft(n.Left)
		return rotateRight(n)
	}
	if b < -1 && key < n.Right.Key {
		n.Right = rotateRight(n.Right)
		return rotateLeft(n)
	}
	return n
}
''',
      'php': r'''
<?php
class Node {
    public $key; public $height; public $left; public $right;
    public function __construct($key) {
        $this->key = $key; $this->height = 1; $this->left = null; $this->right = null;
    }
}
function h($n) { return $n ? $n->height : 0; }
function update($n) { $n->height = max(h($n->left), h($n->right)) + 1; }
function balance($n) { return h($n->left) - h($n->right); }
function rotateRight($y) {
    $x = $y->left; $y->left = $x->right; $x->right = $y;
    update($y); update($x); return $x;
}
function rotateLeft($x) {
    $y = $x->right; $x->right = $y->left; $y->left = $x;
    update($x); update($y); return $y;
}
function insert($n, $key) {
    if (!$n) return new Node($key);
    if ($key < $n->key) $n->left = insert($n->left, $key);
    elseif ($key > $n->key) $n->right = insert($n->right, $key);
    else return $n;
    update($n);
    $b = balance($n);
    if ($b > 1 && $key < $n->left->key) return rotateRight($n);
    if ($b < -1 && $key > $n->right->key) return rotateLeft($n);
    if ($b > 1 && $key > $n->left->key) { $n->left = rotateLeft($n->left); return rotateRight($n); }
    if ($b < -1 && $key < $n->right->key) { $n->right = rotateRight($n->right); return rotateLeft($n); }
    return $n;
}
''',
      'typescript': r'''
class Node {
  key: number; height: number; left: Node | null; right: Node | null;
  constructor(key: number) { this.key = key; this.height = 1; this.left = null; this.right = null; }
}
const h = (n: Node | null): number => (n ? n.height : 0);
const update = (n: Node): void => { n.height = Math.max(h(n.left), h(n.right)) + 1; };
const balance = (n: Node): number => h(n.left) - h(n.right);
function rotateRight(y: Node): Node {
  const x = y.left as Node; y.left = x.right; x.right = y;
  update(y); update(x); return x;
}
function rotateLeft(x: Node): Node {
  const y = x.right as Node; x.right = y.left; y.left = x;
  update(x); update(y); return y;
}
function insert(n: Node | null, key: number): Node {
  if (!n) return new Node(key);
  if (key < n.key) n.left = insert(n.left, key);
  else if (key > n.key) n.right = insert(n.right, key);
  else return n;
  update(n);
  const b = balance(n);
  if (b > 1 && key < (n.left as Node).key) return rotateRight(n);
  if (b < -1 && key > (n.right as Node).key) return rotateLeft(n);
  if (b > 1 && key > (n.left as Node).key) { n.left = rotateLeft(n.left as Node); return rotateRight(n); }
  if (b < -1 && key < (n.right as Node).key) { n.right = rotateRight(n.right as Node); return rotateLeft(n); }
  return n;
}
''',
      'ruby': r'''
class Node
  attr_accessor :key, :height, :left, :right
  def initialize(key)
    @key = key; @height = 1; @left = nil; @right = nil
  end
end
def h(n); n ? n.height : 0; end
def update(n); n.height = [h(n.left), h(n.right)].max + 1; end
def balance(n); h(n.left) - h(n.right); end
def rotate_right(y)
  x = y.left; y.left = x.right; x.right = y
  update(y); update(x); x
end
def rotate_left(x)
  y = x.right; x.right = y.left; y.left = x
  update(x); update(y); y
end
def insert(n, key)
  return Node.new(key) if n.nil?
  if key < n.key then n.left = insert(n.left, key)
  elsif key > n.key then n.right = insert(n.right, key)
  else return n
  end
  update(n)
  b = balance(n)
  return rotate_right(n) if b > 1 && key < n.left.key
  return rotate_left(n) if b < -1 && key > n.right.key
  if b > 1 && key > n.left.key
    n.left = rotate_left(n.left); return rotate_right(n)
  end
  if b < -1 && key < n.right.key
    n.right = rotate_right(n.right); return rotate_left(n)
  end
  n
end
''',
      'rust': r'''
struct Node {
    key: i32,
    height: i32,
    left: Option<Box<Node>>,
    right: Option<Box<Node>>,
}
fn h(n: &Option<Box<Node>>) -> i32 { n.as_ref().map_or(0, |x| x.height) }
fn update(n: &mut Node) { n.height = h(&n.left).max(h(&n.right)) + 1; }
fn balance(n: &Node) -> i32 { h(&n.left) - h(&n.right) }
fn rotate_right(mut y: Box<Node>) -> Box<Node> {
    let mut x = y.left.take().unwrap();
    y.left = x.right.take();
    update(&mut y);
    x.right = Some(y);
    update(&mut x);
    x
}
fn rotate_left(mut x: Box<Node>) -> Box<Node> {
    let mut y = x.right.take().unwrap();
    x.right = y.left.take();
    update(&mut x);
    y.left = Some(x);
    update(&mut y);
    y
}
fn insert(n: Option<Box<Node>>, key: i32) -> Box<Node> {
    let mut node = match n {
        None => return Box::new(Node { key, height: 1, left: None, right: None }),
        Some(mut x) => {
            if key < x.key { x.left = Some(insert(x.left.take(), key)); }
            else if key > x.key { x.right = Some(insert(x.right.take(), key)); }
            else { return x; }
            update(&mut x);
            x
        }
    };
    let b = balance(&node);
    if b > 1 && key < node.left.as_ref().unwrap().key { return rotate_right(node); }
    if b < -1 && key > node.right.as_ref().unwrap().key { return rotate_left(node); }
    if b > 1 && key > node.left.as_ref().unwrap().key {
        let l = node.left.take().unwrap();
        node.left = Some(rotate_left(l));
        return rotate_right(node);
    }
    if b < -1 && key < node.right.as_ref().unwrap().key {
        let r = node.right.take().unwrap();
        node.right = Some(rotate_right(r));
        return rotate_left(node);
    }
    node
}
''',
      'kotlin': r'''
class Node(val key: Int) {
    var height = 1
    var left: Node? = null
    var right: Node? = null
}
fun h(n: Node?): Int = n?.height ?: 0
fun update(n: Node) { n.height = maxOf(h(n.left), h(n.right)) + 1 }
fun balance(n: Node): Int = h(n.left) - h(n.right)
fun rotateRight(y: Node): Node {
    val x = y.left!!
    y.left = x.right
    x.right = y
    update(y); update(x)
    return x
}
fun rotateLeft(x: Node): Node {
    val y = x.right!!
    x.right = y.left
    y.left = x
    update(x); update(y)
    return y
}
fun insert(n: Node?, key: Int): Node {
    if (n == null) return Node(key)
    if (key < n.key) n.left = insert(n.left, key)
    else if (key > n.key) n.right = insert(n.right, key)
    else return n
    update(n)
    val b = balance(n)
    if (b > 1 && key < n.left!!.key) return rotateRight(n)
    if (b < -1 && key > n.right!!.key) return rotateLeft(n)
    if (b > 1 && key > n.left!!.key) { n.left = rotateLeft(n.left!!); return rotateRight(n) }
    if (b < -1 && key < n.right!!.key) { n.right = rotateRight(n.right!!); return rotateLeft(n) }
    return n
}
''',
      'swift': r'''
class Node {
    let key: Int
    var height = 1
    var left: Node?
    var right: Node?
    init(_ key: Int) { self.key = key }
}
func h(_ n: Node?) -> Int { return n?.height ?? 0 }
func update(_ n: Node) { n.height = max(h(n.left), h(n.right)) + 1 }
func balance(_ n: Node) -> Int { return h(n.left) - h(n.right) }
func rotateRight(_ y: Node) -> Node {
    let x = y.left!
    y.left = x.right
    x.right = y
    update(y); update(x)
    return x
}
func rotateLeft(_ x: Node) -> Node {
    let y = x.right!
    x.right = y.left
    y.left = x
    update(x); update(y)
    return y
}
func insert(_ n: Node?, _ key: Int) -> Node {
    guard let node = n else { return Node(key) }
    if key < node.key { node.left = insert(node.left, key) }
    else if key > node.key { node.right = insert(node.right, key) }
    else { return node }
    update(node)
    let b = balance(node)
    if b > 1 && key < node.left!.key { return rotateRight(node) }
    if b < -1 && key > node.right!.key { return rotateLeft(node) }
    if b > 1 && key > node.left!.key { node.left = rotateLeft(node.left!); return rotateRight(node) }
    if b < -1 && key < node.right!.key { node.right = rotateRight(node.right!); return rotateLeft(node) }
    return node
}
''',
    },
  ),
  CodeTemplate(
    id: 'bitmask',
    title: '位掩码',
    english: 'Bitmask',
    summary: '位运算、lowbit 与 popcount',
    category: DemoCategory.dp,
    demoId: 'bitmask',
    codes: <String, String>{
      'cpp': r'''
#include <vector>
using namespace std;

int setBit(int mask, int i) { return mask | (1 << i); }
int clearBit(int mask, int i) { return mask & ~(1 << i); }
int toggleBit(int mask, int i) { return mask ^ (1 << i); }
bool hasBit(int mask, int i) { return (mask & (1 << i)) != 0; }
int lowbit(int mask) { return mask & -mask; }
int popcount(int mask) {
    int c = 0;
    while (mask != 0) {
        mask &= mask - 1;
        c++;
    }
    return c;
}
vector<int> enumerateSubsets(int mask) {
    vector<int> res;
    int sub = mask;
    while (true) {
        res.push_back(sub);
        if (sub == 0) break;
        sub = (sub - 1) & mask;
    }
    return res;
}
''',
      'python': r'''
def set_bit(mask, i):
    return mask | (1 << i)

def clear_bit(mask, i):
    return mask & ~(1 << i)

def toggle_bit(mask, i):
    return mask ^ (1 << i)

def has_bit(mask, i):
    return (mask & (1 << i)) != 0

def lowbit(mask):
    return mask & -mask

def popcount(mask):
    c = 0
    while mask:
        mask &= mask - 1
        c += 1
    return c

def enumerate_subsets(mask):
    res = []
    sub = mask
    while True:
        res.append(sub)
        if sub == 0:
            break
        sub = (sub - 1) & mask
    return res
''',
      'java': r'''
public class Bitmask {
    public static int setBit(int mask, int i) { return mask | (1 << i); }
    public static int clearBit(int mask, int i) { return mask & ~(1 << i); }
    public static int toggleBit(int mask, int i) { return mask ^ (1 << i); }
    public static boolean hasBit(int mask, int i) { return (mask & (1 << i)) != 0; }
    public static int lowbit(int mask) { return mask & -mask; }
    public static int popcount(int mask) {
        int c = 0;
        while (mask != 0) {
            mask &= mask - 1;
            c++;
        }
        return c;
    }
    public static int[] enumerateSubsets(int mask) {
        int[] tmp = new int[1 << Integer.bitCount(mask)];
        int n = 0;
        int sub = mask;
        while (true) {
            tmp[n++] = sub;
            if (sub == 0) break;
            sub = (sub - 1) & mask;
        }
        int[] res = new int[n];
        System.arraycopy(tmp, 0, res, 0, n);
        return res;
    }
}
''',
      'javascript': r'''
function setBit(mask, i) { return mask | (1 << i); }
function clearBit(mask, i) { return mask & ~(1 << i); }
function toggleBit(mask, i) { return mask ^ (1 << i); }
function hasBit(mask, i) { return (mask & (1 << i)) !== 0; }
function lowbit(mask) { return mask & -mask; }
function popcount(mask) {
  let c = 0;
  while (mask !== 0) {
    mask &= mask - 1;
    c++;
  }
  return c;
}
function enumerateSubsets(mask) {
  const res = [];
  let sub = mask;
  while (true) {
    res.push(sub);
    if (sub === 0) break;
    sub = (sub - 1) & mask;
  }
  return res;
}
''',
      'go': r'''
package main

func setBit(mask, i int) int { return mask | (1 << i) }
func clearBit(mask, i int) int { return mask &^ (1 << i) }
func toggleBit(mask, i int) int { return mask ^ (1 << i) }
func hasBit(mask, i int) bool { return mask&(1<<i) != 0 }
func lowbit(mask int) int { return mask & -mask }
func popcount(mask int) int {
	c := 0
	for mask != 0 {
		mask &= mask - 1
		c++
	}
	return c
}
func enumerateSubsets(mask int) []int {
	res := []int{}
	for sub := mask; ; sub = (sub - 1) & mask {
		res = append(res, sub)
		if sub == 0 {
			break
		}
	}
	return res
}
''',
      'php': r'''
<?php
function setBit($mask, $i) { return $mask | (1 << $i); }
function clearBit($mask, $i) { return $mask & ~(1 << $i); }
function toggleBit($mask, $i) { return $mask ^ (1 << $i); }
function hasBit($mask, $i) { return ($mask & (1 << $i)) !== 0; }
function lowbit($mask) { return $mask & -$mask; }
function popcount($mask) {
    $c = 0;
    while ($mask !== 0) {
        $mask &= $mask - 1;
        $c++;
    }
    return $c;
}
function enumerateSubsets($mask) {
    $res = [];
    $sub = $mask;
    while (true) {
        $res[] = $sub;
        if ($sub === 0) break;
        $sub = ($sub - 1) & $mask;
    }
    return $res;
}
''',
      'typescript': r'''
function setBit(mask: number, i: number): number { return mask | (1 << i); }
function clearBit(mask: number, i: number): number { return mask & ~(1 << i); }
function toggleBit(mask: number, i: number): number { return mask ^ (1 << i); }
function hasBit(mask: number, i: number): boolean { return (mask & (1 << i)) !== 0; }
function lowbit(mask: number): number { return mask & -mask; }
function popcount(mask: number): number {
  let c = 0;
  while (mask !== 0) {
    mask &= mask - 1;
    c++;
  }
  return c;
}
function enumerateSubsets(mask: number): number[] {
  const res: number[] = [];
  let sub = mask;
  while (true) {
    res.push(sub);
    if (sub === 0) break;
    sub = (sub - 1) & mask;
  }
  return res;
}
''',
      'ruby': r'''
def set_bit(mask, i)
  mask | (1 << i)
end

def clear_bit(mask, i)
  mask & ~(1 << i)
end

def toggle_bit(mask, i)
  mask ^ (1 << i)
end

def has_bit?(mask, i)
  (mask & (1 << i)) != 0
end

def lowbit(mask)
  mask & -mask
end

def popcount(mask)
  c = 0
  while mask != 0
    mask &= mask - 1
    c += 1
  end
  c
end

def enumerate_subsets(mask)
  res = []
  sub = mask
  loop do
    res << sub
    break if sub == 0
    sub = (sub - 1) & mask
  end
  res
end
''',
      'rust': r'''
fn set_bit(mask: u32, i: u32) -> u32 { mask | (1 << i) }
fn clear_bit(mask: u32, i: u32) -> u32 { mask & !(1 << i) }
fn toggle_bit(mask: u32, i: u32) -> u32 { mask ^ (1 << i) }
fn has_bit(mask: u32, i: u32) -> bool { mask & (1 << i) != 0 }
fn lowbit(mask: u32) -> u32 { mask & mask.wrapping_neg() }
fn popcount(mask: u32) -> u32 {
    let mut m = mask;
    let mut c = 0;
    while m != 0 {
        m &= m - 1;
        c += 1;
    }
    c
}
fn enumerate_subsets(mask: u32) -> Vec<u32> {
    let mut res = Vec::new();
    let mut sub = mask;
    loop {
        res.push(sub);
        if sub == 0 { break; }
        sub = (sub - 1) & mask;
    }
    res
}
''',
      'kotlin': r'''
fun setBit(mask: Int, i: Int): Int = mask or (1 shl i)
fun clearBit(mask: Int, i: Int): Int = mask and (1 shl i).inv()
fun toggleBit(mask: Int, i: Int): Int = mask xor (1 shl i)
fun hasBit(mask: Int, i: Int): Boolean = (mask and (1 shl i)) != 0
fun lowbit(mask: Int): Int = mask and -mask
fun popcount(mask: Int): Int {
    var m = mask
    var c = 0
    while (m != 0) {
        m = m and (m - 1)
        c++
    }
    return c
}
fun enumerateSubsets(mask: Int): List<Int> {
    val res = mutableListOf<Int>()
    var sub = mask
    while (true) {
        res.add(sub)
        if (sub == 0) break
        sub = (sub - 1) and mask
    }
    return res
}
''',
      'swift': r'''
func setBit(_ mask: Int, _ i: Int) -> Int { return mask | (1 << i) }
func clearBit(_ mask: Int, _ i: Int) -> Int { return mask & ~(1 << i) }
func toggleBit(_ mask: Int, _ i: Int) -> Int { return mask ^ (1 << i) }
func hasBit(_ mask: Int, _ i: Int) -> Bool { return (mask & (1 << i)) != 0 }
func lowbit(_ mask: Int) -> Int { return mask & -mask }
func popcount(_ mask: Int) -> Int {
    var m = mask
    var c = 0
    while m != 0 {
        m &= m - 1
        c += 1
    }
    return c
}
func enumerateSubsets(_ mask: Int) -> [Int] {
    var res: [Int] = []
    var sub = mask
    while true {
        res.append(sub)
        if sub == 0 { break }
        sub = (sub - 1) & mask
    }
    return res
}
''',
    },
  ),
  CodeTemplate(
    id: 'astar',
    title: 'A* 寻路可视化',
    english: 'A* Search',
    summary: 'f = g + h，曼哈顿启发式加速寻路',
    category: DemoCategory.graph,
    demoId: 'astar',
    codes: <String, String>{
      'cpp': r'''
#include <vector>
#include <queue>
#include <tuple>
#include <cstdlib>
using namespace std;

vector<pair<int,int>> astar(const vector<vector<int>>& grid, int sr, int sc, int tr, int tc) {
    int rows = grid.size(), cols = grid[0].size();
    vector<vector<int>> dist(rows, vector<int>(cols, 1e9));
    vector<vector<pair<int,int>>> prev(rows, vector<pair<int,int>>(cols, {-1, -1}));
    dist[sr][sc] = 0;
    using T = tuple<int,int,int,int>;
    priority_queue<T, vector<T>, greater<T>> open;
    open.push({abs(sr - tr) + abs(sc - tc), sr, sc, 0});
    int dr[4] = {-1, 1, 0, 0}, dc[4] = {0, 0, -1, 1};
    while (!open.empty()) {
        auto [f, r, c, g] = open.top(); open.pop();
        if (r == tr && c == tc) break;
        if (g > dist[r][c]) continue;
        for (int k = 0; k < 4; k++) {
            int nr = r + dr[k], nc = c + dc[k];
            if (nr < 0 || nr >= rows || nc < 0 || nc >= cols || grid[nr][nc] == 1) continue;
            int ng = g + 1;
            if (ng < dist[nr][nc]) {
                dist[nr][nc] = ng;
                prev[nr][nc] = {r, c};
                open.push({ng + abs(nr - tr) + abs(nc - tc), nr, nc, ng});
            }
        }
    }
    vector<pair<int,int>> path;
    if (dist[tr][tc] == (int)1e9) return path;
    int r = tr, c = tc;
    while (true) {
        path.insert(path.begin(), {r, c});
        if (r == sr && c == sc) break;
        auto p = prev[r][c];
        r = p.first; c = p.second;
    }
    return path;
}
''',
      'python': r'''
import heapq

def astar(grid, sr, sc, tr, tc):
    rows, cols = len(grid), len(grid[0])
    dist = [[float('inf')] * cols for _ in range(rows)]
    prev = [[None] * cols for _ in range(rows)]
    dist[sr][sc] = 0
    open_heap = [(abs(sr - tr) + abs(sc - tc), sr, sc, 0)]
    dr, dc = (-1, 1, 0, 0), (0, 0, -1, 1)
    while open_heap:
        f, r, c, g = heapq.heappop(open_heap)
        if r == tr and c == tc:
            break
        if g > dist[r][c]:
            continue
        for k in range(4):
            nr, nc = r + dr[k], c + dc[k]
            if nr < 0 or nr >= rows or nc < 0 or nc >= cols or grid[nr][nc] == 1:
                continue
            ng = g + 1
            if ng < dist[nr][nc]:
                dist[nr][nc] = ng
                prev[nr][nc] = (r, c)
                heapq.heappush(open_heap, (ng + abs(nr - tr) + abs(nc - tc), nr, nc, ng))
    path = []
    if dist[tr][tc] == float('inf'):
        return path
    r, c = tr, tc
    while True:
        path.append((r, c))
        if r == sr and c == sc:
            break
        r, c = prev[r][c]
    path.reverse()
    return path
''',
      'java': r'''
import java.util.*;

public class AStar {
    public static List<int[]> astar(int[][] grid, int sr, int sc, int tr, int tc) {
        int rows = grid.length, cols = grid[0].length;
        int[][] dist = new int[rows][cols];
        int[][] prev = new int[rows][cols];
        for (int i = 0; i < rows; i++) {
            Arrays.fill(dist[i], Integer.MAX_VALUE);
            Arrays.fill(prev[i], -1);
        }
        dist[sr][sc] = 0;
        PriorityQueue<int[]> open = new PriorityQueue<>(Comparator.comparingInt(a -> a[3]));
        open.add(new int[]{sr, sc, 0, Math.abs(sr - tr) + Math.abs(sc - tc)});
        int[] dr = {-1, 1, 0, 0}, dc = {0, 0, -1, 1};
        while (!open.isEmpty()) {
            int[] cur = open.poll();
            int r = cur[0], c = cur[1], g = cur[2];
            if (r == tr && c == tc) break;
            if (g > dist[r][c]) continue;
            for (int k = 0; k < 4; k++) {
                int nr = r + dr[k], nc = c + dc[k];
                if (nr < 0 || nr >= rows || nc < 0 || nc >= cols || grid[nr][nc] == 1) continue;
                int ng = g + 1;
                if (ng < dist[nr][nc]) {
                    dist[nr][nc] = ng;
                    prev[nr][nc] = r * cols + c;
                    open.add(new int[]{nr, nc, ng, ng + Math.abs(nr - tr) + Math.abs(nc - tc)});
                }
            }
        }
        List<int[]> path = new ArrayList<>();
        if (dist[tr][tc] == Integer.MAX_VALUE) return path;
        int r = tr, c = tc;
        while (true) {
            path.add(new int[]{r, c});
            if (r == sr && c == sc) break;
            int p = prev[r][c];
            r = p / cols; c = p % cols;
        }
        Collections.reverse(path);
        return path;
    }
}
''',
      'javascript': r'''
function astar(grid, sr, sc, tr, tc) {
  const rows = grid.length, cols = grid[0].length;
  const dist = Array.from({ length: rows }, () => new Array(cols).fill(Infinity));
  const prev = Array.from({ length: rows }, () => new Array(cols).fill(null));
  dist[sr][sc] = 0;
  const open = [{ r: sr, c: sc, g: 0, f: Math.abs(sr - tr) + Math.abs(sc - tc) }];
  const dr = [-1, 1, 0, 0], dc = [0, 0, -1, 1];
  while (open.length) {
    let bi = 0;
    for (let i = 1; i < open.length; i++) if (open[i].f < open[bi].f) bi = i;
    const cur = open.splice(bi, 1)[0];
    if (cur.r === tr && cur.c === tc) break;
    if (cur.g > dist[cur.r][cur.c]) continue;
    for (let k = 0; k < 4; k++) {
      const nr = cur.r + dr[k], nc = cur.c + dc[k];
      if (nr < 0 || nr >= rows || nc < 0 || nc >= cols || grid[nr][nc] === 1) continue;
      const ng = cur.g + 1;
      if (ng < dist[nr][nc]) {
        dist[nr][nc] = ng;
        prev[nr][nc] = [cur.r, cur.c];
        open.push({ r: nr, c: nc, g: ng, f: ng + Math.abs(nr - tr) + Math.abs(nc - tc) });
      }
    }
  }
  const path = [];
  if (dist[tr][tc] === Infinity) return path;
  let r = tr, c = tc;
  while (true) {
    path.unshift([r, c]);
    if (r === sr && c === sc) break;
    [r, c] = prev[r][c];
  }
  return path;
}
''',
      'go': r'''
package main

import "container/heap"

type node struct{ r, c, g, f int }
type pq []node

func (p pq) Len() int { return len(p) }
func (p pq) Less(i, j int) bool { return p[i].f < p[j].f }
func (p pq) Swap(i, j int) { p[i], p[j] = p[j], p[i] }
func (p *pq) Push(x interface{}) { *p = append(*p, x.(node)) }
func (p *pq) Pop() interface{} { old := *p; n := len(old); x := old[n-1]; *p = old[:n-1]; return x }

func abs(x int) int { if x < 0 { return -x }; return x }

func astar(grid [][]int, sr, sc, tr, tc int) []node {
	rows, cols := len(grid), len(grid[0])
	dist := make([][]int, rows)
	for i := range dist { dist[i] = make([]int, cols); for j := range dist[i] { dist[i][j] = 1 << 30 } }
	prev := make([][]node, rows)
	for i := range prev { prev[i] = make([]node, cols) }
	dist[sr][sc] = 0
	h := &pq{{sr, sc, 0, abs(sr-tr) + abs(sc-tc)}}
	heap.Init(h)
	dr := []int{-1, 1, 0, 0}
	dc := []int{0, 0, -1, 1}
	for h.Len() > 0 {
		cur := heap.Pop(h).(node)
		if cur.r == tr && cur.c == tc { break }
		if cur.g > dist[cur.r][cur.c] { continue }
		for k := 0; k < 4; k++ {
			nr, nc := cur.r+dr[k], cur.c+dc[k]
			if nr < 0 || nr >= rows || nc < 0 || nc >= cols || grid[nr][nc] == 1 { continue }
			ng := cur.g + 1
			if ng < dist[nr][nc] {
				dist[nr][nc] = ng
				prev[nr][nc] = cur
				heap.Push(h, node{nr, nc, ng, ng + abs(nr-tr) + abs(nc-tc)})
			}
		}
	}
	path := []node{}
	if dist[tr][tc] == 1<<30 { return path }
	for r, c := tr, tc; ; {
		path = append([]node{{r, c, 0, 0}}, path...)
		if r == sr && c == sc { break }
		r, c = prev[r][c].r, prev[r][c].c
	}
	return path
}
''',
      'php': r'''
<?php
function astar($grid, $sr, $sc, $tr, $tc) {
    $rows = count($grid); $cols = count($grid[0]);
    $dist = array_fill(0, $rows, array_fill(0, $cols, PHP_INT_MAX));
    $prev = array_fill(0, $rows, array_fill(0, $cols, null));
    $dist[$sr][$sc] = 0;
    $h = [[abs($sr - $tr) + abs($sc - $tc), $sr, $sc, 0]];
    $dr = [-1, 1, 0, 0]; $dc = [0, 0, -1, 1];
    while (count($h) > 0) {
        usort($h, function($a, $b) { return $a[0] - $b[0]; });
        $cur = array_shift($h);
        [$f, $r, $c, $g] = $cur;
        if ($r == $tr && $c == $tc) break;
        if ($g > $dist[$r][$c]) continue;
        for ($k = 0; $k < 4; $k++) {
            $nr = $r + $dr[$k]; $nc = $c + $dc[$k];
            if ($nr < 0 || $nr >= $rows || $nc < 0 || $nc >= $cols || $grid[$nr][$nc] == 1) continue;
            $ng = $g + 1;
            if ($ng < $dist[$nr][$nc]) {
                $dist[$nr][$nc] = $ng;
                $prev[$nr][$nc] = [$r, $c];
                $h[] = [$ng + abs($nr - $tr) + abs($nc - $tc), $nr, $nc, $ng];
            }
        }
    }
    $path = [];
    if ($dist[$tr][$tc] == PHP_INT_MAX) return $path;
    $r = $tr; $c = $tc;
    while (true) {
        array_unshift($path, [$r, $c]);
        if ($r == $sr && $c == $sc) break;
        [$r, $c] = $prev[$r][$c];
    }
    return $path;
}
''',
      'typescript': r'''
function astar(grid: number[][], sr: number, sc: number, tr: number, tc: number): number[][] {
  const rows = grid.length, cols = grid[0].length;
  const dist: number[][] = Array.from({ length: rows }, () => new Array(cols).fill(Infinity));
  const prev: ([number, number] | null)[][] = Array.from({ length: rows }, () => new Array(cols).fill(null));
  dist[sr][sc] = 0;
  const open: { r: number; c: number; g: number; f: number }[] = [{ r: sr, c: sc, g: 0, f: Math.abs(sr - tr) + Math.abs(sc - tc) }];
  const dr = [-1, 1, 0, 0], dc = [0, 0, -1, 1];
  while (open.length) {
    let bi = 0;
    for (let i = 1; i < open.length; i++) if (open[i].f < open[bi].f) bi = i;
    const cur = open.splice(bi, 1)[0];
    if (cur.r === tr && cur.c === tc) break;
    if (cur.g > dist[cur.r][cur.c]) continue;
    for (let k = 0; k < 4; k++) {
      const nr = cur.r + dr[k], nc = cur.c + dc[k];
      if (nr < 0 || nr >= rows || nc < 0 || nc >= cols || grid[nr][nc] === 1) continue;
      const ng = cur.g + 1;
      if (ng < dist[nr][nc]) {
        dist[nr][nc] = ng;
        prev[nr][nc] = [cur.r, cur.c];
        open.push({ r: nr, c: nc, g: ng, f: ng + Math.abs(nr - tr) + Math.abs(nc - tc) });
      }
    }
  }
  const path: number[][] = [];
  if (dist[tr][tc] === Infinity) return path;
  let r = tr, c = tc;
  while (true) {
    path.unshift([r, c]);
    if (r === sr && c === sc) break;
    const p = prev[r][c] as [number, number];
    r = p[0]; c = p[1];
  }
  return path;
}
''',
      'ruby': r'''
def astar(grid, sr, sc, tr, tc)
  rows = grid.size
  cols = grid[0].size
  dist = Array.new(rows) { Array.new(cols, Float::INFINITY) }
  prev = Array.new(rows) { Array.new(cols, nil) }
  dist[sr][sc] = 0
  open = [[sr, sc, 0, (sr - tr).abs + (sc - tc).abs]]
  dr = [-1, 1, 0, 0]
  dc = [0, 0, -1, 1]
  until open.empty?
    open.sort_by! { |x| x[3] }
    r, c, g, _f = open.shift
    break if r == tr && c == tc
    next if g > dist[r][c]
    4.times do |k|
      nr = r + dr[k]
      nc = c + dc[k]
      next if nr < 0 || nr >= rows || nc < 0 || nc >= cols || grid[nr][nc] == 1
      ng = g + 1
      if ng < dist[nr][nc]
        dist[nr][nc] = ng
        prev[nr][nc] = [r, c]
        open << [nr, nc, ng, ng + (nr - tr).abs + (nc - tc).abs]
      end
    end
  end
  path = []
  return path if dist[tr][tc] == Float::INFINITY
  r, c = tr, tc
  loop do
    path.unshift([r, c])
    break if r == sr && c == sc
    r, c = prev[r][c]
  end
  path
end
''',
      'rust': r'''
use std::cmp::Reverse;
use std::collections::BinaryHeap;

fn astar(grid: &Vec<Vec<i32>>, sr: usize, sc: usize, tr: usize, tc: usize) -> Vec<(usize, usize)> {
    let rows = grid.len();
    let cols = grid[0].len();
    let mut dist = vec![vec![usize::MAX; cols]; rows];
    let mut prev: Vec<Vec<Option<(usize, usize)>>> = vec![vec![None; cols]; rows];
    dist[sr][sc] = 0;
    let h = |r: usize, c: usize| (r as i32 - tr as i32).abs() + (c as i32 - tc as i32).abs();
    let mut open: BinaryHeap<Reverse<(i32, usize, usize, usize)>> = BinaryHeap::new();
    open.push(Reverse((h(sr, sc), sr, sc, 0)));
    let dr: [i32; 4] = [-1, 1, 0, 0];
    let dc: [i32; 4] = [0, 0, -1, 1];
    while let Some(Reverse((_, r, c, g))) = open.pop() {
        if r == tr && c == tc { break; }
        if g > dist[r][c] { continue; }
        for k in 0..4 {
            let nr = r as i32 + dr[k];
            let nc = c as i32 + dc[k];
            if nr < 0 || nr >= rows as i32 || nc < 0 || nc >= cols as i32 { continue; }
            let (nr, nc) = (nr as usize, nc as usize);
            if grid[nr][nc] == 1 { continue; }
            let ng = g + 1;
            if ng < dist[nr][nc] {
                dist[nr][nc] = ng;
                prev[nr][nc] = Some((r, c));
                open.push(Reverse((ng as i32 + h(nr, nc), nr, nc, ng)));
            }
        }
    }
    let mut path = Vec::new();
    if dist[tr][tc] == usize::MAX { return path; }
    let (mut r, mut c) = (tr, tc);
    loop {
        path.push((r, c));
        if r == sr && c == sc { break; }
        let p = prev[r][c].unwrap();
        r = p.0; c = p.1;
    }
    path.reverse();
    path
}
''',
      'kotlin': r'''
import java.util.PriorityQueue

fun astar(grid: Array<IntArray>, sr: Int, sc: Int, tr: Int, tc: Int): List<Pair<Int, Int>> {
    val rows = grid.size
    val cols = grid[0].size
    val dist = Array(rows) { IntArray(cols) { Int.MAX_VALUE } }
    val prev = Array(rows) { arrayOfNulls<Pair<Int, Int>>(cols) }
    dist[sr][sc] = 0
    val open = PriorityQueue<IntArray>(compareBy { it[3] })
    open.add(intArrayOf(sr, sc, 0, Math.abs(sr - tr) + Math.abs(sc - tc)))
    val dr = intArrayOf(-1, 1, 0, 0)
    val dc = intArrayOf(0, 0, -1, 1)
    while (open.isNotEmpty()) {
        val cur = open.poll()
        val r = cur[0]; val c = cur[1]; val g = cur[2]
        if (r == tr && c == tc) break
        if (g > dist[r][c]) continue
        for (k in 0 until 4) {
            val nr = r + dr[k]; val nc = c + dc[k]
            if (nr < 0 || nr >= rows || nc < 0 || nc >= cols || grid[nr][nc] == 1) continue
            val ng = g + 1
            if (ng < dist[nr][nc]) {
                dist[nr][nc] = ng
                prev[nr][nc] = Pair(r, c)
                open.add(intArrayOf(nr, nc, ng, ng + Math.abs(nr - tr) + Math.abs(nc - tc)))
            }
        }
    }
    val path = ArrayList<Pair<Int, Int>>()
    if (dist[tr][tc] == Int.MAX_VALUE) return path
    var r = tr; var c = tc
    while (true) {
        path.add(Pair(r, c))
        if (r == sr && c == sc) break
        val p = prev[r][c]!!
        r = p.first; c = p.second
    }
    path.reverse()
    return path
}
''',
      'swift': r'''
func astar(_ grid: [[Int]], _ sr: Int, _ sc: Int, _ tr: Int, _ tc: Int) -> [(Int, Int)] {
    let rows = grid.count, cols = grid[0].count
    var dist = Array(repeating: Array(repeating: Int.max, count: cols), count: rows)
    var prev = Array(repeating: Array(repeating: (-1, -1), count: cols), count: rows)
    dist[sr][sc] = 0
    var open: [(Int, Int, Int, Int)] = [(sr, sc, 0, abs(sr - tr) + abs(sc - tc))]
    let dr = [-1, 1, 0, 0], dc = [0, 0, -1, 1]
    while !open.isEmpty {
        open.sort { $0.3 < $1.3 }
        let cur = open.removeFirst()
        let (r, c, g, _) = cur
        if r == tr && c == tc { break }
        if g > dist[r][c] { continue }
        for k in 0..<4 {
            let nr = r + dr[k], nc = c + dc[k]
            if nr < 0 || nr >= rows || nc < 0 || nc >= cols || grid[nr][nc] == 1 { continue }
            let ng = g + 1
            if ng < dist[nr][nc] {
                dist[nr][nc] = ng
                prev[nr][nc] = (r, c)
                open.append((nr, nc, ng, ng + abs(nr - tr) + abs(nc - tc)))
            }
        }
    }
    var path: [(Int, Int)] = []
    if dist[tr][tc] == Int.max { return path }
    var r = tr, c = tc
    while true {
        path.insert((r, c), at: 0)
        if r == sr && c == sc { break }
        let p = prev[r][c]
        r = p.0; c = p.1
    }
    return path
}
''',
    },
  ),
  CodeTemplate(
    id: 'dfs',
    title: 'DFS 可视化',
    english: 'Depth-First Search',
    summary: '栈一路深入，再回溯探索分支',
    category: DemoCategory.graph,
    demoId: 'dfs',
    codes: <String, String>{
      'cpp': r'''
#include <vector>
#include <unordered_set>

std::vector<int> dfs(const std::vector<std::vector<int>>& graph, int start) {
    std::unordered_set<int> visited;
    std::vector<int> order;
    std::vector<int> stack{start};
    while (!stack.empty()) {
        int n = stack.back();
        stack.pop_back();
        if (visited.count(n)) continue;
        visited.insert(n);
        order.push_back(n);
        for (int i = (int)graph[n].size() - 1; i >= 0; i--) {
            if (!visited.count(graph[n][i])) stack.push_back(graph[n][i]);
        }
    }
    return order;
}
''',
      'python': r'''
def dfs(graph, start):
    visited = set()
    order = []
    stack = [start]
    while stack:
        n = stack.pop()
        if n in visited:
            continue
        visited.add(n)
        order.append(n)
        for nb in reversed(graph.get(n, [])):
            if nb not in visited:
                stack.append(nb)
    return order
''',
      'java': r'''
import java.util.*;

class DFS {
    static List<Integer> dfs(Map<Integer, List<Integer>> graph, int start) {
        Set<Integer> visited = new HashSet<>();
        List<Integer> order = new ArrayList<>();
        Deque<Integer> stack = new ArrayDeque<>();
        stack.push(start);
        while (!stack.isEmpty()) {
            int n = stack.pop();
            if (!visited.add(n)) continue;
            order.add(n);
            List<Integer> neighbors = graph.getOrDefault(n, Collections.emptyList());
            for (int i = neighbors.size() - 1; i >= 0; i--) {
                if (!visited.contains(neighbors.get(i))) stack.push(neighbors.get(i));
            }
        }
        return order;
    }
}
''',
      'javascript': r'''
function dfs(graph, start) {
  const visited = new Set();
  const order = [];
  const stack = [start];
  while (stack.length > 0) {
    const n = stack.pop();
    if (visited.has(n)) continue;
    visited.add(n);
    order.push(n);
    const neighbors = graph[n] || [];
    for (let i = neighbors.length - 1; i >= 0; i--) {
      if (!visited.has(neighbors[i])) stack.push(neighbors[i]);
    }
  }
  return order;
}
''',
      'go': r'''
package main

func dfs(graph map[int][]int, start int) []int {
	visited := map[int]bool{}
	order := []int{}
	stack := []int{start}
	for len(stack) > 0 {
		n := stack[len(stack)-1]
		stack = stack[:len(stack)-1]
		if visited[n] {
			continue
		}
		visited[n] = true
		order = append(order, n)
		for i := len(graph[n]) - 1; i >= 0; i-- {
			if !visited[graph[n][i]] {
				stack = append(stack, graph[n][i])
			}
		}
	}
	return order
}
''',
      'php': r'''
<?php
function dfs($graph, $start) {
    $visited = [];
    $order = [];
    $stack = [$start];
    while (count($stack) > 0) {
        $n = array_pop($stack);
        if (isset($visited[$n])) continue;
        $visited[$n] = true;
        $order[] = $n;
        $neighbors = isset($graph[$n]) ? $graph[$n] : [];
        for ($i = count($neighbors) - 1; $i >= 0; $i--) {
            if (!isset($visited[$neighbors[$i]])) {
                $stack[] = $neighbors[$i];
            }
        }
    }
    return $order;
}
''',
      'typescript': r'''
function dfs(graph: Record<number, number[]>, start: number): number[] {
  const visited = new Set<number>();
  const order: number[] = [];
  const stack: number[] = [start];
  while (stack.length > 0) {
    const n = stack.pop() as number;
    if (visited.has(n)) continue;
    visited.add(n);
    order.push(n);
    const neighbors = graph[n] || [];
    for (let i = neighbors.length - 1; i >= 0; i--) {
      if (!visited.has(neighbors[i])) stack.push(neighbors[i]);
    }
  }
  return order;
}
''',
      'ruby': r'''
def dfs(graph, start)
  visited = {}
  order = []
  stack = [start]
  until stack.empty?
    n = stack.pop
    next if visited[n]
    visited[n] = true
    order << n
    (graph[n] || []).reverse_each do |nb|
      stack << nb unless visited[nb]
    end
  end
  order
end
''',
      'rust': r'''
use std::collections::HashSet;

fn dfs(graph: &Vec<Vec<usize>>, start: usize) -> Vec<usize> {
    let mut visited = HashSet::new();
    let mut order = Vec::new();
    let mut stack = vec![start];
    while let Some(n) = stack.pop() {
        if visited.contains(&n) {
            continue;
        }
        visited.insert(n);
        order.push(n);
        for &nb in graph[n].iter().rev() {
            if !visited.contains(&nb) {
                stack.push(nb);
            }
        }
    }
    order
}
''',
      'kotlin': r'''
fun dfs(graph: Map<Int, List<Int>>, start: Int): List<Int> {
    val visited = mutableSetOf<Int>()
    val order = mutableListOf<Int>()
    val stack = ArrayDeque<Int>()
    stack.addLast(start)
    while (stack.isNotEmpty()) {
        val n = stack.removeLast()
        if (!visited.add(n)) continue
        order.add(n)
        val neighbors = graph[n] ?: emptyList()
        for (i in neighbors.indices.reversed()) {
            if (neighbors[i] !in visited) stack.addLast(neighbors[i])
        }
    }
    return order
}
''',
      'swift': r'''
func dfs(_ graph: [Int: [Int]], _ start: Int) -> [Int] {
    var visited = Set<Int>()
    var order = [Int]()
    var stack = [start]
    while let n = stack.popLast() {
        if visited.contains(n) { continue }
        visited.insert(n)
        order.append(n)
        let neighbors = graph[n] ?? []
        for nb in neighbors.reversed() {
            if !visited.contains(nb) { stack.append(nb) }
        }
    }
    return order
}
''',
    },
  ),
  CodeTemplate(
    id: 'graph-structure',
    title: '图的存储结构',
    english: 'Graph Representation',
    summary: '邻接矩阵 / 邻接表 / 边列表',
    category: DemoCategory.graph,
    demoId: 'graph-structure',
    codes: <String, String>{
      'cpp': r'''
#include <vector>
#include <utility>
#include <iostream>
using namespace std;

struct Edge { int u, v, w; };

struct Graph {
    int n;
    vector<vector<int>> mat;
    vector<vector<pair<int, int>>> adj;
    vector<Edge> edges;

    Graph(int n) : n(n), mat(n, vector<int>(n, 0)), adj(n) {}

    void addEdge(int u, int v, int w) {
        mat[u][v] = w; mat[v][u] = w;
        adj[u].push_back({v, w}); adj[v].push_back({u, w});
        edges.push_back({u, v, w});
    }

    bool hasEdge(int u, int v) const { return mat[u][v] != 0; }
    int weight(int u, int v) const { return mat[u][v]; }
    int degree(int u) const { return (int)adj[u].size(); }
};

int main() {
    Graph g(4);
    g.addEdge(0, 1, 5); g.addEdge(1, 2, 3); g.addEdge(2, 3, 7);
    cout << g.hasEdge(0, 1) << ' ' << g.weight(1, 2) << ' ' << g.degree(2) << endl;
    return 0;
}
''',
      'python': r'''
class Graph:
    def __init__(self, n):
        self.n = n
        self.mat = [[0] * n for _ in range(n)]
        self.adj = [[] for _ in range(n)]
        self.edges = []

    def add_edge(self, u, v, w):
        self.mat[u][v] = w
        self.mat[v][u] = w
        self.adj[u].append((v, w))
        self.adj[v].append((u, w))
        self.edges.append((u, v, w))

    def has_edge(self, u, v):
        return self.mat[u][v] != 0

    def weight(self, u, v):
        return self.mat[u][v]

    def degree(self, u):
        return len(self.adj[u])


g = Graph(4)
g.add_edge(0, 1, 5)
g.add_edge(1, 2, 3)
g.add_edge(2, 3, 7)
print(g.has_edge(0, 1), g.weight(1, 2), g.degree(2))
''',
      'java': r'''
import java.util.*;

public class Graph {
    int n;
    int[][] mat;
    List<List<int[]>> adj;
    List<int[]> edges;

    Graph(int n) {
        this.n = n;
        mat = new int[n][n];
        adj = new ArrayList<>();
        for (int i = 0; i < n; i++) adj.add(new ArrayList<>());
        edges = new ArrayList<>();
    }

    void addEdge(int u, int v, int w) {
        mat[u][v] = w; mat[v][u] = w;
        adj.get(u).add(new int[]{v, w});
        adj.get(v).add(new int[]{u, w});
        edges.add(new int[]{u, v, w});
    }

    boolean hasEdge(int u, int v) { return mat[u][v] != 0; }
    int weight(int u, int v) { return mat[u][v]; }
    int degree(int u) { return adj.get(u).size(); }

    public static void main(String[] args) {
        Graph g = new Graph(4);
        g.addEdge(0, 1, 5); g.addEdge(1, 2, 3); g.addEdge(2, 3, 7);
        System.out.println(g.hasEdge(0, 1) + " " + g.weight(1, 2) + " " + g.degree(2));
    }
}
''',
      'javascript': r'''
function createGraph(n) {
  const mat = Array.from({ length: n }, () => new Array(n).fill(0));
  const adj = Array.from({ length: n }, () => []);
  const edges = [];
  return {
    n, mat, adj, edges,
    addEdge(u, v, w) {
      mat[u][v] = w; mat[v][u] = w;
      adj[u].push([v, w]); adj[v].push([u, w]);
      edges.push([u, v, w]);
    },
    hasEdge(u, v) { return mat[u][v] !== 0; },
    weight(u, v) { return mat[u][v]; },
    degree(u) { return adj[u].length; }
  };
}

const g = createGraph(4);
g.addEdge(0, 1, 5);
g.addEdge(1, 2, 3);
g.addEdge(2, 3, 7);
console.log(g.hasEdge(0, 1), g.weight(1, 2), g.degree(2));
''',
      'go': r'''
package main

type Edge struct{ U, V, W int }

type Graph struct {
	N     int
	Mat   [][]int
	Adj   [][]Edge
	Edges []Edge
}

func NewGraph(n int) *Graph {
	mat := make([][]int, n)
	for i := range mat {
		mat[i] = make([]int, n)
	}
	return &Graph{N: n, Mat: mat, Adj: make([][]Edge, n)}
}

func (g *Graph) AddEdge(u, v, w int) {
	g.Mat[u][v], g.Mat[v][u] = w, w
	g.Adj[u] = append(g.Adj[u], Edge{u, v, w})
	g.Adj[v] = append(g.Adj[v], Edge{v, u, w})
	g.Edges = append(g.Edges, Edge{u, v, w})
}

func (g *Graph) HasEdge(u, v int) bool { return g.Mat[u][v] != 0 }

func (g *Graph) Weight(u, v int) int { return g.Mat[u][v] }

func (g *Graph) Degree(u int) int { return len(g.Adj[u]) }

func main() {
	g := NewGraph(4)
	g.AddEdge(0, 1, 5)
	g.AddEdge(1, 2, 3)
	g.AddEdge(2, 3, 7)
	_ = g.HasEdge(0, 1)
	_ = g.Weight(1, 2)
	_ = g.Degree(2)
}
''',
      'php': r'''
<?php
class Graph {
    public int $n;
    public array $mat = [];
    public array $adj = [];
    public array $edges = [];

    public function __construct(int $n) {
        $this->n = $n;
        for ($i = 0; $i < $n; $i++) {
            $this->mat[$i] = array_fill(0, $n, 0);
            $this->adj[$i] = [];
        }
    }

    public function addEdge(int $u, int $v, int $w): void {
        $this->mat[$u][$v] = $w;
        $this->mat[$v][$u] = $w;
        $this->adj[$u][] = [$v, $w];
        $this->adj[$v][] = [$u, $w];
        $this->edges[] = [$u, $v, $w];
    }

    public function hasEdge(int $u, int $v): bool { return $this->mat[$u][$v] !== 0; }
    public function weight(int $u, int $v): int { return $this->mat[$u][$v]; }
    public function degree(int $u): int { return count($this->adj[$u]); }
}

$g = new Graph(4);
$g->addEdge(0, 1, 5);
$g->addEdge(1, 2, 3);
$g->addEdge(2, 3, 7);
''',
      'typescript': r'''
interface Edge { u: number; v: number; w: number; }

class Graph {
  n: number;
  mat: number[][];
  adj: Edge[][];
  edges: Edge[] = [];

  constructor(n: number) {
    this.n = n;
    this.mat = Array.from({ length: n }, () => new Array<number>(n).fill(0));
    this.adj = Array.from({ length: n }, () => [] as Edge[]);
  }

  addEdge(u: number, v: number, w: number): void {
    this.mat[u][v] = w; this.mat[v][u] = w;
    this.adj[u].push({ u, v, w }); this.adj[v].push({ u: v, v: u, w });
    this.edges.push({ u, v, w });
  }

  hasEdge(u: number, v: number): boolean { return this.mat[u][v] !== 0; }
  weight(u: number, v: number): number { return this.mat[u][v]; }
  degree(u: number): number { return this.adj[u].length; }
}

const g = new Graph(4);
g.addEdge(0, 1, 5); g.addEdge(1, 2, 3); g.addEdge(2, 3, 7);
''',
      'ruby': r'''
class Graph
  attr_reader :n, :mat, :adj, :edges

  def initialize(n)
    @n = n
    @mat = Array.new(n) { Array.new(n, 0) }
    @adj = Array.new(n) { [] }
    @edges = []
  end

  def add_edge(u, v, w)
    @mat[u][v] = w
    @mat[v][u] = w
    @adj[u] << [v, w]
    @adj[v] << [u, w]
    @edges << [u, v, w]
  end

  def has_edge?(u, v) = @mat[u][v] != 0
  def weight(u, v) = @mat[u][v]
  def degree(u) = @adj[u].size
end

g = Graph.new(4)
g.add_edge(0, 1, 5)
g.add_edge(1, 2, 3)
g.add_edge(2, 3, 7)
puts g.has_edge?(0, 1), g.weight(1, 2), g.degree(2)
''',
      'rust': r'''
#[derive(Clone, Copy)]
struct Edge { u: usize, v: usize, w: i32 }

struct Graph {
    n: usize,
    mat: Vec<Vec<i32>>,
    adj: Vec<Vec<(usize, i32)>>,
    edges: Vec<Edge>,
}

impl Graph {
    fn new(n: usize) -> Self {
        Graph { n, mat: vec![vec![0; n]; n], adj: vec![Vec::new(); n], edges: Vec::new() }
    }
    fn add_edge(&mut self, u: usize, v: usize, w: i32) {
        self.mat[u][v] = w;
        self.mat[v][u] = w;
        self.adj[u].push((v, w));
        self.adj[v].push((u, w));
        self.edges.push(Edge { u, v, w });
    }
    fn has_edge(&self, u: usize, v: usize) -> bool { self.mat[u][v] != 0 }
    fn weight(&self, u: usize, v: usize) -> i32 { self.mat[u][v] }
    fn degree(&self, u: usize) -> usize { self.adj[u].len() }
}

fn main() {
    let mut g = Graph::new(4);
    g.add_edge(0, 1, 5);
    g.add_edge(1, 2, 3);
    g.add_edge(2, 3, 7);
    println!("{} {} {}", g.has_edge(0, 1), g.weight(1, 2), g.degree(2));
}
''',
      'kotlin': r'''
class Graph(val n: Int) {
    val mat = Array(n) { IntArray(n) }
    val adj = Array(n) { mutableListOf<Pair<Int, Int>>() }
    val edges = mutableListOf<Triple<Int, Int, Int>>()

    fun addEdge(u: Int, v: Int, w: Int) {
        mat[u][v] = w
        mat[v][u] = w
        adj[u].add(v to w)
        adj[v].add(u to w)
        edges.add(Triple(u, v, w))
    }

    fun hasEdge(u: Int, v: Int) = mat[u][v] != 0
    fun weight(u: Int, v: Int) = mat[u][v]
    fun degree(u: Int) = adj[u].size
}

fun main() {
    val g = Graph(4)
    g.addEdge(0, 1, 5)
    g.addEdge(1, 2, 3)
    g.addEdge(2, 3, 7)
    println("${g.hasEdge(0, 1)} ${g.weight(1, 2)} ${g.degree(2)}")
}
''',
      'swift': r'''
struct Edge { let u: Int; let v: Int; let w: Int }

class Graph {
    let n: Int
    var mat: [[Int]]
    var adj: [[(Int, Int)]]
    var edges: [Edge] = []

    init(_ n: Int) {
        self.n = n
        mat = Array(repeating: Array(repeating: 0, count: n), count: n)
        adj = Array(repeating: [], count: n)
    }

    func addEdge(_ u: Int, _ v: Int, _ w: Int) {
        mat[u][v] = w
        mat[v][u] = w
        adj[u].append((v, w))
        adj[v].append((u, w))
        edges.append(Edge(u: u, v: v, w: w))
    }

    func hasEdge(_ u: Int, _ v: Int) -> Bool { mat[u][v] != 0 }
    func weight(_ u: Int, _ v: Int) -> Int { mat[u][v] }
    func degree(_ u: Int) -> Int { adj[u].count }
}

let g = Graph(4)
g.addEdge(0, 1, 5)
g.addEdge(1, 2, 3)
g.addEdge(2, 3, 7)
print(g.hasEdge(0, 1), g.weight(1, 2), g.degree(2))
''',
    },
  ),
  CodeTemplate(
    id: 'graph-traversal',
    title: '图遍历',
    english: 'Graph Traversal',
    summary: 'BFS 队列与 DFS 递归栈',
    category: DemoCategory.graph,
    demoId: 'graph-traversal',
    codes: <String, String>{
      'cpp': r'''
#include <vector>
#include <queue>
using namespace std;

vector<int> bfs(const vector<vector<int>>& adj, int start) {
    vector<bool> visited(adj.size(), false);
    vector<int> order;
    queue<int> q;
    q.push(start);
    visited[start] = true;
    while (!q.empty()) {
        int v = q.front(); q.pop();
        order.push_back(v);
        for (int u : adj[v]) {
            if (!visited[u]) {
                visited[u] = true;
                q.push(u);
            }
        }
    }
    return order;
}

void dfsVisit(int v, const vector<vector<int>>& adj, vector<bool>& visited, vector<int>& order) {
    visited[v] = true;
    order.push_back(v);
    for (int u : adj[v]) {
        if (!visited[u]) dfsVisit(u, adj, visited, order);
    }
}

vector<int> dfs(const vector<vector<int>>& adj, int start) {
    vector<bool> visited(adj.size(), false);
    vector<int> order;
    dfsVisit(start, adj, visited, order);
    return order;
}
''',
      'python': r'''
def bfs(adj, start):
    visited = [False] * len(adj)
    order = []
    queue = [start]
    visited[start] = True
    while queue:
        v = queue.pop(0)
        order.append(v)
        for u in adj[v]:
            if not visited[u]:
                visited[u] = True
                queue.append(u)
    return order


def dfs(adj, start):
    visited = [False] * len(adj)
    order = []

    def visit(v):
        visited[v] = True
        order.append(v)
        for u in adj[v]:
            if not visited[u]:
                visit(u)

    visit(start)
    return order
''',
      'java': r'''
import java.util.*;

class GraphTraversal {
    static List<Integer> bfs(List<List<Integer>> adj, int start) {
        boolean[] visited = new boolean[adj.size()];
        List<Integer> order = new ArrayList<>();
        Queue<Integer> queue = new LinkedList<>();
        queue.add(start);
        visited[start] = true;
        while (!queue.isEmpty()) {
            int v = queue.poll();
            order.add(v);
            for (int u : adj.get(v)) {
                if (!visited[u]) {
                    visited[u] = true;
                    queue.add(u);
                }
            }
        }
        return order;
    }

    static List<Integer> dfs(List<List<Integer>> adj, int start) {
        boolean[] visited = new boolean[adj.size()];
        List<Integer> order = new ArrayList<>();
        dfsVisit(start, adj, visited, order);
        return order;
    }

    private static void dfsVisit(int v, List<List<Integer>> adj, boolean[] visited, List<Integer> order) {
        visited[v] = true;
        order.add(v);
        for (int u : adj.get(v)) {
            if (!visited[u]) dfsVisit(u, adj, visited, order);
        }
    }
}
''',
      'javascript': r'''
function bfs(adj, start) {
  const visited = new Array(adj.length).fill(false);
  const order = [];
  const queue = [start];
  visited[start] = true;
  while (queue.length > 0) {
    const v = queue.shift();
    order.push(v);
    for (const u of adj[v]) {
      if (!visited[u]) {
        visited[u] = true;
        queue.push(u);
      }
    }
  }
  return order;
}

function dfs(adj, start) {
  const visited = new Array(adj.length).fill(false);
  const order = [];
  function visit(v) {
    visited[v] = true;
    order.push(v);
    for (const u of adj[v]) {
      if (!visited[u]) visit(u);
    }
  }
  visit(start);
  return order;
}
''',
      'go': r'''
package main

func bfs(adj [][]int, start int) []int {
	visited := make([]bool, len(adj))
	order := []int{}
	queue := []int{start}
	visited[start] = true
	for len(queue) > 0 {
		v := queue[0]
		queue = queue[1:]
		order = append(order, v)
		for _, u := range adj[v] {
			if !visited[u] {
				visited[u] = true
				queue = append(queue, u)
			}
		}
	}
	return order
}

func dfs(adj [][]int, start int) []int {
	visited := make([]bool, len(adj))
	order := []int{}
	var visit func(int)
	visit = func(v int) {
		visited[v] = true
		order = append(order, v)
		for _, u := range adj[v] {
			if !visited[u] {
				visit(u)
			}
		}
	}
	visit(start)
	return order
}
''',
      'php': r'''
<?php
function bfs(array $adj, int $start): array {
    $visited = array_fill(0, count($adj), false);
    $order = [];
    $queue = [$start];
    $visited[$start] = true;
    while (count($queue) > 0) {
        $v = array_shift($queue);
        $order[] = $v;
        foreach ($adj[$v] as $u) {
            if (!$visited[$u]) {
                $visited[$u] = true;
                $queue[] = $u;
            }
        }
    }
    return $order;
}

function dfs(array $adj, int $start): array {
    $visited = array_fill(0, count($adj), false);
    $order = [];
    $visit = function (int $v) use (&$visit, &$visited, &$order, $adj) {
        $visited[$v] = true;
        $order[] = $v;
        foreach ($adj[$v] as $u) {
            if (!$visited[$u]) {
                $visit($u);
            }
        }
    };
    $visit($start);
    return $order;
}
''',
      'typescript': r'''
function bfs(adj: number[][], start: number): number[] {
  const visited: boolean[] = new Array(adj.length).fill(false);
  const order: number[] = [];
  const queue: number[] = [start];
  visited[start] = true;
  while (queue.length > 0) {
    const v = queue.shift() as number;
    order.push(v);
    for (const u of adj[v]) {
      if (!visited[u]) {
        visited[u] = true;
        queue.push(u);
      }
    }
  }
  return order;
}

function dfs(adj: number[][], start: number): number[] {
  const visited: boolean[] = new Array(adj.length).fill(false);
  const order: number[] = [];
  const visit = (v: number): void => {
    visited[v] = true;
    order.push(v);
    for (const u of adj[v]) {
      if (!visited[u]) visit(u);
    }
  };
  visit(start);
  return order;
}
''',
      'ruby': r'''
def bfs(adj, start)
  visited = Array.new(adj.length, false)
  order = []
  queue = [start]
  visited[start] = true
  until queue.empty?
    v = queue.shift
    order << v
    adj[v].each do |u|
      next if visited[u]
      visited[u] = true
      queue << u
    end
  end
  order
end

def dfs(adj, start)
  visited = Array.new(adj.length, false)
  order = []
  visit = lambda do |v|
    visited[v] = true
    order << v
    adj[v].each { |u| visit.call(u) unless visited[u] }
  end
  visit.call(start)
  order
end
''',
      'rust': r'''
fn bfs(adj: &Vec<Vec<usize>>, start: usize) -> Vec<usize> {
    let mut visited = vec![false; adj.len()];
    let mut order = Vec::new();
    let mut queue = std::collections::VecDeque::new();
    queue.push_back(start);
    visited[start] = true;
    while let Some(v) = queue.pop_front() {
        order.push(v);
        for &u in &adj[v] {
            if !visited[u] {
                visited[u] = true;
                queue.push_back(u);
            }
        }
    }
    order
}

fn dfs(adj: &Vec<Vec<usize>>, start: usize) -> Vec<usize> {
    fn visit(v: usize, adj: &Vec<Vec<usize>>, visited: &mut Vec<bool>, order: &mut Vec<usize>) {
        visited[v] = true;
        order.push(v);
        for &u in &adj[v] {
            if !visited[u] {
                visit(u, adj, visited, order);
            }
        }
    }
    let mut visited = vec![false; adj.len()];
    let mut order = Vec::new();
    visit(start, adj, &mut visited, &mut order);
    order
}
''',
      'kotlin': r'''
fun bfs(adj: List<List<Int>>, start: Int): List<Int> {
    val visited = BooleanArray(adj.size)
    val order = mutableListOf<Int>()
    val queue = ArrayDeque<Int>()
    queue.add(start)
    visited[start] = true
    while (queue.isNotEmpty()) {
        val v = queue.removeFirst()
        order.add(v)
        for (u in adj[v]) {
            if (!visited[u]) {
                visited[u] = true
                queue.add(u)
            }
        }
    }
    return order
}

fun dfs(adj: List<List<Int>>, start: Int): List<Int> {
    val visited = BooleanArray(adj.size)
    val order = mutableListOf<Int>()
    fun visit(v: Int) {
        visited[v] = true
        order.add(v)
        for (u in adj[v]) {
            if (!visited[u]) visit(u)
        }
    }
    visit(start)
    return order
}
''',
      'swift': r'''
func bfs(_ adj: [[Int]], _ start: Int) -> [Int] {
    var visited = Array(repeating: false, count: adj.count)
    var order: [Int] = []
    var queue = [start]
    visited[start] = true
    while !queue.isEmpty {
        let v = queue.removeFirst()
        order.append(v)
        for u in adj[v] {
            if !visited[u] {
                visited[u] = true
                queue.append(u)
            }
        }
    }
    return order
}

func dfs(_ adj: [[Int]], _ start: Int) -> [Int] {
    var visited = Array(repeating: false, count: adj.count)
    var order: [Int] = []
    func visit(_ v: Int) {
        visited[v] = true
        order.append(v)
        for u in adj[v] {
            if !visited[u] { visit(u) }
        }
    }
    visit(start)
    return order
}
''',
    },
  ),
  CodeTemplate(
    id: 'cycle-finding',
    title: '循环查找',
    english: 'Cycle Finding',
    summary: 'Floyd 龟兔赛跑判环',
    category: DemoCategory.graph,
    demoId: 'cycle-finding',
    codes: <String, String>{
      'cpp': r'''
#include <vector>
#include <tuple>

std::tuple<bool, int, int> cycleFind(const std::vector<int>& next, int start) {
    int slow = start, fast = start;
    while (true) {
        if (fast == -1 || next[fast] == -1) return {false, -1, 0};
        slow = next[slow];
        fast = next[next[fast]];
        if (slow == fast) break;
    }
    int entry = start;
    while (entry != slow) {
        entry = next[entry];
        slow = next[slow];
    }
    int length = 1;
    int cur = next[entry];
    while (cur != entry) {
        cur = next[cur];
        length++;
    }
    return {true, entry, length};
}
''',
      'python': r'''
def cycle_find(nxt, start):
    slow = start
    fast = start
    while True:
        if fast == -1 or nxt[fast] == -1:
            return False, -1, 0
        slow = nxt[slow]
        fast = nxt[nxt[fast]]
        if slow == fast:
            break
    entry = start
    while entry != slow:
        entry = nxt[entry]
        slow = nxt[slow]
    length = 1
    cur = nxt[entry]
    while cur != entry:
        cur = nxt[cur]
        length += 1
    return True, entry, length
''',
      'java': r'''
public class CycleFinding {
    public static int[] cycleFind(int[] next, int start) {
        int slow = start, fast = start;
        while (true) {
            if (fast == -1 || next[fast] == -1) return new int[]{0, -1, 0};
            slow = next[slow];
            fast = next[next[fast]];
            if (slow == fast) break;
        }
        int entry = start;
        while (entry != slow) {
            entry = next[entry];
            slow = next[slow];
        }
        int length = 1;
        int cur = next[entry];
        while (cur != entry) {
            cur = next[cur];
            length++;
        }
        return new int[]{1, entry, length};
    }
}
''',
      'javascript': r'''
function cycleFind(next, start) {
  let slow = start;
  let fast = start;
  while (true) {
    if (fast === -1 || next[fast] === -1) {
      return { hasCycle: false, entry: -1, length: 0 };
    }
    slow = next[slow];
    fast = next[next[fast]];
    if (slow === fast) break;
  }
  let entry = start;
  while (entry !== slow) {
    entry = next[entry];
    slow = next[slow];
  }
  let length = 1;
  let cur = next[entry];
  while (cur !== entry) {
    cur = next[cur];
    length++;
  }
  return { hasCycle: true, entry, length };
}
''',
      'go': r'''
package main

func cycleFind(next []int, start int) (bool, int, int) {
	slow, fast := start, start
	for {
		if fast == -1 || next[fast] == -1 {
			return false, -1, 0
		}
		slow = next[slow]
		fast = next[next[fast]]
		if slow == fast {
			break
		}
	}
	entry := start
	for entry != slow {
		entry = next[entry]
		slow = next[slow]
	}
	length := 1
	cur := next[entry]
	for cur != entry {
		cur = next[cur]
		length++
	}
	return true, entry, length
}
''',
      'php': r'''
<?php
function cycleFind(array $next, int $start): array {
    $slow = $start;
    $fast = $start;
    while (true) {
        if ($fast === -1 || $next[$fast] === -1) {
            return [false, -1, 0];
        }
        $slow = $next[$slow];
        $fast = $next[$next[$fast]];
        if ($slow === $fast) {
            break;
        }
    }
    $entry = $start;
    while ($entry !== $slow) {
        $entry = $next[$entry];
        $slow = $next[$slow];
    }
    $length = 1;
    $cur = $next[$entry];
    while ($cur !== $entry) {
        $cur = $next[$cur];
        $length++;
    }
    return [true, $entry, $length];
}
''',
      'typescript': r'''
function cycleFind(next: number[], start: number): { hasCycle: boolean; entry: number; length: number } {
  let slow = start;
  let fast = start;
  while (true) {
    if (fast === -1 || next[fast] === -1) {
      return { hasCycle: false, entry: -1, length: 0 };
    }
    slow = next[slow];
    fast = next[next[fast]];
    if (slow === fast) break;
  }
  let entry = start;
  while (entry !== slow) {
    entry = next[entry];
    slow = next[slow];
  }
  let length = 1;
  let cur = next[entry];
  while (cur !== entry) {
    cur = next[cur];
    length++;
  }
  return { hasCycle: true, entry, length };
}
''',
      'ruby': r'''
def cycle_find(nxt, start)
  slow = start
  fast = start
  loop do
    return [false, -1, 0] if fast == -1 || nxt[fast] == -1
    slow = nxt[slow]
    fast = nxt[nxt[fast]]
    break if slow == fast
  end
  entry = start
  while entry != slow
    entry = nxt[entry]
    slow = nxt[slow]
  end
  length = 1
  cur = nxt[entry]
  while cur != entry
    cur = nxt[cur]
    length += 1
  end
  [true, entry, length]
end
''',
      'rust': r'''
fn cycle_find(next: &[i32], start: usize) -> (bool, i32, usize) {
    let mut slow = start as i32;
    let mut fast = start as i32;
    loop {
        if fast == -1 || next[fast as usize] == -1 {
            return (false, -1, 0);
        }
        slow = next[slow as usize];
        fast = next[next[fast as usize] as usize];
        if slow == fast {
            break;
        }
    }
    let mut entry = start as i32;
    while entry != slow {
        entry = next[entry as usize];
        slow = next[slow as usize];
    }
    let mut length = 1usize;
    let mut cur = next[entry as usize];
    while cur != entry {
        cur = next[cur as usize];
        length += 1;
    }
    (true, entry, length)
}
''',
      'kotlin': r'''
fun cycleFind(next: IntArray, start: Int): Triple<Boolean, Int, Int> {
    var slow = start
    var fast = start
    while (true) {
        if (fast == -1 || next[fast] == -1) return Triple(false, -1, 0)
        slow = next[slow]
        fast = next[next[fast]]
        if (slow == fast) break
    }
    var entry = start
    while (entry != slow) {
        entry = next[entry]
        slow = next[slow]
    }
    var length = 1
    var cur = next[entry]
    while (cur != entry) {
        cur = next[cur]
        length++
    }
    return Triple(true, entry, length)
}
''',
      'swift': r'''
func cycleFind(_ next: [Int], _ start: Int) -> (Bool, Int, Int) {
    var slow = start
    var fast = start
    while true {
        if fast == -1 || next[fast] == -1 {
            return (false, -1, 0)
        }
        slow = next[slow]
        fast = next[next[fast]]
        if slow == fast { break }
    }
    var entry = start
    while entry != slow {
        entry = next[entry]
        slow = next[slow]
    }
    var length = 1
    var cur = next[entry]
    while cur != entry {
        cur = next[cur]
        length += 1
    }
    return (true, entry, length)
}
''',
    },
  ),
  CodeTemplate(
    id: 'mst',
    title: '最小生成树',
    english: 'Minimum Spanning Tree',
    summary: 'Kruskal 并查集与 Prim 扩张',
    category: DemoCategory.graph,
    demoId: 'mst',
    codes: <String, String>{
      'cpp': r'''
#include <vector>
#include <algorithm>
#include <climits>
using namespace std;

struct Edge { int u, v, w; };

int findRoot(vector<int>& parent, int x) {
    while (parent[x] != x) {
        parent[x] = parent[parent[x]];
        x = parent[x];
    }
    return x;
}

pair<int, vector<Edge>> kruskal(int n, vector<Edge> edges) {
    sort(edges.begin(), edges.end(), [](const Edge& a, const Edge& b) { return a.w < b.w; });
    vector<int> parent(n);
    for (int i = 0; i < n; i++) parent[i] = i;
    int total = 0;
    vector<Edge> mst;
    for (const auto& e : edges) {
        int ru = findRoot(parent, e.u), rv = findRoot(parent, e.v);
        if (ru != rv) {
            parent[ru] = rv;
            total += e.w;
            mst.push_back(e);
        }
    }
    return {total, mst};
}

int prim(int n, const vector<vector<pair<int, int>>>& adj, int start) {
    vector<bool> inTree(n, false);
    vector<int> dist(n, INT_MAX);
    dist[start] = 0;
    int total = 0;
    for (int k = 0; k < n; k++) {
        int u = -1;
        for (int i = 0; i < n; i++)
            if (!inTree[i] && (u == -1 || dist[i] < dist[u])) u = i;
        if (u == -1) break;
        inTree[u] = true;
        total += dist[u];
        for (auto& [v, w] : adj[u])
            if (!inTree[v] && w < dist[v]) dist[v] = w;
    }
    return total;
}
''',
      'python': r'''
def kruskal(n, edges):
    parent = list(range(n))

    def find(x):
        while parent[x] != x:
            parent[x] = parent[parent[x]]
            x = parent[x]
        return x

    total = 0
    mst = []
    for u, v, w in sorted(edges, key=lambda e: e[2]):
        ru, rv = find(u), find(v)
        if ru != rv:
            parent[ru] = rv
            total += w
            mst.append((u, v, w))
    return total, mst


def prim(n, adj, start):
    in_tree = [False] * n
    dist = [float('inf')] * n
    dist[start] = 0
    total = 0
    for _ in range(n):
        u = -1
        for i in range(n):
            if not in_tree[i] and (u == -1 or dist[i] < dist[u]):
                u = i
        if u == -1:
            break
        in_tree[u] = True
        total += dist[u]
        for v, w in adj[u]:
            if not in_tree[v] and w < dist[v]:
                dist[v] = w
    return total
''',
      'java': r'''
import java.util.*;

class MST {
    static class Edge {
        int u, v, w;
        Edge(int u, int v, int w) { this.u = u; this.v = v; this.w = w; }
    }

    static int find(int[] parent, int x) {
        while (parent[x] != x) {
            parent[x] = parent[parent[x]];
            x = parent[x];
        }
        return x;
    }

    static List<Edge> kruskal(int n, List<Edge> edges) {
        edges.sort(Comparator.comparingInt(e -> e.w));
        int[] parent = new int[n];
        for (int i = 0; i < n; i++) parent[i] = i;
        List<Edge> mst = new ArrayList<>();
        for (Edge e : edges) {
            int ru = find(parent, e.u), rv = find(parent, e.v);
            if (ru != rv) {
                parent[ru] = rv;
                mst.add(e);
            }
        }
        return mst;
    }

    static int prim(int n, List<List<int[]>> adj, int start) {
        boolean[] inTree = new boolean[n];
        int[] dist = new int[n];
        Arrays.fill(dist, Integer.MAX_VALUE);
        dist[start] = 0;
        int total = 0;
        for (int k = 0; k < n; k++) {
            int u = -1;
            for (int i = 0; i < n; i++)
                if (!inTree[i] && (u == -1 || dist[i] < dist[u])) u = i;
            if (u == -1) break;
            inTree[u] = true;
            total += dist[u];
            for (int[] e : adj.get(u))
                if (!inTree[e[0]] && e[1] < dist[e[0]]) dist[e[0]] = e[1];
        }
        return total;
    }
}
''',
      'javascript': r'''
function kruskal(n, edges) {
  const parent = Array.from({ length: n }, (_, i) => i);
  const find = (x) => {
    while (parent[x] !== x) {
      parent[x] = parent[parent[x]];
      x = parent[x];
    }
    return x;
  };
  edges.sort((a, b) => a[2] - b[2]);
  let total = 0;
  const mst = [];
  for (const e of edges) {
    const ru = find(e[0]);
    const rv = find(e[1]);
    if (ru !== rv) {
      parent[ru] = rv;
      total += e[2];
      mst.push(e);
    }
  }
  return { total, mst };
}

function prim(n, adj, start) {
  const inTree = new Array(n).fill(false);
  const dist = new Array(n).fill(Infinity);
  dist[start] = 0;
  let total = 0;
  for (let k = 0; k < n; k++) {
    let u = -1;
    for (let i = 0; i < n; i++) {
      if (!inTree[i] && (u === -1 || dist[i] < dist[u])) u = i;
    }
    if (u === -1) break;
    inTree[u] = true;
    total += dist[u];
    for (const [v, w] of adj[u]) {
      if (!inTree[v] && w < dist[v]) dist[v] = w;
    }
  }
  return total;
}
''',
      'go': r'''
package main

type Edge struct{ u, v, w int }

func kruskal(n int, edges []Edge) (int, []Edge) {
	parent := make([]int, n)
	for i := range parent {
		parent[i] = i
	}
	var find func(int) int
	find = func(x int) int {
		for parent[x] != x {
			parent[x] = parent[parent[x]]
			x = parent[x]
		}
		return x
	}
	sortEdges(edges)
	total := 0
	var mst []Edge
	for _, e := range edges {
		ru, rv := find(e.u), find(e.v)
		if ru != rv {
			parent[ru] = rv
			total += e.w
			mst = append(mst, e)
		}
	}
	return total, mst
}

func sortEdges(edges []Edge) {
	for i := 1; i < len(edges); i++ {
		for j := i; j > 0 && edges[j].w < edges[j-1].w; j-- {
			edges[j], edges[j-1] = edges[j-1], edges[j]
		}
	}
}

func prim(n int, adj [][]Edge, start int) int {
	inTree := make([]bool, n)
	dist := make([]int, n)
	for i := range dist {
		dist[i] = 1 << 30
	}
	dist[start] = 0
	total := 0
	for k := 0; k < n; k++ {
		u := -1
		for i := 0; i < n; i++ {
			if !inTree[i] && (u == -1 || dist[i] < dist[u]) {
				u = i
			}
		}
		if u == -1 {
			break
		}
		inTree[u] = true
		total += dist[u]
		for _, e := range adj[u] {
			if !inTree[e.v] && e.w < dist[e.v] {
				dist[e.v] = e.w
			}
		}
	}
	return total
}
''',
      'php': r'''
<?php
function kruskal($n, $edges) {
    usort($edges, function($a, $b) { return $a[2] - $b[2]; });
    $parent = range(0, $n - 1);
    $find = function($x) use (&$parent) {
        while ($parent[$x] != $x) {
            $parent[$x] = $parent[$parent[$x]];
            $x = $parent[$x];
        }
        return $x;
    };
    $total = 0;
    $mst = [];
    foreach ($edges as $e) {
        $ru = $find($e[0]);
        $rv = $find($e[1]);
        if ($ru != $rv) {
            $parent[$ru] = $rv;
            $total += $e[2];
            $mst[] = $e;
        }
    }
    return [$total, $mst];
}

function prim($n, $adj, $start) {
    $inTree = array_fill(0, $n, false);
    $dist = array_fill(0, $n, PHP_INT_MAX);
    $dist[$start] = 0;
    $total = 0;
    for ($k = 0; $k < $n; $k++) {
        $u = -1;
        for ($i = 0; $i < $n; $i++) {
            if (!$inTree[$i] && ($u == -1 || $dist[$i] < $dist[$u])) {
                $u = $i;
            }
        }
        if ($u == -1) break;
        $inTree[$u] = true;
        $total += $dist[$u];
        foreach ($adj[$u] as $e) {
            if (!$inTree[$e[0]] && $e[1] < $dist[$e[0]]) {
                $dist[$e[0]] = $e[1];
            }
        }
    }
    return $total;
}
''',
      'typescript': r'''
interface Edge { u: number; v: number; w: number; }

function kruskal(n: number, edges: Edge[]): { total: number; mst: Edge[] } {
  const parent: number[] = Array.from({ length: n }, (_, i) => i);
  const find = (x: number): number => {
    while (parent[x] !== x) {
      parent[x] = parent[parent[x]];
      x = parent[x];
    }
    return x;
  };
  edges.sort((a, b) => a.w - b.w);
  let total = 0;
  const mst: Edge[] = [];
  for (const e of edges) {
    const ru = find(e.u);
    const rv = find(e.v);
    if (ru !== rv) {
      parent[ru] = rv;
      total += e.w;
      mst.push(e);
    }
  }
  return { total, mst };
}

function prim(n: number, adj: Edge[][], start: number): number {
  const inTree: boolean[] = new Array(n).fill(false);
  const dist: number[] = new Array(n).fill(Infinity);
  dist[start] = 0;
  let total = 0;
  for (let k = 0; k < n; k++) {
    let u = -1;
    for (let i = 0; i < n; i++) {
      if (!inTree[i] && (u === -1 || dist[i] < dist[u])) u = i;
    }
    if (u === -1) break;
    inTree[u] = true;
    total += dist[u];
    for (const e of adj[u]) {
      if (!inTree[e.v] && e.w < dist[e.v]) dist[e.v] = e.w;
    }
  }
  return total;
}
''',
      'ruby': r'''
def kruskal(n, edges)
  parent = (0...n).to_a
  find = lambda do |x|
    while parent[x] != x
      parent[x] = parent[parent[x]]
      x = parent[x]
    end
    x
  end
  edges = edges.sort_by { |e| e[2] }
  total = 0
  mst = []
  edges.each do |e|
    ru = find.call(e[0])
    rv = find.call(e[1])
    if ru != rv
      parent[ru] = rv
      total += e[2]
      mst << e
    end
  end
  [total, mst]
end

def prim(n, adj, start)
  in_tree = Array.new(n, false)
  dist = Array.new(n, Float::INFINITY)
  dist[start] = 0
  total = 0
  n.times do
    u = -1
    n.times do |i|
      u = i if !in_tree[i] && (u == -1 || dist[i] < dist[u])
    end
    break if u == -1
    in_tree[u] = true
    total += dist[u]
    adj[u].each do |v, w|
      dist[v] = w if !in_tree[v] && w < dist[v]
    end
  end
  total
end
''',
      'rust': r'''
#[derive(Clone, Copy)]
pub struct Edge { pub u: usize, pub v: usize, pub w: i64 }

pub fn kruskal(n: usize, edges: &mut Vec<Edge>) -> (i64, Vec<Edge>) {
    edges.sort_by_key(|e| e.w);
    let mut parent: Vec<usize> = (0..n).collect();
    fn find(parent: &mut Vec<usize>, mut x: usize) -> usize {
        while parent[x] != x {
            parent[x] = parent[parent[x]];
            x = parent[x];
        }
        x
    }
    let mut total = 0i64;
    let mut mst = Vec::new();
    for e in edges.iter() {
        let ru = find(&mut parent, e.u);
        let rv = find(&mut parent, e.v);
        if ru != rv {
            parent[ru] = rv;
            total += e.w;
            mst.push(*e);
        }
    }
    (total, mst)
}

pub fn prim(n: usize, adj: &Vec<Vec<(usize, i64)>>, start: usize) -> i64 {
    let mut in_tree = vec![false; n];
    let mut dist = vec![i64::MAX; n];
    dist[start] = 0;
    let mut total = 0i64;
    for _ in 0..n {
        let mut u: Option<usize> = None;
        for i in 0..n {
            if !in_tree[i] && (u.is_none() || dist[i] < dist[u.unwrap()]) {
                u = Some(i);
            }
        }
        let u = match u { Some(x) => x, None => break };
        in_tree[u] = true;
        total += dist[u];
        for &(v, w) in &adj[u] {
            if !in_tree[v] && w < dist[v] {
                dist[v] = w;
            }
        }
    }
    total
}
''',
      'kotlin': r'''
data class Edge(val u: Int, val v: Int, val w: Int)

fun kruskal(n: Int, edges: List<Edge>): Pair<Int, List<Edge>> {
    val parent = IntArray(n) { it }
    fun find(x: Int): Int {
        var r = x
        while (parent[r] != r) {
            parent[r] = parent[parent[r]]
            r = parent[r]
        }
        return r
    }
    val sorted = edges.sortedBy { it.w }
    var total = 0
    val mst = mutableListOf<Edge>()
    for (e in sorted) {
        val ru = find(e.u)
        val rv = find(e.v)
        if (ru != rv) {
            parent[ru] = rv
            total += e.w
            mst.add(e)
        }
    }
    return total to mst
}

fun prim(n: Int, adj: List<List<Pair<Int, Int>>>, start: Int): Int {
    val inTree = BooleanArray(n)
    val dist = IntArray(n) { Int.MAX_VALUE }
    dist[start] = 0
    var total = 0
    for (k in 0 until n) {
        var u = -1
        for (i in 0 until n) {
            if (!inTree[i] && (u == -1 || dist[i] < dist[u])) u = i
        }
        if (u == -1) break
        inTree[u] = true
        total += dist[u]
        for ((v, w) in adj[u]) {
            if (!inTree[v] && w < dist[v]) dist[v] = w
        }
    }
    return total
}
''',
      'swift': r'''
struct Edge {
    let u: Int
    let v: Int
    let w: Int
}

func kruskal(n: Int, edges: [Edge]) -> (Int, [Edge]) {
    var parent = Array(0..<n)
    func find(_ x: Int) -> Int {
        var r = x
        while parent[r] != r {
            parent[r] = parent[parent[r]]
            r = parent[r]
        }
        return r
    }
    let sorted = edges.sorted { $0.w < $1.w }
    var total = 0
    var mst: [Edge] = []
    for e in sorted {
        let ru = find(e.u)
        let rv = find(e.v)
        if ru != rv {
            parent[ru] = rv
            total += e.w
            mst.append(e)
        }
    }
    return (total, mst)
}

func prim(n: Int, adj: [[(Int, Int)]], start: Int) -> Int {
    var inTree = Array(repeating: false, count: n)
    var dist = Array(repeating: Int.max, count: n)
    dist[start] = 0
    var total = 0
    for _ in 0..<n {
        var u = -1
        for i in 0..<n {
            if !inTree[i] && (u == -1 || dist[i] < dist[u]) { u = i }
        }
        if u == -1 { break }
        inTree[u] = true
        total += dist[u]
        for (v, w) in adj[u] {
            if !inTree[v] && w < dist[v] { dist[v] = w }
        }
    }
    return total
}
''',
    },
  ),
  CodeTemplate(
    id: 'sssp',
    title: '单源最短路径',
    english: 'Single-Source Shortest Path',
    summary: 'Dijkstra 与 Bellman-Ford',
    category: DemoCategory.graph,
    demoId: 'sssp',
    codes: <String, String>{
      'cpp': r'''
#include <vector>
#include <limits>
#include <utility>
using namespace std;

struct Edge { int u, v, w; };

pair<vector<int>, vector<int>> dijkstra(int n, const vector<Edge>& edges, int src) {
    vector<vector<pair<int,int>>> adj(n);
    for (auto& e : edges) adj[e.u].push_back({e.v, e.w});
    const int INF = numeric_limits<int>::max() / 4;
    vector<int> dist(n, INF), prev(n, -1);
    vector<bool> used(n, false);
    dist[src] = 0;
    for (int i = 0; i < n; i++) {
        int u = -1;
        for (int v = 0; v < n; v++)
            if (!used[v] && (u == -1 || dist[v] < dist[u])) u = v;
        if (u == -1 || dist[u] == INF) break;
        used[u] = true;
        for (auto& [v, w] : adj[u]) {
            if (dist[u] + w < dist[v]) {
                dist[v] = dist[u] + w;
                prev[v] = u;
            }
        }
    }
    return {dist, prev};
}

tuple<vector<int>, vector<int>, bool> bellmanFord(int n, const vector<Edge>& edges, int src) {
    const int INF = numeric_limits<int>::max() / 4;
    vector<int> dist(n, INF), prev(n, -1);
    dist[src] = 0;
    for (int i = 0; i < n - 1; i++) {
        bool changed = false;
        for (auto& e : edges) {
            if (dist[e.u] != INF && dist[e.u] + e.w < dist[e.v]) {
                dist[e.v] = dist[e.u] + e.w;
                prev[e.v] = e.u;
                changed = true;
            }
        }
        if (!changed) break;
    }
    for (auto& e : edges)
        if (dist[e.u] != INF && dist[e.u] + e.w < dist[e.v]) return {dist, prev, false};
    return {dist, prev, true};
}
''',
      'python': r'''
import heapq

def dijkstra(n, edges, src):
    adj = [[] for _ in range(n)]
    for u, v, w in edges:
        adj[u].append((v, w))
    inf = float('inf')
    dist = [inf] * n
    prev = [-1] * n
    dist[src] = 0
    pq = [(0, src)]
    while pq:
        d, u = heapq.heappop(pq)
        if d > dist[u]:
            continue
        for v, w in adj[u]:
            if d + w < dist[v]:
                dist[v] = d + w
                prev[v] = u
                heapq.heappush(pq, (dist[v], v))
    return dist, prev

def bellman_ford(n, edges, src):
    inf = float('inf')
    dist = [inf] * n
    prev = [-1] * n
    dist[src] = 0
    for _ in range(n - 1):
        changed = False
        for u, v, w in edges:
            if dist[u] != inf and dist[u] + w < dist[v]:
                dist[v] = dist[u] + w
                prev[v] = u
                changed = True
        if not changed:
            break
    for u, v, w in edges:
        if dist[u] != inf and dist[u] + w < dist[v]:
            return dist, prev, False
    return dist, prev, True
''',
      'java': r'''
import java.util.*;

class ShortestPath {
    static class Edge { int u, v, w; Edge(int u, int v, int w) { this.u = u; this.v = v; this.w = w; } }

    static int[][] dijkstra(int n, List<Edge> edges, int src) {
        List<List<Edge>> adj = new ArrayList<>();
        for (int i = 0; i < n; i++) adj.add(new ArrayList<>());
        for (Edge e : edges) adj.get(e.u).add(e);
        int INF = Integer.MAX_VALUE / 4;
        int[] dist = new int[n], prev = new int[n];
        boolean[] used = new boolean[n];
        Arrays.fill(dist, INF);
        Arrays.fill(prev, -1);
        dist[src] = 0;
        for (int i = 0; i < n; i++) {
            int u = -1;
            for (int v = 0; v < n; v++)
                if (!used[v] && (u == -1 || dist[v] < dist[u])) u = v;
            if (u == -1 || dist[u] == INF) break;
            used[u] = true;
            for (Edge e : adj.get(u)) {
                if (dist[u] + e.w < dist[e.v]) {
                    dist[e.v] = dist[u] + e.w;
                    prev[e.v] = u;
                }
            }
        }
        return new int[][]{dist, prev};
    }

    static Object[] bellmanFord(int n, List<Edge> edges, int src) {
        int INF = Integer.MAX_VALUE / 4;
        int[] dist = new int[n], prev = new int[n];
        Arrays.fill(dist, INF);
        Arrays.fill(prev, -1);
        dist[src] = 0;
        for (int i = 0; i < n - 1; i++) {
            boolean changed = false;
            for (Edge e : edges) {
                if (dist[e.u] != INF && dist[e.u] + e.w < dist[e.v]) {
                    dist[e.v] = dist[e.u] + e.w;
                    prev[e.v] = e.u;
                    changed = true;
                }
            }
            if (!changed) break;
        }
        for (Edge e : edges)
            if (dist[e.u] != INF && dist[e.u] + e.w < dist[e.v]) return new Object[]{dist, prev, false};
        return new Object[]{dist, prev, true};
    }
}
''',
      'javascript': r'''
function dijkstra(n, edges, src) {
  const adj = Array.from({ length: n }, () => []);
  for (const [u, v, w] of edges) adj[u].push([v, w]);
  const dist = Array(n).fill(Infinity);
  const prev = Array(n).fill(-1);
  const used = Array(n).fill(false);
  dist[src] = 0;
  for (let i = 0; i < n; i++) {
    let u = -1;
    for (let v = 0; v < n; v++) {
      if (!used[v] && (u === -1 || dist[v] < dist[u])) u = v;
    }
    if (u === -1 || dist[u] === Infinity) break;
    used[u] = true;
    for (const [v, w] of adj[u]) {
      if (dist[u] + w < dist[v]) {
        dist[v] = dist[u] + w;
        prev[v] = u;
      }
    }
  }
  return { dist, prev };
}

function bellmanFord(n, edges, src) {
  const dist = Array(n).fill(Infinity);
  const prev = Array(n).fill(-1);
  dist[src] = 0;
  for (let i = 0; i < n - 1; i++) {
    let changed = false;
    for (const [u, v, w] of edges) {
      if (dist[u] !== Infinity && dist[u] + w < dist[v]) {
        dist[v] = dist[u] + w;
        prev[v] = u;
        changed = true;
      }
    }
    if (!changed) break;
  }
  for (const [u, v, w] of edges) {
    if (dist[u] !== Infinity && dist[u] + w < dist[v]) return { dist, prev, ok: false };
  }
  return { dist, prev, ok: true };
}
''',
      'go': r'''
package main

import "math"

type Edge struct{ u, v, w int }

func dijkstra(n int, edges []Edge, src int) ([]int, []int) {
	adj := make([][]Edge, n)
	for _, e := range edges {
		adj[e.u] = append(adj[e.u], e)
	}
	dist := make([]int, n)
	prev := make([]int, n)
	for i := range dist {
		dist[i] = math.MaxInt32
		prev[i] = -1
	}
	dist[src] = 0
	used := make([]bool, n)
	for i := 0; i < n; i++ {
		u := -1
		for v := 0; v < n; v++ {
			if !used[v] && (u == -1 || dist[v] < dist[u]) {
				u = v
			}
		}
		if u == -1 || dist[u] == math.MaxInt32 {
			break
		}
		used[u] = true
		for _, e := range adj[u] {
			if dist[u]+e.w < dist[e.v] {
				dist[e.v] = dist[u] + e.w
				prev[e.v] = u
			}
		}
	}
	return dist, prev
}

func bellmanFord(n int, edges []Edge, src int) ([]int, []int, bool) {
	dist := make([]int, n)
	prev := make([]int, n)
	for i := range dist {
		dist[i] = math.MaxInt32
		prev[i] = -1
	}
	dist[src] = 0
	for i := 0; i < n-1; i++ {
		changed := false
		for _, e := range edges {
			if dist[e.u] != math.MaxInt32 && dist[e.u]+e.w < dist[e.v] {
				dist[e.v] = dist[e.u] + e.w
				prev[e.v] = e.u
				changed = true
			}
		}
		if !changed {
			break
		}
	}
	for _, e := range edges {
		if dist[e.u] != math.MaxInt32 && dist[e.u]+e.w < dist[e.v] {
			return dist, prev, false
		}
	}
	return dist, prev, true
}
''',
      'php': r'''
<?php
function dijkstra($n, $edges, $src) {
    $adj = array_fill(0, $n, []);
    foreach ($edges as $e) {
        $adj[$e[0]][] = [$e[1], $e[2]];
    }
    $dist = array_fill(0, $n, PHP_INT_MAX);
    $prev = array_fill(0, $n, -1);
    $dist[$src] = 0;
    $used = array_fill(0, $n, false);
    for ($i = 0; $i < $n; $i++) {
        $u = -1;
        for ($v = 0; $v < $n; $v++) {
            if (!$used[$v] && ($u == -1 || $dist[$v] < $dist[$u])) {
                $u = $v;
            }
        }
        if ($u == -1 || $dist[$u] == PHP_INT_MAX) break;
        $used[$u] = true;
        foreach ($adj[$u] as $e) {
            if ($dist[$u] + $e[1] < $dist[$e[0]]) {
                $dist[$e[0]] = $dist[$u] + $e[1];
                $prev[$e[0]] = $u;
            }
        }
    }
    return [$dist, $prev];
}

function bellmanFord($n, $edges, $src) {
    $dist = array_fill(0, $n, PHP_INT_MAX);
    $prev = array_fill(0, $n, -1);
    $dist[$src] = 0;
    for ($i = 0; $i < $n - 1; $i++) {
        $changed = false;
        foreach ($edges as $e) {
            if ($dist[$e[0]] != PHP_INT_MAX && $dist[$e[0]] + $e[2] < $dist[$e[1]]) {
                $dist[$e[1]] = $dist[$e[0]] + $e[2];
                $prev[$e[1]] = $e[0];
                $changed = true;
            }
        }
        if (!$changed) break;
    }
    foreach ($edges as $e) {
        if ($dist[$e[0]] != PHP_INT_MAX && $dist[$e[0]] + $e[2] < $dist[$e[1]]) {
            return [$dist, $prev, false];
        }
    }
    return [$dist, $prev, true];
}
''',
      'typescript': r'''
type Edge = [number, number, number];

function dijkstra(n: number, edges: Edge[], src: number): { dist: number[]; prev: number[] } {
  const adj: [number, number][][] = Array.from({ length: n }, () => []);
  for (const [u, v, w] of edges) adj[u].push([v, w]);
  const dist = Array(n).fill(Infinity);
  const prev = Array(n).fill(-1);
  const used = Array(n).fill(false);
  dist[src] = 0;
  for (let i = 0; i < n; i++) {
    let u = -1;
    for (let v = 0; v < n; v++) {
      if (!used[v] && (u === -1 || dist[v] < dist[u])) u = v;
    }
    if (u === -1 || dist[u] === Infinity) break;
    used[u] = true;
    for (const [v, w] of adj[u]) {
      if (dist[u] + w < dist[v]) {
        dist[v] = dist[u] + w;
        prev[v] = u;
      }
    }
  }
  return { dist, prev };
}

function bellmanFord(n: number, edges: Edge[], src: number): { dist: number[]; prev: number[]; ok: boolean } {
  const dist = Array(n).fill(Infinity);
  const prev = Array(n).fill(-1);
  dist[src] = 0;
  for (let i = 0; i < n - 1; i++) {
    let changed = false;
    for (const [u, v, w] of edges) {
      if (dist[u] !== Infinity && dist[u] + w < dist[v]) {
        dist[v] = dist[u] + w;
        prev[v] = u;
        changed = true;
      }
    }
    if (!changed) break;
  }
  for (const [u, v, w] of edges) {
    if (dist[u] !== Infinity && dist[u] + w < dist[v]) return { dist, prev, ok: false };
  }
  return { dist, prev, ok: true };
}
''',
      'ruby': r'''
def dijkstra(n, edges, src)
  adj = Array.new(n) { [] }
  edges.each { |u, v, w| adj[u] << [v, w] }
  dist = Array.new(n, Float::INFINITY)
  prev = Array.new(n, -1)
  used = Array.new(n, false)
  dist[src] = 0
  n.times do
    u = -1
    n.times do |v|
      u = v if !used[v] && (u == -1 || dist[v] < dist[u])
    end
    break if u == -1 || dist[u] == Float::INFINITY
    used[u] = true
    adj[u].each do |v, w|
      if dist[u] + w < dist[v]
        dist[v] = dist[u] + w
        prev[v] = u
      end
    end
  end
  [dist, prev]
end

def bellman_ford(n, edges, src)
  dist = Array.new(n, Float::INFINITY)
  prev = Array.new(n, -1)
  dist[src] = 0
  (n - 1).times do
    changed = false
    edges.each do |u, v, w|
      if dist[u] != Float::INFINITY && dist[u] + w < dist[v]
        dist[v] = dist[u] + w
        prev[v] = u
        changed = true
      end
    end
    break unless changed
  end
  edges.each do |u, v, w|
    return [dist, prev, false] if dist[u] != Float::INFINITY && dist[u] + w < dist[v]
  end
  [dist, prev, true]
end
''',
      'rust': r'''
const INF: i64 = i64::MAX / 4;

fn dijkstra(n: usize, edges: &[(usize, usize, i64)], src: usize) -> (Vec<i64>, Vec<i64>) {
    let mut adj: Vec<Vec<(usize, i64)>> = vec![Vec::new(); n];
    for &(u, v, w) in edges {
        adj[u].push((v, w));
    }
    let mut dist = vec![INF; n];
    let mut prev = vec![-1i64; n];
    let mut used = vec![false; n];
    dist[src] = 0;
    for _ in 0..n {
        let mut u: Option<usize> = None;
        for v in 0..n {
            if !used[v] && (u.is_none() || dist[v] < dist[u.unwrap()]) {
                u = Some(v);
            }
        }
        let u = match u {
            Some(x) if dist[x] < INF => x,
            _ => break,
        };
        used[u] = true;
        for &(v, w) in &adj[u] {
            if dist[u] + w < dist[v] {
                dist[v] = dist[u] + w;
                prev[v] = u as i64;
            }
        }
    }
    (dist, prev)
}

fn bellman_ford(n: usize, edges: &[(usize, usize, i64)], src: usize) -> (Vec<i64>, Vec<i64>, bool) {
    let mut dist = vec![INF; n];
    let mut prev = vec![-1i64; n];
    dist[src] = 0;
    for _ in 0..n.saturating_sub(1) {
        let mut changed = false;
        for &(u, v, w) in edges {
            if dist[u] < INF && dist[u] + w < dist[v] {
                dist[v] = dist[u] + w;
                prev[v] = u as i64;
                changed = true;
            }
        }
        if !changed {
            break;
        }
    }
    for &(u, v, w) in edges {
        if dist[u] < INF && dist[u] + w < dist[v] {
            return (dist, prev, false);
        }
    }
    (dist, prev, true)
}
''',
      'kotlin': r'''
data class Edge(val u: Int, val v: Int, val w: Int)

fun dijkstra(n: Int, edges: List<Edge>, src: Int): Pair<IntArray, IntArray> {
    val adj = Array(n) { mutableListOf<Edge>() }
    for (e in edges) adj[e.u].add(e)
    val dist = IntArray(n) { Int.MAX_VALUE }
    val prev = IntArray(n) { -1 }
    val used = BooleanArray(n)
    dist[src] = 0
    for (i in 0 until n) {
        var u = -1
        for (v in 0 until n) {
            if (!used[v] && (u == -1 || dist[v] < dist[u])) u = v
        }
        if (u == -1 || dist[u] == Int.MAX_VALUE) break
        used[u] = true
        for (e in adj[u]) {
            if (dist[u] + e.w < dist[e.v]) {
                dist[e.v] = dist[u] + e.w
                prev[e.v] = u
            }
        }
    }
    return dist to prev
}

fun bellmanFord(n: Int, edges: List<Edge>, src: Int): Triple<IntArray, IntArray, Boolean> {
    val dist = IntArray(n) { Int.MAX_VALUE }
    val prev = IntArray(n) { -1 }
    dist[src] = 0
    for (i in 0 until n - 1) {
        var changed = false
        for (e in edges) {
            if (dist[e.u] != Int.MAX_VALUE && dist[e.u] + e.w < dist[e.v]) {
                dist[e.v] = dist[e.u] + e.w
                prev[e.v] = e.u
                changed = true
            }
        }
        if (!changed) break
    }
    for (e in edges) {
        if (dist[e.u] != Int.MAX_VALUE && dist[e.u] + e.w < dist[e.v]) {
            return Triple(dist, prev, false)
        }
    }
    return Triple(dist, prev, true)
}
''',
      'swift': r'''
struct Edge { let u: Int; let v: Int; let w: Int }

func dijkstra(_ n: Int, _ edges: [Edge], _ src: Int) -> ([Int], [Int]) {
    var adj = [[Edge]](repeating: [], count: n)
    for e in edges { adj[e.u].append(e) }
    let inf = Int.max / 4
    var dist = [Int](repeating: inf, count: n)
    var prev = [Int](repeating: -1, count: n)
    var used = [Bool](repeating: false, count: n)
    dist[src] = 0
    for _ in 0..<n {
        var u = -1
        for v in 0..<n {
            if !used[v] && (u == -1 || dist[v] < dist[u]) { u = v }
        }
        if u == -1 || dist[u] == inf { break }
        used[u] = true
        for e in adj[u] {
            if dist[u] + e.w < dist[e.v] {
                dist[e.v] = dist[u] + e.w
                prev[e.v] = u
            }
        }
    }
    return (dist, prev)
}

func bellmanFord(_ n: Int, _ edges: [Edge], _ src: Int) -> ([Int], [Int], Bool) {
    let inf = Int.max / 4
    var dist = [Int](repeating: inf, count: n)
    var prev = [Int](repeating: -1, count: n)
    dist[src] = 0
    for _ in 0..<max(0, n - 1) {
        var changed = false
        for e in edges {
            if dist[e.u] != inf && dist[e.u] + e.w < dist[e.v] {
                dist[e.v] = dist[e.u] + e.w
                prev[e.v] = e.u
                changed = true
            }
        }
        if !changed { break }
    }
    for e in edges {
        if dist[e.u] != inf && dist[e.u] + e.w < dist[e.v] {
            return (dist, prev, false)
        }
    }
    return (dist, prev, true)
}
''',
    },
  ),
  CodeTemplate(
    id: 'max-flow',
    title: '最大流',
    english: 'Maximum Flow',
    summary: 'Edmonds-Karp 增广路',
    category: DemoCategory.graph,
    demoId: 'max-flow',
    codes: <String, String>{
      'cpp': r'''
#include <vector>
#include <queue>
#include <algorithm>
#include <climits>

int maxFlow(std::vector<std::vector<int>>& cap, int s, int t) {
    int n = cap.size();
    int flow = 0;
    while (true) {
        std::vector<int> parent(n, -1);
        parent[s] = s;
        std::queue<int> q;
        q.push(s);
        while (!q.empty() && parent[t] == -1) {
            int u = q.front();
            q.pop();
            for (int v = 0; v < n; v++) {
                if (parent[v] == -1 && cap[u][v] > 0) {
                    parent[v] = u;
                    q.push(v);
                }
            }
        }
        if (parent[t] == -1) break;
        int bottleneck = INT_MAX;
        for (int v = t; v != s; v = parent[v]) {
            int u = parent[v];
            bottleneck = std::min(bottleneck, cap[u][v]);
        }
        for (int v = t; v != s; v = parent[v]) {
            int u = parent[v];
            cap[u][v] -= bottleneck;
            cap[v][u] += bottleneck;
        }
        flow += bottleneck;
    }
    return flow;
}
''',
      'python': r'''
from collections import deque

def max_flow(cap, s, t):
    n = len(cap)
    flow = 0
    while True:
        parent = [-1] * n
        parent[s] = s
        q = deque([s])
        while q and parent[t] == -1:
            u = q.popleft()
            for v in range(n):
                if parent[v] == -1 and cap[u][v] > 0:
                    parent[v] = u
                    q.append(v)
        if parent[t] == -1:
            break
        bottleneck = float('inf')
        v = t
        while v != s:
            u = parent[v]
            bottleneck = min(bottleneck, cap[u][v])
            v = u
        v = t
        while v != s:
            u = parent[v]
            cap[u][v] -= bottleneck
            cap[v][u] += bottleneck
            v = u
        flow += bottleneck
    return flow
''',
      'java': r'''
import java.util.*;

public class MaxFlow {
    public static int maxFlow(int[][] cap, int s, int t) {
        int n = cap.length;
        int flow = 0;
        while (true) {
            int[] parent = new int[n];
            Arrays.fill(parent, -1);
            parent[s] = s;
            ArrayDeque<Integer> q = new ArrayDeque<>();
            q.add(s);
            while (!q.isEmpty() && parent[t] == -1) {
                int u = q.poll();
                for (int v = 0; v < n; v++) {
                    if (parent[v] == -1 && cap[u][v] > 0) {
                        parent[v] = u;
                        q.add(v);
                    }
                }
            }
            if (parent[t] == -1) break;
            int bottleneck = Integer.MAX_VALUE;
            for (int v = t; v != s; v = parent[v]) {
                int u = parent[v];
                bottleneck = Math.min(bottleneck, cap[u][v]);
            }
            for (int v = t; v != s; v = parent[v]) {
                int u = parent[v];
                cap[u][v] -= bottleneck;
                cap[v][u] += bottleneck;
            }
            flow += bottleneck;
        }
        return flow;
    }
}
''',
      'javascript': r'''
function maxFlow(cap, s, t) {
  const n = cap.length;
  let flow = 0;
  while (true) {
    const parent = new Array(n).fill(-1);
    parent[s] = s;
    const queue = [s];
    let head = 0;
    while (head < queue.length && parent[t] === -1) {
      const u = queue[head++];
      for (let v = 0; v < n; v++) {
        if (parent[v] === -1 && cap[u][v] > 0) {
          parent[v] = u;
          queue.push(v);
        }
      }
    }
    if (parent[t] === -1) break;
    let bottleneck = Infinity;
    for (let v = t; v !== s; v = parent[v]) {
      const u = parent[v];
      bottleneck = Math.min(bottleneck, cap[u][v]);
    }
    for (let v = t; v !== s; v = parent[v]) {
      const u = parent[v];
      cap[u][v] -= bottleneck;
      cap[v][u] += bottleneck;
    }
    flow += bottleneck;
  }
  return flow;
}
''',
      'go': r'''
package main

func maxFlow(cap [][]int, s, t int) int {
	n := len(cap)
	flow := 0
	for {
		parent := make([]int, n)
		for i := range parent {
			parent[i] = -1
		}
		parent[s] = s
		queue := []int{s}
		for len(queue) > 0 && parent[t] == -1 {
			u := queue[0]
			queue = queue[1:]
			for v := 0; v < n; v++ {
				if parent[v] == -1 && cap[u][v] > 0 {
					parent[v] = u
					queue = append(queue, v)
				}
			}
		}
		if parent[t] == -1 {
			break
		}
		bottleneck := 1 << 30
		for v := t; v != s; v = parent[v] {
			u := parent[v]
			if cap[u][v] < bottleneck {
				bottleneck = cap[u][v]
			}
		}
		for v := t; v != s; v = parent[v] {
			u := parent[v]
			cap[u][v] -= bottleneck
			cap[v][u] += bottleneck
		}
		flow += bottleneck
	}
	return flow
}
''',
      'php': r'''
<?php
function maxFlow(array $cap, int $s, int $t): int {
    $n = count($cap);
    $flow = 0;
    while (true) {
        $parent = array_fill(0, $n, -1);
        $parent[$s] = $s;
        $queue = [$s];
        $head = 0;
        while ($head < count($queue) && $parent[$t] === -1) {
            $u = $queue[$head++];
            for ($v = 0; $v < $n; $v++) {
                if ($parent[$v] === -1 && $cap[$u][$v] > 0) {
                    $parent[$v] = $u;
                    $queue[] = $v;
                }
            }
        }
        if ($parent[$t] === -1) break;
        $bottleneck = PHP_INT_MAX;
        for ($v = $t; $v !== $s; $v = $parent[$v]) {
            $u = $parent[$v];
            $bottleneck = min($bottleneck, $cap[$u][$v]);
        }
        for ($v = $t; $v !== $s; $v = $parent[$v]) {
            $u = $parent[$v];
            $cap[$u][$v] -= $bottleneck;
            $cap[$v][$u] += $bottleneck;
        }
        $flow += $bottleneck;
    }
    return $flow;
}
''',
      'typescript': r'''
function maxFlow(cap: number[][], s: number, t: number): number {
  const n = cap.length;
  let flow = 0;
  while (true) {
    const parent: number[] = new Array(n).fill(-1);
    parent[s] = s;
    const queue: number[] = [s];
    let head = 0;
    while (head < queue.length && parent[t] === -1) {
      const u = queue[head++];
      for (let v = 0; v < n; v++) {
        if (parent[v] === -1 && cap[u][v] > 0) {
          parent[v] = u;
          queue.push(v);
        }
      }
    }
    if (parent[t] === -1) break;
    let bottleneck = Infinity;
    for (let v = t; v !== s; v = parent[v]) {
      const u = parent[v];
      bottleneck = Math.min(bottleneck, cap[u][v]);
    }
    for (let v = t; v !== s; v = parent[v]) {
      const u = parent[v];
      cap[u][v] -= bottleneck;
      cap[v][u] += bottleneck;
    }
    flow += bottleneck;
  }
  return flow;
}
''',
      'ruby': r'''
def max_flow(cap, s, t)
  n = cap.length
  flow = 0
  loop do
    parent = Array.new(n, -1)
    parent[s] = s
    queue = [s]
    head = 0
    while head < queue.length && parent[t] == -1
      u = queue[head]
      head += 1
      (0...n).each do |v|
        if parent[v] == -1 && cap[u][v] > 0
          parent[v] = u
          queue << v
        end
      end
    end
    break if parent[t] == -1
    bottleneck = Float::INFINITY
    v = t
    while v != s
      u = parent[v]
      bottleneck = [bottleneck, cap[u][v]].min
      v = u
    end
    v = t
    while v != s
      u = parent[v]
      cap[u][v] -= bottleneck
      cap[v][u] += bottleneck
      v = u
    end
    flow += bottleneck
  end
  flow
end
''',
      'rust': r'''
fn max_flow(cap: &mut Vec<Vec<i32>>, s: usize, t: usize) -> i32 {
    let n = cap.len();
    let mut flow = 0;
    loop {
        let mut parent = vec![-1i32; n];
        parent[s] = s as i32;
        let mut queue = vec![s];
        let mut head = 0;
        while head < queue.len() && parent[t] == -1 {
            let u = queue[head];
            head += 1;
            for v in 0..n {
                if parent[v] == -1 && cap[u][v] > 0 {
                    parent[v] = u as i32;
                    queue.push(v);
                }
            }
        }
        if parent[t] == -1 {
            break;
        }
        let mut bottleneck = i32::MAX;
        let mut v = t;
        while v != s {
            let u = parent[v] as usize;
            bottleneck = bottleneck.min(cap[u][v]);
            v = u;
        }
        let mut v = t;
        while v != s {
            let u = parent[v] as usize;
            cap[u][v] -= bottleneck;
            cap[v][u] += bottleneck;
            v = u;
        }
        flow += bottleneck;
    }
    flow
}
''',
      'kotlin': r'''
fun maxFlow(cap: Array<IntArray>, s: Int, t: Int): Int {
    val n = cap.size
    var flow = 0
    while (true) {
        val parent = IntArray(n) { -1 }
        parent[s] = s
        val queue = ArrayDeque<Int>()
        queue.add(s)
        while (queue.isNotEmpty() && parent[t] == -1) {
            val u = queue.removeFirst()
            for (v in 0 until n) {
                if (parent[v] == -1 && cap[u][v] > 0) {
                    parent[v] = u
                    queue.add(v)
                }
            }
        }
        if (parent[t] == -1) break
        var bottleneck = Int.MAX_VALUE
        var v = t
        while (v != s) {
            val u = parent[v]
            bottleneck = minOf(bottleneck, cap[u][v])
            v = u
        }
        v = t
        while (v != s) {
            val u = parent[v]
            cap[u][v] -= bottleneck
            cap[v][u] += bottleneck
            v = u
        }
        flow += bottleneck
    }
    return flow
}
''',
      'swift': r'''
func maxFlow(_ cap: inout [[Int]], _ s: Int, _ t: Int) -> Int {
    let n = cap.count
    var flow = 0
    while true {
        var parent = [Int](repeating: -1, count: n)
        parent[s] = s
        var queue = [s]
        var head = 0
        while head < queue.count && parent[t] == -1 {
            let u = queue[head]
            head += 1
            for v in 0..<n {
                if parent[v] == -1 && cap[u][v] > 0 {
                    parent[v] = u
                    queue.append(v)
                }
            }
        }
        if parent[t] == -1 { break }
        var bottleneck = Int.max
        var v = t
        while v != s {
            let u = parent[v]
            bottleneck = min(bottleneck, cap[u][v])
            v = u
        }
        v = t
        while v != s {
            let u = parent[v]
            cap[u][v] -= bottleneck
            cap[v][u] += bottleneck
            v = u
        }
        flow += bottleneck
    }
    return flow
}
''',
    },
  ),
  CodeTemplate(
    id: 'bipartite-matching',
    title: '二分图匹配',
    english: 'Bipartite Matching',
    summary: 'Kuhn 算法寻找最大匹配',
    category: DemoCategory.graph,
    demoId: 'bipartite-matching',
    codes: <String, String>{
      'cpp': r'''
#include <vector>
using namespace std;

bool dfs(int u, const vector<vector<int>>& adj, vector<int>& matchR, vector<bool>& seen) {
    for (int v : adj[u]) {
        if (seen[v]) continue;
        seen[v] = true;
        if (matchR[v] == -1 || dfs(matchR[v], adj, matchR, seen)) {
            matchR[v] = u;
            return true;
        }
    }
    return false;
}

int kuhnMatch(const vector<vector<int>>& adj, int nLeft, int nRight, vector<int>& matchR) {
    matchR.assign(nRight, -1);
    int count = 0;
    for (int u = 0; u < nLeft; u++) {
        vector<bool> seen(nRight, false);
        if (dfs(u, adj, matchR, seen)) count++;
    }
    return count;
}
''',
      'python': r'''
def kuhn_match(adj, n_left, n_right):
    match_r = [-1] * n_right
    def dfs(u, seen):
        for v in adj[u]:
            if seen[v]:
                continue
            seen[v] = True
            if match_r[v] == -1 or dfs(match_r[v], seen):
                match_r[v] = u
                return True
        return False
    count = 0
    for u in range(n_left):
        seen = [False] * n_right
        if dfs(u, seen):
            count += 1
    return count, match_r
''',
      'java': r'''
import java.util.*;

public class KuhnMatching {
    private static boolean dfs(int u, List<List<Integer>> adj, int[] matchR, boolean[] seen) {
        for (int v : adj.get(u)) {
            if (seen[v]) continue;
            seen[v] = true;
            if (matchR[v] == -1 || dfs(matchR[v], adj, matchR, seen)) {
                matchR[v] = u;
                return true;
            }
        }
        return false;
    }
    public static int kuhnMatch(List<List<Integer>> adj, int nLeft, int nRight, int[] matchR) {
        Arrays.fill(matchR, -1);
        int count = 0;
        for (int u = 0; u < nLeft; u++) {
            boolean[] seen = new boolean[nRight];
            if (dfs(u, adj, matchR, seen)) count++;
        }
        return count;
    }
}
''',
      'javascript': r'''
function kuhnMatch(adj, nLeft, nRight) {
  const matchR = new Array(nRight).fill(-1);
  function dfs(u, seen) {
    for (const v of adj[u]) {
      if (seen[v]) continue;
      seen[v] = true;
      if (matchR[v] === -1 || dfs(matchR[v], seen)) {
        matchR[v] = u;
        return true;
      }
    }
    return false;
  }
  let count = 0;
  for (let u = 0; u < nLeft; u++) {
    const seen = new Array(nRight).fill(false);
    if (dfs(u, seen)) count++;
  }
  return { count, matchR };
}
''',
      'go': r'''
package main

func kuhnMatch(adj [][]int, nLeft, nRight int) (int, []int) {
	matchR := make([]int, nRight)
	for i := range matchR {
		matchR[i] = -1
	}
	var dfs func(u int, seen []bool) bool
	dfs = func(u int, seen []bool) bool {
		for _, v := range adj[u] {
			if seen[v] {
				continue
			}
			seen[v] = true
			if matchR[v] == -1 || dfs(matchR[v], seen) {
				matchR[v] = u
				return true
			}
		}
		return false
	}
	count := 0
	for u := 0; u < nLeft; u++ {
		seen := make([]bool, nRight)
		if dfs(u, seen) {
			count++
		}
	}
	return count, matchR
}
''',
      'php': r'''
<?php
function kuhnMatch($adj, $nLeft, $nRight) {
    $matchR = array_fill(0, $nRight, -1);
    $dfs = function($u, &$seen) use (&$dfs, &$matchR, $adj) {
        foreach ($adj[$u] as $v) {
            if ($seen[$v]) continue;
            $seen[$v] = true;
            if ($matchR[$v] === -1 || $dfs($matchR[$v], $seen)) {
                $matchR[$v] = $u;
                return true;
            }
        }
        return false;
    };
    $count = 0;
    for ($u = 0; $u < $nLeft; $u++) {
        $seen = array_fill(0, $nRight, false);
        if ($dfs($u, $seen)) $count++;
    }
    return [$count, $matchR];
}
''',
      'typescript': r'''
function kuhnMatch(adj: number[][], nLeft: number, nRight: number): { count: number; matchR: number[] } {
  const matchR: number[] = new Array(nRight).fill(-1);
  function dfs(u: number, seen: boolean[]): boolean {
    for (const v of adj[u]) {
      if (seen[v]) continue;
      seen[v] = true;
      if (matchR[v] === -1 || dfs(matchR[v], seen)) {
        matchR[v] = u;
        return true;
      }
    }
    return false;
  }
  let count = 0;
  for (let u = 0; u < nLeft; u++) {
    const seen: boolean[] = new Array(nRight).fill(false);
    if (dfs(u, seen)) count++;
  }
  return { count, matchR };
}
''',
      'ruby': r'''
def kuhn_match(adj, n_left, n_right)
  match_r = Array.new(n_right, -1)
  dfs = lambda do |u, seen|
    adj[u].each do |v|
      next if seen[v]
      seen[v] = true
      if match_r[v] == -1 || dfs.call(match_r[v], seen)
        match_r[v] = u
        return true
      end
    end
    false
  end
  count = 0
  n_left.times do |u|
    seen = Array.new(n_right, false)
    count += 1 if dfs.call(u, seen)
  end
  [count, match_r]
end
''',
      'rust': r'''
fn kuhn_match(adj: &Vec<Vec<usize>>, n_left: usize, n_right: usize) -> (usize, Vec<i32>) {
    let mut match_r = vec![-1i32; n_right];
    fn dfs(u: usize, adj: &Vec<Vec<usize>>, match_r: &mut Vec<i32>, seen: &mut Vec<bool>) -> bool {
        for &v in &adj[u] {
            if seen[v] { continue; }
            seen[v] = true;
            if match_r[v] == -1 || dfs(match_r[v] as usize, adj, match_r, seen) {
                match_r[v] = u as i32;
                return true;
            }
        }
        false
    }
    let mut count = 0;
    for u in 0..n_left {
        let mut seen = vec![false; n_right];
        if dfs(u, adj, &mut match_r, &mut seen) { count += 1; }
    }
    (count, match_r)
}
''',
      'kotlin': r'''
fun kuhnMatch(adj: List<List<Int>>, nLeft: Int, nRight: Int): Pair<Int, IntArray> {
    val matchR = IntArray(nRight) { -1 }
    fun dfs(u: Int, seen: BooleanArray): Boolean {
        for (v in adj[u]) {
            if (seen[v]) continue
            seen[v] = true
            if (matchR[v] == -1 || dfs(matchR[v], seen)) {
                matchR[v] = u
                return true
            }
        }
        return false
    }
    var count = 0
    for (u in 0 until nLeft) {
        val seen = BooleanArray(nRight)
        if (dfs(u, seen)) count++
    }
    return Pair(count, matchR)
}
''',
      'swift': r'''
func kuhnMatch(_ adj: [[Int]], _ nLeft: Int, _ nRight: Int) -> (Int, [Int]) {
    var matchR = [Int](repeating: -1, count: nRight)
    func dfs(_ u: Int, _ seen: inout [Bool]) -> Bool {
        for v in adj[u] {
            if seen[v] { continue }
            seen[v] = true
            if matchR[v] == -1 || dfs(matchR[v], &seen) {
                matchR[v] = u
                return true
            }
        }
        return false
    }
    var count = 0
    for u in 0..<nLeft {
        var seen = [Bool](repeating: false, count: nRight)
        if dfs(u, &seen) { count += 1 }
    }
    return (count, matchR)
}
''',
    },
  ),
  CodeTemplate(
    id: 'mvc',
    title: '最小顶点覆盖',
    english: 'Minimum Vertex Cover',
    summary: '枚举子集，覆盖所有边',
    category: DemoCategory.graph,
    demoId: 'mvc',
    codes: <String, String>{
      'cpp': r'''
#include <vector>
#include <utility>
#include <algorithm>
using namespace std;

int minVertexCoverBrute(int n, const vector<pair<int,int>>& edges) {
    int best = n;
    for (int mask = 0; mask < (1 << n); mask++) {
        int cnt = __builtin_popcount(mask);
        if (cnt >= best) continue;
        bool ok = true;
        for (auto& e : edges) {
            if (!(mask & (1 << e.first)) && !(mask & (1 << e.second))) { ok = false; break; }
        }
        if (ok) best = cnt;
    }
    return best;
}

bool dfsMatch(int u, const vector<vector<int>>& adj, vector<int>& match, vector<bool>& seen) {
    for (int v : adj[u]) {
        if (seen[v]) continue;
        seen[v] = true;
        if (match[v] == -1 || dfsMatch(match[v], adj, match, seen)) { match[v] = u; return true; }
    }
    return false;
}

int konigBipartite(int n, const vector<vector<int>>& adj) {
    vector<int> match(n, -1);
    int res = 0;
    for (int u = 0; u < n; u++) {
        vector<bool> seen(n, false);
        if (dfsMatch(u, adj, match, seen)) res++;
    }
    return res;
}
''',
      'python': r'''
def min_vertex_cover_brute(n, edges):
    best = n
    for mask in range(1 << n):
        cnt = bin(mask).count('1')
        if cnt >= best:
            continue
        if all((mask >> u) & 1 or (mask >> v) & 1 for u, v in edges):
            best = cnt
    return best

def konig_bipartite(n, adj):
    match = [-1] * n
    def dfs(u, seen):
        for v in adj[u]:
            if seen[v]:
                continue
            seen[v] = True
            if match[v] == -1 or dfs(match[v], seen):
                match[v] = u
                return True
        return False
    res = 0
    for u in range(n):
        if dfs(u, [False] * n):
            res += 1
    return res
''',
      'java': r'''
import java.util.*;

public class MinVertexCover {
    public static int brute(int n, int[][] edges) {
        int best = n;
        for (int mask = 0; mask < (1 << n); mask++) {
            int cnt = Integer.bitCount(mask);
            if (cnt >= best) continue;
            boolean ok = true;
            for (int[] e : edges) {
                if ((mask & (1 << e[0])) == 0 && (mask & (1 << e[1])) == 0) { ok = false; break; }
            }
            if (ok) best = cnt;
        }
        return best;
    }

    private static boolean dfs(int u, List<List<Integer>> adj, int[] match, boolean[] seen) {
        for (int v : adj.get(u)) {
            if (seen[v]) continue;
            seen[v] = true;
            if (match[v] == -1 || dfs(match[v], adj, match, seen)) { match[v] = u; return true; }
        }
        return false;
    }

    public static int konig(int n, List<List<Integer>> adj) {
        int[] match = new int[n];
        Arrays.fill(match, -1);
        int res = 0;
        for (int u = 0; u < n; u++) {
            if (dfs(u, adj, match, new boolean[n])) res++;
        }
        return res;
    }
}
''',
      'javascript': r'''
function minVertexCoverBrute(n, edges) {
  let best = n;
  for (let mask = 0; mask < (1 << n); mask++) {
    let cnt = 0;
    for (let i = 0; i < n; i++) if (mask & (1 << i)) cnt++;
    if (cnt >= best) continue;
    let ok = true;
    for (const [u, v] of edges) {
      if (!(mask & (1 << u)) && !(mask & (1 << v))) { ok = false; break; }
    }
    if (ok) best = cnt;
  }
  return best;
}

function konigBipartite(n, adj) {
  const match = new Array(n).fill(-1);
  function dfs(u, seen) {
    for (const v of adj[u]) {
      if (seen[v]) continue;
      seen[v] = true;
      if (match[v] === -1 || dfs(match[v], seen)) { match[v] = u; return true; }
    }
    return false;
  }
  let res = 0;
  for (let u = 0; u < n; u++) {
    if (dfs(u, new Array(n).fill(false))) res++;
  }
  return res;
}
''',
      'go': r'''
package main

func minVertexCoverBrute(n int, edges [][2]int) int {
	best := n
	for mask := 0; mask < (1 << n); mask++ {
		cnt := 0
		for i := 0; i < n; i++ {
			if mask&(1<<i) != 0 {
				cnt++
			}
		}
		if cnt >= best {
			continue
		}
		ok := true
		for _, e := range edges {
			if mask&(1<<e[0]) == 0 && mask&(1<<e[1]) == 0 {
				ok = false
				break
			}
		}
		if ok {
			best = cnt
		}
	}
	return best
}

func konigBipartite(n int, adj [][]int) int {
	match := make([]int, n)
	for i := range match {
		match[i] = -1
	}
	var dfs func(u int, seen []bool) bool
	dfs = func(u int, seen []bool) bool {
		for _, v := range adj[u] {
			if seen[v] {
				continue
			}
			seen[v] = true
			if match[v] == -1 || dfs(match[v], seen) {
				match[v] = u
				return true
			}
		}
		return false
	}
	res := 0
	for u := 0; u < n; u++ {
		if dfs(u, make([]bool, n)) {
			res++
		}
	}
	return res
}
''',
      'php': r'''
<?php
function minVertexCoverBrute($n, $edges) {
    $best = $n;
    for ($mask = 0; $mask < (1 << $n); $mask++) {
        $cnt = 0;
        for ($i = 0; $i < $n; $i++) {
            if ($mask & (1 << $i)) $cnt++;
        }
        if ($cnt >= $best) continue;
        $ok = true;
        foreach ($edges as $e) {
            if (!($mask & (1 << $e[0])) && !($mask & (1 << $e[1]))) {
                $ok = false;
                break;
            }
        }
        if ($ok) $best = $cnt;
    }
    return $best;
}

function konigBipartite($n, $adj) {
    $match = array_fill(0, $n, -1);
    $dfs = function ($u, &$seen) use (&$dfs, &$match, $adj) {
        foreach ($adj[$u] as $v) {
            if ($seen[$v]) continue;
            $seen[$v] = true;
            if ($match[$v] == -1 || $dfs($match[$v], $seen)) {
                $match[$v] = $u;
                return true;
            }
        }
        return false;
    };
    $res = 0;
    for ($u = 0; $u < $n; $u++) {
        $seen = array_fill(0, $n, false);
        if ($dfs($u, $seen)) $res++;
    }
    return $res;
}
''',
      'typescript': r'''
function minVertexCoverBrute(n: number, edges: [number, number][]): number {
  let best = n;
  for (let mask = 0; mask < (1 << n); mask++) {
    let cnt = 0;
    for (let i = 0; i < n; i++) if (mask & (1 << i)) cnt++;
    if (cnt >= best) continue;
    let ok = true;
    for (const [u, v] of edges) {
      if (!(mask & (1 << u)) && !(mask & (1 << v))) { ok = false; break; }
    }
    if (ok) best = cnt;
  }
  return best;
}

function konigBipartite(n: number, adj: number[][]): number {
  const match: number[] = new Array(n).fill(-1);
  function dfs(u: number, seen: boolean[]): boolean {
    for (const v of adj[u]) {
      if (seen[v]) continue;
      seen[v] = true;
      if (match[v] === -1 || dfs(match[v], seen)) { match[v] = u; return true; }
    }
    return false;
  }
  let res = 0;
  for (let u = 0; u < n; u++) {
    if (dfs(u, new Array(n).fill(false))) res++;
  }
  return res;
}
''',
      'ruby': r'''
def min_vertex_cover_brute(n, edges)
  best = n
  (0...(1 << n)).each do |mask|
    cnt = (0...n).count { |i| mask & (1 << i) != 0 }
    next if cnt >= best
    ok = edges.all? { |u, v| (mask & (1 << u)) != 0 || (mask & (1 << v)) != 0 }
    best = cnt if ok
  end
  best
end

def konig_bipartite(n, adj)
  match = Array.new(n, -1)
  dfs = lambda do |u, seen|
    adj[u].each do |v|
      next if seen[v]
      seen[v] = true
      if match[v] == -1 || dfs.call(match[v], seen)
        match[v] = u
        return true
      end
    end
    false
  end
  res = 0
  n.times do |u|
    res += 1 if dfs.call(u, Array.new(n, false))
  end
  res
end
''',
      'rust': r'''
fn min_vertex_cover_brute(n: usize, edges: &[(usize, usize)]) -> usize {
    let mut best = n;
    for mask in 0..(1usize << n) {
        let cnt = (0..n).filter(|&i| mask & (1 << i) != 0).count();
        if cnt >= best {
            continue;
        }
        let ok = edges.iter().all(|&(u, v)| mask & (1 << u) != 0 || mask & (1 << v) != 0);
        if ok {
            best = cnt;
        }
    }
    best
}

fn konig_bipartite(n: usize, adj: &Vec<Vec<usize>>) -> usize {
    fn dfs(u: usize, adj: &Vec<Vec<usize>>, match_: &mut Vec<i32>, seen: &mut Vec<bool>) -> bool {
        for &v in &adj[u] {
            if seen[v] {
                continue;
            }
            seen[v] = true;
            if match_[v] == -1 || dfs(match_[v] as usize, adj, match_, seen) {
                match_[v] = u as i32;
                return true;
            }
        }
        false
    }
    let mut match_ = vec![-1i32; n];
    let mut res = 0;
    for u in 0..n {
        let mut seen = vec![false; n];
        if dfs(u, adj, &mut match_, &mut seen) {
            res += 1;
        }
    }
    res
}
''',
      'kotlin': r'''
fun minVertexCoverBrute(n: Int, edges: List<Pair<Int, Int>>): Int {
    var best = n
    for (mask in 0 until (1 shl n)) {
        var cnt = 0
        for (i in 0 until n) if (mask and (1 shl i) != 0) cnt++
        if (cnt >= best) continue
        var ok = true
        for ((u, v) in edges) {
            if (mask and (1 shl u) == 0 && mask and (1 shl v) == 0) { ok = false; break }
        }
        if (ok) best = cnt
    }
    return best
}

fun konigBipartite(n: Int, adj: List<List<Int>>): Int {
    val match = IntArray(n) { -1 }
    fun dfs(u: Int, seen: BooleanArray): Boolean {
        for (v in adj[u]) {
            if (seen[v]) continue
            seen[v] = true
            if (match[v] == -1 || dfs(match[v], seen)) { match[v] = u; return true }
        }
        return false
    }
    var res = 0
    for (u in 0 until n) {
        if (dfs(u, BooleanArray(n))) res++
    }
    return res
}
''',
      'swift': r'''
func minVertexCoverBrute(_ n: Int, _ edges: [(Int, Int)]) -> Int {
    var best = n
    for mask in 0..<(1 << n) {
        var cnt = 0
        for i in 0..<n where mask & (1 << i) != 0 { cnt += 1 }
        if cnt >= best { continue }
        var ok = true
        for (u, v) in edges {
            if mask & (1 << u) == 0 && mask & (1 << v) == 0 { ok = false; break }
        }
        if ok { best = cnt }
    }
    return best
}

func konigBipartite(_ n: Int, _ adj: [[Int]]) -> Int {
    var match = [Int](repeating: -1, count: n)
    func dfs(_ u: Int, _ seen: inout [Bool]) -> Bool {
        for v in adj[u] {
            if seen[v] { continue }
            seen[v] = true
            if match[v] == -1 || dfs(match[v], &seen) { match[v] = u; return true }
        }
        return false
    }
    var res = 0
    for u in 0..<n {
        var seen = [Bool](repeating: false, count: n)
        if dfs(u, &seen) { res += 1 }
    }
    return res
}
''',
    },
  ),
  CodeTemplate(
    id: 'steiner-tree',
    title: 'Steiner 树',
    english: 'Steiner Tree',
    summary: '枚举 Steiner 顶点 + Kruskal',
    category: DemoCategory.graph,
    demoId: 'steiner-tree',
    codes: <String, String>{
      'cpp': r'''
#include <vector>
#include <algorithm>
#include <climits>
using namespace std;

struct Edge { int u, v, w; };

int steinerTree(int n, vector<Edge> edges, vector<int> terminals) {
    vector<bool> isTerm(n, false);
    for (int t : terminals) isTerm[t] = true;
    vector<int> nonTerm;
    for (int i = 0; i < n; i++) if (!isTerm[i]) nonTerm.push_back(i);
    int m = nonTerm.size(), best = INT_MAX;
    for (int mask = 0; mask < (1 << m); mask++) {
        vector<bool> inSet = isTerm;
        for (int i = 0; i < m; i++) if (mask & (1 << i)) inSet[nonTerm[i]] = true;
        vector<Edge> sub;
        for (auto &e : edges) if (inSet[e.u] && inSet[e.v]) sub.push_back(e);
        sort(sub.begin(), sub.end(), [](const Edge &a, const Edge &b) { return a.w < b.w; });
        vector<int> parent(n);
        for (int i = 0; i < n; i++) parent[i] = i;
        auto find = [&](int x) {
            while (parent[x] != x) { parent[x] = parent[parent[x]]; x = parent[x]; }
            return x;
        };
        int cost = 0, cnt = 0;
        for (auto &e : sub) {
            int ru = find(e.u), rv = find(e.v);
            if (ru != rv) { parent[ru] = rv; cost += e.w; cnt++; }
        }
        int bits = __builtin_popcount(mask);
        if (cnt == (int)terminals.size() + bits - 1 && cost < best) best = cost;
    }
    return best;
}
''',
      'python': r'''
def steiner_tree(n, edges, terminals):
    is_term = [False] * n
    for t in terminals:
        is_term[t] = True
    non_term = [i for i in range(n) if not is_term[i]]
    m = len(non_term)
    best = float('inf')
    for mask in range(1 << m):
        in_set = is_term[:]
        for i in range(m):
            if mask & (1 << i):
                in_set[non_term[i]] = True
        sub = sorted((e for e in edges if in_set[e[0]] and in_set[e[1]]), key=lambda e: e[2])
        parent = list(range(n))
        def find(x):
            while parent[x] != x:
                parent[x] = parent[parent[x]]
                x = parent[x]
            return x
        cost = cnt = 0
        for u, v, w in sub:
            ru, rv = find(u), find(v)
            if ru != rv:
                parent[ru] = rv
                cost += w
                cnt += 1
        if cnt == len(terminals) + bin(mask).count('1') - 1 and cost < best:
            best = cost
    return best
''',
      'java': r'''
import java.util.*;

class SteinerTree {
    static int steinerTree(int n, int[][] edges, int[] terminals) {
        boolean[] isTerm = new boolean[n];
        for (int t : terminals) isTerm[t] = true;
        List<Integer> nonTerm = new ArrayList<>();
        for (int i = 0; i < n; i++) if (!isTerm[i]) nonTerm.add(i);
        int m = nonTerm.size();
        int best = Integer.MAX_VALUE;
        for (int mask = 0; mask < (1 << m); mask++) {
            boolean[] inSet = isTerm.clone();
            for (int i = 0; i < m; i++) if ((mask & (1 << i)) != 0) inSet[nonTerm.get(i)] = true;
            List<int[]> sub = new ArrayList<>();
            for (int[] e : edges) if (inSet[e[0]] && inSet[e[1]]) sub.add(e);
            sub.sort((a, b) -> a[2] - b[2]);
            int[] parent = new int[n];
            for (int i = 0; i < n; i++) parent[i] = i;
            int cost = 0, cnt = 0;
            for (int[] e : sub) {
                int ru = find(parent, e[0]), rv = find(parent, e[1]);
                if (ru != rv) { parent[ru] = rv; cost += e[2]; cnt++; }
            }
            if (cnt == terminals.length + Integer.bitCount(mask) - 1 && cost < best) best = cost;
        }
        return best;
    }

    static int find(int[] p, int x) {
        while (p[x] != x) { p[x] = p[p[x]]; x = p[x]; }
        return x;
    }
}
''',
      'javascript': r'''
function steinerTree(n, edges, terminals) {
  const isTerm = new Array(n).fill(false);
  terminals.forEach(t => isTerm[t] = true);
  const nonTerm = [];
  for (let i = 0; i < n; i++) if (!isTerm[i]) nonTerm.push(i);
  let best = Infinity;
  const m = nonTerm.length;
  for (let mask = 0; mask < (1 << m); mask++) {
    const inSet = isTerm.slice();
    for (let i = 0; i < m; i++) if (mask & (1 << i)) inSet[nonTerm[i]] = true;
    const sub = edges.filter(e => inSet[e[0]] && inSet[e[1]]).sort((a, b) => a[2] - b[2]);
    const parent = Array.from({ length: n }, (_, i) => i);
    const find = x => { while (parent[x] !== x) { parent[x] = parent[parent[x]]; x = parent[x]; } return x; };
    let cost = 0, cnt = 0;
    for (const [u, v, w] of sub) {
      const ru = find(u), rv = find(v);
      if (ru !== rv) { parent[ru] = rv; cost += w; cnt++; }
    }
    const bits = mask.toString(2).split('1').length - 1;
    if (cnt === terminals.length + bits - 1 && cost < best) best = cost;
  }
  return best;
}
''',
      'go': r'''
package main

import "sort"

type Edge struct{ u, v, w int }

func steinerTree(n int, edges []Edge, terminals []int) int {
	isTerm := make([]bool, n)
	for _, t := range terminals {
		isTerm[t] = true
	}
	var nonTerm []int
	for i := 0; i < n; i++ {
		if !isTerm[i] {
			nonTerm = append(nonTerm, i)
		}
	}
	best := 1 << 30
	for mask := 0; mask < (1 << len(nonTerm)); mask++ {
		inSet := make([]bool, n)
		for _, t := range terminals {
			inSet[t] = true
		}
		for i, v := range nonTerm {
			if mask&(1<<i) != 0 {
				inSet[v] = true
			}
		}
		var sub []Edge
		for _, e := range edges {
			if inSet[e.u] && inSet[e.v] {
				sub = append(sub, e)
			}
		}
		sort.Slice(sub, func(i, j int) bool { return sub[i].w < sub[j].w })
		parent := make([]int, n)
		for i := range parent {
			parent[i] = i
		}
		var find func(int) int
		find = func(x int) int {
			for parent[x] != x {
				parent[x] = parent[parent[x]]
				x = parent[x]
			}
			return x
		}
		cost, cnt := 0, 0
		for _, e := range sub {
			ru, rv := find(e.u), find(e.v)
			if ru != rv {
				parent[ru] = rv
				cost += e.w
				cnt++
			}
		}
		if cnt == len(terminals)+popcount(mask)-1 && cost < best {
			best = cost
		}
	}
	return best
}

func popcount(x int) int {
	c := 0
	for x > 0 {
		c += x & 1
		x >>= 1
	}
	return c
}
''',
      'php': r'''
<?php
function steinerTree($n, $edges, $terminals) {
    $isTerm = array_fill(0, $n, false);
    foreach ($terminals as $t) $isTerm[$t] = true;
    $nonTerm = [];
    for ($i = 0; $i < $n; $i++) if (!$isTerm[$i]) $nonTerm[] = $i;
    $best = PHP_INT_MAX;
    $m = count($nonTerm);
    for ($mask = 0; $mask < (1 << $m); $mask++) {
        $inSet = $isTerm;
        for ($i = 0; $i < $m; $i++) if ($mask & (1 << $i)) $inSet[$nonTerm[$i]] = true;
        $sub = [];
        foreach ($edges as $e) if ($inSet[$e[0]] && $inSet[$e[1]]) $sub[] = $e;
        usort($sub, function($a, $b) { return $a[2] - $b[2]; });
        $parent = range(0, $n - 1);
        $find = function($x) use (&$parent, &$find) {
            while ($parent[$x] != $x) { $parent[$x] = $parent[$parent[$x]]; $x = $parent[$x]; }
            return $x;
        };
        $cost = 0; $cnt = 0;
        foreach ($sub as $e) {
            $ru = $find($e[0]); $rv = $find($e[1]);
            if ($ru != $rv) { $parent[$ru] = $rv; $cost += $e[2]; $cnt++; }
        }
        if ($cnt == count($terminals) + substr_count(decbin($mask), '1') - 1 && $cost < $best) $best = $cost;
    }
    return $best;
}
''',
      'typescript': r'''
function steinerTree(n: number, edges: number[][], terminals: number[]): number {
  const isTerm: boolean[] = new Array(n).fill(false);
  terminals.forEach(t => isTerm[t] = true);
  const nonTerm: number[] = [];
  for (let i = 0; i < n; i++) if (!isTerm[i]) nonTerm.push(i);
  let best = Infinity;
  const m = nonTerm.length;
  for (let mask = 0; mask < (1 << m); mask++) {
    const inSet = isTerm.slice();
    for (let i = 0; i < m; i++) if (mask & (1 << i)) inSet[nonTerm[i]] = true;
    const sub = edges.filter(e => inSet[e[0]] && inSet[e[1]]).sort((a, b) => a[2] - b[2]);
    const parent: number[] = Array.from({ length: n }, (_, i) => i);
    const find = (x: number): number => { while (parent[x] !== x) { parent[x] = parent[parent[x]]; x = parent[x]; } return x; };
    let cost = 0, cnt = 0;
    for (const [u, v, w] of sub) {
      const ru = find(u), rv = find(v);
      if (ru !== rv) { parent[ru] = rv; cost += w; cnt++; }
    }
    const bits = mask.toString(2).split('1').length - 1;
    if (cnt === terminals.length + bits - 1 && cost < best) best = cost;
  }
  return best;
}
''',
      'ruby': r'''
def steiner_tree(n, edges, terminals)
  is_term = Array.new(n, false)
  terminals.each { |t| is_term[t] = true }
  non_term = (0...n).reject { |i| is_term[i] }
  best = Float::INFINITY
  m = non_term.size
  (0...(1 << m)).each do |mask|
    in_set = is_term.dup
    m.times { |i| in_set[non_term[i]] = true if mask & (1 << i) != 0 }
    sub = edges.select { |e| in_set[e[0]] && in_set[e[1]] }.sort_by { |e| e[2] }
    parent = (0...n).to_a
    find = lambda do |x|
      while parent[x] != x
        parent[x] = parent[parent[x]]
        x = parent[x]
      end
      x
    end
    cost = 0
    cnt = 0
    sub.each do |u, v, w|
      ru = find.call(u)
      rv = find.call(v)
      if ru != rv
        parent[ru] = rv
        cost += w
        cnt += 1
      end
    end
    bits = mask.to_s(2).count('1')
    best = cost if cnt == terminals.size + bits - 1 && cost < best
  end
  best
end
''',
      'rust': r'''
fn steiner_tree(n: usize, edges: &[(usize, usize, i32)], terminals: &[usize]) -> i32 {
    let mut is_term = vec![false; n];
    for &t in terminals { is_term[t] = true; }
    let non_term: Vec<usize> = (0..n).filter(|&i| !is_term[i]).collect();
    let m = non_term.len();
    let mut best = i32::MAX;
    for mask in 0..(1usize << m) {
        let mut in_set = is_term.clone();
        for i in 0..m { if mask & (1 << i) != 0 { in_set[non_term[i]] = true; } }
        let mut sub: Vec<(usize, usize, i32)> = edges.iter().cloned().filter(|e| in_set[e.0] && in_set[e.1]).collect();
        sub.sort_by_key(|e| e.2);
        let mut parent: Vec<usize> = (0..n).collect();
        fn find(p: &mut Vec<usize>, mut x: usize) -> usize {
            while p[x] != x { p[x] = p[p[x]]; x = p[x]; }
            x
        }
        let mut cost = 0;
        let mut cnt = 0;
        for &(u, v, w) in &sub {
            let ru = find(&mut parent, u);
            let rv = find(&mut parent, v);
            if ru != rv { parent[ru] = rv; cost += w; cnt += 1; }
        }
        let bits = mask.count_ones() as usize;
        if cnt == terminals.len() + bits - 1 && cost < best { best = cost; }
    }
    best
}
''',
      'kotlin': r'''
fun steinerTree(n: Int, edges: List<Triple<Int, Int, Int>>, terminals: List<Int>): Int {
    val isTerm = BooleanArray(n)
    terminals.forEach { isTerm[it] = true }
    val nonTerm = (0 until n).filter { !isTerm[it] }
    val m = nonTerm.size
    var best = Int.MAX_VALUE
    for (mask in 0 until (1 shl m)) {
        val inSet = isTerm.copyOf()
        for (i in 0 until m) if (mask and (1 shl i) != 0) inSet[nonTerm[i]] = true
        val sub = edges.filter { inSet[it.first] && inSet[it.second] }.sortedBy { it.third }
        val parent = IntArray(n) { it }
        fun find(x: Int): Int {
            var y = x
            while (parent[y] != y) { parent[y] = parent[parent[y]]; y = parent[y] }
            return y
        }
        var cost = 0
        var cnt = 0
        for ((u, v, w) in sub) {
            val ru = find(u); val rv = find(v)
            if (ru != rv) { parent[ru] = rv; cost += w; cnt++ }
        }
        val bits = Integer.bitCount(mask)
        if (cnt == terminals.size + bits - 1 && cost < best) best = cost
    }
    return best
}
''',
      'swift': r'''
func steinerTree(n: Int, edges: [(Int, Int, Int)], terminals: [Int]) -> Int {
    var isTerm = [Bool](repeating: false, count: n)
    for t in terminals { isTerm[t] = true }
    let nonTerm = (0..<n).filter { !isTerm[$0] }
    let m = nonTerm.count
    var best = Int.max
    for mask in 0..<(1 << m) {
        var inSet = isTerm
        for i in 0..<m where mask & (1 << i) != 0 { inSet[nonTerm[i]] = true }
        let sub = edges.filter { inSet[$0.0] && inSet[$0.1] }.sorted { $0.2 < $1.2 }
        var parent = Array(0..<n)
        func find(_ x: Int) -> Int {
            var y = x
            while parent[y] != y { parent[y] = parent[parent[y]]; y = parent[y] }
            return y
        }
        var cost = 0, cnt = 0
        for (u, v, w) in sub {
            let ru = find(u), rv = find(v)
            if ru != rv { parent[ru] = rv; cost += w; cnt += 1 }
        }
        let bits = mask.nonzeroBitCount
        if cnt == terminals.count + bits - 1 && cost < best { best = cost }
    }
    return best
}
''',
    },
  ),
  CodeTemplate(
    id: 'tsp',
    title: '旅行商问题',
    english: 'Travelling Salesman Problem',
    summary: '状态压缩 DP（Held-Karp）',
    category: DemoCategory.graph,
    demoId: 'tsp',
    codes: <String, String>{
      'cpp': r'''
#include <vector>
#include <algorithm>
using namespace std;

int heldKarp(const vector<vector<int>>& dist) {
    int n = dist.size();
    if (n == 0) return 0;
    const int INF = 1000000000;
    int full = 1 << n;
    vector<vector<int>> dp(full, vector<int>(n, INF));
    dp[1][0] = 0;
    for (int mask = 1; mask < full; mask++) {
        for (int u = 0; u < n; u++) {
            if (dp[mask][u] == INF || (mask & (1 << u)) == 0) continue;
            for (int v = 0; v < n; v++) {
                if (mask & (1 << v)) continue;
                int nm = mask | (1 << v);
                int cand = dp[mask][u] + dist[u][v];
                if (cand < dp[nm][v]) dp[nm][v] = cand;
            }
        }
    }
    int ans = INF;
    for (int u = 1; u < n; u++) {
        ans = min(ans, dp[full - 1][u] + dist[u][0]);
    }
    return ans;
}
''',
      'python': r'''
def held_karp(dist):
    n = len(dist)
    if n == 0:
        return 0
    inf = 10 ** 9
    full = 1 << n
    dp = [[inf] * n for _ in range(full)]
    dp[1][0] = 0
    for mask in range(1, full):
        for u in range(n):
            if dp[mask][u] == inf or (mask & (1 << u)) == 0:
                continue
            for v in range(n):
                if mask & (1 << v):
                    continue
                nm = mask | (1 << v)
                cand = dp[mask][u] + dist[u][v]
                if cand < dp[nm][v]:
                    dp[nm][v] = cand
    ans = inf
    for u in range(1, n):
        ans = min(ans, dp[full - 1][u] + dist[u][0])
    return ans
''',
      'java': r'''
class HeldKarp {
    public static int solve(int[][] dist) {
        int n = dist.length;
        if (n == 0) return 0;
        int inf = 1000000000;
        int full = 1 << n;
        int[][] dp = new int[full][n];
        for (int i = 0; i < full; i++) {
            for (int j = 0; j < n; j++) dp[i][j] = inf;
        }
        dp[1][0] = 0;
        for (int mask = 1; mask < full; mask++) {
            for (int u = 0; u < n; u++) {
                if (dp[mask][u] == inf || (mask & (1 << u)) == 0) continue;
                for (int v = 0; v < n; v++) {
                    if ((mask & (1 << v)) != 0) continue;
                    int nm = mask | (1 << v);
                    int cand = dp[mask][u] + dist[u][v];
                    if (cand < dp[nm][v]) dp[nm][v] = cand;
                }
            }
        }
        int ans = inf;
        for (int u = 1; u < n; u++) {
            ans = Math.min(ans, dp[full - 1][u] + dist[u][0]);
        }
        return ans;
    }
}
''',
      'javascript': r'''
function heldKarp(dist) {
  const n = dist.length;
  if (n === 0) return 0;
  const INF = 1e9;
  const full = 1 << n;
  const dp = Array.from({ length: full }, () => new Array(n).fill(INF));
  dp[1][0] = 0;
  for (let mask = 1; mask < full; mask++) {
    for (let u = 0; u < n; u++) {
      if (dp[mask][u] === INF || (mask & (1 << u)) === 0) continue;
      for (let v = 0; v < n; v++) {
        if (mask & (1 << v)) continue;
        const nm = mask | (1 << v);
        const cand = dp[mask][u] + dist[u][v];
        if (cand < dp[nm][v]) dp[nm][v] = cand;
      }
    }
  }
  let ans = INF;
  for (let u = 1; u < n; u++) {
    ans = Math.min(ans, dp[full - 1][u] + dist[u][0]);
  }
  return ans;
}
''',
      'go': r'''
package main

func heldKarp(dist [][]int) int {
	n := len(dist)
	if n == 0 {
		return 0
	}
	const inf = int(1e9)
	full := 1 << n
	dp := make([][]int, full)
	for i := range dp {
		dp[i] = make([]int, n)
		for j := range dp[i] {
			dp[i][j] = inf
		}
	}
	dp[1][0] = 0
	for mask := 1; mask < full; mask++ {
		for u := 0; u < n; u++ {
			if dp[mask][u] == inf || mask&(1<<u) == 0 {
				continue
			}
			for v := 0; v < n; v++ {
				if mask&(1<<v) != 0 {
					continue
				}
				nm := mask | (1 << v)
				if dp[mask][u]+dist[u][v] < dp[nm][v] {
					dp[nm][v] = dp[mask][u] + dist[u][v]
				}
			}
		}
	}
	ans := inf
	for u := 1; u < n; u++ {
		if dp[full-1][u]+dist[u][0] < ans {
			ans = dp[full-1][u] + dist[u][0]
		}
	}
	return ans
}
''',
      'php': r'''
<?php
function heldKarp($dist) {
    $n = count($dist);
    if ($n == 0) return 0;
    $inf = 1000000000;
    $full = 1 << $n;
    $dp = array_fill(0, $full, array_fill(0, $n, $inf));
    $dp[1][0] = 0;
    for ($mask = 1; $mask < $full; $mask++) {
        for ($u = 0; $u < $n; $u++) {
            if ($dp[$mask][$u] == $inf || ($mask & (1 << $u)) == 0) continue;
            for ($v = 0; $v < $n; $v++) {
                if ($mask & (1 << $v)) continue;
                $nm = $mask | (1 << $v);
                $cand = $dp[$mask][$u] + $dist[$u][$v];
                if ($cand < $dp[$nm][$v]) $dp[$nm][$v] = $cand;
            }
        }
    }
    $ans = $inf;
    for ($u = 1; $u < $n; $u++) {
        $cand = $dp[$full - 1][$u] + $dist[$u][0];
        if ($cand < $ans) $ans = $cand;
    }
    return $ans;
}
''',
      'typescript': r'''
function heldKarp(dist: number[][]): number {
  const n = dist.length;
  if (n === 0) return 0;
  const INF = 1e9;
  const full = 1 << n;
  const dp: number[][] = Array.from({ length: full }, () => new Array<number>(n).fill(INF));
  dp[1][0] = 0;
  for (let mask = 1; mask < full; mask++) {
    for (let u = 0; u < n; u++) {
      if (dp[mask][u] === INF || (mask & (1 << u)) === 0) continue;
      for (let v = 0; v < n; v++) {
        if (mask & (1 << v)) continue;
        const nm = mask | (1 << v);
        const cand = dp[mask][u] + dist[u][v];
        if (cand < dp[nm][v]) dp[nm][v] = cand;
      }
    }
  }
  let ans = INF;
  for (let u = 1; u < n; u++) {
    ans = Math.min(ans, dp[full - 1][u] + dist[u][0]);
  }
  return ans;
}
''',
      'ruby': r'''
def held_karp(dist)
  n = dist.length
  return 0 if n == 0
  inf = 1_000_000_000
  full = 1 << n
  dp = Array.new(full) { Array.new(n, inf) }
  dp[1][0] = 0
  (1...full).each do |mask|
    (0...n).each do |u|
      next if dp[mask][u] == inf || (mask & (1 << u)) == 0
      (0...n).each do |v|
        next if (mask & (1 << v)) != 0
        nm = mask | (1 << v)
        cand = dp[mask][u] + dist[u][v]
        dp[nm][v] = cand if cand < dp[nm][v]
      end
    end
  end
  ans = inf
  (1...n).each do |u|
    cand = dp[full - 1][u] + dist[u][0]
    ans = cand if cand < ans
  end
  ans
end
''',
      'rust': r'''
fn held_karp(dist: &Vec<Vec<i32>>) -> i32 {
    let n = dist.len();
    if n == 0 {
        return 0;
    }
    let inf = 1_000_000_000i32;
    let full = 1usize << n;
    let mut dp = vec![vec![inf; n]; full];
    dp[1][0] = 0;
    for mask in 1..full {
        for u in 0..n {
            if dp[mask][u] == inf || (mask & (1 << u)) == 0 {
                continue;
            }
            for v in 0..n {
                if (mask & (1 << v)) != 0 {
                    continue;
                }
                let nm = mask | (1 << v);
                let cand = dp[mask][u] + dist[u][v];
                if cand < dp[nm][v] {
                    dp[nm][v] = cand;
                }
            }
        }
    }
    let mut ans = inf;
    for u in 1..n {
        let cand = dp[full - 1][u] + dist[u][0];
        if cand < ans {
            ans = cand;
        }
    }
    ans
}
''',
      'kotlin': r'''
fun heldKarp(dist: Array<IntArray>): Int {
    val n = dist.size
    if (n == 0) return 0
    val inf = 1_000_000_000
    val full = 1 shl n
    val dp = Array(full) { IntArray(n) { inf } }
    dp[1][0] = 0
    for (mask in 1 until full) {
        for (u in 0 until n) {
            if (dp[mask][u] == inf || (mask and (1 shl u)) == 0) continue
            for (v in 0 until n) {
                if ((mask and (1 shl v)) != 0) continue
                val nm = mask or (1 shl v)
                val cand = dp[mask][u] + dist[u][v]
                if (cand < dp[nm][v]) dp[nm][v] = cand
            }
        }
    }
    var ans = inf
    for (u in 1 until n) {
        val cand = dp[full - 1][u] + dist[u][0]
        if (cand < ans) ans = cand
    }
    return ans
}
''',
      'swift': r'''
func heldKarp(_ dist: [[Int]]) -> Int {
    let n = dist.count
    if n == 0 { return 0 }
    let inf = 1_000_000_000
    let full = 1 << n
    var dp = Array(repeating: Array(repeating: inf, count: n), count: full)
    dp[1][0] = 0
    for mask in 1..<full {
        for u in 0..<n {
            if dp[mask][u] == inf || (mask & (1 << u)) == 0 { continue }
            for v in 0..<n {
                if (mask & (1 << v)) != 0 { continue }
                let nm = mask | (1 << v)
                let cand = dp[mask][u] + dist[u][v]
                if cand < dp[nm][v] { dp[nm][v] = cand }
            }
        }
    }
    var ans = inf
    for u in 1..<n {
        let cand = dp[full - 1][u] + dist[u][0]
        if cand < ans { ans = cand }
    }
    return ans
}
''',
    },
  ),
  CodeTemplate(
    id: 'suffix-array',
    title: '后缀数组',
    english: 'Suffix Array',
    summary: '倍增法排序所有后缀',
    category: DemoCategory.string,
    demoId: 'suffix-array',
    codes: <String, String>{
      'cpp': r'''
#include <vector>
#include <string>
#include <algorithm>
using namespace std;

vector<int> suffixArray(const string& s) {
    int n = s.size();
    vector<int> sa(n), rank(n), tmp(n);
    for (int i = 0; i < n; i++) { sa[i] = i; rank[i] = (unsigned char)s[i]; }
    for (int k = 1; k < n; k *= 2) {
        sort(sa.begin(), sa.end(), [&](int a, int b) {
            if (rank[a] != rank[b]) return rank[a] < rank[b];
            int ra = a + k < n ? rank[a + k] : -1;
            int rb = b + k < n ? rank[b + k] : -1;
            return ra < rb;
        });
        tmp[sa[0]] = 0;
        for (int i = 1; i < n; i++) {
            int p = sa[i - 1], q = sa[i];
            bool diff = rank[p] != rank[q];
            if (!diff) {
                int pr = p + k < n ? rank[p + k] : -1;
                int qr = q + k < n ? rank[q + k] : -1;
                diff = pr != qr;
            }
            tmp[q] = tmp[p] + (diff ? 1 : 0);
        }
        rank = tmp;
        if (rank[sa[n - 1]] == n - 1) break;
    }
    return sa;
}
''',
      'python': r'''
def suffix_array(s):
    n = len(s)
    sa = list(range(n))
    rank = [ord(c) for c in s]
    k = 1
    while k < n:
        sa.sort(key=lambda i: (rank[i], rank[i + k] if i + k < n else -1))
        tmp = [0] * n
        tmp[sa[0]] = 0
        for i in range(1, n):
            p, q = sa[i - 1], sa[i]
            diff = rank[p] != rank[q]
            if not diff:
                pr = rank[p + k] if p + k < n else -1
                qr = rank[q + k] if q + k < n else -1
                diff = pr != qr
            tmp[q] = tmp[p] + (1 if diff else 0)
        rank = tmp
        if rank[sa[n - 1]] == n - 1:
            break
        k *= 2
    return sa
''',
      'java': r'''
import java.util.*;

public class SuffixArray {
    public static int[] suffixArray(String s) {
        int n = s.length();
        Integer[] sa = new Integer[n];
        int[] rank = new int[n];
        for (int i = 0; i < n; i++) { sa[i] = i; rank[i] = s.charAt(i); }
        for (int k = 1; k < n; k *= 2) {
            final int kk = k;
            Arrays.sort(sa, (a, b) -> {
                if (rank[a] != rank[b]) return rank[a] - rank[b];
                int ra = a + kk < n ? rank[a + kk] : -1;
                int rb = b + kk < n ? rank[b + kk] : -1;
                return ra - rb;
            });
            int[] tmp = new int[n];
            tmp[sa[0]] = 0;
            for (int i = 1; i < n; i++) {
                int p = sa[i - 1], q = sa[i];
                boolean diff = rank[p] != rank[q];
                if (!diff) {
                    int pr = p + k < n ? rank[p + k] : -1;
                    int qr = q + k < n ? rank[q + k] : -1;
                    diff = pr != qr;
                }
                tmp[q] = tmp[p] + (diff ? 1 : 0);
            }
            rank = tmp;
            if (rank[sa[n - 1]] == n - 1) break;
        }
        int[] res = new int[n];
        for (int i = 0; i < n; i++) res[i] = sa[i];
        return res;
    }
}
''',
      'javascript': r'''
function suffixArray(s) {
  const n = s.length;
  const sa = Array.from({ length: n }, (_, i) => i);
  let rank = Array.from(s, c => c.charCodeAt(0));
  for (let k = 1; k < n; k *= 2) {
    sa.sort((a, b) => {
      if (rank[a] !== rank[b]) return rank[a] - rank[b];
      const ra = a + k < n ? rank[a + k] : -1;
      const rb = b + k < n ? rank[b + k] : -1;
      return ra - rb;
    });
    const tmp = new Array(n);
    tmp[sa[0]] = 0;
    for (let i = 1; i < n; i++) {
      const p = sa[i - 1], q = sa[i];
      let diff = rank[p] !== rank[q];
      if (!diff) {
        const pr = p + k < n ? rank[p + k] : -1;
        const qr = q + k < n ? rank[q + k] : -1;
        diff = pr !== qr;
      }
      tmp[q] = tmp[p] + (diff ? 1 : 0);
    }
    rank = tmp;
    if (rank[sa[n - 1]] === n - 1) break;
  }
  return sa;
}
''',
      'go': r'''
package main

import "sort"

func suffixArray(s string) []int {
	n := len(s)
	sa := make([]int, n)
	rank := make([]int, n)
	tmp := make([]int, n)
	for i := 0; i < n; i++ {
		sa[i] = i
		rank[i] = int(s[i])
	}
	for k := 1; k < n; k *= 2 {
		sort.Slice(sa, func(a, b int) bool {
			i, j := sa[a], sa[b]
			if rank[i] != rank[j] {
				return rank[i] < rank[j]
			}
			ri, rj := -1, -1
			if i+k < n {
				ri = rank[i+k]
			}
			if j+k < n {
				rj = rank[j+k]
			}
			return ri < rj
		})
		tmp[sa[0]] = 0
		for i := 1; i < n; i++ {
			p, q := sa[i-1], sa[i]
			diff := rank[p] != rank[q]
			if !diff {
				pr, qr := -1, -1
				if p+k < n {
					pr = rank[p+k]
				}
				if q+k < n {
					qr = rank[q+k]
				}
				diff = pr != qr
			}
			if diff {
				tmp[q] = tmp[p] + 1
			} else {
				tmp[q] = tmp[p]
			}
		}
		copy(rank, tmp)
		if rank[sa[n-1]] == n-1 {
			break
		}
	}
	return sa
}
''',
      'php': r'''
<?php
function suffixArray($s) {
    $n = strlen($s);
    $sa = range(0, $n - 1);
    $rank = [];
    for ($i = 0; $i < $n; $i++) $rank[$i] = ord($s[$i]);
    for ($k = 1; $k < $n; $k *= 2) {
        usort($sa, function ($a, $b) use ($rank, $k, $n) {
            if ($rank[$a] != $rank[$b]) return $rank[$a] <=> $rank[$b];
            $ra = $a + $k < $n ? $rank[$a + $k] : -1;
            $rb = $b + $k < $n ? $rank[$b + $k] : -1;
            return $ra <=> $rb;
        });
        $tmp = [];
        $tmp[$sa[0]] = 0;
        for ($i = 1; $i < $n; $i++) {
            $p = $sa[$i - 1];
            $q = $sa[$i];
            $diff = $rank[$p] != $rank[$q];
            if (!$diff) {
                $pr = $p + $k < $n ? $rank[$p + $k] : -1;
                $qr = $q + $k < $n ? $rank[$q + $k] : -1;
                $diff = $pr != $qr;
            }
            $tmp[$q] = $tmp[$p] + ($diff ? 1 : 0);
        }
        $rank = $tmp;
        if ($rank[$sa[$n - 1]] == $n - 1) break;
    }
    return $sa;
}
''',
      'typescript': r'''
function suffixArray(s: string): number[] {
  const n = s.length;
  const sa: number[] = Array.from({ length: n }, (_, i) => i);
  let rank: number[] = Array.from(s, c => c.charCodeAt(0));
  for (let k = 1; k < n; k *= 2) {
    sa.sort((a, b) => {
      if (rank[a] !== rank[b]) return rank[a] - rank[b];
      const ra = a + k < n ? rank[a + k] : -1;
      const rb = b + k < n ? rank[b + k] : -1;
      return ra - rb;
    });
    const tmp: number[] = new Array(n);
    tmp[sa[0]] = 0;
    for (let i = 1; i < n; i++) {
      const p = sa[i - 1], q = sa[i];
      let diff = rank[p] !== rank[q];
      if (!diff) {
        const pr = p + k < n ? rank[p + k] : -1;
        const qr = q + k < n ? rank[q + k] : -1;
        diff = pr !== qr;
      }
      tmp[q] = tmp[p] + (diff ? 1 : 0);
    }
    rank = tmp;
    if (rank[sa[n - 1]] === n - 1) break;
  }
  return sa;
}
''',
      'ruby': r'''
def suffix_array(s)
  n = s.length
  sa = (0...n).to_a
  rank = s.bytes
  k = 1
  while k < n
    sa.sort_by! do |i|
      [rank[i], i + k < n ? rank[i + k] : -1]
    end
    tmp = Array.new(n)
    tmp[sa[0]] = 0
    (1...n).each do |i|
      p = sa[i - 1]
      q = sa[i]
      diff = rank[p] != rank[q]
      if !diff
        pr = p + k < n ? rank[p + k] : -1
        qr = q + k < n ? rank[q + k] : -1
        diff = pr != qr
      end
      tmp[q] = tmp[p] + (diff ? 1 : 0)
    end
    rank = tmp
    break if rank[sa[n - 1]] == n - 1
    k *= 2
  end
  sa
end
''',
      'rust': r'''
fn suffix_array(s: &str) -> Vec<usize> {
    let b = s.as_bytes();
    let n = b.len();
    let mut sa: Vec<usize> = (0..n).collect();
    let mut rank: Vec<i32> = b.iter().map(|&c| c as i32).collect();
    let mut k = 1;
    while k < n {
        sa.sort_by(|&a, &c| {
            if rank[a] != rank[c] {
                return rank[a].cmp(&rank[c]);
            }
            let ra = if a + k < n { rank[a + k] } else { -1 };
            let rc = if c + k < n { rank[c + k] } else { -1 };
            ra.cmp(&rc)
        });
        let mut tmp = vec![0i32; n];
        tmp[sa[0]] = 0;
        for i in 1..n {
            let p = sa[i - 1];
            let q = sa[i];
            let mut diff = rank[p] != rank[q];
            if !diff {
                let pr = if p + k < n { rank[p + k] } else { -1 };
                let qr = if q + k < n { rank[q + k] } else { -1 };
                diff = pr != qr;
            }
            tmp[q] = tmp[p] + if diff { 1 } else { 0 };
        }
        rank = tmp;
        if rank[sa[n - 1]] == (n - 1) as i32 {
            break;
        }
        k *= 2;
    }
    sa
}
''',
      'kotlin': r'''
fun suffixArray(s: String): IntArray {
    val n = s.length
    val sa = IntArray(n) { it }
    var rank = IntArray(n) { s[it].code }
    var k = 1
    while (k < n) {
        sa.sortWith { a, b ->
            if (rank[a] != rank[b]) rank[a] - rank[b]
            else {
                val ra = if (a + k < n) rank[a + k] else -1
                val rb = if (b + k < n) rank[b + k] else -1
                ra - rb
            }
        }
        val tmp = IntArray(n)
        tmp[sa[0]] = 0
        for (i in 1 until n) {
            val p = sa[i - 1]
            val q = sa[i]
            var diff = rank[p] != rank[q]
            if (!diff) {
                val pr = if (p + k < n) rank[p + k] else -1
                val qr = if (q + k < n) rank[q + k] else -1
                diff = pr != qr
            }
            tmp[q] = tmp[p] + if (diff) 1 else 0
        }
        rank = tmp
        if (rank[sa[n - 1]] == n - 1) break
        k *= 2
    }
    return sa
}
''',
      'swift': r'''
func suffixArray(_ s: String) -> [Int] {
    let bytes = Array(s.utf8)
    let n = bytes.count
    var sa = Array(0..<n)
    var rank = bytes.map { Int($0) }
    var k = 1
    while k < n {
        sa.sort { a, b in
            if rank[a] != rank[b] { return rank[a] < rank[b] }
            let ra = a + k < n ? rank[a + k] : -1
            let rb = b + k < n ? rank[b + k] : -1
            return ra < rb
        }
        var tmp = [Int](repeating: 0, count: n)
        tmp[sa[0]] = 0
        for i in 1..<n {
            let p = sa[i - 1], q = sa[i]
            var diff = rank[p] != rank[q]
            if !diff {
                let pr = p + k < n ? rank[p + k] : -1
                let qr = q + k < n ? rank[q + k] : -1
                diff = pr != qr
            }
            tmp[q] = tmp[p] + (diff ? 1 : 0)
        }
        rank = tmp
        if rank[sa[n - 1]] == n - 1 { break }
        k *= 2
    }
    return sa
}
''',
    },
  ),
  CodeTemplate(
    id: 'suffix-tree',
    title: '后缀树',
    english: 'Suffix Tree',
    summary: '逐字符插入所有后缀',
    category: DemoCategory.string,
    demoId: 'suffix-tree',
    codes: <String, String>{
      'cpp': r'''
#include <unordered_map>
#include <string>

struct Node {
    std::unordered_map<char, Node*> children;
    bool isEnd = false;
};

Node* buildSuffixTrie(const std::string& s) {
    Node* root = new Node();
    for (size_t i = 0; i < s.size(); ++i) {
        Node* cur = root;
        for (size_t j = i; j < s.size(); ++j) {
            char c = s[j];
            if (!cur->children.count(c)) cur->children[c] = new Node();
            cur = cur->children[c];
        }
        cur->isEnd = true;
    }
    return root;
}

int countNodes(Node* node) {
    if (!node) return 0;
    int cnt = 1;
    for (auto& kv : node->children) cnt += countNodes(kv.second);
    return cnt;
}
''',
      'python': r'''
class Node:
    def __init__(self):
        self.children = {}
        self.is_end = False

def build_suffix_trie(s):
    root = Node()
    for i in range(len(s)):
        cur = root
        for j in range(i, len(s)):
            c = s[j]
            if c not in cur.children:
                cur.children[c] = Node()
            cur = cur.children[c]
        cur.is_end = True
    return root

def count_nodes(node):
    if node is None:
        return 0
    return 1 + sum(count_nodes(ch) for ch in node.children.values())
''',
      'java': r'''
import java.util.*;

class Node {
    Map<Character, Node> children = new HashMap<>();
    boolean isEnd = false;
}

class SuffixTrie {
    static Node buildSuffixTrie(String s) {
        Node root = new Node();
        for (int i = 0; i < s.length(); i++) {
            Node cur = root;
            for (int j = i; j < s.length(); j++) {
                char c = s.charAt(j);
                cur = cur.children.computeIfAbsent(c, k -> new Node());
            }
            cur.isEnd = true;
        }
        return root;
    }

    static int countNodes(Node node) {
        if (node == null) return 0;
        int cnt = 1;
        for (Node ch : node.children.values()) cnt += countNodes(ch);
        return cnt;
    }
}
''',
      'javascript': r'''
function newNode() {
  return { children: new Map(), isEnd: false };
}

function buildSuffixTrie(s) {
  const root = newNode();
  for (let i = 0; i < s.length; i++) {
    let cur = root;
    for (let j = i; j < s.length; j++) {
      const c = s[j];
      if (!cur.children.has(c)) cur.children.set(c, newNode());
      cur = cur.children.get(c);
    }
    cur.isEnd = true;
  }
  return root;
}

function countNodes(node) {
  if (!node) return 0;
  let cnt = 1;
  for (const ch of node.children.values()) cnt += countNodes(ch);
  return cnt;
}
''',
      'go': r'''
package main

type Node struct {
	children map[byte]*Node
	isEnd    bool
}

func NewNode() *Node {
	return &Node{children: map[byte]*Node{}}
}

func BuildSuffixTrie(s string) *Node {
	root := NewNode()
	for i := 0; i < len(s); i++ {
		cur := root
		for j := i; j < len(s); j++ {
			c := s[j]
			if cur.children[c] == nil {
				cur.children[c] = NewNode()
			}
			cur = cur.children[c]
		}
		cur.isEnd = true
	}
	return root
}

func CountNodes(n *Node) int {
	if n == nil {
		return 0
	}
	cnt := 1
	for _, ch := range n.children {
		cnt += CountNodes(ch)
	}
	return cnt
}
''',
      'php': r'''
<?php
class Node {
    public array $children = [];
    public bool $isEnd = false;
}

function buildSuffixTrie(string $s): Node {
    $root = new Node();
    $n = strlen($s);
    for ($i = 0; $i < $n; $i++) {
        $cur = $root;
        for ($j = $i; $j < $n; $j++) {
            $c = $s[$j];
            if (!isset($cur->children[$c])) {
                $cur->children[$c] = new Node();
            }
            $cur = $cur->children[$c];
        }
        $cur->isEnd = true;
    }
    return $root;
}

function countNodes(?Node $n): int {
    if ($n === null) return 0;
    $cnt = 1;
    foreach ($n->children as $ch) {
        $cnt += countNodes($ch);
    }
    return $cnt;
}
''',
      'typescript': r'''
interface TrieNode {
  children: Map<string, TrieNode>;
  isEnd: boolean;
}

function newNode(): TrieNode {
  return { children: new Map(), isEnd: false };
}

function buildSuffixTrie(s: string): TrieNode {
  const root = newNode();
  for (let i = 0; i < s.length; i++) {
    let cur = root;
    for (let j = i; j < s.length; j++) {
      const c = s[j];
      if (!cur.children.has(c)) cur.children.set(c, newNode());
      cur = cur.children.get(c)!;
    }
    cur.isEnd = true;
  }
  return root;
}

function countNodes(node: TrieNode | undefined): number {
  if (!node) return 0;
  let cnt = 1;
  for (const ch of node.children.values()) cnt += countNodes(ch);
  return cnt;
}
''',
      'ruby': r'''
class Node
  attr_accessor :children, :is_end
  def initialize
    @children = {}
    @is_end = false
  end
end

def build_suffix_trie(s)
  root = Node.new
  (0...s.length).each do |i|
    cur = root
    (i...s.length).each do |j|
      c = s[j]
      cur.children[c] ||= Node.new
      cur = cur.children[c]
    end
    cur.is_end = true
  end
  root
end

def count_nodes(node)
  return 0 if node.nil?
  cnt = 1
  node.children.each_value { |ch| cnt += count_nodes(ch) }
  cnt
end
''',
      'rust': r'''
use std::collections::HashMap;

struct Node {
    children: HashMap<char, Node>,
    is_end: bool,
}

impl Node {
    fn new() -> Self {
        Node { children: HashMap::new(), is_end: false }
    }
}

fn build_suffix_trie(s: &str) -> Node {
    let chars: Vec<char> = s.chars().collect();
    let mut root = Node::new();
    for i in 0..chars.len() {
        let mut cur = &mut root;
        for j in i..chars.len() {
            cur = cur.children.entry(chars[j]).or_insert_with(Node::new);
        }
        cur.is_end = true;
    }
    root
}

fn count_nodes(node: &Node) -> usize {
    let mut cnt = 1;
    for ch in node.children.values() {
        cnt += count_nodes(ch);
    }
    cnt
}
''',
      'kotlin': r'''
class Node {
    val children = HashMap<Char, Node>()
    var isEnd = false
}

fun buildSuffixTrie(s: String): Node {
    val root = Node()
    for (i in s.indices) {
        var cur = root
        for (j in i until s.length) {
            val c = s[j]
            cur = cur.children.getOrPut(c) { Node() }
        }
        cur.isEnd = true
    }
    return root
}

fun countNodes(node: Node?): Int {
    if (node == null) return 0
    var cnt = 1
    for (ch in node.children.values) cnt += countNodes(ch)
    return cnt
}
''',
      'swift': r'''
class Node {
    var children: [Character: Node] = [:]
    var isEnd = false
}

func buildSuffixTrie(_ s: String) -> Node {
    let chars = Array(s)
    let root = Node()
    for i in 0..<chars.count {
        var cur = root
        for j in i..<chars.count {
            let c = chars[j]
            if cur.children[c] == nil { cur.children[c] = Node() }
            cur = cur.children[c]!
        }
        cur.isEnd = true
    }
    return root
}

func countNodes(_ node: Node?) -> Int {
    guard let node = node else { return 0 }
    var cnt = 1
    for ch in node.children.values { cnt += countNodes(ch) }
    return cnt
}
''',
    },
  ),
  CodeTemplate(
    id: 'polygon',
    title: '计算几何',
    english: 'Computational Geometry',
    summary: '鞋带公式面积与射线法点定位',
    category: DemoCategory.geometry,
    demoId: 'polygon',
    codes: <String, String>{
      'cpp': r'''
#include <vector>
#include <cmath>
#include <utility>

using Point = std::pair<double, double>;

double shoelaceArea(const std::vector<Point>& pts) {
    int n = (int)pts.size();
    if (n < 3) return 0.0;
    double sum = 0.0;
    for (int i = 0; i < n; i++) {
        int j = (i + 1) % n;
        sum += pts[i].first * pts[j].second - pts[j].first * pts[i].second;
    }
    return std::fabs(sum) / 2.0;
}

bool pointInPolygon(const std::vector<Point>& pts, double px, double py) {
    int n = (int)pts.size();
    bool inside = false;
    for (int i = 0, j = n - 1; i < n; j = i++) {
        double xi = pts[i].first, yi = pts[i].second;
        double xj = pts[j].first, yj = pts[j].second;
        if ((yi > py) != (yj > py)) {
            double xint = (xj - xi) * (py - yi) / (yj - yi) + xi;
            if (px < xint) inside = !inside;
        }
    }
    return inside;
}
''',
      'python': r'''
def shoelace_area(pts):
    n = len(pts)
    if n < 3:
        return 0.0
    s = 0.0
    for i in range(n):
        j = (i + 1) % n
        s += pts[i][0] * pts[j][1] - pts[j][0] * pts[i][1]
    return abs(s) / 2.0


def point_in_polygon(pts, px, py):
    n = len(pts)
    inside = False
    j = n - 1
    for i in range(n):
        xi, yi = pts[i]
        xj, yj = pts[j]
        if (yi > py) != (yj > py):
            xint = (xj - xi) * (py - yi) / (yj - yi) + xi
            if px < xint:
                inside = not inside
        j = i
    return inside
''',
      'java': r'''
public class Geometry {
    public static double shoelaceArea(double[][] pts) {
        int n = pts.length;
        if (n < 3) return 0.0;
        double sum = 0.0;
        for (int i = 0; i < n; i++) {
            int j = (i + 1) % n;
            sum += pts[i][0] * pts[j][1] - pts[j][0] * pts[i][1];
        }
        return Math.abs(sum) / 2.0;
    }

    public static boolean pointInPolygon(double[][] pts, double px, double py) {
        int n = pts.length;
        boolean inside = false;
        for (int i = 0, j = n - 1; i < n; j = i++) {
            double xi = pts[i][0], yi = pts[i][1];
            double xj = pts[j][0], yj = pts[j][1];
            if ((yi > py) != (yj > py)) {
                double xint = (xj - xi) * (py - yi) / (yj - yi) + xi;
                if (px < xint) inside = !inside;
            }
        }
        return inside;
    }
}
''',
      'javascript': r'''
function shoelaceArea(pts) {
  const n = pts.length;
  if (n < 3) return 0;
  let sum = 0;
  for (let i = 0; i < n; i++) {
    const j = (i + 1) % n;
    sum += pts[i][0] * pts[j][1] - pts[j][0] * pts[i][1];
  }
  return Math.abs(sum) / 2;
}

function pointInPolygon(pts, px, py) {
  const n = pts.length;
  let inside = false;
  for (let i = 0, j = n - 1; i < n; j = i++) {
    const xi = pts[i][0], yi = pts[i][1];
    const xj = pts[j][0], yj = pts[j][1];
    if ((yi > py) !== (yj > py)) {
      const xint = ((xj - xi) * (py - yi)) / (yj - yi) + xi;
      if (px < xint) inside = !inside;
    }
  }
  return inside;
}
''',
      'go': r'''
package main

import "math"

func ShoelaceArea(pts [][2]float64) float64 {
	n := len(pts)
	if n < 3 {
		return 0
	}
	sum := 0.0
	for i := 0; i < n; i++ {
		j := (i + 1) % n
		sum += pts[i][0]*pts[j][1] - pts[j][0]*pts[i][1]
	}
	return math.Abs(sum) / 2
}

func PointInPolygon(pts [][2]float64, px, py float64) bool {
	n := len(pts)
	inside := false
	for i, j := 0, n-1; i < n; j, i = i, i+1 {
		xi, yi := pts[i][0], pts[i][1]
		xj, yj := pts[j][0], pts[j][1]
		if (yi > py) != (yj > py) {
			xint := (xj-xi)*(py-yi)/(yj-yi) + xi
			if px < xint {
				inside = !inside
			}
		}
	}
	return inside
}
''',
      'php': r'''
<?php
function shoelaceArea(array $pts): float {
    $n = count($pts);
    if ($n < 3) return 0.0;
    $sum = 0.0;
    for ($i = 0; $i < $n; $i++) {
        $j = ($i + 1) % $n;
        $sum += $pts[$i][0] * $pts[$j][1] - $pts[$j][0] * $pts[$i][1];
    }
    return abs($sum) / 2.0;
}

function pointInPolygon(array $pts, float $px, float $py): bool {
    $n = count($pts);
    $inside = false;
    for ($i = 0, $j = $n - 1; $i < $n; $j = $i++) {
        $xi = $pts[$i][0]; $yi = $pts[$i][1];
        $xj = $pts[$j][0]; $yj = $pts[$j][1];
        if (($yi > $py) !== ($yj > $py)) {
            $xint = ($xj - $xi) * ($py - $yi) / ($yj - $yi) + $xi;
            if ($px < $xint) $inside = !$inside;
        }
    }
    return $inside;
}
''',
      'typescript': r'''
function shoelaceArea(pts: number[][]): number {
  const n = pts.length;
  if (n < 3) return 0;
  let sum = 0;
  for (let i = 0; i < n; i++) {
    const j = (i + 1) % n;
    sum += pts[i][0] * pts[j][1] - pts[j][0] * pts[i][1];
  }
  return Math.abs(sum) / 2;
}

function pointInPolygon(pts: number[][], px: number, py: number): boolean {
  const n = pts.length;
  let inside = false;
  for (let i = 0, j = n - 1; i < n; j = i++) {
    const xi = pts[i][0], yi = pts[i][1];
    const xj = pts[j][0], yj = pts[j][1];
    if ((yi > py) !== (yj > py)) {
      const xint = ((xj - xi) * (py - yi)) / (yj - yi) + xi;
      if (px < xint) inside = !inside;
    }
  }
  return inside;
}
''',
      'ruby': r'''
def shoelace_area(pts)
  n = pts.length
  return 0.0 if n < 3
  sum = 0.0
  n.times do |i|
    j = (i + 1) % n
    sum += pts[i][0] * pts[j][1] - pts[j][0] * pts[i][1]
  end
  sum.abs / 2.0
end

def point_in_polygon(pts, px, py)
  n = pts.length
  inside = false
  j = n - 1
  n.times do |i|
    xi, yi = pts[i]
    xj, yj = pts[j]
    if (yi > py) != (yj > py)
      xint = (xj - xi) * (py - yi) / (yj - yi) + xi
      inside = !inside if px < xint
    end
    j = i
  end
  inside
end
''',
      'rust': r'''
fn shoelace_area(pts: &[(f64, f64)]) -> f64 {
    let n = pts.len();
    if n < 3 {
        return 0.0;
    }
    let mut sum = 0.0;
    for i in 0..n {
        let j = (i + 1) % n;
        sum += pts[i].0 * pts[j].1 - pts[j].0 * pts[i].1;
    }
    sum.abs() / 2.0
}

fn point_in_polygon(pts: &[(f64, f64)], px: f64, py: f64) -> bool {
    let n = pts.len();
    let mut inside = false;
    let mut j = n - 1;
    for i in 0..n {
        let (xi, yi) = pts[i];
        let (xj, yj) = pts[j];
        if (yi > py) != (yj > py) {
            let xint = (xj - xi) * (py - yi) / (yj - yi) + xi;
            if px < xint {
                inside = !inside;
            }
        }
        j = i;
    }
    inside
}
''',
      'kotlin': r'''
fun shoelaceArea(pts: List<Pair<Double, Double>>): Double {
    val n = pts.size
    if (n < 3) return 0.0
    var sum = 0.0
    for (i in 0 until n) {
        val j = (i + 1) % n
        sum += pts[i].first * pts[j].second - pts[j].first * pts[i].second
    }
    return kotlin.math.abs(sum) / 2.0
}

fun pointInPolygon(pts: List<Pair<Double, Double>>, px: Double, py: Double): Boolean {
    val n = pts.size
    var inside = false
    var j = n - 1
    for (i in 0 until n) {
        val (xi, yi) = pts[i]
        val (xj, yj) = pts[j]
        if ((yi > py) != (yj > py)) {
            val xint = (xj - xi) * (py - yi) / (yj - yi) + xi
            if (px < xint) inside = !inside
        }
        j = i
    }
    return inside
}
''',
      'swift': r'''
func shoelaceArea(_ pts: [(Double, Double)]) -> Double {
    let n = pts.count
    if n < 3 { return 0.0 }
    var sum = 0.0
    for i in 0..<n {
        let j = (i + 1) % n
        sum += pts[i].0 * pts[j].1 - pts[j].0 * pts[i].1
    }
    return abs(sum) / 2.0
}

func pointInPolygon(_ pts: [(Double, Double)], _ px: Double, _ py: Double) -> Bool {
    let n = pts.count
    var inside = false
    var j = n - 1
    for i in 0..<n {
        let (xi, yi) = pts[i]
        let (xj, yj) = pts[j]
        if (yi > py) != (yj > py) {
            let xint = (xj - xi) * (py - yi) / (yj - yi) + xi
            if px < xint { inside = !inside }
        }
        j = i
    }
    return inside
}
''',
    },
  ),
  CodeTemplate(
    id: 'convex-hull',
    title: '凸包',
    english: 'Convex Hull',
    summary: 'Andrew 单调链 + 叉积转向',
    category: DemoCategory.geometry,
    demoId: 'convex-hull',
    codes: <String, String>{
      'cpp': r'''
#include <vector>
#include <algorithm>
using namespace std;

struct Point { long long x, y; };

long long cross(const Point& o, const Point& a, const Point& b) {
    return (a.x - o.x) * (b.y - o.y) - (a.y - o.y) * (b.x - o.x);
}

vector<Point> convexHull(vector<Point> pts) {
    int n = pts.size();
    if (n < 3) return pts;
    sort(pts.begin(), pts.end(), [](const Point& a, const Point& b) {
        return a.x != b.x ? a.x < b.x : a.y < b.y;
    });
    vector<Point> lower, upper;
    for (const auto& p : pts) {
        while (lower.size() >= 2 && cross(lower[lower.size() - 2], lower[lower.size() - 1], p) <= 0)
            lower.pop_back();
        lower.push_back(p);
    }
    for (int i = n - 1; i >= 0; i--) {
        const auto& p = pts[i];
        while (upper.size() >= 2 && cross(upper[upper.size() - 2], upper[upper.size() - 1], p) <= 0)
            upper.pop_back();
        upper.push_back(p);
    }
    lower.pop_back();
    upper.pop_back();
    lower.insert(lower.end(), upper.begin(), upper.end());
    return lower;
}
''',
      'python': r'''
def cross(o, a, b):
    return (a[0] - o[0]) * (b[1] - o[1]) - (a[1] - o[1]) * (b[0] - o[0])


def convex_hull(pts):
    n = len(pts)
    if n < 3:
        return list(pts)
    pts = sorted(pts)
    lower = []
    for p in pts:
        while len(lower) >= 2 and cross(lower[-2], lower[-1], p) <= 0:
            lower.pop()
        lower.append(p)
    upper = []
    for p in reversed(pts):
        while len(upper) >= 2 and cross(upper[-2], upper[-1], p) <= 0:
            upper.pop()
        upper.append(p)
    return lower[:-1] + upper[:-1]
''',
      'java': r'''
import java.util.*;

class ConvexHull {
    static class Point {
        long x, y;
        Point(long x, long y) { this.x = x; this.y = y; }
    }

    static long cross(Point o, Point a, Point b) {
        return (a.x - o.x) * (b.y - o.y) - (a.y - o.y) * (b.x - o.x);
    }

    static List<Point> convexHull(List<Point> pts) {
        int n = pts.size();
        if (n < 3) return new ArrayList<>(pts);
        List<Point> sorted = new ArrayList<>(pts);
        sorted.sort((a, b) -> a.x != b.x ? Long.compare(a.x, b.x) : Long.compare(a.y, b.y));
        List<Point> lower = new ArrayList<>();
        for (Point p : sorted) {
            while (lower.size() >= 2 && cross(lower.get(lower.size() - 2), lower.get(lower.size() - 1), p) <= 0)
                lower.remove(lower.size() - 1);
            lower.add(p);
        }
        List<Point> upper = new ArrayList<>();
        for (int i = n - 1; i >= 0; i--) {
            Point p = sorted.get(i);
            while (upper.size() >= 2 && cross(upper.get(upper.size() - 2), upper.get(upper.size() - 1), p) <= 0)
                upper.remove(upper.size() - 1);
            upper.add(p);
        }
        lower.remove(lower.size() - 1);
        upper.remove(upper.size() - 1);
        lower.addAll(upper);
        return lower;
    }
}
''',
      'javascript': r'''
function cross(o, a, b) {
  return (a[0] - o[0]) * (b[1] - o[1]) - (a[1] - o[1]) * (b[0] - o[0]);
}

function convexHull(pts) {
  const n = pts.length;
  if (n < 3) return pts.slice();
  const sorted = pts.slice().sort((a, b) => a[0] !== b[0] ? a[0] - b[0] : a[1] - b[1]);
  const lower = [];
  for (const p of sorted) {
    while (lower.length >= 2 && cross(lower[lower.length - 2], lower[lower.length - 1], p) <= 0) {
      lower.pop();
    }
    lower.push(p);
  }
  const upper = [];
  for (let i = n - 1; i >= 0; i--) {
    const p = sorted[i];
    while (upper.length >= 2 && cross(upper[upper.length - 2], upper[upper.length - 1], p) <= 0) {
      upper.pop();
    }
    upper.push(p);
  }
  lower.pop();
  upper.pop();
  return lower.concat(upper);
}
''',
      'go': r'''
package main

type Point struct{ X, Y int }

func cross(o, a, b Point) int {
	return (a.X-o.X)*(b.Y-o.Y) - (a.Y-o.Y)*(b.X-o.X)
}

func convexHull(pts []Point) []Point {
	n := len(pts)
	if n < 3 {
		return pts
	}
	sort.Slice(pts, func(i, j int) bool {
		if pts[i].X != pts[j].X {
			return pts[i].X < pts[j].X
		}
		return pts[i].Y < pts[j].Y
	})
	lower := []Point{}
	for _, p := range pts {
		for len(lower) >= 2 && cross(lower[len(lower)-2], lower[len(lower)-1], p) <= 0 {
			lower = lower[:len(lower)-1]
		}
		lower = append(lower, p)
	}
	upper := []Point{}
	for i := n - 1; i >= 0; i-- {
		p := pts[i]
		for len(upper) >= 2 && cross(upper[len(upper)-2], upper[len(upper)-1], p) <= 0 {
			upper = upper[:len(upper)-1]
		}
		upper = append(upper, p)
	}
	return append(lower[:len(lower)-1], upper[:len(upper)-1]...)
}
''',
      'php': r'''
<?php
function cross($o, $a, $b) {
    return ($a[0] - $o[0]) * ($b[1] - $o[1]) - ($a[1] - $o[1]) * ($b[0] - $o[0]);
}

function convexHull($pts) {
    $n = count($pts);
    if ($n < 3) return $pts;
    usort($pts, function($a, $b) {
        return $a[0] != $b[0] ? $a[0] <=> $b[0] : $a[1] <=> $b[1];
    });
    $lower = [];
    foreach ($pts as $p) {
        while (count($lower) >= 2 && cross($lower[count($lower)-2], $lower[count($lower)-1], $p) <= 0) {
            array_pop($lower);
        }
        $lower[] = $p;
    }
    $upper = [];
    for ($i = $n - 1; $i >= 0; $i--) {
        $p = $pts[$i];
        while (count($upper) >= 2 && cross($upper[count($upper)-2], $upper[count($upper)-1], $p) <= 0) {
            array_pop($upper);
        }
        $upper[] = $p;
    }
    array_pop($lower);
    array_pop($upper);
    return array_merge($lower, $upper);
}
''',
      'typescript': r'''
type Point = [number, number];

function cross(o: Point, a: Point, b: Point): number {
  return (a[0] - o[0]) * (b[1] - o[1]) - (a[1] - o[1]) * (b[0] - o[0]);
}

function convexHull(pts: Point[]): Point[] {
  const n = pts.length;
  if (n < 3) return pts.slice();
  const sorted = pts.slice().sort((a, b) => a[0] !== b[0] ? a[0] - b[0] : a[1] - b[1]);
  const lower: Point[] = [];
  for (const p of sorted) {
    while (lower.length >= 2 && cross(lower[lower.length - 2], lower[lower.length - 1], p) <= 0) {
      lower.pop();
    }
    lower.push(p);
  }
  const upper: Point[] = [];
  for (let i = n - 1; i >= 0; i--) {
    const p = sorted[i];
    while (upper.length >= 2 && cross(upper[upper.length - 2], upper[upper.length - 1], p) <= 0) {
      upper.pop();
    }
    upper.push(p);
  }
  lower.pop();
  upper.pop();
  return lower.concat(upper);
}
''',
      'ruby': r'''
def cross(o, a, b)
  (a[0] - o[0]) * (b[1] - o[1]) - (a[1] - o[1]) * (b[0] - o[0])
end

def convex_hull(pts)
  n = pts.length
  return pts.dup if n < 3
  sorted = pts.sort_by { |p| [p[0], p[1]] }
  lower = []
  sorted.each do |p|
    while lower.length >= 2 && cross(lower[-2], lower[-1], p) <= 0
      lower.pop
    end
    lower << p
  end
  upper = []
  (n - 1).downto(0) do |i|
    p = sorted[i]
    while upper.length >= 2 && cross(upper[-2], upper[-1], p) <= 0
      upper.pop
    end
    upper << p
  end
  lower.pop
  upper.pop
  lower + upper
end
''',
      'rust': r'''
fn cross(o: (i64, i64), a: (i64, i64), b: (i64, i64)) -> i64 {
    (a.0 - o.0) * (b.1 - o.1) - (a.1 - o.1) * (b.0 - o.0)
}

fn convex_hull(mut pts: Vec<(i64, i64)>) -> Vec<(i64, i64)> {
    let n = pts.len();
    if n < 3 {
        return pts;
    }
    pts.sort();
    let mut lower: Vec<(i64, i64)> = Vec::new();
    for &p in &pts {
        while lower.len() >= 2 && cross(lower[lower.len() - 2], lower[lower.len() - 1], p) <= 0 {
            lower.pop();
        }
        lower.push(p);
    }
    let mut upper: Vec<(i64, i64)> = Vec::new();
    for &p in pts.iter().rev() {
        while upper.len() >= 2 && cross(upper[upper.len() - 2], upper[upper.len() - 1], p) <= 0 {
            upper.pop();
        }
        upper.push(p);
    }
    lower.pop();
    upper.pop();
    lower.extend(upper);
    lower
}
''',
      'kotlin': r'''
data class Point(val x: Long, val y: Long)

fun cross(o: Point, a: Point, b: Point): Long =
    (a.x - o.x) * (b.y - o.y) - (a.y - o.y) * (b.x - o.x)

fun convexHull(pts: List<Point>): List<Point> {
    val n = pts.size
    if (n < 3) return pts
    val sorted = pts.sortedWith(compareBy({ it.x }, { it.y }))
    val lower = ArrayList<Point>()
    for (p in sorted) {
        while (lower.size >= 2 && cross(lower[lower.size - 2], lower[lower.size - 1], p) <= 0) {
            lower.removeAt(lower.size - 1)
        }
        lower.add(p)
    }
    val upper = ArrayList<Point>()
    for (i in n - 1 downTo 0) {
        val p = sorted[i]
        while (upper.size >= 2 && cross(upper[upper.size - 2], upper[upper.size - 1], p) <= 0) {
            upper.removeAt(upper.size - 1)
        }
        upper.add(p)
    }
    lower.removeAt(lower.size - 1)
    upper.removeAt(upper.size - 1)
    return lower + upper
}
''',
      'swift': r'''
struct Point {
    let x: Int
    let y: Int
}

func cross(_ o: Point, _ a: Point, _ b: Point) -> Int {
    return (a.x - o.x) * (b.y - o.y) - (a.y - o.y) * (b.x - o.x)
}

func convexHull(_ pts: [Point]) -> [Point] {
    let n = pts.count
    if n < 3 { return pts }
    let sorted = pts.sorted { $0.x != $1.x ? $0.x < $1.x : $0.y < $1.y }
    var lower = [Point]()
    for p in sorted {
        while lower.count >= 2 && cross(lower[lower.count - 2], lower[lower.count - 1], p) <= 0 {
            lower.removeLast()
        }
        lower.append(p)
    }
    var upper = [Point]()
    for i in stride(from: n - 1, through: 0, by: -1) {
        let p = sorted[i]
        while upper.count >= 2 && cross(upper[upper.count - 2], upper[upper.count - 1], p) <= 0 {
            upper.removeLast()
        }
        upper.append(p)
    }
    lower.removeLast()
    upper.removeLast()
    return lower + upper
}
''',
    },
  ),
  CodeTemplate(
    id: 'reductions',
    title: 'NP 完全归约',
    english: 'NP-Completeness Reduction',
    summary: '3-SAT 归约到 CLIQUE',
    category: DemoCategory.theory,
    demoId: 'reductions',
    codes: <String, String>{
      'cpp': r'''
#include <vector>
#include <utility>
using namespace std;

pair<int, vector<pair<int,int>>> reduce3SAT(const vector<vector<int>>& clauses) {
    vector<pair<int,int>> verts;
    for (int i = 0; i < (int)clauses.size(); i++)
        for (int j = 0; j < 3; j++) verts.push_back({i, clauses[i][j]});
    vector<pair<int,int>> edges;
    for (int a = 0; a < (int)verts.size(); a++)
        for (int b = a + 1; b < (int)verts.size(); b++)
            if (verts[a].first != verts[b].first && verts[a].second != -verts[b].second)
                edges.push_back({a, b});
    return {(int)verts.size(), edges};
}

bool hasClique(int n, const vector<pair<int,int>>& edges, int k) {
    vector<vector<bool>> adj(n, vector<bool>(n, false));
    for (auto& e : edges) { adj[e.first][e.second] = true; adj[e.second][e.first] = true; }
    for (int a = 0; a < n; a++)
        for (int b = a + 1; b < n; b++) {
            if (!adj[a][b]) continue;
            for (int c = b + 1; c < n; c++)
                if (adj[a][c] && adj[b][c]) return true;
        }
    return false;
}
''',
      'python': r'''
def reduce_3sat(clauses):
    verts = []
    for i, c in enumerate(clauses):
        for j in range(3):
            verts.append((i, c[j]))
    edges = []
    for a in range(len(verts)):
        for b in range(a + 1, len(verts)):
            if verts[a][0] != verts[b][0] and verts[a][1] != -verts[b][1]:
                edges.append((a, b))
    return len(verts), edges


def has_clique(n, edges, k):
    adj = [[False] * n for _ in range(n)]
    for u, v in edges:
        adj[u][v] = True
        adj[v][u] = True
    for a in range(n):
        for b in range(a + 1, n):
            if not adj[a][b]:
                continue
            for c in range(b + 1, n):
                if adj[a][c] and adj[b][c]:
                    return True
    return False
''',
      'java': r'''
import java.util.*;

public class Reduction {
    public static int[] reduce3SAT(int[][] clauses) {
        List<int[]> verts = new ArrayList<>();
        for (int i = 0; i < clauses.length; i++)
            for (int j = 0; j < 3; j++) verts.add(new int[]{i, clauses[i][j]});
        List<int[]> edges = new ArrayList<>();
        for (int a = 0; a < verts.size(); a++)
            for (int b = a + 1; b < verts.size(); b++)
                if (verts.get(a)[0] != verts.get(b)[0] && verts.get(a)[1] != -verts.get(b)[1])
                    edges.add(new int[]{a, b});
        int[] res = new int[1 + edges.size() * 2];
        res[0] = verts.size();
        for (int i = 0; i < edges.size(); i++) {
            res[1 + 2 * i] = edges.get(i)[0];
            res[2 + 2 * i] = edges.get(i)[1];
        }
        return res;
    }

    public static boolean hasClique(int n, int[] flat, int k) {
        boolean[][] adj = new boolean[n][n];
        for (int i = 1; i + 1 < flat.length; i += 2) {
            adj[flat[i]][flat[i + 1]] = true;
            adj[flat[i + 1]][flat[i]] = true;
        }
        for (int a = 0; a < n; a++)
            for (int b = a + 1; b < n; b++) {
                if (!adj[a][b]) continue;
                for (int c = b + 1; c < n; c++)
                    if (adj[a][c] && adj[b][c]) return true;
            }
        return false;
    }
}
''',
      'javascript': r'''
function reduce3SAT(clauses) {
  const verts = [];
  clauses.forEach((c, i) => {
    for (let j = 0; j < 3; j++) verts.push([i, c[j]]);
  });
  const edges = [];
  for (let a = 0; a < verts.length; a++) {
    for (let b = a + 1; b < verts.length; b++) {
      if (verts[a][0] !== verts[b][0] && verts[a][1] !== -verts[b][1]) {
        edges.push([a, b]);
      }
    }
  }
  return { n: verts.length, edges };
}

function hasClique(n, edges, k) {
  const adj = Array.from({ length: n }, () => new Array(n).fill(false));
  for (const [u, v] of edges) {
    adj[u][v] = true;
    adj[v][u] = true;
  }
  for (let a = 0; a < n; a++) {
    for (let b = a + 1; b < n; b++) {
      if (!adj[a][b]) continue;
      for (let c = b + 1; c < n; c++) {
        if (adj[a][c] && adj[b][c]) return true;
      }
    }
  }
  return false;
}
''',
      'go': r'''
package main

func reduce3SAT(clauses [][3]int) (int, [][2]int) {
	var verts [][2]int
	for i, c := range clauses {
		for j := 0; j < 3; j++ {
			verts = append(verts, [2]int{i, c[j]})
		}
	}
	var edges [][2]int
	for a := 0; a < len(verts); a++ {
		for b := a + 1; b < len(verts); b++ {
			if verts[a][0] != verts[b][0] && verts[a][1] != -verts[b][1] {
				edges = append(edges, [2]int{a, b})
			}
		}
	}
	return len(verts), edges
}

func hasClique(n int, edges [][2]int, k int) bool {
	adj := make([][]bool, n)
	for i := range adj {
		adj[i] = make([]bool, n)
	}
	for _, e := range edges {
		adj[e[0]][e[1]] = true
		adj[e[1]][e[0]] = true
	}
	for a := 0; a < n; a++ {
		for b := a + 1; b < n; b++ {
			if !adj[a][b] {
				continue
			}
			for c := b + 1; c < n; c++ {
				if adj[a][c] && adj[b][c] {
					return true
				}
			}
		}
	}
	return false
}
''',
      'php': r'''
<?php
function reduce3SAT($clauses) {
    $verts = [];
    foreach ($clauses as $i => $c) {
        for ($j = 0; $j < 3; $j++) {
            $verts[] = [$i, $c[$j]];
        }
    }
    $edges = [];
    $n = count($verts);
    for ($a = 0; $a < $n; $a++) {
        for ($b = $a + 1; $b < $n; $b++) {
            if ($verts[$a][0] != $verts[$b][0] && $verts[$a][1] != -$verts[$b][1]) {
                $edges[] = [$a, $b];
            }
        }
    }
    return [$n, $edges];
}

function hasClique($n, $edges, $k) {
    $adj = array_fill(0, $n, array_fill(0, $n, false));
    foreach ($edges as $e) {
        $adj[$e[0]][$e[1]] = true;
        $adj[$e[1]][$e[0]] = true;
    }
    for ($a = 0; $a < $n; $a++) {
        for ($b = $a + 1; $b < $n; $b++) {
            if (!$adj[$a][$b]) continue;
            for ($c = $b + 1; $c < $n; $c++) {
                if ($adj[$a][$c] && $adj[$b][$c]) return true;
            }
        }
    }
    return false;
}
''',
      'typescript': r'''
function reduce3SAT(clauses: number[][]): { n: number; edges: [number, number][] } {
  const verts: [number, number][] = [];
  clauses.forEach((c, i) => {
    for (let j = 0; j < 3; j++) verts.push([i, c[j]]);
  });
  const edges: [number, number][] = [];
  for (let a = 0; a < verts.length; a++) {
    for (let b = a + 1; b < verts.length; b++) {
      if (verts[a][0] !== verts[b][0] && verts[a][1] !== -verts[b][1]) {
        edges.push([a, b]);
      }
    }
  }
  return { n: verts.length, edges };
}

function hasClique(n: number, edges: [number, number][], k: number): boolean {
  const adj: boolean[][] = Array.from({ length: n }, () => new Array(n).fill(false));
  for (const [u, v] of edges) {
    adj[u][v] = true;
    adj[v][u] = true;
  }
  for (let a = 0; a < n; a++) {
    for (let b = a + 1; b < n; b++) {
      if (!adj[a][b]) continue;
      for (let c = b + 1; c < n; c++) {
        if (adj[a][c] && adj[b][c]) return true;
      }
    }
  }
  return false;
}
''',
      'ruby': r'''
def reduce3sat(clauses)
  verts = []
  clauses.each_with_index do |c, i|
    3.times { |j| verts << [i, c[j]] }
  end
  edges = []
  verts.each_index do |a|
    ((a + 1)...verts.length).each do |b|
      if verts[a][0] != verts[b][0] && verts[a][1] != -verts[b][1]
        edges << [a, b]
      end
    end
  end
  [verts.length, edges]
end

def has_clique(n, edges, k)
  adj = Array.new(n) { Array.new(n, false) }
  edges.each do |u, v|
    adj[u][v] = true
    adj[v][u] = true
  end
  (0...n).each do |a|
    ((a + 1)...n).each do |b|
      next unless adj[a][b]
      ((b + 1)...n).each do |c|
        return true if adj[a][c] && adj[b][c]
      end
    end
  end
  false
end
''',
      'rust': r'''
fn reduce_3sat(clauses: &[[i32; 3]]) -> (usize, Vec<(usize, usize)>) {
    let mut verts: Vec<(usize, i32)> = Vec::new();
    for (i, c) in clauses.iter().enumerate() {
        for j in 0..3 {
            verts.push((i, c[j]));
        }
    }
    let mut edges = Vec::new();
    for a in 0..verts.len() {
        for b in (a + 1)..verts.len() {
            if verts[a].0 != verts[b].0 && verts[a].1 != -verts[b].1 {
                edges.push((a, b));
            }
        }
    }
    (verts.len(), edges)
}

fn has_clique(n: usize, edges: &[(usize, usize)], k: usize) -> bool {
    let mut adj = vec![vec![false; n]; n];
    for &(u, v) in edges {
        adj[u][v] = true;
        adj[v][u] = true;
    }
    for a in 0..n {
        for b in (a + 1)..n {
            if !adj[a][b] { continue; }
            for c in (b + 1)..n {
                if adj[a][c] && adj[b][c] { return true; }
            }
        }
    }
    false
}
''',
      'kotlin': r'''
fun reduce3SAT(clauses: List<IntArray>): Pair<Int, List<Pair<Int, Int>>> {
    val verts = mutableListOf<Pair<Int, Int>>()
    clauses.forEachIndexed { i, c ->
        for (j in 0 until 3) verts.add(i to c[j])
    }
    val edges = mutableListOf<Pair<Int, Int>>()
    for (a in verts.indices) {
        for (b in a + 1 until verts.size) {
            if (verts[a].first != verts[b].first && verts[a].second != -verts[b].second) {
                edges.add(a to b)
            }
        }
    }
    return verts.size to edges
}

fun hasClique(n: Int, edges: List<Pair<Int, Int>>, k: Int): Boolean {
    val adj = Array(n) { BooleanArray(n) }
    for ((u, v) in edges) {
        adj[u][v] = true
        adj[v][u] = true
    }
    for (a in 0 until n) {
        for (b in a + 1 until n) {
            if (!adj[a][b]) continue
            for (c in b + 1 until n) {
                if (adj[a][c] && adj[b][c]) return true
            }
        }
    }
    return false
}
''',
      'swift': r'''
func reduce3SAT(_ clauses: [[Int]]) -> (Int, [(Int, Int)]) {
    var verts: [(Int, Int)] = []
    for (i, c) in clauses.enumerated() {
        for j in 0..<3 { verts.append((i, c[j])) }
    }
    var edges: [(Int, Int)] = []
    for a in 0..<verts.count {
        for b in (a + 1)..<verts.count {
            if verts[a].0 != verts[b].0 && verts[a].1 != -verts[b].1 {
                edges.append((a, b))
            }
        }
    }
    return (verts.count, edges)
}

func hasClique(_ n: Int, _ edges: [(Int, Int)], _ k: Int) -> Bool {
    var adj = [[Bool]](repeating: [Bool](repeating: false, count: n), count: n)
    for (u, v) in edges {
        adj[u][v] = true
        adj[v][u] = true
    }
    for a in 0..<n {
        for b in (a + 1)..<n {
            if !adj[a][b] { continue }
            for c in (b + 1)..<n {
                if adj[a][c] && adj[b][c] { return true }
            }
        }
    }
    return false
}
''',
    },
  ),
  CodeTemplate(
    id: 'shell-sort',
    title: '希尔排序',
    english: 'Shell Sort',
    summary: '按增量分组插入排序',
    category: DemoCategory.sort,
    demoId: 'shell-sort',
    codes: <String, String>{
      'cpp': r'''
#include <vector>
using namespace std;

void shellSort(vector<int>& a) {
    int n = (int)a.size();
    for (int gap = n / 2; gap > 0; gap /= 2) {
        for (int i = gap; i < n; i++) {
            int v = a[i];
            int j = i;
            while (j >= gap && a[j - gap] > v) {
                a[j] = a[j - gap];
                j -= gap;
            }
            a[j] = v;
        }
    }
}
''',
      'python': r'''
def shell_sort(a):
    n = len(a)
    gap = n // 2
    while gap > 0:
        for i in range(gap, n):
            v = a[i]
            j = i
            while j >= gap and a[j - gap] > v:
                a[j] = a[j - gap]
                j -= gap
            a[j] = v
        gap //= 2
    return a
''',
      'java': r'''
class ShellSort {
    static void shellSort(int[] a) {
        int n = a.length;
        for (int gap = n / 2; gap > 0; gap /= 2) {
            for (int i = gap; i < n; i++) {
                int v = a[i];
                int j = i;
                while (j >= gap && a[j - gap] > v) {
                    a[j] = a[j - gap];
                    j -= gap;
                }
                a[j] = v;
            }
        }
    }
}
''',
      'javascript': r'''
function shellSort(a) {
  const n = a.length;
  for (let gap = Math.floor(n / 2); gap > 0; gap = Math.floor(gap / 2)) {
    for (let i = gap; i < n; i++) {
      const v = a[i];
      let j = i;
      while (j >= gap && a[j - gap] > v) {
        a[j] = a[j - gap];
        j -= gap;
      }
      a[j] = v;
    }
  }
  return a;
}
''',
      'go': r'''
package main

func shellSort(a []int) {
	n := len(a)
	for gap := n / 2; gap > 0; gap /= 2 {
		for i := gap; i < n; i++ {
			v := a[i]
			j := i
			for j >= gap && a[j-gap] > v {
				a[j] = a[j-gap]
				j -= gap
			}
			a[j] = v
		}
	}
}
''',
      'php': r'''
<?php
function shellSort(array &$a): void {
    $n = count($a);
    for ($gap = intdiv($n, 2); $gap > 0; $gap = intdiv($gap, 2)) {
        for ($i = $gap; $i < $n; $i++) {
            $v = $a[$i];
            $j = $i;
            while ($j >= $gap && $a[$j - $gap] > $v) {
                $a[$j] = $a[$j - $gap];
                $j -= $gap;
            }
            $a[$j] = $v;
        }
    }
}
''',
      'typescript': r'''
function shellSort(a: number[]): number[] {
  const n = a.length;
  for (let gap = Math.floor(n / 2); gap > 0; gap = Math.floor(gap / 2)) {
    for (let i = gap; i < n; i++) {
      const v = a[i];
      let j = i;
      while (j >= gap && a[j - gap] > v) {
        a[j] = a[j - gap];
        j -= gap;
      }
      a[j] = v;
    }
  }
  return a;
}
''',
      'ruby': r'''
def shell_sort(a)
  n = a.length
  gap = n / 2
  while gap > 0
    i = gap
    while i < n
      v = a[i]
      j = i
      while j >= gap && a[j - gap] > v
        a[j] = a[j - gap]
        j -= gap
      end
      a[j] = v
      i += 1
    end
    gap /= 2
  end
  a
end
''',
      'rust': r'''
fn shell_sort(a: &mut Vec<i32>) {
    let n = a.len();
    let mut gap = n / 2;
    while gap > 0 {
        for i in gap..n {
            let v = a[i];
            let mut j = i;
            while j >= gap && a[j - gap] > v {
                a[j] = a[j - gap];
                j -= gap;
            }
            a[j] = v;
        }
        gap /= 2;
    }
}
''',
      'kotlin': r'''
fun shellSort(a: IntArray) {
    val n = a.size
    var gap = n / 2
    while (gap > 0) {
        for (i in gap until n) {
            val v = a[i]
            var j = i
            while (j >= gap && a[j - gap] > v) {
                a[j] = a[j - gap]
                j -= gap
            }
            a[j] = v
        }
        gap /= 2
    }
}
''',
      'swift': r'''
func shellSort(_ a: inout [Int]) {
    let n = a.count
    var gap = n / 2
    while gap > 0 {
        for i in gap..<n {
            let v = a[i]
            var j = i
            while j >= gap && a[j - gap] > v {
                a[j] = a[j - gap]
                j -= gap
            }
            a[j] = v
        }
        gap /= 2
    }
}
''',
    },
  ),
  CodeTemplate(
    id: 'comb-sort',
    title: '梳排序',
    english: 'Comb Sort',
    summary: '用缩小的间距消除小元素尾巴',
    category: DemoCategory.sort,
    demoId: 'comb-sort',
    codes: <String, String>{
      'cpp': r'''
#include <vector>
#include <utility>

void combSort(std::vector<int>& a) {
    int n = (int)a.size();
    int gap = n;
    double shrink = 1.3;
    bool swapped = true;
    while (gap > 1 || swapped) {
        gap = (int)(gap / shrink);
        if (gap < 1) gap = 1;
        swapped = false;
        for (int i = 0; i + gap < n; i++) {
            if (a[i] > a[i + gap]) {
                std::swap(a[i], a[i + gap]);
                swapped = true;
            }
        }
    }
}
''',
      'python': r'''
def comb_sort(a):
    n = len(a)
    gap = n
    shrink = 1.3
    swapped = True
    while gap > 1 or swapped:
        gap = int(gap / shrink)
        if gap < 1:
            gap = 1
        swapped = False
        for i in range(n - gap):
            if a[i] > a[i + gap]:
                a[i], a[i + gap] = a[i + gap], a[i]
                swapped = True
    return a
''',
      'java': r'''
public class CombSort {
    public static void combSort(int[] a) {
        int n = a.length;
        int gap = n;
        double shrink = 1.3;
        boolean swapped = true;
        while (gap > 1 || swapped) {
            gap = (int) (gap / shrink);
            if (gap < 1) gap = 1;
            swapped = false;
            for (int i = 0; i + gap < n; i++) {
                if (a[i] > a[i + gap]) {
                    int t = a[i];
                    a[i] = a[i + gap];
                    a[i + gap] = t;
                    swapped = true;
                }
            }
        }
    }
}
''',
      'javascript': r'''
function combSort(a) {
  const n = a.length;
  let gap = n;
  const shrink = 1.3;
  let swapped = true;
  while (gap > 1 || swapped) {
    gap = Math.floor(gap / shrink);
    if (gap < 1) gap = 1;
    swapped = false;
    for (let i = 0; i + gap < n; i++) {
      if (a[i] > a[i + gap]) {
        const t = a[i];
        a[i] = a[i + gap];
        a[i + gap] = t;
        swapped = true;
      }
    }
  }
  return a;
}
''',
      'go': r'''
package main

func combSort(a []int) {
	n := len(a)
	gap := n
	shrink := 1.3
	swapped := true
	for gap > 1 || swapped {
		gap = int(float64(gap) / shrink)
		if gap < 1 {
			gap = 1
		}
		swapped = false
		for i := 0; i+gap < n; i++ {
			if a[i] > a[i+gap] {
				a[i], a[i+gap] = a[i+gap], a[i]
				swapped = true
			}
		}
	}
}
''',
      'php': r'''
<?php
function combSort(array &$a): void {
    $n = count($a);
    $gap = $n;
    $shrink = 1.3;
    $swapped = true;
    while ($gap > 1 || $swapped) {
        $gap = (int)($gap / $shrink);
        if ($gap < 1) {
            $gap = 1;
        }
        $swapped = false;
        for ($i = 0; $i + $gap < $n; $i++) {
            if ($a[$i] > $a[$i + $gap]) {
                $tmp = $a[$i];
                $a[$i] = $a[$i + $gap];
                $a[$i + $gap] = $tmp;
                $swapped = true;
            }
        }
    }
}
''',
      'typescript': r'''
function combSort(a: number[]): number[] {
  const n = a.length;
  let gap = n;
  const shrink = 1.3;
  let swapped = true;
  while (gap > 1 || swapped) {
    gap = Math.floor(gap / shrink);
    if (gap < 1) gap = 1;
    swapped = false;
    for (let i = 0; i + gap < n; i++) {
      if (a[i] > a[i + gap]) {
        const t = a[i];
        a[i] = a[i + gap];
        a[i + gap] = t;
        swapped = true;
      }
    }
  }
  return a;
}
''',
      'ruby': r'''
def comb_sort(a)
  n = a.length
  gap = n
  shrink = 1.3
  swapped = true
  while gap > 1 || swapped
    gap = (gap / shrink).to_i
    gap = 1 if gap < 1
    swapped = false
    i = 0
    while i + gap < n
      if a[i] > a[i + gap]
        a[i], a[i + gap] = a[i + gap], a[i]
        swapped = true
      end
      i += 1
    end
  end
  a
end
''',
      'rust': r'''
fn comb_sort(a: &mut [i32]) {
    let n = a.len();
    let mut gap = n;
    let shrink = 1.3_f64;
    let mut swapped = true;
    while gap > 1 || swapped {
        gap = (gap as f64 / shrink) as usize;
        if gap < 1 {
            gap = 1;
        }
        swapped = false;
        let mut i = 0;
        while i + gap < n {
            if a[i] > a[i + gap] {
                a.swap(i, i + gap);
                swapped = true;
            }
            i += 1;
        }
    }
}
''',
      'kotlin': r'''
fun combSort(a: IntArray) {
    val n = a.size
    var gap = n
    val shrink = 1.3
    var swapped = true
    while (gap > 1 || swapped) {
        gap = (gap / shrink).toInt()
        if (gap < 1) gap = 1
        swapped = false
        var i = 0
        while (i + gap < n) {
            if (a[i] > a[i + gap]) {
                val t = a[i]
                a[i] = a[i + gap]
                a[i + gap] = t
                swapped = true
            }
            i++
        }
    }
}
''',
      'swift': r'''
func combSort(_ a: inout [Int]) {
    let n = a.count
    var gap = n
    let shrink = 1.3
    var swapped = true
    while gap > 1 || swapped {
        gap = Int(Double(gap) / shrink)
        if gap < 1 { gap = 1 }
        swapped = false
        var i = 0
        while i + gap < n {
            if a[i] > a[i + gap] {
                a.swapAt(i, i + gap)
                swapped = true
            }
            i += 1
        }
    }
}
''',
    },
  ),
  CodeTemplate(
    id: 'cycle-sort',
    title: '循环排序',
    english: 'Cycle Sort',
    summary: '每个元素只写一次的原地排序',
    category: DemoCategory.sort,
    demoId: 'cycle-sort',
    codes: <String, String>{
      'cpp': r'''
#include <vector>
#include <utility>

void cycleSort(std::vector<int>& a) {
    int n = (int)a.size();
    for (int start = 0; start < n - 1; start++) {
        int item = a[start];
        int pos = start;
        for (int i = start + 1; i < n; i++) {
            if (a[i] < item) pos++;
        }
        if (pos == start) continue;
        while (item == a[pos]) pos++;
        std::swap(a[pos], item);
        while (pos != start) {
            pos = start;
            for (int i = start + 1; i < n; i++) {
                if (a[i] < item) pos++;
            }
            while (item == a[pos]) pos++;
            std::swap(a[pos], item);
        }
    }
}
''',
      'python': r'''
def cycle_sort(a):
    n = len(a)
    for start in range(n - 1):
        item = a[start]
        pos = start
        for i in range(start + 1, n):
            if a[i] < item:
                pos += 1
        if pos == start:
            continue
        while item == a[pos]:
            pos += 1
        a[pos], item = item, a[pos]
        while pos != start:
            pos = start
            for i in range(start + 1, n):
                if a[i] < item:
                    pos += 1
            while item == a[pos]:
                pos += 1
            a[pos], item = item, a[pos]
    return a
''',
      'java': r'''
public class CycleSort {
    public static void cycleSort(int[] a) {
        int n = a.length;
        for (int start = 0; start < n - 1; start++) {
            int item = a[start];
            int pos = start;
            for (int i = start + 1; i < n; i++) {
                if (a[i] < item) pos++;
            }
            if (pos == start) continue;
            while (item == a[pos]) pos++;
            int tmp = a[pos]; a[pos] = item; item = tmp;
            while (pos != start) {
                pos = start;
                for (int i = start + 1; i < n; i++) {
                    if (a[i] < item) pos++;
                }
                while (item == a[pos]) pos++;
                tmp = a[pos]; a[pos] = item; item = tmp;
            }
        }
    }
}
''',
      'javascript': r'''
function cycleSort(a) {
  const n = a.length;
  for (let start = 0; start < n - 1; start++) {
    let item = a[start];
    let pos = start;
    for (let i = start + 1; i < n; i++) {
      if (a[i] < item) pos++;
    }
    if (pos === start) continue;
    while (item === a[pos]) pos++;
    [a[pos], item] = [item, a[pos]];
    while (pos !== start) {
      pos = start;
      for (let i = start + 1; i < n; i++) {
        if (a[i] < item) pos++;
      }
      while (item === a[pos]) pos++;
      [a[pos], item] = [item, a[pos]];
    }
  }
  return a;
}
''',
      'go': r'''
package main

func cycleSort(a []int) {
	n := len(a)
	for start := 0; start < n-1; start++ {
		item := a[start]
		pos := start
		for i := start + 1; i < n; i++ {
			if a[i] < item {
				pos++
			}
		}
		if pos == start {
			continue
		}
		for item == a[pos] {
			pos++
		}
		a[pos], item = item, a[pos]
		for pos != start {
			pos = start
			for i := start + 1; i < n; i++ {
				if a[i] < item {
					pos++
				}
			}
			for item == a[pos] {
				pos++
			}
			a[pos], item = item, a[pos]
		}
	}
}
''',
      'php': r'''
<?php
function cycleSort(array &$a): void {
    $n = count($a);
    for ($start = 0; $start < $n - 1; $start++) {
        $item = $a[$start];
        $pos = $start;
        for ($i = $start + 1; $i < $n; $i++) {
            if ($a[$i] < $item) $pos++;
        }
        if ($pos == $start) continue;
        while ($item == $a[$pos]) $pos++;
        [$a[$pos], $item] = [$item, $a[$pos]];
        while ($pos != $start) {
            $pos = $start;
            for ($i = $start + 1; $i < $n; $i++) {
                if ($a[$i] < $item) $pos++;
            }
            while ($item == $a[$pos]) $pos++;
            [$a[$pos], $item] = [$item, $a[$pos]];
        }
    }
}
''',
      'typescript': r'''
function cycleSort(a: number[]): number[] {
  const n = a.length;
  for (let start = 0; start < n - 1; start++) {
    let item = a[start];
    let pos = start;
    for (let i = start + 1; i < n; i++) {
      if (a[i] < item) pos++;
    }
    if (pos === start) continue;
    while (item === a[pos]) pos++;
    [a[pos], item] = [item, a[pos]];
    while (pos !== start) {
      pos = start;
      for (let i = start + 1; i < n; i++) {
        if (a[i] < item) pos++;
      }
      while (item === a[pos]) pos++;
      [a[pos], item] = [item, a[pos]];
    }
  }
  return a;
}
''',
      'ruby': r'''
def cycle_sort(a)
  n = a.length
  (0...n - 1).each do |start|
    item = a[start]
    pos = start
    ((start + 1)...n).each { |i| pos += 1 if a[i] < item }
    next if pos == start
    pos += 1 while item == a[pos]
    a[pos], item = item, a[pos]
    while pos != start
      pos = start
      ((start + 1)...n).each { |i| pos += 1 if a[i] < item }
      pos += 1 while item == a[pos]
      a[pos], item = item, a[pos]
    end
  end
  a
end
''',
      'rust': r'''
fn cycle_sort(a: &mut [i32]) {
    let n = a.len();
    for start in 0..n.saturating_sub(1) {
        let mut item = a[start];
        let mut pos = start;
        for i in (start + 1)..n {
            if a[i] < item {
                pos += 1;
            }
        }
        if pos == start {
            continue;
        }
        while item == a[pos] {
            pos += 1;
        }
        a.swap(pos, start);
        item = a[start];
        while pos != start {
            pos = start;
            for i in (start + 1)..n {
                if a[i] < item {
                    pos += 1;
                }
            }
            while item == a[pos] {
                pos += 1;
            }
            a.swap(pos, start);
            item = a[start];
        }
    }
}
''',
      'kotlin': r'''
fun cycleSort(a: IntArray) {
    val n = a.size
    for (start in 0 until n - 1) {
        var item = a[start]
        var pos = start
        for (i in start + 1 until n) {
            if (a[i] < item) pos++
        }
        if (pos == start) continue
        while (item == a[pos]) pos++
        val tmp = a[pos]; a[pos] = item; item = tmp
        while (pos != start) {
            pos = start
            for (i in start + 1 until n) {
                if (a[i] < item) pos++
            }
            while (item == a[pos]) pos++
            val t = a[pos]; a[pos] = item; item = t
        }
    }
}
''',
      'swift': r'''
func cycleSort(_ a: inout [Int]) {
    let n = a.count
    for start in 0..<(n - 1) {
        var item = a[start]
        var pos = start
        for i in (start + 1)..<n {
            if a[i] < item { pos += 1 }
        }
        if pos == start { continue }
        while item == a[pos] { pos += 1 }
        a.swapAt(pos, start)
        item = a[start]
        while pos != start {
            pos = start
            for i in (start + 1)..<n {
                if a[i] < item { pos += 1 }
            }
            while item == a[pos] { pos += 1 }
            a.swapAt(pos, start)
            item = a[start]
        }
    }
}
''',
    },
  ),
  CodeTemplate(
    id: 'pancake-sort',
    title: '煎饼排序',
    english: 'Pancake Sort',
    summary: '只用翻转操作完成排序',
    category: DemoCategory.sort,
    demoId: 'pancake-sort',
    codes: <String, String>{
      'cpp': r'''
#include <vector>
#include <algorithm>

std::vector<int> pancakeSort(std::vector<int> a) {
    int n = (int)a.size();
    while (n > 1) {
        int mi = 0;
        for (int i = 1; i < n; i++) {
            if (a[i] > a[mi]) mi = i;
        }
        if (mi != n - 1) {
            if (mi > 0) std::reverse(a.begin(), a.begin() + mi + 1);
            std::reverse(a.begin(), a.begin() + n);
        }
        n--;
    }
    return a;
}
''',
      'python': r'''
def pancake_sort(a):
    n = len(a)
    while n > 1:
        mi = 0
        for i in range(1, n):
            if a[i] > a[mi]:
                mi = i
        if mi != n - 1:
            if mi > 0:
                a[:mi + 1] = a[:mi + 1][::-1]
            a[:n] = a[:n][::-1]
        n -= 1
    return a
''',
      'java': r'''
class PancakeSort {
    static int[] pancakeSort(int[] a) {
        int n = a.length;
        while (n > 1) {
            int mi = 0;
            for (int i = 1; i < n; i++) {
                if (a[i] > a[mi]) mi = i;
            }
            if (mi != n - 1) {
                if (mi > 0) reverse(a, 0, mi);
                reverse(a, 0, n - 1);
            }
            n--;
        }
        return a;
    }

    static void reverse(int[] a, int i, int j) {
        while (i < j) {
            int t = a[i]; a[i] = a[j]; a[j] = t;
            i++; j--;
        }
    }
}
''',
      'javascript': r'''
function pancakeSort(a) {
  for (let n = a.length; n > 1; n--) {
    let mi = 0;
    for (let i = 1; i < n; i++) {
      if (a[i] > a[mi]) mi = i;
    }
    if (mi === n - 1) continue;
    if (mi > 0) {
      for (let i = 0, j = mi; i < j; i++, j--) {
        [a[i], a[j]] = [a[j], a[i]];
      }
    }
    for (let i = 0, j = n - 1; i < j; i++, j--) {
      [a[i], a[j]] = [a[j], a[i]];
    }
  }
  return a;
}
''',
      'go': r'''
package main

func pancakeSort(a []int) []int {
	for n := len(a); n > 1; n-- {
		mi := 0
		for i := 1; i < n; i++ {
			if a[i] > a[mi] {
				mi = i
			}
		}
		if mi == n-1 {
			continue
		}
		if mi > 0 {
			for i, j := 0, mi; i < j; i, j = i+1, j-1 {
				a[i], a[j] = a[j], a[i]
			}
		}
		for i, j := 0, n-1; i < j; i, j = i+1, j-1 {
			a[i], a[j] = a[j], a[i]
		}
	}
	return a
}
''',
      'php': r'''
<?php
function pancakeSort(array $a): array {
    $n = count($a);
    for ($size = $n; $size > 1; $size--) {
        $mi = 0;
        for ($i = 1; $i < $size; $i++) {
            if ($a[$i] > $a[$mi]) $mi = $i;
        }
        if ($mi == $size - 1) continue;
        if ($mi > 0) {
            $a = array_merge(array_reverse(array_slice($a, 0, $mi + 1)), array_slice($a, $mi + 1));
        }
        $a = array_merge(array_reverse(array_slice($a, 0, $size)), array_slice($a, $size));
    }
    return $a;
}
''',
      'typescript': r'''
function pancakeSort(a: number[]): number[] {
  for (let n = a.length; n > 1; n--) {
    let mi = 0;
    for (let i = 1; i < n; i++) {
      if (a[i] > a[mi]) mi = i;
    }
    if (mi === n - 1) continue;
    if (mi > 0) {
      for (let i = 0, j = mi; i < j; i++, j--) {
        [a[i], a[j]] = [a[j], a[i]];
      }
    }
    for (let i = 0, j = n - 1; i < j; i++, j--) {
      [a[i], a[j]] = [a[j], a[i]];
    }
  }
  return a;
}
''',
      'ruby': r'''
def pancake_sort(a)
  n = a.length
  while n > 1
    mi = 0
    (1...n).each { |i| mi = i if a[i] > a[mi] }
    if mi != n - 1
      a[0..mi] = a[0..mi].reverse if mi > 0
      a[0...n] = a[0...n].reverse
    end
    n -= 1
  end
  a
end
''',
      'rust': r'''
fn pancake_sort(a: &mut Vec<i32>) {
    let mut n = a.len();
    while n > 1 {
        let mut mi = 0;
        for i in 1..n {
            if a[i] > a[mi] {
                mi = i;
            }
        }
        if mi != n - 1 {
            if mi > 0 {
                a[..=mi].reverse();
            }
            a[..n].reverse();
        }
        n -= 1;
    }
}
''',
      'kotlin': r'''
fun pancakeSort(a: IntArray): IntArray {
    var n = a.size
    while (n > 1) {
        var mi = 0
        for (i in 1 until n) {
            if (a[i] > a[mi]) mi = i
        }
        if (mi != n - 1) {
            if (mi > 0) {
                var i = 0
                var j = mi
                while (i < j) {
                    val t = a[i]; a[i] = a[j]; a[j] = t
                    i++; j--
                }
            }
            var i = 0
            var j = n - 1
            while (i < j) {
                val t = a[i]; a[i] = a[j]; a[j] = t
                i++; j--
            }
        }
        n--
    }
    return a
}
''',
      'swift': r'''
func pancakeSort(_ a: inout [Int]) {
    var n = a.count
    while n > 1 {
        var mi = 0
        for i in 1..<n {
            if a[i] > a[mi] { mi = i }
        }
        if mi != n - 1 {
            if mi > 0 {
                a[0...mi].reverse()
            }
            a[0..<n].reverse()
        }
        n -= 1
    }
}
''',
    },
  ),
  CodeTemplate(
    id: 'counting-sort',
    title: '计数排序',
    english: 'Counting Sort',
    summary: '统计每个值的出现次数',
    category: DemoCategory.sort,
    demoId: 'counting-sort',
    codes: <String, String>{
      'cpp': r'''
#include <vector>
#include <algorithm>

std::vector<int> countingSort(const std::vector<int>& a) {
    if (a.empty()) return a;
    int minV = *std::min_element(a.begin(), a.end());
    int maxV = *std::max_element(a.begin(), a.end());
    std::vector<int> count(maxV - minV + 1, 0);
    for (int v : a) count[v - minV]++;
    std::vector<int> res;
    res.reserve(a.size());
    for (int i = 0; i < (int)count.size(); i++) {
        for (int j = 0; j < count[i]; j++) res.push_back(i + minV);
    }
    return res;
}
''',
      'python': r'''
def counting_sort(a):
    if not a:
        return a
    min_v, max_v = min(a), max(a)
    count = [0] * (max_v - min_v + 1)
    for v in a:
        count[v - min_v] += 1
    res = []
    for i, c in enumerate(count):
        res.extend([i + min_v] * c)
    return res
''',
      'java': r'''
public class CountingSort {
    public static int[] countingSort(int[] a) {
        if (a.length == 0) return a;
        int minV = a[0], maxV = a[0];
        for (int v : a) {
            if (v < minV) minV = v;
            if (v > maxV) maxV = v;
        }
        int[] count = new int[maxV - minV + 1];
        for (int v : a) count[v - minV]++;
        int[] res = new int[a.length];
        int idx = 0;
        for (int i = 0; i < count.length; i++) {
            for (int j = 0; j < count[i]; j++) res[idx++] = i + minV;
        }
        return res;
    }
}
''',
      'javascript': r'''
function countingSort(a) {
  if (a.length === 0) return a;
  const minV = Math.min(...a);
  const maxV = Math.max(...a);
  const count = new Array(maxV - minV + 1).fill(0);
  for (const v of a) count[v - minV]++;
  const res = [];
  for (let i = 0; i < count.length; i++) {
    for (let j = 0; j < count[i]; j++) res.push(i + minV);
  }
  return res;
}
''',
      'go': r'''
package main

func countingSort(a []int) []int {
	if len(a) == 0 {
		return a
	}
	minV, maxV := a[0], a[0]
	for _, v := range a {
		if v < minV {
			minV = v
		}
		if v > maxV {
			maxV = v
		}
	}
	count := make([]int, maxV-minV+1)
	for _, v := range a {
		count[v-minV]++
	}
	res := make([]int, 0, len(a))
	for i, c := range count {
		for j := 0; j < c; j++ {
			res = append(res, i+minV)
		}
	}
	return res
}
''',
      'php': r'''
<?php
function countingSort($a) {
    if (count($a) === 0) return $a;
    $minV = min($a);
    $maxV = max($a);
    $count = array_fill(0, $maxV - $minV + 1, 0);
    foreach ($a as $v) {
        $count[$v - $minV]++;
    }
    $res = [];
    foreach ($count as $i => $c) {
        for ($j = 0; $j < $c; $j++) {
            $res[] = $i + $minV;
        }
    }
    return $res;
}
''',
      'typescript': r'''
function countingSort(a: number[]): number[] {
  if (a.length === 0) return a;
  const minV = Math.min(...a);
  const maxV = Math.max(...a);
  const count: number[] = new Array(maxV - minV + 1).fill(0);
  for (const v of a) count[v - minV]++;
  const res: number[] = [];
  for (let i = 0; i < count.length; i++) {
    for (let j = 0; j < count[i]; j++) res.push(i + minV);
  }
  return res;
}
''',
      'ruby': r'''
def counting_sort(a)
  return a if a.empty?
  min_v = a.min
  max_v = a.max
  count = Array.new(max_v - min_v + 1, 0)
  a.each { |v| count[v - min_v] += 1 }
  res = []
  count.each_with_index do |c, i|
    c.times { res << i + min_v }
  end
  res
end
''',
      'rust': r'''
fn counting_sort(a: &[i32]) -> Vec<i32> {
    if a.is_empty() {
        return Vec::new();
    }
    let min_v = *a.iter().min().unwrap();
    let max_v = *a.iter().max().unwrap();
    let mut count = vec![0usize; (max_v - min_v + 1) as usize];
    for &v in a {
        count[(v - min_v) as usize] += 1;
    }
    let mut res = Vec::with_capacity(a.len());
    for (i, &c) in count.iter().enumerate() {
        for _ in 0..c {
            res.push(i as i32 + min_v);
        }
    }
    res
}
''',
      'kotlin': r'''
fun countingSort(a: IntArray): IntArray {
    if (a.isEmpty()) return a
    val minV = a.minOrNull()!!
    val maxV = a.maxOrNull()!!
    val count = IntArray(maxV - minV + 1)
    for (v in a) count[v - minV]++
    val res = ArrayList<Int>(a.size)
    for (i in count.indices) {
        repeat(count[i]) { res.add(i + minV) }
    }
    return res.toIntArray()
}
''',
      'swift': r'''
func countingSort(_ a: [Int]) -> [Int] {
    guard let minV = a.min(), let maxV = a.max() else { return a }
    var count = [Int](repeating: 0, count: maxV - minV + 1)
    for v in a { count[v - minV] += 1 }
    var res = [Int]()
    res.reserveCapacity(a.count)
    for (i, c) in count.enumerated() {
        for _ in 0..<c { res.append(i + minV) }
    }
    return res
}
''',
    },
  ),
  CodeTemplate(
    id: 'bucket-sort',
    title: '桶排序',
    english: 'Bucket Sort',
    summary: '分桶后各桶分别排序',
    category: DemoCategory.sort,
    demoId: 'bucket-sort',
    codes: <String, String>{
      'cpp': r'''
#include <vector>
#include <algorithm>

void bucketSort(std::vector<double>& a, int n) {
    if (a.empty() || n <= 0) return;
    double mn = a[0], mx = a[0];
    for (double v : a) {
        if (v < mn) mn = v;
        if (v > mx) mx = v;
    }
    if (mx == mn) return;
    std::vector<std::vector<double>> buckets(n);
    for (double v : a) {
        int idx = (int)((v - mn) / (mx - mn) * (n - 1));
        if (idx >= n) idx = n - 1;
        buckets[idx].push_back(v);
    }
    int k = 0;
    for (auto& b : buckets) {
        std::sort(b.begin(), b.end());
        for (double v : b) a[k++] = v;
    }
}
''',
      'python': r'''
def bucket_sort(a, n):
    if not a or n <= 0:
        return a
    mn, mx = min(a), max(a)
    if mx == mn:
        return a
    buckets = [[] for _ in range(n)]
    for v in a:
        idx = int((v - mn) / (mx - mn) * (n - 1))
        if idx >= n:
            idx = n - 1
        buckets[idx].append(v)
    k = 0
    for b in buckets:
        b.sort()
        for v in b:
            a[k] = v
            k += 1
    return a
''',
      'java': r'''
class BucketSort {
    static void bucketSort(double[] a, int n) {
        if (a.length == 0 || n <= 0) return;
        double mn = a[0], mx = a[0];
        for (double v : a) {
            if (v < mn) mn = v;
            if (v > mx) mx = v;
        }
        if (mx == mn) return;
        java.util.List<java.util.List<Double>> buckets = new java.util.ArrayList<>();
        for (int i = 0; i < n; i++) buckets.add(new java.util.ArrayList<>());
        for (double v : a) {
            int idx = (int) ((v - mn) / (mx - mn) * (n - 1));
            if (idx >= n) idx = n - 1;
            buckets.get(idx).add(v);
        }
        int k = 0;
        for (java.util.List<Double> b : buckets) {
            java.util.Collections.sort(b);
            for (double v : b) a[k++] = v;
        }
    }
}
''',
      'javascript': r'''
function bucketSort(a, n) {
  if (a.length === 0 || n <= 0) return a;
  let mn = a[0], mx = a[0];
  for (const v of a) {
    if (v < mn) mn = v;
    if (v > mx) mx = v;
  }
  if (mx === mn) return a;
  const buckets = Array.from({ length: n }, () => []);
  for (const v of a) {
    const idx = Math.min(n - 1, Math.floor(((v - mn) / (mx - mn)) * (n - 1)));
    buckets[idx].push(v);
  }
  let k = 0;
  for (const b of buckets) {
    b.sort((x, y) => x - y);
    for (const v of b) a[k++] = v;
  }
  return a;
}
''',
      'go': r'''
package main

func bucketSort(a []float64, n int) {
	if len(a) == 0 || n <= 0 {
		return
	}
	mn, mx := a[0], a[0]
	for _, v := range a {
		if v < mn {
			mn = v
		}
		if v > mx {
			mx = v
		}
	}
	if mx == mn {
		return
	}
	buckets := make([][]float64, n)
	for _, v := range a {
		idx := int((v - mn) / (mx - mn) * float64(n-1))
		buckets[idx] = append(buckets[idx], v)
	}
	k := 0
	for _, b := range buckets {
		for i := 1; i < len(b); i++ {
			cur := b[i]
			j := i - 1
			for j >= 0 && b[j] > cur {
				b[j+1] = b[j]
				j--
			}
			b[j+1] = cur
		}
		for _, v := range b {
			a[k] = v
			k++
		}
	}
}
''',
      'php': r'''
<?php
function bucketSort(array &$a, int $n): void {
    $len = count($a);
    if ($len === 0 || $n <= 0) return;
    $mn = $a[0];
    $mx = $a[0];
    foreach ($a as $v) {
        if ($v < $mn) $mn = $v;
        if ($v > $mx) $mx = $v;
    }
    if ($mx == $mn) return;
    $buckets = array_fill(0, $n, []);
    foreach ($a as $v) {
        $idx = (int)(($v - $mn) / ($mx - $mn) * ($n - 1));
        $buckets[$idx][] = $v;
    }
    $k = 0;
    foreach ($buckets as $b) {
        sort($b);
        foreach ($b as $v) {
            $a[$k++] = $v;
        }
    }
}
''',
      'typescript': r'''
function bucketSort(a: number[], n: number): number[] {
  if (a.length === 0 || n <= 0) return a;
  let mn = a[0], mx = a[0];
  for (const v of a) {
    if (v < mn) mn = v;
    if (v > mx) mx = v;
  }
  if (mx === mn) return a;
  const buckets: number[][] = Array.from({ length: n }, () => []);
  for (const v of a) {
    const idx = Math.min(n - 1, Math.floor(((v - mn) / (mx - mn)) * (n - 1)));
    buckets[idx].push(v);
  }
  let k = 0;
  for (const b of buckets) {
    b.sort((x, y) => x - y);
    for (const v of b) a[k++] = v;
  }
  return a;
}
''',
      'ruby': r'''
def bucket_sort(a, n)
  return a if a.empty? || n <= 0
  mn, mx = a.minmax
  return a if mx == mn
  buckets = Array.new(n) { [] }
  a.each do |v|
    idx = ((v - mn) / (mx - mn) * (n - 1)).floor
    idx = n - 1 if idx >= n
    buckets[idx] << v
  end
  k = 0
  buckets.each do |b|
    b.sort!
    b.each do |v|
      a[k] = v
      k += 1
    end
  end
  a
end
''',
      'rust': r'''
fn bucket_sort(a: &mut Vec<f64>, n: usize) {
    if a.is_empty() || n == 0 {
        return;
    }
    let mut mn = a[0];
    let mut mx = a[0];
    for &v in a.iter() {
        if v < mn { mn = v; }
        if v > mx { mx = v; }
    }
    if mx == mn {
        return;
    }
    let mut buckets: Vec<Vec<f64>> = vec![Vec::new(); n];
    for &v in a.iter() {
        let mut idx = ((v - mn) / (mx - mn) * (n - 1) as f64) as usize;
        if idx >= n { idx = n - 1; }
        buckets[idx].push(v);
    }
    let mut k = 0;
    for b in buckets.iter_mut() {
        b.sort_by(|x, y| x.partial_cmp(y).unwrap());
        for &v in b.iter() {
            a[k] = v;
            k += 1;
        }
    }
}
''',
      'kotlin': r'''
fun bucketSort(a: DoubleArray, n: Int) {
    if (a.isEmpty() || n <= 0) return
    var mn = a[0]
    var mx = a[0]
    for (v in a) {
        if (v < mn) mn = v
        if (v > mx) mx = v
    }
    if (mx == mn) return
    val buckets = Array(n) { ArrayList<Double>() }
    for (v in a) {
        val idx = minOf(n - 1, ((v - mn) / (mx - mn) * (n - 1)).toInt())
        buckets[idx].add(v)
    }
    var k = 0
    for (b in buckets) {
        b.sort()
        for (v in b) a[k++] = v
    }
}
''',
      'swift': r'''
func bucketSort(_ a: inout [Double], _ n: Int) {
    if a.isEmpty || n <= 0 { return }
    var mn = a[0], mx = a[0]
    for v in a {
        if v < mn { mn = v }
        if v > mx { mx = v }
    }
    if mx == mn { return }
    var buckets = [[Double]](repeating: [], count: n)
    for v in a {
        var idx = Int((v - mn) / (mx - mn) * Double(n - 1))
        if idx >= n { idx = n - 1 }
        buckets[idx].append(v)
    }
    var k = 0
    for b in buckets {
        for v in b.sorted() {
            a[k] = v
            k += 1
        }
    }
}
''',
    },
  ),
  CodeTemplate(
    id: 'radix-sort',
    title: '基数排序',
    english: 'Radix Sort',
    summary: '按每一位稳定排序（LSD）',
    category: DemoCategory.sort,
    demoId: 'radix-sort',
    codes: <String, String>{
      'cpp': r'''
#include <vector>
#include <algorithm>

void radixSort(std::vector<int>& a) {
    if (a.size() < 2) return;
    int max = *std::max_element(a.begin(), a.end());
    for (int exp = 1; max / exp > 0; exp *= 10) {
        int count[10] = {0};
        for (int v : a) count[(v / exp) % 10]++;
        for (int i = 1; i < 10; i++) count[i] += count[i - 1];
        std::vector<int> out(a.size());
        for (int i = (int)a.size() - 1; i >= 0; i--) {
            int d = (a[i] / exp) % 10;
            count[d]--;
            out[count[d]] = a[i];
        }
        a = out;
    }
}
''',
      'python': r'''
def radix_sort(a):
    if len(a) < 2:
        return a
    max_val = max(a)
    exp = 1
    while max_val // exp > 0:
        count = [0] * 10
        for v in a:
            count[(v // exp) % 10] += 1
        for i in range(1, 10):
            count[i] += count[i - 1]
        out = [0] * len(a)
        for i in range(len(a) - 1, -1, -1):
            d = (a[i] // exp) % 10
            count[d] -= 1
            out[count[d]] = a[i]
        a[:] = out
        exp *= 10
    return a
''',
      'java': r'''
class RadixSort {
    static void radixSort(int[] a) {
        if (a.length < 2) return;
        int max = a[0];
        for (int v : a) if (v > max) max = v;
        for (int exp = 1; max / exp > 0; exp *= 10) {
            int[] count = new int[10];
            for (int v : a) count[(v / exp) % 10]++;
            for (int i = 1; i < 10; i++) count[i] += count[i - 1];
            int[] out = new int[a.length];
            for (int i = a.length - 1; i >= 0; i--) {
                int d = (a[i] / exp) % 10;
                count[d]--;
                out[count[d]] = a[i];
            }
            System.arraycopy(out, 0, a, 0, a.length);
        }
    }
}
''',
      'javascript': r'''
function radixSort(a) {
  if (a.length < 2) return a;
  const max = Math.max(...a);
  for (let exp = 1; Math.floor(max / exp) > 0; exp *= 10) {
    const count = new Array(10).fill(0);
    for (const v of a) count[Math.floor(v / exp) % 10]++;
    for (let i = 1; i < 10; i++) count[i] += count[i - 1];
    const out = new Array(a.length);
    for (let i = a.length - 1; i >= 0; i--) {
      const d = Math.floor(a[i] / exp) % 10;
      count[d]--;
      out[count[d]] = a[i];
    }
    for (let i = 0; i < a.length; i++) a[i] = out[i];
  }
  return a;
}
''',
      'go': r'''
package main

func radixSort(a []int) {
	if len(a) < 2 {
		return
	}
	max := a[0]
	for _, v := range a {
		if v > max {
			max = v
		}
	}
	for exp := 1; max/exp > 0; exp *= 10 {
		count := make([]int, 10)
		for _, v := range a {
			count[(v/exp)%10]++
		}
		for i := 1; i < 10; i++ {
			count[i] += count[i-1]
		}
		out := make([]int, len(a))
		for i := len(a) - 1; i >= 0; i-- {
			d := (a[i] / exp) % 10
			count[d]--
			out[count[d]] = a[i]
		}
		copy(a, out)
	}
}
''',
      'php': r'''
<?php
function radixSort(array $a): array {
    $n = count($a);
    if ($n < 2) return $a;
    $max = max($a);
    for ($exp = 1; intdiv($max, $exp) > 0; $exp *= 10) {
        $count = array_fill(0, 10, 0);
        foreach ($a as $v) {
            $count[intdiv($v, $exp) % 10]++;
        }
        for ($i = 1; $i < 10; $i++) {
            $count[$i] += $count[$i - 1];
        }
        $out = array_fill(0, $n, 0);
        for ($i = $n - 1; $i >= 0; $i--) {
            $d = intdiv($a[$i], $exp) % 10;
            $count[$d]--;
            $out[$count[$d]] = $a[$i];
        }
        $a = $out;
    }
    return $a;
}
''',
      'typescript': r'''
function radixSort(a: number[]): number[] {
  if (a.length < 2) return a;
  const max = Math.max(...a);
  for (let exp = 1; Math.floor(max / exp) > 0; exp *= 10) {
    const count: number[] = new Array(10).fill(0);
    for (const v of a) count[Math.floor(v / exp) % 10]++;
    for (let i = 1; i < 10; i++) count[i] += count[i - 1];
    const out: number[] = new Array(a.length);
    for (let i = a.length - 1; i >= 0; i--) {
      const d = Math.floor(a[i] / exp) % 10;
      count[d]--;
      out[count[d]] = a[i];
    }
    for (let i = 0; i < a.length; i++) a[i] = out[i];
  }
  return a;
}
''',
      'ruby': r'''
def radix_sort(a)
  return a if a.length < 2
  max = a.max
  exp = 1
  while max / exp > 0
    count = Array.new(10, 0)
    a.each { |v| count[(v / exp) % 10] += 1 }
    (1...10).each { |i| count[i] += count[i - 1] }
    out = Array.new(a.length)
    (a.length - 1).downto(0) do |i|
      d = (a[i] / exp) % 10
      count[d] -= 1
      out[count[d]] = a[i]
    end
    a.replace(out)
    exp *= 10
  end
  a
end
''',
      'rust': r'''
fn radix_sort(a: &mut Vec<i32>) {
    if a.len() < 2 {
        return;
    }
    let max = *a.iter().max().unwrap();
    let mut exp = 1i32;
    while max / exp > 0 {
        let mut count = [0usize; 10];
        for &v in a.iter() {
            count[((v / exp) % 10) as usize] += 1;
        }
        for i in 1..10 {
            count[i] += count[i - 1];
        }
        let mut out = vec![0i32; a.len()];
        for i in (0..a.len()).rev() {
            let d = ((a[i] / exp) % 10) as usize;
            count[d] -= 1;
            out[count[d]] = a[i];
        }
        *a = out;
        exp *= 10;
    }
}
''',
      'kotlin': r'''
fun radixSort(a: IntArray) {
    if (a.size < 2) return
    val max = a.maxOrNull() ?: return
    var exp = 1
    while (max / exp > 0) {
        val count = IntArray(10)
        for (v in a) count[(v / exp) % 10]++
        for (i in 1 until 10) count[i] += count[i - 1]
        val out = IntArray(a.size)
        for (i in a.size - 1 downTo 0) {
            val d = (a[i] / exp) % 10
            count[d]--
            out[count[d]] = a[i]
        }
        for (i in a.indices) a[i] = out[i]
        exp *= 10
    }
}
''',
      'swift': r'''
func radixSort(_ a: inout [Int]) {
    if a.count < 2 { return }
    let max = a.max()!
    var exp = 1
    while max / exp > 0 {
        var count = [Int](repeating: 0, count: 10)
        for v in a { count[(v / exp) % 10] += 1 }
        for i in 1..<10 { count[i] += count[i - 1] }
        var out = [Int](repeating: 0, count: a.count)
        for i in stride(from: a.count - 1, through: 0, by: -1) {
            let d = (a[i] / exp) % 10
            count[d] -= 1
            out[count[d]] = a[i]
        }
        a = out
        exp *= 10
    }
}
''',
    },
  ),
  CodeTemplate(
    id: 'pigeonhole-sort',
    title: '鸽巢排序',
    english: 'Pigeonhole Sort',
    summary: '值域内每个值准备一个鸽巢',
    category: DemoCategory.sort,
    demoId: 'pigeonhole-sort',
    codes: <String, String>{
      'cpp': r'''
#include <vector>
#include <algorithm>

void pigeonholeSort(std::vector<int>& a) {
    if (a.size() < 2) return;
    int mn = *std::min_element(a.begin(), a.end());
    int mx = *std::max_element(a.begin(), a.end());
    std::vector<int> holes(mx - mn + 1, 0);
    for (int v : a) holes[v - mn]++;
    size_t idx = 0;
    for (size_t i = 0; i < holes.size(); i++) {
        for (int c = holes[i]; c > 0; c--) a[idx++] = (int)i + mn;
    }
}
''',
      'python': r'''
def pigeonhole_sort(a):
    if len(a) < 2:
        return a
    mn, mx = min(a), max(a)
    holes = [0] * (mx - mn + 1)
    for v in a:
        holes[v - mn] += 1
    idx = 0
    for i, c in enumerate(holes):
        for _ in range(c):
            a[idx] = i + mn
            idx += 1
    return a
''',
      'java': r'''
class PigeonholeSort {
    static void sort(int[] a) {
        if (a.length < 2) return;
        int min = a[0], max = a[0];
        for (int v : a) {
            if (v < min) min = v;
            if (v > max) max = v;
        }
        int[] holes = new int[max - min + 1];
        for (int v : a) holes[v - min]++;
        int idx = 0;
        for (int i = 0; i < holes.length; i++) {
            for (int c = holes[i]; c > 0; c--) a[idx++] = i + min;
        }
    }
}
''',
      'javascript': r'''
function pigeonholeSort(a) {
  if (a.length < 2) return a;
  let min = a[0], max = a[0];
  for (const v of a) {
    if (v < min) min = v;
    if (v > max) max = v;
  }
  const holes = new Array(max - min + 1).fill(0);
  for (const v of a) holes[v - min]++;
  let idx = 0;
  for (let i = 0; i < holes.length; i++) {
    for (let c = holes[i]; c > 0; c--) a[idx++] = i + min;
  }
  return a;
}
''',
      'go': r'''
package main

func pigeonholeSort(a []int) []int {
	if len(a) < 2 {
		return a
	}
	min, max := a[0], a[0]
	for _, v := range a {
		if v < min {
			min = v
		}
		if v > max {
			max = v
		}
	}
	holes := make([]int, max-min+1)
	for _, v := range a {
		holes[v-min]++
	}
	idx := 0
	for i, c := range holes {
		for ; c > 0; c-- {
			a[idx] = i + min
			idx++
		}
	}
	return a
}
''',
      'php': r'''
<?php
function pigeonholeSort(array $a): array {
    $n = count($a);
    if ($n < 2) return $a;
    $min = $a[0];
    $max = $a[0];
    foreach ($a as $v) {
        if ($v < $min) $min = $v;
        if ($v > $max) $max = $v;
    }
    $holes = array_fill(0, $max - $min + 1, 0);
    foreach ($a as $v) {
        $holes[$v - $min]++;
    }
    $idx = 0;
    foreach ($holes as $i => $c) {
        while ($c > 0) {
            $a[$idx++] = $i + $min;
            $c--;
        }
    }
    return $a;
}
''',
      'typescript': r'''
function pigeonholeSort(a: number[]): number[] {
  if (a.length < 2) return a;
  let min = a[0], max = a[0];
  for (const v of a) {
    if (v < min) min = v;
    if (v > max) max = v;
  }
  const holes: number[] = new Array(max - min + 1).fill(0);
  for (const v of a) holes[v - min]++;
  let idx = 0;
  for (let i = 0; i < holes.length; i++) {
    for (let c = holes[i]; c > 0; c--) a[idx++] = i + min;
  }
  return a;
}
''',
      'ruby': r'''
def pigeonhole_sort(a)
  return a if a.length < 2
  min, max = a.minmax
  holes = Array.new(max - min + 1, 0)
  a.each { |v| holes[v - min] += 1 }
  idx = 0
  holes.each_with_index do |c, i|
    c.times do
      a[idx] = i + min
      idx += 1
    end
  end
  a
end
''',
      'rust': r'''
fn pigeonhole_sort(a: &mut Vec<i32>) {
    if a.len() < 2 {
        return;
    }
    let mut min = a[0];
    let mut max = a[0];
    for &v in a.iter() {
        if v < min { min = v; }
        if v > max { max = v; }
    }
    let mut holes = vec![0usize; (max - min + 1) as usize];
    for &v in a.iter() {
        holes[(v - min) as usize] += 1;
    }
    let mut idx = 0;
    for (i, &c) in holes.iter().enumerate() {
        for _ in 0..c {
            a[idx] = i as i32 + min;
            idx += 1;
        }
    }
}
''',
      'kotlin': r'''
fun pigeonholeSort(a: IntArray): IntArray {
    if (a.size < 2) return a
    var min = a[0]
    var max = a[0]
    for (v in a) {
        if (v < min) min = v
        if (v > max) max = v
    }
    val holes = IntArray(max - min + 1)
    for (v in a) holes[v - min]++
    var idx = 0
    for (i in holes.indices) {
        var c = holes[i]
        while (c > 0) {
            a[idx++] = i + min
            c--
        }
    }
    return a
}
''',
      'swift': r'''
func pigeonholeSort(_ a: inout [Int]) {
    if a.count < 2 { return }
    var min = a[0]
    var max = a[0]
    for v in a {
        if v < min { min = v }
        if v > max { max = v }
    }
    var holes = [Int](repeating: 0, count: max - min + 1)
    for v in a { holes[v - min] += 1 }
    var idx = 0
    for i in 0..<holes.count {
        var c = holes[i]
        while c > 0 {
            a[idx] = i + min
            idx += 1
            c -= 1
        }
    }
}
''',
    },
  ),
  CodeTemplate(
    id: 'fibonacci',
    title: '斐波那契数',
    english: 'Fibonacci Number',
    summary: '滚动递推 f(n) = f(n-1) + f(n-2)',
    category: DemoCategory.dp,
    demoId: 'fibonacci',
    codes: <String, String>{
      'cpp': r'''
#include <cstdint>

int64_t fib(int n) {
    if (n < 2) return n;
    int64_t a = 0, b = 1;
    for (int i = 2; i <= n; ++i) {
        int64_t c = a + b;
        a = b;
        b = c;
    }
    return b;
}
''',
      'python': r'''
def fib(n):
    if n < 2:
        return n
    a, b = 0, 1
    for _ in range(2, n + 1):
        a, b = b, a + b
    return b
''',
      'java': r'''
public class Fibonacci {
    public static long fib(int n) {
        if (n < 2) return n;
        long a = 0, b = 1;
        for (int i = 2; i <= n; i++) {
            long c = a + b;
            a = b;
            b = c;
        }
        return b;
    }
}
''',
      'javascript': r'''
function fib(n) {
  if (n < 2) return n;
  let a = 0, b = 1;
  for (let i = 2; i <= n; i++) {
    const c = a + b;
    a = b;
    b = c;
  }
  return b;
}
''',
      'go': r'''
package main

func fib(n int) int {
	if n < 2 {
		return n
	}
	a, b := 0, 1
	for i := 2; i <= n; i++ {
		a, b = b, a+b
	}
	return b
}
''',
      'php': r'''
<?php
function fib($n) {
    if ($n < 2) return $n;
    $a = 0;
    $b = 1;
    for ($i = 2; $i <= $n; $i++) {
        $c = $a + $b;
        $a = $b;
        $b = $c;
    }
    return $b;
}
''',
      'typescript': r'''
function fib(n: number): number {
  if (n < 2) return n;
  let a = 0, b = 1;
  for (let i = 2; i <= n; i++) {
    const c = a + b;
    a = b;
    b = c;
  }
  return b;
}
''',
      'ruby': r'''
def fib(n)
  return n if n < 2
  a, b = 0, 1
  (2..n).each do
    a, b = b, a + b
  end
  b
end
''',
      'rust': r'''
fn fib(n: u64) -> u64 {
    if n < 2 {
        return n;
    }
    let (mut a, mut b) = (0u64, 1u64);
    for _ in 2..=n {
        let c = a + b;
        a = b;
        b = c;
    }
    b
}
''',
      'kotlin': r'''
fun fib(n: Int): Int {
    if (n < 2) return n
    var a = 0
    var b = 1
    for (i in 2..n) {
        val c = a + b
        a = b
        b = c
    }
    return b
}
''',
      'swift': r'''
func fib(_ n: Int) -> Int {
    if n < 2 { return n }
    var a = 0
    var b = 1
    for _ in 2...n {
        let c = a + b
        a = b
        b = c
    }
    return b
}
''',
    },
  ),
  CodeTemplate(
    id: 'factorial',
    title: '阶乘',
    english: 'Factorial',
    summary: '逐项累乘 dp[i] = dp[i-1] × i',
    category: DemoCategory.dp,
    demoId: 'factorial',
    codes: <String, String>{
      'cpp': r'''
#include <vector>

long long factorial(int n) {
    std::vector<long long> dp(n + 1, 1);
    for (int i = 1; i <= n; ++i) {
        dp[i] = dp[i - 1] * i;
    }
    return dp[n];
}
''',
      'python': r'''
def factorial(n):
    dp = [1] * (n + 1)
    for i in range(1, n + 1):
        dp[i] = dp[i - 1] * i
    return dp[n]
''',
      'java': r'''
public class Factorial {
    public static long factorial(int n) {
        long[] dp = new long[n + 1];
        dp[0] = 1;
        for (int i = 1; i <= n; i++) {
            dp[i] = dp[i - 1] * i;
        }
        return dp[n];
    }
}
''',
      'javascript': r'''
function factorial(n) {
  const dp = new Array(n + 1).fill(1);
  for (let i = 1; i <= n; i++) {
    dp[i] = dp[i - 1] * i;
  }
  return dp[n];
}
''',
      'go': r'''
package main

func factorial(n int) int {
	dp := make([]int, n+1)
	dp[0] = 1
	for i := 1; i <= n; i++ {
		dp[i] = dp[i-1] * i
	}
	return dp[n]
}
''',
      'php': r'''
<?php
function factorial($n) {
    $dp = array_fill(0, $n + 1, 1);
    for ($i = 1; $i <= $n; $i++) {
        $dp[$i] = $dp[$i - 1] * $i;
    }
    return $dp[$n];
}
''',
      'typescript': r'''
function factorial(n: number): number {
  const dp: number[] = new Array(n + 1).fill(1);
  for (let i = 1; i <= n; i++) {
    dp[i] = dp[i - 1] * i;
  }
  return dp[n];
}
''',
      'ruby': r'''
def factorial(n)
  dp = Array.new(n + 1, 1)
  (1..n).each do |i|
    dp[i] = dp[i - 1] * i
  end
  dp[n]
end
''',
      'rust': r'''
fn factorial(n: usize) -> u64 {
    let mut dp = vec![1u64; n + 1];
    for i in 1..=n {
        dp[i] = dp[i - 1] * i as u64;
    }
    dp[n]
}
''',
      'kotlin': r'''
fun factorial(n: Int): Long {
    val dp = LongArray(n + 1) { 1L }
    for (i in 1..n) {
        dp[i] = dp[i - 1] * i
    }
    return dp[n]
}
''',
      'swift': r'''
func factorial(_ n: Int) -> Int {
    var dp = [Int](repeating: 1, count: n + 1)
    for i in 1...n {
        dp[i] = dp[i - 1] * i
    }
    return dp[n]
}
''',
    },
  ),
  CodeTemplate(
    id: 'catalan-number',
    title: '卡特兰数',
    english: 'Catalan Number',
    summary: '卷积递推 C(n) = Σ C(j)·C(n-1-j)',
    category: DemoCategory.dp,
    demoId: 'catalan-number',
    codes: <String, String>{
      'cpp': r'''
#include <vector>
using namespace std;

vector<long long> catalan(int n) {
    vector<long long> dp(n + 1, 0);
    dp[0] = 1;
    for (int i = 1; i <= n; i++) {
        for (int j = 0; j < i; j++) {
            dp[i] += dp[j] * dp[i - 1 - j];
        }
    }
    return dp;
}
''',
      'python': r'''
def catalan(n):
    dp = [0] * (n + 1)
    dp[0] = 1
    for i in range(1, n + 1):
        for j in range(i):
            dp[i] += dp[j] * dp[i - 1 - j]
    return dp
''',
      'java': r'''
public class Catalan {
    public static long[] catalan(int n) {
        long[] dp = new long[n + 1];
        dp[0] = 1;
        for (int i = 1; i <= n; i++) {
            for (int j = 0; j < i; j++) {
                dp[i] += dp[j] * dp[i - 1 - j];
            }
        }
        return dp;
    }
}
''',
      'javascript': r'''
function catalan(n) {
  const dp = new Array(n + 1).fill(0);
  dp[0] = 1;
  for (let i = 1; i <= n; i++) {
    for (let j = 0; j < i; j++) {
      dp[i] += dp[j] * dp[i - 1 - j];
    }
  }
  return dp;
}
''',
      'go': r'''
package main

func catalan(n int) []int {
	dp := make([]int, n+1)
	dp[0] = 1
	for i := 1; i <= n; i++ {
		for j := 0; j < i; j++ {
			dp[i] += dp[j] * dp[i-1-j]
		}
	}
	return dp
}
''',
      'php': r'''
<?php
function catalan($n) {
    $dp = array_fill(0, $n + 1, 0);
    $dp[0] = 1;
    for ($i = 1; $i <= $n; $i++) {
        for ($j = 0; $j < $i; $j++) {
            $dp[$i] += $dp[$j] * $dp[$i - 1 - $j];
        }
    }
    return $dp;
}
''',
      'typescript': r'''
function catalan(n: number): number[] {
  const dp: number[] = new Array(n + 1).fill(0);
  dp[0] = 1;
  for (let i = 1; i <= n; i++) {
    for (let j = 0; j < i; j++) {
      dp[i] += dp[j] * dp[i - 1 - j];
    }
  }
  return dp;
}
''',
      'ruby': r'''
def catalan(n)
  dp = Array.new(n + 1, 0)
  dp[0] = 1
  (1..n).each do |i|
    (0...i).each do |j|
      dp[i] += dp[j] * dp[i - 1 - j]
    end
  end
  dp
end
''',
      'rust': r'''
fn catalan(n: usize) -> Vec<u64> {
    let mut dp = vec![0u64; n + 1];
    dp[0] = 1;
    for i in 1..=n {
        for j in 0..i {
            dp[i] += dp[j] * dp[i - 1 - j];
        }
    }
    dp
}
''',
      'kotlin': r'''
fun catalan(n: Int): LongArray {
    val dp = LongArray(n + 1)
    dp[0] = 1L
    for (i in 1..n) {
        for (j in 0 until i) {
            dp[i] += dp[j] * dp[i - 1 - j]
        }
    }
    return dp
}
''',
      'swift': r'''
func catalan(_ n: Int) -> [Int] {
    var dp = [Int](repeating: 0, count: n + 1)
    dp[0] = 1
    for i in 1...n {
        for j in 0..<i {
            dp[i] += dp[j] * dp[i - 1 - j]
        }
    }
    return dp
}
''',
    },
  ),
  CodeTemplate(
    id: 'integer-partition',
    title: '整数划分',
    english: 'Integer Partition',
    summary: '完全背包式递推统计划分方案数',
    category: DemoCategory.dp,
    demoId: 'integer-partition',
    codes: <String, String>{
      'cpp': r'''
#include <vector>
using namespace std;

long long integerPartition(int n) {
    vector<long long> dp(n + 1, 0);
    dp[0] = 1;
    for (int i = 1; i <= n; i++) {
        for (int j = i; j <= n; j++) {
            dp[j] += dp[j - i];
        }
    }
    return dp[n];
}
''',
      'python': r'''
def integer_partition(n):
    dp = [0] * (n + 1)
    dp[0] = 1
    for i in range(1, n + 1):
        for j in range(i, n + 1):
            dp[j] += dp[j - i]
    return dp[n]
''',
      'java': r'''
public class IntegerPartition {
    public static long count(int n) {
        long[] dp = new long[n + 1];
        dp[0] = 1;
        for (int i = 1; i <= n; i++) {
            for (int j = i; j <= n; j++) {
                dp[j] += dp[j - i];
            }
        }
        return dp[n];
    }
}
''',
      'javascript': r'''
function integerPartition(n) {
  const dp = new Array(n + 1).fill(0);
  dp[0] = 1;
  for (let i = 1; i <= n; i++) {
    for (let j = i; j <= n; j++) {
      dp[j] += dp[j - i];
    }
  }
  return dp[n];
}
''',
      'go': r'''
package main

func integerPartition(n int) int {
	dp := make([]int, n+1)
	dp[0] = 1
	for i := 1; i <= n; i++ {
		for j := i; j <= n; j++ {
			dp[j] += dp[j-i]
		}
	}
	return dp[n]
}
''',
      'php': r'''
<?php
function integerPartition($n) {
    $dp = array_fill(0, $n + 1, 0);
    $dp[0] = 1;
    for ($i = 1; $i <= $n; $i++) {
        for ($j = $i; $j <= $n; $j++) {
            $dp[$j] += $dp[$j - $i];
        }
    }
    return $dp[$n];
}
''',
      'typescript': r'''
function integerPartition(n: number): number {
  const dp: number[] = new Array(n + 1).fill(0);
  dp[0] = 1;
  for (let i = 1; i <= n; i++) {
    for (let j = i; j <= n; j++) {
      dp[j] += dp[j - i];
    }
  }
  return dp[n];
}
''',
      'ruby': r'''
def integer_partition(n)
  dp = Array.new(n + 1, 0)
  dp[0] = 1
  (1..n).each do |i|
    (i..n).each do |j|
      dp[j] += dp[j - i]
    end
  end
  dp[n]
end
''',
      'rust': r'''
fn integer_partition(n: usize) -> u64 {
    let mut dp = vec![0u64; n + 1];
    dp[0] = 1;
    for i in 1..=n {
        for j in i..=n {
            dp[j] += dp[j - i];
        }
    }
    dp[n]
}
''',
      'kotlin': r'''
fun integerPartition(n: Int): Long {
    val dp = LongArray(n + 1)
    dp[0] = 1L
    for (i in 1..n) {
        for (j in i..n) {
            dp[j] += dp[j - i]
        }
    }
    return dp[n]
}
''',
      'swift': r'''
func integerPartition(_ n: Int) -> Int {
    var dp = [Int](repeating: 0, count: n + 1)
    dp[0] = 1
    for i in 1...n {
        for j in i...n {
            dp[j] += dp[j - i]
        }
    }
    return dp[n]
}
''',
    },
  ),
  CodeTemplate(
    id: 'ugly-numbers',
    title: '丑数',
    english: 'Ugly Numbers',
    summary: '三指针合并 2/3/5 的倍数生成丑数',
    category: DemoCategory.dp,
    demoId: 'ugly-numbers',
    codes: <String, String>{
      'cpp': r'''
#include <vector>
#include <algorithm>

int nthUglyNumber(int n) {
    std::vector<int> ugly(n, 0);
    ugly[0] = 1;
    int i2 = 0, i3 = 0, i5 = 0;
    for (int i = 1; i < n; i++) {
        int next = std::min({ugly[i2] * 2, ugly[i3] * 3, ugly[i5] * 5});
        ugly[i] = next;
        if (next == ugly[i2] * 2) i2++;
        if (next == ugly[i3] * 3) i3++;
        if (next == ugly[i5] * 5) i5++;
    }
    return ugly[n - 1];
}
''',
      'python': r'''
def nth_ugly_number(n):
    ugly = [0] * n
    ugly[0] = 1
    i2 = i3 = i5 = 0
    for i in range(1, n):
        nxt = min(ugly[i2] * 2, ugly[i3] * 3, ugly[i5] * 5)
        ugly[i] = nxt
        if nxt == ugly[i2] * 2:
            i2 += 1
        if nxt == ugly[i3] * 3:
            i3 += 1
        if nxt == ugly[i5] * 5:
            i5 += 1
    return ugly[n - 1]
''',
      'java': r'''
class Solution {
    public int nthUglyNumber(int n) {
        int[] ugly = new int[n];
        ugly[0] = 1;
        int i2 = 0, i3 = 0, i5 = 0;
        for (int i = 1; i < n; i++) {
            int next = Math.min(ugly[i2] * 2, Math.min(ugly[i3] * 3, ugly[i5] * 5));
            ugly[i] = next;
            if (next == ugly[i2] * 2) i2++;
            if (next == ugly[i3] * 3) i3++;
            if (next == ugly[i5] * 5) i5++;
        }
        return ugly[n - 1];
    }
}
''',
      'javascript': r'''
function nthUglyNumber(n) {
  const ugly = new Array(n);
  ugly[0] = 1;
  let i2 = 0, i3 = 0, i5 = 0;
  for (let i = 1; i < n; i++) {
    const next = Math.min(ugly[i2] * 2, ugly[i3] * 3, ugly[i5] * 5);
    ugly[i] = next;
    if (next === ugly[i2] * 2) i2++;
    if (next === ugly[i3] * 3) i3++;
    if (next === ugly[i5] * 5) i5++;
  }
  return ugly[n - 1];
}
''',
      'go': r'''
package main

func nthUglyNumber(n int) int {
	ugly := make([]int, n)
	ugly[0] = 1
	i2, i3, i5 := 0, 0, 0
	for i := 1; i < n; i++ {
		next := min(ugly[i2]*2, min(ugly[i3]*3, ugly[i5]*5))
		ugly[i] = next
		if next == ugly[i2]*2 {
			i2++
		}
		if next == ugly[i3]*3 {
			i3++
		}
		if next == ugly[i5]*5 {
			i5++
		}
	}
	return ugly[n-1]
}

func min(a, b int) int {
	if a < b {
		return a
	}
	return b
}
''',
      'php': r'''
<?php
function nthUglyNumber($n) {
    $ugly = array_fill(0, $n, 0);
    $ugly[0] = 1;
    $i2 = 0; $i3 = 0; $i5 = 0;
    for ($i = 1; $i < $n; $i++) {
        $next = min($ugly[$i2] * 2, $ugly[$i3] * 3, $ugly[$i5] * 5);
        $ugly[$i] = $next;
        if ($next == $ugly[$i2] * 2) $i2++;
        if ($next == $ugly[$i3] * 3) $i3++;
        if ($next == $ugly[$i5] * 5) $i5++;
    }
    return $ugly[$n - 1];
}
''',
      'typescript': r'''
function nthUglyNumber(n: number): number {
  const ugly: number[] = new Array(n);
  ugly[0] = 1;
  let i2 = 0, i3 = 0, i5 = 0;
  for (let i = 1; i < n; i++) {
    const next = Math.min(ugly[i2] * 2, ugly[i3] * 3, ugly[i5] * 5);
    ugly[i] = next;
    if (next === ugly[i2] * 2) i2++;
    if (next === ugly[i3] * 3) i3++;
    if (next === ugly[i5] * 5) i5++;
  }
  return ugly[n - 1];
}
''',
      'ruby': r'''
def nth_ugly_number(n)
  ugly = Array.new(n, 0)
  ugly[0] = 1
  i2 = i3 = i5 = 0
  (1...n).each do |i|
    nxt = [ugly[i2] * 2, ugly[i3] * 3, ugly[i5] * 5].min
    ugly[i] = nxt
    i2 += 1 if nxt == ugly[i2] * 2
    i3 += 1 if nxt == ugly[i3] * 3
    i5 += 1 if nxt == ugly[i5] * 5
  end
  ugly[n - 1]
end
''',
      'rust': r'''
fn nth_ugly_number(n: usize) -> i32 {
    let mut ugly = vec![0i32; n];
    ugly[0] = 1;
    let (mut i2, mut i3, mut i5) = (0usize, 0usize, 0usize);
    for i in 1..n {
        let next = (ugly[i2] * 2).min(ugly[i3] * 3).min(ugly[i5] * 5);
        ugly[i] = next;
        if next == ugly[i2] * 2 { i2 += 1; }
        if next == ugly[i3] * 3 { i3 += 1; }
        if next == ugly[i5] * 5 { i5 += 1; }
    }
    ugly[n - 1]
}
''',
      'kotlin': r'''
fun nthUglyNumber(n: Int): Int {
    val ugly = IntArray(n)
    ugly[0] = 1
    var i2 = 0
    var i3 = 0
    var i5 = 0
    for (i in 1 until n) {
        val next = minOf(ugly[i2] * 2, ugly[i3] * 3, ugly[i5] * 5)
        ugly[i] = next
        if (next == ugly[i2] * 2) i2++
        if (next == ugly[i3] * 3) i3++
        if (next == ugly[i5] * 5) i5++
    }
    return ugly[n - 1]
}
''',
      'swift': r'''
func nthUglyNumber(_ n: Int) -> Int {
    var ugly = [Int](repeating: 0, count: n)
    ugly[0] = 1
    var i2 = 0, i3 = 0, i5 = 0
    for i in 1..<n {
        let next = min(ugly[i2] * 2, ugly[i3] * 3, ugly[i5] * 5)
        ugly[i] = next
        if next == ugly[i2] * 2 { i2 += 1 }
        if next == ugly[i3] * 3 { i3 += 1 }
        if next == ugly[i5] * 5 { i5 += 1 }
    }
    return ugly[n - 1]
}
''',
    },
  ),
  CodeTemplate(
    id: 'lcs',
    title: '最长公共子序列',
    english: 'Longest Common Subsequence',
    summary: '二维 DP 比较两串前缀',
    category: DemoCategory.dp,
    demoId: 'lcs',
    codes: <String, String>{
      'cpp': r'''
#include <string>
#include <vector>
#include <algorithm>

int lcs(const std::string& a, const std::string& b) {
    int m = a.size(), n = b.size();
    std::vector<std::vector<int>> dp(m + 1, std::vector<int>(n + 1, 0));
    for (int i = 1; i <= m; i++) {
        for (int j = 1; j <= n; j++) {
            if (a[i - 1] == b[j - 1]) {
                dp[i][j] = dp[i - 1][j - 1] + 1;
            } else {
                dp[i][j] = std::max(dp[i - 1][j], dp[i][j - 1]);
            }
        }
    }
    return dp[m][n];
}
''',
      'python': r'''
def lcs(a, b):
    m, n = len(a), len(b)
    dp = [[0] * (n + 1) for _ in range(m + 1)]
    for i in range(1, m + 1):
        for j in range(1, n + 1):
            if a[i - 1] == b[j - 1]:
                dp[i][j] = dp[i - 1][j - 1] + 1
            else:
                dp[i][j] = max(dp[i - 1][j], dp[i][j - 1])
    return dp[m][n]
''',
      'java': r'''
public class LCS {
    public static int lcs(String a, String b) {
        int m = a.length(), n = b.length();
        int[][] dp = new int[m + 1][n + 1];
        for (int i = 1; i <= m; i++) {
            for (int j = 1; j <= n; j++) {
                if (a.charAt(i - 1) == b.charAt(j - 1)) {
                    dp[i][j] = dp[i - 1][j - 1] + 1;
                } else {
                    dp[i][j] = Math.max(dp[i - 1][j], dp[i][j - 1]);
                }
            }
        }
        return dp[m][n];
    }
}
''',
      'javascript': r'''
function lcs(a, b) {
  const m = a.length, n = b.length;
  const dp = Array.from({ length: m + 1 }, () => new Array(n + 1).fill(0));
  for (let i = 1; i <= m; i++) {
    for (let j = 1; j <= n; j++) {
      if (a[i - 1] === b[j - 1]) {
        dp[i][j] = dp[i - 1][j - 1] + 1;
      } else {
        dp[i][j] = Math.max(dp[i - 1][j], dp[i][j - 1]);
      }
    }
  }
  return dp[m][n];
}
''',
      'go': r'''
package main

func lcs(a, b string) int {
	m, n := len(a), len(b)
	dp := make([][]int, m+1)
	for i := range dp {
		dp[i] = make([]int, n+1)
	}
	for i := 1; i <= m; i++ {
		for j := 1; j <= n; j++ {
			if a[i-1] == b[j-1] {
				dp[i][j] = dp[i-1][j-1] + 1
			} else if dp[i-1][j] > dp[i][j-1] {
				dp[i][j] = dp[i-1][j]
			} else {
				dp[i][j] = dp[i][j-1]
			}
		}
	}
	return dp[m][n]
}
''',
      'php': r'''
<?php
function lcs($a, $b) {
    $m = strlen($a);
    $n = strlen($b);
    $dp = array_fill(0, $m + 1, array_fill(0, $n + 1, 0));
    for ($i = 1; $i <= $m; $i++) {
        for ($j = 1; $j <= $n; $j++) {
            if ($a[$i - 1] === $b[$j - 1]) {
                $dp[$i][$j] = $dp[$i - 1][$j - 1] + 1;
            } else {
                $dp[$i][$j] = max($dp[$i - 1][$j], $dp[$i][$j - 1]);
            }
        }
    }
    return $dp[$m][$n];
}
''',
      'typescript': r'''
function lcs(a: string, b: string): number {
  const m = a.length, n = b.length;
  const dp: number[][] = Array.from({ length: m + 1 }, () => new Array(n + 1).fill(0));
  for (let i = 1; i <= m; i++) {
    for (let j = 1; j <= n; j++) {
      if (a[i - 1] === b[j - 1]) {
        dp[i][j] = dp[i - 1][j - 1] + 1;
      } else {
        dp[i][j] = Math.max(dp[i - 1][j], dp[i][j - 1]);
      }
    }
  }
  return dp[m][n];
}
''',
      'ruby': r'''
def lcs(a, b)
  m = a.length
  n = b.length
  dp = Array.new(m + 1) { Array.new(n + 1, 0) }
  (1..m).each do |i|
    (1..n).each do |j|
      if a[i - 1] == b[j - 1]
        dp[i][j] = dp[i - 1][j - 1] + 1
      else
        dp[i][j] = [dp[i - 1][j], dp[i][j - 1]].max
      end
    end
  end
  dp[m][n]
end
''',
      'rust': r'''
fn lcs(a: &str, b: &str) -> usize {
    let a: Vec<char> = a.chars().collect();
    let b: Vec<char> = b.chars().collect();
    let m = a.len();
    let n = b.len();
    let mut dp = vec![vec![0usize; n + 1]; m + 1];
    for i in 1..=m {
        for j in 1..=n {
            if a[i - 1] == b[j - 1] {
                dp[i][j] = dp[i - 1][j - 1] + 1;
            } else {
                dp[i][j] = dp[i - 1][j].max(dp[i][j - 1]);
            }
        }
    }
    dp[m][n]
}
''',
      'kotlin': r'''
fun lcs(a: String, b: String): Int {
    val m = a.length
    val n = b.length
    val dp = Array(m + 1) { IntArray(n + 1) }
    for (i in 1..m) {
        for (j in 1..n) {
            dp[i][j] = if (a[i - 1] == b[j - 1]) {
                dp[i - 1][j - 1] + 1
            } else {
                maxOf(dp[i - 1][j], dp[i][j - 1])
            }
        }
    }
    return dp[m][n]
}
''',
      'swift': r'''
func lcs(_ a: String, _ b: String) -> Int {
    let x = Array(a), y = Array(b)
    let m = x.count, n = y.count
    var dp = Array(repeating: Array(repeating: 0, count: n + 1), count: m + 1)
    for i in 1...m {
        for j in 1...n {
            if x[i - 1] == y[j - 1] {
                dp[i][j] = dp[i - 1][j - 1] + 1
            } else {
                dp[i][j] = max(dp[i - 1][j], dp[i][j - 1])
            }
        }
    }
    return dp[m][n]
}
''',
    },
  ),
  CodeTemplate(
    id: 'longest-palindromic-subsequence',
    title: '最长回文子序列',
    english: 'Longest Palindromic Subsequence',
    summary: '按区间长度递推回文子序列',
    category: DemoCategory.dp,
    demoId: 'longest-palindromic-subsequence',
    codes: <String, String>{
      'cpp': r'''
#include <string>
#include <vector>
#include <algorithm>

int longestPalindromicSubsequence(const std::string& s) {
    int n = (int)s.size();
    if (n == 0) return 0;
    std::vector<std::vector<int>> dp(n, std::vector<int>(n, 0));
    for (int i = 0; i < n; ++i) dp[i][i] = 1;
    for (int len = 2; len <= n; ++len) {
        for (int i = 0; i + len - 1 < n; ++i) {
            int j = i + len - 1;
            if (s[i] == s[j]) {
                dp[i][j] = dp[i + 1][j - 1] + 2;
            } else {
                dp[i][j] = std::max(dp[i + 1][j], dp[i][j - 1]);
            }
        }
    }
    return dp[0][n - 1];
}
''',
      'python': r'''
def longest_palindromic_subsequence(s):
    n = len(s)
    if n == 0:
        return 0
    dp = [[0] * n for _ in range(n)]
    for i in range(n):
        dp[i][i] = 1
    for length in range(2, n + 1):
        for i in range(n - length + 1):
            j = i + length - 1
            if s[i] == s[j]:
                dp[i][j] = dp[i + 1][j - 1] + 2
            else:
                dp[i][j] = max(dp[i + 1][j], dp[i][j - 1])
    return dp[0][n - 1]
''',
      'java': r'''
class Solution {
    public int longestPalindromicSubsequence(String s) {
        int n = s.length();
        if (n == 0) return 0;
        int[][] dp = new int[n][n];
        for (int i = 0; i < n; i++) dp[i][i] = 1;
        for (int len = 2; len <= n; len++) {
            for (int i = 0; i + len - 1 < n; i++) {
                int j = i + len - 1;
                if (s.charAt(i) == s.charAt(j)) {
                    dp[i][j] = dp[i + 1][j - 1] + 2;
                } else {
                    dp[i][j] = Math.max(dp[i + 1][j], dp[i][j - 1]);
                }
            }
        }
        return dp[0][n - 1];
    }
}
''',
      'javascript': r'''
function longestPalindromicSubsequence(s) {
  const n = s.length;
  if (n === 0) return 0;
  const dp = Array.from({ length: n }, () => new Array(n).fill(0));
  for (let i = 0; i < n; i++) dp[i][i] = 1;
  for (let len = 2; len <= n; len++) {
    for (let i = 0; i + len - 1 < n; i++) {
      const j = i + len - 1;
      if (s[i] === s[j]) {
        dp[i][j] = dp[i + 1][j - 1] + 2;
      } else {
        dp[i][j] = Math.max(dp[i + 1][j], dp[i][j - 1]);
      }
    }
  }
  return dp[0][n - 1];
}
''',
      'go': r'''
package main

func longestPalindromicSubsequence(s string) int {
	n := len(s)
	if n == 0 {
		return 0
	}
	dp := make([][]int, n)
	for i := range dp {
		dp[i] = make([]int, n)
		dp[i][i] = 1
	}
	for length := 2; length <= n; length++ {
		for i := 0; i+length-1 < n; i++ {
			j := i + length - 1
			if s[i] == s[j] {
				dp[i][j] = dp[i+1][j-1] + 2
			} else {
				dp[i][j] = maxInt(dp[i+1][j], dp[i][j-1])
			}
		}
	}
	return dp[0][n-1]
}

func maxInt(a, b int) int {
	if a > b {
		return a
	}
	return b
}
''',
      'php': r'''
<?php
function longestPalindromicSubsequence($s) {
    $n = strlen($s);
    if ($n == 0) return 0;
    $dp = array_fill(0, $n, array_fill(0, $n, 0));
    for ($i = 0; $i < $n; $i++) $dp[$i][$i] = 1;
    for ($len = 2; $len <= $n; $len++) {
        for ($i = 0; $i + $len - 1 < $n; $i++) {
            $j = $i + $len - 1;
            if ($s[$i] == $s[$j]) {
                $dp[$i][$j] = $dp[$i + 1][$j - 1] + 2;
            } else {
                $dp[$i][$j] = max($dp[$i + 1][$j], $dp[$i][$j - 1]);
            }
        }
    }
    return $dp[0][$n - 1];
}
''',
      'typescript': r'''
function longestPalindromicSubsequence(s: string): number {
  const n = s.length;
  if (n === 0) return 0;
  const dp: number[][] = Array.from({ length: n }, () => new Array<number>(n).fill(0));
  for (let i = 0; i < n; i++) dp[i][i] = 1;
  for (let len = 2; len <= n; len++) {
    for (let i = 0; i + len - 1 < n; i++) {
      const j = i + len - 1;
      if (s[i] === s[j]) {
        dp[i][j] = dp[i + 1][j - 1] + 2;
      } else {
        dp[i][j] = Math.max(dp[i + 1][j], dp[i][j - 1]);
      }
    }
  }
  return dp[0][n - 1];
}
''',
      'ruby': r'''
def longest_palindromic_subsequence(s)
  n = s.length
  return 0 if n == 0
  dp = Array.new(n) { Array.new(n, 0) }
  n.times { |i| dp[i][i] = 1 }
  (2..n).each do |len|
    (0..n - len).each do |i|
      j = i + len - 1
      if s[i] == s[j]
        dp[i][j] = dp[i + 1][j - 1] + 2
      else
        dp[i][j] = [dp[i + 1][j], dp[i][j - 1]].max
      end
    end
  end
  dp[0][n - 1]
end
''',
      'rust': r'''
fn longest_palindromic_subsequence(s: &str) -> usize {
    let b = s.as_bytes();
    let n = b.len();
    if n == 0 {
        return 0;
    }
    let mut dp = vec![vec![0usize; n]; n];
    for i in 0..n {
        dp[i][i] = 1;
    }
    for len in 2..=n {
        for i in 0..=n - len {
            let j = i + len - 1;
            if b[i] == b[j] {
                dp[i][j] = dp[i + 1][j - 1] + 2;
            } else {
                dp[i][j] = dp[i + 1][j].max(dp[i][j - 1]);
            }
        }
    }
    dp[0][n - 1]
}
''',
      'kotlin': r'''
fun longestPalindromicSubsequence(s: String): Int {
    val n = s.length
    if (n == 0) return 0
    val dp = Array(n) { IntArray(n) }
    for (i in 0 until n) dp[i][i] = 1
    for (len in 2..n) {
        for (i in 0..n - len) {
            val j = i + len - 1
            dp[i][j] = if (s[i] == s[j]) {
                dp[i + 1][j - 1] + 2
            } else {
                maxOf(dp[i + 1][j], dp[i][j - 1])
            }
        }
    }
    return dp[0][n - 1]
}
''',
      'swift': r'''
func longestPalindromicSubsequence(_ s: String) -> Int {
    let chars = Array(s)
    let n = chars.count
    if n == 0 { return 0 }
    var dp = Array(repeating: Array(repeating: 0, count: n), count: n)
    for i in 0..<n { dp[i][i] = 1 }
    for len in 2...n {
        for i in 0...(n - len) {
            let j = i + len - 1
            if chars[i] == chars[j] {
                dp[i][j] = dp[i + 1][j - 1] + 2
            } else {
                dp[i][j] = max(dp[i + 1][j], dp[i][j - 1])
            }
        }
    }
    return dp[0][n - 1]
}
''',
    },
  ),
  CodeTemplate(
    id: 'edit-distance',
    title: '编辑距离',
    english: 'Levenshtein Edit Distance',
    summary: '插入 / 删除 / 替换的最少操作数',
    category: DemoCategory.dp,
    demoId: 'edit-distance',
    codes: <String, String>{
      'cpp': r'''
#include <string>
#include <vector>
#include <algorithm>

int editDistance(const std::string& a, const std::string& b) {
    int m = (int)a.size(), n = (int)b.size();
    std::vector<int> prev(n + 1);
    for (int j = 0; j <= n; j++) prev[j] = j;
    for (int i = 1; i <= m; i++) {
        std::vector<int> cur(n + 1);
        cur[0] = i;
        for (int j = 1; j <= n; j++) {
            int cost = (a[i - 1] == b[j - 1]) ? 0 : 1;
            cur[j] = std::min({prev[j] + 1, cur[j - 1] + 1, prev[j - 1] + cost});
        }
        prev = cur;
    }
    return prev[n];
}
''',
      'python': r'''
def edit_distance(a, b):
    m, n = len(a), len(b)
    prev = list(range(n + 1))
    for i in range(1, m + 1):
        cur = [0] * (n + 1)
        cur[0] = i
        for j in range(1, n + 1):
            cost = 0 if a[i - 1] == b[j - 1] else 1
            cur[j] = min(prev[j] + 1, cur[j - 1] + 1, prev[j - 1] + cost)
        prev = cur
    return prev[n]
''',
      'java': r'''
public class EditDistance {
    public static int editDistance(String a, String b) {
        int m = a.length(), n = b.length();
        int[] prev = new int[n + 1];
        for (int j = 0; j <= n; j++) prev[j] = j;
        for (int i = 1; i <= m; i++) {
            int[] cur = new int[n + 1];
            cur[0] = i;
            for (int j = 1; j <= n; j++) {
                int cost = a.charAt(i - 1) == b.charAt(j - 1) ? 0 : 1;
                cur[j] = Math.min(Math.min(prev[j] + 1, cur[j - 1] + 1), prev[j - 1] + cost);
            }
            prev = cur;
        }
        return prev[n];
    }
}
''',
      'javascript': r'''
function editDistance(a, b) {
  const m = a.length, n = b.length;
  let prev = Array.from({ length: n + 1 }, (_, j) => j);
  for (let i = 1; i <= m; i++) {
    const cur = new Array(n + 1);
    cur[0] = i;
    for (let j = 1; j <= n; j++) {
      const cost = a[i - 1] === b[j - 1] ? 0 : 1;
      cur[j] = Math.min(prev[j] + 1, cur[j - 1] + 1, prev[j - 1] + cost);
    }
    prev = cur;
  }
  return prev[n];
}
''',
      'go': r'''
package main

func editDistance(a, b string) int {
	m, n := len(a), len(b)
	prev := make([]int, n+1)
	for j := 0; j <= n; j++ {
		prev[j] = j
	}
	for i := 1; i <= m; i++ {
		cur := make([]int, n+1)
		cur[0] = i
		for j := 1; j <= n; j++ {
			cost := 1
			if a[i-1] == b[j-1] {
				cost = 0
			}
			del := prev[j] + 1
			ins := cur[j-1] + 1
			sub := prev[j-1] + cost
			best := del
			if ins < best {
				best = ins
			}
			if sub < best {
				best = sub
			}
			cur[j] = best
		}
		prev = cur
	}
	return prev[n]
}
''',
      'php': r'''
<?php
function editDistance($a, $b) {
    $m = strlen($a);
    $n = strlen($b);
    $prev = range(0, $n);
    for ($i = 1; $i <= $m; $i++) {
        $cur = array_fill(0, $n + 1, 0);
        $cur[0] = $i;
        for ($j = 1; $j <= $n; $j++) {
            $cost = ($a[$i - 1] === $b[$j - 1]) ? 0 : 1;
            $cur[$j] = min($prev[$j] + 1, $cur[$j - 1] + 1, $prev[$j - 1] + $cost);
        }
        $prev = $cur;
    }
    return $prev[$n];
}
''',
      'typescript': r'''
function editDistance(a: string, b: string): number {
  const m = a.length, n = b.length;
  let prev: number[] = Array.from({ length: n + 1 }, (_, j) => j);
  for (let i = 1; i <= m; i++) {
    const cur: number[] = new Array(n + 1);
    cur[0] = i;
    for (let j = 1; j <= n; j++) {
      const cost = a[i - 1] === b[j - 1] ? 0 : 1;
      cur[j] = Math.min(prev[j] + 1, cur[j - 1] + 1, prev[j - 1] + cost);
    }
    prev = cur;
  }
  return prev[n];
}
''',
      'ruby': r'''
def edit_distance(a, b)
  m = a.length
  n = b.length
  prev = (0..n).to_a
  (1..m).each do |i|
    cur = Array.new(n + 1, 0)
    cur[0] = i
    (1..n).each do |j|
      cost = a[i - 1] == b[j - 1] ? 0 : 1
      cur[j] = [prev[j] + 1, cur[j - 1] + 1, prev[j - 1] + cost].min
    end
    prev = cur
  end
  prev[n]
end
''',
      'rust': r'''
fn edit_distance(a: &str, b: &str) -> usize {
    let a: Vec<char> = a.chars().collect();
    let b: Vec<char> = b.chars().collect();
    let m = a.len();
    let n = b.len();
    let mut prev: Vec<usize> = (0..=n).collect();
    for i in 1..=m {
        let mut cur = vec![0usize; n + 1];
        cur[0] = i;
        for j in 1..=n {
            let cost = if a[i - 1] == b[j - 1] { 0 } else { 1 };
            cur[j] = (prev[j] + 1).min(cur[j - 1] + 1).min(prev[j - 1] + cost);
        }
        prev = cur;
    }
    prev[n]
}
''',
      'kotlin': r'''
fun editDistance(a: String, b: String): Int {
    val m = a.length
    val n = b.length
    var prev = IntArray(n + 1) { it }
    for (i in 1..m) {
        val cur = IntArray(n + 1)
        cur[0] = i
        for (j in 1..n) {
            val cost = if (a[i - 1] == b[j - 1]) 0 else 1
            cur[j] = minOf(prev[j] + 1, cur[j - 1] + 1, prev[j - 1] + cost)
        }
        prev = cur
    }
    return prev[n]
}
''',
      'swift': r'''
func editDistance(_ a: String, _ b: String) -> Int {
    let x = Array(a), y = Array(b)
    let m = x.count, n = y.count
    var prev = Array(0...n)
    for i in 1...max(m, 1) where i <= m {
        var cur = [Int](repeating: 0, count: n + 1)
        cur[0] = i
        for j in 1...max(n, 1) where j <= n {
            let cost = x[i - 1] == y[j - 1] ? 0 : 1
            cur[j] = min(prev[j] + 1, cur[j - 1] + 1, prev[j - 1] + cost)
        }
        prev = cur
    }
    return prev[n]
}
''',
    },
  ),
  CodeTemplate(
    id: 'shortest-common-supersequence',
    title: '最短公共超序列',
    english: 'Shortest Common Supersequence',
    summary: '借助 LCS 长度求最短公共超序列',
    category: DemoCategory.dp,
    demoId: 'shortest-common-supersequence',
    codes: <String, String>{
      'cpp': r'''
#include <string>
#include <vector>
#include <algorithm>
using namespace std;

string shortestCommonSupersequence(const string& a, const string& b) {
    int m = a.size(), n = b.size();
    vector<vector<int>> dp(m + 1, vector<int>(n + 1, 0));
    for (int i = 1; i <= m; i++) {
        for (int j = 1; j <= n; j++) {
            if (a[i - 1] == b[j - 1]) dp[i][j] = dp[i - 1][j - 1] + 1;
            else dp[i][j] = max(dp[i - 1][j], dp[i][j - 1]);
        }
    }
    string res;
    int i = m, j = n;
    while (i > 0 && j > 0) {
        if (a[i - 1] == b[j - 1]) {
            res.push_back(a[i - 1]); i--; j--;
        } else if (dp[i - 1][j] >= dp[i][j - 1]) {
            res.push_back(a[i - 1]); i--;
        } else {
            res.push_back(b[j - 1]); j--;
        }
    }
    while (i > 0) res.push_back(a[--i]);
    while (j > 0) res.push_back(b[--j]);
    reverse(res.begin(), res.end());
    return res;
}
''',
      'python': r'''
def shortest_common_supersequence(a, b):
    m, n = len(a), len(b)
    dp = [[0] * (n + 1) for _ in range(m + 1)]
    for i in range(1, m + 1):
        for j in range(1, n + 1):
            if a[i - 1] == b[j - 1]:
                dp[i][j] = dp[i - 1][j - 1] + 1
            else:
                dp[i][j] = max(dp[i - 1][j], dp[i][j - 1])
    res = []
    i, j = m, n
    while i > 0 and j > 0:
        if a[i - 1] == b[j - 1]:
            res.append(a[i - 1])
            i -= 1
            j -= 1
        elif dp[i - 1][j] >= dp[i][j - 1]:
            res.append(a[i - 1])
            i -= 1
        else:
            res.append(b[j - 1])
            j -= 1
    while i > 0:
        res.append(a[i - 1])
        i -= 1
    while j > 0:
        res.append(b[j - 1])
        j -= 1
    return ''.join(reversed(res))
''',
      'java': r'''
class Solution {
    public String shortestCommonSupersequence(String a, String b) {
        int m = a.length(), n = b.length();
        int[][] dp = new int[m + 1][n + 1];
        for (int i = 1; i <= m; i++) {
            for (int j = 1; j <= n; j++) {
                if (a.charAt(i - 1) == b.charAt(j - 1)) dp[i][j] = dp[i - 1][j - 1] + 1;
                else dp[i][j] = Math.max(dp[i - 1][j], dp[i][j - 1]);
            }
        }
        StringBuilder sb = new StringBuilder();
        int i = m, j = n;
        while (i > 0 && j > 0) {
            if (a.charAt(i - 1) == b.charAt(j - 1)) {
                sb.append(a.charAt(i - 1)); i--; j--;
            } else if (dp[i - 1][j] >= dp[i][j - 1]) {
                sb.append(a.charAt(i - 1)); i--;
            } else {
                sb.append(b.charAt(j - 1)); j--;
            }
        }
        while (i > 0) sb.append(a.charAt(--i));
        while (j > 0) sb.append(b.charAt(--j));
        return sb.reverse().toString();
    }
}
''',
      'javascript': r'''
function shortestCommonSupersequence(a, b) {
  const m = a.length, n = b.length;
  const dp = Array.from({ length: m + 1 }, () => new Array(n + 1).fill(0));
  for (let i = 1; i <= m; i++) {
    for (let j = 1; j <= n; j++) {
      if (a[i - 1] === b[j - 1]) dp[i][j] = dp[i - 1][j - 1] + 1;
      else dp[i][j] = Math.max(dp[i - 1][j], dp[i][j - 1]);
    }
  }
  const res = [];
  let i = m, j = n;
  while (i > 0 && j > 0) {
    if (a[i - 1] === b[j - 1]) {
      res.push(a[i - 1]);
      i--; j--;
    } else if (dp[i - 1][j] >= dp[i][j - 1]) {
      res.push(a[i - 1]);
      i--;
    } else {
      res.push(b[j - 1]);
      j--;
    }
  }
  while (i > 0) res.push(a[--i]);
  while (j > 0) res.push(b[--j]);
  return res.reverse().join('');
}
''',
      'go': r'''
package main

func shortestCommonSupersequence(a, b string) string {
	m, n := len(a), len(b)
	dp := make([][]int, m+1)
	for i := range dp {
		dp[i] = make([]int, n+1)
	}
	for i := 1; i <= m; i++ {
		for j := 1; j <= n; j++ {
			if a[i-1] == b[j-1] {
				dp[i][j] = dp[i-1][j-1] + 1
			} else if dp[i-1][j] >= dp[i][j-1] {
				dp[i][j] = dp[i-1][j]
			} else {
				dp[i][j] = dp[i][j-1]
			}
		}
	}
	res := make([]byte, 0, m+n)
	i, j := m, n
	for i > 0 && j > 0 {
		if a[i-1] == b[j-1] {
			res = append(res, a[i-1])
			i--
			j--
		} else if dp[i-1][j] >= dp[i][j-1] {
			res = append(res, a[i-1])
			i--
		} else {
			res = append(res, b[j-1])
			j--
		}
	}
	for i > 0 {
		res = append(res, a[i-1])
		i--
	}
	for j > 0 {
		res = append(res, b[j-1])
		j--
	}
	for l, r := 0, len(res)-1; l < r; l, r = l+1, r-1 {
		res[l], res[r] = res[r], res[l]
	}
	return string(res)
}
''',
      'php': r'''
<?php
function shortestCommonSupersequence($a, $b) {
    $m = strlen($a);
    $n = strlen($b);
    $dp = array_fill(0, $m + 1, array_fill(0, $n + 1, 0));
    for ($i = 1; $i <= $m; $i++) {
        for ($j = 1; $j <= $n; $j++) {
            if ($a[$i - 1] === $b[$j - 1]) {
                $dp[$i][$j] = $dp[$i - 1][$j - 1] + 1;
            } else {
                $dp[$i][$j] = max($dp[$i - 1][$j], $dp[$i][$j - 1]);
            }
        }
    }
    $res = '';
    $i = $m;
    $j = $n;
    while ($i > 0 && $j > 0) {
        if ($a[$i - 1] === $b[$j - 1]) {
            $res .= $a[$i - 1];
            $i--;
            $j--;
        } elseif ($dp[$i - 1][$j] >= $dp[$i][$j - 1]) {
            $res .= $a[$i - 1];
            $i--;
        } else {
            $res .= $b[$j - 1];
            $j--;
        }
    }
    while ($i > 0) {
        $res .= $a[$i - 1];
        $i--;
    }
    while ($j > 0) {
        $res .= $b[$j - 1];
        $j--;
    }
    return strrev($res);
}
''',
      'typescript': r'''
function shortestCommonSupersequence(a: string, b: string): string {
  const m = a.length, n = b.length;
  const dp: number[][] = Array.from({ length: m + 1 }, () => new Array(n + 1).fill(0));
  for (let i = 1; i <= m; i++) {
    for (let j = 1; j <= n; j++) {
      if (a[i - 1] === b[j - 1]) dp[i][j] = dp[i - 1][j - 1] + 1;
      else dp[i][j] = Math.max(dp[i - 1][j], dp[i][j - 1]);
    }
  }
  const res: string[] = [];
  let i = m, j = n;
  while (i > 0 && j > 0) {
    if (a[i - 1] === b[j - 1]) {
      res.push(a[i - 1]);
      i--; j--;
    } else if (dp[i - 1][j] >= dp[i][j - 1]) {
      res.push(a[i - 1]);
      i--;
    } else {
      res.push(b[j - 1]);
      j--;
    }
  }
  while (i > 0) res.push(a[--i]);
  while (j > 0) res.push(b[--j]);
  return res.reverse().join('');
}
''',
      'ruby': r'''
def shortest_common_supersequence(a, b)
  m = a.length
  n = b.length
  dp = Array.new(m + 1) { Array.new(n + 1, 0) }
  (1..m).each do |i|
    (1..n).each do |j|
      if a[i - 1] == b[j - 1]
        dp[i][j] = dp[i - 1][j - 1] + 1
      else
        dp[i][j] = [dp[i - 1][j], dp[i][j - 1]].max
      end
    end
  end
  res = []
  i = m
  j = n
  while i > 0 && j > 0
    if a[i - 1] == b[j - 1]
      res << a[i - 1]
      i -= 1
      j -= 1
    elsif dp[i - 1][j] >= dp[i][j - 1]
      res << a[i - 1]
      i -= 1
    else
      res << b[j - 1]
      j -= 1
    end
  end
  res << a[i - 1] while (i -= 1) >= 0
  res << b[j - 1] while (j -= 1) >= 0
  res.reverse.join
end
''',
      'rust': r'''
fn shortest_common_supersequence(a: &str, b: &str) -> String {
    let a: Vec<char> = a.chars().collect();
    let b: Vec<char> = b.chars().collect();
    let (m, n) = (a.len(), b.len());
    let mut dp = vec![vec![0usize; n + 1]; m + 1];
    for i in 1..=m {
        for j in 1..=n {
            dp[i][j] = if a[i - 1] == b[j - 1] {
                dp[i - 1][j - 1] + 1
            } else {
                dp[i - 1][j].max(dp[i][j - 1])
            };
        }
    }
    let mut res: Vec<char> = Vec::new();
    let (mut i, mut j) = (m, n);
    while i > 0 && j > 0 {
        if a[i - 1] == b[j - 1] {
            res.push(a[i - 1]);
            i -= 1;
            j -= 1;
        } else if dp[i - 1][j] >= dp[i][j - 1] {
            res.push(a[i - 1]);
            i -= 1;
        } else {
            res.push(b[j - 1]);
            j -= 1;
        }
    }
    while i > 0 {
        res.push(a[i - 1]);
        i -= 1;
    }
    while j > 0 {
        res.push(b[j - 1]);
        j -= 1;
    }
    res.reverse();
    res.into_iter().collect()
}
''',
      'kotlin': r'''
fun shortestCommonSupersequence(a: String, b: String): String {
    val m = a.length
    val n = b.length
    val dp = Array(m + 1) { IntArray(n + 1) }
    for (i in 1..m) {
        for (j in 1..n) {
            dp[i][j] = if (a[i - 1] == b[j - 1]) dp[i - 1][j - 1] + 1
            else maxOf(dp[i - 1][j], dp[i][j - 1])
        }
    }
    val res = StringBuilder()
    var i = m
    var j = n
    while (i > 0 && j > 0) {
        if (a[i - 1] == b[j - 1]) {
            res.append(a[i - 1]); i--; j--
        } else if (dp[i - 1][j] >= dp[i][j - 1]) {
            res.append(a[i - 1]); i--
        } else {
            res.append(b[j - 1]); j--
        }
    }
    while (i > 0) res.append(a[--i])
    while (j > 0) res.append(b[--j])
    return res.reverse().toString()
}
''',
      'swift': r'''
func shortestCommonSupersequence(_ a: String, _ b: String) -> String {
    let ca = Array(a), cb = Array(b)
    let m = ca.count, n = cb.count
    var dp = Array(repeating: Array(repeating: 0, count: n + 1), count: m + 1)
    for i in 1...m {
        for j in 1...n {
            if ca[i - 1] == cb[j - 1] {
                dp[i][j] = dp[i - 1][j - 1] + 1
            } else {
                dp[i][j] = max(dp[i - 1][j], dp[i][j - 1])
            }
        }
    }
    var res: [Character] = []
    var i = m, j = n
    while i > 0 && j > 0 {
        if ca[i - 1] == cb[j - 1] {
            res.append(ca[i - 1]); i -= 1; j -= 1
        } else if dp[i - 1][j] >= dp[i][j - 1] {
            res.append(ca[i - 1]); i -= 1
        } else {
            res.append(cb[j - 1]); j -= 1
        }
    }
    while i > 0 { res.append(ca[i - 1]); i -= 1 }
    while j > 0 { res.append(cb[j - 1]); j -= 1 }
    return String(res.reversed())
}
''',
    },
  ),
  CodeTemplate(
    id: 'lis',
    title: '最长递增子序列',
    english: 'Longest Increasing Subsequence',
    summary: 'dp[i] 以 a[i] 结尾的 LIS 长度',
    category: DemoCategory.dp,
    demoId: 'lis',
    codes: <String, String>{
      'cpp': r'''
#include <vector>
#include <algorithm>

int lisLength(const std::vector<int>& a) {
    int n = (int)a.size();
    if (n == 0) return 0;
    std::vector<int> dp(n, 1);
    int best = 1;
    for (int i = 0; i < n; i++) {
        for (int j = 0; j < i; j++) {
            if (a[j] < a[i] && dp[j] + 1 > dp[i]) {
                dp[i] = dp[j] + 1;
            }
        }
        best = std::max(best, dp[i]);
    }
    return best;
}
''',
      'python': r'''
def lis_length(a):
    n = len(a)
    if n == 0:
        return 0
    dp = [1] * n
    best = 1
    for i in range(n):
        for j in range(i):
            if a[j] < a[i] and dp[j] + 1 > dp[i]:
                dp[i] = dp[j] + 1
        if dp[i] > best:
            best = dp[i]
    return best
''',
      'java': r'''
class Solution {
    public int lisLength(int[] a) {
        int n = a.length;
        if (n == 0) return 0;
        int[] dp = new int[n];
        int best = 1;
        for (int i = 0; i < n; i++) {
            dp[i] = 1;
            for (int j = 0; j < i; j++) {
                if (a[j] < a[i] && dp[j] + 1 > dp[i]) {
                    dp[i] = dp[j] + 1;
                }
            }
            if (dp[i] > best) best = dp[i];
        }
        return best;
    }
}
''',
      'javascript': r'''
function lisLength(a) {
  const n = a.length;
  if (n === 0) return 0;
  const dp = new Array(n).fill(1);
  let best = 1;
  for (let i = 0; i < n; i++) {
    for (let j = 0; j < i; j++) {
      if (a[j] < a[i] && dp[j] + 1 > dp[i]) {
        dp[i] = dp[j] + 1;
      }
    }
    if (dp[i] > best) best = dp[i];
  }
  return best;
}
''',
      'go': r'''
package main

func lisLength(a []int) int {
	n := len(a)
	if n == 0 {
		return 0
	}
	dp := make([]int, n)
	best := 1
	for i := 0; i < n; i++ {
		dp[i] = 1
		for j := 0; j < i; j++ {
			if a[j] < a[i] && dp[j]+1 > dp[i] {
				dp[i] = dp[j] + 1
			}
		}
		if dp[i] > best {
			best = dp[i]
		}
	}
	return best
}
''',
      'php': r'''
<?php
function lisLength($a) {
    $n = count($a);
    if ($n == 0) return 0;
    $dp = array_fill(0, $n, 1);
    $best = 1;
    for ($i = 0; $i < $n; $i++) {
        for ($j = 0; $j < $i; $j++) {
            if ($a[$j] < $a[$i] && $dp[$j] + 1 > $dp[$i]) {
                $dp[$i] = $dp[$j] + 1;
            }
        }
        if ($dp[$i] > $best) $best = $dp[$i];
    }
    return $best;
}
''',
      'typescript': r'''
function lisLength(a: number[]): number {
  const n = a.length;
  if (n === 0) return 0;
  const dp: number[] = new Array(n).fill(1);
  let best = 1;
  for (let i = 0; i < n; i++) {
    for (let j = 0; j < i; j++) {
      if (a[j] < a[i] && dp[j] + 1 > dp[i]) {
        dp[i] = dp[j] + 1;
      }
    }
    if (dp[i] > best) best = dp[i];
  }
  return best;
}
''',
      'ruby': r'''
def lis_length(a)
  n = a.length
  return 0 if n == 0
  dp = Array.new(n, 1)
  best = 1
  (0...n).each do |i|
    (0...i).each do |j|
      if a[j] < a[i] && dp[j] + 1 > dp[i]
        dp[i] = dp[j] + 1
      end
    end
    best = dp[i] if dp[i] > best
  end
  best
end
''',
      'rust': r'''
fn lis_length(a: &[i32]) -> usize {
    let n = a.len();
    if n == 0 {
        return 0;
    }
    let mut dp = vec![1usize; n];
    let mut best = 1usize;
    for i in 0..n {
        for j in 0..i {
            if a[j] < a[i] && dp[j] + 1 > dp[i] {
                dp[i] = dp[j] + 1;
            }
        }
        if dp[i] > best {
            best = dp[i];
        }
    }
    best
}
''',
      'kotlin': r'''
fun lisLength(a: IntArray): Int {
    val n = a.size
    if (n == 0) return 0
    val dp = IntArray(n) { 1 }
    var best = 1
    for (i in 0 until n) {
        for (j in 0 until i) {
            if (a[j] < a[i] && dp[j] + 1 > dp[i]) {
                dp[i] = dp[j] + 1
            }
        }
        if (dp[i] > best) best = dp[i]
    }
    return best
}
''',
      'swift': r'''
func lisLength(_ a: [Int]) -> Int {
    let n = a.count
    if n == 0 { return 0 }
    var dp = [Int](repeating: 1, count: n)
    var best = 1
    for i in 0..<n {
        for j in 0..<i {
            if a[j] < a[i] && dp[j] + 1 > dp[i] {
                dp[i] = dp[j] + 1
            }
        }
        if dp[i] > best { best = dp[i] }
    }
    return best
}
''',
    },
  ),
  CodeTemplate(
    id: 'maximum-subarray',
    title: '最大子数组和',
    english: 'Maximum Subarray',
    summary: 'Kadane 线性扫描维护当前和',
    category: DemoCategory.dp,
    demoId: 'maximum-subarray',
    codes: <String, String>{
      'cpp': r'''
#include <vector>
#include <algorithm>

int maxSubArray(const std::vector<int>& nums) {
    int best = nums[0];
    int cur = nums[0];
    for (size_t i = 1; i < nums.size(); ++i) {
        cur = cur < 0 ? nums[i] : cur + nums[i];
        best = std::max(best, cur);
    }
    return best;
}
''',
      'python': r'''
def max_sub_array(nums):
    best = cur = nums[0]
    for x in nums[1:]:
        cur = x if cur < 0 else cur + x
        if cur > best:
            best = cur
    return best
''',
      'java': r'''
class Solution {
    public int maxSubArray(int[] nums) {
        int best = nums[0];
        int cur = nums[0];
        for (int i = 1; i < nums.length; i++) {
            cur = cur < 0 ? nums[i] : cur + nums[i];
            if (cur > best) best = cur;
        }
        return best;
    }
}
''',
      'javascript': r'''
function maxSubArray(nums) {
  let best = nums[0];
  let cur = nums[0];
  for (let i = 1; i < nums.length; i++) {
    cur = cur < 0 ? nums[i] : cur + nums[i];
    if (cur > best) best = cur;
  }
  return best;
}
''',
      'go': r'''
package main

func maxSubArray(nums []int) int {
	best, cur := nums[0], nums[0]
	for i := 1; i < len(nums); i++ {
		if cur < 0 {
			cur = nums[i]
		} else {
			cur += nums[i]
		}
		if cur > best {
			best = cur
		}
	}
	return best
}
''',
      'php': r'''
<?php
function maxSubArray($nums) {
    $best = $nums[0];
    $cur = $nums[0];
    $n = count($nums);
    for ($i = 1; $i < $n; $i++) {
        $cur = $cur < 0 ? $nums[$i] : $cur + $nums[$i];
        if ($cur > $best) {
            $best = $cur;
        }
    }
    return $best;
}
''',
      'typescript': r'''
function maxSubArray(nums: number[]): number {
  let best = nums[0];
  let cur = nums[0];
  for (let i = 1; i < nums.length; i++) {
    cur = cur < 0 ? nums[i] : cur + nums[i];
    if (cur > best) best = cur;
  }
  return best;
}
''',
      'ruby': r'''
def max_sub_array(nums)
  best = nums[0]
  cur = nums[0]
  (1...nums.length).each do |i|
    cur = cur < 0 ? nums[i] : cur + nums[i]
    best = cur if cur > best
  end
  best
end
''',
      'rust': r'''
fn max_sub_array(nums: &[i32]) -> i32 {
    let mut best = nums[0];
    let mut cur = nums[0];
    for &x in &nums[1..] {
        cur = if cur < 0 { x } else { cur + x };
        if cur > best {
            best = cur;
        }
    }
    best
}
''',
      'kotlin': r'''
fun maxSubArray(nums: IntArray): Int {
    var best = nums[0]
    var cur = nums[0]
    for (i in 1 until nums.size) {
        cur = if (cur < 0) nums[i] else cur + nums[i]
        if (cur > best) best = cur
    }
    return best
}
''',
      'swift': r'''
func maxSubArray(_ nums: [Int]) -> Int {
    var best = nums[0]
    var cur = nums[0]
    for i in 1..<nums.count {
        cur = cur < 0 ? nums[i] : cur + nums[i]
        if cur > best { best = cur }
    }
    return best
}
''',
    },
  ),
  CodeTemplate(
    id: 'sliding-window',
    title: '滑动窗口',
    english: 'Sliding Window',
    summary: '固定窗口滚动维护窗口和',
    category: DemoCategory.dp,
    demoId: 'sliding-window',
    codes: <String, String>{
      'cpp': r'''
#include <vector>
#include <algorithm>
using namespace std;

vector<int> slidingWindow(const vector<int>& nums, int k) {
    vector<int> res;
    if (k <= 0 || k > (int)nums.size()) return res;
    int sum = 0;
    for (int i = 0; i < k; i++) sum += nums[i];
    res.push_back(sum);
    for (int i = k; i < (int)nums.size(); i++) {
        sum += nums[i] - nums[i - k];
        res.push_back(sum);
    }
    return res;
}

int maxWindowSum(const vector<int>& nums, int k) {
    if (k <= 0 || k > (int)nums.size()) return 0;
    int sum = 0;
    for (int i = 0; i < k; i++) sum += nums[i];
    int best = sum;
    for (int i = k; i < (int)nums.size(); i++) {
        sum += nums[i] - nums[i - k];
        best = max(best, sum);
    }
    return best;
}
''',
      'python': r'''
def sliding_window(nums, k):
    if k <= 0 or k > len(nums):
        return []
    res = []
    s = sum(nums[:k])
    res.append(s)
    for i in range(k, len(nums)):
        s += nums[i] - nums[i - k]
        res.append(s)
    return res

def max_window_sum(nums, k):
    if k <= 0 or k > len(nums):
        return 0
    s = sum(nums[:k])
    best = s
    for i in range(k, len(nums)):
        s += nums[i] - nums[i - k]
        if s > best:
            best = s
    return best
''',
      'java': r'''
import java.util.ArrayList;
import java.util.List;

public class SlidingWindow {
    public static List<Integer> slidingWindow(int[] nums, int k) {
        List<Integer> res = new ArrayList<>();
        if (k <= 0 || k > nums.length) return res;
        int sum = 0;
        for (int i = 0; i < k; i++) sum += nums[i];
        res.add(sum);
        for (int i = k; i < nums.length; i++) {
            sum += nums[i] - nums[i - k];
            res.add(sum);
        }
        return res;
    }

    public static int maxWindowSum(int[] nums, int k) {
        if (k <= 0 || k > nums.length) return 0;
        int sum = 0;
        for (int i = 0; i < k; i++) sum += nums[i];
        int best = sum;
        for (int i = k; i < nums.length; i++) {
            sum += nums[i] - nums[i - k];
            if (sum > best) best = sum;
        }
        return best;
    }
}
''',
      'javascript': r'''
function slidingWindow(nums, k) {
  if (k <= 0 || k > nums.length) return [];
  const res = [];
  let sum = 0;
  for (let i = 0; i < k; i++) sum += nums[i];
  res.push(sum);
  for (let i = k; i < nums.length; i++) {
    sum += nums[i] - nums[i - k];
    res.push(sum);
  }
  return res;
}

function maxWindowSum(nums, k) {
  if (k <= 0 || k > nums.length) return 0;
  let sum = 0;
  for (let i = 0; i < k; i++) sum += nums[i];
  let best = sum;
  for (let i = k; i < nums.length; i++) {
    sum += nums[i] - nums[i - k];
    if (sum > best) best = sum;
  }
  return best;
}
''',
      'go': r'''
package main

func slidingWindow(nums []int, k int) []int {
	if k <= 0 || k > len(nums) {
		return nil
	}
	res := make([]int, 0, len(nums)-k+1)
	sum := 0
	for i := 0; i < k; i++ {
		sum += nums[i]
	}
	res = append(res, sum)
	for i := k; i < len(nums); i++ {
		sum += nums[i] - nums[i-k]
		res = append(res, sum)
	}
	return res
}

func maxWindowSum(nums []int, k int) int {
	if k <= 0 || k > len(nums) {
		return 0
	}
	sum := 0
	for i := 0; i < k; i++ {
		sum += nums[i]
	}
	best := sum
	for i := k; i < len(nums); i++ {
		sum += nums[i] - nums[i-k]
		if sum > best {
			best = sum
		}
	}
	return best
}
''',
      'php': r'''
<?php
function slidingWindow(array $nums, int $k): array {
    $n = count($nums);
    if ($k <= 0 || $k > $n) return [];
    $res = [];
    $sum = 0;
    for ($i = 0; $i < $k; $i++) $sum += $nums[$i];
    $res[] = $sum;
    for ($i = $k; $i < $n; $i++) {
        $sum += $nums[$i] - $nums[$i - $k];
        $res[] = $sum;
    }
    return $res;
}

function maxWindowSum(array $nums, int $k): int {
    $n = count($nums);
    if ($k <= 0 || $k > $n) return 0;
    $sum = 0;
    for ($i = 0; $i < $k; $i++) $sum += $nums[$i];
    $best = $sum;
    for ($i = $k; $i < $n; $i++) {
        $sum += $nums[$i] - $nums[$i - $k];
        if ($sum > $best) $best = $sum;
    }
    return $best;
}
''',
      'typescript': r'''
function slidingWindow(nums: number[], k: number): number[] {
  if (k <= 0 || k > nums.length) return [];
  const res: number[] = [];
  let sum = 0;
  for (let i = 0; i < k; i++) sum += nums[i];
  res.push(sum);
  for (let i = k; i < nums.length; i++) {
    sum += nums[i] - nums[i - k];
    res.push(sum);
  }
  return res;
}

function maxWindowSum(nums: number[], k: number): number {
  if (k <= 0 || k > nums.length) return 0;
  let sum = 0;
  for (let i = 0; i < k; i++) sum += nums[i];
  let best = sum;
  for (let i = k; i < nums.length; i++) {
    sum += nums[i] - nums[i - k];
    if (sum > best) best = sum;
  }
  return best;
}
''',
      'ruby': r'''
def sliding_window(nums, k)
  return [] if k <= 0 || k > nums.length
  res = []
  sum = nums[0, k].sum
  res << sum
  (k...nums.length).each do |i|
    sum += nums[i] - nums[i - k]
    res << sum
  end
  res
end

def max_window_sum(nums, k)
  return 0 if k <= 0 || k > nums.length
  sum = nums[0, k].sum
  best = sum
  (k...nums.length).each do |i|
    sum += nums[i] - nums[i - k]
    best = sum if sum > best
  end
  best
end
''',
      'rust': r'''
fn sliding_window(nums: &[i32], k: usize) -> Vec<i32> {
    if k == 0 || k > nums.len() {
        return Vec::new();
    }
    let mut res = Vec::with_capacity(nums.len() - k + 1);
    let mut sum: i32 = nums[..k].iter().sum();
    res.push(sum);
    for i in k..nums.len() {
        sum += nums[i] - nums[i - k];
        res.push(sum);
    }
    res
}

fn max_window_sum(nums: &[i32], k: usize) -> i32 {
    if k == 0 || k > nums.len() {
        return 0;
    }
    let mut sum: i32 = nums[..k].iter().sum();
    let mut best = sum;
    for i in k..nums.len() {
        sum += nums[i] - nums[i - k];
        if sum > best {
            best = sum;
        }
    }
    best
}
''',
      'kotlin': r'''
fun slidingWindow(nums: IntArray, k: Int): List<Int> {
    if (k <= 0 || k > nums.size) return emptyList()
    val res = ArrayList<Int>(nums.size - k + 1)
    var sum = 0
    for (i in 0 until k) sum += nums[i]
    res.add(sum)
    for (i in k until nums.size) {
        sum += nums[i] - nums[i - k]
        res.add(sum)
    }
    return res
}

fun maxWindowSum(nums: IntArray, k: Int): Int {
    if (k <= 0 || k > nums.size) return 0
    var sum = 0
    for (i in 0 until k) sum += nums[i]
    var best = sum
    for (i in k until nums.size) {
        sum += nums[i] - nums[i - k]
        if (sum > best) best = sum
    }
    return best
}
''',
      'swift': r'''
func slidingWindow(_ nums: [Int], _ k: Int) -> [Int] {
    guard k > 0, k <= nums.count else { return [] }
    var res: [Int] = []
    var sum = nums[0..<k].reduce(0, +)
    res.append(sum)
    for i in k..<nums.count {
        sum += nums[i] - nums[i - k]
        res.append(sum)
    }
    return res
}

func maxWindowSum(_ nums: [Int], _ k: Int) -> Int {
    guard k > 0, k <= nums.count else { return 0 }
    var sum = nums[0..<k].reduce(0, +)
    var best = sum
    for i in k..<nums.count {
        sum += nums[i] - nums[i - k]
        if sum > best { best = sum }
    }
    return best
}
''',
    },
  ),
  CodeTemplate(
    id: 'boyer-moore',
    title: '多数投票',
    english: 'Boyer-Moore Majority Vote',
    summary: '抵消法寻找出现次数过半的元素',
    category: DemoCategory.dp,
    demoId: 'boyer-moore',
    codes: <String, String>{
      'cpp': r'''
#include <vector>
using namespace std;

int majorityElement(const vector<int>& nums) {
    int candidate = 0, count = 0;
    for (int v : nums) {
        if (count == 0) candidate = v;
        if (v == candidate) count++;
        else count--;
    }
    return candidate;
}
''',
      'python': r'''
def majority_element(nums):
    candidate = 0
    count = 0
    for v in nums:
        if count == 0:
            candidate = v
        if v == candidate:
            count += 1
        else:
            count -= 1
    return candidate
''',
      'java': r'''
class Solution {
    public int majorityElement(int[] nums) {
        int candidate = 0;
        int count = 0;
        for (int v : nums) {
            if (count == 0) candidate = v;
            if (v == candidate) count++;
            else count--;
        }
        return candidate;
    }
}
''',
      'javascript': r'''
function majorityElement(nums) {
  let candidate = 0;
  let count = 0;
  for (const v of nums) {
    if (count === 0) candidate = v;
    if (v === candidate) count++;
    else count--;
  }
  return candidate;
}
''',
      'go': r'''
package main

func majorityElement(nums []int) int {
	candidate, count := 0, 0
	for _, v := range nums {
		if count == 0 {
			candidate = v
		}
		if v == candidate {
			count++
		} else {
			count--
		}
	}
	return candidate
}
''',
      'php': r'''
<?php
function majorityElement($nums) {
    $candidate = 0;
    $count = 0;
    foreach ($nums as $v) {
        if ($count == 0) {
            $candidate = $v;
        }
        if ($v == $candidate) {
            $count++;
        } else {
            $count--;
        }
    }
    return $candidate;
}
''',
      'typescript': r'''
function majorityElement(nums: number[]): number {
  let candidate = 0;
  let count = 0;
  for (const v of nums) {
    if (count === 0) candidate = v;
    if (v === candidate) count++;
    else count--;
  }
  return candidate;
}
''',
      'ruby': r'''
def majority_element(nums)
  candidate = 0
  count = 0
  nums.each do |v|
    candidate = v if count == 0
    if v == candidate
      count += 1
    else
      count -= 1
    end
  end
  candidate
end
''',
      'rust': r'''
fn majority_element(nums: &[i32]) -> i32 {
    let mut candidate = 0;
    let mut count = 0;
    for &v in nums {
        if count == 0 {
            candidate = v;
        }
        if v == candidate {
            count += 1;
        } else {
            count -= 1;
        }
    }
    candidate
}
''',
      'kotlin': r'''
fun majorityElement(nums: IntArray): Int {
    var candidate = 0
    var count = 0
    for (v in nums) {
        if (count == 0) candidate = v
        if (v == candidate) count++ else count--
    }
    return candidate
}
''',
      'swift': r'''
func majorityElement(_ nums: [Int]) -> Int {
    var candidate = 0
    var count = 0
    for v in nums {
        if count == 0 { candidate = v }
        if v == candidate { count += 1 } else { count -= 1 }
    }
    return candidate
}
''',
    },
  ),
  CodeTemplate(
    id: 'shortest-unsorted-subarray',
    title: '最短无序连续子数组',
    english: 'Shortest Unsorted Continuous Subarray',
    summary: '找到最短区间，使该区间排序后整个数组有序',
    category: DemoCategory.dp,
    demoId: 'shortest-unsorted-subarray',
    codes: <String, String>{
      'cpp': r'''
#include <vector>
using namespace std;

int findUnsortedSubarray(vector<int>& nums) {
    int n = nums.size();
    if (n <= 1) return 0;
    int left = -1, right = -1;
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
    return left == -1 ? 0 : right - left + 1;
}
''',
      'python': r'''
def find_unsorted_subarray(nums):
    n = len(nums)
    if n <= 1:
        return 0
    left, right = -1, -1
    max_val = nums[0]
    for i in range(1, n):
        if nums[i] < max_val:
            right = i
        else:
            max_val = nums[i]
    min_val = nums[n - 1]
    for i in range(n - 2, -1, -1):
        if nums[i] > min_val:
            left = i
        else:
            min_val = nums[i]
    return 0 if left == -1 else right - left + 1
''',
      'java': r'''
class Solution {
    public int findUnsortedSubarray(int[] nums) {
        int n = nums.length;
        if (n <= 1) return 0;
        int left = -1, right = -1;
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
        return left == -1 ? 0 : right - left + 1;
    }
}
''',
      'javascript': r'''
function findUnsortedSubarray(nums) {
  const n = nums.length;
  if (n <= 1) return 0;
  let left = -1, right = -1;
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
  return left === -1 ? 0 : right - left + 1;
}
''',
      'go': r'''
package main

func findUnsortedSubarray(nums []int) int {
	n := len(nums)
	if n <= 1 {
		return 0
	}
	left, right := -1, -1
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
	if left == -1 {
		return 0
	}
	return right - left + 1
}
''',
      'php': r'''
<?php
function findUnsortedSubarray($nums) {
    $n = count($nums);
    if ($n <= 1) return 0;
    $left = -1;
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
    if ($left == -1) return 0;
    return $right - $left + 1;
}
''',
      'typescript': r'''
function findUnsortedSubarray(nums: number[]): number {
  const n = nums.length;
  if (n <= 1) return 0;
  let left = -1, right = -1;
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
  return left === -1 ? 0 : right - left + 1;
}
''',
      'ruby': r'''
def find_unsorted_subarray(nums)
  n = nums.length
  return 0 if n <= 1
  left = -1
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
  left == -1 ? 0 : right - left + 1
end
''',
      'rust': r'''
fn find_unsorted_subarray(nums: Vec<i32>) -> i32 {
    let n = nums.len();
    if n <= 1 {
        return 0;
    }
    let mut left: i32 = -1;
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
            left = i as i32;
        } else {
            min_val = nums[i];
        }
    }
    if left == -1 {
        0
    } else {
        right - left + 1
    }
}
''',
      'kotlin': r'''
fun findUnsortedSubarray(nums: IntArray): Int {
    val n = nums.size
    if (n <= 1) return 0
    var left = -1
    var right = -1
    var maxVal = nums[0]
    for (i in 1 until n) {
        if (nums[i] < maxVal) right = i else maxVal = nums[i]
    }
    var minVal = nums[n - 1]
    for (i in n - 2 downTo 0) {
        if (nums[i] > minVal) left = i else minVal = nums[i]
    }
    return if (left == -1) 0 else right - left + 1
}
''',
      'swift': r'''
func findUnsortedSubarray(_ nums: [Int]) -> Int {
    let n = nums.count
    if n <= 1 { return 0 }
    var left = -1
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
    return left == -1 ? 0 : right - left + 1
}
''',
    },
  ),
  CodeTemplate(
    id: 'knight-tour',
    title: '骑士巡游',
    english: 'Knight\'s Tour',
    summary: '在棋盘上以日字走遍每个格子恰好一次',
    category: DemoCategory.recursion,
    demoId: 'knight-tour',
    codes: <String, String>{
      'cpp': r'''
#include <vector>
using namespace std;

const int MOVES[8][2] = {{2,1},{1,2},{-1,2},{-2,1},{-2,-1},{-1,-2},{1,-2},{2,-1}};

bool dfs(vector<vector<int>>& board, int n, int r, int c, int step) {
    board[r][c] = step;
    if (step == n * n) return true;
    for (auto& m : MOVES) {
        int nr = r + m[0], nc = c + m[1];
        if (nr >= 0 && nr < n && nc >= 0 && nc < n && board[nr][nc] == 0) {
            if (dfs(board, n, nr, nc, step + 1)) return true;
            board[nr][nc] = 0;
        }
    }
    board[r][c] = 0;
    return false;
}

vector<vector<int>> knightTour(int n) {
    vector<vector<int>> board(n, vector<int>(n, 0));
    dfs(board, n, 0, 0, 1);
    return board;
}
''',
      'python': r'''
MOVES = [(2, 1), (1, 2), (-1, 2), (-2, 1), (-2, -1), (-1, -2), (1, -2), (2, -1)]

def knight_tour(n):
    board = [[0] * n for _ in range(n)]
    def dfs(r, c, step):
        board[r][c] = step
        if step == n * n:
            return True
        for dr, dc in MOVES:
            nr, nc = r + dr, c + dc
            if 0 <= nr < n and 0 <= nc < n and board[nr][nc] == 0:
                if dfs(nr, nc, step + 1):
                    return True
                board[nr][nc] = 0
        board[r][c] = 0
        return False
    dfs(0, 0, 1)
    return board
''',
      'java': r'''
public class KnightTour {
    static final int[][] MOVES = {{2,1},{1,2},{-1,2},{-2,1},{-2,-1},{-1,-2},{1,-2},{2,-1}};

    static boolean dfs(int[][] board, int n, int r, int c, int step) {
        board[r][c] = step;
        if (step == n * n) return true;
        for (int[] m : MOVES) {
            int nr = r + m[0], nc = c + m[1];
            if (nr >= 0 && nr < n && nc >= 0 && nc < n && board[nr][nc] == 0) {
                if (dfs(board, n, nr, nc, step + 1)) return true;
                board[nr][nc] = 0;
            }
        }
        board[r][c] = 0;
        return false;
    }

    public static int[][] knightTour(int n) {
        int[][] board = new int[n][n];
        dfs(board, n, 0, 0, 1);
        return board;
    }
}
''',
      'javascript': r'''
const moves = [[2,1],[1,2],[-1,2],[-2,1],[-2,-1],[-1,-2],[1,-2],[2,-1]];

function knightTour(n) {
  const board = Array.from({ length: n }, () => new Array(n).fill(0));
  function dfs(r, c, step) {
    board[r][c] = step;
    if (step === n * n) return true;
    for (const [dr, dc] of moves) {
      const nr = r + dr, nc = c + dc;
      if (nr >= 0 && nr < n && nc >= 0 && nc < n && board[nr][nc] === 0) {
        if (dfs(nr, nc, step + 1)) return true;
        board[nr][nc] = 0;
      }
    }
    board[r][c] = 0;
    return false;
  }
  dfs(0, 0, 1);
  return board;
}
''',
      'go': r'''
package main

var moves = [8][2]int{{2, 1}, {1, 2}, {-1, 2}, {-2, 1}, {-2, -1}, {-1, -2}, {1, -2}, {2, -1}}

func knightTour(n int) [][]int {
	board := make([][]int, n)
	for i := range board {
		board[i] = make([]int, n)
	}
	var dfs func(r, c, step int) bool
	dfs = func(r, c, step int) bool {
		board[r][c] = step
		if step == n*n {
			return true
		}
		for _, m := range moves {
			nr, nc := r+m[0], c+m[1]
			if nr >= 0 && nr < n && nc >= 0 && nc < n && board[nr][nc] == 0 {
				if dfs(nr, nc, step+1) {
					return true
				}
				board[nr][nc] = 0
			}
		}
		board[r][c] = 0
		return false
	}
	dfs(0, 0, 1)
	return board
}
''',
      'php': r'''
<?php
$moves = [[2,1],[1,2],[-1,2],[-2,1],[-2,-1],[-1,-2],[1,-2],[2,-1]];

function knightTour($n) {
    global $moves;
    $board = array_fill(0, $n, array_fill(0, $n, 0));
    $dfs = function($r, $c, $step) use (&$dfs, &$board, $n, $moves) {
        $board[$r][$c] = $step;
        if ($step == $n * $n) return true;
        foreach ($moves as $m) {
            $nr = $r + $m[0];
            $nc = $c + $m[1];
            if ($nr >= 0 && $nr < $n && $nc >= 0 && $nc < $n && $board[$nr][$nc] == 0) {
                if ($dfs($nr, $nc, $step + 1)) return true;
                $board[$nr][$nc] = 0;
            }
        }
        $board[$r][$c] = 0;
        return false;
    };
    $dfs(0, 0, 1);
    return $board;
}
''',
      'typescript': r'''
const moves: number[][] = [[2,1],[1,2],[-1,2],[-2,1],[-2,-1],[-1,-2],[1,-2],[2,-1]];

function knightTour(n: number): number[][] {
  const board: number[][] = Array.from({ length: n }, () => new Array<number>(n).fill(0));
  function dfs(r: number, c: number, step: number): boolean {
    board[r][c] = step;
    if (step === n * n) return true;
    for (const [dr, dc] of moves) {
      const nr = r + dr, nc = c + dc;
      if (nr >= 0 && nr < n && nc >= 0 && nc < n && board[nr][nc] === 0) {
        if (dfs(nr, nc, step + 1)) return true;
        board[nr][nc] = 0;
      }
    }
    board[r][c] = 0;
    return false;
  }
  dfs(0, 0, 1);
  return board;
}
''',
      'ruby': r'''
MOVES = [[2,1],[1,2],[-1,2],[-2,1],[-2,-1],[-1,-2],[1,-2],[2,-1]]

def knight_tour(n)
  board = Array.new(n) { Array.new(n, 0) }
  dfs = lambda do |r, c, step|
    board[r][c] = step
    return true if step == n * n
    MOVES.each do |dr, dc|
      nr = r + dr
      nc = c + dc
      if nr >= 0 && nr < n && nc >= 0 && nc < n && board[nr][nc] == 0
        return true if dfs.call(nr, nc, step + 1)
        board[nr][nc] = 0
      end
    end
    board[r][c] = 0
    false
  end
  dfs.call(0, 0, 1)
  board
end
''',
      'rust': r'''
const MOVES: [(i32, i32); 8] = [(2,1),(1,2),(-1,2),(-2,1),(-2,-1),(-1,-2),(1,-2),(2,-1)];

fn knight_tour(n: usize) -> Vec<Vec<i32>> {
    let mut board = vec![vec![0i32; n]; n];
    fn dfs(board: &mut Vec<Vec<i32>>, n: usize, r: i32, c: i32, step: i32) -> bool {
        board[r as usize][c as usize] = step;
        if step == (n * n) as i32 {
            return true;
        }
        for (dr, dc) in MOVES.iter() {
            let nr = r + dr;
            let nc = c + dc;
            if nr >= 0 && nr < n as i32 && nc >= 0 && nc < n as i32 && board[nr as usize][nc as usize] == 0 {
                if dfs(board, n, nr, nc, step + 1) {
                    return true;
                }
                board[nr as usize][nc as usize] = 0;
            }
        }
        board[r as usize][c as usize] = 0;
        false
    }
    dfs(&mut board, n, 0, 0, 1);
    board
}
''',
      'kotlin': r'''
val moves = arrayOf(intArrayOf(2,1), intArrayOf(1,2), intArrayOf(-1,2), intArrayOf(-2,1), intArrayOf(-2,-1), intArrayOf(-1,-2), intArrayOf(1,-2), intArrayOf(2,-1))

fun knightTour(n: Int): Array<IntArray> {
    val board = Array(n) { IntArray(n) }
    fun dfs(r: Int, c: Int, step: Int): Boolean {
        board[r][c] = step
        if (step == n * n) return true
        for (m in moves) {
            val nr = r + m[0]
            val nc = c + m[1]
            if (nr in 0 until n && nc in 0 until n && board[nr][nc] == 0) {
                if (dfs(nr, nc, step + 1)) return true
                board[nr][nc] = 0
            }
        }
        board[r][c] = 0
        return false
    }
    dfs(0, 0, 1)
    return board
}
''',
      'swift': r'''
let moves: [(Int, Int)] = [(2,1),(1,2),(-1,2),(-2,1),(-2,-1),(-1,-2),(1,-2),(2,-1)]

func knightTour(_ n: Int) -> [[Int]] {
    var board = Array(repeating: Array(repeating: 0, count: n), count: n)
    func dfs(_ r: Int, _ c: Int, _ step: Int) -> Bool {
        board[r][c] = step
        if step == n * n { return true }
        for (dr, dc) in moves {
            let nr = r + dr, nc = c + dc
            if nr >= 0 && nr < n && nc >= 0 && nc < n && board[nr][nc] == 0 {
                if dfs(nr, nc, step + 1) { return true }
                board[nr][nc] = 0
            }
        }
        board[r][c] = 0
        return false
    }
    _ = dfs(0, 0, 1)
    return board
}
''',
    },
  ),
  CodeTemplate(
    id: 'sudoku-solver',
    title: '数独求解',
    english: 'Sudoku Solver',
    summary: '回溯填数，按行、列、宫约束剪枝',
    category: DemoCategory.recursion,
    demoId: 'sudoku-solver',
    codes: <String, String>{
      'cpp': r'''
#include <vector>
using namespace std;

bool isValid(const vector<vector<char>>& b, int r, int c, char d) {
    for (int i = 0; i < 9; i++)
        if (b[r][i] == d || b[i][c] == d) return false;
    int br = (r / 3) * 3, bc = (c / 3) * 3;
    for (int i = 0; i < 3; i++)
        for (int j = 0; j < 3; j++)
            if (b[br + i][bc + j] == d) return false;
    return true;
}

bool solveSudoku(vector<vector<char>>& board) {
    for (int r = 0; r < 9; r++) {
        for (int c = 0; c < 9; c++) {
            if (board[r][c] != '.') continue;
            for (char d = '1'; d <= '9'; d++) {
                if (isValid(board, r, c, d)) {
                    board[r][c] = d;
                    if (solveSudoku(board)) return true;
                    board[r][c] = '.';
                }
            }
            return false;
        }
    }
    return true;
}
''',
      'python': r'''
def solve_sudoku(board):
    for r in range(9):
        for c in range(9):
            if board[r][c] != '.':
                continue
            for d in '123456789':
                if is_valid(board, r, c, d):
                    board[r][c] = d
                    if solve_sudoku(board):
                        return True
                    board[r][c] = '.'
            return False
    return True

def is_valid(board, r, c, d):
    for i in range(9):
        if board[r][i] == d or board[i][c] == d:
            return False
    br, bc = (r // 3) * 3, (c // 3) * 3
    for i in range(3):
        for j in range(3):
            if board[br + i][bc + j] == d:
                return False
    return True
''',
      'java': r'''
class SudokuSolver {
    public boolean solveSudoku(char[][] board) {
        for (int r = 0; r < 9; r++) {
            for (int c = 0; c < 9; c++) {
                if (board[r][c] != '.') continue;
                for (char d = '1'; d <= '9'; d++) {
                    if (isValid(board, r, c, d)) {
                        board[r][c] = d;
                        if (solveSudoku(board)) return true;
                        board[r][c] = '.';
                    }
                }
                return false;
            }
        }
        return true;
    }

    private boolean isValid(char[][] board, int r, int c, char d) {
        for (int i = 0; i < 9; i++) {
            if (board[r][i] == d || board[i][c] == d) return false;
        }
        int br = (r / 3) * 3, bc = (c / 3) * 3;
        for (int i = 0; i < 3; i++) {
            for (int j = 0; j < 3; j++) {
                if (board[br + i][bc + j] == d) return false;
            }
        }
        return true;
    }
}
''',
      'javascript': r'''
function solveSudoku(board) {
  for (let r = 0; r < 9; r++) {
    for (let c = 0; c < 9; c++) {
      if (board[r][c] !== '.') continue;
      for (let d = 1; d <= 9; d++) {
        const ch = String(d);
        if (isValid(board, r, c, ch)) {
          board[r][c] = ch;
          if (solveSudoku(board)) return true;
          board[r][c] = '.';
        }
      }
      return false;
    }
  }
  return true;
}

function isValid(board, r, c, d) {
  for (let i = 0; i < 9; i++) {
    if (board[r][i] === d || board[i][c] === d) return false;
  }
  const br = Math.floor(r / 3) * 3;
  const bc = Math.floor(c / 3) * 3;
  for (let i = 0; i < 3; i++) {
    for (let j = 0; j < 3; j++) {
      if (board[br + i][bc + j] === d) return false;
    }
  }
  return true;
}
''',
      'go': r'''
package main

func solveSudoku(board [][]byte) bool {
	for r := 0; r < 9; r++ {
		for c := 0; c < 9; c++ {
			if board[r][c] != '.' {
				continue
			}
			for d := byte('1'); d <= '9'; d++ {
				if valid(board, r, c, d) {
					board[r][c] = d
					if solveSudoku(board) {
						return true
					}
					board[r][c] = '.'
				}
			}
			return false
		}
	}
	return true
}

func valid(board [][]byte, r, c int, d byte) bool {
	for i := 0; i < 9; i++ {
		if board[r][i] == d || board[i][c] == d {
			return false
		}
	}
	br, bc := (r/3)*3, (c/3)*3
	for i := 0; i < 3; i++ {
		for j := 0; j < 3; j++ {
			if board[br+i][bc+j] == d {
				return false
			}
		}
	}
	return true
}
''',
      'php': r'''
<?php
function solveSudoku(array &$board): bool {
    for ($r = 0; $r < 9; $r++) {
        for ($c = 0; $c < 9; $c++) {
            if ($board[$r][$c] !== '.') continue;
            for ($d = 1; $d <= 9; $d++) {
                $ch = (string)$d;
                if (isValid($board, $r, $c, $ch)) {
                    $board[$r][$c] = $ch;
                    if (solveSudoku($board)) return true;
                    $board[$r][$c] = '.';
                }
            }
            return false;
        }
    }
    return true;
}

function isValid(array $board, int $r, int $c, string $d): bool {
    for ($i = 0; $i < 9; $i++) {
        if ($board[$r][$i] === $d || $board[$i][$c] === $d) return false;
    }
    $br = intdiv($r, 3) * 3;
    $bc = intdiv($c, 3) * 3;
    for ($i = 0; $i < 3; $i++) {
        for ($j = 0; $j < 3; $j++) {
            if ($board[$br + $i][$bc + $j] === $d) return false;
        }
    }
    return true;
}
''',
      'typescript': r'''
function solveSudoku(board: string[][]): boolean {
  for (let r = 0; r < 9; r++) {
    for (let c = 0; c < 9; c++) {
      if (board[r][c] !== '.') continue;
      for (let d = 1; d <= 9; d++) {
        const ch = String(d);
        if (isValid(board, r, c, ch)) {
          board[r][c] = ch;
          if (solveSudoku(board)) return true;
          board[r][c] = '.';
        }
      }
      return false;
    }
  }
  return true;
}

function isValid(board: string[][], r: number, c: number, d: string): boolean {
  for (let i = 0; i < 9; i++) {
    if (board[r][i] === d || board[i][c] === d) return false;
  }
  const br = Math.floor(r / 3) * 3;
  const bc = Math.floor(c / 3) * 3;
  for (let i = 0; i < 3; i++) {
    for (let j = 0; j < 3; j++) {
      if (board[br + i][bc + j] === d) return false;
    }
  }
  return true;
}
''',
      'ruby': r'''
def solve_sudoku(board)
  (0...9).each do |r|
    (0...9).each do |c|
      next unless board[r][c] == '.'
      (1..9).each do |d|
        ch = d.to_s
        if valid?(board, r, c, ch)
          board[r][c] = ch
          return true if solve_sudoku(board)
          board[r][c] = '.'
        end
      end
      return false
    end
  end
  true
end

def valid?(board, r, c, d)
  (0...9).each do |i|
    return false if board[r][i] == d || board[i][c] == d
  end
  br = (r / 3) * 3
  bc = (c / 3) * 3
  (0...3).each do |i|
    (0...3).each do |j|
      return false if board[br + i][bc + j] == d
    end
  end
  true
end
''',
      'rust': r'''
fn solve_sudoku(board: &mut Vec<Vec<char>>) -> bool {
    for r in 0..9 {
        for c in 0..9 {
            if board[r][c] != '.' {
                continue;
            }
            for d in '1'..='9' {
                if is_valid(board, r, c, d) {
                    board[r][c] = d;
                    if solve_sudoku(board) {
                        return true;
                    }
                    board[r][c] = '.';
                }
            }
            return false;
        }
    }
    true
}

fn is_valid(board: &Vec<Vec<char>>, r: usize, c: usize, d: char) -> bool {
    for i in 0..9 {
        if board[r][i] == d || board[i][c] == d {
            return false;
        }
    }
    let br = (r / 3) * 3;
    let bc = (c / 3) * 3;
    for i in 0..3 {
        for j in 0..3 {
            if board[br + i][bc + j] == d {
                return false;
            }
        }
    }
    true
}
''',
      'kotlin': r'''
fun solveSudoku(board: Array<CharArray>): Boolean {
    for (r in 0 until 9) {
        for (c in 0 until 9) {
            if (board[r][c] != '.') continue
            for (d in '1'..'9') {
                if (isValid(board, r, c, d)) {
                    board[r][c] = d
                    if (solveSudoku(board)) return true
                    board[r][c] = '.'
                }
            }
            return false
        }
    }
    return true
}

fun isValid(board: Array<CharArray>, r: Int, c: Int, d: Char): Boolean {
    for (i in 0 until 9) {
        if (board[r][i] == d || board[i][c] == d) return false
    }
    val br = (r / 3) * 3
    val bc = (c / 3) * 3
    for (i in 0 until 3) {
        for (j in 0 until 3) {
            if (board[br + i][bc + j] == d) return false
        }
    }
    return true
}
''',
      'swift': r'''
func solveSudoku(_ board: inout [[Character]]) -> Bool {
    for r in 0..<9 {
        for c in 0..<9 {
            if board[r][c] != "." { continue }
            for d in "123456789" {
                if isValid(board, r, c, d) {
                    board[r][c] = d
                    if solveSudoku(&board) { return true }
                    board[r][c] = "."
                }
            }
            return false
        }
    }
    return true
}

func isValid(_ board: [[Character]], _ r: Int, _ c: Int, _ d: Character) -> Bool {
    for i in 0..<9 {
        if board[r][i] == d || board[i][c] == d { return false }
    }
    let br = (r / 3) * 3
    let bc = (c / 3) * 3
    for i in 0..<3 {
        for j in 0..<3 {
            if board[br + i][bc + j] == d { return false }
        }
    }
    return true
}
''',
    },
  ),
  CodeTemplate(
    id: 'maximum-independent-set',
    title: '最大独立集',
    english: 'Maximum Independent Set',
    summary: '选出差集内部两两不相邻的最大顶点集合',
    category: DemoCategory.recursion,
    demoId: 'maximum-independent-set',
    codes: <String, String>{
      'cpp': r'''
#include <vector>
using namespace std;

void dfsMIS(int i, int n, const vector<vector<int>>& adj, vector<int>& cur, vector<int>& best) {
    if (i == n) {
        if (cur.size() > best.size()) best = cur;
        return;
    }
    if ((int)cur.size() + n - i <= (int)best.size()) return;
    bool ok = true;
    for (int v : cur) if (adj[i][v] == 1) { ok = false; break; }
    if (ok) {
        cur.push_back(i);
        dfsMIS(i + 1, n, adj, cur, best);
        cur.pop_back();
    }
    dfsMIS(i + 1, n, adj, cur, best);
}

vector<int> maxIndependentSet(const vector<vector<int>>& adj) {
    int n = adj.size();
    vector<int> best, cur;
    dfsMIS(0, n, adj, cur, best);
    return best;
}
''',
      'python': r'''
def max_independent_set(adj):
    n = len(adj)
    best = []
    cur = []
    def dfs(i):
        nonlocal best
        if i == n:
            if len(cur) > len(best):
                best = cur[:]
            return
        if len(cur) + n - i <= len(best):
            return
        if all(adj[i][v] == 0 for v in cur):
            cur.append(i)
            dfs(i + 1)
            cur.pop()
        dfs(i + 1)
    dfs(0)
    return best
''',
      'java': r'''
import java.util.*;

public class MaxIndependentSet {
    static List<Integer> best = new ArrayList<>();
    static List<Integer> cur = new ArrayList<>();

    static void dfs(int i, int n, int[][] adj) {
        if (i == n) {
            if (cur.size() > best.size()) best = new ArrayList<>(cur);
            return;
        }
        if (cur.size() + n - i <= best.size()) return;
        boolean ok = true;
        for (int v : cur) if (adj[i][v] == 1) { ok = false; break; }
        if (ok) {
            cur.add(i);
            dfs(i + 1, n, adj);
            cur.remove(cur.size() - 1);
        }
        dfs(i + 1, n, adj);
    }

    public static List<Integer> maxIndependentSet(int[][] adj) {
        best = new ArrayList<>();
        cur = new ArrayList<>();
        dfs(0, adj.length, adj);
        return best;
    }
}
''',
      'javascript': r'''
function maxIndependentSet(adj) {
  const n = adj.length;
  let best = [];
  const cur = [];
  function dfs(i) {
    if (i === n) {
      if (cur.length > best.length) best = cur.slice();
      return;
    }
    if (cur.length + n - i <= best.length) return;
    let ok = true;
    for (const v of cur) {
      if (adj[i][v] === 1) { ok = false; break; }
    }
    if (ok) {
      cur.push(i);
      dfs(i + 1);
      cur.pop();
    }
    dfs(i + 1);
  }
  dfs(0);
  return best;
}
''',
      'go': r'''
package main

func maxIndependentSet(adj [][]int) []int {
	n := len(adj)
	best := []int{}
	cur := []int{}
	var dfs func(int)
	dfs = func(i int) {
		if i == n {
			if len(cur) > len(best) {
				best = append([]int{}, cur...)
			}
			return
		}
		if len(cur)+n-i <= len(best) {
			return
		}
		ok := true
		for _, v := range cur {
			if adj[i][v] == 1 {
				ok = false
				break
			}
		}
		if ok {
			cur = append(cur, i)
			dfs(i + 1)
			cur = cur[:len(cur)-1]
		}
		dfs(i + 1)
	}
	dfs(0)
	return best
}
''',
      'php': r'''
<?php
function maxIndependentSet($adj) {
    $n = count($adj);
    $best = [];
    $cur = [];
    $dfs = function($i) use (&$dfs, &$best, &$cur, $adj, $n) {
        if ($i == $n) {
            if (count($cur) > count($best)) $best = $cur;
            return;
        }
        if (count($cur) + $n - $i <= count($best)) return;
        $ok = true;
        foreach ($cur as $v) {
            if ($adj[$i][$v] == 1) { $ok = false; break; }
        }
        if ($ok) {
            $cur[] = $i;
            $dfs($i + 1);
            array_pop($cur);
        }
        $dfs($i + 1);
    };
    $dfs(0);
    return $best;
}
''',
      'typescript': r'''
function maxIndependentSet(adj: number[][]): number[] {
  const n = adj.length;
  let best: number[] = [];
  const cur: number[] = [];
  function dfs(i: number): void {
    if (i === n) {
      if (cur.length > best.length) best = cur.slice();
      return;
    }
    if (cur.length + n - i <= best.length) return;
    let ok = true;
    for (const v of cur) {
      if (adj[i][v] === 1) { ok = false; break; }
    }
    if (ok) {
      cur.push(i);
      dfs(i + 1);
      cur.pop();
    }
    dfs(i + 1);
  }
  dfs(0);
  return best;
}
''',
      'ruby': r'''
def max_independent_set(adj)
  n = adj.length
  best = []
  cur = []
  dfs = lambda do |i|
    if i == n
      best = cur.dup if cur.length > best.length
      return
    end
    return if cur.length + n - i <= best.length
    ok = cur.all? { |v| adj[i][v] == 0 }
    if ok
      cur.push(i)
      dfs.call(i + 1)
      cur.pop
    end
    dfs.call(i + 1)
  end
  dfs.call(0)
  best
end
''',
      'rust': r'''
fn max_independent_set(adj: &Vec<Vec<i32>>) -> Vec<usize> {
    let n = adj.len();
    let mut best: Vec<usize> = Vec::new();
    let mut cur: Vec<usize> = Vec::new();
    fn dfs(i: usize, n: usize, adj: &Vec<Vec<i32>>, cur: &mut Vec<usize>, best: &mut Vec<usize>) {
        if i == n {
            if cur.len() > best.len() { *best = cur.clone(); }
            return;
        }
        if cur.len() + n - i <= best.len() { return; }
        let ok = cur.iter().all(|&v| adj[i][v] == 0);
        if ok {
            cur.push(i);
            dfs(i + 1, n, adj, cur, best);
            cur.pop();
        }
        dfs(i + 1, n, adj, cur, best);
    }
    dfs(0, n, adj, &mut cur, &mut best);
    best
}
''',
      'kotlin': r'''
fun maxIndependentSet(adj: Array<IntArray>): List<Int> {
    val n = adj.size
    var best = mutableListOf<Int>()
    val cur = mutableListOf<Int>()
    fun dfs(i: Int) {
        if (i == n) {
            if (cur.size > best.size) best = cur.toMutableList()
            return
        }
        if (cur.size + n - i <= best.size) return
        val ok = cur.all { adj[i][it] == 0 }
        if (ok) {
            cur.add(i)
            dfs(i + 1)
            cur.removeAt(cur.size - 1)
        }
        dfs(i + 1)
    }
    dfs(0)
    return best
}
''',
      'swift': r'''
func maxIndependentSet(_ adj: [[Int]]) -> [Int] {
    let n = adj.count
    var best: [Int] = []
    var cur: [Int] = []
    func dfs(_ i: Int) {
        if i == n {
            if cur.count > best.count { best = cur }
            return
        }
        if cur.count + n - i <= best.count { return }
        let ok = cur.allSatisfy { adj[i][$0] == 0 }
        if ok {
            cur.append(i)
            dfs(i + 1)
            cur.removeLast()
        }
        dfs(i + 1)
    }
    dfs(0)
    return best
}
''',
    },
  ),
  CodeTemplate(
    id: 'subset-sum',
    title: '子集和',
    english: 'Subset Sum',
    summary: '回溯选择元素，判断是否存在和为目标值的子集',
    category: DemoCategory.recursion,
    demoId: 'subset-sum',
    codes: <String, String>{
      'cpp': r'''
#include <vector>
using namespace std;

bool dfs(const vector<int>& nums, int i, int sum, int target) {
    if (sum == target) return true;
    if (i == (int)nums.size() || sum > target) return false;
    if (dfs(nums, i + 1, sum + nums[i], target)) return true;
    return dfs(nums, i + 1, sum, target);
}

bool subsetSum(const vector<int>& nums, int target) {
    return dfs(nums, 0, 0, target);
}
''',
      'python': r'''
def subset_sum(nums, target):
    def dfs(i, total):
        if total == target:
            return True
        if i == len(nums) or total > target:
            return False
        if dfs(i + 1, total + nums[i]):
            return True
        return dfs(i + 1, total)
    return dfs(0, 0)
''',
      'java': r'''
class SubsetSum {
    boolean dfs(int[] nums, int i, int sum, int target) {
        if (sum == target) return true;
        if (i == nums.length || sum > target) return false;
        if (dfs(nums, i + 1, sum + nums[i], target)) return true;
        return dfs(nums, i + 1, sum, target);
    }

    boolean subsetSum(int[] nums, int target) {
        return dfs(nums, 0, 0, target);
    }
}
''',
      'javascript': r'''
function subsetSum(nums, target) {
  function dfs(i, sum) {
    if (sum === target) return true;
    if (i === nums.length || sum > target) return false;
    if (dfs(i + 1, sum + nums[i])) return true;
    return dfs(i + 1, sum);
  }
  return dfs(0, 0);
}
''',
      'go': r'''
package main

func subsetSum(nums []int, target int) bool {
	var dfs func(i, sum int) bool
	dfs = func(i, sum int) bool {
		if sum == target {
			return true
		}
		if i == len(nums) || sum > target {
			return false
		}
		if dfs(i+1, sum+nums[i]) {
			return true
		}
		return dfs(i+1, sum)
	}
	return dfs(0, 0)
}
''',
      'php': r'''
<?php
function subsetSum($nums, $target) {
    $n = count($nums);
    $dfs = function ($i, $sum) use (&$dfs, $nums, $n, $target) {
        if ($sum === $target) return true;
        if ($i === $n || $sum > $target) return false;
        if ($dfs($i + 1, $sum + $nums[$i])) return true;
        return $dfs($i + 1, $sum);
    };
    return $dfs(0, 0);
}
''',
      'typescript': r'''
function subsetSum(nums: number[], target: number): boolean {
  function dfs(i: number, sum: number): boolean {
    if (sum === target) return true;
    if (i === nums.length || sum > target) return false;
    if (dfs(i + 1, sum + nums[i])) return true;
    return dfs(i + 1, sum);
  }
  return dfs(0, 0);
}
''',
      'ruby': r'''
def subset_sum(nums, target)
  dfs = lambda do |i, sum|
    return true if sum == target
    return false if i == nums.length || sum > target
    return true if dfs.call(i + 1, sum + nums[i])
    dfs.call(i + 1, sum)
  end
  dfs.call(0, 0)
end
''',
      'rust': r'''
fn subset_sum(nums: &[i32], target: i32) -> bool {
    fn dfs(nums: &[i32], i: usize, sum: i32, target: i32) -> bool {
        if sum == target {
            return true;
        }
        if i == nums.len() || sum > target {
            return false;
        }
        if dfs(nums, i + 1, sum + nums[i], target) {
            return true;
        }
        dfs(nums, i + 1, sum, target)
    }
    dfs(nums, 0, 0, target)
}
''',
      'kotlin': r'''
fun subsetSum(nums: IntArray, target: Int): Boolean {
    fun dfs(i: Int, sum: Int): Boolean {
        if (sum == target) return true
        if (i == nums.size || sum > target) return false
        if (dfs(i + 1, sum + nums[i])) return true
        return dfs(i + 1, sum)
    }
    return dfs(0, 0)
}
''',
      'swift': r'''
func subsetSum(_ nums: [Int], _ target: Int) -> Bool {
    func dfs(_ i: Int, _ sum: Int) -> Bool {
        if sum == target { return true }
        if i == nums.count || sum > target { return false }
        if dfs(i + 1, sum + nums[i]) { return true }
        return dfs(i + 1, sum)
    }
    return dfs(0, 0)
}
''',
    },
  ),
  CodeTemplate(
    id: 'sum-of-subsets',
    title: '子集和问题的所有解',
    english: 'Sum of Subsets',
    summary: '找到所有和等于目标值的子集',
    category: DemoCategory.recursion,
    demoId: 'sum-of-subsets',
    codes: <String, String>{
      'cpp': r'''
#include <vector>
using namespace std;

void dfs(const vector<int>& nums, int target, int i, int sum, vector<int>& cur, vector<vector<int>>& res) {
    if (sum == target) {
        res.push_back(cur);
        return;
    }
    if (i >= (int)nums.size() || sum > target) return;
    cur.push_back(nums[i]);
    dfs(nums, target, i + 1, sum + nums[i], cur, res);
    cur.pop_back();
    dfs(nums, target, i + 1, sum, cur, res);
}

vector<vector<int>> sumOfSubsets(const vector<int>& nums, int target) {
    vector<vector<int>> res;
    vector<int> cur;
    dfs(nums, target, 0, 0, cur, res);
    return res;
}
''',
      'python': r'''
def sum_of_subsets(nums, target):
    res = []
    cur = []
    def dfs(i, total):
        if total == target:
            res.append(cur[:])
            return
        if i >= len(nums) or total > target:
            return
        cur.append(nums[i])
        dfs(i + 1, total + nums[i])
        cur.pop()
        dfs(i + 1, total)
    dfs(0, 0)
    return res
''',
      'java': r'''
import java.util.*;

class SumOfSubsets {
    private void dfs(int[] nums, int target, int i, int sum, List<Integer> cur, List<List<Integer>> res) {
        if (sum == target) {
            res.add(new ArrayList<>(cur));
            return;
        }
        if (i >= nums.length || sum > target) return;
        cur.add(nums[i]);
        dfs(nums, target, i + 1, sum + nums[i], cur, res);
        cur.remove(cur.size() - 1);
        dfs(nums, target, i + 1, sum, cur, res);
    }

    public List<List<Integer>> sumOfSubsets(int[] nums, int target) {
        List<List<Integer>> res = new ArrayList<>();
        dfs(nums, target, 0, 0, new ArrayList<>(), res);
        return res;
    }
}
''',
      'javascript': r'''
function sumOfSubsets(nums, target) {
  const res = [];
  const cur = [];
  function dfs(i, sum) {
    if (sum === target) {
      res.push(cur.slice());
      return;
    }
    if (i >= nums.length || sum > target) return;
    cur.push(nums[i]);
    dfs(i + 1, sum + nums[i]);
    cur.pop();
    dfs(i + 1, sum);
  }
  dfs(0, 0);
  return res;
}
''',
      'go': r'''
package main

func sumOfSubsets(nums []int, target int) [][]int {
	res := [][]int{}
	cur := []int{}
	var dfs func(i, sum int)
	dfs = func(i, sum int) {
		if sum == target {
			cp := append([]int{}, cur...)
			res = append(res, cp)
			return
		}
		if i >= len(nums) || sum > target {
			return
		}
		cur = append(cur, nums[i])
		dfs(i+1, sum+nums[i])
		cur = cur[:len(cur)-1]
		dfs(i+1, sum)
	}
	dfs(0, 0)
	return res
}
''',
      'php': r'''
<?php
function sumOfSubsets($nums, $target) {
    $res = [];
    $cur = [];
    $dfs = function($i, $sum) use (&$dfs, &$res, &$cur, $nums, $target) {
        if ($sum == $target) {
            $res[] = $cur;
            return;
        }
        if ($i >= count($nums) || $sum > $target) {
            return;
        }
        $cur[] = $nums[$i];
        $dfs($i + 1, $sum + $nums[$i]);
        array_pop($cur);
        $dfs($i + 1, $sum);
    };
    $dfs(0, 0);
    return $res;
}
''',
      'typescript': r'''
function sumOfSubsets(nums: number[], target: number): number[][] {
  const res: number[][] = [];
  const cur: number[] = [];
  function dfs(i: number, sum: number): void {
    if (sum === target) {
      res.push(cur.slice());
      return;
    }
    if (i >= nums.length || sum > target) return;
    cur.push(nums[i]);
    dfs(i + 1, sum + nums[i]);
    cur.pop();
    dfs(i + 1, sum);
  }
  dfs(0, 0);
  return res;
}
''',
      'ruby': r'''
def sum_of_subsets(nums, target)
  res = []
  cur = []
  dfs = lambda do |i, sum|
    if sum == target
      res << cur.dup
      next
    end
    next if i >= nums.length || sum > target
    cur << nums[i]
    dfs.call(i + 1, sum + nums[i])
    cur.pop
    dfs.call(i + 1, sum)
  end
  dfs.call(0, 0)
  res
end
''',
      'rust': r'''
fn sum_of_subsets(nums: &[i32], target: i32) -> Vec<Vec<i32>> {
    fn dfs(nums: &[i32], target: i32, i: usize, sum: i32, cur: &mut Vec<i32>, res: &mut Vec<Vec<i32>>) {
        if sum == target {
            res.push(cur.clone());
            return;
        }
        if i >= nums.len() || sum > target {
            return;
        }
        cur.push(nums[i]);
        dfs(nums, target, i + 1, sum + nums[i], cur, res);
        cur.pop();
        dfs(nums, target, i + 1, sum, cur, res);
    }
    let mut res = Vec::new();
    let mut cur = Vec::new();
    dfs(nums, target, 0, 0, &mut cur, &mut res);
    res
}
''',
      'kotlin': r'''
fun sumOfSubsets(nums: IntArray, target: Int): List<List<Int>> {
    val res = mutableListOf<List<Int>>()
    val cur = mutableListOf<Int>()
    fun dfs(i: Int, sum: Int) {
        if (sum == target) {
            res.add(cur.toList())
            return
        }
        if (i >= nums.size || sum > target) return
        cur.add(nums[i])
        dfs(i + 1, sum + nums[i])
        cur.removeAt(cur.size - 1)
        dfs(i + 1, sum)
    }
    dfs(0, 0)
    return res
}
''',
      'swift': r'''
func sumOfSubsets(_ nums: [Int], _ target: Int) -> [[Int]] {
    var res: [[Int]] = []
    var cur: [Int] = []
    func dfs(_ i: Int, _ sum: Int) {
        if sum == target {
            res.append(cur)
            return
        }
        if i >= nums.count || sum > target { return }
        cur.append(nums[i])
        dfs(i + 1, sum + nums[i])
        cur.removeLast()
        dfs(i + 1, sum)
    }
    dfs(0, 0)
    return res
}
''',
    },
  ),
  CodeTemplate(
    id: 'activity-selection',
    title: '活动选择',
    english: 'Activity Selection',
    summary: '每次选择结束时间最早且不冲突的活动',
    category: DemoCategory.theory,
    demoId: 'activity-selection',
    codes: <String, String>{
      'cpp': r'''
#include <vector>
#include <algorithm>

struct Activity {
    int start;
    int end;
};

std::vector<Activity> activitySelection(std::vector<Activity> acts) {
    std::sort(acts.begin(), acts.end(), [](const Activity& a, const Activity& b) {
        return a.end < b.end;
    });
    std::vector<Activity> res;
    int lastEnd = -2147483647 - 1;
    for (const auto& a : acts) {
        if (a.start >= lastEnd) {
            res.push_back(a);
            lastEnd = a.end;
        }
    }
    return res;
}
''',
      'python': r'''
def activity_selection(acts):
    sorted_acts = sorted(acts, key=lambda a: a[1])
    res = []
    last_end = float('-inf')
    for start, end in sorted_acts:
        if start >= last_end:
            res.append((start, end))
            last_end = end
    return res
''',
      'java': r'''
import java.util.*;

class Activity {
    int start, end;
    Activity(int s, int e) { start = s; end = e; }
}

class Solution {
    List<Activity> activitySelection(List<Activity> acts) {
        List<Activity> sorted = new ArrayList<>(acts);
        sorted.sort(Comparator.comparingInt(a -> a.end));
        List<Activity> res = new ArrayList<>();
        int lastEnd = Integer.MIN_VALUE;
        for (Activity a : sorted) {
            if (a.start >= lastEnd) {
                res.add(a);
                lastEnd = a.end;
            }
        }
        return res;
    }
}
''',
      'javascript': r'''
function activitySelection(acts) {
  const sorted = [...acts].sort((a, b) => a.end - b.end);
  const res = [];
  let lastEnd = -Infinity;
  for (const a of sorted) {
    if (a.start >= lastEnd) {
      res.push(a);
      lastEnd = a.end;
    }
  }
  return res;
}
''',
      'go': r'''
package main

type Activity struct {
	Start int
	End   int
}

func activitySelection(acts []Activity) []Activity {
	sort.Slice(acts, func(i, j int) bool { return acts[i].End < acts[j].End })
	res := []Activity{}
	lastEnd := -1 << 31
	for _, a := range acts {
		if a.Start >= lastEnd {
			res = append(res, a)
			lastEnd = a.End
		}
	}
	return res
}
''',
      'php': r'''
<?php
function activitySelection(array $acts): array {
    usort($acts, function ($a, $b) { return $a['end'] <=> $b['end']; });
    $res = [];
    $lastEnd = PHP_INT_MIN;
    foreach ($acts as $a) {
        if ($a['start'] >= $lastEnd) {
            $res[] = $a;
            $lastEnd = $a['end'];
        }
    }
    return $res;
}
''',
      'typescript': r'''
interface Activity {
  start: number;
  end: number;
}

function activitySelection(acts: Activity[]): Activity[] {
  const sorted = [...acts].sort((a, b) => a.end - b.end);
  const res: Activity[] = [];
  let lastEnd = -Infinity;
  for (const a of sorted) {
    if (a.start >= lastEnd) {
      res.push(a);
      lastEnd = a.end;
    }
  }
  return res;
}
''',
      'ruby': r'''
def activity_selection(acts)
  sorted = acts.sort_by { |a| a[:end] }
  res = []
  last_end = -Float::INFINITY
  sorted.each do |a|
    if a[:start] >= last_end
      res << a
      last_end = a[:end]
    end
  end
  res
end
''',
      'rust': r'''
#[derive(Clone, Copy)]
struct Activity {
    start: i32,
    end: i32,
}

fn activity_selection(acts: &[Activity]) -> Vec<Activity> {
    let mut sorted = acts.to_vec();
    sorted.sort_by_key(|a| a.end);
    let mut res = Vec::new();
    let mut last_end = i32::MIN;
    for a in sorted {
        if a.start >= last_end {
            res.push(a);
            last_end = a.end;
        }
    }
    res
}
''',
      'kotlin': r'''
data class Activity(val start: Int, val end: Int)

fun activitySelection(acts: List<Activity>): List<Activity> {
    val sorted = acts.sortedBy { it.end }
    val res = mutableListOf<Activity>()
    var lastEnd = Int.MIN_VALUE
    for (a in sorted) {
        if (a.start >= lastEnd) {
            res.add(a)
            lastEnd = a.end
        }
    }
    return res
}
''',
      'swift': r'''
struct Activity {
    let start: Int
    let end: Int
}

func activitySelection(_ acts: [Activity]) -> [Activity] {
    let sorted = acts.sorted { $0.end < $1.end }
    var res: [Activity] = []
    var lastEnd = Int.min
    for a in sorted {
        if a.start >= lastEnd {
            res.append(a)
            lastEnd = a.end
        }
    }
    return res
}
''',
    },
  ),
  CodeTemplate(
    id: 'fractional-knapsack',
    title: '分数背包',
    english: 'Fractional Knapsack',
    summary: '按单位重量价值从高到低装入物品，可装入部分物品',
    category: DemoCategory.theory,
    demoId: 'fractional-knapsack',
    codes: <String, String>{
      'cpp': r'''
#include <vector>
#include <algorithm>

struct Item {
    double weight;
    double value;
};

double fractionalKnapsack(std::vector<Item> items, double capacity) {
    std::sort(items.begin(), items.end(), [](const Item& a, const Item& b) {
        return a.value / a.weight > b.value / b.weight;
    });
    double total = 0.0;
    for (const auto& it : items) {
        if (capacity <= 0) break;
        if (it.weight <= capacity) {
            total += it.value;
            capacity -= it.weight;
        } else {
            total += it.value * capacity / it.weight;
            capacity = 0;
        }
    }
    return total;
}
''',
      'python': r'''
def fractional_knapsack(items, capacity):
    items = sorted(items, key=lambda it: it[1] / it[0], reverse=True)
    total = 0.0
    for weight, value in items:
        if capacity <= 0:
            break
        if weight <= capacity:
            total += value
            capacity -= weight
        else:
            total += value * capacity / weight
            capacity = 0
    return total
''',
      'java': r'''
import java.util.*;

class Item {
    double weight;
    double value;
    Item(double weight, double value) {
        this.weight = weight;
        this.value = value;
    }
}

class FractionalKnapsack {
    static double solve(List<Item> items, double capacity) {
        items.sort((a, b) -> Double.compare(b.value / b.weight, a.value / a.weight));
        double total = 0.0;
        for (Item it : items) {
            if (capacity <= 0) break;
            if (it.weight <= capacity) {
                total += it.value;
                capacity -= it.weight;
            } else {
                total += it.value * capacity / it.weight;
                capacity = 0;
            }
        }
        return total;
    }
}
''',
      'javascript': r'''
function fractionalKnapsack(items, capacity) {
  const sorted = [...items].sort((a, b) => b.value / b.weight - a.value / a.weight);
  let total = 0;
  for (const it of sorted) {
    if (capacity <= 0) break;
    if (it.weight <= capacity) {
      total += it.value;
      capacity -= it.weight;
    } else {
      total += it.value * capacity / it.weight;
      capacity = 0;
    }
  }
  return total;
}
''',
      'go': r'''
package main

import "sort"

type Item struct {
	Weight float64
	Value  float64
}

func fractionalKnapsack(items []Item, capacity float64) float64 {
	sort.Slice(items, func(i, j int) bool {
		return items[i].Value/items[i].Weight > items[j].Value/items[j].Weight
	})
	total := 0.0
	for _, it := range items {
		if capacity <= 0 {
			break
		}
		if it.Weight <= capacity {
			total += it.Value
			capacity -= it.Weight
		} else {
			total += it.Value * capacity / it.Weight
			capacity = 0
		}
	}
	return total
}
''',
      'php': r'''
<?php
function fractionalKnapsack($items, $capacity) {
    usort($items, function ($a, $b) {
        return ($b['value'] / $b['weight']) <=> ($a['value'] / $a['weight']);
    });
    $total = 0.0;
    foreach ($items as $it) {
        if ($capacity <= 0) break;
        if ($it['weight'] <= $capacity) {
            $total += $it['value'];
            $capacity -= $it['weight'];
        } else {
            $total += $it['value'] * $capacity / $it['weight'];
            $capacity = 0;
        }
    }
    return $total;
}
''',
      'typescript': r'''
interface Item {
  weight: number;
  value: number;
}

function fractionalKnapsack(items: Item[], capacity: number): number {
  const sorted = [...items].sort((a, b) => b.value / b.weight - a.value / a.weight);
  let total = 0;
  for (const it of sorted) {
    if (capacity <= 0) break;
    if (it.weight <= capacity) {
      total += it.value;
      capacity -= it.weight;
    } else {
      total += it.value * capacity / it.weight;
      capacity = 0;
    }
  }
  return total;
}
''',
      'ruby': r'''
def fractional_knapsack(items, capacity)
  sorted = items.sort_by { |it| -(it[:value] / it[:weight]) }
  total = 0.0
  sorted.each do |it|
    break if capacity <= 0
    if it[:weight] <= capacity
      total += it[:value]
      capacity -= it[:weight]
    else
      total += it[:value] * capacity / it[:weight]
      capacity = 0
    end
  end
  total
end
''',
      'rust': r'''
struct Item {
    weight: f64,
    value: f64,
}

fn fractional_knapsack(mut items: Vec<Item>, mut capacity: f64) -> f64 {
    items.sort_by(|a, b| {
        (b.value / b.weight)
            .partial_cmp(&(a.value / a.weight))
            .unwrap()
    });
    let mut total = 0.0;
    for it in items {
        if capacity <= 0.0 {
            break;
        }
        if it.weight <= capacity {
            total += it.value;
            capacity -= it.weight;
        } else {
            total += it.value * capacity / it.weight;
            capacity = 0.0;
        }
    }
    total
}
''',
      'kotlin': r'''
data class Item(val weight: Double, val value: Double)

fun fractionalKnapsack(items: List<Item>, capacity: Double): Double {
    val sorted = items.sortedByDescending { it.value / it.weight }
    var cap = capacity
    var total = 0.0
    for (it in sorted) {
        if (cap <= 0.0) break
        if (it.weight <= cap) {
            total += it.value
            cap -= it.weight
        } else {
            total += it.value * cap / it.weight
            cap = 0.0
        }
    }
    return total
}
''',
      'swift': r'''
struct Item {
    let weight: Double
    let value: Double
}

func fractionalKnapsack(_ items: [Item], _ capacity: Double) -> Double {
    let sorted = items.sorted { $0.value / $0.weight > $1.value / $1.weight }
    var cap = capacity
    var total = 0.0
    for it in sorted {
        if cap <= 0 { break }
        if it.weight <= cap {
            total += it.value
            cap -= it.weight
        } else {
            total += it.value * cap / it.weight
            cap = 0
        }
    }
    return total
}
''',
    },
  ),
  CodeTemplate(
    id: 'job-sequencing',
    title: '带截止时间的作业调度',
    english: 'Job Sequencing with Deadline',
    summary: '按利润从高到低安排作业，尽量填入最晚空闲时间槽',
    category: DemoCategory.theory,
    demoId: 'job-sequencing',
    codes: <String, String>{
      'cpp': r'''
#include <vector>
#include <algorithm>

struct Job {
    int id, deadline, profit;
};

std::pair<int, std::vector<int>> jobSequencing(std::vector<Job> jobs) {
    std::sort(jobs.begin(), jobs.end(), [](const Job& a, const Job& b) {
        return a.profit > b.profit;
    });
    int maxD = 0;
    for (const auto& j : jobs) maxD = std::max(maxD, j.deadline);
    std::vector<int> slots(maxD + 1, -1);
    int total = 0;
    std::vector<int> chosen;
    for (const auto& j : jobs) {
        for (int t = j.deadline; t >= 1; --t) {
            if (slots[t] == -1) {
                slots[t] = j.id;
                total += j.profit;
                chosen.push_back(j.id);
                break;
            }
        }
    }
    return {total, chosen};
}
''',
      'python': r'''
def job_sequencing(jobs):
    ordered = sorted(jobs, key=lambda j: -j['profit'])
    max_d = max((j['deadline'] for j in ordered), default=0)
    slots = [-1] * (max_d + 1)
    total = 0
    chosen = []
    for j in ordered:
        for t in range(j['deadline'], 0, -1):
            if slots[t] == -1:
                slots[t] = j['id']
                total += j['profit']
                chosen.append(j['id'])
                break
    return total, chosen
''',
      'java': r'''
import java.util.*;

class Job {
    int id, deadline, profit;
    Job(int id, int deadline, int profit) {
        this.id = id; this.deadline = deadline; this.profit = profit;
    }
}

class JobScheduler {
    static int[] jobSequencing(List<Job> jobs) {
        jobs.sort((a, b) -> b.profit - a.profit);
        int maxD = 0;
        for (Job j : jobs) maxD = Math.max(maxD, j.deadline);
        int[] slots = new int[maxD + 1];
        Arrays.fill(slots, -1);
        int total = 0;
        List<Integer> chosen = new ArrayList<>();
        for (Job j : jobs) {
            for (int t = j.deadline; t >= 1; t--) {
                if (slots[t] == -1) {
                    slots[t] = j.id;
                    total += j.profit;
                    chosen.add(j.id);
                    break;
                }
            }
        }
        int[] res = new int[chosen.size() + 1];
        res[0] = total;
        for (int i = 0; i < chosen.size(); i++) res[i + 1] = chosen.get(i);
        return res;
    }
}
''',
      'javascript': r'''
function jobSequencing(jobs) {
  const sorted = [...jobs].sort((a, b) => b.profit - a.profit);
  const maxD = sorted.reduce((m, j) => Math.max(m, j.deadline), 0);
  const slots = new Array(maxD + 1).fill(-1);
  let total = 0;
  const chosen = [];
  for (const j of sorted) {
    for (let t = j.deadline; t >= 1; t--) {
      if (slots[t] === -1) {
        slots[t] = j.id;
        total += j.profit;
        chosen.push(j.id);
        break;
      }
    }
  }
  return { total, chosen };
}
''',
      'go': r'''
package main

import "sort"

type Job struct {
	id, deadline, profit int
}

func jobSequencing(jobs []Job) (int, []int) {
	sort.Slice(jobs, func(i, j int) bool { return jobs[i].profit > jobs[j].profit })
	maxD := 0
	for _, j := range jobs {
		if j.deadline > maxD {
			maxD = j.deadline
		}
	}
	slots := make([]int, maxD+1)
	for i := range slots {
		slots[i] = -1
	}
	total := 0
	chosen := []int{}
	for _, j := range jobs {
		for t := j.deadline; t >= 1; t-- {
			if slots[t] == -1 {
				slots[t] = j.id
				total += j.profit
				chosen = append(chosen, j.id)
				break
			}
		}
	}
	return total, chosen
}
''',
      'php': r'''
<?php
function jobSequencing($jobs) {
    usort($jobs, function($a, $b) { return $b['profit'] - $a['profit']; });
    $maxD = 0;
    foreach ($jobs as $j) {
        if ($j['deadline'] > $maxD) $maxD = $j['deadline'];
    }
    $slots = array_fill(0, $maxD + 1, -1);
    $total = 0;
    $chosen = [];
    foreach ($jobs as $j) {
        for ($t = $j['deadline']; $t >= 1; $t--) {
            if ($slots[$t] === -1) {
                $slots[$t] = $j['id'];
                $total += $j['profit'];
                $chosen[] = $j['id'];
                break;
            }
        }
    }
    return [$total, $chosen];
}
''',
      'typescript': r'''
interface Job {
  id: number;
  deadline: number;
  profit: number;
}

function jobSequencing(jobs: Job[]): { total: number; chosen: number[] } {
  const sorted = [...jobs].sort((a, b) => b.profit - a.profit);
  const maxD = sorted.reduce((m, j) => Math.max(m, j.deadline), 0);
  const slots: number[] = new Array(maxD + 1).fill(-1);
  let total = 0;
  const chosen: number[] = [];
  for (const j of sorted) {
    for (let t = j.deadline; t >= 1; t--) {
      if (slots[t] === -1) {
        slots[t] = j.id;
        total += j.profit;
        chosen.push(j.id);
        break;
      }
    }
  }
  return { total, chosen };
}
''',
      'ruby': r'''
def job_sequencing(jobs)
  sorted = jobs.sort_by { |j| -j[:profit] }
  max_d = sorted.map { |j| j[:deadline] }.max || 0
  slots = Array.new(max_d + 1, -1)
  total = 0
  chosen = []
  sorted.each do |j|
    t = j[:deadline]
    while t >= 1
      if slots[t] == -1
        slots[t] = j[:id]
        total += j[:profit]
        chosen << j[:id]
        break
      end
      t -= 1
    end
  end
  [total, chosen]
end
''',
      'rust': r'''
#[derive(Clone, Copy)]
struct Job {
    id: usize,
    deadline: usize,
    profit: i32,
}

fn job_sequencing(mut jobs: Vec<Job>) -> (i32, Vec<usize>) {
    jobs.sort_by(|a, b| b.profit.cmp(&a.profit));
    let max_d = jobs.iter().map(|j| j.deadline).max().unwrap_or(0);
    let mut slots = vec![-1i32; max_d + 1];
    let mut total = 0;
    let mut chosen = Vec::new();
    for j in jobs {
        for t in (1..=j.deadline).rev() {
            if slots[t] == -1 {
                slots[t] = j.id as i32;
                total += j.profit;
                chosen.push(j.id);
                break;
            }
        }
    }
    (total, chosen)
}
''',
      'kotlin': r'''
data class Job(val id: Int, val deadline: Int, val profit: Int)

fun jobSequencing(jobs: List<Job>): Pair<Int, List<Int>> {
    val sorted = jobs.sortedByDescending { it.profit }
    val maxD = sorted.maxOfOrNull { it.deadline } ?: 0
    val slots = IntArray(maxD + 1) { -1 }
    var total = 0
    val chosen = mutableListOf<Int>()
    for (j in sorted) {
        for (t in j.deadline downTo 1) {
            if (slots[t] == -1) {
                slots[t] = j.id
                total += j.profit
                chosen.add(j.id)
                break
            }
        }
    }
    return Pair(total, chosen)
}
''',
      'swift': r'''
struct Job {
    let id: Int
    let deadline: Int
    let profit: Int
}

func jobSequencing(_ jobs: [Job]) -> (Int, [Int]) {
    let sorted = jobs.sorted { $0.profit > $1.profit }
    let maxD = sorted.map { $0.deadline }.max() ?? 0
    var slots = Array(repeating: -1, count: maxD + 1)
    var total = 0
    var chosen: [Int] = []
    for j in sorted {
        var t = j.deadline
        while t >= 1 {
            if slots[t] == -1 {
                slots[t] = j.id
                total += j.profit
                chosen.append(j.id)
                break
            }
            t -= 1
        }
    }
    return (total, chosen)
}
''',
    },
  ),
  CodeTemplate(
    id: 'optimal-merge-pattern',
    title: '最优合并模式',
    english: 'Optimal Merge Pattern',
    summary: '每次合并当前最小的两个文件，使总合并代价最小',
    category: DemoCategory.theory,
    demoId: 'optimal-merge-pattern',
    codes: <String, String>{
      'cpp': r'''
#include <queue>
#include <vector>

int optimalMerge(const std::vector<int>& files) {
    std::priority_queue<int, std::vector<int>, std::greater<int>> pq;
    for (int f : files) pq.push(f);
    int cost = 0;
    while (pq.size() > 1) {
        int a = pq.top(); pq.pop();
        int b = pq.top(); pq.pop();
        cost += a + b;
        pq.push(a + b);
    }
    return cost;
}
''',
      'python': r'''
import heapq

def optimal_merge(files):
    heap = list(files)
    heapq.heapify(heap)
    cost = 0
    while len(heap) > 1:
        a = heapq.heappop(heap)
        b = heapq.heappop(heap)
        cost += a + b
        heapq.heappush(heap, a + b)
    return cost
''',
      'java': r'''
import java.util.PriorityQueue;

public class OptimalMerge {
    public static int optimalMerge(int[] files) {
        PriorityQueue<Integer> pq = new PriorityQueue<>();
        for (int f : files) pq.add(f);
        int cost = 0;
        while (pq.size() > 1) {
            int a = pq.poll();
            int b = pq.poll();
            cost += a + b;
            pq.add(a + b);
        }
        return cost;
    }
}
''',
      'javascript': r'''
function optimalMerge(files) {
  const heap = [...files];
  const push = (x) => {
    heap.push(x);
    let i = heap.length - 1;
    while (i > 0) {
      const p = (i - 1) >> 1;
      if (heap[p] <= heap[i]) break;
      [heap[p], heap[i]] = [heap[i], heap[p]];
      i = p;
    }
  };
  const pop = () => {
    const top = heap[0];
    const last = heap.pop();
    if (heap.length > 0) {
      heap[0] = last;
      let i = 0;
      while (true) {
        let l = 2 * i + 1, r = l + 1, m = i;
        if (l < heap.length && heap[l] < heap[m]) m = l;
        if (r < heap.length && heap[r] < heap[m]) m = r;
        if (m === i) break;
        [heap[m], heap[i]] = [heap[i], heap[m]];
        i = m;
      }
    }
    return top;
  };
  for (let i = (heap.length >> 1) - 1; i >= 0; i--) {
    let j = i;
    while (true) {
      let l = 2 * j + 1, r = l + 1, m = j;
      if (l < heap.length && heap[l] < heap[m]) m = l;
      if (r < heap.length && heap[r] < heap[m]) m = r;
      if (m === j) break;
      [heap[m], heap[j]] = [heap[j], heap[m]];
      j = m;
    }
  }
  let cost = 0;
  while (heap.length > 1) {
    const a = pop(), b = pop();
    cost += a + b;
    push(a + b);
  }
  return cost;
}
''',
      'go': r'''
package main

import "container/heap"

type minHeap []int

func (h minHeap) Len() int           { return len(h) }
func (h minHeap) Less(i, j int) bool { return h[i] < h[j] }
func (h minHeap) Swap(i, j int)      { h[i], h[j] = h[j], h[i] }
func (h *minHeap) Push(x any)        { *h = append(*h, x.(int)) }
func (h *minHeap) Pop() any {
	old := *h
	n := len(old)
	x := old[n-1]
	*h = old[:n-1]
	return x
}

func optimalMerge(files []int) int {
	h := &minHeap{}
	heap.Init(h)
	for _, f := range files {
		heap.Push(h, f)
	}
	cost := 0
	for h.Len() > 1 {
		a := heap.Pop(h).(int)
		b := heap.Pop(h).(int)
		cost += a + b
		heap.Push(h, a+b)
	}
	return cost
}
''',
      'php': r'''
<?php
function optimalMerge(array $files): int {
    $heap = new SplMinHeap();
    foreach ($files as $f) {
        $heap->insert($f);
    }
    $cost = 0;
    while ($heap->count() > 1) {
        $a = $heap->extract();
        $b = $heap->extract();
        $cost += $a + $b;
        $heap->insert($a + $b);
    }
    return $cost;
}
''',
      'typescript': r'''
function optimalMerge(files: number[]): number {
  const heap: number[] = [...files];
  const siftDown = (i: number): void => {
    while (true) {
      let l = 2 * i + 1, r = l + 1, m = i;
      if (l < heap.length && heap[l] < heap[m]) m = l;
      if (r < heap.length && heap[r] < heap[m]) m = r;
      if (m === i) break;
      [heap[m], heap[i]] = [heap[i], heap[m]];
      i = m;
    }
  };
  const push = (x: number): void => {
    heap.push(x);
    let i = heap.length - 1;
    while (i > 0) {
      const p = (i - 1) >> 1;
      if (heap[p] <= heap[i]) break;
      [heap[p], heap[i]] = [heap[i], heap[p]];
      i = p;
    }
  };
  const pop = (): number => {
    const top = heap[0];
    const last = heap.pop() as number;
    if (heap.length > 0) {
      heap[0] = last;
      siftDown(0);
    }
    return top;
  };
  for (let i = (heap.length >> 1) - 1; i >= 0; i--) siftDown(i);
  let cost = 0;
  while (heap.length > 1) {
    const a = pop(), b = pop();
    cost += a + b;
    push(a + b);
  }
  return cost;
}
''',
      'ruby': r'''
def optimal_merge(files)
  heap = files.dup
  heap.sort!
  cost = 0
  while heap.size > 1
    a = heap.shift
    b = heap.shift
    cost += a + b
    heap << (a + b)
    heap.sort!
  end
  cost
end
''',
      'rust': r'''
use std::collections::BinaryHeap;
use std::cmp::Reverse;

fn optimal_merge(files: &[i64]) -> i64 {
    let mut heap: BinaryHeap<Reverse<i64>> = files.iter().map(|&f| Reverse(f)).collect();
    let mut cost = 0i64;
    while heap.len() > 1 {
        let Reverse(a) = heap.pop().unwrap();
        let Reverse(b) = heap.pop().unwrap();
        cost += a + b;
        heap.push(Reverse(a + b));
    }
    cost
}
''',
      'kotlin': r'''
import java.util.PriorityQueue

fun optimalMerge(files: IntArray): Int {
    val heap = PriorityQueue<Int>()
    for (f in files) heap.add(f)
    var cost = 0
    while (heap.size > 1) {
        val a = heap.poll()
        val b = heap.poll()
        cost += a + b
        heap.add(a + b)
    }
    return cost
}
''',
      'swift': r'''
func optimalMerge(_ files: [Int]) -> Int {
    var heap = files.sorted()
    var cost = 0
    while heap.count > 1 {
        let a = heap.removeFirst()
        let b = heap.removeFirst()
        cost += a + b
        let merged = a + b
        var lo = 0, hi = heap.count
        while lo < hi {
            let mid = (lo + hi) / 2
            if heap[mid] < merged { lo = mid + 1 } else { hi = mid }
        }
        heap.insert(merged, at: lo)
    }
    return cost
}
''',
    },
  ),
  CodeTemplate(
    id: 'closest-pair',
    title: '最近点对',
    english: 'Closest Pair of Points',
    summary: '按 x 分治，合并时只检查中线附近的条带',
    category: DemoCategory.theory,
    demoId: 'closest-pair',
    codes: <String, String>{
      'cpp': r'''
#include <vector>
#include <algorithm>
#include <cmath>
#include <limits>

struct Point { double x, y; };

double dist(const Point& a, const Point& b) {
    double dx = a.x - b.x, dy = a.y - b.y;
    return std::sqrt(dx * dx + dy * dy);
}

double solve(const std::vector<Point>& pts) {
    int n = pts.size();
    if (n <= 3) {
        double best = std::numeric_limits<double>::infinity();
        for (int i = 0; i < n; i++)
            for (int j = i + 1; j < n; j++)
                best = std::min(best, dist(pts[i], pts[j]));
        return best;
    }
    int mid = n / 2;
    double midX = pts[mid].x;
    double d = std::min(solve(std::vector<Point>(pts.begin(), pts.begin() + mid)),
                        solve(std::vector<Point>(pts.begin() + mid, pts.end())));
    std::vector<Point> strip;
    for (const auto& p : pts) if (std::abs(p.x - midX) < d) strip.push_back(p);
    std::sort(strip.begin(), strip.end(), [](const Point& a, const Point& b) { return a.y < b.y; });
    for (int i = 0; i < (int)strip.size(); i++)
        for (int j = i + 1; j < (int)strip.size() && strip[j].y - strip[i].y < d; j++)
            d = std::min(d, dist(strip[i], strip[j]));
    return d;
}

double closestPair(std::vector<Point> pts) {
    if (pts.size() < 2) return std::numeric_limits<double>::infinity();
    std::sort(pts.begin(), pts.end(), [](const Point& a, const Point& b) { return a.x < b.x; });
    return solve(pts);
}
''',
      'python': r'''
import math

def dist(a, b):
    return math.hypot(a[0] - b[0], a[1] - b[1])

def closest_pair(pts):
    if len(pts) < 2:
        return float('inf')
    return solve(sorted(pts, key=lambda p: p[0]))

def solve(pts):
    n = len(pts)
    if n <= 3:
        best = float('inf')
        for i in range(n):
            for j in range(i + 1, n):
                best = min(best, dist(pts[i], pts[j]))
        return best
    mid = n // 2
    mid_x = pts[mid][0]
    d = min(solve(pts[:mid]), solve(pts[mid:]))
    strip = sorted((p for p in pts if abs(p[0] - mid_x) < d), key=lambda p: p[1])
    for i in range(len(strip)):
        j = i + 1
        while j < len(strip) and strip[j][1] - strip[i][1] < d:
            d = min(d, dist(strip[i], strip[j]))
            j += 1
    return d
''',
      'java': r'''
import java.util.*;

public class ClosestPair {
    static class Point { double x, y; Point(double x, double y) { this.x = x; this.y = y; } }

    static double dist(Point a, Point b) {
        double dx = a.x - b.x, dy = a.y - b.y;
        return Math.sqrt(dx * dx + dy * dy);
    }

    static double closestPair(List<Point> pts) {
        if (pts.size() < 2) return Double.POSITIVE_INFINITY;
        List<Point> sorted = new ArrayList<>(pts);
        sorted.sort(Comparator.comparingDouble(p -> p.x));
        return solve(sorted);
    }

    static double solve(List<Point> pts) {
        int n = pts.size();
        if (n <= 3) {
            double best = Double.POSITIVE_INFINITY;
            for (int i = 0; i < n; i++)
                for (int j = i + 1; j < n; j++)
                    best = Math.min(best, dist(pts.get(i), pts.get(j)));
            return best;
        }
        int mid = n / 2;
        double midX = pts.get(mid).x;
        double d = Math.min(solve(pts.subList(0, mid)), solve(pts.subList(mid, n)));
        List<Point> strip = new ArrayList<>();
        for (Point p : pts) if (Math.abs(p.x - midX) < d) strip.add(p);
        strip.sort(Comparator.comparingDouble(p -> p.y));
        for (int i = 0; i < strip.size(); i++)
            for (int j = i + 1; j < strip.size() && strip.get(j).y - strip.get(i).y < d; j++)
                d = Math.min(d, dist(strip.get(i), strip.get(j)));
        return d;
    }
}
''',
      'javascript': r'''
function dist(a, b) {
  const dx = a[0] - b[0], dy = a[1] - b[1];
  return Math.sqrt(dx * dx + dy * dy);
}

function closestPair(pts) {
  if (pts.length < 2) return Infinity;
  const sorted = pts.slice().sort((a, b) => a[0] - b[0]);
  return solve(sorted);
}

function solve(pts) {
  const n = pts.length;
  if (n <= 3) {
    let best = Infinity;
    for (let i = 0; i < n; i++)
      for (let j = i + 1; j < n; j++)
        best = Math.min(best, dist(pts[i], pts[j]));
    return best;
  }
  const mid = Math.floor(n / 2);
  const midX = pts[mid][0];
  let d = Math.min(solve(pts.slice(0, mid)), solve(pts.slice(mid)));
  const strip = pts.filter(p => Math.abs(p[0] - midX) < d);
  strip.sort((a, b) => a[1] - b[1]);
  for (let i = 0; i < strip.length; i++)
    for (let j = i + 1; j < strip.length && strip[j][1] - strip[i][1] < d; j++)
      d = Math.min(d, dist(strip[i], strip[j]));
  return d;
}
''',
      'go': r'''
package main

import (
	"math"
	"sort"
)

type Point struct{ X, Y float64 }

func dist(a, b Point) float64 {
	dx, dy := a.X-b.X, a.Y-b.Y
	return math.Sqrt(dx*dx + dy*dy)
}

func closestPair(pts []Point) float64 {
	if len(pts) < 2 {
		return math.Inf(1)
	}
	sort.Slice(pts, func(i, j int) bool { return pts[i].X < pts[j].X })
	return solve(pts)
}

func solve(pts []Point) float64 {
	n := len(pts)
	if n <= 3 {
		best := math.Inf(1)
		for i := 0; i < n; i++ {
			for j := i + 1; j < n; j++ {
				if d := dist(pts[i], pts[j]); d < best {
					best = d
				}
			}
		}
		return best
	}
	mid := n / 2
	midX := pts[mid].X
	d := math.Min(solve(pts[:mid]), solve(pts[mid:]))
	strip := make([]Point, 0)
	for _, p := range pts {
		if math.Abs(p.X-midX) < d {
			strip = append(strip, p)
		}
	}
	sort.Slice(strip, func(i, j int) bool { return strip[i].Y < strip[j].Y })
	for i := 0; i < len(strip); i++ {
		for j := i + 1; j < len(strip) && strip[j].Y-strip[i].Y < d; j++ {
			if dd := dist(strip[i], strip[j]); dd < d {
				d = dd
			}
		}
	}
	return d
}
''',
      'php': r'''
<?php
function dist($a, $b) {
    $dx = $a[0] - $b[0];
    $dy = $a[1] - $b[1];
    return sqrt($dx * $dx + $dy * $dy);
}

function closestPair($pts) {
    if (count($pts) < 2) return INF;
    usort($pts, function ($a, $b) { return $a[0] <=> $b[0]; });
    return solve($pts);
}

function solve($pts) {
    $n = count($pts);
    if ($n <= 3) {
        $best = INF;
        for ($i = 0; $i < $n; $i++) {
            for ($j = $i + 1; $j < $n; $j++) {
                $d = dist($pts[$i], $pts[$j]);
                if ($d < $best) $best = $d;
            }
        }
        return $best;
    }
    $mid = intdiv($n, 2);
    $midX = $pts[$mid][0];
    $d = min(solve(array_slice($pts, 0, $mid)), solve(array_slice($pts, $mid)));
    $strip = [];
    foreach ($pts as $p) {
        if (abs($p[0] - $midX) < $d) $strip[] = $p;
    }
    usort($strip, function ($a, $b) { return $a[1] <=> $b[1]; });
    for ($i = 0; $i < count($strip); $i++) {
        for ($j = $i + 1; $j < count($strip) && $strip[$j][1] - $strip[$i][1] < $d; $j++) {
            $dd = dist($strip[$i], $strip[$j]);
            if ($dd < $d) $d = $dd;
        }
    }
    return $d;
}
''',
      'typescript': r'''
type Pt = [number, number];

function dist(a: Pt, b: Pt): number {
  const dx = a[0] - b[0], dy = a[1] - b[1];
  return Math.sqrt(dx * dx + dy * dy);
}

function closestPair(pts: Pt[]): number {
  if (pts.length < 2) return Infinity;
  const sorted = pts.slice().sort((a, b) => a[0] - b[0]);
  return solve(sorted);
}

function solve(pts: Pt[]): number {
  const n = pts.length;
  if (n <= 3) {
    let best = Infinity;
    for (let i = 0; i < n; i++)
      for (let j = i + 1; j < n; j++)
        best = Math.min(best, dist(pts[i], pts[j]));
    return best;
  }
  const mid = Math.floor(n / 2);
  const midX = pts[mid][0];
  let d = Math.min(solve(pts.slice(0, mid)), solve(pts.slice(mid)));
  const strip = pts.filter(p => Math.abs(p[0] - midX) < d);
  strip.sort((a, b) => a[1] - b[1]);
  for (let i = 0; i < strip.length; i++)
    for (let j = i + 1; j < strip.length && strip[j][1] - strip[i][1] < d; j++)
      d = Math.min(d, dist(strip[i], strip[j]));
  return d;
}
''',
      'ruby': r'''
def dist(a, b)
  dx = a[0] - b[0]
  dy = a[1] - b[1]
  Math.sqrt(dx * dx + dy * dy)
end

def closest_pair(pts)
  return Float::INFINITY if pts.size < 2
  solve(pts.sort_by { |p| p[0] })
end

def solve(pts)
  n = pts.size
  if n <= 3
    best = Float::INFINITY
    (0...n).each do |i|
      ((i + 1)...n).each do |j|
        d = dist(pts[i], pts[j])
        best = d if d < best
      end
    end
    return best
  end
  mid = n / 2
  mid_x = pts[mid][0]
  d = [solve(pts[0...mid]), solve(pts[mid..])].min
  strip = pts.select { |p| (p[0] - mid_x).abs < d }.sort_by { |p| p[1] }
  strip.each_with_index do |p, i|
    j = i + 1
    while j < strip.size && strip[j][1] - p[1] < d
      dd = dist(p, strip[j])
      d = dd if dd < d
      j += 1
    end
  end
  d
end
''',
      'rust': r'''
fn dist(a: (f64, f64), b: (f64, f64)) -> f64 {
    let dx = a.0 - b.0;
    let dy = a.1 - b.1;
    (dx * dx + dy * dy).sqrt()
}

fn closest_pair(pts: &mut Vec<(f64, f64)>) -> f64 {
    if pts.len() < 2 {
        return f64::INFINITY;
    }
    pts.sort_by(|a, b| a.0.partial_cmp(&b.0).unwrap());
    solve(pts)
}

fn solve(pts: &[(f64, f64)]) -> f64 {
    let n = pts.len();
    if n <= 3 {
        let mut best = f64::INFINITY;
        for i in 0..n {
            for j in (i + 1)..n {
                best = best.min(dist(pts[i], pts[j]));
            }
        }
        return best;
    }
    let mid = n / 2;
    let mid_x = pts[mid].0;
    let mut d = solve(&pts[..mid]).min(solve(&pts[mid..]));
    let mut strip: Vec<(f64, f64)> = pts.iter().cloned().filter(|p| (p.0 - mid_x).abs() < d).collect();
    strip.sort_by(|a, b| a.1.partial_cmp(&b.1).unwrap());
    for i in 0..strip.len() {
        let mut j = i + 1;
        while j < strip.len() && strip[j].1 - strip[i].1 < d {
            d = d.min(dist(strip[i], strip[j]));
            j += 1;
        }
    }
    d
}
''',
      'kotlin': r'''
import kotlin.math.abs
import kotlin.math.min
import kotlin.math.sqrt

data class Pt(val x: Double, val y: Double)

fun dist(a: Pt, b: Pt): Double {
    val dx = a.x - b.x
    val dy = a.y - b.y
    return sqrt(dx * dx + dy * dy)
}

fun closestPair(pts: List<Pt>): Double {
    if (pts.size < 2) return Double.POSITIVE_INFINITY
    return solve(pts.sortedBy { it.x })
}

fun solve(pts: List<Pt>): Double {
    val n = pts.size
    if (n <= 3) {
        var best = Double.POSITIVE_INFINITY
        for (i in 0 until n) for (j in i + 1 until n) best = min(best, dist(pts[i], pts[j]))
        return best
    }
    val mid = n / 2
    val midX = pts[mid].x
    var d = min(solve(pts.subList(0, mid)), solve(pts.subList(mid, n)))
    val strip = pts.filter { abs(it.x - midX) < d }.sortedBy { it.y }
    for (i in strip.indices) {
        var j = i + 1
        while (j < strip.size && strip[j].y - strip[i].y < d) {
            d = min(d, dist(strip[i], strip[j]))
            j++
        }
    }
    return d
}
''',
      'swift': r'''
import Foundation

struct Pt { let x: Double; let y: Double }

func dist(_ a: Pt, _ b: Pt) -> Double {
    let dx = a.x - b.x, dy = a.y - b.y
    return (dx * dx + dy * dy).squareRoot()
}

func closestPair(_ pts: [Pt]) -> Double {
    if pts.count < 2 { return .infinity }
    return solve(pts.sorted { $0.x < $1.x })
}

func solve(_ pts: [Pt]) -> Double {
    let n = pts.count
    if n <= 3 {
        var best = Double.infinity
        for i in 0..<n {
            for j in (i + 1)..<n { best = min(best, dist(pts[i], pts[j])) }
        }
        return best
    }
    let mid = n / 2
    let midX = pts[mid].x
    var d = min(solve(Array(pts[0..<mid])), solve(Array(pts[mid..<n])))
    let strip = pts.filter { abs($0.x - midX) < d }.sorted { $0.y < $1.y }
    for i in 0..<strip.count {
        var j = i + 1
        while j < strip.count && strip[j].y - strip[i].y < d {
            d = min(d, dist(strip[i], strip[j]))
            j += 1
        }
    }
    return d
}
''',
    },
  ),
  CodeTemplate(
    id: 'strassen-multiplication',
    title: 'Strassen 矩阵乘法',
    english: 'Strassen Matrix Multiplication',
    summary: '用 7 次子矩阵乘法代替普通分块的 8 次',
    category: DemoCategory.theory,
    demoId: 'strassen-multiplication',
    codes: <String, String>{
      'cpp': r'''
vector<vector<int>> add(const vector<vector<int>>& A,const vector<vector<int>>& B,int s){vector<vector<int>> C(s,vector<int>(s));for(int i=0;i<s;i++)for(int j=0;j<s;j++)C[i][j]=A[i][j]+B[i][j];return C;}
vector<vector<int>> sub(const vector<vector<int>>& A,const vector<vector<int>>& B,int s){vector<vector<int>> C(s,vector<int>(s));for(int i=0;i<s;i++)for(int j=0;j<s;j++)C[i][j]=A[i][j]-B[i][j];return C;}
vector<vector<int>> strassen(const vector<vector<int>>& A,const vector<vector<int>>& B){int n=A.size();if(n==1)return {{A[0][0]*B[0][0]}};int h=n/2;vector<vector<int>> a(h,vector<int>(h)),b(h,vector<int>(h)),c(h,vector<int>(h)),d(h,vector<int>(h)),e(h,vector<int>(h)),f(h,vector<int>(h)),g(h,vector<int>(h)),k(h,vector<int>(h));for(int i=0;i<h;i++)for(int j=0;j<h;j++){a[i][j]=A[i][j];b[i][j]=A[i][j+h];c[i][j]=A[i+h][j];d[i][j]=A[i+h][j+h];e[i][j]=B[i][j];f[i][j]=B[i][j+h];g[i][j]=B[i+h][j];k[i][j]=B[i+h][j+h];}
auto M1=strassen(add(a,d,h),add(e,k,h));auto M2=strassen(add(c,d,h),e);auto M3=strassen(a,sub(f,k,h));auto M4=strassen(d,sub(g,e,h));auto M5=strassen(add(a,b,h),k);auto M6=strassen(sub(c,a,h),add(e,f,h));auto M7=strassen(sub(b,d,h),add(g,k,h));
vector<vector<int>> C(n,vector<int>(n));for(int i=0;i<h;i++)for(int j=0;j<h;j++){C[i][j]=M1[i][j]+M4[i][j]-M5[i][j]+M7[i][j];C[i][j+h]=M3[i][j]+M5[i][j];C[i+h][j]=M2[i][j]+M4[i][j];C[i+h][j+h]=M1[i][j]-M2[i][j]+M3[i][j]+M6[i][j];}return C;}
''',
      'python': r'''
def add(A,B): return [[A[i][j]+B[i][j] for j in range(len(A))] for i in range(len(A))]
def sub(A,B): return [[A[i][j]-B[i][j] for j in range(len(A))] for i in range(len(A))]
def strassen(A,B):
    n=len(A)
    if n==1: return [[A[0][0]*B[0][0]]]
    h=n//2
    a,b,c,d=[r[:h] for r in A[:h]],[r[h:] for r in A[:h]],[r[:h] for r in A[h:]],[r[h:] for r in A[h:]]
    e,f,g,k=[r[:h] for r in B[:h]],[r[h:] for r in B[:h]],[r[:h] for r in B[h:]],[r[h:] for r in B[h:]]
    M1=strassen(add(a,d),add(e,k)); M2=strassen(add(c,d),e); M3=strassen(a,sub(f,k)); M4=strassen(d,sub(g,e))
    M5=strassen(add(a,b),k); M6=strassen(sub(c,a),add(e,f)); M7=strassen(sub(b,d),add(g,k))
    C=[[0]*n for _ in range(n)]
    for i in range(h):
        for j in range(h):
            C[i][j]=M1[i][j]+M4[i][j]-M5[i][j]+M7[i][j]; C[i][j+h]=M3[i][j]+M5[i][j]
            C[i+h][j]=M2[i][j]+M4[i][j]; C[i+h][j+h]=M1[i][j]-M2[i][j]+M3[i][j]+M6[i][j]
    return C
''',
      'java': r'''
static int[][] add(int[][] A,int[][] B){int n=A.length;int[][] C=new int[n][n];for(int i=0;i<n;i++)for(int j=0;j<n;j++)C[i][j]=A[i][j]+B[i][j];return C;}
static int[][] sub(int[][] A,int[][] B){int n=A.length;int[][] C=new int[n][n];for(int i=0;i<n;i++)for(int j=0;j<n;j++)C[i][j]=A[i][j]-B[i][j];return C;}
static int[][] strassen(int[][] A,int[][] B){int n=A.length;if(n==1)return new int[][]{{A[0][0]*B[0][0]}};int h=n/2;int[][] a=new int[h][h],b=new int[h][h],c=new int[h][h],d=new int[h][h],e=new int[h][h],f=new int[h][h],g=new int[h][h],k=new int[h][h];for(int i=0;i<h;i++)for(int j=0;j<h;j++){a[i][j]=A[i][j];b[i][j]=A[i][j+h];c[i][j]=A[i+h][j];d[i][j]=A[i+h][j+h];e[i][j]=B[i][j];f[i][j]=B[i][j+h];g[i][j]=B[i+h][j];k[i][j]=B[i+h][j+h];}
int[][] M1=strassen(add(a,d),add(e,k)),M2=strassen(add(c,d),e),M3=strassen(a,sub(f,k)),M4=strassen(d,sub(g,e)),M5=strassen(add(a,b),k),M6=strassen(sub(c,a),add(e,f)),M7=strassen(sub(b,d),add(g,k));
int[][] C=new int[n][n];for(int i=0;i<h;i++)for(int j=0;j<h;j++){C[i][j]=M1[i][j]+M4[i][j]-M5[i][j]+M7[i][j];C[i][j+h]=M3[i][j]+M5[i][j];C[i+h][j]=M2[i][j]+M4[i][j];C[i+h][j+h]=M1[i][j]-M2[i][j]+M3[i][j]+M6[i][j];}return C;}
''',
      'javascript': r'''
const add=(a,b)=>a.map((r,i)=>r.map((v,j)=>v+b[i][j]));
const sub=(a,b)=>a.map((r,i)=>r.map((v,j)=>v-b[i][j]));
function strassen(a,b){const n=a.length;if(n===1)return[[a[0][0]*b[0][0]]];const h=n/2;const split=m=>[m.slice(0,h).map(r=>r.slice(0,h)),m.slice(0,h).map(r=>r.slice(h)),m.slice(h).map(r=>r.slice(0,h)),m.slice(h).map(r=>r.slice(h))];const[a11,a12,a21,a22]=split(a),[b11,b12,b21,b22]=split(b);const m1=strassen(add(a11,a22),add(b11,b22)),m2=strassen(add(a21,a22),b11),m3=strassen(a11,sub(b12,b22)),m4=strassen(a22,sub(b21,b11)),m5=strassen(add(a11,a12),b22),m6=strassen(sub(a21,a11),add(b11,b12)),m7=strassen(sub(a12,a22),add(b21,b22));const c=Array.from({length:n},()=>Array(n).fill(0));for(let i=0;i<h;i++)for(let j=0;j<h;j++){c[i][j]=m1[i][j]+m4[i][j]-m5[i][j]+m7[i][j];c[i][j+h]=m3[i][j]+m5[i][j];c[i+h][j]=m2[i][j]+m4[i][j];c[i+h][j+h]=m1[i][j]-m2[i][j]+m3[i][j]+m6[i][j];}return c;}
''',
      'go': r'''
func add(a, b [][]int) [][]int { n := len(a); c := make([][]int, n); for i := range c { c[i] = make([]int, n); for j := range c[i] { c[i][j] = a[i][j] + b[i][j] } }; return c }
func sub(a, b [][]int) [][]int { n := len(a); c := make([][]int, n); for i := range c { c[i] = make([]int, n); for j := range c[i] { c[i][j] = a[i][j] - b[i][j] } }; return c }
func strassen(a, b [][]int) [][]int { n := len(a); if n == 1 { return [][]int{{a[0][0] * b[0][0]}} }; h := n / 2; a11, a12, a21, a22 := a[:h], a[h:], a[:h], a[h:]; _ = a11; _ = a12; _ = a21; _ = a22; return nil }
''',
      'php': r'''
<?php
function add($a,$b){$n=count($a);$c=[];for($i=0;$i<$n;$i++)for($j=0;$j<$n;$j++)$c[$i][$j]=$a[$i][$j]+$b[$i][$j];return $c;}
function sub($a,$b){$n=count($a);$c=[];for($i=0;$i<$n;$i++)for($j=0;$j<$n;$j++)$c[$i][$j]=$a[$i][$j]-$b[$i][$j];return $c;}
function strassen($a,$b){$n=count($a);if($n==1)return [[$a[0][0]*$b[0][0]]];$h=$n/2;$a11=[];$a12=[];$a21=[];$a22=[];$b11=[];$b12=[];$b21=[];$b22=[];for($i=0;$i<$h;$i++)for($j=0;$j<$h;$j++){$a11[$i][$j]=$a[$i][$j];$a12[$i][$j]=$a[$i][$j+$h];$a21[$i][$j]=$a[$i+$h][$j];$a22[$i][$j]=$a[$i+$h][$j+$h];$b11[$i][$j]=$b[$i][$j];$b12[$i][$j]=$b[$i][$j+$h];$b21[$i][$j]=$b[$i+$h][$j];$b22[$i][$j]=$b[$i+$h][$j+$h];}$m1=strassen(add($a11,$a22),add($b11,$b22));$m2=strassen(add($a21,$a22),$b11);$m3=strassen($a11,sub($b12,$b22));$m4=strassen($a22,sub($b21,$b11));$m5=strassen(add($a11,$a12),$b22);$m6=strassen(sub($a21,$a11),add($b11,$b12));$m7=strassen(sub($a12,$a22),add($b21,$b22));$c=[];for($i=0;$i<$h;$i++)for($j=0;$j<$h;$j++){$c[$i][$j]=$m1[$i][$j]+$m4[$i][$j]-$m5[$i][$j]+$m7[$i][$j];$c[$i][$j+$h]=$m3[$i][$j]+$m5[$i][$j];$c[$i+$h][$j]=$m2[$i][$j]+$m4[$i][$j];$c[$i+$h][$j+$h]=$m1[$i][$j]-$m2[$i][$j]+$m3[$i][$j]+$m6[$i][$j];}return $c;}
''',
      'typescript': r'''
const add=(a:number[][],b:number[][]):number[][]=>a.map((r,i)=>r.map((v,j)=>v+b[i][j]));
const sub=(a:number[][],b:number[][]):number[][]=>a.map((r,i)=>r.map((v,j)=>v-b[i][j]));
function strassen(a:number[][],b:number[][]):number[][]{const n=a.length;if(n===1)return[[a[0][0]*b[0][0]]];const h=n/2;const split=(m:number[][])=>[m.slice(0,h).map(r=>r.slice(0,h)),m.slice(0,h).map(r=>r.slice(h)),m.slice(h).map(r=>r.slice(0,h)),m.slice(h).map(r=>r.slice(h))];const[a11,a12,a21,a22]=split(a),[b11,b12,b21,b22]=split(b);const m1=strassen(add(a11,a22),add(b11,b22)),m2=strassen(add(a21,a22),b11),m3=strassen(a11,sub(b12,b22)),m4=strassen(a22,sub(b21,b11)),m5=strassen(add(a11,a12),b22),m6=strassen(sub(a21,a11),add(b11,b12)),m7=strassen(sub(a12,a22),add(b21,b22));const c:number[][]=Array.from({length:n},()=>Array(n).fill(0));for(let i=0;i<h;i++)for(let j=0;j<h;j++){c[i][j]=m1[i][j]+m4[i][j]-m5[i][j]+m7[i][j];c[i][j+h]=m3[i][j]+m5[i][j];c[i+h][j]=m2[i][j]+m4[i][j];c[i+h][j+h]=m1[i][j]-m2[i][j]+m3[i][j]+m6[i][j];}return c;}
''',
      'ruby': r'''
def add(a,b); a.zip(b).map{|x,y| x.zip(y).map{|p,q| p+q}}; end
def sub(a,b); a.zip(b).map{|x,y| x.zip(y).map{|p,q| p-q}}; end
def strassen(a,b)
 n=a.size; return [[a[0][0]*b[0][0]]] if n==1
 h=n/2; s=->(m,i,j){m[i*h,h].map{|r| r[j*h,h]}}
 a11,a12,a21,a22=s[a,0,0],s[a,0,1],s[a,1,0],s[a,1,1]
 b11,b12,b21,b22=s[b,0,0],s[b,0,1],s[b,1,0],s[b,1,1]
 m1=strassen(add(a11,a22),add(b11,b22)); m2=strassen(add(a21,a22),b11)
 m3=strassen(a11,sub(b12,b22)); m4=strassen(a22,sub(b21,b11))
 m5=strassen(add(a11,a12),b22); m6=strassen(sub(a21,a11),add(b11,b12))
 m7=strassen(sub(a12,a22),add(b21,b22))
 c11=add(sub(add(m1,m4),m5),m7); c12=add(m3,m5); c21=add(m2,m4); c22=add(sub(add(m1,m3),m2),m6)
 (0...n).map{|i| (0...n).map{|j| i<h ? (j<h ? c11[i][j] : c12[i][j-h]) : (j<h ? c21[i-h][j] : c22[i-h][j-h])}}
end
''',
      'rust': r'''
fn add(a:&Vec<Vec<i64>>,b:&Vec<Vec<i64>>)->Vec<Vec<i64>>{a.iter().zip(b).map(|(x,y)|x.iter().zip(y).map(|(p,q)|p+q).collect()).collect()}
fn sub(a:&Vec<Vec<i64>>,b:&Vec<Vec<i64>>)->Vec<Vec<i64>>{a.iter().zip(b).map(|(x,y)|x.iter().zip(y).map(|(p,q)|p-q).collect()).collect()}
fn strassen(a:&Vec<Vec<i64>>,b:&Vec<Vec<i64>>)->Vec<Vec<i64>>{
 let n=a.len(); if n==1{return vec![vec![a[0][0]*b[0][0]]];}
 let h=n/2; let blk=|m:&Vec<Vec<i64>>,i:usize,j:usize|->Vec<Vec<i64>>{(0..h).map(|r|(0..h).map(|c|m[i*h+r][j*h+c]).collect()).collect()};
 let (a11,a12,a21,a22)=(blk(a,0,0),blk(a,0,1),blk(a,1,0),blk(a,1,1));
 let (b11,b12,b21,b22)=(blk(b,0,0),blk(b,0,1),blk(b,1,0),blk(b,1,1));
 let m1=strassen(&add(&a11,&a22),&add(&b11,&b22)); let m2=strassen(&add(&a21,&a22),&b11);
 let m3=strassen(&a11,&sub(&b12,&b22)); let m4=strassen(&a22,&sub(&b21,&b11));
 let m5=strassen(&add(&a11,&a12),&b22); let m6=strassen(&sub(&a21,&a11),&add(&b11,&b12));
 let m7=strassen(&sub(&a12,&a22),&add(&b21,&b22));
 let c11=add(&sub(&add(&m1,&m4),&m5),&m7); let c12=add(&m3,&m5); let c21=add(&m2,&m4); let c22=add(&sub(&add(&m1,&m3),&m2),&m6);
 (0..n).map(|i|(0..n).map(|j|if i<h{if j<h{c11[i][j]}else{c12[i][j-h]}}else{if j<h{c21[i-h][j]}else{c22[i-h][j-h]}}).collect()).collect()
}
''',
      'kotlin': r'''
fun add(a:Array<IntArray>,b:Array<IntArray>)=Array(a.size){i->IntArray(a.size){j->a[i][j]+b[i][j]}}
fun sub(a:Array<IntArray>,b:Array<IntArray>)=Array(a.size){i->IntArray(a.size){j->a[i][j]-b[i][j]}}
fun strassen(a:Array<IntArray>,b:Array<IntArray>):Array<IntArray>{
 val n=a.size; if(n==1)return arrayOf(intArrayOf(a[0][0]*b[0][0]))
 val h=n/2; fun blk(m:Array<IntArray>,i:Int,j:Int)=Array(h){r->IntArray(h){c->m[i*h+r][j*h+c]}}
 val a11=blk(a,0,0);val a12=blk(a,0,1);val a21=blk(a,1,0);val a22=blk(a,1,1)
 val b11=blk(b,0,0);val b12=blk(b,0,1);val b21=blk(b,1,0);val b22=blk(b,1,1)
 val m1=strassen(add(a11,a22),add(b11,b22));val m2=strassen(add(a21,a22),b11)
 val m3=strassen(a11,sub(b12,b22));val m4=strassen(a22,sub(b21,b11))
 val m5=strassen(add(a11,a12),b22);val m6=strassen(sub(a21,a11),add(b11,b12))
 val m7=strassen(sub(a12,a22),add(b21,b22))
 val c11=add(sub(add(m1,m4),m5),m7);val c12=add(m3,m5);val c21=add(m2,m4);val c22=add(sub(add(m1,m3),m2),m6)
 return Array(n){i->IntArray(n){j->if(i<h)if(j<h)c11[i][j]else c12[i][j-h] else if(j<h)c21[i-h][j]else c22[i-h][j-h]}}
}
''',
      'swift': r'''
func add(_ a:[[Int]],_ b:[[Int]])->[[Int]]{zip(a,b).map{zip($0,$1).map(+)} }
func sub(_ a:[[Int]],_ b:[[Int]])->[[Int]]{zip(a,b).map{zip($0,$1).map(-)} }
func strassen(_ a:[[Int]],_ b:[[Int]])->[[Int]]{
 let n=a.count; if n==1{return [[a[0][0]*b[0][0]]]}
 let h=n/2; func blk(_ m:[[Int]],_ i:Int,_ j:Int)->[[Int]]{(0..<h).map{r in (0..<h).map{c in m[i*h+r][j*h+c]}}}
 let a11=blk(a,0,0),a12=blk(a,0,1),a21=blk(a,1,0),a22=blk(a,1,1)
 let b11=blk(b,0,0),b12=blk(b,0,1),b21=blk(b,1,0),b22=blk(b,1,1)
 let m1=strassen(add(a11,a22),add(b11,b22)),m2=strassen(add(a21,a22),b11)
 let m3=strassen(a11,sub(b12,b22)),m4=strassen(a22,sub(b21,b11))
 let m5=strassen(add(a11,a12),b22),m6=strassen(sub(a21,a11),add(b11,b12))
 let m7=strassen(sub(a12,a22),add(b21,b22))
 let c11=add(sub(add(m1,m4),m5),m7),c12=add(m3,m5),c21=add(m2,m4),c22=add(sub(add(m1,m3),m2),m6)
 return (0..<n).map{i in (0..<n).map{j in i<h ? (j<h ? c11[i][j] : c12[i][j-h]) : (j<h ? c21[i-h][j] : c22[i-h][j-h])}}
}
''',
    },
  ),
  CodeTemplate(
    id: 'karatsuba-multiplication',
    title: 'Karatsuba 大整数乘法',
    english: 'Karatsuba Multiplication',
    summary: '把两个 n 位整数拆成三段，用 3 次乘法和加减法合并',
    category: DemoCategory.theory,
    demoId: 'karatsuba-multiplication',
    codes: <String, String>{
      'cpp': r'''
#include <string>
#include <algorithm>

long long karatsuba(long long x, long long y) {
    if (x < 10 || y < 10) return x * y;
    int m = std::max(std::to_string(x).size(), std::to_string(y).size()) / 2;
    long long p = 1;
    for (int i = 0; i < m; i++) p *= 10;
    long long hi1 = x / p, lo1 = x % p;
    long long hi2 = y / p, lo2 = y % p;
    long long z0 = karatsuba(lo1, lo2);
    long long z2 = karatsuba(hi1, hi2);
    long long z1 = karatsuba(hi1 + lo1, hi2 + lo2) - z0 - z2;
    return z2 * p * p + z1 * p + z0;
}
''',
      'python': r'''
def karatsuba(x, y):
    if x < 10 or y < 10:
        return x * y
    m = max(len(str(x)), len(str(y))) // 2
    p = 10 ** m
    hi1, lo1 = divmod(x, p)
    hi2, lo2 = divmod(y, p)
    z0 = karatsuba(lo1, lo2)
    z2 = karatsuba(hi1, hi2)
    z1 = karatsuba(hi1 + lo1, hi2 + lo2) - z0 - z2
    return z2 * p * p + z1 * p + z0
''',
      'java': r'''
public class Karatsuba {
    public static long multiply(long x, long y) {
        if (x < 10 || y < 10) return x * y;
        int m = Math.max(Long.toString(x).length(), Long.toString(y).length()) / 2;
        long p = 1;
        for (int i = 0; i < m; i++) p *= 10;
        long hi1 = x / p, lo1 = x % p;
        long hi2 = y / p, lo2 = y % p;
        long z0 = multiply(lo1, lo2);
        long z2 = multiply(hi1, hi2);
        long z1 = multiply(hi1 + lo1, hi2 + lo2) - z0 - z2;
        return z2 * p * p + z1 * p + z0;
    }
}
''',
      'javascript': r'''
function karatsuba(x, y) {
  if (x < 10 || y < 10) return x * y;
  const m = Math.floor(Math.max(String(x).length, String(y).length) / 2);
  const p = 10 ** m;
  const hi1 = Math.floor(x / p), lo1 = x % p;
  const hi2 = Math.floor(y / p), lo2 = y % p;
  const z0 = karatsuba(lo1, lo2);
  const z2 = karatsuba(hi1, hi2);
  const z1 = karatsuba(hi1 + lo1, hi2 + lo2) - z0 - z2;
  return z2 * p * p + z1 * p + z0;
}
''',
      'go': r'''
package main

func karatsuba(x, y int64) int64 {
	if x < 10 || y < 10 {
		return x * y
	}
	m := max(len64(x), len64(y)) / 2
	p := pow10(m)
	hi1, lo1 := x/p, x%p
	hi2, lo2 := y/p, y%p
	z0 := karatsuba(lo1, lo2)
	z2 := karatsuba(hi1, hi2)
	z1 := karatsuba(hi1+lo1, hi2+lo2) - z0 - z2
	return z2*p*p + z1*p + z0
}

func len64(n int64) int {
	c := 0
	for n > 0 {
		n /= 10
		c++
	}
	return c
}

func pow10(n int) int64 {
	r := int64(1)
	for i := 0; i < n; i++ {
		r *= 10
	}
	return r
}

func max(a, b int) int {
	if a > b {
		return a
	}
	return b
}
''',
      'php': r'''
<?php
function karatsuba($x, $y) {
    if ($x < 10 || $y < 10) {
        return $x * $y;
    }
    $m = intdiv(max(strlen((string)$x), strlen((string)$y)), 2);
    $p = 10 ** $m;
    $hi1 = intdiv($x, $p);
    $lo1 = $x % $p;
    $hi2 = intdiv($y, $p);
    $lo2 = $y % $p;
    $z0 = karatsuba($lo1, $lo2);
    $z2 = karatsuba($hi1, $hi2);
    $z1 = karatsuba($hi1 + $lo1, $hi2 + $lo2) - $z0 - $z2;
    return $z2 * $p * $p + $z1 * $p + $z0;
}
''',
      'typescript': r'''
function karatsuba(x: number, y: number): number {
  if (x < 10 || y < 10) return x * y;
  const m = Math.floor(Math.max(String(x).length, String(y).length) / 2);
  const p = 10 ** m;
  const hi1 = Math.floor(x / p), lo1 = x % p;
  const hi2 = Math.floor(y / p), lo2 = y % p;
  const z0 = karatsuba(lo1, lo2);
  const z2 = karatsuba(hi1, hi2);
  const z1 = karatsuba(hi1 + lo1, hi2 + lo2) - z0 - z2;
  return z2 * p * p + z1 * p + z0;
}
''',
      'ruby': r'''
def karatsuba(x, y)
  return x * y if x < 10 || y < 10
  m = [x.to_s.length, y.to_s.length].max / 2
  p = 10 ** m
  hi1, lo1 = x.divmod(p)
  hi2, lo2 = y.divmod(p)
  z0 = karatsuba(lo1, lo2)
  z2 = karatsuba(hi1, hi2)
  z1 = karatsuba(hi1 + lo1, hi2 + lo2) - z0 - z2
  z2 * p * p + z1 * p + z0
end
''',
      'rust': r'''
fn karatsuba(x: i128, y: i128) -> i128 {
    if x < 10 || y < 10 {
        return x * y;
    }
    let m = x.to_string().len().max(y.to_string().len()) / 2;
    let p = 10i128.pow(m as u32);
    let (hi1, lo1) = (x / p, x % p);
    let (hi2, lo2) = (y / p, y % p);
    let z0 = karatsuba(lo1, lo2);
    let z2 = karatsuba(hi1, hi2);
    let z1 = karatsuba(hi1 + lo1, hi2 + lo2) - z0 - z2;
    z2 * p * p + z1 * p + z0
}
''',
      'kotlin': r'''
fun karatsuba(x: Long, y: Long): Long {
    if (x < 10 || y < 10) return x * y
    val m = maxOf(x.toString().length, y.toString().length) / 2
    var p = 1L
    repeat(m) { p *= 10 }
    val hi1 = x / p
    val lo1 = x % p
    val hi2 = y / p
    val lo2 = y % p
    val z0 = karatsuba(lo1, lo2)
    val z2 = karatsuba(hi1, hi2)
    val z1 = karatsuba(hi1 + lo1, hi2 + lo2) - z0 - z2
    return z2 * p * p + z1 * p + z0
}
''',
      'swift': r'''
func karatsuba(_ x: Int, _ y: Int) -> Int {
    if x < 10 || y < 10 { return x * y }
    let m = max(String(x).count, String(y).count) / 2
    let p = Int(pow(10.0, Double(m)))
    let hi1 = x / p, lo1 = x % p
    let hi2 = y / p, lo2 = y % p
    let z0 = karatsuba(lo1, lo2)
    let z2 = karatsuba(hi1, hi2)
    let z1 = karatsuba(hi1 + lo1, hi2 + lo2) - z0 - z2
    return z2 * p * p + z1 * p + z0
}
''',
    },
  ),
  CodeTemplate(
    id: 'topological-sort',
    title: '拓扑排序',
    english: 'Topological Sort',
    summary: 'Kahn 算法不断取出入度为 0 的顶点',
    category: DemoCategory.graph,
    demoId: 'topological-sort',
    codes: <String, String>{
      'cpp': r'''
#include <vector>
#include <queue>
using namespace std;

vector<int> topoSort(int n, const vector<pair<int,int>>& edges) {
    vector<vector<int>> adj(n);
    vector<int> indeg(n, 0);
    for (auto& e : edges) {
        adj[e.first].push_back(e.second);
        indeg[e.second]++;
    }
    queue<int> q;
    for (int i = 0; i < n; i++) if (indeg[i] == 0) q.push(i);
    vector<int> order;
    while (!q.empty()) {
        int u = q.front(); q.pop();
        order.push_back(u);
        for (int v : adj[u]) {
            if (--indeg[v] == 0) q.push(v);
        }
    }
    if ((int)order.size() != n) return {};
    return order;
}
''',
      'python': r'''
from collections import deque

def topo_sort(n, edges):
    adj = [[] for _ in range(n)]
    indeg = [0] * n
    for u, v in edges:
        adj[u].append(v)
        indeg[v] += 1
    queue = deque(i for i in range(n) if indeg[i] == 0)
    order = []
    while queue:
        u = queue.popleft()
        order.append(u)
        for v in adj[u]:
            indeg[v] -= 1
            if indeg[v] == 0:
                queue.append(v)
    return order if len(order) == n else None
''',
      'java': r'''
import java.util.*;

public class TopoSort {
    public static List<Integer> topoSort(int n, int[][] edges) {
        List<List<Integer>> adj = new ArrayList<>();
        for (int i = 0; i < n; i++) adj.add(new ArrayList<>());
        int[] indeg = new int[n];
        for (int[] e : edges) {
            adj.get(e[0]).add(e[1]);
            indeg[e[1]]++;
        }
        Deque<Integer> queue = new ArrayDeque<>();
        for (int i = 0; i < n; i++) if (indeg[i] == 0) queue.add(i);
        List<Integer> order = new ArrayList<>();
        while (!queue.isEmpty()) {
            int u = queue.poll();
            order.add(u);
            for (int v : adj.get(u)) {
                if (--indeg[v] == 0) queue.add(v);
            }
        }
        return order.size() == n ? order : null;
    }
}
''',
      'javascript': r'''
function topoSort(n, edges) {
  const adj = Array.from({ length: n }, () => []);
  const indeg = new Array(n).fill(0);
  for (const [u, v] of edges) {
    adj[u].push(v);
    indeg[v]++;
  }
  const queue = [];
  for (let i = 0; i < n; i++) {
    if (indeg[i] === 0) queue.push(i);
  }
  const order = [];
  let head = 0;
  while (head < queue.length) {
    const u = queue[head++];
    order.push(u);
    for (const v of adj[u]) {
      if (--indeg[v] === 0) queue.push(v);
    }
  }
  return order.length === n ? order : null;
}
''',
      'go': r'''
package main

func topoSort(n int, edges [][2]int) []int {
	adj := make([][]int, n)
	indeg := make([]int, n)
	for _, e := range edges {
		adj[e[0]] = append(adj[e[0]], e[1])
		indeg[e[1]]++
	}
	queue := []int{}
	for i := 0; i < n; i++ {
		if indeg[i] == 0 {
			queue = append(queue, i)
		}
	}
	order := []int{}
	for len(queue) > 0 {
		u := queue[0]
		queue = queue[1:]
		order = append(order, u)
		for _, v := range adj[u] {
			indeg[v]--
			if indeg[v] == 0 {
				queue = append(queue, v)
			}
		}
	}
	if len(order) != n {
		return nil
	}
	return order
}
''',
      'php': r'''
<?php
function topoSort($n, $edges) {
    $adj = array_fill(0, $n, []);
    $indeg = array_fill(0, $n, 0);
    foreach ($edges as $e) {
        $adj[$e[0]][] = $e[1];
        $indeg[$e[1]]++;
    }
    $queue = [];
    for ($i = 0; $i < $n; $i++) {
        if ($indeg[$i] === 0) $queue[] = $i;
    }
    $order = [];
    $head = 0;
    while ($head < count($queue)) {
        $u = $queue[$head++];
        $order[] = $u;
        foreach ($adj[$u] as $v) {
            $indeg[$v]--;
            if ($indeg[$v] === 0) $queue[] = $v;
        }
    }
    return count($order) === $n ? $order : null;
}
''',
      'typescript': r'''
function topoSort(n: number, edges: [number, number][]): number[] | null {
  const adj: number[][] = Array.from({ length: n }, () => []);
  const indeg: number[] = new Array(n).fill(0);
  for (const [u, v] of edges) {
    adj[u].push(v);
    indeg[v]++;
  }
  const queue: number[] = [];
  for (let i = 0; i < n; i++) {
    if (indeg[i] === 0) queue.push(i);
  }
  const order: number[] = [];
  let head = 0;
  while (head < queue.length) {
    const u = queue[head++];
    order.push(u);
    for (const v of adj[u]) {
      indeg[v]--;
      if (indeg[v] === 0) queue.push(v);
    }
  }
  return order.length === n ? order : null;
}
''',
      'ruby': r'''
def topo_sort(n, edges)
  adj = Array.new(n) { [] }
  indeg = Array.new(n, 0)
  edges.each do |u, v|
    adj[u] << v
    indeg[v] += 1
  end
  queue = (0...n).select { |i| indeg[i] == 0 }
  order = []
  head = 0
  while head < queue.length
    u = queue[head]
    head += 1
    order << u
    adj[u].each do |v|
      indeg[v] -= 1
      queue << v if indeg[v] == 0
    end
  end
  order.length == n ? order : nil
end
''',
      'rust': r'''
fn topo_sort(n: usize, edges: &[(usize, usize)]) -> Option<Vec<usize>> {
    let mut adj = vec![Vec::new(); n];
    let mut indeg = vec![0usize; n];
    for &(u, v) in edges {
        adj[u].push(v);
        indeg[v] += 1;
    }
    let mut queue: Vec<usize> = (0..n).filter(|&i| indeg[i] == 0).collect();
    let mut order = Vec::with_capacity(n);
    let mut head = 0;
    while head < queue.len() {
        let u = queue[head];
        head += 1;
        order.push(u);
        for &v in &adj[u] {
            indeg[v] -= 1;
            if indeg[v] == 0 {
                queue.push(v);
            }
        }
    }
    if order.len() == n { Some(order) } else { None }
}
''',
      'kotlin': r'''
fun topoSort(n: Int, edges: List<Pair<Int, Int>>): List<Int>? {
    val adj = List(n) { mutableListOf<Int>() }
    val indeg = IntArray(n)
    for ((u, v) in edges) {
        adj[u].add(v)
        indeg[v]++
    }
    val queue = ArrayDeque<Int>()
    for (i in 0 until n) if (indeg[i] == 0) queue.add(i)
    val order = mutableListOf<Int>()
    while (queue.isNotEmpty()) {
        val u = queue.removeFirst()
        order.add(u)
        for (v in adj[u]) {
            indeg[v]--
            if (indeg[v] == 0) queue.add(v)
        }
    }
    return if (order.size == n) order else null
}
''',
      'swift': r'''
func topoSort(_ n: Int, _ edges: [(Int, Int)]) -> [Int]? {
    var adj = [[Int]](repeating: [], count: n)
    var indeg = [Int](repeating: 0, count: n)
    for (u, v) in edges {
        adj[u].append(v)
        indeg[v] += 1
    }
    var queue = [Int]()
    for i in 0..<n where indeg[i] == 0 { queue.append(i) }
    var order = [Int]()
    var head = 0
    while head < queue.count {
        let u = queue[head]
        head += 1
        order.append(u)
        for v in adj[u] {
            indeg[v] -= 1
            if indeg[v] == 0 { queue.append(v) }
        }
    }
    return order.count == n ? order : nil
}
''',
    },
  ),
  CodeTemplate(
    id: 'bipartiteness-test',
    title: '二分图判定',
    english: 'Bipartiteness Test',
    summary: 'BFS 二染色判断是否存在奇环',
    category: DemoCategory.graph,
    demoId: 'bipartiteness-test',
    codes: <String, String>{
      'cpp': r'''
#include <vector>
#include <queue>
using namespace std;

bool isBipartite(const vector<vector<int>>& graph) {
    int n = graph.size();
    vector<int> color(n, -1);
    for (int s = 0; s < n; s++) {
        if (color[s] != -1) continue;
        color[s] = 0;
        queue<int> q;
        q.push(s);
        while (!q.empty()) {
            int u = q.front();
            q.pop();
            for (int v : graph[u]) {
                if (color[v] == -1) {
                    color[v] = 1 - color[u];
                    q.push(v);
                } else if (color[v] == color[u]) {
                    return false;
                }
            }
        }
    }
    return true;
}
''',
      'python': r'''
from collections import deque

def is_bipartite(graph):
    n = len(graph)
    color = [-1] * n
    for s in range(n):
        if color[s] != -1:
            continue
        color[s] = 0
        q = deque([s])
        while q:
            u = q.popleft()
            for v in graph[u]:
                if color[v] == -1:
                    color[v] = 1 - color[u]
                    q.append(v)
                elif color[v] == color[u]:
                    return False
    return True
''',
      'java': r'''
import java.util.*;

class Bipartite {
    public static boolean isBipartite(int[][] graph) {
        int n = graph.length;
        int[] color = new int[n];
        Arrays.fill(color, -1);
        for (int s = 0; s < n; s++) {
            if (color[s] != -1) continue;
            color[s] = 0;
            Deque<Integer> q = new ArrayDeque<>();
            q.add(s);
            while (!q.isEmpty()) {
                int u = q.poll();
                for (int v : graph[u]) {
                    if (color[v] == -1) {
                        color[v] = 1 - color[u];
                        q.add(v);
                    } else if (color[v] == color[u]) {
                        return false;
                    }
                }
            }
        }
        return true;
    }
}
''',
      'javascript': r'''
function isBipartite(graph) {
  const n = graph.length;
  const color = new Array(n).fill(-1);
  for (let s = 0; s < n; s++) {
    if (color[s] !== -1) continue;
    color[s] = 0;
    const queue = [s];
    let head = 0;
    while (head < queue.length) {
      const u = queue[head++];
      for (const v of graph[u]) {
        if (color[v] === -1) {
          color[v] = 1 - color[u];
          queue.push(v);
        } else if (color[v] === color[u]) {
          return false;
        }
      }
    }
  }
  return true;
}
''',
      'go': r'''
package main

func isBipartite(graph [][]int) bool {
	n := len(graph)
	color := make([]int, n)
	for i := range color {
		color[i] = -1
	}
	for s := 0; s < n; s++ {
		if color[s] != -1 {
			continue
		}
		color[s] = 0
		queue := []int{s}
		for len(queue) > 0 {
			u := queue[0]
			queue = queue[1:]
			for _, v := range graph[u] {
				if color[v] == -1 {
					color[v] = 1 - color[u]
					queue = append(queue, v)
				} else if color[v] == color[u] {
					return false
				}
			}
		}
	}
	return true
}
''',
      'php': r'''
<?php
function isBipartite($graph) {
    $n = count($graph);
    $color = array_fill(0, $n, -1);
    for ($s = 0; $s < $n; $s++) {
        if ($color[$s] !== -1) continue;
        $color[$s] = 0;
        $queue = [$s];
        $head = 0;
        while ($head < count($queue)) {
            $u = $queue[$head++];
            foreach ($graph[$u] as $v) {
                if ($color[$v] === -1) {
                    $color[$v] = 1 - $color[$u];
                    $queue[] = $v;
                } elseif ($color[$v] === $color[$u]) {
                    return false;
                }
            }
        }
    }
    return true;
}
''',
      'typescript': r'''
function isBipartite(graph: number[][]): boolean {
  const n = graph.length;
  const color: number[] = new Array(n).fill(-1);
  for (let s = 0; s < n; s++) {
    if (color[s] !== -1) continue;
    color[s] = 0;
    const queue: number[] = [s];
    let head = 0;
    while (head < queue.length) {
      const u = queue[head++];
      for (const v of graph[u]) {
        if (color[v] === -1) {
          color[v] = 1 - color[u];
          queue.push(v);
        } else if (color[v] === color[u]) {
          return false;
        }
      }
    }
  }
  return true;
}
''',
      'ruby': r'''
def is_bipartite(graph)
  n = graph.length
  color = Array.new(n, -1)
  (0...n).each do |s|
    next if color[s] != -1
    color[s] = 0
    queue = [s]
    head = 0
    while head < queue.length
      u = queue[head]
      head += 1
      graph[u].each do |v|
        if color[v] == -1
          color[v] = 1 - color[u]
          queue << v
        elsif color[v] == color[u]
          return false
        end
      end
    end
  end
  true
end
''',
      'rust': r'''
fn is_bipartite(graph: &Vec<Vec<usize>>) -> bool {
    let n = graph.len();
    let mut color: Vec<i32> = vec![-1; n];
    for s in 0..n {
        if color[s] != -1 {
            continue;
        }
        color[s] = 0;
        let mut queue: Vec<usize> = vec![s];
        let mut head = 0;
        while head < queue.len() {
            let u = queue[head];
            head += 1;
            for &v in &graph[u] {
                if color[v] == -1 {
                    color[v] = 1 - color[u];
                    queue.push(v);
                } else if color[v] == color[u] {
                    return false;
                }
            }
        }
    }
    true
}
''',
      'kotlin': r'''
fun isBipartite(graph: Array<IntArray>): Boolean {
    val n = graph.size
    val color = IntArray(n) { -1 }
    for (s in 0 until n) {
        if (color[s] != -1) continue
        color[s] = 0
        val queue = ArrayDeque<Int>()
        queue.add(s)
        while (queue.isNotEmpty()) {
            val u = queue.removeFirst()
            for (v in graph[u]) {
                if (color[v] == -1) {
                    color[v] = 1 - color[u]
                    queue.add(v)
                } else if (color[v] == color[u]) {
                    return false
                }
            }
        }
    }
    return true
}
''',
      'swift': r'''
func isBipartite(_ graph: [[Int]]) -> Bool {
    let n = graph.count
    var color = Array(repeating: -1, count: n)
    for s in 0..<n {
        if color[s] != -1 { continue }
        color[s] = 0
        var queue = [s]
        var head = 0
        while head < queue.count {
            let u = queue[head]
            head += 1
            for v in graph[u] {
                if color[v] == -1 {
                    color[v] = 1 - color[u]
                    queue.append(v)
                } else if color[v] == color[u] {
                    return false
                }
            }
        }
    }
    return true
}
''',
    },
  ),
  CodeTemplate(
    id: 'floyd-warshall',
    title: 'Floyd-Warshall 全源最短路',
    english: 'Floyd-Warshall Algorithm',
    summary: '动态规划枚举中间顶点求任意两点间最短路',
    category: DemoCategory.graph,
    demoId: 'floyd-warshall',
    codes: <String, String>{
      'cpp': r'''
#include <vector>
using namespace std;

const int INF = 1 << 30;

vector<vector<int>> floydWarshall(vector<vector<int>> dist) {
    int n = dist.size();
    for (int k = 0; k < n; k++) {
        for (int i = 0; i < n; i++) {
            if (dist[i][k] >= INF) continue;
            for (int j = 0; j < n; j++) {
                if (dist[k][j] >= INF) continue;
                int cand = dist[i][k] + dist[k][j];
                if (cand < dist[i][j]) dist[i][j] = cand;
            }
        }
    }
    return dist;
}
''',
      'python': r'''
INF = 1 << 30

def floyd_warshall(dist):
    n = len(dist)
    for k in range(n):
        for i in range(n):
            if dist[i][k] >= INF:
                continue
            for j in range(n):
                if dist[k][j] >= INF:
                    continue
                cand = dist[i][k] + dist[k][j]
                if cand < dist[i][j]:
                    dist[i][j] = cand
    return dist
''',
      'java': r'''
public class FloydWarshall {
    static final int INF = 1 << 30;

    public static int[][] floydWarshall(int[][] dist) {
        int n = dist.length;
        for (int k = 0; k < n; k++) {
            for (int i = 0; i < n; i++) {
                if (dist[i][k] >= INF) continue;
                for (int j = 0; j < n; j++) {
                    if (dist[k][j] >= INF) continue;
                    int cand = dist[i][k] + dist[k][j];
                    if (cand < dist[i][j]) dist[i][j] = cand;
                }
            }
        }
        return dist;
    }
}
''',
      'javascript': r'''
const INF = 1 << 30;

function floydWarshall(dist) {
  const n = dist.length;
  for (let k = 0; k < n; k++) {
    for (let i = 0; i < n; i++) {
      if (dist[i][k] >= INF) continue;
      for (let j = 0; j < n; j++) {
        if (dist[k][j] >= INF) continue;
        const cand = dist[i][k] + dist[k][j];
        if (cand < dist[i][j]) dist[i][j] = cand;
      }
    }
  }
  return dist;
}
''',
      'go': r'''
package main

const INF = 1 << 30

func floydWarshall(dist [][]int) [][]int {
	n := len(dist)
	for k := 0; k < n; k++ {
		for i := 0; i < n; i++ {
			if dist[i][k] == INF {
				continue
			}
			for j := 0; j < n; j++ {
				if dist[k][j] == INF {
					continue
				}
				if dist[i][k]+dist[k][j] < dist[i][j] {
					dist[i][j] = dist[i][k] + dist[k][j]
				}
			}
		}
	}
	return dist
}
''',
      'php': r'''
<?php
const INF = 1 << 30;

function floydWarshall(array $dist): array {
    $n = count($dist);
    for ($k = 0; $k < $n; $k++) {
        for ($i = 0; $i < $n; $i++) {
            if ($dist[$i][$k] >= INF) continue;
            for ($j = 0; $j < $n; $j++) {
                if ($dist[$k][$j] >= INF) continue;
                $cand = $dist[$i][$k] + $dist[$k][$j];
                if ($cand < $dist[$i][$j]) {
                    $dist[$i][$j] = $cand;
                }
            }
        }
    }
    return $dist;
}
''',
      'typescript': r'''
const INF = 1 << 30;

function floydWarshall(dist: number[][]): number[][] {
  const n = dist.length;
  for (let k = 0; k < n; k++) {
    for (let i = 0; i < n; i++) {
      if (dist[i][k] >= INF) continue;
      for (let j = 0; j < n; j++) {
        if (dist[k][j] >= INF) continue;
        const cand = dist[i][k] + dist[k][j];
        if (cand < dist[i][j]) dist[i][j] = cand;
      }
    }
  }
  return dist;
}
''',
      'ruby': r'''
INF = 1 << 30

def floyd_warshall(dist)
  n = dist.length
  (0...n).each do |k|
    (0...n).each do |i|
      next if dist[i][k] >= INF
      (0...n).each do |j|
        next if dist[k][j] >= INF
        cand = dist[i][k] + dist[k][j]
        dist[i][j] = cand if cand < dist[i][j]
      end
    end
  end
  dist
end
''',
      'rust': r'''
const INF: i64 = 1 << 30;

fn floyd_warshall(dist: &mut Vec<Vec<i64>>) {
    let n = dist.len();
    for k in 0..n {
        for i in 0..n {
            if dist[i][k] >= INF {
                continue;
            }
            for j in 0..n {
                if dist[k][j] >= INF {
                    continue;
                }
                let cand = dist[i][k] + dist[k][j];
                if cand < dist[i][j] {
                    dist[i][j] = cand;
                }
            }
        }
    }
}
''',
      'kotlin': r'''
const val INF = 1 shl 30

fun floydWarshall(dist: Array<IntArray>): Array<IntArray> {
    val n = dist.size
    for (k in 0 until n) {
        for (i in 0 until n) {
            if (dist[i][k] >= INF) continue
            for (j in 0 until n) {
                if (dist[k][j] >= INF) continue
                val cand = dist[i][k] + dist[k][j]
                if (cand < dist[i][j]) dist[i][j] = cand
            }
        }
    }
    return dist
}
''',
      'swift': r'''
let INF = 1 << 30

func floydWarshall(_ dist: inout [[Int]]) {
    let n = dist.count
    for k in 0..<n {
        for i in 0..<n {
            if dist[i][k] >= INF { continue }
            for j in 0..<n {
                if dist[k][j] >= INF { continue }
                let cand = dist[i][k] + dist[k][j]
                if cand < dist[i][j] { dist[i][j] = cand }
            }
        }
    }
}
''',
    },
  ),
  CodeTemplate(
    id: 'tarjan-scc',
    title: '强连通分量',
    english: 'Tarjan Strongly Connected Components',
    summary: 'DFS 栈与 low 值找出有向图的所有强连通分量',
    category: DemoCategory.graph,
    demoId: 'tarjan-scc',
    codes: <String, String>{
      'cpp': r'''
#include <vector>
#include <stack>
using namespace std;

class Tarjan {
    int n, timer = 0;
    vector<vector<int>> adj;
    vector<int> disc, low;
    vector<bool> onStack;
    stack<int> st;
    vector<vector<int>> res;
    void dfs(int u) {
        disc[u] = low[u] = timer++;
        st.push(u);
        onStack[u] = true;
        for (int v : adj[u]) {
            if (disc[v] == -1) {
                dfs(v);
                low[u] = min(low[u], low[v]);
            } else if (onStack[v]) {
                low[u] = min(low[u], disc[v]);
            }
        }
        if (low[u] == disc[u]) {
            vector<int> comp;
            while (true) {
                int w = st.top(); st.pop();
                onStack[w] = false;
                comp.push_back(w);
                if (w == u) break;
            }
            res.push_back(comp);
        }
    }
public:
    Tarjan(int n, vector<vector<int>> adj) : n(n), adj(adj), disc(n, -1), low(n, 0), onStack(n, false) {}
    vector<vector<int>> run() {
        for (int i = 0; i < n; i++) if (disc[i] == -1) dfs(i);
        return res;
    }
};
''',
      'python': r'''
def tarjan(n, adj):
    disc = [-1] * n
    low = [0] * n
    on_stack = [False] * n
    stack = []
    res = []
    timer = 0

    def dfs(u):
        nonlocal timer
        disc[u] = low[u] = timer
        timer += 1
        stack.append(u)
        on_stack[u] = True
        for v in adj[u]:
            if disc[v] == -1:
                dfs(v)
                low[u] = min(low[u], low[v])
            elif on_stack[v]:
                low[u] = min(low[u], disc[v])
        if low[u] == disc[u]:
            comp = []
            while True:
                w = stack.pop()
                on_stack[w] = False
                comp.append(w)
                if w == u:
                    break
            res.append(comp)

    for i in range(n):
        if disc[i] == -1:
            dfs(i)
    return res
''',
      'java': r'''
import java.util.*;

class Tarjan {
    private int n, timer = 0;
    private List<List<Integer>> adj;
    private int[] disc, low;
    private boolean[] onStack;
    private Deque<Integer> stack = new ArrayDeque<>();
    private List<List<Integer>> res = new ArrayList<>();

    Tarjan(int n, List<List<Integer>> adj) {
        this.n = n;
        this.adj = adj;
        disc = new int[n];
        low = new int[n];
        onStack = new boolean[n];
        Arrays.fill(disc, -1);
    }

    private void dfs(int u) {
        disc[u] = low[u] = timer++;
        stack.push(u);
        onStack[u] = true;
        for (int v : adj.get(u)) {
            if (disc[v] == -1) {
                dfs(v);
                low[u] = Math.min(low[u], low[v]);
            } else if (onStack[v]) {
                low[u] = Math.min(low[u], disc[v]);
            }
        }
        if (low[u] == disc[u]) {
            List<Integer> comp = new ArrayList<>();
            while (true) {
                int w = stack.pop();
                onStack[w] = false;
                comp.add(w);
                if (w == u) break;
            }
            res.add(comp);
        }
    }

    List<List<Integer>> run() {
        for (int i = 0; i < n; i++) if (disc[i] == -1) dfs(i);
        return res;
    }
}
''',
      'javascript': r'''
function tarjan(n, adj) {
  const disc = new Array(n).fill(-1);
  const low = new Array(n).fill(0);
  const onStack = new Array(n).fill(false);
  const stack = [];
  const res = [];
  let timer = 0;
  function dfs(u) {
    disc[u] = low[u] = timer++;
    stack.push(u);
    onStack[u] = true;
    for (const v of adj[u]) {
      if (disc[v] === -1) {
        dfs(v);
        low[u] = Math.min(low[u], low[v]);
      } else if (onStack[v]) {
        low[u] = Math.min(low[u], disc[v]);
      }
    }
    if (low[u] === disc[u]) {
      const comp = [];
      while (true) {
        const w = stack.pop();
        onStack[w] = false;
        comp.push(w);
        if (w === u) break;
      }
      res.push(comp);
    }
  }
  for (let i = 0; i < n; i++) {
    if (disc[i] === -1) dfs(i);
  }
  return res;
}
''',
      'go': r'''
package main

func tarjan(n int, adj [][]int) [][]int {
	disc := make([]int, n)
	low := make([]int, n)
	onStack := make([]bool, n)
	for i := range disc {
		disc[i] = -1
	}
	stack := []int{}
	timer := 0
	res := [][]int{}
	var dfs func(u int)
	dfs = func(u int) {
		disc[u] = timer
		low[u] = timer
		timer++
		stack = append(stack, u)
		onStack[u] = true
		for _, v := range adj[u] {
			if disc[v] == -1 {
				dfs(v)
				if low[v] < low[u] {
					low[u] = low[v]
				}
			} else if onStack[v] && disc[v] < low[u] {
				low[u] = disc[v]
			}
		}
		if low[u] == disc[u] {
			comp := []int{}
			for {
				w := stack[len(stack)-1]
				stack = stack[:len(stack)-1]
				onStack[w] = false
				comp = append(comp, w)
				if w == u {
					break
				}
			}
			res = append(res, comp)
		}
	}
	for i := 0; i < n; i++ {
		if disc[i] == -1 {
			dfs(i)
		}
	}
	return res
}
''',
      'php': r'''
<?php
function tarjan($n, $adj) {
    $disc = array_fill(0, $n, -1);
    $low = array_fill(0, $n, 0);
    $onStack = array_fill(0, $n, false);
    $stack = [];
    $timer = 0;
    $res = [];
    $dfs = function($u) use (&$dfs, &$disc, &$low, &$onStack, &$stack, &$timer, &$res, $adj) {
        $disc[$u] = $timer;
        $low[$u] = $timer;
        $timer++;
        $stack[] = $u;
        $onStack[$u] = true;
        foreach ($adj[$u] as $v) {
            if ($disc[$v] == -1) {
                $dfs($v);
                if ($low[$v] < $low[$u]) $low[$u] = $low[$v];
            } elseif ($onStack[$v] && $disc[$v] < $low[$u]) {
                $low[$u] = $disc[$v];
            }
        }
        if ($low[$u] == $disc[$u]) {
            $comp = [];
            while (true) {
                $w = array_pop($stack);
                $onStack[$w] = false;
                $comp[] = $w;
                if ($w == $u) break;
            }
            $res[] = $comp;
        }
    };
    for ($i = 0; $i < $n; $i++) {
        if ($disc[$i] == -1) $dfs($i);
    }
    return $res;
}
''',
      'typescript': r'''
function tarjan(n: number, adj: number[][]): number[][] {
  const disc: number[] = new Array(n).fill(-1);
  const low: number[] = new Array(n).fill(0);
  const onStack: boolean[] = new Array(n).fill(false);
  const stack: number[] = [];
  const res: number[][] = [];
  let timer = 0;
  function dfs(u: number): void {
    disc[u] = low[u] = timer++;
    stack.push(u);
    onStack[u] = true;
    for (const v of adj[u]) {
      if (disc[v] === -1) {
        dfs(v);
        low[u] = Math.min(low[u], low[v]);
      } else if (onStack[v]) {
        low[u] = Math.min(low[u], disc[v]);
      }
    }
    if (low[u] === disc[u]) {
      const comp: number[] = [];
      while (true) {
        const w = stack.pop() as number;
        onStack[w] = false;
        comp.push(w);
        if (w === u) break;
      }
      res.push(comp);
    }
  }
  for (let i = 0; i < n; i++) {
    if (disc[i] === -1) dfs(i);
  }
  return res;
}
''',
      'ruby': r'''
def tarjan(n, adj)
  disc = Array.new(n, -1)
  low = Array.new(n, 0)
  on_stack = Array.new(n, false)
  stack = []
  res = []
  timer = 0
  dfs = lambda do |u|
    disc[u] = low[u] = timer
    timer += 1
    stack.push(u)
    on_stack[u] = true
    adj[u].each do |v|
      if disc[v] == -1
        dfs.call(v)
        low[u] = low[v] if low[v] < low[u]
      elsif on_stack[v] && disc[v] < low[u]
        low[u] = disc[v]
      end
    end
    if low[u] == disc[u]
      comp = []
      loop do
        w = stack.pop
        on_stack[w] = false
        comp.push(w)
        break if w == u
      end
      res.push(comp)
    end
  end
  (0...n).each { |i| dfs.call(i) if disc[i] == -1 }
  res
end
''',
      'rust': r'''
fn tarjan(n: usize, adj: &Vec<Vec<usize>>) -> Vec<Vec<usize>> {
    let mut disc = vec![-1i32; n];
    let mut low = vec![0i32; n];
    let mut on_stack = vec![false; n];
    let mut stack: Vec<usize> = Vec::new();
    let mut res: Vec<Vec<usize>> = Vec::new();
    let mut timer = 0i32;
    fn dfs(u: usize, adj: &Vec<Vec<usize>>, disc: &mut Vec<i32>, low: &mut Vec<i32>, on_stack: &mut Vec<bool>, stack: &mut Vec<usize>, res: &mut Vec<Vec<usize>>, timer: &mut i32) {
        disc[u] = *timer;
        low[u] = *timer;
        *timer += 1;
        stack.push(u);
        on_stack[u] = true;
        for &v in &adj[u] {
            if disc[v] == -1 {
                dfs(v, adj, disc, low, on_stack, stack, res, timer);
                if low[v] < low[u] { low[u] = low[v]; }
            } else if on_stack[v] && disc[v] < low[u] {
                low[u] = disc[v];
            }
        }
        if low[u] == disc[u] {
            let mut comp = Vec::new();
            loop {
                let w = stack.pop().unwrap();
                on_stack[w] = false;
                comp.push(w);
                if w == u { break; }
            }
            res.push(comp);
        }
    }
    for i in 0..n {
        if disc[i] == -1 {
            dfs(i, adj, &mut disc, &mut low, &mut on_stack, &mut stack, &mut res, &mut timer);
        }
    }
    res
}
''',
      'kotlin': r'''
fun tarjan(n: Int, adj: List<List<Int>>): List<List<Int>> {
    val disc = IntArray(n) { -1 }
    val low = IntArray(n)
    val onStack = BooleanArray(n)
    val stack = ArrayDeque<Int>()
    val res = mutableListOf<List<Int>>()
    var timer = 0
    fun dfs(u: Int) {
        disc[u] = timer
        low[u] = timer
        timer++
        stack.addLast(u)
        onStack[u] = true
        for (v in adj[u]) {
            if (disc[v] == -1) {
                dfs(v)
                if (low[v] < low[u]) low[u] = low[v]
            } else if (onStack[v] && disc[v] < low[u]) {
                low[u] = disc[v]
            }
        }
        if (low[u] == disc[u]) {
            val comp = mutableListOf<Int>()
            while (true) {
                val w = stack.removeLast()
                onStack[w] = false
                comp.add(w)
                if (w == u) break
            }
            res.add(comp)
        }
    }
    for (i in 0 until n) {
        if (disc[i] == -1) dfs(i)
    }
    return res
}
''',
      'swift': r'''
func tarjan(_ n: Int, _ adj: [[Int]]) -> [[Int]] {
    var disc = [Int](repeating: -1, count: n)
    var low = [Int](repeating: 0, count: n)
    var onStack = [Bool](repeating: false, count: n)
    var stack = [Int]()
    var res = [[Int]]()
    var timer = 0
    func dfs(_ u: Int) {
        disc[u] = timer
        low[u] = timer
        timer += 1
        stack.append(u)
        onStack[u] = true
        for v in adj[u] {
            if disc[v] == -1 {
                dfs(v)
                if low[v] < low[u] { low[u] = low[v] }
            } else if onStack[v] && disc[v] < low[u] {
                low[u] = disc[v]
            }
        }
        if low[u] == disc[u] {
            var comp = [Int]()
            while true {
                let w = stack.removeLast()
                onStack[w] = false
                comp.append(w)
                if w == u { break }
            }
            res.append(comp)
        }
    }
    for i in 0..<n {
        if disc[i] == -1 { dfs(i) }
    }
    return res
}
''',
    },
  ),
  CodeTemplate(
    id: 'bridges-articulation-points',
    title: '桥与割点',
    english: 'Bridges and Articulation Points',
    summary: '利用 low 值找出删除后使图不连通的边和点',
    category: DemoCategory.graph,
    demoId: 'bridges-articulation-points',
    codes: <String, String>{
      'cpp': r'''
#include <vector>
#include <algorithm>
using namespace std;

struct Result { vector<pair<int,int>> bridges; vector<int> cuts; };

void dfs(int u, const vector<vector<int>>& adj, vector<int>& disc, vector<int>& low, vector<int>& parent, Result& res, int& timer) {
    disc[u] = low[u] = ++timer;
    int children = 0;
    for (int v : adj[u]) {
        if (disc[v] == 0) {
            children++;
            parent[v] = u;
            dfs(v, adj, disc, low, parent, res, timer);
            low[u] = min(low[u], low[v]);
            if (parent[u] == -1 && children > 1) res.cuts.push_back(u);
            if (parent[u] != -1 && low[v] >= disc[u]) res.cuts.push_back(u);
            if (low[v] > disc[u]) res.bridges.push_back({u, v});
        } else if (v != parent[u]) {
            low[u] = min(low[u], disc[v]);
        }
    }
}

Result bridgesAndCutPoints(int n, const vector<vector<int>>& adj) {
    vector<int> disc(n, 0), low(n, 0), parent(n, -1);
    Result res;
    int timer = 0;
    for (int i = 0; i < n; i++) if (disc[i] == 0) dfs(i, adj, disc, low, parent, res, timer);
    return res;
}
''',
      'python': r'''
def bridges_and_cut_points(n, adj):
    disc = [0] * n
    low = [0] * n
    parent = [-1] * n
    bridges = []
    cuts = []
    timer = 0

    def dfs(u):
        nonlocal timer
        timer += 1
        disc[u] = low[u] = timer
        children = 0
        for v in adj[u]:
            if disc[v] == 0:
                children += 1
                parent[v] = u
                dfs(v)
                low[u] = min(low[u], low[v])
                if parent[u] == -1 and children > 1:
                    cuts.append(u)
                if parent[u] != -1 and low[v] >= disc[u]:
                    cuts.append(u)
                if low[v] > disc[u]:
                    bridges.append((u, v))
            elif v != parent[u]:
                low[u] = min(low[u], disc[v])

    for i in range(n):
        if disc[i] == 0:
            dfs(i)
    return bridges, cuts
''',
      'java': r'''
import java.util.*;

public class BridgesAndCutPoints {
    private int timer = 0;
    private int[] disc, low, parent;
    private List<int[]> bridges = new ArrayList<>();
    private List<Integer> cuts = new ArrayList<>();

    public void dfs(int u, List<List<Integer>> adj) {
        disc[u] = low[u] = ++timer;
        int children = 0;
        for (int v : adj.get(u)) {
            if (disc[v] == 0) {
                children++;
                parent[v] = u;
                dfs(v, adj);
                low[u] = Math.min(low[u], low[v]);
                if (parent[u] == -1 && children > 1) cuts.add(u);
                if (parent[u] != -1 && low[v] >= disc[u]) cuts.add(u);
                if (low[v] > disc[u]) bridges.add(new int[]{u, v});
            } else if (v != parent[u]) {
                low[u] = Math.min(low[u], disc[v]);
            }
        }
    }

    public void solve(int n, List<List<Integer>> adj) {
        disc = new int[n];
        low = new int[n];
        parent = new int[n];
        Arrays.fill(parent, -1);
        for (int i = 0; i < n; i++) if (disc[i] == 0) dfs(i, adj);
    }
}
''',
      'javascript': r'''
function bridgesAndCutPoints(n, adj) {
  const disc = new Array(n).fill(0);
  const low = new Array(n).fill(0);
  const parent = new Array(n).fill(-1);
  const bridges = [];
  const cuts = [];
  let timer = 0;
  function dfs(u) {
    disc[u] = low[u] = ++timer;
    let children = 0;
    for (const v of adj[u]) {
      if (disc[v] === 0) {
        children++;
        parent[v] = u;
        dfs(v);
        low[u] = Math.min(low[u], low[v]);
        if (parent[u] === -1 && children > 1) cuts.push(u);
        if (parent[u] !== -1 && low[v] >= disc[u]) cuts.push(u);
        if (low[v] > disc[u]) bridges.push([u, v]);
      } else if (v !== parent[u]) {
        low[u] = Math.min(low[u], disc[v]);
      }
    }
  }
  for (let i = 0; i < n; i++) if (disc[i] === 0) dfs(i);
  return { bridges, cuts };
}
''',
      'go': r'''
package main

func bridgesAndCutPoints(n int, adj [][]int) ([]int, []int) {
	disc := make([]int, n)
	low := make([]int, n)
	parent := make([]int, n)
	for i := range parent {
		parent[i] = -1
	}
	var bridges, cuts []int
	timer := 0
	var dfs func(u int)
	dfs = func(u int) {
		timer++
		disc[u] = timer
		low[u] = timer
		children := 0
		for _, v := range adj[u] {
			if disc[v] == 0 {
				children++
				parent[v] = u
				dfs(v)
				if low[v] < low[u] {
					low[u] = low[v]
				}
				if parent[u] == -1 && children > 1 {
					cuts = append(cuts, u)
				}
				if parent[u] != -1 && low[v] >= disc[u] {
					cuts = append(cuts, u)
				}
				if low[v] > disc[u] {
					bridges = append(bridges, u*n+v)
				}
			} else if v != parent[u] && disc[v] < low[u] {
				low[u] = disc[v]
			}
		}
	}
	for i := 0; i < n; i++ {
		if disc[i] == 0 {
			dfs(i)
		}
	}
	return bridges, cuts
}
''',
      'php': r'''
<?php
function bridgesAndCutPoints($n, $adj) {
    $disc = array_fill(0, $n, 0);
    $low = array_fill(0, $n, 0);
    $parent = array_fill(0, $n, -1);
    $bridges = [];
    $cuts = [];
    $timer = 0;
    $dfs = function ($u) use (&$dfs, &$disc, &$low, &$parent, &$bridges, &$cuts, &$timer, $adj) {
        $timer++;
        $disc[$u] = $timer;
        $low[$u] = $timer;
        $children = 0;
        foreach ($adj[$u] as $v) {
            if ($disc[$v] == 0) {
                $children++;
                $parent[$v] = $u;
                $dfs($v);
                $low[$u] = min($low[$u], $low[$v]);
                if ($parent[$u] == -1 && $children > 1) $cuts[] = $u;
                if ($parent[$u] != -1 && $low[$v] >= $disc[$u]) $cuts[] = $u;
                if ($low[$v] > $disc[$u]) $bridges[] = [$u, $v];
            } elseif ($v != $parent[$u]) {
                $low[$u] = min($low[$u], $disc[$v]);
            }
        }
    };
    for ($i = 0; $i < $n; $i++) {
        if ($disc[$i] == 0) $dfs($i);
    }
    return ['bridges' => $bridges, 'cuts' => $cuts];
}
''',
      'typescript': r'''
function bridgesAndCutPoints(n: number, adj: number[][]): { bridges: number[][]; cuts: number[] } {
  const disc: number[] = new Array(n).fill(0);
  const low: number[] = new Array(n).fill(0);
  const parent: number[] = new Array(n).fill(-1);
  const bridges: number[][] = [];
  const cuts: number[] = [];
  let timer = 0;
  function dfs(u: number): void {
    disc[u] = low[u] = ++timer;
    let children = 0;
    for (const v of adj[u]) {
      if (disc[v] === 0) {
        children++;
        parent[v] = u;
        dfs(v);
        low[u] = Math.min(low[u], low[v]);
        if (parent[u] === -1 && children > 1) cuts.push(u);
        if (parent[u] !== -1 && low[v] >= disc[u]) cuts.push(u);
        if (low[v] > disc[u]) bridges.push([u, v]);
      } else if (v !== parent[u]) {
        low[u] = Math.min(low[u], disc[v]);
      }
    }
  }
  for (let i = 0; i < n; i++) if (disc[i] === 0) dfs(i);
  return { bridges, cuts };
}
''',
      'ruby': r'''
def bridges_and_cut_points(n, adj)
  disc = Array.new(n, 0)
  low = Array.new(n, 0)
  parent = Array.new(n, -1)
  bridges = []
  cuts = []
  timer = 0
  dfs = lambda do |u|
    timer += 1
    disc[u] = low[u] = timer
    children = 0
    adj[u].each do |v|
      if disc[v] == 0
        children += 1
        parent[v] = u
        dfs.call(v)
        low[u] = [low[u], low[v]].min
        cuts << u if parent[u] == -1 && children > 1
        cuts << u if parent[u] != -1 && low[v] >= disc[u]
        bridges << [u, v] if low[v] > disc[u]
      elsif v != parent[u]
        low[u] = [low[u], disc[v]].min
      end
    end
  end
  n.times { |i| dfs.call(i) if disc[i] == 0 }
  { bridges: bridges, cuts: cuts }
end
''',
      'rust': r'''
fn bridges_and_cut_points(n: usize, adj: &Vec<Vec<usize>>) -> (Vec<(usize, usize)>, Vec<usize>) {
    let mut disc = vec![0usize; n];
    let mut low = vec![0usize; n];
    let mut parent = vec![usize::MAX; n];
    let mut bridges = Vec::new();
    let mut cuts = Vec::new();
    let mut timer = 0usize;
    fn dfs(u: usize, adj: &Vec<Vec<usize>>, disc: &mut Vec<usize>, low: &mut Vec<usize>, parent: &mut Vec<usize>, bridges: &mut Vec<(usize, usize)>, cuts: &mut Vec<usize>, timer: &mut usize) {
        *timer += 1;
        disc[u] = *timer;
        low[u] = *timer;
        let mut children = 0;
        for &v in &adj[u] {
            if disc[v] == 0 {
                children += 1;
                parent[v] = u;
                dfs(v, adj, disc, low, parent, bridges, cuts, timer);
                low[u] = low[u].min(low[v]);
                if parent[u] == usize::MAX && children > 1 { cuts.push(u); }
                if parent[u] != usize::MAX && low[v] >= disc[u] { cuts.push(u); }
                if low[v] > disc[u] { bridges.push((u, v)); }
            } else if v != parent[u] {
                low[u] = low[u].min(disc[v]);
            }
        }
    }
    for i in 0..n {
        if disc[i] == 0 { dfs(i, adj, &mut disc, &mut low, &mut parent, &mut bridges, &mut cuts, &mut timer); }
    }
    (bridges, cuts)
}
''',
      'kotlin': r'''
fun bridgesAndCutPoints(n: Int, adj: List<List<Int>>): Pair<List<Pair<Int, Int>>, List<Int>> {
    val disc = IntArray(n)
    val low = IntArray(n)
    val parent = IntArray(n) { -1 }
    val bridges = mutableListOf<Pair<Int, Int>>()
    val cuts = mutableListOf<Int>()
    var timer = 0
    fun dfs(u: Int) {
        disc[u] = ++timer
        low[u] = timer
        var children = 0
        for (v in adj[u]) {
            if (disc[v] == 0) {
                children++
                parent[v] = u
                dfs(v)
                low[u] = minOf(low[u], low[v])
                if (parent[u] == -1 && children > 1) cuts.add(u)
                if (parent[u] != -1 && low[v] >= disc[u]) cuts.add(u)
                if (low[v] > disc[u]) bridges.add(u to v)
            } else if (v != parent[u]) {
                low[u] = minOf(low[u], disc[v])
            }
        }
    }
    for (i in 0 until n) if (disc[i] == 0) dfs(i)
    return bridges to cuts
}
''',
      'swift': r'''
func bridgesAndCutPoints(_ n: Int, _ adj: [[Int]]) -> (bridges: [(Int, Int)], cuts: [Int]) {
    var disc = [Int](repeating: 0, count: n)
    var low = [Int](repeating: 0, count: n)
    var parent = [Int](repeating: -1, count: n)
    var bridges: [(Int, Int)] = []
    var cuts: [Int] = []
    var timer = 0
    func dfs(_ u: Int) {
        timer += 1
        disc[u] = timer
        low[u] = timer
        var children = 0
        for v in adj[u] {
            if disc[v] == 0 {
                children += 1
                parent[v] = u
                dfs(v)
                low[u] = min(low[u], low[v])
                if parent[u] == -1 && children > 1 { cuts.append(u) }
                if parent[u] != -1 && low[v] >= disc[u] { cuts.append(u) }
                if low[v] > disc[u] { bridges.append((u, v)) }
            } else if v != parent[u] {
                low[u] = min(low[u], disc[v])
            }
        }
    }
    for i in 0..<n where disc[i] == 0 { dfs(i) }
    return (bridges, cuts)
}
''',
    },
  ),
  CodeTemplate(
    id: 'lowest-common-ancestor',
    title: '最近公共祖先',
    english: 'Lowest Common Ancestor',
    summary: '逐层向上移动深度较大的节点直到两者相遇',
    category: DemoCategory.graph,
    demoId: 'lowest-common-ancestor',
    codes: <String, String>{
      'cpp': r'''
#include <vector>
using namespace std;

int lca(const vector<int>& parent, const vector<int>& depth, int a, int b) {
    while (depth[a] > depth[b]) a = parent[a];
    while (depth[b] > depth[a]) b = parent[b];
    while (a != b) {
        a = parent[a];
        b = parent[b];
    }
    return a;
}

vector<int> buildDepth(const vector<int>& parent) {
    vector<int> depth(parent.size(), 0);
    for (int i = 0; i < (int)parent.size(); i++) {
        if (parent[i] != -1) depth[i] = depth[parent[i]] + 1;
    }
    return depth;
}
''',
      'python': r'''
def lca(parent, depth, a, b):
    while depth[a] > depth[b]:
        a = parent[a]
    while depth[b] > depth[a]:
        b = parent[b]
    while a != b:
        a = parent[a]
        b = parent[b]
    return a


def build_depth(parent):
    depth = [0] * len(parent)
    for i, p in enumerate(parent):
        if p != -1:
            depth[i] = depth[p] + 1
    return depth
''',
      'java': r'''
class LCA {
    static int lca(int[] parent, int[] depth, int a, int b) {
        while (depth[a] > depth[b]) a = parent[a];
        while (depth[b] > depth[a]) b = parent[b];
        while (a != b) {
            a = parent[a];
            b = parent[b];
        }
        return a;
    }

    static int[] buildDepth(int[] parent) {
        int[] depth = new int[parent.length];
        for (int i = 0; i < parent.length; i++) {
            if (parent[i] != -1) depth[i] = depth[parent[i]] + 1;
        }
        return depth;
    }
}
''',
      'javascript': r'''
function lca(parent, depth, a, b) {
  while (depth[a] > depth[b]) a = parent[a];
  while (depth[b] > depth[a]) b = parent[b];
  while (a !== b) {
    a = parent[a];
    b = parent[b];
  }
  return a;
}

function buildDepth(parent) {
  const depth = new Array(parent.length).fill(0);
  for (let i = 0; i < parent.length; i++) {
    if (parent[i] !== -1) depth[i] = depth[parent[i]] + 1;
  }
  return depth;
}
''',
      'go': r'''
package main

func lca(parent []int, depth []int, a int, b int) int {
	for depth[a] > depth[b] {
		a = parent[a]
	}
	for depth[b] > depth[a] {
		b = parent[b]
	}
	for a != b {
		a = parent[a]
		b = parent[b]
	}
	return a
}

func buildDepth(parent []int) []int {
	n := len(parent)
	depth := make([]int, n)
	for i := 0; i < n; i++ {
		if parent[i] == -1 {
			depth[i] = 0
		} else {
			depth[i] = depth[parent[i]] + 1
		}
	}
	return depth
}
''',
      'php': r'''
<?php
function lca($parent, $depth, $a, $b) {
    while ($depth[$a] > $depth[$b]) {
        $a = $parent[$a];
    }
    while ($depth[$b] > $depth[$a]) {
        $b = $parent[$b];
    }
    while ($a !== $b) {
        $a = $parent[$a];
        $b = $parent[$b];
    }
    return $a;
}

function buildDepth($parent) {
    $n = count($parent);
    $depth = array_fill(0, $n, 0);
    for ($i = 0; $i < $n; $i++) {
        if ($parent[$i] !== -1) {
            $depth[$i] = $depth[$parent[$i]] + 1;
        }
    }
    return $depth;
}
''',
      'typescript': r'''
function lca(parent: number[], depth: number[], a: number, b: number): number {
  while (depth[a] > depth[b]) a = parent[a];
  while (depth[b] > depth[a]) b = parent[b];
  while (a !== b) {
    a = parent[a];
    b = parent[b];
  }
  return a;
}

function buildDepth(parent: number[]): number[] {
  const depth: number[] = new Array(parent.length).fill(0);
  for (let i = 0; i < parent.length; i++) {
    if (parent[i] !== -1) depth[i] = depth[parent[i]] + 1;
  }
  return depth;
}
''',
      'ruby': r'''
def lca(parent, depth, a, b)
  while depth[a] > depth[b]
    a = parent[a]
  end
  while depth[b] > depth[a]
    b = parent[b]
  end
  while a != b
    a = parent[a]
    b = parent[b]
  end
  a
end

def build_depth(parent)
  depth = Array.new(parent.length, 0)
  parent.each_index do |i|
    depth[i] = depth[parent[i]] + 1 if parent[i] != -1
  end
  depth
end
''',
      'rust': r'''
fn lca(parent: &[i32], depth: &[i32], mut a: usize, mut b: usize) -> usize {
    while depth[a] > depth[b] {
        a = parent[a] as usize;
    }
    while depth[b] > depth[a] {
        b = parent[b] as usize;
    }
    while a != b {
        a = parent[a] as usize;
        b = parent[b] as usize;
    }
    a
}

fn build_depth(parent: &[i32]) -> Vec<i32> {
    let mut depth = vec![0; parent.len()];
    for i in 0..parent.len() {
        if parent[i] != -1 {
            depth[i] = depth[parent[i] as usize] + 1;
        }
    }
    depth
}
''',
      'kotlin': r'''
fun lca(parent: IntArray, depth: IntArray, a0: Int, b0: Int): Int {
    var a = a0
    var b = b0
    while (depth[a] > depth[b]) a = parent[a]
    while (depth[b] > depth[a]) b = parent[b]
    while (a != b) {
        a = parent[a]
        b = parent[b]
    }
    return a
}

fun buildDepth(parent: IntArray): IntArray {
    val depth = IntArray(parent.size)
    for (i in parent.indices) {
        if (parent[i] != -1) depth[i] = depth[parent[i]] + 1
    }
    return depth
}
''',
      'swift': r'''
func lca(_ parent: [Int], _ depth: [Int], _ a0: Int, _ b0: Int) -> Int {
    var a = a0
    var b = b0
    while depth[a] > depth[b] { a = parent[a] }
    while depth[b] > depth[a] { b = parent[b] }
    while a != b {
        a = parent[a]
        b = parent[b]
    }
    return a
}

func buildDepth(_ parent: [Int]) -> [Int] {
    var depth = [Int](repeating: 0, count: parent.count)
    for i in 0..<parent.count {
        if parent[i] != -1 { depth[i] = depth[parent[i]] + 1 }
    }
    return depth
}
''',
    },
  ),
  CodeTemplate(
    id: 'page-rank',
    title: 'PageRank',
    english: 'PageRank',
    summary: '按入链数量与来源权重迭代更新网页排名',
    category: DemoCategory.graph,
    demoId: 'page-rank',
    codes: <String, String>{
      'cpp': r'''
#include <vector>
using namespace std;

vector<double> pageRank(const vector<vector<int>>& adj, int n, double d = 0.85, int iters = 20) {
    vector<double> rank(n, 1.0 / n);
    for (int it = 0; it < iters; it++) {
        vector<double> next(n, (1.0 - d) / n);
        for (int u = 0; u < n; u++) {
            int deg = (int)adj[u].size();
            if (deg == 0) {
                for (int v = 0; v < n; v++) next[v] += d * rank[u] / n;
                continue;
            }
            double share = d * rank[u] / deg;
            for (int v : adj[u]) next[v] += share;
        }
        rank = next;
    }
    return rank;
}
''',
      'python': r'''
def page_rank(adj, n, d=0.85, iters=20):
    rank = [1.0 / n] * n
    for _ in range(iters):
        nxt = [(1.0 - d) / n] * n
        for u in range(n):
            deg = len(adj[u])
            if deg == 0:
                for v in range(n):
                    nxt[v] += d * rank[u] / n
                continue
            share = d * rank[u] / deg
            for v in adj[u]:
                nxt[v] += share
        rank = nxt
    return rank
''',
      'java': r'''
public class PageRank {
    public static double[] pageRank(int[][] adj, int n, double d, int iters) {
        double[] rank = new double[n];
        for (int i = 0; i < n; i++) rank[i] = 1.0 / n;
        for (int it = 0; it < iters; it++) {
            double[] next = new double[n];
            for (int i = 0; i < n; i++) next[i] = (1.0 - d) / n;
            for (int u = 0; u < n; u++) {
                int deg = adj[u].length;
                if (deg == 0) {
                    for (int v = 0; v < n; v++) next[v] += d * rank[u] / n;
                    continue;
                }
                double share = d * rank[u] / deg;
                for (int v : adj[u]) next[v] += share;
            }
            rank = next;
        }
        return rank;
    }
}
''',
      'javascript': r'''
function pageRank(adj, n, d = 0.85, iters = 20) {
  let rank = new Array(n).fill(1 / n);
  for (let it = 0; it < iters; it++) {
    const next = new Array(n).fill((1 - d) / n);
    for (let u = 0; u < n; u++) {
      const deg = adj[u].length;
      if (deg === 0) {
        for (let v = 0; v < n; v++) next[v] += (d * rank[u]) / n;
        continue;
      }
      const share = (d * rank[u]) / deg;
      for (const v of adj[u]) next[v] += share;
    }
    rank = next;
  }
  return rank;
}
''',
      'go': r'''
package main

func PageRank(adj [][]int, n int, d float64, iters int) []float64 {
	rank := make([]float64, n)
	for i := range rank {
		rank[i] = 1.0 / float64(n)
	}
	for it := 0; it < iters; it++ {
		next := make([]float64, n)
		for i := 0; i < n; i++ {
			next[i] = (1 - d) / float64(n)
		}
		for u := 0; u < n; u++ {
			if len(adj[u]) == 0 {
				for v := 0; v < n; v++ {
					next[v] += d * rank[u] / float64(n)
				}
				continue
			}
			share := d * rank[u] / float64(len(adj[u]))
			for _, v := range adj[u] {
				next[v] += share
			}
		}
		rank = next
	}
	return rank
}
''',
      'php': r'''
<?php
function pageRank(array $adj, int $n, float $d = 0.85, int $iters = 20): array {
    $rank = array_fill(0, $n, 1.0 / $n);
    for ($it = 0; $it < $iters; $it++) {
        $next = array_fill(0, $n, (1 - $d) / $n);
        for ($u = 0; $u < $n; $u++) {
            $deg = count($adj[$u]);
            if ($deg === 0) {
                for ($v = 0; $v < $n; $v++) {
                    $next[$v] += $d * $rank[$u] / $n;
                }
                continue;
            }
            $share = $d * $rank[$u] / $deg;
            foreach ($adj[$u] as $v) {
                $next[$v] += $share;
            }
        }
        $rank = $next;
    }
    return $rank;
}
''',
      'typescript': r'''
function pageRank(adj: number[][], n: number, d = 0.85, iters = 20): number[] {
  let rank: number[] = new Array(n).fill(1 / n);
  for (let it = 0; it < iters; it++) {
    const next: number[] = new Array(n).fill((1 - d) / n);
    for (let u = 0; u < n; u++) {
      const deg = adj[u].length;
      if (deg === 0) {
        for (let v = 0; v < n; v++) next[v] += (d * rank[u]) / n;
        continue;
      }
      const share = (d * rank[u]) / deg;
      for (const v of adj[u]) next[v] += share;
    }
    rank = next;
  }
  return rank;
}
''',
      'ruby': r'''
def page_rank(adj, n, d = 0.85, iters = 20)
  rank = Array.new(n, 1.0 / n)
  iters.times do
    nxt = Array.new(n, (1 - d) / n)
    n.times do |u|
      deg = adj[u].length
      if deg == 0
        n.times { |v| nxt[v] += d * rank[u] / n }
        next
      end
      share = d * rank[u] / deg
      adj[u].each { |v| nxt[v] += share }
    end
    rank = nxt
  end
  rank
end
''',
      'rust': r'''
fn page_rank(adj: &Vec<Vec<usize>>, n: usize, d: f64, iters: usize) -> Vec<f64> {
    let mut rank = vec![1.0 / n as f64; n];
    for _ in 0..iters {
        let mut next = vec![(1.0 - d) / n as f64; n];
        for u in 0..n {
            let deg = adj[u].len();
            if deg == 0 {
                for v in 0..n {
                    next[v] += d * rank[u] / n as f64;
                }
                continue;
            }
            let share = d * rank[u] / deg as f64;
            for &v in &adj[u] {
                next[v] += share;
            }
        }
        rank = next;
    }
    rank
}
''',
      'kotlin': r'''
fun pageRank(adj: List<List<Int>>, n: Int, d: Double = 0.85, iters: Int = 20): DoubleArray {
    var rank = DoubleArray(n) { 1.0 / n }
    repeat(iters) {
        val next = DoubleArray(n) { (1.0 - d) / n }
        for (u in 0 until n) {
            val deg = adj[u].size
            if (deg == 0) {
                for (v in 0 until n) next[v] += d * rank[u] / n
                continue
            }
            val share = d * rank[u] / deg
            for (v in adj[u]) next[v] += share
        }
        rank = next
    }
    return rank
}
''',
      'swift': r'''
func pageRank(_ adj: [[Int]], _ n: Int, _ d: Double = 0.85, _ iters: Int = 20) -> [Double] {
    var rank = [Double](repeating: 1.0 / Double(n), count: n)
    for _ in 0..<iters {
        var next = [Double](repeating: (1.0 - d) / Double(n), count: n)
        for u in 0..<n {
            let deg = adj[u].count
            if deg == 0 {
                for v in 0..<n { next[v] += d * rank[u] / Double(n) }
                continue
            }
            let share = d * rank[u] / Double(deg)
            for v in adj[u] { next[v] += share }
        }
        rank = next
    }
    return rank
}
''',
    },
  ),
  CodeTemplate(
    id: 'longest-common-substring',
    title: '最长公共子串',
    english: 'Longest Common Substring',
    summary: '二维 DP 找在两个字符串中都连续出现的最长子串',
    category: DemoCategory.string,
    demoId: 'longest-common-substring',
    codes: <String, String>{
      'cpp': r'''
#include <string>
#include <vector>
#include <utility>

std::pair<int, std::string> longestCommonSubstring(const std::string& a, const std::string& b) {
    int m = (int)a.size(), n = (int)b.size();
    std::vector<std::vector<int>> dp(m + 1, std::vector<int>(n + 1, 0));
    int best = 0, end = 0;
    for (int i = 1; i <= m; ++i) {
        for (int j = 1; j <= n; ++j) {
            if (a[i - 1] == b[j - 1]) {
                dp[i][j] = dp[i - 1][j - 1] + 1;
                if (dp[i][j] > best) {
                    best = dp[i][j];
                    end = i;
                }
            }
        }
    }
    return {best, a.substr(end - best, best)};
}
''',
      'python': r'''
def longest_common_substring(a, b):
    m, n = len(a), len(b)
    dp = [[0] * (n + 1) for _ in range(m + 1)]
    best = 0
    end = 0
    for i in range(1, m + 1):
        for j in range(1, n + 1):
            if a[i - 1] == b[j - 1]:
                dp[i][j] = dp[i - 1][j - 1] + 1
                if dp[i][j] > best:
                    best = dp[i][j]
                    end = i
    return best, a[end - best:end]
''',
      'java': r'''
public class LongestCommonSubstring {
    public static String solve(String a, String b) {
        int m = a.length(), n = b.length();
        int[][] dp = new int[m + 1][n + 1];
        int best = 0, end = 0;
        for (int i = 1; i <= m; i++) {
            for (int j = 1; j <= n; j++) {
                if (a.charAt(i - 1) == b.charAt(j - 1)) {
                    dp[i][j] = dp[i - 1][j - 1] + 1;
                    if (dp[i][j] > best) {
                        best = dp[i][j];
                        end = i;
                    }
                }
            }
        }
        return a.substring(end - best, end);
    }
}
''',
      'javascript': r'''
function longestCommonSubstring(a, b) {
  const m = a.length, n = b.length;
  const dp = Array.from({ length: m + 1 }, () => new Array(n + 1).fill(0));
  let best = 0, end = 0;
  for (let i = 1; i <= m; i++) {
    for (let j = 1; j <= n; j++) {
      if (a[i - 1] === b[j - 1]) {
        dp[i][j] = dp[i - 1][j - 1] + 1;
        if (dp[i][j] > best) {
          best = dp[i][j];
          end = i;
        }
      }
    }
  }
  return { length: best, substring: a.slice(end - best, end) };
}
''',
      'go': r'''
package main

func longestCommonSubstring(a, b string) (int, string) {
	m, n := len(a), len(b)
	dp := make([][]int, m+1)
	for i := range dp {
		dp[i] = make([]int, n+1)
	}
	best, end := 0, 0
	for i := 1; i <= m; i++ {
		for j := 1; j <= n; j++ {
			if a[i-1] == b[j-1] {
				dp[i][j] = dp[i-1][j-1] + 1
				if dp[i][j] > best {
					best = dp[i][j]
					end = i
				}
			}
		}
	}
	return best, a[end-best : end]
}
''',
      'php': r'''
<?php
function longestCommonSubstring($a, $b) {
    $m = strlen($a);
    $n = strlen($b);
    $dp = array_fill(0, $m + 1, array_fill(0, $n + 1, 0));
    $best = 0;
    $end = 0;
    for ($i = 1; $i <= $m; $i++) {
        for ($j = 1; $j <= $n; $j++) {
            if ($a[$i - 1] === $b[$j - 1]) {
                $dp[$i][$j] = $dp[$i - 1][$j - 1] + 1;
                if ($dp[$i][$j] > $best) {
                    $best = $dp[$i][$j];
                    $end = $i;
                }
            }
        }
    }
    return [$best, substr($a, $end - $best, $best)];
}
''',
      'typescript': r'''
function longestCommonSubstring(a: string, b: string): { length: number; substring: string } {
  const m = a.length, n = b.length;
  const dp: number[][] = Array.from({ length: m + 1 }, () => new Array<number>(n + 1).fill(0));
  let best = 0, end = 0;
  for (let i = 1; i <= m; i++) {
    for (let j = 1; j <= n; j++) {
      if (a[i - 1] === b[j - 1]) {
        dp[i][j] = dp[i - 1][j - 1] + 1;
        if (dp[i][j] > best) {
          best = dp[i][j];
          end = i;
        }
      }
    }
  }
  return { length: best, substring: a.slice(end - best, end) };
}
''',
      'ruby': r'''
def longest_common_substring(a, b)
  m = a.length
  n = b.length
  dp = Array.new(m + 1) { Array.new(n + 1, 0) }
  best = 0
  end_idx = 0
  (1..m).each do |i|
    (1..n).each do |j|
      if a[i - 1] == b[j - 1]
        dp[i][j] = dp[i - 1][j - 1] + 1
        if dp[i][j] > best
          best = dp[i][j]
          end_idx = i
        end
      end
    end
  end
  [best, a[end_idx - best, best]]
end
''',
      'rust': r'''
fn longest_common_substring(a: &str, b: &str) -> (usize, String) {
    let ab: Vec<char> = a.chars().collect();
    let bb: Vec<char> = b.chars().collect();
    let m = ab.len();
    let n = bb.len();
    let mut dp = vec![vec![0usize; n + 1]; m + 1];
    let mut best = 0usize;
    let mut end = 0usize;
    for i in 1..=m {
        for j in 1..=n {
            if ab[i - 1] == bb[j - 1] {
                dp[i][j] = dp[i - 1][j - 1] + 1;
                if dp[i][j] > best {
                    best = dp[i][j];
                    end = i;
                }
            }
        }
    }
    let sub: String = ab[end - best..end].iter().collect();
    (best, sub)
}
''',
      'kotlin': r'''
fun longestCommonSubstring(a: String, b: String): Pair<Int, String> {
    val m = a.length
    val n = b.length
    val dp = Array(m + 1) { IntArray(n + 1) }
    var best = 0
    var end = 0
    for (i in 1..m) {
        for (j in 1..n) {
            if (a[i - 1] == b[j - 1]) {
                dp[i][j] = dp[i - 1][j - 1] + 1
                if (dp[i][j] > best) {
                    best = dp[i][j]
                    end = i
                }
            }
        }
    }
    return Pair(best, a.substring(end - best, end))
}
''',
      'swift': r'''
func longestCommonSubstring(_ a: String, _ b: String) -> (Int, String) {
    let ac = Array(a), bc = Array(b)
    let m = ac.count, n = bc.count
    var dp = Array(repeating: Array(repeating: 0, count: n + 1), count: m + 1)
    var best = 0, end = 0
    for i in 1...max(m, 1) where i <= m {
        for j in 1...max(n, 1) where j <= n {
            if ac[i - 1] == bc[j - 1] {
                dp[i][j] = dp[i - 1][j - 1] + 1
                if dp[i][j] > best {
                    best = dp[i][j]
                    end = i
                }
            }
        }
    }
    let sub = String(ac[(end - best)..<end])
    return (best, sub)
}
''',
    },
  ),
  CodeTemplate(
    id: 'rabin-karp',
    title: 'Rabin-Karp 字符串匹配',
    english: 'Rabin-Karp String Matching',
    summary: '滚动哈希快速筛选候选窗口，再验证字符',
    category: DemoCategory.string,
    demoId: 'rabin-karp',
    codes: <String, String>{
      'cpp': r'''
#include <vector>
#include <string>
using namespace std;

vector<int> rabinKarp(const string& text, const string& pattern) {
    int m = pattern.size(), n = text.size();
    vector<int> res;
    if (m == 0 || m > n) return res;
    const long long base = 256, mod = 1000000007;
    long long h = 1;
    for (int i = 0; i < m - 1; i++) h = h * base % mod;
    long long ph = 0, th = 0;
    for (int i = 0; i < m; i++) {
        ph = (ph * base + (unsigned char)pattern[i]) % mod;
        th = (th * base + (unsigned char)text[i]) % mod;
    }
    for (int i = 0; i + m <= n; i++) {
        if (ph == th) {
            bool ok = true;
            for (int j = 0; j < m; j++) {
                if (text[i + j] != pattern[j]) { ok = false; break; }
            }
            if (ok) res.push_back(i);
        }
        if (i + m < n) {
            th = (th - (unsigned char)text[i] * h % mod + mod) % mod;
            th = (th * base + (unsigned char)text[i + m]) % mod;
        }
    }
    return res;
}
''',
      'python': r'''
def rabin_karp(text, pattern):
    m, n = len(pattern), len(text)
    if m == 0 or m > n:
        return []
    base, mod = 256, 1000000007
    h = 1
    for _ in range(m - 1):
        h = h * base % mod
    ph = th = 0
    for i in range(m):
        ph = (ph * base + ord(pattern[i])) % mod
        th = (th * base + ord(text[i])) % mod
    res = []
    for i in range(n - m + 1):
        if ph == th and text[i:i + m] == pattern:
            res.append(i)
        if i + m < n:
            th = (th - ord(text[i]) * h % mod + mod) % mod
            th = (th * base + ord(text[i + m])) % mod
    return res
''',
      'java': r'''
import java.util.ArrayList;
import java.util.List;

public class RabinKarp {
    public static List<Integer> search(String text, String pattern) {
        int m = pattern.length(), n = text.length();
        List<Integer> res = new ArrayList<>();
        if (m == 0 || m > n) return res;
        long base = 256, mod = 1000000007L;
        long h = 1;
        for (int i = 0; i < m - 1; i++) h = h * base % mod;
        long ph = 0, th = 0;
        for (int i = 0; i < m; i++) {
            ph = (ph * base + pattern.charAt(i)) % mod;
            th = (th * base + text.charAt(i)) % mod;
        }
        for (int i = 0; i + m <= n; i++) {
            if (ph == th) {
                boolean ok = true;
                for (int j = 0; j < m; j++) {
                    if (text.charAt(i + j) != pattern.charAt(j)) { ok = false; break; }
                }
                if (ok) res.add(i);
            }
            if (i + m < n) {
                th = (th - text.charAt(i) * h % mod + mod) % mod;
                th = (th * base + text.charAt(i + m)) % mod;
            }
        }
        return res;
    }
}
''',
      'javascript': r'''
function rabinKarp(text, pattern) {
  const m = pattern.length, n = text.length;
  if (m === 0 || m > n) return [];
  const base = 256, mod = 1000000007;
  let h = 1;
  for (let i = 0; i < m - 1; i++) h = (h * base) % mod;
  let ph = 0, th = 0;
  for (let i = 0; i < m; i++) {
    ph = (ph * base + pattern.charCodeAt(i)) % mod;
    th = (th * base + text.charCodeAt(i)) % mod;
  }
  const res = [];
  for (let i = 0; i + m <= n; i++) {
    if (ph === th) {
      let ok = true;
      for (let j = 0; j < m; j++) {
        if (text[i + j] !== pattern[j]) { ok = false; break; }
      }
      if (ok) res.push(i);
    }
    if (i + m < n) {
      th = (th - text.charCodeAt(i) * h % mod + mod) % mod;
      th = (th * base + text.charCodeAt(i + m)) % mod;
    }
  }
  return res;
}
''',
      'go': r'''
package main

func rabinKarp(text, pattern string) []int {
	m, n := len(pattern), len(text)
	if m == 0 || m > n {
		return nil
	}
	const base, mod = 256, 1000000007
	h := 1
	for i := 0; i < m-1; i++ {
		h = h * base % mod
	}
	var ph, th int
	for i := 0; i < m; i++ {
		ph = (ph*base + int(pattern[i])) % mod
		th = (th*base + int(text[i])) % mod
	}
	var res []int
	for i := 0; i+m <= n; i++ {
		if ph == th {
			ok := true
			for j := 0; j < m; j++ {
				if text[i+j] != pattern[j] {
					ok = false
					break
				}
			}
			if ok {
				res = append(res, i)
			}
		}
		if i+m < n {
			th = (th - int(text[i])*h%mod + mod) % mod
			th = (th*base + int(text[i+m])) % mod
		}
	}
	return res
}
''',
      'php': r'''
<?php
function rabinKarp($text, $pattern) {
    $m = strlen($pattern);
    $n = strlen($text);
    if ($m == 0 || $m > $n) return [];
    $base = 256;
    $mod = 1000000007;
    $h = 1;
    for ($i = 0; $i < $m - 1; $i++) $h = ($h * $base) % $mod;
    $ph = 0;
    $th = 0;
    for ($i = 0; $i < $m; $i++) {
        $ph = ($ph * $base + ord($pattern[$i])) % $mod;
        $th = ($th * $base + ord($text[$i])) % $mod;
    }
    $res = [];
    for ($i = 0; $i + $m <= $n; $i++) {
        if ($ph == $th) {
            $ok = true;
            for ($j = 0; $j < $m; $j++) {
                if ($text[$i + $j] != $pattern[$j]) { $ok = false; break; }
            }
            if ($ok) $res[] = $i;
        }
        if ($i + $m < $n) {
            $th = ($th - ord($text[$i]) * $h % $mod + $mod) % $mod;
            $th = ($th * $base + ord($text[$i + $m])) % $mod;
        }
    }
    return $res;
}
''',
      'typescript': r'''
function rabinKarp(text: string, pattern: string): number[] {
  const m = pattern.length, n = text.length;
  if (m === 0 || m > n) return [];
  const base = 256, mod = 1000000007;
  let h = 1;
  for (let i = 0; i < m - 1; i++) h = (h * base) % mod;
  let ph = 0, th = 0;
  for (let i = 0; i < m; i++) {
    ph = (ph * base + pattern.charCodeAt(i)) % mod;
    th = (th * base + text.charCodeAt(i)) % mod;
  }
  const res: number[] = [];
  for (let i = 0; i + m <= n; i++) {
    if (ph === th) {
      let ok = true;
      for (let j = 0; j < m; j++) {
        if (text[i + j] !== pattern[j]) { ok = false; break; }
      }
      if (ok) res.push(i);
    }
    if (i + m < n) {
      th = (th - text.charCodeAt(i) * h % mod + mod) % mod;
      th = (th * base + text.charCodeAt(i + m)) % mod;
    }
  }
  return res;
}
''',
      'ruby': r'''
def rabin_karp(text, pattern)
  m = pattern.length
  n = text.length
  return [] if m == 0 || m > n
  base = 256
  mod = 1000000007
  h = 1
  (m - 1).times { h = (h * base) % mod }
  ph = 0
  th = 0
  m.times do |i|
    ph = (ph * base + pattern.getbyte(i)) % mod
    th = (th * base + text.getbyte(i)) % mod
  end
  res = []
  (0..(n - m)).each do |i|
    if ph == th
      ok = true
      m.times do |j|
        if text.getbyte(i + j) != pattern.getbyte(j)
          ok = false
          break
        end
      end
      res << i if ok
    end
    if i + m < n
      th = (th - text.getbyte(i) * h % mod + mod) % mod
      th = (th * base + text.getbyte(i + m)) % mod
    end
  end
  res
end
''',
      'rust': r'''
fn rabin_karp(text: &str, pattern: &str) -> Vec<usize> {
    let t = text.as_bytes();
    let p = pattern.as_bytes();
    let m = p.len();
    let n = t.len();
    if m == 0 || m > n {
        return Vec::new();
    }
    let base: u64 = 256;
    let modulus: u64 = 1000000007;
    let mut h: u64 = 1;
    for _ in 0..m - 1 {
        h = h * base % modulus;
    }
    let mut ph: u64 = 0;
    let mut th: u64 = 0;
    for i in 0..m {
        ph = (ph * base + p[i] as u64) % modulus;
        th = (th * base + t[i] as u64) % modulus;
    }
    let mut res = Vec::new();
    for i in 0..=n - m {
        if ph == th && t[i..i + m] == p[..] {
            res.push(i);
        }
        if i + m < n {
            th = (th + modulus - (t[i] as u64) * h % modulus) % modulus;
            th = (th * base + t[i + m] as u64) % modulus;
        }
    }
    res
}
''',
      'kotlin': r'''
fun rabinKarp(text: String, pattern: String): List<Int> {
    val m = pattern.length
    val n = text.length
    if (m == 0 || m > n) return emptyList()
    val base = 256L
    val mod = 1000000007L
    var h = 1L
    for (i in 0 until m - 1) h = h * base % mod
    var ph = 0L
    var th = 0L
    for (i in 0 until m) {
        ph = (ph * base + pattern[i].code) % mod
        th = (th * base + text[i].code) % mod
    }
    val res = mutableListOf<Int>()
    for (i in 0..n - m) {
        if (ph == th) {
            var ok = true
            for (j in 0 until m) {
                if (text[i + j] != pattern[j]) { ok = false; break }
            }
            if (ok) res.add(i)
        }
        if (i + m < n) {
            th = (th - text[i].code * h % mod + mod) % mod
            th = (th * base + text[i + m].code) % mod
        }
    }
    return res
}
''',
      'swift': r'''
func rabinKarp(_ text: String, _ pattern: String) -> [Int] {
    let t = Array(text.utf8)
    let p = Array(pattern.utf8)
    let m = p.count, n = t.count
    if m == 0 || m > n { return [] }
    let base: Int64 = 256
    let mod: Int64 = 1000000007
    var h: Int64 = 1
    for _ in 0..<(m - 1) { h = h * base % mod }
    var ph: Int64 = 0
    var th: Int64 = 0
    for i in 0..<m {
        ph = (ph * base + Int64(p[i])) % mod
        th = (th * base + Int64(t[i])) % mod
    }
    var res: [Int] = []
    for i in 0...(n - m) {
        if ph == th {
            var ok = true
            for j in 0..<m {
                if t[i + j] != p[j] { ok = false; break }
            }
            if ok { res.append(i) }
        }
        if i + m < n {
            th = (th - Int64(t[i]) * h % mod + mod) % mod
            th = (th * base + Int64(t[i + m])) % mod
        }
    }
    return res
}
''',
    },
  ),
  CodeTemplate(
    id: 'kmp',
    title: 'KMP 字符串匹配',
    english: 'Knuth-Morris-Pratt String Matching',
    summary: '利用前缀函数在失配时跳过已经匹配的前缀',
    category: DemoCategory.string,
    demoId: 'kmp',
    codes: <String, String>{
      'cpp': r'''
#include <string>
#include <vector>
using namespace std;

vector<int> prefixFunction(const string& p) {
    int n = p.size();
    vector<int> pi(n, 0);
    for (int i = 1; i < n; i++) {
        int j = pi[i - 1];
        while (j > 0 && p[i] != p[j]) j = pi[j - 1];
        if (p[i] == p[j]) j++;
        pi[i] = j;
    }
    return pi;
}

vector<int> kmpSearch(const string& text, const string& pattern) {
    vector<int> res;
    if (pattern.empty()) return res;
    vector<int> pi = prefixFunction(pattern);
    int j = 0;
    for (int i = 0; i < (int)text.size(); i++) {
        while (j > 0 && text[i] != pattern[j]) j = pi[j - 1];
        if (text[i] == pattern[j]) j++;
        if (j == (int)pattern.size()) {
            res.push_back(i - pattern.size() + 1);
            j = pi[j - 1];
        }
    }
    return res;
}
''',
      'python': r'''
def prefix_function(p):
    pi = [0] * len(p)
    for i in range(1, len(p)):
        j = pi[i - 1]
        while j > 0 and p[i] != p[j]:
            j = pi[j - 1]
        if p[i] == p[j]:
            j += 1
        pi[i] = j
    return pi


def kmp_search(text, pattern):
    if not pattern:
        return []
    pi = prefix_function(pattern)
    res = []
    j = 0
    for i, ch in enumerate(text):
        while j > 0 and ch != pattern[j]:
            j = pi[j - 1]
        if ch == pattern[j]:
            j += 1
        if j == len(pattern):
            res.append(i - len(pattern) + 1)
            j = pi[j - 1]
    return res
''',
      'java': r'''
class KMP {
    static int[] prefixFunction(String p) {
        int n = p.length();
        int[] pi = new int[n];
        for (int i = 1; i < n; i++) {
            int j = pi[i - 1];
            while (j > 0 && p.charAt(i) != p.charAt(j)) j = pi[j - 1];
            if (p.charAt(i) == p.charAt(j)) j++;
            pi[i] = j;
        }
        return pi;
    }

    static java.util.List<Integer> kmpSearch(String text, String pattern) {
        java.util.List<Integer> res = new java.util.ArrayList<>();
        if (pattern.isEmpty()) return res;
        int[] pi = prefixFunction(pattern);
        int j = 0;
        for (int i = 0; i < text.length(); i++) {
            while (j > 0 && text.charAt(i) != pattern.charAt(j)) j = pi[j - 1];
            if (text.charAt(i) == pattern.charAt(j)) j++;
            if (j == pattern.length()) {
                res.add(i - pattern.length() + 1);
                j = pi[j - 1];
            }
        }
        return res;
    }
}
''',
      'javascript': r'''
function prefixFunction(p) {
  const pi = new Array(p.length).fill(0);
  for (let i = 1; i < p.length; i++) {
    let j = pi[i - 1];
    while (j > 0 && p[i] !== p[j]) j = pi[j - 1];
    if (p[i] === p[j]) j++;
    pi[i] = j;
  }
  return pi;
}

function kmpSearch(text, pattern) {
  if (pattern.length === 0) return [];
  const pi = prefixFunction(pattern);
  const res = [];
  let j = 0;
  for (let i = 0; i < text.length; i++) {
    while (j > 0 && text[i] !== pattern[j]) j = pi[j - 1];
    if (text[i] === pattern[j]) j++;
    if (j === pattern.length) {
      res.push(i - pattern.length + 1);
      j = pi[j - 1];
    }
  }
  return res;
}
''',
      'go': r'''
package main

func prefixFunction(p string) []int {
	pi := make([]int, len(p))
	for i := 1; i < len(p); i++ {
		j := pi[i-1]
		for j > 0 && p[i] != p[j] {
			j = pi[j-1]
		}
		if p[i] == p[j] {
			j++
		}
		pi[i] = j
	}
	return pi
}

func kmpSearch(text, pattern string) []int {
	if len(pattern) == 0 {
		return []int{}
	}
	pi := prefixFunction(pattern)
	res := []int{}
	j := 0
	for i := 0; i < len(text); i++ {
		for j > 0 && text[i] != pattern[j] {
			j = pi[j-1]
		}
		if text[i] == pattern[j] {
			j++
		}
		if j == len(pattern) {
			res = append(res, i-len(pattern)+1)
			j = pi[j-1]
		}
	}
	return res
}
''',
      'php': r'''
<?php
function prefixFunction($p) {
    $n = strlen($p);
    $pi = array_fill(0, $n, 0);
    for ($i = 1; $i < $n; $i++) {
        $j = $pi[$i - 1];
        while ($j > 0 && $p[$i] !== $p[$j]) {
            $j = $pi[$j - 1];
        }
        if ($p[$i] === $p[$j]) {
            $j++;
        }
        $pi[$i] = $j;
    }
    return $pi;
}

function kmpSearch($text, $pattern) {
    $m = strlen($pattern);
    if ($m === 0) return [];
    $pi = prefixFunction($pattern);
    $res = [];
    $j = 0;
    $n = strlen($text);
    for ($i = 0; $i < $n; $i++) {
        while ($j > 0 && $text[$i] !== $pattern[$j]) {
            $j = $pi[$j - 1];
        }
        if ($text[$i] === $pattern[$j]) {
            $j++;
        }
        if ($j === $m) {
            $res[] = $i - $m + 1;
            $j = $pi[$j - 1];
        }
    }
    return $res;
}
''',
      'typescript': r'''
function prefixFunction(p: string): number[] {
  const pi: number[] = new Array(p.length).fill(0);
  for (let i = 1; i < p.length; i++) {
    let j = pi[i - 1];
    while (j > 0 && p[i] !== p[j]) j = pi[j - 1];
    if (p[i] === p[j]) j++;
    pi[i] = j;
  }
  return pi;
}

function kmpSearch(text: string, pattern: string): number[] {
  if (pattern.length === 0) return [];
  const pi = prefixFunction(pattern);
  const res: number[] = [];
  let j = 0;
  for (let i = 0; i < text.length; i++) {
    while (j > 0 && text[i] !== pattern[j]) j = pi[j - 1];
    if (text[i] === pattern[j]) j++;
    if (j === pattern.length) {
      res.push(i - pattern.length + 1);
      j = pi[j - 1];
    }
  }
  return res;
}
''',
      'ruby': r'''
def prefix_function(p)
  pi = Array.new(p.length, 0)
  (1...p.length).each do |i|
    j = pi[i - 1]
    while j > 0 && p[i] != p[j]
      j = pi[j - 1]
    end
    j += 1 if p[i] == p[j]
    pi[i] = j
  end
  pi
end

def kmp_search(text, pattern)
  return [] if pattern.empty?
  pi = prefix_function(pattern)
  res = []
  j = 0
  text.length.times do |i|
    while j > 0 && text[i] != pattern[j]
      j = pi[j - 1]
    end
    j += 1 if text[i] == pattern[j]
    if j == pattern.length
      res << i - pattern.length + 1
      j = pi[j - 1]
    end
  end
  res
end
''',
      'rust': r'''
fn prefix_function(p: &str) -> Vec<usize> {
    let b = p.as_bytes();
    let mut pi = vec![0usize; b.len()];
    for i in 1..b.len() {
        let mut j = pi[i - 1];
        while j > 0 && b[i] != b[j] {
            j = pi[j - 1];
        }
        if b[i] == b[j] {
            j += 1;
        }
        pi[i] = j;
    }
    pi
}

fn kmp_search(text: &str, pattern: &str) -> Vec<usize> {
    let t = text.as_bytes();
    let p = pattern.as_bytes();
    if p.is_empty() {
        return vec![];
    }
    let pi = prefix_function(pattern);
    let mut res = Vec::new();
    let mut j = 0usize;
    for i in 0..t.len() {
        while j > 0 && t[i] != p[j] {
            j = pi[j - 1];
        }
        if t[i] == p[j] {
            j += 1;
        }
        if j == p.len() {
            res.push(i + 1 - p.len());
            j = pi[j - 1];
        }
    }
    res
}
''',
      'kotlin': r'''
fun prefixFunction(p: String): IntArray {
    val pi = IntArray(p.length)
    for (i in 1 until p.length) {
        var j = pi[i - 1]
        while (j > 0 && p[i] != p[j]) j = pi[j - 1]
        if (p[i] == p[j]) j++
        pi[i] = j
    }
    return pi
}

fun kmpSearch(text: String, pattern: String): List<Int> {
    if (pattern.isEmpty()) return emptyList()
    val pi = prefixFunction(pattern)
    val res = mutableListOf<Int>()
    var j = 0
    for (i in text.indices) {
        while (j > 0 && text[i] != pattern[j]) j = pi[j - 1]
        if (text[i] == pattern[j]) j++
        if (j == pattern.length) {
            res.add(i - pattern.length + 1)
            j = pi[j - 1]
        }
    }
    return res
}
''',
      'swift': r'''
func prefixFunction(_ p: String) -> [Int] {
    let chars = Array(p)
    var pi = [Int](repeating: 0, count: chars.count)
    for i in 1..<chars.count {
        var j = pi[i - 1]
        while j > 0 && chars[i] != chars[j] {
            j = pi[j - 1]
        }
        if chars[i] == chars[j] {
            j += 1
        }
        pi[i] = j
    }
    return pi
}

func kmpSearch(_ text: String, _ pattern: String) -> [Int] {
    let t = Array(text)
    let p = Array(pattern)
    if p.isEmpty { return [] }
    let pi = prefixFunction(pattern)
    var res = [Int]()
    var j = 0
    for i in 0..<t.count {
        while j > 0 && t[i] != p[j] {
            j = pi[j - 1]
        }
        if t[i] == p[j] {
            j += 1
        }
        if j == p.count {
            res.append(i - p.count + 1)
            j = pi[j - 1]
        }
    }
    return res
}
''',
    },
  ),
  CodeTemplate(
    id: 'bloom-filter',
    title: '布隆过滤器',
    english: 'Bloom Filter',
    summary: '位数组 + 多个哈希函数，空间高效的概率集合',
    category: DemoCategory.structure,
    demoId: 'bloom-filter',
    codes: <String, String>{
      'go': r'''
package main

const (
	bits   = 25
	hashes = 3
)

type BloomFilter struct {
	data [bits]bool
}

func (f *BloomFilter) probes(key int) [hashes]int {
	h1 := ((key*7+11)%bits + bits) % bits
	h2 := (((key*13+3)%(bits-1)+(bits-1))%(bits-1)) + 1
	var out [hashes]int
	for i := 0; i < hashes; i++ {
		out[i] = (h1 + i*h2) % bits // 双重哈希取探测位
	}
	return out
}

func (f *BloomFilter) Insert(key int) {
	for _, pos := range f.probes(key) {
		f.data[pos] = true // 置 1，不能清 0
	}
}

func (f *BloomFilter) Contains(key int) bool {
	for _, pos := range f.probes(key) {
		if !f.data[pos] {
			return false // 只要有一位为 0，就一定不存在
		}
	}
	return true // 可能存在（可能误判）
}
''',
      'php': r'''
<?php

final class BloomFilter
{
    private const BITS = 25;
    private const HASHES = 3;
    private array $data = [];

    public function __construct()
    {
        $this->data = array_fill(0, self::BITS, false);
    }

    private function probes(int $key): array
    {
        $h1 = (($key * 7 + 11) % self::BITS + self::BITS) % self::BITS;
        $h2 = ((($key * 13 + 3) % (self::BITS - 1) + (self::BITS - 1)) % (self::BITS - 1)) + 1;
        $out = [];
        for ($i = 0; $i < self::HASHES; $i++) {
            $out[] = ($h1 + $i * $h2) % self::BITS; // 双重哈希取探测位
        }
        return $out;
    }

    public function insert(int $key): void
    {
        foreach ($this->probes($key) as $pos) {
            $this->data[$pos] = true; // 置 1，不能清 0
        }
    }

    public function contains(int $key): bool
    {
        foreach ($this->probes($key) as $pos) {
            if (!$this->data[$pos]) {
                return false; // 只要有一位为 0，就一定不存在
            }
        }
        return true; // 可能存在（可能误判）
    }
}
''',
      'javascript': r'''
const BITS = 25;
const HASHES = 3;

class BloomFilter {
  constructor() {
    this.data = new Array(BITS).fill(false);
  }

  probes(key) {
    const h1 = ((key * 7 + 11) % BITS + BITS) % BITS;
    const h2 = (((key * 13 + 3) % (BITS - 1) + (BITS - 1)) % (BITS - 1)) + 1;
    const out = [];
    for (let i = 0; i < HASHES; i++) {
      out.push((h1 + i * h2) % BITS); // 双重哈希取探测位
    }
    return out;
  }

  insert(key) {
    for (const pos of this.probes(key)) {
      this.data[pos] = true; // 置 1，不能清 0
    }
  }

  contains(key) {
    for (const pos of this.probes(key)) {
      if (!this.data[pos]) return false; // 只要有一位为 0，就一定不存在
    }
    return true; // 可能存在（可能误判）
  }
}
''',
      'typescript': r'''
const BITS = 25;
const HASHES = 3;

class BloomFilter {
  private data: boolean[] = new Array<boolean>(BITS).fill(false);

  private probes(key: number): number[] {
    const h1 = ((key * 7 + 11) % BITS + BITS) % BITS;
    const h2 = (((key * 13 + 3) % (BITS - 1) + (BITS - 1)) % (BITS - 1)) + 1;
    const out: number[] = [];
    for (let i = 0; i < HASHES; i++) {
      out.push((h1 + i * h2) % BITS); // 双重哈希取探测位
    }
    return out;
  }

  insert(key: number): void {
    for (const pos of this.probes(key)) {
      this.data[pos] = true; // 置 1，不能清 0
    }
  }

  contains(key: number): boolean {
    for (const pos of this.probes(key)) {
      if (!this.data[pos]) return false; // 只要有一位为 0，就一定不存在
    }
    return true; // 可能存在（可能误判）
  }
}
''',
      'ruby': r'''
BITS = 25
HASHES = 3

class BloomFilter
  def initialize
    @data = Array.new(BITS, false)
  end

  def probes(key)
    h1 = (key * 7 + 11) % BITS
    h2 = (key * 13 + 3) % (BITS - 1) + 1
    (0...HASHES).map { |i| (h1 + i * h2) % BITS } # 双重哈希取探测位
  end

  def insert(key)
    probes(key).each { |pos| @data[pos] = true } # 置 1，不能清 0
  end

  def contains(key)
    probes(key).all? { |pos| @data[pos] } # 只要有一位为 0 就一定不存在；全为 1 才可能存在
  end
end
''',
      'rust': r'''
const BITS: usize = 25;
const HASHES: usize = 3;

struct BloomFilter {
    data: [bool; BITS],
}

impl BloomFilter {
    fn new() -> Self {
        Self { data: [false; BITS] }
    }

    fn probes(&self, key: i64) -> [usize; HASHES] {
        let h1 = (key * 7 + 11).rem_euclid(BITS as i64) as usize;
        let h2 = ((key * 13 + 3).rem_euclid((BITS - 1) as i64) + 1) as usize;
        let mut out = [0usize; HASHES];
        for i in 0..HASHES {
            out[i] = (h1 + i * h2) % BITS; // 双重哈希取探测位
        }
        out
    }

    fn insert(&mut self, key: i64) {
        for pos in self.probes(key) {
            self.data[pos] = true; // 置 1，不能清 0
        }
    }

    fn contains(&self, key: i64) -> bool {
        self.probes(key).iter().all(|&pos| self.data[pos]) // 全为 1：可能存在（可能误判）
    }
}
''',
      'kotlin': r'''
const val BITS = 25
const val HASHES = 3

class BloomFilter {
    private val data = BooleanArray(BITS)

    private fun probes(key: Int): IntArray {
        val h1 = Math.floorMod(key * 7 + 11, BITS)
        val h2 = Math.floorMod(key * 13 + 3, BITS - 1) + 1
        return IntArray(HASHES) { i -> (h1 + i * h2) % BITS } // 双重哈希取探测位
    }

    fun insert(key: Int) {
        for (pos in probes(key)) {
            data[pos] = true // 置 1，不能清 0
        }
    }

    fun contains(key: Int): Boolean {
        for (pos in probes(key)) {
            if (!data[pos]) return false // 只要有一位为 0，就一定不存在
        }
        return true // 可能存在（可能误判）
    }
}
''',
      'swift': r'''
let bits = 25
let hashes = 3

struct BloomFilter {
    private var data = [Bool](repeating: false, count: bits)

    private func probes(_ key: Int) -> [Int] {
        let h1 = ((key * 7 + 11) % bits + bits) % bits
        let h2 = (((key * 13 + 3) % (bits - 1) + (bits - 1)) % (bits - 1)) + 1
        return (0..<hashes).map { i in (h1 + i * h2) % bits } // 双重哈希取探测位
    }

    mutating func insert(_ key: Int) {
        for pos in probes(key) {
            data[pos] = true // 置 1，不能清 0
        }
    }

    func contains(_ key: Int) -> Bool {
        for pos in probes(key) where !data[pos] {
            return false // 只要有一位为 0，就一定不存在
        }
        return true // 可能存在（可能误判）
    }
}
''',
      'cpp': r'''
#include <array>

class BloomFilter {
    static constexpr int bits = 25;
    static constexpr int hashes = 3;
    std::array<bool, bits> data_{};

    std::array<int, hashes> probes(int key) const {
        int h1 = ((key * 7 + 11) % bits + bits) % bits;
        int h2 = (((key * 13 + 3) % (bits - 1) + (bits - 1)) % (bits - 1)) + 1;
        std::array<int, hashes> out{};
        for (int i = 0; i < hashes; ++i) {
            out[i] = (h1 + i * h2) % bits; // 双重哈希取探测位
        }
        return out;
    }

public:
    void insert(int key) {
        for (int pos : probes(key)) data_[pos] = true; // 置 1，不能清 0
    }

    bool contains(int key) const {
        for (int pos : probes(key)) {
            if (!data_[pos]) return false; // 只要有一位为 0，就一定不存在
        }
        return true; // 可能存在（可能误判）
    }
};
''',
      'python': r'''
BITS = 25
HASHES = 3


class BloomFilter:
    def __init__(self):
        self.data = [False] * BITS

    def probes(self, key):
        h1 = (7 * key + 11) % BITS
        h2 = (13 * key + 3) % (BITS - 1) + 1
        return [(h1 + i * h2) % BITS for i in range(HASHES)]  # 双重哈希取探测位

    def insert(self, key):
        for pos in self.probes(key):
            self.data[pos] = True  # 置 1，不能清 0

    def contains(self, key):
        for pos in self.probes(key):
            if not self.data[pos]:
                return False  # 只要有一位为 0，就一定不存在
        return True  # 可能存在（可能误判）
''',
      'java': r'''
public class BloomFilter {
    private static final int BITS = 25;
    private static final int HASHES = 3;
    private final boolean[] data = new boolean[BITS];

    private int[] probes(int key) {
        int h1 = Math.floorMod(key * 7 + 11, BITS);
        int h2 = Math.floorMod(key * 13 + 3, BITS - 1) + 1;
        int[] out = new int[HASHES];
        for (int i = 0; i < HASHES; i++) {
            out[i] = (h1 + i * h2) % BITS; // 双重哈希取探测位
        }
        return out;
    }

    public void insert(int key) {
        for (int pos : probes(key)) {
            data[pos] = true; // 置 1，不能清 0
        }
    }

    public boolean contains(int key) {
        for (int pos : probes(key)) {
            if (!data[pos]) return false; // 只要有一位为 0，就一定不存在
        }
        return true; // 可能存在（可能误判）
    }
}
''',
    },
  ),
];
