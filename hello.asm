section .data                     ; SECTION ディレクティブは、assembler directive のひとつ。セクションを切り替えることができる
                                  ; まずはとりあえず .data と .text さえ使えれば OK

                                  ; ディレクティブのある行は「ラベル・命令・オペランド・コメント」構造の source line ではないと考えてよい

  hello db 'Hello, World!', 0xA   ; 初期化済みのデータを宣言する。db は有限な任意バイト長のデータを宣言する

  hello_len equ $ - hello         ; EQU 疑似命令は、ラベルへ値を紐づける。後で変えることはできない
                                  ; $ は expression 内で使える special token の一つ。その expression がある line の最初のアドレスになる
                                  ; "Hello, World!\n" と 14 バイトぶんすでに積まれているため、$ がある行では 14 = 0x0E として評価されるはず

                                  ; hello, hello_len は、コロンを省略したラベル。変数的に使う場合は、コロンを略して一行に収める慣習がある
                                  ; 「ラベルは、.data では各データの先頭アドレス .text では命令の先頭アドレス」という考え方をする
                                  ; 開発チームのルールとして「ラベルには絶対コロンを付ける」としてもよいが、慣習も合理的なので捨てがたい

section .text
  global _start                   ; global はオブジェクトファイル内のラベルを外部に公開するためのもの
                                  ; リンカを実行するとき、もとから全ラベルが公開されていると重複のリスクが避けられないので、
                                  ;   原則 global でないラベルは外部から見えない
                                  ; なので、global _start を消すと、_start はあるはずなのにリンカが「エントリポイントが無い」と言ってくる
                                  ; _start はデフォルトのエントリポイント名。ld -e でエントリポイント名を変更できる

_start:
  mov rax, 1                      ; システムコール番号を指定するため、rax へ 1 を代入。1 は write システムコールである
  mov rdi, 1                      ; ファイルディスクリプタ。1 は標準出力である
  mov rsi, hello                  ; 書き出したいものの先頭アドレス
  mov rdx, hello_len              ; 書き出すバイト数
  syscall                         
                                  ; 論理的には C 言語で write を使う場合と一緒。実は C 言語は単なるラッパー関数でしかない
                                  ; Linux カーネルは ABI の規則に従って、このレジスタ配置を期待している

  mov rax, 60                     ; 60 は exit システムコール
  xor rdi, rdi
  syscall

; 昔の名残や由来が色々とあるので、レジスタの識別子の命名はごちゃごちゃしているが、これは仕方ない
; rax Accumulator
; rdi Destination Index
; rsi Source Index
; rdx Data
; rcx Count
; r8-r15 自由計算用、もしくは、引数が上記レジスタでは収まらない場合
; rbp Base Pointer
; rsp Stack Pointer

; # システムコールを調べるコツ
; man の section 2 は System calls (functions provided by the kernel) なのでここを見る
; ただ、man 2 write で調べても、移植性の都合で C 言語での用法しか載っておらず、呼び出しに必要になる情報がわかっても、
;   各レジスタに入れるべき値まではわからない
; なので、man 2 syscall で所望の環境ごとの「レジスタへの値のマッピング」を別途で調べて初めて、
;   システムコールをアセンブリで扱うための情報がやっと揃う感じになっている
; また、全システムコールの一覧が欲しい場合は、UNIX 側の実装を見るのが早い
;   （C 言語ファーストな UNIX の思想が実はヒントになっているようであるが、流石に初学者には気づけないと思う）
;   cat /usr/include/x86_64-linux-gnu/asm/unistd_64.h
