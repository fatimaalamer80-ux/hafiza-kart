org 100h

; Program dogrudan start etiketine gider
jmp start

; Oyun basligi ve aciklama metni
titleMsg db 13,10,'=== EGITICI HAFIZA KARTI OYUNU ===',13,10
         db 'English terimi Turkce karsiligi ile eslestir.',13,10,'$'

; Ana menu basligi
menuTitle db 13,10
          db '                               H A F I Z A   O Y U N U',13,10,13,10
          db '                      =========================================',13,10,13,10,'$'

; Basla secenegi
menu1 db '                                    1- B A S L A',13,10,13,10,'$'

; Cikis secenegi
menu2 db '                                    2- C I K I S',13,10,13,10,'$'

; Kullanicidan secim isteme mesaji
secimMsg db '                                       S E C I M : $'

; Oyun kurallarini gosteren egitim mesaji
tutorialMsg db 13,10,'                            ===  EGITIM MODU  ===',13,10,13,10
            db '                    Kart numarasini secerek eslestirme yapilir.',13,10,13,10
            db '                    CPU karti ISLEM karti ile eslesir.',13,10,13,10
            db '                    RAM karti BELLEK karti ile eslesir.',13,10,13,10,'$'

; Seviye haritasi basligi
mapTitle db 13,10,'                              === SEVIYE HARITASI ===',13,10,13,10,'$'
map1 db '                           1- Seviye 1: 2x2',13,10,13,10,'$'
map2 db '                           2- Seviye 2: 4x4',13,10,13,10,'$'
map3 db '                           3- Seviye 3: 6x6',13,10,13,10,'$'
map4 db '                           4- Seviye 4: 8x8',13,10,13,10,'$'

; Zorluk secim ekrani basligi
diffTitle db 13,10,'                             === ZORLUK HARITASI ===',13,10,13,10,'$'
easyOpen db '              1- KOLY   [ACIK]',13,10,13,10,'$'
easyDoneMsg db '              1- KOLY   [TMM.]',13,10,13,10,'$'

mediumLocked db '              2- ORTA   [KLT.]',13,10,13,10,'$'
mediumOpen db '              2- ORTA   [ACIK]',13,10,13,10,'$'
mediumDoneMsg db '              2- ORTA   [TMM.]',13,10,13,10,'$'

hardLocked db '              3- ZOR    [KLT.]',13,10,13,10,'$'
hardOpen db '              3- ZOR    [ACIK]',13,10,13,10,'$'
hardDoneMsg db '              3- ZOR    [TMM.]',13,10,13,10,'$'

mediumInfo db 13,10,'Orta mod acildi!',13,10,13,10
           db 'Bu asamada kartlarin yerleri degisecek.',13,10,13,10
           db 'Sure azalacak ve yanlis ceza artacak.',13,10,13,10,'$'

hardInfo db 13,10,'Zor mod acildi!',13,10,13,10
         db 'Bu asamada kartlar daha zor siralanacak.',13,10,13,10
         db 'Sure daha az, ceza daha fazla olacak.',13,10,13,10,'$'

endChoiceMsg db 13,10,'Bu seviyeyi tamamladin.',13,10,13,10
             db '1- Seviye haritasina don',13,10,13,10
             db '2- Cikis',13,10,13,10,'$'

view8Msg db 13,10,'              8x8 seviye sadece gorunumdur.',13,10,'$'

ask1 db 'Birinci karti sec: $'
ask2 db 'Ikinci karti sec: $'

selectedMsg db 'Sectigin kartlar: $'
andMsg db '  ve  $'

correct db ' DOGRU! Eslesme bulundu. $'
wrong db ' YANLIS! Sureden ceza dusuldu. $'

invalidSmall db 'Gecersiz secim! $'
invalidBig db 'Bu seviyedeki kart numarasini secmelisin! $'
sameCardMsg db 'Ayni karti iki kez secemezsiniz. $'
alreadyMsg db 'Bu kart daha once eslesti, baska kart seciniz. $'

win db 13,10,'TEBRIKLER Bu zorlugu tamamladin.$'
lose db 13,10,'OYUN BITTI! Haritaya donuluyor.$'
press db ' Devam etmek icin ENTER tusuna basin...$'
nl db 13,10,'$'
hamleTxt db 'Hamle: $'
sureTxt db '  Sure: $'
secTxt db ' s$'
hataTxt db '  Hata: $'

redCardMsg db '          !!! KIRMIZI KART !!!          $'
threeWrongMsg db 13,10,'3 kez yanlis eslestirme yaptin.',13,10,'$'
continueMsg db 13,10,'Oyuna devam etmek ister misin?',13,10
            db '1- DEVAM ET',13,10
            db '2- CIKIS',13,10
            db 'SECIM: $'

; Hamle sayisini tutar
moves db 0
; Kalan sureyi tutar
time db 120
; Bulunan eslesme sayisini tutar
found db 0
; Maksimum hamle sinirini tutar
maxMoves db 25
; Yanlis eslesmede uygulanacak sure cezasini tutar
penalty db 5
; Ardisik yanlis sayisini tutar
wrongCount db 0

