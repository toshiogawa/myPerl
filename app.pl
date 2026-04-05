use strict;
use warnings;

# Mojolicious::Liteを使用してWebアプリケーションを作成
use Mojolicious::Lite;

# 数値のリストを受け取り、その和を返すサブルーチン
sub sum {
    my @nums = @_;
    my $total = 0;
    foreach my $num (@nums) {
        $total += $num if $num =~ /^\d+(?:\.\d+)?$/;
    }
    return $total;
}

# 2次方程式 ax^2 + bx + c = 0 の解を求めるサブルーチン
sub quadratic {
    my ($a, $b, $c) = @_;
    
    if ($a == 0) {
        return ('エラー', 'a は 0 ではない必要があります');
    }
    
    my $discriminant = $b * $b - 4 * $a * $c;
    
    if ($discriminant < 0) {
        # 虚数解の場合
        my $real_part = -$b / (2 * $a);
        my $imag_part = sqrt(abs($discriminant)) / (2 * $a);
        my $x1 = sprintf("%.4f + %.4fi", $real_part, $imag_part);
        my $x2 = sprintf("%.4f - %.4fi", $real_part, $imag_part);
        return ('虚数解', "x₁ = $x1, x₂ = $x2");
    } elsif ($discriminant == 0) {
        my $x = -$b / (2 * $a);
        return ('重解', $x);
    } else {
        my $sqrt_discriminant = sqrt($discriminant);
        my $x1 = (-$b + $sqrt_discriminant) / (2 * $a);
        my $x2 = (-$b - $sqrt_discriminant) / (2 * $a);
        return ('異なる2つの実根', "x₁ = $x1, x₂ = $x2");
    }
}

# ホームページ
get '/' => sub {
    my $self = shift;
    my $numbers_str = $self->param('numbers') // '';
    my $result_html = '';
    
    if ($numbers_str) {
        # 数値を抽出
        my @nums = $numbers_str =~ /(\d+(?:\.\d+)?)/g;
        
        if (@nums) {
            # sum関数を呼び出し
            my $total = sum(@nums);
            my $inputs = join(' + ', @nums);
            $result_html = '<div class="result"><strong>計算結果:</strong><br>' . $inputs . ' = <strong>' . $total . '</strong></div>';
        }
    }
    
    # HTMLコンテンツを構築
    my $html = '<!DOCTYPE html>
<html lang="ja">
<head>
    <meta charset="UTF-8">
    <title>数値計算Webアプリ</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 40px; background-color: #f5f5f5; }
        .container { max-width: 500px; margin: 0 auto; background-color: white; padding: 30px; border-radius: 8px; box-shadow: 0 2px 4px rgba(0,0,0,0.1); }
        h1 { color: #333; text-align: center; }
        label { display: block; margin-bottom: 8px; font-weight: bold; }
        input { padding: 10px; margin-bottom: 15px; width: 100%; box-sizing: border-box; border: 1px solid #ddd; border-radius: 4px; font-size: 14px; }
        button { padding: 10px 30px; font-size: 16px; cursor: pointer; background-color: #4CAF50; color: white; border: none; border-radius: 4px; width: 100%; }
        button:hover { background-color: #45a049; }
        .result { margin-top: 20px; padding: 15px; background-color: #e3f2fd; border-radius: 5px; border-left: 4px solid #2196F3; }
        .nav { text-align: center; margin-bottom: 20px; }
        .nav a { display: inline-block; margin: 0 10px; padding: 8px 15px; background-color: #2196F3; color: white; text-decoration: none; border-radius: 4px; }
        .nav a:hover { background-color: #0b7dda; }
    </style>
</head>
<body>
    <div class="container">
        <h1>数値計算Webアプリ</h1>
        <div class="nav">
            <a href="/">和の計算</a>
            <a href="/quadratic">2次方程式</a>
        </div>
        <form method="get" action="/">
            <label for="numbers">数値をスペース区切りで入力:</label>
            <input type="text" id="numbers" name="numbers" placeholder="例: 10 20 30 40" value="' . $numbers_str . '">
            <button type="submit">計算</button>
        </form>
        ' . $result_html . '
    </div>
</body>
</html>';
    
    $self->render(text => $html);
};

# 2次方程式ページ
get '/quadratic' => sub {
    my $self = shift;
    my $a = $self->param('a') // '';
    my $b = $self->param('b') // '';
    my $c = $self->param('c') // '';
    my $result_html = '';
    
    if ($a ne '' && $b ne '' && $c ne '') {
        my ($type, $solution) = quadratic($a, $b, $c);
        $result_html = '<div class="result"><strong>計算結果 ('.$type.'):</strong><br>' . $solution . '</div>';
    }
    
    # HTMLコンテンツを構築
    my $html = '<!DOCTYPE html>
<html lang="ja">
<head>
    <meta charset="UTF-8">
    <title>2次方程式ソルバー</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 40px; background-color: #f5f5f5; }
        .container { max-width: 500px; margin: 0 auto; background-color: white; padding: 30px; border-radius: 8px; box-shadow: 0 2px 4px rgba(0,0,0,0.1); }
        h1 { color: #333; text-align: center; }
        label { display: block; margin-bottom: 8px; font-weight: bold; }
        input { padding: 10px; margin-bottom: 15px; width: 100%; box-sizing: border-box; border: 1px solid #ddd; border-radius: 4px; font-size: 14px; }
        button { padding: 10px 30px; font-size: 16px; cursor: pointer; background-color: #4CAF50; color: white; border: none; border-radius: 4px; width: 100%; }
        button:hover { background-color: #45a049; }
        .result { margin-top: 20px; padding: 15px; background-color: #e3f2fd; border-radius: 5px; border-left: 4px solid #2196F3; }
        .nav { text-align: center; margin-bottom: 20px; }
        .nav a { display: inline-block; margin: 0 10px; padding: 8px 15px; background-color: #2196F3; color: white; text-decoration: none; border-radius: 4px; }
        .nav a:hover { background-color: #0b7dda; }
        .equation { background-color: #f9f9f9; padding: 10px; margin-bottom: 15px; border-radius: 4px; text-align: center; font-weight: bold; }
        .input-group { margin-bottom: 15px; }
    </style>
</head>
<body>
    <div class="container">
        <h1>2次方程式ソルバー</h1>
        <div class="nav">
            <a href="/">和の計算</a>
            <a href="/quadratic">2次方程式</a>
        </div>
        <div class="equation">ax² + bx + c = 0 の解を求めます</div>
        <form method="get" action="/quadratic">
            <div class="input-group">
                <label for="a">a の値:</label>
                <input type="number" id="a" name="a" placeholder="例: 1" value="' . $a . '" step="any">
            </div>
            <div class="input-group">
                <label for="b">b の値:</label>
                <input type="number" id="b" name="b" placeholder="例: -5" value="' . $b . '" step="any">
            </div>
            <div class="input-group">
                <label for="c">c の値:</label>
                <input type="number" id="c" name="c" placeholder="例: 6" value="' . $c . '" step="any">
            </div>
            <button type="submit">計算</button>
        </form>
        ' . $result_html . '
    </div>
</body>
</html>';
    
    $self->render(text => $html);
};

# アプリケーションを開始
app->start;