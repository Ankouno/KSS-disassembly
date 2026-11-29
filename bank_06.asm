
    ORG $068000

    db $00,$00,$00,$00,$00,$00,$00,$00;$068000 |
    db $AD,$69,$75,$D0,$5F,$BD,$8D,$74;$068008 |
    db $D0,$5A,$BD,$91,$74,$C9,$08,$00;$068010 |
    db $F0,$52,$C9,$30,$00,$F0,$4D,$C9;$068018 |
    db $0C,$00,$F0,$48,$C9,$3C,$00,$F0;$068020 |
    db $43,$C9,$2C,$00,$F0,$3E,$C9,$28;$068028 |
    db $00,$F0,$39,$C9,$2A,$00,$F0,$34;$068030 |
    db $C9,$2E,$00,$F0,$2F,$C9,$0A,$00;$068038 |
    db $F0,$2A,$C9,$16,$00,$F0,$25,$C9;$068040 |
    db $18,$00,$F0,$20,$C9,$1A,$00,$F0;$068048 |
    db $1B,$C9,$1C,$00,$F0,$16,$C9,$1E;$068050 |
    db $00,$F0,$11,$C9,$32,$00,$F0,$0C;$068058 |
    db $C9,$3A,$00,$F0,$07,$C9,$26,$00;$068060 |
    db $F0,$02,$38,$6B            ;$068068 |

UNREACH_06806C:
    db $18,$6B                    ;$06806C |
    db $6B,$B6,$C1,$B6            ;$06806E |
    db $61,$B6                    ;$068072 |

UNREACH_068074:
    db $B7,$B6                    ;$068074 |
    db $2B,$B6                    ;$068076 |

DATA8_068078:
    db $81,$B6,$1F,$B6,$75,$B6    ;$068078 |

DATA8_06807E:
    db $15,$84,$AB,$16,$EC,$A6,$C0,$06;$06807E |
    db $81,$06,$21,$03,$0F,$3D,$12,$81;$068086 |
    db $2A,$AD,$06,$88,$3B,$8A,$B1,$8B;$06808E |
    db $95,$93,$14,$81,$06,$94    ;$068096 |
    db $51,$94                    ;$06809C |
    db $8C,$96,$EC,$A1,$F3,$A1,$A4,$A2;$06809E |
    db $3B,$8C,$31,$86,$80,$86,$D8,$86;$0680A6 |
    db $2F,$85,$57,$92,$35,$99,$43,$93;$0680AE |
    db $AB,$99,$B6,$99,$A3,$9A,$CF,$8D;$0680B6 |
    db $4F,$8E,$DD,$97,$99,$98,$8B,$98;$0680BE |
    db $D3,$8C,$55,$8D,$0C,$9B,$28,$8F;$0680C6 |
    db $BA,$8F,$25,$97,$7F,$90,$2B,$91;$0680CE |
    db $EC,$91,$2A,$A4,$E1,$9C,$64,$A3;$0680D6 |
    db $D3,$AA                    ;$0680DE |
    db $3C,$AC                    ;$0680E0 |
    db $AF,$9D,$BA,$9D,$DF,$83,$EA,$83;$0680E2 |
    db $77,$83,$6C,$9E,$F0,$9F,$69,$A0;$0680EA |
    db $CC,$A0,$4D,$A1,$A0,$A3,$07,$AB;$0680F2 |
    db $D7,$8E,$1D,$9C,$C1,$B1,$94,$B2;$0680FA |
    db $24,$B3,$DF,$B3            ;$068102 |
    JSL.L CODE_FL_058725          ;$068106 |
    RTL                           ;$06810A |
    db $A9,$C9,$AF,$99,$3C,$63,$6B;$06810B |
    db $00,$6B,$03,$2B,$82,$06,$14,$F0;$068112 |
    db $5B,$C5,$33,$A0,$00,$C0,$2F,$81;$06811A |
    db $06,$C0,$40,$81,$06,$0F,$03,$66;$068122 |
    db $81,$AD,$81,$EC,$81        ;$06812A |
    LDX.W Obj_VAR2,Y              ;$06812F |
    LDA.L UNREACH_068074,X        ;$068132 |
    STA.W Obj_DrawCallback,Y      ;$068136 |
    LDA.W #$0010                  ;$068139 |
    STA.W Obj_VAR5,Y              ;$06813C |
    RTL                           ;$06813F |
    LDX.W Obj_VAR2,Y              ;$068140 |
    LDA.L $0074AD,X               ;$068143 |
    STA.W Obj_VAR3,Y              ;$068147 |
    LSR A                         ;$06814A |
    RTL                           ;$06814B |
    LDA.W Obj_VAR1,Y              ;$06814C |
    BPL CODE_068165               ;$06814F |
    LDA.W Obj_XSpeed,Y            ;$068151 |
    EOR.W #$FFFF                  ;$068154 |
    INC A                         ;$068157 |
    STA.W Obj_XSpeed,Y            ;$068158 |
    LDA.W Obj_XAcceleration,Y     ;$06815B |
    EOR.W #$FFFF                  ;$06815E |
    INC A                         ;$068161 |
    STA.W Obj_XAcceleration,Y     ;$068162 |

CODE_068165:
    RTL                           ;$068165 |
    db $80,$00,$07,$A0,$90,$FF,$C0,$4C;$068166 |
    db $81,$06,$41,$00,$C0,$D5,$9A,$00;$06816E |
    db $04,$00,$7D,$00,$41,$02,$C0,$D5;$068176 |
    db $9A,$00,$02,$00,$7D,$00,$41,$04;$06817E |
    db $C0,$D5,$9A,$00,$00,$00,$7D,$00;$068186 |
    db $41,$06,$41,$08,$41,$0A,$41,$00;$06818E |
    db $41,$02,$41,$04,$41,$06,$41,$08;$068196 |
    db $41,$0A,$80,$80,$01,$A0,$E8,$FF;$06819E |
    db $C0,$4C,$81,$06,$44,$0C,$00,$90;$0681A6 |
    db $00,$F9,$B0,$70,$00,$41,$0E,$C0;$0681AE |
    db $D5,$9A,$00,$04,$00,$7D,$00,$41;$0681B6 |
    db $10,$41,$12,$41,$14,$C0,$D5,$9A;$0681BE |
    db $00,$02,$00,$7D,$00,$41,$16,$41;$0681C6 |
    db $18,$41,$0E,$C0,$D5,$9A,$00,$00;$0681CE |
    db $00,$7D,$00,$41,$10,$41,$12,$41;$0681D6 |
    db $14,$41,$16,$41,$18,$90,$80,$FE;$0681DE |
    db $B0,$18,$00,$44,$1A,$00,$90,$00;$0681E6 |
    db $07,$B0,$90,$FF,$41,$1C,$C0,$D5;$0681EE |
    db $9A,$00,$04,$00,$7D,$00,$41,$1E;$0681F6 |
    db $41,$20,$41,$22,$C0,$D5,$9A,$00;$0681FE |
    db $02,$00,$7D,$00,$41,$24,$41,$26;$068206 |
    db $41,$1C,$C0,$D5,$9A,$00,$00,$00;$06820E |
    db $7D,$00,$41,$1E,$41,$20,$41,$22;$068216 |
    db $41,$24,$41,$26,$90,$80,$01,$B0;$06821E |
    db $E8,$FF,$44,$28,$00        ;$068226 |
    LDA.W $7493                   ;$06822B |
    CMP.W #$0022                  ;$06822E |
    BEQ CODE_068282               ;$068231 |
    LDA.W Obj_VAR0,Y              ;$068233 |
    LSR A                         ;$068236 |
    BCS CODE_068282               ;$068237 |
    LDA.W Obj_YSpeed,Y            ;$068239 |
    BNE CODE_068247               ;$06823C |
    LDA.W #$2708                  ;$06823E |
    JSL.L CODE_FL_058738          ;$068241 |
    BRA CODE_06824E               ;$068245 |

CODE_068247:
    LDA.W #$2704                  ;$068247 |
    JSL.L CODE_FL_058738          ;$06824A |

CODE_06824E:
    LDY.B $39                     ;$06824E |
    JSL.L CODE_FL_059483          ;$068250 |
    JSL.L CODE_FL_00A817          ;$068254 |
    JSL.L CODE_FL_00A7B4          ;$068258 |
    JSL.L CODE_FL_06AF85          ;$06825C |
    BCS CODE_068282               ;$068260 |
    LDX.W #$0004                  ;$068262 |
    LDY.W #$0004                  ;$068265 |
    LDA.W #$000B                  ;$068268 |
    JSL.L CODE_FL_D018A9          ;$06826B |
    JSL.L CODE_FL_00A899          ;$06826F |
    BCS CODE_068282               ;$068273 |
    JSL.L CODE_FL_06B171          ;$068275 |
    BEQ CODE_068282               ;$068279 |
    TYX                           ;$06827B |
    DEC.W Obj_VAR5,X              ;$06827C |
    BEQ CODE_068282               ;$06827F |
    RTL                           ;$068281 |

CODE_068282:
    LDA.W #$AFC9                  ;$068282 |
    STA.W Obj_TickCallbackAddr,Y  ;$068285 |
    RTL                           ;$068288 |

CODE_068289:
    JSL.L CODE_FL_05E5D2          ;$068289 |
    LDA.W #$A6FB                  ;$06828D |
    STA.W Obj_TickLoopCallback,Y  ;$068290 |
    LDA.W #$5BF0                  ;$068293 |
    LDX.W #$00C5                  ;$068296 |
    JSL.L CODE_FL_00E1CC          ;$068299 |
    LDA.W #$009F                  ;$06829D |
    STA.W Obj_ZLayer,Y            ;$0682A0 |
    LDA.W #$834E                  ;$0682A3 |
    LDX.W #$0006                  ;$0682A6 |
    JSL.L CODE_FL_00E1B7          ;$0682A9 |
    LDA.W #$FFFF                  ;$0682AD |
    STA.W Obj_Pose,Y              ;$0682B0 |
    LDX.W Obj_VAR2,Y              ;$0682B3 |
    PHX                           ;$0682B6 |
    LDA.W #$0002                  ;$0682B7 |
    STA.W Obj_VAR2,Y              ;$0682BA |
    PLX                           ;$0682BD |
    LDA.W Obj_VAR3,X              ;$0682BE |
    TAX                           ;$0682C1 |
    JMP.W (DATA8_0682C5,X)        ;$0682C2 |

DATA8_0682C5:
    db $CB,$82,$01,$83,$1A,$83    ;$0682C5 |
    LDA.W #$0300                  ;$0682CB |
    JSL.L CODE_FL_00E4F2          ;$0682CE |
    LDX.W Obj_VAR0,Y              ;$0682D2 |
    LDA.L DATA8_068371,X          ;$0682D5 |
    JSL.L CODE_FL_00E17F          ;$0682D9 |
    TYX                           ;$0682DD |
    STZ.W Obj_XSpeed,X            ;$0682DE |
    LDA.W #$FFC0                  ;$0682E1 |
    JSL.L CODE_FL_00E593          ;$0682E4 |
    LDA.W #$042A                  ;$0682E8 |
    JSL.L CODE_FL_00E22A          ;$0682EB |
    LDA.W #$042C                  ;$0682EF |
    JSL.L CODE_FL_00E22A          ;$0682F2 |
    LDA.W #$042E                  ;$0682F6 |
    JSL.L CODE_FL_00E22A          ;$0682F9 |
    JML.L DestroyUsedObject       ;$0682FD |
    LDA.W #$FD00                  ;$068301 |
    STA.W Obj_YSpeed,Y            ;$068304 |
    LDX.W Obj_VAR0,Y              ;$068307 |
    LDA.L DATA8_068371,X          ;$06830A |
    JSL.L CODE_FL_00E17F          ;$06830E |
    LDA.W #$0040                  ;$068312 |
    STA.W Obj_YAcceleration,Y     ;$068315 |
    BRA CODE_068331               ;$068318 |
    LDA.W #$0300                  ;$06831A |
    STA.W Obj_YSpeed,Y            ;$06831D |
    LDX.W Obj_VAR0,Y              ;$068320 |
    LDA.L DATA8_068371,X          ;$068323 |
    JSL.L CODE_FL_00E17F          ;$068327 |
    LDA.W #$FFC0                  ;$06832B |
    STA.W Obj_YAcceleration,Y     ;$06832E |

CODE_068331:
    TYX                           ;$068331 |
    STZ.W Obj_YSpeed,X            ;$068332 |
    LDA.W #$0430                  ;$068335 |
    JSL.L CODE_FL_00E22A          ;$068338 |
    LDA.W #$0432                  ;$06833C |
    JSL.L CODE_FL_00E22A          ;$06833F |
    LDA.W #$0434                  ;$068343 |
    JSL.L CODE_FL_00E22A          ;$068346 |
    JML.L DestroyUsedObject       ;$06834A |
    LDA.W $7493                   ;$06834E |
    CMP.W #$0022                  ;$068351 |
    BEQ CODE_06836B               ;$068354 |
    JSL.L CODE_FL_06B171          ;$068356 |
    BEQ CODE_06836B               ;$06835A |
    LDX.W #$0004                  ;$06835C |
    LDY.W #$0004                  ;$06835F |
    LDA.W #$000B                  ;$068362 |
    JSL.L CODE_FL_D018A9          ;$068365 |
    BCC CODE_068370               ;$068369 |

CODE_06836B:
    TYX                           ;$06836B |
    JML.L DestroyObject_L         ;$06836C |

CODE_068370:
    RTL                           ;$068370 |

DATA8_068371:
    db $08,$00,$06,$00,$04,$00,$E0,$A1;$068371 |
    db $03,$DD,$84,$06,$14,$EA,$9A,$C5;$068379 |
    db $33,$A0,$00,$C0,$A0,$84,$06,$C0;$068381 |
    db $E2,$AD,$06,$0F,$03,$94,$83,$AA;$068389 |
    db $83,$C8,$83,$80,$00,$F8,$90,$00;$068391 |
    db $03,$A0,$55,$01,$B0,$10,$FF,$46;$068399 |
    db $02,$A0,$A0,$00,$B0,$40,$00,$46;$0683A1 |
    db $04,$80,$BE,$03,$90,$E0,$FE,$A0;$0683A9 |
    db $E0,$FE,$B0,$80,$00,$44,$03,$A0;$0683B1 |
    db $00,$FF,$B0,$00,$00,$46,$05,$A0;$0683B9 |
    db $C0,$01,$B0,$80,$FF,$42,$02,$80;$0683C1 |
    db $BE,$FC,$90,$E0,$FF,$A0,$C0,$01;$0683C9 |
    db $B0,$80,$FF,$44,$02,$A0,$80,$00;$0683D1 |
    db $B0,$10,$00,$46,$04,$00,$03,$C8;$0683D9 |
    db $84,$06,$C0,$90,$84,$06,$0E,$F2;$0683E1 |
    db $83,$03,$F2,$84,$06,$C0,$98,$84;$0683E9 |
    db $06,$14,$EA,$9A,$C5,$33,$A0,$00;$0683F1 |
    db $C0,$E2,$AD,$06,$0F,$02,$03,$84;$0683F9 |
    db $48,$84,$33,$A0,$00,$80,$00,$00;$068401 |
    db $90,$80,$F8,$A0,$80,$FF,$B0,$40;$068409 |
    db $01,$46,$02,$A0,$80,$00,$46,$04;$068411 |
    db $80,$00,$00,$90,$40,$08,$B0,$A0;$068419 |
    db $FE,$46,$03,$33,$70,$00,$A0,$80;$068421 |
    db $FF,$46,$05,$80,$00,$00,$90,$00;$068429 |
    db $F4,$B0,$00,$02,$46,$02,$33,$A0;$068431 |
    db $00,$A0,$80,$00,$46,$04,$90,$00;$068439 |
    db $0C,$B0,$C0,$FD,$44,$03,$00,$33;$068441 |
    db $A0,$00,$80,$90,$FF,$90,$80,$07;$068449 |
    db $A0,$40,$00,$B0,$C0,$FE,$46,$03;$068451 |
    db $33,$70,$00,$A0,$80,$FF,$46,$05;$068459 |
    db $80,$00,$00,$90,$C0,$F7,$B0,$60;$068461 |
    db $01,$46,$02,$33,$A0,$00,$A0,$80;$068469 |
    db $00,$46,$04,$80,$90,$FF,$90,$00;$068471 |
    db $0C,$B0,$00,$FE,$46,$02,$33,$70;$068479 |
    db $00,$A0,$80,$FF,$46,$04,$90,$00;$068481 |
    db $F4,$B0,$40,$02,$44,$03,$00;$068489 |
    LDA.W #$0020                  ;$068490 |
    JSR.W CODE_FN_06AE5D          ;$068493 |
    BRA CODE_0684B8               ;$068496 |
    LDA.W #$0012                  ;$068498 |
    JSR.W CODE_FN_06AE5D          ;$06849B |
    BRA CODE_0684B8               ;$06849E |
    LDX.W $76D1,Y                 ;$0684A0 |
    LDA.L DATA8_0684C2,X          ;$0684A3 |
    CLC                           ;$0684A7 |
    ADC.W #$0018                  ;$0684A8 |
    PHA                           ;$0684AB |
    LDA.L DATA8_0684BC,X          ;$0684AC |
    CLC                           ;$0684B0 |
    ADC.W #$0018                  ;$0684B1 |
    PLX                           ;$0684B4 |
    JSR.W CODE_FN_06AE6E          ;$0684B5 |

CODE_0684B8:
    JSR.W CODE_FN_06AE27          ;$0684B8 |
    RTL                           ;$0684BB |

DATA8_0684BC:
    db $00,$00,$F7,$FF,$D9,$FF    ;$0684BC |

DATA8_0684C2:
    db $00,$00,$EE,$FF,$F3,$FF    ;$0684C2 |
    LDA.W Obj_VAR0,Y              ;$0684C8 |
    LSR A                         ;$0684CB |
    BCS CODE_068528               ;$0684CC |
    LDA.W #$27EE                  ;$0684CE |
    JSL.L CODE_FL_058738          ;$0684D1 |
    LDY.B $39                     ;$0684D5 |
    JSL.L CODE_FL_059483          ;$0684D7 |
    BRA CODE_068505               ;$0684DB |
    LDA.W Obj_VAR0,Y              ;$0684DD |
    LSR A                         ;$0684E0 |
    BCS CODE_068528               ;$0684E1 |
    LDA.W #$27F6                  ;$0684E3 |
    JSL.L CODE_FL_058738          ;$0684E6 |
    LDY.B $39                     ;$0684EA |
    JSL.L CODE_FL_059483          ;$0684EC |
    BRA CODE_068505               ;$0684F0 |
    LDA.W Obj_VAR0,Y              ;$0684F2 |
    LSR A                         ;$0684F5 |
    BCS CODE_068528               ;$0684F6 |
    LDA.W #$27F2                  ;$0684F8 |
    JSL.L CODE_FL_058738          ;$0684FB |
    LDY.B $39                     ;$0684FF |
    JSL.L CODE_FL_059483          ;$068501 |

CODE_068505:
    LDX.W Obj_VAR2,Y              ;$068505 |
    LDA.W $7491,X                 ;$068508 |
    CMP.W #$0028                  ;$06850B |
    BEQ CODE_068515               ;$06850E |
    CMP.W #$0030                  ;$068510 |
    BNE CODE_068528               ;$068513 |

CODE_068515:
    JSL.L CODE_FL_00A817          ;$068515 |
    JSL.L CODE_FL_06AEC8          ;$068519 |
    JSL.L CODE_FL_00A87B          ;$06851D |
    JSL.L CODE_FL_06AF6E          ;$068521 |
    BCS CODE_068528               ;$068525 |
    RTL                           ;$068527 |

CODE_068528:
    LDA.W #$AFC9                  ;$068528 |
    STA.W Obj_TickCallbackAddr,Y  ;$06852B |
    RTL                           ;$06852E |
    db $14,$EA,$9A,$C5,$33,$A0,$00,$03;$06852F |
    db $D0,$85,$06,$C0,$BA,$85,$06,$C0;$068537 |
    db $E2,$AD,$06,$0F,$02,$48,$85,$7F;$06853F |
    db $85,$05,$02,$80,$00,$F4,$90,$00;$068547 |
    db $00,$A0,$00,$03,$B0,$00,$FF,$44;$06854F |
    db $02,$B0,$00,$01,$44,$04,$A0,$00;$068557 |
    db $FD,$44,$03,$B0,$00,$FF,$44,$05;$06855F |
    db $07,$C0,$B6,$85,$06,$03,$09,$86;$068567 |
    db $06,$80,$00,$F4,$90,$00,$00,$A0;$06856F |
    db $00,$01,$B0,$00,$00,$48,$02,$00;$068577 |
    db $05,$02,$80,$00,$0C,$90,$00,$00;$06857F |
    db $A0,$00,$FD,$B0,$00,$01,$44,$02;$068587 |
    db $B0,$00,$FF,$44,$04,$A0,$00,$03;$06858F |
    db $44,$03,$B0,$00,$01,$44,$05,$07;$068597 |
    db $C0,$B6,$85,$06,$03,$09,$86,$06;$06859F |
    db $80,$00,$0C,$90,$00,$00,$A0,$00;$0685A7 |
    db $FF,$B0,$00,$00,$48,$02,$00;$0685AF |
    JSR.W CODE_FN_06AE45          ;$0685B6 |
    RTL                           ;$0685B9 |
    LDX.W $76D1,Y                 ;$0685BA |
    LDA.L DATA8_0685CC,X          ;$0685BD |
    TAX                           ;$0685C1 |
    LDA.W #$0000                  ;$0685C2 |
    JSR.W CODE_FN_06AE6E          ;$0685C5 |
    JSR.W CODE_FN_06AE27          ;$0685C8 |
    RTL                           ;$0685CB |

DATA8_0685CC:
    db $10,$00,$00,$00            ;$0685CC |
    LDA.W Obj_VAR0,Y              ;$0685D0 |
    LSR A                         ;$0685D3 |
    BCS CODE_JP_06862A            ;$0685D4 |
    LDA.W #$273C                  ;$0685D6 |
    JSL.L CODE_FL_058738          ;$0685D9 |
    LDY.B $39                     ;$0685DD |
    JSL.L CODE_FL_059483          ;$0685DF |
    JSL.L CODE_FL_00A817          ;$0685E3 |
    JSL.L CODE_FL_06AEC8          ;$0685E7 |
    JSL.L CODE_FL_00A87B          ;$0685EB |
    JSL.L CODE_FL_06AF6E          ;$0685EF |
    BCS CODE_JP_06862A            ;$0685F3 |
    LDX.W Obj_VAR2,Y              ;$0685F5 |
    LDA.W $7491,X                 ;$0685F8 |
    CMP.W #$0030                  ;$0685FB |
    BEQ CODE_068608               ;$0685FE |
    CMP.W #$0028                  ;$068600 |
    BEQ CODE_068608               ;$068603 |
    JMP.W CODE_JP_06862A          ;$068605 |

CODE_068608:
    RTL                           ;$068608 |
    LDA.W Obj_VAR0,Y              ;$068609 |
    LSR A                         ;$06860C |
    BCS CODE_JP_06862A            ;$06860D |
    LDA.W #$2734                  ;$06860F |
    JSL.L CODE_FL_058738          ;$068612 |
    LDY.B $39                     ;$068616 |
    JSL.L CODE_FL_059483          ;$068618 |
    JSL.L CODE_FL_00A6F7          ;$06861C |
    JSL.L CODE_FL_06AF85          ;$068620 |
    BCC CODE_068629               ;$068624 |
    db $4C,$2A,$86                ;$068626 |

CODE_068629:
    RTL                           ;$068629 |

CODE_JP_06862A:
    LDA.W #$AFC9                  ;$06862A |
    STA.W Obj_TickCallbackAddr,Y  ;$06862D |
    RTL                           ;$068630 |
    db $C0,$55,$87,$06,$C0,$E7,$AD,$06;$068631 |
    db $10,$44,$86,$03,$C3,$87,$06,$0A;$068639 |
    db $52,$86,$00,$03,$77,$87,$06,$0A;$068641 |
    db $52,$86,$24,$02,$04,$82,$00,$FC;$068649 |
    db $00,$14,$D8,$5C,$C5,$33,$A0,$00;$068651 |
    db $40,$01,$80,$00,$F4,$90,$00,$04;$068659 |
    db $A2,$00,$06,$17,$0E,$00,$C2,$33;$068661 |
    db $87,$06,$40,$00,$80,$00,$10,$A0;$068669 |
    db $88,$FE,$B6,$00,$FF,$B4,$80,$FF;$068671 |
    db $B4,$80,$00,$B6,$10,$01,$0C,$C0;$068679 |
    db $60,$87,$06,$C0,$E7,$AD,$06,$10;$068681 |
    db $93,$86,$03,$C3,$87,$06,$0A,$9E;$068689 |
    db $86,$00,$03,$AB,$87,$06,$0A,$9E;$068691 |
    db $86,$24,$02,$14,$00,$14,$D8,$5C;$068699 |
    db $C5,$33,$A0,$00,$40,$00,$80,$00;$0686A1 |
    db $0C,$90,$00,$08,$A0,$00,$00,$B2;$0686A9 |
    db $00,$FE,$17,$0F,$00,$C0,$33,$87;$0686B1 |
    db $06,$02,$02,$80,$00,$00,$90,$00;$0686B9 |
    db $F4,$A0,$C0,$FE,$B8,$60,$01,$A8;$0686C1 |
    db $40,$01,$80,$00,$FE,$90,$00,$02;$0686C9 |
    db $A0,$00,$04,$B4,$00,$00,$0C,$C0;$0686D1 |
    db $60,$87,$06,$C0,$E7,$AD,$06,$10;$0686D9 |
    db $EB,$86,$03,$C3,$87,$06,$0A,$F6;$0686E1 |
    db $86,$00,$03,$AB,$87,$06,$0A,$F6;$0686E9 |
    db $86,$24,$02,$14,$00,$14,$D8,$5C;$0686F1 |
    db $C5,$33,$A0,$00,$40,$00,$80,$00;$0686F9 |
    db $0C,$90,$00,$02,$A0,$00,$00,$B2;$068701 |
    db $00,$00,$17,$10,$00,$C0,$33,$87;$068709 |
    db $06,$02,$02,$80,$00,$00,$90,$00;$068711 |
    db $0A,$A0,$C0,$FE,$B8,$E0,$FE,$A8;$068719 |
    db $40,$01,$33,$70,$00,$80,$00,$FD;$068721 |
    db $90,$00,$FE,$A0,$00,$04,$B4,$00;$068729 |
    db $00,$0C                    ;$068731 |
    LDA.W $76E1,Y                 ;$068733 |
    BNE CODE_068754               ;$068736 |
    STZ.W $76D1                   ;$068738 |
    LDA.W #$0002                  ;$06873B |
    STA.W $76D3                   ;$06873E |
    STZ.W $76D5                   ;$068741 |
    LDA.W Obj_ScriptWorkRegister,Y;$068744 |
    JSL.L CODE_FL_03987F          ;$068747 |
    STZ.W $76D1                   ;$06874B |
    STZ.W $76D3                   ;$06874E |
    STZ.W $76D5                   ;$068751 |

CODE_068754:
    RTL                           ;$068754 |
    LDA.W #$FFF9                  ;$068755 |
    LDX.W #$FFF7                  ;$068758 |
    JSR.W CODE_FN_06AE6E          ;$06875B |
    BRA CODE_068769               ;$06875E |
    LDA.W #$FFF9                  ;$068760 |
    LDX.W #$FFF7                  ;$068763 |
    JSR.W CODE_FN_06AE6E          ;$068766 |

CODE_068769:
    LDX.W Obj_VAR2,Y              ;$068769 |
    LDA.L DATA8_068078,X          ;$06876C |
    STA.W Obj_DrawCallback,Y      ;$068770 |
    JSR.W CODE_FN_06AE27          ;$068773 |
    RTL                           ;$068776 |
    LDA.W $76D1,Y                 ;$068777 |
    BNE CODE_0687C3               ;$06877A |
    LDA.W Obj_VAR0,Y              ;$06877C |
    LSR A                         ;$06877F |
    BCS UNREACH_0687F0            ;$068780 |
    LDA.W #$2730                  ;$068782 |
    JSL.L CODE_FL_058738          ;$068785 |
    LDY.B $39                     ;$068789 |
    JSL.L CODE_FL_059483          ;$06878B |
    BRA CODE_0687C3               ;$06878F |
    db $B9,$D1,$76,$D0,$2D,$B9,$56,$6D;$068791 |
    db $4A,$B0,$54,$A9,$38,$27,$22,$38;$068799 |
    db $87,$05,$A4,$39,$22,$83,$94,$05;$0687A1 |
    db $80,$18                    ;$0687A9 |
    LDA.W $76D1,Y                 ;$0687AB |
    BNE CODE_0687C3               ;$0687AE |
    LDA.W Obj_VAR0,Y              ;$0687B0 |
    LSR A                         ;$0687B3 |
    BCS UNREACH_0687F0            ;$0687B4 |
    LDA.W #$2734                  ;$0687B6 |
    JSL.L CODE_FL_058738          ;$0687B9 |
    LDY.B $39                     ;$0687BD |
    JSL.L CODE_FL_059483          ;$0687BF |

CODE_0687C3:
    LDX.W Obj_VAR2,Y              ;$0687C3 |
    LDA.W $7491,X                 ;$0687C6 |
    CMP.W #$0030                  ;$0687C9 |
    BEQ CODE_0687DA               ;$0687CC |
    CMP.W #$003A                  ;$0687CE |
    BEQ CODE_0687DA               ;$0687D1 |
    CMP.W #$0050                  ;$0687D3 |
    BEQ CODE_0687DA               ;$0687D6 |
    BRA CODE_0687EB               ;$0687D8 |

CODE_0687DA:
    JSL.L CODE_FL_00A817          ;$0687DA |
    JSL.L CODE_FL_06AEC8          ;$0687DE |
    JSL.L CODE_FL_00A87B          ;$0687E2 |
    JSL.L CODE_FL_06AF6E          ;$0687E6 |
    RTL                           ;$0687EA |

CODE_0687EB:
    TYX                           ;$0687EB |
    JML.L DestroyObject_L         ;$0687EC |

UNREACH_0687F0:
    db $A9,$C9,$AF,$99,$3C,$63,$6B;$0687F0 |
    db $03,$40,$89,$06,$C0,$AD,$88,$06;$0687F7 |
    db $26,$00,$00,$27,$00,$00,$01,$C0;$0687FF |
    db $E7,$AD,$06,$11,$F7,$87,$03,$BC;$068807 |
    db $88,$06,$C0,$63,$88,$06,$E0,$49;$06880F |
    db $14,$EA,$9A,$C5,$33,$A0,$00,$C0;$068817 |
    db $EF,$AD,$06,$11,$30,$88,$44,$06;$06881F |
    db $44,$08,$44,$07,$44,$09,$0E,$25;$068827 |
    db $88,$44,$06,$44,$09,$44,$07,$44;$06882F |
    db $08,$0E,$30,$88,$14,$EA,$9A,$C5;$068837 |
    db $33,$A0,$00,$03,$BC,$88,$06,$C0;$06883F |
    db $EF,$AD,$06,$11,$58,$88    ;$068847 |
    db $48,$06,$48,$08,$48,$07,$48,$09;$06884D |
    db $0E,$4D,$88                ;$068855 |
    db $48,$06,$48,$09,$48,$07,$48,$08;$068858 |
    db $0E                        ;$068860 |
    db $58,$88                    ;$068861 |
    LDA.W #$0000                  ;$068863 |
    STA.W Obj_VAR6,Y              ;$068866 |
    LDA.W #$0004                  ;$068869 |
    LDX.W #$0000                  ;$06886C |
    JSR.W CODE_FN_06AE6E          ;$06886F |
    LDX.W $76D1,Y                 ;$068872 |
    LDA.L DATA8_0688B4,X          ;$068875 |
    STA.W Obj_VAR5,Y              ;$068879 |
    LDA.L DATA8_0688B8,X          ;$06887C |
    JSR.W CODE_FN_06AF04          ;$068880 |
    LDA.W $76E1,Y                 ;$068883 |
    BNE CODE_0688AC               ;$068886 |
    LDX.W Obj_VAR2,Y              ;$068888 |
    LDA.W $76D1,X                 ;$06888B |
    STA.W $76D1                   ;$06888E |
    LDA.W #$0002                  ;$068891 |
    STA.W $76D3                   ;$068894 |
    STY.W $76D5                   ;$068897 |
    LDA.W #$0002                  ;$06889A |
    JSL.L CODE_FL_03987F          ;$06889D |
    LDY.B $39                     ;$0688A1 |
    STZ.W $76D1                   ;$0688A3 |
    STZ.W $76D3                   ;$0688A6 |
    STZ.W $76D5                   ;$0688A9 |

CODE_0688AC:
    RTL                           ;$0688AC |
    LDA.W $76F1,Y                 ;$0688AD |
    STA.W Obj_VAR2,Y              ;$0688B0 |
    RTL                           ;$0688B3 |

DATA8_0688B4:
    db $40,$00,$40,$00            ;$0688B4 |

DATA8_0688B8:
    db $00,$04,$00,$06            ;$0688B8 |
    LDA.W Obj_VAR0,Y              ;$0688BC |
    LSR A                         ;$0688BF |
    BCC CODE_0688C5               ;$0688C0 |
    JMP.W CODE_JP_068A2E          ;$0688C2 |

CODE_0688C5:
    LDA.W $76D1,Y                 ;$0688C5 |
    BNE CODE_0688D3               ;$0688C8 |
    LDA.W #$26E4                  ;$0688CA |
    JSL.L CODE_FL_058738          ;$0688CD |
    BRA CODE_0688DA               ;$0688D1 |

CODE_0688D3:
    LDA.W #$26EC                  ;$0688D3 |
    JSL.L CODE_FL_058738          ;$0688D6 |

CODE_0688DA:
    LDY.B $39                     ;$0688DA |
    JSL.L CODE_FL_059483          ;$0688DC |
    LDA.W Obj_XSpeed,Y            ;$0688E0 |
    BNE CODE_0688E8               ;$0688E3 |
    db $4C,$25,$8A                ;$0688E5 |

CODE_0688E8:
    JSL.L CODE_FL_00A817          ;$0688E8 |
    JSL.L CODE_FL_00A7B4          ;$0688EC |
    JSL.L CODE_FL_06AF85          ;$0688F0 |
    BCC CODE_0688F9               ;$0688F4 |
    JMP.W CODE_JP_068A2E          ;$0688F6 |

CODE_0688F9:
    LDX.W #$0002                  ;$0688F9 |
    LDY.W #$0002                  ;$0688FC |
    LDA.W #$000B                  ;$0688FF |
    JSL.L CODE_FL_D018A9          ;$068902 |
    JSL.L CODE_FL_00A899          ;$068906 |
    BCC CODE_06890F               ;$06890A |
    JMP.W CODE_JP_068A25          ;$06890C |

CODE_06890F:
    LDA.W Obj_VAR6,Y              ;$06890F |
    CMP.W #$0002                  ;$068912 |
    BEQ CODE_06892D               ;$068915 |
    JSL.L CODE_FL_06B171          ;$068917 |
    BEQ CODE_068920               ;$06891B |
    JMP.W CODE_JP_0689BE          ;$06891D |

CODE_068920:
    TYX                           ;$068920 |
    DEC.W Obj_VAR5,X              ;$068921 |
    BNE CODE_068929               ;$068924 |
    JMP.W CODE_JP_068A0E          ;$068926 |

CODE_068929:
    JSR.W CODE_FN_06B015          ;$068929 |
    RTL                           ;$06892C |

CODE_06892D:
    JSL.L CODE_FL_06B171          ;$06892D |
    BNE CODE_068936               ;$068931 |
    db $4C,$F8,$89                ;$068933 |

CODE_068936:
    TYX                           ;$068936 |
    DEC.W Obj_VAR5,X              ;$068937 |
    BNE CODE_06893F               ;$06893A |
    db $4C,$F8,$89                ;$06893C |

CODE_06893F:
    RTL                           ;$06893F |
    LDX.W Obj_VAR2,Y              ;$068940 |
    LDA.W Obj_Table623C,X         ;$068943 |
    BPL CODE_06894B               ;$068946 |
    JMP.W CODE_JP_0689B9          ;$068948 |

CODE_06894B:
    LDA.W Obj_VAR2,X              ;$06894B |
    BPL CODE_068953               ;$06894E |
    JMP.W CODE_JP_0689B9          ;$068950 |

CODE_068953:
    LDA.W Obj_VAR0,Y              ;$068953 |
    LSR A                         ;$068956 |
    BCS CODE_068979               ;$068957 |
    LDA.W $76D1,Y                 ;$068959 |
    BNE UNREACH_068967            ;$06895C |
    LDA.W #$26E8                  ;$06895E |
    JSL.L CODE_FL_058738          ;$068961 |
    BRA CODE_06896E               ;$068965 |

UNREACH_068967:
    db $A9,$F0,$26,$22,$38,$87,$05;$068967 |

CODE_06896E:
    LDY.B $39                     ;$06896E |
    JSL.L CODE_FL_059483          ;$068970 |
    JSL.L CODE_FL_00A87B          ;$068974 |
    RTL                           ;$068978 |

CODE_068979:
    LDX.W Obj_VAR2,Y              ;$068979 |
    LDA.W Obj_XSpeed,X            ;$06897C |
    BPL CODE_068985               ;$06897F |
    EOR.W #$FFFF                  ;$068981 |
    INC A                         ;$068984 |

CODE_068985:
    SEC                           ;$068985 |
    SBC.W #$0100                  ;$068986 |
    BPL CODE_06898E               ;$068989 |
    db $A9,$00,$00                ;$06898B |

CODE_06898E:
    STA.B IdentifySNES            ;$06898E |
    LDA.W Obj_XSpeed,X            ;$068990 |
    PHP                           ;$068993 |
    LDA.B IdentifySNES            ;$068994 |
    PLP                           ;$068996 |
    BPL CODE_06899D               ;$068997 |
    EOR.W #$FFFF                  ;$068999 |
    INC A                         ;$06899C |

CODE_06899D:
    STA.W Obj_XSpeed,X            ;$06899D |
    LDX.W Obj_VAR7,Y              ;$0689A0 |
    LDA.W Obj_YPositionMirror,X   ;$0689A3 |
    CMP.W Obj_YPositionMirror,Y   ;$0689A6 |
    BCC CODE_0689B0               ;$0689A9 |
    LDA.W #$FE80                  ;$0689AB |
    BRA CODE_0689B3               ;$0689AE |

CODE_0689B0:
    LDA.W #$0200                  ;$0689B0 |

CODE_0689B3:
    LDX.W Obj_VAR2,Y              ;$0689B3 |
    STA.W Obj_YSpeed,X            ;$0689B6 |

CODE_JP_0689B9:
    TYX                           ;$0689B9 |
    JML.L DestroyObject_L         ;$0689BA |

CODE_JP_0689BE:
    LDY.W #$0006                  ;$0689BE |
    LDA.W #$883B                  ;$0689C1 |
    LDX.B $39                     ;$0689C4 |
    JSL.L CODE_FL_008F64          ;$0689C6 |
    LDY.B $39                     ;$0689CA |
    LDA.W #$003C                  ;$0689CC |
    STA.W Obj_VAR5,Y              ;$0689CF |
    LDA.W #$0002                  ;$0689D2 |
    STA.W Obj_VAR6,Y              ;$0689D5 |
    LDA.W #$FFFF                  ;$0689D8 |
    STA.W Obj_VAR2,Y              ;$0689DB |
    LDA.W #$FFF0                  ;$0689DE |
    LDX.W Obj_XSpeed,Y            ;$0689E1 |
    BPL CODE_0689EA               ;$0689E4 |
    EOR.W #$FFFF                  ;$0689E6 |
    INC A                         ;$0689E9 |

CODE_0689EA:
    STA.W Obj_XAcceleration,Y     ;$0689EA |
    TYX                           ;$0689ED |
    STZ.W Obj_YSpeed,X            ;$0689EE |
    LDA.W #$0010                  ;$0689F1 |
    STA.W Obj_YAcceleration,Y     ;$0689F4 |
    RTL                           ;$0689F7 |
    db $B9,$92,$68,$8D,$0C,$60,$B9,$0C;$0689F8 |
    db $69,$8D,$0E,$60,$A9,$00,$00,$A2;$068A00 |
    db $43,$00,$22,$EB,$9A,$00    ;$068A08 |

CODE_JP_068A0E:
    LDA.W #$FFFF                  ;$068A0E |
    STA.W Obj_VAR2,Y              ;$068A11 |
    LDA.W #$AFC9                  ;$068A14 |
    STA.W Obj_TickCallbackAddr,Y  ;$068A17 |
    RTL                           ;$068A1A |

CODE_JP_068A1B:
    LDA.W #$0000                  ;$068A1B |
    LDX.W #$001F                  ;$068A1E |
    JSL.L CODE_FL_009AEB          ;$068A21 |

CODE_JP_068A25:
    LDA.W #$0040                  ;$068A25 |
    JSL.L PlaySFX                 ;$068A28 |
    LDY.B $39                     ;$068A2C |

CODE_JP_068A2E:
    LDA.W #$FFFF                  ;$068A2E |
    STA.W Obj_VAR2,Y              ;$068A31 |
    LDA.W #$AFCF                  ;$068A34 |
    STA.W Obj_TickCallbackAddr,Y  ;$068A37 |
    RTL                           ;$068A3A |
    db $15,$78,$AB,$14,$EA,$9A,$C5,$33;$068A3B |
    db $A0,$00,$03,$F8,$8A,$06,$C0,$A4;$068A43 |
    db $8A,$06,$E0,$4A,$C0,$EF,$AD,$06;$068A4B |
    db $11,$65,$8A,$42,$06,$42,$08,$41;$068A53 |
    db $19,$42,$07,$42,$09,$41,$19,$0E;$068A5B |
    db $56,$8A,$42,$06,$42,$09,$41,$19;$068A63 |
    db $42,$07,$42,$08,$41,$19,$0E,$65;$068A6B |
    db $8A                        ;$068A73 |
    db $14,$EA,$9A,$C5,$33,$A0,$00,$03;$068A74 |
    db $F8,$8A,$06,$C0,$EF,$AD,$06,$11;$068A7C |
    db $95,$8A,$44,$06,$44,$08,$42,$19;$068A84 |
    db $44,$07,$44,$09,$42,$19,$0E,$86;$068A8C |
    db $8A,$44,$06,$44,$09,$42,$19,$44;$068A94 |
    db $07,$44,$08,$42,$19,$0E,$95,$8A;$068A9C |
    LDA.W #$0000                  ;$068AA4 |
    STA.W Obj_VAR6,Y              ;$068AA7 |
    LDA.W #$0004                  ;$068AAA |
    LDX.W #$0000                  ;$068AAD |
    JSR.W CODE_FN_06AE6E          ;$068AB0 |
    LDX.W $76D1,Y                 ;$068AB3 |
    LDA.L DATA8_068AF0,X          ;$068AB6 |
    STA.W Obj_VAR5,Y              ;$068ABA |
    LDA.L DATA8_068AF4,X          ;$068ABD |
    JSR.W CODE_FN_06AF04          ;$068AC1 |
    LDA.W #$0000                  ;$068AC4 |
    STA.W $76D1                   ;$068AC7 |
    STY.W $76D3                   ;$068ACA |
    LDA.W #$0004                  ;$068ACD |
    JSL.L CODE_FL_03987F          ;$068AD0 |
    LDA.W #$0002                  ;$068AD4 |
    STA.W $76D1                   ;$068AD7 |
    STY.W $76D3                   ;$068ADA |
    LDA.W #$0004                  ;$068ADD |
    JSL.L CODE_FL_03987F          ;$068AE0 |
    LDY.B $39                     ;$068AE4 |
    STZ.W $76D1                   ;$068AE6 |
    STZ.W $76D3                   ;$068AE9 |
    STZ.W $76D5                   ;$068AEC |
    RTL                           ;$068AEF |

DATA8_068AF0:
    db $40,$00,$40,$00            ;$068AF0 |

DATA8_068AF4:
    db $00,$04,$00,$06            ;$068AF4 |
    LDA.W Obj_VAR0,Y              ;$068AF8 |
    LSR A                         ;$068AFB |
    BCC CODE_068B01               ;$068AFC |
    db $4C,$2E,$8A                ;$068AFE |

CODE_068B01:
    LDA.W $76D1,Y                 ;$068B01 |
    BNE CODE_068B0F               ;$068B04 |
    LDA.W #$26F4                  ;$068B06 |
    JSL.L CODE_FL_058738          ;$068B09 |
    BRA CODE_068B16               ;$068B0D |

CODE_068B0F:
    LDA.W #$26F8                  ;$068B0F |
    JSL.L CODE_FL_058738          ;$068B12 |

CODE_068B16:
    LDY.B $39                     ;$068B16 |
    JSL.L CODE_FL_059483          ;$068B18 |
    JSL.L CODE_FL_00A817          ;$068B1C |
    JSL.L CODE_FL_00A7B4          ;$068B20 |
    JSL.L CODE_FL_06AF85          ;$068B24 |
    BCC CODE_068B30               ;$068B28 |
    JSL.L CODE_FL_00A899          ;$068B2A |
    BRA CODE_068B46               ;$068B2E |

CODE_068B30:
    LDX.W #$0002                  ;$068B30 |
    LDY.W #$0002                  ;$068B33 |
    LDA.W #$000B                  ;$068B36 |
    JSL.L CODE_FL_D018A9          ;$068B39 |
    JSL.L CODE_FL_00A899          ;$068B3D |
    BCC CODE_068B46               ;$068B41 |
    JMP.W CODE_JP_068A1B          ;$068B43 |

CODE_068B46:
    LDA.W Obj_VAR6,Y              ;$068B46 |
    CMP.W #$0002                  ;$068B49 |
    BEQ UNREACH_068B6A            ;$068B4C |
    JSL.L CODE_FL_00E7E6          ;$068B4E |
    BCC CODE_068B57               ;$068B52 |
    db $4C,$0E,$8A                ;$068B54 |

CODE_068B57:
    JSL.L CODE_FL_06B171          ;$068B57 |
    BNE UNREACH_068B7D            ;$068B5B |
    TYX                           ;$068B5D |
    DEC.W Obj_VAR5,X              ;$068B5E |
    BNE CODE_068B66               ;$068B61 |
    db $4C,$0E,$8A                ;$068B63 |

CODE_068B66:
    JSR.W CODE_FN_06B029          ;$068B66 |
    RTL                           ;$068B69 |

UNREACH_068B6A:
    db $22,$71,$B1,$06,$D0,$03,$4C,$F8;$068B6A |
    db $89,$BB,$DE,$B8,$6F,$D0,$03,$4C;$068B72 |
    db $F8,$89,$6B                ;$068B7A |

UNREACH_068B7D:
    db $A0,$06,$00,$A9,$74,$8A,$A6,$39;$068B7D |
    db $22,$64,$8F,$00,$A4,$39,$A9,$3C;$068B85 |
    db $00,$99,$B8,$6F,$A9,$02,$00,$99;$068B8D |
    db $32,$70,$A9,$F0,$FF,$BE,$6E,$6B;$068B95 |
    db $10,$04,$49,$FF,$FF,$1A,$99,$62;$068B9D |
    db $6C,$BB,$9E,$E8,$6B,$A9,$10,$00;$068BA5 |
    db $99,$DC,$6C,$6B            ;$068BAD |
    db $14,$EA,$9A,$C5,$33,$A0,$00,$26;$068BB1 |
    db $00,$00,$27,$00,$00,$03,$29,$8C;$068BB9 |
    db $06,$C0,$13,$8C,$06,$C0,$E2,$AD;$068BC1 |
    db $06,$10,$F0,$8B,$29,$F4,$FF,$80;$068BC9 |
    db $00,$FE,$A0,$80,$00,$B0,$80,$01;$068BD1 |
    db $44,$02,$B0,$80,$FE,$44,$04,$80;$068BD9 |
    db $00,$02,$A0,$80,$FF,$44,$03,$B0;$068BE1 |
    db $80,$01,$44,$05,$0E,$D0,$8B,$29;$068BE9 |
    db $0C,$00,$80,$00,$02,$A0,$80,$FF;$068BF1 |
    db $B0,$80,$FE,$44,$02,$B0,$80,$01;$068BF9 |
    db $44,$04,$80,$00,$FE,$A0,$80,$00;$068C01 |
    db $44,$03,$B0,$80,$FE,$44,$05,$0E;$068C09 |
    db $F3,$8B                    ;$068C11 |
    LDA.W #$FFFC                  ;$068C13 |
    LDX.W Obj_VAR1,Y              ;$068C16 |
    BPL CODE_068C1F               ;$068C19 |
    EOR.W #$FFFF                  ;$068C1B |
    INC A                         ;$068C1E |

CODE_068C1F:
    STA.W Obj_XPosition,Y         ;$068C1F |
    LDA.W $76E1,Y                 ;$068C22 |
    STA.W Obj_VAR2,Y              ;$068C25 |
    RTL                           ;$068C28 |
    JSL.L CODE_FL_00A726          ;$068C29 |
    LDX.W Obj_VAR2,Y              ;$068C2D |
    LDA.W Obj_VAR2,X              ;$068C30 |
    BPL CODE_068C3A               ;$068C33 |
    TYX                           ;$068C35 |
    JML.L DestroyObject_L         ;$068C36 |

CODE_068C3A:
    RTL                           ;$068C3A |
    db $14,$74,$5C,$C5,$33,$A0,$00,$03;$068C3B |
    db $81,$8C,$06,$E0,$68,$C0,$6A,$8C;$068C43 |
    db $06,$80,$00,$03,$41,$1A,$41,$1C;$068C4B |
    db $41,$1E,$41,$20,$41,$22,$41,$24;$068C53 |
    db $41,$26,$41,$28,$41,$2A,$41,$2C;$068C5B |
    db $41,$2E,$41,$30,$0E,$4F,$8C;$068C63 |
    LDX.W Obj_VAR2,Y              ;$068C6A |
    LDA.L UNREACH_068074,X        ;$068C6D |
    STA.W Obj_DrawCallback,Y      ;$068C71 |
    LDA.W #$0040                  ;$068C74 |
    STA.W Obj_VAR5,Y              ;$068C77 |
    LDA.W #$0010                  ;$068C7A |
    JSR.W CODE_FN_06AE5D          ;$068C7D |
    RTL                           ;$068C80 |
    LDA.W Obj_VAR0,Y              ;$068C81 |
    LSR A                         ;$068C84 |
    BCS CODE_068CCC               ;$068C85 |
    LDA.W #$272C                  ;$068C87 |
    JSL.L CODE_FL_058738          ;$068C8A |
    LDY.B $39                     ;$068C8E |
    JSL.L CODE_FL_059483          ;$068C90 |
    JSL.L CODE_FL_06AEAE          ;$068C94 |
    JSL.L CODE_FL_06AF85          ;$068C98 |
    JSL.L CODE_FL_06B09B          ;$068C9C |
    JSL.L CODE_FL_00A899          ;$068CA0 |
    BCS CODE_068CB3               ;$068CA4 |
    JSL.L CODE_FL_06B171          ;$068CA6 |
    BNE CODE_068CB3               ;$068CAA |
    TYX                           ;$068CAC |
    DEC.W Obj_VAR5,X              ;$068CAD |
    BEQ CODE_068CCC               ;$068CB0 |
    RTL                           ;$068CB2 |

CODE_068CB3:
    LDA.W #$FFFF                  ;$068CB3 |
    STA.W ObjVar1_Temp            ;$068CB6 |
    STZ.W ObjVar3_Temp            ;$068CB9 |
    STZ.W ObjVar4_Temp            ;$068CBC |
    LDA.W #$0001                  ;$068CBF |
    LDX.W #$0000                  ;$068CC2 |
    LDY.W #$0000                  ;$068CC5 |
    JSL.L CODE_FL_D0243D          ;$068CC8 |

CODE_068CCC:
    LDA.W #$AFC9                  ;$068CCC |
    STA.W Obj_TickCallbackAddr,Y  ;$068CCF |
    RTL                           ;$068CD2 |
    db $E0,$63,$03,$04,$8D,$06,$14,$58;$068CD3 |
    db $5D,$C5,$33,$A0,$00,$C0,$EA,$8C;$068CDB |
    db $06,$80,$00,$07,$40,$00,$01;$068CE3 |
    LDX.W Obj_VAR2,Y              ;$068CEA |
    LDA.L UNREACH_068074,X        ;$068CED |
    STA.W Obj_DrawCallback,Y      ;$068CF1 |
    LDA.W #$0014                  ;$068CF4 |
    STA.W Obj_VAR5,Y              ;$068CF7 |
    LDA.W #$0014                  ;$068CFA |
    LDX.W #$0000                  ;$068CFD |
    JSR.W CODE_FN_06AE6E          ;$068D00 |
    RTL                           ;$068D03 |
    LDA.W Obj_VAR0,Y              ;$068D04 |
    LSR A                         ;$068D07 |
    BCS CODE_068D4E               ;$068D08 |
    LDA.W #$2776                  ;$068D0A |
    JSL.L CODE_FL_058738          ;$068D0D |
    LDY.B $39                     ;$068D11 |
    JSL.L CODE_FL_059483          ;$068D13 |
    JSL.L CODE_FL_06AEC8          ;$068D17 |
    JSL.L CODE_FL_06AF85          ;$068D1B |
    BCS CODE_068D38               ;$068D1F |
    JSL.L CODE_FL_06B09B          ;$068D21 |
    JSL.L CODE_FL_00A899          ;$068D25 |
    BCS CODE_068D38               ;$068D29 |
    JSL.L CODE_FL_06B171          ;$068D2B |
    BNE CODE_068D38               ;$068D2F |
    TYX                           ;$068D31 |
    DEC.W Obj_VAR5,X              ;$068D32 |
    BEQ CODE_068D4E               ;$068D35 |
    RTL                           ;$068D37 |

CODE_068D38:
    LDA.W Obj_XPositionMirror,Y   ;$068D38 |
    STA.W ObjXPos_Temp            ;$068D3B |
    LDA.W Obj_YPositionMirror,Y   ;$068D3E |
    STA.W ObjYPos_Temp            ;$068D41 |
    LDA.W #$000E                  ;$068D44 |
    LDX.W #$0043                  ;$068D47 |
    JSL.L CODE_FL_009AEB          ;$068D4A |

CODE_068D4E:
    LDA.W #$AFC9                  ;$068D4E |
    STA.W Obj_TickCallbackAddr,Y  ;$068D51 |
    RTL                           ;$068D54 |
    db $03,$8D,$8D,$06,$14,$58,$5D,$C5;$068D55 |
    db $33,$A0,$00,$C0,$6A,$8D,$06,$80;$068D5D |
    db $00,$0E,$40,$00,$01        ;$068D65 |
    LDX.W Obj_VAR2,Y              ;$068D6A |
    LDA.L UNREACH_068074,X        ;$068D6D |
    STA.W Obj_DrawCallback,Y      ;$068D71 |
    LDA.W #$0006                  ;$068D74 |
    STA.W Obj_VAR5,Y              ;$068D77 |
    LDA.W #$0009                  ;$068D7A |
    JSL.L CallRNG_ModA            ;$068D7D |
    CLC                           ;$068D81 |
    ADC.W #$FFFC                  ;$068D82 |
    TAX                           ;$068D85 |
    LDA.W #$000A                  ;$068D86 |
    JSR.W CODE_FN_06AE6E          ;$068D89 |
    RTL                           ;$068D8C |
    LDA.W Obj_VAR0,Y              ;$068D8D |
    LSR A                         ;$068D90 |
    BCS CODE_068DC8               ;$068D91 |
    LDA.W #$2772                  ;$068D93 |
    JSL.L CODE_FL_058738          ;$068D96 |
    LDY.B $39                     ;$068D9A |
    JSL.L CODE_FL_059483          ;$068D9C |
    JSL.L CODE_FL_06AEC8          ;$068DA0 |
    JSL.L CODE_FL_06AF85          ;$068DA4 |
    BCS CODE_068DC1               ;$068DA8 |
    JSL.L CODE_FL_06B09B          ;$068DAA |
    JSL.L CODE_FL_00A899          ;$068DAE |
    BCS CODE_068DC1               ;$068DB2 |
    JSL.L CODE_FL_06B171          ;$068DB4 |
    BNE CODE_068DC1               ;$068DB8 |
    TYX                           ;$068DBA |
    DEC.W Obj_VAR5,X              ;$068DBB |
    BEQ CODE_068DC8               ;$068DBE |
    RTL                           ;$068DC0 |

CODE_068DC1:
    LDX.W #$006B                  ;$068DC1 |
    JSL.L CODE_FL_009AEB          ;$068DC4 |

CODE_068DC8:
    LDA.W #$AFC9                  ;$068DC8 |
    STA.W Obj_TickCallbackAddr,Y  ;$068DCB |
    RTL                           ;$068DCE |
    db $14,$2C,$5D,$C5,$03,$11,$8E,$06;$068DCF |
    db $C0,$DE,$8D,$06,$47,$02,$00;$068DD7 |
    LDX.W Obj_VAR2,Y              ;$068DDE |
    LDA.L UNREACH_068074,X        ;$068DE1 |
    STA.W Obj_DrawCallback,Y      ;$068DE5 |
    LDA.W #$0B00                  ;$068DE8 |
    JSR.W CODE_FN_06AF04          ;$068DEB |
    LDA.W #$0100                  ;$068DEE |
    JSL.L CallRNG_ModA            ;$068DF1 |
    ASL A                         ;$068DF5 |
    ASL A                         ;$068DF6 |
    CLC                           ;$068DF7 |
    ADC.W #$FE00                  ;$068DF8 |
    STA.W Obj_YSpeed,Y            ;$068DFB |
    LDA.W #$0009                  ;$068DFE |
    JSL.L CallRNG_ModA            ;$068E01 |
    CLC                           ;$068E05 |
    ADC.W #$FFFC                  ;$068E06 |
    TAX                           ;$068E09 |
    LDA.W #$000C                  ;$068E0A |
    JSR.W CODE_FN_06AE6E          ;$068E0D |
    RTL                           ;$068E10 |
    LDA.W Obj_VAR0,Y              ;$068E11 |
    LSR A                         ;$068E14 |
    BCS CODE_068E48               ;$068E15 |
    LDA.W #$2758                  ;$068E17 |
    JSL.L CODE_FL_058738          ;$068E1A |
    LDY.B $39                     ;$068E1E |
    JSL.L CODE_FL_059483          ;$068E20 |
    JSL.L CODE_FL_00A7B4          ;$068E24 |
    JSL.L CODE_FL_06AF85          ;$068E28 |
    BCS CODE_068E48               ;$068E2C |
    LDX.W #$0008                  ;$068E2E |
    LDY.W #$0006                  ;$068E31 |
    LDA.W #$000B                  ;$068E34 |
    JSL.L CODE_FL_D018A9          ;$068E37 |
    JSL.L CODE_FL_00A899          ;$068E3B |
    BCS CODE_068E48               ;$068E3F |
    JSL.L CODE_FL_06B171          ;$068E41 |
    BNE CODE_068E48               ;$068E45 |
    RTL                           ;$068E47 |

CODE_068E48:
    LDA.W #$AFC9                  ;$068E48 |
    STA.W Obj_TickCallbackAddr,Y  ;$068E4B |
    RTL                           ;$068E4E |
    db $14,$2C,$5D,$C5,$33,$A0,$00,$03;$068E4F |
    db $7E,$8E,$06,$C0,$67,$8E,$06,$80;$068E57 |
    db $00,$14,$A0,$C0,$FD,$40,$00,$01;$068E5F |
    LDX.W Obj_VAR2,Y              ;$068E67 |
    LDA.L UNREACH_068074,X        ;$068E6A |
    STA.W Obj_DrawCallback,Y      ;$068E6E |
    LDA.W #$0008                  ;$068E71 |
    STA.W Obj_VAR5,Y              ;$068E74 |
    LDA.W #$0014                  ;$068E77 |
    JSR.W CODE_FN_06AE5D          ;$068E7A |
    RTL                           ;$068E7D |
    LDA.W Obj_VAR0,Y              ;$068E7E |
    LSR A                         ;$068E81 |
    BCS CODE_068ED0               ;$068E82 |
    LDA.W #$275C                  ;$068E84 |
    JSL.L CODE_FL_058738          ;$068E87 |
    LDY.B $39                     ;$068E8B |
    JSL.L CODE_FL_059483          ;$068E8D |
    JSL.L CODE_FL_06AEAE          ;$068E91 |
    JSL.L CODE_FL_06AF85          ;$068E95 |
    BCC CODE_068EA1               ;$068E99 |
    JSL.L CODE_FL_00A899          ;$068E9B |
    BRA CODE_068EAB               ;$068E9F |

CODE_068EA1:
    JSL.L CODE_FL_06B09B          ;$068EA1 |
    JSL.L CODE_FL_00A899          ;$068EA5 |
    BCS CODE_068EB8               ;$068EA9 |

CODE_068EAB:
    JSL.L CODE_FL_06B171          ;$068EAB |
    BNE CODE_068EB8               ;$068EAF |
    TYX                           ;$068EB1 |
    DEC.W Obj_VAR5,X              ;$068EB2 |
    BEQ CODE_068ED0               ;$068EB5 |
    RTL                           ;$068EB7 |

CODE_068EB8:
    LDY.B $39                     ;$068EB8 |
    LDA.W Obj_XPositionMirror,Y   ;$068EBA |
    STA.W ObjXPos_Temp            ;$068EBD |
    LDA.W Obj_YPositionMirror,Y   ;$068EC0 |
    STA.W ObjYPos_Temp            ;$068EC3 |
    LDA.W #$000E                  ;$068EC6 |
    LDX.W #$0043                  ;$068EC9 |
    JSL.L CODE_FL_009AEB          ;$068ECC |

CODE_068ED0:
    LDA.W #$AFC9                  ;$068ED0 |
    STA.W Obj_TickCallbackAddr,Y  ;$068ED3 |
    RTL                           ;$068ED6 |
    db $14,$2C,$5D,$C5,$33,$A0,$00,$03;$068ED7 |
    db $02,$8F,$06,$C0,$F1,$8E,$06,$80;$068EDF |
    db $00,$0A,$A0,$E0,$FE,$40,$00,$02;$068EE7 |
    db $08,$00                    ;$068EEF |
    LDX.W Obj_VAR2,Y              ;$068EF1 |
    LDA.L UNREACH_068074,X        ;$068EF4 |
    STA.W Obj_DrawCallback,Y      ;$068EF8 |
    LDA.W #$0014                  ;$068EFB |
    JSR.W CODE_FN_06AE5D          ;$068EFE |
    RTL                           ;$068F01 |
    LDA.W Obj_VAR0,Y              ;$068F02 |
    LSR A                         ;$068F05 |
    BCS CODE_068ED0               ;$068F06 |
    LDA.W #$275C                  ;$068F08 |
    JSL.L CODE_FL_058738          ;$068F0B |
    LDY.B $39                     ;$068F0F |
    JSL.L CODE_FL_059483          ;$068F11 |
    JSL.L CODE_FL_06AEAE          ;$068F15 |
    JSL.L CODE_FL_06AF85          ;$068F19 |
    JSL.L CODE_FL_06B09B          ;$068F1D |
    JSL.L CODE_FL_00A899          ;$068F21 |
    BCS CODE_068EB8               ;$068F25 |
    RTL                           ;$068F27 |
    db $E0,$AB,$03,$72,$8F,$06,$C0,$9B;$068F28 |
    db $8F,$06,$33,$A0,$00,$C0,$58,$8F;$068F30 |
    db $06,$21,$06,$0F,$02,$41,$8F,$4E;$068F38 |
    db $8F,$03,$72,$8F,$06,$42,$02,$19;$068F40 |
    db $06,$01,$00,$0E,$39,$8F,$03,$72;$068F48 |
    db $8F,$06,$80,$00,$0A,$44,$00,$00;$068F50 |
    LDX.W Obj_VAR2,Y              ;$068F58 |
    LDA.L UNREACH_068074,X        ;$068F5B |
    STA.W Obj_DrawCallback,Y      ;$068F5F |
    LDA.W #$0000                  ;$068F62 |
    STA.W Obj_VAR6,Y              ;$068F65 |
    LDA.W #$0010                  ;$068F68 |
    LDX.W #$0002                  ;$068F6B |
    JSR.W CODE_FN_06AE6E          ;$068F6E |
    RTL                           ;$068F71 |
    LDA.W Obj_VAR0,Y              ;$068F72 |
    LSR A                         ;$068F75 |
    BCS CODE_068F94               ;$068F76 |
    LDA.W #$2782                  ;$068F78 |
    JSL.L CODE_FL_058738          ;$068F7B |
    LDY.B $39                     ;$068F7F |
    JSL.L CODE_FL_059483          ;$068F81 |
    JSL.L CODE_FL_06AEC8          ;$068F85 |
    JSL.L CODE_FL_06AF85          ;$068F89 |
    BCS CODE_068F94               ;$068F8D |
    JSL.L CODE_FL_00A899          ;$068F8F |
    RTL                           ;$068F93 |

CODE_068F94:
    LDA.W #$AFC9                  ;$068F94 |
    STA.W Obj_TickCallbackAddr,Y  ;$068F97 |
    RTL                           ;$068F9A |
    CPY.W #$000E                  ;$068F9B |
    BCS CODE_068FAD               ;$068F9E |
    LDA.W #$5DA4                  ;$068FA0 |
    STA.W Obj_SpriteMapAddr,Y     ;$068FA3 |
    LDA.W #$00C5                  ;$068FA6 |
    STA.W Obj_SpriteMapBank,Y     ;$068FA9 |
    RTL                           ;$068FAC |

CODE_068FAD:
    LDA.W #$5DCE                  ;$068FAD |
    STA.W Obj_SpriteMapAddr,Y     ;$068FB0 |
    LDA.W #$00C5                  ;$068FB3 |
    STA.W Obj_SpriteMapBank,Y     ;$068FB6 |
    RTL                           ;$068FB9 |
    db $E0,$AC,$C0,$9B,$8F,$06,$33,$A0;$068FBA |
    db $00,$C0,$F6,$8F,$06,$21,$06,$0F;$068FC2 |
    db $03,$D1,$8F,$DE,$8F,$EC,$8F,$03;$068FCA |
    db $56,$90,$06,$42,$02,$19,$06,$01;$068FD2 |
    db $00,$0E,$C7,$8F,$03,$0D,$90,$06;$068FDA |
    db $80,$00,$06,$44,$04,$41,$02,$0E;$068FE2 |
    db $E5,$8F,$03,$56,$90,$06,$80,$00;$068FEA |
    db $04,$44,$00,$00            ;$068FF2 |
    LDX.W Obj_VAR2,Y              ;$068FF6 |
    LDA.L UNREACH_068074,X        ;$068FF9 |
    STA.W Obj_DrawCallback,Y      ;$068FFD |
    LDA.W #$0000                  ;$069000 |
    STA.W Obj_VAR6,Y              ;$069003 |
    LDA.W #$0010                  ;$069006 |
    JSR.W CODE_FN_06AE5D          ;$069009 |
    RTL                           ;$06900C |
    LDA.W #$9019                  ;$06900D |
    STA.W Obj_TickCallbackAddr,Y  ;$069010 |
    LDA.W #$0014                  ;$069013 |
    STA.W Obj_VAR5,Y              ;$069016 |
    LDA.W Obj_VAR0,Y              ;$069019 |
    LSR A                         ;$06901C |
    BCS CODE_069078               ;$06901D |
    LDA.W #$2786                  ;$06901F |
    JSL.L CODE_FL_058738          ;$069022 |
    LDY.B $39                     ;$069026 |
    JSL.L CODE_FL_059483          ;$069028 |
    JSL.L CODE_FL_06AEC8          ;$06902C |
    JSL.L CODE_FL_06AF85          ;$069030 |
    BCS CODE_069078               ;$069034 |
    JSL.L CODE_FL_00A899          ;$069036 |
    TYX                           ;$06903A |
    DEC.W Obj_VAR5,X              ;$06903B |
    BEQ CODE_069041               ;$06903E |
    RTL                           ;$069040 |

CODE_069041:
    LDY.W #$0006                  ;$069041 |
    LDA.W #$8FC7                  ;$069044 |
    LDX.B $39                     ;$069047 |
    JSL.L CODE_FL_008F64          ;$069049 |
    LDY.B $39                     ;$06904D |
    LDA.W #$0002                  ;$06904F |
    STA.W Obj_VAR6,Y              ;$069052 |
    RTL                           ;$069055 |
    LDA.W Obj_VAR0,Y              ;$069056 |
    LSR A                         ;$069059 |
    BCS CODE_069078               ;$06905A |
    LDA.W #$2786                  ;$06905C |
    JSL.L CODE_FL_058738          ;$06905F |
    LDY.B $39                     ;$069063 |
    JSL.L CODE_FL_059483          ;$069065 |
    JSL.L CODE_FL_06AEC8          ;$069069 |
    JSL.L CODE_FL_06AF85          ;$06906D |
    BCS CODE_069078               ;$069071 |
    JSL.L CODE_FL_00A899          ;$069073 |
    RTL                           ;$069077 |

CODE_069078:
    LDA.W #$AFC9                  ;$069078 |
    STA.W Obj_TickCallbackAddr,Y  ;$06907B |
    RTL                           ;$06907E |
    db $E0,$AE,$03,$D4,$90,$06,$C0,$9B;$06907F |
    db $8F,$06,$33,$A0,$00,$C0,$B7,$90;$069087 |
    db $06,$21,$06,$0F,$03,$9A    ;$06908F |
    db $90                        ;$069095 |
    db $A3,$90,$AF,$90,$41,$0A,$19,$06;$069096 |
    db $01,$00,$0E,$90,$90,$80,$00,$06;$06909E |
    db $42,$06,$19,$06,$02,$00,$0E,$90;$0690A6 |
    db $90,$80,$00,$06,$40,$08,$02,$20;$0690AE |
    db $00                        ;$0690B6 |
    LDX.W Obj_VAR2,Y              ;$0690B7 |
    LDA.L UNREACH_068074,X        ;$0690BA |
    STA.W Obj_DrawCallback,Y      ;$0690BE |
    LDA.W #$0002                  ;$0690C1 |
    STA.W Obj_VAR5,Y              ;$0690C4 |
    LDA.W IdentifySNES            ;$0690C7 |
    STA.W Obj_VAR6,Y              ;$0690CA |
    LDA.W #$0010                  ;$0690CD |
    JSR.W CODE_FN_06AE5D          ;$0690D0 |
    RTL                           ;$0690D3 |
    LDA.W Obj_VAR0,Y              ;$0690D4 |
    LSR A                         ;$0690D7 |
    BCS UNREACH_0690F7            ;$0690D8 |
    LDA.W #$278E                  ;$0690DA |
    JSL.L CODE_FL_058738          ;$0690DD |
    LDY.B $39                     ;$0690E1 |
    JSL.L CODE_FL_059483          ;$0690E3 |
    JSL.L CODE_FL_06AEC8          ;$0690E7 |
    JSL.L CODE_FL_06AF85          ;$0690EB |
    JSL.L CODE_FL_00A899          ;$0690EF |
    JSR.W CODE_FN_069118          ;$0690F3 |
    RTL                           ;$0690F6 |

UNREACH_0690F7:
    db $A9,$C9,$AF,$99,$3C,$63,$6B,$9A;$0690F7 |
    db $90,$A3,$90,$AF,$90,$01,$00,$02;$0690FF |
    db $00,$02,$00,$00,$00,$01,$00,$02;$069107 |
    db $00,$20,$00,$00,$00,$00,$06,$00;$06910F |
    db $06                        ;$069117 |

CODE_FN_069118:
    LDA.W $3094                   ;$069118 |
    AND.W #$0001                  ;$06911B |
    BNE CODE_06912A               ;$06911E |
    LDA.W #$2010                  ;$069120 |
    LDX.W #$0081                  ;$069123 |
    JSL.L CODE_FL_009AEB          ;$069126 |

CODE_06912A:
    RTS                           ;$06912A |
    db $E0,$AF,$03,$A9,$91,$06,$C0,$9B;$06912B |
    db $8F,$06,$33,$A0,$00,$C0,$6C,$91;$069133 |
    db $06,$80,$00,$06,$41,$0A,$41,$0C;$06913B |
    db $41,$0D,$41,$0A,$41,$0E,$41,$0F;$069143 |
    db $41,$0A,$41,$10,$41,$11,$41,$0A;$06914B |
    db $41,$12,$41,$0C,$41,$0A,$41,$0D;$069153 |
    db $41,$0E,$41,$0A,$41,$0F,$41,$10;$06915B |
    db $41,$0A,$41,$11,$41,$12,$0E,$3F;$069163 |
    db $91                        ;$06916B |
    LDX.W Obj_VAR2,Y              ;$06916C |
    LDA.L DATA8_068078,X          ;$06916F |
    STA.W Obj_DrawCallback,Y      ;$069173 |
    LDA.W #$0040                  ;$069176 |
    STA.W Obj_VAR5,Y              ;$069179 |
    STZ.W $76D1                   ;$06917C |
    STZ.W $76D3                   ;$06917F |
    STZ.W $76D5                   ;$069182 |
    LDA.W #$0025                  ;$069185 |
    JSL.L CODE_FL_03987F          ;$069188 |
    LDA.W #$0002                  ;$06918C |
    STA.W $76D1                   ;$06918F |
    STZ.W $76D3                   ;$069192 |
    STZ.W $76D5                   ;$069195 |
    LDA.W #$0025                  ;$069198 |
    JSL.L CODE_FL_03987F          ;$06919B |
    STZ.W $76D1                   ;$06919F |
    STZ.W $76D3                   ;$0691A2 |
    STZ.W $76D5                   ;$0691A5 |
    RTL                           ;$0691A8 |
    LDA.W Obj_VAR0,Y              ;$0691A9 |
    LSR A                         ;$0691AC |
    BCS UNREACH_0691D2            ;$0691AD |
    LDA.W #$2792                  ;$0691AF |
    JSL.L CODE_FL_058738          ;$0691B2 |
    LDY.B $39                     ;$0691B6 |
    JSL.L CODE_FL_059483          ;$0691B8 |
    JSL.L CODE_FL_06AEC8          ;$0691BC |
    JSL.L CODE_FL_06AF85          ;$0691C0 |
    JSL.L CODE_FL_00A899          ;$0691C4 |
    TYX                           ;$0691C8 |
    DEC.W Obj_VAR5,X              ;$0691C9 |
    BEQ UNREACH_0691D2            ;$0691CC |
    JSR.W CODE_FN_0691D9          ;$0691CE |
    RTL                           ;$0691D1 |

UNREACH_0691D2:
    db $A9,$C9,$AF,$99,$3C,$63,$6B;$0691D2 |

CODE_FN_0691D9:
    LDA.W $3094                   ;$0691D9 |
    AND.W #$0001                  ;$0691DC |
    BNE CODE_0691EB               ;$0691DF |
    LDA.W #$1616                  ;$0691E1 |
    LDX.W #$0081                  ;$0691E4 |
    JSL.L CODE_FL_009AEB          ;$0691E7 |

CODE_0691EB:
    RTS                           ;$0691EB |
    db $C0,$9B,$8F,$06,$33,$A0,$00,$03;$0691EC |
    db $37,$92,$06,$C0,$07,$92,$06,$05;$0691F4 |
    db $03,$41,$13,$41,$14,$41,$13,$41;$0691FC |
    db $14,$07,$00                ;$069204 |
    LDX.W Obj_VAR2,Y              ;$069207 |
    LDA.L DATA8_068078,X          ;$06920A |
    STA.W Obj_DrawCallback,Y      ;$06920E |
    LDA.W #$FC00                  ;$069211 |
    STA.W Obj_XSpeed,Y            ;$069214 |
    LDA.W #$0040                  ;$069217 |
    STA.W Obj_XAcceleration,Y     ;$06921A |
    LDX.W $76D1,Y                 ;$06921D |
    LDA.L DATA8_06922F,X          ;$069220 |
    STA.W Obj_YSpeed,Y            ;$069224 |
    LDA.L DATA8_069233,X          ;$069227 |
    STA.W Obj_YAcceleration,Y     ;$06922B |
    RTL                           ;$06922E |

DATA8_06922F:
    db $00,$FE,$00,$02            ;$06922F |

DATA8_069233:
    db $20,$00,$E0,$FF            ;$069233 |
    LDA.W Obj_VAR0,Y              ;$069237 |
    LSR A                         ;$06923A |
    BCS UNREACH_0691D2            ;$06923B |
    LDA.W #$2792                  ;$06923D |
    JSL.L CODE_FL_058738          ;$069240 |
    LDY.B $39                     ;$069244 |
    JSL.L CODE_FL_059483          ;$069246 |
    JSL.L CODE_FL_06AEC8          ;$06924A |
    JSL.L CODE_FL_06AF85          ;$06924E |
    JSL.L CODE_FL_00A899          ;$069252 |
    RTL                           ;$069256 |
    db $14,$F8,$5C,$C5,$33,$A0,$00,$C0;$069257 |
    db $A3,$92,$06,$21,$06,$0F,$04,$6E;$06925F |
    db $92,$78,$92,$9A,$92,$9E,$92,$03;$069267 |
    db $CC,$92,$06,$80,$00,$08,$40,$06;$06926F |
    db $01,$03,$00,$93,$06,$C0,$89,$92;$069277 |
    db $06,$90,$00,$FA,$B0,$40,$01,$48;$06927F |
    db $06,$00                    ;$069287 |
    LDA.W Obj_XSpeed,Y            ;$069289 |
    BPL CODE_069293               ;$06928C |
    db $A9,$00,$01,$80,$03        ;$06928E |

CODE_069293:
    LDA.W #$FF00                  ;$069293 |
    STA.W Obj_XSpeed,Y            ;$069296 |
    RTL                           ;$069299 |
    db $04,$4C,$08,$00,$03,$C9,$AF,$06;$06929A |
    db $01                        ;$0692A2 |
    LDX.W Obj_VAR2,Y              ;$0692A3 |
    LDA.L UNREACH_068074,X        ;$0692A6 |
    STA.W Obj_DrawCallback,Y      ;$0692AA |
    LDA.W #$0040                  ;$0692AD |
    STA.W Obj_VAR5,Y              ;$0692B0 |
    LDA.W #$0000                  ;$0692B3 |
    STA.W Obj_VAR6,Y              ;$0692B6 |
    LDA.W #$0009                  ;$0692B9 |
    JSL.L CallRNG_ModA            ;$0692BC |
    CLC                           ;$0692C0 |
    ADC.W #$0000                  ;$0692C1 |
    TAX                           ;$0692C4 |
    LDA.W #$000C                  ;$0692C5 |
    JSR.W CODE_FN_06AE6E          ;$0692C8 |
    RTL                           ;$0692CB |
    LDA.W Obj_VAR0,Y              ;$0692CC |
    LSR A                         ;$0692CF |
    BCS CODE_069309               ;$0692D0 |
    LDA.W #$2740                  ;$0692D2 |
    JSL.L CODE_FL_058738          ;$0692D5 |
    LDY.B $39                     ;$0692D9 |
    JSL.L CODE_FL_059483          ;$0692DB |
    JSL.L CODE_FL_06AEC8          ;$0692DF |
    JSL.L CODE_FL_06AF85          ;$0692E3 |
    BCS CODE_069309               ;$0692E7 |
    JSL.L CODE_FL_06B09B          ;$0692E9 |
    JSL.L CODE_FL_00A899          ;$0692ED |
    BCS CODE_06931E               ;$0692F1 |
    JSL.L CODE_FL_06B171          ;$0692F3 |
    BNE CODE_06931E               ;$0692F7 |
    TYX                           ;$0692F9 |
    DEC.W Obj_VAR5,X              ;$0692FA |
    BEQ CODE_069309               ;$0692FD |
    RTL                           ;$0692FF |
    JSL.L CODE_FL_06AEAE          ;$069300 |
    JSL.L CODE_FL_00A899          ;$069304 |
    RTL                           ;$069308 |

CODE_069309:
    LDY.W #$0006                  ;$069309 |
    LDA.W #$9262                  ;$06930C |
    LDX.B $39                     ;$06930F |
    JSL.L CODE_FL_008F64          ;$069311 |
    LDY.B $39                     ;$069315 |
    LDA.W #$0003                  ;$069317 |
    STA.W Obj_VAR6,Y              ;$06931A |
    RTL                           ;$06931D |

CODE_06931E:
    LDY.W #$0006                  ;$06931E |
    LDA.W #$9262                  ;$069321 |
    LDX.B $39                     ;$069324 |
    JSL.L CODE_FL_008F64          ;$069326 |
    LDY.B $39                     ;$06932A |
    LDA.W #$0003                  ;$06932C |
    JSL.L CallRNG_ModA            ;$06932F |
    ASL A                         ;$069333 |
    TAX                           ;$069334 |
    LDA.L DATA8_06933D,X          ;$069335 |
    STA.W Obj_VAR6,Y              ;$069339 |
    RTL                           ;$06933C |

DATA8_06933D:
    db $01,$00,$02,$00,$03,$00,$14,$F8;$06933D |
    db $5C,$C5,$33,$A0,$00,$03,$70,$93;$069345 |
    db $06,$C0,$5B,$93,$06,$40,$00,$80;$06934D |
    db $00,$08,$94,$00,$04,$00    ;$069355 |
    LDX.W Obj_VAR2,Y              ;$06935B |
    LDA.L UNREACH_068074,X        ;$06935E |
    STA.W Obj_DrawCallback,Y      ;$069362 |
    JSR.W CODE_FN_06AE27          ;$069365 |
    LDA.W #$EEF1                  ;$069368 |
    JSL.L CODE_FL_05E645          ;$06936B |
    RTL                           ;$06936F |
    LDA.W Obj_VAR0,Y              ;$069370 |
    LSR A                         ;$069373 |
    BCS UNREACH_06938E            ;$069374 |
    LDA.W #$2748                  ;$069376 |
    JSL.L CODE_FL_058738          ;$069379 |
    LDY.B $39                     ;$06937D |
    JSL.L CODE_FL_059483          ;$06937F |
    JSL.L CODE_FL_00A79C          ;$069383 |
    JSL.L CODE_FL_06AF6E          ;$069387 |
    BCS UNREACH_06938E            ;$06938B |
    RTL                           ;$06938D |

UNREACH_06938E:
    db $A9,$C9,$AF,$99,$3C,$63,$6B;$06938E |
    db $03,$C0,$93,$06,$14,$EA,$9A,$C5;$069395 |
    db $33,$A0,$00,$C0,$AF,$93,$06,$E0;$06939D |
    db $01,$80,$00,$08,$A0,$80,$FF,$40;$0693A5 |
    db $0A,$01                    ;$0693AD |
    LDX.W Obj_VAR2,Y              ;$0693AF |
    LDA.L UNREACH_068074,X        ;$0693B2 |
    STA.W Obj_DrawCallback,Y      ;$0693B6 |
    LDA.W #$0010                  ;$0693B9 |
    STA.W Obj_VAR5,Y              ;$0693BC |
    RTL                           ;$0693BF |
    LDA.W Obj_VAR0,Y              ;$0693C0 |
    LSR A                         ;$0693C3 |
    BCS CODE_0693FF               ;$0693C4 |
    LDA.W #$26FC                  ;$0693C6 |
    JSL.L CODE_FL_058738          ;$0693C9 |
    LDY.B $39                     ;$0693CD |
    JSL.L CODE_FL_059483          ;$0693CF |
    JSL.L CODE_FL_00A817          ;$0693D3 |
    JSL.L CODE_FL_06AEC8          ;$0693D7 |
    JSL.L CODE_FL_06AF85          ;$0693DB |
    BCS CODE_0693F8               ;$0693DF |
    JSL.L CODE_FL_06B09B          ;$0693E1 |
    JSL.L CODE_FL_00A899          ;$0693E5 |
    BCS CODE_0693F8               ;$0693E9 |
    JSL.L CODE_FL_06B171          ;$0693EB |
    BNE CODE_0693F8               ;$0693EF |
    TYX                           ;$0693F1 |
    DEC.W Obj_VAR5,X              ;$0693F2 |
    BEQ CODE_0693FF               ;$0693F5 |
    RTL                           ;$0693F7 |

CODE_0693F8:
    LDA.W #$AFFD                  ;$0693F8 |
    STA.W Obj_TickCallbackAddr,Y  ;$0693FB |
    RTL                           ;$0693FE |

CODE_0693FF:
    LDA.W #$AFC9                  ;$0693FF |
    STA.W Obj_TickCallbackAddr,Y  ;$069402 |
    RTL                           ;$069405 |
    db $E0,$5B,$14,$5C,$5C,$C5,$33,$A0;$069406 |
    db $00,$03,$1B,$95,$06,$C0,$CD,$94;$06940E |
    db $06,$C0,$BF,$94,$06,$11,$93,$94;$069416 |
    db $C0,$EF,$AD,$06,$11,$3B,$94,$80;$06941E |
    db $00,$0D,$A0,$00,$FE,$0A,$81,$94;$069426 |
    db $A0,$B0,$FF,$03,$1B,$95,$06,$0A;$06942E |
    db $81,$94,$0E,$35,$94,$80,$00,$F3;$069436 |
    db $A0,$00,$02,$0A,$8A,$94,$A0,$50;$06943E |
    db $00,$03,$1B,$95,$06,$0A,$8A,$94;$069446 |
    db $0E,$4B,$94                ;$06944E |
    db $E0,$5B,$14,$5C,$5C,$C5,$33,$A0;$069451 |
    db $00,$03,$6D,$95,$06,$C0,$DB,$94;$069459 |
    db $06,$C0,$EF,$AD,$06,$11,$75,$94;$069461 |
    db $80,$00,$0C,$A0,$D0,$FF,$0A,$81;$069469 |
    db $94,$0E,$6F,$94,$80,$00,$F4,$A0;$069471 |
    db $30,$00,$0A,$8A,$94,$0E,$7B,$94;$069479 |
    db $41,$00,$41,$01,$41,$02,$41,$03;$069481 |
    db $0C,$41,$04,$41,$05,$41,$06,$41;$069489 |
    db $07,$0C,$14,$5C,$5C,$C5,$33,$A0;$069491 |
    db $00,$03,$1B,$95,$06,$C0,$F8,$94;$069499 |
    db $06,$C0,$EF,$AD,$06,$11,$B4;$0694A1 |
    db $94                        ;$0694A8 |
    db $42,$00,$42,$01,$42,$02,$42,$03;$0694A9 |
    db $0E,$A9,$94                ;$0694B1 |
    db $42,$04,$42,$05,$42,$06,$42,$07;$0694B4 |
    db $0E,$B4,$94                ;$0694BC |
    JSL.L CODE_FL_06B171          ;$0694BF |
    BNE CODE_0694C9               ;$0694C3 |
    LDA.W #$0000                  ;$0694C5 |
    RTL                           ;$0694C8 |

CODE_0694C9:
    LDA.W #$FFFF                  ;$0694C9 |
    RTL                           ;$0694CC |
    LDA.W #$0080                  ;$0694CD |
    STA.W Obj_VAR5,Y              ;$0694D0 |
    LDA.W #$000F                  ;$0694D3 |
    JSR.W CODE_FN_06AE5D          ;$0694D6 |
    BRA CODE_0694E7               ;$0694D9 |
    db $A9,$80,$00,$99,$B8,$6F,$A9,$0F;$0694DB |
    db $00,$20,$5D,$AE            ;$0694E3 |

CODE_0694E7:
    LDX.W Obj_VAR2,Y              ;$0694E7 |
    LDA.L DATA8_068078,X          ;$0694EA |
    STA.W Obj_DrawCallback,Y      ;$0694EE |
    LDA.W #$0000                  ;$0694F1 |
    STA.W Obj_VAR6,Y              ;$0694F4 |
    RTL                           ;$0694F7 |
    LDA.W #$0004                  ;$0694F8 |
    STA.W Obj_VAR6,Y              ;$0694FB |
    LDA.W #$003C                  ;$0694FE |
    STA.W Obj_VAR5,Y              ;$069501 |
    LDA.W Obj_XSpeed,Y            ;$069504 |
    JSR.W CODE_FN_06AE95          ;$069507 |
    STA.W Obj_XSpeed,Y            ;$06950A |
    TYX                           ;$06950D |
    STZ.W Obj_XAcceleration,X     ;$06950E |
    STZ.W Obj_YSpeed,X            ;$069511 |
    LDA.W #$0010                  ;$069514 |
    STA.W Obj_YAcceleration,Y     ;$069517 |
    RTL                           ;$06951A |
    JSL.L CODE_FL_06B03C          ;$06951B |
    BCC CODE_069522               ;$06951F |
    RTL                           ;$069521 |

CODE_069522:
    LDA.W Obj_VAR0,Y              ;$069522 |
    LSR A                         ;$069525 |
    BCC CODE_06952B               ;$069526 |
    JMP.W CODE_JP_069685          ;$069528 |

CODE_06952B:
    LDA.W #$2718                  ;$06952B |
    JSL.L CODE_FL_058738          ;$06952E |
    LDY.B $39                     ;$069532 |
    JSL.L CODE_FL_059483          ;$069534 |
    LDA.W Obj_VAR1,Y              ;$069538 |
    AND.W #$8000                  ;$06953B |
    STA.B IdentifySNES            ;$06953E |
    LDA.W Obj_XSpeed,Y            ;$069540 |
    AND.W #$8000                  ;$069543 |
    CMP.B IdentifySNES            ;$069546 |
    BEQ CODE_06956B               ;$069548 |
    LDA.W Obj_XSpeed,Y            ;$06954A |
    BPL CODE_069553               ;$06954D |
    EOR.W #$FFFF                  ;$06954F |
    INC A                         ;$069552 |

CODE_069553:
    CMP.W #$0600                  ;$069553 |
    BCC CODE_06956B               ;$069556 |
    LDA.W #$0600                  ;$069558 |
    LDX.W Obj_VAR1,Y              ;$06955B |
    BMI CODE_069564               ;$06955E |
    EOR.W #$FFFF                  ;$069560 |
    INC A                         ;$069563 |

CODE_069564:
    STA.W Obj_XSpeed,Y            ;$069564 |
    TYX                           ;$069567 |
    STZ.W Obj_XAcceleration,X     ;$069568 |

CODE_06956B:
    BRA CODE_069583               ;$06956B |
    db $B9,$56,$6D,$4A,$90,$03,$4C,$85;$06956D |
    db $96,$A9,$1C,$27,$22,$38,$87,$05;$069575 |
    db $A4,$39,$22,$83,$94,$05    ;$06957D |

CODE_069583:
    LDX.W Obj_VAR6,Y              ;$069583 |
    JMP.W (DATA8_069589,X)        ;$069586 |

DATA8_069589:
    db $8F,$95,$B5,$95,$8F,$95    ;$069589 |
    JSL.L CODE_FL_00A817          ;$06958F |
    JSL.L CODE_FL_00A7B4          ;$069593 |
    JSL.L CODE_FL_06AF85          ;$069597 |
    BCC CODE_0695A0               ;$06959B |
    JMP.W CODE_JP_069685          ;$06959D |

CODE_0695A0:
    LDX.W #$0002                  ;$0695A0 |
    LDY.W #$0002                  ;$0695A3 |
    LDA.W #$000B                  ;$0695A6 |
    JSL.L CODE_FL_D018A9          ;$0695A9 |
    JSL.L CODE_FL_00A899          ;$0695AD |
    BCS CODE_0695F3               ;$0695B1 |
    BRA CODE_0695B9               ;$0695B3 |
    JSL.L CODE_FL_00A6F7          ;$0695B5 |

CODE_0695B9:
    LDA.W Obj_VAR6,Y              ;$0695B9 |
    CMP.W #$0004                  ;$0695BC |
    BEQ CODE_0695E0               ;$0695BF |
    JSL.L CODE_FL_06B171          ;$0695C1 |
    BEQ CODE_0695D6               ;$0695C5 |
    db $A0,$06,$00,$A9,$93,$94,$A6,$39;$0695C7 |
    db $22,$64,$8F,$00,$A4,$39,$6B;$0695CF |

CODE_0695D6:
    TYX                           ;$0695D6 |
    DEC.W Obj_VAR5,X              ;$0695D7 |
    BNE CODE_0695DF               ;$0695DA |
    JMP.W CODE_JP_069685          ;$0695DC |

CODE_0695DF:
    RTL                           ;$0695DF |

CODE_0695E0:
    JSL.L CODE_FL_06B171          ;$0695E0 |
    BNE CODE_0695E9               ;$0695E4 |
    db $4C,$6F,$96                ;$0695E6 |

CODE_0695E9:
    TYX                           ;$0695E9 |
    DEC.W Obj_VAR5,X              ;$0695EA |
    BNE CODE_0695F2               ;$0695ED |
    db $4C,$6F,$96                ;$0695EF |

CODE_0695F2:
    RTL                           ;$0695F2 |

CODE_0695F3:
    LDA.W Obj_XPositionMirror,Y   ;$0695F3 |
    STA.W ObjXPos_Temp            ;$0695F6 |
    LDA.W Obj_YPositionMirror,Y   ;$0695F9 |
    STA.W ObjYPos_Temp            ;$0695FC |
    LDA.W #$0000                  ;$0695FF |
    LDX.W #$00A4                  ;$069602 |
    JSL.L CODE_FL_009AEB          ;$069605 |
    LDX.W Obj_VAR6,Y              ;$069609 |
    JMP.W (DATA8_06960F,X)        ;$06960C |

DATA8_06960F:
    db $15,$96                    ;$06960F |
    db $85,$96,$85,$96            ;$069611 |
    LDA.W #$0002                  ;$069615 |
    STA.W Obj_VAR6,Y              ;$069618 |
    LDA.W #$0020                  ;$06961B |
    STA.W Obj_VAR5,Y              ;$06961E |
    LDA.W Obj_XSpeed,Y            ;$069621 |
    BPL CODE_069634               ;$069624 |
    LDA.W #$0080                  ;$069626 |
    STA.W Obj_XSpeed,Y            ;$069629 |
    LDA.W #$0000                  ;$06962C |
    STA.W Obj_XAcceleration,Y     ;$06962F |
    BRA CODE_069640               ;$069632 |

CODE_069634:
    LDA.W #$FF80                  ;$069634 |
    STA.W Obj_XSpeed,Y            ;$069637 |
    LDA.W #$0000                  ;$06963A |
    STA.W Obj_XAcceleration,Y     ;$06963D |

CODE_069640:
    LDA.W #$FE00                  ;$069640 |
    STA.W Obj_YSpeed,Y            ;$069643 |
    LDA.W #$0020                  ;$069646 |
    STA.W Obj_YAcceleration,Y     ;$069649 |
    LDA.W Obj_VAR1,Y              ;$06964C |
    BPL CODE_069660               ;$06964F |
    LDY.W #$0006                  ;$069651 |
    LDA.W #$9447                  ;$069654 |
    LDX.B $39                     ;$069657 |
    JSL.L CODE_FL_008F64          ;$069659 |
    LDY.B $39                     ;$06965D |
    RTL                           ;$06965F |

CODE_069660:
    LDY.W #$0006                  ;$069660 |
    LDA.W #$9431                  ;$069663 |
    LDX.B $39                     ;$069666 |
    JSL.L CODE_FL_008F64          ;$069668 |
    LDY.B $39                     ;$06966C |
    RTL                           ;$06966E |
    db $B9,$92,$68,$8D,$0C,$60,$B9,$0C;$06966F |
    db $69,$8D,$0E,$60,$A9,$00,$00,$A2;$069677 |
    db $43,$00,$22,$EB,$9A,$00    ;$06967F |

CODE_JP_069685:
    LDA.W #$AFC9                  ;$069685 |
    STA.W Obj_TickCallbackAddr,Y  ;$069688 |
    RTL                           ;$06968B |
    db $E0,$5C,$03,$CB,$96,$06,$14,$5C;$06968C |
    db $5C,$C5,$33,$A0,$00,$C0,$AA,$96;$069694 |
    db $06,$80,$00,$08,$A0,$C0,$FF,$41;$06969C |
    db $08,$41,$0A,$0E,$A3,$96    ;$0696A4 |
    LDA.W #$0000                  ;$0696AA |
    LDX.W #$001F                  ;$0696AD |
    JSL.L CODE_FL_009AEB          ;$0696B0 |
    LDX.W Obj_VAR2,Y              ;$0696B4 |
    LDA.L UNREACH_068074,X        ;$0696B7 |
    STA.W Obj_DrawCallback,Y      ;$0696BB |
    LDA.W #$0020                  ;$0696BE |
    STA.W Obj_VAR5,Y              ;$0696C1 |
    LDA.W #$0014                  ;$0696C4 |
    JSR.W CODE_FN_06AE5D          ;$0696C7 |
    RTL                           ;$0696CA |
    LDA.W Obj_VAR0,Y              ;$0696CB |
    LSR A                         ;$0696CE |
    BCS CODE_06971E               ;$0696CF |
    LDA.W #$2720                  ;$0696D1 |
    JSL.L CODE_FL_058738          ;$0696D4 |
    LDY.B $39                     ;$0696D8 |
    JSL.L CODE_FL_059483          ;$0696DA |
    JSL.L CODE_FL_00A817          ;$0696DE |
    JSL.L CODE_FL_06AEC8          ;$0696E2 |
    JSL.L CODE_FL_06AF85          ;$0696E6 |
    JSL.L CODE_FL_06B187          ;$0696EA |
    JSL.L CODE_FL_00A899          ;$0696EE |
    BCS CODE_0696FB               ;$0696F2 |
    TYX                           ;$0696F4 |
    DEC.W Obj_VAR5,X              ;$0696F5 |
    BEQ CODE_06971E               ;$0696F8 |
    RTL                           ;$0696FA |

CODE_0696FB:
    LDA.W #$FFFF                  ;$0696FB |
    STA.W ObjVar1_Temp            ;$0696FE |
    STZ.W ObjVar3_Temp            ;$069701 |
    STZ.W ObjVar4_Temp            ;$069704 |
    LDA.W #$0001                  ;$069707 |
    LDX.W #$0000                  ;$06970A |
    LDY.W #$0000                  ;$06970D |
    JSL.L CODE_FL_D0243D          ;$069710 |
    LDA.W #$0002                  ;$069714 |
    LDX.W #$001F                  ;$069717 |
    JSL.L CODE_FL_009AEB          ;$06971A |

CODE_06971E:
    LDA.W #$AFC9                  ;$06971E |
    STA.W Obj_TickCallbackAddr,Y  ;$069721 |
    RTL                           ;$069724 |
    db $E0,$AD,$C0,$9B,$8F,$06,$33,$A0;$069725 |
    db $00,$03,$83,$97,$06,$C0,$6C,$97;$06972D |
    db $06,$80,$00,$04,$A0,$E0,$FF,$42;$069735 |
    db $0A,$41,$0C,$41,$0D,$41,$0E,$41;$06973D |
    db $0F,$41,$10,$41,$11,$41,$12,$41;$069745 |
    db $0C,$41,$0D,$41,$0E,$41,$0F,$41;$06974D |
    db $10,$41,$11,$41,$12,$0E,$3E,$97;$069755 |
    db $03,$BE,$97,$06,$41,$0A,$41,$13;$06975D |
    db $41,$14,$41,$13,$41,$14,$00;$069765 |
    LDX.W Obj_VAR2,Y              ;$06976C |
    LDA.L DATA8_068078,X          ;$06976F |
    STA.W Obj_DrawCallback,Y      ;$069773 |
    LDA.W #$001F                  ;$069776 |
    STA.W Obj_VAR5,Y              ;$069779 |
    LDA.W #$0010                  ;$06977C |
    JSR.W CODE_FN_06AE5D          ;$06977F |
    RTL                           ;$069782 |
    LDA.W Obj_VAR0,Y              ;$069783 |
    LSR A                         ;$069786 |
    BCS CODE_0697D6               ;$069787 |
    LDA.W #$278A                  ;$069789 |
    JSL.L CODE_FL_058738          ;$06978C |
    LDY.B $39                     ;$069790 |
    JSL.L CODE_FL_059483          ;$069792 |
    JSL.L CODE_FL_00A817          ;$069796 |
    JSL.L CODE_FL_06AEC8          ;$06979A |
    JSL.L CODE_FL_06AF85          ;$06979E |
    BCS CODE_0697D6               ;$0697A2 |
    JSL.L CODE_FL_00A899          ;$0697A4 |
    TYX                           ;$0697A8 |
    DEC.W Obj_VAR5,X              ;$0697A9 |
    BEQ CODE_0697AF               ;$0697AC |
    RTL                           ;$0697AE |

CODE_0697AF:
    LDY.W #$0006                  ;$0697AF |
    LDA.W #$975D                  ;$0697B2 |
    LDX.B $39                     ;$0697B5 |
    JSL.L CODE_FL_008F64          ;$0697B7 |
    LDY.B $39                     ;$0697BB |
    RTL                           ;$0697BD |
    LDA.W Obj_VAR0,Y              ;$0697BE |
    LSR A                         ;$0697C1 |
    BCS CODE_0697D6               ;$0697C2 |
    LDA.W #$278A                  ;$0697C4 |
    JSL.L CODE_FL_058738          ;$0697C7 |
    LDY.B $39                     ;$0697CB |
    JSL.L CODE_FL_059483          ;$0697CD |
    JSL.L CODE_FL_00A899          ;$0697D1 |
    RTL                           ;$0697D5 |

CODE_0697D6:
    LDA.W #$AFC9                  ;$0697D6 |
    STA.W Obj_TickCallbackAddr,Y  ;$0697D9 |
    RTL                           ;$0697DC |
    db $03,$68,$98,$06,$14,$EA,$9A,$C5;$0697DD |
    db $33,$A0,$00,$C0,$F7,$97,$06,$41;$0697E5 |
    db $18,$41,$19,$41,$0D,$C0,$44,$98;$0697ED |
    db $06,$00                    ;$0697F5 |
    LDX.W Obj_VAR2,Y              ;$0697F7 |
    LDA.W Obj_XPositionMirror,X   ;$0697FA |
    SEC                           ;$0697FD |
    SBC.W Obj_XPosition,Y         ;$0697FE |
    BPL CODE_069807               ;$069801 |
    db $49,$FF,$FF,$1A            ;$069803 |

CODE_069807:
    STA.B IdentifySNES            ;$069807 |
    LDA.W Obj_YPositionMirror,X   ;$069809 |
    SEC                           ;$06980C |
    SBC.W Obj_YPosition,Y         ;$06980D |
    BPL CODE_069816               ;$069810 |
    EOR.W #$FFFF                  ;$069812 |
    INC A                         ;$069815 |

CODE_069816:
    STA.B DSP_P                   ;$069816 |
    LDX.W $76D1,Y                 ;$069818 |
    LDA.L DATA8_069830,X          ;$06981B |
    CLC                           ;$06981F |
    ADC.B IdentifySNES            ;$069820 |
    PHA                           ;$069822 |
    LDA.L DATA8_06983A,X          ;$069823 |
    CLC                           ;$069827 |
    ADC.B DSP_P                   ;$069828 |
    TAX                           ;$06982A |
    PLA                           ;$06982B |
    JSR.W CODE_FN_06AE6E          ;$06982C |
    RTL                           ;$06982F |

DATA8_069830:
    db $10,$00,$20,$00,$30,$00,$40,$00;$069830 |
    db $50,$00                    ;$069838 |

DATA8_06983A:
    db $00,$00,$08,$00,$F4,$FF,$10,$00;$06983A |
    db $E8,$FF                    ;$069842 |
    LDA.W $76D1,Y                 ;$069844 |
    CMP.W #$0008                  ;$069847 |
    BEQ CODE_069867               ;$06984A |
    INC A                         ;$06984C |
    INC A                         ;$06984D |
    STA.W $76D1                   ;$06984E |
    STZ.W $76D3                   ;$069851 |
    STZ.W $76D5                   ;$069854 |
    LDA.W #$001A                  ;$069857 |
    JSL.L CODE_FL_03987F          ;$06985A |
    STZ.W $76D1                   ;$06985E |
    STZ.W $76D3                   ;$069861 |
    STZ.W $76D5                   ;$069864 |

CODE_069867:
    RTL                           ;$069867 |
    LDA.W Obj_VAR0,Y              ;$069868 |
    LSR A                         ;$06986B |
    BCS UNREACH_069884            ;$06986C |
    LDA.W #$2768                  ;$06986E |
    JSL.L CODE_FL_058738          ;$069871 |
    LDY.B $39                     ;$069875 |
    JSL.L CODE_FL_059483          ;$069877 |
    JSL.L CODE_FL_06AF85          ;$06987B |
    JSL.L CODE_FL_00A899          ;$06987F |
    RTL                           ;$069883 |

UNREACH_069884:
    db $A9,$C9,$AF,$99,$3C,$63,$6B;$069884 |
    db $C0,$F7,$98,$06,$03,$26,$99,$06;$06988B |
    db $80,$00,$08,$0E,$A4,$98,$C0,$CF;$069893 |
    db $98,$06,$03,$FE,$98,$06,$80,$00;$06989B |
    db $04,$14,$EA,$9A,$C5,$33,$70,$00;$0698A3 |
    db $41,$0C,$C0,$C4,$98,$06,$14,$78;$0698AB |
    db $5D,$C5,$41,$08,$41,$0A,$41,$0C;$0698B3 |
    db $41,$0E,$41,$10,$41,$12,$41,$14;$0698BB |
    db $00                        ;$0698C3 |
    LDX.W Obj_VAR2,Y              ;$0698C4 |
    LDA.L UNREACH_068074,X        ;$0698C7 |
    STA.W Obj_DrawCallback,Y      ;$0698CB |
    RTL                           ;$0698CE |
    LDA.W #$FFF8                  ;$0698CF |
    JSR.W CODE_FN_06AE5D          ;$0698D2 |
    LDA.W Obj_VAR1,Y              ;$0698D5 |
    EOR.W #$FFFF                  ;$0698D8 |
    INC A                         ;$0698DB |
    STA.W Obj_VAR1,Y              ;$0698DC |
    LDX.W Obj_VAR2,Y              ;$0698DF |
    LDA.W Obj_XPosition,Y         ;$0698E2 |
    CLC                           ;$0698E5 |
    ADC.W $76A7,X                 ;$0698E6 |
    STA.W Obj_XPosition,Y         ;$0698E9 |
    LDA.W Obj_YPosition,Y         ;$0698EC |
    CLC                           ;$0698EF |
    ADC.W $76AF,X                 ;$0698F0 |
    STA.W Obj_YPosition,Y         ;$0698F3 |
    RTL                           ;$0698F6 |
    LDA.W #$FFF8                  ;$0698F7 |
    JSR.W CODE_FN_06AE5D          ;$0698FA |
    RTL                           ;$0698FD |
    LDA.W Obj_VAR0,Y              ;$0698FE |
    LSR A                         ;$069901 |
    BCS CODE_06992E               ;$069902 |
    LDA.W #$276E                  ;$069904 |
    JSL.L CODE_FL_058738          ;$069907 |
    LDY.B $39                     ;$06990B |
    JSL.L CODE_FL_059483          ;$06990D |
    JSL.L CODE_FL_06AEC8          ;$069911 |
    JSL.L CODE_FL_06AF85          ;$069915 |
    BCS CODE_06992E               ;$069919 |
    JSL.L CODE_FL_06B09B          ;$06991B |
    JSL.L CODE_FL_00A899          ;$06991F |
    BCS CODE_06992E               ;$069923 |
    RTL                           ;$069925 |
    JSL.L CODE_FL_06AEC8          ;$069926 |
    JML.L CODE_FL_00A899          ;$06992A |

CODE_06992E:
    LDA.W #$AFC9                  ;$06992E |
    STA.W Obj_TickCallbackAddr,Y  ;$069931 |
    RTL                           ;$069934 |
    db $03,$83,$99,$06,$33,$A0,$00,$14;$069935 |
    db $EA,$9A,$C5,$C0,$57,$99,$06,$41;$06993D |
    db $28,$14,$F8,$5C,$C5,$C0,$68,$99;$069945 |
    db $06,$80,$00,$01,$90,$00,$F4,$46;$06994D |
    db $04,$00                    ;$069955 |
    LDX.W $76D1,Y                 ;$069957 |
    LDA.L DATA8_06997B,X          ;$06995A |
    PHA                           ;$06995E |
    LDA.L DATA8_069973,X          ;$06995F |
    PLX                           ;$069963 |
    JSR.W CODE_FN_06AE6E          ;$069964 |
    RTL                           ;$069967 |
    LDX.W Obj_VAR2,Y              ;$069968 |
    LDA.L UNREACH_068074,X        ;$06996B |
    STA.W Obj_DrawCallback,Y      ;$06996F |
    RTL                           ;$069972 |

DATA8_069973:
    db $1C,$00,$30,$00,$44,$00,$58,$00;$069973 |

DATA8_06997B:
    db $10,$00,$14,$00,$18,$00,$1C,$00;$06997B |
    LDA.W Obj_VAR0,Y              ;$069983 |
    LSR A                         ;$069986 |
    BCS UNREACH_0699A4            ;$069987 |
    LDA.W #$2744                  ;$069989 |
    JSL.L CODE_FL_058738          ;$06998C |
    LDY.B $39                     ;$069990 |
    JSL.L CODE_FL_059483          ;$069992 |
    JSL.L CODE_FL_06AEC8          ;$069996 |
    JSL.L CODE_FL_06AF85          ;$06999A |
    BCS UNREACH_0699A4            ;$06999E |
    JML.L CODE_FL_00A899          ;$0699A0 |

UNREACH_0699A4:
    db $A9,$C9,$AF,$99,$3C,$63,$6B;$0699A4 |
    db $03,$2D,$9A,$06,$C0,$C8,$99,$06;$0699AB |
    db $0E,$BE,$99,$03,$42,$9A,$06,$C0;$0699B3 |
    db $DF,$99,$06,$E0,$C3,$14,$3C,$5D;$0699BB |
    db $C5,$33,$A0,$00,$01        ;$0699C3 |
    LDA.W #$0020                  ;$0699C8 |
    STA.W Obj_VAR5,Y              ;$0699CB |
    LDA.W #$0010                  ;$0699CE |
    JSR.W CODE_FN_06AE5D          ;$0699D1 |
    LDA.W #$0400                  ;$0699D4 |
    LDX.W #$FFE8                  ;$0699D7 |
    JSR.W CODE_FN_06AF37          ;$0699DA |
    BRA CODE_0699F4               ;$0699DD |
    LDA.W #$0020                  ;$0699DF |
    STA.W Obj_VAR5,Y              ;$0699E2 |
    LDA.W #$0010                  ;$0699E5 |
    JSR.W CODE_FN_06AE5D          ;$0699E8 |
    LDA.W #$0400                  ;$0699EB |
    LDX.W #$FFE8                  ;$0699EE |
    JSR.W CODE_FN_06AF37          ;$0699F1 |

CODE_0699F4:
    LDX.W Obj_VAR2,Y              ;$0699F4 |
    LDA.L UNREACH_068074,X        ;$0699F7 |
    STA.W Obj_DrawCallback,Y      ;$0699FB |
    LDX.W $76D1,Y                 ;$0699FE |
    LDA.L DATA8_069A19,X          ;$069A01 |
    STA.W Obj_Pose,Y              ;$069A05 |
    LDA.L DATA8_069A23,X          ;$069A08 |
    LDX.W Obj_VAR1,Y              ;$069A0C |
    BPL CODE_069A15               ;$069A0F |
    EOR.W #$FFFF                  ;$069A11 |
    INC A                         ;$069A14 |

CODE_069A15:
    STA.W Obj_VAR1,Y              ;$069A15 |
    RTL                           ;$069A18 |

DATA8_069A19:
    db $00,$00,$02,$00,$04,$00,$06,$00;$069A19 |
    db $08,$00                    ;$069A21 |

DATA8_069A23:
    db $00,$58,$00,$28,$00,$4C,$00,$34;$069A23 |
    db $00,$40                    ;$069A2B |
    LDA.W Obj_VAR0,Y              ;$069A2D |
    LSR A                         ;$069A30 |
    BCS CODE_069A9C               ;$069A31 |
    LDA.W #$274C                  ;$069A33 |
    JSL.L CODE_FL_058738          ;$069A36 |
    LDY.B $39                     ;$069A3A |
    JSL.L CODE_FL_059483          ;$069A3C |
    BRA CODE_069A55               ;$069A40 |
    LDA.W Obj_VAR0,Y              ;$069A42 |
    LSR A                         ;$069A45 |
    BCS CODE_069A9C               ;$069A46 |
    LDA.W #$2750                  ;$069A48 |
    JSL.L CODE_FL_058738          ;$069A4B |
    LDY.B $39                     ;$069A4F |
    JSL.L CODE_FL_059483          ;$069A51 |

CODE_069A55:
    JSR.W CODE_FN_06AF4A          ;$069A55 |
    LDX.W Obj_XAcceleration,Y     ;$069A58 |
    LDA.W Obj_VAR1,Y              ;$069A5B |
    JSL.L CODE_FL_059CC6          ;$069A5E |
    STA.W Obj_XSpeed,Y            ;$069A62 |
    TXA                           ;$069A65 |
    STA.W Obj_YSpeed,Y            ;$069A66 |
    JSL.L CODE_FL_00A7B4          ;$069A69 |
    JSL.L CODE_FL_06AF85          ;$069A6D |
    BCS CODE_069A8D               ;$069A71 |
    LDX.W #$0001                  ;$069A73 |
    LDY.W #$0001                  ;$069A76 |
    LDA.W #$000B                  ;$069A79 |
    JSL.L CODE_FL_D018A9          ;$069A7C |
    JSL.L CODE_FL_00A899          ;$069A80 |
    BCS CODE_069A8D               ;$069A84 |
    TYX                           ;$069A86 |
    DEC.W Obj_VAR5,X              ;$069A87 |
    BEQ CODE_069A9C               ;$069A8A |
    RTL                           ;$069A8C |

CODE_069A8D:
    LDA.W #$8000                  ;$069A8D |
    STA.W ObjVar1_Temp            ;$069A90 |
    LDX.W #$005F                  ;$069A93 |
    JSL.L CODE_FL_009AEB          ;$069A96 |
    LDY.B $39                     ;$069A9A |

CODE_069A9C:
    LDA.W #$AFC9                  ;$069A9C |
    STA.W Obj_TickCallbackAddr,Y  ;$069A9F |
    RTL                           ;$069AA2 |
    db $14,$EA,$9A,$C5,$33,$A0,$00,$03;$069AA3 |
    db $DD,$9A,$06,$C0,$C8,$9A,$06,$80;$069AAB |
    db $00,$0A,$A0,$00,$FF,$B0,$E0,$FF;$069AB3 |
    db $42,$11,$42,$22,$41,$19,$42,$23;$069ABB |
    db $41,$19,$42,$24,$00        ;$069AC3 |
    LDA.W #$000A                  ;$069AC8 |
    STA.W Obj_VAR5,Y              ;$069ACB |
    LDX.W $76D1,Y                 ;$069ACE |
    LDA.L DATA8_069AD9,X          ;$069AD1 |
    STA.W Obj_VAR1,Y              ;$069AD5 |
    RTL                           ;$069AD8 |

DATA8_069AD9:
    db $00,$40,$00,$C0            ;$069AD9 |
    LDA.W Obj_VAR0,Y              ;$069ADD |
    LSR A                         ;$069AE0 |
    BCS CODE_069B05               ;$069AE1 |
    LDA.W #$2754                  ;$069AE3 |
    JSL.L CODE_FL_058738          ;$069AE6 |
    LDY.B $39                     ;$069AEA |
    JSL.L CODE_FL_059483          ;$069AEC |
    JSL.L CODE_FL_06AEAE          ;$069AF0 |
    JSL.L CODE_FL_06AF85          ;$069AF4 |
    BCS CODE_069B05               ;$069AF8 |
    JSL.L CODE_FL_00A899          ;$069AFA |
    TYX                           ;$069AFE |
    DEC.W Obj_VAR5,X              ;$069AFF |
    BEQ CODE_069B05               ;$069B02 |
    RTL                           ;$069B04 |

CODE_069B05:
    LDA.W #$AFC9                  ;$069B05 |
    STA.W Obj_TickCallbackAddr,Y  ;$069B08 |
    RTL                           ;$069B0B |
    db $14,$0C,$5D,$C5,$33,$70,$00,$03;$069B0C |
    db $B5,$9B,$06,$C0,$24,$9B,$06,$42;$069B14 |
    db $00,$41,$04,$42,$02,$0E,$1B,$9B;$069B1C |
    LDX.W Obj_VAR2,Y              ;$069B24 |
    LDA.L UNREACH_068074,X        ;$069B27 |
    STA.W Obj_DrawCallback,Y      ;$069B2B |
    LDA.W #$000E                  ;$069B2E |
    STA.W Obj_VAR5,Y              ;$069B31 |
    LDA.W Obj_VAR1,Y              ;$069B34 |
    LDX.W #$1000                  ;$069B37 |
    JSR.W CODE_FN_06AE01          ;$069B3A |
    LDX.W Obj_VAR2,Y              ;$069B3D |
    LDA.W $7509,X                 ;$069B40 |
    TAX                           ;$069B43 |
    LDA.W #$0400                  ;$069B44 |
    JSR.W CODE_FN_06AF37          ;$069B47 |
    LDX.W Obj_VAR2,Y              ;$069B4A |
    LDA.W $7509,X                 ;$069B4D |
    EOR.W #$FFFF                  ;$069B50 |
    INC A                         ;$069B53 |
    ASL A                         ;$069B54 |
    ASL A                         ;$069B55 |
    ASL A                         ;$069B56 |
    ASL A                         ;$069B57 |
    STA.B DSP_P                   ;$069B58 |
    LDX.W Obj_VAR2,Y              ;$069B5A |
    LDA.W $32C2,X                 ;$069B5D |
    AND.W #$0C00                  ;$069B60 |
    XBA                           ;$069B63 |
    LSR A                         ;$069B64 |
    TAX                           ;$069B65 |
    LDA.L DATA8_069B9B,X          ;$069B66 |
    STA.B IdentifySNES            ;$069B6A |
    LDX.W $76D1,Y                 ;$069B6C |
    LDA.L DATA8_069BA1,X          ;$069B6F |
    CLC                           ;$069B73 |
    ADC.B IdentifySNES            ;$069B74 |
    LDX.W $76D1,Y                 ;$069B76 |
    JMP.W (DATA8_069B7C,X)        ;$069B79 |

DATA8_069B7C:
    db $86,$9B,$86,$9B,$8B,$9B,$8B,$9B;$069B7C |
    db $8E,$9B                    ;$069B84 |
    SEC                           ;$069B86 |
    SBC.B DSP_P                   ;$069B87 |
    BRA CODE_069B8E               ;$069B89 |
    CLC                           ;$069B8B |
    ADC.B DSP_P                   ;$069B8C |

CODE_069B8E:
    LDX.W Obj_VAR1,Y              ;$069B8E |
    BPL CODE_069B97               ;$069B91 |
    EOR.W #$FFFF                  ;$069B93 |
    INC A                         ;$069B96 |

CODE_069B97:
    STA.W Obj_VAR1,Y              ;$069B97 |
    RTL                           ;$069B9A |

DATA8_069B9B:
    db $00,$40,$00,$58,$00,$28    ;$069B9B |

DATA8_069BA1:
    db $00,$F8,$00,$F0,$00,$10,$00,$08;$069BA1 |
    db $00,$00                    ;$069BA9 |
    db $00,$FE,$00,$FC,$00,$04,$00,$02;$069BAB |
    db $00,$00                    ;$069BB3 |
    LDA.W Obj_VAR0,Y              ;$069BB5 |
    LSR A                         ;$069BB8 |
    BCS CODE_JP_069C16            ;$069BB9 |
    LDA.W #$277A                  ;$069BBB |
    JSL.L CODE_FL_058738          ;$069BBE |
    LDY.B $39                     ;$069BC2 |
    JSL.L CODE_FL_059483          ;$069BC4 |
    JSR.W CODE_FN_06AF4A          ;$069BC8 |
    LDA.W Obj_XAcceleration,Y     ;$069BCB |
    TAX                           ;$069BCE |
    LDA.W Obj_VAR1,Y              ;$069BCF |
    JSL.L CODE_FL_059CC6          ;$069BD2 |
    STA.W Obj_XSpeed,Y            ;$069BD6 |
    TXA                           ;$069BD9 |
    STA.W Obj_YSpeed,Y            ;$069BDA |
    JSL.L CODE_FL_00A7B4          ;$069BDD |
    JSL.L CODE_FL_06AF85          ;$069BE1 |
    BCS CODE_JP_069C07            ;$069BE5 |
    LDX.W #$0003                  ;$069BE7 |
    LDY.W #$0003                  ;$069BEA |
    LDA.W #$000B                  ;$069BED |
    JSL.L CODE_FL_D018A9          ;$069BF0 |
    JSL.L CODE_FL_00A899          ;$069BF4 |
    BCS CODE_JP_069C07            ;$069BF8 |
    JSL.L CODE_FL_06B171          ;$069BFA |
    BNE CODE_JP_069C07            ;$069BFE |
    TYX                           ;$069C00 |
    DEC.W Obj_VAR5,X              ;$069C01 |
    BEQ CODE_JP_069C16            ;$069C04 |
    RTL                           ;$069C06 |

CODE_JP_069C07:
    LDA.W #$8000                  ;$069C07 |
    STA.W ObjVar1_Temp            ;$069C0A |
    LDX.W #$005F                  ;$069C0D |
    JSL.L CODE_FL_009AEB          ;$069C10 |
    LDY.B $39                     ;$069C14 |

CODE_JP_069C16:
    LDA.W #$AFC9                  ;$069C16 |
    STA.W Obj_TickCallbackAddr,Y  ;$069C19 |
    RTL                           ;$069C1C |
    db $14,$0C,$5D,$C5,$33,$70,$00,$03;$069C1D |
    db $8C,$9C,$06,$C0,$35,$9C,$06,$42;$069C25 |
    db $00,$41,$04,$42,$02,$0E,$2C,$9C;$069C2D |
    LDX.W Obj_VAR2,Y              ;$069C35 |
    LDA.L UNREACH_068074,X        ;$069C38 |
    STA.W Obj_DrawCallback,Y      ;$069C3C |
    LDA.W #$000E                  ;$069C3F |
    STA.W Obj_VAR5,Y              ;$069C42 |
    LDA.W Obj_VAR1,Y              ;$069C45 |
    LDX.W #$1000                  ;$069C48 |
    JSR.W CODE_FN_06AE01          ;$069C4B |
    LDX.W #$FFB1                  ;$069C4E |
    LDA.W #$0400                  ;$069C51 |
    JSR.W CODE_FN_06AF37          ;$069C54 |
    LDA.W #$004F                  ;$069C57 |
    ASL A                         ;$069C5A |
    ASL A                         ;$069C5B |
    ASL A                         ;$069C5C |
    ASL A                         ;$069C5D |
    STA.B DSP_P                   ;$069C5E |
    LDX.W Obj_VAR2,Y              ;$069C60 |
    LDA.W $32C2,X                 ;$069C63 |
    AND.W #$0C00                  ;$069C66 |
    XBA                           ;$069C69 |
    LSR A                         ;$069C6A |
    TAX                           ;$069C6B |
    LDA.L DATA8_069B9B,X          ;$069C6C |
    STA.B IdentifySNES            ;$069C70 |
    LDX.W $76D1,Y                 ;$069C72 |
    LDA.L DATA8_069BA1,X          ;$069C75 |
    CLC                           ;$069C79 |
    ADC.B IdentifySNES            ;$069C7A |
    LDX.W $76D1,Y                 ;$069C7C |
    JMP.W (DATA8_069C82,X)        ;$069C7F |

DATA8_069C82:
    db $86,$9B,$86,$9B,$8B,$9B,$8B,$9B;$069C82 |
    db $8E,$9B                    ;$069C8A |
    LDA.W Obj_VAR0,Y              ;$069C8C |
    LSR A                         ;$069C8F |
    BCS CODE_JP_069C16            ;$069C90 |
    LDA.W #$277A                  ;$069C92 |
    JSL.L CODE_FL_058738          ;$069C95 |
    LDY.B $39                     ;$069C99 |
    JSL.L CODE_FL_059483          ;$069C9B |
    JSR.W CODE_FN_06AF4A          ;$069C9F |
    LDA.W Obj_XAcceleration,Y     ;$069CA2 |
    TAX                           ;$069CA5 |
    LDA.W Obj_VAR1,Y              ;$069CA6 |
    JSL.L CODE_FL_059CC6          ;$069CA9 |
    STA.W Obj_XSpeed,Y            ;$069CAD |
    TXA                           ;$069CB0 |
    STA.W Obj_YSpeed,Y            ;$069CB1 |
    JSL.L CODE_FL_00A7B4          ;$069CB4 |
    JSL.L CODE_FL_06AF85          ;$069CB8 |
    BCC CODE_069CC1               ;$069CBC |
    db $4C,$07,$9C                ;$069CBE |

CODE_069CC1:
    LDX.W #$0003                  ;$069CC1 |
    LDY.W #$0003                  ;$069CC4 |
    LDA.W #$000B                  ;$069CC7 |
    JSL.L CODE_FL_D018A9          ;$069CCA |
    JSL.L CODE_FL_00A899          ;$069CCE |
    BCC CODE_069CD7               ;$069CD2 |
    JMP.W CODE_JP_069C07          ;$069CD4 |

CODE_069CD7:
    TYX                           ;$069CD7 |
    DEC.W Obj_VAR5,X              ;$069CD8 |
    BNE CODE_069CE0               ;$069CDB |
    JMP.W CODE_JP_069C16          ;$069CDD |

CODE_069CE0:
    RTL                           ;$069CE0 |
    db $03,$4E,$9D,$06,$14,$3A,$5E,$C5;$069CE1 |
    db $33,$A0,$00,$C0,$FB,$9C,$06,$42;$069CE9 |
    db $18,$44,$19,$44,$1A,$44,$1B,$42;$069CF1 |
    db $1C,$00                    ;$069CF9 |
    LDX.W Obj_VAR2,Y              ;$069CFB |
    LDA.L DATA8_068078,X          ;$069CFE |
    STA.W Obj_DrawCallback,Y      ;$069D02 |
    LDA.W #$000C                  ;$069D05 |
    JSR.W CODE_FN_06AE5D          ;$069D08 |
    LDX.W $76D1,Y                 ;$069D0B |
    LDA.L DATA8_069D48,X          ;$069D0E |
    STA.W Obj_YSpeed,Y            ;$069D12 |
    LDA.L DATA8_069D3C,X          ;$069D15 |
    LDX.W Obj_VAR1,Y              ;$069D19 |
    BPL CODE_069D22               ;$069D1C |
    EOR.W #$FFFF                  ;$069D1E |
    INC A                         ;$069D21 |

CODE_069D22:
    LDX.W $76D1,Y                 ;$069D22 |
    STA.W Obj_XSpeed,Y            ;$069D25 |
    LDA.L DATA8_069D42,X          ;$069D28 |
    LDX.W Obj_VAR1,Y              ;$069D2C |
    BPL CODE_069D35               ;$069D2F |
    EOR.W #$FFFF                  ;$069D31 |
    INC A                         ;$069D34 |

CODE_069D35:
    LDX.W $76D1,Y                 ;$069D35 |
    STA.W Obj_XAcceleration,Y     ;$069D38 |
    RTL                           ;$069D3B |

DATA8_069D3C:
    db $80,$04,$00,$05,$80,$04    ;$069D3C |

DATA8_069D42:
    db $E6,$FF,$E0,$FF,$E6,$FF    ;$069D42 |

DATA8_069D48:
    db $00,$FF,$00,$00,$00,$01    ;$069D48 |
    LDA.W Obj_VAR0,Y              ;$069D4E |
    LSR A                         ;$069D51 |
    BCS CODE_069DA8               ;$069D52 |
    LDA.W #$279E                  ;$069D54 |
    JSL.L CODE_FL_058738          ;$069D57 |
    LDY.B $39                     ;$069D5B |
    JSL.L CODE_FL_059483          ;$069D5D |
    JSL.L CODE_FL_00A817          ;$069D61 |
    JSL.L CODE_FL_00A7B4          ;$069D65 |
    JSL.L CODE_FL_06AF85          ;$069D69 |
    BCS CODE_069DA1               ;$069D6D |
    LDX.W #$0008                  ;$069D6F |
    LDY.W #$0008                  ;$069D72 |
    LDA.W #$000B                  ;$069D75 |
    JSL.L CODE_FL_D018A9          ;$069D78 |
    JSL.L CODE_FL_00A899          ;$069D7C |
    BCS CODE_069DA1               ;$069D80 |
    JSL.L CODE_FL_06B171          ;$069D82 |
    BNE CODE_069DA1               ;$069D86 |
    RTL                           ;$069D88 |
    LDA.W Obj_VAR0,Y              ;$069D89 |
    LSR A                         ;$069D8C |
    BCS CODE_069DA8               ;$069D8D |
    LDA.W #$279E                  ;$069D8F |
    JSL.L CODE_FL_058738          ;$069D92 |
    LDY.B $39                     ;$069D96 |
    JSL.L CODE_FL_059483          ;$069D98 |
    JSL.L CODE_FL_00A899          ;$069D9C |
    RTL                           ;$069DA0 |

CODE_069DA1:
    LDA.W #$9D89                  ;$069DA1 |
    STA.W Obj_TickCallbackAddr,Y  ;$069DA4 |
    RTL                           ;$069DA7 |

CODE_069DA8:
    LDA.W #$AFC9                  ;$069DA8 |
    STA.W Obj_TickCallbackAddr,Y  ;$069DAB |
    RTL                           ;$069DAE |
    db $03,$28,$9E,$06,$C0,$D0,$9D,$06;$069DAF |
    db $0E,$C2,$9D,$03,$3D,$9E,$06,$C0;$069DB7 |
    db $ED,$9D,$06,$14,$EA,$9A,$C5,$33;$069DBF |
    db $A0,$00,$44,$22,$45,$23,$46,$24;$069DC7 |
    db $00                        ;$069DCF |
    LDX.W $76D1,Y                 ;$069DD0 |
    LDA.L DATA8_069E22,X          ;$069DD3 |
    CLC                           ;$069DD7 |
    ADC.W #$0000                  ;$069DD8 |
    TAX                           ;$069DDB |
    LDA.W #$0028                  ;$069DDC |
    JSR.W CODE_FN_06AE6E          ;$069DDF |
    LDA.W #$0300                  ;$069DE2 |
    LDX.W #$FFF0                  ;$069DE5 |
    JSR.W CODE_FN_06AF37          ;$069DE8 |
    BRA CODE_069E08               ;$069DEB |
    LDX.W $76D1,Y                 ;$069DED |
    LDA.L DATA8_069E22,X          ;$069DF0 |
    CLC                           ;$069DF4 |
    ADC.W #$0000                  ;$069DF5 |
    TAX                           ;$069DF8 |
    LDA.W #$0028                  ;$069DF9 |
    JSR.W CODE_FN_06AE6E          ;$069DFC |
    LDA.W #$0300                  ;$069DFF |
    LDX.W #$FFF0                  ;$069E02 |
    JSR.W CODE_FN_06AF37          ;$069E05 |

CODE_069E08:
    LDX.W $76D1,Y                 ;$069E08 |
    LDA.L DATA8_069E1C,X          ;$069E0B |
    LDX.W Obj_VAR1,Y              ;$069E0F |
    BPL CODE_069E18               ;$069E12 |
    EOR.W #$FFFF                  ;$069E14 |
    INC A                         ;$069E17 |

CODE_069E18:
    STA.W Obj_VAR1,Y              ;$069E18 |
    RTL                           ;$069E1B |

DATA8_069E1C:
    db $00,$30,$00,$40,$00,$50    ;$069E1C |

DATA8_069E22:
    db $F8,$FF,$00,$00,$08,$00    ;$069E22 |
    LDA.W Obj_VAR0,Y              ;$069E28 |
    LSR A                         ;$069E2B |
    BCS CODE_069E65               ;$069E2C |
    LDA.W #$27DA                  ;$069E2E |
    JSL.L CODE_FL_058738          ;$069E31 |
    LDY.B $39                     ;$069E35 |
    JSL.L CODE_FL_059483          ;$069E37 |
    BRA CODE_069E50               ;$069E3B |
    LDA.W Obj_VAR0,Y              ;$069E3D |
    LSR A                         ;$069E40 |
    BCS CODE_069E65               ;$069E41 |
    LDA.W #$27E4                  ;$069E43 |
    JSL.L CODE_FL_058738          ;$069E46 |
    LDY.B $39                     ;$069E4A |
    JSL.L CODE_FL_059483          ;$069E4C |

CODE_069E50:
    JSR.W CODE_FN_06AF4A          ;$069E50 |
    JSR.W CODE_FN_06AF55          ;$069E53 |
    JSL.L CODE_FL_06AEC8          ;$069E56 |
    JSL.L CODE_FL_06AF85          ;$069E5A |
    BCS CODE_069E65               ;$069E5E |
    JSL.L CODE_FL_00A899          ;$069E60 |
    RTL                           ;$069E64 |

CODE_069E65:
    LDA.W #$AFC9                  ;$069E65 |
    STA.W Obj_TickCallbackAddr,Y  ;$069E68 |
    RTL                           ;$069E6B |
    db $14,$C8,$F6,$C5,$33,$A0,$00,$03;$069E6C |
    db $6A,$9F,$06,$80,$00,$04,$A0,$00;$069E74 |
    db $00,$C0,$F3,$9E,$06,$10,$9B;$069E7C |
    db $9E                        ;$069E83 |
    db $41,$34,$41,$38,$41,$3A,$41,$3C;$069E84 |
    db $41,$3E,$41,$2E,$41,$40,$41,$42;$069E8C |
    db $41,$44,$41,$36,$0E,$84,$9E;$069E94 |
    db $41,$32,$41,$36,$41,$44,$41,$42;$069E9B |
    db $41,$40,$41,$30,$41,$3E,$41,$3C;$069EA3 |
    db $41,$3A,$41,$38,$0E,$9B,$9E;$069EAB |
    db $04,$C0,$BE,$9E,$06,$02,$10,$C0;$069EB2 |
    db $EC,$9E,$06,$00            ;$069EBA |
    JSL.L CODE_FL_00A331          ;$069EBE |
    LDA.W #$0008                  ;$069EC2 |
    STA.W ObjVar1_Temp            ;$069EC5 |
    LDA.W #$0040                  ;$069EC8 |
    STA.W ObjVar3_Temp            ;$069ECB |
    LDA.W Obj_XPosition,Y         ;$069ECE |
    SEC                           ;$069ED1 |
    SBC.W $735E                   ;$069ED2 |
    STA.W ObjXPos_Temp            ;$069ED5 |
    LDA.W Obj_YPosition,Y         ;$069ED8 |
    SEC                           ;$069EDB |
    SBC.W $7360                   ;$069EDC |
    STA.W ObjYPos_Temp            ;$069EDF |
    LDA.W #$0008                  ;$069EE2 |
    LDX.W #$0021                  ;$069EE5 |
    JML.L CODE_FL_009AEB          ;$069EE8 |
    INC.W $751B                   ;$069EEC |
    JML.L CODE_FL_00A34C          ;$069EEF |
    LDA.W #$0040                  ;$069EF3 |
    STA.W Obj_VAR5,Y              ;$069EF6 |
    LDA.W #$B6CB                  ;$069EF9 |
    STA.W Obj_DrawCallback,Y      ;$069EFC |
    LDA.W #$0400                  ;$069EFF |
    LDX.W #$0000                  ;$069F02 |
    JSR.W CODE_FN_06AF37          ;$069F05 |
    LDA.W #$0008                  ;$069F08 |
    JSR.W CODE_FN_06AE5D          ;$069F0B |
    LDX.W Obj_VAR1,Y              ;$069F0E |
    BMI CODE_069F24               ;$069F11 |
    LDA.W #$FFD0                  ;$069F13 |
    STA.W Obj_VAR6,Y              ;$069F16 |
    LDA.W #$4000                  ;$069F19 |
    STA.W Obj_VAR1,Y              ;$069F1C |
    LDA.W #$0000                  ;$069F1F |
    BRA CODE_069F33               ;$069F22 |

CODE_069F24:
    LDA.W #$0030                  ;$069F24 |
    STA.W Obj_VAR6,Y              ;$069F27 |
    LDA.W #$C000                  ;$069F2A |
    STA.W Obj_VAR1,Y              ;$069F2D |
    LDA.W #$0001                  ;$069F30 |

CODE_069F33:
    LDA.W #$FFFF                  ;$069F33 |
    STA.W Obj_VAR7,Y              ;$069F36 |
    RTL                           ;$069F39 |

CODE_FL_069F3A:
    LDA.W Kirby_Ability           ;$069F3A |
    CMP.W #$0012                  ;$069F3D |
    BNE CODE_069F69               ;$069F40 |
    db $A2,$06,$00,$BD,$3C,$62,$30,$18;$069F42 |
    db $BD,$C4,$6E,$C9,$30,$00,$D0,$10;$069F4A |
    db $5A,$9B,$B9,$36,$64,$29,$FE,$FF;$069F52 |
    db $A8,$22,$DC,$9A,$05,$7A,$80,$07;$069F5A |
    db $E8,$E8,$E0,$0E,$00,$90,$DC;$069F62 |

CODE_069F69:
    RTL                           ;$069F69 |
    LDA.W Obj_VAR7,Y              ;$069F6A |
    BMI CODE_069F8E               ;$069F6D |
    LDA.W #$FFFF                  ;$069F6F |
    STA.W ObjVar1_Temp            ;$069F72 |
    STZ.W ObjVar3_Temp            ;$069F75 |
    STZ.W ObjVar4_Temp            ;$069F78 |
    LDA.W #$0001                  ;$069F7B |
    LDX.W #$0000                  ;$069F7E |
    LDY.W #$0000                  ;$069F81 |
    JSL.L CODE_FL_D0243D          ;$069F84 |
    LDA.W #$FFFF                  ;$069F88 |
    STA.W Obj_VAR7,Y              ;$069F8B |

CODE_069F8E:
    LDA.W #$27CE                  ;$069F8E |
    JSL.L CODE_FL_058738          ;$069F91 |
    LDY.B $39                     ;$069F95 |
    JSL.L CODE_FL_059483          ;$069F97 |
    LDA.W Obj_Pose,Y              ;$069F9B |
    AND.W #$FFFE                  ;$069F9E |
    TAY                           ;$069FA1 |
    JSL.L CODE_FL_059ADC          ;$069FA2 |
    JSR.W CODE_FN_06AF3F          ;$069FA6 |
    JSR.W CODE_FN_06AF4A          ;$069FA9 |
    LDA.W Obj_XAcceleration,Y     ;$069FAC |
    TAX                           ;$069FAF |
    LDA.W Obj_VAR1,Y              ;$069FB0 |
    JSL.L CODE_FL_059CC6          ;$069FB3 |
    STA.W Obj_XSpeed,Y            ;$069FB7 |
    TXA                           ;$069FBA |
    STA.W Obj_YSpeed,Y            ;$069FBB |
    JSL.L CODE_FL_00A7B4          ;$069FBE |
    JSL.L CODE_FL_06AF85          ;$069FC2 |
    LDX.W #$0004                  ;$069FC6 |
    LDY.W #$0004                  ;$069FC9 |
    LDA.W #$000B                  ;$069FCC |
    JSL.L CODE_FL_D018A9          ;$069FCF |
    JSL.L CODE_FL_00A899          ;$069FD3 |
    BCS CODE_069FE1               ;$069FD7 |
    RTL                           ;$069FD9 |
    db $A9,$C9,$AF,$99,$3C,$63,$6B;$069FDA |

CODE_069FE1:
    LDY.W #$0006                  ;$069FE1 |
    LDA.W #$9EB2                  ;$069FE4 |
    LDX.B $39                     ;$069FE7 |
    JSL.L CODE_FL_008F64          ;$069FE9 |
    LDY.B $39                     ;$069FED |
    RTL                           ;$069FEF |
    db $03,$34,$A0,$06,$14,$EA,$9A,$C5;$069FF0 |
    db $33,$A0,$00,$C0,$18,$A0,$06,$10;$069FF8 |
    db $0D                        ;$06A000 |
    db $A0                        ;$06A001 |
    db $42,$02,$42,$05,$42,$03,$42,$04;$06A002 |
    db $0E,$02,$A0                ;$06A00A |
    db $42,$02,$42,$04,$42,$03,$42,$05;$06A00D |
    db $0E,$0D,$A0                ;$06A015 |
    LDA.W #$0008                  ;$06A018 |
    STA.W Obj_VAR5,Y              ;$06A01B |
    LDA.W #$0400                  ;$06A01E |
    LDX.W #$FFC0                  ;$06A021 |
    JSR.W CODE_FN_06AF37          ;$06A024 |
    LDA.W #$0020                  ;$06A027 |
    JSR.W CODE_FN_06AE5D          ;$06A02A |
    LDA.W #$2000                  ;$06A02D |
    JSR.W CODE_FN_06AE88          ;$06A030 |
    RTL                           ;$06A033 |
    LDA.W Obj_VAR0,Y              ;$06A034 |
    LSR A                         ;$06A037 |
    BCS CODE_06A062               ;$06A038 |
    LDA.W #$27D2                  ;$06A03A |
    JSL.L CODE_FL_058738          ;$06A03D |
    LDY.B $39                     ;$06A041 |
    JSL.L CODE_FL_059483          ;$06A043 |
    JSR.W CODE_FN_06AF4A          ;$06A047 |
    JSR.W CODE_FN_06AF55          ;$06A04A |
    JSL.L CODE_FL_06AEC8          ;$06A04D |
    JSL.L CODE_FL_06AF85          ;$06A051 |
    BCS CODE_06A062               ;$06A055 |
    JSL.L CODE_FL_00A899          ;$06A057 |
    TYX                           ;$06A05B |
    DEC.W Obj_VAR5,X              ;$06A05C |
    BEQ CODE_06A062               ;$06A05F |
    RTL                           ;$06A061 |

CODE_06A062:
    LDA.W #$AFC9                  ;$06A062 |
    STA.W Obj_TickCallbackAddr,Y  ;$06A065 |
    RTL                           ;$06A068 |
    db $03,$97,$A0,$06,$14,$EA,$9A,$C5;$06A069 |
    db $33,$A0,$00,$C0,$7B,$A0,$06,$40;$06A071 |
    db $00,$01                    ;$06A079 |
    LDA.W #$0008                  ;$06A07B |
    STA.W Obj_VAR5,Y              ;$06A07E |
    LDA.W #$0400                  ;$06A081 |
    LDX.W #$FFD0                  ;$06A084 |
    JSR.W CODE_FN_06AF37          ;$06A087 |
    LDA.W #$0020                  ;$06A08A |
    JSR.W CODE_FN_06AE5D          ;$06A08D |
    LDA.W #$4000                  ;$06A090 |
    JSR.W CODE_FN_06AE88          ;$06A093 |
    RTL                           ;$06A096 |
    LDA.W Obj_VAR0,Y              ;$06A097 |
    LSR A                         ;$06A09A |
    BCS CODE_06A0C5               ;$06A09B |
    LDA.W #$27D6                  ;$06A09D |
    JSL.L CODE_FL_058738          ;$06A0A0 |
    LDY.B $39                     ;$06A0A4 |
    JSL.L CODE_FL_059483          ;$06A0A6 |
    JSR.W CODE_FN_06AF4A          ;$06A0AA |
    JSR.W CODE_FN_06AF55          ;$06A0AD |
    JSL.L CODE_FL_06AEC8          ;$06A0B0 |
    JSL.L CODE_FL_06AF85          ;$06A0B4 |
    BCS CODE_06A0C5               ;$06A0B8 |
    JSL.L CODE_FL_00A899          ;$06A0BA |
    TYX                           ;$06A0BE |
    DEC.W Obj_VAR5,X              ;$06A0BF |
    BEQ CODE_06A0C5               ;$06A0C2 |
    RTL                           ;$06A0C4 |

CODE_06A0C5:
    LDA.W #$AFC9                  ;$06A0C5 |
    STA.W Obj_TickCallbackAddr,Y  ;$06A0C8 |
    RTL                           ;$06A0CB |
    db $03,$28,$A1,$06,$14,$EA,$9A,$C5;$06A0CC |
    db $33,$A0,$00,$C0,$13,$A1,$06,$90;$06A0D4 |
    db $C0,$FF,$C0,$E2,$AD,$06,$11,$FC;$06A0DC |
    db $A0,$80,$00,$04,$A0,$C0,$FF,$41;$06A0E4 |
    db $11,$42,$06,$42,$08,$42,$07,$42;$06A0EC |
    db $09,$42,$06,$42,$04,$42,$01,$00;$06A0F4 |
    db $80,$00,$FC,$A0,$40,$00,$41,$11;$06A0FC |
    db $42,$06,$42,$08,$42,$07,$42,$09;$06A104 |
    db $42,$06,$42,$04,$42,$01,$00;$06A10C |
    JSL.L CODE_FL_06ADE2          ;$06A113 |
    BEQ CODE_06A11E               ;$06A117 |
    LDA.W #$FFF8                  ;$06A119 |
    BRA CODE_06A121               ;$06A11C |

CODE_06A11E:
    LDA.W #$0008                  ;$06A11E |

CODE_06A121:
    LDX.W #$0006                  ;$06A121 |
    JSR.W CODE_FN_06AE6E          ;$06A124 |
    RTL                           ;$06A127 |
    LDA.W Obj_VAR0,Y              ;$06A128 |
    LSR A                         ;$06A12B |
    BCS CODE_06A0C5               ;$06A12C |
    LDA.W #$277E                  ;$06A12E |
    JSL.L CODE_FL_058738          ;$06A131 |
    LDY.B $39                     ;$06A135 |
    JSL.L CODE_FL_059483          ;$06A137 |
    JSL.L CODE_FL_00A784          ;$06A13B |
    JSL.L CODE_FL_06AF85          ;$06A13F |
    BCS CODE_06A146               ;$06A143 |
    RTL                           ;$06A145 |

CODE_06A146:
    LDA.W #$AFC9                  ;$06A146 |
    STA.W Obj_TickCallbackAddr,Y  ;$06A149 |
    RTL                           ;$06A14C |
    db $14,$BC,$5E,$C5,$33,$A0,$00,$03;$06A14D |
    db $85,$A1,$06,$C0,$67,$A1,$06,$E0;$06A155 |
    db $3D,$80,$00,$08,$A0,$80,$FF,$40;$06A15D |
    db $00,$01                    ;$06A165 |
    LDX.W Obj_VAR2,Y              ;$06A167 |
    LDA.L UNREACH_068074,X        ;$06A16A |
    STA.W Obj_DrawCallback,Y      ;$06A16E |
    LDA.W #$0020                  ;$06A171 |
    STA.W Obj_VAR5,Y              ;$06A174 |
    TYX                           ;$06A177 |
    STZ.W Obj_XPosition,X         ;$06A178 |
    STZ.W Obj_YPosition,X         ;$06A17B |
    LDA.W #$0010                  ;$06A17E |
    JSR.W CODE_FN_06AE5D          ;$06A181 |
    RTL                           ;$06A184 |
    LDX.W Obj_VAR2,Y              ;$06A185 |
    LDA.W $7491,X                 ;$06A188 |
    CMP.W #$0032                  ;$06A18B |
    BEQ CODE_06A1E5               ;$06A18E |
    LDA.W Obj_VAR0,Y              ;$06A190 |
    LSR A                         ;$06A193 |
    BCS CODE_06A1BC               ;$06A194 |
    LDA.W #$27CA                  ;$06A196 |
    JSL.L CODE_FL_058738          ;$06A199 |
    LDY.B $39                     ;$06A19D |
    JSL.L CODE_FL_059483          ;$06A19F |

CODE_06A1A3:
    JSL.L CODE_FL_00A817          ;$06A1A3 |
    JSL.L CODE_FL_06AEC8          ;$06A1A7 |
    JSL.L CODE_FL_00A87B          ;$06A1AB |
    JSL.L CODE_FL_06AF6E          ;$06A1AF |
    BCS CODE_06A1E5               ;$06A1B3 |
    TYX                           ;$06A1B5 |
    DEC.W Obj_VAR5,X              ;$06A1B6 |
    BEQ CODE_06A1E5               ;$06A1B9 |
    RTL                           ;$06A1BB |

CODE_06A1BC:
    LDX.W Obj_VAR2,Y              ;$06A1BC |
    LDA.W $7509,X                 ;$06A1BF |
    BEQ CODE_06A1E5               ;$06A1C2 |
    LDA.W #$A1A3                  ;$06A1C4 |
    STA.W Obj_TickCallbackAddr,Y  ;$06A1C7 |
    LDX.W #$0000                  ;$06A1CA |
    LDY.W #$0000                  ;$06A1CD |
    JSL.L CODE_FL_D3DB5C          ;$06A1D0 |
    TAX                           ;$06A1D4 |
    LDA.W #$0009                  ;$06A1D5 |
    STA.W $79AE,X                 ;$06A1D8 |
    LDY.B $39                     ;$06A1DB |
    LDA.W #$0004                  ;$06A1DD |
    STA.W $747D,Y                 ;$06A1E0 |
    BRA CODE_06A1A3               ;$06A1E3 |

CODE_06A1E5:
    LDA.W #$AFC9                  ;$06A1E5 |
    STA.W Obj_TickCallbackAddr,Y  ;$06A1E8 |
    RTL                           ;$06A1EB |
    db $C0,$0B,$A2,$06,$0E,$F7,$A1,$C0;$06A1EC |
    db $1D,$A2,$06,$14,$74,$5C,$C5,$33;$06A1F4 |
    db $A0,$00,$03,$75,$A2,$06,$41,$04;$06A1FC |
    db $42,$00,$42,$02,$0E,$04,$A2;$06A204 |
    LDX.W Obj_VAR2,Y              ;$06A20B |
    LDA.L UNREACH_068074,X        ;$06A20E |
    STA.W Obj_DrawCallback,Y      ;$06A212 |
    LDA.W #$0009                  ;$06A215 |
    STA.W Obj_VAR5,Y              ;$06A218 |
    BRA CODE_06A22D               ;$06A21B |
    LDX.W Obj_VAR2,Y              ;$06A21D |
    LDA.L UNREACH_068074,X        ;$06A220 |
    STA.W Obj_DrawCallback,Y      ;$06A224 |
    LDA.W #$0005                  ;$06A227 |
    STA.W Obj_VAR5,Y              ;$06A22A |

CODE_06A22D:
    LDX.W Obj_VAR2,Y              ;$06A22D |
    LDA.L DATA8_06A26F,X          ;$06A230 |
    TAX                           ;$06A234 |
    LDA.W Obj_VAR1,Y              ;$06A235 |
    JSR.W CODE_FN_06AE01          ;$06A238 |
    LDX.W $76D1,Y                 ;$06A23B |
    LDA.L DATA8_06A25B,X          ;$06A23E |
    LDX.W Obj_VAR1,Y              ;$06A242 |
    BPL CODE_06A24B               ;$06A245 |
    EOR.W #$FFFF                  ;$06A247 |
    INC A                         ;$06A24A |

CODE_06A24B:
    STA.W Obj_VAR1,Y              ;$06A24B |
    LDA.W #$0800                  ;$06A24E |
    LDX.W #$0000                  ;$06A251 |
    JSR.W CODE_FN_06AF37          ;$06A254 |
    JSR.W CODE_FN_06AF55          ;$06A257 |
    RTL                           ;$06A25A |

DATA8_06A25B:
    db $00,$10,$00,$18,$00,$20,$00,$28;$06A25B |
    db $00,$30,$00,$38,$00,$40,$00,$48;$06A263 |
    db $00,$50,$00,$58            ;$06A26B |

DATA8_06A26F:
    db $00,$60,$00,$12,$00,$0A    ;$06A26F |
    LDA.W Obj_VAR0,Y              ;$06A275 |
    LSR A                         ;$06A278 |
    BCS CODE_06A29D               ;$06A279 |
    LDA.W #$2724                  ;$06A27B |
    JSL.L CODE_FL_058738          ;$06A27E |
    LDY.B $39                     ;$06A282 |
    JSL.L CODE_FL_059483          ;$06A284 |
    JSL.L CODE_FL_06AEC8          ;$06A288 |
    JSL.L CODE_FL_06AF85          ;$06A28C |
    BCS CODE_06A29D               ;$06A290 |
    JSL.L CODE_FL_00A899          ;$06A292 |
    TYX                           ;$06A296 |
    DEC.W Obj_VAR5,X              ;$06A297 |
    BEQ CODE_06A29D               ;$06A29A |
    RTL                           ;$06A29C |

CODE_06A29D:
    LDA.W #$AFC9                  ;$06A29D |
    STA.W Obj_TickCallbackAddr,Y  ;$06A2A0 |
    RTL                           ;$06A2A3 |
    db $14,$74,$5C,$C5,$33,$A0,$00,$03;$06A2A4 |
    db $1F,$A3,$06,$C0,$BC,$A2,$06,$41;$06A2AC |
    db $04,$42,$00,$42,$02,$0E,$B5,$A2;$06A2B4 |
    LDX.W Obj_VAR2,Y              ;$06A2BC |
    LDA.L UNREACH_068074,X        ;$06A2BF |
    STA.W Obj_DrawCallback,Y      ;$06A2C3 |
    LDA.W #$000C                  ;$06A2C6 |
    STA.W Obj_VAR5,Y              ;$06A2C9 |
    LDA.W #$0600                  ;$06A2CC |
    LDX.W Obj_VAR1,Y              ;$06A2CF |
    BPL CODE_06A2D8               ;$06A2D2 |
    EOR.W #$FFFF                  ;$06A2D4 |
    INC A                         ;$06A2D7 |

CODE_06A2D8:
    LDX.W $76D1,Y                 ;$06A2D8 |
    LDA.L DATA8_06A30F,X          ;$06A2DB |
    LDX.W Obj_VAR1,Y              ;$06A2DF |
    BPL CODE_06A2E8               ;$06A2E2 |
    EOR.W #$FFFF                  ;$06A2E4 |
    INC A                         ;$06A2E7 |

CODE_06A2E8:
    LDX.W $76D1,Y                 ;$06A2E8 |
    STA.W Obj_XSpeed,Y            ;$06A2EB |
    LDA.L DATA8_06A317,X          ;$06A2EE |
    STA.W Obj_YSpeed,Y            ;$06A2F2 |
    LDX.W Obj_VAR2,Y              ;$06A2F5 |
    CPX.W #$0002                  ;$06A2F8 |
    BNE CODE_06A305               ;$06A2FB |
    LDA.W #$000D                  ;$06A2FD |
    LDX.W #$000D                  ;$06A300 |
    BRA CODE_06A30B               ;$06A303 |

CODE_06A305:
    LDA.W #$0006                  ;$06A305 |
    LDX.W #$0001                  ;$06A308 |

CODE_06A30B:
    JSR.W CODE_FN_06AE6E          ;$06A30B |
    RTL                           ;$06A30E |

DATA8_06A30F:
    db $00,$05,$00,$07,$00,$04,$00,$08;$06A30F |

DATA8_06A317:
    db $00,$07,$00,$05,$00,$08,$00,$04;$06A317 |
    LDA.W Obj_VAR0,Y              ;$06A31F |
    LSR A                         ;$06A322 |
    BCS CODE_06A35D               ;$06A323 |
    LDA.W #$2724                  ;$06A325 |
    JSL.L CODE_FL_058738          ;$06A328 |
    LDY.B $39                     ;$06A32C |
    JSL.L CODE_FL_059483          ;$06A32E |
    JSL.L CODE_FL_00A7B4          ;$06A332 |
    JSL.L CODE_FL_06AF85          ;$06A336 |
    BCS CODE_06A356               ;$06A33A |
    LDX.W #$0002                  ;$06A33C |
    LDY.W #$0002                  ;$06A33F |
    LDA.W #$000B                  ;$06A342 |
    JSL.L CODE_FL_D018A9          ;$06A345 |
    JSL.L CODE_FL_00A899          ;$06A349 |
    BCS CODE_06A356               ;$06A34D |
    TYX                           ;$06A34F |
    DEC.W Obj_VAR5,X              ;$06A350 |
    BEQ CODE_06A35D               ;$06A353 |
    RTL                           ;$06A355 |

CODE_06A356:
    LDX.W #$006B                  ;$06A356 |
    JSL.L CODE_FL_009AEB          ;$06A359 |

CODE_06A35D:
    LDA.W #$AFC9                  ;$06A35D |
    STA.W Obj_TickCallbackAddr,Y  ;$06A360 |
    RTL                           ;$06A363 |
    db $03,$01,$A4,$06,$14,$80,$5E,$C5;$06A364 |
    db $33,$A0,$00,$C0,$DC,$A3,$06,$19;$06A36C |
    db $06,$00,$00,$05,$03,$41,$04,$41;$06A374 |
    db $05,$07,$19,$06,$02,$00,$05,$03;$06A37C |
    db $41,$06,$41,$07,$07,$19,$06,$04;$06A384 |
    db $00,$05,$03,$41,$08,$41,$09,$07;$06A38C |
    db $19,$06,$06,$00,$05,$03,$41,$0A;$06A394 |
    db $41,$0B,$07,$00,$03,$01,$A4,$06;$06A39C |
    db $14,$98,$5E,$C5,$33,$A0,$00,$C0;$06A3A4 |
    db $DC,$A3,$06,$19,$06,$00,$00,$05;$06A3AC |
    db $03,$41,$04,$41,$05,$07,$19,$06;$06A3B4 |
    db $02,$00,$05,$03,$41,$06,$41,$07;$06A3BC |
    db $07,$19,$06,$04,$00,$05,$03,$41;$06A3C4 |
    db $08,$41,$09,$07,$19,$06,$06,$00;$06A3CC |
    db $05,$03,$41,$0A,$41,$0B,$07,$00;$06A3D4 |
    LDX.W Obj_VAR2,Y              ;$06A3DC |
    LDA.L DATA8_068078,X          ;$06A3DF |
    STA.W Obj_DrawCallback,Y      ;$06A3E3 |
    LDA.W #$0018                  ;$06A3E6 |
    JSR.W CODE_FN_06AE5D          ;$06A3E9 |
    LDA.W #$0180                  ;$06A3EC |
    STA.W Obj_XSpeed,Y            ;$06A3EF |
    LDX.W $76D1,Y                 ;$06A3F2 |
    LDA.L DATA8_06A3FD,X          ;$06A3F5 |
    STA.W Obj_YSpeed,Y            ;$06A3F9 |
    RTL                           ;$06A3FC |

DATA8_06A3FD:
    db $00,$FF,$00,$01            ;$06A3FD |
    LDA.W Obj_VAR0,Y              ;$06A401 |
    LSR A                         ;$06A404 |
    BCS CODE_06A423               ;$06A405 |
    LDA.W #$27AE                  ;$06A407 |
    JSL.L CODE_FL_058738          ;$06A40A |
    LDY.B $39                     ;$06A40E |
    JSL.L CODE_FL_059483          ;$06A410 |
    JSL.L CODE_FL_06AEC8          ;$06A414 |
    JSL.L CODE_FL_06AF85          ;$06A418 |
    BCS CODE_06A423               ;$06A41C |
    JSL.L CODE_FL_00A899          ;$06A41E |
    RTL                           ;$06A422 |

CODE_06A423:
    LDA.W #$AFC9                  ;$06A423 |
    STA.W Obj_TickCallbackAddr,Y  ;$06A426 |
    RTL                           ;$06A429 |
    db $14,$60,$5D,$C5,$33,$A0,$00,$C0;$06A42A |
    db $40,$A5,$06,$40,$04,$C0,$4F,$A4;$06A432 |
    db $06,$0F,$09,$54,$A4,$96,$A4,$A2;$06A43A |
    db $A4,$EB,$A4,$AD,$A4,$D5,$A4,$73;$06A442 |
    db $A4,$F6,$A4,$BC,$A4        ;$06A44A |
    LDA.W Obj_VAR6,Y              ;$06A44F |
    LSR A                         ;$06A452 |
    RTL                           ;$06A453 |
    db $03,$75,$A5,$06,$C0,$35,$A5,$06;$06A454 |
    db $82,$00,$08,$80,$00,$00,$90,$80;$06A45C |
    db $F6,$A0,$10,$FE,$B4,$00,$02,$24;$06A464 |
    db $19,$06,$02,$00,$0E,$37,$A4,$03;$06A46C |
    db $E1,$A5,$06,$C0,$35,$A5,$06,$33;$06A474 |
    db $7E,$00,$24,$80,$00,$04,$92,$00;$06A47C |
    db $01,$33,$A0,$00,$80,$00,$05,$91;$06A484 |
    db $00,$FE,$80,$00,$FC,$91,$00,$FC;$06A48C |
    db $24,$01,$24,$C0,$35,$A5,$06,$03;$06A494 |
    db $0A,$A6,$06,$0E,$01,$A5,$C0,$2A;$06A49C |
    db $A5,$06,$03,$2B,$A7,$06,$0E,$01;$06A4A4 |
    db $A5,$03,$99,$A8,$06,$C0,$35,$A5;$06A4AC |
    db $06,$C6,$08,$A5,$06,$0E,$B5,$A4;$06A4B4 |
    db $03,$FF,$A8,$06,$C0,$C7,$A4,$06;$06A4BC |
    db $0E,$DD,$A4                ;$06A4C4 |
    JSR.W CODE_FN_06AE45          ;$06A4C7 |
    LDA.W Obj_YPosition,Y         ;$06A4CA |
    CLC                           ;$06A4CD |
    ADC.W #$0020                  ;$06A4CE |
    STA.W Obj_YPosition,Y         ;$06A4D1 |
    RTL                           ;$06A4D4 |
    db $03,$05,$A9,$06,$C0,$E4,$A4,$06;$06A4D5 |
    db $C0,$2A,$A5,$06,$0E,$01,$A5;$06A4DD |
    LDA.W $76F1,Y                 ;$06A4E4 |
    STA.W Obj_VAR2,Y              ;$06A4E7 |
    RTL                           ;$06A4EA |
    db $03,$2D,$A8,$06,$C0,$2A,$A5,$06;$06A4EB |
    db $0E,$01,$A5,$03,$7E,$A9,$06,$C0;$06A4F3 |
    db $2A,$A5,$06,$0E,$01,$A5,$C4,$10;$06A4FB |
    db $A5,$06,$0E,$01,$A5        ;$06A503 |
    LDA.W $76F1,Y                 ;$06A508 |
    STA.W ObjVar3_Temp            ;$06A50B |
    BRA CODE_06A516               ;$06A50E |
    LDA.W Obj_VAR2,Y              ;$06A510 |
    STA.W ObjVar3_Temp            ;$06A513 |

CODE_06A516:
    JSL.L CODE_FL_06B171          ;$06A516 |
    BNE CODE_06A529               ;$06A51A |
    LDA.W Obj_VAR1,Y              ;$06A51C |
    STA.W ObjVar1_Temp            ;$06A51F |
    LDX.W #$007E                  ;$06A522 |
    JML.L CODE_FL_009AEB          ;$06A525 |

CODE_06A529:
    RTL                           ;$06A529 |
    LDX.W Obj_VAR2,Y              ;$06A52A |
    LDA.L UNREACH_068074,X        ;$06A52D |
    STA.W Obj_DrawCallback,Y      ;$06A531 |
    RTL                           ;$06A534 |
    LDX.W Obj_VAR2,Y              ;$06A535 |
    LDA.L UNREACH_06806C,X        ;$06A538 |
    STA.W Obj_DrawCallback,Y      ;$06A53C |
    RTL                           ;$06A53F |
    LDX.W Obj_VAR2,Y              ;$06A540 |
    LDA.L UNREACH_068074,X        ;$06A543 |
    STA.W Obj_DrawCallback,Y      ;$06A547 |
    LDA.W #$0118                  ;$06A54A |
    STA.W Obj_VAR5,Y              ;$06A54D |
    LDA.W #$0000                  ;$06A550 |
    STA.W Obj_VAR6,Y              ;$06A553 |
    TYX                           ;$06A556 |
    STZ.W Obj_XPosition,X         ;$06A557 |
    STZ.W Obj_YPosition,X         ;$06A55A |
    LDA.W Obj_VAR2,Y              ;$06A55D |
    STA.W $76F1,Y                 ;$06A560 |
    RTL                           ;$06A563 |

CODE_JP_06A564:
    LDX.W Obj_VAR2,Y              ;$06A564 |
    LDA.W AbilityTable,X          ;$06A567 |
    CMP.W #$000B                  ;$06A56A |
    BNE UNREACH_06A570            ;$06A56D |
    RTL                           ;$06A56F |

UNREACH_06A570:
    db $BB,$5C,$42,$91,$00        ;$06A570 |
    LDA.W #$A58D                  ;$06A575 |
    STA.W Obj_TickCallbackAddr,Y  ;$06A578 |
    TYX                           ;$06A57B |
    STZ.W Obj_VAR3,X              ;$06A57C |
    JSL.L CODE_FL_00A87B          ;$06A57F |
    JSL.L CODE_FL_06B171          ;$06A583 |
    BEQ CODE_06A58D               ;$06A587 |
    TYX                           ;$06A589 |
    INC.W Obj_VAR3,X              ;$06A58A |

CODE_06A58D:
    JSL.L CODE_FL_06AEAE          ;$06A58D |
    JSL.L CODE_FL_00A87B          ;$06A591 |
    LDX.W Obj_VAR2,Y              ;$06A595 |
    LDA.W $7491,X                 ;$06A598 |
    CMP.W #$002C                  ;$06A59B |
    BNE CODE_06A5A3               ;$06A59E |
    db $4C,$15,$AA                ;$06A5A0 |

CODE_06A5A3:
    CMP.W #$0020                  ;$06A5A3 |
    BNE CODE_06A5AB               ;$06A5A6 |
    db $4C,$EA,$A6                ;$06A5A8 |

CODE_06A5AB:
    CPX.W #$0004                  ;$06A5AB |
    BNE CODE_06A5C0               ;$06A5AE |
    LDA.W Obj_VAR3,Y              ;$06A5B0 |
    BEQ CODE_06A5C0               ;$06A5B3 |
    LDA.W $36C6,X                 ;$06A5B5 |
    BNE CODE_06A5C0               ;$06A5B8 |
    db $9E,$09,$75,$4C,$CC,$A6    ;$06A5BA |

CODE_06A5C0:
    LDY.B $39                     ;$06A5C0 |
    LDX.W Obj_VAR2,Y              ;$06A5C2 |
    LDA.W $7515,X                 ;$06A5C5 |
    CMP.W #$0008                  ;$06A5C8 |
    BNE CODE_06A5DE               ;$06A5CB |
    STA.W Obj_VAR6,Y              ;$06A5CD |
    LDY.W #$0006                  ;$06A5D0 |
    LDA.W #$A437                  ;$06A5D3 |
    LDX.B $39                     ;$06A5D6 |
    JSL.L CODE_FL_008F64          ;$06A5D8 |
    LDY.B $39                     ;$06A5DC |

CODE_06A5DE:
    JMP.W CODE_JP_06A564          ;$06A5DE |
    JSL.L CODE_FL_06AEAE          ;$06A5E1 |
    JSL.L CODE_FL_00A87B          ;$06A5E5 |
    LDY.B $39                     ;$06A5E9 |
    LDX.W Obj_VAR2,Y              ;$06A5EB |
    LDA.W $7515,X                 ;$06A5EE |
    CMP.W #$0002                  ;$06A5F1 |
    BNE CODE_06A607               ;$06A5F4 |
    STA.W Obj_VAR6,Y              ;$06A5F6 |
    LDY.W #$0006                  ;$06A5F9 |
    LDA.W #$A437                  ;$06A5FC |
    LDX.B $39                     ;$06A5FF |
    JSL.L CODE_FL_008F64          ;$06A601 |
    LDY.B $39                     ;$06A605 |

CODE_06A607:
    JMP.W CODE_JP_06A564          ;$06A607 |
    LDA.W #$A62E                  ;$06A60A |
    STA.W Obj_TickCallbackAddr,Y  ;$06A60D |
    LDX.W Obj_VAR2,Y              ;$06A610 |
    LDA.W $36FA,X                 ;$06A613 |
    STA.W Obj_VAR1,Y              ;$06A616 |
    LDA.W #$FFFD                  ;$06A619 |
    LDX.W Obj_VAR1,Y              ;$06A61C |
    BPL CODE_06A625               ;$06A61F |
    EOR.W #$FFFF                  ;$06A621 |
    INC A                         ;$06A624 |

CODE_06A625:
    STA.W Obj_XPosition,Y         ;$06A625 |
    LDA.W #$FFEE                  ;$06A628 |
    STA.W Obj_YPosition,Y         ;$06A62B |
    LDX.W Obj_VAR2,Y              ;$06A62E |
    LDA.W $7491,X                 ;$06A631 |
    CMP.W #$0032                  ;$06A634 |
    BNE CODE_06A63C               ;$06A637 |
    JMP.W CODE_JP_06AA86          ;$06A639 |

CODE_06A63C:
    LDX.W Obj_VAR2,Y              ;$06A63C |
    LDA.W $36FA,X                 ;$06A63F |
    CMP.W Obj_VAR1,Y              ;$06A642 |
    BEQ CODE_06A654               ;$06A645 |
    STA.W Obj_VAR1,Y              ;$06A647 |
    LDA.W Obj_XPosition,Y         ;$06A64A |
    EOR.W #$FFFF                  ;$06A64D |
    INC A                         ;$06A650 |
    STA.W Obj_XPosition,Y         ;$06A651 |

CODE_06A654:
    LDA.W Obj_Pose,X              ;$06A654 |
    AND.W #$FFFE                  ;$06A657 |
    CPX.W #$0002                  ;$06A65A |
    BNE CODE_06A66D               ;$06A65D |
    TAX                           ;$06A65F |
    LDA.W #$FFEE                  ;$06A660 |
    CPX.W #$019A                  ;$06A663 |
    BNE CODE_06A679               ;$06A666 |
    LDA.W #$FFF9                  ;$06A668 |
    BRA CODE_06A679               ;$06A66B |

CODE_06A66D:
    TAX                           ;$06A66D |
    LDA.W #$FFEE                  ;$06A66E |
    CPX.W #$008E                  ;$06A671 |
    BNE CODE_06A679               ;$06A674 |
    db $A9,$F9,$FF                ;$06A676 |

CODE_06A679:
    STA.W Obj_YPosition,Y         ;$06A679 |
    JSL.L CODE_FL_00A87B          ;$06A67C |
    LDX.W Obj_VAR2,Y              ;$06A680 |
    CPX.W #$0004                  ;$06A683 |
    BNE CODE_06A698               ;$06A686 |
    LDA.W Obj_VAR3,Y              ;$06A688 |
    BEQ CODE_06A698               ;$06A68B |
    LDA.W $36C6,X                 ;$06A68D |
    BNE CODE_06A69D               ;$06A690 |
    db $22,$06,$A7,$06,$80,$34    ;$06A692 |

CODE_06A698:
    LDA.W $36C6,X                 ;$06A698 |
    BNE CODE_06A6CC               ;$06A69B |

CODE_06A69D:
    TYX                           ;$06A69D |
    DEC.W Obj_VAR5,X              ;$06A69E |
    BNE CODE_06A6A6               ;$06A6A1 |
    db $4C,$15,$AA                ;$06A6A3 |

CODE_06A6A6:
    LDY.B $39                     ;$06A6A6 |
    LDX.W Obj_VAR2,Y              ;$06A6A8 |
    LDA.W $7515,X                 ;$06A6AB |
    CMP.W #$0002                  ;$06A6AE |
    BEQ CODE_06A6C9               ;$06A6B1 |
    CMP.W #$000A                  ;$06A6B3 |
    BEQ CODE_06A6CC               ;$06A6B6 |
    STA.W Obj_VAR6,Y              ;$06A6B8 |
    LDY.W #$0006                  ;$06A6BB |
    LDA.W #$A437                  ;$06A6BE |
    LDX.B $39                     ;$06A6C1 |
    JSL.L CODE_FL_008F64          ;$06A6C3 |
    LDY.B $39                     ;$06A6C7 |

CODE_06A6C9:
    JMP.W CODE_JP_06A564          ;$06A6C9 |

CODE_06A6CC:
    LDX.W Obj_VAR2,Y              ;$06A6CC |
    STZ.W $7509,X                 ;$06A6CF |
    LDA.W #$000A                  ;$06A6D2 |
    STA.W Obj_VAR6,Y              ;$06A6D5 |
    LDY.W #$0006                  ;$06A6D8 |
    LDA.W #$A437                  ;$06A6DB |
    LDX.B $39                     ;$06A6DE |
    JSL.L CODE_FL_008F64          ;$06A6E0 |
    LDY.B $39                     ;$06A6E4 |
    JSR.W CODE_FN_06AE45          ;$06A6E6 |
    RTL                           ;$06A6E9 |
    db $BE,$4A,$6E,$9E,$09,$75,$20,$45;$06A6EA |
    db $AE,$BB,$9E,$6E,$6B,$9E,$62,$6C;$06A6F2 |
    db $9E,$DC,$6C,$A9,$00,$06,$99,$E8;$06A6FA |
    db $6B,$4C,$C1,$A9,$B9,$4A,$6E,$85;$06A702 |
    db $00,$A2,$40,$00,$BD,$3C,$62,$30;$06A70A |
    db $10,$C9,$6E,$00,$D0,$0B,$BD,$4A;$06A712 |
    db $6E,$C5,$00,$D0,$04,$5C,$42,$91;$06A71A |
    db $00,$E8,$E8,$E0,$7A,$00,$90,$E4;$06A722 |
    db $6B                        ;$06A72A |
    LDA.W #$A78F                  ;$06A72B |
    STA.W Obj_TickCallbackAddr,Y  ;$06A72E |
    LDY.B $39                     ;$06A731 |
    LDX.W Obj_VAR2,Y              ;$06A733 |
    LDA.W $7519,X                 ;$06A736 |
    CMP.W #$0000                  ;$06A739 |
    BCS CODE_06A743               ;$06A73C |
    db $A9,$00,$00,$80,$08        ;$06A73E |

CODE_06A743:
    CMP.W #$0010                  ;$06A743 |
    BCC CODE_06A74B               ;$06A746 |
    LDA.W #$000F                  ;$06A748 |

CODE_06A74B:
    XBA                           ;$06A74B |
    ASL A                         ;$06A74C |
    ASL A                         ;$06A74D |
    STA.B IdentifySNES            ;$06A74E |
    LDA.W #$4400                  ;$06A750 |
    SEC                           ;$06A753 |
    SBC.B IdentifySNES            ;$06A754 |
    LDX.W Obj_VAR1,Y              ;$06A756 |
    BPL CODE_06A75F               ;$06A759 |
    EOR.W #$FFFF                  ;$06A75B |
    INC A                         ;$06A75E |

CODE_06A75F:
    PHA                           ;$06A75F |
    LDX.W #$0480                  ;$06A760 |
    JSL.L CODE_FL_059CC6          ;$06A763 |
    STA.W Obj_XSpeed,Y            ;$06A767 |
    TXA                           ;$06A76A |
    STA.W Obj_YSpeed,Y            ;$06A76B |
    LDA.W #$0028                  ;$06A76E |
    STA.W Obj_YAcceleration,Y     ;$06A771 |
    PLA                           ;$06A774 |
    LDX.W #$0014                  ;$06A775 |
    JSL.L CODE_FL_059CC6          ;$06A778 |
    LDX.W Obj_VAR2,Y              ;$06A77C |
    CLC                           ;$06A77F |
    ADC.W Obj_XPositionMirror,X   ;$06A780 |
    STA.W Obj_XPosition,Y         ;$06A783 |
    LDA.B $06                     ;$06A786 |
    CLC                           ;$06A788 |
    ADC.W Obj_YPositionMirror,X   ;$06A789 |
    STA.W Obj_YPosition,Y         ;$06A78C |
    LDA.W Obj_VAR0,Y              ;$06A78F |
    LSR A                         ;$06A792 |
    BCC CODE_06A798               ;$06A793 |
    JMP.W CODE_JP_06AAAC          ;$06A795 |

CODE_06A798:
    LDA.W #$279A                  ;$06A798 |
    JSL.L CODE_FL_058738          ;$06A79B |
    LDY.B $39                     ;$06A79F |
    JSL.L CODE_FL_059483          ;$06A7A1 |
    JSL.L CODE_FL_00A817          ;$06A7A5 |
    JSL.L CODE_FL_00A7B4          ;$06A7A9 |
    JSL.L CODE_FL_06AF85          ;$06A7AD |
    BCC CODE_06A7B6               ;$06A7B1 |
    JMP.W CODE_JP_06AAAC          ;$06A7B3 |

CODE_06A7B6:
    LDX.W #$0004                  ;$06A7B6 |
    LDY.W #$0004                  ;$06A7B9 |
    LDA.W #$000B                  ;$06A7BC |
    JSL.L CODE_FL_D018A9          ;$06A7BF |
    STA.B IdentifySNES            ;$06A7C3 |
    JSL.L CODE_FL_00A899          ;$06A7C5 |
    BCS CODE_06A7E0               ;$06A7C9 |
    JSL.L CODE_FL_06B171          ;$06A7CB |
    BEQ CODE_06A7D4               ;$06A7CF |
    JMP.W CODE_JP_06A9C1          ;$06A7D1 |

CODE_06A7D4:
    TYX                           ;$06A7D4 |
    DEC.W Obj_VAR5,X              ;$06A7D5 |
    BNE CODE_06A7DD               ;$06A7D8 |
    JMP.W CODE_JP_06AA15          ;$06A7DA |

CODE_06A7DD:
    JMP.W CODE_JP_06A564          ;$06A7DD |

CODE_06A7E0:
    LDA.B IdentifySNES            ;$06A7E0 |
    AND.W #$0003                  ;$06A7E2 |
    BEQ CODE_06A805               ;$06A7E5 |
    LDA.W Obj_YSpeed,Y            ;$06A7E7 |
    BEQ UNREACH_06A802            ;$06A7EA |
    BPL CODE_06A7F2               ;$06A7EC |
    EOR.W #$FFFF                  ;$06A7EE |
    INC A                         ;$06A7F1 |

CODE_06A7F2:
    CMP.W #$0080                  ;$06A7F2 |
    BCC CODE_06A7FA               ;$06A7F5 |
    JMP.W CODE_JP_06AAAC          ;$06A7F7 |

CODE_06A7FA:
    LDA.W #$001E                  ;$06A7FA |
    STA.W Obj_VAR5,Y              ;$06A7FD |
    BRA CODE_06A816               ;$06A800 |

UNREACH_06A802:
    db $4C,$CB,$A7                ;$06A802 |

CODE_06A805:
    LDA.W Obj_XSpeed,Y            ;$06A805 |
    BPL CODE_06A80E               ;$06A808 |
    EOR.W #$FFFF                  ;$06A80A |
    INC A                         ;$06A80D |

CODE_06A80E:
    CMP.W #$0080                  ;$06A80E |
    BCC CODE_06A816               ;$06A811 |
    JMP.W CODE_JP_06AAAC          ;$06A813 |

CODE_06A816:
    LDY.W #$0006                  ;$06A816 |
    LDA.W #$A437                  ;$06A819 |
    LDX.B $39                     ;$06A81C |
    JSL.L CODE_FL_008F64          ;$06A81E |
    LDY.B $39                     ;$06A822 |
    LDA.W #$000A                  ;$06A824 |
    STA.W Obj_VAR6,Y              ;$06A827 |
    JMP.W CODE_JP_06A564          ;$06A82A |
    LDA.W #$A854                  ;$06A82D |
    STA.W Obj_TickCallbackAddr,Y  ;$06A830 |
    LDA.W #$0020                  ;$06A833 |
    STA.W Obj_VAR5,Y              ;$06A836 |
    LDX.W Obj_VAR2,Y              ;$06A839 |
    LDA.W $36FA,X                 ;$06A83C |
    STA.W Obj_VAR1,Y              ;$06A83F |
    JSR.W CODE_FN_06AE45          ;$06A842 |
    LDA.W #$0600                  ;$06A845 |
    JSR.W CODE_FN_06AF04          ;$06A848 |
    LDA.W #$0012                  ;$06A84B |
    LDX.W #$0012                  ;$06A84E |
    JSR.W CODE_FN_06AE6E          ;$06A851 |
    LDA.W Obj_VAR0,Y              ;$06A854 |
    LSR A                         ;$06A857 |
    BCC CODE_06A85D               ;$06A858 |
    JMP.W CODE_JP_06AAAC          ;$06A85A |

CODE_06A85D:
    LDA.W #$279A                  ;$06A85D |
    JSL.L CODE_FL_058738          ;$06A860 |
    LDY.B $39                     ;$06A864 |
    JSL.L CODE_FL_059483          ;$06A866 |
    JSL.L CODE_FL_00A7B4          ;$06A86A |
    LDX.W #$0004                  ;$06A86E |
    LDY.W #$0004                  ;$06A871 |
    LDA.W #$000B                  ;$06A874 |
    JSL.L CODE_FL_D018A9          ;$06A877 |
    JSL.L CODE_FL_00A899          ;$06A87B |
    BCC CODE_06A884               ;$06A87F |
    db $4C,$AC,$AA                ;$06A881 |

CODE_06A884:
    JSL.L CODE_FL_06B171          ;$06A884 |
    BEQ CODE_06A88D               ;$06A888 |
    db $4C,$C1,$A9                ;$06A88A |

CODE_06A88D:
    TYX                           ;$06A88D |
    DEC.W Obj_VAR5,X              ;$06A88E |
    BNE CODE_06A896               ;$06A891 |
    JMP.W CODE_JP_06AA40          ;$06A893 |

CODE_06A896:
    JMP.W CODE_JP_06A564          ;$06A896 |
    LDA.W #$A8BC                  ;$06A899 |
    STA.W Obj_TickCallbackAddr,Y  ;$06A89C |
    LDA.W #$0030                  ;$06A89F |
    STA.W Obj_VAR5,Y              ;$06A8A2 |
    LDY.B $39                     ;$06A8A5 |
    LDX.W Obj_VAR2,Y              ;$06A8A7 |
    LDA.W $7519,X                 ;$06A8AA |
    STA.W Obj_VAR2,Y              ;$06A8AD |
    LDA.W #$0000                  ;$06A8B0 |
    STA.W Obj_XPosition,Y         ;$06A8B3 |
    LDA.W #$FFF0                  ;$06A8B6 |
    STA.W Obj_YPosition,Y         ;$06A8B9 |
    LDX.W Obj_VAR2,Y              ;$06A8BC |
    LDA.W $77A6,X                 ;$06A8BF |
    AND.W #$FF00                  ;$06A8C2 |
    BNE UNREACH_06A8E5            ;$06A8C5 |
    JSL.L CODE_FL_00A87B          ;$06A8C7 |
    TYX                           ;$06A8CB |
    DEC.W Obj_VAR5,X              ;$06A8CC |
    BNE CODE_06A8D4               ;$06A8CF |
    JMP.W CODE_JP_06AA60          ;$06A8D1 |

CODE_06A8D4:
    LDX.W $76F1,Y                 ;$06A8D4 |
    LDA.W AbilityTable,X          ;$06A8D7 |
    CMP.W #$000B                  ;$06A8DA |
    BEQ CODE_06A8E4               ;$06A8DD |
    db $BB,$5C,$42,$91,$00        ;$06A8DF |

CODE_06A8E4:
    RTL                           ;$06A8E4 |

UNREACH_06A8E5:
    db $A0,$06,$00,$A9,$37,$A4,$A6,$39;$06A8E5 |
    db $22,$64,$8F,$00,$A4,$39,$A9,$0A;$06A8ED |
    db $00,$99,$32,$70,$20,$45,$AE,$4C;$06A8F5 |
    db $D4,$A8                    ;$06A8FD |
    LDA.W #$0028                  ;$06A8FF |
    STA.W Obj_VAR5,Y              ;$06A902 |
    LDA.W #$A91B                  ;$06A905 |
    STA.W Obj_TickCallbackAddr,Y  ;$06A908 |
    TYX                           ;$06A90B |
    STZ.W Obj_XSpeed,X            ;$06A90C |
    STZ.W Obj_YSpeed,X            ;$06A90F |
    STZ.W Obj_XAcceleration,X     ;$06A912 |
    LDA.W #$0028                  ;$06A915 |
    STA.W Obj_YAcceleration,X     ;$06A918 |
    LDA.W Obj_VAR0,Y              ;$06A91B |
    LSR A                         ;$06A91E |
    BCC CODE_06A924               ;$06A91F |
    JMP.W CODE_JP_06AAAC          ;$06A921 |

CODE_06A924:
    LDA.W #$279A                  ;$06A924 |
    JSL.L CODE_FL_058738          ;$06A927 |
    LDY.B $39                     ;$06A92B |
    JSL.L CODE_FL_059483          ;$06A92D |
    JSL.L CODE_FL_00A817          ;$06A931 |
    JSL.L CODE_FL_00A7B4          ;$06A935 |
    LDX.W #$0004                  ;$06A939 |
    LDY.W #$0004                  ;$06A93C |
    LDA.W #$000A                  ;$06A93F |
    JSL.L CODE_FL_D018A9          ;$06A942 |
    JSL.L CODE_FL_00A899          ;$06A946 |
    BCC CODE_06A969               ;$06A94A |
    LDA.W Obj_YSpeed,Y            ;$06A94C |
    BEQ CODE_06A969               ;$06A94F |
    BPL CODE_06A957               ;$06A951 |
    db $49,$FF,$FF,$1A            ;$06A953 |

CODE_06A957:
    CMP.W #$0080                  ;$06A957 |
    BCC CODE_06A95F               ;$06A95A |
    JMP.W CODE_JP_06AAAC          ;$06A95C |

CODE_06A95F:
    TYX                           ;$06A95F |
    STZ.W Obj_XSpeed,X            ;$06A960 |
    STZ.W Obj_YSpeed,X            ;$06A963 |
    STZ.W Obj_XAcceleration,X     ;$06A966 |

CODE_06A969:
    JSL.L CODE_FL_06B171          ;$06A969 |
    BEQ CODE_06A972               ;$06A96D |
    db $4C,$C1,$A9                ;$06A96F |

CODE_06A972:
    TYX                           ;$06A972 |
    DEC.W Obj_VAR5,X              ;$06A973 |
    BNE CODE_06A97B               ;$06A976 |
    JMP.W CODE_JP_06AA40          ;$06A978 |

CODE_06A97B:
    JMP.W CODE_JP_06A564          ;$06A97B |
    LDA.W Obj_VAR0,Y              ;$06A97E |
    LSR A                         ;$06A981 |
    BCC CODE_06A987               ;$06A982 |
    JMP.W CODE_JP_06A9F5          ;$06A984 |

CODE_06A987:
    LDA.W #$279A                  ;$06A987 |
    JSL.L CODE_FL_058738          ;$06A98A |
    LDY.B $39                     ;$06A98E |
    JSL.L CODE_FL_059483          ;$06A990 |
    JSL.L CODE_FL_00A817          ;$06A994 |
    JSL.L CODE_FL_00A7B4          ;$06A998 |
    LDX.W #$0004                  ;$06A99C |
    LDY.W #$0004                  ;$06A99F |
    LDA.W #$000B                  ;$06A9A2 |
    JSL.L CODE_FL_D018A9          ;$06A9A5 |
    JSL.L CODE_FL_00A899          ;$06A9A9 |
    BCS CODE_JP_06A9F5            ;$06A9AD |
    JSL.L CODE_FL_06B171          ;$06A9AF |
    BNE CODE_06A9B8               ;$06A9B3 |
    db $4C,$F5,$A9                ;$06A9B5 |

CODE_06A9B8:
    TYX                           ;$06A9B8 |
    DEC.W Obj_VAR5,X              ;$06A9B9 |
    BEQ CODE_JP_06A9F5            ;$06A9BC |
    JMP.W CODE_JP_06A564          ;$06A9BE |

CODE_JP_06A9C1:
    LDA.W #$001E                  ;$06A9C1 |
    STA.W Obj_VAR5,Y              ;$06A9C4 |
    LDA.W #$000E                  ;$06A9C7 |
    STA.W Obj_VAR6,Y              ;$06A9CA |
    LDY.W #$0006                  ;$06A9CD |
    LDA.W #$A437                  ;$06A9D0 |
    LDX.B $39                     ;$06A9D3 |
    JSL.L CODE_FL_008F64          ;$06A9D5 |
    LDY.B $39                     ;$06A9D9 |
    LDA.W Obj_XSpeed,Y            ;$06A9DB |
    JSR.W CODE_FN_06AE95          ;$06A9DE |
    STA.W Obj_XSpeed,Y            ;$06A9E1 |
    LDA.W Obj_YSpeed,Y            ;$06A9E4 |
    JSR.W CODE_FN_06AE95          ;$06A9E7 |
    STA.W Obj_YSpeed,Y            ;$06A9EA |
    TYX                           ;$06A9ED |
    STZ.W Obj_XAcceleration,X     ;$06A9EE |
    STZ.W Obj_YAcceleration,X     ;$06A9F1 |
    RTL                           ;$06A9F4 |

CODE_JP_06A9F5:
    LDA.W #$AFC9                  ;$06A9F5 |
    STA.W Obj_TickCallbackAddr,Y  ;$06A9F8 |
    LDA.W #$006D                  ;$06A9FB |
    STA.W ObjVar1_Temp            ;$06A9FE |
    STZ.W ObjVar3_Temp            ;$06AA01 |
    STZ.W ObjVar4_Temp            ;$06AA04 |
    LDA.W #$0001                  ;$06AA07 |
    LDX.W #$0000                  ;$06AA0A |
    LDY.W #$0000                  ;$06AA0D |
    JSL.L CODE_FL_D0243D          ;$06AA10 |
    RTL                           ;$06AA14 |

CODE_JP_06AA15:
    LDX.W Obj_VAR2,Y              ;$06AA15 |
    STZ.W $7509,X                 ;$06AA18 |
    LDA.W $7B57                   ;$06AA1B |
    BNE CODE_JP_06AA40            ;$06AA1E |
    LDA.W #$AFC9                  ;$06AA20 |
    STA.W Obj_TickCallbackAddr,Y  ;$06AA23 |
    LDA.W #$006D                  ;$06AA26 |
    STA.W ObjVar1_Temp            ;$06AA29 |
    STZ.W ObjVar3_Temp            ;$06AA2C |
    STZ.W ObjVar4_Temp            ;$06AA2F |
    LDA.W #$0000                  ;$06AA32 |
    LDX.W #$0000                  ;$06AA35 |
    LDY.W #$0000                  ;$06AA38 |
    JSL.L CODE_FL_D0243D          ;$06AA3B |
    RTL                           ;$06AA3F |

CODE_JP_06AA40:
    LDA.W #$AFC9                  ;$06AA40 |
    STA.W Obj_TickCallbackAddr,Y  ;$06AA43 |
    LDA.W #$006D                  ;$06AA46 |
    STA.W ObjVar1_Temp            ;$06AA49 |
    STZ.W ObjVar3_Temp            ;$06AA4C |
    STZ.W ObjVar4_Temp            ;$06AA4F |
    LDA.W #$0001                  ;$06AA52 |
    LDX.W #$0000                  ;$06AA55 |
    LDY.W #$0000                  ;$06AA58 |
    JSL.L CODE_FL_D0243D          ;$06AA5B |
    RTL                           ;$06AA5F |

CODE_JP_06AA60:
    LDX.W Obj_VAR2,Y              ;$06AA60 |
    STZ.W $7509,X                 ;$06AA63 |
    LDA.W #$AFC9                  ;$06AA66 |
    STA.W Obj_TickCallbackAddr,Y  ;$06AA69 |
    LDA.W #$006D                  ;$06AA6C |
    STA.W ObjVar1_Temp            ;$06AA6F |
    STZ.W ObjVar3_Temp            ;$06AA72 |
    STZ.W ObjVar4_Temp            ;$06AA75 |
    LDA.W #$0001                  ;$06AA78 |
    LDX.W #$0000                  ;$06AA7B |
    LDY.W #$0000                  ;$06AA7E |
    JSL.L CODE_FL_D0243D          ;$06AA81 |
    RTL                           ;$06AA85 |

CODE_JP_06AA86:
    LDX.W Obj_VAR2,Y              ;$06AA86 |
    STZ.W $7509,X                 ;$06AA89 |
    LDA.W #$AFC9                  ;$06AA8C |
    STA.W Obj_TickCallbackAddr,Y  ;$06AA8F |
    LDA.W #$006D                  ;$06AA92 |
    STA.W ObjVar1_Temp            ;$06AA95 |
    STZ.W ObjVar3_Temp            ;$06AA98 |
    STZ.W ObjVar4_Temp            ;$06AA9B |
    LDA.W #$0002                  ;$06AA9E |
    LDX.W #$0000                  ;$06AAA1 |
    LDY.W #$0000                  ;$06AAA4 |
    JSL.L CODE_FL_D0243D          ;$06AAA7 |
    RTL                           ;$06AAAB |

CODE_JP_06AAAC:
    LDA.W #$AAB3                  ;$06AAAC |
    STA.W Obj_TickCallbackAddr,Y  ;$06AAAF |
    RTL                           ;$06AAB2 |
    LDA.W #$AFC9                  ;$06AAB3 |
    STA.W Obj_TickCallbackAddr,Y  ;$06AAB6 |
    LDA.W #$006D                  ;$06AAB9 |
    STA.W ObjVar1_Temp            ;$06AABC |
    STZ.W ObjVar3_Temp            ;$06AABF |
    STZ.W ObjVar4_Temp            ;$06AAC2 |
    LDA.W #$0001                  ;$06AAC5 |
    LDX.W #$0000                  ;$06AAC8 |
    LDY.W #$0000                  ;$06AACB |
    JSL.L CODE_FL_D0243D          ;$06AACE |
    RTL                           ;$06AAD2 |
    db $C0,$3F,$AB,$06,$10,$3C,$AC,$15;$06AAD3 |
    db $2B,$B5,$16,$A0,$A7,$33,$A0,$00;$06AADB |
    db $C0,$46,$AB,$06,$03,$62,$AB,$06;$06AAE3 |
    db $80,$00,$10,$A0,$00,$FE,$35,$80;$06AAEB |
    db $01,$02,$08,$A4,$00,$00,$35,$82;$06AAF3 |
    db $01,$02,$0A,$80,$00,$F0,$35,$80;$06AAFB |
    db $01,$02,$04,$00,$C0,$3F,$AB,$06;$06AB03 |
    db $10,$65,$AC,$14,$94,$D8,$C5,$15;$06AB0B |
    db $02,$B5,$16,$A0,$A7,$33,$A0,$00;$06AB13 |
    db $C0,$46,$AB,$06,$03,$7D,$AB,$06;$06AB1B |
    db $80,$00,$10,$A0,$00,$FE,$35,$9E;$06AB23 |
    db $00,$02,$08,$A4,$00,$00,$35,$A0;$06AB2B |
    db $00,$02,$0A,$80,$00,$F0,$35,$9E;$06AB33 |
    db $00,$02,$04,$00            ;$06AB3B |
    LDX.W Obj_VAR2,Y              ;$06AB3F |
    LDA.W $36EA,X                 ;$06AB42 |
    RTL                           ;$06AB45 |
    LDX.W $76D1,Y                 ;$06AB46 |
    LDA.L DATA8_06AB5E,X          ;$06AB49 |
    STA.W Obj_VAR1,Y              ;$06AB4D |
    TYX                           ;$06AB50 |
    STZ.W Obj_XPosition,X         ;$06AB51 |
    STZ.W Obj_XPositionFraction,X ;$06AB54 |
    STZ.W Obj_YPosition,X         ;$06AB57 |
    STZ.W Obj_YPositionFraction,X ;$06AB5A |
    RTL                           ;$06AB5D |

DATA8_06AB5E:
    db $00,$40,$00,$C0            ;$06AB5E |

CODE_JP_06AB62:
    LDA.W #$27BE                  ;$06AB62 |
    JSL.L CODE_FL_058738          ;$06AB65 |
    LDY.B $39                     ;$06AB69 |
    JSL.L CODE_FL_059483          ;$06AB6B |
    JSL.L CODE_FL_06AF6E          ;$06AB6F |
    LDA.W $76D1,Y                 ;$06AB73 |
    BNE CODE_06AB7C               ;$06AB76 |
    JSL.L CODE_FL_06AB98          ;$06AB78 |

CODE_06AB7C:
    RTL                           ;$06AB7C |

CODE_JP_06AB7D:
    LDA.W #$27BE                  ;$06AB7D |
    JSL.L CODE_FL_058738          ;$06AB80 |
    LDY.B $39                     ;$06AB84 |
    JSL.L CODE_FL_059483          ;$06AB86 |
    JSL.L CODE_FL_06AF6E          ;$06AB8A |
    LDA.W $76D1,Y                 ;$06AB8E |
    BNE CODE_06AB97               ;$06AB91 |
    JSL.L CODE_FL_06ABBF          ;$06AB93 |

CODE_06AB97:
    RTL                           ;$06AB97 |

CODE_FL_06AB98:
    LDY.B $39                     ;$06AB98 |
    LDA.W Obj_Pose,Y              ;$06AB9A |
    CMP.W #$FFFF                  ;$06AB9D |
    BEQ CODE_06ABBE               ;$06ABA0 |
    JSL.L CODE_FL_059A63          ;$06ABA2 |
    LDY.B $39                     ;$06ABA6 |
    LDA.W Obj_Pose,Y              ;$06ABA8 |
    ASL A                         ;$06ABAB |
    ASL A                         ;$06ABAC |
    TAY                           ;$06ABAD |
    LDA.B [$8A],Y                 ;$06ABAE |
    CMP.W #$FFFF                  ;$06ABB0 |
    BEQ CODE_06ABBE               ;$06ABB3 |
    LSR A                         ;$06ABB5 |
    AND.W #$3FFE                  ;$06ABB6 |
    TAY                           ;$06ABB9 |
    JSL.L CODE_FL_059ADC          ;$06ABBA |

CODE_06ABBE:
    RTL                           ;$06ABBE |

CODE_FL_06ABBF:
    LDY.B $39                     ;$06ABBF |
    LDA.W Obj_Pose,Y              ;$06ABC1 |
    CMP.W #$FFFF                  ;$06ABC4 |
    BEQ CODE_06ABCD               ;$06ABC7 |
    JSL.L CODE_FL_059AFB          ;$06ABC9 |

CODE_06ABCD:
    RTL                           ;$06ABCD |
    LDA.W Kirby_Ability           ;$06ABCE |
    CMP.W #$000F                  ;$06ABD1 |
    BNE CODE_06AC0D               ;$06ABD4 |
    db $A2,$06,$00,$BD,$3C,$62,$30,$0D;$06ABD6 |
    db $BD,$36,$64,$C9,$80,$01,$F0,$0E;$06ABDE |
    db $C9,$82,$01,$F0,$09,$E8,$E8,$E0;$06ABE6 |
    db $0E,$00,$90,$E7,$80,$19,$48,$22;$06ABEE |
    db $63,$9A,$05,$68,$0A,$0A,$A8,$B7;$06ABF6 |
    db $8A,$C9,$FF,$FF,$F0,$09,$4A,$29;$06ABFE |
    db $FE,$3F,$A8,$22,$DC,$9A,$05;$06AC06 |

CODE_06AC0D:
    LDA.W Helper_Ability          ;$06AC0D |
    CMP.W #$000F                  ;$06AC10 |
    BNE CODE_06AC37               ;$06AC13 |
    db $A2,$0E,$00,$BD,$3C,$62,$30,$0D;$06AC15 |
    db $BD,$36,$64,$C9,$9E,$00,$F0,$0E;$06AC1D |
    db $C9,$A0,$00,$F0,$09,$E8,$E8,$E0;$06AC25 |
    db $16,$00,$90,$E7,$80,$04,$22,$FB;$06AC2D |
    db $9A,$05                    ;$06AC35 |

CODE_06AC37:
    JSL.L CODE_FL_069F3A          ;$06AC37 |
    RTL                           ;$06AC3B |
    db $15,$2B,$B5,$33,$A0,$00,$C0,$DB;$06AC3C |
    db $AC,$06,$03,$EC,$AC,$06,$C0,$92;$06AC44 |
    db $AC,$06,$35,$80,$01,$02,$08,$25;$06AC4C |
    db $02,$04,$35,$82,$01,$02,$0A,$C0;$06AC54 |
    db $C7,$AC,$06,$35,$80,$01,$02,$04;$06AC5C |
    db $00,$15,$02,$B5,$33,$A0,$00,$14;$06AC64 |
    db $94,$D8,$C5,$C0,$DB,$AC,$06,$03;$06AC6C |
    db $0B,$AD,$06,$C0,$92,$AC,$06,$35;$06AC74 |
    db $9E,$00,$02,$08,$25,$02,$04,$35;$06AC7C |
    db $A0,$00,$02,$0A,$C0,$C7,$AC,$06;$06AC84 |
    db $35,$9E,$00,$02,$04,$00    ;$06AC8C |
    LDX.W Obj_VAR2,Y              ;$06AC92 |
    LDA.W Obj_XPositionMirror,Y   ;$06AC95 |
    XBA                           ;$06AC98 |
    STA.B IdentifySNES            ;$06AC99 |
    CLC                           ;$06AC9B |
    ADC.W $76BF,X                 ;$06AC9C |
    STA.B DSP_SRCN                ;$06AC9F |
    LDA.W Obj_YPositionMirror,Y   ;$06ACA1 |
    XBA                           ;$06ACA4 |
    STA.B DSP_P                   ;$06ACA5 |
    CLC                           ;$06ACA7 |
    ADC.W $76C3,X                 ;$06ACA8 |
    STA.B $06                     ;$06ACAB |
    JSL.L CODE_FL_059BC8          ;$06ACAD |
    LDX.W $76D1,Y                 ;$06ACB1 |
    BNE CODE_06ACBA               ;$06ACB4 |
    CLC                           ;$06ACB6 |
    ADC.W #$8000                  ;$06ACB7 |

CODE_06ACBA:
    STA.W Obj_VAR1,Y              ;$06ACBA |
    LDA.W #$1000                  ;$06ACBD |
    LDX.W #$FE00                  ;$06ACC0 |
    JSR.W CODE_FN_06AF37          ;$06ACC3 |
    RTL                           ;$06ACC6 |
    LDA.W Obj_VAR1,Y              ;$06ACC7 |
    CLC                           ;$06ACCA |
    ADC.W #$8000                  ;$06ACCB |
    STA.W Obj_VAR1,Y              ;$06ACCE |
    LDA.W #$1000                  ;$06ACD1 |
    LDX.W #$0000                  ;$06ACD4 |
    JSR.W CODE_FN_06AF37          ;$06ACD7 |
    RTL                           ;$06ACDA |
    TYX                           ;$06ACDB |
    STZ.W Obj_XPosition,X         ;$06ACDC |
    STZ.W Obj_YPosition,X         ;$06ACDF |
    LDA.W #$8000                  ;$06ACE2 |
    STA.W Obj_XPositionFraction,X ;$06ACE5 |
    STA.W Obj_YPositionFraction,X ;$06ACE8 |
    RTL                           ;$06ACEB |
    JSR.W CODE_FN_06AF4A          ;$06ACEC |
    LDX.W Obj_XAcceleration,Y     ;$06ACEF |
    LDA.W Obj_VAR1,Y              ;$06ACF2 |
    JSL.L CODE_FL_059CC6          ;$06ACF5 |
    STA.W Obj_XSpeed,Y            ;$06ACF9 |
    TXA                           ;$06ACFC |
    STA.W Obj_YSpeed,Y            ;$06ACFD |
    JSL.L CODE_FL_00A7B4          ;$06AD00 |
    JSL.L CODE_FL_00A87B          ;$06AD04 |
    JMP.W CODE_JP_06AB62          ;$06AD08 |
    JSR.W CODE_FN_06AF4A          ;$06AD0B |
    LDX.W Obj_XAcceleration,Y     ;$06AD0E |
    LDA.W Obj_VAR1,Y              ;$06AD11 |
    JSL.L CODE_FL_059CC6          ;$06AD14 |
    STA.W Obj_XSpeed,Y            ;$06AD18 |
    TXA                           ;$06AD1B |
    STA.W Obj_YSpeed,Y            ;$06AD1C |
    JSL.L CODE_FL_00A7B4          ;$06AD1F |
    JSL.L CODE_FL_00A87B          ;$06AD23 |
    JMP.W CODE_JP_06AB7D          ;$06AD27 |
    db $14,$EA,$9A,$C5,$03,$7C,$AD,$06;$06AD2A |
    db $16,$EC,$A6,$33,$78,$00,$C0,$55;$06AD32 |
    db $AD,$06,$11,$4A,$AD,$44,$06,$44;$06AD3A |
    db $08,$44,$07,$44,$09,$0E,$3F,$AD;$06AD42 |
    db $44,$06,$44,$09,$44,$07,$44,$08;$06AD4A |
    db $0E,$4A,$AD                ;$06AD52 |
    LDA.W #$0002                  ;$06AD55 |
    STA.W Obj_VAR2,Y              ;$06AD58 |
    TAX                           ;$06AD5B |
    LDA.W Obj_YPosition,Y         ;$06AD5C |
    SEC                           ;$06AD5F |
    SBC.W Obj_YPositionMirror,X   ;$06AD60 |
    STA.W Obj_YPosition,Y         ;$06AD63 |
    STZ.B IdentifySNES            ;$06AD66 |
    LDA.W Obj_XPosition,Y         ;$06AD68 |
    SEC                           ;$06AD6B |
    SBC.W Obj_XPositionMirror,X   ;$06AD6C |
    STA.W Obj_XPosition,Y         ;$06AD6F |
    STA.W Obj_VAR4,Y              ;$06AD72 |
    BPL CODE_06AD79               ;$06AD75 |
    INC.B IdentifySNES            ;$06AD77 |

CODE_06AD79:
    LDA.B IdentifySNES            ;$06AD79 |
    RTL                           ;$06AD7B |
    LDX.W Obj_VAR2,Y              ;$06AD7C |
    LDA.W $747D,X                 ;$06AD7F |
    CMP.W #$0004                  ;$06AD82 |
    BCC CODE_06AD95               ;$06AD85 |
    JSR.W CODE_FN_06ADA2          ;$06AD87 |
    BCS CODE_06AD95               ;$06AD8A |
    JSL.L CODE_FL_00A7B4          ;$06AD8C |
    JSL.L CODE_FL_00A87B          ;$06AD90 |
    RTL                           ;$06AD94 |

CODE_06AD95:
    LDA.W #$0000                  ;$06AD95 |
    JSL.L CODE_FL_05972C          ;$06AD98 |
    LDX.B $39                     ;$06AD9C |
    JML.L DestroyObject_L         ;$06AD9E |

CODE_FN_06ADA2:
    LDA.W Obj_YPosition,Y         ;$06ADA2 |
    BPL CODE_06ADAA               ;$06ADA5 |
    INC A                         ;$06ADA7 |
    BRA CODE_06ADAB               ;$06ADA8 |

CODE_06ADAA:
    DEC A                         ;$06ADAA |

CODE_06ADAB:
    STA.W Obj_YPosition,Y         ;$06ADAB |
    LDA.W #$000C                  ;$06ADAE |
    LDX.W Obj_XSpeed,Y            ;$06ADB1 |
    BPL CODE_06ADB9               ;$06ADB4 |
    LDA.W #$FFF4                  ;$06ADB6 |

CODE_06ADB9:
    CLC                           ;$06ADB9 |
    ADC.W Obj_XPosition,Y         ;$06ADBA |
    BMI CODE_06ADCC               ;$06ADBD |
    LDA.W Obj_VAR4,Y              ;$06ADBF |
    SEC                           ;$06ADC2 |
    BMI CODE_06ADE1               ;$06ADC3 |
    TXA                           ;$06ADC5 |
    SEC                           ;$06ADC6 |
    SBC.W #$002A                  ;$06ADC7 |
    BRA CODE_06ADD7               ;$06ADCA |

CODE_06ADCC:
    LDA.W Obj_VAR4,Y              ;$06ADCC |
    SEC                           ;$06ADCF |
    BPL CODE_06ADE1               ;$06ADD0 |
    TXA                           ;$06ADD2 |
    CLC                           ;$06ADD3 |
    ADC.W #$002A                  ;$06ADD4 |

CODE_06ADD7:
    STA.W Obj_XSpeed,Y            ;$06ADD7 |
    LDA.W Obj_XPosition,Y         ;$06ADDA |
    STA.W Obj_VAR4,Y              ;$06ADDD |
    CLC                           ;$06ADE0 |

CODE_06ADE1:
    RTS                           ;$06ADE1 |

CODE_FL_06ADE2:
    LDA.W $76D1,Y                 ;$06ADE2 |
    BRA CODE_06ADEA               ;$06ADE5 |
    LDA.W $76E1,Y                 ;$06ADE7 |

CODE_06ADEA:
    LSR A                         ;$06ADEA |
    STA.W Obj_ScriptWorkRegister,Y;$06ADEB |
    RTL                           ;$06ADEE |
    LDY.B $39                     ;$06ADEF |
    LDA.W #$0000                  ;$06ADF1 |
    LDX.W Obj_VAR1,Y              ;$06ADF4 |
    CPX.W #$8000                  ;$06ADF7 |
    BCC CODE_06ADFD               ;$06ADFA |
    INC A                         ;$06ADFC |

CODE_06ADFD:
    STA.W Obj_ScriptWorkRegister,Y;$06ADFD |
    RTL                           ;$06AE00 |

CODE_FN_06AE01:
    JSL.L CODE_FL_059CC6          ;$06AE01 |
    AND.W #$FF00                  ;$06AE05 |
    BPL CODE_06AE0D               ;$06AE08 |
    ORA.W #$00FF                  ;$06AE0A |

CODE_06AE0D:
    XBA                           ;$06AE0D |
    CLC                           ;$06AE0E |
    ADC.W Obj_XPosition,Y         ;$06AE0F |
    STA.W Obj_XPosition,Y         ;$06AE12 |
    TXA                           ;$06AE15 |
    AND.W #$FF00                  ;$06AE16 |
    BPL CODE_06AE1E               ;$06AE19 |
    db $09,$FF,$00                ;$06AE1B |

CODE_06AE1E:
    XBA                           ;$06AE1E |
    CLC                           ;$06AE1F |
    ADC.W Obj_YPosition,Y         ;$06AE20 |
    STA.W Obj_YPosition,Y         ;$06AE23 |
    RTS                           ;$06AE26 |

CODE_FN_06AE27:
    LDX.W Obj_VAR2,Y              ;$06AE27 |
    LDA.W Obj_XPosition,Y         ;$06AE2A |
    SEC                           ;$06AE2D |
    SBC.W Obj_XPosition,X         ;$06AE2E |
    STA.W Obj_XPosition,Y         ;$06AE31 |
    LDA.W Obj_YPosition,Y         ;$06AE34 |
    SEC                           ;$06AE37 |
    SBC.W Obj_YPosition,X         ;$06AE38 |
    STA.W Obj_YPosition,Y         ;$06AE3B |
    LDA.W $36FA,X                 ;$06AE3E |
    STA.W Obj_VAR1,Y              ;$06AE41 |
    RTS                           ;$06AE44 |

CODE_FN_06AE45:
    LDX.W Obj_VAR2,Y              ;$06AE45 |
    LDA.W Obj_XPositionMirror,X   ;$06AE48 |
    CLC                           ;$06AE4B |
    ADC.W Obj_XPosition,Y         ;$06AE4C |
    STA.W Obj_XPosition,Y         ;$06AE4F |
    LDA.W Obj_YPositionMirror,X   ;$06AE52 |
    CLC                           ;$06AE55 |
    ADC.W Obj_YPosition,Y         ;$06AE56 |
    STA.W Obj_YPosition,Y         ;$06AE59 |
    RTS                           ;$06AE5C |

CODE_FN_06AE5D:
    LDX.W Obj_VAR1,Y              ;$06AE5D |
    BPL CODE_06AE66               ;$06AE60 |
    EOR.W #$FFFF                  ;$06AE62 |
    INC A                         ;$06AE65 |

CODE_06AE66:
    CLC                           ;$06AE66 |
    ADC.W Obj_XPosition,Y         ;$06AE67 |
    STA.W Obj_XPosition,Y         ;$06AE6A |
    RTS                           ;$06AE6D |

CODE_FN_06AE6E:
    PHX                           ;$06AE6E |
    LDX.W Obj_VAR1,Y              ;$06AE6F |
    BPL CODE_06AE78               ;$06AE72 |
    EOR.W #$FFFF                  ;$06AE74 |
    INC A                         ;$06AE77 |

CODE_06AE78:
    CLC                           ;$06AE78 |
    ADC.W Obj_XPosition,Y         ;$06AE79 |
    STA.W Obj_XPosition,Y         ;$06AE7C |
    PLA                           ;$06AE7F |
    CLC                           ;$06AE80 |
    ADC.W Obj_YPosition,Y         ;$06AE81 |
    STA.W Obj_YPosition,Y         ;$06AE84 |
    RTS                           ;$06AE87 |

CODE_FN_06AE88:
    LDX.W Obj_VAR1,Y              ;$06AE88 |
    BPL CODE_06AE91               ;$06AE8B |
    EOR.W #$FFFF                  ;$06AE8D |
    INC A                         ;$06AE90 |

CODE_06AE91:
    STA.W Obj_VAR1,Y              ;$06AE91 |
    RTS                           ;$06AE94 |

CODE_FN_06AE95:
    STZ.B IdentifySNES            ;$06AE95 |
    CMP.W #$0000                  ;$06AE97 |
    BPL CODE_06AEA2               ;$06AE9A |
    EOR.W #$FFFF                  ;$06AE9C |
    INC A                         ;$06AE9F |
    INC.B IdentifySNES            ;$06AEA0 |

CODE_06AEA2:
    LSR A                         ;$06AEA2 |
    LSR A                         ;$06AEA3 |
    LSR A                         ;$06AEA4 |
    LDX.B IdentifySNES            ;$06AEA5 |
    BEQ CODE_06AEAD               ;$06AEA7 |
    EOR.W #$FFFF                  ;$06AEA9 |
    INC A                         ;$06AEAC |

CODE_06AEAD:
    RTS                           ;$06AEAD |

CODE_FL_06AEAE:
    JSR.W CODE_FN_06AEB2          ;$06AEAE |
    RTL                           ;$06AEB1 |

CODE_FN_06AEB2:
    LDA.W Obj_XAcceleration,Y     ;$06AEB2 |
    CLC                           ;$06AEB5 |
    ADC.W Obj_XSpeed,Y            ;$06AEB6 |
    STA.W Obj_XSpeed,Y            ;$06AEB9 |
    LDA.W Obj_YAcceleration,Y     ;$06AEBC |
    CLC                           ;$06AEBF |
    ADC.W Obj_YSpeed,Y            ;$06AEC0 |
    STA.W Obj_YSpeed,Y            ;$06AEC3 |
    BRA CODE_FN_06AECC            ;$06AEC6 |

CODE_FL_06AEC8:
    JSR.W CODE_FN_06AECC          ;$06AEC8 |
    RTL                           ;$06AECB |

CODE_FN_06AECC:
    LDA.W Obj_XSpeed,Y            ;$06AECC |
    LDX.W Obj_VAR1,Y              ;$06AECF |
    BPL CODE_06AED8               ;$06AED2 |
    EOR.W #$FFFF                  ;$06AED4 |
    INC A                         ;$06AED7 |

CODE_06AED8:
    JSL.L CODE_FL_03AC43          ;$06AED8 |
    PHA                           ;$06AEDC |
    TXA                           ;$06AEDD |
    CLC                           ;$06AEDE |
    ADC.W Obj_XPositionFraction,Y ;$06AEDF |
    STA.W Obj_XPositionFraction,Y ;$06AEE2 |
    PLA                           ;$06AEE5 |
    ADC.W Obj_XPosition,Y         ;$06AEE6 |
    STA.W Obj_XPosition,Y         ;$06AEE9 |
    LDA.W Obj_YSpeed,Y            ;$06AEEC |
    JSL.L CODE_FL_03AC43          ;$06AEEF |
    PHA                           ;$06AEF3 |
    TXA                           ;$06AEF4 |
    CLC                           ;$06AEF5 |
    ADC.W Obj_YPositionFraction,Y ;$06AEF6 |
    STA.W Obj_YPositionFraction,Y ;$06AEF9 |
    PLA                           ;$06AEFC |
    ADC.W Obj_YPosition,Y         ;$06AEFD |
    STA.W Obj_YPosition,Y         ;$06AF00 |
    RTS                           ;$06AF03 |

CODE_FN_06AF04:
    LDX.W Obj_VAR1,Y              ;$06AF04 |
    BPL CODE_06AF0D               ;$06AF07 |
    EOR.W #$FFFF                  ;$06AF09 |
    INC A                         ;$06AF0C |

CODE_06AF0D:
    STA.W Obj_XSpeed,Y            ;$06AF0D |
    RTS                           ;$06AF10 |
    db $85,$00,$A4,$39,$B9,$D0,$6D,$10;$06AF11 |
    db $13,$A5,$00,$49,$FF,$FF,$1A,$99;$06AF19 |
    db $6E,$6B,$8A,$49,$FF,$FF,$1A,$99;$06AF21 |
    db $62,$6C,$80,$09,$A5,$00,$99,$6E;$06AF29 |
    db $6B,$8A,$99,$62,$6C,$60    ;$06AF31 |

CODE_FN_06AF37:
    STA.W Obj_XAcceleration,Y     ;$06AF37 |
    TXA                           ;$06AF3A |
    STA.W Obj_YAcceleration,Y     ;$06AF3B |
    RTS                           ;$06AF3E |

CODE_FN_06AF3F:
    LDA.W Obj_VAR6,Y              ;$06AF3F |
    CLC                           ;$06AF42 |
    ADC.W Obj_VAR1,Y              ;$06AF43 |
    STA.W Obj_VAR1,Y              ;$06AF46 |
    RTS                           ;$06AF49 |

CODE_FN_06AF4A:
    LDA.W Obj_YAcceleration,Y     ;$06AF4A |
    CLC                           ;$06AF4D |
    ADC.W Obj_XAcceleration,Y     ;$06AF4E |
    STA.W Obj_XAcceleration,Y     ;$06AF51 |
    RTS                           ;$06AF54 |

CODE_FN_06AF55:
    LDA.W Obj_XAcceleration,Y     ;$06AF55 |
    TAX                           ;$06AF58 |
    LDA.W Obj_VAR1,Y              ;$06AF59 |
    BPL CODE_06AF62               ;$06AF5C |
    EOR.W #$FFFF                  ;$06AF5E |
    INC A                         ;$06AF61 |

CODE_06AF62:
    JSL.L CODE_FL_059CC6          ;$06AF62 |
    STA.W Obj_XSpeed,Y            ;$06AF66 |
    TXA                           ;$06AF69 |
    STA.W Obj_YSpeed,Y            ;$06AF6A |
    RTS                           ;$06AF6D |

CODE_FL_06AF6E:
    LDX.W Obj_VAR2,Y              ;$06AF6E |
    LDA.W Obj_XPositionMirror,X   ;$06AF71 |
    CLC                           ;$06AF74 |
    ADC.W Obj_XPosition,Y         ;$06AF75 |
    STA.B IdentifySNES            ;$06AF78 |
    LDA.W Obj_YPositionMirror,X   ;$06AF7A |
    CLC                           ;$06AF7D |
    ADC.W Obj_YPosition,Y         ;$06AF7E |
    STA.B DSP_P                   ;$06AF81 |
    BRA CODE_06AF8F               ;$06AF83 |

CODE_FL_06AF85:
    LDA.W Obj_XPosition,Y         ;$06AF85 |
    STA.B IdentifySNES            ;$06AF88 |
    LDA.W Obj_YPosition,Y         ;$06AF8A |
    STA.B DSP_P                   ;$06AF8D |

CODE_06AF8F:
    LDX.W $35C9,Y                 ;$06AF8F |
    BMI CODE_06AFC7               ;$06AF92 |
    SEP #$20                      ;$06AF94 |
    LDA.L DATA8_C829DA,X          ;$06AF96 |
    STA.B SNES_WaitForResponse_waitForMessage;$06AF9A |
    LDA.L DATA8_C82996,X          ;$06AF9C |
    STA.B $28                     ;$06AFA0 |
    REP #$20                      ;$06AFA2 |
    LDA.L DATA8_C827FE,X          ;$06AFA4 |
    AND.W #$00FF                  ;$06AFA8 |
    LSR A                         ;$06AFAB |
    INC A                         ;$06AFAC |
    STA.B $2A                     ;$06AFAD |
    LDA.L DATA8_C82842,X          ;$06AFAF |
    AND.W #$00FF                  ;$06AFB3 |
    LSR A                         ;$06AFB6 |
    INC A                         ;$06AFB7 |
    STA.B DSP_EVOLL               ;$06AFB8 |
    LDX.B IdentifySNES            ;$06AFBA |
    LDY.B DSP_P                   ;$06AFBC |
    LDA.B $28                     ;$06AFBE |
    JSL.L CODE_FL_019C9E          ;$06AFC0 |
    LDY.B $39                     ;$06AFC4 |
    RTL                           ;$06AFC6 |

CODE_06AFC7:
    CLC                           ;$06AFC7 |
    RTL                           ;$06AFC8 |
    LDX.B $39                     ;$06AFC9 |
    JML.L DestroyObject_L         ;$06AFCB |
    LDY.B $39                     ;$06AFCF |
    TYX                           ;$06AFD1 |
    STZ.W Obj_XSpeed,X            ;$06AFD2 |
    STZ.W Obj_YSpeed,X            ;$06AFD5 |
    LDX.W #$0008                  ;$06AFD8 |
    LDA.W Obj_VAR1,Y              ;$06AFDB |
    BPL CODE_06AFE3               ;$06AFDE |
    LDX.W #$0000                  ;$06AFE0 |

CODE_06AFE3:
    LDY.W #$0003                  ;$06AFE3 |
    TXA                           ;$06AFE6 |

CODE_06AFE7:
    LDX.W #$0026                  ;$06AFE7 |
    PHY                           ;$06AFEA |
    PHA                           ;$06AFEB |
    JSL.L CODE_FL_009AEB          ;$06AFEC |
    PLA                           ;$06AFF0 |
    INC A                         ;$06AFF1 |
    INC A                         ;$06AFF2 |
    PLY                           ;$06AFF3 |
    DEY                           ;$06AFF4 |
    BPL CODE_06AFE7               ;$06AFF5 |
    LDX.B $39                     ;$06AFF7 |
    JML.L DestroyObject_L         ;$06AFF9 |
    LDY.B $39                     ;$06AFFD |
    LDA.W Obj_VAR1,Y              ;$06AFFF |
    EOR.W #$8000                  ;$06B002 |
    STA.W ObjVar1_Temp            ;$06B005 |
    LDX.W #$0027                  ;$06B008 |
    JSL.L CODE_FL_009AEB          ;$06B00B |
    LDX.B $39                     ;$06B00F |
    JML.L DestroyObject_L         ;$06B011 |

CODE_FN_06B015:
    LDA.W $3094                   ;$06B015 |
    AND.W #$0003                  ;$06B018 |
    BNE CODE_06B024               ;$06B01B |
    LDX.W #$0024                  ;$06B01D |
    JSL.L CODE_FL_009AEB          ;$06B020 |

CODE_06B024:
    RTS                           ;$06B024 |

CODE_FL_06B025:
    JSR.W CODE_FN_06B029          ;$06B025 |
    RTL                           ;$06B028 |

CODE_FN_06B029:
    LDA.W $3094                   ;$06B029 |
    AND.W #$0003                  ;$06B02C |
    BNE CODE_06B03B               ;$06B02F |
    LDA.W #$0008                  ;$06B031 |
    LDX.W #$0025                  ;$06B034 |
    JSL.L CODE_FL_009AEB          ;$06B037 |

CODE_06B03B:
    RTS                           ;$06B03B |

CODE_FL_06B03C:
    LDX.W Obj_VAR2,Y              ;$06B03C |
    LDA.W #$0A0A                  ;$06B03F |
    JSL.L CODE_FL_06B06D          ;$06B042 |
    BCS CODE_06B067               ;$06B046 |
    LDX.W Obj_VAR2,Y              ;$06B048 |
    LDA.W $7449,X                 ;$06B04B |
    BNE CODE_06B05F               ;$06B04E |
    LDA.W Wheelie_Rider           ;$06B050 |
    BNE CODE_06B05F               ;$06B053 |
    LDX.W Obj_VAR2,Y              ;$06B055 |
    LDA.L CODE_06B067,X           ;$06B058 |
    STA.W Obj_TickCallbackAddr,X  ;$06B05C |

CODE_06B05F:
    LDX.B $39                     ;$06B05F |
    JSL.L DestroyObject_L         ;$06B061 |
    SEC                           ;$06B065 |
    RTL                           ;$06B066 |

CODE_06B067:
    CLC                           ;$06B067 |
    RTL                           ;$06B068 |
    db $9C,$B6,$14,$9F            ;$06B069 |

CODE_FL_06B06D:
    SEP #$20                      ;$06B06D |
    STA.B DSP_EVOLL               ;$06B06F |
    STZ.B DSP_PMON                ;$06B071 |
    XBA                           ;$06B073 |
    STA.B $2A                     ;$06B074 |
    STZ.B $2B                     ;$06B076 |
    REP #$20                      ;$06B078 |
    LDA.W Obj_XPosition,Y         ;$06B07A |
    SEC                           ;$06B07D |
    SBC.W Obj_XPosition,X         ;$06B07E |
    BPL CODE_06B087               ;$06B081 |
    EOR.W #$FFFF                  ;$06B083 |
    INC A                         ;$06B086 |

CODE_06B087:
    CMP.B $2A                     ;$06B087 |
    BCS CODE_06B09A               ;$06B089 |
    LDA.W Obj_YPosition,Y         ;$06B08B |
    SEC                           ;$06B08E |
    SBC.W Obj_YPosition,X         ;$06B08F |
    BPL CODE_06B098               ;$06B092 |
    EOR.W #$FFFF                  ;$06B094 |
    INC A                         ;$06B097 |

CODE_06B098:
    CMP.B DSP_EVOLL               ;$06B098 |

CODE_06B09A:
    RTL                           ;$06B09A |

CODE_FL_06B09B:
    LDX.B $39                     ;$06B09B |
    LDA.W Obj_VAR1,X              ;$06B09D |
    PHP                           ;$06B0A0 |
    LDA.W Obj_YPosition,X         ;$06B0A1 |
    TAY                           ;$06B0A4 |
    LDA.W Obj_XPosition,X         ;$06B0A5 |
    TAX                           ;$06B0A8 |
    PLP                           ;$06B0A9 |
    BMI CODE_06B0AF               ;$06B0AA |
    JMP.W CODE_JP_06B0B2          ;$06B0AC |

CODE_06B0AF:
    JMP.W CODE_JP_06B0D2          ;$06B0AF |

CODE_JP_06B0B2:
    JSL.L CODE_FL_01C723          ;$06B0B2 |
    STA.B IdentifySNES            ;$06B0B6 |
    TYX                           ;$06B0B8 |
    LDA.L DATA8_06B0F2,X          ;$06B0B9 |
    LDX.B $39                     ;$06B0BD |
    LSR A                         ;$06B0BF |
    BCC CODE_06B0D1               ;$06B0C0 |
    LDA.B IdentifySNES            ;$06B0C2 |
    DEC A                         ;$06B0C4 |
    BPL CODE_06B0D0               ;$06B0C5 |
    SEC                           ;$06B0C7 |
    ADC.W Obj_XPosition,X         ;$06B0C8 |
    STA.W Obj_XPosition,X         ;$06B0CB |
    SEC                           ;$06B0CE |
    RTL                           ;$06B0CF |

CODE_06B0D0:
    CLC                           ;$06B0D0 |

CODE_06B0D1:
    RTL                           ;$06B0D1 |

CODE_JP_06B0D2:
    JSL.L CODE_FL_01CA71          ;$06B0D2 |
    STA.B IdentifySNES            ;$06B0D6 |
    TYX                           ;$06B0D8 |
    LDA.L DATA8_06B0F2,X          ;$06B0D9 |
    LDX.B $39                     ;$06B0DD |
    LSR A                         ;$06B0DF |
    BCC CODE_06B0F1               ;$06B0E0 |
    LDA.B IdentifySNES            ;$06B0E2 |
    INC A                         ;$06B0E4 |
    BMI CODE_06B0F0               ;$06B0E5 |
    CLC                           ;$06B0E7 |
    ADC.W Obj_XPosition,X         ;$06B0E8 |
    STA.W Obj_XPosition,X         ;$06B0EB |
    SEC                           ;$06B0EE |
    RTL                           ;$06B0EF |

CODE_06B0F0:
    CLC                           ;$06B0F0 |

CODE_06B0F1:
    RTL                           ;$06B0F1 |

DATA8_06B0F2:
    db $00,$01,$00                ;$06B0F2 |
    db $01,$01                    ;$06B0F5 |
    db $01,$01,$01,$01,$01,$00    ;$06B0F7 |
    db $00                        ;$06B0FD |

CODE_FL_06B0FE:
    LDX.B $39                     ;$06B0FE |
    LDA.W Obj_VAR1,X              ;$06B100 |
    PHP                           ;$06B103 |
    LDA.W Obj_YPosition,X         ;$06B104 |
    TAY                           ;$06B107 |
    LDA.W Obj_XPosition,X         ;$06B108 |
    TAX                           ;$06B10B |
    PLP                           ;$06B10C |
    BMI CODE_06B12F               ;$06B10D |
    JSL.L CODE_FL_01C723          ;$06B10F |
    STA.B IdentifySNES            ;$06B113 |
    TYX                           ;$06B115 |
    LDA.L DATA8_06B14F,X          ;$06B116 |
    LDX.B $39                     ;$06B11A |
    LSR A                         ;$06B11C |
    BCC CODE_06B12E               ;$06B11D |
    LDA.B IdentifySNES            ;$06B11F |
    DEC A                         ;$06B121 |
    BPL CODE_06B12D               ;$06B122 |
    SEC                           ;$06B124 |
    ADC.W Obj_XPosition,X         ;$06B125 |
    STA.W Obj_XPosition,X         ;$06B128 |
    SEC                           ;$06B12B |
    RTL                           ;$06B12C |

CODE_06B12D:
    CLC                           ;$06B12D |

CODE_06B12E:
    RTL                           ;$06B12E |

CODE_06B12F:
    JSL.L CODE_FL_01CA71          ;$06B12F |
    STA.B IdentifySNES            ;$06B133 |
    TYX                           ;$06B135 |
    LDA.L DATA8_06B14F,X          ;$06B136 |
    LDX.B $39                     ;$06B13A |
    LSR A                         ;$06B13C |
    BCC CODE_06B14E               ;$06B13D |
    LDA.B IdentifySNES            ;$06B13F |
    INC A                         ;$06B141 |
    BMI CODE_06B14D               ;$06B142 |
    CLC                           ;$06B144 |
    ADC.W Obj_XPosition,X         ;$06B145 |
    STA.W Obj_XPosition,X         ;$06B148 |
    SEC                           ;$06B14B |
    RTL                           ;$06B14C |

CODE_06B14D:
    CLC                           ;$06B14D |

CODE_06B14E:
    RTL                           ;$06B14E |

DATA8_06B14F:
    db $00,$01,$00                ;$06B14F |
    db $01,$00                    ;$06B152 |
    db $00,$00,$00                ;$06B154 |
    db $00                        ;$06B157 |
    db $00,$00                    ;$06B158 |
    db $00                        ;$06B15A |

CODE_FL_06B15B:
    LDY.B $39                     ;$06B15B |
    LDX.W Obj_XPosition,Y         ;$06B15D |
    LDA.W Obj_YPosition,Y         ;$06B160 |
    TAY                           ;$06B163 |
    JSL.L CODE_FL_01C362          ;$06B164 |
    STA.B IdentifySNES            ;$06B168 |
    TYX                           ;$06B16A |
    LDA.L DATA8_06B0F2,X          ;$06B16B |
    LSR A                         ;$06B16F |
    RTL                           ;$06B170 |

CODE_FL_06B171:
    LDY.B $39                     ;$06B171 |
    LDX.W Obj_XPositionMirror,Y   ;$06B173 |
    LDA.W Obj_YPositionMirror,Y   ;$06B176 |
    TAY                           ;$06B179 |
    JSL.L CODE_FL_01CE20          ;$06B17A |
    LDY.B $39                     ;$06B17E |
    AND.W #$0080                  ;$06B180 |
    STA.W $33B4                   ;$06B183 |
    RTL                           ;$06B186 |

CODE_FL_06B187:
    LDY.B $39                     ;$06B187 |
    LDX.W Obj_XPosition,Y         ;$06B189 |
    LDA.W Obj_YPosition,Y         ;$06B18C |
    TAY                           ;$06B18F |
    JSL.L CODE_FL_06B0FE          ;$06B190 |
    BCS CODE_06B1B4               ;$06B194 |
    LDY.B $39                     ;$06B196 |
    LDX.W Obj_XPosition,Y         ;$06B198 |
    LDA.W Obj_YPosition,Y         ;$06B19B |
    TAY                           ;$06B19E |
    JSL.L CODE_FL_06B15B          ;$06B19F |
    BCC CODE_06B1B4               ;$06B1A3 |
    LDY.B $39                     ;$06B1A5 |
    LDA.B IdentifySNES            ;$06B1A7 |
    DEC A                         ;$06B1A9 |
    BPL CODE_06B1B3               ;$06B1AA |
    CLC                           ;$06B1AC |
    ADC.W Obj_YPosition,Y         ;$06B1AD |
    STA.W Obj_YPosition,Y         ;$06B1B0 |

CODE_06B1B3:
    CLC                           ;$06B1B3 |

CODE_06B1B4:
    RTL                           ;$06B1B4 |
    db $00,$01,$02,$03,$04,$05,$06,$07;$06B1B5 |
    db $08,$09,$0A,$0B            ;$06B1BD |
    db $14,$EA,$9A,$C5,$33,$A0,$00,$C0;$06B1C1 |
    db $E0,$B1,$06,$03,$3C,$B2,$06,$E0;$06B1C9 |
    db $BB,$05,$02,$42,$02,$42,$04,$42;$06B1D1 |
    db $03,$42,$05,$07,$42,$00,$00;$06B1D9 |
    TYX                           ;$06B1E0 |
    STZ.W Obj_XPosition,X         ;$06B1E1 |
    STZ.W Obj_YPosition,X         ;$06B1E4 |
    LDA.W #$8000                  ;$06B1E7 |
    STA.W Obj_XPositionFraction,X ;$06B1EA |
    STA.W Obj_YPositionFraction,X ;$06B1ED |
    LDX.W Obj_VAR2,Y              ;$06B1F0 |
    LDA.W Obj_Pose,X              ;$06B1F3 |
    CMP.W #$00EE                  ;$06B1F6 |
    BNE CODE_06B200               ;$06B1F9 |
    db $A9,$04,$0C,$80,$03        ;$06B1FB |

CODE_06B200:
    LDA.W #$0CFF                  ;$06B200 |
    JSL.L CODE_FL_05E645          ;$06B203 |
    LDX.W Obj_VAR0,Y              ;$06B207 |
    BNE CODE_06B211               ;$06B20A |
    LDA.W Obj_VAR1,Y              ;$06B20C |
    BRA CODE_06B218               ;$06B20F |

CODE_06B211:
    LDA.L DATA8_03AFF9,X          ;$06B211 |
    AND.W #$FF00                  ;$06B215 |

CODE_06B218:
    STA.W Obj_XSpeed,Y            ;$06B218 |
    LDA.W #$0400                  ;$06B21B |
    STA.W Obj_YSpeed,Y            ;$06B21E |
    TYX                           ;$06B221 |
    STZ.W Obj_XAcceleration,X     ;$06B222 |
    LDA.W #$FFE0                  ;$06B225 |
    STA.W Obj_YAcceleration,Y     ;$06B228 |
    LDA.W Obj_VAR0,Y              ;$06B22B |
    LDX.W #$0055                  ;$06B22E |
    JSL.L CODE_FL_009AEB          ;$06B231 |
    LDA.W #$0000                  ;$06B235 |
    STA.W Obj_VAR0,Y              ;$06B238 |
    RTL                           ;$06B23B |
    LDA.W Obj_VAR0,Y              ;$06B23C |
    LSR A                         ;$06B23F |
    BCS CODE_06B28E               ;$06B240 |
    LDA.W #$26E4                  ;$06B242 |
    JSL.L CODE_FL_058738          ;$06B245 |
    LDY.B $39                     ;$06B249 |
    JSL.L CODE_FL_059483          ;$06B24B |
    JSL.L CODE_FL_00A733          ;$06B24F |
    JSL.L CODE_FL_06AF6E          ;$06B253 |
    BCS CODE_06B28E               ;$06B257 |
    LDA.W Obj_XPositionMirror,Y   ;$06B259 |
    STA.W Obj_XPosition,Y         ;$06B25C |
    LDA.W Obj_YPositionMirror,Y   ;$06B25F |
    STA.W Obj_YPosition,Y         ;$06B262 |
    LDX.W #$0004                  ;$06B265 |
    LDY.W #$0004                  ;$06B268 |
    LDA.W #$000B                  ;$06B26B |
    JSL.L CODE_FL_D018A9          ;$06B26E |
    PHP                           ;$06B272 |
    LDX.W Obj_VAR2,Y              ;$06B273 |
    LDA.W Obj_XPosition,Y         ;$06B276 |
    SEC                           ;$06B279 |
    SBC.W Obj_XPositionMirror,X   ;$06B27A |
    STA.W Obj_XPosition,Y         ;$06B27D |
    LDA.W Obj_YPosition,Y         ;$06B280 |
    SEC                           ;$06B283 |
    SBC.W Obj_YPositionMirror,X   ;$06B284 |
    STA.W Obj_YPosition,Y         ;$06B287 |
    PLP                           ;$06B28A |
    BCS CODE_06B28E               ;$06B28B |
    RTL                           ;$06B28D |

CODE_06B28E:
    LDX.B $39                     ;$06B28E |
    JML.L DestroyObject_L         ;$06B290 |
    db $15,$78,$AB,$14,$E0,$5B,$C5,$33;$06B294 |
    db $A0,$00,$C0,$C4,$B2,$06,$03,$D2;$06B29C |
    db $B2,$06,$80,$00,$15,$40,$05,$E0;$06B2A4 |
    db $D8,$C1,$12,$B3,$06,$10,$AD,$B2;$06B2AC |
    db $24,$03,$63,$8F,$00,$42,$02,$42;$06B2B4 |
    db $00,$41,$01,$41,$03,$41,$04,$00;$06B2BC |
    LDA.W #$0000                  ;$06B2C4 |
    JSL.L CODE_FL_05E645          ;$06B2C7 |
    LDA.W #$0000                  ;$06B2CB |
    STA.W Obj_VAR0,Y              ;$06B2CE |
    RTL                           ;$06B2D1 |
    JSL.L CODE_FL_06B319          ;$06B2D2 |
    BCS CODE_06B2DD               ;$06B2D6 |
    TYX                           ;$06B2D8 |
    JML.L DestroyObject_L         ;$06B2D9 |

CODE_06B2DD:
    LDA.W #$26E4                  ;$06B2DD |
    JSL.L CODE_FL_058738          ;$06B2E0 |
    LDY.B $39                     ;$06B2E4 |
    JSL.L CODE_FL_059483          ;$06B2E6 |
    JSL.L CODE_FL_00A784          ;$06B2EA |
    JSL.L CODE_FL_06AF85          ;$06B2EE |
    BCS CODE_06B303               ;$06B2F2 |
    LDX.W #$0004                  ;$06B2F4 |
    LDY.W #$0004                  ;$06B2F7 |
    LDA.W #$000B                  ;$06B2FA |
    JSL.L CODE_FL_D018A9          ;$06B2FD |
    BCC CODE_06B311               ;$06B301 |

CODE_06B303:
    LDY.W #$0006                  ;$06B303 |
    LDA.W #$B2B4                  ;$06B306 |
    LDX.B $39                     ;$06B309 |
    JSL.L CODE_FL_008F64          ;$06B30B |
    LDY.B $39                     ;$06B30F |

CODE_06B311:
    RTL                           ;$06B311 |
    LDA.W Obj_VAR0,Y              ;$06B312 |
    AND.W #$0001                  ;$06B315 |
    RTL                           ;$06B318 |

CODE_FL_06B319:
    LDA.W Camera_TargetX          ;$06B319 |
    CLC                           ;$06B31C |
    ADC.W #$0100                  ;$06B31D |
    CMP.W Obj_XPositionMirror,Y   ;$06B320 |
    RTL                           ;$06B323 |
    db $15,$78,$AB,$14,$E0,$5B,$C5,$33;$06B324 |
    db $A0,$00,$C0,$3B,$B3,$06,$03,$93;$06B32C |
    db $B3,$06,$E0,$D8,$02,$0C,$00;$06B334 |
    TYX                           ;$06B33B |
    STZ.W Obj_XPosition,X         ;$06B33C |
    STZ.W Obj_YPosition,X         ;$06B33F |
    LDA.W #$8000                  ;$06B342 |
    STA.W Obj_XPositionFraction,X ;$06B345 |
    STA.W Obj_YPositionFraction,X ;$06B348 |
    LDA.W #$0000                  ;$06B34B |
    JSL.L CODE_FL_05E645          ;$06B34E |
    LDX.W $76D1,Y                 ;$06B352 |
    LDA.L DATA8_06B37F,X          ;$06B355 |
    STA.W Obj_XAcceleration,Y     ;$06B359 |
    LDA.L DATA8_06B383,X          ;$06B35C |
    STA.W Obj_YAcceleration,Y     ;$06B360 |
    LDA.L DATA8_06B387,X          ;$06B363 |
    STA.W Obj_XSpeed,Y            ;$06B367 |
    LDA.L DATA8_06B38B,X          ;$06B36A |
    STA.W Obj_YSpeed,Y            ;$06B36E |
    LDA.L DATA8_06B38F,X          ;$06B371 |
    STA.W Obj_Pose,Y              ;$06B375 |
    LDA.W #$0000                  ;$06B378 |
    STA.W Obj_VAR0,Y              ;$06B37B |
    RTL                           ;$06B37E |

DATA8_06B37F:
    db $B0,$FF,$B0,$FF            ;$06B37F |

DATA8_06B383:
    db $50,$00,$B0,$FF            ;$06B383 |

DATA8_06B387:
    db $00,$05,$00,$05            ;$06B387 |

DATA8_06B38B:
    db $00,$FB,$00,$05            ;$06B38B |

DATA8_06B38F:
    db $06,$00,$07,$00            ;$06B38F |
    JSL.L CODE_FL_06B319          ;$06B393 |
    BCS CODE_06B39E               ;$06B397 |
    TYX                           ;$06B399 |
    JML.L DestroyObject_L         ;$06B39A |

CODE_06B39E:
    LDA.W #$26E4                  ;$06B39E |
    JSL.L CODE_FL_058738          ;$06B3A1 |
    LDY.B $39                     ;$06B3A5 |
    JSL.L CODE_FL_059483          ;$06B3A7 |
    JSL.L CODE_FL_00A726          ;$06B3AB |
    JSL.L CODE_FL_06AF6E          ;$06B3AF |
    BCS UNREACH_06B3D9            ;$06B3B3 |
    LDA.W Obj_XPositionMirror,Y   ;$06B3B5 |
    STA.W Obj_XPosition,Y         ;$06B3B8 |
    LDA.W Obj_YPositionMirror,Y   ;$06B3BB |
    STA.W Obj_YPosition,Y         ;$06B3BE |
    LDX.W Obj_VAR2,Y              ;$06B3C1 |
    LDA.W Obj_XPosition,Y         ;$06B3C4 |
    SEC                           ;$06B3C7 |
    SBC.W Obj_XPositionMirror,X   ;$06B3C8 |
    STA.W Obj_XPosition,Y         ;$06B3CB |
    LDA.W Obj_YPosition,Y         ;$06B3CE |
    SEC                           ;$06B3D1 |
    SBC.W Obj_YPositionMirror,X   ;$06B3D2 |
    STA.W Obj_YPosition,Y         ;$06B3D5 |
    RTL                           ;$06B3D8 |

UNREACH_06B3D9:
    db $A6,$39,$5C,$42,$91,$00    ;$06B3D9 |
    db $14,$EA,$9A,$C5,$16,$88,$A7,$33;$06B3DF |
    db $A0,$00,$C0,$0A,$B4,$06,$03,$37;$06B3E7 |
    db $B4,$06,$19,$03,$01,$00,$80,$00;$06B3EF |
    db $06,$A0,$80,$FF,$43,$18,$43,$19;$06B3F7 |
    db $41,$11,$43,$1A,$19,$03,$01,$00;$06B3FF |
    db $43,$24,$00                ;$06B407 |
    LDX.W Obj_VAR2,Y              ;$06B40A |
    LDA.W Obj_XPositionMirror,X   ;$06B40D |
    STA.W Obj_XPosition,Y         ;$06B410 |
    LDA.W Obj_YPositionMirror,X   ;$06B413 |
    STA.W Obj_YPosition,Y         ;$06B416 |
    LDA.W #$8000                  ;$06B419 |
    STA.W Obj_XPositionFraction,Y ;$06B41C |
    STA.W Obj_YPositionFraction,Y ;$06B41F |
    LDX.W $76D1,Y                 ;$06B422 |
    LDA.L DATA8_06B433,X          ;$06B425 |
    STA.W Obj_VAR1,Y              ;$06B429 |
    LDA.W #$0000                  ;$06B42C |
    STA.W Obj_VAR0,Y              ;$06B42F |
    RTL                           ;$06B432 |

DATA8_06B433:
    db $00,$40,$00,$C0            ;$06B433 |
    LDA.W Obj_VAR3,Y              ;$06B437 |
    BNE CODE_06B43D               ;$06B43A |
    db $6B                        ;$06B43C |

CODE_06B43D:
    LDX.W #$0002                  ;$06B43D |
    LDA.W $7435,X                 ;$06B440 |
    BEQ CODE_06B451               ;$06B443 |
    db $A9,$0C,$00,$A0,$12,$00,$22,$B2;$06B445 |
    db $B4,$06,$90,$14            ;$06B44D |

CODE_06B451:
    LDX.W #$0004                  ;$06B451 |
    LDA.W $7435,X                 ;$06B454 |
    BEQ CODE_06B4B1               ;$06B457 |
    LDA.W #$000C                  ;$06B459 |
    LDY.W #$0012                  ;$06B45C |
    JSL.L CODE_FL_06B4B2          ;$06B45F |
    BCS CODE_06B4B1               ;$06B463 |
    LDA.W $7491,X                 ;$06B465 |
    BMI CODE_06B4B1               ;$06B468 |
    LDA.W $7449,X                 ;$06B46A |
    BNE CODE_06B4B1               ;$06B46D |
    LDA.W Helper_Invincible,X     ;$06B46F |
    BEQ CODE_06B47C               ;$06B472 |
    LDA.W $35EF,X                 ;$06B474 |
    CMP.W #$0010                  ;$06B477 |
    BEQ CODE_06B4B1               ;$06B47A |

CODE_06B47C:
    LDA.W #$0000                  ;$06B47C |
    STA.W $35DF,X                 ;$06B47F |
    LDA.W #$8BFA                  ;$06B482 |
    STA.W Obj_TickCallbackAddr,X  ;$06B485 |
    LDA.W #$0004                  ;$06B488 |
    STA.W Obj_TickCallbackBank,X  ;$06B48B |
    PHX                           ;$06B48E |
    TXA                           ;$06B48F |
    LDX.W #$005B                  ;$06B490 |
    JSL.L CODE_FL_009AEB          ;$06B493 |
    PLX                           ;$06B497 |
    STA.W Obj_VAR2,X              ;$06B498 |
    LDA.W #$0001                  ;$06B49B |
    STA.W $7449,X                 ;$06B49E |
    STA.W $757B                   ;$06B4A1 |
    LDA.W #$0000                  ;$06B4A4 |
    JSL.L PlaySFX                 ;$06B4A7 |
    LDY.B $39                     ;$06B4AB |
    JSL.L CODE_FL_03A36F          ;$06B4AD |

CODE_06B4B1:
    RTL                           ;$06B4B1 |

CODE_FL_06B4B2:
    STA.B IdentifySNES            ;$06B4B2 |
    STY.B DSP_P                   ;$06B4B4 |
    LDY.B $39                     ;$06B4B6 |
    LDA.W Obj_XPositionMirror,Y   ;$06B4B8 |
    SEC                           ;$06B4BB |
    SBC.W Obj_XPositionMirror,X   ;$06B4BC |
    BPL CODE_06B4C5               ;$06B4BF |
    EOR.W #$FFFF                  ;$06B4C1 |
    INC A                         ;$06B4C4 |

CODE_06B4C5:
    CMP.B IdentifySNES            ;$06B4C5 |
    BCS CODE_06B4D8               ;$06B4C7 |
    LDA.W Obj_YPositionMirror,Y   ;$06B4C9 |
    SEC                           ;$06B4CC |
    SBC.W Obj_YPositionMirror,X   ;$06B4CD |
    BPL CODE_06B4D6               ;$06B4D0 |
    EOR.W #$FFFF                  ;$06B4D2 |
    INC A                         ;$06B4D5 |

CODE_06B4D6:
    CMP.B DSP_P                   ;$06B4D6 |

CODE_06B4D8:
    RTL                           ;$06B4D8 |

CODE_06B4D9:
    JSL.L CODE_FL_059701          ;$06B4D9 |
    JSL.L CODE_FL_05E5D2          ;$06B4DD |
    LDY.B $39                     ;$06B4E1 |
    LDA.W #$0001                  ;$06B4E3 |
    STA.W $7579                   ;$06B4E6 |
    STZ.W $757B                   ;$06B4E9 |
    LDA.W #$A6EC                  ;$06B4EC |
    STA.W Obj_TickLoopCallback,Y  ;$06B4EF |
    LDA.W #$9AEA                  ;$06B4F2 |
    LDX.W #$00C5                  ;$06B4F5 |
    JSL.L CODE_FL_00E1CC          ;$06B4F8 |
    LDA.W #$0078                  ;$06B4FC |
    STA.W Obj_ZLayer,Y            ;$06B4FF |
    LDA.W #$0000                  ;$06B502 |
    STA.W Obj_VAR4,Y              ;$06B505 |
    TYX                           ;$06B508 |
    STZ.W Obj_VAR8,X              ;$06B509 |
    LDX.W #$0000                  ;$06B50C |
    LDA.W Obj_VAR0,Y              ;$06B50F |
    BPL CODE_06B521               ;$06B512 |
    INX                           ;$06B514 |
    AND.W #$7FFF                  ;$06B515 |
    BEQ CODE_06B521               ;$06B518 |
    INX                           ;$06B51A |
    CMP.W #$0100                  ;$06B51B |
    BCC CODE_06B521               ;$06B51E |
    INX                           ;$06B520 |

CODE_06B521:
    TXA                           ;$06B521 |
    STA.W Obj_VAR5,Y              ;$06B522 |
    LDA.W Obj_VAR0,Y              ;$06B525 |
    BPL CODE_06B52D               ;$06B528 |
    JMP.W CODE_JP_06B65C          ;$06B52A |

CODE_06B52D:
    LDX.W Obj_VAR0,Y              ;$06B52D |
    LDA.L UNREACH_C78DD6,X        ;$06B530 |
    CMP.W #$FFFF                  ;$06B534 |
    BEQ CODE_06B53D               ;$06B537 |
    JSL.L CODE_FL_059AF2          ;$06B539 |

CODE_06B53D:
    LDA.W #$0018                  ;$06B53D |
    STA.W Obj_VAR3,Y              ;$06B540 |
    LDA.W #$B779                  ;$06B543 |
    LDX.W #$0006                  ;$06B546 |
    JSL.L CODE_FL_00E1B7          ;$06B549 |
    LDA.W #$0218                  ;$06B54D |
    JSL.L CODE_FL_00E169          ;$06B550 |
    JSL.L CODE_FL_06B5B3          ;$06B554 |
    JSL.L CODE_FL_06B619          ;$06B558 |
    JSL.L CODE_FL_00E10F          ;$06B55C |
    LDA.W #$01FF                  ;$06B560 |
    JSL.L CODE_FL_00E169          ;$06B563 |
    LDA.W #$B84E                  ;$06B567 |
    LDX.W #$0006                  ;$06B56A |
    JSL.L CODE_FL_00E1B7          ;$06B56D |
    LDA.W #$0258                  ;$06B571 |
    STA.W Obj_VAR3,Y              ;$06B574 |
    JSL.L CODE_FL_00E091          ;$06B577 |
    LDX.W Obj_VAR0,Y              ;$06B57B |
    JMP.W (UNREACH_06B581,X)      ;$06B57E |

UNREACH_06B581:
    db $BE,$BC                    ;$06B581 |
    db $E9,$BC,$5F,$BD            ;$06B583 |
    db $30,$BE,$01,$BF            ;$06B587 |
    db $BD,$BF                    ;$06B58B |
    db $10,$C0                    ;$06B58D |
    db $85,$C0,$E1,$C0,$5D,$C1,$D0,$C1;$06B58F |
    db $34,$C2                    ;$06B597 |
    db $5D,$C1                    ;$06B599 |
    db $87,$C2,$5D,$C1,$1C,$C3    ;$06B59B |
    db $ED,$C3                    ;$06B5A1 |
    db $40,$C4,$C4,$C4,$95,$C5    ;$06B5A3 |
    db $DD,$BC,$DD,$BC,$DD,$BC,$DD,$BC;$06B5A9 |
    db $DD,$BC                    ;$06B5B1 |

CODE_FL_06B5B3:
    LDA.W Obj_VAR0,Y              ;$06B5B3 |
    LSR A                         ;$06B5B6 |
    CLC                           ;$06B5B7 |
    ADC.W Obj_VAR0,Y              ;$06B5B8 |
    TAX                           ;$06B5BB |
    LDA.L UNREACH_06B5CE,X        ;$06B5BC |
    STA.W Obj_SpriteMapAddr,Y     ;$06B5C0 |
    LDA.L UNREACH_06B5D0,X        ;$06B5C3 |
    AND.W #$00FF                  ;$06B5C7 |
    STA.W Obj_SpriteMapBank,Y     ;$06B5CA |
    RTL                           ;$06B5CD |

UNREACH_06B5CE:
    db $EA,$9A                    ;$06B5CE |

UNREACH_06B5D0:
    db $C5                        ;$06B5D0 |
    db $C4,$5E,$C5,$C4,$5E,$C5,$C4;$06B5D1 |
    db $5E,$C5                    ;$06B5D8 |
    db $C4,$5E,$C5,$C4,$5E,$C5,$C4;$06B5DA |
    db $5E,$C5                    ;$06B5E1 |
    db $C4,$5E,$C5,$C4,$5E,$C5,$C4,$5E;$06B5E3 |
    db $C5,$C4,$5E,$C5,$C4,$5E,$C5,$C4;$06B5EB |
    db $5E,$C5,$C4,$5E,$C5,$C4,$5E,$C5;$06B5F3 |
    db $C4,$5E,$C5,$C4,$5E,$C5,$C4,$5E;$06B5FB |
    db $C5,$C4,$5E,$C5,$C4,$5E,$C5,$EA;$06B603 |
    db $9A,$C5,$EA,$9A,$C5,$EA,$9A,$C5;$06B60B |
    db $EA,$9A,$C5,$EA,$9A,$C5    ;$06B613 |

CODE_FL_06B619:
    LDX.W Obj_VAR0,Y              ;$06B619 |
    LDA.L UNREACH_06B62A,X        ;$06B61C |
    LDX.W Obj_VAR1,Y              ;$06B620 |
    BPL CODE_06B626               ;$06B623 |
    INC A                         ;$06B625 |

CODE_06B626:
    STA.W Obj_Pose,Y              ;$06B626 |
    RTL                           ;$06B629 |

UNREACH_06B62A:
    db $06,$00                    ;$06B62A |
    db $6C,$00,$1E,$00            ;$06B62C |
    db $5C,$00                    ;$06B630 |
    db $74,$00,$00,$00            ;$06B632 |
    db $04,$00                    ;$06B636 |
    db $1C,$00,$0A,$00,$14,$00,$18,$00;$06B638 |
    db $02,$00,$14,$00,$50,$00,$14,$00;$06B640 |
    db $2E,$00,$90,$00,$98,$00,$3E,$00;$06B648 |
    db $92,$00                    ;$06B650 |
    db $06,$00,$06,$00,$06,$00,$06,$00;$06B652 |
    db $06,$00                    ;$06B65A |

CODE_JP_06B65C:
    AND.W #$7FFF                  ;$06B65C |
    BEQ CODE_06B670               ;$06B65F |
    CMP.W #$0100                  ;$06B661 |
    BCS CODE_06B679               ;$06B664 |
    STA.W Obj_VAR0,Y              ;$06B666 |
    TYX                           ;$06B669 |
    STZ.W Obj_VAR3,X              ;$06B66A |
    JMP.W CODE_JP_06BC91          ;$06B66D |

CODE_06B670:
    STA.W Obj_VAR0,Y              ;$06B670 |
    STZ.W $7579                   ;$06B673 |
    JMP.W CODE_JP_06B71C          ;$06B676 |

CODE_06B679:
    AND.W #$00FF                  ;$06B679 |
    STA.W Obj_VAR0,Y              ;$06B67C |
    TAX                           ;$06B67F |
    LDA.L UNREACH_C78DD6,X        ;$06B680 |
    CMP.W #$FFFF                  ;$06B684 |
    BEQ CODE_06B68D               ;$06B687 |
    JSL.L CODE_FL_059AF2          ;$06B689 |

CODE_06B68D:
    JSL.L CODE_FL_06C62A          ;$06B68D |
    JSL.L CODE_FL_06B5B3          ;$06B691 |
    JSL.L CODE_FL_06B619          ;$06B695 |
    LDA.W #$B6AF                  ;$06B699 |
    LDX.W #$0006                  ;$06B69C |
    JSL.L CODE_FL_00E1B7          ;$06B69F |
    LDA.W #$0258                  ;$06B6A3 |
    STA.W Obj_VAR3,Y              ;$06B6A6 |
    LDX.W Obj_VAR0,Y              ;$06B6A9 |
    JMP.W (UNREACH_06B6EA,X)      ;$06B6AC |
    JSL.L CODE_FL_06C934          ;$06B6AF |
    JSR.W CODE_FN_06BAD1          ;$06B6B3 |
    JSL.L CODE_FL_00A784          ;$06B6B6 |
    LDA.W #$0000                  ;$06B6BA |
    JSL.L CODE_FL_06BB11          ;$06B6BD |
    PHP                           ;$06B6C1 |
    JSL.L CODE_FL_06BBDB          ;$06B6C2 |
    PLP                           ;$06B6C6 |
    BCS CODE_06B6E9               ;$06B6C7 |
    BEQ CODE_06B6E9               ;$06B6C9 |
    BPL CODE_06B6D5               ;$06B6CB |
    db $A9,$00,$00,$99,$E8,$6B,$80,$14;$06B6CD |

CODE_06B6D5:
    LDA.W #$0003                  ;$06B6D5 |
    STA.W Obj_VAR4,Y              ;$06B6D8 |
    LDX.W Obj_VAR0,Y              ;$06B6DB |
    LDA.L UNREACH_06B8FC,X        ;$06B6DE |
    STA.W Obj_ScriptAddress,Y     ;$06B6E2 |
    TYX                           ;$06B6E5 |
    STZ.W Obj_ScriptTimer,X       ;$06B6E6 |

CODE_06B6E9:
    RTL                           ;$06B6E9 |

UNREACH_06B6EA:
    db $BE,$BC                    ;$06B6EA |
    db $48,$BD,$19,$BE            ;$06B6EC |
    db $EA,$BE                    ;$06B6F0 |
    db $A6,$BF,$F9,$BF            ;$06B6F2 |
    db $6E,$C0                    ;$06B6F6 |
    db $CA,$C0                    ;$06B6F8 |
    db $46,$C1,$B5,$C1,$1D,$C2    ;$06B6FA |
    db $70,$C2,$B5,$C1,$05,$C3,$B5,$C1;$06B700 |
    db $D6,$C3                    ;$06B708 |
    db $29,$C4                    ;$06B70A |
    db $8D,$C4                    ;$06B70C |
    db $7E,$C5,$F8,$C5            ;$06B70E |
    db $BE,$BC,$BE,$BC,$BE,$BC,$BE,$BC;$06B712 |
    db $BE,$BC                    ;$06B71A |

CODE_JP_06B71C:
    JSL.L CODE_FL_05E5D2          ;$06B71C |
    LDA.W Obj_YPosition,Y         ;$06B720 |
    CLC                           ;$06B723 |
    ADC.W #$FFF0                  ;$06B724 |
    STA.W Obj_YPositionMirror,Y   ;$06B727 |
    STA.W Obj_YPosition,Y         ;$06B72A |
    LDA.W #$0018                  ;$06B72D |
    STA.W Obj_VAR3,Y              ;$06B730 |
    JSL.L CODE_FL_00E302          ;$06B733 |
    LDA.W #$B76D                  ;$06B737 |
    LDX.W #$0006                  ;$06B73A |
    JSL.L CODE_FL_00E1B7          ;$06B73D |
    LDA.W #$9AEA                  ;$06B741 |
    LDX.W #$00C5                  ;$06B744 |
    JSL.L CODE_FL_00E1CC          ;$06B747 |
    LDA.W #$0218                  ;$06B74B |
    JSL.L CODE_FL_00E169          ;$06B74E |
    LDA.W #$0180                  ;$06B752 |
    LDX.W #$0000                  ;$06B755 |
    JSL.L CODE_FL_00E650          ;$06B758 |
    LDA.W #$FA00                  ;$06B75C |
    LDX.W #$0040                  ;$06B75F |
    JSL.L CODE_FL_00E648          ;$06B762 |
    JSL.L CODE_FL_00E10F          ;$06B766 |
    JMP.W CODE_JP_06C60F          ;$06B76A |
    JSL.L CODE_FL_06C934          ;$06B76D |
    TYX                           ;$06B771 |
    DEC.W Obj_VAR3,X              ;$06B772 |
    JML.L CODE_FL_06C9F2          ;$06B775 |
    JSL.L CODE_FL_06C934          ;$06B779 |
    JSL.L CODE_FL_06B7ED          ;$06B77D |
    LDY.B $39                     ;$06B781 |
    TYX                           ;$06B783 |
    DEC.W Obj_VAR3,X              ;$06B784 |
    LDX.W Obj_VAR3,Y              ;$06B787 |
    BMI CODE_06B7B4               ;$06B78A |
    LDA.L DATA8_06B7D3,X          ;$06B78C |
    AND.W #$00FF                  ;$06B790 |
    TAX                           ;$06B793 |
    LDA.L DATA8_06B7CB,X          ;$06B794 |
    CLC                           ;$06B798 |
    ADC.W Obj_YPosition,Y         ;$06B799 |
    STA.W Obj_YPositionMirror,Y   ;$06B79C |
    LDA.L DATA8_06B7C3,X          ;$06B79F |
    LDX.W Obj_VAR1,Y              ;$06B7A3 |
    BPL CODE_06B7AC               ;$06B7A6 |
    EOR.W #$FFFF                  ;$06B7A8 |
    INC A                         ;$06B7AB |

CODE_06B7AC:
    CLC                           ;$06B7AC |
    ADC.W Obj_XPosition,Y         ;$06B7AD |
    STA.W Obj_XPositionMirror,Y   ;$06B7B0 |
    RTL                           ;$06B7B3 |

CODE_06B7B4:
    INX                           ;$06B7B4 |
    BNE CODE_06B7C2               ;$06B7B5 |
    LDA.W #$0EF4                  ;$06B7B7 |
    JSL.L CODE_FL_05E645          ;$06B7BA |
    JSL.L CODE_FL_06B7ED          ;$06B7BE |

CODE_06B7C2:
    RTL                           ;$06B7C2 |

DATA8_06B7C3:
    db $08,$00,$08,$00,$FD,$FF,$F8,$FF;$06B7C3 |

DATA8_06B7CB:
    db $F0,$FF,$F4,$FF,$F5,$FF,$F6,$FF;$06B7CB |

DATA8_06B7D3:
    db $04,$06,$06,$06,$06,$06,$06,$06;$06B7D3 |
    db $06,$04,$02,$02,$02,$02,$02,$02;$06B7DB |
    db $02,$02,$02,$02,$02,$02,$00,$00;$06B7E3 |
    db $00                        ;$06B7EB |
    db $00                        ;$06B7EC |

CODE_FL_06B7ED:
    CLC                           ;$06B7ED |
    LDA.W Obj_VAR5,Y              ;$06B7EE |
    CMP.W #$0001                  ;$06B7F1 |
    BEQ CODE_06B84B               ;$06B7F4 |
    LDA.W Obj_YPosition,Y         ;$06B7F6 |
    LDX.W Obj_XPosition,Y         ;$06B7F9 |
    TAY                           ;$06B7FC |
    JSL.L CODE_FL_01C362          ;$06B7FD |
    TYX                           ;$06B801 |
    BNE CODE_06B807               ;$06B802 |
    TAX                           ;$06B804 |
    BPL CODE_06B827               ;$06B805 |

CODE_06B807:
    LDY.B $39                     ;$06B807 |
    LDX.W Obj_VAR2,Y              ;$06B809 |
    LDA.W Obj_XPositionMirror,X   ;$06B80C |
    STA.W Obj_XPositionMirror,Y   ;$06B80F |
    STA.W Obj_XPosition,Y         ;$06B812 |
    LDA.W Obj_YPositionMirror,X   ;$06B815 |
    STA.W Obj_YPositionMirror,Y   ;$06B818 |
    STA.W Obj_YPosition,Y         ;$06B81B |
    LDA.W #$8000                  ;$06B81E |
    STA.W Obj_XPositionFraction,Y ;$06B821 |
    STA.W Obj_YPositionFraction,Y ;$06B824 |

CODE_06B827:
    LDY.B $39                     ;$06B827 |
    LDA.W Obj_XPosition,Y         ;$06B829 |
    BMI CODE_06B838               ;$06B82C |
    CMP.W Room_Bound_Offset_X     ;$06B82E |
    BCC CODE_06B838               ;$06B831 |
    CMP.W Room_Size_X             ;$06B833 |
    BCC CODE_06B84B               ;$06B836 |

CODE_06B838:
    LDX.W Obj_VAR2,Y              ;$06B838 |
    LDA.W Obj_XPositionMirror,X   ;$06B83B |
    STA.W Obj_XPositionMirror,Y   ;$06B83E |
    STA.W Obj_XPosition,Y         ;$06B841 |
    LDA.W #$8000                  ;$06B844 |
    STA.W Obj_XPositionFraction,Y ;$06B847 |
    SEC                           ;$06B84A |

CODE_06B84B:
    LDY.B $39                     ;$06B84B |
    RTL                           ;$06B84D |
    JSL.L CODE_FL_06C934          ;$06B84E |
    JSR.W CODE_FN_06BAD1          ;$06B852 |
    JSL.L CODE_FL_00A784          ;$06B855 |
    LDA.W #$0000                  ;$06B859 |
    JSL.L CODE_FL_06BB11          ;$06B85C |
    PHP                           ;$06B860 |
    JSL.L CODE_FL_06BBDB          ;$06B861 |
    PLP                           ;$06B865 |
    BCS CODE_06B888               ;$06B866 |
    BEQ CODE_06B888               ;$06B868 |
    BPL CODE_06B874               ;$06B86A |
    LDA.W #$0000                  ;$06B86C |
    STA.W Obj_YSpeed,Y            ;$06B86F |
    BRA CODE_06B888               ;$06B872 |

CODE_06B874:
    LDA.W #$0002                  ;$06B874 |
    STA.W Obj_VAR4,Y              ;$06B877 |
    LDX.W Obj_VAR0,Y              ;$06B87A |
    LDA.L UNREACH_06B88C,X        ;$06B87D |
    STA.W Obj_ScriptAddress,Y     ;$06B881 |
    TYX                           ;$06B884 |
    STZ.W Obj_ScriptTimer,X       ;$06B885 |

CODE_06B888:
    JML.L CODE_JL_06C8C4          ;$06B888 |

UNREACH_06B88C:
    db $BE,$BC                    ;$06B88C |
    db $18,$BD,$AA,$BD            ;$06B88E |
    db $7B,$BE,$76,$BF            ;$06B892 |
    db $C9,$BF                    ;$06B896 |
    db $2D,$C0,$A0,$C0,$10,$C1    ;$06B898 |
    db $70,$C1,$ED,$C1,$40,$C2    ;$06B89E |
    db $70,$C1,$C4,$C2            ;$06B8A4 |
    db $70,$C1,$67,$C3            ;$06B8A8 |
    db $F9,$C3,$5D,$C4            ;$06B8AC |
    db $0F,$C5,$AC,$C5            ;$06B8B0 |
    db $BE,$BC,$BE,$BC,$BE,$BC,$BE,$BC;$06B8B4 |
    db $BE,$BC                    ;$06B8BC |
    JSL.L CODE_FL_06C934          ;$06B8BE |
    JSR.W CODE_FN_06BAD1          ;$06B8C2 |
    JSL.L CODE_FL_00A784          ;$06B8C5 |
    LDA.W #$0000                  ;$06B8C9 |
    JSL.L CODE_FL_06BB11          ;$06B8CC |
    PHP                           ;$06B8D0 |
    JSL.L CODE_FL_06BBDB          ;$06B8D1 |
    PLP                           ;$06B8D5 |
    BCS CODE_06B8F8               ;$06B8D6 |
    BEQ CODE_06B8F8               ;$06B8D8 |
    BPL CODE_06B8E4               ;$06B8DA |
    db $A9,$00,$00,$99,$E8,$6B,$80,$14;$06B8DC |

CODE_06B8E4:
    LDA.W #$0003                  ;$06B8E4 |
    STA.W Obj_VAR4,Y              ;$06B8E7 |
    LDX.W Obj_VAR0,Y              ;$06B8EA |
    LDA.L UNREACH_06B8FC,X        ;$06B8ED |
    STA.W Obj_ScriptAddress,Y     ;$06B8F1 |
    TYX                           ;$06B8F4 |
    STZ.W Obj_ScriptTimer,X       ;$06B8F5 |

CODE_06B8F8:
    JML.L CODE_JL_06C8C4          ;$06B8F8 |

UNREACH_06B8FC:
    db $BE,$BC                    ;$06B8FC |
    db $2E,$BD,$FF,$BD            ;$06B8FE |
    db $D0,$BE                    ;$06B902 |
    db $8C,$BF,$DF,$BF            ;$06B904 |
    db $54,$C0                    ;$06B908 |
    db $B0,$C0                    ;$06B90A |
    db $2C,$C1                    ;$06B90C |
    db $9B,$C1                    ;$06B90E |
    db $03,$C2                    ;$06B910 |
    db $56,$C2                    ;$06B912 |
    db $9B,$C1                    ;$06B914 |
    db $EB,$C2,$9B,$C1,$BC,$C3    ;$06B916 |
    db $0F,$C4,$73,$C4            ;$06B91C |
    db $64,$C5,$DE,$C5            ;$06B920 |
    db $BE,$BC,$BE,$BC,$BE,$BC,$BE,$BC;$06B924 |
    db $BE,$BC                    ;$06B92C |
    JSR.W CODE_FN_06BAD1          ;$06B92E |
    JSL.L CODE_FL_00A784          ;$06B931 |
    LDA.W #$0001                  ;$06B935 |
    JSL.L CODE_FL_06BB11          ;$06B938 |
    PHP                           ;$06B93C |
    JSL.L CODE_FL_06BBDB          ;$06B93D |
    PLP                           ;$06B941 |
    BCS CODE_06B962               ;$06B942 |
    BEQ CODE_06B94E               ;$06B944 |
    LDA.W #$0000                  ;$06B946 |
    STA.W Obj_YSpeed,Y            ;$06B949 |
    BRA CODE_06B962               ;$06B94C |

CODE_06B94E:
    LDA.W #$0004                  ;$06B94E |
    STA.W Obj_VAR4,Y              ;$06B951 |
    LDX.W Obj_VAR0,Y              ;$06B954 |
    LDA.L UNREACH_06B966,X        ;$06B957 |
    STA.W Obj_ScriptAddress,Y     ;$06B95B |
    TYX                           ;$06B95E |
    STZ.W Obj_ScriptTimer,X       ;$06B95F |

CODE_06B962:
    JML.L CODE_JL_06C8C4          ;$06B962 |

UNREACH_06B966:
    db $BE,$BC                    ;$06B966 |
    db $3E,$BD                    ;$06B968 |
    db $0F,$BE,$E0,$BE,$9C,$BF,$EF,$BF;$06B96A |
    db $64,$C0,$C0,$C0,$3C,$C1,$AB,$C1;$06B972 |
    db $13,$C2,$66,$C2,$AB,$C1    ;$06B97A |
    db $FB,$C2                    ;$06B980 |
    db $AB,$C1,$CC,$C3,$1F,$C4,$83,$C4;$06B982 |
    db $74,$C5,$EE,$C5,$BE,$BC,$BE,$BC;$06B98A |
    db $BE,$BC,$BE,$BC,$BE,$BC,$22,$34;$06B992 |
    db $C9,$06,$20,$D1,$BA,$22,$84,$A7;$06B99A |
    db $00,$A9,$00,$00,$22,$11,$BB,$06;$06B9A2 |
    db $08,$22,$DB,$BB,$06,$28,$6B,$22;$06B9AA |
    db $34,$C9,$06,$20,$D1,$BA,$22,$84;$06B9B2 |
    db $A7,$00,$A9,$00,$00,$22,$64,$BB;$06B9BA |
    db $06,$08,$22,$1B,$BC,$06,$28,$6B;$06B9C2 |
    db $22,$34,$C9,$06,$20,$D1,$BA,$22;$06B9CA |
    db $84,$A7,$00,$A9,$00,$00,$22,$64;$06B9D2 |
    db $BB,$06,$08,$22,$1B,$BC,$06,$28;$06B9DA |
    db $B0,$0E,$F0,$34,$10,$1D,$A9,$00;$06B9E2 |
    db $00,$99,$E8,$6B,$5C,$28,$CA,$06;$06B9EA |
    db $A9,$04,$00,$BE,$D0,$6D,$10,$03;$06B9F2 |
    db $A9,$0C,$00,$22,$28,$CA,$06,$5C;$06B9FA |
    db $BB,$3A,$D0,$A9,$08,$00,$22,$28;$06BA02 |
    db $CA,$06,$BE,$56,$6D,$BF,$8C,$B8;$06BA0A |
    db $06,$99,$9E,$67,$BB,$9E,$24,$67;$06BA12 |
    db $6B                        ;$06BA1A |
    JSL.L CODE_FL_06C934          ;$06BA1B |
    JSR.W CODE_FN_06BAD1          ;$06BA1F |
    JSL.L CODE_FL_00A784          ;$06BA22 |
    LDA.W #$0000                  ;$06BA26 |
    JSL.L CODE_FL_06BB64          ;$06BA29 |
    PHP                           ;$06BA2D |
    JSL.L CODE_FL_06BC1B          ;$06BA2E |
    PLP                           ;$06BA32 |
    BCS CODE_06BA50               ;$06BA33 |
    BEQ CODE_06BA8E               ;$06BA35 |
    BPL CODE_06BA70               ;$06BA37 |
    JSL.L CODE_FL_06BA8F          ;$06BA39 |
    LDA.W #$003A                  ;$06BA3D |
    JSL.L PlaySFX                 ;$06BA40 |
    LDY.B $39                     ;$06BA44 |
    LDA.W #$0000                  ;$06BA46 |
    STA.W Obj_YSpeed,Y            ;$06BA49 |
    JML.L CODE_FL_06CA28          ;$06BA4C |

CODE_06BA50:
    JSL.L CODE_FL_06BA8F          ;$06BA50 |
    LDA.W #$003A                  ;$06BA54 |
    JSL.L PlaySFX                 ;$06BA57 |
    LDY.B $39                     ;$06BA5B |
    LDA.W #$0004                  ;$06BA5D |
    LDX.W Obj_VAR1,Y              ;$06BA60 |
    BPL CODE_06BA68               ;$06BA63 |
    LDA.W #$000C                  ;$06BA65 |

CODE_06BA68:
    JSL.L CODE_FL_06CA28          ;$06BA68 |
    JML.L CODE_FL_D03ABB          ;$06BA6C |

CODE_06BA70:
    JSL.L CODE_FL_06BA8F          ;$06BA70 |
    LDA.W #$003A                  ;$06BA74 |
    JSL.L PlaySFX                 ;$06BA77 |
    LDY.B $39                     ;$06BA7B |
    LDA.W #$0008                  ;$06BA7D |
    JSL.L CODE_FL_06CA28          ;$06BA80 |
    LDA.W #$BCAF                  ;$06BA84 |
    STA.W Obj_ScriptAddress,Y     ;$06BA87 |
    TYX                           ;$06BA8A |
    STZ.W Obj_ScriptTimer,X       ;$06BA8B |

CODE_06BA8E:
    RTL                           ;$06BA8E |

CODE_FL_06BA8F:
    LDX.W $7709                   ;$06BA8F |
    BEQ CODE_06BACE               ;$06BA92 |
    db $BC,$6E,$6B,$F0,$35,$10,$17,$A4;$06BA94 |
    db $39,$B9,$92,$68,$CD,$66,$33,$90;$06BA9C |
    db $29,$A4,$39,$A9,$F8,$FF,$22,$5A;$06BAA4 |
    db $C8,$06,$90,$1E,$80,$19,$A4,$39;$06BAAC |
    db $B9,$92,$68,$30,$12,$CD,$64,$33;$06BAB4 |
    db $F0,$02,$B0,$0E,$A4,$39,$A9,$08;$06BABC |
    db $00,$22,$00,$C8,$06,$90,$03,$EE;$06BAC4 |
    db $7B,$75                    ;$06BACC |

CODE_06BACE:
    LDY.B $39                     ;$06BACE |
    RTL                           ;$06BAD0 |

CODE_FN_06BAD1:
    LDA.W $757B                   ;$06BAD1 |
    BNE CODE_06BAF9               ;$06BAD4 |
    LDA.W $7579                   ;$06BAD6 |
    BEQ CODE_06BAE5               ;$06BAD9 |
    LDA.W Obj_YPositionMirror,Y   ;$06BADB |
    BMI CODE_06BAE5               ;$06BADE |
    CMP.W Room_Size_Y             ;$06BAE0 |
    BCS CODE_06BAF9               ;$06BAE3 |

CODE_06BAE5:
    LDA.W Wheelie_Rider           ;$06BAE5 |
    BNE CODE_06BAFF               ;$06BAE8 |
    TYX                           ;$06BAEA |
    DEC.W Obj_VAR3,X              ;$06BAEB |
    BMI CODE_06BAFF               ;$06BAEE |
    LDX.W #$0002                  ;$06BAF0 |
    LDA.W AbilityTable,X          ;$06BAF3 |
    BNE CODE_06BAFF               ;$06BAF6 |
    RTS                           ;$06BAF8 |

CODE_06BAF9:
    LDA.W #$FFFF                  ;$06BAF9 |
    STA.W Obj_Pose,Y              ;$06BAFC |

CODE_06BAFF:
    PLA                           ;$06BAFF |
    STZ.W $7579                   ;$06BB00 |
    STZ.W $757B                   ;$06BB03 |
    LDA.W #$C60F                  ;$06BB06 |
    LDX.W #$0006                  ;$06BB09 |
    JSL.L CODE_FL_00E80F          ;$06BB0C |
    RTL                           ;$06BB10 |

CODE_FL_06BB11:
    JSL.L CODE_FL_06C945          ;$06BB11 |
    JSL.L CODE_FL_06C701          ;$06BB15 |
    PHP                           ;$06BB19 |
    BNE CODE_06BB1E               ;$06BB1A |
    STZ.B DSP_EVOLL               ;$06BB1C |

CODE_06BB1E:
    BCS CODE_06BB22               ;$06BB1E |
    STZ.B $2A                     ;$06BB20 |

CODE_06BB22:
    LDX.B $2A                     ;$06BB22 |
    LDA.B DSP_EVOLL               ;$06BB24 |
    JSR.W CODE_FN_06BBB9          ;$06BB26 |
    BCS UNREACH_06BB40            ;$06BB29 |
    LDA.W $33B4                   ;$06BB2B |
    BNE UNREACH_06BB40            ;$06BB2E |
    PLP                           ;$06BB30 |
    PHP                           ;$06BB31 |
    BCC CODE_06BB3D               ;$06BB32 |
    LDA.W Obj_VAR1,Y              ;$06BB34 |
    EOR.W #$8000                  ;$06BB37 |
    STA.W Obj_VAR1,Y              ;$06BB3A |

CODE_06BB3D:
    PLP                           ;$06BB3D |
    CLC                           ;$06BB3E |
    RTL                           ;$06BB3F |

UNREACH_06BB40:
    db $9C,$79,$75,$90,$16,$22,$BB,$3A;$06BB40 |
    db $D0,$9C,$79,$75,$A9,$CF,$AF,$99;$06BB48 |
    db $3C,$63,$A9,$06,$00,$99,$B6,$63;$06BB50 |
    db $28,$38,$6B,$A9,$52,$C6,$99,$9E;$06BB58 |
    db $67,$28,$38,$6B            ;$06BB60 |

CODE_FL_06BB64:
    LDX.W #$0008                  ;$06BB64 |
    LDY.W #$0008                  ;$06BB67 |
    JSL.L CODE_FL_06C701          ;$06BB6A |
    PHP                           ;$06BB6E |
    BNE CODE_06BB73               ;$06BB6F |
    STZ.B DSP_EVOLL               ;$06BB71 |

CODE_06BB73:
    BCS CODE_06BB77               ;$06BB73 |
    STZ.B $2A                     ;$06BB75 |

CODE_06BB77:
    LDX.B $2A                     ;$06BB77 |
    LDA.B DSP_EVOLL               ;$06BB79 |
    JSR.W CODE_FN_06BBB9          ;$06BB7B |
    BCS CODE_06BB95               ;$06BB7E |
    LDA.W $33B4                   ;$06BB80 |
    BNE CODE_06BB95               ;$06BB83 |
    PLP                           ;$06BB85 |
    PHP                           ;$06BB86 |
    BCC CODE_06BB92               ;$06BB87 |
    LDA.W Obj_VAR1,Y              ;$06BB89 |
    EOR.W #$8000                  ;$06BB8C |
    STA.W Obj_VAR1,Y              ;$06BB8F |

CODE_06BB92:
    PLP                           ;$06BB92 |
    CLC                           ;$06BB93 |
    RTL                           ;$06BB94 |

CODE_06BB95:
    STZ.W $7579                   ;$06BB95 |
    BCC CODE_06BBB0               ;$06BB98 |
    JSL.L CODE_FL_D03ABB          ;$06BB9A |
    STZ.W $7579                   ;$06BB9E |
    LDA.W #$AFCF                  ;$06BBA1 |
    STA.W Obj_TickCallbackAddr,Y  ;$06BBA4 |
    LDA.W #$0006                  ;$06BBA7 |
    STA.W Obj_TickCallbackBank,Y  ;$06BBAA |
    PLP                           ;$06BBAD |
    SEC                           ;$06BBAE |
    RTL                           ;$06BBAF |

CODE_06BBB0:
    LDA.W #$C6A1                  ;$06BBB0 |
    STA.W Obj_ScriptAddress,Y     ;$06BBB3 |
    PLP                           ;$06BBB6 |
    SEC                           ;$06BBB7 |
    RTL                           ;$06BBB8 |

CODE_FN_06BBB9:
    CPX.W #$0002                  ;$06BBB9 |
    BEQ CODE_06BBD9               ;$06BBBC |
    CPX.W #$0003                  ;$06BBBE |
    BEQ CODE_06BBD9               ;$06BBC1 |
    CPX.W #$0004                  ;$06BBC3 |
    BEQ CODE_06BBD9               ;$06BBC6 |
    CMP.W #$0002                  ;$06BBC8 |
    BEQ CODE_06BBD9               ;$06BBCB |
    CMP.W #$0003                  ;$06BBCD |
    BEQ CODE_06BBD9               ;$06BBD0 |
    CMP.W #$0004                  ;$06BBD2 |
    BEQ CODE_06BBD9               ;$06BBD5 |
    CLC                           ;$06BBD7 |
    RTS                           ;$06BBD8 |

CODE_06BBD9:
    SEC                           ;$06BBD9 |
    RTS                           ;$06BBDA |

CODE_FL_06BBDB:
    LDA.W #$0008                  ;$06BBDB |
    STA.W $34DB                   ;$06BBDE |
    STA.W $34DD                   ;$06BBE1 |
    LDY.B $39                     ;$06BBE4 |
    LDA.W Obj_XPositionMirror,Y   ;$06BBE6 |
    STA.W $34FF                   ;$06BBE9 |
    LDA.W Obj_YPositionMirror,Y   ;$06BBEC |
    STA.W $3501                   ;$06BBEF |
    LDA.W #$0000                  ;$06BBF2 |
    STA.W $34DF                   ;$06BBF5 |
    STA.W $34E1                   ;$06BBF8 |
    STA.W $34E3                   ;$06BBFB |
    JSL.L CODE_FL_058885          ;$06BBFE |
    BCC CODE_06BC1A               ;$06BC02 |
    CPX.W #$0012                  ;$06BC04 |
    BNE CODE_06BC1A               ;$06BC07 |
    LDA.W #$BC5B                  ;$06BC09 |
    STA.W Obj_VAR6,Y              ;$06BC0C |
    LDA.W #$4000                  ;$06BC0F |
    ORA.W #$0006                  ;$06BC12 |
    STA.W Obj_VAR7,Y              ;$06BC15 |
    PLA                           ;$06BC18 |
    PLA                           ;$06BC19 |

CODE_06BC1A:
    RTL                           ;$06BC1A |

CODE_FL_06BC1B:
    LDA.W #$0008                  ;$06BC1B |
    STA.W $34DB                   ;$06BC1E |
    STA.W $34DD                   ;$06BC21 |
    LDY.B $39                     ;$06BC24 |
    LDA.W Obj_XPositionMirror,Y   ;$06BC26 |
    STA.W $34FF                   ;$06BC29 |
    LDA.W Obj_YPositionMirror,Y   ;$06BC2C |
    STA.W $3501                   ;$06BC2F |
    LDA.W #$0000                  ;$06BC32 |
    STA.W $34DF                   ;$06BC35 |
    STA.W $34E1                   ;$06BC38 |
    STA.W $34E3                   ;$06BC3B |
    JSL.L CODE_FL_058885          ;$06BC3E |
    BCC CODE_06BC5A               ;$06BC42 |
    CPX.W #$0012                  ;$06BC44 |
    BNE CODE_06BC5A               ;$06BC47 |
    LDA.W #$BC5B                  ;$06BC49 |
    STA.W Obj_VAR6,Y              ;$06BC4C |
    LDA.W #$4000                  ;$06BC4F |
    ORA.W #$0006                  ;$06BC52 |
    STA.W Obj_VAR7,Y              ;$06BC55 |
    PLA                           ;$06BC58 |
    PLA                           ;$06BC59 |

CODE_06BC5A:
    RTL                           ;$06BC5A |
    LDX.W Obj_VAR9,Y              ;$06BC5B |
    JMP.W (DATA8_06BC61,X)        ;$06BC5E |

DATA8_06BC61:
    db $65,$BC                    ;$06BC61 |
    db $65,$BC                    ;$06BC63 |
    LDA.W Current_SubGame         ;$06BC65 |
    CMP.W #$0005                  ;$06BC68 |
    BNE CODE_06BC7F               ;$06BC6B |
    LDA.W Obj_VAR5,Y              ;$06BC6D |
    CMP.W #$0000                  ;$06BC70 |
    BEQ UNREACH_06BC7A            ;$06BC73 |
    CMP.W #$0003                  ;$06BC75 |
    BNE CODE_06BC7F               ;$06BC78 |

UNREACH_06BC7A:
    db $A9,$00,$00,$80,$07        ;$06BC7A |

CODE_06BC7F:
    LDA.W Obj_VAR0,Y              ;$06BC7F |
    LSR A                         ;$06BC82 |
    ORA.W #$8000                  ;$06BC83 |
    JSL.L CODE_FL_05972C          ;$06BC86 |
    STZ.W $7579                   ;$06BC8A |
    JML.L DestroyUsedObject       ;$06BC8D |

CODE_JP_06BC91:
    LDA.W #$01E0                  ;$06BC91 |
    STA.W Obj_VAR3,Y              ;$06BC94 |
    LDA.W #$BA1B                  ;$06BC97 |
    LDX.W #$0006                  ;$06BC9A |
    JSL.L CODE_FL_00E1B7          ;$06BC9D |
    LDA.W #$9AEA                  ;$06BCA1 |
    LDX.W #$00C5                  ;$06BCA4 |
    JSL.L CODE_FL_00E1CC          ;$06BCA7 |
    JSL.L CODE_FL_06C9B8          ;$06BCAB |
    JSL.L CODE_FL_06C9C9          ;$06BCAF |

CODE_JP_06BCB3:
    JSL.L CODE_FL_06C9F2          ;$06BCB3 |
    JSL.L CODE_FL_00E091          ;$06BCB7 |
    JMP.W CODE_JP_06BCB3          ;$06BCBB |
    db $22,$BF,$E1,$00,$A9,$00,$01,$A2;$06BCBE |
    db $00,$00,$22,$50,$E6,$00,$A9,$00;$06BCC6 |
    db $FE,$A2,$10,$00,$22,$48,$E6,$00;$06BCCE |
    db $22,$03,$E1,$00,$4C,$0F,$C6,$A9;$06BCD6 |
    db $CA,$B9,$A2,$06,$00,$22,$B7,$E1;$06BCDE |
    db $00,$80,$C2                ;$06BCE6 |
    LDA.W #$00E0                  ;$06BCE9 |
    LDX.W #$FCE0                  ;$06BCEC |
    JSL.L CODE_FL_00E539          ;$06BCEF |
    LDA.W #$0020                  ;$06BCF3 |
    STA.W Obj_YAcceleration,Y     ;$06BCF6 |

CODE_JP_06BCF9:
    LDA.W #$036C                  ;$06BCF9 |
    JSL.L CODE_FL_00E22A          ;$06BCFC |
    LDA.W #$0003                  ;$06BD00 |
    JSL.L CODE_FL_00E269          ;$06BD03 |
    LDA.W #$0003                  ;$06BD07 |
    JSL.L CODE_FL_00E269          ;$06BD0A |
    LDA.W #$0003                  ;$06BD0E |
    JSL.L CODE_FL_00E269          ;$06BD11 |
    JMP.W CODE_JP_06BCF9          ;$06BD15 |
    LDA.W #$0040                  ;$06BD18 |
    LDX.W #$FE40                  ;$06BD1B |
    JSL.L CODE_FL_00E539          ;$06BD1E |
    LDA.W #$B8BE                  ;$06BD22 |
    LDX.W #$0006                  ;$06BD25 |
    JSL.L CODE_FL_00E1B7          ;$06BD28 |
    BRA CODE_06BD52               ;$06BD2C |
    LDA.W #$B92E                  ;$06BD2E |
    LDX.W #$0006                  ;$06BD31 |
    JSL.L CODE_FL_00E1B7          ;$06BD34 |
    JSL.L CODE_FL_00E47A          ;$06BD38 |
    BRA CODE_06BD52               ;$06BD3C |
    LDA.W #$B8BE                  ;$06BD3E |
    LDX.W #$0006                  ;$06BD41 |
    JSL.L CODE_FL_00E1B7          ;$06BD44 |
    JSL.L CODE_FL_00E465          ;$06BD48 |
    LDA.W #$0020                  ;$06BD4C |
    STA.W Obj_YAcceleration,Y     ;$06BD4F |

CODE_06BD52:
    LDA.W #$006C                  ;$06BD52 |
    JSL.L CODE_FL_00E1F7          ;$06BD55 |

CODE_06BD59:
    JSL.L CODE_FL_00E091          ;$06BD59 |
    BRA CODE_06BD59               ;$06BD5D |
    LDA.W #$00C0                  ;$06BD5F |
    LDX.W #$FA00                  ;$06BD62 |
    JSL.L CODE_FL_00E539          ;$06BD65 |
    LDA.W #$0040                  ;$06BD69 |
    STA.W Obj_YAcceleration,Y     ;$06BD6C |

CODE_JP_06BD6F:
    LDA.W #$031E                  ;$06BD6F |
    JSL.L CODE_FL_00E22A          ;$06BD72 |
    LDA.W #$0003                  ;$06BD76 |
    JSL.L CODE_FL_00E269          ;$06BD79 |
    LDA.W #$0003                  ;$06BD7D |
    JSL.L CODE_FL_00E269          ;$06BD80 |
    LDA.W #$0003                  ;$06BD84 |
    JSL.L CODE_FL_00E269          ;$06BD87 |
    LDA.W #$0003                  ;$06BD8B |
    JSL.L CODE_FL_00E269          ;$06BD8E |
    LDA.W #$0003                  ;$06BD92 |
    JSL.L CODE_FL_00E269          ;$06BD95 |
    LDA.W #$0003                  ;$06BD99 |
    JSL.L CODE_FL_00E269          ;$06BD9C |
    LDA.W #$0003                  ;$06BDA0 |
    JSL.L CODE_FL_00E269          ;$06BDA3 |
    JMP.W CODE_JP_06BD6F          ;$06BDA7 |
    LDA.W #$0040                  ;$06BDAA |
    LDX.W #$FB00                  ;$06BDAD |
    JSL.L CODE_FL_00E539          ;$06BDB0 |
    LDA.W #$B8BE                  ;$06BDB4 |
    LDX.W #$0006                  ;$06BDB7 |
    JSL.L CODE_FL_00E1B7          ;$06BDBA |
    LDA.W #$0040                  ;$06BDBE |
    STA.W Obj_YAcceleration,Y     ;$06BDC1 |

CODE_JP_06BDC4:
    LDA.W #$011E                  ;$06BDC4 |
    JSL.L CODE_FL_00E22A          ;$06BDC7 |
    LDA.W #$0001                  ;$06BDCB |
    JSL.L CODE_FL_00E269          ;$06BDCE |
    LDA.W #$0001                  ;$06BDD2 |
    JSL.L CODE_FL_00E269          ;$06BDD5 |
    LDA.W #$0001                  ;$06BDD9 |
    JSL.L CODE_FL_00E269          ;$06BDDC |
    LDA.W #$0001                  ;$06BDE0 |
    JSL.L CODE_FL_00E269          ;$06BDE3 |
    LDA.W #$0001                  ;$06BDE7 |
    JSL.L CODE_FL_00E269          ;$06BDEA |
    LDA.W #$0001                  ;$06BDEE |
    JSL.L CODE_FL_00E269          ;$06BDF1 |
    LDA.W #$0001                  ;$06BDF5 |
    JSL.L CODE_FL_00E269          ;$06BDF8 |
    JMP.W CODE_JP_06BDC4          ;$06BDFC |
    LDA.W #$B92E                  ;$06BDFF |
    LDX.W #$0006                  ;$06BE02 |
    JSL.L CODE_FL_00E1B7          ;$06BE05 |
    JSL.L CODE_FL_00E47A          ;$06BE09 |
    BRA CODE_06BE23               ;$06BE0D |
    db $A9,$BE,$B8,$A2,$06,$00,$22,$B7;$06BE0F |
    db $E1,$00                    ;$06BE17 |
    JSL.L CODE_FL_00E465          ;$06BE19 |
    LDA.W #$0040                  ;$06BE1D |
    STA.W Obj_YAcceleration,Y     ;$06BE20 |

CODE_06BE23:
    LDA.W #$0022                  ;$06BE23 |
    JSL.L CODE_FL_00E1F7          ;$06BE26 |

CODE_06BE2A:
    JSL.L CODE_FL_00E091          ;$06BE2A |
    BRA CODE_06BE2A               ;$06BE2E |
    db $A9,$E0,$00,$A2,$E0,$FC,$22,$39;$06BE30 |
    db $E5,$00,$A9,$20,$00,$99,$DC,$6C;$06BE38 |
    db $A9,$5C,$02,$22,$2A,$E2,$00,$A9;$06BE40 |
    db $02,$00,$22,$69,$E2,$00,$A9,$02;$06BE48 |
    db $00,$22,$69,$E2,$00,$A9,$02,$00;$06BE50 |
    db $22,$69,$E2,$00,$A9,$02,$00,$22;$06BE58 |
    db $69,$E2,$00,$A9,$02,$00,$22,$69;$06BE60 |
    db $E2,$00,$A9,$02,$00,$22,$69,$E2;$06BE68 |
    db $00,$A9,$02,$00,$22,$69,$E2,$00;$06BE70 |
    db $4C,$40,$BE,$A9,$40,$00,$A2,$40;$06BE78 |
    db $FE,$22,$39,$E5,$00,$A9,$BE,$B8;$06BE80 |
    db $A2,$06,$00,$22,$B7,$E1,$00,$A9;$06BE88 |
    db $20,$00,$99,$DC,$6C,$A9,$5C,$03;$06BE90 |
    db $22,$2A,$E2,$00,$A9,$03,$00,$22;$06BE98 |
    db $69,$E2,$00,$A9,$03,$00,$22,$69;$06BEA0 |
    db $E2,$00,$A9,$03,$00,$22,$69,$E2;$06BEA8 |
    db $00,$A9,$03,$00,$22,$69,$E2,$00;$06BEB0 |
    db $A9,$03,$00,$22,$69,$E2,$00,$A9;$06BEB8 |
    db $03,$00,$22,$69,$E2,$00,$A9,$03;$06BEC0 |
    db $00,$22,$69,$E2,$00,$4C,$95,$BE;$06BEC8 |
    db $A9,$2E,$B9,$A2,$06,$00,$22,$B7;$06BED0 |
    db $E1,$00,$22,$7A,$E4,$00,$80,$14;$06BED8 |
    db $A9,$BE,$B8,$A2,$06,$00,$22,$B7;$06BEE0 |
    db $E1,$00,$22,$65,$E4,$00,$A9,$20;$06BEE8 |
    db $00,$99,$DC,$6C,$A9,$66,$00,$22;$06BEF0 |
    db $F7,$E1,$00,$22,$91,$E0,$00,$80;$06BEF8 |
    db $FA,$A9,$08,$01,$A2,$00,$FB,$22;$06BF00 |
    db $39,$E5,$00,$A9,$40,$00,$99,$DC;$06BF08 |
    db $6C,$A9,$74,$01,$22,$2A,$E2,$00;$06BF10 |
    db $A9,$01,$00,$22,$69,$E2,$00,$A9;$06BF18 |
    db $01,$00,$22,$69,$E2,$00,$A9,$01;$06BF20 |
    db $00,$22,$69,$E2,$00,$A9,$01,$00;$06BF28 |
    db $22,$69,$E2,$00,$A9,$01,$00,$22;$06BF30 |
    db $69,$E2,$00,$A9,$01,$00,$22,$69;$06BF38 |
    db $E2,$00,$A9,$01,$00,$22,$69,$E2;$06BF40 |
    db $00,$A9,$01,$00,$22,$69,$E2,$00;$06BF48 |
    db $A9,$01,$00,$22,$69,$E2,$00,$A9;$06BF50 |
    db $01,$00,$22,$69,$E2,$00,$A9,$01;$06BF58 |
    db $00,$22,$69,$E2,$00,$A9,$01,$00;$06BF60 |
    db $22,$69,$E2,$00,$A9,$01,$00,$22;$06BF68 |
    db $69,$E2,$00,$4C,$11,$BF,$A9,$40;$06BF70 |
    db $00,$A2,$00,$FD,$22,$39,$E5,$00;$06BF78 |
    db $A9,$BE,$B8,$A2,$06,$00,$22,$B7;$06BF80 |
    db $E1,$00,$80,$1E            ;$06BF88 |
    LDA.W #$B92E                  ;$06BF8C |
    LDX.W #$0006                  ;$06BF8F |
    JSL.L CODE_FL_00E1B7          ;$06BF92 |
    JSL.L CODE_FL_00E47A          ;$06BF96 |
    BRA CODE_06BFB0               ;$06BF9A |
    db $A9,$BE,$B8,$A2,$06,$00,$22,$B7;$06BF9C |
    db $E1,$00                    ;$06BFA4 |
    JSL.L CODE_FL_00E465          ;$06BFA6 |
    LDA.W #$0040                  ;$06BFAA |
    STA.W Obj_YAcceleration,Y     ;$06BFAD |

CODE_06BFB0:
    LDA.W #$0074                  ;$06BFB0 |
    JSL.L CODE_FL_00E1F7          ;$06BFB3 |

CODE_06BFB7:
    JSL.L CODE_FL_00E091          ;$06BFB7 |
    BRA CODE_06BFB7               ;$06BFBB |
    LDA.W #$0080                  ;$06BFBD |
    LDX.W #$FD80                  ;$06BFC0 |
    JSL.L CODE_FL_00E539          ;$06BFC3 |
    BRA CODE_06BFFD               ;$06BFC7 |
    LDA.W #$0040                  ;$06BFC9 |
    LDX.W #$FF00                  ;$06BFCC |
    JSL.L CODE_FL_00E539          ;$06BFCF |
    LDA.W #$B8BE                  ;$06BFD3 |
    LDX.W #$0006                  ;$06BFD6 |
    JSL.L CODE_FL_00E1B7          ;$06BFD9 |
    BRA CODE_06BFFD               ;$06BFDD |
    LDA.W #$B92E                  ;$06BFDF |
    LDX.W #$0006                  ;$06BFE2 |
    JSL.L CODE_FL_00E1B7          ;$06BFE5 |
    JSL.L CODE_FL_00E47A          ;$06BFE9 |
    BRA CODE_06C003               ;$06BFED |
    db $A9,$BE,$B8,$A2,$06,$00,$22,$B7;$06BFEF |
    db $E1,$00                    ;$06BFF7 |
    JSL.L CODE_FL_00E465          ;$06BFF9 |

CODE_06BFFD:
    LDA.W #$0014                  ;$06BFFD |
    STA.W Obj_YAcceleration,Y     ;$06C000 |

CODE_06C003:
    LDA.W #$0000                  ;$06C003 |
    JSL.L CODE_FL_00E1F7          ;$06C006 |

CODE_06C00A:
    JSL.L CODE_FL_00E091          ;$06C00A |
    BRA CODE_06C00A               ;$06C00E |
    db $A9,$80,$00,$A2,$80,$FC,$22,$39;$06C010 |
    db $E5,$00,$A9,$28,$00,$99,$DC,$6C;$06C018 |
    db $A9,$04,$00,$22,$F7,$E1,$00,$22;$06C020 |
    db $91,$E0,$00,$80,$FA,$A9,$40,$00;$06C028 |
    db $A2,$40,$FD,$22,$39,$E5,$00,$A9;$06C030 |
    db $28,$00,$99,$DC,$6C,$A9,$BE,$B8;$06C038 |
    db $A2,$06,$00,$22,$B7,$E1,$00,$A9;$06C040 |
    db $06,$00,$22,$F7,$E1,$00,$22,$91;$06C048 |
    db $E0,$00,$80,$FA,$A9,$2E,$B9,$A2;$06C050 |
    db $06,$00,$22,$B7,$E1,$00,$22,$7A;$06C058 |
    db $E4,$00,$80,$14,$A9,$BE,$B8,$A2;$06C060 |
    db $06,$00,$22,$B7,$E1,$00,$22,$65;$06C068 |
    db $E4,$00,$A9,$28,$00,$99,$DC,$6C;$06C070 |
    db $A9,$08,$00,$22,$F7,$E1,$00,$22;$06C078 |
    db $91,$E0,$00,$80,$FA        ;$06C080 |
    LDA.W #$0200                  ;$06C085 |
    LDX.W #$0000                  ;$06C088 |
    JSL.L CODE_FL_00E539          ;$06C08B |
    LDA.W #$FFF2                  ;$06C08F |
    LDX.W #$FFE8                  ;$06C092 |
    JSL.L CODE_FL_00E5CE          ;$06C095 |
    LDA.W #$1C1C                  ;$06C099 |
    JSL.L CODE_FL_00E22A          ;$06C09C |
    LDA.W #$B8BE                  ;$06C0A0 |
    LDX.W #$0006                  ;$06C0A3 |
    JSL.L CODE_FL_00E1B7          ;$06C0A6 |
    JSL.L CODE_FL_00E465          ;$06C0AA |
    BRA CODE_06C0CE               ;$06C0AE |
    LDA.W #$B92E                  ;$06C0B0 |
    LDX.W #$0006                  ;$06C0B3 |
    JSL.L CODE_FL_00E1B7          ;$06C0B6 |
    JSL.L CODE_FL_00E47A          ;$06C0BA |
    BRA CODE_06C0D4               ;$06C0BE |
    db $A9,$BE,$B8,$A2,$06,$00,$22,$B7;$06C0C0 |
    db $E1,$00                    ;$06C0C8 |
    JSL.L CODE_FL_00E465          ;$06C0CA |

CODE_06C0CE:
    LDA.W #$0020                  ;$06C0CE |
    STA.W Obj_YAcceleration,Y     ;$06C0D1 |

CODE_06C0D4:
    LDA.W #$001C                  ;$06C0D4 |
    JSL.L CODE_FL_00E1F7          ;$06C0D7 |

CODE_06C0DB:
    JSL.L CODE_FL_00E091          ;$06C0DB |
    BRA CODE_06C0DB               ;$06C0DF |
    LDA.W #$0100                  ;$06C0E1 |
    LDX.W #$F900                  ;$06C0E4 |
    JSL.L CODE_FL_00E539          ;$06C0E7 |
    LDA.W #$0050                  ;$06C0EB |
    STA.W Obj_YAcceleration,Y     ;$06C0EE |

CODE_JP_06C0F1:
    LDA.W #$040A                  ;$06C0F1 |
    JSL.L CODE_FL_00E22A          ;$06C0F4 |
    LDA.W #$0004                  ;$06C0F8 |
    JSL.L CODE_FL_00E269          ;$06C0FB |
    LDA.W #$0004                  ;$06C0FF |
    JSL.L CODE_FL_00E269          ;$06C102 |
    LDA.W #$0004                  ;$06C106 |
    JSL.L CODE_FL_00E269          ;$06C109 |
    JMP.W CODE_JP_06C0F1          ;$06C10D |
    db $A9,$40,$00,$A2,$00,$FD,$22,$39;$06C110 |
    db $E5,$00,$A9,$BE,$B8,$A2,$06,$00;$06C118 |
    db $22,$B7,$E1,$00,$A9,$50,$00,$99;$06C120 |
    db $DC,$6C,$80,$24,$A9,$2E,$B9,$A2;$06C128 |
    db $06,$00,$22,$B7,$E1,$00,$22,$7A;$06C130 |
    db $E4,$00,$80,$14,$A9,$BE,$B8,$A2;$06C138 |
    db $06,$00,$22,$B7,$E1,$00,$22,$65;$06C140 |
    db $E4,$00,$A9,$50,$00,$99,$DC,$6C;$06C148 |
    db $A9,$12,$00,$22,$F7,$E1,$00,$22;$06C150 |
    db $91,$E0,$00,$80,$FA        ;$06C158 |
    LDA.W #$0050                  ;$06C15D |
    LDX.W #$FE60                  ;$06C160 |
    JSL.L CODE_FL_00E539          ;$06C163 |
    LDA.W #$000A                  ;$06C167 |
    STA.W Obj_YAcceleration,Y     ;$06C16A |
    JMP.W CODE_JP_06C18A          ;$06C16D |
    LDA.W #$0000                  ;$06C170 |
    LDX.W #$FF00                  ;$06C173 |
    JSL.L CODE_FL_00E539          ;$06C176 |
    LDA.W #$B8BE                  ;$06C17A |
    LDX.W #$0006                  ;$06C17D |
    JSL.L CODE_FL_00E1B7          ;$06C180 |
    LDA.W #$000A                  ;$06C184 |
    STA.W Obj_YAcceleration,Y     ;$06C187 |

CODE_JP_06C18A:
    LDA.W #$0214                  ;$06C18A |
    JSL.L CODE_FL_00E22A          ;$06C18D |
    LDA.W #$0002                  ;$06C191 |
    JSL.L CODE_FL_00E269          ;$06C194 |
    JMP.W CODE_JP_06C18A          ;$06C198 |
    LDA.W #$B92E                  ;$06C19B |
    LDX.W #$0006                  ;$06C19E |
    JSL.L CODE_FL_00E1B7          ;$06C1A1 |
    JSL.L CODE_FL_00E47A          ;$06C1A5 |
    BRA CODE_06C1B9               ;$06C1A9 |
    db $A9,$BE,$B8,$A2,$06,$00,$22,$B7;$06C1AB |
    db $E1,$00                    ;$06C1B3 |
    JSL.L CODE_FL_00E465          ;$06C1B5 |

CODE_06C1B9:
    LDA.W #$000A                  ;$06C1B9 |
    STA.W Obj_YAcceleration,Y     ;$06C1BC |

CODE_JP_06C1BF:
    LDA.W #$0414                  ;$06C1BF |
    JSL.L CODE_FL_00E22A          ;$06C1C2 |
    LDA.W #$0003                  ;$06C1C6 |
    JSL.L CODE_FL_00E269          ;$06C1C9 |
    JMP.W CODE_JP_06C1BF          ;$06C1CD |
    LDA.W #$0100                  ;$06C1D0 |
    LDX.W #$F800                  ;$06C1D3 |
    JSL.L CODE_FL_00E539          ;$06C1D6 |
    LDA.W #$00D0                  ;$06C1DA |
    STA.W Obj_YAcceleration,Y     ;$06C1DD |
    LDA.W #$0018                  ;$06C1E0 |
    JSL.L CODE_FL_00E1F7          ;$06C1E3 |

CODE_06C1E7:
    JSL.L CODE_FL_00E091          ;$06C1E7 |
    BRA CODE_06C1E7               ;$06C1EB |
    LDA.W #$0000                  ;$06C1ED |
    LDX.W #$FD00                  ;$06C1F0 |
    JSL.L CODE_FL_00E539          ;$06C1F3 |
    LDA.W #$B8BE                  ;$06C1F7 |
    LDX.W #$0006                  ;$06C1FA |
    JSL.L CODE_FL_00E1B7          ;$06C1FD |
    BRA CODE_06C221               ;$06C201 |
    db $A9,$2E,$B9,$A2,$06,$00,$22,$B7;$06C203 |
    db $E1,$00,$22,$7A,$E4,$00,$80,$14;$06C20B |
    db $A9,$BE,$B8,$A2,$06,$00,$22,$B7;$06C213 |
    db $E1,$00,$22,$65,$E4,$00    ;$06C21B |

CODE_06C221:
    LDA.W #$00D0                  ;$06C221 |
    STA.W Obj_YAcceleration,Y     ;$06C224 |
    LDA.W #$001A                  ;$06C227 |
    JSL.L CODE_FL_00E1F7          ;$06C22A |

CODE_06C22E:
    JSL.L CODE_FL_00E091          ;$06C22E |
    BRA CODE_06C22E               ;$06C232 |
    LDA.W #$0080                  ;$06C234 |
    LDX.W #$FC80                  ;$06C237 |
    JSL.L CODE_FL_00E539          ;$06C23A |
    BRA CODE_06C274               ;$06C23E |
    LDA.W #$0040                  ;$06C240 |
    LDX.W #$FD40                  ;$06C243 |
    JSL.L CODE_FL_00E539          ;$06C246 |
    LDA.W #$B8BE                  ;$06C24A |
    LDX.W #$0006                  ;$06C24D |
    JSL.L CODE_FL_00E1B7          ;$06C250 |
    BRA CODE_06C274               ;$06C254 |
    LDA.W #$B92E                  ;$06C256 |
    LDX.W #$0006                  ;$06C259 |
    JSL.L CODE_FL_00E1B7          ;$06C25C |
    JSL.L CODE_FL_00E47A          ;$06C260 |
    BRA CODE_06C27A               ;$06C264 |
    db $A9,$BE,$B8,$A2,$06,$00,$22,$B7;$06C266 |
    db $E1,$00                    ;$06C26E |
    JSL.L CODE_FL_00E465          ;$06C270 |

CODE_06C274:
    LDA.W #$0028                  ;$06C274 |
    STA.W Obj_YAcceleration,Y     ;$06C277 |

CODE_06C27A:
    LDA.W #$0002                  ;$06C27A |
    JSL.L CODE_FL_00E1F7          ;$06C27D |

CODE_06C281:
    JSL.L CODE_FL_00E091          ;$06C281 |
    BRA CODE_06C281               ;$06C285 |
    LDA.W #$00A0                  ;$06C287 |
    LDX.W #$FC00                  ;$06C28A |
    JSL.L CODE_FL_00E539          ;$06C28D |
    LDA.W #$0020                  ;$06C291 |
    STA.W Obj_YAcceleration,Y     ;$06C294 |

CODE_JP_06C297:
    LDA.W #$0150                  ;$06C297 |
    JSL.L CODE_FL_00E22A          ;$06C29A |
    LDA.W #$0001                  ;$06C29E |
    JSL.L CODE_FL_00E269          ;$06C2A1 |
    LDA.W #$0001                  ;$06C2A5 |
    JSL.L CODE_FL_00E269          ;$06C2A8 |
    LDA.W #$0001                  ;$06C2AC |
    JSL.L CODE_FL_00E269          ;$06C2AF |
    LDA.W #$0001                  ;$06C2B3 |
    JSL.L CODE_FL_00E269          ;$06C2B6 |
    LDA.W #$0001                  ;$06C2BA |
    JSL.L CODE_FL_00E269          ;$06C2BD |
    JMP.W CODE_JP_06C297          ;$06C2C1 |
    db $A9,$40,$00,$A2,$80,$FD,$22,$39;$06C2C4 |
    db $E5,$00,$A9,$BE,$B8,$A2,$06,$00;$06C2CC |
    db $22,$B7,$E1,$00,$A9,$20,$00,$99;$06C2D4 |
    db $DC,$6C,$A9,$52,$00,$22,$F7,$E1;$06C2DC |
    db $00,$22,$91,$E0,$00,$80,$FA;$06C2E4 |
    LDA.W #$B92E                  ;$06C2EB |
    LDX.W #$0006                  ;$06C2EE |
    JSL.L CODE_FL_00E1B7          ;$06C2F1 |
    JSL.L CODE_FL_00E47A          ;$06C2F5 |
    BRA CODE_06C30F               ;$06C2F9 |
    LDA.W #$B8BE                  ;$06C2FB |
    LDX.W #$0006                  ;$06C2FE |
    JSL.L CODE_FL_00E1B7          ;$06C301 |
    JSL.L CODE_FL_00E465          ;$06C305 |
    LDA.W #$0020                  ;$06C309 |
    STA.W Obj_YAcceleration,Y     ;$06C30C |

CODE_06C30F:
    LDA.W #$0050                  ;$06C30F |
    JSL.L CODE_FL_00E1F7          ;$06C312 |

CODE_06C316:
    JSL.L CODE_FL_00E091          ;$06C316 |
    BRA CODE_06C316               ;$06C31A |
    LDA.W #$00C0                  ;$06C31C |
    LDX.W #$FA00                  ;$06C31F |
    JSL.L CODE_FL_00E539          ;$06C322 |
    LDA.W #$0040                  ;$06C326 |
    STA.W Obj_YAcceleration,Y     ;$06C329 |

CODE_JP_06C32C:
    LDA.W #$032E                  ;$06C32C |
    JSL.L CODE_FL_00E22A          ;$06C32F |
    LDA.W #$0003                  ;$06C333 |
    JSL.L CODE_FL_00E269          ;$06C336 |
    LDA.W #$0003                  ;$06C33A |
    JSL.L CODE_FL_00E269          ;$06C33D |
    LDA.W #$0003                  ;$06C341 |
    JSL.L CODE_FL_00E269          ;$06C344 |
    LDA.W #$0003                  ;$06C348 |
    JSL.L CODE_FL_00E269          ;$06C34B |
    LDA.W #$0003                  ;$06C34F |
    JSL.L CODE_FL_00E269          ;$06C352 |
    LDA.W #$0003                  ;$06C356 |
    JSL.L CODE_FL_00E269          ;$06C359 |
    LDA.W #$0003                  ;$06C35D |
    JSL.L CODE_FL_00E269          ;$06C360 |
    JMP.W CODE_JP_06C32C          ;$06C364 |
    LDA.W #$0040                  ;$06C367 |
    LDX.W #$FB00                  ;$06C36A |
    JSL.L CODE_FL_00E539          ;$06C36D |
    LDA.W #$B8BE                  ;$06C371 |
    LDX.W #$0006                  ;$06C374 |
    JSL.L CODE_FL_00E1B7          ;$06C377 |
    LDA.W #$0040                  ;$06C37B |
    STA.W Obj_YAcceleration,Y     ;$06C37E |

CODE_JP_06C381:
    LDA.W #$012E                  ;$06C381 |
    JSL.L CODE_FL_00E22A          ;$06C384 |
    LDA.W #$0001                  ;$06C388 |
    JSL.L CODE_FL_00E269          ;$06C38B |
    LDA.W #$0001                  ;$06C38F |
    JSL.L CODE_FL_00E269          ;$06C392 |
    LDA.W #$0001                  ;$06C396 |
    JSL.L CODE_FL_00E269          ;$06C399 |
    LDA.W #$0001                  ;$06C39D |
    JSL.L CODE_FL_00E269          ;$06C3A0 |
    LDA.W #$0001                  ;$06C3A4 |
    JSL.L CODE_FL_00E269          ;$06C3A7 |
    LDA.W #$0001                  ;$06C3AB |
    JSL.L CODE_FL_00E269          ;$06C3AE |
    LDA.W #$0001                  ;$06C3B2 |
    JSL.L CODE_FL_00E269          ;$06C3B5 |
    JMP.W CODE_JP_06C381          ;$06C3B9 |
    LDA.W #$B92E                  ;$06C3BC |
    LDX.W #$0006                  ;$06C3BF |
    JSL.L CODE_FL_00E1B7          ;$06C3C2 |
    JSL.L CODE_FL_00E47A          ;$06C3C6 |
    BRA CODE_06C3E0               ;$06C3CA |
    db $A9,$BE,$B8,$A2,$06,$00,$22,$B7;$06C3CC |
    db $E1,$00,$22,$65,$E4,$00,$A9,$40;$06C3D4 |
    db $00,$99,$DC,$6C            ;$06C3DC |

CODE_06C3E0:
    LDA.W #$0032                  ;$06C3E0 |
    JSL.L CODE_FL_00E1F7          ;$06C3E3 |

CODE_06C3E7:
    JSL.L CODE_FL_00E091          ;$06C3E7 |
    BRA CODE_06C3E7               ;$06C3EB |
    db $A9,$00,$00,$A2,$00,$FE,$22,$39;$06C3ED |
    db $E5,$00,$80,$34,$A9,$00,$00,$A2;$06C3F5 |
    db $00,$FF,$22,$39,$E5,$00,$A9,$BE;$06C3FD |
    db $B8,$A2,$06,$00,$22,$B7,$E1,$00;$06C405 |
    db $80,$1E,$A9,$2E,$B9,$A2,$06,$00;$06C40D |
    db $22,$B7,$E1,$00,$22,$7A,$E4,$00;$06C415 |
    db $80,$14,$A9,$BE,$B8,$A2,$06,$00;$06C41D |
    db $22,$B7,$E1,$00            ;$06C425 |
    JSL.L CODE_FL_00E465          ;$06C429 |
    LDA.W #$0008                  ;$06C42D |
    STA.W Obj_YAcceleration,Y     ;$06C430 |
    LDA.W #$0090                  ;$06C433 |
    JSL.L CODE_FL_00E1F7          ;$06C436 |

CODE_06C43A:
    JSL.L CODE_FL_00E091          ;$06C43A |
    BRA CODE_06C43A               ;$06C43E |
    LDA.W #$0080                  ;$06C440 |
    LDX.W #$FC80                  ;$06C443 |
    JSL.L CODE_FL_00E539          ;$06C446 |
    LDA.W #$0028                  ;$06C44A |
    STA.W Obj_YAcceleration,Y     ;$06C44D |
    LDA.W #$0098                  ;$06C450 |
    JSL.L CODE_FL_00E1F7          ;$06C453 |

CODE_06C457:
    JSL.L CODE_FL_00E091          ;$06C457 |
    BRA CODE_06C457               ;$06C45B |
    db $A9,$40,$00,$A2,$40,$FD,$22,$39;$06C45D |
    db $E5,$00,$A9,$BE,$B8,$A2,$06,$00;$06C465 |
    db $22,$B7,$E1,$00,$80,$1E,$A9,$2E;$06C46D |
    db $B9,$A2,$06,$00,$22,$B7,$E1,$00;$06C475 |
    db $22,$7A,$E4,$00,$80,$14,$A9,$BE;$06C47D |
    db $B8,$A2,$06,$00,$22,$B7,$E1,$00;$06C485 |
    db $22,$65,$E4,$00,$A9,$28,$00,$99;$06C48D |
    db $DC,$6C,$A9,$9A,$80,$22,$2A,$E2;$06C495 |
    db $00,$A9,$01,$00,$22,$69,$E2,$00;$06C49D |
    db $A9,$01,$00,$22,$69,$E2,$00,$A9;$06C4A5 |
    db $01,$00,$22,$69,$E2,$00,$A9,$01;$06C4AD |
    db $00,$22,$69,$E2,$00,$A9,$01,$00;$06C4B5 |
    db $22,$69,$E2,$00,$4C,$97,$C4;$06C4BD |
    LDA.W #$00C0                  ;$06C4C4 |
    LDX.W #$F800                  ;$06C4C7 |
    JSL.L CODE_FL_00E539          ;$06C4CA |
    LDA.W #$0060                  ;$06C4CE |
    STA.W Obj_YAcceleration,Y     ;$06C4D1 |

CODE_JP_06C4D4:
    LDA.W #$033E                  ;$06C4D4 |
    JSL.L CODE_FL_00E22A          ;$06C4D7 |
    LDA.W #$0003                  ;$06C4DB |
    JSL.L CODE_FL_00E269          ;$06C4DE |
    LDA.W #$0003                  ;$06C4E2 |
    JSL.L CODE_FL_00E269          ;$06C4E5 |
    LDA.W #$0003                  ;$06C4E9 |
    JSL.L CODE_FL_00E269          ;$06C4EC |
    LDA.W #$0003                  ;$06C4F0 |
    JSL.L CODE_FL_00E269          ;$06C4F3 |
    LDA.W #$0003                  ;$06C4F7 |
    JSL.L CODE_FL_00E269          ;$06C4FA |
    LDA.W #$0003                  ;$06C4FE |
    JSL.L CODE_FL_00E269          ;$06C501 |
    LDA.W #$0003                  ;$06C505 |
    JSL.L CODE_FL_00E269          ;$06C508 |
    JMP.W CODE_JP_06C4D4          ;$06C50C |
    LDA.W #$0040                  ;$06C50F |
    LDX.W #$FB00                  ;$06C512 |
    JSL.L CODE_FL_00E539          ;$06C515 |
    LDA.W #$B8BE                  ;$06C519 |
    LDX.W #$0006                  ;$06C51C |
    JSL.L CODE_FL_00E1B7          ;$06C51F |
    LDA.W #$0060                  ;$06C523 |
    STA.W Obj_YAcceleration,Y     ;$06C526 |

CODE_JP_06C529:
    LDA.W #$013E                  ;$06C529 |
    JSL.L CODE_FL_00E22A          ;$06C52C |
    LDA.W #$0001                  ;$06C530 |
    JSL.L CODE_FL_00E269          ;$06C533 |
    LDA.W #$0001                  ;$06C537 |
    JSL.L CODE_FL_00E269          ;$06C53A |
    LDA.W #$0001                  ;$06C53E |
    JSL.L CODE_FL_00E269          ;$06C541 |
    LDA.W #$0001                  ;$06C545 |
    JSL.L CODE_FL_00E269          ;$06C548 |
    LDA.W #$0001                  ;$06C54C |
    JSL.L CODE_FL_00E269          ;$06C54F |
    LDA.W #$0001                  ;$06C553 |
    JSL.L CODE_FL_00E269          ;$06C556 |
    LDA.W #$0001                  ;$06C55A |
    JSL.L CODE_FL_00E269          ;$06C55D |
    JMP.W CODE_JP_06C529          ;$06C561 |
    LDA.W #$B92E                  ;$06C564 |
    LDX.W #$0006                  ;$06C567 |
    JSL.L CODE_FL_00E1B7          ;$06C56A |
    JSL.L CODE_FL_00E47A          ;$06C56E |
    BRA CODE_06C588               ;$06C572 |
    db $A9,$BE,$B8,$A2,$06,$00,$22,$B7;$06C574 |
    db $E1,$00                    ;$06C57C |
    JSL.L CODE_FL_00E465          ;$06C57E |
    LDA.W #$0060                  ;$06C582 |
    STA.W Obj_YAcceleration,Y     ;$06C585 |

CODE_06C588:
    LDA.W #$004E                  ;$06C588 |
    JSL.L CODE_FL_00E1F7          ;$06C58B |

CODE_06C58F:
    JSL.L CODE_FL_00E091          ;$06C58F |
    BRA CODE_06C58F               ;$06C593 |
    LDA.W #$0000                  ;$06C595 |
    LDX.W #$FD00                  ;$06C598 |
    JSL.L CODE_FL_00E539          ;$06C59B |
    LDA.W #$0010                  ;$06C59F |
    STA.W Obj_YAcceleration,Y     ;$06C5A2 |
    LDA.W #$3C92                  ;$06C5A5 |
    JSL.L CODE_FL_00E22A          ;$06C5A8 |
    LDA.W #$0000                  ;$06C5AC |
    LDX.W #$00C0                  ;$06C5AF |
    JSL.L CODE_FL_00E539          ;$06C5B2 |
    LDA.W #$B8BE                  ;$06C5B6 |
    LDX.W #$0006                  ;$06C5B9 |
    JSL.L CODE_FL_00E1B7          ;$06C5BC |
    LDA.W #$0001                  ;$06C5C0 |
    STA.W Obj_YAcceleration,Y     ;$06C5C3 |
    LDA.W #$0492                  ;$06C5C6 |
    JSL.L CODE_FL_00E22A          ;$06C5C9 |
    db $A9,$04,$00,$22,$69,$E2,$00,$A9;$06C5CD |
    db $04,$00,$22,$69,$E2,$00,$4C,$C6;$06C5D5 |
    db $C5                        ;$06C5DD |
    LDA.W #$B92E                  ;$06C5DE |
    LDX.W #$0006                  ;$06C5E1 |
    JSL.L CODE_FL_00E1B7          ;$06C5E4 |
    JSL.L CODE_FL_00E47A          ;$06C5E8 |
    BRA CODE_06C602               ;$06C5EC |
    db $A9,$BE,$B8,$A2,$06,$00,$22,$B7;$06C5EE |
    db $E1,$00                    ;$06C5F6 |
    JSL.L CODE_FL_00E465          ;$06C5F8 |
    LDA.W #$0010                  ;$06C5FC |
    STA.W Obj_YAcceleration,Y     ;$06C5FF |

CODE_06C602:
    LDA.W #$0092                  ;$06C602 |
    JSL.L CODE_FL_00E1F7          ;$06C605 |

CODE_06C609:
    JSL.L CODE_FL_00E091          ;$06C609 |
    BRA CODE_06C609               ;$06C60D |

CODE_JP_06C60F:
    JSL.L CODE_FL_00E465          ;$06C60F |
    JSL.L CODE_FL_D03ABB          ;$06C613 |
    STZ.W $7579                   ;$06C617 |
    LDA.W #$AFCF                  ;$06C61A |
    LDX.W #$0006                  ;$06C61D |
    JSL.L CODE_FL_00E1B7          ;$06C620 |
    JSL.L CODE_FL_00E091          ;$06C624 |
    db $80,$FA                    ;$06C628 |

CODE_FL_06C62A:
    LDA.W #$0000                  ;$06C62A |
    JSL.L CODE_FL_06CA62          ;$06C62D |
    LDA.W #$0002                  ;$06C631 |
    JSL.L CODE_FL_06CA62          ;$06C634 |
    LDA.W #$0004                  ;$06C638 |
    JSL.L CODE_FL_06CA62          ;$06C63B |
    LDA.W #$0006                  ;$06C63F |
    JSL.L CODE_FL_06CA62          ;$06C642 |
    LDY.B $39                     ;$06C646 |
    LDA.W #$0040                  ;$06C648 |
    JSL.L PlaySFX                 ;$06C64B |
    LDY.B $39                     ;$06C64F |
    RTL                           ;$06C651 |
    db $A9,$3C,$00,$99,$C4,$6E,$A9,$7D;$06C652 |
    db $C6,$A2,$06,$00,$22,$B7,$E1,$00;$06C65A |
    db $BB,$9E,$6E,$6B,$9E,$62,$6C,$A9;$06C662 |
    db $00,$00,$99,$DC,$6C,$22,$D2,$C6;$06C66A |
    db $06,$22,$91,$E0,$00,$80,$FA;$06C672 |
    JSL.L CODE_FL_06C9F2          ;$06C679 |
    JSR.W CODE_FN_06BAD1          ;$06C67D |
    JSL.L CODE_FL_00A784          ;$06C680 |
    LDA.W #$0001                  ;$06C684 |
    LDX.W #$0008                  ;$06C687 |
    LDY.W #$0008                  ;$06C68A |
    JSL.L CODE_FL_06C701          ;$06C68D |
    CPX.W #$0000                  ;$06C691 |
    BNE CODE_06C6A0               ;$06C694 |
    LDA.W #$C60F                  ;$06C696 |
    LDX.W #$0006                  ;$06C699 |
    JSL.L CODE_FL_00E80F          ;$06C69C |

CODE_06C6A0:
    RTL                           ;$06C6A0 |
    LDA.W #$003C                  ;$06C6A1 |
    STA.W Obj_VAR3,Y              ;$06C6A4 |
    LDA.W #$C679                  ;$06C6A7 |
    LDX.W #$0006                  ;$06C6AA |
    JSL.L CODE_FL_00E1B7          ;$06C6AD |
    LDA.W #$9AEA                  ;$06C6B1 |
    LDX.W #$00C5                  ;$06C6B4 |
    JSL.L CODE_FL_00E1CC          ;$06C6B7 |
    TYX                           ;$06C6BB |
    STZ.W Obj_XSpeed,X            ;$06C6BC |
    STZ.W Obj_XAcceleration,X     ;$06C6BF |
    LDA.W #$0000                  ;$06C6C2 |
    STA.W Obj_YAcceleration,Y     ;$06C6C5 |
    JSL.L CODE_FL_06C6D2          ;$06C6C8 |

CODE_06C6CC:
    JSL.L CODE_FL_00E091          ;$06C6CC |
    BRA CODE_06C6CC               ;$06C6D0 |

CODE_FL_06C6D2:
    LDA.W Obj_XSpeed,Y            ;$06C6D2 |
    BMI UNREACH_06C6DB            ;$06C6D5 |
    LSR A                         ;$06C6D7 |
    LSR A                         ;$06C6D8 |
    BRA CODE_06C6E5               ;$06C6D9 |

UNREACH_06C6DB:
    db $49,$FF,$FF,$1A,$4A,$4A,$49,$FF;$06C6DB |
    db $FF,$1A                    ;$06C6E3 |

CODE_06C6E5:
    STA.W Obj_XSpeed,Y            ;$06C6E5 |
    LDA.W Obj_YSpeed,Y            ;$06C6E8 |
    BMI CODE_06C6F2               ;$06C6EB |
    db $4A,$4A,$4A,$80,$0B        ;$06C6ED |

CODE_06C6F2:
    EOR.W #$FFFF                  ;$06C6F2 |
    INC A                         ;$06C6F5 |
    LSR A                         ;$06C6F6 |
    LSR A                         ;$06C6F7 |
    LSR A                         ;$06C6F8 |
    EOR.W #$FFFF                  ;$06C6F9 |
    INC A                         ;$06C6FC |
    STA.W Obj_YSpeed,Y            ;$06C6FD |
    RTL                           ;$06C700 |

CODE_FL_06C701:
    STX.B $B8                     ;$06C701 |
    STY.B $BA                     ;$06C703 |
    STA.B $C2                     ;$06C705 |
    JSL.L CODE_FL_06C752          ;$06C707 |
    PHP                           ;$06C70B |
    LDA.B $C0                     ;$06C70C |
    PHA                           ;$06C70E |
    JSL.L CODE_FL_06C73B          ;$06C70F |
    PLA                           ;$06C713 |
    STA.B $2A                     ;$06C714 |
    LDA.B $C0                     ;$06C716 |
    STA.B DSP_EVOLL               ;$06C718 |
    LDA.W #$0000                  ;$06C71A |
    BCC CODE_06C725               ;$06C71D |
    LDA.W Obj_YSpeed,Y            ;$06C71F |
    BNE CODE_06C725               ;$06C722 |
    INC A                         ;$06C724 |

CODE_06C725:
    PHA                           ;$06C725 |
    JSL.L CODE_FL_01DA73          ;$06C726 |
    BNE CODE_06C731               ;$06C72A |
    LDX.W #$0000                  ;$06C72C |
    BRA CODE_06C734               ;$06C72F |

CODE_06C731:
    LDX.W #$0001                  ;$06C731 |

CODE_06C734:
    PLA                           ;$06C734 |
    STA.B IdentifySNES            ;$06C735 |
    PLP                           ;$06C737 |
    LDA.B IdentifySNES            ;$06C738 |
    RTL                           ;$06C73A |

CODE_FL_06C73B:
    LDY.B $39                     ;$06C73B |
    LDA.W Obj_YSpeed,Y            ;$06C73D |
    BPL CODE_06C74B               ;$06C740 |
    LDA.B $BA                     ;$06C742 |
    EOR.W #$FFFF                  ;$06C744 |
    INC A                         ;$06C747 |
    JMP.W CODE_JP_06C7CA          ;$06C748 |

CODE_06C74B:
    LDA.B $BA                     ;$06C74B |
    LDX.B $C2                     ;$06C74D |
    JMP.W CODE_JP_06C772          ;$06C74F |

CODE_FL_06C752:
    LDY.B $39                     ;$06C752 |
    LDX.W Obj_VAR1,Y              ;$06C754 |
    CLC                           ;$06C757 |
    BPL CODE_06C75B               ;$06C758 |
    SEC                           ;$06C75A |

CODE_06C75B:
    LDA.W Obj_XSpeed,Y            ;$06C75B |
    BPL CODE_06C76B               ;$06C75E |
    db $B0,$0B                    ;$06C760 |

CODE_06C762:
    LDA.B $B8                     ;$06C762 |
    EOR.W #$FFFF                  ;$06C764 |
    INC A                         ;$06C767 |
    JMP.W CODE_JP_06C85A          ;$06C768 |

CODE_06C76B:
    BCS CODE_06C762               ;$06C76B |
    LDA.B $B8                     ;$06C76D |
    JMP.W CODE_JP_06C800          ;$06C76F |

CODE_JP_06C772:
    JSL.L CODE_FL_06C793          ;$06C772 |
    CPX.W #$0000                  ;$06C776 |
    CLC                           ;$06C779 |
    BEQ CODE_06C792               ;$06C77A |
    LDA.B $BC                     ;$06C77C |
    BEQ CODE_06C78B               ;$06C77E |
    BPL CODE_06C792               ;$06C780 |
    ADC.W Obj_YPosition,Y         ;$06C782 |
    STA.W Obj_YPosition,Y         ;$06C785 |
    STA.W Obj_YPositionMirror,Y   ;$06C788 |

CODE_06C78B:
    LDA.W #$8000                  ;$06C78B |
    STA.W Obj_YPositionFraction,Y ;$06C78E |
    SEC                           ;$06C791 |

CODE_06C792:
    RTL                           ;$06C792 |

CODE_FL_06C793:
    CPX.W #$0000                  ;$06C793 |
    BEQ CODE_06C79B               ;$06C796 |
    JMP.W CODE_JP_06C79E          ;$06C798 |

CODE_06C79B:
    JMP.W CODE_JP_06C7B4          ;$06C79B |

CODE_JP_06C79E:
    LDX.W Obj_XPosition,Y         ;$06C79E |
    CLC                           ;$06C7A1 |
    ADC.W Obj_YPosition,Y         ;$06C7A2 |
    TAY                           ;$06C7A5 |
    JSL.L CODE_FL_01C362          ;$06C7A6 |
    STA.B $BC                     ;$06C7AA |
    STY.B $BE                     ;$06C7AC |
    STX.B $C0                     ;$06C7AE |
    TYX                           ;$06C7B0 |
    LDY.B $39                     ;$06C7B1 |
    RTL                           ;$06C7B3 |

CODE_JP_06C7B4:
    LDX.W Obj_XPosition,Y         ;$06C7B4 |
    CLC                           ;$06C7B7 |
    ADC.W Obj_YPosition,Y         ;$06C7B8 |
    TAY                           ;$06C7BB |
    JSL.L CODE_FL_01C362          ;$06C7BC |
    STA.B $BC                     ;$06C7C0 |
    STY.B $BE                     ;$06C7C2 |
    STX.B $C0                     ;$06C7C4 |
    TYX                           ;$06C7C6 |
    LDY.B $39                     ;$06C7C7 |
    RTL                           ;$06C7C9 |

CODE_JP_06C7CA:
    JSL.L CODE_FL_06C7EA          ;$06C7CA |
    CPX.W #$0000                  ;$06C7CE |
    CLC                           ;$06C7D1 |
    BEQ CODE_06C7E9               ;$06C7D2 |
    LDA.B $BC                     ;$06C7D4 |
    BMI CODE_06C7E9               ;$06C7D6 |
    CLC                           ;$06C7D8 |
    ADC.W Obj_YPosition,Y         ;$06C7D9 |
    STA.W Obj_YPosition,Y         ;$06C7DC |
    STA.W Obj_YPositionMirror,Y   ;$06C7DF |
    LDA.W #$8000                  ;$06C7E2 |
    STA.W Obj_YPositionFraction,Y ;$06C7E5 |
    SEC                           ;$06C7E8 |

CODE_06C7E9:
    RTL                           ;$06C7E9 |

CODE_FL_06C7EA:
    LDX.W Obj_XPosition,Y         ;$06C7EA |
    CLC                           ;$06C7ED |
    ADC.W Obj_YPosition,Y         ;$06C7EE |
    TAY                           ;$06C7F1 |
    JSL.L CODE_FL_01C62C          ;$06C7F2 |
    STA.B $BC                     ;$06C7F6 |
    STY.B $BE                     ;$06C7F8 |
    STX.B $C0                     ;$06C7FA |
    TYX                           ;$06C7FC |
    LDY.B $39                     ;$06C7FD |
    RTL                           ;$06C7FF |

CODE_JP_06C800:
    JSL.L CODE_FL_06C827          ;$06C800 |
    CPX.W #$0001                  ;$06C804 |
    CLC                           ;$06C807 |
    BNE CODE_06C826               ;$06C808 |
    LDA.B $BC                     ;$06C80A |
    BEQ CODE_06C81F               ;$06C80C |
    BPL CODE_06C826               ;$06C80E |
    CMP.W #$FFE8                  ;$06C810 |
    BCC CODE_06C826               ;$06C813 |
    CLC                           ;$06C815 |
    ADC.W Obj_XPosition,Y         ;$06C816 |
    STA.W Obj_XPosition,Y         ;$06C819 |
    STA.W Obj_XPositionMirror,Y   ;$06C81C |

CODE_06C81F:
    LDA.W #$8000                  ;$06C81F |
    STA.W Obj_XPositionFraction,Y ;$06C822 |
    SEC                           ;$06C825 |

CODE_06C826:
    RTL                           ;$06C826 |

CODE_FL_06C827:
    CLC                           ;$06C827 |
    ADC.W Obj_XPosition,Y         ;$06C828 |
    TAX                           ;$06C82B |
    LDA.W Obj_YPosition,Y         ;$06C82C |
    TAY                           ;$06C82F |
    JSL.L CODE_FL_01C723          ;$06C830 |
    STA.B $BC                     ;$06C834 |
    STY.B $BE                     ;$06C836 |
    STX.B $C0                     ;$06C838 |
    PHP                           ;$06C83A |
    LDY.B $39                     ;$06C83B |
    LDA.W Room_Size_X             ;$06C83D |
    CMP.W Obj_XPosition,Y         ;$06C840 |
    BCS CODE_06C852               ;$06C843 |
    SEC                           ;$06C845 |
    SBC.W Obj_XPosition,Y         ;$06C846 |
    STA.B $BC                     ;$06C849 |
    LDA.B $BE                     ;$06C84B |
    ORA.W #$0001                  ;$06C84D |
    STA.B $BE                     ;$06C850 |

CODE_06C852:
    LDA.B $BC                     ;$06C852 |
    LDX.B $BE                     ;$06C854 |
    PLP                           ;$06C856 |
    LDY.B $39                     ;$06C857 |
    RTL                           ;$06C859 |

CODE_JP_06C85A:
    JSL.L CODE_FL_06C881          ;$06C85A |
    CPX.W #$0001                  ;$06C85E |
    CLC                           ;$06C861 |
    BNE CODE_06C880               ;$06C862 |
    LDA.B $BC                     ;$06C864 |
    BEQ CODE_06C879               ;$06C866 |
    BMI CODE_06C880               ;$06C868 |
    CMP.W #$0019                  ;$06C86A |
    CLC                           ;$06C86D |
    BPL CODE_06C880               ;$06C86E |
    ADC.W Obj_XPosition,Y         ;$06C870 |
    STA.W Obj_XPosition,Y         ;$06C873 |
    STA.W Obj_XPositionMirror,Y   ;$06C876 |

CODE_06C879:
    LDA.W #$8000                  ;$06C879 |
    STA.W Obj_XPositionFraction,Y ;$06C87C |
    SEC                           ;$06C87F |

CODE_06C880:
    RTL                           ;$06C880 |

CODE_FL_06C881:
    CLC                           ;$06C881 |
    ADC.W Obj_XPosition,Y         ;$06C882 |
    TAX                           ;$06C885 |
    LDA.W Obj_YPosition,Y         ;$06C886 |
    TAY                           ;$06C889 |
    JSL.L CODE_FL_01CA71          ;$06C88A |
    STA.B $BC                     ;$06C88E |
    STY.B $BE                     ;$06C890 |
    STX.B $C0                     ;$06C892 |
    PHP                           ;$06C894 |
    LDY.B $39                     ;$06C895 |
    LDA.W Room_Bound_Offset_X     ;$06C897 |
    CMP.W Obj_XPosition,Y         ;$06C89A |
    BCC CODE_06C8AC               ;$06C89D |
    SEC                           ;$06C89F |
    SBC.W Obj_XPosition,Y         ;$06C8A0 |
    STA.B $BC                     ;$06C8A3 |
    LDA.B $BE                     ;$06C8A5 |
    ORA.W #$0001                  ;$06C8A7 |
    STA.B $BE                     ;$06C8AA |

CODE_06C8AC:
    LDA.B $BC                     ;$06C8AC |
    LDX.B $BE                     ;$06C8AE |
    PLP                           ;$06C8B0 |
    LDY.B $39                     ;$06C8B1 |
    RTL                           ;$06C8B3 |
    db $BE,$56,$6D,$BF,$81,$B5,$06,$C9;$06C8B4 |
    db $DD,$BC,$F0,$02,$18,$6B,$38,$6B;$06C8BC |

CODE_JL_06C8C4:
    LDY.B $39                     ;$06C8C4 |
    LDA.W $6240                   ;$06C8C6 |
    BMI CODE_06C933               ;$06C8C9 |
    LDA.W $7495                   ;$06C8CB |
    BMI CODE_06C933               ;$06C8CE |
    LDA.W Helper_Ability          ;$06C8D0 |
    BMI CODE_06C933               ;$06C8D3 |
    LDA.W $744D                   ;$06C8D5 |
    BNE CODE_06C933               ;$06C8D8 |
    LDA.W #$0010                  ;$06C8DA |
    JSL.L CODE_FL_D028A6          ;$06C8DD |
    BCC CODE_06C933               ;$06C8E1 |
    LDA.W #$0010                  ;$06C8E3 |
    JSL.L CODE_FL_D028ED          ;$06C8E6 |
    BCC CODE_06C933               ;$06C8EA |
    LDA.W Obj_VAR0,Y              ;$06C8EC |
    LSR A                         ;$06C8EF |
    CMP.W Helper_Ability          ;$06C8F0 |
    BEQ CODE_06C933               ;$06C8F3 |
    CMP.W #$0010                  ;$06C8F5 |
    BNE CODE_06C8FF               ;$06C8F8 |
    LDA.W $7531                   ;$06C8FA |
    BNE CODE_06C933               ;$06C8FD |

CODE_06C8FF:
    LDA.W Obj_VAR0,Y              ;$06C8FF |
    LSR A                         ;$06C902 |
    LDY.W #$0004                  ;$06C903 |
    STA.W $746D,Y                 ;$06C906 |
    LDA.W #$8FE9                  ;$06C909 |
    STA.W Obj_TickCallbackAddr,Y  ;$06C90C |
    LDA.W #$0004                  ;$06C90F |
    STA.W Obj_TickCallbackBank,Y  ;$06C912 |
    LDX.W #$0004                  ;$06C915 |
    LDA.W #$0006                  ;$06C918 |
    JSL.L CODE_FL_0597C7          ;$06C91B |
    STZ.W $7571                   ;$06C91F |
    LDA.W #$002C                  ;$06C922 |
    JSL.L PlaySFX                 ;$06C925 |
    LDY.B $39                     ;$06C929 |
    STZ.W $7579                   ;$06C92B |
    TYX                           ;$06C92E |
    JML.L DestroyObject_L         ;$06C92F |

CODE_06C933:
    RTL                           ;$06C933 |

CODE_FL_06C934:
    LDA.W Obj_YSpeed,Y            ;$06C934 |
    BMI CODE_06C944               ;$06C937 |
    CMP.W #$0300                  ;$06C939 |
    BCC CODE_06C944               ;$06C93C |
    LDA.W #$0300                  ;$06C93E |
    STA.W Obj_YSpeed,Y            ;$06C941 |

CODE_06C944:
    RTL                           ;$06C944 |

CODE_FL_06C945:
    LDX.W Obj_VAR0,Y              ;$06C945 |
    LDA.L UNREACH_06C954,X        ;$06C948 |
    PHA                           ;$06C94C |
    LDA.L UNREACH_06C986,X        ;$06C94D |
    TAY                           ;$06C951 |
    PLX                           ;$06C952 |
    RTL                           ;$06C953 |

UNREACH_06C954:
    db $08,$00                    ;$06C954 |
    db $0A,$00,$0A,$00            ;$06C956 |
    db $08,$00                    ;$06C95A |
    db $0A,$00,$0C,$00            ;$06C95C |
    db $0C,$00                    ;$06C960 |
    db $0E,$00,$0E,$00,$0C,$00,$08,$00;$06C962 |
    db $0C,$00,$0C,$00,$0E,$00,$0C,$00;$06C96A |
    db $0A,$00,$0C,$00,$0A,$00,$0A,$00;$06C972 |
    db $0A,$00                    ;$06C97A |
    db $08,$00,$08,$00,$08,$00,$08,$00;$06C97C |
    db $08,$00                    ;$06C984 |

UNREACH_06C986:
    db $08,$00                    ;$06C986 |
    db $0C,$00,$08,$00            ;$06C988 |
    db $0A,$00                    ;$06C98C |
    db $08,$00,$0E,$00            ;$06C98E |
    db $08,$00                    ;$06C992 |
    db $0E,$00,$0A,$00,$0E,$00,$0B,$00;$06C994 |
    db $0E,$00,$0E,$00,$0E,$00,$0E,$00;$06C99C |
    db $06,$00,$0E,$00,$0A,$00,$0D,$00;$06C9A4 |
    db $0E,$00                    ;$06C9AC |
    db $08,$00,$08,$00,$08,$00,$08,$00;$06C9AE |
    db $08,$00                    ;$06C9B6 |

CODE_FL_06C9B8:
    LDA.W Obj_VAR8,Y              ;$06C9B8 |
    BMI UNREACH_06C9C2            ;$06C9BB |
    CMP.W #$0005                  ;$06C9BD |
    BCC CODE_06C9C8               ;$06C9C0 |

UNREACH_06C9C2:
    db $A9,$04,$00,$99,$26,$71    ;$06C9C2 |

CODE_06C9C8:
    RTL                           ;$06C9C8 |

CODE_FL_06C9C9:
    LDA.W #$0000                  ;$06C9C9 |
    STA.W Obj_XAcceleration,Y     ;$06C9CC |
    LDA.W #$FA00                  ;$06C9CF |
    STA.W Obj_YSpeed,Y            ;$06C9D2 |
    LDA.W #$0030                  ;$06C9D5 |
    STA.W Obj_YAcceleration,Y     ;$06C9D8 |
    LDA.W Obj_VAR8,Y              ;$06C9DB |
    ASL A                         ;$06C9DE |
    TAX                           ;$06C9DF |
    LDA.L DATA8_06C9E8,X          ;$06C9E0 |
    STA.W Obj_XSpeed,Y            ;$06C9E4 |
    RTL                           ;$06C9E7 |

DATA8_06C9E8:
    db $00,$01                    ;$06C9E8 |
    db $40,$01,$80,$01,$00,$02,$40,$02;$06C9EA |

CODE_FL_06C9F2:
    LDA.W Obj_VAR3,Y              ;$06C9F2 |
    LDX.W #$000A                  ;$06C9F5 |
    JSL.L CODE_FL_00A628          ;$06C9F8 |
    LDY.B $39                     ;$06C9FC |
    LDA.W $32E6                   ;$06C9FE |
    ASL A                         ;$06CA01 |
    TAX                           ;$06CA02 |
    LDA.W Obj_VAR1,Y              ;$06CA03 |
    BPL CODE_06CA09               ;$06CA06 |
    INX                           ;$06CA08 |

CODE_06CA09:
    LDA.L DATA8_06CA14,X          ;$06CA09 |
    AND.W #$00FF                  ;$06CA0D |
    STA.W Obj_Pose,Y              ;$06CA10 |
    RTL                           ;$06CA13 |

DATA8_06CA14:
    db $06,$06,$06,$06,$09,$08,$09,$08;$06CA14 |
    db $19,$19,$07,$07,$07,$07,$08,$09;$06CA1C |
    db $08,$09,$19,$19            ;$06CA24 |

CODE_FL_06CA28:
    STA.W ObjVar3_Temp            ;$06CA28 |
    TAX                           ;$06CA2B |
    LDA.L DATA8_06CA52,X          ;$06CA2C |
    CLC                           ;$06CA30 |
    ADC.W Obj_XPositionMirror,Y   ;$06CA31 |
    STA.W ObjXPos_Temp            ;$06CA34 |
    LDA.L DATA8_06CA54,X          ;$06CA37 |
    CLC                           ;$06CA3B |
    ADC.W Obj_YPositionMirror,Y   ;$06CA3C |
    STA.W ObjYPos_Temp            ;$06CA3F |
    LDX.W #$00B2                  ;$06CA42 |
    JSL.L CODE_FL_009AEB          ;$06CA45 |
    TAX                           ;$06CA49 |
    LDA.W Obj_ZLayer,Y            ;$06CA4A |
    INC A                         ;$06CA4D |
    STA.W Obj_ZLayer,X            ;$06CA4E |
    RTL                           ;$06CA51 |

DATA8_06CA52:
    db $00,$00                    ;$06CA52 |

DATA8_06CA54:
    db $F8,$FF,$08,$00,$00,$00,$00,$00;$06CA54 |
    db $08,$00,$F8,$FF,$00,$00    ;$06CA5C |

CODE_FL_06CA62:
    LDX.W #$0049                  ;$06CA62 |
    JSL.L CODE_FL_009AEB          ;$06CA65 |
    TAX                           ;$06CA69 |
    LDA.W Obj_ZLayer,Y            ;$06CA6A |
    INC A                         ;$06CA6D |
    STA.W Obj_ZLayer,X            ;$06CA6E |
    RTL                           ;$06CA71 |
    db $83,$00,$08,$0F,$CE,$06,$00,$50;$06CA72 |
    db $03,$F0,$00,$AF,$CA,$06,$00,$40;$06CA7A |
    db $FF                        ;$06CA82 |
    db $03,$D0,$00,$BF,$CA,$06,$08,$40;$06CA83 |
    db $FF,$03,$D0,$00,$9F,$CB,$06,$08;$06CA8B |
    db $40,$FF,$03,$D0,$00,$6F,$CC,$06;$06CA93 |
    db $08,$40,$FF,$03,$D0,$00,$3F,$CD;$06CA9B |
    db $06,$08,$40,$FF,$00,$60,$FF,$7F;$06CAA3 |
    db $54,$7F,$60,$7D,$00,$00,$00,$00;$06CAAB |
    db $00,$00,$00,$00,$00,$00,$00,$00;$06CAB3 |
    db $00,$00,$00,$00,$00,$00,$00,$00;$06CABB |
    db $00,$00,$00,$00,$00,$00,$00,$00;$06CAC3 |
    db $00,$00,$FF,$FF,$18,$18,$18,$18;$06CACB |
    db $3C,$3C,$3C,$3C,$7E,$7E,$7E,$7E;$06CAD3 |
    db $FF,$FF,$FF,$FF,$00,$00,$00,$00;$06CADB |
    db $00,$00,$00,$00,$00,$00,$00,$00;$06CAE3 |
    db $00,$00,$FF,$FF,$7F,$7F,$3F,$3F;$06CAEB |
    db $1F,$1F,$0F,$0F,$07,$07,$03,$03;$06CAF3 |
    db $03,$03,$03,$03,$FF,$FF,$FF,$FF;$06CAFB |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06CB03 |
    db $FF,$FF,$FF,$FF,$FE,$FE,$FC,$FC;$06CB0B |
    db $F8,$F8,$F0,$F0,$E0,$E0,$C0,$C0;$06CB13 |
    db $C0,$C0,$C0,$C0,$07,$07,$07,$07;$06CB1B |
    db $07,$07,$07,$07,$0F,$0F,$0C,$0C;$06CB23 |
    db $08,$08,$00,$00,$FF,$FF,$FF,$FF;$06CB2B |
    db $E7,$E7,$81,$81,$00,$00,$00,$00;$06CB33 |
    db $00,$00,$00,$00,$E0,$E0,$E0,$E0;$06CB3B |
    db $E0,$E0,$E0,$E0,$F0,$F0,$30,$30;$06CB43 |
    db $10,$10,$00,$00,$00,$00,$00,$00;$06CB4B |
    db $C0,$C0,$79,$79,$7F,$7F,$3F,$3F;$06CB53 |
    db $3F,$3F,$1F,$1F,$20,$20,$60,$60;$06CB5B |
    db $E0,$E0,$E0,$E0,$E0,$E0,$F0,$F0;$06CB63 |
    db $FC,$FC,$FF,$FF,$1F,$1F,$3F,$3F;$06CB6B |
    db $3F,$3F,$7F,$7F,$79,$79,$C0,$C0;$06CB73 |
    db $00,$00,$00,$00,$FF,$FF,$FC,$FC;$06CB7B |
    db $F0,$F0,$E0,$E0,$E0,$E0,$E0,$E0;$06CB83 |
    db $60,$60,$20,$20,$00,$10,$00,$10;$06CB8B |
    db $00,$10,$00,$10,$00,$10,$00,$10;$06CB93 |
    db $00,$10,$00,$10,$00,$00,$00,$00;$06CB9B |
    db $00,$00,$00,$00,$70,$70,$3F,$3F;$06CBA3 |
    db $1F,$1F,$1F,$1F,$00,$00,$01,$01;$06CBAB |
    db $03,$03,$07,$07,$0F,$0F,$1F,$1F;$06CBB3 |
    db $FF,$FF,$FF,$FF,$80,$80,$80,$80;$06CBBB |
    db $80,$80,$80,$80,$80,$80,$80,$80;$06CBC3 |
    db $80,$80,$80,$80,$0F,$0F,$07,$07;$06CBCB |
    db $07,$07,$03,$03,$03,$03,$07,$07;$06CBD3 |
    db $07,$07,$0F,$0F,$FF,$FF,$FF,$FF;$06CBDB |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06CBE3 |
    db $FF,$FF,$FF,$FF,$C0,$C0,$F0,$F0;$06CBEB |
    db $FC,$FC,$FF,$FF,$FF,$FF,$FC,$FC;$06CBF3 |
    db $F0,$F0,$C0,$C0,$1F,$1F,$1F,$1F;$06CBFB |
    db $3F,$3F,$70,$70,$00,$00,$00,$00;$06CC03 |
    db $00,$00,$00,$00,$FF,$FF,$FF,$FF;$06CC0B |
    db $1F,$1F,$0F,$0F,$07,$07,$03,$03;$06CC13 |
    db $01,$01,$00,$00,$80,$80,$80,$80;$06CC1B |
    db $80,$80,$80,$80,$80,$80,$80,$80;$06CC23 |
    db $80,$80,$80,$80,$04,$04,$06,$06;$06CC2B |
    db $07,$07,$07,$07,$07,$07,$0F,$0F;$06CC33 |
    db $3F,$3F,$FF,$FF,$00,$00,$00,$00;$06CC3B |
    db $03,$03,$9E,$9E,$FE,$FE,$FC,$FC;$06CC43 |
    db $FC,$FC,$F8,$F8,$FF,$FF,$3F,$3F;$06CC4B |
    db $0F,$0F,$07,$07,$07,$07,$07,$07;$06CC53 |
    db $06,$06,$04,$04,$F8,$F8,$FC,$FC;$06CC5B |
    db $FC,$FC,$FE,$FE,$9E,$9E,$03,$03;$06CC63 |
    db $00,$00,$00,$00,$00,$00,$08,$08;$06CC6B |
    db $0C,$0C,$0F,$0F,$07,$07,$07,$07;$06CC73 |
    db $07,$07,$07,$07,$00,$00,$00,$00;$06CC7B |
    db $00,$00,$00,$00,$81,$81,$E7,$E7;$06CC83 |
    db $FF,$FF,$FF,$FF,$00,$00,$10,$10;$06CC8B |
    db $30,$30,$F0,$F0,$E0,$E0,$E0,$E0;$06CC93 |
    db $E0,$E0,$E0,$E0,$03,$03,$03,$03;$06CC9B |
    db $03,$03,$07,$07,$0F,$0F,$1F,$1F;$06CCA3 |
    db $3F,$3F,$7F,$7F,$FF,$FF,$FF,$FF;$06CCAB |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06CCB3 |
    db $FF,$FF,$FF,$FF,$C0,$C0,$C0,$C0;$06CCBB |
    db $C0,$C0,$E0,$E0,$F0,$F0,$F8,$F8;$06CCC3 |
    db $FC,$FC,$FE,$FE,$FF,$FF,$00,$00;$06CCCB |
    db $00,$00,$00,$00,$00,$00,$00,$00;$06CCD3 |
    db $00,$00,$00,$00,$FF,$FF,$FF,$FF;$06CCDB |
    db $7E,$7E,$7E,$7E,$3C,$3C,$3C,$3C;$06CCE3 |
    db $18,$18,$18,$18,$FF,$FF,$00,$00;$06CCEB |
    db $00,$00,$00,$00,$00,$00,$00,$00;$06CCF3 |
    db $00,$00,$00,$00,$00,$00,$00,$00;$06CCFB |
    db $C0,$C0,$79,$79,$7F,$7F,$3F,$3F;$06CD03 |
    db $3F,$3F,$1F,$1F,$20,$20,$60,$60;$06CD0B |
    db $E0,$E0,$E0,$E0,$E0,$E0,$F0,$F0;$06CD13 |
    db $FC,$FC,$FF,$FF,$1F,$1F,$3F,$3F;$06CD1B |
    db $3F,$3F,$7F,$7F,$79,$79,$C0,$C0;$06CD23 |
    db $00,$00,$00,$00,$FF,$FF,$FC,$FC;$06CD2B |
    db $F0,$F0,$E0,$E0,$E0,$E0,$E0,$E0;$06CD33 |
    db $60,$60,$20,$20,$01,$01,$01,$01;$06CD3B |
    db $01,$01,$01,$01,$01,$01,$01,$01;$06CD43 |
    db $01,$01,$01,$01,$00,$00,$80,$80;$06CD4B |
    db $C0,$C0,$E0,$E0,$F0,$F0,$F8,$F8;$06CD53 |
    db $FF,$FF,$FF,$FF,$00,$00,$00,$00;$06CD5B |
    db $00,$00,$00,$00,$0E,$0E,$FC,$FC;$06CD63 |
    db $F8,$F8,$F8,$F8,$03,$03,$0F,$0F;$06CD6B |
    db $3F,$3F,$FF,$FF,$FF,$FF,$3F,$3F;$06CD73 |
    db $0F,$0F,$03,$03,$FF,$FF,$FF,$FF;$06CD7B |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06CD83 |
    db $FF,$FF,$FF,$FF,$F0,$F0,$E0,$E0;$06CD8B |
    db $E0,$E0,$C0,$C0,$C0,$C0,$E0,$E0;$06CD93 |
    db $E0,$E0,$F0,$F0,$01,$01,$01,$01;$06CD9B |
    db $01,$01,$01,$01,$01,$01,$01,$01;$06CDA3 |
    db $01,$01,$01,$01,$FF,$FF,$FF,$FF;$06CDAB |
    db $F8,$F8,$F0,$F0,$E0,$E0,$C0,$C0;$06CDB3 |
    db $80,$80,$00,$00,$F8,$F8,$F8,$F8;$06CDBB |
    db $FC,$FC,$0E,$0E,$00,$00,$00,$00;$06CDC3 |
    db $00,$00,$00,$00,$04,$04,$06,$06;$06CDCB |
    db $07,$07,$07,$07,$07,$07,$0F,$0F;$06CDD3 |
    db $3F,$3F,$FF,$FF,$00,$00,$00,$00;$06CDDB |
    db $03,$03,$9E,$9E,$FE,$FE,$FC,$FC;$06CDE3 |
    db $FC,$FC,$F8,$F8,$FF,$FF,$3F,$3F;$06CDEB |
    db $0F,$0F,$07,$07,$07,$07,$07,$07;$06CDF3 |
    db $06,$06,$04,$04,$F8,$F8,$FC,$FC;$06CDFB |
    db $FC,$FC,$FE,$FE,$9E,$9E,$03,$03;$06CE03 |
    db $00,$00,$00,$00,$27,$00,$00,$0E;$06CE0B |
    db $85,$00,$03,$22,$00,$05,$01,$00;$06CE13 |
    db $02,$00,$03,$00,$8A,$00,$00,$8E;$06CE1B |
    db $00,$0F,$02,$0E,$00,$00,$8C,$00;$06CE23 |
    db $21,$02,$0A,$00,$0B,$8C,$00,$2D;$06CE2B |
    db $04,$04,$00,$05,$00,$06,$88,$00;$06CE33 |
    db $03,$00,$0E,$8E,$00,$4D,$86,$00;$06CE3B |
    db $5A,$8A,$00,$4F,$02,$0C,$00,$0D;$06CE43 |
    db $83,$00,$05,$88,$00,$07,$06,$07;$06CE4B |
    db $00,$08,$00,$09,$00,$0E,$8A,$00;$06CE53 |
    db $3F,$00,$00,$85,$00,$91,$8A,$00;$06CE5B |
    db $59,$00,$0E,$87,$00,$A3,$8C,$00;$06CE63 |
    db $17,$04,$0A,$00,$0B,$00,$0E,$8A;$06CE6B |
    db $00,$01,$02,$0C,$00,$0D,$3E,$00;$06CE73 |
    db $CD,$00,$0E,$06,$0C,$00,$0D,$00;$06CE7B |
    db $0E,$00,$00,$DC,$01,$03,$02,$0A;$06CE83 |
    db $00,$0B,$98,$00,$F3,$00,$00,$C5;$06CE8B |
    db $00,$79,$94,$01,$0F,$84,$01,$04;$06CE93 |
    db $8C,$00,$D9,$00,$0E,$85,$00,$85;$06CE9B |
    db $83,$00,$85,$01,$00,$0E,$C5,$01;$06CEA3 |
    db $25,$8B,$01,$55,$93,$01,$11,$F0;$06CEAB |
    db $20,$01,$87,$00,$0E,$92,$00,$ED;$06CEB3 |
    db $84,$00,$12,$92,$01,$41,$84,$00;$06CEBB |
    db $12,$85,$00,$25,$94,$00,$19,$8F;$06CEC3 |
    db $00,$4A,$00,$0E,$8E,$00,$03,$84;$06CECB |
    db $00,$52,$8D,$00,$65,$91,$02,$1D;$06CED3 |
    db $94,$00,$B7,$02,$00,$00,$0E,$87;$06CEDB |
    db $00,$8F,$8B,$00,$B9,$8B,$02,$5B;$06CEE3 |
    db $97,$00,$ED,$83,$01,$0F,$C5,$01;$06CEEB |
    db $03,$E4,$26,$00,$00,$0E,$87,$00;$06CEF3 |
    db $F7,$94,$01,$39,$00,$0E,$92,$00;$06CEFB |
    db $07,$02,$0E,$00,$00,$90,$00,$21;$06CF03 |
    db $84,$00,$40,$94,$02,$07,$00,$0E;$06CF0B |
    db $98,$02,$19,$86,$00,$66,$90,$01;$06CF13 |
    db $69,$88,$00,$4E,$83,$00,$FD,$9A;$06CF1B |
    db $02,$57,$84,$00,$A6,$D2,$01,$57;$06CF23 |
    db $88,$00,$8E,$C7,$01,$05,$83,$01;$06CF2B |
    db $AB,$9E,$01,$95,$00,$0E,$F8,$20;$06CF33 |
    db $01,$DB,$02,$00,$00,$0E,$89,$01;$06CF3B |
    db $29,$87,$01,$C7,$9E,$00,$ED,$02;$06CF43 |
    db $00,$00,$0E,$87,$01,$2F,$8D,$00;$06CF4B |
    db $D1,$98,$02,$05,$84,$00,$12,$8F;$06CF53 |
    db $01,$63,$DE,$02,$EB,$84,$02,$22;$06CF5B |
    db $8E,$00,$73,$00,$0E,$85,$04,$3D;$06CF63 |
    db $98,$02,$9F,$00,$00,$92,$03,$8F;$06CF6B |
    db $8D,$00,$A2,$00,$0E,$83,$00,$DB;$06CF73 |
    db $C3,$01,$DD,$F0,$24,$01,$BB,$9F;$06CF7B |
    db $02,$B4,$8A,$04,$6A,$8F,$03,$0F;$06CF83 |
    db $9E,$01,$8B,$00,$0E,$94,$04,$99;$06CF8B |
    db $90,$00,$4C,$98,$01,$27,$02,$0E;$06CF93 |
    db $00,$00,$92,$00,$9F,$8F,$04,$DC;$06CF9B |
    db $00,$0E,$93,$04,$49,$83,$04,$C9;$06CFA3 |
    db $F8,$2C,$01,$E1,$00,$0E,$87,$00;$06CFAB |
    db $F1,$DE,$02,$F3,$84,$00,$12,$01;$06CFB3 |
    db $00,$0E,$F8,$24,$05,$37,$84,$06;$06CFBB |
    db $54,$83,$01,$83,$01,$00,$00,$9C;$06CFC3 |
    db $05,$93,$84,$00,$12,$90,$06,$49;$06CFCB |
    db $86,$02,$20,$89,$01,$DD,$83,$02;$06CFD3 |
    db $5D,$85,$05,$DB,$96,$05,$7B,$00;$06CFDB |
    db $00,$8E,$00,$73,$84,$00,$BA,$89;$06CFE3 |
    db $00,$61,$98,$00,$E9,$84,$00,$A6;$06CFEB |
    db $90,$00,$AF,$02,$0E,$00,$00,$98;$06CFF3 |
    db $05,$D3,$02,$00,$00,$00,$85,$00;$06CFFB |
    db $C9,$F8,$20,$01,$A1,$9B,$01,$90;$06D003 |
    db $02,$0C,$00,$0D,$9D,$01,$37,$83;$06D00B |
    db $01,$B7,$F0,$2A,$06,$07,$CF,$01;$06D013 |
    db $5C,$FF,$00,$00,$00,$00,$00,$00;$06D01B |
    db $00,$00,$00,$00,$01,$01,$01,$01;$06D023 |
    db $02,$03,$00,$00,$00,$00,$00,$00;$06D02B |
    db $00,$00,$00,$00,$01,$01,$01,$01;$06D033 |
    db $03,$02,$00,$00,$00,$00,$1E,$1E;$06D03B |
    db $61,$73,$83,$C1,$03,$81,$9B,$01;$06D043 |
    db $19,$01,$00,$00,$00,$00,$1E,$1E;$06D04B |
    db $7F,$61,$FF,$81,$FF,$01,$E7,$01;$06D053 |
    db $E7,$01,$00,$00,$00,$00,$00,$00;$06D05B |
    db $F9,$F9,$77,$76,$CD,$FD,$B7,$CF;$06D063 |
    db $B7,$CF,$00,$00,$00,$00,$00,$00;$06D06B |
    db $F9,$F9,$8E,$FF,$03,$FF,$00,$CF;$06D073 |
    db $00,$CF,$00,$00,$00,$00,$F0,$F0;$06D07B |
    db $68,$68,$FC,$04,$F4,$84,$B4,$94;$06D083 |
    db $64,$64,$00,$00,$00,$00,$F0,$F0;$06D08B |
    db $68,$98,$04,$0C,$84,$0C,$94,$CC;$06D093 |
    db $E4,$DC,$07,$05,$07,$07,$0A,$0C;$06D09B |
    db $15,$18,$19,$10,$18,$10,$0A,$0C;$06D0A3 |
    db $3F,$3F,$05,$05,$07,$07,$0F,$08;$06D0AB |
    db $1E,$10,$1E,$10,$1F,$10,$0F,$08;$06D0B3 |
    db $3F,$3F,$FF,$73,$FF,$F3,$FF,$7F;$06D0BB |
    db $BF,$1F,$8B,$07,$01,$00,$88,$70;$06D0C3 |
    db $FF,$FF,$73,$53,$F3,$D3,$FF,$7F;$06D0CB |
    db $7F,$1F,$7F,$03,$FF,$00,$FF,$20;$06D0D3 |
    db $FF,$FF,$FF,$9F,$FE,$9E,$FE,$9E;$06D0DB |
    db $FE,$BE,$ED,$6C,$75,$F4,$00,$1A;$06D0E3 |
    db $03,$0E,$9F,$9F,$9E,$91,$9E,$91;$06D0EB |
    db $BE,$91,$6C,$33,$F4,$7B,$FA,$0F;$06D0F3 |
    db $FE,$0C,$F8,$E8,$EC,$64,$EC,$64;$06D0FB |
    db $D4,$54,$B4,$74,$7C,$94,$EC,$2C;$06D103 |
    db $F4,$7C,$E8,$F8,$64,$FC,$64,$FC;$06D10B |
    db $54,$EC,$74,$CC,$94,$8C,$2C,$1C;$06D113 |
    db $74,$1C,$19,$17,$19,$1F,$10,$17;$06D11B |
    db $7F,$7F,$8D,$E0,$B8,$C0,$8E,$F0;$06D123 |
    db $03,$7C,$16,$14,$1E,$14,$17,$1F;$06D12B |
    db $7F,$7F,$F3,$C0,$FF,$80,$FF,$80;$06D133 |
    db $7F,$40,$86,$F9,$82,$FF,$01,$FF;$06D13B |
    db $11,$11,$11,$DB,$23,$1B,$07,$0F;$06D143 |
    db $87,$03,$00,$00,$01,$00,$FE,$01;$06D14B |
    db $EE,$D1,$E4,$7B,$FC,$1B,$FC,$07;$06D153 |
    db $FE,$03,$30,$E8,$34,$E8,$93,$44;$06D15B |
    db $18,$37,$0F,$27,$0C,$B9,$86,$B0;$06D163 |
    db $EB,$E8,$6F,$48,$EF,$C8,$C7,$68;$06D16B |
    db $F7,$24,$E7,$33,$59,$B3,$50,$B9;$06D173 |
    db $18,$FC,$23,$1F,$63,$1F,$C7,$3F;$06D17B |
    db $1F,$FE,$F3,$E3,$CE,$CF,$71,$FC;$06D183 |
    db $87,$F0,$FF,$07,$FF,$07,$FF,$0F;$06D18B |
    db $FE,$1F,$E3,$FC,$3F,$FF,$8C,$FE;$06D193 |
    db $F0,$78,$FF,$C7,$FF,$87,$FD,$85;$06D19B |
    db $BB,$09,$F6,$32,$1C,$E4,$EC,$24;$06D1A3 |
    db $B0,$B8,$C7,$81,$87,$C1,$85,$C3;$06D1AB |
    db $09,$C7,$32,$0E,$E4,$FC,$24,$1C;$06D1B3 |
    db $B8,$78,$00,$00,$80,$C0,$A0,$B0;$06D1BB |
    db $68,$E8,$6C,$7C,$EC,$6E,$FA,$1A;$06D1C3 |
    db $FC,$0D,$00,$00,$C0,$C0,$70,$F0;$06D1CB |
    db $98,$F8,$74,$FC,$6E,$1E,$1A,$06;$06D1D3 |
    db $0D,$83,$00,$00,$00,$00,$00,$00;$06D1DB |
    db $00,$00,$00,$00,$00,$00,$00,$00;$06D1E3 |
    db $00,$00,$00,$00,$00,$00,$00,$00;$06D1EB |
    db $00,$00,$00,$00,$00,$00,$00,$00;$06D1F3 |
    db $00,$00,$00,$00,$00,$00,$00,$00;$06D1FB |
    db $00,$00,$00,$00,$00,$00,$00,$00;$06D203 |
    db $00,$00,$00,$00,$00,$00,$00,$00;$06D20B |
    db $00,$00,$00,$00,$00,$00,$00,$00;$06D213 |
    db $00,$00,$03,$02,$03,$02,$05,$06;$06D21B |
    db $09,$0E,$0F,$0B,$0F,$09,$07,$07;$06D223 |
    db $07,$05,$03,$02,$03,$02,$07,$04;$06D22B |
    db $0F,$0A,$0F,$0B,$0D,$0A,$07,$05;$06D233 |
    db $05,$05,$01,$01,$00,$01,$00,$00;$06D23B |
    db $8A,$04,$F6,$0F,$FF,$F0,$FF,$DF;$06D243 |
    db $DF,$5F,$FF,$01,$FF,$00,$FF,$00;$06D24B |
    db $FF,$00,$FF,$0F,$F0,$F8,$DF,$F7;$06D253 |
    db $5F,$7F,$CF,$FF,$7F,$FF,$8F,$6F;$06D25B |
    db $47,$3F,$10,$8C,$C4,$C3,$F1,$20;$06D263 |
    db $D4,$98,$00,$FF,$80,$FF,$F0,$7F;$06D26B |
    db $F8,$1F,$FF,$87,$FF,$43,$3F,$20;$06D273 |
    db $9F,$B0,$AC,$A4,$B8,$A8,$B0,$90;$06D27B |
    db $30,$10,$70,$10,$F0,$10,$70,$F0;$06D283 |
    db $D0,$30,$64,$FC,$68,$F8,$70,$F0;$06D28B |
    db $F0,$F0,$F0,$F0,$F0,$F0,$F0,$70;$06D293 |
    db $F0,$10,$67,$47,$A7,$C5,$EE,$85;$06D29B |
    db $D4,$8E,$9D,$CE,$AF,$D3,$4C,$77;$06D2A3 |
    db $38,$37,$7F,$47,$DF,$85,$DF,$84;$06D2AB |
    db $FF,$84,$FF,$8E,$F3,$8B,$77,$52;$06D2B3 |
    db $37,$34,$C6,$C7,$EC,$EC,$C0,$F1;$06D2BB |
    db $C4,$03,$01,$1F,$C4,$FF,$30,$FF;$06D2C3 |
    db $86,$F9,$FF,$FE,$9F,$FC,$FF,$C1;$06D2CB |
    db $3F,$02,$FE,$0C,$F8,$F0,$C0,$00;$06D2D3 |
    db $00,$00,$27,$18,$8E,$70,$1E,$F1;$06D2DB |
    db $9E,$C0,$B9,$EE,$BC,$E0,$B3,$C8;$06D2E3 |
    db $33,$C8,$F8,$18,$F0,$71,$F1,$23;$06D2EB |
    db $43,$24,$6F,$44,$67,$48,$4C,$48;$06D2F3 |
    db $4C,$48,$A2,$AA,$8F,$7B,$6E,$EF;$06D2FB |
    db $1B,$43,$5F,$39,$2F,$18,$27,$1D;$06D303 |
    db $23,$1F,$B6,$7E,$71,$FB,$EC,$9F;$06D30B |
    db $C3,$27,$F9,$10,$F8,$0C,$FD,$06;$06D313 |
    db $FF,$07,$40,$7F,$20,$3F,$10,$1F;$06D31B |
    db $08,$0F,$04,$07,$03,$03,$00,$00;$06D323 |
    db $00,$00,$7F,$40,$3F,$20,$1F,$10;$06D32B |
    db $0F,$08,$07,$06,$03,$03,$00,$00;$06D333 |
    db $00,$00,$C1,$03,$70,$81,$18,$E1;$06D33B |
    db $0C,$F1,$04,$F9,$04,$FB,$C1,$FF;$06D343 |
    db $3E,$3E,$FF,$01,$FF,$01,$FF,$00;$06D34B |
    db $FF,$00,$FF,$00,$FF,$80,$FF,$E3;$06D353 |
    db $3E,$3E,$0F,$0A,$7D,$FD,$82,$FE;$06D35B |
    db $FF,$FF,$80,$80,$80,$80,$00,$00;$06D363 |
    db $00,$00,$FA,$FC,$85,$06,$FE,$83;$06D36B |
    db $FF,$FF,$80,$80,$80,$80,$00,$00;$06D373 |
    db $00,$00,$FE,$62,$FB,$0B,$FC,$97;$06D37B |
    db $53,$5C,$E7,$F8,$13,$3C,$0F,$0F;$06D383 |
    db $00,$00,$62,$01,$0B,$07,$97,$0E;$06D38B |
    db $5F,$B8,$FF,$F0,$3F,$38,$0F,$0F;$06D393 |
    db $00,$00,$C0,$C0,$20,$E0,$C0,$30;$06D39B |
    db $D0,$30,$D0,$30,$90,$70,$E0,$E0;$06D3A3 |
    db $00,$00,$C0,$C0,$E0,$A0,$F0,$30;$06D3AB |
    db $F0,$10,$F0,$10,$F0,$30,$E0,$E0;$06D3B3 |
    db $00,$00,$00,$00,$00,$00,$00,$00;$06D3BB |
    db $00,$00,$00,$00,$00,$00,$00,$00;$06D3C3 |
    db $00,$00,$00,$00,$00,$00,$00,$00;$06D3CB |
    db $00,$00,$00,$00,$00,$00,$00,$00;$06D3D3 |
    db $00,$00,$00,$00,$00,$00,$00,$00;$06D3DB |
    db $00,$00,$00,$00,$00,$00,$00,$00;$06D3E3 |
    db $00,$00,$00,$00,$00,$00,$00,$00;$06D3EB |
    db $00,$00,$00,$00,$00,$00,$00,$00;$06D3F3 |
    db $00,$00,$00,$00,$00,$00,$00,$00;$06D3FB |
    db $00,$00,$00,$00,$00,$00,$00,$00;$06D403 |
    db $00,$00,$00,$00,$00,$00,$00,$00;$06D40B |
    db $00,$00,$00,$00,$00,$00,$00,$00;$06D413 |
    db $00,$00,$00,$00,$00,$00,$00,$00;$06D41B |
    db $00,$00,$00,$00,$01,$01,$02,$03;$06D423 |
    db $03,$02,$00,$00,$00,$00,$00,$00;$06D42B |
    db $00,$00,$00,$00,$01,$01,$03,$02;$06D433 |
    db $03,$02,$00,$00,$00,$00,$1C,$1C;$06D43B |
    db $6E,$72,$A3,$C3,$02,$82,$33,$03;$06D443 |
    db $33,$03,$00,$00,$00,$00,$1C,$1C;$06D44B |
    db $7E,$62,$FF,$83,$FF,$03,$CE,$03;$06D453 |
    db $CE,$03,$00,$00,$00,$00,$00,$00;$06D45B |
    db $FC,$FC,$7B,$7B,$CE,$FE,$B7,$CF;$06D463 |
    db $B7,$CF,$00,$00,$00,$00,$00,$00;$06D46B |
    db $FC,$FC,$87,$FF,$01,$FF,$00,$CF;$06D473 |
    db $00,$CF,$00,$00,$00,$00,$3C,$3C;$06D47B |
    db $5A,$5A,$BD,$81,$BD,$81,$BD,$A5;$06D483 |
    db $19,$19,$00,$00,$00,$00,$3C,$3C;$06D48B |
    db $5A,$66,$81,$C3,$81,$C3,$A5,$C3;$06D493 |
    db $99,$E7,$03,$02,$1F,$1E,$21,$33;$06D49B |
    db $4C,$61,$6C,$40,$70,$40,$3C,$23;$06D4A3 |
    db $1F,$1F,$02,$02,$1E,$1E,$3F,$21;$06D4AB |
    db $73,$40,$73,$40,$7F,$40,$3F,$21;$06D4B3 |
    db $1F,$1F,$DE,$6E,$DF,$6F,$DF,$EF;$06D4BB |
    db $FB,$DB,$BB,$7B,$17,$0D,$83,$03;$06D4C3 |
    db $D2,$E2,$6E,$65,$6F,$64,$EF,$E4;$06D4CB |
    db $DB,$CC,$FB,$3C,$FD,$06,$FF,$02;$06D4D3 |
    db $FE,$C3,$DF,$34,$F9,$C8,$CE,$C6;$06D4DB |
    db $EE,$E7,$B6,$97,$7D,$17,$E9,$2B;$06D4E3 |
    db $DB,$4B,$F4,$18,$CE,$FE,$C5,$FF;$06D4EB |
    db $E4,$DF,$94,$CF,$14,$8F,$2C,$1F;$06D4F3 |
    db $4C,$3F,$E0,$60,$D0,$10,$F8,$A8;$06D4FB |
    db $78,$38,$BC,$B4,$94,$94,$AC,$8C;$06D503 |
    db $AE,$8A,$60,$20,$10,$30,$A8,$18;$06D50B |
    db $B8,$88,$74,$CC,$54,$EC,$6C,$F4;$06D513 |
    db $6A,$F6,$7F,$3F,$F9,$F8,$F9,$F8;$06D51B |
    db $F9,$F8,$F3,$F1,$E7,$E7,$9B,$98;$06D523 |
    db $EF,$60,$3F,$FF,$F8,$07,$F8,$07;$06D52B |
    db $F8,$07,$F1,$0F,$E7,$1E,$98,$7C;$06D533 |
    db $60,$F0,$F8,$C8,$CC,$C4,$EC,$E4;$06D53B |
    db $B4,$94,$7C,$14,$E8,$28,$D8,$48;$06D543 |
    db $84,$B4,$C8,$F8,$C4,$FC,$E4,$DC;$06D54B |
    db $94,$CC,$14,$8C,$28,$18,$48,$38;$06D553 |
    db $BC,$7C,$36,$20,$30,$20,$68,$70;$06D55B |
    db $8F,$F0,$A0,$DF,$97,$CF,$4C,$44;$06D563 |
    db $42,$64,$39,$20,$3F,$20,$7F,$60;$06D56B |
    db $FF,$90,$FF,$88,$FF,$87,$7F,$47;$06D573 |
    db $7F,$47,$4F,$20,$5F,$30,$DF,$20;$06D57B |
    db $9F,$40,$3F,$E1,$BE,$E0,$BE,$A0;$06D583 |
    db $7E,$E3,$E0,$10,$F0,$00,$E0,$00;$06D58B |
    db $C0,$20,$E1,$40,$E0,$C1,$A0,$C1;$06D593 |
    db $E3,$81,$7F,$FF,$7F,$FF,$7D,$FD;$06D59B |
    db $7D,$FD,$78,$F8,$70,$70,$02,$00;$06D5A3 |
    db $06,$00,$80,$FF,$80,$FF,$82,$FF;$06D5AB |
    db $82,$FF,$87,$FF,$8F,$FF,$FF,$FF;$06D5B3 |
    db $FF,$FF,$FE,$FE,$FF,$FF,$FD,$FD;$06D5BB |
    db $FF,$FF,$FB,$FA,$F5,$F4,$67,$64;$06D5C3 |
    db $0F,$08,$01,$FF,$01,$FF,$03,$FF;$06D5CB |
    db $03,$FE,$06,$FE,$0C,$FE,$9C,$FC;$06D5D3 |
    db $F8,$F8,$F4,$94,$F8,$98,$E8,$28;$06D5DB |
    db $F8,$38,$D8,$58,$E4,$7C,$AE,$B2;$06D5E3 |
    db $D5,$E3,$94,$8C,$98,$08,$28,$18;$06D5EB |
    db $38,$18,$58,$38,$7C,$34,$BE,$62;$06D5F3 |
    db $FF,$41,$00,$00,$00,$00,$00,$00;$06D5FB |
    db $E0,$E0,$98,$18,$FC,$FC,$FE,$C6;$06D603 |
    db $FA,$CA,$00,$00,$00,$00,$00,$00;$06D60B |
    db $E0,$E0,$F8,$78,$3C,$E4,$46,$C2;$06D613 |
    db $CA,$86,$04,$06,$06,$04,$06,$04;$06D61B |
    db $05,$06,$06,$07,$03,$03,$03,$03;$06D623 |
    db $03,$03,$07,$04,$07,$04,$07,$04;$06D62B |
    db $07,$04,$07,$06,$03,$03,$03,$03;$06D633 |
    db $03,$03,$03,$03,$07,$03,$04,$03;$06D63B |
    db $20,$01,$F0,$E0,$F4,$E8,$FE,$C7;$06D643 |
    db $DF,$EF,$FE,$03,$FE,$03,$FF,$01;$06D64B |
    db $FF,$00,$FF,$E0,$EF,$10,$C7,$CE;$06D653 |
    db $EF,$E7,$CF,$FF,$FF,$FF,$FF,$FF;$06D65B |
    db $3E,$BE,$00,$E0,$43,$3C,$8B,$07;$06D663 |
    db $D0,$E0,$00,$FF,$00,$FF,$00,$FF;$06D66B |
    db $C1,$FF,$FF,$7F,$FF,$1F,$FF,$03;$06D673 |
    db $FF,$C0,$C3,$C1,$A6,$A2,$BC,$9C;$06D67B |
    db $30,$10,$70,$10,$F0,$10,$F0,$F0;$06D683 |
    db $D0,$30,$41,$FF,$62,$FE,$7C,$FC;$06D68B |
    db $F0,$F0,$F0,$F0,$F0,$F0,$F0,$F0;$06D693 |
    db $F0,$10,$08,$0E,$18,$17,$16,$18;$06D69B |
    db $18,$1F,$0C,$18,$12,$1C,$08,$30;$06D6A3 |
    db $36,$20,$0F,$0B,$1F,$10,$19,$10;$06D6AB |
    db $1F,$18,$1F,$18,$1F,$10,$3F,$20;$06D6B3 |
    db $39,$20,$4F,$45,$2F,$1F,$BF,$78;$06D6BB |
    db $70,$FF,$6E,$FF,$3E,$60,$4E,$20;$06D6C3 |
    db $4F,$21,$FD,$C7,$FF,$0E,$F8,$38;$06D6CB |
    db $FF,$FF,$FF,$F1,$E0,$31,$E0,$11;$06D6D3 |
    db $E1,$10,$87,$B7,$97,$57,$6C,$74;$06D6DB |
    db $9B,$CB,$1C,$1C,$8F,$9E,$C5,$CC;$06D6E3 |
    db $E1,$E1,$BC,$7F,$6C,$FF,$8F,$F7;$06D6EB |
    db $37,$CF,$E3,$1F,$61,$9E,$33,$CC;$06D6F3 |
    db $1E,$E1,$36,$02,$36,$02,$76,$02;$06D6FB |
    db $7C,$04,$FC,$F4,$98,$18,$FC,$FC;$06D703 |
    db $FE,$C6,$F2,$FE,$F2,$FE,$F2,$FE;$06D70B |
    db $F4,$FC,$F4,$FC,$F8,$78,$3C,$E4;$06D713 |
    db $46,$C2,$FE,$C2,$F4,$13,$A2,$9B;$06D71B |
    db $11,$9F,$07,$5F,$0F,$7F,$5F,$FF;$06D723 |
    db $5F,$FF,$C2,$81,$13,$0F,$9C,$7F;$06D72B |
    db $E0,$FF,$A0,$DF,$80,$FF,$80,$FF;$06D733 |
    db $80,$FF,$94,$54,$6C,$74,$9B,$CB;$06D73B |
    db $1C,$1C,$8F,$9E,$C5,$CC,$E1,$E1;$06D743 |
    db $F3,$FB,$6C,$FC,$8C,$F4,$37,$CF;$06D74B |
    db $E3,$1F,$61,$9E,$33,$CC,$1E,$E1;$06D753 |
    db $04,$FB,$D9,$8D,$61,$49,$20,$38;$06D75B |
    db $14,$18,$08,$0F,$02,$07,$01,$01;$06D763 |
    db $00,$00,$FD,$8E,$79,$4E,$38,$2F;$06D76B |
    db $18,$1F,$0F,$0F,$07,$06,$01,$01;$06D773 |
    db $00,$00,$F0,$F4,$FF,$F4,$0F,$0B;$06D77B |
    db $1D,$0D,$10,$F0,$10,$30,$E0,$E0;$06D783 |
    db $00,$00,$F7,$0F,$F7,$0F,$0F,$FF;$06D78B |
    db $0D,$FD,$F0,$F0,$F0,$10,$E0,$E0;$06D793 |
    db $00,$00,$F8,$00,$F3,$01,$FE,$E6;$06D79B |
    db $DB,$BA,$FF,$F0,$7F,$63,$3B,$3B;$06D7A3 |
    db $1C,$1C,$FF,$FF,$FF,$FF,$FE,$FF;$06D7AB |
    db $BA,$7C,$F0,$80,$63,$40,$3B,$27;$06D7B3 |
    db $1C,$1C,$FC,$65,$FA,$CB,$FC,$9F;$06D7BB |
    db $EC,$2F,$F3,$F3,$C0,$C0,$00,$00;$06D7C3 |
    db $00,$00,$E5,$C3,$CB,$86,$9F,$06;$06D7CB |
    db $2F,$1C,$F3,$33,$C0,$C0,$00,$00;$06D7D3 |
    db $00,$00,$8A,$06,$86,$02,$83,$01;$06D7DB |
    db $63,$81,$1D,$E3,$C2,$FE,$3C,$3C;$06D7E3 |
    db $00,$00,$FE,$02,$FE,$02,$FF,$01;$06D7EB |
    db $FF,$01,$FF,$01,$FE,$C2,$3C,$3C;$06D7F3 |
    db $00,$00,$9C,$9C,$3E,$12,$7B,$21;$06D7FB |
    db $E1,$C1,$23,$C1,$EF,$F1,$79,$6F;$06D803 |
    db $F6,$46,$9C,$7C,$1E,$F2,$37,$E1;$06D80B |
    db $FF,$C1,$FF,$01,$FF,$E1,$6F,$99;$06D813 |
    db $46,$8E                    ;$06D81B |

CODE_JL_06D81D:
    JSR.W CODE_FN_06E768          ;$06D81D |
    STZ.W P2_Frame_Gameplay       ;$06D820 |
    LDA.W P1_Frame_Gameplay       ;$06D823 |
    STA.W P2_LastXDirectionalInput;$06D826 |
    STZ.B IdentifySNES            ;$06D829 |
    STZ.B DSP_P                   ;$06D82B |
    STZ.B $1A                     ;$06D82D |
    LDA.W $7493                   ;$06D82F |
    CMP.W #$000C                  ;$06D832 |
    BNE CODE_06D83E               ;$06D835 |

CODE_06D837:
    LDA.W Kirby_X_Pos             ;$06D837 |
    STA.B SNES_WaitForCommand_waitForMessage;$06D83A |
    BRA CODE_06D84E               ;$06D83C |

CODE_06D83E:
    LDA.W $7493                   ;$06D83E |
    CMP.W #$000E                  ;$06D841 |
    BNE CODE_06D84E               ;$06D844 |
    LDA.W Helper_Ability          ;$06D846 |
    CMP.W #$000D                  ;$06D849 |
    BEQ CODE_06D837               ;$06D84C |

CODE_06D84E:
    LDA.W $75CF                   ;$06D84E |
    BEQ CODE_06D867               ;$06D851 |
    LDA.W #$0002                  ;$06D853 |
    JSR.W CODE_FN_06E2D0          ;$06D856 |
    LDY.B DSP_ENVX                ;$06D859 |
    BMI CODE_06D867               ;$06D85B |
    LDA.W Obj_XPosition,Y         ;$06D85D |
    STA.B SNES_WaitForCommand_waitForMessage;$06D860 |
    LDA.W Obj_YPosition,Y         ;$06D862 |
    STA.B $16                     ;$06D865 |

CODE_06D867:
    LDA.B $1A                     ;$06D867 |
    CMP.W #$0006                  ;$06D869 |

CODE_06D86C:
    BCS CODE_06D86C               ;$06D86C |
    ASL A                         ;$06D86E |
    TAX                           ;$06D86F |
    LDA.W #$D882                  ;$06D870 |
    PHA                           ;$06D873 |
    JMP.W (DATA8_06D877,X)        ;$06D874 |

DATA8_06D877:
    db $26,$DC,$6B,$DE,$D0,$D8,$53,$DB;$06D877 |
    db $B2,$DD,$85,$D8            ;$06D87F |
    BRA CODE_06D867               ;$06D883 |
    STZ.W $3642                   ;$06D885 |
    STZ.W P1_Frame_Gameplay       ;$06D888 |
    LDA.B DSP_P                   ;$06D88B |
    BNE CODE_06D8AE               ;$06D88D |
    LDA.B IdentifySNES            ;$06D88F |
    AND.W #$0300                  ;$06D891 |
    CMP.W #$0300                  ;$06D894 |
    BEQ CODE_06D8A3               ;$06D897 |
    LDA.B IdentifySNES            ;$06D899 |
    AND.W #$0C00                  ;$06D89B |
    CMP.W #$0C00                  ;$06D89E |
    BNE CODE_06D8A5               ;$06D8A1 |

CODE_06D8A3:
    STZ.B IdentifySNES            ;$06D8A3 |

CODE_06D8A5:
    LDA.B IdentifySNES            ;$06D8A5 |
    BEQ CODE_06D8BD               ;$06D8A7 |
    STA.W P1_Frame_Gameplay       ;$06D8A9 |
    BRA CODE_06D8BD               ;$06D8AC |

CODE_06D8AE:
    LSR A                         ;$06D8AE |
    LDX.B IdentifySNES            ;$06D8AF |
    STX.W P1_Frame_Gameplay       ;$06D8B1 |
    DEC A                         ;$06D8B4 |
    BNE CODE_06D8BA               ;$06D8B5 |
    LDX.W #$0000                  ;$06D8B7 |

CODE_06D8BA:
    STX.W $3642                   ;$06D8BA |

CODE_06D8BD:
    PLA                           ;$06D8BD |
    RTL                           ;$06D8BE |

CODE_FN_06D8BF:
    JSR.W CODE_FN_06D8DB          ;$06D8BF |
    LDA.W $7AC3                   ;$06D8C2 |
    AND.W #$0001                  ;$06D8C5 |
    BEQ CODE_06D8CD               ;$06D8C8 |
    JMP.W CODE_JP_06DB8E          ;$06D8CA |

CODE_06D8CD:
    JMP.W CODE_JP_06DBB7          ;$06D8CD |
    LDA.W $7AC3                   ;$06D8D0 |
    AND.W #$0058                  ;$06D8D3 |
    BEQ CODE_FN_06D8DB            ;$06D8D6 |
    JMP.W CODE_JP_06D973          ;$06D8D8 |

CODE_FN_06D8DB:
    LDA.W $7AC3                   ;$06D8DB |
    BIT.W #$0010                  ;$06D8DE |
    BEQ CODE_06D8EB               ;$06D8E1 |
    LDA.W #$0020                  ;$06D8E3 |
    TRB.W $7AC3                   ;$06D8E6 |
    BRA CODE_06D926               ;$06D8E9 |

CODE_06D8EB:
    LDA.W $7495                   ;$06D8EB |
    CMP.W #$000C                  ;$06D8EE |
    BEQ CODE_06D903               ;$06D8F1 |
    LDA.W $7AC3                   ;$06D8F3 |
    AND.W #$0020                  ;$06D8F6 |
    BEQ CODE_06D926               ;$06D8F9 |
    LDA.W $7495                   ;$06D8FB |
    CMP.W #$000C                  ;$06D8FE |
    BNE CODE_06D91D               ;$06D901 |

CODE_06D903:
    LDA.W #$0020                  ;$06D903 |
    TSB.W $7AC3                   ;$06D906 |
    LDA.W $6A04                   ;$06D909 |
    CMP.W Kirby_Y_Pos             ;$06D90C |
    BEQ CODE_06D923               ;$06D90F |
    LDA.W #$0400                  ;$06D911 |
    BCC CODE_06D919               ;$06D914 |
    LDA.W #$0800                  ;$06D916 |

CODE_06D919:
    TSB.B IdentifySNES            ;$06D919 |
    BRA CODE_06D923               ;$06D91B |

CODE_06D91D:
    LDA.W #$0020                  ;$06D91D |
    TRB.W $7AC3                   ;$06D920 |

CODE_06D923:
    JMP.W CODE_JP_06D98E          ;$06D923 |

CODE_06D926:
    LDA.W $7ACB                   ;$06D926 |
    AND.W #$00FF                  ;$06D929 |
    BEQ CODE_06D93C               ;$06D92C |
    SEP #$20                      ;$06D92E |
    DEC.W $7ACB                   ;$06D930 |
    REP #$20                      ;$06D933 |
    LDA.W #$0400                  ;$06D935 |
    TSB.B IdentifySNES            ;$06D938 |
    BRA CODE_JP_06D98E            ;$06D93A |

CODE_06D93C:
    LDA.W $7AC5                   ;$06D93C |
    CMP.W #$0003                  ;$06D93F |
    BNE CODE_06D953               ;$06D942 |
    db $AD,$99,$74,$C9,$06,$00,$D0,$1F;$06D944 |
    db $CD,$95,$74,$D0,$22,$80,$3B;$06D94C |

CODE_06D953:
    STZ.B $28                     ;$06D953 |
    JSR.W CODE_FN_06D991          ;$06D955 |
    JSR.W CODE_FN_06DB06          ;$06D958 |
    LDA.B $28                     ;$06D95B |
    TAX                           ;$06D95D |
    BEQ CODE_JP_06D973            ;$06D95E |
    AND.W #$0002                  ;$06D960 |
    BNE CODE_06D97B               ;$06D963 |
    TXA                           ;$06D965 |
    AND.W #$0001                  ;$06D966 |
    BNE CODE_06D983               ;$06D969 |
    db $A9,$03,$00,$A2,$02,$00,$80,$16;$06D96B |

CODE_JP_06D973:
    LDX.W #$0000                  ;$06D973 |
    LDA.W #$0000                  ;$06D976 |
    BRA CODE_06D989               ;$06D979 |

CODE_06D97B:
    LDX.W #$0004                  ;$06D97B |
    LDA.W #$0002                  ;$06D97E |
    BRA CODE_06D989               ;$06D981 |

CODE_06D983:
    LDX.W #$0002                  ;$06D983 |
    LDA.W #$0001                  ;$06D986 |

CODE_06D989:
    STA.W $7AC5                   ;$06D989 |
    STX.B DSP_P                   ;$06D98C |

CODE_JP_06D98E:
    INC.B $1A                     ;$06D98E |
    RTS                           ;$06D990 |

CODE_FN_06D991:
    LDA.W $7AC7                   ;$06D991 |
    CMP.W #$0000                  ;$06D994 |
    BEQ CODE_06D9A4               ;$06D997 |
    LDX.W #$0000                  ;$06D999 |
    JSR.W CODE_FN_06E1ED          ;$06D99C |
    BCC CODE_06D9A4               ;$06D99F |
    JMP.W CODE_JP_06DA30          ;$06D9A1 |

CODE_06D9A4:
    STZ.B DSP_SRCN                ;$06D9A4 |
    LDA.W $698A                   ;$06D9A6 |
    SEC                           ;$06D9A9 |
    SBC.B SNES_WaitForCommand_waitForMessage;$06D9AA |
    BPL CODE_06D9B0               ;$06D9AC |
    DEC.B DSP_SRCN                ;$06D9AE |

CODE_06D9B0:
    BPL CODE_06D9B6               ;$06D9B0 |
    EOR.W #$FFFF                  ;$06D9B2 |
    INC A                         ;$06D9B5 |

CODE_06D9B6:
    PHA                           ;$06D9B6 |
    LDA.W $7AC3                   ;$06D9B7 |
    AND.W #$0010                  ;$06D9BA |
    BEQ CODE_06D9C5               ;$06D9BD |
    PLA                           ;$06D9BF |
    CLC                           ;$06D9C0 |
    ADC.W #$000F                  ;$06D9C1 |
    PHA                           ;$06D9C4 |

CODE_06D9C5:
    PLA                           ;$06D9C5 |
    CMP.W #$002D                  ;$06D9C6 |
    BCS CODE_06DA21               ;$06D9C9 |
    PHA                           ;$06D9CB |
    LDA.W $6A04                   ;$06D9CC |
    SEC                           ;$06D9CF |
    SBC.B $16                     ;$06D9D0 |
    BPL CODE_06D9D8               ;$06D9D2 |
    EOR.W #$FFFF                  ;$06D9D4 |
    INC A                         ;$06D9D7 |

CODE_06D9D8:
    CMP.W #$0030                  ;$06D9D8 |
    PLA                           ;$06D9DB |
    BCS CODE_06DA17               ;$06D9DC |
    LDX.W $7493                   ;$06D9DE |
    CPX.W #$000C                  ;$06D9E1 |
    BEQ CODE_06DA17               ;$06D9E4 |
    CPX.W #$000E                  ;$06D9E6 |
    BNE CODE_06D9F3               ;$06D9E9 |
    LDX.W Helper_Ability          ;$06D9EB |
    CPX.W #$000D                  ;$06D9EE |
    BEQ CODE_06DA17               ;$06D9F1 |

CODE_06D9F3:
    LDX.W $75CF                   ;$06D9F3 |
    BNE CODE_06DA17               ;$06D9F6 |
    LDX.W $7AC7                   ;$06D9F8 |
    CPX.W #$0000                  ;$06D9FB |
    BNE CODE_06DA05               ;$06D9FE |
    CMP.W #$0020                  ;$06DA00 |
    BRA CODE_06DA08               ;$06DA03 |

CODE_06DA05:
    CMP.W #$0014                  ;$06DA05 |

CODE_06DA08:
    BCC CODE_06DA3B               ;$06DA08 |
    LDX.W $7AC5                   ;$06DA0A |
    CPX.W #$0000                  ;$06DA0D |
    BNE CODE_06DA1C               ;$06DA10 |
    CMP.W #$000A                  ;$06DA12 |
    BCC CODE_06DA3B               ;$06DA15 |

CODE_06DA17:
    CMP.W #$0000                  ;$06DA17 |
    BEQ CODE_06DA3B               ;$06DA1A |

CODE_06DA1C:
    LDX.W #$0001                  ;$06DA1C |
    BRA CODE_06DA24               ;$06DA1F |

CODE_06DA21:
    LDX.W #$0002                  ;$06DA21 |

CODE_06DA24:
    LDA.W #$0100                  ;$06DA24 |
    LDY.B DSP_SRCN                ;$06DA27 |
    BMI CODE_06DA43               ;$06DA29 |
    LDA.W #$0200                  ;$06DA2B |
    BRA CODE_06DA43               ;$06DA2E |

CODE_JP_06DA30:
    LDX.W #$0003                  ;$06DA30 |
    LDA.W P1_Frame_Gameplay       ;$06DA33 |
    EOR.W #$0300                  ;$06DA36 |
    BRA CODE_06DA43               ;$06DA39 |

CODE_06DA3B:
    BEQ CODE_06DA3D               ;$06DA3B |

CODE_06DA3D:
    LDX.W #$0000                  ;$06DA3D |
    LDA.W #$0000                  ;$06DA40 |

CODE_06DA43:
    TSB.B IdentifySNES            ;$06DA43 |
    TXA                           ;$06DA45 |
    TSB.B $28                     ;$06DA46 |
    STX.W $7AC7                   ;$06DA48 |
    LDA.B $16                     ;$06DA4B |
    SEC                           ;$06DA4D |
    SBC.W $6A04                   ;$06DA4E |
    BMI CODE_06DA96               ;$06DA51 |
    CMP.W #$0018                  ;$06DA53 |
    BCC CODE_06DA96               ;$06DA56 |
    LDA.W $7493                   ;$06DA58 |
    CMP.W #$000C                  ;$06DA5B |
    BNE CODE_06DA71               ;$06DA5E |
    LDA.W $698A                   ;$06DA60 |
    SEC                           ;$06DA63 |
    SBC.B SNES_WaitForCommand_waitForMessage;$06DA64 |
    BPL CODE_06DA6C               ;$06DA66 |
    EOR.W #$FFFF                  ;$06DA68 |
    INC A                         ;$06DA6B |

CODE_06DA6C:
    CMP.W #$0002                  ;$06DA6C |
    BCS CODE_06DA96               ;$06DA6F |

CODE_06DA71:
    LDX.W $698A                   ;$06DA71 |
    LDA.W $6A04                   ;$06DA74 |
    CLC                           ;$06DA77 |
    ADC.W #$0018                  ;$06DA78 |
    TAY                           ;$06DA7B |
    JSL.L CODE_FL_01CE20          ;$06DA7C |
    AND.W #$0070                  ;$06DA80 |
    CMP.W #$0030                  ;$06DA83 |
    BNE CODE_06DA96               ;$06DA86 |
    LDA.W #$0400                  ;$06DA88 |
    TSB.B IdentifySNES            ;$06DA8B |
    SEP #$20                      ;$06DA8D |
    LDA.B #$0A                    ;$06DA8F |
    STA.W $7ACB                   ;$06DA91 |
    REP #$20                      ;$06DA94 |

CODE_06DA96:
    LDA.W $7493                   ;$06DA96 |
    CMP.W #$000C                  ;$06DA99 |
    BNE CODE_06DADA               ;$06DA9C |
    LDA.W $6A04                   ;$06DA9E |
    SEC                           ;$06DAA1 |
    SBC.W Kirby_Y_Pos             ;$06DAA2 |
    BPL CODE_06DAAB               ;$06DAA5 |
    EOR.W #$FFFF                  ;$06DAA7 |
    INC A                         ;$06DAAA |

CODE_06DAAB:
    CMP.W #$0030                  ;$06DAAB |
    BCC CODE_06DADA               ;$06DAAE |
    LDX.W $698A                   ;$06DAB0 |
    LDY.W $6A04                   ;$06DAB3 |
    JSL.L CODE_FL_01CE20          ;$06DAB6 |
    AND.W #$007F                  ;$06DABA |
    CMP.W #$000E                  ;$06DABD |
    BNE CODE_06DADA               ;$06DAC0 |
    LDA.W #$0020                  ;$06DAC2 |
    TSB.W $7AC3                   ;$06DAC5 |
    LDA.W $6A04                   ;$06DAC8 |
    CMP.W Kirby_Y_Pos             ;$06DACB |
    BEQ CODE_06DADA               ;$06DACE |
    LDA.W #$0400                  ;$06DAD0 |
    BCC CODE_06DAD8               ;$06DAD3 |
    LDA.W #$0800                  ;$06DAD5 |

CODE_06DAD8:
    TSB.B IdentifySNES            ;$06DAD8 |

CODE_06DADA:
    LDA.W Helper_Ability          ;$06DADA |
    CMP.W #$000C                  ;$06DADD |
    BNE CODE_06DB05               ;$06DAE0 |
    STZ.B $2A                     ;$06DAE2 |
    LDA.W $6A04                   ;$06DAE4 |
    SEC                           ;$06DAE7 |
    SBC.B $16                     ;$06DAE8 |
    BPL CODE_06DAEE               ;$06DAEA |
    DEC.B $2A                     ;$06DAEC |

CODE_06DAEE:
    BPL CODE_06DAF4               ;$06DAEE |
    EOR.W #$FFFF                  ;$06DAF0 |
    INC A                         ;$06DAF3 |

CODE_06DAF4:
    CMP.W #$0001                  ;$06DAF4 |
    BCC CODE_06DB05               ;$06DAF7 |
    LDA.W #$0800                  ;$06DAF9 |
    LDY.B $2A                     ;$06DAFC |
    BPL CODE_06DB03               ;$06DAFE |
    LDA.W #$0400                  ;$06DB00 |

CODE_06DB03:
    TSB.B IdentifySNES            ;$06DB03 |

CODE_06DB05:
    RTS                           ;$06DB05 |

CODE_FN_06DB06:
    LDA.W $36CA                   ;$06DB06 |
    BEQ CODE_06DB52               ;$06DB09 |
    LDA.W $7AC9                   ;$06DB0B |
    BEQ CODE_06DB18               ;$06DB0E |
    LDX.W #$0002                  ;$06DB10 |
    JSR.W CODE_FN_06E1ED          ;$06DB13 |
    BCS CODE_06DB43               ;$06DB16 |

CODE_06DB18:
    STZ.B $2A                     ;$06DB18 |
    LDA.W $6A04                   ;$06DB1A |
    SEC                           ;$06DB1D |
    SBC.B $16                     ;$06DB1E |
    BPL CODE_06DB24               ;$06DB20 |
    DEC.B $2A                     ;$06DB22 |

CODE_06DB24:
    BPL CODE_06DB2A               ;$06DB24 |
    EOR.W #$FFFF                  ;$06DB26 |
    INC A                         ;$06DB29 |

CODE_06DB2A:
    CMP.W #$0030                  ;$06DB2A |
    BCS CODE_06DB34               ;$06DB2D |
    CMP.W #$0018                  ;$06DB2F |
    BCC CODE_06DB43               ;$06DB32 |

CODE_06DB34:
    LDX.W #$0001                  ;$06DB34 |
    LDA.W #$8000                  ;$06DB37 |
    LDY.B $2A                     ;$06DB3A |
    BPL CODE_06DB4B               ;$06DB3C |
    LDA.W #$0400                  ;$06DB3E |
    BRA CODE_06DB4B               ;$06DB41 |

CODE_06DB43:
    LDX.W #$0000                  ;$06DB43 |
    LDA.W #$0000                  ;$06DB46 |
    ORA.B IdentifySNES            ;$06DB49 |

CODE_06DB4B:
    STA.B IdentifySNES            ;$06DB4B |
    STX.B $28                     ;$06DB4D |
    STX.W $7AC9                   ;$06DB4F |

CODE_06DB52:
    RTS                           ;$06DB52 |
    LDA.W $7AC3                   ;$06DB53 |
    AND.W #$0039                  ;$06DB56 |
    BEQ CODE_06DB63               ;$06DB59 |
    AND.W #$0001                  ;$06DB5B |
    BNE CODE_JP_06DB8E            ;$06DB5E |
    JMP.W CODE_JP_06DC0F          ;$06DB60 |

CODE_06DB63:
    LDA.B DSP_P                   ;$06DB63 |
    BNE CODE_JP_06DBB7            ;$06DB65 |
    LDA.W $6A04                   ;$06DB67 |
    SEC                           ;$06DB6A |
    SBC.B $16                     ;$06DB6B |
    BMI CODE_06DB74               ;$06DB6D |
    CMP.W #$0030                  ;$06DB6F |
    BCS CODE_06DB81               ;$06DB72 |

CODE_06DB74:
    LDA.W $7493                   ;$06DB74 |
    CMP.W #$000E                  ;$06DB77 |
    BCC CODE_06DB8B               ;$06DB7A |
    CMP.W #$001F                  ;$06DB7C |
    BCS CODE_06DB8B               ;$06DB7F |

CODE_06DB81:
    JSR.W CODE_FN_06DC12          ;$06DB81 |
    BCC CODE_06DB8B               ;$06DB84 |
    JSR.W CODE_FN_06E286          ;$06DB86 |
    BCS CODE_06DC03               ;$06DB89 |

CODE_06DB8B:
    JMP.W CODE_JP_06DC0F          ;$06DB8B |

CODE_JP_06DB8E:
    LDA.W $7495                   ;$06DB8E |
    CMP.W #$0020                  ;$06DB91 |
    BEQ CODE_06DB9B               ;$06DB94 |
    LDA.W $36EE                   ;$06DB96 |
    BEQ CODE_06DBA3               ;$06DB99 |

CODE_06DB9B:
    LDA.W #$0001                  ;$06DB9B |
    TRB.W $7AC3                   ;$06DB9E |
    BRA CODE_JP_06DC0F            ;$06DBA1 |

CODE_06DBA3:
    LDA.W $6BEC                   ;$06DBA3 |
    BMI CODE_JP_06DC0F            ;$06DBA6 |
    LDA.W $6A04                   ;$06DBA8 |
    SEC                           ;$06DBAB |
    SBC.B $16                     ;$06DBAC |
    BMI CODE_JP_06DC0F            ;$06DBAE |
    CMP.W #$0018                  ;$06DBB0 |
    BCC CODE_JP_06DC0F            ;$06DBB3 |
    BRA CODE_06DC03               ;$06DBB5 |

CODE_JP_06DBB7:
    LDA.W Helper_Ability          ;$06DBB7 |
    CMP.W #$000D                  ;$06DBBA |
    BNE CODE_06DBDF               ;$06DBBD |
    LDA.W Kirby_X_Pos             ;$06DBBF |
    SEC                           ;$06DBC2 |
    SBC.W $698A                   ;$06DBC3 |
    BPL CODE_06DBCC               ;$06DBC6 |
    EOR.W #$FFFF                  ;$06DBC8 |
    INC A                         ;$06DBCB |

CODE_06DBCC:
    CMP.W #$0018                  ;$06DBCC |
    BCS CODE_06DBDF               ;$06DBCF |
    LDA.W $6B70                   ;$06DBD1 |
    BPL CODE_06DBDA               ;$06DBD4 |
    EOR.W #$FFFF                  ;$06DBD6 |
    INC A                         ;$06DBD9 |

CODE_06DBDA:
    CMP.W #$0200                  ;$06DBDA |
    BCC CODE_JP_06DC0F            ;$06DBDD |

CODE_06DBDF:
    JSR.W CODE_FN_06E231          ;$06DBDF |
    BCS CODE_06DBE9               ;$06DBE2 |
    JSR.W CODE_FN_06E25F          ;$06DBE4 |
    BCS CODE_06DBF9               ;$06DBE7 |

CODE_06DBE9:
    LDA.W $6A04                   ;$06DBE9 |
    SEC                           ;$06DBEC |
    SBC.W Kirby_Y_Pos             ;$06DBED |
    BMI CODE_JP_06DC0F            ;$06DBF0 |
    LDA.W $7AD1                   ;$06DBF2 |
    BNE CODE_JP_06DC0F            ;$06DBF5 |
    BRA CODE_06DC03               ;$06DBF7 |

CODE_06DBF9:
    JSR.W CODE_FN_06DC12          ;$06DBF9 |
    BCC CODE_JP_06DC0F            ;$06DBFC |
    JSR.W CODE_FN_06E28B          ;$06DBFE |
    BCC CODE_JP_06DC0F            ;$06DC01 |

CODE_06DC03:
    LDA.W #$8000                  ;$06DC03 |
    STA.W P2_Frame_Gameplay       ;$06DC06 |
    LDA.W #$0001                  ;$06DC09 |
    TSB.W $7AC3                   ;$06DC0C |

CODE_JP_06DC0F:
    INC.B $1A                     ;$06DC0F |
    RTS                           ;$06DC11 |

CODE_FN_06DC12:
    LDA.W $6A04                   ;$06DC12 |
    SEC                           ;$06DC15 |
    SBC.W Kirby_Y_Pos             ;$06DC16 |
    BMI CODE_06DC24               ;$06DC19 |
    BEQ CODE_06DC24               ;$06DC1B |
    CMP.W #$0030                  ;$06DC1D |
    BCC CODE_06DC24               ;$06DC20 |
    SEC                           ;$06DC22 |
    RTS                           ;$06DC23 |

CODE_06DC24:
    CLC                           ;$06DC24 |
    RTS                           ;$06DC25 |
    LDA.W #$0040                  ;$06DC26 |
    TRB.W $7AC3                   ;$06DC29 |
    LDA.W $7495                   ;$06DC2C |
    CMP.W #$0032                  ;$06DC2F |
    BNE CODE_06DC37               ;$06DC32 |
    JMP.W CODE_JP_06DDAC          ;$06DC34 |

CODE_06DC37:
    LDA.W $7AC3                   ;$06DC37 |
    BIT.W #$0002                  ;$06DC3A |
    BEQ CODE_06DC42               ;$06DC3D |
    JMP.W CODE_JP_06DD29          ;$06DC3F |

CODE_06DC42:
    BIT.W #$0004                  ;$06DC42 |
    BEQ CODE_06DC4A               ;$06DC45 |
    JMP.W CODE_JP_06DD59          ;$06DC47 |

CODE_06DC4A:
    LDA.W $7495                   ;$06DC4A |
    CMP.W #$0036                  ;$06DC4D |
    BNE CODE_06DC66               ;$06DC50 |
    SEP #$20                      ;$06DC52 |
    INC.W $7ACC                   ;$06DC54 |
    LDA.W $7ACC                   ;$06DC57 |
    CMP.B #$5A                    ;$06DC5A |
    BCC CODE_06DC6B               ;$06DC5C |
    STZ.W $7ACC                   ;$06DC5E |
    REP #$20                      ;$06DC61 |
    JMP.W CODE_JP_06DD0C          ;$06DC63 |

CODE_06DC66:
    SEP #$20                      ;$06DC66 |
    STZ.W $7ACC                   ;$06DC68 |

CODE_06DC6B:
    REP #$20                      ;$06DC6B |
    JSR.W CODE_FN_06E686          ;$06DC6D |
    BCC CODE_06DCE3               ;$06DC70 |
    BNE CODE_06DC96               ;$06DC72 |
    TXA                           ;$06DC74 |
    BPL CODE_06DC80               ;$06DC75 |
    EOR.W #$FFFF                  ;$06DC77 |
    INC A                         ;$06DC7A |
    CMP.W #$0008                  ;$06DC7B |
    BCS CODE_06DCA8               ;$06DC7E |

CODE_06DC80:
    LDA.W Helper_Ability          ;$06DC80 |
    CMP.W #$000C                  ;$06DC83 |
    BEQ CODE_06DCA8               ;$06DC86 |
    LDA.W #$8000                  ;$06DC88 |
    STA.W P2_Frame_Gameplay       ;$06DC8B |
    LDA.W #$0001                  ;$06DC8E |
    TSB.W $7AC3                   ;$06DC91 |
    BRA CODE_06DCAE               ;$06DC94 |

CODE_06DC96:
    LDA.W $7AC3                   ;$06DC96 |
    AND.W #$0008                  ;$06DC99 |
    BNE CODE_06DCA8               ;$06DC9C |
    LDA.W $7AD1                   ;$06DC9E |
    BEQ CODE_JP_06DD0C            ;$06DCA1 |
    LDA.W $36EE                   ;$06DCA3 |
    BEQ CODE_JP_06DD0C            ;$06DCA6 |

CODE_06DCA8:
    LDA.W #$001E                  ;$06DCA8 |
    STA.W $7AD1                   ;$06DCAB |

CODE_06DCAE:
    LDA.W #$0040                  ;$06DCAE |
    TSB.W $7AC3                   ;$06DCB1 |
    LDX.W #$0030                  ;$06DCB4 |
    LDA.W $698A                   ;$06DCB7 |
    SEC                           ;$06DCBA |
    SBC.W Obj_XPosition,Y         ;$06DCBB |
    BPL CODE_06DCC3               ;$06DCBE |
    LDX.W #$FFD0                  ;$06DCC0 |

CODE_06DCC3:
    TXA                           ;$06DCC3 |
    CLC                           ;$06DCC4 |
    ADC.W Obj_XPosition,Y         ;$06DCC5 |
    STA.B SNES_WaitForCommand_waitForMessage;$06DCC8 |
    LDX.W #$0030                  ;$06DCCA |
    LDA.W $6A04                   ;$06DCCD |
    SEC                           ;$06DCD0 |
    SBC.W Obj_YPosition,Y         ;$06DCD1 |
    BPL CODE_06DCD9               ;$06DCD4 |
    LDX.W #$FFD0                  ;$06DCD6 |

CODE_06DCD9:
    TXA                           ;$06DCD9 |
    CLC                           ;$06DCDA |
    ADC.W Obj_YPosition,Y         ;$06DCDB |
    STA.B $16                     ;$06DCDE |
    JSR.W CODE_FN_06D8BF          ;$06DCE0 |

CODE_06DCE3:
    LDA.W $698A                   ;$06DCE3 |
    SEC                           ;$06DCE6 |
    SBC.W Kirby_X_Pos             ;$06DCE7 |
    BPL CODE_06DCF0               ;$06DCEA |
    EOR.W #$FFFF                  ;$06DCEC |
    INC A                         ;$06DCEF |

CODE_06DCF0:
    CMP.W #$00C0                  ;$06DCF0 |
    BCS CODE_JP_06DD0C            ;$06DCF3 |
    LDA.W $6A04                   ;$06DCF5 |
    SEC                           ;$06DCF8 |
    SBC.W Kirby_Y_Pos             ;$06DCF9 |
    BPL CODE_06DD02               ;$06DCFC |
    EOR.W #$FFFF                  ;$06DCFE |
    INC A                         ;$06DD01 |

CODE_06DD02:
    CMP.W #$00C0                  ;$06DD02 |
    BCS CODE_JP_06DD0C            ;$06DD05 |

CODE_06DD07:
    INC.B $1A                     ;$06DD07 |
    JMP.W CODE_JP_06DDB1          ;$06DD09 |

CODE_JP_06DD0C:
    LDA.W $7531                   ;$06DD0C |
    BNE CODE_06DD07               ;$06DD0F |
    LDA.W #$0080                  ;$06DD11 |
    TSB.W P2_Frame_Gameplay       ;$06DD14 |
    LDA.W #$0002                  ;$06DD17 |
    TSB.W $7AC3                   ;$06DD1A |
    LDA.W #$0014                  ;$06DD1D |
    STA.W $7AD1                   ;$06DD20 |
    LDA.W #$0000                  ;$06DD23 |
    JMP.W CODE_JP_06DDAA          ;$06DD26 |

CODE_JP_06DD29:
    LDX.W #$0080                  ;$06DD29 |
    LDA.W $7AD1                   ;$06DD2C |
    BEQ CODE_06DD36               ;$06DD2F |
    DEC.W $7AD1                   ;$06DD31 |
    BNE CODE_06DD3F               ;$06DD34 |

CODE_06DD36:
    LDA.W #$0002                  ;$06DD36 |
    TRB.W $7AC3                   ;$06DD39 |
    JMP.W CODE_JP_06DDB1          ;$06DD3C |

CODE_06DD3F:
    LDA.W $7495                   ;$06DD3F |
    CMP.W #$0026                  ;$06DD42 |
    BNE CODE_JP_06DDAA            ;$06DD45 |
    LDA.W #$0002                  ;$06DD47 |
    TRB.W $7AC3                   ;$06DD4A |
    LDA.W #$0010                  ;$06DD4D |
    STA.W $7AD1                   ;$06DD50 |
    LDA.W #$0004                  ;$06DD53 |
    TSB.W $7AC3                   ;$06DD56 |

CODE_JP_06DD59:
    LDX.W #$0080                  ;$06DD59 |
    LDA.W $698A                   ;$06DD5C |
    SEC                           ;$06DD5F |
    SBC.W Kirby_X_Pos             ;$06DD60 |
    BPL CODE_06DD69               ;$06DD63 |
    EOR.W #$FFFF                  ;$06DD65 |
    INC A                         ;$06DD68 |

CODE_06DD69:
    CMP.W #$0002                  ;$06DD69 |
    BCS CODE_06DD83               ;$06DD6C |
    LDA.W $6A04                   ;$06DD6E |
    SEC                           ;$06DD71 |
    SBC.W Kirby_Y_Pos             ;$06DD72 |
    BPL CODE_06DD7B               ;$06DD75 |
    EOR.W #$FFFF                  ;$06DD77 |
    INC A                         ;$06DD7A |

CODE_06DD7B:
    CMP.W #$0002                  ;$06DD7B |
    BCS CODE_06DD83               ;$06DD7E |
    LDX.W #$0800                  ;$06DD80 |

CODE_06DD83:
    LDA.W $7495                   ;$06DD83 |
    CMP.W #$0026                  ;$06DD86 |
    BEQ CODE_JP_06DDAA            ;$06DD89 |
    LDX.W #$0800                  ;$06DD8B |
    CMP.W #$001A                  ;$06DD8E |
    BEQ CODE_JP_06DDAA            ;$06DD91 |
    DEC.W $7AD1                   ;$06DD93 |
    BNE CODE_JP_06DDAA            ;$06DD96 |
    STZ.W $7AC3                   ;$06DD98 |
    STZ.W $7AD1                   ;$06DD9B |
    LDA.W #$0006                  ;$06DD9E |
    STA.W $7AD3                   ;$06DDA1 |
    JSR.W CODE_FN_06E19D          ;$06DDA4 |
    LDX.W #$0000                  ;$06DDA7 |

CODE_JP_06DDAA:
    STX.B IdentifySNES            ;$06DDAA |

CODE_JP_06DDAC:
    LDA.W #$0005                  ;$06DDAC |
    STA.B $1A                     ;$06DDAF |

CODE_JP_06DDB1:
    RTS                           ;$06DDB1 |
    LDA.W $7B33                   ;$06DDB2 |
    BEQ CODE_06DDCB               ;$06DDB5 |
    LDA.W $77BC                   ;$06DDB7 |
    CMP.W #$FFFF                  ;$06DDBA |
    BNE CODE_06DDCB               ;$06DDBD |
    LDA.W #$0008                  ;$06DDBF |
    TRB.W $7AC3                   ;$06DDC2 |
    STZ.W $7AD1                   ;$06DDC5 |
    JMP.W CODE_JP_06DE68          ;$06DDC8 |

CODE_06DDCB:
    LDA.W $7AD1                   ;$06DDCB |
    BEQ CODE_06DE08               ;$06DDCE |
    LDA.W #$0020                  ;$06DDD0 |
    TSB.B IdentifySNES            ;$06DDD3 |
    LDA.W $7AC3                   ;$06DDD5 |
    AND.W #$0008                  ;$06DDD8 |
    BEQ CODE_06DDF8               ;$06DDDB |
    DEC.W $7AD1                   ;$06DDDD |
    BEQ CODE_06DDE5               ;$06DDE0 |
    JMP.W CODE_JP_06DE68          ;$06DDE2 |

CODE_06DDE5:
    LDA.W #$0008                  ;$06DDE5 |
    TRB.W $7AC3                   ;$06DDE8 |
    STZ.B IdentifySNES            ;$06DDEB |
    LDA.W P1_Frame_Gameplay       ;$06DDED |
    AND.W #$FFEF                  ;$06DDF0 |
    STA.W P1_Frame_Gameplay       ;$06DDF3 |
    BRA CODE_JP_06DE68            ;$06DDF6 |

CODE_06DDF8:
    LDA.W $7495                   ;$06DDF8 |
    CMP.W #$0008                  ;$06DDFB |
    BNE CODE_JP_06DE68            ;$06DDFE |
    LDA.W #$0008                  ;$06DE00 |
    TSB.W $7AC3                   ;$06DE03 |
    BRA CODE_JP_06DE68            ;$06DE06 |

CODE_06DE08:
    DEC.W $7AD3                   ;$06DE08 |
    BNE CODE_JP_06DE68            ;$06DE0B |
    LDA.W #$0006                  ;$06DE0D |
    STA.W $7AD3                   ;$06DE10 |
    LDA.W $7495                   ;$06DE13 |
    CMP.W #$002C                  ;$06DE16 |
    BEQ CODE_JP_06DE68            ;$06DE19 |
    LDA.W Helper_Ability          ;$06DE1B |
    CMP.W #$000C                  ;$06DE1E |
    BEQ CODE_06DE28               ;$06DE21 |
    LDA.W $36EE                   ;$06DE23 |
    BEQ CODE_JP_06DE68            ;$06DE26 |

CODE_06DE28:
    LDA.W #$0001                  ;$06DE28 |
    JSR.W CODE_FN_06E2D0          ;$06DE2B |
    LDX.B DSP_ENVX                ;$06DE2E |
    BMI CODE_JP_06DE68            ;$06DE30 |
    LDA.W Obj_XPosition,X         ;$06DE32 |
    SEC                           ;$06DE35 |
    SBC.W $698A                   ;$06DE36 |
    BPL CODE_06DE3F               ;$06DE39 |
    EOR.W #$FFFF                  ;$06DE3B |
    INC A                         ;$06DE3E |

CODE_06DE3F:
    CMP.W #$0028                  ;$06DE3F |
    BCS CODE_JP_06DE68            ;$06DE42 |
    LDY.W #$0008                  ;$06DE44 |
    LDA.W Obj_YSpeed,X            ;$06DE47 |
    BEQ CODE_06DE4F               ;$06DE4A |
    LDY.W #$0018                  ;$06DE4C |

CODE_06DE4F:
    STY.B $28                     ;$06DE4F |
    LDA.W Obj_YPosition,X         ;$06DE51 |
    SEC                           ;$06DE54 |
    SBC.W $6A04                   ;$06DE55 |
    BPL CODE_06DE5E               ;$06DE58 |
    EOR.W #$FFFF                  ;$06DE5A |
    INC A                         ;$06DE5D |

CODE_06DE5E:
    CMP.B $28                     ;$06DE5E |
    BCS CODE_JP_06DE68            ;$06DE60 |
    LDA.W #$001E                  ;$06DE62 |
    STA.W $7AD1                   ;$06DE65 |

CODE_JP_06DE68:
    INC.B $1A                     ;$06DE68 |
    RTS                           ;$06DE6A |
    LDA.W Helper_Ability          ;$06DE6B |
    CMP.W #$0011                  ;$06DE6E |
    BEQ CODE_06DE7B               ;$06DE71 |
    LDA.W $740F                   ;$06DE73 |
    BEQ CODE_06DE7B               ;$06DE76 |
    JMP.W CODE_JP_06E126          ;$06DE78 |

CODE_06DE7B:
    LDA.W $75CF                   ;$06DE7B |
    BNE CODE_JP_06DE68            ;$06DE7E |
    LDA.W $7495                   ;$06DE80 |
    CMP.W #$002C                  ;$06DE83 |
    BEQ CODE_JP_06DE68            ;$06DE86 |
    LDA.W $7AC3                   ;$06DE88 |
    AND.W #$0020                  ;$06DE8B |
    BNE CODE_JP_06DE68            ;$06DE8E |
    LDA.W $7B33                   ;$06DE90 |
    BEQ CODE_06DEA8               ;$06DE93 |
    LDA.W $77BC                   ;$06DE95 |
    CMP.W #$FFFF                  ;$06DE98 |
    BNE CODE_06DEA8               ;$06DE9B |
    LDA.W $3094                   ;$06DE9D |
    AND.W #$001F                  ;$06DEA0 |
    BNE CODE_JP_06DE68            ;$06DEA3 |
    JMP.W CODE_JP_06E17E          ;$06DEA5 |

CODE_06DEA8:
    STZ.B IdentifySNES            ;$06DEA8 |
    LDA.W $7ACF                   ;$06DEAA |
    AND.W #$6000                  ;$06DEAD |
    BEQ CODE_06DECF               ;$06DEB0 |
    DEC.W $7ACD                   ;$06DEB2 |
    BEQ CODE_06DEC9               ;$06DEB5 |
    LDX.W #$4000                  ;$06DEB7 |
    LDA.W $7ACF                   ;$06DEBA |
    BIT.W #$4000                  ;$06DEBD |
    BNE CODE_06DEC5               ;$06DEC0 |
    LDX.W #$8000                  ;$06DEC2 |

CODE_06DEC5:
    STX.B IdentifySNES            ;$06DEC5 |
    BRA CODE_JP_06DE68            ;$06DEC7 |

CODE_06DEC9:
    LDA.W #$6000                  ;$06DEC9 |
    TRB.W $7ACF                   ;$06DECC |

CODE_06DECF:
    LDA.W $7AC3                   ;$06DECF |
    AND.W #$0018                  ;$06DED2 |
    BEQ CODE_06DEDF               ;$06DED5 |
    AND.W #$0008                  ;$06DED7 |
    BEQ CODE_06DEF2               ;$06DEDA |
    JMP.W CODE_JP_06E192          ;$06DEDC |

CODE_06DEDF:
    LDA.W $7ACD                   ;$06DEDF |
    BEQ CODE_06DEEC               ;$06DEE2 |
    DEC.W $7ACD                   ;$06DEE4 |
    BEQ CODE_06DEEC               ;$06DEE7 |
    JMP.W CODE_JP_06E192          ;$06DEE9 |

CODE_06DEEC:
    LDA.W #$0010                  ;$06DEEC |
    TSB.W $7AC3                   ;$06DEEF |

CODE_06DEF2:
    LDA.W #$0000                  ;$06DEF2 |
    JSR.W CODE_FN_06E2D0          ;$06DEF5 |
    LDY.B DSP_ENVX                ;$06DEF8 |
    BPL CODE_06DEFF               ;$06DEFA |

CODE_06DEFC:
    JMP.W CODE_JP_06E17E          ;$06DEFC |

CODE_06DEFF:
    LDA.W $7ACF                   ;$06DEFF |
    BNE CODE_06DF1C               ;$06DF02 |
    LDX.W Helper_Ability          ;$06DF04 |
    LDA.L CODE_06E7FC,X           ;$06DF07 |
    AND.W #$00FF                  ;$06DF0B |
    CMP.W #$0003                  ;$06DF0E |
    BNE CODE_06DF1C               ;$06DF11 |
    JSL.L CallRNG                 ;$06DF13 |
    AND.W #$0001                  ;$06DF17 |
    BEQ CODE_06DEFC               ;$06DF1A |

CODE_06DF1C:
    LDA.W $7ACF                   ;$06DF1C |
    AND.W #$00FF                  ;$06DF1F |
    CMP.B DSP_ENVX                ;$06DF22 |
    BEQ CODE_06DF29               ;$06DF24 |
    STY.W $7ACF                   ;$06DF26 |

CODE_06DF29:
    LDA.W $7ACF                   ;$06DF29 |
    AND.W #$8000                  ;$06DF2C |
    BEQ CODE_06DF57               ;$06DF2F |
    STA.B $20                     ;$06DF31 |
    LDA.W Obj_YPosition,Y         ;$06DF33 |
    LDX.W Helper_Ability          ;$06DF36 |
    CPX.W #$000A                  ;$06DF39 |
    BNE CODE_06DF42               ;$06DF3C |
    db $38,$E9,$30,$00            ;$06DF3E |

CODE_06DF42:
    SEC                           ;$06DF42 |
    SBC.W $6A04                   ;$06DF43 |
    PHP                           ;$06DF46 |
    BPL CODE_06DF4D               ;$06DF47 |
    EOR.W #$FFFF                  ;$06DF49 |
    INC A                         ;$06DF4C |

CODE_06DF4D:
    STA.B $22                     ;$06DF4D |
    PLP                           ;$06DF4F |
    BMI CODE_06DFC6               ;$06DF50 |
    LDA.W $36EE                   ;$06DF52 |
    BEQ CODE_06DFC6               ;$06DF55 |

CODE_06DF57:
    STZ.B $20                     ;$06DF57 |
    LDA.W Obj_YPosition,Y         ;$06DF59 |
    LDX.W Helper_Ability          ;$06DF5C |
    CPX.W #$000A                  ;$06DF5F |
    BNE CODE_06DF76               ;$06DF62 |
    db $38,$E9,$30,$00,$48,$38,$ED,$60;$06DF64 |
    db $73,$C9,$A8,$00,$68,$90,$03,$B9;$06DF6C |
    db $00,$6A                    ;$06DF74 |

CODE_06DF76:
    SEC                           ;$06DF76 |
    SBC.W $6A04                   ;$06DF77 |
    PHP                           ;$06DF7A |
    BPL CODE_06DF81               ;$06DF7B |
    EOR.W #$FFFF                  ;$06DF7D |
    INC A                         ;$06DF80 |

CODE_06DF81:
    STA.B $22                     ;$06DF81 |
    PLP                           ;$06DF83 |
    BEQ CODE_06DFC6               ;$06DF84 |
    BMI CODE_06DF9A               ;$06DF86 |
    CMP.W #$0018                  ;$06DF88 |
    BCS CODE_06DF91               ;$06DF8B |

CODE_06DF8D:
    STZ.B $20                     ;$06DF8D |
    BRA CODE_06DFBE               ;$06DF8F |

CODE_06DF91:
    LDA.W #$8000                  ;$06DF91 |
    TRB.W $7ACF                   ;$06DF94 |
    JMP.W CODE_JP_06E12E          ;$06DF97 |

CODE_06DF9A:
    CMP.W #$0007                  ;$06DF9A |
    BCC CODE_06DF8D               ;$06DF9D |
    LDA.W Obj_Table623C,Y         ;$06DF9F |
    CMP.W #$0009                  ;$06DFA2 |
    BNE CODE_06DFBA               ;$06DFA5 |
    LDA.W Obj_VAR0,Y              ;$06DFA7 |
    XBA                           ;$06DFAA |
    AND.W #$00FF                  ;$06DFAB |
    CMP.W #$0041                  ;$06DFAE |
    BCC CODE_06DFBA               ;$06DFB1 |
    LDA.B $22                     ;$06DFB3 |
    CMP.W #$0014                  ;$06DFB5 |
    BCC CODE_06DF8D               ;$06DFB8 |

CODE_06DFBA:
    LDA.B $22                     ;$06DFBA |
    INC.B $20                     ;$06DFBC |

CODE_06DFBE:
    CMP.W #$0061                  ;$06DFBE |
    BCC CODE_06DFC6               ;$06DFC1 |
    JMP.W CODE_JP_06E17E          ;$06DFC3 |

CODE_06DFC6:
    LDA.W Obj_XPosition,Y         ;$06DFC6 |
    SEC                           ;$06DFC9 |
    SBC.W $698A                   ;$06DFCA |
    STA.B $24                     ;$06DFCD |
    LDA.W #$4000                  ;$06DFCF |
    LDX.B $24                     ;$06DFD2 |
    BPL CODE_06DFD9               ;$06DFD4 |
    LDA.W #$C000                  ;$06DFD6 |

CODE_06DFD9:
    CMP.W Helper_FacingDirection  ;$06DFD9 |
    BEQ CODE_06DFEA               ;$06DFDC |
    LDA.W #$0100                  ;$06DFDE |
    LDX.B $24                     ;$06DFE1 |
    BPL CODE_06DFE8               ;$06DFE3 |
    LDA.W #$0200                  ;$06DFE5 |

CODE_06DFE8:
    TSB.B IdentifySNES            ;$06DFE8 |

CODE_06DFEA:
    LDA.B $24                     ;$06DFEA |
    BPL CODE_06DFF2               ;$06DFEC |
    EOR.W #$FFFF                  ;$06DFEE |
    INC A                         ;$06DFF1 |

CODE_06DFF2:
    STA.B $24                     ;$06DFF2 |
    TAX                           ;$06DFF4 |
    LDA.W Helper_Ability          ;$06DFF5 |
    CMP.W #$0012                  ;$06DFF8 |
    BNE CODE_06E010               ;$06DFFB |
    LDA.W $7ACF                   ;$06DFFD |
    AND.W #$00FF                  ;$06E000 |
    CMP.W #$0016                  ;$06E003 |
    BNE CODE_06E010               ;$06E006 |
    CPX.W #$0018                  ;$06E008 |
    BCS CODE_06E010               ;$06E00B |
    db $4C,$2E,$E1                ;$06E00D |

CODE_06E010:
    CPX.W #$0030                  ;$06E010 |
    BCS CODE_06E023               ;$06E013 |
    LDA.W $7ACF                   ;$06E015 |
    AND.W #$00FF                  ;$06E018 |
    ORA.W #$0100                  ;$06E01B |
    STA.W $7ACF                   ;$06E01E |
    BRA CODE_06E072               ;$06E021 |

CODE_06E023:
    LDA.B $43                     ;$06E023 |
    AND.W #$003F                  ;$06E025 |
    CLC                           ;$06E028 |
    ADC.B $24                     ;$06E029 |
    SEC                           ;$06E02B |
    SBC.W #$0020                  ;$06E02C |
    CMP.W #$006D                  ;$06E02F |
    BCC CODE_06E037               ;$06E032 |
    JMP.W CODE_JP_06E12E          ;$06E034 |

CODE_06E037:
    LDA.W $7ACF                   ;$06E037 |
    AND.W #$0300                  ;$06E03A |
    BNE CODE_06E072               ;$06E03D |
    LDX.W Helper_Ability          ;$06E03F |
    CPX.W #$000A                  ;$06E042 |
    BEQ CODE_06E06C               ;$06E045 |
    CPX.W #$0012                  ;$06E047 |
    BEQ CODE_06E06C               ;$06E04A |
    CPX.W #$0007                  ;$06E04C |
    CLC                           ;$06E04F |
    BEQ CODE_06E067               ;$06E050 |
    LDA.L CODE_06E7FC,X           ;$06E052 |
    AND.W #$00FF                  ;$06E056 |
    ASL A                         ;$06E059 |
    PHA                           ;$06E05A |
    LDA.W #$0064                  ;$06E05B |
    JSL.L CallRNG_ModA            ;$06E05E |
    PLX                           ;$06E062 |
    CMP.L DATA8_06E195,X          ;$06E063 |

CODE_06E067:
    LDA.W #$0200                  ;$06E067 |
    BCC CODE_06E06F               ;$06E06A |

CODE_06E06C:
    LDA.W #$0100                  ;$06E06C |

CODE_06E06F:
    TSB.W $7ACF                   ;$06E06F |

CODE_06E072:
    LDA.W $3094                   ;$06E072 |
    AND.W #$001F                  ;$06E075 |
    BNE CODE_06E07D               ;$06E078 |
    JSR.W CODE_FN_06E1D6          ;$06E07A |

CODE_06E07D:
    STZ.B DSP_P                   ;$06E07D |
    LDA.W #$8000                  ;$06E07F |
    TRB.W $7ACF                   ;$06E082 |
    LDA.B $20                     ;$06E085 |
    BEQ CODE_06E0C4               ;$06E087 |
    LDA.W #$8000                  ;$06E089 |
    TSB.W $7ACF                   ;$06E08C |
    LDA.W $36EE                   ;$06E08F |
    BEQ CODE_06E0B0               ;$06E092 |
    JSR.W CODE_FN_06E286          ;$06E094 |
    BCC CODE_06E09C               ;$06E097 |
    JMP.W CODE_JP_06E17E          ;$06E099 |

CODE_06E09C:
    LDA.W #$8000                  ;$06E09C |
    TSB.W P2_Frame_Gameplay       ;$06E09F |
    TSB.B IdentifySNES            ;$06E0A2 |
    LDA.W #$0004                  ;$06E0A4 |
    STA.W $7ACD                   ;$06E0A7 |
    LDA.W #$2000                  ;$06E0AA |
    TSB.W $7ACF                   ;$06E0AD |

CODE_06E0B0:
    LDX.W Helper_Ability          ;$06E0B0 |
    CPX.W #$000A                  ;$06E0B3 |
    BEQ CODE_06E0C4               ;$06E0B6 |
    LDA.B $22                     ;$06E0B8 |
    CMP.W #$0007                  ;$06E0BA |
    BCC CODE_06E0C2               ;$06E0BD |
    JMP.W CODE_JP_06E178          ;$06E0BF |

CODE_06E0C2:
    BRA CODE_06E0ED               ;$06E0C2 |

CODE_06E0C4:
    LDA.W $7ACF                   ;$06E0C4 |
    AND.W #$0100                  ;$06E0C7 |
    BEQ CODE_06E0ED               ;$06E0CA |
    LDA.W $36EA                   ;$06E0CC |
    BEQ CODE_06E0D4               ;$06E0CF |
    JMP.W CODE_JP_06E17E          ;$06E0D1 |

CODE_06E0D4:
    LDA.B $24                     ;$06E0D4 |
    CMP.W #$0030                  ;$06E0D6 |
    BCS CODE_JP_06E12E            ;$06E0D9 |
    LDX.W Helper_Ability          ;$06E0DB |
    CPX.W #$000A                  ;$06E0DE |
    BNE CODE_JP_06E126            ;$06E0E1 |
    db $C9,$0C,$00,$B0,$46,$A9,$1E,$00;$06E0E3 |
    db $80,$30                    ;$06E0EB |

CODE_06E0ED:
    LDA.W Helper_Ability          ;$06E0ED |
    CMP.W #$0004                  ;$06E0F0 |
    BNE CODE_06E0FA               ;$06E0F3 |
    LDA.W #$0004                  ;$06E0F5 |
    BRA CODE_06E11D               ;$06E0F8 |

CODE_06E0FA:
    LDA.W #$0014                  ;$06E0FA |
    JSL.L CallRNG_ModA            ;$06E0FD |
    CLC                           ;$06E101 |
    ADC.W #$000A                  ;$06E102 |
    LDX.W Helper_Ability          ;$06E105 |
    CPX.W #$0002                  ;$06E108 |
    BNE CODE_06E11D               ;$06E10B |
    PHA                           ;$06E10D |
    LDA.W $7ACF                   ;$06E10E |
    AND.W #$8000                  ;$06E111 |
    BNE CODE_06E11C               ;$06E114 |
    PLA                           ;$06E116 |
    CLC                           ;$06E117 |
    ADC.W #$0014                  ;$06E118 |
    PHA                           ;$06E11B |

CODE_06E11C:
    PLA                           ;$06E11C |

CODE_06E11D:
    STA.W $7ACD                   ;$06E11D |
    LDA.W #$4000                  ;$06E120 |
    TSB.W $7ACF                   ;$06E123 |

CODE_JP_06E126:
    LDA.W #$4000                  ;$06E126 |
    TSB.W P2_Frame_Gameplay       ;$06E129 |
    BRA CODE_JP_06E178            ;$06E12C |

CODE_JP_06E12E:
    PHY                           ;$06E12E |
    JSR.W CODE_FN_06E286          ;$06E12F |
    PLY                           ;$06E132 |
    BCS CODE_JP_06E17E            ;$06E133 |
    LDX.W Helper_Ability          ;$06E135 |
    CPX.W #$0012                  ;$06E138 |
    BNE CODE_06E151               ;$06E13B |
    LDA.W $7ACF                   ;$06E13D |
    AND.W #$00FF                  ;$06E140 |
    CMP.W #$0016                  ;$06E143 |
    BNE CODE_06E151               ;$06E146 |
    LDA.W Obj_XPosition,Y         ;$06E148 |
    SEC                           ;$06E14B |
    SBC.W #$0018                  ;$06E14C |
    BRA CODE_06E154               ;$06E14F |

CODE_06E151:
    LDA.W Obj_XPosition,Y         ;$06E151 |

CODE_06E154:
    STA.B SNES_WaitForCommand_waitForMessage;$06E154 |
    LDA.W Obj_YPosition,Y         ;$06E156 |
    LDX.W Helper_Ability          ;$06E159 |
    CPX.W #$000A                  ;$06E15C |
    BNE CODE_06E173               ;$06E15F |
    db $38,$E9,$30,$00,$48,$38,$ED,$60;$06E161 |
    db $73,$C9,$A8,$00,$68,$90,$03,$B9;$06E169 |
    db $00,$6A                    ;$06E171 |

CODE_06E173:
    STA.B $16                     ;$06E173 |
    JSR.W CODE_FN_06D8BF          ;$06E175 |

CODE_JP_06E178:
    LDA.W #$0005                  ;$06E178 |
    STA.B $1A                     ;$06E17B |
    RTS                           ;$06E17D |

CODE_JP_06E17E:
    JSR.W CODE_FN_06E1B3          ;$06E17E |
    JSR.W CODE_FN_06E19D          ;$06E181 |
    LDA.W #$0010                  ;$06E184 |
    TRB.W $7AC3                   ;$06E187 |
    BEQ CODE_JP_06E192            ;$06E18A |
    LSR.W $7ACD                   ;$06E18C |
    STZ.W $7ACF                   ;$06E18F |

CODE_JP_06E192:
    INC.B $1A                     ;$06E192 |
    RTS                           ;$06E194 |

DATA8_06E195:
    db $14,$00,$55,$00,$14,$00,$64,$00;$06E195 |

CODE_FN_06E19D:
    LDX.W Helper_Ability          ;$06E19D |
    LDA.L CODE_06E7FC,X           ;$06E1A0 |
    AND.W #$00FF                  ;$06E1A4 |
    TAX                           ;$06E1A7 |
    LDA.L DATA8_06E810,X          ;$06E1A8 |
    AND.W #$00FF                  ;$06E1AC |
    STA.W $7ACD                   ;$06E1AF |
    RTS                           ;$06E1B2 |

CODE_FN_06E1B3:
    LDA.W Helper_Ability          ;$06E1B3 |
    CMP.W #$000B                  ;$06E1B6 |
    BEQ CODE_06E1C1               ;$06E1B9 |
    CMP.W #$0003                  ;$06E1BB |
    BNE CODE_06E1CD               ;$06E1BE |
    RTS                           ;$06E1C0 |

CODE_06E1C1:
    LDA.W $750D                   ;$06E1C1 |
    BEQ CODE_06E1CC               ;$06E1C4 |

CODE_06E1C6:
    LDA.W #$4000                  ;$06E1C6 |
    TSB.W P2_Frame_Gameplay       ;$06E1C9 |

CODE_06E1CC:
    RTS                           ;$06E1CC |

CODE_06E1CD:
    LDA.W $7495                   ;$06E1CD |
    CMP.W #$0030                  ;$06E1D0 |
    BEQ CODE_06E1C6               ;$06E1D3 |
    RTS                           ;$06E1D5 |

CODE_FN_06E1D6:
    LDA.W Helper_Ability          ;$06E1D6 |
    CMP.W #$000A                  ;$06E1D9 |
    BNE CODE_06E1EC               ;$06E1DC |
    db $AD,$95,$74,$C9,$30,$00,$D0,$06;$06E1DE |
    db $A9,$00,$40,$0C,$96,$36    ;$06E1E6 |

CODE_06E1EC:
    RTS                           ;$06E1EC |

CODE_FN_06E1ED:
    JMP.W (DATA8_06E1F0,X)        ;$06E1ED |

DATA8_06E1F0:
    db $F4,$E1,$11,$E2            ;$06E1F0 |
    LDA.W $698A                   ;$06E1F4 |
    CMP.B SNES_WaitForCommand_waitForMessage;$06E1F7 |
    PHP                           ;$06E1F9 |
    LDA.W P1_Frame_Gameplay       ;$06E1FA |
    AND.W #$0300                  ;$06E1FD |
    BEQ CODE_06E22E               ;$06E200 |
    CMP.W #$0100                  ;$06E202 |
    BNE CODE_06E20C               ;$06E205 |
    PLP                           ;$06E207 |
    BMI CODE_06E22F               ;$06E208 |
    BRA CODE_06E22C               ;$06E20A |

CODE_06E20C:
    PLP                           ;$06E20C |
    BPL CODE_06E22F               ;$06E20D |
    BRA CODE_06E22C               ;$06E20F |
    LDA.W $6A04                   ;$06E211 |
    CMP.B $16                     ;$06E214 |
    PHP                           ;$06E216 |
    LDA.W P1_Frame_Gameplay       ;$06E217 |
    AND.W #$0C00                  ;$06E21A |
    BEQ CODE_06E22E               ;$06E21D |
    CMP.W #$0800                  ;$06E21F |
    BNE CODE_06E229               ;$06E222 |
    db $28,$30,$05,$80,$06        ;$06E224 |

CODE_06E229:
    PLP                           ;$06E229 |
    BMI CODE_06E22F               ;$06E22A |

CODE_06E22C:
    SEC                           ;$06E22C |
    RTS                           ;$06E22D |

CODE_06E22E:
    PLP                           ;$06E22E |

CODE_06E22F:
    CLC                           ;$06E22F |
    RTS                           ;$06E230 |

CODE_FN_06E231:
    LDA.W #$0008                  ;$06E231 |
    LDX.B DSP_SRCN                ;$06E234 |
    BPL CODE_06E246               ;$06E236 |
    CLC                           ;$06E238 |
    ADC.W $698A                   ;$06E239 |
    TAX                           ;$06E23C |
    LDY.W $6A04                   ;$06E23D |
    JSL.L CODE_FL_01C723          ;$06E240 |
    BRA CODE_06E256               ;$06E244 |

CODE_06E246:
    EOR.W #$FFFF                  ;$06E246 |
    INC A                         ;$06E249 |
    CLC                           ;$06E24A |
    ADC.W $698A                   ;$06E24B |
    TAX                           ;$06E24E |
    LDY.W $6A04                   ;$06E24F |
    JSL.L CODE_FL_01CA71          ;$06E252 |

CODE_06E256:
    CLC                           ;$06E256 |
    TYX                           ;$06E257 |
    BEQ CODE_06E25E               ;$06E258 |
    DEY                           ;$06E25A |
    BNE CODE_06E25E               ;$06E25B |
    SEC                           ;$06E25D |

CODE_06E25E:
    RTS                           ;$06E25E |

CODE_FN_06E25F:
    LDA.W #$0008                  ;$06E25F |
    LDX.B DSP_SRCN                ;$06E262 |
    BPL CODE_06E270               ;$06E264 |
    CLC                           ;$06E266 |
    ADC.W $698A                   ;$06E267 |
    TAX                           ;$06E26A |
    LDY.W $6A04                   ;$06E26B |
    BRA CODE_06E27C               ;$06E26E |

CODE_06E270:
    EOR.W #$FFFF                  ;$06E270 |
    INC A                         ;$06E273 |
    CLC                           ;$06E274 |
    ADC.W $698A                   ;$06E275 |
    TAX                           ;$06E278 |
    LDY.W $6A04                   ;$06E279 |

CODE_06E27C:
    JSL.L CODE_FL_01C362          ;$06E27C |
    CLC                           ;$06E280 |
    TYX                           ;$06E281 |
    BEQ CODE_06E285               ;$06E282 |
    SEC                           ;$06E284 |

CODE_06E285:
    RTS                           ;$06E285 |

CODE_FN_06E286:
    LDA.W #$0000                  ;$06E286 |
    BRA CODE_06E28E               ;$06E289 |

CODE_FN_06E28B:
    LDA.W #$0024                  ;$06E28B |

CODE_06E28E:
    STA.B $28                     ;$06E28E |
    LDA.W $6A04                   ;$06E290 |
    SEC                           ;$06E293 |
    SBC.W #$0030                  ;$06E294 |
    TAY                           ;$06E297 |
    LDA.B $28                     ;$06E298 |
    LDX.B DSP_SRCN                ;$06E29A |
    BPL CODE_06E2A5               ;$06E29C |
    CLC                           ;$06E29E |
    ADC.W $698A                   ;$06E29F |
    TAX                           ;$06E2A2 |
    BRA CODE_06E2AE               ;$06E2A3 |

CODE_06E2A5:
    EOR.W #$FFFF                  ;$06E2A5 |
    INC A                         ;$06E2A8 |
    CLC                           ;$06E2A9 |
    ADC.W $698A                   ;$06E2AA |
    TAX                           ;$06E2AD |

CODE_06E2AE:
    LDA.W #$0003                  ;$06E2AE |

CODE_06E2B1:
    PHA                           ;$06E2B1 |
    PHX                           ;$06E2B2 |
    PHY                           ;$06E2B3 |
    JSL.L CODE_FL_01C362          ;$06E2B4 |
    TYX                           ;$06E2B8 |
    BEQ CODE_06E2BE               ;$06E2B9 |
    TAX                           ;$06E2BB |
    BPL CODE_06E2CB               ;$06E2BC |

CODE_06E2BE:
    PLA                           ;$06E2BE |
    SEC                           ;$06E2BF |
    SBC.W #$0018                  ;$06E2C0 |
    TAY                           ;$06E2C3 |
    PLX                           ;$06E2C4 |
    PLA                           ;$06E2C5 |
    DEC A                         ;$06E2C6 |
    BNE CODE_06E2B1               ;$06E2C7 |
    CLC                           ;$06E2C9 |
    RTS                           ;$06E2CA |

CODE_06E2CB:
    PLA                           ;$06E2CB |
    PLA                           ;$06E2CC |
    PLA                           ;$06E2CD |
    SEC                           ;$06E2CE |
    RTS                           ;$06E2CF |

CODE_FN_06E2D0:
    STA.B RAM_CommandWaitLoop     ;$06E2D0 |
    LDA.W #$FFFF                  ;$06E2D2 |
    STA.B DSP_ENVX                ;$06E2D5 |
    STA.B $0A                     ;$06E2D7 |
    STA.B DSP_MVOLL               ;$06E2D9 |
    LDY.W #$0018                  ;$06E2DB |

CODE_JP_06E2DE:
    LDA.B RAM_CommandWaitLoop     ;$06E2DE |
    BEQ CODE_06E31C               ;$06E2E0 |
    DEC A                         ;$06E2E2 |
    BEQ CODE_06E30E               ;$06E2E3 |
    LDA.W Obj_Table623C,Y         ;$06E2E5 |
    CMP.W #$0009                  ;$06E2E8 |
    BEQ CODE_06E2F0               ;$06E2EB |
    JMP.W CODE_JP_06E46C          ;$06E2ED |

CODE_06E2F0:
    LDA.W Obj_VAR0,Y              ;$06E2F0 |
    XBA                           ;$06E2F3 |
    AND.W #$00FF                  ;$06E2F4 |
    TAX                           ;$06E2F7 |
    LDA.L UNREACH_D0426A,X        ;$06E2F8 |
    AND.W #$00FF                  ;$06E2FC |
    BEQ CODE_06E316               ;$06E2FF |
    CMP.W Helper_Ability          ;$06E301 |
    BEQ CODE_06E316               ;$06E304 |
    CMP.W #$0014                  ;$06E306 |
    BCS CODE_06E316               ;$06E309 |
    JMP.W CODE_JP_06E3DB          ;$06E30B |

CODE_06E30E:
    LDA.W Obj_Table623C,Y         ;$06E30E |
    CMP.W #$000B                  ;$06E311 |
    BEQ CODE_06E319               ;$06E314 |

CODE_06E316:
    JMP.W CODE_JP_06E46C          ;$06E316 |

CODE_06E319:
    JMP.W CODE_JP_06E3CA          ;$06E319 |

CODE_06E31C:
    LDA.W Obj_Table623C,Y         ;$06E31C |
    BPL CODE_06E324               ;$06E31F |
    JMP.W CODE_JP_06E46C          ;$06E321 |

CODE_06E324:
    CMP.W #$000B                  ;$06E324 |
    BEQ CODE_06E319               ;$06E327 |
    CMP.W #$0009                  ;$06E329 |
    BEQ CODE_06E331               ;$06E32C |
    JMP.W CODE_JP_06E46C          ;$06E32E |

CODE_06E331:
    LDA.W Obj_VAR0,Y              ;$06E331 |
    XBA                           ;$06E334 |
    AND.W #$00FF                  ;$06E335 |
    CMP.W #$0050                  ;$06E338 |
    BCS CODE_06E38D               ;$06E33B |
    LDX.W Helper_Ability          ;$06E33D |
    CPX.W #$0011                  ;$06E340 |
    BNE CODE_06E34A               ;$06E343 |
    CMP.W #$0041                  ;$06E345 |
    BCS CODE_06E316               ;$06E348 |

CODE_06E34A:
    CMP.W #$0041                  ;$06E34A |
    BCS CODE_06E38D               ;$06E34D |
    JSR.W CODE_FN_06E62B          ;$06E34F |
    BCS CODE_06E3C7               ;$06E352 |
    LDA.W Kirby_Ability           ;$06E354 |
    CMP.W #$0000                  ;$06E357 |
    BNE CODE_06E38D               ;$06E35A |
    LDA.W $3094                   ;$06E35C |
    AND.W #$0020                  ;$06E35F |
    BEQ CODE_06E38D               ;$06E362 |
    LDA.W Obj_XPosition,Y         ;$06E364 |
    SEC                           ;$06E367 |
    SBC.W Kirby_X_Pos             ;$06E368 |
    LDX.W Kirby_FacingDirection   ;$06E36B |
    CPX.W #$4000                  ;$06E36E |
    BEQ CODE_06E377               ;$06E371 |
    EOR.W #$FFFF                  ;$06E373 |
    INC A                         ;$06E376 |

CODE_06E377:
    CMP.W #$0000                  ;$06E377 |
    BMI CODE_06E38D               ;$06E37A |
    LDA.W Obj_VAR0,Y              ;$06E37C |
    XBA                           ;$06E37F |
    AND.W #$00FF                  ;$06E380 |
    TAX                           ;$06E383 |
    LDA.L UNREACH_D0426A,X        ;$06E384 |
    AND.W #$00FF                  ;$06E388 |
    BNE CODE_06E3C7               ;$06E38B |

CODE_06E38D:
    LDA.W Obj_VAR0,Y              ;$06E38D |
    XBA                           ;$06E390 |
    AND.W #$00FF                  ;$06E391 |
    CMP.W #$000D                  ;$06E394 |
    BEQ CODE_06E3C7               ;$06E397 |
    CMP.W #$0015                  ;$06E399 |
    BEQ CODE_06E3C7               ;$06E39C |
    CMP.W #$002B                  ;$06E39E |
    BEQ CODE_06E3C7               ;$06E3A1 |
    CMP.W #$0005                  ;$06E3A3 |
    BEQ CODE_06E3C7               ;$06E3A6 |
    CMP.W #$0040                  ;$06E3A8 |
    BEQ CODE_06E3C7               ;$06E3AB |
    CMP.W #$0070                  ;$06E3AD |
    BCC CODE_06E3B7               ;$06E3B0 |
    JSR.W CODE_FN_06E52B          ;$06E3B2 |
    BCS CODE_06E3C7               ;$06E3B5 |

CODE_06E3B7:
    LDA.W Obj_Table61BC,Y         ;$06E3B7 |
    CMP.W #$000A                  ;$06E3BA |
    BCC CODE_06E3C7               ;$06E3BD |
    LDA.W $78E6,Y                 ;$06E3BF |
    AND.W #$0400                  ;$06E3C2 |
    BEQ CODE_JP_06E3CA            ;$06E3C5 |

CODE_06E3C7:
    JMP.W CODE_JP_06E46C          ;$06E3C7 |

CODE_JP_06E3CA:
    LDA.W Obj_VAR0,Y              ;$06E3CA |
    XBA                           ;$06E3CD |
    AND.W #$00FF                  ;$06E3CE |
    CMP.W #$0041                  ;$06E3D1 |
    BCS CODE_JP_06E3DB            ;$06E3D4 |
    JSR.W CODE_FN_06E814          ;$06E3D6 |
    BCS CODE_06E3C7               ;$06E3D9 |

CODE_JP_06E3DB:
    LDA.W $7B33                   ;$06E3DB |
    BEQ CODE_06E3EF               ;$06E3DE |
    JSR.W CODE_FN_06E659          ;$06E3E0 |
    BCS CODE_06E3C7               ;$06E3E3 |
    CPY.W $7ADB                   ;$06E3E5 |
    BEQ CODE_06E3C7               ;$06E3E8 |
    CPY.W $7ADD                   ;$06E3EA |
    BEQ CODE_06E3C7               ;$06E3ED |

CODE_06E3EF:
    LDA.W Obj_XPosition,Y         ;$06E3EF |
    SEC                           ;$06E3F2 |
    SBC.W $735E                   ;$06E3F3 |
    CMP.W #$0100                  ;$06E3F6 |
    BCS CODE_06E3C7               ;$06E3F9 |
    LDA.W Obj_YPosition,Y         ;$06E3FB |
    SEC                           ;$06E3FE |
    SBC.W $7360                   ;$06E3FF |
    CMP.W #$0008                  ;$06E402 |
    BCC CODE_06E3C7               ;$06E405 |
    CMP.W #$00A8                  ;$06E407 |
    BCS CODE_06E3C7               ;$06E40A |
    LDA.W #$0002                  ;$06E40C |
    STZ.W HW_MCNT                 ;$06E40F |
    LDA.W Obj_XPosition,Y         ;$06E412 |
    SEC                           ;$06E415 |
    SBC.W $698A                   ;$06E416 |
    STA.W HW_MA                   ;$06E419 |
    STA.W HW_MB                   ;$06E41C |
    LDA.W Obj_YPosition,Y         ;$06E41F |
    SEC                           ;$06E422 |
    SBC.W $6A04                   ;$06E423 |
    STA.W HW_MA                   ;$06E426 |
    STA.W HW_MB                   ;$06E429 |
    LDA.B $0A                     ;$06E42C |
    CMP.W $2308                   ;$06E42E |
    BCC CODE_JP_06E46C            ;$06E431 |
    LDA.B DSP_MVOLL               ;$06E433 |
    CMP.W HW_MR                   ;$06E435 |
    BCC CODE_JP_06E46C            ;$06E438 |
    BEQ CODE_06E43E               ;$06E43A |
    BRA CODE_06E460               ;$06E43C |

CODE_06E43E:
    LDX.B DSP_ENVX                ;$06E43E |
    LDA.W Obj_XPosition,Y         ;$06E440 |
    SEC                           ;$06E443 |
    SBC.W $698A                   ;$06E444 |
    BPL CODE_06E44D               ;$06E447 |
    EOR.W #$FFFF                  ;$06E449 |
    INC A                         ;$06E44C |

CODE_06E44D:
    STA.B $28                     ;$06E44D |
    LDA.W Obj_XPosition,X         ;$06E44F |
    SEC                           ;$06E452 |
    SBC.W $698A                   ;$06E453 |
    BPL CODE_06E45C               ;$06E456 |
    EOR.W #$FFFF                  ;$06E458 |
    INC A                         ;$06E45B |

CODE_06E45C:
    CMP.B $28                     ;$06E45C |
    BCC CODE_JP_06E46C            ;$06E45E |

CODE_06E460:
    STY.B DSP_ENVX                ;$06E460 |
    LDA.W $2308                   ;$06E462 |
    STA.B $0A                     ;$06E465 |
    LDA.W HW_MR                   ;$06E467 |
    STA.B DSP_MVOLL               ;$06E46A |

CODE_JP_06E46C:
    INY                           ;$06E46C |
    INY                           ;$06E46D |
    CPY.W #$0030                  ;$06E46E |
    BCS CODE_06E476               ;$06E471 |
    JMP.W CODE_JP_06E2DE          ;$06E473 |

CODE_06E476:
    LDA.W $7B33                   ;$06E476 |
    BEQ CODE_06E4C1               ;$06E479 |
    LDA.B $0A                     ;$06E47B |
    BNE CODE_06E486               ;$06E47D |
    LDA.B DSP_MVOLL               ;$06E47F |
    CMP.W #$0400                  ;$06E481 |
    BCC CODE_06E4C1               ;$06E484 |

CODE_06E486:
    LDA.W $3094                   ;$06E486 |
    AND.W #$0040                  ;$06E489 |
    BNE CODE_06E498               ;$06E48C |
    LDY.W $7AD7                   ;$06E48E |
    BPL CODE_06E4A2               ;$06E491 |
    LDY.W $7AD9                   ;$06E493 |
    BMI CODE_06E4C1               ;$06E496 |

CODE_06E498:
    LDY.W $7AD9                   ;$06E498 |
    BPL CODE_06E4A2               ;$06E49B |
    LDY.W $7AD7                   ;$06E49D |
    BMI CODE_06E4C1               ;$06E4A0 |

CODE_06E4A2:
    LDA.W Obj_XPosition,Y         ;$06E4A2 |
    SEC                           ;$06E4A5 |
    SBC.W $735E                   ;$06E4A6 |
    CMP.W #$0100                  ;$06E4A9 |
    BCS CODE_06E4C1               ;$06E4AC |
    LDA.W Obj_YPosition,Y         ;$06E4AE |
    SEC                           ;$06E4B1 |
    SBC.W $7360                   ;$06E4B2 |
    CMP.W #$0008                  ;$06E4B5 |
    BCC CODE_06E4C1               ;$06E4B8 |
    CMP.W #$00A8                  ;$06E4BA |
    BCS CODE_06E4C1               ;$06E4BD |
    STY.B DSP_ENVX                ;$06E4BF |

CODE_06E4C1:
    STZ.W $7AD5                   ;$06E4C1 |
    LDA.B RAM_CommandWaitLoop     ;$06E4C4 |
    BNE CODE_06E52A               ;$06E4C6 |

CODE_06E4C8:
    JSR.W CODE_FN_06E550          ;$06E4C8 |
    LDA.W $7AD5                   ;$06E4CB |
    BMI CODE_06E519               ;$06E4CE |
    LDY.W #$0016                  ;$06E4D0 |
    LDA.W #$0002                  ;$06E4D3 |
    STZ.W HW_MCNT                 ;$06E4D6 |
    LDA.W Obj_XPosition,Y         ;$06E4D9 |
    SEC                           ;$06E4DC |
    SBC.W $698A                   ;$06E4DD |
    STA.W HW_MA                   ;$06E4E0 |
    STA.W HW_MB                   ;$06E4E3 |
    LDA.W Obj_YPosition,Y         ;$06E4E6 |
    SEC                           ;$06E4E9 |
    SBC.W $6A04                   ;$06E4EA |
    STA.W HW_MA                   ;$06E4ED |
    STA.W HW_MB                   ;$06E4F0 |
    LDA.B $0A                     ;$06E4F3 |
    CMP.W $2308                   ;$06E4F5 |
    BCC CODE_06E4C8               ;$06E4F8 |
    LDA.B DSP_MVOLL               ;$06E4FA |
    CMP.W HW_MR                   ;$06E4FC |
    BCC CODE_06E4C8               ;$06E4FF |
    STY.B DSP_ENVX                ;$06E501 |
    LDA.W $699C                   ;$06E503 |
    STA.B $10                     ;$06E506 |
    LDA.W $6A16                   ;$06E508 |
    STA.B $12                     ;$06E50B |
    LDA.W $2308                   ;$06E50D |
    STA.B $0A                     ;$06E510 |
    LDA.W HW_MR                   ;$06E512 |
    STA.B DSP_MVOLL               ;$06E515 |
    BRA CODE_06E4C8               ;$06E517 |

CODE_06E519:
    LDA.B DSP_ENVX                ;$06E519 |
    CMP.W #$0016                  ;$06E51B |
    BNE CODE_06E52A               ;$06E51E |
    LDA.B $10                     ;$06E520 |
    STA.W $699C                   ;$06E522 |
    LDA.B $12                     ;$06E525 |
    STA.W $6A16                   ;$06E527 |

CODE_06E52A:
    RTS                           ;$06E52A |

CODE_FN_06E52B:
    LDX.W Helper_Ability          ;$06E52B |
    CMP.W #$0070                  ;$06E52E |
    BEQ CODE_06E53F               ;$06E531 |
    CMP.W #$007B                  ;$06E533 |
    BEQ CODE_06E53F               ;$06E536 |
    CMP.W #$0071                  ;$06E538 |
    BEQ CODE_06E53F               ;$06E53B |

CODE_06E53D:
    SEC                           ;$06E53D |
    RTS                           ;$06E53E |

CODE_06E53F:
    CPX.W #$0009                  ;$06E53F |
    BEQ CODE_06E54E               ;$06E542 |
    CPX.W #$0012                  ;$06E544 |
    BEQ CODE_06E54E               ;$06E547 |
    CPX.W #$0007                  ;$06E549 |
    BNE CODE_06E53D               ;$06E54C |

CODE_06E54E:
    CLC                           ;$06E54E |
    RTS                           ;$06E54F |

CODE_FN_06E550:
    LDA.W Helper_Ability          ;$06E550 |
    CMP.W #$0001                  ;$06E553 |
    BEQ CODE_06E582               ;$06E556 |
    CMP.W #$0004                  ;$06E558 |
    BEQ CODE_06E582               ;$06E55B |
    CMP.W #$0005                  ;$06E55D |
    BEQ CODE_06E582               ;$06E560 |
    CMP.W #$0008                  ;$06E562 |
    BEQ CODE_06E582               ;$06E565 |
    CMP.W #$000A                  ;$06E567 |
    BEQ CODE_06E58D               ;$06E56A |
    CMP.W #$0012                  ;$06E56C |
    BEQ CODE_06E58D               ;$06E56F |
    CMP.W #$0009                  ;$06E571 |
    BEQ CODE_06E598               ;$06E574 |
    CMP.W #$0007                  ;$06E576 |
    BEQ CODE_06E598               ;$06E579 |
    LDA.W #$FFFF                  ;$06E57B |
    STA.W $7AD5                   ;$06E57E |
    RTS                           ;$06E581 |

CODE_06E582:
    LDA.W #$E5A3                  ;$06E582 |
    LDX.W #$0006                  ;$06E585 |
    JSL.L SA1_ExecuteSNES         ;$06E588 |
    RTS                           ;$06E58C |

CODE_06E58D:
    LDA.W #$E5D4                  ;$06E58D |
    LDX.W #$0006                  ;$06E590 |
    JSL.L SA1_ExecuteSNES         ;$06E593 |
    RTS                           ;$06E597 |

CODE_06E598:
    LDA.W #$E5FE                  ;$06E598 |
    LDX.W #$0006                  ;$06E59B |
    JSL.L SA1_ExecuteSNES         ;$06E59E |
    RTS                           ;$06E5A2 |
    LDX.W $7AD5                   ;$06E5A3 |
    LDA.W $1150,X                 ;$06E5A6 |
    CMP.W #$FFFF                  ;$06E5A9 |
    BEQ CODE_06E5CD               ;$06E5AC |
    CMP.W #$2000                  ;$06E5AE |
    BEQ CODE_06E5B7               ;$06E5B1 |
    db $E8,$E8,$80,$EF            ;$06E5B3 |

CODE_06E5B7:
    LDA.W $1190,X                 ;$06E5B7 |
    STA.W $699C                   ;$06E5BA |
    LDA.W $11D0,X                 ;$06E5BD |
    SEC                           ;$06E5C0 |
    SBC.W #$000C                  ;$06E5C1 |
    STA.W $6A16                   ;$06E5C4 |
    INX                           ;$06E5C7 |
    INX                           ;$06E5C8 |
    STX.W $7AD5                   ;$06E5C9 |
    RTL                           ;$06E5CC |

CODE_06E5CD:
    LDX.W #$FFFF                  ;$06E5CD |
    STX.W $7AD5                   ;$06E5D0 |
    RTL                           ;$06E5D3 |
    LDX.W $7AD5                   ;$06E5D4 |

CODE_06E5D7:
    LDA.W $103C,X                 ;$06E5D7 |
    BEQ CODE_06E5E5               ;$06E5DA |
    CMP.W #$FFFF                  ;$06E5DC |
    BEQ CODE_06E5F7               ;$06E5DF |
    INX                           ;$06E5E1 |
    INX                           ;$06E5E2 |
    BRA CODE_06E5D7               ;$06E5E3 |

CODE_06E5E5:
    LDA.W $105C,X                 ;$06E5E5 |
    STA.W $699C                   ;$06E5E8 |
    LDA.W $107C,X                 ;$06E5EB |
    STA.W $6A16                   ;$06E5EE |
    INX                           ;$06E5F1 |
    INX                           ;$06E5F2 |
    STX.W $7AD5                   ;$06E5F3 |
    RTL                           ;$06E5F6 |

CODE_06E5F7:
    LDX.W #$FFFF                  ;$06E5F7 |
    STX.W $7AD5                   ;$06E5FA |
    RTL                           ;$06E5FD |
    LDX.W $7AD5                   ;$06E5FE |

CODE_06E601:
    LDA.W $109C,X                 ;$06E601 |
    CMP.W #$FFFF                  ;$06E604 |
    BEQ CODE_06E624               ;$06E607 |
    CMP.W #$0100                  ;$06E609 |
    BCC CODE_06E612               ;$06E60C |
    INX                           ;$06E60E |
    INX                           ;$06E60F |
    BRA CODE_06E601               ;$06E610 |

CODE_06E612:
    LDA.W $10BC,X                 ;$06E612 |
    STA.W $699C                   ;$06E615 |
    LDA.W $10DC,X                 ;$06E618 |
    STA.W $6A16                   ;$06E61B |
    INX                           ;$06E61E |
    INX                           ;$06E61F |
    STX.W $7AD5                   ;$06E620 |
    RTL                           ;$06E623 |

CODE_06E624:
    LDX.W #$FFFF                  ;$06E624 |
    STX.W $7AD5                   ;$06E627 |
    RTL                           ;$06E62A |

CODE_FN_06E62B:
    LDA.W Obj_YPosition,Y         ;$06E62B |
    SEC                           ;$06E62E |
    SBC.W Kirby_Y_Pos             ;$06E62F |
    BPL CODE_06E638               ;$06E632 |
    EOR.W #$FFFF                  ;$06E634 |
    INC A                         ;$06E637 |

CODE_06E638:
    CMP.W #$0018                  ;$06E638 |
    BCS CODE_06E657               ;$06E63B |
    LDA.W Obj_XPosition,Y         ;$06E63D |
    SEC                           ;$06E640 |
    SBC.W Kirby_X_Pos             ;$06E641 |
    LDX.W Kirby_FacingDirection   ;$06E644 |
    CPX.W #$4000                  ;$06E647 |
    BEQ CODE_06E650               ;$06E64A |
    EOR.W #$FFFF                  ;$06E64C |
    INC A                         ;$06E64F |

CODE_06E650:
    CMP.W #$0028                  ;$06E650 |
    BCS CODE_06E657               ;$06E653 |
    SEC                           ;$06E655 |
    RTS                           ;$06E656 |

CODE_06E657:
    CLC                           ;$06E657 |
    RTS                           ;$06E658 |

CODE_FN_06E659:
    LDA.W Obj_VAR0,Y              ;$06E659 |
    CMP.W #$5C00                  ;$06E65C |
    BNE CODE_06E672               ;$06E65F |
    db $B9,$C4,$6E,$C9,$01,$00,$90,$07;$06E661 |
    db $C9,$10,$00,$B0,$02,$38,$60;$06E669 |

CODE_06E670:
    CLC                           ;$06E670 |
    RTS                           ;$06E671 |

CODE_06E672:
    CMP.W #$5900                  ;$06E672 |
    BNE CODE_06E670               ;$06E675 |
    db $B9,$C4,$6E,$C9,$00,$00,$90,$F1;$06E677 |
    db $C9,$0C,$00,$B0,$EC,$80,$E8;$06E67F |

CODE_FN_06E686:
    LDY.W #$0018                  ;$06E686 |

CODE_JP_06E689:
    LDA.W Obj_Table623C,Y         ;$06E689 |
    BMI CODE_06E6B5               ;$06E68C |
    CMP.W #$0009                  ;$06E68E |
    BNE CODE_06E6B5               ;$06E691 |
    LDA.W Obj_VAR0,Y              ;$06E693 |
    XBA                           ;$06E696 |
    AND.W #$00FF                  ;$06E697 |
    CMP.W #$0050                  ;$06E69A |
    BCS CODE_06E6B5               ;$06E69D |
    CMP.W #$0041                  ;$06E69F |
    BCS CODE_06E6B8               ;$06E6A2 |
    LDA.W Obj_VAR0,Y              ;$06E6A4 |
    XBA                           ;$06E6A7 |
    AND.W #$00FF                  ;$06E6A8 |
    CMP.W #$000D                  ;$06E6AB |
    BEQ CODE_06E6B8               ;$06E6AE |
    CMP.W #$0015                  ;$06E6B0 |
    BEQ CODE_06E6B8               ;$06E6B3 |

CODE_06E6B5:
    JMP.W CODE_JP_06E75C          ;$06E6B5 |

CODE_06E6B8:
    LDA.W Obj_XPosition,Y         ;$06E6B8 |
    SEC                           ;$06E6BB |
    SBC.W $698A                   ;$06E6BC |
    BPL CODE_06E6C5               ;$06E6BF |
    EOR.W #$FFFF                  ;$06E6C1 |
    INC A                         ;$06E6C4 |

CODE_06E6C5:
    CMP.W #$0012                  ;$06E6C5 |
    BCS CODE_06E6E2               ;$06E6C8 |
    LDA.W Obj_YPosition,Y         ;$06E6CA |
    SEC                           ;$06E6CD |
    SBC.W $6A04                   ;$06E6CE |
    TAX                           ;$06E6D1 |
    BPL CODE_06E6D8               ;$06E6D2 |
    EOR.W #$FFFF                  ;$06E6D4 |
    INC A                         ;$06E6D7 |

CODE_06E6D8:
    CMP.W #$0012                  ;$06E6D8 |
    BCS CODE_06E6E2               ;$06E6DB |
    LDA.W #$0001                  ;$06E6DD |
    SEC                           ;$06E6E0 |
    RTS                           ;$06E6E1 |

CODE_06E6E2:
    LDA.W Obj_XSpeed,Y            ;$06E6E2 |
    ASL A                         ;$06E6E5 |
    ASL A                         ;$06E6E6 |
    JSL.L CODE_FL_03AC43          ;$06E6E7 |
    PHA                           ;$06E6EB |
    TXA                           ;$06E6EC |
    CLC                           ;$06E6ED |
    ADC.W Obj_XPositionFraction,Y ;$06E6EE |
    PLA                           ;$06E6F1 |
    ADC.W Obj_XPosition,Y         ;$06E6F2 |
    STA.B $0A                     ;$06E6F5 |
    LDA.W $6B72                   ;$06E6F7 |
    ASL A                         ;$06E6FA |
    ASL A                         ;$06E6FB |
    JSL.L CODE_FL_03AC43          ;$06E6FC |
    PHA                           ;$06E700 |
    TXA                           ;$06E701 |
    CLC                           ;$06E702 |
    ADC.W $6A7E                   ;$06E703 |
    PLA                           ;$06E706 |
    ADC.W $698A                   ;$06E707 |
    STA.B DSP_MVOLL               ;$06E70A |
    LDA.B $0A                     ;$06E70C |
    SEC                           ;$06E70E |
    SBC.B DSP_MVOLL               ;$06E70F |
    BPL CODE_06E717               ;$06E711 |
    EOR.W #$FFFF                  ;$06E713 |
    INC A                         ;$06E716 |

CODE_06E717:
    CMP.W #$0012                  ;$06E717 |
    BCS CODE_JP_06E75C            ;$06E71A |
    LDA.W Obj_YSpeed,Y            ;$06E71C |
    ASL A                         ;$06E71F |
    ASL A                         ;$06E720 |
    JSL.L CODE_FL_03AC43          ;$06E721 |
    PHA                           ;$06E725 |
    TXA                           ;$06E726 |
    CLC                           ;$06E727 |
    ADC.W Obj_YPositionFraction,Y ;$06E728 |
    PLA                           ;$06E72B |
    ADC.W Obj_YPosition,Y         ;$06E72C |
    STA.B $0A                     ;$06E72F |
    LDA.W $6BEC                   ;$06E731 |
    ASL A                         ;$06E734 |
    ASL A                         ;$06E735 |
    JSL.L CODE_FL_03AC43          ;$06E736 |
    PHA                           ;$06E73A |
    TXA                           ;$06E73B |
    CLC                           ;$06E73C |
    ADC.W $6AF8                   ;$06E73D |
    PLA                           ;$06E740 |
    ADC.W $6A04                   ;$06E741 |
    STA.B DSP_MVOLL               ;$06E744 |
    LDA.B $0A                     ;$06E746 |
    SEC                           ;$06E748 |
    SBC.B DSP_MVOLL               ;$06E749 |
    TAX                           ;$06E74B |
    BPL CODE_06E752               ;$06E74C |
    EOR.W #$FFFF                  ;$06E74E |
    INC A                         ;$06E751 |

CODE_06E752:
    CMP.W #$0012                  ;$06E752 |
    BCS CODE_JP_06E75C            ;$06E755 |
    LDA.W #$0000                  ;$06E757 |
    SEC                           ;$06E75A |
    RTS                           ;$06E75B |

CODE_JP_06E75C:
    INY                           ;$06E75C |
    INY                           ;$06E75D |
    CPY.W #$0030                  ;$06E75E |
    BCS CODE_06E766               ;$06E761 |
    JMP.W CODE_JP_06E689          ;$06E763 |

CODE_06E766:
    CLC                           ;$06E766 |
    RTS                           ;$06E767 |

CODE_FN_06E768:
    LDA.W $7ABF                   ;$06E768 |

CODE_06E76B:
    INC A                         ;$06E76B |
    CMP.W #$000C                  ;$06E76C |
    BCC CODE_06E774               ;$06E76F |
    LDA.W #$0000                  ;$06E771 |

CODE_06E774:
    TAY                           ;$06E774 |
    ASL A                         ;$06E775 |
    TAX                           ;$06E776 |
    LDA.W $7AA7,X                 ;$06E777 |
    SEC                           ;$06E77A |
    SBC.W Kirby_X_Pos             ;$06E77B |
    BPL CODE_06E784               ;$06E77E |
    EOR.W #$FFFF                  ;$06E780 |
    INC A                         ;$06E783 |

CODE_06E784:
    CMP.W #$001D                  ;$06E784 |
    BCC CODE_06E791               ;$06E787 |
    TYA                           ;$06E789 |
    CMP.W $7ABF                   ;$06E78A |
    BEQ CODE_06E791               ;$06E78D |
    BRA CODE_06E76B               ;$06E78F |

CODE_06E791:
    LDA.W $7AA7,X                 ;$06E791 |
    STA.B SNES_WaitForCommand_waitForMessage;$06E794 |
    LDA.W Kirby_Y_Pos             ;$06E796 |
    STA.B $16                     ;$06E799 |
    RTS                           ;$06E79B |

CODE_FL_06E79C:
    LDA.W $7493                   ;$06E79C |
    CMP.W #$0008                  ;$06E79F |
    BEQ CODE_06E7C5               ;$06E7A2 |
    CMP.W #$003A                  ;$06E7A4 |
    BEQ CODE_06E7C5               ;$06E7A7 |
    CMP.W #$003C                  ;$06E7A9 |
    BEQ CODE_06E7C5               ;$06E7AC |
    LDA.W $7ABF                   ;$06E7AE |
    INC A                         ;$06E7B1 |
    CMP.W #$000C                  ;$06E7B2 |
    BCC CODE_06E7BA               ;$06E7B5 |
    LDA.W #$0000                  ;$06E7B7 |

CODE_06E7BA:
    STA.W $7ABF                   ;$06E7BA |
    ASL A                         ;$06E7BD |
    TAX                           ;$06E7BE |
    LDA.W Kirby_X_Pos             ;$06E7BF |
    STA.W $7AA7,X                 ;$06E7C2 |

CODE_06E7C5:
    RTL                           ;$06E7C5 |

CODE_FL_06E7C6:
    STZ.W $7ABF                   ;$06E7C6 |
    LDA.W Kirby_X_Pos             ;$06E7C9 |
    STA.W $7AA7                   ;$06E7CC |
    STZ.W $7AC1                   ;$06E7CF |
    STZ.W $7AC3                   ;$06E7D2 |
    STZ.W $7AC5                   ;$06E7D5 |
    STZ.W $7AC7                   ;$06E7D8 |
    STZ.W $7AC9                   ;$06E7DB |
    STZ.W $7ACB                   ;$06E7DE |
    JSR.W CODE_FN_06E19D          ;$06E7E1 |
    ASL.W $7ACD                   ;$06E7E4 |
    STZ.W $7ACF                   ;$06E7E7 |
    STZ.W $7AD1                   ;$06E7EA |
    LDA.W #$0006                  ;$06E7ED |
    STA.W $7AD3                   ;$06E7F0 |
    STZ.W P1_Frame_Gameplay       ;$06E7F3 |
    STZ.W P2_Frame_Gameplay       ;$06E7F6 |
    STZ.W P2_LastXDirectionalInput;$06E7F9 |

CODE_06E7FC:
    RTL                           ;$06E7FC |
    db $00,$02,$02,$01,$01,$00,$02,$00;$06E7FD |
    db $02,$02,$01,$02,$03,$02,$02,$03;$06E805 |
    db $00,$00,$01                ;$06E80D |

DATA8_06E810:
    db $78,$3C,$1E,$B4            ;$06E810 |

CODE_FN_06E814:
    LDX.W Helper_Ability          ;$06E814 |
    LDA.L CODE_06E7FC,X           ;$06E817 |
    AND.W #$00FF                  ;$06E81B |
    BEQ CODE_06E84C               ;$06E81E |
    DEC A                         ;$06E820 |
    BNE CODE_06E826               ;$06E821 |
    JMP.W CODE_JP_06E871          ;$06E823 |

CODE_06E826:
    DEC A                         ;$06E826 |
    BEQ CODE_06E84E               ;$06E827 |
    LDA.W Obj_XPosition,Y         ;$06E829 |
    SEC                           ;$06E82C |
    SBC.W $698A                   ;$06E82D |
    BPL CODE_06E836               ;$06E830 |
    EOR.W #$FFFF                  ;$06E832 |
    INC A                         ;$06E835 |

CODE_06E836:
    CMP.W #$0096                  ;$06E836 |
    BCS CODE_06E84B               ;$06E839 |
    LDA.W Obj_YPosition,Y         ;$06E83B |
    SEC                           ;$06E83E |
    SBC.W $6A04                   ;$06E83F |
    BPL CODE_06E848               ;$06E842 |
    EOR.W #$FFFF                  ;$06E844 |
    INC A                         ;$06E847 |

CODE_06E848:
    CMP.W #$001E                  ;$06E848 |

CODE_06E84B:
    RTS                           ;$06E84B |

CODE_06E84C:
    CLC                           ;$06E84C |
    RTS                           ;$06E84D |

CODE_06E84E:
    LDA.W Obj_XPosition,Y         ;$06E84E |
    SEC                           ;$06E851 |
    SBC.W $698A                   ;$06E852 |
    BPL CODE_06E85B               ;$06E855 |
    EOR.W #$FFFF                  ;$06E857 |
    INC A                         ;$06E85A |

CODE_06E85B:
    CMP.W #$0073                  ;$06E85B |
    BCS CODE_06E870               ;$06E85E |
    LDA.W Obj_YPosition,Y         ;$06E860 |
    SEC                           ;$06E863 |
    SBC.W $6A04                   ;$06E864 |
    BPL CODE_06E86D               ;$06E867 |
    EOR.W #$FFFF                  ;$06E869 |
    INC A                         ;$06E86C |

CODE_06E86D:
    CMP.W #$0050                  ;$06E86D |

CODE_06E870:
    RTS                           ;$06E870 |

CODE_JP_06E871:
    LDA.W Kirby_X_Pos             ;$06E871 |
    SEC                           ;$06E874 |
    SBC.W $698A                   ;$06E875 |
    STA.B $10                     ;$06E878 |
    LDA.W Kirby_Y_Pos             ;$06E87A |
    SEC                           ;$06E87D |
    SBC.W $6A04                   ;$06E87E |
    STA.B $12                     ;$06E881 |
    LDA.W Obj_XPosition,Y         ;$06E883 |
    SEC                           ;$06E886 |
    SBC.W $698A                   ;$06E887 |
    BIT.B $10                     ;$06E88A |
    BPL CODE_06E892               ;$06E88C |
    EOR.W #$FFFF                  ;$06E88E |
    INC A                         ;$06E891 |

CODE_06E892:
    CMP.W #$FFF8                  ;$06E892 |
    BCS CODE_06E89C               ;$06E895 |
    CMP.W #$0078                  ;$06E897 |
    BCS CODE_06E8B3               ;$06E89A |

CODE_06E89C:
    LDA.W Obj_YPosition,Y         ;$06E89C |
    SEC                           ;$06E89F |
    SBC.W $6A04                   ;$06E8A0 |
    BIT.B $12                     ;$06E8A3 |
    BPL CODE_06E8AB               ;$06E8A5 |
    EOR.W #$FFFF                  ;$06E8A7 |
    INC A                         ;$06E8AA |

CODE_06E8AB:
    CMP.W #$FFF8                  ;$06E8AB |
    BCS CODE_06E8B4               ;$06E8AE |
    CMP.W #$0028                  ;$06E8B0 |

CODE_06E8B3:
    RTS                           ;$06E8B3 |

CODE_06E8B4:
    CLC                           ;$06E8B4 |
    RTS                           ;$06E8B5 |
    JSL.L MoveCurrentScriptToSCPU ;$06E8B6 |
    JSL.L CODE_FL_00E091          ;$06E8BA |
    LDA.W $7B2D                   ;$06E8BE |
    BNE CODE_06E8C6               ;$06E8C1 |
    JMP.W CODE_JP_06F959          ;$06E8C3 |

CODE_06E8C6:
    LDA.W #$0060                  ;$06E8C6 |
    STA.W Obj_ZLayer,Y            ;$06E8C9 |
    LDA.W #$0164                  ;$06E8CC |
    LDX.W #$00CE                  ;$06E8CF |
    JSL.L CODE_FL_00E1CC          ;$06E8D2 |
    LDA.W #$AB78                  ;$06E8D6 |
    STA.W Obj_DrawCallback,Y      ;$06E8D9 |
    STZ.W $77A2                   ;$06E8DC |
    STZ.W $7796                   ;$06E8DF |
    STZ.W $1849                   ;$06E8E2 |
    LDA.W #$FFFF                  ;$06E8E5 |
    STA.W $7790                   ;$06E8E8 |
    STA.W $779C                   ;$06E8EB |
    LDA.W #$0100                  ;$06E8EE |
    STA.W $779E                   ;$06E8F1 |
    LDX.W #$0000                  ;$06E8F4 |
    LDA.W Current_Level           ;$06E8F7 |
    BEQ CODE_06E905               ;$06E8FA |
    LDX.W #$0009                  ;$06E8FC |
    DEC A                         ;$06E8FF |
    BEQ CODE_06E905               ;$06E900 |
    LDX.W #$007E                  ;$06E902 |

CODE_06E905:
    STX.W $77A4                   ;$06E905 |
    LDA.L DATA8_06F53E,X          ;$06E908 |
    AND.W #$00FF                  ;$06E90C |
    STA.W $77A6                   ;$06E90F |
    LDA.L DATA8_06F53F,X          ;$06E912 |
    STA.W $77A8                   ;$06E916 |
    LDA.L DATA8_06F541,X          ;$06E919 |
    STA.W $77AA                   ;$06E91D |
    LDA.L DATA8_06F543,X          ;$06E920 |
    STA.W $77AC                   ;$06E924 |
    LDA.L DATA8_06F545,X          ;$06E927 |
    STA.W $77AE                   ;$06E92B |
    JSL.L CODE_FL_D43FF6          ;$06E92E |
    LDY.B $39                     ;$06E932 |
    JSL.L CODE_FL_D3E633          ;$06E934 |
    STZ.W $7B33                   ;$06E938 |
    LDA.W #$ECFA                  ;$06E93B |
    LDX.W #$0006                  ;$06E93E |
    JSL.L CODE_FL_00E1B7          ;$06E941 |
    LDA.W #$0000                  ;$06E945 |
    STA.W $77A6,Y                 ;$06E948 |
    STZ.W $183F                   ;$06E94B |
    STZ.W $1841                   ;$06E94E |
    LDA.W #$4000                  ;$06E951 |
    STA.W Obj_VAR1,Y              ;$06E954 |

CODE_06E957:
    LDA.W #$0104                  ;$06E957 |
    JSL.L CODE_FL_00E22A          ;$06E95A |
    LDA.W $770B                   ;$06E95E |
    BEQ CODE_06E957               ;$06E961 |
    JSL.L CODE_FL_00E13F          ;$06E963 |

CODE_JP_06E967:
    LDA.W #$0000                  ;$06E967 |
    STA.W $77A6,Y                 ;$06E96A |
    LDA.W #$0140                  ;$06E96D |
    STA.W $1841                   ;$06E970 |
    LDA.W #$000C                  ;$06E973 |
    STA.W $183D                   ;$06E976 |

CODE_JP_06E979:
    LDA.W $183D                   ;$06E979 |
    XBA                           ;$06E97C |
    ORA.W #$0004                  ;$06E97D |
    JSL.L CODE_FL_00E22A          ;$06E980 |
    LDA.W $183D                   ;$06E984 |
    LSR A                         ;$06E987 |
    XBA                           ;$06E988 |
    ORA.W #$0006                  ;$06E989 |
    JSL.L CODE_FL_00E22A          ;$06E98C |
    LDA.W $183D                   ;$06E990 |
    XBA                           ;$06E993 |
    ORA.W #$0008                  ;$06E994 |
    JSL.L CODE_FL_00E22A          ;$06E997 |
    LDA.W $183D                   ;$06E99B |
    LSR A                         ;$06E99E |
    XBA                           ;$06E99F |
    ORA.W #$0006                  ;$06E9A0 |
    JSL.L CODE_FL_00E22A          ;$06E9A3 |
    JSR.W CODE_FN_06F8CD          ;$06E9A7 |
    LDA.W $1843                   ;$06E9AA |
    ASL A                         ;$06E9AD |
    CLC                           ;$06E9AE |
    ADC.W #$0004                  ;$06E9AF |
    STA.W $183D                   ;$06E9B2 |
    TAX                           ;$06E9B5 |
    LDA.L LOOSE_OP_06E9BC,X       ;$06E9B6 |
    STA.W $1841                   ;$06E9BA |
    JMP.W CODE_JP_06E979          ;$06E9BD |
    db $00,$06,$40,$04,$40,$03,$C0,$02;$06E9C0 |
    db $00,$02                    ;$06E9C8 |
    LDA.W #$01A0                  ;$06E9CA |
    LDX.W #$FA80                  ;$06E9CD |
    JSL.L CODE_FL_00E523          ;$06E9D0 |
    LDA.W #$0000                  ;$06E9D4 |
    LDX.W #$002B                  ;$06E9D7 |
    JSL.L CODE_FL_00E5B8          ;$06E9DA |

CODE_06E9DE:
    LDA.W #$0C04                  ;$06E9DE |
    JSL.L CODE_FL_00E22A          ;$06E9E1 |
    LDA.W #$0606                  ;$06E9E5 |
    JSL.L CODE_FL_00E22A          ;$06E9E8 |
    LDA.W #$0C08                  ;$06E9EC |
    JSL.L CODE_FL_00E22A          ;$06E9EF |
    LDA.W #$0606                  ;$06E9F3 |
    JSL.L CODE_FL_00E22A          ;$06E9F6 |
    BRA CODE_06E9DE               ;$06E9FA |
    LDA.W #$0002                  ;$06E9FC |
    STA.W $77A6,Y                 ;$06E9FF |
    JSL.L CODE_FL_00E482          ;$06EA02 |

CODE_06EA06:
    JSR.W CODE_FN_06EFE8          ;$06EA06 |
    LDA.W #$0022                  ;$06EA09 |
    JSL.L CODE_FL_00E1F7          ;$06EA0C |
    LDA.W #$0018                  ;$06EA10 |
    LDX.W #$0140                  ;$06EA13 |
    JSL.L CODE_FL_06EB9C          ;$06EA16 |
    JSL.L CODE_FL_00E091          ;$06EA1A |
    BRA CODE_06EA06               ;$06EA1E |
    LDA.W #$0004                  ;$06EA20 |
    STA.W $77A6,Y                 ;$06EA23 |
    JSL.L CODE_FL_00E482          ;$06EA26 |

CODE_06EA2A:
    JSR.W CODE_FN_06EFE8          ;$06EA2A |
    LDA.W #$0022                  ;$06EA2D |
    JSL.L CODE_FL_00E1F7          ;$06EA30 |
    LDA.W #$0012                  ;$06EA34 |
    LDX.W #$0100                  ;$06EA37 |
    JSL.L CODE_FL_06EC1C          ;$06EA3A |
    JSL.L CODE_FL_00E091          ;$06EA3E |
    BRA CODE_06EA2A               ;$06EA42 |
    JSL.L CODE_FL_00E465          ;$06EA44 |
    JSR.W CODE_FN_06F8CD          ;$06EA48 |
    LDA.W $183D                   ;$06EA4B |
    LSR A                         ;$06EA4E |
    XBA                           ;$06EA4F |
    ORA.W #$0026                  ;$06EA50 |
    JSL.L CODE_FL_00E22A          ;$06EA53 |
    LDA.W $183D                   ;$06EA57 |
    LSR A                         ;$06EA5A |
    LSR A                         ;$06EA5B |
    BNE CODE_06EA5F               ;$06EA5C |
    db $1A                        ;$06EA5E |

CODE_06EA5F:
    XBA                           ;$06EA5F |
    ORA.W #$0004                  ;$06EA60 |
    JSL.L CODE_FL_00E22A          ;$06EA63 |
    LDA.W #$0000                  ;$06EA67 |
    LDX.W #$001F                  ;$06EA6A |
    JSL.L CODE_FL_00E7C5          ;$06EA6D |
    LDA.W #$0400                  ;$06EA71 |
    STA.W Obj_YSpeed,Y            ;$06EA74 |
    LDA.W #$0124                  ;$06EA77 |
    JSL.L CODE_FL_00E22A          ;$06EA7A |
    PHY                           ;$06EA7E |
    LDA.W #$0004                  ;$06EA7F |
    STA.B $2A                     ;$06EA82 |
    LDA.W #$000C                  ;$06EA84 |
    STA.B DSP_EVOLL               ;$06EA87 |
    LDA.W #$0018                  ;$06EA89 |
    LDX.W Obj_VAR1,Y              ;$06EA8C |
    BPL CODE_06EA94               ;$06EA8F |
    LDA.W #$FFE8                  ;$06EA91 |

CODE_06EA94:
    CLC                           ;$06EA94 |
    ADC.W Obj_XPosition,Y         ;$06EA95 |
    TAX                           ;$06EA98 |
    LDA.W Obj_YPosition,Y         ;$06EA99 |
    TAY                           ;$06EA9C |
    LDA.W #$0001                  ;$06EA9D |
    JSL.L CODE_FL_019C9E          ;$06EAA0 |
    PLY                           ;$06EAA4 |
    LDA.W #$FC00                  ;$06EAA5 |
    LDX.W #$0002                  ;$06EAA8 |
    JSL.L CODE_FL_00E55E          ;$06EAAB |
    LDA.W #$0400                  ;$06EAAF |
    LDX.W #$0001                  ;$06EAB2 |
    JSL.L CODE_FL_00E55E          ;$06EAB5 |
    LDA.W #$FC00                  ;$06EAB9 |
    LDX.W #$0080                  ;$06EABC |
    LDY.W #$0010                  ;$06EABF |
    JSL.L CODE_FL_00E634          ;$06EAC2 |
    JSL.L CODE_FL_00E465          ;$06EAC6 |
    JSR.W CODE_FN_06F8CD          ;$06EACA |
    LDA.W $183D                   ;$06EACD |
    LSR A                         ;$06EAD0 |
    LSR A                         ;$06EAD1 |
    BNE CODE_06EAD5               ;$06EAD2 |
    db $1A                        ;$06EAD4 |

CODE_06EAD5:
    XBA                           ;$06EAD5 |
    ORA.W #$0006                  ;$06EAD6 |
    JSL.L CODE_FL_00E22A          ;$06EAD9 |
    LDA.W $183D                   ;$06EADD |
    LSR A                         ;$06EAE0 |
    LSR A                         ;$06EAE1 |
    BNE CODE_06EAE5               ;$06EAE2 |
    db $1A                        ;$06EAE4 |

CODE_06EAE5:
    XBA                           ;$06EAE5 |
    ORA.W #$0008                  ;$06EAE6 |
    JSL.L CODE_FL_00E22A          ;$06EAE9 |
    LDA.W $183D                   ;$06EAED |
    XBA                           ;$06EAF0 |
    ORA.W #$000A                  ;$06EAF1 |
    JSL.L CODE_FL_00E22A          ;$06EAF4 |
    JMP.W CODE_JP_06E967          ;$06EAF8 |
    LDA.W #$0007                  ;$06EAFB |
    STA.W $77A6,Y                 ;$06EAFE |
    JSL.L CODE_FL_00E465          ;$06EB01 |
    LDA.W #$0028                  ;$06EB05 |
    JSL.L CODE_FL_00E1F7          ;$06EB08 |

CODE_06EB0C:
    JSL.L CODE_FL_00E091          ;$06EB0C |
    BRA CODE_06EB0C               ;$06EB10 |
    LDA.W #$0001                  ;$06EB12 |
    STA.W $7A25                   ;$06EB15 |
    STZ.W $1849                   ;$06EB18 |
    LDA.W #$0007                  ;$06EB1B |
    STA.W $77A6,Y                 ;$06EB1E |
    JSL.L CODE_FL_00E465          ;$06EB21 |
    JSL.L CODE_FL_D0184E          ;$06EB25 |
    JSL.L CODE_FL_D02784          ;$06EB29 |
    STA.W Obj_VAR1,Y              ;$06EB2D |
    LDA.W #$0020                  ;$06EB30 |
    JSL.L CODE_FL_00E1F7          ;$06EB33 |
    LDA.W #$00C0                  ;$06EB37 |
    XBA                           ;$06EB3A |
    ORA.W #$0030                  ;$06EB3B |
    STA.W ObjVar0_Temp            ;$06EB3E |
    LDX.W Kirby_X_Pos             ;$06EB41 |
    LDY.W Kirby_Y_Pos             ;$06EB44 |
    LDA.W #$0009                  ;$06EB47 |
    JSL.L CODE_FL_D0153D          ;$06EB4A |
    INC.W $7715                   ;$06EB4E |

CODE_06EB51:
    JSL.L CODE_FL_00E091          ;$06EB51 |
    BRA CODE_06EB51               ;$06EB55 |
    db $A9,$05,$00,$99,$A6,$77,$22,$65;$06EB57 |
    db $E4,$00,$A9,$2C,$00,$22,$F7,$E1;$06EB5F |
    db $00,$22,$91,$E0,$00,$80,$FA,$A9;$06EB67 |
    db $06,$00,$99,$A6,$77,$22,$65,$E4;$06EB6F |
    db $00,$A9,$28,$1E,$22,$2A,$E2,$00;$06EB77 |
    db $4C,$67,$E9,$48,$22,$7A,$E2,$D3;$06EB7F |
    db $18,$79,$92,$68,$99,$92,$68,$68;$06EB87 |
    db $EB,$22,$7A,$E2,$D3,$18,$79,$0C;$06EB8F |
    db $69,$99,$0C,$69,$60        ;$06EB97 |

CODE_FL_06EB9C:
    STA.B IdentifySNES            ;$06EB9C |
    EOR.W #$FFFF                  ;$06EB9E |
    INC A                         ;$06EBA1 |
    STA.B DSP_P                   ;$06EBA2 |
    STX.B DSP_MVOLL               ;$06EBA4 |
    TXA                           ;$06EBA6 |
    EOR.W #$FFFF                  ;$06EBA7 |
    INC A                         ;$06EBAA |
    STA.B RAM_CommandWaitLoop     ;$06EBAB |
    LDA.W Obj_XPosition,Y         ;$06EBAD |
    CLC                           ;$06EBB0 |
    ADC.W #$1000                  ;$06EBB1 |
    STA.B DSP_SRCN                ;$06EBB4 |
    LDA.W $779E                   ;$06EBB6 |
    CLC                           ;$06EBB9 |
    ADC.W #$1000                  ;$06EBBA |
    STA.B $06                     ;$06EBBD |
    LDA.B IdentifySNES            ;$06EBBF |
    LDX.B DSP_SRCN                ;$06EBC1 |
    CPX.B $06                     ;$06EBC3 |
    BCC CODE_06EBC9               ;$06EBC5 |
    LDA.B DSP_P                   ;$06EBC7 |

CODE_06EBC9:
    LDX.B DSP_MVOLL               ;$06EBC9 |
    CLC                           ;$06EBCB |
    ADC.W Obj_XSpeed,Y            ;$06EBCC |
    STA.B DSP_ENVX                ;$06EBCF |
    BPL CODE_06EBD9               ;$06EBD1 |
    LDX.B RAM_CommandWaitLoop     ;$06EBD3 |
    EOR.W #$FFFF                  ;$06EBD5 |
    INC A                         ;$06EBD8 |

CODE_06EBD9:
    CMP.B DSP_MVOLL               ;$06EBD9 |
    BCC CODE_06EBDF               ;$06EBDB |
    STX.B DSP_ENVX                ;$06EBDD |

CODE_06EBDF:
    LDA.B DSP_ENVX                ;$06EBDF |
    STA.W Obj_XSpeed,Y            ;$06EBE1 |
    LDA.W Obj_YPosition,Y         ;$06EBE4 |
    CLC                           ;$06EBE7 |
    ADC.W #$1000                  ;$06EBE8 |
    STA.B DSP_SRCN                ;$06EBEB |
    LDA.W $77A0                   ;$06EBED |
    CLC                           ;$06EBF0 |
    ADC.W #$1000                  ;$06EBF1 |
    STA.B $06                     ;$06EBF4 |
    LDA.B IdentifySNES            ;$06EBF6 |
    LDX.B DSP_SRCN                ;$06EBF8 |
    CPX.B $06                     ;$06EBFA |
    BCC CODE_06EC00               ;$06EBFC |
    LDA.B DSP_P                   ;$06EBFE |

CODE_06EC00:
    LDX.B DSP_MVOLL               ;$06EC00 |
    CLC                           ;$06EC02 |
    ADC.W Obj_YSpeed,Y            ;$06EC03 |
    STA.B $0A                     ;$06EC06 |
    BPL CODE_06EC10               ;$06EC08 |
    LDX.B RAM_CommandWaitLoop     ;$06EC0A |
    EOR.W #$FFFF                  ;$06EC0C |
    INC A                         ;$06EC0F |

CODE_06EC10:
    CMP.B DSP_MVOLL               ;$06EC10 |
    BCC CODE_06EC16               ;$06EC12 |
    STX.B $0A                     ;$06EC14 |

CODE_06EC16:
    LDA.B $0A                     ;$06EC16 |
    STA.W Obj_YSpeed,Y            ;$06EC18 |
    RTL                           ;$06EC1B |

CODE_FL_06EC1C:
    STA.B IdentifySNES            ;$06EC1C |
    EOR.W #$FFFF                  ;$06EC1E |
    INC A                         ;$06EC21 |
    STA.B DSP_P                   ;$06EC22 |
    STX.B DSP_MVOLL               ;$06EC24 |
    TXA                           ;$06EC26 |
    EOR.W #$FFFF                  ;$06EC27 |
    INC A                         ;$06EC2A |
    STA.B RAM_CommandWaitLoop     ;$06EC2B |
    LDA.W Obj_XPosition,Y         ;$06EC2D |
    CLC                           ;$06EC30 |
    ADC.W #$1000                  ;$06EC31 |
    STA.B DSP_SRCN                ;$06EC34 |
    LDA.W $779E                   ;$06EC36 |
    CLC                           ;$06EC39 |
    ADC.W #$1000                  ;$06EC3A |
    STA.B $06                     ;$06EC3D |
    LDA.B IdentifySNES            ;$06EC3F |
    LDX.B DSP_SRCN                ;$06EC41 |
    CPX.B $06                     ;$06EC43 |
    BCC CODE_06EC49               ;$06EC45 |
    LDA.B DSP_P                   ;$06EC47 |

CODE_06EC49:
    LDX.B DSP_MVOLL               ;$06EC49 |
    CLC                           ;$06EC4B |
    ADC.W Obj_XSpeed,Y            ;$06EC4C |
    STA.B DSP_ENVX                ;$06EC4F |
    BPL CODE_06EC59               ;$06EC51 |
    LDX.B RAM_CommandWaitLoop     ;$06EC53 |
    EOR.W #$FFFF                  ;$06EC55 |
    INC A                         ;$06EC58 |

CODE_06EC59:
    CMP.B DSP_MVOLL               ;$06EC59 |
    BCC CODE_06EC5F               ;$06EC5B |
    STX.B DSP_ENVX                ;$06EC5D |

CODE_06EC5F:
    LDA.B DSP_ENVX                ;$06EC5F |
    STA.W Obj_XSpeed,Y            ;$06EC61 |
    ASL.B DSP_P                   ;$06EC64 |
    ASL.B RAM_CommandWaitLoop     ;$06EC66 |
    LDA.W Obj_YPosition,Y         ;$06EC68 |
    CLC                           ;$06EC6B |
    ADC.W #$1000                  ;$06EC6C |
    STA.B DSP_SRCN                ;$06EC6F |
    LDA.W $77A0                   ;$06EC71 |
    CLC                           ;$06EC74 |
    ADC.W #$1000                  ;$06EC75 |
    STA.B $06                     ;$06EC78 |
    LDA.B IdentifySNES            ;$06EC7A |
    LDX.B DSP_SRCN                ;$06EC7C |
    CPX.B $06                     ;$06EC7E |
    BCC CODE_06EC84               ;$06EC80 |
    LDA.B DSP_P                   ;$06EC82 |

CODE_06EC84:
    LDX.B DSP_MVOLL               ;$06EC84 |
    CLC                           ;$06EC86 |
    ADC.W Obj_YSpeed,Y            ;$06EC87 |
    STA.B $0A                     ;$06EC8A |
    BPL CODE_06EC94               ;$06EC8C |
    LDX.B RAM_CommandWaitLoop     ;$06EC8E |
    EOR.W #$FFFF                  ;$06EC90 |
    INC A                         ;$06EC93 |

CODE_06EC94:
    CMP.B DSP_MVOLL               ;$06EC94 |
    BCC CODE_06EC9A               ;$06EC96 |
    STX.B $0A                     ;$06EC98 |

CODE_06EC9A:
    LDA.B $0A                     ;$06EC9A |
    STA.W Obj_YSpeed,Y            ;$06EC9C |
    RTL                           ;$06EC9F |

CODE_FL_06ECA0:
    STA.B IdentifySNES            ;$06ECA0 |
    EOR.W #$FFFF                  ;$06ECA2 |
    INC A                         ;$06ECA5 |
    STA.B DSP_P                   ;$06ECA6 |
    STX.B DSP_MVOLL               ;$06ECA8 |
    TXA                           ;$06ECAA |
    EOR.W #$FFFF                  ;$06ECAB |
    INC A                         ;$06ECAE |
    STA.B RAM_CommandWaitLoop     ;$06ECAF |
    LDA.W Obj_XSpeed,Y            ;$06ECB1 |
    ASL A                         ;$06ECB4 |
    ASL A                         ;$06ECB5 |
    ASL A                         ;$06ECB6 |
    JSL.L CODE_FL_03AC43          ;$06ECB7 |
    PHA                           ;$06ECBB |
    TXA                           ;$06ECBC |
    CLC                           ;$06ECBD |
    ADC.W Obj_XPositionFraction,Y ;$06ECBE |
    PLA                           ;$06ECC1 |
    ADC.W Obj_XPosition,Y         ;$06ECC2 |
    CLC                           ;$06ECC5 |
    ADC.W #$1000                  ;$06ECC6 |
    STA.B DSP_SRCN                ;$06ECC9 |
    LDA.W $779E                   ;$06ECCB |
    CLC                           ;$06ECCE |
    ADC.W #$1000                  ;$06ECCF |
    STA.B $06                     ;$06ECD2 |
    LDA.B IdentifySNES            ;$06ECD4 |
    LDX.B DSP_SRCN                ;$06ECD6 |
    CPX.B $06                     ;$06ECD8 |
    BCC CODE_06ECDE               ;$06ECDA |
    LDA.B DSP_P                   ;$06ECDC |

CODE_06ECDE:
    LDX.B DSP_MVOLL               ;$06ECDE |
    CLC                           ;$06ECE0 |
    ADC.W Obj_XSpeed,Y            ;$06ECE1 |
    STA.B DSP_ENVX                ;$06ECE4 |
    BPL CODE_06ECEE               ;$06ECE6 |
    LDX.B RAM_CommandWaitLoop     ;$06ECE8 |
    EOR.W #$FFFF                  ;$06ECEA |
    INC A                         ;$06ECED |

CODE_06ECEE:
    CMP.B DSP_MVOLL               ;$06ECEE |
    BCC CODE_06ECF4               ;$06ECF0 |
    STX.B DSP_ENVX                ;$06ECF2 |

CODE_06ECF4:
    LDA.B DSP_ENVX                ;$06ECF4 |
    STA.W Obj_XSpeed,Y            ;$06ECF6 |
    RTL                           ;$06ECF9 |
    LDA.W $1849                   ;$06ECFA |
    BEQ CODE_06ED07               ;$06ECFD |
    DEC.W $1849                   ;$06ECFF |
    BNE CODE_06ED07               ;$06ED02 |
    STZ.W $7A25                   ;$06ED04 |

CODE_06ED07:
    LDA.W $77A6,Y                 ;$06ED07 |
    CMP.W #$0008                  ;$06ED0A |

CODE_06ED0D:
    BCS CODE_06ED0D               ;$06ED0D |
    ASL A                         ;$06ED0F |
    TAX                           ;$06ED10 |
    JMP.W (DATA8_06ED14,X)        ;$06ED11 |

DATA8_06ED14:
    db $24,$ED,$45,$EE,$E5,$EE,$E2,$EE;$06ED14 |
    db $CB,$EF                    ;$06ED1C |
    db $E2,$EF,$E5,$EF            ;$06ED1E |
    db $30,$EE                    ;$06ED22 |
    JSR.W CODE_FN_06EFE8          ;$06ED24 |
    JSR.W CODE_FN_06F00D          ;$06ED27 |
    LDA.W #$0004                  ;$06ED2A |
    LDX.W #$F92C                  ;$06ED2D |
    LDY.W #$0006                  ;$06ED30 |
    JSL.L CODE_FL_D01891          ;$06ED33 |
    STA.W $79FA                   ;$06ED37 |
    AND.W #$000C                  ;$06ED3A |
    BEQ CODE_06ED52               ;$06ED3D |
    LDA.W $77A6                   ;$06ED3F |
    CMP.W #$0003                  ;$06ED42 |
    BEQ CODE_06ED52               ;$06ED45 |
    LDA.W #$0000                  ;$06ED47 |
    JSR.W CODE_FN_06EF49          ;$06ED4A |
    BNE CODE_JP_06ED8F            ;$06ED4D |
    JMP.W CODE_JP_06EE35          ;$06ED4F |

CODE_06ED52:
    LDA.W $79FA                   ;$06ED52 |
    AND.W #$0002                  ;$06ED55 |
    BNE CODE_06ED5F               ;$06ED58 |

CODE_JP_06ED5A:
    LDA.W #$E9D4                  ;$06ED5A |
    BRA CODE_06ED99               ;$06ED5D |

CODE_06ED5F:
    LDA.W Obj_YPosition,Y         ;$06ED5F |
    STA.W $778E                   ;$06ED62 |
    PHY                           ;$06ED65 |
    LDX.W Obj_XPosition,Y         ;$06ED66 |
    LDA.W Obj_YPosition,Y         ;$06ED69 |
    CLC                           ;$06ED6C |
    ADC.W #$0020                  ;$06ED6D |
    TAY                           ;$06ED70 |
    JSL.L CODE_FL_01CE20          ;$06ED71 |
    CMP.W #$0078                  ;$06ED75 |
    BNE CODE_06ED89               ;$06ED78 |
    LDY.W #$0002                  ;$06ED7A |
    STY.B DSP_EON                 ;$06ED7D |
    LDA.W #$9DBE                  ;$06ED7F |
    LDX.W #$0001                  ;$06ED82 |
    JSL.L SA1_ExecuteSNES         ;$06ED85 |

CODE_06ED89:
    PLY                           ;$06ED89 |
    JSR.W CODE_FN_06F078          ;$06ED8A |
    BCC CODE_JP_06EDA6            ;$06ED8D |

CODE_JP_06ED8F:
    LDA.W Obj_YPosition,Y         ;$06ED8F |
    DEC A                         ;$06ED92 |
    STA.W Obj_YPosition,Y         ;$06ED93 |
    LDA.W #$E9CA                  ;$06ED96 |

CODE_06ED99:
    STA.W Obj_ScriptAddress,Y     ;$06ED99 |
    TYX                           ;$06ED9C |
    STZ.W Obj_ScriptTimer,X       ;$06ED9D |
    LDA.W #$0001                  ;$06EDA0 |

CODE_JP_06EDA3:
    STA.W $77A6,Y                 ;$06EDA3 |

CODE_JP_06EDA6:
    PHY                           ;$06EDA6 |
    LDX.W $699C                   ;$06EDA7 |
    LDY.W $6A16                   ;$06EDAA |
    JSL.L CODE_FL_01CE20          ;$06EDAD |
    PLY                           ;$06EDB1 |
    CMP.W #$0080                  ;$06EDB2 |
    BCC CODE_JP_06EDC7            ;$06EDB5 |
    LDA.W #$EA20                  ;$06EDB7 |
    STA.W Obj_ScriptAddress,Y     ;$06EDBA |
    TYX                           ;$06EDBD |
    STZ.W Obj_ScriptTimer,X       ;$06EDBE |
    LDA.W #$0004                  ;$06EDC1 |
    STA.W $77A6,Y                 ;$06EDC4 |

CODE_JP_06EDC7:
    LDA.W $6A16                   ;$06EDC7 |
    SEC                           ;$06EDCA |
    SBC.W $77A0                   ;$06EDCB |
    STA.W $7798                   ;$06EDCE |
    LDA.W #$0001                  ;$06EDD1 |
    LDX.W Current_Level           ;$06EDD4 |
    BEQ CODE_06EDDE               ;$06EDD7 |
    ASL A                         ;$06EDD9 |
    DEX                           ;$06EDDA |
    BEQ CODE_06EDDE               ;$06EDDB |
    ASL A                         ;$06EDDD |

CODE_06EDDE:
    AND.W RoMK_Cutscenes_Done     ;$06EDDE |
    BEQ CODE_06EE09               ;$06EDE1 |
    LDA.W #$0002                  ;$06EDE3 |
    STA.W $7A25                   ;$06EDE6 |
    STZ.W $1849                   ;$06EDE9 |
    LDA.W Kirby_X_Pos             ;$06EDEC |
    SEC                           ;$06EDEF |
    SBC.W $699C                   ;$06EDF0 |
    CMP.W #$0050                  ;$06EDF3 |
    BCC CODE_06EDFD               ;$06EDF6 |
    LDA.W $77A2                   ;$06EDF8 |
    BEQ CODE_06EE20               ;$06EDFB |

CODE_06EDFD:
    LDA.W #$EAFB                  ;$06EDFD |
    STA.W Obj_ScriptAddress,Y     ;$06EE00 |
    TYX                           ;$06EE03 |
    STZ.W Obj_ScriptTimer,X       ;$06EE04 |
    BRA CODE_06EE20               ;$06EE07 |

CODE_06EE09:
    LDA.W $77A2                   ;$06EE09 |
    BEQ CODE_06EE20               ;$06EE0C |
    LDA.W $77A6,Y                 ;$06EE0E |
    CMP.W #$0000                  ;$06EE11 |
    BNE CODE_06EE20               ;$06EE14 |
    LDA.W #$EB12                  ;$06EE16 |
    STA.W Obj_ScriptAddress,Y     ;$06EE19 |
    TYX                           ;$06EE1C |
    STZ.W Obj_ScriptTimer,X       ;$06EE1D |

CODE_06EE20:
    PHY                           ;$06EE20 |
    LDA.W $7A25                   ;$06EE21 |
    CMP.W #$0002                  ;$06EE24 |
    BEQ CODE_06EE2C               ;$06EE27 |
    JSR.W CODE_FN_06F109          ;$06EE29 |

CODE_06EE2C:
    JSR.W CODE_FN_06F225          ;$06EE2C |
    PLY                           ;$06EE2F |
    JSL.L CODE_FL_D416FC          ;$06EE30 |
    RTL                           ;$06EE34 |

CODE_JP_06EE35:
    LDA.W #$EA44                  ;$06EE35 |
    STA.W Obj_ScriptAddress,Y     ;$06EE38 |
    TYX                           ;$06EE3B |
    STZ.W Obj_ScriptTimer,X       ;$06EE3C |
    LDA.W #$0003                  ;$06EE3F |
    JMP.W CODE_JP_06EDA3          ;$06EE42 |
    JSR.W CODE_FN_06EFE8          ;$06EE45 |
    LDA.W $1841                   ;$06EE48 |
    CMP.W #$0300                  ;$06EE4B |
    BCC CODE_06EE53               ;$06EE4E |
    LDA.W #$0300                  ;$06EE50 |

CODE_06EE53:
    TAX                           ;$06EE53 |
    LSR A                         ;$06EE54 |
    LSR A                         ;$06EE55 |
    LSR A                         ;$06EE56 |
    JSL.L CODE_FL_06ECA0          ;$06EE57 |
    LDA.W #$000B                  ;$06EE5B |
    LDX.W #$F92C                  ;$06EE5E |
    LDY.W #$0006                  ;$06EE61 |
    JSL.L CODE_FL_D01891          ;$06EE64 |
    STA.W $79FA                   ;$06EE68 |
    AND.W #$0001                  ;$06EE6B |
    BEQ CODE_06EE75               ;$06EE6E |
    PHY                           ;$06EE70 |
    JSR.W CODE_FN_06F0E5          ;$06EE71 |
    PLY                           ;$06EE74 |

CODE_06EE75:
    LDA.W $79FA                   ;$06EE75 |
    AND.W #$0002                  ;$06EE78 |
    BEQ CODE_06EE9B               ;$06EE7B |
    LDA.W Obj_YSpeed,Y            ;$06EE7D |
    BMI CODE_06EE98               ;$06EE80 |
    LDA.W Obj_XSpeed,Y            ;$06EE82 |
    STA.W $183F                   ;$06EE85 |
    LDA.W #$0000                  ;$06EE88 |
    STA.W $77A6,Y                 ;$06EE8B |
    LDA.W #$E979                  ;$06EE8E |
    STA.W Obj_ScriptAddress,Y     ;$06EE91 |
    TYX                           ;$06EE94 |
    STZ.W Obj_ScriptTimer,X       ;$06EE95 |

CODE_06EE98:
    JMP.W CODE_JP_06EDA6          ;$06EE98 |

CODE_06EE9B:
    LDA.W Obj_YSpeed,Y            ;$06EE9B |
    BMI CODE_06EEDF               ;$06EE9E |
    LDA.W $6A16                   ;$06EEA0 |
    SEC                           ;$06EEA3 |
    SBC.W $77A0                   ;$06EEA4 |
    BMI CODE_06EEDF               ;$06EEA7 |
    CMP.W $7798                   ;$06EEA9 |
    BEQ CODE_06EEDF               ;$06EEAC |
    LDA.W $699C                   ;$06EEAE |
    SEC                           ;$06EEB1 |
    SBC.W $779E                   ;$06EEB2 |
    BPL CODE_06EEBB               ;$06EEB5 |
    EOR.W #$FFFF                  ;$06EEB7 |
    INC A                         ;$06EEBA |

CODE_06EEBB:
    CMP.W #$0060                  ;$06EEBB |
    BCS CODE_06EEDF               ;$06EEBE |
    LDA.W $7796                   ;$06EEC0 |
    BNE CODE_06EED2               ;$06EEC3 |
    LDA.W $77A6                   ;$06EEC5 |
    CMP.W #$0000                  ;$06EEC8 |
    BEQ CODE_06EEDF               ;$06EECB |
    JSR.W CODE_FN_06EF6A          ;$06EECD |
    BCS CODE_06EEDF               ;$06EED0 |

CODE_06EED2:
    STZ.W $7796                   ;$06EED2 |
    LDA.W #$E9FC                  ;$06EED5 |
    STA.W Obj_ScriptAddress,Y     ;$06EED8 |
    TYX                           ;$06EEDB |
    STZ.W Obj_ScriptTimer,X       ;$06EEDC |

CODE_06EEDF:
    JMP.W CODE_JP_06EDA6          ;$06EEDF |
    JMP.W CODE_JP_06EDA6          ;$06EEE2 |
    LDA.W #$000B                  ;$06EEE5 |
    LDX.W #$F92C                  ;$06EEE8 |
    LDY.W #$0006                  ;$06EEEB |
    JSL.L CODE_FL_D01891          ;$06EEEE |
    STA.W $79FA                   ;$06EEF2 |
    AND.W #$000C                  ;$06EEF5 |
    BEQ CODE_06EF14               ;$06EEF8 |
    LDA.W #$0000                  ;$06EEFA |
    JSR.W CODE_FN_06EF49          ;$06EEFD |
    BEQ CODE_06EF43               ;$06EF00 |
    LDA.W #$FFE8                  ;$06EF02 |
    JSR.W CODE_FN_06EF49          ;$06EF05 |
    BEQ CODE_06EF43               ;$06EF08 |
    LDA.W #$0018                  ;$06EF0A |
    JSR.W CODE_FN_06EF49          ;$06EF0D |
    BEQ CODE_06EF43               ;$06EF10 |
    BRA CODE_06EF34               ;$06EF12 |

CODE_06EF14:
    LDA.W $79FA                   ;$06EF14 |
    AND.W #$0002                  ;$06EF17 |
    BEQ CODE_06EF3E               ;$06EF1A |
    LDA.W Obj_YSpeed,Y            ;$06EF1C |
    BMI CODE_06EF46               ;$06EF1F |
    LDA.W #$0000                  ;$06EF21 |
    STA.W $77A6,Y                 ;$06EF24 |
    LDA.W #$E979                  ;$06EF27 |
    STA.W Obj_ScriptAddress,Y     ;$06EF2A |
    TYX                           ;$06EF2D |
    STZ.W Obj_ScriptTimer,X       ;$06EF2E |
    JMP.W CODE_JP_06EDA6          ;$06EF31 |

CODE_06EF34:
    LDA.W $6A16                   ;$06EF34 |
    CMP.W $77A0                   ;$06EF37 |
    BEQ CODE_06EF43               ;$06EF3A |
    BCC CODE_06EF43               ;$06EF3C |

CODE_06EF3E:
    JSR.W CODE_FN_06EF6A          ;$06EF3E |
    BCC CODE_06EF46               ;$06EF41 |

CODE_06EF43:
    JMP.W CODE_JP_06ED5A          ;$06EF43 |

CODE_06EF46:
    JMP.W CODE_JP_06EDA6          ;$06EF46 |

CODE_FN_06EF49:
    PHA                           ;$06EF49 |
    LDA.W #$0018                  ;$06EF4A |
    LDX.W Obj_VAR1,Y              ;$06EF4D |
    BPL CODE_06EF55               ;$06EF50 |
    LDA.W #$FFE8                  ;$06EF52 |

CODE_06EF55:
    CLC                           ;$06EF55 |
    ADC.W Obj_XPosition,Y         ;$06EF56 |
    TAX                           ;$06EF59 |
    PLA                           ;$06EF5A |
    PHY                           ;$06EF5B |
    CLC                           ;$06EF5C |
    ADC.W Obj_YPosition,Y         ;$06EF5D |
    TAY                           ;$06EF60 |
    JSL.L CODE_FL_01CE20          ;$06EF61 |
    PLY                           ;$06EF65 |
    CMP.W #$0070                  ;$06EF66 |
    RTS                           ;$06EF69 |

CODE_FN_06EF6A:
    LDA.W $699C                   ;$06EF6A |
    SEC                           ;$06EF6D |
    SBC.W $779E                   ;$06EF6E |
    BPL CODE_06EF77               ;$06EF71 |
    EOR.W #$FFFF                  ;$06EF73 |
    INC A                         ;$06EF76 |

CODE_06EF77:
    CMP.W #$0030                  ;$06EF77 |
    BCC CODE_06EFC7               ;$06EF7A |
    PHY                           ;$06EF7C |
    LDX.W $699C                   ;$06EF7D |
    LDA.W $6A16                   ;$06EF80 |
    CLC                           ;$06EF83 |
    ADC.W #$0018                  ;$06EF84 |
    TAY                           ;$06EF87 |
    JSL.L CODE_FL_01CE20          ;$06EF88 |
    PLY                           ;$06EF8C |
    AND.W #$007F                  ;$06EF8D |
    CMP.W #$000C                  ;$06EF90 |
    BCS CODE_06EFC9               ;$06EF93 |
    PHY                           ;$06EF95 |
    LDX.W $699C                   ;$06EF96 |
    LDA.W $6A16                   ;$06EF99 |
    CLC                           ;$06EF9C |
    ADC.W #$0030                  ;$06EF9D |
    TAY                           ;$06EFA0 |
    JSL.L CODE_FL_01CE20          ;$06EFA1 |
    PLY                           ;$06EFA5 |
    AND.W #$007F                  ;$06EFA6 |
    CMP.W #$000C                  ;$06EFA9 |
    BCS CODE_06EFC9               ;$06EFAC |
    PHY                           ;$06EFAE |
    LDX.W $699C                   ;$06EFAF |
    LDA.W $6A16                   ;$06EFB2 |
    CLC                           ;$06EFB5 |
    ADC.W #$0048                  ;$06EFB6 |
    TAY                           ;$06EFB9 |
    JSL.L CODE_FL_01CE20          ;$06EFBA |
    PLY                           ;$06EFBE |
    AND.W #$007F                  ;$06EFBF |
    CMP.W #$000C                  ;$06EFC2 |
    BCS CODE_06EFC9               ;$06EFC5 |

CODE_06EFC7:
    CLC                           ;$06EFC7 |
    RTS                           ;$06EFC8 |

CODE_06EFC9:
    SEC                           ;$06EFC9 |
    RTS                           ;$06EFCA |
    PHY                           ;$06EFCB |
    LDX.W $699C                   ;$06EFCC |
    LDY.W $6A16                   ;$06EFCF |
    JSL.L CODE_FL_01CE20          ;$06EFD2 |
    PLY                           ;$06EFD6 |
    CMP.W #$0080                  ;$06EFD7 |
    BCC CODE_06EFDF               ;$06EFDA |
    JMP.W CODE_JP_06EDC7          ;$06EFDC |

CODE_06EFDF:
    JMP.W CODE_JP_06ED8F          ;$06EFDF |
    db $4C,$C7,$ED,$4C,$C7,$ED    ;$06EFE2 |

CODE_FN_06EFE8:
    LDA.W Obj_XPosition,Y         ;$06EFE8 |
    CLC                           ;$06EFEB |
    ADC.W #$0200                  ;$06EFEC |
    STA.B IdentifySNES            ;$06EFEF |
    LDA.W $779E                   ;$06EFF1 |
    CLC                           ;$06EFF4 |
    ADC.W #$0200                  ;$06EFF5 |
    SEC                           ;$06EFF8 |
    SBC.B IdentifySNES            ;$06EFF9 |
    STA.B IdentifySNES            ;$06EFFB |
    BCS CODE_06F006               ;$06EFFD |
    LDA.W #$C000                  ;$06EFFF |
    STA.W Obj_VAR1,Y              ;$06F002 |
    RTS                           ;$06F005 |

CODE_06F006:
    LDA.W #$4000                  ;$06F006 |
    STA.W Obj_VAR1,Y              ;$06F009 |
    RTS                           ;$06F00C |

CODE_FN_06F00D:
    LDA.W $1841                   ;$06F00D |
    BNE CODE_06F013               ;$06F010 |
    RTS                           ;$06F012 |

CODE_06F013:
    LDA.W Obj_VAR1,Y              ;$06F013 |
    CMP.W #$4000                  ;$06F016 |
    BNE CODE_06F049               ;$06F019 |
    LDA.W $183F                   ;$06F01B |
    BMI CODE_06F025               ;$06F01E |
    CMP.W #$0100                  ;$06F020 |
    BCS CODE_06F02B               ;$06F023 |

CODE_06F025:
    CLC                           ;$06F025 |
    ADC.W #$0040                  ;$06F026 |
    BRA CODE_06F03C               ;$06F029 |

CODE_06F02B:
    CMP.W $1841                   ;$06F02B |
    BEQ CODE_06F03C               ;$06F02E |
    BCS CODE_06F038               ;$06F030 |
    CLC                           ;$06F032 |
    ADC.W #$0020                  ;$06F033 |
    BRA CODE_06F03C               ;$06F036 |

CODE_06F038:
    SEC                           ;$06F038 |
    SBC.W #$0020                  ;$06F039 |

CODE_06F03C:
    STA.W $183F                   ;$06F03C |

CODE_06F03F:
    STA.W Obj_XSpeed,Y            ;$06F03F |
    LDA.W #$0000                  ;$06F042 |
    STA.W Obj_YSpeed,Y            ;$06F045 |
    RTS                           ;$06F048 |

CODE_06F049:
    LDA.W $183F                   ;$06F049 |
    BPL CODE_06F053               ;$06F04C |
    CMP.W #$FF00                  ;$06F04E |
    BCC CODE_06F059               ;$06F051 |

CODE_06F053:
    SEC                           ;$06F053 |
    SBC.W #$0040                  ;$06F054 |
    BRA CODE_06F03C               ;$06F057 |

CODE_06F059:
    EOR.W #$FFFF                  ;$06F059 |
    INC A                         ;$06F05C |
    CMP.W $1841                   ;$06F05D |
    BEQ CODE_06F073               ;$06F060 |
    LDA.W $183F                   ;$06F062 |
    BCS CODE_06F06D               ;$06F065 |
    SEC                           ;$06F067 |
    SBC.W #$0020                  ;$06F068 |
    BRA CODE_06F03C               ;$06F06B |

CODE_06F06D:
    CLC                           ;$06F06D |
    ADC.W #$0020                  ;$06F06E |
    BRA CODE_06F03C               ;$06F071 |

CODE_06F073:
    LDA.W $183F                   ;$06F073 |
    BRA CODE_06F03F               ;$06F076 |

CODE_FN_06F078:
    PHY                           ;$06F078 |
    LDA.W #$0030                  ;$06F079 |
    LDX.W Obj_VAR1,Y              ;$06F07C |
    BPL CODE_06F084               ;$06F07F |
    LDA.W #$FFD0                  ;$06F081 |

CODE_06F084:
    CLC                           ;$06F084 |
    ADC.W Obj_XPosition,Y         ;$06F085 |
    TAX                           ;$06F088 |
    LDA.W Obj_YPosition,Y         ;$06F089 |
    TAY                           ;$06F08C |
    JSL.L CODE_FL_01CE20          ;$06F08D |
    PLY                           ;$06F091 |
    CMP.W #$0080                  ;$06F092 |
    BCC CODE_06F0BC               ;$06F095 |
    PHY                           ;$06F097 |
    LDA.W #$0030                  ;$06F098 |
    LDX.W Obj_VAR1,Y              ;$06F09B |
    BPL CODE_06F0A3               ;$06F09E |
    db $A9,$D0,$FF                ;$06F0A0 |

CODE_06F0A3:
    CLC                           ;$06F0A3 |
    ADC.W Obj_XPosition,Y         ;$06F0A4 |
    TAX                           ;$06F0A7 |
    LDA.W Obj_YPosition,Y         ;$06F0A8 |
    SEC                           ;$06F0AB |
    SBC.W #$0020                  ;$06F0AC |
    TAY                           ;$06F0AF |
    JSL.L CODE_FL_01CE20          ;$06F0B0 |
    PLY                           ;$06F0B4 |
    CMP.W #$0080                  ;$06F0B5 |
    BCS CODE_06F0BC               ;$06F0B8 |
    SEC                           ;$06F0BA |
    RTS                           ;$06F0BB |

CODE_06F0BC:
    LDA.W Obj_XPosition,Y         ;$06F0BC |
    SEC                           ;$06F0BF |
    SBC.W $779E                   ;$06F0C0 |
    BPL CODE_06F0C9               ;$06F0C3 |
    EOR.W #$FFFF                  ;$06F0C5 |
    INC A                         ;$06F0C8 |

CODE_06F0C9:
    CMP.W #$0020                  ;$06F0C9 |
    BCS CODE_06F0E3               ;$06F0CC |
    LDA.W Obj_YPosition,Y         ;$06F0CE |
    SEC                           ;$06F0D1 |
    SBC.W $77A0                   ;$06F0D2 |
    BMI CODE_06F0E3               ;$06F0D5 |
    CMP.W #$0040                  ;$06F0D7 |
    BCC CODE_06F0DF               ;$06F0DA |
    INC.W $7796                   ;$06F0DC |

CODE_06F0DF:
    CMP.W #$0010                  ;$06F0DF |
    RTS                           ;$06F0E2 |

CODE_06F0E3:
    CLC                           ;$06F0E3 |
    RTS                           ;$06F0E4 |

CODE_FN_06F0E5:
    LDA.W $77A0                   ;$06F0E5 |
    CMP.W $6A16                   ;$06F0E8 |
    BCS CODE_06F108               ;$06F0EB |
    LDA.W $779E                   ;$06F0ED |
    SEC                           ;$06F0F0 |
    SBC.W $699C                   ;$06F0F1 |
    BPL CODE_06F0FA               ;$06F0F4 |
    db $49,$FF,$FF,$1A            ;$06F0F6 |

CODE_06F0FA:
    CMP.W #$0018                  ;$06F0FA |
    BCS CODE_06F108               ;$06F0FD |
    LDA.W #$FFFF                  ;$06F0FF |
    STA.W $779C                   ;$06F102 |
    JSR.W CODE_FN_06F225          ;$06F105 |

CODE_06F108:
    RTS                           ;$06F108 |

CODE_FN_06F109:
    INC.W $184B                   ;$06F109 |
    LDA.W $184B                   ;$06F10C |
    LSR A                         ;$06F10F |
    BCC CODE_06F117               ;$06F110 |
    LDX.W #$0002                  ;$06F112 |
    BRA CODE_JP_06F11A            ;$06F115 |

CODE_06F117:
    LDX.W #$0000                  ;$06F117 |

CODE_JP_06F11A:
    LDA.W ObjectSpawnList_Type,X  ;$06F11A |
    CMP.W #$FFFF                  ;$06F11D |
    BNE CODE_06F125               ;$06F120 |
    JMP.W CODE_JP_06F214          ;$06F122 |

CODE_06F125:
    XBA                           ;$06F125 |
    AND.W #$00FF                  ;$06F126 |
    CMP.W #$00D2                  ;$06F129 |
    BEQ CODE_06F13B               ;$06F12C |
    CMP.W #$00C2                  ;$06F12E |
    BCC CODE_06F138               ;$06F131 |
    CMP.W #$00D2                  ;$06F133 |
    BCC CODE_06F13B               ;$06F136 |

CODE_06F138:
    JMP.W CODE_JP_06F205          ;$06F138 |

CODE_06F13B:
    PHX                           ;$06F13B |
    LDA.W ObjectSpawnList_Type,X  ;$06F13C |
    AND.W #$00FF                  ;$06F13F |
    PHA                           ;$06F142 |
    AND.W #$0007                  ;$06F143 |
    ASL A                         ;$06F146 |
    TAX                           ;$06F147 |
    PLA                           ;$06F148 |
    LSR A                         ;$06F149 |
    LSR A                         ;$06F14A |
    LSR A                         ;$06F14B |
    TAY                           ;$06F14C |
    LDA.L DATA8_06F215,X          ;$06F14D |
    PLX                           ;$06F151 |
    AND.W $7737,Y                 ;$06F152 |
    BNE CODE_06F138               ;$06F155 |
    LDA.W ObjectSpawnList_XPos,X  ;$06F157 |
    SEC                           ;$06F15A |
    SBC.W $699C                   ;$06F15B |
    BPL CODE_06F164               ;$06F15E |
    EOR.W #$FFFF                  ;$06F160 |
    INC A                         ;$06F163 |

CODE_06F164:
    CMP.W #$0010                  ;$06F164 |
    BCS CODE_06F138               ;$06F167 |
    LDA.W ObjectSpawnList_YPos,X  ;$06F169 |
    SEC                           ;$06F16C |
    SBC.W $6A16                   ;$06F16D |
    BPL CODE_06F176               ;$06F170 |
    EOR.W #$FFFF                  ;$06F172 |
    INC A                         ;$06F175 |

CODE_06F176:
    CMP.W #$0010                  ;$06F176 |
    BCS CODE_06F138               ;$06F179 |
    LDY.W #$0018                  ;$06F17B |

CODE_06F17E:
    LDA.W Obj_Table623C,Y         ;$06F17E |
    CMP.W #$000C                  ;$06F181 |
    BNE CODE_06F18E               ;$06F184 |
    db $B9,$56,$6D,$DD,$A8,$09,$F0,$AA;$06F186 |

CODE_06F18E:
    INY                           ;$06F18E |
    INY                           ;$06F18F |
    CPY.W #$0040                  ;$06F190 |
    BCC CODE_06F17E               ;$06F193 |
    INC.W Timer_Milliseconds      ;$06F195 |
    LDA.W ObjectSpawnList_Type,X  ;$06F198 |
    XBA                           ;$06F19B |
    AND.W #$00FF                  ;$06F19C |
    CMP.W #$00D2                  ;$06F19F |
    BNE CODE_06F1AA               ;$06F1A2 |
    INC.W Timer_Milliseconds      ;$06F1A4 |
    INC.W Timer_Milliseconds      ;$06F1A7 |

CODE_06F1AA:
    LDA.W ObjectSpawnList_Type,X  ;$06F1AA |
    PHX                           ;$06F1AD |
    AND.W #$00FF                  ;$06F1AE |
    PHA                           ;$06F1B1 |
    AND.W #$0007                  ;$06F1B2 |
    ASL A                         ;$06F1B5 |
    TAX                           ;$06F1B6 |
    PLA                           ;$06F1B7 |
    LSR A                         ;$06F1B8 |
    LSR A                         ;$06F1B9 |
    LSR A                         ;$06F1BA |
    TAY                           ;$06F1BB |
    LDA.L DATA8_06F215,X          ;$06F1BC |
    ORA.W $7737,Y                 ;$06F1C0 |
    STA.W $7737,Y                 ;$06F1C3 |
    LDA.W #$0001                  ;$06F1C6 |
    STA.W $7A25                   ;$06F1C9 |
    LDA.W #$0014                  ;$06F1CC |
    STA.W $1849                   ;$06F1CF |
    PLY                           ;$06F1D2 |
    LDX.W #$0018                  ;$06F1D3 |

CODE_06F1D6:
    LDA.W Obj_Table623C,X         ;$06F1D6 |
    BMI CODE_06F1E3               ;$06F1D9 |
    LDA.W Obj_VAR0,X              ;$06F1DB |
    CMP.W ObjectSpawnList_Type,Y  ;$06F1DE |
    BEQ CODE_06F1ED               ;$06F1E1 |

CODE_06F1E3:
    INX                           ;$06F1E3 |
    INX                           ;$06F1E4 |
    CPX.W #$0040                  ;$06F1E5 |
    BCC CODE_06F1D6               ;$06F1E8 |
    JMP.W CODE_JP_06F1FB          ;$06F1EA |

CODE_06F1ED:
    LDA.W #$A6EC                  ;$06F1ED |
    STA.W Obj_TickLoopCallback,X  ;$06F1F0 |
    JSL.L RemoveTickCallback_L    ;$06F1F3 |
    JSL.L DestroyObject_L         ;$06F1F7 |

CODE_JP_06F1FB:
    LDA.W #$0074                  ;$06F1FB |
    JSL.L PlaySFX                 ;$06F1FE |
    LDY.B $39                     ;$06F202 |
    RTS                           ;$06F204 |

CODE_JP_06F205:
    INX                           ;$06F205 |
    INX                           ;$06F206 |
    LDA.W ObjectSpawnList_Type,X  ;$06F207 |
    CMP.W #$FFFF                  ;$06F20A |
    BEQ CODE_JP_06F214            ;$06F20D |
    INX                           ;$06F20F |
    INX                           ;$06F210 |
    JMP.W CODE_JP_06F11A          ;$06F211 |

CODE_JP_06F214:
    RTS                           ;$06F214 |

DATA8_06F215:
    db $01,$00,$02,$00,$04,$00,$08,$00;$06F215 |
    db $10,$00,$20,$00,$40,$00,$80,$00;$06F21D |

CODE_FN_06F225:
    JSR.W CODE_FN_06F3A4          ;$06F225 |
    LDX.W $779C                   ;$06F228 |
    BMI CODE_06F27B               ;$06F22B |
    CPX.W #$0200                  ;$06F22D |
    BEQ CODE_06F262               ;$06F230 |
    LDA.W ObjectSpawnList_Type,X  ;$06F232 |
    CMP.W #$C010                  ;$06F235 |
    BEQ CODE_06F23F               ;$06F238 |
    CMP.W #$C020                  ;$06F23A |
    BNE CODE_06F263               ;$06F23D |

CODE_06F23F:
    LDA.W $699C                   ;$06F23F |
    CMP.W $779E                   ;$06F242 |
    BCC CODE_06F262               ;$06F245 |
    LDA.W ObjectSpawnList_XPos,X  ;$06F247 |
    SEC                           ;$06F24A |
    SBC.W $735E                   ;$06F24B |
    CMP.W #$0100                  ;$06F24E |
    BCS CODE_06F25F               ;$06F251 |
    LDA.W ObjectSpawnList_YPos,X  ;$06F253 |
    SEC                           ;$06F256 |
    SBC.W $7360                   ;$06F257 |
    CMP.W #$00A8                  ;$06F25A |
    BCC CODE_06F262               ;$06F25D |

CODE_06F25F:
    INC.W $77A2                   ;$06F25F |

CODE_06F262:
    RTS                           ;$06F262 |

CODE_06F263:
    AND.W #$00FF                  ;$06F263 |
    PHA                           ;$06F266 |
    AND.W #$0007                  ;$06F267 |
    ASL A                         ;$06F26A |
    TAX                           ;$06F26B |
    PLA                           ;$06F26C |
    LSR A                         ;$06F26D |
    LSR A                         ;$06F26E |
    LSR A                         ;$06F26F |
    TAY                           ;$06F270 |
    LDA.L DATA8_06F215,X          ;$06F271 |
    AND.W $7737,Y                 ;$06F275 |
    BNE CODE_06F27B               ;$06F278 |
    RTS                           ;$06F27A |

CODE_06F27B:
    LDA.W #$FFFF                  ;$06F27B |
    STA.W $779C                   ;$06F27E |
    JSR.W CODE_FN_06F40F          ;$06F281 |
    LDX.W #$0000                  ;$06F284 |

CODE_JP_06F287:
    LDA.W ObjectSpawnList_Type,X  ;$06F287 |
    CMP.W #$FFFF                  ;$06F28A |
    BNE CODE_06F292               ;$06F28D |
    JMP.W CODE_JP_06F306          ;$06F28F |

CODE_06F292:
    XBA                           ;$06F292 |
    AND.W #$00FF                  ;$06F293 |
    CMP.W #$00D2                  ;$06F296 |
    BEQ CODE_06F2A5               ;$06F299 |
    CMP.W #$00C2                  ;$06F29B |
    BCC CODE_06F301               ;$06F29E |
    CMP.W #$00D2                  ;$06F2A0 |
    BCS CODE_06F301               ;$06F2A3 |

CODE_06F2A5:
    LDA.W ObjectSpawnList_XPos,X  ;$06F2A5 |
    CMP.W $77A8                   ;$06F2A8 |
    BCC CODE_06F301               ;$06F2AB |
    CMP.W $77AA                   ;$06F2AD |
    BCS CODE_06F301               ;$06F2B0 |
    LDA.W ObjectSpawnList_YPos,X  ;$06F2B2 |
    CMP.W $77AC                   ;$06F2B5 |
    BCC CODE_06F301               ;$06F2B8 |
    CMP.W $77AE                   ;$06F2BA |
    BCS CODE_06F301               ;$06F2BD |
    JSR.W CODE_FN_06F492          ;$06F2BF |
    BCS CODE_06F301               ;$06F2C2 |
    PHX                           ;$06F2C4 |
    LDA.W ObjectSpawnList_Type,X  ;$06F2C5 |
    AND.W #$00FF                  ;$06F2C8 |
    PHA                           ;$06F2CB |
    AND.W #$0007                  ;$06F2CC |
    ASL A                         ;$06F2CF |
    TAX                           ;$06F2D0 |
    PLA                           ;$06F2D1 |
    LSR A                         ;$06F2D2 |
    LSR A                         ;$06F2D3 |
    LSR A                         ;$06F2D4 |
    TAY                           ;$06F2D5 |
    LDA.L DATA8_06F215,X          ;$06F2D6 |
    PLX                           ;$06F2DA |
    AND.W $7737,Y                 ;$06F2DB |
    BNE CODE_06F301               ;$06F2DE |
    PHX                           ;$06F2E0 |
    LDA.W ObjectSpawnList_XPos,X  ;$06F2E1 |
    LDY.W ObjectSpawnList_YPos,X  ;$06F2E4 |
    TAX                           ;$06F2E7 |
    JSL.L CODE_FL_01CE20          ;$06F2E8 |
    PLX                           ;$06F2EC |
    CMP.W #$0070                  ;$06F2ED |
    BEQ CODE_06F301               ;$06F2F0 |
    LDA.W ObjectSpawnList_XPos,X  ;$06F2F2 |
    STA.W $779E                   ;$06F2F5 |
    LDA.W ObjectSpawnList_YPos,X  ;$06F2F8 |
    STA.W $77A0                   ;$06F2FB |
    STX.W $779C                   ;$06F2FE |

CODE_06F301:
    INX                           ;$06F301 |
    INX                           ;$06F302 |
    JMP.W CODE_JP_06F287          ;$06F303 |

CODE_JP_06F306:
    LDA.W $779C                   ;$06F306 |
    BPL CODE_06F326               ;$06F309 |
    LDX.W #$0000                  ;$06F30B |

CODE_06F30E:
    LDA.W ObjectSpawnList_Type,X  ;$06F30E |
    CMP.W #$FFFF                  ;$06F311 |
    BEQ CODE_06F322               ;$06F314 |
    CMP.W #$C010                  ;$06F316 |
    BEQ CODE_06F327               ;$06F319 |
    CMP.W #$C020                  ;$06F31B |
    BEQ CODE_06F327               ;$06F31E |
    BNE CODE_06F322               ;$06F320 |

CODE_06F322:
    INX                           ;$06F322 |
    INX                           ;$06F323 |
    BRA CODE_06F30E               ;$06F324 |

CODE_06F326:
    RTS                           ;$06F326 |

CODE_06F327:
    LDA.W ObjectSpawnList_XPos,X  ;$06F327 |
    CMP.W $77A8                   ;$06F32A |
    BCC CODE_06F355               ;$06F32D |
    CMP.W $77AA                   ;$06F32F |
    BCS CODE_06F355               ;$06F332 |
    LDA.W ObjectSpawnList_YPos,X  ;$06F334 |
    CMP.W $77AC                   ;$06F337 |
    BCC CODE_06F355               ;$06F33A |
    CMP.W $77AE                   ;$06F33C |
    BCS CODE_06F355               ;$06F33F |
    LDA.W ObjectSpawnList_XPos,X  ;$06F341 |
    CLC                           ;$06F344 |
    ADC.W #$0030                  ;$06F345 |
    STA.W $779E                   ;$06F348 |
    LDA.W ObjectSpawnList_YPos,X  ;$06F34B |
    STA.W $77A0                   ;$06F34E |
    STX.W $779C                   ;$06F351 |
    RTS                           ;$06F354 |

CODE_06F355:
    LDA.W #$0200                  ;$06F355 |
    STA.W $779C                   ;$06F358 |
    LDX.W $77A4                   ;$06F35B |
    LDA.W $77A6                   ;$06F35E |
    BEQ CODE_06F37A               ;$06F361 |
    DEC A                         ;$06F363 |
    BEQ CODE_06F388               ;$06F364 |
    DEC A                         ;$06F366 |
    BEQ CODE_06F396               ;$06F367 |
    DEC A                         ;$06F369 |
    BNE CODE_06F37A               ;$06F36A |
    LDA.W $1845                   ;$06F36C |
    STA.W $779E                   ;$06F36F |
    LDA.L DATA8_06F545,X          ;$06F372 |
    STA.W $77A0                   ;$06F376 |
    RTS                           ;$06F379 |

CODE_06F37A:
    LDA.W $1847                   ;$06F37A |
    STA.W $77A0                   ;$06F37D |
    LDA.L DATA8_06F541,X          ;$06F380 |
    STA.W $779E                   ;$06F384 |
    RTS                           ;$06F387 |

CODE_06F388:
    LDA.W $1845                   ;$06F388 |
    STA.W $779E                   ;$06F38B |
    LDA.L DATA8_06F543,X          ;$06F38E |
    STA.W $77A0                   ;$06F392 |
    RTS                           ;$06F395 |

CODE_06F396:
    LDA.W $1847                   ;$06F396 |
    STA.W $77A0                   ;$06F399 |
    LDA.L DATA8_06F53F,X          ;$06F39C |
    STA.W $779E                   ;$06F3A0 |
    RTS                           ;$06F3A3 |

CODE_FN_06F3A4:
    LDX.W $77A4                   ;$06F3A4 |
    LDA.W $77A6                   ;$06F3A7 |
    BEQ CODE_06F3BE               ;$06F3AA |
    DEC A                         ;$06F3AC |
    BEQ CODE_06F3C7               ;$06F3AD |
    DEC A                         ;$06F3AF |
    BEQ CODE_06F3D0               ;$06F3B0 |
    DEC A                         ;$06F3B2 |
    BNE CODE_06F3BE               ;$06F3B3 |
    LDA.W $77AE                   ;$06F3B5 |
    CMP.W $6A16                   ;$06F3B8 |
    BCC CODE_06F3D9               ;$06F3BB |
    RTS                           ;$06F3BD |

CODE_06F3BE:
    LDA.W $77AA                   ;$06F3BE |
    CMP.W $699C                   ;$06F3C1 |
    BCC CODE_06F3D9               ;$06F3C4 |
    RTS                           ;$06F3C6 |

CODE_06F3C7:
    LDA.W $77AC                   ;$06F3C7 |
    CMP.W $6A16                   ;$06F3CA |
    BCS CODE_06F3D9               ;$06F3CD |
    RTS                           ;$06F3CF |

CODE_06F3D0:
    LDA.W $77A8                   ;$06F3D0 |
    CMP.W $699C                   ;$06F3D3 |
    BCS CODE_06F3D9               ;$06F3D6 |
    RTS                           ;$06F3D8 |

CODE_06F3D9:
    TXA                           ;$06F3D9 |
    CLC                           ;$06F3DA |
    ADC.W #$0009                  ;$06F3DB |
    TAX                           ;$06F3DE |
    STX.W $77A4                   ;$06F3DF |
    LDA.L DATA8_06F53E,X          ;$06F3E2 |
    AND.W #$00FF                  ;$06F3E6 |
    STA.W $77A6                   ;$06F3E9 |
    LDA.L DATA8_06F53F,X          ;$06F3EC |
    STA.W $77A8                   ;$06F3F0 |
    LDA.L DATA8_06F541,X          ;$06F3F3 |
    STA.W $77AA                   ;$06F3F7 |
    LDA.L DATA8_06F543,X          ;$06F3FA |
    STA.W $77AC                   ;$06F3FE |
    LDA.L DATA8_06F545,X          ;$06F401 |
    STA.W $77AE                   ;$06F405 |
    LDA.W #$FFFF                  ;$06F408 |
    STA.W $779C                   ;$06F40B |
    RTS                           ;$06F40E |

CODE_FN_06F40F:
    LDA.W $77A6                   ;$06F40F |
    CMP.W #$0005                  ;$06F412 |

CODE_06F415:
    BCS CODE_06F415               ;$06F415 |
    ASL A                         ;$06F417 |
    TAX                           ;$06F418 |
    JMP.W (DATA8_06F41C,X)        ;$06F419 |

DATA8_06F41C:
    db $26,$F4,$5C,$F4,$41,$F4,$77,$F4;$06F41C |
    db $26,$F4                    ;$06F424 |
    LDA.W #$FFFF                  ;$06F426 |
    STA.W $779E                   ;$06F429 |
    STZ.W $1845                   ;$06F42C |
    LDA.W $77AC                   ;$06F42F |
    CLC                           ;$06F432 |
    ADC.W $77AE                   ;$06F433 |
    ROR A                         ;$06F436 |
    STA.W $1847                   ;$06F437 |
    LDA.W #$F495                  ;$06F43A |
    STA.W $779A                   ;$06F43D |
    RTS                           ;$06F440 |
    STZ.W $779E                   ;$06F441 |
    LDA.W #$FFFF                  ;$06F444 |
    STA.W $1845                   ;$06F447 |
    LDA.W $77AC                   ;$06F44A |
    CLC                           ;$06F44D |
    ADC.W $77AE                   ;$06F44E |
    ROR A                         ;$06F451 |
    STA.W $1847                   ;$06F452 |
    LDA.W #$F4C8                  ;$06F455 |
    STA.W $779A                   ;$06F458 |
    RTS                           ;$06F45B |
    STZ.W $77A0                   ;$06F45C |
    LDA.W #$FFFF                  ;$06F45F |
    STA.W $1847                   ;$06F462 |
    LDA.W $77A8                   ;$06F465 |
    CLC                           ;$06F468 |
    ADC.W $77AA                   ;$06F469 |
    ROR A                         ;$06F46C |
    STA.W $1845                   ;$06F46D |
    LDA.W #$F4FB                  ;$06F470 |
    STA.W $779A                   ;$06F473 |
    RTS                           ;$06F476 |
    LDA.W #$FFFF                  ;$06F477 |
    STA.W $77A0                   ;$06F47A |
    STZ.W $1847                   ;$06F47D |
    LDA.W $77A8                   ;$06F480 |
    CLC                           ;$06F483 |
    ADC.W $77AA                   ;$06F484 |
    ROR A                         ;$06F487 |
    STA.W $1845                   ;$06F488 |
    LDA.W #$F51D                  ;$06F48B |
    STA.W $779A                   ;$06F48E |
    RTS                           ;$06F491 |

CODE_FN_06F492:
    JMP.W ($779A)                 ;$06F492 |
    LDA.W ObjectSpawnList_XPos,X  ;$06F495 |
    CMP.W $1845                   ;$06F498 |
    BCC CODE_06F4A6               ;$06F49B |
    STA.W $1845                   ;$06F49D |
    LDA.W ObjectSpawnList_YPos,X  ;$06F4A0 |
    STA.W $1847                   ;$06F4A3 |

CODE_06F4A6:
    LDA.W ObjectSpawnList_XPos,X  ;$06F4A6 |
    CMP.W $699C                   ;$06F4A9 |
    BCC CODE_06F4C6               ;$06F4AC |
    CMP.W $779E                   ;$06F4AE |
    BCS CODE_06F4C7               ;$06F4B1 |
    LDA.W $778E                   ;$06F4B3 |
    SEC                           ;$06F4B6 |
    SBC.W ObjectSpawnList_YPos,X  ;$06F4B7 |
    BPL CODE_06F4C0               ;$06F4BA |
    EOR.W #$FFFF                  ;$06F4BC |
    INC A                         ;$06F4BF |

CODE_06F4C0:
    CMP.W #$0048                  ;$06F4C0 |
    BCS CODE_06F4C7               ;$06F4C3 |
    RTS                           ;$06F4C5 |

CODE_06F4C6:
    SEC                           ;$06F4C6 |

CODE_06F4C7:
    RTS                           ;$06F4C7 |
    LDA.W ObjectSpawnList_XPos,X  ;$06F4C8 |
    CMP.W $1845                   ;$06F4CB |
    BCS CODE_06F4D9               ;$06F4CE |
    STA.W $1845                   ;$06F4D0 |
    LDA.W ObjectSpawnList_YPos,X  ;$06F4D3 |
    STA.W $1847                   ;$06F4D6 |

CODE_06F4D9:
    LDA.W ObjectSpawnList_XPos,X  ;$06F4D9 |
    CMP.W $699C                   ;$06F4DC |
    BCS CODE_06F4FA               ;$06F4DF |
    CMP.W $779E                   ;$06F4E1 |
    BCC CODE_06F4F9               ;$06F4E4 |
    LDA.W $778E                   ;$06F4E6 |
    SEC                           ;$06F4E9 |
    SBC.W ObjectSpawnList_YPos,X  ;$06F4EA |
    BPL CODE_06F4F3               ;$06F4ED |
    EOR.W #$FFFF                  ;$06F4EF |
    INC A                         ;$06F4F2 |

CODE_06F4F3:
    CMP.W #$0048                  ;$06F4F3 |
    BCS CODE_06F4FA               ;$06F4F6 |
    RTS                           ;$06F4F8 |

CODE_06F4F9:
    SEC                           ;$06F4F9 |

CODE_06F4FA:
    RTS                           ;$06F4FA |
    LDA.W ObjectSpawnList_YPos,X  ;$06F4FB |
    CMP.W $1847                   ;$06F4FE |
    BCS CODE_06F50C               ;$06F501 |
    STA.W $1847                   ;$06F503 |
    LDA.W ObjectSpawnList_XPos,X  ;$06F506 |
    STA.W $1845                   ;$06F509 |

CODE_06F50C:
    LDA.W ObjectSpawnList_YPos,X  ;$06F50C |
    CMP.W $6A16                   ;$06F50F |
    BCS CODE_06F51C               ;$06F512 |
    CMP.W $77A0                   ;$06F514 |
    BCC CODE_06F51B               ;$06F517 |
    CLC                           ;$06F519 |
    RTS                           ;$06F51A |

CODE_06F51B:
    SEC                           ;$06F51B |

CODE_06F51C:
    RTS                           ;$06F51C |
    LDA.W ObjectSpawnList_YPos,X  ;$06F51D |
    CMP.W $1847                   ;$06F520 |
    BCC CODE_06F52E               ;$06F523 |
    STA.W $1847                   ;$06F525 |
    LDA.W ObjectSpawnList_XPos,X  ;$06F528 |
    STA.W $1845                   ;$06F52B |

CODE_06F52E:
    LDA.W ObjectSpawnList_YPos,X  ;$06F52E |
    CMP.W $6A16                   ;$06F531 |
    BCC CODE_06F53C               ;$06F534 |
    CMP.W $77A0                   ;$06F536 |
    BCS CODE_06F53D               ;$06F539 |
    RTS                           ;$06F53B |

CODE_06F53C:
    SEC                           ;$06F53C |

CODE_06F53D:
    RTS                           ;$06F53D |

DATA8_06F53E:
    db $00                        ;$06F53E |

DATA8_06F53F:
    db $00,$00                    ;$06F53F |

DATA8_06F541:
    db $E0,$1C                    ;$06F541 |

DATA8_06F543:
    db $00,$00                    ;$06F543 |

DATA8_06F545:
    db $C0,$00,$00,$00,$00,$A0,$05,$00;$06F545 |
    db $00,$90,$00,$00,$A0,$05,$70,$08;$06F54D |
    db $00,$00,$50,$01,$00,$70,$08,$50;$06F555 |
    db $0A,$78,$00,$F0,$00,$00,$50,$0A;$06F55D |
    db $40,$0B,$00,$00,$50,$01,$00,$40;$06F565 |
    db $0B,$20,$0D,$00,$00,$50,$01,$00;$06F56D |
    db $20,$0D,$B8,$0E,$F0,$00,$50,$01;$06F575 |
    db $01,$B8,$0E,$D0,$0E,$D8,$00,$50;$06F57D |
    db $01,$02,$B0,$0D,$00,$0F,$A8,$00;$06F585 |
    db $F0,$00,$01,$B0,$0D,$C8,$0D,$A8;$06F58D |
    db $00,$F0,$00,$00,$B0,$0D,$00,$0F;$06F595 |
    db $78,$00,$A8,$00,$00,$00,$0F,$88;$06F59D |
    db $11,$78,$00,$38,$01,$01,$88,$11;$06F5A5 |
    db $A0,$11,$48,$00,$50,$01,$00,$A0;$06F5AD |
    db $11,$50,$19,$00,$00,$90,$00,$00;$06F5B5 |
    db $30,$03,$A0,$05,$00,$00,$F0,$00;$06F5BD |
    db $00,$A0,$05,$10,$08,$18,$00,$78;$06F5C5 |
    db $00,$03,$10,$08,$40,$08,$18,$00;$06F5CD |
    db $68,$01,$00,$10,$08,$88,$08,$50;$06F5D5 |
    db $01,$98,$01,$00,$88,$08,$B8,$09;$06F5DD |
    db $F0,$00,$80,$01,$01,$B8,$09,$D0;$06F5E5 |
    db $09,$60,$00,$80,$01,$04,$C0,$09;$06F5ED |
    db $20,$0A,$48,$00,$60,$00,$00,$20;$06F5F5 |
    db $0A,$00,$0C,$00,$00,$F0,$00,$03;$06F5FD |
    db $E8,$0B,$18,$0C,$78,$00,$10,$02;$06F605 |
    db $02,$90,$09,$E8,$0B,$E0,$01,$D0;$06F60D |
    db $02,$02,$68,$07,$A8,$09,$E0,$01;$06F615 |
    db $D0,$02,$01,$38,$07,$68,$07,$F0;$06F61D |
    db $00,$A0,$02,$02,$D8,$06,$50,$07;$06F625 |
    db $F0,$00,$20,$01,$03,$C0,$06,$F0;$06F62D |
    db $06,$F0,$00,$28,$02,$02,$E0,$04;$06F635 |
    db $F0,$06,$E0,$01,$B8,$02,$01,$E0;$06F63D |
    db $04,$F8,$04,$98,$01,$B8,$02,$00;$06F645 |
    db $B0,$04,$F8,$04,$68,$01,$E0,$01;$06F64D |
    db $01,$F8,$04,$10,$05,$38,$01,$E0;$06F655 |
    db $01,$02,$F8,$01,$F8,$04,$20,$01;$06F65D |
    db $98,$01,$03,$F8,$01,$28,$02,$20;$06F665 |
    db $01,$B0,$01,$00,$F8,$01,$30,$03;$06F66D |
    db $B0,$01,$10,$02,$03,$18,$03,$48;$06F675 |
    db $03,$B0,$01,$28,$02,$02,$78,$00;$06F67D |
    db $48,$03,$58,$02,$B8,$02,$01,$60;$06F685 |
    db $00,$90,$00,$68,$00,$B8,$02,$00;$06F68D |
    db $60,$00,$D0,$02,$30,$00,$D8,$00;$06F695 |
    db $00,$00,$00,$F0,$12,$00,$00,$C0;$06F69D |
    db $00,$FF,$00,$00,$00,$20,$0D;$06F6A5 |
    db $00,$00,$50,$01            ;$06F6AC |
    db $00,$20,$0D,$00,$0F,$F0,$00;$06F6B0 |
    db $50,$01                    ;$06F6B7 |
    db $02,$80,$0D,$00,$0F,$A8,$00,$F0;$06F6B9 |
    db $00,$00,$80,$0D,$00,$0F    ;$06F6C1 |
    db $78,$00,$A8,$00            ;$06F6C7 |
    db $00,$00,$0F,$50,$19        ;$06F6CB |
    db $00,$00,$50,$01            ;$06F6D0 |
    db $FF,$00                    ;$06F6D4 |
    db $30,$03,$A0,$05,$00,$00,$F0,$00;$06F6D6 |
    db $00,$A0,$05,$B8,$08,$18,$00,$78;$06F6DE |
    db $00,$03,$10,$08,$40,$08,$18,$00;$06F6E6 |
    db $68,$01,$00,$10,$08,$C0,$09,$F0;$06F6EE |
    db $00,$98,$01,$01,$90,$09,$D8,$09;$06F6F6 |
    db $30,$00,$80,$01,$00,$D8,$09,$60;$06F6FE |
    db $0C,$00,$00,$F0,$00,$03,$E8,$0B;$06F706 |
    db $18,$0C,$F0,$00,$10,$02,$02,$38;$06F70E |
    db $07,$E8,$0B,$C8,$01,$D0,$02,$01;$06F716 |
    db $38,$07,$80,$07,$C0,$00,$A0,$02;$06F71E |
    db $02,$A8,$06,$80,$07,$C0,$00,$20;$06F726 |
    db $01,$03,$A8,$06,$F0,$06,$D8,$00;$06F72E |
    db $B8,$02,$02,$A0,$05,$A8,$06,$98;$06F736 |
    db $01,$B8,$02,$02,$08,$04,$A0,$05;$06F73E |
    db $10,$02,$B8,$02,$01,$08,$04,$58;$06F746 |
    db $05,$68,$01,$10,$02,$02,$78,$03;$06F74E |
    db $00,$06,$20,$01,$68,$01,$02,$C8;$06F756 |
    db $01,$78,$03,$20,$01,$98,$01,$00;$06F75E |
    db $C8,$01,$60,$03,$98,$01,$10,$02;$06F766 |
    db $02,$78,$00,$48,$03,$10,$02,$B8;$06F76E |
    db $02,$01,$60,$00,$68,$01,$30,$00;$06F776 |
    db $10,$02,$00,$68,$01,$D0,$02,$30;$06F77E |
    db $00,$D8,$00,$FF            ;$06F786 |

CODE_FL_06F78A:
    STX.W $7792                   ;$06F78A |
    STY.W $7794                   ;$06F78D |
    STZ.W $779A                   ;$06F790 |
    LDX.W #$015F                  ;$06F793 |
    LDA.W Current_Level           ;$06F796 |
    BEQ CODE_JP_06F7A4            ;$06F799 |
    LDX.W #$0169                  ;$06F79B |
    DEC A                         ;$06F79E |
    BEQ CODE_JP_06F7A4            ;$06F79F |
    db $A2,$97,$01                ;$06F7A1 |

CODE_JP_06F7A4:
    LDA.L DATA8_06F53E,X          ;$06F7A4 |
    AND.W #$00FF                  ;$06F7A8 |
    CMP.W #$00FF                  ;$06F7AB |
    BNE CODE_06F7B3               ;$06F7AE |
    JMP.W CODE_JP_06F84E          ;$06F7B0 |

CODE_06F7B3:
    LDA.W $7792                   ;$06F7B3 |
    CMP.L DATA8_06F53F,X          ;$06F7B6 |
    BCC CODE_06F7DF               ;$06F7BA |
    CMP.L DATA8_06F541,X          ;$06F7BC |
    BEQ CODE_06F7C4               ;$06F7C0 |
    BCS CODE_06F7DF               ;$06F7C2 |

CODE_06F7C4:
    LDA.W $7794                   ;$06F7C4 |
    BPL CODE_06F7D1               ;$06F7C7 |
    db $BF,$43,$F5,$06,$F0,$43,$80,$0E;$06F7C9 |

CODE_06F7D1:
    CMP.L DATA8_06F543,X          ;$06F7D1 |
    BCC CODE_06F7DF               ;$06F7D5 |
    CMP.L DATA8_06F545,X          ;$06F7D7 |
    BCC CODE_06F812               ;$06F7DB |
    db $F0,$33                    ;$06F7DD |

CODE_06F7DF:
    LDA.L DATA8_06F53E,X          ;$06F7DF |
    AND.W #$00FF                  ;$06F7E3 |
    BEQ CODE_06F7F9               ;$06F7E6 |
    DEC A                         ;$06F7E8 |
    BEQ UNREACH_06F7EE            ;$06F7E9 |
    DEC A                         ;$06F7EB |
    BEQ CODE_06F7F9               ;$06F7EC |

UNREACH_06F7EE:
    db $BF,$45,$F5,$06,$38,$FF,$43,$F5;$06F7EE |
    db $06,$80,$09                ;$06F7F6 |

CODE_06F7F9:
    LDA.L DATA8_06F541,X          ;$06F7F9 |
    SEC                           ;$06F7FD |
    SBC.L DATA8_06F53F,X          ;$06F7FE |
    CLC                           ;$06F802 |
    ADC.W $779A                   ;$06F803 |
    STA.W $779A                   ;$06F806 |
    TXA                           ;$06F809 |
    CLC                           ;$06F80A |
    ADC.W #$0009                  ;$06F80B |
    TAX                           ;$06F80E |
    JMP.W CODE_JP_06F7A4          ;$06F80F |

CODE_06F812:
    LDA.L DATA8_06F53E,X          ;$06F812 |
    AND.W #$00FF                  ;$06F816 |
    BEQ CODE_06F82B               ;$06F819 |
    DEC A                         ;$06F81B |
    BEQ UNREACH_06F835            ;$06F81C |
    DEC A                         ;$06F81E |
    BEQ CODE_06F83F               ;$06F81F |
    db $AD,$94,$77,$38,$FF,$43,$F5,$06;$06F821 |
    db $80,$1C                    ;$06F829 |

CODE_06F82B:
    LDA.W $7792                   ;$06F82B |
    SEC                           ;$06F82E |
    SBC.L DATA8_06F53F,X          ;$06F82F |
    BRA CODE_06F847               ;$06F833 |

UNREACH_06F835:
    db $BF,$45,$F5,$06,$38,$ED,$94,$77;$06F835 |
    db $80,$08                    ;$06F83D |

CODE_06F83F:
    LDA.L DATA8_06F541,X          ;$06F83F |
    SEC                           ;$06F843 |
    SBC.W $7792                   ;$06F844 |

CODE_06F847:
    CLC                           ;$06F847 |
    ADC.W $779A                   ;$06F848 |
    STA.W $779A                   ;$06F84B |

CODE_JP_06F84E:
    LDA.W $779A                   ;$06F84E |
    RTL                           ;$06F851 |

CODE_FL_06F852:
    LDX.W Kirby_X_Pos             ;$06F852 |
    LDY.W Kirby_Y_Pos             ;$06F855 |

CODE_06F858:
    JSL.L CODE_FL_06F78A          ;$06F858 |
    LDX.W #$0050                  ;$06F85C |
    JSL.L CODE_FL_00A565          ;$06F85F |
    LDX.W #$FFFF                  ;$06F863 |
    TXY                           ;$06F866 |
    JSL.L CODE_FL_06F78A          ;$06F867 |
    JSL.L CODE_FL_06F87B          ;$06F86B |
    LDA.W $32E4                   ;$06F86F |
    RTL                           ;$06F872 |

CODE_FL_06F873:
    LDX.W $699C                   ;$06F873 |
    LDY.W $6A16                   ;$06F876 |
    BRA CODE_06F858               ;$06F879 |

CODE_FL_06F87B:
    BIT.W IdentifySNES            ;$06F87B |
    BMI CODE_06F88E               ;$06F87E |
    db $85,$49,$A9,$8C,$F8,$A2,$06,$00;$06F880 |
    db $5C,$64,$8C,$00,$A5,$49    ;$06F888 |

CODE_06F88E:
    STA.B $70                     ;$06F88E |
    LDA.W $32E4                   ;$06F890 |
    STA.B $64                     ;$06F893 |
    LDA.W $32E6                   ;$06F895 |
    STA.B $66                     ;$06F898 |
    STZ.B $6A                     ;$06F89A |
    STZ.B DSP_FLG                 ;$06F89C |
    LDY.W #$0020                  ;$06F89E |
    STY.B $72                     ;$06F8A1 |

CODE_06F8A3:
    ASL.B $64                     ;$06F8A3 |
    ROL.B $66                     ;$06F8A5 |
    ROL.B $6A                     ;$06F8A7 |
    ROL.B DSP_FLG                 ;$06F8A9 |
    SEC                           ;$06F8AB |
    LDA.B $6A                     ;$06F8AC |
    SBC.B $70                     ;$06F8AE |
    TAY                           ;$06F8B0 |
    LDA.B DSP_FLG                 ;$06F8B1 |
    SBC.W #$0000                  ;$06F8B3 |
    BCC CODE_06F8BE               ;$06F8B6 |
    STY.B $6A                     ;$06F8B8 |
    STA.B DSP_FLG                 ;$06F8BA |
    INC.B $64                     ;$06F8BC |

CODE_06F8BE:
    DEC.B $72                     ;$06F8BE |
    BNE CODE_06F8A3               ;$06F8C0 |
    LDA.B $64                     ;$06F8C2 |
    STA.W $32E4                   ;$06F8C4 |
    LDA.B $66                     ;$06F8C7 |
    STA.W $32E6                   ;$06F8C9 |
    RTL                           ;$06F8CC |

CODE_FN_06F8CD:
    LDA.W $77A6                   ;$06F8CD |
    CMP.W #$0005                  ;$06F8D0 |

CODE_06F8D3:
    BCS CODE_06F8D3               ;$06F8D3 |
    ASL A                         ;$06F8D5 |
    TAX                           ;$06F8D6 |
    JMP.W (DATA8_06F8DA,X)        ;$06F8D7 |

DATA8_06F8DA:
    db $E4,$F8                    ;$06F8DA |
    db $11,$F9                    ;$06F8DC |
    db $1A,$F9                    ;$06F8DE |
    db $23,$F9,$E4,$F8            ;$06F8E0 |
    LDA.W Kirby_X_Pos             ;$06F8E4 |
    SEC                           ;$06F8E7 |
    SBC.W $699C                   ;$06F8E8 |

CODE_06F8EB:
    BMI CODE_06F900               ;$06F8EB |
    LDX.W #$0000                  ;$06F8ED |
    CMP.W #$0180                  ;$06F8F0 |
    BCS CODE_06F8FC               ;$06F8F3 |
    INX                           ;$06F8F5 |
    CMP.W #$0010                  ;$06F8F6 |
    BCS CODE_06F8FC               ;$06F8F9 |
    INX                           ;$06F8FB |

CODE_06F8FC:
    STX.W $1843                   ;$06F8FC |
    RTS                           ;$06F8FF |

CODE_06F900:
    LDX.W #$0004                  ;$06F900 |
    CMP.W #$FE80                  ;$06F903 |
    BCC CODE_06F8FC               ;$06F906 |
    DEX                           ;$06F908 |
    CMP.W #$FFF0                  ;$06F909 |
    BCC CODE_06F8FC               ;$06F90C |
    DEX                           ;$06F90E |
    BRA CODE_06F8FC               ;$06F90F |
    db $AD,$16,$6A,$38,$ED,$02,$6A,$80;$06F911 |
    db $D1                        ;$06F919 |
    LDA.W $699C                   ;$06F91A |
    SEC                           ;$06F91D |
    SBC.W Kirby_X_Pos             ;$06F91E |
    BRA CODE_06F8EB               ;$06F921 |
    db $AD,$02,$6A,$38,$ED,$16,$6A,$80;$06F923 |
    db $BF                        ;$06F92B |
    db $18,$12                    ;$06F92C |
    db $10,$02,$62,$00,$08,$00,$0C,$00;$06F92E |
    db $00,$0C,$0C,$02,$61,$00,$0A,$00;$06F936 |
    db $00,$0B,$0B,$00,$00,$00,$06,$00;$06F93E |
    db $00,$1C,$00,$0E,$10,$40,$00,$00;$06F946 |
    db $00,$00,$00,$0C,$0C,$00,$00,$00;$06F94E |
    db $04,$00,$00                ;$06F956 |

CODE_JP_06F959:
    JSR.W CODE_FN_06FA88          ;$06F959 |
    LDA.W #$FA5E                  ;$06F95C |
    LDX.W #$0006                  ;$06F95F |
    JSL.L CODE_FL_00E1B7          ;$06F962 |
    LDA.W Kirby_X_Pos             ;$06F966 |
    STA.W $699C                   ;$06F969 |
    STA.W $184D                   ;$06F96C |
    STA.W $1859                   ;$06F96F |
    LDA.W Kirby_Y_Pos             ;$06F972 |
    STA.W $6A16                   ;$06F975 |
    STA.W $184F                   ;$06F978 |
    STA.W $185B                   ;$06F97B |
    JSL.L CODE_FL_00E465          ;$06F97E |
    LDA.W #$0060                  ;$06F982 |
    STA.W Obj_ZLayer,Y            ;$06F985 |
    LDA.W #$9AEA                  ;$06F988 |
    LDX.W #$00C5                  ;$06F98B |
    JSL.L CODE_FL_00E1CC          ;$06F98E |
    LDA.W #$AB78                  ;$06F992 |
    STA.W Obj_DrawCallback,Y      ;$06F995 |
    LDA.W $1853                   ;$06F998 |
    BNE CODE_JP_06F9A3            ;$06F99B |
    LDA.W #$AB90                  ;$06F99D |
    STA.W Obj_DrawCallback,Y      ;$06F9A0 |

CODE_JP_06F9A3:
    LDA.W #$F9AC                  ;$06F9A3 |
    STA.W Obj_VAR6,Y              ;$06F9A6 |
    JMP.W CODE_JP_06FA3E          ;$06F9A9 |
    LDA.W #$0006                  ;$06F9AC |
    STA.W Obj_Pose,Y              ;$06F9AF |
    JSL.L CODE_FL_00E091          ;$06F9B2 |
    LDA.W #$F9BF                  ;$06F9B6 |
    STA.W Obj_VAR6,Y              ;$06F9B9 |
    JMP.W CODE_JP_06FA3E          ;$06F9BC |
    LDA.W #$0006                  ;$06F9BF |
    STA.W Obj_Pose,Y              ;$06F9C2 |
    JSL.L CODE_FL_00E091          ;$06F9C5 |
    LDA.W #$F9D2                  ;$06F9C9 |
    STA.W Obj_VAR6,Y              ;$06F9CC |
    JMP.W CODE_JP_06FA3E          ;$06F9CF |
    LDA.W #$0008                  ;$06F9D2 |
    STA.W Obj_Pose,Y              ;$06F9D5 |
    JSL.L CODE_FL_00E091          ;$06F9D8 |
    LDA.W #$F9E5                  ;$06F9DC |
    STA.W Obj_VAR6,Y              ;$06F9DF |
    JMP.W CODE_JP_06FA3E          ;$06F9E2 |
    LDA.W #$0008                  ;$06F9E5 |
    STA.W Obj_Pose,Y              ;$06F9E8 |
    JSL.L CODE_FL_00E091          ;$06F9EB |
    LDA.W #$F9F8                  ;$06F9EF |
    STA.W Obj_VAR6,Y              ;$06F9F2 |
    JMP.W CODE_JP_06FA3E          ;$06F9F5 |
    LDA.W #$0007                  ;$06F9F8 |
    STA.W Obj_Pose,Y              ;$06F9FB |
    JSL.L CODE_FL_00E091          ;$06F9FE |
    LDA.W #$FA0B                  ;$06FA02 |
    STA.W Obj_VAR6,Y              ;$06FA05 |
    JMP.W CODE_JP_06FA3E          ;$06FA08 |
    LDA.W #$0007                  ;$06FA0B |
    STA.W Obj_Pose,Y              ;$06FA0E |
    JSL.L CODE_FL_00E091          ;$06FA11 |
    LDA.W #$FA1E                  ;$06FA15 |
    STA.W Obj_VAR6,Y              ;$06FA18 |
    JMP.W CODE_JP_06FA3E          ;$06FA1B |
    LDA.W #$0009                  ;$06FA1E |
    STA.W Obj_Pose,Y              ;$06FA21 |
    JSL.L CODE_FL_00E091          ;$06FA24 |
    LDA.W #$FA31                  ;$06FA28 |
    STA.W Obj_VAR6,Y              ;$06FA2B |
    JMP.W CODE_JP_06FA3E          ;$06FA2E |
    LDA.W #$0009                  ;$06FA31 |
    STA.W Obj_Pose,Y              ;$06FA34 |
    JSL.L CODE_FL_00E091          ;$06FA37 |
    JMP.W CODE_JP_06F9A3          ;$06FA3B |

CODE_JP_06FA3E:
    JSL.L CODE_FL_00E091          ;$06FA3E |
    LDA.W #$0019                  ;$06FA42 |
    STA.W Obj_Pose,Y              ;$06FA45 |
    JSL.L CODE_FL_00E091          ;$06FA48 |
    LDA.W #$0018                  ;$06FA4C |
    STA.W Obj_Pose,Y              ;$06FA4F |
    LDA.W Obj_VAR6,Y              ;$06FA52 |
    STA.B IdentifySNES            ;$06FA55 |
    JMP.W ($3700)                 ;$06FA57 |
    db $5C,$B2,$E6,$00            ;$06FA5A |
    LDA.W $1857                   ;$06FA5E |
    BMI CODE_06FA87               ;$06FA61 |
    INC.W $1857                   ;$06FA63 |
    JSR.W CODE_FN_06FAFD          ;$06FA66 |
    JSR.W CODE_FN_06FB41          ;$06FA69 |
    LDA.W $1857                   ;$06FA6C |
    LSR A                         ;$06FA6F |
    BCS CODE_06FA87               ;$06FA70 |
    LDA.W #$0001                  ;$06FA72 |
    LDX.W Current_Level           ;$06FA75 |
    BEQ CODE_06FA7F               ;$06FA78 |
    ASL A                         ;$06FA7A |
    DEX                           ;$06FA7B |
    BEQ CODE_06FA7F               ;$06FA7C |
    ASL A                         ;$06FA7E |

CODE_06FA7F:
    AND.W RoMK_Cutscenes_Done     ;$06FA7F |
    BEQ CODE_06FA87               ;$06FA82 |
    JSR.W CODE_FN_06FBBC          ;$06FA84 |

CODE_06FA87:
    RTL                           ;$06FA87 |

CODE_FN_06FA88:
    STZ.W $1857                   ;$06FA88 |
    SEP #$20                      ;$06FA8B |
    LDX.W #$0000                  ;$06FA8D |

CODE_06FA90:
    LDA.L $7F8800,X               ;$06FA90 |
    CMP.L DATA8_06FAEF,X          ;$06FA94 |
    BNE CODE_06FAA2               ;$06FA98 |
    INX                           ;$06FA9A |
    CPX.W #$0008                  ;$06FA9B |
    BCC CODE_06FA90               ;$06FA9E |
    BRA CODE_06FAC1               ;$06FAA0 |

CODE_06FAA2:
    LDX.W #$0007                  ;$06FAA2 |

CODE_06FAA5:
    LDA.L DATA8_06FAEF,X          ;$06FAA5 |
    STA.L $7F8800,X               ;$06FAA9 |
    DEX                           ;$06FAAD |
    BPL CODE_06FAA5               ;$06FAAE |
    REP #$20                      ;$06FAB0 |
    LDA.W #$FFFF                  ;$06FAB2 |
    STA.L $7F8808                 ;$06FAB5 |
    STA.L $7F880A                 ;$06FAB9 |
    STA.L $7F880C                 ;$06FABD |

CODE_06FAC1:
    REP #$20                      ;$06FAC1 |
    LDX.W #$000E                  ;$06FAC3 |
    STX.W $1851                   ;$06FAC6 |
    LDA.W Current_Level           ;$06FAC9 |
    ASL A                         ;$06FACC |
    TAX                           ;$06FACD |
    LDA.L $7F8808,X               ;$06FACE |
    CMP.W #$FFFF                  ;$06FAD2 |
    BEQ CODE_06FAEB               ;$06FAD5 |
    SEC                           ;$06FAD7 |
    SBC.W #$000E                  ;$06FAD8 |
    STA.B IdentifySNES            ;$06FADB |
    LDA.L DATA8_06FAF7,X          ;$06FADD |
    STA.W $1853                   ;$06FAE1 |
    CLC                           ;$06FAE4 |
    ADC.B IdentifySNES            ;$06FAE5 |
    STA.W $1855                   ;$06FAE7 |
    RTS                           ;$06FAEA |

CODE_06FAEB:
    STZ.W $1853                   ;$06FAEB |
    RTS                           ;$06FAEE |

DATA8_06FAEF:
    db $4B,$69,$72,$62,$79,$53,$44,$58;$06FAEF |

DATA8_06FAF7:
    db $5A,$1D,$A6,$3A            ;$06FAF7 |
    db $F2,$57                    ;$06FAFB |

CODE_FN_06FAFD:
    LDA.W $1857                   ;$06FAFD |
    LSR A                         ;$06FB00 |
    BCS CODE_06FB40               ;$06FB01 |
    LDA.W Kirby_X_Pos             ;$06FB03 |
    TAX                           ;$06FB06 |
    SEC                           ;$06FB07 |
    SBC.W $184D                   ;$06FB08 |
    STX.W $184D                   ;$06FB0B |
    AND.W #$00FF                  ;$06FB0E |
    STA.B IdentifySNES            ;$06FB11 |
    LDA.W Kirby_Y_Pos             ;$06FB13 |
    TAX                           ;$06FB16 |
    SEC                           ;$06FB17 |
    SBC.W $184F                   ;$06FB18 |
    STX.W $184F                   ;$06FB1B |
    AND.W #$00FF                  ;$06FB1E |
    STA.B DSP_P                   ;$06FB21 |
    LDX.W $1851                   ;$06FB23 |
    CPX.W #$1D5A                  ;$06FB26 |
    BCS CODE_06FB40               ;$06FB29 |
    SEP #$20                      ;$06FB2B |
    LDA.B IdentifySNES            ;$06FB2D |
    STA.L $7F8800,X               ;$06FB2F |
    INX                           ;$06FB33 |
    LDA.B DSP_P                   ;$06FB34 |
    STA.L $7F8800,X               ;$06FB36 |
    INX                           ;$06FB3A |
    STX.W $1851                   ;$06FB3B |
    REP #$20                      ;$06FB3E |

CODE_06FB40:
    RTS                           ;$06FB40 |

CODE_FN_06FB41:
    LDX.W $1853                   ;$06FB41 |
    BEQ CODE_06FBBB               ;$06FB44 |
    CPX.W $1855                   ;$06FB46 |
    BCS CODE_06FBBB               ;$06FB49 |
    LDA.W $1857                   ;$06FB4B |
    LSR A                         ;$06FB4E |
    BCC CODE_06FB84               ;$06FB4F |
    LDA.L $7F8800,X               ;$06FB51 |
    AND.W #$00FF                  ;$06FB55 |
    CLC                           ;$06FB58 |
    BIT.W #$0080                  ;$06FB59 |
    BEQ CODE_06FB62               ;$06FB5C |
    SEC                           ;$06FB5E |
    ORA.W #$FF00                  ;$06FB5F |

CODE_06FB62:
    ROR A                         ;$06FB62 |
    CLC                           ;$06FB63 |
    ADC.W $699C                   ;$06FB64 |
    STA.W $699C                   ;$06FB67 |
    LDA.L $7F8801,X               ;$06FB6A |
    AND.W #$00FF                  ;$06FB6E |
    CLC                           ;$06FB71 |
    BIT.W #$0080                  ;$06FB72 |
    BEQ CODE_06FB7B               ;$06FB75 |
    SEC                           ;$06FB77 |
    ORA.W #$FF00                  ;$06FB78 |

CODE_06FB7B:
    ROR A                         ;$06FB7B |
    CLC                           ;$06FB7C |
    ADC.W $6A16                   ;$06FB7D |
    STA.W $6A16                   ;$06FB80 |
    RTS                           ;$06FB83 |

CODE_06FB84:
    LDA.L $7F8800,X               ;$06FB84 |
    AND.W #$00FF                  ;$06FB88 |
    BIT.W #$0080                  ;$06FB8B |
    BEQ CODE_06FB93               ;$06FB8E |
    ORA.W #$FF00                  ;$06FB90 |

CODE_06FB93:
    CLC                           ;$06FB93 |
    ADC.W $1859                   ;$06FB94 |
    STA.W $1859                   ;$06FB97 |
    STA.W $699C                   ;$06FB9A |
    LDA.L $7F8801,X               ;$06FB9D |
    AND.W #$00FF                  ;$06FBA1 |
    BIT.W #$0080                  ;$06FBA4 |
    BEQ CODE_06FBAC               ;$06FBA7 |
    ORA.W #$FF00                  ;$06FBA9 |

CODE_06FBAC:
    CLC                           ;$06FBAC |
    ADC.W $185B                   ;$06FBAD |
    STA.W $185B                   ;$06FBB0 |
    STA.W $6A16                   ;$06FBB3 |
    INX                           ;$06FBB6 |
    INX                           ;$06FBB7 |
    STX.W $1853                   ;$06FBB8 |

CODE_06FBBB:
    RTS                           ;$06FBBB |

CODE_FN_06FBBC:
    LDA.W Current_Level           ;$06FBBC |
    ASL A                         ;$06FBBF |
    TAX                           ;$06FBC0 |
    LDA.L $7F8808,X               ;$06FBC1 |
    CMP.W $1851                   ;$06FBC5 |
    BCC CODE_06FBF8               ;$06FBC8 |
    LDA.W $1851                   ;$06FBCA |
    CMP.W #$1D5A                  ;$06FBCD |
    BCS CODE_06FBF8               ;$06FBD0 |
    LDA.W $7A2F                   ;$06FBD2 |
    AND.W #$00FF                  ;$06FBD5 |
    CMP.W #$0002                  ;$06FBD8 |
    BCS CODE_06FBF8               ;$06FBDB |
    LDA.W $1851                   ;$06FBDD |
    STA.L $7F8808,X               ;$06FBE0 |
    PHB                           ;$06FBE4 |
    LDA.L DATA8_06FAF7,X          ;$06FBE5 |
    CLC                           ;$06FBE9 |
    ADC.W #$8800                  ;$06FBEA |
    TAY                           ;$06FBED |
    LDX.W #$880E                  ;$06FBEE |
    LDA.W #$1D4B                  ;$06FBF1 |
    MVN $7F,$7F                   ;$06FBF4 |
    PLB                           ;$06FBF7 |

CODE_06FBF8:
    LDA.W #$FFFF                  ;$06FBF8 |
    STA.W $1857                   ;$06FBFB |
    RTS                           ;$06FBFE |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FBFF |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FC07 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FC0F |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FC17 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FC1F |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FC27 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FC2F |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FC37 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FC3F |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FC47 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FC4F |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FC57 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FC5F |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FC67 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FC6F |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FC77 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FC7F |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FC87 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FC8F |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FC97 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FC9F |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FCA7 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FCAF |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FCB7 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FCBF |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FCC7 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FCCF |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FCD7 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FCDF |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FCE7 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FCEF |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FCF7 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FCFF |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FD07 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FD0F |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FD17 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FD1F |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FD27 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FD2F |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FD37 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FD3F |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FD47 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FD4F |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FD57 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FD5F |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FD67 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FD6F |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FD77 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FD7F |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FD87 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FD8F |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FD97 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FD9F |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FDA7 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FDAF |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FDB7 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FDBF |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FDC7 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FDCF |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FDD7 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FDDF |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FDE7 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FDEF |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FDF7 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FDFF |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FE07 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FE0F |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FE17 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FE1F |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FE27 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FE2F |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FE37 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FE3F |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FE47 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FE4F |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FE57 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FE5F |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FE67 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FE6F |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FE77 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FE7F |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FE87 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FE8F |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FE97 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FE9F |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FEA7 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FEAF |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FEB7 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FEBF |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FEC7 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FECF |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FED7 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FEDF |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FEE7 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FEEF |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FEF7 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FEFF |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FF07 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FF0F |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FF17 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FF1F |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FF27 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FF2F |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FF37 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FF3F |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FF47 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FF4F |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FF57 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FF5F |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FF67 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FF6F |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FF77 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FF7F |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FF87 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FF8F |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FF97 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FF9F |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FFA7 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FFAF |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FFB7 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FFBF |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FFC7 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FFCF |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FFD7 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FFDF |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FFE7 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FFEF |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$06FFF7 |
    db $FF                        ;$06FFFF |