; Oyun tahtasinin satir ve sutun boyutunu tutar
gridSize db 4
; Secilen seviyedeki toplam kart sayisini tutar
totalCards db 16
; Kazanmak icin bulunmasi gereken eslesme sayisini tutar
targetFound db 8
; Aktif seviye bilgisini tutar
currentStage db 2
; Aktif zorluk bilgisini tutar
currentDiff db 0

; Birinci secilen kartin indeksini tutar
first db 255
; Ikinci secilen kartin indeksini tutar
second db 255
; On izleme sirasinda tum kartlari acik gostermek icin kullanilir
showAll db 0
; Guncellenecek birinci kart indeksini tutar
updateA db 0
; Guncellenecek ikinci kart indeksini tutar
updateB db 0

; Kolay modun tamamlanip tamamlanmadigini tutar
easyDone db 0
; Orta modun tamamlanip tamamlanmadigini tutar
mediumDone db 0
; Zor modun tamamlanip tamamlanmadigini tutar
hardDone db 0

; Eslesen kartlarin durumunu tutan dizi
matched db 36 dup(0)

; 2x2 kolay mod icin kart eslesme dizisi
pair2_easy db 1,2,1,2
pair2_medium db 1,1,2,2
pair2_hard db 2,1,2,1

; 4x4 kolay mod icin kart eslesme dizisi
pair4_easy db 1,2,3,4,5,6,7,8,1,2,3,4,5,6,7,8
pair4_medium db 1,1,2,2,3,3,4,4,5,5,6,6,7,7,8,8
pair4_hard db 8,8,7,7,6,6,5,5,4,4,3,3,2,2,1,1

; 6x6 kolay mod icin kart eslesme dizisi
pair6_easy db 1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18
           db 1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18

pair6_medium db 1,1,2,2,3,3,4,4,5,5,6,6,7,7,8,8,9,9
             db 10,10,11,11,12,12,13,13,14,14,15,15,16,16,17,17,18,18

pair6_hard db 18,18,17,17,16,16,15,15,14,14,13,13,12,12,11,11,10,10
           db 9,9,8,8,7,7,6,6,5,5,4,4,3,3,2,2,1,1

; 2x2 kart metin adresleri
cards2_easy dw c1,c2,c9,c10
cards2_medium dw c1,c9,c2,c10
cards2_hard dw c10,c1,c2,c9

; 4x4 kart metin adresleri
cards4_easy dw c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16
cards4_medium dw c1,c9,c2,c10,c3,c11,c4,c12,c5,c13,c6,c14,c7,c15,c8,c16
cards4_hard dw c16,c8,c15,c7,c14,c6,c13,c5,c12,c4,c11,c3,c10,c2,c9,c1

; 6x6 kart metin adresleri
cards6_easy dw c1,c2,c3,c4,c5,c6,c7,c8,c17,c18,c19,c20,c21,c22,c23,c24,c25,c26
            dw c9,c10,c11,c12,c13,c14,c15,c16,c27,c28,c29,c30,c31,c32,c33,c34,c35,c36

cards6_medium dw c1,c9,c2,c10,c3,c11,c4,c12,c5,c13,c6,c14,c7,c15,c8,c16,c17,c27
              dw c18,c28,c19,c29,c20,c30,c21,c31,c22,c32,c23,c33,c24,c34,c25,c35,c26,c36

cards6_hard dw c36,c26,c35,c25,c34,c24,c33,c23,c32,c22,c31,c21,c30,c20,c29,c19,c28,c18
            dw c27,c17,c16,c8,c15,c7,c14,c6,c13,c5,c12,c4,c11,c3,c10,c2,c9,c1

; Kartlarda gosterilen bilgisayar terimleri baslar
c1  db ' CPU  $'
c2  db ' RAM  $'
c3  db ' BUS  $'
c4  db ' IO   $'
c5  db ' ROM  $'
c6  db ' HDD  $'
c7  db ' ALU  $'
c8  db 'CACHE $'

c9  db 'ISLEM $'
c10 db 'BELLEK$'
c11 db 'YOL   $'
c12 db 'G/C   $'
c13 db 'OKUMA $'
c14 db 'DISK  $'
c15 db 'ARITM $'
c16 db 'ONBLK $'

c17 db ' BYTE $'
c18 db ' BIT  $'
c19 db ' PORT $'
c20 db ' CLK  $'
c21 db ' REG  $'
c22 db ' ROM2 $'
c23 db ' DATA $'
c24 db ' CTRL $'
c25 db ' ADDR $'
c26 db ' CODE $'

c27 db 'BAYT  $'
c28 db 'BIT   $'
c29 db 'KAPI  $'
c30 db 'SAAT  $'
c31 db 'KAYIT $'
c32 db 'ROMTR $'
c33 db 'VERI  $'
c34 db 'KONT  $'
c35 db 'ADRES $'
c36 db 'KOD   $'

; Programin ana baslangic noktasi
start:
    call cls
    call menu

