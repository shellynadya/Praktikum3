import 'dart:io';
import 'dart:math';

class DSU {
  late List<int> parent;
  late List<int> rank;

  DSU(int n) {
    parent = List<int>.generate(n + 1, (i) => i);
    rank = List<int>.filled(n + 1, 0);
  }

  int find(int x) {
    if (parent[x] != x) parent[x] = find(parent[x]);
    return parent[x];
  }

  void unite(int a, int b) {
    a = find(a);
    b = find(b);
    if (a == b) return;

    if (rank[a] < rank[b]) {
      parent[a] = b;
    } else if (rank[a] > rank[b]) {
      parent[b] = a;
    } else {
      parent[b] = a;
      rank[a]++;
    }
  }
}

// ---------------------------
// Class utama untuk perhitungan Gosip Bekatul
// ---------------------------
class GosipBekatul {
  int n, m, k;
  List<int> B; // tingkat kemanisan favorit bebek
  List<int> G; // tingkat kemanisan bekatul
  List<List<int>> gossip; // pasangan gosip
  late DSU dsu;

  GosipBekatul(this.n, this.m, this.k, this.B, this.G, this.gossip) {
    dsu = DSU(n);
  }

  void proses() {
    // Gabungkan bebek-bebek yang bergosip
    for (var p in gossip) {
      dsu.unite(p[0], p[1]);
    }

    // Kelompokkan bebek berdasarkan grup gosip
    final Map<int, List<int>> grup = {};
    for (int i = 1; i <= n; i++) {
      int root = dsu.find(i);
      grup.putIfAbsent(root, () => <int>[]);
      grup[root]!.add(i);
    }

    // Hitung total ketidakpuasan minimum
    int total = 0;
    for (var bebekIdx in grup.values) {
      final bebek = bebekIdx.map((i) => B[i - 1]).toList();
      total += _cariMinKetidakpuasan(bebek);
    }

    print(total);
  }

  // Cari kombinasi G[j] terbaik untuk 1 grup
  int _cariMinKetidakpuasan(List<int> bebek) {
    int minTotal = 1 << 60;
    for (int g in G) {
      int cur = 0;
      for (int b in bebek) {
        cur += (b - g).abs();
      }
      minTotal = min(minTotal, cur);
    }
    return minTotal;
  }
}

void main() {
  final first = stdin.readLineSync()!.trim().split(RegExp(r'\s+'));
  int n = int.parse(first[0]);
  int m = int.parse(first[1]);
  int k = int.parse(first[2]);

  final B = stdin
      .readLineSync()!
      .trim()
      .split(RegExp(r'\s+'))
      .map((e) => int.parse(e))
      .toList();

  final G = stdin
      .readLineSync()!
      .trim()
      .split(RegExp(r'\s+'))
      .map((e) => int.parse(e))
      .toList();

  final List<List<int>> gossip = [];
  for (int i = 0; i < k; i++) {
    final temp = stdin
        .readLineSync()!
        .trim()
        .split(RegExp(r'\s+'))
        .map((e) => int.parse(e))
        .toList();
    gossip.add(temp);
  }

  GosipBekatul(n, m, k, B, G, gossip).proses();
}
