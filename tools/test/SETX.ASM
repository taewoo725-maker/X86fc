; 시험용: 환경 변수 X86FC (X86FC 가 시작 때 읽는 패널 상태) 를 정함. 인자 한 글자로 고름.
; 형식: "활성(0/1)|왼쪽 경로|왼쪽 커서 파일|오른쪽 경로|오른쪽 커서 파일|"  (경로의 \ 는 pasmo 문자열에서 \\ 로 씀)
; 사용(WSL fehost): FETYPE="c:|cd mypro|setx 4|x86fc|z|"   ← z| = 글자 + Enter (커서 파일에 Enter 가 먹음)
                org     0100h
                ld      a,(0082h)
                ld      de,v1
                cp      '1'
                jr      z,go
                ld      de,v3
                cp      '3'
                jr      z,go
                ld      de,v4
                cp      '4'
                jr      z,go
                ld      de,v5
                cp      '5'
                jr      z,go
                ld      de,v6
                cp      '6'
                jr      z,go
                ld      de,v7
                cp      '7'
                jr      z,go
                ld      de,v8
                cp      '8'
                jr      z,go
                ld      de,v2
go:             ld      hl,nm
                ld      c,6Ch           ; _SENV
                call    5
                ld      c,0
                jp      5
nm:             db      "X86FC",0
v1:             db      "0|C:\\MYPRO|VGMPLAY.COM|C:\\MYPRO|VGMPLAY.COM|",0
v2:             db      "0|C:\\MYPRO|X86MP3.COM|C:\\MYPRO|X86MP3.COM|",0
v3:             db      "0|C:\\LONG|..|C:\\LONG\\SUBDIR|..|",0
v4:             db      "0|C:\\LONG|TESTFI~1.TXT|C:\\LONG\\SUBDIR|SUBLEV~1.TXT|",0
v5:             db      "0|C:\\MEDIA\\MUSIC\\VGZ\\NINGYO~1|01OPEN~1.VGZ|C:\\MEDIA\\MUSIC\\VGZ|NINGYO~1|",0
v6:             db      "0|C:\\LONG|SHORT.TXT|C:\\LONG\\SUBDIR|..|",0
v7:             db      "0|C:\\MYPRO|T.MID|C:\\MYPRO|T.MID|",0
v8:             db      "0|C:\\MYPRO|X86MIDI.COM|C:\\MYPRO|X86MIDI.COM|",0