; Ana menu proseduru
menu proc
    call cls
    lea dx, menuTitle
    call print
    lea dx, menu1
    call print
    lea dx, menu2
    call print
    lea dx, secimMsg
    call print
    call readnum

    cmp al, 1
    je tutorial
    cmp al, 2
    je finish
    jmp menu
menu endp

; Egitim ekrani bolumu
tutorial:
    call cls
    lea dx, tutorialMsg    ; ===  EGITIM MODU  ===
    call print
    lea dx, press ;tusuna bas
    call print
    call wait
    jmp level_map

; Seviye secim ekrani
level_map:
    call cls
    lea dx, mapTitle    ;=== SEVIYE HARITASI ===
    call print
    lea dx, map1     ;2x2
    call print
    lea dx, map2
    call print
    lea dx, map3
    call print
    lea dx, map4
    call print

    lea dx, secimMsg  ;S E C I M
    call print
    call readnum

    cmp al, 1
    je set_stage1
    cmp al, 2
    je set_stage2
    cmp al, 3
    je set_stage3
    cmp al, 4
    je show_stage4
    jmp level_map  ; baska bir sayi girdise tekrar haritasi gosterir

; 2x2 seviye ayarlari
set_stage1:
    mov currentStage, 1  ;aktif 1 sayisi
    mov gridSize, 2     ;uzunlu
    mov totalCards, 4      ; kart sayisi
    mov targetFound, 2     ; kac tane cift
    call reset_difficulty
    jmp difficulty_menu    ; Zorluk secim menusu

; 4x4 seviye ayarlari
set_stage2:
    mov currentStage, 2
    mov gridSize, 4
    mov totalCards, 16
    mov targetFound, 8
    call reset_difficulty
    jmp difficulty_menu

; 6x6 seviye ayarlari
set_stage3:
    mov currentStage, 3
    mov gridSize, 6
    mov totalCards, 36
    mov targetFound, 18
    call reset_difficulty
    jmp difficulty_menu

; 8x8 seviyeyi sadece gorunum olarak gosterir
show_stage4:
    call cls
    mov gridSize, 8
    call board_view8
    lea dx, view8Msg
    call print
    lea dx, press
    call print
    call wait
    jmp level_map

; Zorluk secim menusu
difficulty_menu:
    call cls
    lea dx, diffTitle    ; === ZORLUK HARITASI ===
    call print

    cmp easyDone, 1
    je d_easy_done
    lea dx, easyOpen
    call print        ;KOLY   [ACIK]
    jmp d_medium

d_easy_done:
    lea dx, easyDoneMsg   ; KOLY   [TMM.]
    call print

d_medium:
    cmp mediumDone, 1
    je d_medium_done
    cmp easyDone, 1
    je d_medium_open
    lea dx, mediumLocked   ;ORTA   [KLT.]
    call print
    jmp d_hard

d_medium_open:
    lea dx, mediumOpen
    call print
    jmp d_hard

d_medium_done:
    lea dx, mediumDoneMsg  ;ORTA   [TMM.]
    call print

d_hard:
    cmp hardDone, 1
    je d_hard_done
    cmp mediumDone, 1
    je d_hard_open
    lea dx, hardLocked
    call print
    jmp ask_diff

d_hard_open:
    lea dx, hardOpen
    call print
    jmp ask_diff

d_hard_done:
    lea dx, hardDoneMsg
    call print

ask_diff:
    lea dx, secimMsg ;S E C I M
    call print
    call readnum

    cmp al, 1
    je easy_mode
    cmp al, 2
    je check_medium_access
    cmp al, 3
    je check_hard_access

    jmp difficulty_menu  ; yanlis bir sayi girdise

check_medium_access:
    cmp easyDone, 1
    jne difficulty_menu
    jmp medium_mode

check_hard_access:
    cmp mediumDone, 1
    jne difficulty_menu
    jmp hard_mode

; Kolay mod sure, hamle ve ceza ayarlari
easy_mode:
    mov currentDiff, 1 ;aktif 1    ***************************** kodttan dirikt
    mov time, 150
    mov maxMoves, 35
    mov penalty, 3
    call reset_game
    call cls
    jmp preview_cards

; Orta mod sure, hamle ve ceza ayarlari
medium_mode:
    mov currentDiff, 2
    mov time, 120
    mov maxMoves, 25
    mov penalty, 5
    call reset_game
    call cls
    jmp preview_cards

; Zor mod sure, hamle ve ceza ayarlari
hard_mode:
    mov currentDiff, 3
    mov time, 90
    mov maxMoves, 18
    mov penalty, 8
    call reset_game
    call cls
    jmp preview_cards

; Oyun basinda kartlari kisa sure acik gosterir
preview_cards:
    call cls

    mov showAll, 1    ;showAll degiskenini 1 yapar eger 1 se tum kartlar acliyor
    call header    ;Baslik ve durum bilgilerini yazdirir taitle hamle..
    call board    ;Kart tahtasini çizer
    call delay10  ; 10 saniye bekler sonra kapatir

    mov showAll, 0    ;Tum kartlari acik gosterme modu kapatilir

    call cls
    jmp main_loop

