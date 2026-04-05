# 構文の間違いをチェックするためのコード
use strict;
use warnings;

# コマンドライン引数から数値を取得
my @nums = @ARGV;    

# 和を求めるサブルーチンの呼び出し
my $total = sum(@nums);

# 和の出力
print "The sum is: $total\n";

# 数値のリストを受け取り、その和を返すサブルーチン
sub sum {
    my @nums = @_;

# 和を計算するための変数
    my $total = 0;

    # 各数値を合計に加算
    foreach my $num (@nums) {
        $total += $num;
    }

    return $total;
}
