; _WRDRV 쓰기 시험 (C: = 드라이브 2).  호스트 폴더 루트에 'Q' 512 개짜리 파일 WTEST.TXT 를 만들어 두면,
; _FFIRST 로 시작 클러스터를 얻어 섹터 번호(32 비트)를 계산하고, _RDDRV 로 읽어 'Q' 인지 확인한 뒤 'Z' 로 덮어쓴다(_WRDRV).
; 결과: "S=hh W=xx" (hh = 섹터 번호의 윗 16 비트 낮은 바이트, xx = _WRDRV 결과), "NF" = 파일 못 찾음, "BAD" = 읽은 내용이 'Q' 가 아님.
; X86FC 의 wr_sec(폴더 만들기·복사·긴 이름 쓰기)과 같은 호출: A=드라이브 B=1 HL:DE=섹터(HL 윗) C=74h
                org     0100h
                ld      de,8000h
                ld      c,1Ah
                call    5
                ld      hl,0
                ld      de,0
                ld      b,1
                ld      a,2
                ld      c,73h
                call    5                ; 부트 섹터
                ld      a,(800Dh)
                ld      (spc),a
                ld      hl,(800Eh)       ; 예약 섹터
                ld      a,(8010h)        ; FAT 수
                ld      b,a
                ld      de,(8016h)       ; FAT 하나의 섹터 수
fl:             add     hl,de
                djnz    fl
                push    hl               ; 루트 시작
                ld      hl,(8011h)       ; 루트 항목 수 → 섹터 수 (/16)
                srl     h
                rr      l
                srl     h
                rr      l
                srl     h
                rr      l
                srl     h
                rr      l
                pop     de
                add     hl,de            ; 데이터 영역 시작
                ld      (dstart),hl
                ld      de,fn            ; 파일 찾기
                ld      b,0
                ld      ix,fib
                ld      c,40h            ; _FFIRST
                call    5
                or      a
                jp      nz,nf
                ld      hl,(fib+19)      ; 시작 클러스터
                dec     hl
                dec     hl
                ld      de,0             ; DE:HL = (클러스터-2)
                ld      a,(spc)
shf:            cp      1
                jr      z,shd
                add     hl,hl
                rl      e
                rl      d
                srl     a
                jr      shf
shd:            ld      bc,(dstart)
                add     hl,bc
                jr      nc,nc1
                inc     de
nc1:            ld      (sec),hl
                ld      (sech),de
                ld      hl,(sech)        ; 읽어서 확인
                ld      de,(sec)
                ld      b,1
                ld      a,2
                ld      c,73h
                call    5
                or      a
                jr      nz,bad
                ld      a,(8000h)
                cp      'Q'
                jr      nz,bad
                ld      a,(81FFh)
                cp      'Q'
                jr      nz,bad
                ld      hl,8000h
                ld      de,8001h
                ld      bc,511
                ld      (hl),'Z'
                ldir
                ld      hl,(sech)
                ld      de,(sec)
                ld      b,1
                ld      a,2
                ld      c,74h            ; _WRDRV
                call    5
                push    af
                ld      e,'S'
                ld      c,2
                call    5
                ld      e,'='
                ld      c,2
                call    5
                ld      a,(sech)
                call    hex
                ld      e,' '
                ld      c,2
                call    5
                ld      e,'W'
                ld      c,2
                call    5
                ld      e,'='
                ld      c,2
                call    5
                pop     af
                call    hex
                ld      c,0
                jp      5
bad:            ld      e,'B'
                ld      c,2
                call    5
                ld      e,'A'
                ld      c,2
                call    5
                ld      e,'D'
                ld      c,2
                call    5
                ld      c,0
                jp      5
nf:             ld      e,'N'
                ld      c,2
                call    5
                ld      e,'F'
                ld      c,2
                call    5
                ld      c,0
                jp      5
hex:            push    af
                rrca
                rrca
                rrca
                rrca
                call    h1
                pop     af
h1:             and     0Fh
                add     a,'0'
                cp      '9'+1
                jr      c,h2
                add     a,7
h2:             ld      e,a
                ld      c,2
                jp      5
fn:             db      "C:\\WTEST.TXT",0
spc:            db      0
dstart:         dw      0
sec:            dw      0
sech:           dw      0
fib:            ds      64