; Ana oyun dongusu
main_loop:
    call cls
    call header     ;ust bilgi kismini çizer.
    call board

; Oyun durumunu kontrol ederek devam eder
continue_game:
    mov al, found    ;Bulunan eslesme sayisini AL registerina kopyalar
    cmp al, targetFound ; Bulunan eslesme sayisi ile gerekli eslesme sayisi karsilastirilir
    je win_game           ;Eger esitse oyuncu kazanir

    mov al, moves
    cmp al, maxMoves ; karisitir hamle sayisi biti kaybet
    jae lose_game ; Eger hamle sayisi maksimum degere esit veya buyukse oyuncu kaybeder ve lose_game gider

    cmp time, 0          ;Kalan sure 0 ile karsilastirilir
    jbe lose_game        ;Eger sure 0 veya daha kucukse oyuncu kaybeder

; Kullanicidan birinci kart secimini alir
get_first:
    call msg_line_clear ;Mesaj satirini temizler
    lea dx, ask1 
    call print      ;Birinci karti sec:
    call readnum

    cmp al, 1
    jb bad_small_first ; Eger sayi 1den kucukse hata verir ve bad_small_first gider
    mov bl, totalCards ; Toplam kart sayisini BL icine kopyalar
    cmp al, bl    ; cmp karsilastir
    ja bad_big_first  ;Eger kullanici toplam kart sayisindan buyuk sayi girdiyse hata verir

    dec al    ;Kart numarasini dizi indexine cevirir
    mov bl, al
    mov bh, 0       ;Kart index’i BX registerina hazirlanir

    cmp matched[bx], 1
    je bad_already_first     ; Eger kart daha once eslesmisse tekrar seçilemez

    mov first, al             ;Seçilen kart indexi first degiskenine kaydedilir.

    mov al, first
    call draw_card_at         ;Secilen kart ekranda acilir

; Kullanicidan ikinci kart secimini alir
get_second:
    call msg_line_clear
    lea dx, ask2
    call print
    call readnum

    cmp al, 1
    jb bad_small_second
    mov bl, totalCards
    cmp al, bl
    ja bad_big_second

    dec al
    cmp al, first
    je bad_same_second

    mov bl, al
    mov bh, 0

    cmp matched[bx], 1
    je bad_already_second

    mov second, al    ;kinci kartin indexi second icine kaydedili

    mov al, second    
    call draw_card_at       ;Ikinci kart ekranda açilir

    call msg_line_clear
    lea dx, selectedMsg      ;Sectigin kartlar:
    call print

    mov al, first         ;Birinci kartin içindeki kelimeyi yazdirir
    mov ah, 0
    call printCardValue

    lea dx, andMsg     ;Kartlarin arasina “ve” yazisini koyar
    call print

    mov al, second
    mov ah, 0             ;ikinci kartin içindeki kelimeyi yazdirir
    call printCardValue

    mov al, first
    call getPair         ;Birinci kartin pair degeri alinir ve BL icine kaydedilir
    mov bl, al

    mov al, second
    call getPair          ;Ikinci kartin pair degeri alinir ve BH içine kaydedilir
    mov bh, al

    cmp bl, bh
    je show_correct_now    ;Iki kartin pair degeri esitse dogru eslesme olur

; Yanlis eslesme mesajini gosterir
show_wrong_now:
    lea dx, wrong
    call print
    call wait
    jmp apply_wrong

; Dogru eslesme mesajini gosterir
show_correct_now:
    lea dx, correct
    call print
    call wait
    jmp apply_correct

bad_small_first:   ;Birinci kart numarasi cok kucukse hata verir
    call msg_line_clear
    lea dx, invalidSmall   ;Gecersiz secim:
    call print
    call wait
    jmp get_first

bad_big_first:        ;Birinci kart numarasi cok buyukse hata verir
    call msg_line_clear
    lea dx, invalidBig  ;Gecersiz secim
    call print
    call wait
    jmp get_first

bad_already_first:     ;Birinci kart daha once eslesmisse hata verir
    call msg_line_clear
    lea dx, alreadyMsg    ;Bu kart daha once eslesti, baska kart seciniz
    call print
    call wait
    jmp get_first

bad_small_second:     
    call msg_line_clear
    lea dx, invalidSmall
    call print
    call wait
    jmp get_second

bad_big_second:
    call msg_line_clear
    lea dx, invalidBig
    call print
    call wait
    jmp get_second

bad_same_second:      ;Ayni kart iki kez seçilirse hata verir.
    call msg_line_clear
    lea dx, sameCardMsg     ;Ayni karti iki kez secemezsiniz
    call print
    call wait
    jmp get_second

bad_already_second:       ;Ikinci kart daha önce eslesmisse hata verir.
    call msg_line_clear
    lea dx, alreadyMsg   ;Zaten eslesti
    call print
    call wait
    jmp get_second

; Yanlis eslesme durumunda ceza islemlerini yapar
apply_wrong:
    inc moves    ;Hamle sayisini 1 artirir
    inc wrongCount   ;Yanlis sayisini artirir

    mov al, first
    mov updateA, al   ;Birinci karti gecici kaydeder
    mov al, second
    mov updateB, al

    mov al, time
    cmp al, penalty       ;Sure ceza icin yeterli mi kontrol eder
    jb zero_time          ;Sure cezadan kucukse sifirlamaya gider.

    mov al, penalty    ;Ceza degerini AL icine alir.
    sub time, al         ;Sureden ceza duser
    jmp close_selected ;Kart kapatma bolumune gider.

; Sure cezanin altindaysa sureyi sifirlar
zero_time:
    mov time, 0

; Yanlis secilen kartlari kapatir
close_selected:
    mov first, 255
    mov second, 255

    call msg_line_clear
    call update_status   ;Durum bilgilerini gunceller.

    mov al, updateA       ;Birinci karti tekrar çizer/kapatir
    call draw_card_at

    mov al, updateB
    call draw_card_at

    cmp wrongCount, 3
    jae red_card_warning         ;Yanlis sayisi 3 oldu mu kontrol eder.

    jmp continue_game           ;Oyuna devam kontrolune doner.

; Uc yanlis sonrasi kirmizi kart uyarisi verir   =========================
red_card_warning:
    call long_beep
    call show_red_card  ;Kirmizi kart ekranini gosterir.

; Kirmizi karttan sonra devam veya cikis secimi alir  =========================
ask_continue_after_red:
    call cls
    lea dx, continueMsg  ;Oyuna devam etmek ister misin?
    call print
    call readnum

    cmp al, 1
    je continue_after_red

    cmp al, 2
    je finish

    jmp ask_continue_after_red

; Devam secilirse hata sayisini sifirlar
continue_after_red:
    mov wrongCount, 0
    jmp main_loop

; Dogru eslesme durumunda gerekli islemleri yapar
apply_correct:
    inc moves  ;Hamle sayisini artirir.

    cmp currentDiff, 1    ;Kolay mod kontrolu yapar.
    je add_easy_time

    cmp currentDiff, 2
    je add_medium_time

    cmp currentDiff, 3
    je add_hard_time

    jmp after_add_time   ;Ortak isleme gecer

add_easy_time:
    add time, 10
    jmp after_add_time ; 10 saniye ekler

add_medium_time:
    add time, 7
    jmp after_add_time

add_hard_time:
    add time, 5

after_add_time:   ;Sure ekleme sonrasi ortak bolum.
    mov al, first
    mov updateA, al    ;Birinci karti geçici kaydeder.
    mov al, second
    mov updateB, al

    mov al, first
    mov ah, 0
    mov si, ax           ;Birinci kart indexini SI icine hazirlar.
    mov matched[si], 1   ;Birinci karti eslesmis olarak isaretler

    mov al, second
    mov ah, 0
    mov si, ax
    mov matched[si], 1

    inc found      ;Bulunan eslesme sayisini artirir.

    call msg_line_clear
    call update_status  ;Durum bilgilerini gunceller.

    mov al, updateA
    call draw_card_at      ;Birinci dogru karti yeniden çizer.

    mov al, updateB
    call draw_card_at

    mov first, 255    ;Birinci seçili karti sifirlar.
    mov second, 255

    jmp continue_game  ;Oyun kontrol bolumune geri döner.

; Kazanma durumunu kontrol eder
win_game:
    cmp currentDiff, 1    ;Kolay mod bittiyse ilgili bolume gider.
    je finish_easy
    cmp currentDiff, 2
    je finish_medium
    cmp currentDiff, 3
    je finish_hard
    jmp after_win   ;Genel kazanma mesajina gider

finish_easy:
    mov easyDone, 1     ;Kolay modu tamamlandi yapar.
    call cls
    lea dx, mediumInfo     ;Orta mod acildi mesajini yazdirir.
    call print
    lea dx, press    ;Devam için tus bekler.
    call print
    call wait
    jmp after_win

finish_medium:
    mov mediumDone, 1
    call cls
    lea dx, hardInfo
    call print
    lea dx, press
    call print
    call wait
    jmp after_win

finish_hard:
    mov hardDone, 1
    call final_choice     ;Son seçim ekranini açar

after_win:
    lea dx, win
    call print            ;Tebrik mesajini yazdirir.
    lea dx, press
    call print
    call wait
    jmp difficulty_menu      ;Zorluk menusune doner

; Kaybetme durumunda haritaya doner
lose_game:
    lea dx, lose
    call print      ;OYUN BITTI! Haritaya donuluyor
    lea dx, press
    call print
    call wait
    jmp difficulty_menu

; Son zorluk bitince kullaniciya secim sunar
final_choice proc
    call cls
    lea dx, endChoiceMsg  ;Bu seviyeyi tamamladin
    call print
    lea dx, secimMsg
    call print
    call readnum

    cmp al, 1
    je level_map     ;=== SEVIYE HARITASI ===

    cmp al, 2
    je finish

    jmp final_choice ; yanlis bir sayi girirse geri doner
final_choice endp

; Programdan cikis bolumu
finish:
    mov ah, 4Ch  ;DOS çikis komutunu hazirlar.
    int 21h    ;Programi kapatir.

; Zorluk tamamlanma bilgilerini sifirlar
reset_difficulty proc
    mov easyDone, 0       ;Kolay modu tamamlanmamis yapar.
    mov mediumDone, 0
    mov hardDone, 0
    ret      ;cagrildigi yere geri doner.
reset_difficulty endp

; Yeni oyun icin degiskenleri sifirlar
reset_game proc
    push ax     ;Register degerlerini gecici kaydeder.
    push cx
    push si

    mov moves, 0    ;Hamle sayisini sifirlar.
    mov found, 0   ;Bulunan eslesmeleri sifirlar
    mov wrongCount, 0 ;Hata sayisini sifirlar.
    mov first, 255     ;Seçili kartlari temizler
    mov second, 255
    mov showAll, 0     ;Tum kartlari gosterme modunu kapatir.

    mov cx, 36       ;36 kartlik matched dizisini sifirlamaya hazirlanir
    mov si, 0

reset_loop:
    mov matched[si], 0     ;Her karti eslesmemis yapar.
    inc si
    loop reset_loop

    pop si            ;Eski register degerlerini geri alir
    pop cx
    pop ax
    ret
reset_game endp

; Secilen kartin eslesme degerini dondurur
getPair proc
    push bx      ;BX ve SI registerlarini gecici kaydeder.
    push si

    mov ah, 0       ;AH registerini sifirlar.
    mov si, ax    ;Kart indexini SI icine kopyalar.

    cmp currentStage, 1   ;Eger aktif seviye 2x2 ise ilgili bölüme gider
    je gp_stage2x2
    cmp currentStage, 2
    je gp_stage4x4
    jmp gp_stage6x6

gp_stage2x2:      ;2x2 eslesme kontrol bolumudur.
    cmp currentDiff, 1    ;Kolay mod kontrolu yapar
    je gp2e
    cmp currentDiff, 2   ;Orta mod kontrolu yapar.
    je gp2m
    mov al, pair2_hard[si]  ;Zor mod pair degerini alir.
    jmp gp_done   ;Islem bitis bolumune gider.
gp2e:
    mov al, pair2_easy[si]
    jmp gp_done
gp2m:
    mov al, pair2_medium[si]
    jmp gp_done

gp_stage4x4:
    cmp currentDiff, 1
    je gp4e
    cmp currentDiff, 2
    je gp4m
    mov al, pair4_hard[si]
    jmp gp_done
gp4e:
    mov al, pair4_easy[si]
    jmp gp_done
gp4m:
    mov al, pair4_medium[si]
    jmp gp_done

gp_stage6x6:
    cmp currentDiff, 1
    je gp6e
    cmp currentDiff, 2
    je gp6m
    mov al, pair6_hard[si]
    jmp gp_done
gp6e:
    mov al, pair6_easy[si]
    jmp gp_done
gp6m:
    mov al, pair6_medium[si]

gp_done:
    pop si
    pop bx
    ret
getPair endp

; Ekrani temizler ve imleci basa alir
cls proc
    push ax
    push bx
    push cx
    push dx

    mov ah, 06h
    mov al, 0
    mov bh, 07h
    mov ch, 0
    mov cl, 0
    mov dh, 24
    mov dl, 79
    int 10h

    mov ah, 02h
    mov bh, 0
    mov dh, 0
    mov dl, 0
    int 10h

    pop dx
    pop cx
    pop bx
    pop ax
    ret
cls endp

; DX adresindeki $ ile biten metni yazdirir
print proc
    mov ah, 09h
    int 21h
    ret
print endp

; Kullanicidan bir tusa basmasini bekler
wait proc
    mov ah, 00h
    int 16h
    ret
wait endp

; DL registerindeki karakteri yazdirir
putc proc
    mov ah, 02h
    int 21h
    ret
putc endp

; Mesaj alanini temizler
msg_line_clear proc
    push ax
    push bx
    push cx
    push dx

    mov al, gridSize
    mov bl, 2
    mul bl
    add al, 5
    mov dh, al

    mov ah, 06h
    mov al, 0
    mov bh, 07h
    mov ch, dh
    mov cl, 0
    mov dl, 79
    int 10h

    mov ah, 02h
    mov bh, 0
    mov dl, 0
    int 10h

    pop dx
    pop cx
    pop bx
    pop ax
    ret
msg_line_clear endp

; Hamle, sure ve hata bilgisini gunceller
update_status proc
    push ax
    push bx
    push cx
    push dx

    mov ah, 06h
    mov al, 0
    mov bh, 07h
    mov ch, 3
    mov cl, 0
    mov dh, 3
    mov dl, 79
    int 10h

    mov ah, 02h
    mov bh, 0
    mov dh, 3
    mov dl, 0
    int 10h

    call print_status

    pop dx
    pop cx
    pop bx
    pop ax
    ret
update_status endp

; Belirli bir karti ekrandaki yerinde yeniden cizer
draw_card_at proc
    push ax
    push bx
    push cx
    push dx

    mov cl, al

    mov ah, 0
    mov bl, gridSize
    div bl

    mov dh, al
    shl dh, 1
    add dh, 5

    mov al, ah
    mov bl, 9
    mul bl
    mov dl, al

    mov ah, 02h
    mov bh, 0
    int 10h

    mov al, cl
    call card

    pop dx
    pop cx
    pop bx
    pop ax
    ret
draw_card_at endp

; Baslik ve durum bilgisini yazdirir
header proc
    lea dx, titleMsg
    call print
    call print_status
    lea dx, nl
    call print
    lea dx, nl
    call print
    ret
header endp

; Oyun tahtasini cizer
board proc
    push ax
    push bx
    push cx

    mov bl, 0
    mov ch, 0
    mov cl, gridSize

board_loop:
    push cx
    call row
    pop cx

    mov al, gridSize
    add bl, al

    loop board_loop

    pop cx
    pop bx
    pop ax
    ret
board endp

; Tahtanin bir satirini cizer
row proc
    push ax
    push bx
    push cx

    mov ch, 0
    mov cl, gridSize

mid_line:
    mov al, bl
    call card
    inc bl
    loop mid_line

    lea dx, nl
    call print
    lea dx, nl
    call print

    pop cx
    pop bx
    pop ax
    ret
row endp

; Tek bir kartin acik veya kapali halini cizer
card proc
    push ax
    push bx
    push si
    push dx

    mov bl, al
    mov bh, 0
    mov si, bx

    mov dl, '{'
    call putc

    cmp showAll, 1
    je open_card

    cmp matched[si], 1
    je matched_open

    cmp al, first
    je open_card

    cmp al, second
    je open_card

closed_card:
    mov dl, ' '
    call putc
    mov dl, ' '
    call putc

    mov ax, si
    inc ax
    call print2digit

    mov dl, ' '
    call putc
    mov dl, ' '
    call putc

    jmp card_end

matched_open:
    mov ax, si
    call printCardValue
    jmp card_end

open_card:
    mov ax, si
    call printCardValue

card_end:
    mov dl, '}'
    call putc
    mov dl, ' '
    call putc

    pop dx
    pop si
    pop bx
    pop ax
    ret
card endp

; 8x8 gorunum tahtasini cizer
board_view8 proc
    push ax
    push bx
    push cx

    mov bl, 0
    mov cx, 8

view_row_loop:
    push cx

    mov cx, 8
view_mid:
    mov dl, '{'
    call putc
    mov dl, ' '
    call putc
    mov dl, ' '
    call putc

    mov ax, bx
    inc ax
    call print2digit

    mov dl, ' '
    call putc
    mov dl, ' '
    call putc
    mov dl, '}'
    call putc
    mov dl, ' '
    call putc

    inc bl
    loop view_mid

    lea dx, nl
    call print
    lea dx, nl
    call print

    pop cx
    loop view_row_loop

    pop cx
    pop bx
    pop ax
    ret
board_view8 endp

; Kartin ekranda gorunecek metnini yazdirir
printCardValue proc
    push ax
    push bx
    push dx
    push si

    mov si, ax

    cmp currentStage, 1
    je pc2
    cmp currentStage, 2
    je pc4
    jmp pc6

pc2:
    cmp currentDiff, 1
    je pc2e
    cmp currentDiff, 2
    je pc2m
    mov bx, si
    shl bx, 1
    mov dx, cards2_hard[bx]
    call print
    jmp pc_done
pc2e:
    mov bx, si
    shl bx, 1
    mov dx, cards2_easy[bx]
    call print
    jmp pc_done
pc2m:
    mov bx, si
    shl bx, 1
    mov dx, cards2_medium[bx]
    call print
    jmp pc_done

pc4:
    cmp currentDiff, 1
    je pc4e
    cmp currentDiff, 2
    je pc4m
    mov bx, si
    shl bx, 1
    mov dx, cards4_hard[bx]
    call print
    jmp pc_done
pc4e:
    mov bx, si
    shl bx, 1
    mov dx, cards4_easy[bx]
    call print
    jmp pc_done
pc4m:
    mov bx, si
    shl bx, 1
    mov dx, cards4_medium[bx]
    call print
    jmp pc_done

pc6:
    cmp currentDiff, 1
    je pc6e
    cmp currentDiff, 2
    je pc6m
    mov bx, si
    shl bx, 1
    mov dx, cards6_hard[bx]
    call print
    jmp pc_done
pc6e:
    mov bx, si
    shl bx, 1
    mov dx, cards6_easy[bx]
    call print
    jmp pc_done
pc6m:
    mov bx, si
    shl bx, 1
    mov dx, cards6_medium[bx]
    call print

pc_done:
    pop si
    pop dx
    pop bx
    pop ax
    ret
printCardValue endp

; Sayiyi iki basamakli olarak yazdirir
print2digit proc
    push ax
    push bx
    push dx

    mov ah, 0
    mov bl, 10
    div bl

    mov bh, ah

    mov dl, al
    add dl, '0'
    call putc

    mov dl, bh
    add dl, '0'
    call putc

    pop dx
    pop bx
    pop ax
    ret
print2digit endp

; Sayisal degeri ekrana yazdirir
printnum proc
    push ax
    push bx
    push cx
    push dx

    mov ah, 0
    mov bx, 10
    mov cx, 0

    cmp ax, 0
    jne pn_loop

    mov dl, '0'
    call putc
    jmp pn_end

pn_loop:
    mov dx, 0
    div bx
    push dx
    inc cx
    cmp ax, 0
    jne pn_loop

pn_print:
    pop dx
    add dl, '0'
    call putc
    loop pn_print

pn_end:
    pop dx
    pop cx
    pop bx
    pop ax
    ret
printnum endp

; Klavyeden bir veya iki basamakli sayi okur
readnum proc
    push bx
    push cx
    push dx

read_again:
    mov ah, 01h
    int 21h

    cmp al, 13
    je read_again

    sub al, '0'
    cmp al, 0
    jb read_bad
    cmp al, 9
    ja read_bad

    mov bl, al

    mov ah, 01h
    int 21h

    cmp al, 13
    je one_digit

    sub al, '0'
    cmp al, 0
    jb read_bad
    cmp al, 9
    ja read_bad

    mov bh, al

    mov al, bl
    mov ah, 0
    mov cl, 10
    mul cl
    add al, bh

    mov dl, al

    mov ah, 01h
    int 21h

    cmp al, 13
    jne flush_bad

    mov al, dl
    jmp read_done

one_digit:
    mov al, bl
    jmp read_done

read_bad:
flush_bad:
    cmp al, 13
    je set_bad
    mov ah, 01h
    int 21h
    jmp flush_bad

set_bad:
    mov al, 0

read_done:
    pop dx
    pop cx
    pop bx
    ret
readnum endp

; Hamle, sure ve hata bilgilerini yazdirir
print_status proc
    push ax
    push dx

    lea dx, hamleTxt
    call print
    mov al, moves
    call printnum

    mov dl, '/'
    call putc
    mov al, maxMoves
    call printnum

    lea dx, sureTxt
    call print
    mov al, time
    call printnum
    lea dx, secTxt
    call print

    lea dx, hataTxt
    call print
    mov al, wrongCount
    call printnum
    mov dl, '/'
    call putc
    mov al, 3
    call printnum

    pop dx
    pop ax
    ret
print_status endp

; Kirmizi kart icin sesli uyari verir  ====================================
long_beep proc
    push ax
    push cx
    push dx

    mov cx, 5

beep_loop:
    mov ah, 02h
    mov dl, 07h
    int 21h
    loop beep_loop

    pop dx
    pop cx
    pop ax
    ret
long_beep endp

; Kirmizi kart ekranini gosterir    =============================================
show_red_card proc     ;Register degerlerini gecici kaydeder.
    push ax
    push bx
    push cx
    push dx

    call cls

    mov ah, 02h             ;Imleci satir 10, sutun 20ye tasir.
    mov bh, 0
    mov dh, 10
    mov dl, 20
    int 10h

    mov ah, 09h        ;Ekrana karakter yazma fonksiyonunu seçer.
    mov al, ' '       ;Yazilacak karakter bosluktur.
    mov bh, 0        ;Aktif ekran sayfasini seçer.
    mov bl, 4Fh     ;Renk ozelligini ayarlar.
    mov cx, 40  ;40 karakterlik alan olusturur
    int 10h    ;Kirmizi renkli alani ekrana basar.

    mov ah, 02h      ;Imleci tekrar ayni yere getirir.
    mov bh, 0
    mov dh, 10
    mov dl, 20
    int 10h

    lea dx, redCardMsg       ;Kirmizi kart mesajini yazdirir
    call print
    lea dx, threeWrongMsg     ;3 yanlis mesajini yazdirir.
    call print

    call delay3

    pop dx          ;Eski register degerlerini geri yükler.
    pop cx
    pop bx
    pop ax
    ret                 ;Prosedurden çikar.
show_red_card endp

; Yaklasik 3 saniyelik bekleme olusturur    =========================
delay3 proc
    push ax        ;Register degerlerini geçici kaydeder.
    push bx
    push dx

    mov ah, 00h       ;Sistem zamanini BIOStan alir.
    int 1Ah
    mov bx, dx

delay3_loop:
    mov ah, 00h
    int 1Ah
    mov ax, dx
    sub ax, bx
    cmp ax, 55
    jb delay3_loop

    pop dx
    pop bx
    pop ax
    ret
delay3 endp

; Kart on izlemesi icin yaklasik 10 saniyelik bekleme olusturur
delay10 proc
    push ax
    push bx
    push cx
    push dx

    mov ah, 00h
    int 1Ah
    mov bx, dx

wait10_loop:
    mov ah, 00h
    int 1Ah
    mov ax, dx
    sub ax, bx
    cmp ax, 182
    jb wait10_loop

    pop dx
    pop cx
    pop bx
    pop ax
    ret
delay10 endp