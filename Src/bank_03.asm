
    ORG $038000

    JSL.L AS_ReadWord_L           ;$038000 |
    PHA                           ;$038004 |
    JSL.L AS_ReadWord_L           ;$038005 |
    STA.B WorkRAM_Start           ;$038009 |
    JSL.L AS_ReadWord_L           ;$03800B |
    PHA                           ;$03800F |
    JSL.L AS_ReadWord_L           ;$038010 |
    PLX                           ;$038014 |
    PLY                           ;$038015 |

CODE_FL_038016:
    STY.W ObjVar3_Temp            ;$038016 |
    STX.B $18                     ;$038019 |
    LDX.B $39                     ;$03801B |
    CLC                           ;$03801D |
    ADC.W Obj_YPositionMirror,X   ;$03801E |
    TAY                           ;$038021 |
    STZ.W ObjVar0_Temp            ;$038022 |
    STX.W ObjVar2_Temp            ;$038025 |
    CPX.W #$0006                  ;$038028 |
    BCC CODE_038031               ;$03802B |
    LDA.W Obj_VAR2,X              ;$03802D |
    TAX                           ;$038030 |

CODE_038031:
    LDA.W $36FA,X                 ;$038031 |
    PHP                           ;$038034 |
    STA.W ObjVar1_Temp            ;$038035 |
    LDA.B WorkRAM_Start           ;$038038 |
    STA.W ObjVar4_Temp            ;$03803A |
    LDA.L LOOSE_OP_038061,X       ;$03803D |
    STA.W ObjSlotMinimum          ;$038041 |
    LDA.L DATA8_038065,X          ;$038044 |
    STA.W ObjSlotMaximum          ;$038048 |
    LDX.B $39                     ;$03804B |
    LDA.B $18                     ;$03804D |
    PLP                           ;$03804F |
    BPL CODE_038056               ;$038050 |
    EOR.W #$FFFF                  ;$038052 |
    INC A                         ;$038055 |

CODE_038056:
    CLC                           ;$038056 |
    ADC.W Obj_XPositionMirror,X   ;$038057 |
    TAX                           ;$03805A |
    LDA.W #$0006                  ;$03805B |
    JSL.L CreateNewObject         ;$03805E |

DATA8_038062:
    db $6B,$06,$00                ;$038062 |

DATA8_038065:
    db $0E,$00,$0E,$00,$16,$00    ;$038065 |

CODE_03806B:
    LDX.W Obj_VAR3,Y              ;$03806B |
    JMP.W (PTR16_038071,X)        ;$03806E |

PTR16_038071:
    dw CODE_038087                ;$038071 |
    dw CODE_0381C3                ;$038073 |
    dw CODE_038231                ;$038075 |
    dw CODE_0382CD                ;$038077 |
    dw CODE_0383BA                ;$038079 |
    dw CODE_03850B                ;$03807B |
PTR16_03807D:
    dw CODE_0385E8                ;$03807D |
    dw DATA8_03AB78               ;$03807F |

DATA16_038081:
    dw $B5B9,$B569,$B591          ;$038081 |

CODE_038087:
    LDX.W Obj_VAR2,Y              ;$038087 |
    LDA.L DATA16_038081,X         ;$03808A |
    STA.W Obj_DrawCallback,Y      ;$03808E |
    LDX.W Obj_VAR4,Y              ;$038091 |
    JMP.W (DATA8_038097,X)        ;$038094 |

DATA8_038097:
    db $9B,$80,$34,$81            ;$038097 |
    LDX.W Obj_VAR2,Y              ;$03809B |
    LDA.L DATA8_038118,X          ;$03809E |
    STA.W Obj_YPosition,Y         ;$0380A2 |
    LDA.L LOOSE_OP_038114,X       ;$0380A5 |
    LDX.W Obj_VAR1,Y              ;$0380A9 |
    BPL CODE_0380B2               ;$0380AC |
    EOR.W #$FFFF                  ;$0380AE |
    INC A                         ;$0380B1 |

CODE_0380B2:
    STA.W Obj_XPosition,Y         ;$0380B2 |
    LDA.W #$B5D9                  ;$0380B5 |
    STA.W Obj_DrawCallback,Y      ;$0380B8 |
    LDA.W #$0080                  ;$0380BB |
    STA.W Obj_ZLayer,Y            ;$0380BE |
    LDA.W #$9ADA                  ;$0380C1 |
    LDX.W #$00C5                  ;$0380C4 |
    JSL.L SetObjSpriteMap          ;$0380C7 |
    LDA.W #$A87F                  ;$0380CB |
    STA.W Obj_TickLoopCallback,Y  ;$0380CE |
    LDA.W #$811E                  ;$0380D1 |
    LDX.W #$0003                  ;$0380D4 |
    JSL.L CODE_FL_00E1B7          ;$0380D7 |

CODE_JP_0380DB:
    LDA.W #$0200                  ;$0380DB |
    JSL.L CODE_FL_00E169          ;$0380DE |
    LDA.W #$0201                  ;$0380E2 |
    JSL.L CODE_FL_00E169          ;$0380E5 |
    LDA.W #$0202                  ;$0380E9 |
    JSL.L CODE_FL_00E169          ;$0380EC |
    LDA.W #$0203                  ;$0380F0 |
    JSL.L CODE_FL_00E169          ;$0380F3 |
    LDA.W #$0204                  ;$0380F7 |
    JSL.L CODE_FL_00E169          ;$0380FA |
    LDA.W #$0205                  ;$0380FE |
    JSL.L CODE_FL_00E169          ;$038101 |
    LDA.W #$0206                  ;$038105 |
    JSL.L CODE_FL_00E169          ;$038108 |
    LDA.W #$0207                  ;$03810C |
    JSL.L CODE_FL_00E169          ;$03810F |
    JMP.W CODE_JP_0380DB          ;$038113 |
    db $0B,$00                    ;$038116 |

DATA8_038118:
    db $04,$00,$01,$00,$F8,$FF    ;$038118 |
    LDX.W Obj_VAR2,Y              ;$03811E |
    LDA.W $7491,X                 ;$038121 |
    CMP.W #$0030                  ;$038124 |
    BEQ CODE_03812E               ;$038127 |
    CMP.W #$0028                  ;$038129 |
    BNE CODE_03812F               ;$03812C |

CODE_03812E:
    RTL                           ;$03812E |

CODE_03812F:
    TYX                           ;$03812F |
    JML.L DestroyObject_L         ;$038130 |
    LDA.W #$0080                  ;$038134 |
    STA.W Obj_ZLayer,Y            ;$038137 |
    LDA.W #$5C74                  ;$03813A |
    LDX.W #$00C5                  ;$03813D |
    JSL.L SetObjSpriteMap          ;$038140 |
    LDA.W #$818F                  ;$038144 |
    LDX.W #$0003                  ;$038147 |
    JSL.L CODE_FL_00E1B7          ;$03814A |
    LDA.W #EndScript                  ;$03814E |
    STA.W Obj_TickLoopCallback,Y  ;$038151 |

CODE_JP_038154:
    LDA.W #$010A                  ;$038154 |
    JSL.L CODE_FL_00E169          ;$038157 |
    LDA.W #$010C                  ;$03815B |
    JSL.L CODE_FL_00E169          ;$03815E |
    LDA.W #$010E                  ;$038162 |
    JSL.L CODE_FL_00E169          ;$038165 |
    LDA.W #$0110                  ;$038169 |
    JSL.L CODE_FL_00E169          ;$03816C |
    LDA.W #$0112                  ;$038170 |
    JSL.L CODE_FL_00E169          ;$038173 |
    LDA.W #$0114                  ;$038177 |
    JSL.L CODE_FL_00E169          ;$03817A |
    LDA.W #$0116                  ;$03817E |
    JSL.L CODE_FL_00E169          ;$038181 |
    LDA.W #$0118                  ;$038185 |
    JSL.L CODE_FL_00E169          ;$038188 |
    JMP.W CODE_JP_038154          ;$03818C |
    LDX.W Obj_VAR2,Y              ;$03818F |
    LDA.W Obj_VAR2,X              ;$038192 |
    BNE CODE_0381B6               ;$038195 |
    LDA.W $7491,X                 ;$038197 |
    CMP.W #$0030                  ;$03819A |
    BEQ CODE_0381A4               ;$03819D |
    CMP.W #$0028                  ;$03819F |
    BNE CODE_0381B6               ;$0381A2 |

CODE_0381A4:
    LDX.W Obj_VAR2,Y              ;$0381A4 |
    LDA.L DATA8_0381BD,X          ;$0381A7 |
    PHA                           ;$0381AB |
    LDA.L LOOSE_OP_0381B9,X       ;$0381AC |
    PLX                           ;$0381B0 |
    JSL.L CODE_FL_03862E          ;$0381B1 |
    RTL                           ;$0381B5 |

CODE_0381B6:
    TYX                           ;$0381B6 |
    JML.L DestroyObject_L         ;$0381B7 |
    db $30,$00                    ;$0381BB |

DATA8_0381BD:
    db $20,$00,$00,$00,$04,$00    ;$0381BD |

CODE_0381C3:
    LDA.W #$5D6C                  ;$0381C3 |
    LDX.W #$00C5                  ;$0381C6 |
    JSL.L SetObjSpriteMap          ;$0381C9 |
    LDA.W #$007F                  ;$0381CD |
    STA.W Obj_ZLayer,Y            ;$0381D0 |
    LDA.W #$B569                  ;$0381D3 |
    STA.W Obj_DrawCallback,Y      ;$0381D6 |
    LDA.W #$821B                  ;$0381D9 |
    LDX.W #$0003                  ;$0381DC |
    JSL.L CODE_FL_00E1B7          ;$0381DF |
    LDA.W #$0002                  ;$0381E3 |
    STA.W Obj_Pose,Y              ;$0381E6 |
    LDA.W #$0400                  ;$0381E9 |
    JSL.L CODE_FL_00E4F2          ;$0381EC |
    LDA.W #$FFC0                  ;$0381F0 |
    LDX.W #$0010                  ;$0381F3 |
    JSL.L CODE_FL_00E5D6          ;$0381F6 |
    LDA.W #$000A                  ;$0381FA |
    JSL.L CODE_FL_00E473          ;$0381FD |
    LDA.W #$0000                  ;$038201 |
    STA.W Obj_Pose,Y              ;$038204 |

CODE_038207:
    JSL.L CODE_FL_00E091          ;$038207 |
    BRA CODE_038207               ;$03820B |
    LDA.W #$0000                  ;$03820D |
    LDX.W #$0069                  ;$038210 |
    JSL.L CODE_FL_00E7C5          ;$038213 |
    JML.L DestroyUsedObject       ;$038217 |
    LDX.W Obj_VAR2,Y              ;$03821B |
    LDA.W $7491,X                 ;$03821E |
    CMP.W #$0030                  ;$038221 |
    BEQ CODE_038230               ;$038224 |
    LDA.W #$820D                  ;$038226 |
    STA.W Obj_ScriptAddress,Y     ;$038229 |
    TYX                           ;$03822C |
    STZ.W Obj_ScriptTimer,X       ;$03822D |

CODE_038230:
    RTL                           ;$038230 |

CODE_038231:
    LDX.W Obj_VAR4,Y              ;$038231 |
    JMP.W (DATA8_038237,X)        ;$038234 |

DATA8_038237:
    db $3B,$82,$8C,$82            ;$038237 |
    LDA.W #$827B                  ;$03823B |
    LDX.W #$0003                  ;$03823E |
    JSL.L CODE_FL_00E1B7          ;$038241 |
    LDA.W #$DB64                  ;$038245 |
    LDX.W #$00C5                  ;$038248 |
    JSL.L SetObjSpriteMap          ;$03824B |
    LDA.W #$A788                  ;$03824F |
    STA.W Obj_TickLoopCallback,Y  ;$038252 |
    LDA.W #$B099                  ;$038255 |
    STA.W Obj_DrawCallback,Y      ;$038258 |
    LDA.W #$0002                  ;$03825B |
    STA.W Obj_Pose,Y              ;$03825E |
    LDA.W #$02C0                  ;$038261 |
    LDX.W #$0008                  ;$038264 |
    JSL.L CODE_FL_00E557          ;$038267 |
    LDA.W #$0000                  ;$03826B |
    LDX.W #$0010                  ;$03826E |
    JSL.L CODE_FL_00E557          ;$038271 |

CODE_038275:
    JSL.L CODE_FL_00E091          ;$038275 |
    BRA CODE_038275               ;$038279 |
    LDX.W Obj_VAR2,Y              ;$03827B |
    LDA.W $7491,X                 ;$03827E |
    CMP.W #$0030                  ;$038281 |
    BNE CODE_038287               ;$038284 |
    RTL                           ;$038286 |

CODE_038287:
    TYX                           ;$038287 |
    JML.L DestroyObject_L         ;$038288 |
    LDA.W #$DB64                  ;$03828C |
    LDX.W #$00C5                  ;$03828F |
    JSL.L SetObjSpriteMap          ;$038292 |
    LDA.W #$B099                  ;$038296 |
    STA.W Obj_DrawCallback,Y      ;$038299 |
    LDA.W #$A72A                  ;$03829C |
    STA.W Obj_TickLoopCallback,Y  ;$03829F |
    LDX.W Obj_VAR2,Y              ;$0382A2 |
    LDA.W Obj_VAR1,X              ;$0382A5 |
    PHP                           ;$0382A8 |
    LDA.W #$0018                  ;$0382A9 |
    PLP                           ;$0382AC |
    BPL CODE_0382B3               ;$0382AD |
    EOR.W #$FFFF                  ;$0382AF |
    INC A                         ;$0382B2 |

CODE_0382B3:
    STA.W Obj_XPosition,Y         ;$0382B3 |
    LDA.W #$FFF0                  ;$0382B6 |
    STA.W Obj_YPosition,Y         ;$0382B9 |
    LDA.W #$0020                  ;$0382BC |
    STA.W Obj_YAcceleration,Y     ;$0382BF |
    LDA.W #$0600                  ;$0382C2 |
    JSL.L CODE_FL_00E169          ;$0382C5 |
    JML.L DestroyUsedObject       ;$0382C9 |

CODE_0382CD:
    LDX.W Obj_VAR4,Y              ;$0382CD |
    JMP.W (DATA8_0382D3,X)        ;$0382D0 |

DATA8_0382D3:
    db $D7,$82,$2F,$83            ;$0382D3 |
    LDA.W #$5CD8                  ;$0382D7 |
    LDX.W #$00C5                  ;$0382DA |
    JSL.L SetObjSpriteMap          ;$0382DD |
    LDA.W #$006F                  ;$0382E1 |
    STA.W Obj_ZLayer,Y            ;$0382E4 |
    LDX.W Obj_VAR2,Y              ;$0382E7 |
    LDA.L PTR16_03807D,X          ;$0382EA |
    STA.W Obj_DrawCallback,Y      ;$0382EE |
    LDA.W #$8319                  ;$0382F1 |
    LDX.W #$0003                  ;$0382F4 |
    JSL.L CODE_FL_00E1B7          ;$0382F7 |
    LDY.W #$0006                  ;$0382FB |
    LDA.W #$0002                  ;$0382FE |
    STA.B WorkRAM_Start           ;$038301 |
    LDX.W #$0000                  ;$038303 |
    LDA.W #$0006                  ;$038306 |
    JSL.L CODE_FL_038016          ;$038309 |
    LDA.W #$0001                  ;$03830D |
    STA.W Obj_Pose,Y              ;$038310 |

CODE_038313:
    JSL.L CODE_FL_00E091          ;$038313 |
    BRA CODE_038313               ;$038317 |
    LDX.W Obj_VAR2,Y              ;$038319 |
    LDA.W $7491,X                 ;$03831C |
    CMP.W #$0030                  ;$03831F |
    BEQ CODE_038329               ;$038322 |
    CMP.W #$0028                  ;$038324 |
    BNE CODE_03832A               ;$038327 |

CODE_038329:
    RTL                           ;$038329 |

CODE_03832A:
    TYX                           ;$03832A |
    JML.L DestroyObject_L         ;$03832B |
    LDA.W #$5CD8                  ;$03832F |
    LDX.W #$00C5                  ;$038332 |
    JSL.L SetObjSpriteMap          ;$038335 |
    LDA.W #$006F                  ;$038339 |
    STA.W Obj_ZLayer,Y            ;$03833C |
    LDX.W Obj_VAR2,Y              ;$03833F |
    LDA.W Obj_VAR2,X              ;$038342 |
    TAX                           ;$038345 |
    LDA.L PTR16_03807D,X          ;$038346 |
    STA.W Obj_DrawCallback,Y      ;$03834A |
    LDA.W #$83A0                  ;$03834D |
    LDX.W #$0003                  ;$038350 |
    JSL.L CODE_FL_00E1B7          ;$038353 |
    LDA.W Obj_YPosition,Y         ;$038357 |
    SEC                           ;$03835A |
    SBC.W #$0002                  ;$03835B |
    STA.W Obj_YPosition,Y         ;$03835E |

CODE_038361:
    LDX.W Obj_VAR2,Y              ;$038361 |
    LDA.W Obj_YPositionMirror,X   ;$038364 |
    STA.B WorkRAM_Start           ;$038367 |
    LDA.W Obj_VAR2,X              ;$038369 |
    TAX                           ;$03836C |
    LDA.W Obj_YPositionMirror,X   ;$03836D |
    SEC                           ;$038370 |
    SBC.B WorkRAM_Start           ;$038371 |
    BPL CODE_038379               ;$038373 |
    EOR.W #$FFFF                  ;$038375 |
    INC A                         ;$038378 |

CODE_038379:
    LSR A                         ;$038379 |
    LSR A                         ;$03837A |
    LSR A                         ;$03837B |
    LSR A                         ;$03837C |
    CMP.W #$0006                  ;$03837D |
    BCC CODE_038385               ;$038380 |
    LDA.W #$0005                  ;$038382 |

CODE_038385:
    ASL A                         ;$038385 |
    TAX                           ;$038386 |
    LDA.L DATA8_038394,X          ;$038387 |
    STA.W Obj_Pose,Y              ;$03838B |
    JSL.L CODE_FL_00E091          ;$03838E |
    BRA CODE_038361               ;$038392 |

DATA8_038394:
    db $02,$00,$03,$00,$04,$00,$05,$00;$038394 |
    db $06,$00,$07,$00            ;$03839C |
    LDX.W Obj_VAR2,Y              ;$0383A0 |
    LDA.W Obj_VAR2,X              ;$0383A3 |
    TAX                           ;$0383A6 |
    LDA.W $7491,X                 ;$0383A7 |
    CMP.W #$0030                  ;$0383AA |
    BEQ CODE_0383B4               ;$0383AD |
    CMP.W #$0028                  ;$0383AF |
    BNE CODE_0383B5               ;$0383B2 |

CODE_0383B4:
    RTL                           ;$0383B4 |

CODE_0383B5:
    TYX                           ;$0383B5 |
    JML.L DestroyObject_L         ;$0383B6 |

CODE_0383BA:
    LDX.W Obj_VAR4,Y              ;$0383BA |
    JMP.W (DATA8_0383C0,X)        ;$0383BD |

DATA8_0383C0:
    db $C6,$83,$5F,$84,$98,$84    ;$0383C0 |
    LDA.W #$5D78                  ;$0383C6 |
    LDX.W #$00C5                  ;$0383C9 |
    JSL.L SetObjSpriteMap          ;$0383CC |
    LDX.W Obj_VAR2,Y              ;$0383D0 |
    LDA.L DATA16_038081,X         ;$0383D3 |
    STA.W Obj_DrawCallback,Y      ;$0383D7 |
    LDA.W #$841F                  ;$0383DA |
    LDX.W #$0003                  ;$0383DD |
    JSL.L CODE_FL_00E1B7          ;$0383E0 |

CODE_JP_0383E4:
    LDA.W #$0106                  ;$0383E4 |
    JSL.L CODE_FL_00E169          ;$0383E7 |
    LDA.W #$01FF                  ;$0383EB |
    JSL.L CODE_FL_00E169          ;$0383EE |
    LDA.W #$0104                  ;$0383F2 |
    JSL.L CODE_FL_00E169          ;$0383F5 |
    LDA.W #$01FF                  ;$0383F9 |
    JSL.L CODE_FL_00E169          ;$0383FC |
    LDA.W #$0102                  ;$038400 |
    JSL.L CODE_FL_00E169          ;$038403 |
    LDA.W #$01FF                  ;$038407 |
    JSL.L CODE_FL_00E169          ;$03840A |
    LDA.W #$0100                  ;$03840E |
    JSL.L CODE_FL_00E169          ;$038411 |
    LDA.W #$01FF                  ;$038415 |
    JSL.L CODE_FL_00E169          ;$038418 |
    JMP.W CODE_JP_0383E4          ;$03841C |
    LDX.W Obj_VAR2,Y              ;$03841F |
    LDA.W $36FA,X                 ;$038422 |
    STA.W Obj_VAR1,Y              ;$038425 |
    LDA.W $7491,X                 ;$038428 |
    CMP.W #$002E                  ;$03842B |
    BNE CODE_038452               ;$03842E |
    LDA.W $36EA,X                 ;$038430 |
    BNE CODE_038440               ;$038433 |
    LDA.W $36BE,X                 ;$038435 |
    LDX.W #$0002                  ;$038438 |
    CMP.W #$0029                  ;$03843B |
    BCS CODE_038443               ;$03843E |

CODE_038440:
    LDX.W #$0000                  ;$038440 |

CODE_038443:
    LDA.L DATA8_03845B,X          ;$038443 |
    PHA                           ;$038447 |
    LDA.L DATA8_038457,X          ;$038448 |
    PLX                           ;$03844C |
    JSL.L CODE_FL_03862E          ;$03844D |
    RTL                           ;$038451 |

CODE_038452:
    TYX                           ;$038452 |
    JML.L DestroyObject_L         ;$038453 |

DATA8_038457:
    db $EC,$FF,$EE,$FF            ;$038457 |

DATA8_03845B:
    db $FD,$FF,$00,$00            ;$03845B |
    LDA.W #$00C0                  ;$03845F |
    STA.W Obj_ZLayer,Y            ;$038462 |
    LDA.W #$9AEA                  ;$038465 |
    LDX.W #$00C5                  ;$038468 |
    JSL.L SetObjSpriteMap          ;$03846B |
    LDX.W Obj_VAR2,Y              ;$03846F |
    LDA.L PTR16_03807D,X          ;$038472 |
    STA.W Obj_DrawCallback,Y      ;$038476 |
    LDA.W #CODE_FL_00A6F1                  ;$038479 |
    STA.W Obj_TickLoopCallback,Y  ;$03847C |
    LDA.W #$020D                  ;$03847F |
    JSL.L CODE_FL_00E169          ;$038482 |
    LDA.W #$0219                  ;$038486 |
    JSL.L CODE_FL_00E169          ;$038489 |
    LDA.W #$011A                  ;$03848D |
    JSL.L CODE_FL_00E169          ;$038490 |
    JML.L DestroyUsedObject       ;$038494 |
    LDA.W #$00C0                  ;$038498 |
    STA.W Obj_ZLayer,Y            ;$03849B |
    LDX.W Obj_VAR2,Y              ;$03849E |
    LDA.L PTR16_03807D,X          ;$0384A1 |
    STA.W Obj_DrawCallback,Y      ;$0384A5 |
    LDA.W #$9AEA                  ;$0384A8 |
    LDX.W #$00C5                  ;$0384AB |
    JSL.L SetObjSpriteMap          ;$0384AE |
    LDX.W Obj_VAR2,Y              ;$0384B2 |
    LDA.W Obj_YPosition,Y         ;$0384B5 |
    CLC                           ;$0384B8 |
    ADC.W $76AF,X                 ;$0384B9 |
    STA.W Obj_YPosition,Y         ;$0384BC |
    LDA.W #$F800                  ;$0384BF |
    STA.W Obj_YSpeed,Y            ;$0384C2 |
    LDA.W #$0119                  ;$0384C5 |
    JSL.L CODE_FL_00E169          ;$0384C8 |
    LDA.W #$011A                  ;$0384CC |
    JSL.L CODE_FL_00E169          ;$0384CF |
    LDA.W #$5D78                  ;$0384D3 |
    LDX.W #$00C5                  ;$0384D6 |
    JSL.L SetObjSpriteMap          ;$0384D9 |
    LDA.W #$010A                  ;$0384DD |
    JSL.L CODE_FL_00E169          ;$0384E0 |
    LDA.W #$010C                  ;$0384E4 |
    JSL.L CODE_FL_00E169          ;$0384E7 |
    LDA.W #$010E                  ;$0384EB |
    JSL.L CODE_FL_00E169          ;$0384EE |
    LDA.W #$0110                  ;$0384F2 |
    JSL.L CODE_FL_00E169          ;$0384F5 |
    LDA.W #$0112                  ;$0384F9 |
    JSL.L CODE_FL_00E169          ;$0384FC |
    LDA.W #$0114                  ;$038500 |
    JSL.L CODE_FL_00E169          ;$038503 |
    JML.L DestroyUsedObject       ;$038507 |

CODE_03850B:
    LDX.W Obj_VAR4,Y              ;$03850B |
    JMP.W (DATA8_038511,X)        ;$03850E |

DATA8_038511:
    db $13,$85                    ;$038511 |
    JSL.L CODE_FL_05E5D2          ;$038513 |
    LDA.W $36FA,X                 ;$038517 |
    STA.W Obj_VAR1,Y              ;$03851A |
    LDA.L DATA16_038081,X         ;$03851D |
    STA.W Obj_DrawCallback,Y      ;$038521 |
    LDA.W #$00C0                  ;$038524 |
    STA.W Obj_ZLayer,Y            ;$038527 |
    LDA.W #$5D3C                  ;$03852A |
    LDX.W #$00C5                  ;$03852D |
    JSL.L SetObjSpriteMap          ;$038530 |
    LDA.W #CODE_FL_00A6F1                  ;$038534 |
    STA.W Obj_TickLoopCallback,Y  ;$038537 |
    LDA.W #$0000                  ;$03853A |
    LDX.W #$0100                  ;$03853D |
    JSL.L CODE_FL_00E539          ;$038540 |
    LDA.W #$020A                  ;$038544 |
    JSL.L CODE_FL_00E169          ;$038547 |
    LDA.W #$0180                  ;$03854B |
    LDX.W #$0100                  ;$03854E |
    JSL.L CODE_FL_00E539          ;$038551 |
    LDA.W #$0200                  ;$038555 |
    JSL.L CODE_FL_00E169          ;$038558 |
    LDA.W #$0100                  ;$03855C |
    LDX.W #$0100                  ;$03855F |
    JSL.L CODE_FL_00E539          ;$038562 |
    LDA.W #$0204                  ;$038566 |
    JSL.L CODE_FL_00E169          ;$038569 |
    LDA.W #$0080                  ;$03856D |
    LDX.W #$0080                  ;$038570 |
    JSL.L CODE_FL_00E539          ;$038573 |
    LDA.W #$0206                  ;$038577 |
    JSL.L CODE_FL_00E169          ;$03857A |
    LDA.W #$0040                  ;$03857E |
    LDX.W #$0040                  ;$038581 |
    JSL.L CODE_FL_00E539          ;$038584 |
    LDA.W #$0202                  ;$038588 |
    JSL.L CODE_FL_00E169          ;$03858B |
    LDA.W #$0000                  ;$03858F |
    LDX.W #$0100                  ;$038592 |
    JSL.L CODE_FL_00E539          ;$038595 |
    LDA.W #$020D                  ;$038599 |
    JSL.L CODE_FL_00E169          ;$03859C |
    LDA.W #$FE80                  ;$0385A0 |
    LDX.W #$0100                  ;$0385A3 |
    JSL.L CODE_FL_00E539          ;$0385A6 |
    LDA.W #$0202                  ;$0385AA |
    JSL.L CODE_FL_00E169          ;$0385AD |
    LDA.W #$FF00                  ;$0385B1 |
    LDX.W #$0100                  ;$0385B4 |
    JSL.L CODE_FL_00E539          ;$0385B7 |
    LDA.W #$0206                  ;$0385BB |
    JSL.L CODE_FL_00E169          ;$0385BE |
    LDA.W #$FF80                  ;$0385C2 |
    LDX.W #$0080                  ;$0385C5 |
    JSL.L CODE_FL_00E539          ;$0385C8 |
    LDA.W #$0204                  ;$0385CC |
    JSL.L CODE_FL_00E169          ;$0385CF |
    LDA.W #$FFC0                  ;$0385D3 |
    LDX.W #$0040                  ;$0385D6 |
    JSL.L CODE_FL_00E539          ;$0385D9 |
    LDA.W #$0200                  ;$0385DD |
    JSL.L CODE_FL_00E169          ;$0385E0 |
    JML.L DestroyUsedObject       ;$0385E4 |

CODE_0385E8:
    LDX.W Obj_VAR4,Y              ;$0385E8 |
    JMP.W (DATA8_0385EE,X)        ;$0385EB |

DATA8_0385EE:
    db $F0,$85                    ;$0385EE |
    LDA.W Obj_ZLayer,X            ;$0385F0 |
    INC A                         ;$0385F3 |
    STA.W Obj_ZLayer,Y            ;$0385F4 |
    LDA.W #$AB78                  ;$0385F7 |
    STA.W Obj_DrawCallback,Y      ;$0385FA |
    LDA.W #$5E7C                  ;$0385FD |
    LDX.W #$00C5                  ;$038600 |
    JSL.L SetObjSpriteMap          ;$038603 |
    LDA.W #$0200                  ;$038607 |
    JSL.L CODE_FL_00E169          ;$03860A |
    LDA.W #$01FF                  ;$03860E |
    JSL.L CODE_FL_00E169          ;$038611 |
    LDA.W #$0201                  ;$038615 |
    JSL.L CODE_FL_00E169          ;$038618 |
    LDA.W #$01FF                  ;$03861C |
    JSL.L CODE_FL_00E169          ;$03861F |
    LDA.W #$0100                  ;$038623 |
    JSL.L CODE_FL_00E169          ;$038626 |
    JML.L DestroyUsedObject       ;$03862A |

CODE_FL_03862E:
    STX.B WorkRAM_Start           ;$03862E |
    LDY.B $39                     ;$038630 |
    LDX.W Obj_VAR2,Y              ;$038632 |
    LDY.W $36FA,X                 ;$038635 |
    BPL CODE_03863E               ;$038638 |
    EOR.W #$FFFF                  ;$03863A |
    INC A                         ;$03863D |

CODE_03863E:
    LDY.B $39                     ;$03863E |
    CLC                           ;$038640 |
    ADC.W Obj_XPositionMirror,X   ;$038641 |
    CLC                           ;$038644 |
    ADC.W $76A7,X                 ;$038645 |
    STA.W Obj_XPosition,Y         ;$038648 |
    STA.W Obj_XPositionMirror,Y   ;$03864B |
    LDA.W Obj_YPositionMirror,X   ;$03864E |
    CLC                           ;$038651 |
    ADC.B WorkRAM_Start           ;$038652 |
    CLC                           ;$038654 |
    ADC.W $76AF,X                 ;$038655 |
    STA.W Obj_YPosition,Y         ;$038658 |
    STA.W Obj_YPositionMirror,Y   ;$03865B |
    RTL                           ;$03865E |
    db $03,$6E,$86,$03,$01        ;$03865F |

DATA8_038664:
    db $72,$00,$6A,$01,$D8,$00,$A2,$00;$038664 |
    db $6A,$01                    ;$03866C |

CODE_JL_03866E:
    STZ.W $331A                   ;$03866E |
    LDA.W Shooting_State          ;$038671 |
    BEQ CODE_038679               ;$038674 |
    JMP.W CODE_JP_03873F          ;$038676 |

CODE_038679:
    LDX.W #$0040                  ;$038679 |
    LDA.W #$007A                  ;$03867C |
    JSL.L HideAllObjectsExceptA   ;$03867F |
    JSL.L CODE_FL_03880F          ;$038683 |
    LDA.B $39                     ;$038687 |
    EOR.W #$0006                  ;$038689 |
    TAX                           ;$03868C |
    LDA.W Obj_Pose,X              ;$03868D |
    BMI CODE_038698               ;$038690 |
    LDA.W #$0022                  ;$038692 |
    STA.W Obj_Pose,X              ;$038695 |

CODE_038698:
    TXY                           ;$038698 |
    LDA.W AbilityTable,Y          ;$038699 |
    ASL A                         ;$03869C |
    TAX                           ;$03869D |
    LDA.L UNREACH_C46422,X        ;$03869E |
    TAX                           ;$0386A2 |
    JSL.L CODE_FL_03D8EC          ;$0386A3 |
    LDA.W #$0072                  ;$0386A7 |
    STA.W Obj_Pose,Y              ;$0386AA |
    LDA.W $745D,Y                 ;$0386AD |
    CMP.W #$0002                  ;$0386B0 |
    BNE CODE_0386BD               ;$0386B3 |
    LDA.W #$0054                  ;$0386B5 |
    STA.W Obj_Pose,Y              ;$0386B8 |
    BRA CODE_0386C7               ;$0386BB |

CODE_0386BD:
    LDX.W $748D,Y                 ;$0386BD |
    LDA.L DATA8_038664,X          ;$0386C0 |
    STA.W Obj_Pose,Y              ;$0386C4 |

CODE_0386C7:
    INC.W RoMK_TimerEnable        ;$0386C7 |
    JSL.L CODE_FL_03ACDE          ;$0386CA |
    JSL.L CODE_FL_03AD32          ;$0386CE |
    JSL.L CODE_FL_03AD1A          ;$0386D2 |
    LDX.W #$0038                  ;$0386D6 |
    JSL.L CODE_FL_038DBA          ;$0386D9 |
    LDA.W #$0D9B                  ;$0386DD |
    LDX.W #$00C4                  ;$0386E0 |
    JSL.L SetScriptPointer        ;$0386E3 |
    LDA.W #$0003                  ;$0386E7 |
    STA.W Obj_TickCallbackBank,Y  ;$0386EA |
    LDA.W #$86F3                  ;$0386ED |
    STA.W Obj_TickCallbackAddr,Y  ;$0386F0 |
    JSL.L AS_BeginAltInterpreter  ;$0386F3 |
    TYX                           ;$0386F7 |
    DEC.W Obj_VAR2,X              ;$0386F8 |
    BEQ CODE_JP_038705            ;$0386FB |
    JSL.L CODE_FL_00A6F7          ;$0386FD |
    JML.L CODE_FL_028E10          ;$038701 |

CODE_JP_038705:
    LDA.W #$87BC                  ;$038705 |
    LDY.W #$0003                  ;$038708 |
    LDX.B $39                     ;$03870B |
    JSL.L CODE_FL_008F64          ;$03870D |
    INC.W $75F1                   ;$038711 |
    BPL CODE_038719               ;$038714 |
    DEC.W $75F1                   ;$038716 |

CODE_038719:
    LDA.B $39                     ;$038719 |
    EOR.W #$0006                  ;$03871B |
    TAX                           ;$03871E |
    LDA.W $7AC1                   ;$03871F |
    BEQ CODE_03872B               ;$038722 |
    LDA.W Current_Lives,X         ;$038724 |
    BEQ CODE_03872B               ;$038727 |
    BPL CODE_038734               ;$038729 |

CODE_03872B:
    LDA.W #$FFFF                  ;$03872B |
    STA.W AbilityTable,X          ;$03872E |
    STA.W $7491,X                 ;$038731 |

CODE_038734:
    RTL                           ;$038734 |
    LDA.W #$000F                  ;$038735 |
    ORA.W #$0100                  ;$038738 |
    JML.L CODE_FL_CF7BEA          ;$03873B |

CODE_JP_03873F:
    LDX.W #$0038                  ;$03873F |
    JSL.L CODE_FL_038DBA          ;$038742 |
    LDA.W #$0E42                  ;$038746 |
    LDX.W #$00C4                  ;$038749 |
    JSL.L SetScriptPointer        ;$03874C |
    LDA.W #$0003                  ;$038750 |
    STA.W Obj_TickCallbackBank,Y  ;$038753 |
    LDA.W #$875C                  ;$038756 |
    STA.W Obj_TickCallbackAddr,Y  ;$038759 |
    JSL.L AS_BeginAltInterpreter  ;$03875C |
    BCS CODE_038766               ;$038760 |
    JML.L CODE_FL_028E10          ;$038762 |

CODE_038766:
    JMP.W CODE_JP_038705          ;$038766 |
    LDA.W Obj_VAR0,Y              ;$038769 |
    DEC A                         ;$03876C |
    PHP                           ;$03876D |
    STA.W Obj_VAR0,Y              ;$03876E |
    LDA.W #$0020                  ;$038771 |
    JSL.L CallRNG_ModA            ;$038774 |
    SEC                           ;$038778 |
    SBC.W #$0010                  ;$038779 |
    STA.B WorkRAM_Start           ;$03877C |
    LDA.W #$0020                  ;$03877E |
    JSL.L CallRNG_ModA            ;$038781 |
    SEC                           ;$038785 |
    SBC.W #$0010                  ;$038786 |
    LDY.B $39                     ;$038789 |
    CLC                           ;$03878B |
    ADC.W Obj_XPosition,Y         ;$03878C |
    TAX                           ;$03878F |
    LDA.B WorkRAM_Start           ;$038790 |
    CLC                           ;$038792 |
    ADC.W Obj_YPosition,Y         ;$038793 |
    TAY                           ;$038796 |
    PLP                           ;$038797 |
    BEQ CODE_0387AB               ;$038798 |
    LDA.W #$000E                  ;$03879A |
    JSL.L CODE_FL_CF7BFE          ;$03879D |
    LDA.W #$0003                  ;$0387A1 |
    JSL.L PlaySFX                 ;$0387A4 |
    LDY.B $39                     ;$0387A8 |
    RTL                           ;$0387AA |

CODE_0387AB:
    LDA.W #$000E                  ;$0387AB |
    JSL.L CODE_FL_CF7BFE          ;$0387AE |
    LDA.W #$0005                  ;$0387B2 |
    JSL.L PlaySFX                 ;$0387B5 |
    LDY.B $39                     ;$0387B9 |
    RTL                           ;$0387BB |
    db $05,$10,$C1,$DD,$9F,$00,$07,$C0;$0387BC |
    db $BE,$84,$00,$C0,$91,$A0,$03,$C0;$0387C4 |
    db $EF,$9B,$00,$C0,$E5,$87,$03,$11;$0387CC |
    db $DB,$87,$1B,$94,$73,$02,$00,$C0;$0387D4 |
    db $F4,$87,$03,$1B,$92,$73,$01,$00;$0387DC |
    db $01                        ;$0387E4 |
    DEC.W Current_Lives           ;$0387E5 |
    LDA.W #$0001                  ;$0387E8 |
    LDX.W Current_Lives           ;$0387EB |
    BPL CODE_0387F3               ;$0387EE |
    LDA.W #$0000                  ;$0387F0 |

CODE_0387F3:
    RTL                           ;$0387F3 |
    LDA.W Current_SubGame         ;$0387F4 |
    CMP.W #$0006                  ;$0387F7 |
    BNE CODE_03880E               ;$0387FA |
    LDA.W #$0002                  ;$0387FC |
    STA.W Current_Room            ;$0387FF |
    STA.W $7A9D                   ;$038802 |
    LDA.W #$0001                  ;$038805 |
    STA.W $3330                   ;$038808 |
    STA.W $7AA5                   ;$03880B |

CODE_03880E:
    RTL                           ;$03880E |

CODE_FL_03880F:
    LDY.B $39                     ;$03880F |
    LDA.W AbilityTable,Y          ;$038811 |
    CMP.W #$000F                  ;$038814 |
    BNE CODE_03882A               ;$038817 |
    LDA.W $7491,Y                 ;$038819 |
    CMP.W #$0030                  ;$03881C |
    BNE CODE_03882A               ;$03881F |
    LDA.W Obj_Pose,Y              ;$038821 |
    BPL CODE_03882A               ;$038824 |
    JSL.L CODE_FL_03973E          ;$038826 |

CODE_03882A:
    RTL                           ;$03882A |
    LDA.W #$4000                  ;$03882B |
    STA.W Helper_FacingDirection  ;$03882E |
    LDA.W #$0080                  ;$038831 |
    STA.W Kirby_X_Pos             ;$038834 |
    STA.W $6894                   ;$038837 |
    LDA.W #$0048                  ;$03883A |
    STA.W Kirby_Y_Pos             ;$03883D |
    STA.W $690E                   ;$038840 |
    LDA.W $73A6                   ;$038843 |
    BEQ CODE_03884C               ;$038846 |
    JML.L CODE_FL_03A4FB          ;$038848 |

CODE_03884C:
    LDA.W #$0001                  ;$03884C |
    JSL.L CODE_FL_039946          ;$03884F |
    LDA.W #$0000                  ;$038853 |
    JSL.L CODE_FL_029C71          ;$038856 |
    LDA.W #$8860                  ;$03885A |
    STA.W Obj_TickCallbackAddr,Y  ;$03885D |
    JSR.W CODE_FN_038877          ;$038860 |
    JSR.W CODE_FN_038899          ;$038863 |
    JSR.W CODE_FN_0388AC          ;$038866 |
    JSR.W LOOSE_OP_038954         ;$038869 |
    JSR.W CODE_FN_0389EC          ;$03886C |
    JSR.W CODE_FN_038A50          ;$03886F |
    JSL.L CODE_FL_03A53B          ;$038872 |
    RTL                           ;$038876 |

CODE_FN_038877:
    LDA.W P1_Frame                ;$038877 |
    BIT.W #$2000                  ;$03887A |
    BEQ CODE_038898               ;$03887D |
    LDA.W Kirby_Ability           ;$03887F |
    INC A                         ;$038882 |
    CMP.W #$0019                  ;$038883 |
    BCC CODE_03888B               ;$038886 |
    LDA.W #$0000                  ;$038888 |

CODE_03888B:
    JSL.L CODE_FL_029C71          ;$03888B |
    LDA.W #$0000                  ;$03888F |
    STA.W $6438                   ;$038892 |
    JSR.W CODE_FN_038A18          ;$038895 |

CODE_038898:
    RTS                           ;$038898 |

CODE_FN_038899:
    LDA.W P1_Frame                ;$038899 |
    BIT.W #$1000                  ;$03889C |
    BEQ CODE_0388AB               ;$03889F |
    LDA.W $763F                   ;$0388A1 |
    INC A                         ;$0388A4 |
    AND.W #$0001                  ;$0388A5 |
    STA.W $763F                   ;$0388A8 |

CODE_0388AB:
    RTS                           ;$0388AB |

CODE_FN_0388AC:
    LDA.W Kirby_Ability           ;$0388AC |
    ASL A                         ;$0388AF |
    TAX                           ;$0388B0 |
    LDA.W P1_Frame                ;$0388B1 |
    BIT.W #$0080                  ;$0388B4 |
    BNE CODE_0388CC               ;$0388B7 |
    BIT.W #$8000                  ;$0388B9 |
    BNE CODE_0388E0               ;$0388BC |
    LDA.W P1_Hold                 ;$0388BE |
    BIT.W #$0040                  ;$0388C1 |
    BNE CODE_0388CC               ;$0388C4 |
    BIT.W #$4000                  ;$0388C6 |
    BNE CODE_0388E0               ;$0388C9 |
    RTS                           ;$0388CB |

CODE_0388CC:
    LDA.W $6438                   ;$0388CC |
    INC A                         ;$0388CF |
    CMP.L CODE_0388F0,X           ;$0388D0 |
    BCC CODE_0388DA               ;$0388D4 |
    SBC.L CODE_0388F0,X           ;$0388D6 |

CODE_0388DA:
    STA.W $6438                   ;$0388DA |
    JMP.W CODE_FN_038A18          ;$0388DD |

CODE_0388E0:
    LDA.W $6438                   ;$0388E0 |
    DEC A                         ;$0388E3 |
    BPL CODE_0388EA               ;$0388E4 |
    LDA.L LOOSE_OP_038922,X       ;$0388E6 |

CODE_0388EA:
    STA.W $6438                   ;$0388EA |
    JMP.W CODE_FN_038A18          ;$0388ED |

CODE_0388F0:
    STY.W $7201                   ;$0388F0 |
    ORA.B ($92,X)                 ;$0388F3 |
    ORA.B ($B4,X)                 ;$0388F5 |
    ORA.B ($8E,X)                 ;$0388F7 |
    ORA.B ($64,X)                 ;$0388F9 |
    ORA.B (CurrentLoadedSFXs,X)   ;$0388FB |
    ORA.B ($5E,X)                 ;$0388FD |
    ORA.B ($B0,X)                 ;$0388FF |
    ORA.B ($C4,X)                 ;$038901 |
    ORA.B ($8E,X)                 ;$038903 |
    ORA.B ($B0,X)                 ;$038905 |
    ORA.B ($C4,X)                 ;$038907 |
    ORA.B ($B4,X)                 ;$038909 |
    ORA.B ($C4,X)                 ;$03890B |
    ORA.B ($92,X)                 ;$03890D |
    ORA.B (CurrentLoadedSFXs,X)   ;$03890F |
    ORA.B (CurrentLoadedSFXs,X)   ;$038911 |
    ORA.B ($E8,X)                 ;$038913 |
    ORA.B ($BE,X)                 ;$038915 |
    ORA.B (CurrentLoadedSFXs,X)   ;$038917 |
    ORA.B (CurrentLoadedSFXs,X)   ;$038919 |
    ORA.B ($B4,X)                 ;$03891B |
    ORA.B (CurrentLoadedSFXs,X)   ;$03891D |
    ORA.B (CurrentLoadedSFXs,X)   ;$03891F |
    ORA.B ($8B,X)                 ;$038921 |
    ORA.B ($71,X)                 ;$038923 |
    ORA.B (VWF_DataPointer,X)     ;$038925 |
    ORA.B (CurrentStatusBar,X)    ;$038927 |
    ORA.B ($8D,X)                 ;$038929 |
    ORA.B (VWF_Width,X)           ;$03892B |
    ORA.B (CurrentLoadedSampleBank,X);$03892D |
    ORA.B ($5D,X)                 ;$03892F |
    ORA.B ($AF,X)                 ;$038931 |
    ORA.B ($C3,X)                 ;$038933 |
    ORA.B ($8D,X)                 ;$038935 |
    ORA.B ($AF,X)                 ;$038937 |
    ORA.B ($C3,X)                 ;$038939 |
    ORA.B (CurrentStatusBar,X)    ;$03893B |
    ORA.B ($C3,X)                 ;$03893D |
    ORA.B (VWF_DataPointer,X)     ;$03893F |
    ORA.B (CurrentLoadedSampleBank,X);$038941 |
    ORA.B (CurrentLoadedSampleBank,X);$038943 |
    ORA.B ($E7,X)                 ;$038945 |
    ORA.B (HUD_HelperHP,X)        ;$038947 |
    ORA.B (CurrentLoadedSampleBank,X);$038949 |
    ORA.B (CurrentLoadedSampleBank,X);$03894B |
    ORA.B (CurrentStatusBar,X)    ;$03894D |
    ORA.B (CurrentLoadedSampleBank,X);$03894F |
    ORA.B (CurrentLoadedSampleBank,X);$038951 |
    ORA.B ($AD,X)                 ;$038953 |
    STA.L $AA0A74,X               ;$038955 |
    LDA.W P1_Frame                ;$038959 |
    BIT.W #$0010                  ;$03895C |
    BNE CODE_038975               ;$03895F |
    BIT.W #$0020                  ;$038961 |
    BEQ CODE_038974               ;$038964 |
    LDA.W $763D                   ;$038966 |
    DEC A                         ;$038969 |
    DEC A                         ;$03896A |
    BPL CODE_038971               ;$03896B |
    LDA.L DATA8_0389BA,X          ;$03896D |

CODE_038971:
    STA.W $763D                   ;$038971 |

CODE_038974:
    RTS                           ;$038974 |

CODE_038975:
    LDA.W $763D                   ;$038975 |
    INC A                         ;$038978 |
    INC A                         ;$038979 |
    CMP.L DATA8_038988,X          ;$03897A |
    BCC CODE_038984               ;$03897E |
    SBC.L DATA8_038988,X          ;$038980 |

CODE_038984:
    STA.W $763D                   ;$038984 |
    RTS                           ;$038987 |

DATA8_038988:
    db $01,$00,$E0,$00,$3C,$01,$70,$01;$038988 |
    db $0C,$01,$08,$01,$78,$01,$E0,$00;$038990 |
    db $78,$01,$24,$01,$0C,$01,$78,$01;$038998 |
    db $24,$01,$70,$01,$24,$01,$3C,$01;$0389A0 |
    db $5C,$00,$78,$01,$8C,$00,$7C,$00;$0389A8 |
    db $5C,$00,$5C,$00,$70,$01,$5C,$00;$0389B0 |
    db $5C,$00                    ;$0389B8 |

DATA8_0389BA:
    db $00,$00,$DE,$00,$3A,$01,$6E,$01;$0389BA |
    db $0A,$01,$06,$01,$76,$01,$DE,$00;$0389C2 |
    db $76,$01,$22,$01,$0A,$01,$76,$01;$0389CA |
    db $22,$01,$6E,$01,$24,$01,$3A,$01;$0389D2 |
    db $5A,$00,$76,$01,$8A,$00,$7A,$00;$0389DA |
    db $5A,$00,$5A,$00,$6E,$01,$5A,$00;$0389E2 |
    db $5A,$00                    ;$0389EA |

CODE_FN_0389EC:
    LDA.W P1_Hold                 ;$0389EC |
    BIT.W #$1000                  ;$0389EF |
    BNE CODE_0389F7               ;$0389F2 |
    LDA.W P1_Frame                ;$0389F4 |

CODE_0389F7:
    BIT.W #$0800                  ;$0389F7 |
    BEQ CODE_0389FF               ;$0389FA |
    DEC.W $763B                   ;$0389FC |

CODE_0389FF:
    BIT.W #$0400                  ;$0389FF |
    BEQ CODE_038A07               ;$038A02 |
    INC.W $763B                   ;$038A04 |

CODE_038A07:
    BIT.W #$0200                  ;$038A07 |
    BEQ CODE_038A0F               ;$038A0A |
    DEC.W $7639                   ;$038A0C |

CODE_038A0F:
    BIT.W #$0100                  ;$038A0F |
    BEQ CODE_038A17               ;$038A12 |
    INC.W $7639                   ;$038A14 |

CODE_038A17:
    RTS                           ;$038A17 |

CODE_FN_038A18:
    ASL A                         ;$038A18 |
    ASL A                         ;$038A19 |
    TAY                           ;$038A1A |
    STZ.W $763F                   ;$038A1B |
    LDA.B [$8A],Y                 ;$038A1E |
    CMP.W #$FFFF                  ;$038A20 |
    BEQ CODE_038A2D               ;$038A23 |
    BPL CODE_038A2A               ;$038A25 |
    INC.W $763F                   ;$038A27 |

CODE_038A2A:
    AND.W #$7FFF                  ;$038A2A |

CODE_038A2D:
    STA.W $763D                   ;$038A2D |
    INY                           ;$038A30 |
    INY                           ;$038A31 |
    LDA.B [$8A],Y                 ;$038A32 |
    PHA                           ;$038A34 |
    AND.W #$FF00                  ;$038A35 |
    BPL CODE_038A3D               ;$038A38 |
    ORA.W #$00FF                  ;$038A3A |

CODE_038A3D:
    XBA                           ;$038A3D |
    STA.W $763B                   ;$038A3E |
    PLA                           ;$038A41 |
    XBA                           ;$038A42 |
    AND.W #$FF00                  ;$038A43 |
    BPL CODE_038A4B               ;$038A46 |
    ORA.W #$00FF                  ;$038A48 |

CODE_038A4B:
    XBA                           ;$038A4B |
    STA.W $7639                   ;$038A4C |
    RTS                           ;$038A4F |

CODE_FN_038A50:
    RTS                           ;$038A50 |
    LDA.W #$0002                  ;$038A51 |
    STA.W $7439                   ;$038A54 |
    LDA.W #$4000                  ;$038A57 |
    STA.W Helper_FacingDirection  ;$038A5A |
    LDA.W #$B19E                  ;$038A5D |
    STA.W $6634                   ;$038A60 |
    LDA.W #EndScript                  ;$038A63 |
    STA.W $66AE                   ;$038A66 |
    LDA.W $6D5A                   ;$038A69 |
    JSL.L CODE_FL_038BB5          ;$038A6C |
    JSL.L CODE_FL_03A4FB          ;$038A70 |
    LDY.B $39                     ;$038A74 |
    LDA.W #$00C0                  ;$038A76 |
    STA.W Obj_XPosition,Y         ;$038A79 |
    STA.W Obj_XPositionMirror,Y   ;$038A7C |
    LDA.W #$0048                  ;$038A7F |
    STA.W Obj_YPosition,Y         ;$038A82 |
    STA.W Obj_YPositionMirror,Y   ;$038A85 |
    LDA.W #$0000                  ;$038A88 |
    STA.W Obj_Pose,Y              ;$038A8B |
    LDA.W $64B8                   ;$038A8E |
    INC A                         ;$038A91 |
    STA.W $64BA                   ;$038A92 |
    LDA.W #$8AA1                  ;$038A95 |
    STA.W Obj_TickCallbackAddr,Y  ;$038A98 |
    LDA.W #$0003                  ;$038A9B |
    STA.W Obj_TickCallbackBank,Y  ;$038A9E |
    JSR.W CODE_FN_038AAF          ;$038AA1 |
    JSR.W CODE_FN_038B06          ;$038AA4 |
    JSR.W CODE_FN_038B25          ;$038AA7 |
    JSL.L CODE_FL_03A5CB          ;$038AAA |
    RTL                           ;$038AAE |

CODE_FN_038AAF:
    LDA.W P2_Hold                 ;$038AAF |
    AND.W #$0F00                  ;$038AB2 |
    XBA                           ;$038AB5 |
    ASL A                         ;$038AB6 |
    TAX                           ;$038AB7 |
    JMP.W (DATA8_038ABB,X)        ;$038AB8 |

DATA8_038ABB:
    db $05,$8B,$D1,$8A,$D8,$8A,$05,$8B;$038ABB |
    db $E6,$8A,$F9,$8A,$FF,$8A,$05,$8B;$038AC3 |
    db $DF,$8A,$ED,$8A,$F3,$8A    ;$038ACB |

CODE_JP_038AD1:
    INC.W $6896                   ;$038AD1 |
    INC.W $698A                   ;$038AD4 |
    RTS                           ;$038AD7 |

CODE_JP_038AD8:
    DEC.W $6896                   ;$038AD8 |
    DEC.W $698A                   ;$038ADB |
    RTS                           ;$038ADE |

CODE_FN_038ADF:
    DEC.W $6910                   ;$038ADF |
    DEC.W $6A04                   ;$038AE2 |
    RTS                           ;$038AE5 |

CODE_FN_038AE6:
    INC.W $6910                   ;$038AE6 |
    INC.W $6A04                   ;$038AE9 |
    RTS                           ;$038AEC |
    JSR.W CODE_FN_038ADF          ;$038AED |
    JMP.W CODE_JP_038AD1          ;$038AF0 |
    JSR.W CODE_FN_038ADF          ;$038AF3 |
    JMP.W CODE_JP_038AD8          ;$038AF6 |
    JSR.W CODE_FN_038AE6          ;$038AF9 |
    JMP.W CODE_JP_038AD1          ;$038AFC |
    JSR.W CODE_FN_038AE6          ;$038AFF |
    JMP.W CODE_JP_038AD8          ;$038B02 |
    RTS                           ;$038B05 |

CODE_FN_038B06:
    LDA.W P2_Frame                ;$038B06 |
    BIT.W #$2000                  ;$038B09 |
    BEQ CODE_038B24               ;$038B0C |
    LDA.W Helper_Ability          ;$038B0E |
    INC A                         ;$038B11 |
    CMP.W #$0014                  ;$038B12 |
    BCC CODE_038B1A               ;$038B15 |
    LDA.W #$0001                  ;$038B17 |

CODE_038B1A:
    JSL.L CODE_FL_038BB5          ;$038B1A |
    LDA.W #$0022                  ;$038B1E |
    STA.W $643A                   ;$038B21 |

CODE_038B24:
    RTS                           ;$038B24 |

CODE_FN_038B25:
    LDA.W Helper_Ability          ;$038B25 |
    ASL A                         ;$038B28 |
    TAX                           ;$038B29 |
    LDA.W P2_Frame                ;$038B2A |
    BIT.W #$0080                  ;$038B2D |
    BNE CODE_038B45               ;$038B30 |
    BIT.W #$8000                  ;$038B32 |
    BNE CODE_038B57               ;$038B35 |
    LDA.W P2_Hold                 ;$038B37 |
    BIT.W #$0040                  ;$038B3A |
    BNE CODE_038B45               ;$038B3D |
    BIT.W #$4000                  ;$038B3F |
    BNE CODE_038B57               ;$038B42 |
    RTS                           ;$038B44 |

CODE_038B45:
    LDA.W $643A                   ;$038B45 |
    INC A                         ;$038B48 |
    CMP.L DATA8_038B65,X          ;$038B49 |
    BCC CODE_038B53               ;$038B4D |
    SBC.L DATA8_038B65,X          ;$038B4F |

CODE_038B53:
    STA.W $643A                   ;$038B53 |
    RTS                           ;$038B56 |

CODE_038B57:
    LDA.W $643A                   ;$038B57 |
    DEC A                         ;$038B5A |
    BPL CODE_038B61               ;$038B5B |
    LDA.L DATA8_038B8D,X          ;$038B5D |

CODE_038B61:
    STA.W $643A                   ;$038B61 |
    RTS                           ;$038B64 |

DATA8_038B65:
    db $00,$00,$A8,$00,$A6,$00,$CC,$00;$038B65 |
    db $9E,$00,$9C,$00,$B6,$00,$96,$00;$038B6D |
    db $AE,$00,$B6,$00,$B4,$00,$A4,$00;$038B75 |
    db $B2,$00,$9E,$00,$C2,$00,$B0,$00;$038B7D |
    db $96,$00,$CE,$00,$F2,$00,$D8,$00;$038B85 |

DATA8_038B8D:
    db $00,$00,$A7,$00,$A5,$00,$CB,$00;$038B8D |
    db $9D,$00,$9B,$00,$B5,$00,$95,$00;$038B95 |
    db $AD,$00,$B5,$00,$B3,$00,$A3,$00;$038B9D |
    db $B1,$00,$9D,$00,$C1,$00,$AF,$00;$038BA5 |
    db $95,$00,$CD,$00,$F1,$00,$D7,$00;$038BAD |

CODE_FL_038BB5:
    STA.W Helper_Ability          ;$038BB5 |
    DEC A                         ;$038BB8 |
    TAX                           ;$038BB9 |
    ASL A                         ;$038BBA |
    TAY                           ;$038BBB |
    LDA.L DATA8_C4DEF4,X          ;$038BBC |
    AND.W #$00FF                  ;$038BC0 |
    STA.W $65B4                   ;$038BC3 |
    SEP #$20                      ;$038BC6 |
    LDA.L DATA8_C4DF9F,X          ;$038BC8 |
    STA.B VWF_CurrentIndex        ;$038BCC |
    LDA.L DATA8_C4E011,X          ;$038BCE |
    STA.B $9B                     ;$038BD2 |
    LDA.L DATA8_C4DF2D,X          ;$038BD4 |
    STA.B $89                     ;$038BD8 |
    LDA.L DATA8_C4DFD8,X          ;$038BDA |
    STA.B SPC_ReadAddress         ;$038BDE |
    REP #$20                      ;$038BE0 |
    LDA.L DATA8_C4DF66,X          ;$038BE2 |
    AND.W #$00FF                  ;$038BE6 |
    PHA                           ;$038BE9 |
    TYX                           ;$038BEA |
    LDA.L PTR16_C4DECE,X          ;$038BEB |
    STA.W $653A                   ;$038BEF |
    LDA.L DATA16_C4DF40,X         ;$038BF2 |
    PHA                           ;$038BF6 |
    LDA.L DATA16_C4E024,X         ;$038BF7 |
    STA.W $7561                   ;$038BFB |
    LDA.L DATA8_C4DF07,X          ;$038BFE |
    STA.B $87                     ;$038C02 |
    LDA.L DATA16_C4DFB2,X         ;$038C04 |
    STA.B $93                     ;$038C08 |
    LDA.L DATA16_C4DF79,X         ;$038C0A |
    STA.B $81                     ;$038C0E |
    LDA.L DATA16_C4DFEB,X         ;$038C10 |
    STA.B $99                     ;$038C14 |
    LDA.L DATA16_C4E096,X         ;$038C16 |
    STA.W $754D                   ;$038C1A |
    LDA.L PTR16_C4E0BC,X          ;$038C1D |
    STA.B $9E                     ;$038C21 |
    LDA.L PTR16_C4E0E2,X          ;$038C23 |
    STA.B $A2                     ;$038C27 |
    LDY.B $39                     ;$038C29 |
    JSL.L CODE_FL_03D610          ;$038C2B |
    PLX                           ;$038C2F |
    PLA                           ;$038C30 |
    JSL.L CODE_FL_059B3E          ;$038C31 |
    JSL.L CODE_FL_059B4B          ;$038C35 |
    RTL                           ;$038C39 |
    LDA.W P1_Hold_Gameplay        ;$038C3A |
    AND.W #$C0C0                  ;$038C3D |
    CMP.W #$C0C0                  ;$038C40 |
    BNE CODE_038C66               ;$038C43 |
    LDA.W #$069C                  ;$038C45 |
    JSL.L CODE_FL_038C67          ;$038C48 |
    SEP #$20                      ;$038C4C |
    LDA.B #$04                    ;$038C4E |
    STA.W MainScreenDesignation   ;$038C50 |
    REP #$20                      ;$038C53 |
    PHP                           ;$038C55 |
    PLA                           ;$038C56 |
    PLA                           ;$038C57 |
    LDY.B $39                     ;$038C58 |
    LDA.W #$0003                  ;$038C5A |
    STA.W Obj_TickCallbackBank,Y  ;$038C5D |
    LDA.W #$8C66                  ;$038C60 |
    STA.W Obj_TickCallbackAddr,Y  ;$038C63 |

CODE_038C66:
    RTL                           ;$038C66 |

CODE_FL_038C67:
    PHA                           ;$038C67 |
    JSL.L CODE_FL_00A331          ;$038C68 |
    STZ.W $3330                   ;$038C6C |
    LDA.W #$0010                  ;$038C6F |
    PLX                           ;$038C72 |
    JML.L CODE_FL_01DE76          ;$038C73 |
    JSL.L CODE_FL_03ACDE          ;$038C77 |
    JSL.L CODE_FL_03AD1A          ;$038C7B |
    JSL.L CODE_FL_03AD32          ;$038C7F |
    JSL.L CODE_FL_03EDAB          ;$038C83 |
    JSL.L CODE_FL_058151          ;$038C87 |
    LDA.W #$0000                  ;$038C8B |
    STA.W $748D,Y                 ;$038C8E |
    LDA.W #$0002                  ;$038C91 |
    STA.W $35E3,Y                 ;$038C94 |
    JSL.L CODE_FL_038D42          ;$038C97 |
    LDA.W #$0000                  ;$038C9B |
    STA.W $75CB,X                 ;$038C9E |
    JSL.L CODE_FL_03ACDE          ;$038CA1 |
    JSL.L CODE_FL_03AD1A          ;$038CA5 |
    JSL.L CODE_FL_03AD32          ;$038CA9 |
    JSL.L CODE_FL_03ACF8          ;$038CAD |
    LDA.W #$0000                  ;$038CB1 |
    STA.W $7549,Y                 ;$038CB4 |
    TAX                           ;$038CB7 |
    JSL.L CODE_FL_01D206          ;$038CB8 |
    LDY.B $39                     ;$038CBC |
    LDX.W Current_SubGame_x2      ;$038CBE |
    LDA.L DATA8_C46392,X          ;$038CC1 |
    STA.B $9C                     ;$038CC5 |
    LDA.L DATA8_C463A8,X          ;$038CC7 |
    STA.B $A0                     ;$038CCB |
    LDA.W #$0000                  ;$038CCD |
    JSL.L CODE_FL_05ABD0          ;$038CD0 |
    LDA.W AbilityTable,Y          ;$038CD4 |
    CMP.W #$0014                  ;$038CD7 |
    BNE CODE_038CEA               ;$038CDA |
    LDX.W $7509,Y                 ;$038CDC |
    PHX                           ;$038CDF |
    JSL.L CODE_FL_029C74          ;$038CE0 |
    PLA                           ;$038CE4 |
    STA.W $7509,Y                 ;$038CE5 |
    BRA CODE_038CEE               ;$038CE8 |

CODE_038CEA:
    JSL.L CODE_FL_029C74          ;$038CEA |

CODE_038CEE:
    JSL.L CODE_FL_03A28B          ;$038CEE |
    LDA.B $39                     ;$038CF2 |
    EOR.W #$0006                  ;$038CF4 |
    TAX                           ;$038CF7 |
    LDA.W $7491,X                 ;$038CF8 |
    BMI CODE_038D3A               ;$038CFB |
    LDA.W AbilityTable,X          ;$038CFD |
    BMI CODE_038D3A               ;$038D00 |
    LDA.W Shooting_State          ;$038D02 |
    BEQ CODE_038D1C               ;$038D05 |
    LDA.W $7AC1                   ;$038D07 |
    BEQ CODE_038D11               ;$038D0A |
    LDA.W $75CB,X                 ;$038D0C |
    BEQ CODE_038D1C               ;$038D0F |

CODE_038D11:
    LDA.W #$FFFF                  ;$038D11 |
    STA.W $7491,X                 ;$038D14 |
    STA.W AbilityTable,X          ;$038D17 |
    BRA CODE_038D36               ;$038D1A |

CODE_038D1C:
    LDA.W Obj_XPosition,Y         ;$038D1C |
    STA.B $2A                     ;$038D1F |
    LDA.W Obj_YPosition,Y         ;$038D21 |
    STA.B $2C                     ;$038D24 |
    LDA.W AbilityTable,X          ;$038D26 |
    JSL.L CODE_FL_03992D          ;$038D29 |
    LDA.W $7AC1                   ;$038D2D |
    BNE CODE_038D36               ;$038D30 |
    JSL.L CODE_FL_06E7C6          ;$038D32 |

CODE_038D36:
    JML.L CODE_FL_00A944          ;$038D36 |

CODE_038D3A:
    JSL.L CODE_FL_058153          ;$038D3A |
    JML.L CODE_FL_00A944          ;$038D3E |

CODE_FL_038D42:
    TYX                           ;$038D42 |
    LDA.W #$4000                  ;$038D43 |
    STA.W Obj_VAR1,X              ;$038D46 |
    STA.W $36FA,X                 ;$038D49 |
    STA.W $7485,X                 ;$038D4C |
    STZ.W $7583,X                 ;$038D4F |
    STZ.W $7521,X                 ;$038D52 |
    STZ.W $36F6,X                 ;$038D55 |
    STZ.W $746D,X                 ;$038D58 |
    STZ.W $7471,X                 ;$038D5B |
    STZ.W $7461,X                 ;$038D5E |
    STZ.W $7465,X                 ;$038D61 |
    STZ.W $7469,X                 ;$038D64 |
    STZ.W $7475,X                 ;$038D67 |
    STZ.W $7479,X                 ;$038D6A |
    STZ.W $36E2,X                 ;$038D6D |
    STZ.W $7687,X                 ;$038D70 |
    STZ.W $7455,X                 ;$038D73 |
    STZ.W $745D,X                 ;$038D76 |
    STZ.W $742F,X                 ;$038D79 |
    STZ.W $34D1,X                 ;$038D7C |
    STZ.W $7505,X                 ;$038D7F |
    LDA.W #$0001                  ;$038D82 |
    STA.W $7445,X                 ;$038D85 |
    RTL                           ;$038D88 |
    LDY.B $39                     ;$038D89 |
    LDX.W Current_Lives,Y         ;$038D8B |
    LDA.W #$FFF9                  ;$038D8E |
    CPX.W #$0014                  ;$038D91 |
    BCS CODE_038DA6               ;$038D94 |
    LDA.W #$FFFC                  ;$038D96 |
    CPX.W #$0005                  ;$038D99 |
    BCS CODE_038DA6               ;$038D9C |
    LDA.W #$FFFF                  ;$038D9E |
    CPX.W #$0002                  ;$038DA1 |
    BCC CODE_038DAD               ;$038DA4 |

CODE_038DA6:
    CLC                           ;$038DA6 |
    ADC.W Current_Lives,Y         ;$038DA7 |
    STA.W Current_Lives,Y         ;$038DAA |

CODE_038DAD:
    RTL                           ;$038DAD |

CODE_FL_038DAE:
    LDX.W #$004E                  ;$038DAE |
    JMP.W CODE_FL_038DBA          ;$038DB1 |

CODE_FL_038DB4:
    LDA.B $39                     ;$038DB4 |
    EOR.W #$0006                  ;$038DB6 |
    TAY                           ;$038DB9 |

CODE_FL_038DBA:
    LDA.W $7491,Y                 ;$038DBA |
    STA.W $7495,Y                 ;$038DBD |
    TXA                           ;$038DC0 |
    STA.W $7491,Y                 ;$038DC1 |
    PHX                           ;$038DC4 |
    JSL.L CODE_FL_03D9A9          ;$038DC5 |
    LDA.W $7633,Y                 ;$038DC9 |
    BNE CODE_038DD2               ;$038DCC |
    JSL.L CODE_FL_03D70D          ;$038DCE |

CODE_038DD2:
    TYX                           ;$038DD2 |
    JSL.L CODE_FL_058153          ;$038DD3 |
    LDA.W #$0002                  ;$038DD7 |
    STA.W $35E7,Y                 ;$038DDA |
    LDA.W #$0000                  ;$038DDD |
    STA.W $35EB,Y                 ;$038DE0 |
    LDA.W #$0002                  ;$038DE3 |
    STA.W $74A9,Y                 ;$038DE6 |
    JSL.L CODE_FL_03AD1A          ;$038DE9 |
    JSL.L CODE_FL_03AD32          ;$038DED |
    LDX.W $7435,Y                 ;$038DF1 |
    LDA.L DATA8_038E1D,X          ;$038DF4 |
    STA.W Obj_ZLayer,Y            ;$038DF8 |
    LDA.W #$FFFF                  ;$038DFB |
    STA.W $73FF,Y                 ;$038DFE |
    STA.W $7403,Y                 ;$038E01 |
    LDA.W #$0000                  ;$038E04 |
    STA.W $7505,Y                 ;$038E07 |
    STA.W $36E2,Y                 ;$038E0A |
    STA.W $7441,Y                 ;$038E0D |
    STA.W $7455,Y                 ;$038E10 |
    STA.W $7449,Y                 ;$038E13 |
    STA.W $740B,Y                 ;$038E16 |
    PLX                           ;$038E19 |
    JMP.W (DATA8_038E21,X)        ;$038E1A |

DATA8_038E1D:
    db $7F,$00,$7C,$00            ;$038E1D |

DATA8_038E21:
    db $68,$8F,$82,$8F,$B3,$8F,$C4,$8E;$038E21 |
    db $0E,$90,$86,$91,$BB,$91,$43,$90;$038E29 |
    db $7B,$90,$69,$91,$79,$91,$19,$93;$038E31 |
    db $DB,$90,$36,$91,$AF,$90,$9A,$8E;$038E39 |
    db $8B,$92,$89,$8E,$00,$93,$9E,$93;$038E41 |
    db $DC,$93,$14,$94,$15,$92,$0B,$92;$038E49 |
    db $FB,$91,$2D,$93,$75,$8E,$60,$92;$038E51 |
    db $F4,$8E,$A2,$91,$0B,$92,$7C,$8E;$038E59 |
    db $7C,$8E,$82,$8E,$46,$94,$A9,$94;$038E61 |
    db $D6,$94,$DE,$8E,$82,$8E,$FA,$94;$038E69 |
    db $A9,$94,$32,$8F            ;$038E71 |
    LDA.W #$0501                  ;$038E75 |
    STA.W Obj_VAR4,Y              ;$038E78 |
    RTL                           ;$038E7B |
    LDA.W #$0000                  ;$038E7C |
    STA.W $747D,Y                 ;$038E7F |
    LDA.W #$0001                  ;$038E82 |
    STA.W $7441,Y                 ;$038E85 |
    RTL                           ;$038E88 |
    LDA.W #$0001                  ;$038E89 |
    STA.W $7445,Y                 ;$038E8C |
    LDA.W #$0000                  ;$038E8F |
    LDX.W #$0062                  ;$038E92 |
    JSL.L CODE_FL_009AEB          ;$038E95 |
    RTL                           ;$038E99 |

CODE_FL_038E9A:
    LDA.W #$0000                  ;$038E9A |
    STA.W $36E2,Y                 ;$038E9D |
    LDA.W $7505,Y                 ;$038EA0 |
    ORA.W #$0001                  ;$038EA3 |
    STA.W $7505,Y                 ;$038EA6 |
    PHX                           ;$038EA9 |
    LDA.W #$0001                  ;$038EAA |
    STA.W $7441,Y                 ;$038EAD |
    STA.W $7449,Y                 ;$038EB0 |
    LDA.W $7491,Y                 ;$038EB3 |
    STA.W $7495,Y                 ;$038EB6 |
    PLA                           ;$038EB9 |
    STA.W $7491,Y                 ;$038EBA |
    LDA.W #$0000                  ;$038EBD |
    STA.W $74A9,Y                 ;$038EC0 |
    RTL                           ;$038EC3 |
    LDA.W #$0001                  ;$038EC4 |
    STA.W $74CD,Y                 ;$038EC7 |
    LDA.W $7435,Y                 ;$038ECA |
    BEQ CODE_038EDD               ;$038ECD |
    LDA.W $7AC1                   ;$038ECF |
    BEQ CODE_038EDD               ;$038ED2 |
    LDA.W #$0038                  ;$038ED4 |
    JSL.L PlaySFX                 ;$038ED7 |
    LDY.B $39                     ;$038EDB |

CODE_038EDD:
    RTL                           ;$038EDD |
    STA.W Obj_VAR2,Y              ;$038EDE |
    JSL.L CODE_FL_03ACDE          ;$038EE1 |
    JSL.L CODE_FL_03AD1A          ;$038EE5 |
    JSL.L CODE_FL_03AD32          ;$038EE9 |
    LDA.W #$0001                  ;$038EED |
    STA.W $7455,Y                 ;$038EF0 |
    RTL                           ;$038EF3 |
    LDA.W #$0002                  ;$038EF4 |
    STA.W $35EF,Y                 ;$038EF7 |
    LDA.W #$0000                  ;$038EFA |
    STA.W Helper_Invincible,Y     ;$038EFD |
    LDA.W #$0000                  ;$038F00 |
    STA.W Helper_Inv_Time,Y       ;$038F03 |
    JSL.L CODE_FL_03D703          ;$038F06 |
    LDA.W #$0000                  ;$038F0A |
    STA.W $747D,Y                 ;$038F0D |
    TYA                           ;$038F10 |
    EOR.W #$0006                  ;$038F11 |
    TAY                           ;$038F14 |
    LDA.W Obj_Pose,Y              ;$038F15 |
    CMP.W #$001C                  ;$038F18 |
    BCC CODE_038F29               ;$038F1B |
    JSL.L CODE_FL_03D6F9          ;$038F1D |
    JSL.L CODE_FL_03D703          ;$038F21 |
    JSL.L CODE_FL_03D70D          ;$038F25 |

CODE_038F29:
    LDA.W #$0001                  ;$038F29 |
    STA.W $7449,Y                 ;$038F2C |
    LDY.B $39                     ;$038F2F |
    RTL                           ;$038F31 |
    LDA.W $7435,Y                 ;$038F32 |
    BEQ CODE_038F67               ;$038F35 |
    JSL.L CODE_FL_03EA98          ;$038F37 |
    LDA.W #$0001                  ;$038F3B |
    STA.W $75CB,Y                 ;$038F3E |
    STA.W $75CF,Y                 ;$038F41 |
    STA.W $75D7,Y                 ;$038F44 |
    LDA.W #$FFFF                  ;$038F47 |
    STA.W $75D3,Y                 ;$038F4A |
    LDX.W Current_Lives,Y         ;$038F4D |
    BEQ CODE_038F54               ;$038F50 |
    BPL CODE_038F57               ;$038F52 |

CODE_038F54:
    STA.W Current_Lives,Y         ;$038F54 |

CODE_038F57:
    LDA.W #$0000                  ;$038F57 |
    LDX.W #$8980                  ;$038F5A |
    JSL.L CODE_FL_03D6B9          ;$038F5D |
    LDA.W #$0000                  ;$038F61 |
    STA.W Helper_Inv_Time,Y       ;$038F64 |

CODE_038F67:
    RTL                           ;$038F67 |
    STA.W $7545,Y                 ;$038F68 |
    STA.W $7541,Y                 ;$038F6B |
    STA.W $74BD,Y                 ;$038F6E |
    LDA.W #$0001                  ;$038F71 |
    STA.W $74CD,Y                 ;$038F74 |
    JSL.L CODE_FL_03ACDE          ;$038F77 |
    LDA.W #$0002                  ;$038F7B |
    STA.W $35E3,Y                 ;$038F7E |
    RTL                           ;$038F81 |
    STA.W $7545,Y                 ;$038F82 |
    STA.W $7541,Y                 ;$038F85 |
    STA.W Obj_VAR2,Y              ;$038F88 |
    STA.W $74BD,Y                 ;$038F8B |
    LDA.W $7495,Y                 ;$038F8E |
    CMP.W #$0004                  ;$038F91 |
    BNE CODE_038FA6               ;$038F94 |
    LDA.W AbilityTable,Y          ;$038F96 |
    CMP.W #$000E                  ;$038F99 |
    BEQ CODE_038FA6               ;$038F9C |
    LDA.W #$0014                  ;$038F9E |
    STA.W Obj_VAR2,Y              ;$038FA1 |
    BNE CODE_038FAC               ;$038FA4 |

CODE_038FA6:
    LDA.W #$0001                  ;$038FA6 |
    STA.W $74CD,Y                 ;$038FA9 |

CODE_038FAC:
    LDA.W #$0002                  ;$038FAC |
    STA.W $35E3,Y                 ;$038FAF |
    RTL                           ;$038FB2 |
    STA.W $7545,Y                 ;$038FB3 |
    STA.W $7541,Y                 ;$038FB6 |
    STA.W $751D,Y                 ;$038FB9 |
    LDA.W #$0022                  ;$038FBC |
    STA.W Obj_VAR4,Y              ;$038FBF |
    LDA.W $368E,Y                 ;$038FC2 |
    AND.W P2_CurrentXDirectionalInput,Y;$038FC5 |
    XBA                           ;$038FC8 |
    TAX                           ;$038FC9 |
    LDA.L DATA8_03B009,X          ;$038FCA |
    AND.W #$FF00                  ;$038FCE |
    BEQ CODE_038FD6               ;$038FD1 |
    STA.W $36FA,Y                 ;$038FD3 |

CODE_038FD6:
    LDA.W #$0004                  ;$038FD6 |
    STA.W $35E3,Y                 ;$038FD9 |
    LDA.W #$0008                  ;$038FDC |
    STA.W $35E7,Y                 ;$038FDF |
    LDA.W #$0002                  ;$038FE2 |
    STA.W $35EB,Y                 ;$038FE5 |
    LDA.W AbilityTable,Y          ;$038FE8 |
    CMP.W #$0007                  ;$038FEB |
    BEQ CODE_038FFA               ;$038FEE |
    LDA.W #$0000                  ;$038FF0 |
    LDX.W #$8954                  ;$038FF3 |
    JSL.L CODE_FL_03D6D2          ;$038FF6 |

CODE_038FFA:
    LDA.W $7435,Y                 ;$038FFA |
    BEQ CODE_03900D               ;$038FFD |
    LDA.W $7AC1                   ;$038FFF |
    BEQ CODE_03900D               ;$039002 |
    LDA.W #$0008                  ;$039004 |
    JSL.L PlaySFX                 ;$039007 |
    LDY.B $39                     ;$03900B |

CODE_03900D:
    RTL                           ;$03900D |
    STA.W $7545,Y                 ;$03900E |
    STA.W Obj_VAR4,Y              ;$039011 |
    STA.W $74B9,Y                 ;$039014 |
    STA.W $74BD,Y                 ;$039017 |
    LDA.W $36FA,Y                 ;$03901A |
    STA.W $33E9,Y                 ;$03901D |
    LDA.W #$0006                  ;$039020 |
    STA.W $35E3,Y                 ;$039023 |
    LDA.W AbilityTable,Y          ;$039026 |
    CMP.W #$000F                  ;$039029 |
    BEQ CODE_039042               ;$03902C |
    LDX.W $7435,Y                 ;$03902E |
    BEQ CODE_039038               ;$039031 |
    CMP.W #$0010                  ;$039033 |
    BEQ CODE_039042               ;$039036 |

CODE_039038:
    LDA.W #$0000                  ;$039038 |
    LDX.W #$88D0                  ;$03903B |
    JSL.L CODE_FL_03D6D2          ;$03903E |

CODE_039042:
    RTL                           ;$039042 |
    STA.W $751D,Y                 ;$039043 |
    LDX.W AbilityTable,Y          ;$039046 |
    CPX.W #$0005                  ;$039049 |
    BNE CODE_039051               ;$03904C |
    STA.W $7519,Y                 ;$03904E |

CODE_039051:
    LDA.W #$0001                  ;$039051 |
    STA.W $74CD,Y                 ;$039054 |
    LDA.W #$0004                  ;$039057 |
    STA.W $74BD,Y                 ;$03905A |
    JSL.L CODE_FL_03C028          ;$03905D |
    LDA.W #$0002                  ;$039061 |
    STA.W $35E3,Y                 ;$039064 |
    LDA.W $7435,Y                 ;$039067 |
    BEQ CODE_03907A               ;$03906A |
    LDA.W $7AC1                   ;$03906C |
    BEQ CODE_03907A               ;$03906F |
    LDA.W #$002D                  ;$039071 |
    JSL.L PlaySFX                 ;$039074 |
    LDY.B $39                     ;$039078 |

CODE_03907A:
    RTL                           ;$03907A |
    STA.W $751D,Y                 ;$03907B |
    LDX.W AbilityTable,Y          ;$03907E |
    CPX.W #$0005                  ;$039081 |
    BNE CODE_039089               ;$039084 |
    STA.W $7519,Y                 ;$039086 |

CODE_039089:
    LDA.W #$0001                  ;$039089 |
    STA.W $74CD,Y                 ;$03908C |
    LDA.W #$0004                  ;$03908F |
    STA.W $74BD,Y                 ;$039092 |
    LDA.W #$0002                  ;$039095 |
    STA.W $35E3,Y                 ;$039098 |
    LDA.W $7435,Y                 ;$03909B |
    BEQ CODE_0390AE               ;$03909E |
    LDA.W $7AC1                   ;$0390A0 |
    BEQ CODE_0390AE               ;$0390A3 |
    LDA.W #$002D                  ;$0390A5 |
    JSL.L PlaySFX                 ;$0390A8 |
    LDY.B $39                     ;$0390AC |

CODE_0390AE:
    RTL                           ;$0390AE |
    STA.W $751D,Y                 ;$0390AF |
    STA.W $74BD,Y                 ;$0390B2 |
    LDA.W #$0001                  ;$0390B5 |
    STA.W $74CD,Y                 ;$0390B8 |
    LDA.W #$0601                  ;$0390BB |
    STA.W $74E9,Y                 ;$0390BE |
    LDA.W #$000A                  ;$0390C1 |
    STA.W $35E3,Y                 ;$0390C4 |
    LDA.W #$0000                  ;$0390C7 |
    LDX.W #$88D0                  ;$0390CA |
    JSL.L CODE_FL_03D6D2          ;$0390CD |
    LDA.W #$002E                  ;$0390D1 |
    JSL.L PlaySFX                 ;$0390D4 |
    LDY.B $39                     ;$0390D8 |
    RTL                           ;$0390DA |
    STA.W $751D,Y                 ;$0390DB |
    STA.W $7541,Y                 ;$0390DE |
    STA.W $74BD,Y                 ;$0390E1 |
    LDX.W AbilityTable,Y          ;$0390E4 |
    CPX.W #$0005                  ;$0390E7 |
    BNE CODE_0390EF               ;$0390EA |
    STA.W $7519,Y                 ;$0390EC |

CODE_0390EF:
    LDA.W #$0002                  ;$0390EF |
    STA.W $35E3,Y                 ;$0390F2 |
    LDA.W $7435,Y                 ;$0390F5 |
    BNE CODE_039130               ;$0390F8 |
    LDA.W AbilityTable,Y          ;$0390FA |
    CMP.W #$0005                  ;$0390FD |
    BEQ CODE_039131               ;$039100 |
    CMP.W #$0007                  ;$039102 |
    BEQ CODE_039135               ;$039105 |
    LDA.W #$0010                  ;$039107 |
    STA.W Obj_VAR4,Y              ;$03910A |
    JSL.L CODE_FL_0399D8          ;$03910D |
    LDA.W #$0201                  ;$039111 |
    LDX.W $7495,Y                 ;$039114 |
    CPX.W $0018                   ;$039117 |
    BNE CODE_039127               ;$03911A |
    LDX.W Obj_VAR2,Y              ;$03911C |
    CPX.W #$00CA                  ;$03911F |
    BEQ CODE_039127               ;$039122 |
    LDA.W #$0001                  ;$039124 |

CODE_039127:
    STA.W $74CD,Y                 ;$039127 |
    LDA.W #$0004                  ;$03912A |
    STA.W $748D,Y                 ;$03912D |

CODE_039130:
    RTL                           ;$039130 |

CODE_039131:
    JSL.L CODE_FL_039A0C          ;$039131 |

CODE_039135:
    RTL                           ;$039135 |
    STA.W $751D,Y                 ;$039136 |
    STA.W $7541,Y                 ;$039139 |
    STA.W $74BD,Y                 ;$03913C |
    LDA.W #$0010                  ;$03913F |
    STA.W Obj_VAR4,Y              ;$039142 |
    JSL.L CODE_FL_0399D8          ;$039145 |
    LDA.W #$0201                  ;$039149 |
    LDX.W $7495,Y                 ;$03914C |
    CPX.W #$001A                  ;$03914F |
    BNE CODE_03915F               ;$039152 |
    LDX.W Obj_VAR2,Y              ;$039154 |
    CPX.W #$00CE                  ;$039157 |
    BEQ CODE_03915F               ;$03915A |
    LDA.W #$0001                  ;$03915C |

CODE_03915F:
    STA.W $74CD,Y                 ;$03915F |
    LDA.W #$0002                  ;$039162 |
    STA.W $35E3,Y                 ;$039165 |
    RTL                           ;$039168 |
    STA.W $751D,Y                 ;$039169 |
    LDA.W #$0001                  ;$03916C |
    STA.W $74CD,Y                 ;$03916F |
    LDA.W #$0002                  ;$039172 |
    STA.W $35E3,Y                 ;$039175 |
    RTL                           ;$039178 |
    LDA.W #$0004                  ;$039179 |
    STA.W $74BD,Y                 ;$03917C |
    LDA.W #$0002                  ;$03917F |
    STA.W $35E3,Y                 ;$039182 |
    RTL                           ;$039185 |
    STA.W $751D,Y                 ;$039186 |
    STA.W $7545,Y                 ;$039189 |
    STA.W $74C1,Y                 ;$03918C |
    LDA.W #$0006                  ;$03918F |
    STA.W Obj_VAR2,Y              ;$039192 |
    LDA.W #$0001                  ;$039195 |
    STA.W $74CD,Y                 ;$039198 |
    LDA.W #$0002                  ;$03919B |
    STA.W $35E3,Y                 ;$03919E |
    RTL                           ;$0391A1 |
    STA.W $751D,Y                 ;$0391A2 |
    STA.W $74BD,Y                 ;$0391A5 |
    LDA.W #$0001                  ;$0391A8 |
    STA.W $74CD,Y                 ;$0391AB |
    LDA.W #$0002                  ;$0391AE |
    STA.W $35E3,Y                 ;$0391B1 |
    LDA.W #$0001                  ;$0391B4 |
    STA.W $7449,Y                 ;$0391B7 |
    RTL                           ;$0391BA |
    STA.W $7545,Y                 ;$0391BB |
    STA.W $751D,Y                 ;$0391BE |
    STA.W Obj_YSpeed,Y            ;$0391C1 |
    STA.W $74BD,Y                 ;$0391C4 |
    LDA.W #$0001                  ;$0391C7 |
    STA.W $7441,Y                 ;$0391CA |
    JSL.L CODE_FL_03ACE9          ;$0391CD |
    LDA.W Obj_XPosition,Y         ;$0391D1 |
    LDX.W #$0018                  ;$0391D4 |
    JSL.L CODE_FL_00A5F7          ;$0391D7 |
    LDY.B $39                     ;$0391DB |
    LDA.W #$000C                  ;$0391DD |
    SEC                           ;$0391E0 |
    SBC.W $32E6                   ;$0391E1 |
    CLC                           ;$0391E4 |
    ADC.W Obj_XPosition,Y         ;$0391E5 |
    STA.W Obj_XPosition,Y         ;$0391E8 |
    LDA.W #$0001                  ;$0391EB |
    STA.W $74CD,Y                 ;$0391EE |
    STA.W $36E2,Y                 ;$0391F1 |
    LDA.W #$0002                  ;$0391F4 |
    STA.W $35E3,Y                 ;$0391F7 |
    RTL                           ;$0391FA |
    STA.W $74C1,Y                 ;$0391FB |
    LDA.W #$0002                  ;$0391FE |
    STA.W $35E3,Y                 ;$039201 |
    LDA.W #$0001                  ;$039204 |
    STA.W $74CD,Y                 ;$039207 |
    RTL                           ;$03920A |
    LDA.W #$0001                  ;$03920B |
    STA.W $74CD,Y                 ;$03920E |
    STA.W $7449,Y                 ;$039211 |
    RTL                           ;$039214 |
    STA.W $74BD,Y                 ;$039215 |
    STA.W $7469,Y                 ;$039218 |
    STA.W $7525,Y                 ;$03921B |
    STA.W $751D,Y                 ;$03921E |
    STA.W $36BE,Y                 ;$039221 |
    LDA.W #$0001                  ;$039224 |
    STA.W $747D,Y                 ;$039227 |
    LDA.W #$0001                  ;$03922A |
    STA.W $7441,Y                 ;$03922D |
    LDX.W $7607,Y                 ;$039230 |
    LDA.L DATA8_039258,X          ;$039233 |
    STA.W $35E3,Y                 ;$039237 |
    JSL.L CODE_FL_03ACDE          ;$03923A |
    JSL.L CODE_FL_02B3F5          ;$03923E |
    LDA.W $7633,Y                 ;$039242 |
    BEQ CODE_039251               ;$039245 |
    LDA.W #$0000                  ;$039247 |
    LDX.W #$89DA                  ;$03924A |
    JSL.L CODE_FL_03D6D2          ;$03924D |

CODE_039251:
    LDA.W #$0001                  ;$039251 |
    STA.W $7449,Y                 ;$039254 |
    RTL                           ;$039257 |

DATA8_039258:
    db $02,$00,$08,$00,$08,$00,$08,$00;$039258 |
    STA.W $7545,Y                 ;$039260 |
    STA.W $74BD,Y                 ;$039263 |
    STA.W $74BD,Y                 ;$039266 |
    STA.W $7465,Y                 ;$039269 |
    STA.W $7461,Y                 ;$03926C |
    STA.W $7469,Y                 ;$03926F |
    LDA.W #$0000                  ;$039272 |
    STA.W $747D,Y                 ;$039275 |
    LDA.W #$0000                  ;$039278 |
    STA.W $35E3,Y                 ;$03927B |
    JSL.L CODE_FL_03ACDE          ;$03927E |
    JSL.L CODE_FL_03AD1A          ;$039282 |
    JSL.L CODE_FL_03AD32          ;$039286 |
    RTL                           ;$03928A |
    STA.W $7541,Y                 ;$03928B |
    STA.W $7545,Y                 ;$03928E |
    STA.W $74BD,Y                 ;$039291 |
    STA.W $7469,Y                 ;$039294 |
    STA.W $7541,Y                 ;$039297 |
    LDA.W AbilityTable,Y          ;$03929A |
    CMP.W #$000C                  ;$03929D |
    BNE CODE_0392AB               ;$0392A0 |
    LDA.W #$0000                  ;$0392A2 |
    STA.W $7509,Y                 ;$0392A5 |
    STA.W $7515,Y                 ;$0392A8 |

CODE_0392AB:
    LDA.W #$0001                  ;$0392AB |
    STA.W $7445,Y                 ;$0392AE |
    STA.W $7441,Y                 ;$0392B1 |
    LDA.W #$0003                  ;$0392B4 |
    STA.W $747D,Y                 ;$0392B7 |
    JSL.L CODE_FL_03CCE4          ;$0392BA |
    LDA.W $7435,Y                 ;$0392BE |
    BNE CODE_0392D8               ;$0392C1 |
    JSL.L CODE_FL_02B3F5          ;$0392C3 |
    LDA.W #$0000                  ;$0392C7 |
    STA.W $748D,Y                 ;$0392CA |
    LDA.W $7465,Y                 ;$0392CD |
    BEQ CODE_0392D8               ;$0392D0 |
    LDA.W #$0002                  ;$0392D2 |
    STA.W $748D,Y                 ;$0392D5 |

CODE_0392D8:
    LDA.W #$0010                  ;$0392D8 |
    STA.W Obj_VAR4,Y              ;$0392DB |
    LDA.W #$0001                  ;$0392DE |
    STA.W $74B5,Y                 ;$0392E1 |
    JSL.L CODE_FL_03AD5F          ;$0392E4 |
    LDA.W #$0002                  ;$0392E8 |
    STA.W $35E3,Y                 ;$0392EB |
    LDX.W #$0033                  ;$0392EE |
    JSL.L CODE_FL_009AEB          ;$0392F1 |
    LDA.W #$0000                  ;$0392F5 |
    LDX.W #$0061                  ;$0392F8 |
    JSL.L CODE_FL_009AEB          ;$0392FB |
    RTL                           ;$0392FF |
    STA.W $7545,Y                 ;$039300 |
    STA.W $74AD,Y                 ;$039303 |
    LDA.W #$0001                  ;$039306 |
    STA.W $74CD,Y                 ;$039309 |
    LDA.W #$000C                  ;$03930C |
    STA.W Obj_VAR5,Y              ;$03930F |
    LDA.W #$0002                  ;$039312 |
    STA.W $35E3,Y                 ;$039315 |
    RTL                           ;$039318 |
    STA.W $7545,Y                 ;$039319 |
    STA.W $74BD,Y                 ;$03931C |
    STA.W $7541,Y                 ;$03931F |
    JSL.L CODE_FL_03ACDE          ;$039322 |
    LDA.W #$0001                  ;$039326 |
    STA.W $7441,Y                 ;$039329 |
    RTL                           ;$03932C |
    STA.W $7571                   ;$03932D |
    STA.W $7545,Y                 ;$039330 |
    STA.W $74BD,Y                 ;$039333 |
    STA.W $7465,Y                 ;$039336 |
    STA.W $7461,Y                 ;$039339 |
    STA.W $7469,Y                 ;$03933C |
    STA.W $36BE,Y                 ;$03933F |
    STA.W $7565                   ;$039342 |
    JSL.L CODE_FL_03AD0A          ;$039345 |
    LDA.W #$0001                  ;$039349 |
    STA.W $747D,Y                 ;$03934C |
    LDA.W #$0000                  ;$03934F |
    STA.W $748D,Y                 ;$039352 |
    LDA.W #$0000                  ;$039355 |
    STA.W $35E3,Y                 ;$039358 |
    JSL.L CODE_FL_03ACE0          ;$03935B |
    JSL.L CODE_FL_03AD1C          ;$03935F |
    JSL.L CODE_FL_03AD34          ;$039363 |
    JSL.L CODE_FL_03D610          ;$039367 |
    LDA.W #$0001                  ;$03936B |
    STA.W $7449,Y                 ;$03936E |
    JSL.L CODE_FL_03973E          ;$039371 |
    JSL.L CODE_FL_03EB98          ;$039375 |
    LDA.W AbilityTable,Y          ;$039379 |
    CMP.W #$000C                  ;$03937C |
    BNE CODE_03938C               ;$03937F |
    LDA.W #$0000                  ;$039381 |
    STA.W $7509,Y                 ;$039384 |
    STA.W $7515,Y                 ;$039387 |
    BRA CODE_03939D               ;$03938A |

CODE_03938C:
    CMP.W #$000B                  ;$03938C |
    BNE CODE_03939D               ;$03938F |
    LDA.W #$0000                  ;$039391 |
    STA.W $7509,Y                 ;$039394 |
    LDA.W #$000A                  ;$039397 |
    STA.W $7515,Y                 ;$03939A |

CODE_03939D:
    RTL                           ;$03939D |
    STA.W $7545,Y                 ;$03939E |
    LDA.W #$0001                  ;$0393A1 |
    STA.W $7455,Y                 ;$0393A4 |
    STA.W $7441,Y                 ;$0393A7 |
    STA.W $7449,Y                 ;$0393AA |
    LDA.W #$0000                  ;$0393AD |
    STA.W $747D,Y                 ;$0393B0 |
    JSL.L CODE_FL_03ACEB          ;$0393B3 |
    LDA.W #$0000                  ;$0393B7 |
    STA.W $35E3,Y                 ;$0393BA |
    LDA.W #$0000                  ;$0393BD |
    LDX.W #$8A2A                  ;$0393C0 |
    JSL.L CODE_FL_03D6D2          ;$0393C3 |
    LDA.W AbilityTable,Y          ;$0393C7 |
    CMP.W #$000B                  ;$0393CA |
    BNE CODE_0393DB               ;$0393CD |
    LDA.W #$0000                  ;$0393CF |
    STA.W $7509,Y                 ;$0393D2 |
    LDA.W #$000A                  ;$0393D5 |
    STA.W $7515,Y                 ;$0393D8 |

CODE_0393DB:
    RTL                           ;$0393DB |

CODE_FL_0393DC:
    STA.W $36E2,Y                 ;$0393DC |
    PHX                           ;$0393DF |
    LDX.W $7501,Y                 ;$0393E0 |
    LDA.L DATA8_039410,X          ;$0393E3 |
    AND.W #$00FF                  ;$0393E7 |
    STA.W $74E5,Y                 ;$0393EA |
    STA.W $7441,Y                 ;$0393ED |
    LDA.W $7491,Y                 ;$0393F0 |
    STA.W $7495,Y                 ;$0393F3 |
    PLA                           ;$0393F6 |
    STA.W $7491,Y                 ;$0393F7 |
    LDA.W #$0000                  ;$0393FA |
    STA.W $74A9,Y                 ;$0393FD |
    LDA.W $7505,Y                 ;$039400 |
    ORA.W #$0001                  ;$039403 |
    STA.W $7505,Y                 ;$039406 |
    LDA.W #$0001                  ;$039409 |
    STA.W $7449,Y                 ;$03940C |
    RTL                           ;$03940F |

DATA8_039410:
    db $02,$03,$04,$04            ;$039410 |

CODE_FL_039414:
    LDA.W #$0000                  ;$039414 |
    STA.W $36E2,Y                 ;$039417 |
    STA.W $74BD,Y                 ;$03941A |
    PHX                           ;$03941D |
    TYX                           ;$03941E |
    INC.W $7441,X                 ;$03941F |
    LDA.W $7491,Y                 ;$039422 |
    STA.W $7495,Y                 ;$039425 |
    PLA                           ;$039428 |
    STA.W $7491,Y                 ;$039429 |
    JSL.L CODE_FL_058151          ;$03942C |
    LDA.W #$0008                  ;$039430 |
    STA.W $35E3,Y                 ;$039433 |
    LDA.W $7505,Y                 ;$039436 |
    ORA.W #$0001                  ;$039439 |
    STA.W $7505,Y                 ;$03943C |
    LDA.W #$0001                  ;$03943F |
    STA.W $7449,Y                 ;$039442 |
    RTL                           ;$039445 |
    JSL.L CODE_FL_03ACDE          ;$039446 |
    LDA.B $39                     ;$03944A |
    EOR.W #$0006                  ;$03944C |
    TAX                           ;$03944F |
    LDA.W Obj_YPosition,Y         ;$039450 |
    SEC                           ;$039453 |
    SBC.W Obj_YPosition,X         ;$039454 |
    CMP.W #$8000                  ;$039457 |
    ROR A                         ;$03945A |
    STA.W $76AF,Y                 ;$03945B |
    LDA.W Obj_XPosition,Y         ;$03945E |
    SEC                           ;$039461 |
    SBC.W Obj_XPosition,X         ;$039462 |
    PHP                           ;$039465 |
    CMP.W #$8000                  ;$039466 |
    ROR A                         ;$039469 |
    EOR.W #$FFFF                  ;$03946A |
    INC A                         ;$03946D |
    STA.B WorkRAM_Start           ;$03946E |
    LDA.W #$4000                  ;$039470 |
    LDX.W #$0008                  ;$039473 |
    PLP                           ;$039476 |
    BPL CODE_03947F               ;$039477 |
    LDA.W #$C000                  ;$039479 |
    LDX.W #$FFF8                  ;$03947C |

CODE_03947F:
    STA.W $768F,Y                 ;$03947F |
    TXA                           ;$039482 |
    CLC                           ;$039483 |
    ADC.B WorkRAM_Start           ;$039484 |
    STA.W $76A7,Y                 ;$039486 |
    LDA.W #$8000                  ;$039489 |
    STA.W $76A3,Y                 ;$03948C |
    STA.W $76AB,Y                 ;$03948F |
    LDA.W $768F,Y                 ;$039492 |
    EOR.W #$8000                  ;$039495 |
    STA.W $36FA,Y                 ;$039498 |
    JSL.L CODE_FL_03AD0A          ;$03949B |
    LDA.W #$0001                  ;$03949F |
    STA.W $7449,Y                 ;$0394A2 |
    STA.W $7455,Y                 ;$0394A5 |
    RTL                           ;$0394A8 |
    JSL.L CODE_FL_03ACDE          ;$0394A9 |
    JSL.L CODE_FL_03AD1A          ;$0394AD |
    JSL.L CODE_FL_03AD32          ;$0394B1 |
    LDA.W #$0000                  ;$0394B5 |
    STA.W $752D,Y                 ;$0394B8 |
    LDX.W $7435,Y                 ;$0394BB |
    BEQ CODE_0394C6               ;$0394BE |
    LDA.W #$0000                  ;$0394C0 |
    STA.W $35FD                   ;$0394C3 |

CODE_0394C6:
    LDA.W #$0001                  ;$0394C6 |
    STA.W $7441,Y                 ;$0394C9 |
    STA.W $7455,Y                 ;$0394CC |
    LDA.W #$0001                  ;$0394CF |
    STA.W $7449,Y                 ;$0394D2 |
    RTL                           ;$0394D5 |
    JSL.L CODE_FL_03ACDE          ;$0394D6 |
    JSL.L CODE_FL_03AD1A          ;$0394DA |
    JSL.L CODE_FL_03AD32          ;$0394DE |
    JSL.L CODE_FL_058151          ;$0394E2 |
    JSL.L CODE_FL_03AD0A          ;$0394E6 |
    LDA.W #$FFFF                  ;$0394EA |
    STA.W $7491,Y                 ;$0394ED |
    LDA.W #$0001                  ;$0394F0 |
    STA.W $7449,Y                 ;$0394F3 |
    STA.W $7455,Y                 ;$0394F6 |
    RTL                           ;$0394F9 |
    STA.W $7571                   ;$0394FA |
    LDA.W #$0100                  ;$0394FD |
    STA.W $74C5,Y                 ;$039500 |
    LDA.W #$000A                  ;$039503 |
    STA.W $35DF,Y                 ;$039506 |
    STA.W $35E3,Y                 ;$039509 |
    LDA.W #$0000                  ;$03950C |
    STA.W $747D,Y                 ;$03950F |
    LDA.W #$0002                  ;$039512 |
    STA.W $35EF,Y                 ;$039515 |
    LDA.W #$0000                  ;$039518 |
    STA.W Helper_Invincible,Y     ;$03951B |
    LDA.W #$0002                  ;$03951E |
    STA.W $35E7,Y                 ;$039521 |
    LDA.W #$0000                  ;$039524 |
    STA.W $35EB,Y                 ;$039527 |
    LDA.W #$0002                  ;$03952A |
    STA.W Helper_Inv_Time,Y       ;$03952D |
    JSL.L CODE_FL_03D6F9          ;$039530 |
    JSL.L CODE_FL_03D703          ;$039534 |
    JSL.L CODE_FL_03D70D          ;$039538 |
    JSL.L CODE_FL_03D610          ;$03953C |
    JSL.L CODE_FL_03973E          ;$039540 |
    LDA.W #$0001                  ;$039544 |
    STA.W $7449,Y                 ;$039547 |
    STA.W $7441,Y                 ;$03954A |
    RTL                           ;$03954D |

CODE_FL_03954E:
    LDA.W $74CD,Y                 ;$03954E |
    SEP #$20                      ;$039551 |
    DEC A                         ;$039553 |
    REP #$20                      ;$039554 |
    BNE CODE_039585               ;$039556 |
    STX.B SNES_WaitForCommand_waitForMessage;$039558 |
    TYX                           ;$03955A |
    XBA                           ;$03955B |
    TAY                           ;$03955C |
    LDA.W #$00C4                  ;$03955D |
    STA.B $16                     ;$039560 |
    LDA.B [SNES_WaitForCommand_waitForMessage],Y;$039562 |
    BEQ CODE_03958D               ;$039564 |
    PHA                           ;$039566 |
    AND.W #$03FF                  ;$039567 |
    CMP.W #$03FF                  ;$03956A |
    BNE CODE_039572               ;$03956D |
    LDA.W #$FFFF                  ;$03956F |

CODE_039572:
    STA.W Obj_Pose,X              ;$039572 |
    INY                           ;$039575 |
    INY                           ;$039576 |
    TYA                           ;$039577 |
    XBA                           ;$039578 |
    STA.B WorkRAM_Start           ;$039579 |
    PLA                           ;$03957B |
    XBA                           ;$03957C |
    AND.W #$00FC                  ;$03957D |
    LSR A                         ;$039580 |
    LSR A                         ;$039581 |
    ADC.B WorkRAM_Start           ;$039582 |
    TXY                           ;$039584 |

CODE_039585:
    STA.W $74CD,Y                 ;$039585 |
    LDX.W #$FFFF                  ;$039588 |
    CLC                           ;$03958B |
    RTL                           ;$03958C |

CODE_03958D:
    TXY                           ;$03958D |
    SEC                           ;$03958E |
    RTL                           ;$03958F |

CODE_FL_039590:
    STX.B WorkRAM_Start           ;$039590 |
    LDA.W $36F6,Y                 ;$039592 |
    ASL A                         ;$039595 |
    TAX                           ;$039596 |
    LDA.W $36FA,Y                 ;$039597 |
    BPL CODE_03959D               ;$03959A |
    INX                           ;$03959C |

CODE_03959D:
    LDA.L DATA8_0395AA,X          ;$03959D |
    AND.W #$00FF                  ;$0395A1 |
    ADC.B WorkRAM_Start           ;$0395A4 |
    STA.W Obj_Pose,Y              ;$0395A6 |
    RTL                           ;$0395A9 |

DATA8_0395AA:
    db $00,$00,$00,$00,$02,$04,$02,$04;$0395AA |
    db $00,$00,$04,$02,$04,$02,$00,$00;$0395B2 |

CODE_FL_0395BA:
    STA.B SNES_WaitForCommand_waitForMessage;$0395BA |
    LDA.W #$00C4                  ;$0395BC |
    STA.B $16                     ;$0395BF |
    LDA.W $7509,Y                 ;$0395C1 |
    CMP.W $36FA,Y                 ;$0395C4 |
    BEQ CODE_0395CB               ;$0395C7 |
    STX.B SNES_WaitForCommand_waitForMessage;$0395C9 |

CODE_0395CB:
    TYX                           ;$0395CB |
    LDA.W $74CD,X                 ;$0395CC |
    SEP #$20                      ;$0395CF |
    DEC A                         ;$0395D1 |
    REP #$20                      ;$0395D2 |
    BNE CODE_0395F1               ;$0395D4 |
    CLC                           ;$0395D6 |
    ADC.W #$0200                  ;$0395D7 |
    STA.B WorkRAM_Start           ;$0395DA |
    XBA                           ;$0395DC |
    TAY                           ;$0395DD |
    LDA.B [SNES_WaitForCommand_waitForMessage],Y;$0395DE |
    BNE CODE_0395E9               ;$0395E0 |
    LDY.W #$0000                  ;$0395E2 |
    STA.B WorkRAM_Start           ;$0395E5 |
    LDA.B [SNES_WaitForCommand_waitForMessage],Y;$0395E7 |

CODE_0395E9:
    XBA                           ;$0395E9 |
    AND.W #$00FC                  ;$0395EA |
    LSR A                         ;$0395ED |
    LSR A                         ;$0395EE |
    ORA.B WorkRAM_Start           ;$0395EF |

CODE_0395F1:
    STA.W $74CD,X                 ;$0395F1 |
    AND.W #$FF00                  ;$0395F4 |
    XBA                           ;$0395F7 |
    TAY                           ;$0395F8 |
    LDA.B [SNES_WaitForCommand_waitForMessage],Y;$0395F9 |
    AND.W #$03FF                  ;$0395FB |
    CMP.W #$03FF                  ;$0395FE |
    BNE CODE_039606               ;$039601 |
    LDA.W #$FFFF                  ;$039603 |

CODE_039606:
    STA.W Obj_Pose,X              ;$039606 |
    TXY                           ;$039609 |
    RTL                           ;$03960A |

CODE_FL_03960B:
    LDA.W $74CD,Y                 ;$03960B |
    SEP #$20                      ;$03960E |
    DEC A                         ;$039610 |
    REP #$20                      ;$039611 |
    BNE CODE_039645               ;$039613 |
    STX.B SNES_WaitForCommand_waitForMessage;$039615 |
    TYX                           ;$039617 |
    XBA                           ;$039618 |
    TAY                           ;$039619 |
    LDA.W #$00C4                  ;$03961A |
    STA.B $16                     ;$03961D |
    LDA.B [SNES_WaitForCommand_waitForMessage],Y;$03961F |
    BNE CODE_039626               ;$039621 |
    TAY                           ;$039623 |
    LDA.B [SNES_WaitForCommand_waitForMessage],Y;$039624 |

CODE_039626:
    PHA                           ;$039626 |
    AND.W #$03FF                  ;$039627 |
    CMP.W #$03FF                  ;$03962A |
    BNE CODE_039632               ;$03962D |
    LDA.W #$FFFF                  ;$03962F |

CODE_039632:
    STA.W Obj_Pose,X              ;$039632 |
    INY                           ;$039635 |
    INY                           ;$039636 |
    TYA                           ;$039637 |
    XBA                           ;$039638 |
    STA.B WorkRAM_Start           ;$039639 |
    PLA                           ;$03963B |
    XBA                           ;$03963C |
    AND.W #$00FC                  ;$03963D |
    LSR A                         ;$039640 |
    LSR A                         ;$039641 |
    ADC.B WorkRAM_Start           ;$039642 |
    TXY                           ;$039644 |

CODE_039645:
    STA.W $74CD,Y                 ;$039645 |
    RTL                           ;$039648 |

CODE_JL_039649:
    LDA.W $74CD,Y                 ;$039649 |
    SEP #$20                      ;$03964C |
    DEC A                         ;$03964E |
    REP #$20                      ;$03964F |
    BNE CODE_03967F               ;$039651 |
    XBA                           ;$039653 |
    TAY                           ;$039654 |
    LDA.L UNREACH_C407D2,X        ;$039655 |
    STA.B SNES_WaitForCommand_waitForMessage;$039659 |
    LDA.W #$00C4                  ;$03965B |
    STA.B $16                     ;$03965E |
    LDA.B [SNES_WaitForCommand_waitForMessage],Y;$039660 |
    BNE CODE_039669               ;$039662 |
    LDY.W #$0000                  ;$039664 |
    LDA.B [SNES_WaitForCommand_waitForMessage],Y;$039667 |

CODE_039669:
    PHA                           ;$039669 |
    INY                           ;$03966A |
    INY                           ;$03966B |
    STY.B WorkRAM_Start           ;$03966C |
    LDY.B $39                     ;$03966E |
    AND.W #$03FF                  ;$039670 |
    STA.W Obj_Pose,Y              ;$039673 |
    PLA                           ;$039676 |
    AND.W #$FC00                  ;$039677 |
    LSR A                         ;$03967A |
    LSR A                         ;$03967B |
    ORA.B WorkRAM_Start           ;$03967C |
    XBA                           ;$03967E |

CODE_03967F:
    STA.W $74CD,Y                 ;$03967F |
    RTL                           ;$039682 |

CODE_JL_039683:
    LDA.W $74CD,Y                 ;$039683 |
    SEP #$20                      ;$039686 |
    DEC A                         ;$039688 |
    REP #$20                      ;$039689 |
    BNE CODE_0396C0               ;$03968B |
    XBA                           ;$03968D |
    TAY                           ;$03968E |
    LDA.L UNREACH_C40800,X        ;$03968F |
    STA.B SNES_WaitForCommand_waitForMessage;$039693 |
    LDA.W #$00C4                  ;$039695 |
    STA.B $16                     ;$039698 |
    CPY.W #$0004                  ;$03969A |
    BPL CODE_0396A8               ;$03969D |
    LDY.W #$0000                  ;$03969F |
    LDA.B [SNES_WaitForCommand_waitForMessage],Y;$0396A2 |
    AND.W #$00FF                  ;$0396A4 |
    TAY                           ;$0396A7 |

CODE_0396A8:
    DEY                           ;$0396A8 |
    DEY                           ;$0396A9 |
    LDA.B [SNES_WaitForCommand_waitForMessage],Y;$0396AA |
    PHA                           ;$0396AC |
    STY.B WorkRAM_Start           ;$0396AD |
    LDY.B $39                     ;$0396AF |
    AND.W #$03FF                  ;$0396B1 |
    STA.W Obj_Pose,Y              ;$0396B4 |
    PLA                           ;$0396B7 |
    AND.W #$FC00                  ;$0396B8 |
    LSR A                         ;$0396BB |
    LSR A                         ;$0396BC |
    ORA.B WorkRAM_Start           ;$0396BD |
    XBA                           ;$0396BF |

CODE_0396C0:
    STA.W $74CD,Y                 ;$0396C0 |
    RTL                           ;$0396C3 |

CODE_FL_0396C4:
    LDA.W $75D7,Y                 ;$0396C4 |
    SEP #$20                      ;$0396C7 |
    DEC A                         ;$0396C9 |
    REP #$20                      ;$0396CA |
    BNE CODE_03970F               ;$0396CC |
    XBA                           ;$0396CE |
    STA.B WorkRAM_Start           ;$0396CF |
    LDA.L DATA8_C4107A,X          ;$0396D1 |
    STA.B SNES_WaitForCommand_waitForMessage;$0396D5 |
    LDA.W #$00C4                  ;$0396D7 |
    STA.B $16                     ;$0396DA |
    TYX                           ;$0396DC |
    LDA.W AbilityTable,Y          ;$0396DD |
    DEC A                         ;$0396E0 |
    ASL A                         ;$0396E1 |
    TAY                           ;$0396E2 |
    LDA.B [SNES_WaitForCommand_waitForMessage],Y;$0396E3 |
    STA.B SNES_WaitForCommand_waitForMessage;$0396E5 |
    LDY.B WorkRAM_Start           ;$0396E7 |
    LDA.B [SNES_WaitForCommand_waitForMessage],Y;$0396E9 |
    BNE CODE_0396F0               ;$0396EB |
    TAY                           ;$0396ED |
    LDA.B [SNES_WaitForCommand_waitForMessage],Y;$0396EE |

CODE_0396F0:
    PHA                           ;$0396F0 |
    AND.W #$03FF                  ;$0396F1 |
    CMP.W #$03FF                  ;$0396F4 |
    BNE CODE_0396FC               ;$0396F7 |
    LDA.W #$FFFF                  ;$0396F9 |

CODE_0396FC:
    STA.W Obj_Pose,X              ;$0396FC |
    INY                           ;$0396FF |
    INY                           ;$039700 |
    TYA                           ;$039701 |
    XBA                           ;$039702 |
    STA.B WorkRAM_Start           ;$039703 |
    PLA                           ;$039705 |
    XBA                           ;$039706 |
    AND.W #$00FC                  ;$039707 |
    LSR A                         ;$03970A |
    LSR A                         ;$03970B |
    ADC.B WorkRAM_Start           ;$03970C |
    TXY                           ;$03970E |

CODE_03970F:
    STA.W $75D7,Y                 ;$03970F |
    RTL                           ;$039712 |
    JSL.L AS_ReadByte_L           ;$039713 |
    TAX                           ;$039717 |
    JSL.L AS_ReadByte_L           ;$039718 |
    LDY.B $39                     ;$03971C |
    STA.W $751D,Y                 ;$03971E |
    LDA.L UNREACH_C46315,X        ;$039721 |
    AND.W #$00FF                  ;$039725 |
    STA.W $7525,Y                 ;$039728 |
    LDA.W $36FA,Y                 ;$03972B |
    STA.W $7529,Y                 ;$03972E |
    RTL                           ;$039731 |
    LDX.W ObjCurrent              ;$039732 |
    LDA.W Obj_VAR1,X              ;$039735 |
    ASL A                         ;$039738 |
    LDA.W #$0000                  ;$039739 |
    ROL A                         ;$03973C |
    RTL                           ;$03973D |

CODE_FL_03973E:
    LDX.B $39                     ;$03973E |

CODE_FL_039740:
    CPX.W #$0002                  ;$039740 |
    BNE CODE_03978B               ;$039743 |
    LDX.W #$0006                  ;$039745 |

CODE_039748:
    LDA.W Obj_Category,X          ;$039748 |
    BMI CODE_039759               ;$03974B |
    AND.W #$4FFF                  ;$03974D |
    CMP.W #$0007                  ;$039750 |
    BEQ CODE_039759               ;$039753 |
    JSL.L DestroyObject_L         ;$039755 |

CODE_039759:
    INX                           ;$039759 |
    INX                           ;$03975A |
    CPX.W #$000E                  ;$03975B |
    BCC CODE_039748               ;$03975E |
    LDX.W #$0040                  ;$039760 |

CODE_039763:
    LDA.W Obj_Category,X          ;$039763 |
    BMI CODE_039781               ;$039766 |
    AND.W #$4FFF                  ;$039768 |
    CMP.W #$006D                  ;$03976B |
    BCC CODE_039781               ;$03976E |
    CMP.W #$0082                  ;$039770 |
    BCS CODE_039781               ;$039773 |
    LDA.W Obj_VAR2,X              ;$039775 |
    CMP.W #$0002                  ;$039778 |
    BNE CODE_039781               ;$03977B |
    JSL.L DestroyObject_L         ;$03977D |

CODE_039781:
    INX                           ;$039781 |
    INX                           ;$039782 |
    CPX.W #$007A                  ;$039783 |
    BCC CODE_039763               ;$039786 |
    LDY.B $39                     ;$039788 |
    RTL                           ;$03978A |

CODE_03978B:
    LDX.W #$000E                  ;$03978B |

CODE_03978E:
    LDA.W Obj_Category,X          ;$03978E |
    BMI CODE_03979F               ;$039791 |
    AND.W #$4FFF                  ;$039793 |
    CMP.W #$0007                  ;$039796 |
    BEQ CODE_03979F               ;$039799 |
    JSL.L DestroyObject_L         ;$03979B |

CODE_03979F:
    INX                           ;$03979F |
    INX                           ;$0397A0 |
    CPX.W #$0016                  ;$0397A1 |
    BCC CODE_03978E               ;$0397A4 |
    LDX.W #$0040                  ;$0397A6 |

CODE_0397A9:
    LDA.W Obj_Category,X          ;$0397A9 |
    BMI CODE_0397C7               ;$0397AC |
    AND.W #$4FFF                  ;$0397AE |
    CMP.W #$006D                  ;$0397B1 |
    BCC CODE_0397C7               ;$0397B4 |
    CMP.W #$0082                  ;$0397B6 |
    BCS CODE_0397C7               ;$0397B9 |
    LDA.W Obj_VAR2,X              ;$0397BB |
    CMP.W #$0004                  ;$0397BE |
    BNE CODE_0397C7               ;$0397C1 |
    JSL.L DestroyObject_L         ;$0397C3 |

CODE_0397C7:
    INX                           ;$0397C7 |
    INX                           ;$0397C8 |
    CPX.W #$007A                  ;$0397C9 |
    BCC CODE_0397A9               ;$0397CC |
    LDY.B $39                     ;$0397CE |
    RTL                           ;$0397D0 |

CODE_FL_0397D1:
    LDY.B $39                     ;$0397D1 |
    CPY.W #$0002                  ;$0397D3 |
    BNE CODE_0397F6               ;$0397D6 |
    LDX.W #$0006                  ;$0397D8 |

CODE_0397DB:
    LDA.W Obj_Category,X          ;$0397DB |
    BMI CODE_0397EC               ;$0397DE |
    AND.W #$4FFF                  ;$0397E0 |
    CMP.W #$0006                  ;$0397E3 |
    BNE CODE_0397EC               ;$0397E6 |
    JSL.L DestroyObject_L         ;$0397E8 |

CODE_0397EC:
    INX                           ;$0397EC |
    INX                           ;$0397ED |
    CPX.W #$000E                  ;$0397EE |
    BCC CODE_0397DB               ;$0397F1 |
    LDY.B $39                     ;$0397F3 |
    RTL                           ;$0397F5 |

CODE_0397F6:
    LDX.W #$000E                  ;$0397F6 |

CODE_0397F9:
    LDA.W Obj_Category,X          ;$0397F9 |
    BMI CODE_03980A               ;$0397FC |
    AND.W #$4FFF                  ;$0397FE |
    CMP.W #$0006                  ;$039801 |
    BNE CODE_03980A               ;$039804 |
    JSL.L DestroyObject_L         ;$039806 |

CODE_03980A:
    INX                           ;$03980A |
    INX                           ;$03980B |
    CPX.W #$0016                  ;$03980C |
    BCC CODE_0397F9               ;$03980F |
    LDY.B $39                     ;$039811 |
    RTL                           ;$039813 |

CODE_FL_039814:
    PHX                           ;$039814 |
    PHY                           ;$039815 |
    LDA.W #$0001                  ;$039816 |
    STA.W ObjVar3_Temp            ;$039819 |
    ASL A                         ;$03981C |
    STA.W ObjVar4_Temp            ;$03981D |
    LDX.B $39                     ;$039820 |
    STX.W ObjVar2_Temp            ;$039822 |
    LDA.L LOOSE_OP_03985C,X       ;$039825 |
    STA.W ObjSlotMinimum          ;$039829 |
    LDA.L DATA8_039860,X          ;$03982C |
    STA.W ObjSlotMaximum          ;$039830 |
    STZ.W ObjVar0_Temp            ;$039833 |
    LDA.W $36FA,Y                 ;$039836 |
    STA.W ObjVar1_Temp            ;$039839 |
    PLY                           ;$03983C |
    PLX                           ;$03983D |
    LDA.W #$0005                  ;$03983E |
    JSL.L CreateNewObject         ;$039841 |
    CMP.W #$FFFF                  ;$039845 |
    BEQ CODE_03985D               ;$039848 |
    TAX                           ;$03984A |
    LDA.W $76D1                   ;$03984B |
    STA.W $76D1,X                 ;$03984E |
    LDA.W $76D3                   ;$039851 |
    STA.W $76CF,X                 ;$039854 |
    LDA.W $76D5                   ;$039857 |
    STA.W $76CD,X                 ;$03985A |

CODE_03985D:
    RTL                           ;$03985D |
    db $06,$00                    ;$03985E |

DATA8_039860:
    db $0E,$00,$0E,$00,$16,$00    ;$039860 |
    JSL.L AS_ReadWord_L           ;$039866 |
    STA.W $76D1                   ;$03986A |
    JSL.L AS_ReadWord_L           ;$03986D |
    STA.W $76D3                   ;$039871 |
    JSL.L AS_ReadWord_L           ;$039874 |
    STA.W $76D5                   ;$039878 |
    JSL.L AS_ReadWord_L           ;$03987B |

CODE_FL_03987F:
    STA.W ObjVar3_Temp            ;$03987F |
    LDX.B $39                     ;$039882 |
    BEQ CODE_03988B               ;$039884 |
    CPX.W #$0006                  ;$039886 |
    BCC CODE_03988F               ;$039889 |

CODE_03988B:
    LDA.W Obj_VAR2,X              ;$03988B |
    TAX                           ;$03988E |

CODE_03988F:
    LDY.W Obj_YPositionMirror,X   ;$03988F |
    STZ.W ObjVar0_Temp            ;$039892 |
    LDA.W $36FA,X                 ;$039895 |
    STA.W ObjVar1_Temp            ;$039898 |
    STX.W ObjVar2_Temp            ;$03989B |
    LDA.W ObjVar3_Temp            ;$03989E |
    ASL A                         ;$0398A1 |
    STA.W ObjVar4_Temp            ;$0398A2 |
    LDA.L LOOSE_OP_0398D9,X       ;$0398A5 |
    STA.W ObjSlotMinimum          ;$0398A9 |
    LDA.L DATA8_0398DD,X          ;$0398AC |
    STA.W ObjSlotMaximum          ;$0398B0 |
    LDA.W Obj_XPositionMirror,X   ;$0398B3 |
    TAX                           ;$0398B6 |
    LDA.W #$0005                  ;$0398B7 |
    JSL.L CreateNewObject         ;$0398BA |
    CMP.W #$FFFF                  ;$0398BE |
    SEC                           ;$0398C1 |
    BEQ CODE_0398D8               ;$0398C2 |
    TAX                           ;$0398C4 |
    LDA.W $76D1                   ;$0398C5 |
    STA.W $76D1,X                 ;$0398C8 |
    LDA.W $76D3                   ;$0398CB |
    STA.W $76E1,X                 ;$0398CE |
    LDA.W $76D5                   ;$0398D1 |
    STA.W $76F1,X                 ;$0398D4 |
    CLC                           ;$0398D7 |

CODE_0398D8:
    LDY.B $39                     ;$0398D8 |
    RTL                           ;$0398DA |
    db $06,$00                    ;$0398DB |

DATA8_0398DD:
    db $0E,$00,$0E,$00,$16,$00    ;$0398DD |

CODE_FL_0398E3:
    STA.W ObjVar3_Temp            ;$0398E3 |
    LDX.B $39                     ;$0398E6 |
    CPX.W #$0006                  ;$0398E8 |
    BCC CODE_0398F1               ;$0398EB |
    LDA.W Obj_VAR2,X              ;$0398ED |
    TAX                           ;$0398F0 |

CODE_0398F1:
    LDY.W Obj_YPositionMirror,X   ;$0398F1 |
    STZ.W ObjVar0_Temp            ;$0398F4 |
    LDA.W $36FA,X                 ;$0398F7 |
    STA.W ObjVar1_Temp            ;$0398FA |
    STX.W ObjVar2_Temp            ;$0398FD |
    LDA.W ObjVar3_Temp            ;$039900 |
    ASL A                         ;$039903 |
    STA.W ObjVar4_Temp            ;$039904 |
    LDA.W Obj_XPositionMirror,X   ;$039907 |
    TAX                           ;$03990A |
    LDA.W #$0005                  ;$03990B |
    JSL.L CreateNewObject         ;$03990E |
    CMP.W #$FFFF                  ;$039912 |
    BEQ CODE_03992A               ;$039915 |
    TAX                           ;$039917 |
    LDA.W $76D1                   ;$039918 |
    STA.W $76D1,X                 ;$03991B |
    LDA.W $76D3                   ;$03991E |
    STA.W $76E1,X                 ;$039921 |
    LDA.W $76D5                   ;$039924 |
    STA.W $76F1,X                 ;$039927 |

CODE_03992A:
    LDY.B $39                     ;$03992A |
    RTL                           ;$03992C |

CODE_FL_03992D:
    CMP.W #$0000                  ;$03992D |
    BEQ CODE_039944               ;$039930 |
    CMP.W #$0014                  ;$039932 |
    BCS CODE_039944               ;$039935 |
    LDX.W Current_SubGame         ;$039937 |
    CPX.W #$0002                  ;$03993A |
    BEQ CODE_039944               ;$03993D |
    LDY.W $6240                   ;$03993F |
    BMI CODE_FL_039946            ;$039942 |

CODE_039944:
    SEC                           ;$039944 |
    RTL                           ;$039945 |

CODE_FL_039946:
    STA.W ObjVar0_Temp            ;$039946 |
    STZ.W ObjVar1_Temp            ;$039949 |
    STZ.W ObjVar2_Temp            ;$03994C |
    STZ.W ObjVar3_Temp            ;$03994F |
    STZ.W ObjVar4_Temp            ;$039952 |
    LDA.W #$0004                  ;$039955 |
    STA.W ObjSlotMinimum          ;$039958 |
    LDA.W #$0006                  ;$03995B |
    STA.W ObjSlotMaximum          ;$03995E |
    LDY.B $2C                     ;$039961 |
    LDX.B $2A                     ;$039963 |
    LDA.W #$0002                  ;$039965 |
    JML.L CreateNewObject         ;$039968 |

CODE_FL_03996C:
    CMP.W #$0000                  ;$03996C |
    BEQ CODE_039983               ;$03996F |
    CMP.W #$0014                  ;$039971 |
    BCS CODE_039983               ;$039974 |
    LDX.W Current_SubGame         ;$039976 |
    CPX.W #$0002                  ;$039979 |
    BEQ CODE_039983               ;$03997C |
    LDY.W $6240                   ;$03997E |
    BMI CODE_039985               ;$039981 |

CODE_039983:
    SEC                           ;$039983 |
    RTL                           ;$039984 |

CODE_039985:
    STA.W ObjVar0_Temp            ;$039985 |
    STZ.W ObjVar1_Temp            ;$039988 |
    STZ.W ObjVar2_Temp            ;$03998B |
    STZ.W ObjVar3_Temp            ;$03998E |
    STZ.W ObjVar4_Temp            ;$039991 |
    LDA.W #$0004                  ;$039994 |
    STA.W ObjSlotMinimum          ;$039997 |
    LDA.W #$0006                  ;$03999A |
    STA.W ObjSlotMaximum          ;$03999D |
    LDY.B $2C                     ;$0399A0 |
    LDX.B $2A                     ;$0399A2 |
    LDA.W #$0003                  ;$0399A4 |
    JML.L CreateNewObject         ;$0399A7 |

CODE_FL_0399AB:
    LDA.W #$FFFF                  ;$0399AB |
    STA.W $7589                   ;$0399AE |
    STA.W $758B                   ;$0399B1 |
    STA.W $758D                   ;$0399B4 |
    STA.W $758F                   ;$0399B7 |
    RTL                           ;$0399BA |

CODE_FL_0399BB:
    LDX.W #$0006                  ;$0399BB |

CODE_0399BE:
    LDA.W $7589,X                 ;$0399BE |
    BPL CODE_0399D3               ;$0399C1 |
    PHX                           ;$0399C3 |
    LDA.W $36FA,Y                 ;$0399C4 |
    STA.W ObjVar1_Temp            ;$0399C7 |
    TXA                           ;$0399CA |
    LDX.W #$004F                  ;$0399CB |
    JSL.L CODE_FL_009AEB          ;$0399CE |
    PLX                           ;$0399D2 |

CODE_0399D3:
    DEX                           ;$0399D3 |
    DEX                           ;$0399D4 |
    BPL CODE_0399BE               ;$0399D5 |
    RTL                           ;$0399D7 |

CODE_FL_0399D8:
    LDX.W $7547                   ;$0399D8 |
    LDA.L DATA8_0399F9,X          ;$0399DB |
    AND.W #$00FF                  ;$0399DF |
    TAX                           ;$0399E2 |
    LDA.L DATA8_039A06,X          ;$0399E3 |
    STA.W $6BEA                   ;$0399E7 |
    INC.W $7547                   ;$0399EA |
    LDA.W #$000C                  ;$0399ED |
    CMP.W $7547                   ;$0399F0 |
    BCS CODE_0399F8               ;$0399F3 |
    STA.W $7547                   ;$0399F5 |

CODE_0399F8:
    RTL                           ;$0399F8 |

DATA8_0399F9:
    db $00,$00,$00,$00,$00,$00,$02,$02;$0399F9 |
    db $02,$02,$02,$02,$04        ;$039A01 |

DATA8_039A06:
    db $10,$FE,$30,$FE,$60,$FE    ;$039A06 |

CODE_FL_039A0C:
    LDX.W $7547                   ;$039A0C |
    LDA.L DATA8_039A2D,X          ;$039A0F |
    AND.W #$00FF                  ;$039A13 |
    TAX                           ;$039A16 |
    LDA.L DATA8_039A3A,X          ;$039A17 |
    STA.W $6BEA                   ;$039A1B |
    INC.W $7547                   ;$039A1E |
    LDA.W #$000C                  ;$039A21 |
    CMP.W $7547                   ;$039A24 |
    BCS CODE_039A2C               ;$039A27 |
    STA.W $7547                   ;$039A29 |

CODE_039A2C:
    RTL                           ;$039A2C |

DATA8_039A2D:
    db $00,$00,$00,$00,$00,$00,$02,$02;$039A2D |
    db $02,$02,$02,$02,$04        ;$039A35 |

DATA8_039A3A:
    db $18,$FD,$48,$FD,$90,$FD    ;$039A3A |

CODE_FL_039A40:
    LDA.W $7491,Y                 ;$039A40 |
    CMP.W #$0044                  ;$039A43 |
    SEC                           ;$039A46 |
    BEQ CODE_039A78               ;$039A47 |
    CMP.W #$0026                  ;$039A49 |
    SEC                           ;$039A4C |
    BEQ CODE_039A78               ;$039A4D |
    LDA.W $36EC                   ;$039A4F |
    AND.W $36EE                   ;$039A52 |
    SEC                           ;$039A55 |
    BEQ CODE_039A78               ;$039A56 |
    LDY.B $39                     ;$039A58 |
    LDX.W $7549,Y                 ;$039A5A |
    LDA.L DATA8_039A83,X          ;$039A5D |
    TAX                           ;$039A61 |
    LDA.W #$0004                  ;$039A62 |
    JSL.L CODE_FL_039C2D          ;$039A65 |
    BCS CODE_039A78               ;$039A69 |
    LDA.W #$0007                  ;$039A6B |
    LDX.W #$000D                  ;$039A6E |
    LDY.W #$0000                  ;$039A71 |
    JSL.L CODE_FL_039C10          ;$039A74 |

CODE_039A78:
    LDA.W #$0000                  ;$039A78 |
    ROL A                         ;$039A7B |
    EOR.W #$0001                  ;$039A7C |
    STA.W $7563                   ;$039A7F |
    RTL                           ;$039A82 |

DATA8_039A83:
    db $00,$00,$04,$00            ;$039A83 |

CODE_FL_039A87:
    LDA.W $75CD                   ;$039A87 |
    ORA.W $75CF                   ;$039A8A |
    BNE CODE_039AEF               ;$039A8D |
    LDA.W Intangible_to_items     ;$039A8F |
    ORA.W $744D                   ;$039A92 |
    BNE CODE_039AEF               ;$039A95 |
    LDA.W $7571                   ;$039A97 |
    BEQ CODE_039AEF               ;$039A9A |
    LDA.W Wheelie_Rider           ;$039A9C |
    ORA.W Shooting_State          ;$039A9F |
    BNE CODE_039AEF               ;$039AA2 |
    LDY.W #$0002                  ;$039AA4 |

CODE_039AA7:
    LDA.W $7491,Y                 ;$039AA7 |
    BMI CODE_039AEF               ;$039AAA |
    CMP.W #$0032                  ;$039AAC |
    BEQ CODE_039AEF               ;$039AAF |
    CMP.W #$004E                  ;$039AB1 |
    BEQ CODE_039AEF               ;$039AB4 |
    CMP.W #$0030                  ;$039AB6 |
    BEQ CODE_039AEF               ;$039AB9 |
    CMP.W #$0044                  ;$039ABB |
    BEQ CODE_039AEF               ;$039ABE |
    CMP.W #$002C                  ;$039AC0 |
    BEQ CODE_039AEF               ;$039AC3 |
    CMP.W #$0028                  ;$039AC5 |
    BEQ CODE_039AEF               ;$039AC8 |
    CMP.W #$002A                  ;$039ACA |
    BEQ CODE_039AEF               ;$039ACD |
    CMP.W #$0026                  ;$039ACF |
    BEQ CODE_039AEF               ;$039AD2 |
    CMP.W #$001E                  ;$039AD4 |
    BEQ CODE_039AEF               ;$039AD7 |
    CMP.W #$0040                  ;$039AD9 |
    BEQ CODE_039AEF               ;$039ADC |
    INY                           ;$039ADE |
    INY                           ;$039ADF |
    CPY.W #$0006                  ;$039AE0 |
    BCC CODE_039AA7               ;$039AE3 |
    JSL.L CODE_FL_039AF2          ;$039AE5 |
    BCS CODE_039AEF               ;$039AE9 |
    JSL.L CODE_FL_039B13          ;$039AEB |

CODE_039AEF:
    LDY.B $39                     ;$039AEF |
    RTL                           ;$039AF1 |

CODE_FL_039AF2:
    LDY.B $39                     ;$039AF2 |
    LDX.W $7549,Y                 ;$039AF4 |
    LDA.L DATA8_039A83,X          ;$039AF7 |
    TAX                           ;$039AFB |
    LDA.W #$0004                  ;$039AFC |
    JSL.L CODE_FL_039C2D          ;$039AFF |
    BCS CODE_039B12               ;$039B03 |
    LDA.W #$0007                  ;$039B05 |
    LDX.W #$000D                  ;$039B08 |
    LDY.W #$0000                  ;$039B0B |
    JSL.L CODE_FL_039C10          ;$039B0E |

CODE_039B12:
    RTL                           ;$039B12 |

CODE_FL_039B13:
    LDA.B $39                     ;$039B13 |
    EOR.W #$0006                  ;$039B15 |
    TAX                           ;$039B18 |
    LDA.W #$8B22                  ;$039B19 |
    STA.W Obj_TickCallbackAddr,X  ;$039B1C |
    LDA.W #$0002                  ;$039B1F |
    STA.W Obj_TickCallbackBank,X  ;$039B22 |
    LDY.B $39                     ;$039B25 |
    LDA.W #$8AA8                  ;$039B27 |
    STA.W Obj_TickCallbackAddr,Y  ;$039B2A |
    LDA.W #$0004                  ;$039B2D |
    STA.W Obj_TickCallbackBank,Y  ;$039B30 |
    JSL.L CODE_FL_00A331          ;$039B33 |
    LDA.B $39                     ;$039B37 |
    EOR.W #$0006                  ;$039B39 |
    TAX                           ;$039B3C |
    JSL.L UnfreezeObject          ;$039B3D |
    RTL                           ;$039B41 |

CODE_FL_039B42:
    TYA                           ;$039B42 |
    EOR.W #$0006                  ;$039B43 |
    TAX                           ;$039B46 |
    LDA.W $7491,Y                 ;$039B47 |
    CMP.W #$0026                  ;$039B4A |
    BEQ CODE_039B6F               ;$039B4D |
    LDA.W $7491,X                 ;$039B4F |
    CMP.W #$0032                  ;$039B52 |
    BEQ CODE_039B6F               ;$039B55 |
    LDA.W $748D,X                 ;$039B57 |
    CMP.W #$0004                  ;$039B5A |
    BEQ CODE_039B6F               ;$039B5D |
    LDA.W $7491,X                 ;$039B5F |
    CMP.W #$0032                  ;$039B62 |
    BEQ CODE_039B6F               ;$039B65 |
    LDA.W $7567                   ;$039B67 |
    BEQ CODE_039B73               ;$039B6A |
    DEC.W $7567                   ;$039B6C |

CODE_039B6F:
    STZ.W $7565                   ;$039B6F |
    RTL                           ;$039B72 |

CODE_039B73:
    LDA.W #$0010                  ;$039B73 |
    LDX.W #$0000                  ;$039B76 |
    JSL.L CODE_FL_039C2D          ;$039B79 |
    BCS CODE_039B89               ;$039B7D |
    LDX.W #$000D                  ;$039B7F |
    LDY.W #$0000                  ;$039B82 |
    JSL.L CODE_FL_039C10          ;$039B85 |

CODE_039B89:
    LDA.W #$0000                  ;$039B89 |
    ROL A                         ;$039B8C |
    EOR.W #$0001                  ;$039B8D |
    STA.W $7565                   ;$039B90 |
    LDY.B $39                     ;$039B93 |
    RTL                           ;$039B95 |

CODE_FL_039B96:
    LDA.W Kirby_Ability           ;$039B96 |
    CMP.W #$0007                  ;$039B99 |
    SEC                           ;$039B9C |
    BEQ CODE_039BCC               ;$039B9D |
    CMP.W #$0005                  ;$039B9F |
    SEC                           ;$039BA2 |
    BEQ CODE_039BCC               ;$039BA3 |
    LDA.W $7493                   ;$039BA5 |
    CMP.W #$0018                  ;$039BA8 |
    SEC                           ;$039BAB |
    BNE CODE_039BCC               ;$039BAC |
    LDA.W #$000D                  ;$039BAE |
    LDX.W #$000C                  ;$039BB1 |
    JSL.L CODE_FL_039C2D          ;$039BB4 |
    BCS CODE_039BCC               ;$039BB8 |
    LDY.W #$FFF4                  ;$039BBA |
    LDA.W Kirby_FacingDirection   ;$039BBD |
    BPL CODE_039BC5               ;$039BC0 |
    LDY.W #$000C                  ;$039BC2 |

CODE_039BC5:
    LDX.W #$000D                  ;$039BC5 |
    JSL.L CODE_FL_039C10          ;$039BC8 |

CODE_039BCC:
    LDA.W #$0000                  ;$039BCC |
    ROL A                         ;$039BCF |
    EOR.W #$0001                  ;$039BD0 |
    STA.W $756F                   ;$039BD3 |
    LDY.B $39                     ;$039BD6 |
    RTL                           ;$039BD8 |

CODE_FL_039BD9:
    LDA.W #$0007                  ;$039BD9 |
    LDX.W #$FFF8                  ;$039BDC |
    JSL.L CODE_FL_039C2D          ;$039BDF |
    BCS CODE_039BEF               ;$039BE3 |
    LDY.W #$0000                  ;$039BE5 |
    LDX.W #$0011                  ;$039BE8 |
    JSL.L CODE_FL_039C10          ;$039BEB |

CODE_039BEF:
    LDY.B $39                     ;$039BEF |
    RTL                           ;$039BF1 |
    LDY.B $39                     ;$039BF2 |
    CLC                           ;$039BF4 |
    RTL                           ;$039BF5 |

CODE_FL_039BF6:
    LDA.W #$0011                  ;$039BF6 |
    LDX.W #$0000                  ;$039BF9 |
    JSL.L CODE_FL_039C2D          ;$039BFC |
    BCS CODE_039C0F               ;$039C00 |
    LDA.W #$0000                  ;$039C02 |
    LDX.W #$0011                  ;$039C05 |
    LDY.W #$0000                  ;$039C08 |
    JML.L CODE_FL_039C10          ;$039C0B |

CODE_039C0F:
    RTL                           ;$039C0F |

CODE_FL_039C10:
    STX.B $2A                     ;$039C10 |
    STA.B $28                     ;$039C12 |
    STY.B $2C                     ;$039C14 |
    LDA.B $2A                     ;$039C16 |
    BEQ CODE_039C2C               ;$039C18 |
    LDA.W Kirby_X_Pos             ;$039C1A |
    CLC                           ;$039C1D |
    ADC.B $2C                     ;$039C1E |
    SEC                           ;$039C20 |
    SBC.W $698A                   ;$039C21 |
    BPL CODE_039C2A               ;$039C24 |
    EOR.W #$FFFF                  ;$039C26 |
    INC A                         ;$039C29 |

CODE_039C2A:
    CMP.B $2A                     ;$039C2A |

CODE_039C2C:
    RTL                           ;$039C2C |

CODE_FL_039C2D:
    STA.B $28                     ;$039C2D |
    STX.B $2A                     ;$039C2F |
    LDA.W $6A04                   ;$039C31 |
    CLC                           ;$039C34 |
    ADC.B $2A                     ;$039C35 |
    STA.B CompressedDataAddr      ;$039C37 |
    LDA.W Kirby_Y_Pos             ;$039C39 |
    SEC                           ;$039C3C |
    SBC.B CompressedDataAddr      ;$039C3D |
    BPL CODE_039C45               ;$039C3F |
    EOR.W #$FFFF                  ;$039C41 |
    INC A                         ;$039C44 |

CODE_039C45:
    CMP.B $28                     ;$039C45 |
    RTL                           ;$039C47 |
    STA.B $28                     ;$039C48 |
    STX.B $2A                     ;$039C4A |
    STY.B $2C                     ;$039C4C |
    TYA                           ;$039C4E |
    BPL CODE_039C5E               ;$039C4F |
    EOR.W #$FFFF                  ;$039C51 |
    TAY                           ;$039C54 |
    TXA                           ;$039C55 |
    EOR.W #$FFFF                  ;$039C56 |
    INC A                         ;$039C59 |
    BNE CODE_039C5D               ;$039C5A |
    INY                           ;$039C5C |

CODE_039C5D:
    TAX                           ;$039C5D |

CODE_039C5E:
    CPY.B $28                     ;$039C5E |
    BCC CODE_039C67               ;$039C60 |
    LDX.W #$0000                  ;$039C62 |
    LDY.B $28                     ;$039C65 |

CODE_039C67:
    LDA.B $2C                     ;$039C67 |
    BPL CODE_039C79               ;$039C69 |
    TYA                           ;$039C6B |
    EOR.W #$FFFF                  ;$039C6C |
    TAY                           ;$039C6F |
    TXA                           ;$039C70 |
    EOR.W #$FFFF                  ;$039C71 |
    INC A                         ;$039C74 |
    TAX                           ;$039C75 |
    BNE CODE_039C79               ;$039C76 |
    INY                           ;$039C78 |

CODE_039C79:
    RTL                           ;$039C79 |

CODE_FL_039C7A:
    STA.W $751D,Y                 ;$039C7A |
    LDA.L UNREACH_C46315,X        ;$039C7D |
    AND.W #$00FF                  ;$039C81 |
    STA.W $7525,Y                 ;$039C84 |
    LDA.W $36FA,Y                 ;$039C87 |
    STA.W $7529,Y                 ;$039C8A |
    RTL                           ;$039C8D |

CODE_FL_039C8E:
    STA.B $06                     ;$039C8E |
    LSR A                         ;$039C90 |
    STA.B Execute_AlreadyOnSNES   ;$039C91 |
    STX.B $04                     ;$039C93 |
    TXA                           ;$039C95 |
    LSR A                         ;$039C96 |
    STA.B $08                     ;$039C97 |
    LDY.B $39                     ;$039C99 |
    LDA.W Obj_YPosition,Y         ;$039C9B |
    SEC                           ;$039C9E |
    SBC.B Execute_AlreadyOnSNES   ;$039C9F |
    STA.B CompressedDataAddr      ;$039CA1 |
    LDA.W Obj_XPosition,Y         ;$039CA3 |
    STA.B WorkRAM_Start           ;$039CA6 |
    LDX.W $36FA,Y                 ;$039CA8 |
    BMI CODE_039CB2               ;$039CAB |
    CLC                           ;$039CAD |
    ADC.B $08                     ;$039CAE |
    BRA CODE_039CB5               ;$039CB0 |

CODE_039CB2:
    SEC                           ;$039CB2 |
    SBC.B $08                     ;$039CB3 |

CODE_039CB5:
    STA.B WorkRAM_Start           ;$039CB5 |
    LDX.W #$0018                  ;$039CB7 |

CODE_039CBA:
    LDA.W $3517,X                 ;$039CBA |
    BIT.W #$0100                  ;$039CBD |
    BEQ CODE_039CDC               ;$039CC0 |
    LDA.W Obj_XPositionMirror,X   ;$039CC2 |
    SEC                           ;$039CC5 |
    SBC.B WorkRAM_Start           ;$039CC6 |
    BPL CODE_039CCE               ;$039CC8 |
    EOR.W #$FFFF                  ;$039CCA |
    INC A                         ;$039CCD |

CODE_039CCE:
    CMP.B $08                     ;$039CCE |
    BCS CODE_039CDC               ;$039CD0 |
    LDA.W Obj_YPositionMirror,X   ;$039CD2 |
    SEC                           ;$039CD5 |
    SBC.B CompressedDataAddr      ;$039CD6 |
    CMP.B $06                     ;$039CD8 |
    BCC CODE_039CE5               ;$039CDA |

CODE_039CDC:
    INX                           ;$039CDC |
    INX                           ;$039CDD |
    CPX.W #$0040                  ;$039CDE |
    BCC CODE_039CBA               ;$039CE1 |
    CLC                           ;$039CE3 |
    RTL                           ;$039CE4 |

CODE_039CE5:
    SEC                           ;$039CE5 |
    RTL                           ;$039CE6 |
    TYX                           ;$039CE7 |
    LDA.B $A2,X                   ;$039CE8 |
    JSR.W CODE_FN_039CFA          ;$039CEA |
    STA.B $A2,X                   ;$039CED |
    RTL                           ;$039CEF |
    LDA.W Obj_YSpeed,Y            ;$039CF0 |
    JSR.W CODE_FN_039CFA          ;$039CF3 |
    STA.W Obj_YSpeed,Y            ;$039CF6 |
    RTL                           ;$039CF9 |

CODE_FN_039CFA:
    BPL CODE_039D06               ;$039CFA |
    EOR.W #$FFFF                  ;$039CFC |
    INC A                         ;$039CFF |
    ASL A                         ;$039D00 |
    EOR.W #$FFFF                  ;$039D01 |
    INC A                         ;$039D04 |
    RTS                           ;$039D05 |

CODE_039D06:
    ASL A                         ;$039D06 |
    RTS                           ;$039D07 |

CODE_FL_039D08:
    JSL.L CODE_FL_039DC4          ;$039D08 |
    JMP.W (DATA8_039D0F,X)        ;$039D0C |

DATA8_039D0F:
    db $15,$9D,$58,$9D,$71,$9D    ;$039D0F |
    LDX.W #$0000                  ;$039D15 |
    LDA.W $368E,Y                 ;$039D18 |
    AND.W #$0300                  ;$039D1B |
    BNE CODE_039D23               ;$039D1E |
    LDX.W #$0004                  ;$039D20 |

CODE_039D23:
    LDA.W AbilityTable,Y          ;$039D23 |
    CMP.W #$0012                  ;$039D26 |
    BEQ CODE_039D30               ;$039D29 |
    CMP.W #$0013                  ;$039D2B |
    BNE CODE_039D32               ;$039D2E |

CODE_039D30:
    INX                           ;$039D30 |
    INX                           ;$039D31 |

CODE_039D32:
    LDA.L DATA8_039D50,X          ;$039D32 |
    TAX                           ;$039D36 |
    JSL.L CODE_FL_03960B          ;$039D37 |
    LDA.W $74CD,Y                 ;$039D3B |
    AND.W #$FF00                  ;$039D3E |
    CMP.W #$0200                  ;$039D41 |
    BNE CODE_039D4F               ;$039D44 |
    LDA.W #$003F                  ;$039D46 |
    JSL.L PlaySFX                 ;$039D49 |
    LDY.B $39                     ;$039D4D |

CODE_039D4F:
    RTL                           ;$039D4F |

DATA8_039D50:
    db $7A,$06,$9E,$06,$8C,$06,$A8,$06;$039D50 |
    LDA.W $74CD,Y                 ;$039D58 |
    CMP.W #$0001                  ;$039D5B |
    BNE CODE_039D69               ;$039D5E |
    LDA.W #$003F                  ;$039D60 |
    JSL.L PlaySFX                 ;$039D63 |
    LDY.B $39                     ;$039D67 |

CODE_039D69:
    LDX.W #$09BE                  ;$039D69 |
    JSL.L CODE_FL_03954E          ;$039D6C |
    RTL                           ;$039D70 |
    LDA.W #$00A0                  ;$039D71 |
    STA.W Obj_Pose,Y              ;$039D74 |
    RTL                           ;$039D77 |

CODE_FL_039D78:
    JSL.L CODE_FL_039DC4          ;$039D78 |
    JMP.W (DATA8_039D7F,X)        ;$039D7C |

DATA8_039D7F:
    db $85,$9D,$A1,$9D,$BD,$9D    ;$039D7F |
    LDX.W #$07C4                  ;$039D85 |
    JSL.L CODE_FL_03960B          ;$039D88 |
    LDA.W $74CD,Y                 ;$039D8C |
    AND.W #$FF00                  ;$039D8F |
    CMP.W #$0200                  ;$039D92 |
    BNE CODE_039DA0               ;$039D95 |
    LDA.W #$003F                  ;$039D97 |
    JSL.L PlaySFX                 ;$039D9A |
    LDY.B $39                     ;$039D9E |

CODE_039DA0:
    RTL                           ;$039DA0 |
    LDX.W #$07AC                  ;$039DA1 |
    JSL.L CODE_FL_03960B          ;$039DA4 |
    LDA.W $74CD,Y                 ;$039DA8 |
    AND.W #$FF00                  ;$039DAB |
    CMP.W #$0200                  ;$039DAE |
    BNE CODE_039DBC               ;$039DB1 |
    LDA.W #$003F                  ;$039DB3 |
    JSL.L PlaySFX                 ;$039DB6 |
    LDY.B $39                     ;$039DBA |

CODE_039DBC:
    RTL                           ;$039DBC |
    LDA.W #$0162                  ;$039DBD |
    STA.W Obj_Pose,Y              ;$039DC0 |
    RTL                           ;$039DC3 |

CODE_FL_039DC4:
    LDA.W $368E,Y                 ;$039DC4 |
    AND.W #$0F00                  ;$039DC7 |
    STA.B WorkRAM_Start           ;$039DCA |
    LDX.W #$0000                  ;$039DCC |
    LDA.W $36EA,Y                 ;$039DCF |
    BEQ CODE_039DE0               ;$039DD2 |
    LDA.B WorkRAM_Start           ;$039DD4 |
    AND.W #$0400                  ;$039DD6 |
    BEQ CODE_039DE5               ;$039DD9 |
    LDX.W #$0004                  ;$039DDB |
    BRA CODE_039DE5               ;$039DDE |

CODE_039DE0:
    LDA.B WorkRAM_Start           ;$039DE0 |
    JSR.W (DATA8_039DF5,X)        ;$039DE2 |

CODE_039DE5:
    TXA                           ;$039DE5 |
    CMP.W $74AD,Y                 ;$039DE6 |
    BEQ CODE_039DF4               ;$039DE9 |
    STA.W $74AD,Y                 ;$039DEB |
    LDA.W #$0001                  ;$039DEE |
    STA.W $74CD,Y                 ;$039DF1 |

CODE_039DF4:
    RTL                           ;$039DF4 |

DATA8_039DF5:
    db $FB,$9D,$FB,$9D,$17,$9E    ;$039DF5 |
    LDX.W #$0004                  ;$039DFB |
    CMP.W #$0400                  ;$039DFE |
    BEQ CODE_039E16               ;$039E01 |
    LDX.W #$0002                  ;$039E03 |
    CMP.W #$0800                  ;$039E06 |
    BEQ CODE_039E16               ;$039E09 |
    LDX.W #$0000                  ;$039E0B |
    AND.W #$0300                  ;$039E0E |
    BNE CODE_039E16               ;$039E11 |
    LDX.W $74AD,Y                 ;$039E13 |

CODE_039E16:
    RTS                           ;$039E16 |
    LDX.W #$0002                  ;$039E17 |
    CMP.W #$0800                  ;$039E1A |
    BEQ CODE_039E38               ;$039E1D |
    LDX.W #$0004                  ;$039E1F |
    LDA.B WorkRAM_Start           ;$039E22 |
    BEQ CODE_039E2D               ;$039E24 |
    BIT.W #$0400                  ;$039E26 |
    BNE CODE_039E38               ;$039E29 |
    BEQ CODE_039E35               ;$039E2B |

CODE_039E2D:
    LDA.W $368E,Y                 ;$039E2D |
    AND.W ButtonMap_P2Attack,Y    ;$039E30 |
    BEQ CODE_039E38               ;$039E33 |

CODE_039E35:
    LDX.W #$0000                  ;$039E35 |

CODE_039E38:
    RTS                           ;$039E38 |

CODE_FL_039E39:
    LDY.B $39                     ;$039E39 |
    LDA.W $7491,Y                 ;$039E3B |
    CMP.W #$0048                  ;$039E3E |
    BEQ CODE_039E79               ;$039E41 |
    CMP.W #$0050                  ;$039E43 |
    BEQ CODE_039E79               ;$039E46 |
    CMP.W #$0040                  ;$039E48 |
    BEQ CODE_039E79               ;$039E4B |
    CMP.W #$0046                  ;$039E4D |
    BEQ CODE_039E79               ;$039E50 |
    LDA.W Wheelie_Rider           ;$039E52 |
    BNE CODE_039E79               ;$039E55 |
    LDA.W Shooting_State          ;$039E57 |
    BNE CODE_039E79               ;$039E5A |
    LDA.W $7435,Y                 ;$039E5C |
    BEQ CODE_039E69               ;$039E5F |
    LDA.W $748D,Y                 ;$039E61 |
    CMP.W #$0002                  ;$039E64 |
    BEQ CODE_039E79               ;$039E67 |

CODE_039E69:
    LDA.W $748D,Y                 ;$039E69 |
    CMP.W #$0006                  ;$039E6C |
    BCS CODE_039E79               ;$039E6F |
    LDA.W AbilityTable,Y          ;$039E71 |
    ASL A                         ;$039E74 |
    TAX                           ;$039E75 |
    JMP.W (DATA8_039E7A,X)        ;$039E76 |

CODE_039E79:
    RTL                           ;$039E79 |

DATA8_039E7A:
    db $AC,$9E,$AC,$9E,$AC,$9E,$AC,$9E;$039E7A |
    db $AC,$9E,$AC,$9E,$AC,$9E,$AC,$9E;$039E82 |
    db $AC,$9E,$AC,$9E,$AC,$9E,$C1,$9F;$039E8A |
    db $AD,$9E,$AC,$9E,$AC,$9E,$AC,$9E;$039E92 |
    db $AC,$9E,$AC,$9E,$AC,$9E,$AC,$9E;$039E9A |
    db $AC,$9E,$AC,$9E,$AC,$9E,$AC,$9E;$039EA2 |
    db $AC,$9E                    ;$039EAA |
    RTL                           ;$039EAC |
    LDA.W $75CB,Y                 ;$039EAD |
    BNE CODE_039EBA               ;$039EB0 |
    LDA.W $7491,Y                 ;$039EB2 |
    CMP.W #$0026                  ;$039EB5 |
    BNE CODE_039EC4               ;$039EB8 |

CODE_039EBA:
    LDA.W #$0000                  ;$039EBA |
    STA.W $7509,Y                 ;$039EBD |
    STA.W $7515,Y                 ;$039EC0 |
    RTL                           ;$039EC3 |

CODE_039EC4:
    LDA.W $368E,Y                 ;$039EC4 |
    AND.W #$0F00                  ;$039EC7 |
    XBA                           ;$039ECA |
    PHA                           ;$039ECB |
    TAX                           ;$039ECC |
    LDA.L DATA8_039F54,X          ;$039ECD |
    AND.W #$00FF                  ;$039ED1 |
    BEQ CODE_039EFC               ;$039ED4 |
    CLC                           ;$039ED6 |
    ADC.W $750D,Y                 ;$039ED7 |
    TAX                           ;$039EDA |
    LDA.L DATA8_039F54,X          ;$039EDB |
    AND.W #$00FF                  ;$039EDF |
    BEQ CODE_039EFC               ;$039EE2 |
    CLC                           ;$039EE4 |
    ADC.W $7509,Y                 ;$039EE5 |
    CMP.W #$00FF                  ;$039EE8 |
    BCC CODE_039EF0               ;$039EEB |
    LDA.W #$00FF                  ;$039EED |

CODE_039EF0:
    STA.W $7509,Y                 ;$039EF0 |
    LDA.W #$00AA                  ;$039EF3 |
    JSL.L PlaySFX                 ;$039EF6 |
    LDY.B $39                     ;$039EFA |

CODE_039EFC:
    PLA                           ;$039EFC |
    STA.W $750D,Y                 ;$039EFD |
    TYX                           ;$039F00 |
    DEC.W $7511,X                 ;$039F01 |
    BPL CODE_039F14               ;$039F04 |
    LDA.W #$0032                  ;$039F06 |
    STA.W $7511,Y                 ;$039F09 |
    DEC.W $7509,X                 ;$039F0C |
    BPL CODE_039F14               ;$039F0F |
    STZ.W $7509,X                 ;$039F11 |

CODE_039F14:
    LDA.W $36C6,Y                 ;$039F14 |
    BNE CODE_039F30               ;$039F17 |
    LDA.W $7509,Y                 ;$039F19 |
    CMP.W #$0010                  ;$039F1C |
    BCC CODE_039F30               ;$039F1F |
    LDA.W $7515,Y                 ;$039F21 |
    BNE CODE_039F30               ;$039F24 |
    LDA.W $7435,Y                 ;$039F26 |
    LDX.W #$0077                  ;$039F29 |
    JSL.L CODE_FL_009AEB          ;$039F2C |

CODE_039F30:
    LDA.W $7491,Y                 ;$039F30 |
    BMI CODE_039F53               ;$039F33 |
    CMP.W #$0048                  ;$039F35 |
    BEQ CODE_039F53               ;$039F38 |
    JSL.L CODE_FL_03CA00          ;$039F3A |
    LDA.L DATA8_039FB7,X          ;$039F3E |
    JSL.L CallRNG_ModA            ;$039F42 |
    BNE CODE_039F53               ;$039F46 |
    LDA.B $39                     ;$039F48 |
    DEC A                         ;$039F4A |
    DEC A                         ;$039F4B |
    LDX.W #$0070                  ;$039F4C |
    JSL.L CODE_FL_009AEB          ;$039F4F |

CODE_039F53:
    RTL                           ;$039F53 |

DATA8_039F54:
    db $00,$0B,$16,$00,$21,$2C,$37,$00;$039F54 |
    db $42,$4D,$58,$01,$00,$01,$00,$01;$039F5C |
    db $00,$01,$00,$01,$00,$01,$01,$01;$039F64 |
    db $00,$00,$01,$01,$00,$00,$01,$01;$039F6C |
    db $00,$01,$01,$01,$00,$00,$00,$00;$039F74 |
    db $00,$01,$01,$01,$02,$01,$02,$00;$039F7C |
    db $01,$00,$01,$00,$02,$01,$02,$02;$039F84 |
    db $02,$01,$00,$01,$01,$00,$00,$02;$039F8C |
    db $02,$01,$01,$01,$01,$00,$01,$01;$039F94 |
    db $01,$00,$00,$00,$00,$02,$01,$02;$039F9C |
    db $00,$02,$01,$02,$00,$01,$00,$01;$039FA4 |
    db $02,$02,$01,$00,$02,$02,$01,$00;$039FAC |
    db $01,$01,$00                ;$039FB4 |

DATA8_039FB7:
    db $20,$00,$18,$00,$10,$00,$08,$00;$039FB7 |
    db $04,$00                    ;$039FBF |
    LDA.W $7491,Y                 ;$039FC1 |
    CMP.W #$0044                  ;$039FC4 |
    BEQ CODE_03A008               ;$039FC7 |
    LDA.W $7509,Y                 ;$039FC9 |
    BEQ CODE_03A008               ;$039FCC |
    INC A                         ;$039FCE |
    BPL CODE_039FD2               ;$039FCF |
    DEC A                         ;$039FD1 |

CODE_039FD2:
    STA.W $7509,Y                 ;$039FD2 |
    CMP.W #$00DC                  ;$039FD5 |
    BCC CODE_03A002               ;$039FD8 |
    BNE CODE_039FE2               ;$039FDA |
    LDA.W #$0001                  ;$039FDC |
    STA.W $7511,Y                 ;$039FDF |

CODE_039FE2:
    LDA.W $7511,Y                 ;$039FE2 |
    STA.W $74CD,Y                 ;$039FE5 |
    LDA.W $7491,Y                 ;$039FE8 |
    CMP.W #$0026                  ;$039FEB |
    BEQ CODE_03A008               ;$039FEE |
    CMP.W #$002C                  ;$039FF0 |
    BEQ CODE_03A008               ;$039FF3 |
    TYX                           ;$039FF5 |
    LDA.L LOOSE_OP_03A007,X       ;$039FF6 |
    TAX                           ;$039FFA |
    JSL.L CODE_FL_03960B          ;$039FFB |
    STA.W $7511,Y                 ;$039FFF |

CODE_03A002:
    LDA.W #$FFFF                  ;$03A002 |
    STA.W $753D,Y                 ;$03A005 |

CODE_03A008:
    RTL                           ;$03A008 |
    STA.B (DecompressDest)        ;$03A009 |
    LDX.W LOOSE_OP_00A414,Y       ;$03A00B |
    AND.W LOOSE_OP_009FAD,Y       ;$03A00E |
    STZ.B Execute_AlreadyOnSNES,X ;$03A011 |
    TAX                           ;$03A013 |
    JMP.W (DATA8_03A017,X)        ;$03A014 |

DATA8_03A017:
    db $49,$A0,$49,$A0,$49,$A0,$49,$A0;$03A017 |
    db $49,$A0,$49,$A0,$49,$A0,$49,$A0;$03A01F |
    db $49,$A0,$49,$A0,$49,$A0,$49,$A0;$03A027 |
    db $49,$A0,$49,$A0,$49,$A0,$49,$A0;$03A02F |
    db $49,$A0,$49,$A0,$49,$A0,$49,$A0;$03A037 |
    db $49,$A0,$49,$A0,$49,$A0,$49,$A0;$03A03F |
    db $49,$A0                    ;$03A047 |
    RTL                           ;$03A049 |

CODE_FL_03A04A:
    JSL.L CODE_FL_0599E9          ;$03A04A |
    STZ.W $75F1                   ;$03A04E |
    LDA.W #$003C                  ;$03A051 |
    STA.W $75E3                   ;$03A054 |
    LDA.W #$003C                  ;$03A057 |
    STA.W $75E5                   ;$03A05A |
    STZ.W Shooting_State          ;$03A05D |
    STZ.W $7AC1                   ;$03A060 |
    LDY.W #$0002                  ;$03A063 |
    LDA.W #$0000                  ;$03A066 |
    STA.W $752D,Y                 ;$03A069 |
    LDA.W #$0000                  ;$03A06C |
    JSL.L CODE_FL_03A1DE          ;$03A06F |
    TYX                           ;$03A073 |
    JSL.L CODE_FL_058153          ;$03A074 |
    LDY.W #$0004                  ;$03A078 |
    LDA.W #$0000                  ;$03A07B |
    STA.W $752D,Y                 ;$03A07E |
    STA.W $35FD                   ;$03A081 |
    LDA.W #$0002                  ;$03A084 |
    JSL.L CODE_FL_03A1DE          ;$03A087 |
    TYX                           ;$03A08B |
    JSL.L CODE_FL_058153          ;$03A08C |
    RTL                           ;$03A090 |
    LDA.W #$003C                  ;$03A091 |
    STA.W $75E3                   ;$03A094 |
    LDA.W #$003C                  ;$03A097 |
    STA.W $75E5                   ;$03A09A |
    JSL.L CODE_FL_03A27E          ;$03A09D |
    STZ.W Wheelie_Rider           ;$03A0A1 |
    LDY.W #$0002                  ;$03A0A4 |
    TYX                           ;$03A0A7 |
    JSL.L CODE_FL_058153          ;$03A0A8 |
    LDY.W #$0002                  ;$03A0AC |
    LDA.W #$0000                  ;$03A0AF |
    JSL.L CODE_FL_03A1DE          ;$03A0B2 |
    JSL.L CODE_FL_03A259          ;$03A0B6 |
    JSL.L CODE_FL_03D703          ;$03A0BA |
    LDA.W #$0002                  ;$03A0BE |
    STA.W Helper_Inv_Time,Y       ;$03A0C1 |
    LDA.W #$0002                  ;$03A0C4 |
    STA.W $35EF,Y                 ;$03A0C7 |
    LDA.W #$0000                  ;$03A0CA |
    STA.W Helper_Invincible,Y     ;$03A0CD |
    LDA.W #$0100                  ;$03A0D0 |
    STA.W $74C5,Y                 ;$03A0D3 |
    JSL.L CODE_FL_05AA81          ;$03A0D6 |
    LDY.W #$0004                  ;$03A0DA |
    TYX                           ;$03A0DD |
    JSL.L CODE_FL_058153          ;$03A0DE |
    LDY.W #$0004                  ;$03A0E2 |
    LDA.W AbilityTable,Y          ;$03A0E5 |
    BMI CODE_03A119               ;$03A0E8 |
    LDA.W $7491,Y                 ;$03A0EA |
    BMI CODE_03A119               ;$03A0ED |
    LDA.W $75CB,Y                 ;$03A0EF |
    BNE CODE_03A119               ;$03A0F2 |
    JSL.L CODE_FL_03A259          ;$03A0F4 |
    JSL.L CODE_FL_03D703          ;$03A0F8 |
    LDA.W #$0002                  ;$03A0FC |
    STA.W Helper_Inv_Time,Y       ;$03A0FF |
    LDA.W #$0002                  ;$03A102 |
    STA.W $35EF,Y                 ;$03A105 |
    LDA.W #$0000                  ;$03A108 |
    STA.W Helper_Invincible,Y     ;$03A10B |
    LDA.W #$0100                  ;$03A10E |
    STA.W $74C5,Y                 ;$03A111 |
    JSL.L CODE_FL_05AA81          ;$03A114 |
    RTL                           ;$03A118 |

CODE_03A119:
    LDA.W #$FFFF                  ;$03A119 |
    STA.W AbilityTable,Y          ;$03A11C |
    STA.W AbilityTable,Y          ;$03A11F |
    RTL                           ;$03A122 |

CODE_FL_03A123:
    LDA.W TitleDemo_Flag          ;$03A123 |
    BEQ CODE_03A12C               ;$03A126 |
    JSL.L CODE_FL_03A3DE          ;$03A128 |

CODE_03A12C:
    LDA.W #$A1A6                  ;$03A12C |
    LDX.W #$0003                  ;$03A12F |
    JSL.L SA1_ExecuteSNES         ;$03A132 |
    STZ.W Wheelie_Rider           ;$03A136 |
    JSL.L CODE_FL_03A27E          ;$03A139 |
    LDY.W #$0002                  ;$03A13D |
    JSL.L CODE_FL_03A259          ;$03A140 |
    LDA.W #$0000                  ;$03A144 |
    STA.W $75DB,Y                 ;$03A147 |
    STA.W $75CB,Y                 ;$03A14A |
    JSL.L CODE_FL_03D703          ;$03A14D |
    LDA.W #$0002                  ;$03A151 |
    STA.W Helper_Inv_Time,Y       ;$03A154 |
    LDA.W #$0002                  ;$03A157 |
    STA.W $35EF,Y                 ;$03A15A |
    LDA.W #$0000                  ;$03A15D |
    STA.W Helper_Invincible,Y     ;$03A160 |
    LDA.W #$0100                  ;$03A163 |
    STA.W $74C5,Y                 ;$03A166 |
    JSL.L CODE_FL_05AA81          ;$03A169 |
    JSL.L CODE_FL_03A28B          ;$03A16D |
    LDY.W #$0004                  ;$03A171 |
    JSL.L CODE_FL_03A259          ;$03A174 |
    LDA.W #$0000                  ;$03A178 |
    STA.W $75DB,Y                 ;$03A17B |
    STA.W $75CB,Y                 ;$03A17E |
    JSL.L CODE_FL_03D703          ;$03A181 |
    LDA.W #$0002                  ;$03A185 |
    STA.W Helper_Inv_Time,Y       ;$03A188 |
    LDA.W #$0002                  ;$03A18B |
    STA.W $35EF,Y                 ;$03A18E |
    LDA.W #$0000                  ;$03A191 |
    STA.W Helper_Invincible,Y     ;$03A194 |
    LDA.W #$0100                  ;$03A197 |
    STA.W $74C5,Y                 ;$03A19A |
    JSL.L CODE_FL_05AA81          ;$03A19D |
    JSL.L CODE_FL_03A28B          ;$03A1A1 |
    RTL                           ;$03A1A5 |
    STZ.W CurrentLoadedSFXs       ;$03A1A6 |
    RTL                           ;$03A1A9 |

CODE_FL_03A1AA:
    STZ.W $7435                   ;$03A1AA |
    STZ.W $7563                   ;$03A1AD |
    STZ.W $7565                   ;$03A1B0 |
    STZ.W $7579                   ;$03A1B3 |
    JSL.L CODE_FL_03A27E          ;$03A1B6 |
    STZ.W $75ED                   ;$03A1BA |
    STZ.W $75E7                   ;$03A1BD |
    STA.W $7635                   ;$03A1C0 |
    STZ.W $7637                   ;$03A1C3 |
    LDA.W #$003C                  ;$03A1C6 |
    STA.W $75E3                   ;$03A1C9 |
    LDA.W #$003C                  ;$03A1CC |
    STA.W $75E5                   ;$03A1CF |
    JSL.L CODE_FL_03A2FE          ;$03A1D2 |
    LDY.W #$0004                  ;$03A1D6 |
    JSL.L CODE_FL_03A35C          ;$03A1D9 |
    RTL                           ;$03A1DD |

CODE_FL_03A1DE:
    STA.W $7435,Y                 ;$03A1DE |
    STZ.W $7563                   ;$03A1E1 |
    CMP.W #$0000                  ;$03A1E4 |
    BEQ CODE_03A21E               ;$03A1E7 |
    LDA.W #$FFFF                  ;$03A1E9 |
    STA.W AbilityTable,Y          ;$03A1EC |
    STA.W $74A5,Y                 ;$03A1EF |
    STA.W $7491,Y                 ;$03A1F2 |
    LDA.W #$0000                  ;$03A1F5 |
    STA.W ButtonMap_P2SelectAbility,Y;$03A1F8 |
    STA.W $766B,Y                 ;$03A1FB |
    STA.W $766F,Y                 ;$03A1FE |
    STA.W $7673,Y                 ;$03A201 |
    JSL.L CODE_FL_03D703          ;$03A204 |
    LDA.W #$0002                  ;$03A208 |
    STA.W $35EF,Y                 ;$03A20B |
    LDA.W #$0000                  ;$03A20E |
    STA.W Helper_Invincible,Y     ;$03A211 |
    LDA.W #$0002                  ;$03A214 |
    STA.W Helper_Inv_Time,Y       ;$03A217 |
    JML.L CODE_FL_05AA81          ;$03A21A |

CODE_03A21E:
    LDA.W #$0000                  ;$03A21E |
    STA.W AbilityTable,Y          ;$03A221 |
    LDA.W #$0000                  ;$03A224 |
    STA.W $74A5,Y                 ;$03A227 |
    LDA.W #$FFFF                  ;$03A22A |
    STA.W $7491,Y                 ;$03A22D |
    LDA.W #$0000                  ;$03A230 |
    STA.W ButtonMap_P2SelectAbility,Y;$03A233 |
    STA.W $766B,Y                 ;$03A236 |
    STA.W $766F,Y                 ;$03A239 |
    STA.W $7673,Y                 ;$03A23C |
    JSL.L CODE_FL_03D703          ;$03A23F |
    LDA.W #$0002                  ;$03A243 |
    STA.W $35EF,Y                 ;$03A246 |
    LDA.W #$0000                  ;$03A249 |
    STA.W Helper_Invincible,Y     ;$03A24C |
    LDA.W #$0002                  ;$03A24F |
    STA.W Helper_Inv_Time,Y       ;$03A252 |
    JML.L CODE_FL_05AA81          ;$03A255 |

CODE_FL_03A259:
    LDA.W $7435,Y                 ;$03A259 |
    BEQ CODE_03A274               ;$03A25C |
    LDA.W $7491,Y                 ;$03A25E |
    BMI CODE_03A273               ;$03A261 |
    LDX.W AbilityTable,Y          ;$03A263 |
    LDA.L DATA16_C4E1C5,X         ;$03A266 |
    AND.W #$00FF                  ;$03A26A |
    STA.W Current_Lives,Y         ;$03A26D |
    STA.W HelperHP,Y              ;$03A270 |

CODE_03A273:
    RTL                           ;$03A273 |

CODE_03A274:
    LDA.W #$0046                  ;$03A274 |
    STA.W Current_Lives,Y         ;$03A277 |
    STA.W HelperHP,Y              ;$03A27A |
    RTL                           ;$03A27D |

CODE_FL_03A27E:
    STZ.W $7571                   ;$03A27E |
    STZ.W $7573                   ;$03A281 |
    LDA.W #$FFFF                  ;$03A284 |
    STA.W $7575                   ;$03A287 |
    RTL                           ;$03A28A |

CODE_FL_03A28B:
    LDA.W Shooting_State          ;$03A28B |
    BEQ CODE_03A295               ;$03A28E |
    LDA.W #$0016                  ;$03A290 |
    BRA CODE_03A2A3               ;$03A293 |

CODE_03A295:
    LDX.W AbilityTable,Y          ;$03A295 |
    BMI CODE_03A2B8               ;$03A298 |
    LDA.L DATA8_03A2BB,X          ;$03A29A |
    AND.W #$00FF                  ;$03A29E |
    BEQ CODE_03A2B8               ;$03A2A1 |

CODE_03A2A3:
    LDX.W $7435,Y                 ;$03A2A3 |
    BEQ CODE_03A2B4               ;$03A2A6 |
    CPX.W #$0010                  ;$03A2A8 |
    BEQ CODE_03A2B1               ;$03A2AB |
    JSL.L CODE_FL_00D328          ;$03A2AD |

CODE_03A2B1:
    LDY.B $39                     ;$03A2B1 |
    RTL                           ;$03A2B3 |

CODE_03A2B4:
    JSL.L CODE_FL_00D2FD          ;$03A2B4 |

CODE_03A2B8:
    LDY.B $39                     ;$03A2B8 |
    RTL                           ;$03A2BA |

DATA8_03A2BB:
    db $00,$03,$04,$19,$03,$18,$05,$0B;$03A2BB |
    db $03,$0D,$00,$05,$14,$16,$09,$11;$03A2C3 |
    db $02,$17,$08,$13,$00,$16,$12,$01;$03A2CB |
    db $12                        ;$03A2D3 |

CODE_FL_03A2D4:
    LDY.W #$0002                  ;$03A2D4 |
    JSL.L CODE_FL_03A2E5          ;$03A2D7 |
    BCS CODE_03A2E4               ;$03A2DB |
    LDY.W #$0004                  ;$03A2DD |
    JSL.L CODE_FL_03A2E5          ;$03A2E0 |

CODE_03A2E4:
    RTL                           ;$03A2E4 |

CODE_FL_03A2E5:
    LDA.W $7491,Y                 ;$03A2E5 |
    CLC                           ;$03A2E8 |
    BMI CODE_03A2FD               ;$03A2E9 |
    LDA.W $35EF,Y                 ;$03A2EB |
    CMP.W #$000A                  ;$03A2EE |
    CLC                           ;$03A2F1 |
    BNE CODE_03A2FD               ;$03A2F2 |
    LDA.W Helper_Invincible,Y     ;$03A2F4 |
    CMP.W #$012C                  ;$03A2F7 |
    BCC CODE_03A2FD               ;$03A2FA |
    SEC                           ;$03A2FC |

CODE_03A2FD:
    RTL                           ;$03A2FD |

CODE_FL_03A2FE:
    LDY.W #$0002                  ;$03A2FE |
    JSL.L CODE_FL_03A2E5          ;$03A301 |
    BCC CODE_03A30D               ;$03A305 |
    JSL.L CODE_FL_03A344          ;$03A307 |
    BRA CODE_03A324               ;$03A30B |

CODE_03A30D:
    JSL.L CODE_FL_03D703          ;$03A30D |
    LDA.W #$0002                  ;$03A311 |
    STA.W $35EF,Y                 ;$03A314 |
    LDA.W #$0000                  ;$03A317 |
    STA.W Helper_Invincible,Y     ;$03A31A |
    LDX.W #$0000                  ;$03A31D |
    JSL.L CODE_FL_05AC9C          ;$03A320 |

CODE_03A324:
    LDY.W #$0004                  ;$03A324 |
    JSL.L CODE_FL_03A2E5          ;$03A327 |
    BCC CODE_03A333               ;$03A32B |
    JSL.L CODE_FL_03A344          ;$03A32D |
    BRA CODE_03A343               ;$03A331 |

CODE_03A333:
    JSL.L CODE_FL_03D703          ;$03A333 |
    LDA.W #$0002                  ;$03A337 |
    STA.W $35EF,Y                 ;$03A33A |
    LDA.W #$0000                  ;$03A33D |
    STA.W Helper_Invincible,Y     ;$03A340 |

CODE_03A343:
    RTL                           ;$03A343 |

CODE_FL_03A344:
    LDA.W Helper_Invincible,Y     ;$03A344 |
    CMP.W #$012C                  ;$03A347 |
    BCC CODE_03A35B               ;$03A34A |
    SEC                           ;$03A34C |
    SBC.W #$005A                  ;$03A34D |
    CMP.W #$012D                  ;$03A350 |
    BCS CODE_03A358               ;$03A353 |
    LDA.W #$012D                  ;$03A355 |

CODE_03A358:
    STA.W Helper_Invincible,Y     ;$03A358 |

CODE_03A35B:
    RTL                           ;$03A35B |

CODE_FL_03A35C:
    LDA.W $7491,Y                 ;$03A35C |
    BMI CODE_03A367               ;$03A35F |
    LDA.W AbilityTable,Y          ;$03A361 |
    BMI CODE_03A36B               ;$03A364 |
    RTL                           ;$03A366 |

CODE_03A367:
    STA.W AbilityTable,Y          ;$03A367 |
    RTL                           ;$03A36A |

CODE_03A36B:
    STA.W $7491,Y                 ;$03A36B |
    RTL                           ;$03A36E |

CODE_FL_03A36F:
    LDY.W #$0004                  ;$03A36F |
    JSL.L CODE_FL_03A2E5          ;$03A372 |
    BCC CODE_03A385               ;$03A376 |
    LDY.W #$0002                  ;$03A378 |
    JSL.L CODE_FL_03A2E5          ;$03A37B |
    BCS CODE_03A385               ;$03A37F |
    JSL.L CODE_FL_00CF6B          ;$03A381 |

CODE_03A385:
    LDY.B $39                     ;$03A385 |
    RTL                           ;$03A387 |

CODE_FL_03A388:
    LDA.W $7491,Y                 ;$03A388 |
    CLC                           ;$03A38B |
    BMI CODE_03A39E               ;$03A38C |
    LDA.W $35EF,Y                 ;$03A38E |
    CMP.W #$000A                  ;$03A391 |
    CLC                           ;$03A394 |
    BNE CODE_03A39E               ;$03A395 |
    LDA.W Helper_Invincible,Y     ;$03A397 |
    CLC                           ;$03A39A |
    BEQ CODE_03A39E               ;$03A39B |
    SEC                           ;$03A39D |

CODE_03A39E:
    RTL                           ;$03A39E |


CODE_FL_03A39F:
    LDY.W #$0002                  ;$03A39F |
    JSL.L CODE_FL_03A2E5          ;$03A3A2 |
    BCS CODE_03A3B5               ;$03A3A6 |
    LDY.W #$0004                  ;$03A3A8 |
    JSL.L CODE_FL_03A2E5          ;$03A3AB |
    BCC CODE_03A3B5               ;$03A3AF |
    JSL.L CODE_FL_00CF6B          ;$03A3B1 |

CODE_03A3B5:
    LDY.W #$0004                  ;$03A3B5 |
    LDA.W #$0002                  ;$03A3B8 |
    STA.W $35EF,Y                 ;$03A3BB |
    LDA.W #$0000                  ;$03A3BE |
    STA.W Helper_Invincible,Y     ;$03A3C1 |
    RTL                           ;$03A3C4 |
    LDA.W $7495                   ;$03A3C5 |
    BPL CODE_03A3DD               ;$03A3C8 |
    LDA.W Helper_Ability          ;$03A3CA |
    BMI CODE_03A3DD               ;$03A3CD |
    LDA.W $6E4E                   ;$03A3CF |
    BNE CODE_03A3DD               ;$03A3D2 |
    LDA.W #$0027                  ;$03A3D4 |
    JSL.L PlaySFX                 ;$03A3D7 |
    LDY.B $39                     ;$03A3DB |

CODE_03A3DD:
    RTL                           ;$03A3DD |

CODE_FL_03A3DE:
    STZ.W Shooting_State          ;$03A3DE |
    LDY.W #$0002                  ;$03A3E1 |
    LDA.W $7509,Y                 ;$03A3E4 |
    CMP.W #$0019                  ;$03A3E7 |
    BCC CODE_03A3F5               ;$03A3EA |
    LDA.W #$0001                  ;$03A3EC |
    STA.W Shooting_State          ;$03A3EF |
    LDA.W #$0000                  ;$03A3F2 |

CODE_03A3F5:
    STA.W AbilityTable,Y          ;$03A3F5 |
    LDY.W #$0004                  ;$03A3F8 |
    LDA.W #$0000                  ;$03A3FB |
    STA.W $7491,Y                 ;$03A3FE |
    STA.W $7AC1                   ;$03A401 |
    LDA.W $7509,Y                 ;$03A404 |
    BEQ CODE_03A40E               ;$03A407 |
    CMP.W #$0014                  ;$03A409 |
    BCC CODE_03A417               ;$03A40C |

CODE_03A40E:
    LDA.W #$FFFF                  ;$03A40E |
    STA.W $7491,Y                 ;$03A411 |
    STA.W AbilityTable,Y          ;$03A414 |

CODE_03A417:
    STA.W AbilityTable,Y          ;$03A417 |
    JMP.W CODE_JP_03A41D          ;$03A41A |

CODE_JP_03A41D:
    LDA.W AbilityTable,Y          ;$03A41D |
    BMI CODE_03A482               ;$03A420 |
    JSL.L CODE_FL_03A259          ;$03A422 |
    LDA.W #$0000                  ;$03A426 |
    STA.W $75DB,Y                 ;$03A429 |
    STA.W $75CB,Y                 ;$03A42C |
    STA.W $7583,Y                 ;$03A42F |
    STA.W $745D,Y                 ;$03A432 |
    STA.W $742F,Y                 ;$03A435 |
    STA.W $752D,Y                 ;$03A438 |
    STA.W $35FD                   ;$03A43B |
    LDA.W #$0100                  ;$03A43E |
    STA.W $74C5,Y                 ;$03A441 |
    LDA.W #$0000                  ;$03A444 |
    STA.W $748D,Y                 ;$03A447 |
    JSL.L CODE_FL_03D6F9          ;$03A44A |
    JSL.L CODE_FL_03D703          ;$03A44E |
    JSL.L CODE_FL_03D70D          ;$03A452 |
    LDA.W #$0010                  ;$03A456 |
    STA.W $35EF,Y                 ;$03A459 |
    LDA.W #$0078                  ;$03A45C |
    STA.W Helper_Invincible,Y     ;$03A45F |
    LDA.W #$0002                  ;$03A462 |
    STA.W $35E7,Y                 ;$03A465 |
    LDA.W #$0000                  ;$03A468 |
    STA.W $35EB,Y                 ;$03A46B |
    LDA.W #$0002                  ;$03A46E |
    STA.W Helper_Inv_Time,Y       ;$03A471 |
    LDA.W #$0000                  ;$03A474 |
    LDX.W #$0000                  ;$03A477 |
    JSL.L CODE_FL_03D6EB          ;$03A47A |
    JSL.L CODE_FL_03EDAB          ;$03A47E |

CODE_03A482:
    RTL                           ;$03A482 |

CODE_FL_03A483:
    LDA.W $76BF,Y                 ;$03A483 |
    PHA                           ;$03A486 |
    LDA.W $76C3,Y                 ;$03A487 |
    PHA                           ;$03A48A |
    LDA.W #$0000                  ;$03A48B |
    STA.W $76CB,Y                 ;$03A48E |
    STA.W $76BF,Y                 ;$03A491 |
    STA.W $76C3,Y                 ;$03A494 |
    JSL.L CODE_FL_03A4D8          ;$03A497 |
    PLA                           ;$03A49B |
    STA.W $76C3,Y                 ;$03A49C |
    PLA                           ;$03A49F |
    STA.W $76BF,Y                 ;$03A4A0 |
    RTL                           ;$03A4A3 |

CODE_FL_03A4A4:
    LDA.W #$0000                  ;$03A4A4 |
    STA.W $76CB,Y                 ;$03A4A7 |
    JSL.L CODE_FL_03ABCE          ;$03A4AA |
    ASL A                         ;$03A4AE |
    TAX                           ;$03A4AF |
    JSR.W (DATA8_03A83D,X)        ;$03A4B0 |
    JSL.L CODE_FL_03A860          ;$03A4B3 |
    JSL.L CODE_FL_03A886          ;$03A4B7 |
    JSL.L CODE_FL_03A8AA          ;$03A4BB |
    LDA.W GamePaused              ;$03A4BF |
    BNE CODE_03A4D5               ;$03A4C2 |
    LDA.W Shooting_State          ;$03A4C4 |
    BNE CODE_03A4D1               ;$03A4C7 |
    JSL.L CODE_FL_03A8F0          ;$03A4C9 |
    JSL.L CODE_FL_03A997          ;$03A4CD |

CODE_03A4D1:
    JSL.L CODE_FL_03A9E1          ;$03A4D1 |

CODE_03A4D5:
    JSR.W CODE_FN_03A6D6          ;$03A4D5 |

CODE_FL_03A4D8:
    JSL.L CODE_FL_03A70F          ;$03A4D8 |
    JSL.L CODE_FL_03ABE5          ;$03A4DC |
    LDA.W $76CB,Y                 ;$03A4E0 |
    BEQ CODE_03A4FA               ;$03A4E3 |
    LDX.W #$0000                  ;$03A4E5 |
    LDA.W Obj_XPosition,Y         ;$03A4E8 |
    CMP.W Obj_XPositionMirror,Y   ;$03A4EB |
    BEQ CODE_03A4F6               ;$03A4EE |
    BPL CODE_03A4F4               ;$03A4F0 |
    INX                           ;$03A4F2 |
    INX                           ;$03A4F3 |

CODE_03A4F4:
    INX                           ;$03A4F4 |
    INX                           ;$03A4F5 |

CODE_03A4F6:
    TXA                           ;$03A4F6 |
    STA.W $76CB,Y                 ;$03A4F7 |

CODE_03A4FA:
    RTL                           ;$03A4FA |

CODE_FL_03A4FB:
    LDY.B $39                     ;$03A4FB |
    LDA.W Obj_XPosition,Y         ;$03A4FD |
    STA.W Obj_XPositionMirror,Y   ;$03A500 |
    LDA.W Obj_YPosition,Y         ;$03A503 |
    STA.W Obj_YPositionMirror,Y   ;$03A506 |
    LDA.W Obj_XPositionMirror,Y   ;$03A509 |
    SEC                           ;$03A50C |
    SBC.W #$0080                  ;$03A50D |
    STA.W $3340,Y                 ;$03A510 |
    LDA.W Obj_YPositionMirror,Y   ;$03A513 |
    STA.B WorkRAM_Start           ;$03A516 |
    SEC                           ;$03A518 |
    SBC.W #$0060                  ;$03A519 |
    STA.W CameraMirror_HelperX,Y  ;$03A51C |
    CPY.W #$0004                  ;$03A51F |
    BNE CODE_03A53A               ;$03A522 |
    LDA.W Wheelie_Rider           ;$03A524 |
    BEQ CODE_03A53A               ;$03A527 |
    TYA                           ;$03A529 |
    EOR.W #$0006                  ;$03A52A |
    TAX                           ;$03A52D |
    LDA.W $3340,Y                 ;$03A52E |
    STA.W $3340,X                 ;$03A531 |
    LDA.W CameraMirror_HelperX,Y  ;$03A534 |
    STA.W CameraMirror_HelperX,X  ;$03A537 |

CODE_03A53A:
    RTL                           ;$03A53A |

CODE_FL_03A53B:
    LDY.B $39                     ;$03A53B |
    LDA.W AbilityTable,Y          ;$03A53D |
    ASL A                         ;$03A540 |
    TAX                           ;$03A541 |
    LDA.W Obj_Pose,Y              ;$03A542 |
    BPL CODE_03A55A               ;$03A545 |
    TYX                           ;$03A547 |
    LDA.W Obj_XPositionMirror,X   ;$03A548 |
    STA.B $A6,X                   ;$03A54B |
    LDA.W Obj_YPositionMirror,X   ;$03A54D |
    STA.B CurrentLoadedMusic,X    ;$03A550 |
    LDA.W #$0000                  ;$03A552 |
    STA.B $AE,X                   ;$03A555 |
    STA.B $B2,X                   ;$03A557 |
    RTL                           ;$03A559 |

CODE_03A55A:
    AND.W #$FFFE                  ;$03A55A |
    STA.B WorkRAM_Start           ;$03A55D |
    SEC                           ;$03A55F |
    SBC.W #$014E                  ;$03A560 |
    BMI CODE_03A56D               ;$03A563 |
    STA.B WorkRAM_Start           ;$03A565 |
    LDA.L DATA8_C46360,X          ;$03A567 |
    BRA CODE_03A571               ;$03A56B |

CODE_03A56D:
    LDA.L DATA8_C4632E,X          ;$03A56D |

CODE_03A571:
    STA.B SNES_WaitForCommand_waitForMessage;$03A571 |
    LDA.W #$00C8                  ;$03A573 |
    STA.B $16                     ;$03A576 |
    LDA.B WorkRAM_Start           ;$03A578 |
    ASL A                         ;$03A57A |
    TAY                           ;$03A57B |
    LDX.B $39                     ;$03A57C |
    LDA.W $36FA,X                 ;$03A57E |
    PHP                           ;$03A581 |
    LDA.B [SNES_WaitForCommand_waitForMessage],Y;$03A582 |
    STA.B $04                     ;$03A584 |
    AND.W #$FF00                  ;$03A586 |
    XBA                           ;$03A589 |
    STA.B $B2,X                   ;$03A58A |
    LDA.B $04                     ;$03A58C |
    AND.W #$00FF                  ;$03A58E |
    STA.B $AE,X                   ;$03A591 |
    INY                           ;$03A593 |
    INY                           ;$03A594 |
    LDA.B [SNES_WaitForCommand_waitForMessage],Y;$03A595 |
    STA.B CompressedDataAddr      ;$03A597 |
    AND.W #$FF00                  ;$03A599 |
    BPL CODE_03A5A1               ;$03A59C |
    ORA.W #$00FF                  ;$03A59E |

CODE_03A5A1:
    XBA                           ;$03A5A1 |
    CLC                           ;$03A5A2 |
    ADC.W Obj_YPositionMirror,X   ;$03A5A3 |
    CLC                           ;$03A5A6 |
    ADC.W $76AF,X                 ;$03A5A7 |
    STA.B CurrentLoadedMusic,X    ;$03A5AA |
    LDA.B CompressedDataAddr      ;$03A5AC |
    AND.W #$00FF                  ;$03A5AE |
    CMP.W #$0080                  ;$03A5B1 |
    BCC CODE_03A5B9               ;$03A5B4 |
    ORA.W #$FF00                  ;$03A5B6 |

CODE_03A5B9:
    PLP                           ;$03A5B9 |
    BPL CODE_03A5C0               ;$03A5BA |
    EOR.W #$FFFF                  ;$03A5BC |
    INC A                         ;$03A5BF |

CODE_03A5C0:
    CLC                           ;$03A5C0 |
    ADC.W Obj_XPositionMirror,X   ;$03A5C1 |
    CLC                           ;$03A5C4 |
    ADC.W $76A7,X                 ;$03A5C5 |
    STA.B $A6,X                   ;$03A5C8 |
    RTL                           ;$03A5CA |

CODE_FL_03A5CB:
    LDY.B $39                     ;$03A5CB |
    LDA.W AbilityTable,Y          ;$03A5CD |
    ASL A                         ;$03A5D0 |
    TAX                           ;$03A5D1 |
    LDA.W Obj_Pose,Y              ;$03A5D2 |
    BPL CODE_03A5EA               ;$03A5D5 |
    TYX                           ;$03A5D7 |
    LDA.W Obj_XPositionMirror,X   ;$03A5D8 |
    STA.B $A6,X                   ;$03A5DB |
    LDA.W Obj_YPositionMirror,X   ;$03A5DD |
    STA.B CurrentLoadedMusic,X    ;$03A5E0 |
    LDA.W #$0000                  ;$03A5E2 |
    STA.B $AE,X                   ;$03A5E5 |
    STA.B $B2,X                   ;$03A5E7 |
    RTL                           ;$03A5E9 |

CODE_03A5EA:
    AND.W #$FFFE                  ;$03A5EA |
    STA.B WorkRAM_Start           ;$03A5ED |
    LDA.L DATA16_C4E2C3,X         ;$03A5EF |
    STA.B SNES_WaitForCommand_waitForMessage;$03A5F3 |
    LDA.W #$00C8                  ;$03A5F5 |
    STA.B $16                     ;$03A5F8 |
    LDA.B WorkRAM_Start           ;$03A5FA |
    ASL A                         ;$03A5FC |
    TAY                           ;$03A5FD |
    LDX.B $39                     ;$03A5FE |
    LDA.W $36FA,X                 ;$03A600 |
    PHP                           ;$03A603 |
    LDA.B [SNES_WaitForCommand_waitForMessage],Y;$03A604 |
    STA.B $04                     ;$03A606 |
    AND.W #$FF00                  ;$03A608 |
    XBA                           ;$03A60B |
    STA.B $B2,X                   ;$03A60C |
    LDA.B $04                     ;$03A60E |
    AND.W #$00FF                  ;$03A610 |
    STA.B $AE,X                   ;$03A613 |
    INY                           ;$03A615 |
    INY                           ;$03A616 |
    LDA.B [SNES_WaitForCommand_waitForMessage],Y;$03A617 |
    STA.B CompressedDataAddr      ;$03A619 |
    AND.W #$FF00                  ;$03A61B |
    BPL CODE_03A623               ;$03A61E |
    ORA.W #$00FF                  ;$03A620 |

CODE_03A623:
    XBA                           ;$03A623 |
    CLC                           ;$03A624 |
    ADC.W Obj_YPositionMirror,X   ;$03A625 |
    CLC                           ;$03A628 |
    ADC.W $76AF,X                 ;$03A629 |
    STA.B CurrentLoadedMusic,X    ;$03A62C |
    LDA.B CompressedDataAddr      ;$03A62E |
    AND.W #$00FF                  ;$03A630 |
    CMP.W #$0080                  ;$03A633 |
    BCC CODE_03A63B               ;$03A636 |
    ORA.W #$FF00                  ;$03A638 |

CODE_03A63B:
    PLP                           ;$03A63B |
    BPL CODE_03A642               ;$03A63C |
    EOR.W #$FFFF                  ;$03A63E |
    INC A                         ;$03A641 |

CODE_03A642:
    CLC                           ;$03A642 |
    ADC.W Obj_XPositionMirror,X   ;$03A643 |
    CLC                           ;$03A646 |
    ADC.W $76A7,X                 ;$03A647 |
    STA.B $A6,X                   ;$03A64A |
    RTL                           ;$03A64C |

CODE_FL_03A64D:
    LDY.B $39                     ;$03A64D |
    LDA.W AbilityTable,Y          ;$03A64F |
    DEC A                         ;$03A652 |
    ASL A                         ;$03A653 |
    ASL A                         ;$03A654 |
    TAX                           ;$03A655 |
    LDA.L DATA16_C4E2EB,X         ;$03A656 |
    AND.W #$00FF                  ;$03A65A |
    CMP.W #$0080                  ;$03A65D |
    BCC CODE_03A665               ;$03A660 |
    ORA.W #$FF00                  ;$03A662 |

CODE_03A665:
    STA.B WorkRAM_Start           ;$03A665 |
    LDA.L DATA16_C4E2EC,X         ;$03A667 |
    AND.W #$00FF                  ;$03A66B |
    CMP.W #$0080                  ;$03A66E |
    BCC CODE_03A676               ;$03A671 |
    ORA.W #$FF00                  ;$03A673 |

CODE_03A676:
    STA.B CompressedDataAddr      ;$03A676 |
    LDA.L DATA16_C4E2ED,X         ;$03A678 |
    AND.W #$00FF                  ;$03A67C |
    PHA                           ;$03A67F |
    LDA.L DATA16_C4E2EE,X         ;$03A680 |
    AND.W #$00FF                  ;$03A684 |
    STA.W Obj_ZLayer,Y            ;$03A687 |
    TYA                           ;$03A68A |
    EOR.W #$0006                  ;$03A68B |
    TAX                           ;$03A68E |
    PLA                           ;$03A68F |
    STA.W Obj_ZLayer,X            ;$03A690 |
    STZ.W $7563                   ;$03A693 |
    LDA.B CompressedDataAddr      ;$03A696 |
    CLC                           ;$03A698 |
    ADC.W Obj_YPosition,X         ;$03A699 |
    STA.W Obj_YPosition,Y         ;$03A69C |
    LDA.W Obj_YPositionFraction,X ;$03A69F |
    STA.W Obj_YPositionFraction,Y ;$03A6A2 |
    LDA.W $36FA,X                 ;$03A6A5 |
    STA.W $36FA,Y                 ;$03A6A8 |
    PHP                           ;$03A6AB |
    LDA.B WorkRAM_Start           ;$03A6AC |
    PLP                           ;$03A6AE |
    BPL CODE_03A6B5               ;$03A6AF |
    EOR.W #$FFFF                  ;$03A6B1 |
    INC A                         ;$03A6B4 |

CODE_03A6B5:
    CLC                           ;$03A6B5 |
    ADC.W Obj_XPosition,X         ;$03A6B6 |
    STA.W Obj_XPosition,Y         ;$03A6B9 |
    LDA.W Obj_XPositionFraction,X ;$03A6BC |
    STA.W Obj_XPositionFraction,Y ;$03A6BF |
    RTL                           ;$03A6C2 |

CODE_FL_03A6C3:
    TYA                           ;$03A6C3 |
    LDY.B $39                     ;$03A6C4 |
    CLC                           ;$03A6C6 |
    ADC.W Obj_YPosition,Y         ;$03A6C7 |
    STA.W Obj_YPosition,Y         ;$03A6CA |
    TXA                           ;$03A6CD |
    CLC                           ;$03A6CE |
    ADC.W Obj_XPosition,Y         ;$03A6CF |
    STA.W Obj_XPosition,Y         ;$03A6D2 |
    RTL                           ;$03A6D5 |

CODE_FN_03A6D6:
    LDA.W GamePaused              ;$03A6D6 |
    BNE CODE_03A6FB               ;$03A6D9 |
    LDA.B $B8                     ;$03A6DB |
    CLC                           ;$03A6DD |
    ADC.B $BC                     ;$03A6DE |
    CLC                           ;$03A6E0 |
    ADC.B $C0                     ;$03A6E1 |
    CLC                           ;$03A6E3 |
    ADC.B $C4                     ;$03A6E4 |
    CLC                           ;$03A6E6 |
    ADC.B $C8                     ;$03A6E7 |
    STA.W $76BF,Y                 ;$03A6E9 |
    LDA.B $BE                     ;$03A6EC |
    CLC                           ;$03A6EE |
    ADC.B $C2                     ;$03A6EF |
    CLC                           ;$03A6F1 |
    ADC.B $C6                     ;$03A6F2 |
    CLC                           ;$03A6F4 |
    ADC.B $CA                     ;$03A6F5 |
    STA.W $76C3,Y                 ;$03A6F7 |
    RTS                           ;$03A6FA |

CODE_03A6FB:
    LDA.B $B8                     ;$03A6FB |
    CLC                           ;$03A6FD |
    ADC.B $BC                     ;$03A6FE |
    CLC                           ;$03A700 |
    ADC.B $C0                     ;$03A701 |
    STA.W $76BF,Y                 ;$03A703 |
    LDA.B $BE                     ;$03A706 |
    CLC                           ;$03A708 |
    ADC.B $C2                     ;$03A709 |
    STA.W $76C3,Y                 ;$03A70B |
    RTS                           ;$03A70E |

CODE_FL_03A70F:
    LDY.B $39                     ;$03A70F |
    LDA.W $76BF,Y                 ;$03A711 |
    JSL.L CODE_FL_03AC43          ;$03A714 |
    PHA                           ;$03A718 |
    TXA                           ;$03A719 |
    CLC                           ;$03A71A |
    ADC.W Obj_XPositionFraction,Y ;$03A71B |
    STA.W Obj_XPositionFraction,Y ;$03A71E |
    PLA                           ;$03A721 |
    ADC.W Obj_XPosition,Y         ;$03A722 |
    STA.W Obj_XPosition,Y         ;$03A725 |
    JSL.L CODE_FL_03A750          ;$03A728 |
    LDA.W $76C3,Y                 ;$03A72C |
    CMP.W #$F100                  ;$03A72F |
    BPL CODE_03A737               ;$03A732 |
    LDA.W #$F100                  ;$03A734 |

CODE_03A737:
    JSL.L CODE_FL_03AC43          ;$03A737 |
    PHA                           ;$03A73B |
    TXA                           ;$03A73C |
    CLC                           ;$03A73D |
    ADC.W Obj_YPositionFraction,Y ;$03A73E |
    STA.W Obj_YPositionFraction,Y ;$03A741 |
    PLA                           ;$03A744 |
    ADC.W Obj_YPosition,Y         ;$03A745 |
    STA.W Obj_YPosition,Y         ;$03A748 |
    JSL.L CODE_FL_03A7DC          ;$03A74B |
    RTL                           ;$03A74F |

CODE_FL_03A750:
    LDA.W $7491,Y                 ;$03A750 |
    CMP.W #$000C                  ;$03A753 |
    BEQ CODE_03A7B8               ;$03A756 |
    LDA.W CurrentRoom_BoundaryLeft;$03A758 |
    CMP.W Obj_XPosition,Y         ;$03A75B |
    BPL CODE_03A78A               ;$03A75E |
    LDA.W CurrentRoom_BoundaryRight;$03A760 |
    CMP.W Obj_XPosition,Y         ;$03A763 |
    BEQ CODE_03A76A               ;$03A766 |
    BPL CODE_03A7B8               ;$03A768 |

CODE_03A76A:
    LDA.W #$0001                  ;$03A76A |
    STA.W $76CB,Y                 ;$03A76D |
    LDA.W $36E6,Y                 ;$03A770 |
    BEQ CODE_03A784               ;$03A773 |
    CMP.W #$0004                  ;$03A775 |
    BEQ CODE_03A7BF               ;$03A778 |
    CMP.W #$0002                  ;$03A77A |
    BEQ CODE_03A784               ;$03A77D |
    LDA.W $763F,Y                 ;$03A77F |
    BNE CODE_03A7BF               ;$03A782 |

CODE_03A784:
    LDA.W CurrentRoom_BoundaryRight;$03A784 |
    DEC A                         ;$03A787 |
    BRA CODE_03A7A8               ;$03A788 |

CODE_03A78A:
    LDA.W #$0001                  ;$03A78A |
    STA.W $76CB,Y                 ;$03A78D |
    LDA.W $36E6,Y                 ;$03A790 |
    BEQ CODE_03A7A4               ;$03A793 |
    CMP.W #$0002                  ;$03A795 |
    BEQ CODE_03A7BF               ;$03A798 |
    CMP.W #$0004                  ;$03A79A |
    BEQ CODE_03A7A4               ;$03A79D |
    LDA.W $763F,Y                 ;$03A79F |
    BNE CODE_03A7BF               ;$03A7A2 |

CODE_03A7A4:
    LDA.W CurrentRoom_BoundaryLeft;$03A7A4 |
    INC A                         ;$03A7A7 |

CODE_03A7A8:
    STA.W Obj_XPosition,Y         ;$03A7A8 |
    LDA.W #$8000                  ;$03A7AB |
    STA.W Obj_XPositionFraction,Y ;$03A7AE |
    LDA.W #$0001                  ;$03A7B1 |
    STA.W $763F,Y                 ;$03A7B4 |
    RTL                           ;$03A7B7 |

CODE_03A7B8:
    LDA.W #$0000                  ;$03A7B8 |
    STA.W $763F,Y                 ;$03A7BB |
    RTL                           ;$03A7BE |

CODE_03A7BF:
    LDA.W #$0002                  ;$03A7BF |
    STA.W $745D,Y                 ;$03A7C2 |
    RTL                           ;$03A7C5 |

CODE_FL_03A7C6:
    LDA.W CurrentRoom_BoundaryLeft;$03A7C6 |
    INC A                         ;$03A7C9 |
    CMP.W Obj_XPosition,Y         ;$03A7CA |
    SEC                           ;$03A7CD |
    BEQ CODE_03A7DB               ;$03A7CE |
    LDA.W CurrentRoom_BoundaryRight;$03A7D0 |
    DEC A                         ;$03A7D3 |
    CMP.W Obj_XPosition,Y         ;$03A7D4 |
    SEC                           ;$03A7D7 |
    BEQ CODE_03A7DB               ;$03A7D8 |
    CLC                           ;$03A7DA |

CODE_03A7DB:
    RTL                           ;$03A7DB |

CODE_FL_03A7DC:
    LDA.W Shooting_State          ;$03A7DC |
    BNE CODE_03A805               ;$03A7DF |
    LDA.W $7435,Y                 ;$03A7E1 |
    BEQ CODE_03A7F8               ;$03A7E4 |
    LDA.W AbilityTable,Y          ;$03A7E6 |
    CMP.W #$000C                  ;$03A7E9 |
    BEQ CODE_03A805               ;$03A7EC |
    LDA.W $7545,Y                 ;$03A7EE |
    CMP.W #$0002                  ;$03A7F1 |
    BPL CODE_03A805               ;$03A7F4 |
    BMI CODE_03A83C               ;$03A7F6 |

CODE_03A7F8:
    LDA.W $7491,Y                 ;$03A7F8 |
    CMP.W #$0018                  ;$03A7FB |
    BEQ CODE_03A805               ;$03A7FE |
    CMP.W #$001A                  ;$03A800 |
    BNE CODE_03A83C               ;$03A803 |

CODE_03A805:
    LDA.W CurrentRoom_BoundaryTop ;$03A805 |
    CMP.W Obj_YPosition,Y         ;$03A808 |
    BMI CODE_03A83C               ;$03A80B |
    LDA.W CurrentRoom_BoundaryTop ;$03A80D |
    CLC                           ;$03A810 |
    ADC.W #$FFD0                  ;$03A811 |
    CMP.W Obj_YPosition,Y         ;$03A814 |
    BPL CODE_03A826               ;$03A817 |
    LDA.W Obj_YSpeed,Y            ;$03A819 |
    BPL CODE_03A83C               ;$03A81C |
    LDA.W #$0000                  ;$03A81E |
    STA.W Obj_YSpeed,Y            ;$03A821 |
    BRA CODE_03A83C               ;$03A824 |

CODE_03A826:
    LDA.W #$0000                  ;$03A826 |
    STA.W Obj_YSpeed,Y            ;$03A829 |
    LDA.W CurrentRoom_BoundaryTop ;$03A82C |
    CLC                           ;$03A82F |
    ADC.W #$FFE3                  ;$03A830 |
    STA.W Obj_YPosition,Y         ;$03A833 |
    LDA.W #$8000                  ;$03A836 |
    STA.W Obj_YPositionFraction,Y ;$03A839 |

CODE_03A83C:
    RTL                           ;$03A83C |

DATA8_03A83D:
    db $5D,$A8,$5D,$A8,$4D,$A8,$5D,$A8;$03A83D |
    db $5D,$A8,$5D,$A8,$53,$A8,$5D,$A8;$03A845 |
    LDA.W $37A2,Y                 ;$03A84D |
    STA.B $B8                     ;$03A850 |
    RTS                           ;$03A852 |
    LDA.W $37A2,Y                 ;$03A853 |
    EOR.W #$FFFF                  ;$03A856 |
    INC A                         ;$03A859 |
    STA.B $B8                     ;$03A85A |
    RTS                           ;$03A85C |
    STZ.B $B8                     ;$03A85D |
    RTS                           ;$03A85F |

CODE_FL_03A860:
    LDY.B $39                     ;$03A860 |
    LDA.W Obj_XSpeed,Y            ;$03A862 |
    CLC                           ;$03A865 |
    ADC.W Obj_XAcceleration,Y     ;$03A866 |
    STA.W Obj_XSpeed,Y            ;$03A869 |
    LDX.W Obj_VAR1,Y              ;$03A86C |
    BPL CODE_03A875               ;$03A86F |
    EOR.W #$FFFF                  ;$03A871 |
    INC A                         ;$03A874 |

CODE_03A875:
    STA.B $BC                     ;$03A875 |
    LDA.W Obj_YSpeed,Y            ;$03A877 |
    CLC                           ;$03A87A |
    ADC.W Obj_YAcceleration,Y     ;$03A87B |
    STA.W Obj_YSpeed,Y            ;$03A87E |
    STA.B $BE                     ;$03A881 |
    RTL                           ;$03A883 |
    LDY.B $39                     ;$03A884 |

CODE_FL_03A886:
    LDA.W $7663,Y                 ;$03A886 |
    CLC                           ;$03A889 |
    ADC.W $765B,Y                 ;$03A88A |
    STA.W $7663,Y                 ;$03A88D |
    LDX.W $7657,Y                 ;$03A890 |
    BPL CODE_03A899               ;$03A893 |
    EOR.W #$FFFF                  ;$03A895 |
    INC A                         ;$03A898 |

CODE_03A899:
    STA.B $C0                     ;$03A899 |
    LDA.W $7667,Y                 ;$03A89B |
    CLC                           ;$03A89E |
    ADC.W $765F,Y                 ;$03A89F |
    STA.W $7667,Y                 ;$03A8A2 |
    STA.B $C2                     ;$03A8A5 |
    RTL                           ;$03A8A7 |
    LDY.B $39                     ;$03A8A8 |

CODE_FL_03A8AA:
    LDA.W $769B,Y                 ;$03A8AA |
    CLC                           ;$03A8AD |
    ADC.W $7693,Y                 ;$03A8AE |
    STA.W $769B,Y                 ;$03A8B1 |
    LDX.W $768F,Y                 ;$03A8B4 |
    BPL CODE_03A8BD               ;$03A8B7 |
    EOR.W #$FFFF                  ;$03A8B9 |
    INC A                         ;$03A8BC |

CODE_03A8BD:
    JSL.L CODE_FL_03AC43          ;$03A8BD |
    PHA                           ;$03A8C1 |
    TXA                           ;$03A8C2 |
    CLC                           ;$03A8C3 |
    ADC.W $76A3,Y                 ;$03A8C4 |
    STA.W $76A3,Y                 ;$03A8C7 |
    PLA                           ;$03A8CA |
    ADC.W $76A7,Y                 ;$03A8CB |
    STA.W $76A7,Y                 ;$03A8CE |
    LDA.W $769F,Y                 ;$03A8D1 |
    CLC                           ;$03A8D4 |
    ADC.W $7697,Y                 ;$03A8D5 |
    STA.W $769F,Y                 ;$03A8D8 |
    JSL.L CODE_FL_03AC43          ;$03A8DB |
    PHA                           ;$03A8DF |
    TXA                           ;$03A8E0 |
    CLC                           ;$03A8E1 |
    ADC.W $76AB,Y                 ;$03A8E2 |
    STA.W $76AB,Y                 ;$03A8E5 |
    PLA                           ;$03A8E8 |
    ADC.W $76AF,Y                 ;$03A8E9 |
    STA.W $76AF,Y                 ;$03A8EC |
    RTL                           ;$03A8EF |

CODE_FL_03A8F0:
    LDY.B $39                     ;$03A8F0 |
    LDA.B $39                     ;$03A8F2 |
    EOR.W #$0006                  ;$03A8F4 |
    TAX                           ;$03A8F7 |
    LDA.W Obj_Category,X          ;$03A8F8 |
    BPL CODE_03A900               ;$03A8FB |
    STZ.W $7563                   ;$03A8FD |

CODE_03A900:
    LDA.W $7563                   ;$03A900 |
    BEQ CODE_03A94E               ;$03A903 |
    LDA.W #$0000                  ;$03A905 |
    LDX.W $36EA                   ;$03A908 |
    BEQ CODE_03A910               ;$03A90B |
    ORA.W #$0004                  ;$03A90D |

CODE_03A910:
    LDX.W $36E8                   ;$03A910 |
    BEQ CODE_03A918               ;$03A913 |
    ORA.W #$0002                  ;$03A915 |

CODE_03A918:
    PHA                           ;$03A918 |
    LDA.W #$FFFE                  ;$03A919 |
    LDX.W Kirby_X_Pos             ;$03A91C |
    CPX.W $698A                   ;$03A91F |
    BPL CODE_03A927               ;$03A922 |
    LDA.W #$0000                  ;$03A924 |

CODE_03A927:
    CLC                           ;$03A927 |
    ADC.B $39                     ;$03A928 |
    TAX                           ;$03A92A |
    PLA                           ;$03A92B |
    CLC                           ;$03A92C |
    ADC.L DATA8_03A981,X          ;$03A92D |
    TAX                           ;$03A931 |
    LDA.L DATA8_03A987,X          ;$03A932 |
    STA.W $766B,Y                 ;$03A936 |
    LDX.B $39                     ;$03A939 |
    LDA.W $766F,Y                 ;$03A93B |
    CMP.L DATA8_03A979,X          ;$03A93E |
    BEQ CODE_03A965               ;$03A942 |
    CLC                           ;$03A944 |
    ADC.L LOOSE_OP_03A973,X       ;$03A945 |
    STA.W $766F,Y                 ;$03A949 |
    BRA CODE_03A965               ;$03A94C |

CODE_03A94E:
    LDA.W #$0000                  ;$03A94E |
    STA.W $766B,Y                 ;$03A951 |
    LDX.B $39                     ;$03A954 |
    LDA.W $766F,Y                 ;$03A956 |
    BEQ CODE_03A965               ;$03A959 |
    BPL CODE_03A95D               ;$03A95B |

CODE_03A95D:
    CLC                           ;$03A95D |
    ADC.L DATA8_03A975,X          ;$03A95E |
    STA.W $766F,Y                 ;$03A962 |

CODE_03A965:
    LDA.W $766B,Y                 ;$03A965 |
    STA.B $C4                     ;$03A968 |
    LDA.W $766F,Y                 ;$03A96A |
    JSL.L CODE_FL_03AC43          ;$03A96D |
    STA.W $7673,Y                 ;$03A971 |
    RTL                           ;$03A974 |

DATA8_03A975:
    db $80,$00,$80,$FF            ;$03A975 |

DATA8_03A979:
    db $80,$00,$00,$02,$00,$FE,$00,$02;$03A979 |

DATA8_03A981:
    db $00,$00,$08,$00,$00,$00    ;$03A981 |

DATA8_03A987:
    db $80,$00,$00,$00,$00,$01,$00,$00;$03A987 |
    db $80,$FF,$00,$00,$00,$FF,$00,$00;$03A98F |

CODE_FL_03A997:
    LDY.B $39                     ;$03A997 |
    LDA.W $748D,Y                 ;$03A999 |
    CMP.W #$0004                  ;$03A99C |
    BNE CODE_03A9CF               ;$03A99F |
    LDA.W $36C6,Y                 ;$03A9A1 |
    BEQ CODE_03A9BA               ;$03A9A4 |
    LDA.W $7687,Y                 ;$03A9A6 |
    CLC                           ;$03A9A9 |
    ADC.W #$FFD8                  ;$03A9AA |
    CMP.W #$FD00                  ;$03A9AD |
    BPL CODE_03A9B5               ;$03A9B0 |
    LDA.W #$FD00                  ;$03A9B2 |

CODE_03A9B5:
    STA.W $7687,Y                 ;$03A9B5 |
    BRA CODE_03A9DB               ;$03A9B8 |

CODE_03A9BA:
    LDA.W $36CA,Y                 ;$03A9BA |
    BEQ CODE_03A9CF               ;$03A9BD |
    LDA.W $7687,Y                 ;$03A9BF |
    BEQ CODE_03A9CF               ;$03A9C2 |
    SEC                           ;$03A9C4 |
    ROR A                         ;$03A9C5 |
    SEC                           ;$03A9C6 |
    ROR A                         ;$03A9C7 |
    CLC                           ;$03A9C8 |
    ADC.W Obj_YSpeed,Y            ;$03A9C9 |
    STA.W Obj_YSpeed,Y            ;$03A9CC |

CODE_03A9CF:
    LDA.W #$0000                  ;$03A9CF |
    STA.W $7687,Y                 ;$03A9D2 |
    LDA.W #$001E                  ;$03A9D5 |
    STA.W $768B,Y                 ;$03A9D8 |

CODE_03A9DB:
    LDA.W $7687,Y                 ;$03A9DB |
    STA.B $C6                     ;$03A9DE |
    RTL                           ;$03A9E0 |

CODE_FL_03A9E1:
    LDY.B $39                     ;$03A9E1 |
    LDA.W $7441,Y                 ;$03A9E3 |
    BNE CODE_03AA0E               ;$03A9E6 |
    JSR.W CODE_FN_03AA16          ;$03A9E8 |
    LDA.W $7677,Y                 ;$03A9EB |
    LDX.W $767F,Y                 ;$03A9EE |
    CPX.W #$0004                  ;$03A9F1 |
    BCC CODE_03A9FA               ;$03A9F4 |
    EOR.W #$FFFF                  ;$03A9F6 |
    INC A                         ;$03A9F9 |

CODE_03A9FA:
    STA.B $C8                     ;$03A9FA |
    LDA.W $767B,Y                 ;$03A9FC |
    LDX.W $7683,Y                 ;$03A9FF |
    CPX.W #$0004                  ;$03AA02 |
    BCC CODE_03AA0B               ;$03AA05 |
    EOR.W #$FFFF                  ;$03AA07 |
    INC A                         ;$03AA0A |

CODE_03AA0B:
    STA.B $CA                     ;$03AA0B |
    RTL                           ;$03AA0D |

CODE_03AA0E:
    STZ.B $C8                     ;$03AA0E |
    STZ.B $CA                     ;$03AA10 |
    JML.L CODE_FL_03ACF8          ;$03AA12 |

CODE_FN_03AA16:
    LDA.W #$0000                  ;$03AA16 |
    LDX.W $36C6,Y                 ;$03AA19 |
    BEQ CODE_03AA21               ;$03AA1C |
    LDA.W #$0008                  ;$03AA1E |

CODE_03AA21:
    STA.B WorkRAM_Start           ;$03AA21 |
    LDA.W $7439,Y                 ;$03AA23 |
    BEQ CODE_03AA53               ;$03AA26 |
    ASL A                         ;$03AA28 |
    CLC                           ;$03AA29 |
    ADC.B WorkRAM_Start           ;$03AA2A |
    STA.B CompressedDataAddr      ;$03AA2C |
    LDA.W $743D,Y                 ;$03AA2E |
    AND.W #$C000                  ;$03AA31 |
    CLC                           ;$03AA34 |
    ASL A                         ;$03AA35 |
    ROL A                         ;$03AA36 |
    ROL A                         ;$03AA37 |
    STA.B $04                     ;$03AA38 |
    LDA.W $767F,Y                 ;$03AA3A |
    ASL A                         ;$03AA3D |
    CLC                           ;$03AA3E |
    ADC.B $04                     ;$03AA3F |
    ASL A                         ;$03AA41 |
    TAX                           ;$03AA42 |
    JSR.W (DATA8_03AA5A,X)        ;$03AA43 |
    LDA.W $7683,Y                 ;$03AA46 |
    ASL A                         ;$03AA49 |
    CLC                           ;$03AA4A |
    ADC.B $04                     ;$03AA4B |
    ASL A                         ;$03AA4D |
    TAX                           ;$03AA4E |
    JSR.W (DATA8_03AA72,X)        ;$03AA4F |
    RTS                           ;$03AA52 |

CODE_03AA53:
    JSR.W CODE_FN_03AA8A          ;$03AA53 |
    JSR.W CODE_FN_03AAE3          ;$03AA56 |
    RTS                           ;$03AA59 |

DATA8_03AA5A:
    db $8A,$AA,$A3,$AA,$8A,$AA,$C3,$AA;$03AA5A |
    db $8A,$AA,$A3,$AA,$8A,$AA,$8A,$AA;$03AA62 |
    db $8A,$AA,$8A,$AA,$8A,$AA,$C3,$AA;$03AA6A |

DATA8_03AA72:
    db $4E,$AB,$E3,$AA,$2E,$AB,$E3,$AA;$03AA72 |
    db $E3,$AA,$E3,$AA,$2E,$AB,$E3,$AA;$03AA7A |
    db $4E,$AB,$E3,$AA,$E3,$AA,$E3,$AA;$03AA82 |

CODE_FN_03AA8A:
    LDX.B WorkRAM_Start           ;$03AA8A |
    LDA.W $7677,Y                 ;$03AA8C |
    CLC                           ;$03AA8F |
    ADC.L DATA8_03AB6E,X          ;$03AA90 |
    BPL CODE_03AA9F               ;$03AA94 |
    LDA.W #$0000                  ;$03AA96 |
    STA.W $767F,Y                 ;$03AA99 |
    LDA.W #$0000                  ;$03AA9C |

CODE_03AA9F:
    STA.W $7677,Y                 ;$03AA9F |
    RTS                           ;$03AAA2 |
    LDX.B CompressedDataAddr      ;$03AAA3 |
    LDA.L DATA8_03AB6E,X          ;$03AAA5 |
    CLC                           ;$03AAA9 |
    ADC.W $7677,Y                 ;$03AAAA |
    CMP.L DATA8_03AB7E,X          ;$03AAAD |
    BMI CODE_03AAB9               ;$03AAB1 |
    BEQ CODE_03AAB9               ;$03AAB3 |
    LDA.L DATA8_03AB7E,X          ;$03AAB5 |

CODE_03AAB9:
    STA.W $7677,Y                 ;$03AAB9 |
    LDA.W #$0002                  ;$03AABC |
    STA.W $767F,Y                 ;$03AABF |
    RTS                           ;$03AAC2 |
    LDX.B CompressedDataAddr      ;$03AAC3 |
    LDA.L DATA8_03AB6E,X          ;$03AAC5 |
    CLC                           ;$03AAC9 |
    ADC.W $7677,Y                 ;$03AACA |
    CMP.L DATA8_03AB7E,X          ;$03AACD |
    BMI CODE_03AAD9               ;$03AAD1 |
    BEQ CODE_03AAD9               ;$03AAD3 |
    LDA.L DATA8_03AB7E,X          ;$03AAD5 |

CODE_03AAD9:
    STA.W $7677,Y                 ;$03AAD9 |
    LDA.W #$0004                  ;$03AADC |
    STA.W $767F,Y                 ;$03AADF |
    RTS                           ;$03AAE2 |

CODE_FN_03AAE3:
    LDX.W $7683,Y                 ;$03AAE3 |
    JMP.W (DATA8_03AAE9,X)        ;$03AAE6 |

DATA8_03AAE9:
    db $EF,$AA,$FC,$AA,$15,$AB    ;$03AAE9 |
    LDA.W #$0000                  ;$03AAEF |
    STA.W $7683,Y                 ;$03AAF2 |
    LDA.W #$0000                  ;$03AAF5 |
    STA.W $767B,Y                 ;$03AAF8 |
    RTS                           ;$03AAFB |
    LDX.B WorkRAM_Start           ;$03AAFC |
    LDA.W $767B,Y                 ;$03AAFE |
    CLC                           ;$03AB01 |
    ADC.L DATA8_03ABAE,X          ;$03AB02 |
    BPL CODE_03AB11               ;$03AB06 |
    LDA.W #$0000                  ;$03AB08 |
    STA.W $7683,Y                 ;$03AB0B |
    LDA.W #$0000                  ;$03AB0E |

CODE_03AB11:
    STA.W $767B,Y                 ;$03AB11 |
    RTS                           ;$03AB14 |
    LDX.B WorkRAM_Start           ;$03AB15 |
    LDA.W $767B,Y                 ;$03AB17 |
    CLC                           ;$03AB1A |
    ADC.L DATA8_03AB8E,X          ;$03AB1B |
    BPL CODE_03AB2A               ;$03AB1F |
    LDA.W #$0000                  ;$03AB21 |
    STA.W $7683,Y                 ;$03AB24 |
    LDA.W #$0000                  ;$03AB27 |

CODE_03AB2A:
    STA.W $767B,Y                 ;$03AB2A |
    RTS                           ;$03AB2D |
    LDX.B CompressedDataAddr      ;$03AB2E |
    LDA.L DATA8_03ABAE,X          ;$03AB30 |
    CLC                           ;$03AB34 |
    ADC.W $767B,Y                 ;$03AB35 |
    CMP.L DATA8_03ABBE,X          ;$03AB38 |
    BMI CODE_03AB44               ;$03AB3C |
    BEQ CODE_03AB44               ;$03AB3E |
    LDA.L DATA8_03ABBE,X          ;$03AB40 |

CODE_03AB44:
    STA.W $767B,Y                 ;$03AB44 |
    LDA.W #$0002                  ;$03AB47 |
    STA.W $7683,Y                 ;$03AB4A |
    RTS                           ;$03AB4D |
    LDX.B CompressedDataAddr      ;$03AB4E |
    LDA.L DATA8_03AB8E,X          ;$03AB50 |
    CLC                           ;$03AB54 |
    ADC.W $767B,Y                 ;$03AB55 |
    CMP.L DATA8_03AB9E,X          ;$03AB58 |
    BMI CODE_03AB64               ;$03AB5C |
    BEQ CODE_03AB64               ;$03AB5E |
    LDA.L DATA8_03AB9E,X          ;$03AB60 |

CODE_03AB64:
    STA.W $767B,Y                 ;$03AB64 |
    LDA.W #$0004                  ;$03AB67 |
    STA.W $7683,Y                 ;$03AB6A |
    RTS                           ;$03AB6D |

DATA8_03AB6E:
    db $F3,$FF,$04,$00,$10,$00,$48,$00;$03AB6E |
    db $F3,$FF                    ;$03AB76 |

DATA8_03AB78:
    db $08,$00,$10,$00,$14,$00    ;$03AB78 |

DATA8_03AB7E:
    db $00,$00,$80,$00,$40,$01,$00,$05;$03AB7E |
    db $00,$00,$80,$00,$C0,$00,$40,$02;$03AB86 |

DATA8_03AB8E:
    db $F3,$FF,$04,$00,$10,$00,$48,$00;$03AB8E |
    db $F3,$FF,$08,$00,$10,$00,$14,$00;$03AB96 |

DATA8_03AB9E:
    db $00,$00,$80,$00,$40,$01,$00,$05;$03AB9E |
    db $00,$00,$80,$00,$C0,$00,$40,$02;$03ABA6 |

DATA8_03ABAE:
    db $F3,$FF,$04,$00,$10,$00,$48,$00;$03ABAE |
    db $F3,$FF,$08,$00,$10,$00,$14,$00;$03ABB6 |

DATA8_03ABBE:
    db $00,$00,$80,$00,$40,$01,$00,$05;$03ABBE |
    db $00,$00,$80,$00,$C0,$00,$40,$02;$03ABC6 |

CODE_FL_03ABCE:
    LDY.B $39                     ;$03ABCE |
    LDX.W $74C9,Y                 ;$03ABD0 |
    LDA.L DATA8_03AC14,X          ;$03ABD3 |
    CMP.W #$FFFF                  ;$03ABD7 |
    BNE CODE_03ABDF               ;$03ABDA |
    LDA.W $36FA,Y                 ;$03ABDC |

CODE_03ABDF:
    STA.W Obj_VAR1,Y              ;$03ABDF |
    JMP.W CODE_FL_03AC37          ;$03ABE2 |

CODE_FL_03ABE5:
    LDY.B $39                     ;$03ABE5 |
    STZ.B WorkRAM_Start           ;$03ABE7 |
    STZ.B CompressedDataAddr      ;$03ABE9 |
    LDA.W $76BF,Y                 ;$03ABEB |
    BEQ CODE_03ABF6               ;$03ABEE |
    BPL CODE_03ABF4               ;$03ABF0 |
    INC.B WorkRAM_Start           ;$03ABF2 |

CODE_03ABF4:
    INC.B WorkRAM_Start           ;$03ABF4 |

CODE_03ABF6:
    LDA.B WorkRAM_Start           ;$03ABF6 |
    ASL A                         ;$03ABF8 |
    TAX                           ;$03ABF9 |
    LDA.L DATA8_03AC0E,X          ;$03ABFA |
    STA.W $76C7,Y                 ;$03ABFE |
    LDA.L DATA8_03AC14,X          ;$03AC01 |
    CMP.W #$FFFF                  ;$03AC05 |
    BEQ CODE_03AC0D               ;$03AC08 |
    STA.W $7499,Y                 ;$03AC0A |

CODE_03AC0D:
    RTL                           ;$03AC0D |

DATA8_03AC0E:
    db $00,$00,$02,$00,$04,$00    ;$03AC0E |

DATA8_03AC14:
    db $FF,$FF,$00,$40,$00,$C0    ;$03AC14 |

DATA8_03AC1A:
    db $00,$00,$00,$40,$00,$C0,$22,$37;$03AC1A |
    db $AC,$03,$AA,$BF,$2F,$AC,$03,$29;$03AC22 |
    db $FF,$00,$6B,$04,$04,$00,$02,$02;$03AC2A |
    db $02,$00,$04,$04,$04        ;$03AC32 |

CODE_FL_03AC37:
    ASL A                         ;$03AC37 |
    ROL A                         ;$03AC38 |
    ROL A                         ;$03AC39 |
    ROL A                         ;$03AC3A |
    AND.W #$0007                  ;$03AC3B |
    RTL                           ;$03AC3E |
    db $49,$FF,$FF,$1A            ;$03AC3F |

CODE_FL_03AC43:
    PHA                           ;$03AC43 |
    XBA                           ;$03AC44 |
    AND.W #$FF00                  ;$03AC45 |
    TAX                           ;$03AC48 |
    PLA                           ;$03AC49 |
    AND.W #$FF00                  ;$03AC4A |
    BPL CODE_03AC52               ;$03AC4D |
    ORA.W #$00FF                  ;$03AC4F |

CODE_03AC52:
    XBA                           ;$03AC52 |
    RTL                           ;$03AC53 |

CODE_FL_03AC54:
    LDY.B $39                     ;$03AC54 |
    LDA.W $368E,Y                 ;$03AC56 |
    AND.W P2_CurrentXDirectionalInput,Y;$03AC59 |
    XBA                           ;$03AC5C |
    TAX                           ;$03AC5D |
    BEQ CODE_03AC7D               ;$03AC5E |
    LDA.L DATA8_03AFE9,X          ;$03AC60 |
    AND.W #$FF00                  ;$03AC64 |
    STA.W $7485,Y                 ;$03AC67 |
    LDA.L DATA8_03B009,X          ;$03AC6A |
    AND.W #$FF00                  ;$03AC6E |
    BEQ CODE_03AC7D               ;$03AC71 |
    CMP.W $36FA,Y                 ;$03AC73 |
    BEQ CODE_03AC7D               ;$03AC76 |
    STA.W $36FA,Y                 ;$03AC78 |
    SEC                           ;$03AC7B |
    RTL                           ;$03AC7C |

CODE_03AC7D:
    CLC                           ;$03AC7D |
    RTL                           ;$03AC7E |

CODE_FL_03AC7F:
    STA.B WorkRAM_Start           ;$03AC7F |
    LDY.B $39                     ;$03AC81 |
    LDA.W Obj_YPosition,Y         ;$03AC83 |
    CLC                           ;$03AC86 |
    ADC.W $76AF,Y                 ;$03AC87 |
    SEC                           ;$03AC8A |
    SBC.W Screen_EntityPosY       ;$03AC8B |
    CMP.B WorkRAM_Start           ;$03AC8E |
    CLC                           ;$03AC90 |
    BPL CODE_03AC94               ;$03AC91 |
    SEC                           ;$03AC93 |

CODE_03AC94:
    RTL                           ;$03AC94 |

CODE_FL_03AC95:
    LDA.W #$0002                  ;$03AC95 |
    LDX.W $36FA,Y                 ;$03AC98 |
    BPL CODE_03ACA0               ;$03AC9B |
    LDA.W #$0004                  ;$03AC9D |

CODE_03ACA0:
    STA.W $74C9,Y                 ;$03ACA0 |
    TXA                           ;$03ACA3 |
    STA.W Obj_VAR1,Y              ;$03ACA4 |
    RTL                           ;$03ACA7 |

CODE_FL_03ACA8:
    LDA.W #$0004                  ;$03ACA8 |
    LDX.W $36FA,Y                 ;$03ACAB |
    BPL CODE_03ACB3               ;$03ACAE |
    LDA.W #$0002                  ;$03ACB0 |

CODE_03ACB3:
    STA.W $74C9,Y                 ;$03ACB3 |
    TXA                           ;$03ACB6 |
    EOR.W #$8000                  ;$03ACB7 |
    STA.W Obj_VAR1,Y              ;$03ACBA |
    RTL                           ;$03ACBD |

CODE_FL_03ACBE:
    LDY.B $39                     ;$03ACBE |
    LDA.W $74C9,Y                 ;$03ACC0 |
    BEQ CODE_03ACCB               ;$03ACC3 |
    EOR.W #$0006                  ;$03ACC5 |
    STA.W $74C9,Y                 ;$03ACC8 |

CODE_03ACCB:
    RTL                           ;$03ACCB |

CODE_FL_03ACCC:
    STA.W $37A2,Y                 ;$03ACCC |
    LDA.W #$0002                  ;$03ACCF |
    LDX.W Obj_VAR1,Y              ;$03ACD2 |
    BPL CODE_03ACDA               ;$03ACD5 |
    LDA.W #$0004                  ;$03ACD7 |

CODE_03ACDA:
    STA.W $74C9,Y                 ;$03ACDA |
    RTL                           ;$03ACDD |

CODE_FL_03ACDE:
    LDY.B $39                     ;$03ACDE |

CODE_FL_03ACE0:
    LDA.W #$0000                  ;$03ACE0 |
    STA.W Obj_YSpeed,Y            ;$03ACE3 |
    STA.W $74BD,Y                 ;$03ACE6 |

CODE_FL_03ACE9:
    LDY.B $39                     ;$03ACE9 |

CODE_FL_03ACEB:
    LDA.W #$0000                  ;$03ACEB |
    STA.W Obj_XSpeed,Y            ;$03ACEE |
    STA.W $37A2,Y                 ;$03ACF1 |
    STA.W $74C9,Y                 ;$03ACF4 |
    RTL                           ;$03ACF7 |

CODE_FL_03ACF8:
    LDY.B $39                     ;$03ACF8 |
    LDA.W #$0000                  ;$03ACFA |
    STA.W $7677,Y                 ;$03ACFD |
    STA.W $767B,Y                 ;$03AD00 |
    STA.W $767F,Y                 ;$03AD03 |
    STA.W $7683,Y                 ;$03AD06 |
    RTL                           ;$03AD09 |

CODE_FL_03AD0A:
    LDA.W #$0000                  ;$03AD0A |
    STA.W $7563                   ;$03AD0D |
    STA.W $766B,Y                 ;$03AD10 |
    STA.W $766F,Y                 ;$03AD13 |
    STA.W $7673,Y                 ;$03AD16 |
    RTL                           ;$03AD19 |

CODE_FL_03AD1A:
    LDY.B $39                     ;$03AD1A |

CODE_FL_03AD1C:
    LDA.W $36FA,Y                 ;$03AD1C |
    STA.W $7657,Y                 ;$03AD1F |
    LDA.W #$0000                  ;$03AD22 |
    STA.W $765B,Y                 ;$03AD25 |
    STA.W $765F,Y                 ;$03AD28 |
    STA.W $7663,Y                 ;$03AD2B |
    STA.W $7667,Y                 ;$03AD2E |
    RTL                           ;$03AD31 |

CODE_FL_03AD32:
    LDY.B $39                     ;$03AD32 |

CODE_FL_03AD34:
    LDA.W $36FA,Y                 ;$03AD34 |
    STA.W $768F,Y                 ;$03AD37 |
    LDA.W #$0000                  ;$03AD3A |
    STA.W $7693,Y                 ;$03AD3D |
    STA.W $7697,Y                 ;$03AD40 |
    STA.W $769B,Y                 ;$03AD43 |
    STA.W $769F,Y                 ;$03AD46 |
    STA.W $76A3,Y                 ;$03AD49 |
    STA.W $76A7,Y                 ;$03AD4C |
    STA.W $76AB,Y                 ;$03AD4F |
    STA.W $76AF,Y                 ;$03AD52 |
    RTL                           ;$03AD55 |

CODE_FL_03AD56:
    LDX.B $39                     ;$03AD56 |
    CMP.B $A2,X                   ;$03AD58 |
    BPL CODE_03AD5E               ;$03AD5A |
    STA.B $A2,X                   ;$03AD5C |

CODE_03AD5E:
    RTL                           ;$03AD5E |

CODE_FL_03AD5F:
    LDA.W Obj_YSpeed,Y            ;$03AD5F |
    PHP                           ;$03AD62 |
    BPL CODE_03AD69               ;$03AD63 |
    EOR.W #$FFFF                  ;$03AD65 |
    INC A                         ;$03AD68 |

CODE_03AD69:
    LSR A                         ;$03AD69 |
    LSR A                         ;$03AD6A |
    PLP                           ;$03AD6B |
    BPL CODE_03AD72               ;$03AD6C |
    EOR.W #$FFFF                  ;$03AD6E |
    INC A                         ;$03AD71 |

CODE_03AD72:
    STA.W Obj_YSpeed,Y            ;$03AD72 |
    RTL                           ;$03AD75 |

CODE_FL_03AD76:
    LDY.B $39                     ;$03AD76 |
    LDA.W Obj_XSpeed,Y            ;$03AD78 |
    BMI CODE_03AD90               ;$03AD7B |
    BNE CODE_03AD86               ;$03AD7D |
    STA.W $74C9,Y                 ;$03AD7F |
    STA.W $37A2,Y                 ;$03AD82 |
    RTL                           ;$03AD85 |

CODE_03AD86:
    STA.W $37A2,Y                 ;$03AD86 |
    LDA.W #$0002                  ;$03AD89 |
    STA.W $74C9,Y                 ;$03AD8C |
    RTL                           ;$03AD8F |

CODE_03AD90:
    EOR.W #$FFFF                  ;$03AD90 |
    INC A                         ;$03AD93 |
    STA.W $37A2,Y                 ;$03AD94 |
    LDA.W #$0004                  ;$03AD97 |
    STA.W $74C9,Y                 ;$03AD9A |
    RTL                           ;$03AD9D |

CODE_FL_03AD9E:
    PHY                           ;$03AD9E |
    TXY                           ;$03AD9F |
    BEQ CODE_03ADA6               ;$03ADA0 |
    JSL.L CODE_FL_03AE29          ;$03ADA2 |

CODE_03ADA6:
    PLY                           ;$03ADA6 |
    BEQ CODE_03ADAD               ;$03ADA7 |
    JSL.L CODE_FL_03B04F          ;$03ADA9 |

CODE_03ADAD:
    JML.L CODE_FL_03A4A4          ;$03ADAD |

CODE_FL_03ADB1:
    PHY                           ;$03ADB1 |
    TXY                           ;$03ADB2 |
    BEQ CODE_03ADB9               ;$03ADB3 |
    JSL.L CODE_FL_03AE29          ;$03ADB5 |

CODE_03ADB9:
    LDX.B $39                     ;$03ADB9 |
    PLY                           ;$03ADBB |
    BEQ CODE_03ADCD               ;$03ADBC |
    LDA.W $74BD,X                 ;$03ADBE |
    BEQ CODE_03ADC9               ;$03ADC1 |
    DEC.W $74BD,X                 ;$03ADC3 |
    LDY.W #$0002                  ;$03ADC6 |

CODE_03ADC9:
    JSL.L CODE_FL_03B04F          ;$03ADC9 |

CODE_03ADCD:
    JML.L CODE_FL_03A4A4          ;$03ADCD |

CODE_FL_03ADD1:
    PHY                           ;$03ADD1 |
    TXY                           ;$03ADD2 |
    BEQ CODE_03ADD9               ;$03ADD3 |
    JSL.L CODE_FL_03AE29          ;$03ADD5 |

CODE_03ADD9:
    PLY                           ;$03ADD9 |
    BEQ CODE_03ADE0               ;$03ADDA |
    JSL.L CODE_FL_03B04F          ;$03ADDC |

CODE_03ADE0:
    JML.L CODE_FL_03A4A4          ;$03ADE0 |

CODE_FL_03ADE4:
    PHY                           ;$03ADE4 |
    TXY                           ;$03ADE5 |
    BEQ CODE_03ADEC               ;$03ADE6 |
    JSL.L CODE_FL_03AE29          ;$03ADE8 |

CODE_03ADEC:
    LDX.B $39                     ;$03ADEC |
    PLY                           ;$03ADEE |
    BEQ CODE_03AE00               ;$03ADEF |
    LDA.W $74BD,X                 ;$03ADF1 |
    BEQ CODE_03ADFC               ;$03ADF4 |
    DEC.W $74BD,X                 ;$03ADF6 |
    LDY.W #$0002                  ;$03ADF9 |

CODE_03ADFC:
    JSL.L CODE_FL_03B04F          ;$03ADFC |

CODE_03AE00:
    JML.L CODE_FL_03A4A4          ;$03AE00 |

CODE_FL_03AE04:
    STA.B WorkRAM_Start           ;$03AE04 |
    LDA.W $74BD,Y                 ;$03AE06 |
    BEQ CODE_03AE0E               ;$03AE09 |
    LDX.B WorkRAM_Start           ;$03AE0B |
    DEC A                         ;$03AE0D |

CODE_03AE0E:
    STA.W $74BD,Y                 ;$03AE0E |
    JML.L CODE_FL_03B079          ;$03AE11 |

CODE_FL_03AE15:
    STA.B WorkRAM_Start           ;$03AE15 |
    TXY                           ;$03AE17 |
    LDX.B $39                     ;$03AE18 |
    LDA.W $74BD,X                 ;$03AE1A |
    BEQ CODE_03AE22               ;$03AE1D |
    LDY.B WorkRAM_Start           ;$03AE1F |
    DEC A                         ;$03AE21 |

CODE_03AE22:
    STA.W $74BD,X                 ;$03AE22 |
    JML.L CODE_FL_03B04F          ;$03AE25 |

CODE_FL_03AE29:
    LDA.B $9C                     ;$03AE29 |
    LDX.B $39                     ;$03AE2B |
    CPX.W #$0002                  ;$03AE2D |
    BEQ CODE_03AE34               ;$03AE30 |
    LDA.B $9E                     ;$03AE32 |

CODE_03AE34:
    STA.B SNES_WaitForCommand_waitForMessage;$03AE34 |
    LDA.W #$00C4                  ;$03AE36 |
    STA.B $16                     ;$03AE39 |
    LDA.B [SNES_WaitForCommand_waitForMessage],Y;$03AE3B |
    TAX                           ;$03AE3D |
    TDC                           ;$03AE3E |
    TAY                           ;$03AE3F |
    LDA.W #$0009                  ;$03AE40 |
    PHB                           ;$03AE43 |
    MVN $00,$C4                   ;$03AE44 |
    PLB                           ;$03AE47 |
    LDY.B $39                     ;$03AE48 |
    LDA.W $74C5,Y                 ;$03AE4A |
    CMP.W #$0100                  ;$03AE4D |
    BEQ CODE_03AE56               ;$03AE50 |
    JSL.L CODE_FL_03AE59          ;$03AE52 |

CODE_03AE56:
    JMP.W CODE_JP_03AE96          ;$03AE56 |

CODE_FL_03AE59:
    STZ.W HW_MCNT                 ;$03AE59 |
    LDY.B $39                     ;$03AE5C |
    LDA.W $74C5,Y                 ;$03AE5E |
    STA.W HW_MA                   ;$03AE61 |
    LDA.B $04                     ;$03AE64 |
    STA.W HW_MB                   ;$03AE66 |
    LDA.B $06                     ;$03AE69 |
    NOP                           ;$03AE6B |
    LDX.W $2307                   ;$03AE6C |
    STA.W HW_MB                   ;$03AE6F |
    STX.B $04                     ;$03AE72 |
    LDA.B $08                     ;$03AE74 |
    LDX.W $2307                   ;$03AE76 |
    STA.W HW_MB                   ;$03AE79 |
    STX.B $06                     ;$03AE7C |
    NOP                           ;$03AE7E |
    LDX.W $2307                   ;$03AE7F |
    STX.B $08                     ;$03AE82 |
    RTL                           ;$03AE84 |

CODE_FL_03AE85:
    TXY                           ;$03AE85 |
    JMP.W CODE_FL_03AE29          ;$03AE86 |

CODE_JL_03AE89:
    TDC                           ;$03AE89 |
    TAY                           ;$03AE8A |
    LDA.W #$0009                  ;$03AE8B |
    PHB                           ;$03AE8E |
    MVN $00,$C4                   ;$03AE8F |
    PLB                           ;$03AE92 |
    JMP.W CODE_JP_03AE96          ;$03AE93 |

CODE_JP_03AE96:
    LDY.B $39                     ;$03AE96 |
    LDA.B CompressedDataAddr      ;$03AE98 |
    BEQ CODE_03AEA3               ;$03AE9A |
    LDA.W $368E,Y                 ;$03AE9C |
    AND.B (CompressedDataAddr),Y  ;$03AE9F |
    BNE CODE_03AEC0               ;$03AEA1 |

CODE_03AEA3:
    LDA.B WorkRAM_Start           ;$03AEA3 |
    BEQ CODE_03AEC0               ;$03AEA5 |
    CMP.W #$FFFF                  ;$03AEA7 |
    BNE CODE_03AEB9               ;$03AEAA |
    LDA.W #$0100                  ;$03AEAC |
    LDX.W $36FA,Y                 ;$03AEAF |
    BPL CODE_03AEC5               ;$03AEB2 |
    LDA.W #$0200                  ;$03AEB4 |
    BRA CODE_03AEC5               ;$03AEB7 |

CODE_03AEB9:
    LDA.W $368E,Y                 ;$03AEB9 |
    AND.B (WorkRAM_Start),Y       ;$03AEBC |
    BNE CODE_03AEC5               ;$03AEBE |

CODE_03AEC0:
    LDA.W #$FFFF                  ;$03AEC0 |
    BNE CODE_03AED8               ;$03AEC3 |

CODE_03AEC5:
    XBA                           ;$03AEC5 |
    TAX                           ;$03AEC6 |
    LDA.L DATA8_03B009,X          ;$03AEC7 |
    AND.W #$FF00                  ;$03AECB |
    STA.W $36FA,Y                 ;$03AECE |
    LDA.L DATA8_03AFE9,X          ;$03AED1 |
    AND.W #$FF00                  ;$03AED5 |

CODE_03AED8:
    PHA                           ;$03AED8 |
    LDA.W $368E,Y                 ;$03AED9 |
    AND.W P2_CurrentXDirectionalInput,Y;$03AEDC |
    XBA                           ;$03AEDF |
    TAX                           ;$03AEE0 |
    LDA.L DATA8_03AFE9,X          ;$03AEE1 |
    AND.W #$FF00                  ;$03AEE5 |
    BEQ CODE_03AEED               ;$03AEE8 |
    STA.W $7485,Y                 ;$03AEEA |

CODE_03AEED:
    PLA                           ;$03AEED |
    JMP.W CODE_JP_03AEF1          ;$03AEEE |

CODE_JP_03AEF1:
    CMP.W #$FFFF                  ;$03AEF1 |
    BEQ CODE_03AF0E               ;$03AEF4 |
    LSR A                         ;$03AEF6 |
    STA.B $28                     ;$03AEF7 |
    LDA.W Obj_VAR1,Y              ;$03AEF9 |
    ASL A                         ;$03AEFC |
    LDA.W #$0400                  ;$03AEFD |
    BCC CODE_03AF05               ;$03AF00 |
    LDA.W #$0C00                  ;$03AF02 |

CODE_03AF05:
    CLC                           ;$03AF05 |
    ADC.B $28                     ;$03AF06 |
    XBA                           ;$03AF08 |
    TAX                           ;$03AF09 |
    JSR.W (DATA8_03AF6A,X)        ;$03AF0A |
    RTL                           ;$03AF0D |

CODE_03AF0E:
    JSR.W CODE_FN_03AF12          ;$03AF0E |
    RTL                           ;$03AF11 |

CODE_FN_03AF12:
    LDA.W $37A2,Y                 ;$03AF12 |
    SEC                           ;$03AF15 |
    SBC.B $08                     ;$03AF16 |
    BPL CODE_03AF20               ;$03AF18 |
    LDA.W #$0000                  ;$03AF1A |
    STA.W $74C9,Y                 ;$03AF1D |

CODE_03AF20:
    STA.W $37A2,Y                 ;$03AF20 |
    RTS                           ;$03AF23 |

CODE_JP_03AF24:
    LDA.W $37A2,Y                 ;$03AF24 |
    SEC                           ;$03AF27 |
    SBC.B $06                     ;$03AF28 |
    BPL CODE_03AF32               ;$03AF2A |
    LDA.W #$0000                  ;$03AF2C |
    STA.W $74C9,Y                 ;$03AF2F |

CODE_03AF32:
    STA.W $37A2,Y                 ;$03AF32 |
    RTS                           ;$03AF35 |

CODE_JP_03AF36:
    LDA.W #$0002                  ;$03AF36 |
    STA.W $74C9,Y                 ;$03AF39 |
    BRA CODE_03AF44               ;$03AF3C |

CODE_JP_03AF3E:
    LDA.W #$0004                  ;$03AF3E |
    STA.W $74C9,Y                 ;$03AF41 |

CODE_03AF44:
    LDA.W $37A2,Y                 ;$03AF44 |
    CMP.B $04                     ;$03AF47 |
    BMI CODE_03AF5D               ;$03AF49 |
    SEC                           ;$03AF4B |
    SBC.B $06                     ;$03AF4C |
    CMP.B $04                     ;$03AF4E |
    BPL CODE_03AF59               ;$03AF50 |
    LDA.B $04                     ;$03AF52 |
    BNE CODE_03AF59               ;$03AF54 |
    STA.W $74C9,Y                 ;$03AF56 |

CODE_03AF59:
    STA.W $37A2,Y                 ;$03AF59 |
    RTS                           ;$03AF5C |

CODE_03AF5D:
    CLC                           ;$03AF5D |
    ADC.B $06                     ;$03AF5E |
    CMP.B $04                     ;$03AF60 |
    BMI CODE_03AF66               ;$03AF62 |
    LDA.B $04                     ;$03AF64 |

CODE_03AF66:
    STA.W $37A2,Y                 ;$03AF66 |
    RTS                           ;$03AF69 |

DATA8_03AF6A:
    db $24,$AF,$24,$AF,$24,$AF,$24,$AF;$03AF6A |
    db $24,$AF,$24,$AF,$24,$AF,$24,$AF;$03AF72 |
    db $36,$AF,$36,$AF,$36,$AF,$36,$AF;$03AF7A |
    db $36,$AF,$24,$AF,$24,$AF,$24,$AF;$03AF82 |
    db $36,$AF,$36,$AF,$36,$AF,$36,$AF;$03AF8A |
    db $36,$AF,$24,$AF,$24,$AF,$24,$AF;$03AF92 |
    db $36,$AF,$36,$AF,$36,$AF,$36,$AF;$03AF9A |
    db $36,$AF,$24,$AF,$24,$AF,$24,$AF;$03AFA2 |
    db $24,$AF,$24,$AF,$24,$AF,$24,$AF;$03AFAA |
    db $24,$AF,$24,$AF,$24,$AF,$24,$AF;$03AFB2 |
    db $3E,$AF,$24,$AF,$24,$AF,$24,$AF;$03AFBA |
    db $3E,$AF,$3E,$AF,$3E,$AF,$3E,$AF;$03AFC2 |
    db $3E,$AF,$24,$AF,$24,$AF,$24,$AF;$03AFCA |
    db $3E,$AF,$3E,$AF,$3E,$AF,$3E,$AF;$03AFD2 |
    db $3E,$AF,$24,$AF,$24,$AF,$24,$AF;$03AFDA |
    db $3E,$AF,$3E,$AF,$3E,$AF,$3E;$03AFE2 |

DATA8_03AFE9:
    db $AF,$00,$40,$C0,$00,$00,$20,$C0;$03AFE9 |
    db $00,$00,$40,$C0,$00,$00,$00,$00;$03AFF1 |

DATA8_03AFF9:
    db $00,$00,$40,$C0,$00,$80,$60,$A0;$03AFF9 |
    db $00,$00,$20,$E0,$00,$00,$00,$00;$03B001 |

DATA8_03B009:
    db $00,$00,$40,$C0,$00,$00,$40,$C0;$03B009 |
    db $00,$00,$40,$C0,$00,$00,$00,$00;$03B011 |
    db $00,$10,$04,$0C,$10,$08,$06,$0A;$03B019 |
    db $10,$00,$02,$0E,$00,$00,$00,$00;$03B021 |
    db $00                        ;$03B029 |

DATA8_03B02A:
    db $00,$02,$04,$00,$00,$02,$04,$00;$03B02A |
    db $00,$02,$04,$00,$00,$00,$00,$00;$03B032 |

CODE_FL_03B03A:
    LDX.B $39                     ;$03B03A |
    LDA.W $74BD,X                 ;$03B03C |
    BEQ CODE_FL_03B04F            ;$03B03F |
    DEC.W $74BD,X                 ;$03B041 |
    LDY.W #$0002                  ;$03B044 |
    CPX.W #$0002                  ;$03B047 |
    BEQ CODE_FL_03B04F            ;$03B04A |
    LDY.W #$0002                  ;$03B04C |

CODE_FL_03B04F:
    LDA.B $A0                     ;$03B04F |
    LDX.B $39                     ;$03B051 |
    CPX.W #$0002                  ;$03B053 |
    BEQ CODE_03B05A               ;$03B056 |
    LDA.B $A2                     ;$03B058 |

CODE_03B05A:
    STA.B SNES_WaitForCommand_waitForMessage;$03B05A |
    LDA.W #$00C4                  ;$03B05C |
    STA.B $16                     ;$03B05F |
    LDA.B [SNES_WaitForCommand_waitForMessage],Y;$03B061 |
    STA.B SNES_WaitForCommand_waitForMessage;$03B063 |
    BRA CODE_03B084               ;$03B065 |

CODE_FL_03B067:
    TXY                           ;$03B067 |
    JMP.W CODE_FL_03B03A          ;$03B068 |
    LDY.B $39                     ;$03B06B |
    LDA.W $74BD,Y                 ;$03B06D |
    BEQ CODE_FL_03B079            ;$03B070 |
    DEC A                         ;$03B072 |
    STA.W $74BD,Y                 ;$03B073 |
    LDX.W #$0002                  ;$03B076 |

CODE_FL_03B079:
    TXY                           ;$03B079 |
    JMP.W CODE_FL_03B04F          ;$03B07A |
    STX.B SNES_WaitForCommand_waitForMessage;$03B07D |
    LDA.W #$0000                  ;$03B07F |
    STA.B $16                     ;$03B082 |

CODE_03B084:
    LDY.W #$0002                  ;$03B084 |
    LDA.B [SNES_WaitForCommand_waitForMessage];$03B087 |
    STA.B WorkRAM_Start           ;$03B089 |
    PHP                           ;$03B08B |
    LDA.B [SNES_WaitForCommand_waitForMessage],Y;$03B08C |
    STA.B CompressedDataAddr      ;$03B08E |
    LDY.B $39                     ;$03B090 |
    LDA.W Obj_YSpeed,Y            ;$03B092 |
    PLP                           ;$03B095 |
    BMI CODE_03B0B6               ;$03B096 |
    CMP.B WorkRAM_Start           ;$03B098 |
    BMI CODE_03B0A9               ;$03B09A |
    SEC                           ;$03B09C |
    SBC.B CompressedDataAddr      ;$03B09D |
    CMP.B WorkRAM_Start           ;$03B09F |
    BPL CODE_03B0A5               ;$03B0A1 |
    LDA.B WorkRAM_Start           ;$03B0A3 |

CODE_03B0A5:
    STA.W Obj_YSpeed,Y            ;$03B0A5 |
    RTL                           ;$03B0A8 |

CODE_03B0A9:
    CLC                           ;$03B0A9 |
    ADC.B CompressedDataAddr      ;$03B0AA |
    CMP.B WorkRAM_Start           ;$03B0AC |
    BMI CODE_03B0A5               ;$03B0AE |
    LDA.B WorkRAM_Start           ;$03B0B0 |
    STA.W Obj_YSpeed,Y            ;$03B0B2 |
    RTL                           ;$03B0B5 |

CODE_03B0B6:
    CMP.B WorkRAM_Start           ;$03B0B6 |
    BPL CODE_03B0C6               ;$03B0B8 |
    SEC                           ;$03B0BA |
    SBC.B CompressedDataAddr      ;$03B0BB |
    CMP.B WorkRAM_Start           ;$03B0BD |
    BMI CODE_03B0C3               ;$03B0BF |
    LDA.B WorkRAM_Start           ;$03B0C1 |

CODE_03B0C3:
    STA.W Obj_YSpeed,Y            ;$03B0C3 |

CODE_03B0C6:
    CLC                           ;$03B0C6 |
    ADC.B CompressedDataAddr      ;$03B0C7 |
    CMP.B WorkRAM_Start           ;$03B0C9 |
    BPL CODE_03B0A5               ;$03B0CB |
    LDA.B WorkRAM_Start           ;$03B0CD |
    STA.W Obj_YSpeed,Y            ;$03B0CF |
    RTL                           ;$03B0D2 |
    STA.B SNES_WaitForCommand_waitForMessage;$03B0D3 |
    STX.B $16                     ;$03B0D5 |
    STY.B $18                     ;$03B0D7 |
    STX.B $1A                     ;$03B0D9 |
    LDY.B $39                     ;$03B0DB |
    LDX.W $74C9,Y                 ;$03B0DD |
    LDA.W $7509,Y                 ;$03B0E0 |
    BEQ CODE_03B0ED               ;$03B0E3 |
    DEC A                         ;$03B0E5 |
    STA.W $7509,Y                 ;$03B0E6 |
    JSR.W (CODE_03B0F1,X)         ;$03B0E9 |
    RTL                           ;$03B0EC |

CODE_03B0ED:
    JSR.W (LOOSE_OP_03B0F7,X)     ;$03B0ED |
    RTL                           ;$03B0F0 |

CODE_03B0F1:
    SBC.W $02B0,X                 ;$03B0F1 |
    LDA.B ($24),Y                 ;$03B0F4 |
    LDA.B ($46),Y                 ;$03B0F6 |
    LDA.B ($4B),Y                 ;$03B0F8 |
    LDA.B ($69),Y                 ;$03B0FA |
    LDA.B (HUD_Lives),Y           ;$03B0FC |
    PLX                           ;$03B0FE |
    ROL.B $30,X                   ;$03B0FF |
    JSL.L DATA8_36F6BE            ;$03B101 |
    LDA.L DATA8_03B1D3,X          ;$03B105 |
    AND.W #$00FF                  ;$03B109 |
    TAY                           ;$03B10C |
    LDA.B [SNES_WaitForCommand_waitForMessage],Y;$03B10D |
    STA.B $04                     ;$03B10F |
    INY                           ;$03B111 |
    INY                           ;$03B112 |
    LDA.B [SNES_WaitForCommand_waitForMessage],Y;$03B113 |
    STA.B $06                     ;$03B115 |
    LDY.B $39                     ;$03B117 |
    LDA.W $36FA,Y                 ;$03B119 |
    BPL CODE_03B121               ;$03B11C |
    JMP.W CODE_JP_03AF24          ;$03B11E |

CODE_03B121:
    JMP.W CODE_JP_03AF36          ;$03B121 |
    LDX.W $36F6,Y                 ;$03B124 |
    LDA.L DATA8_03B1DB,X          ;$03B127 |
    AND.W #$00FF                  ;$03B12B |
    TAY                           ;$03B12E |
    LDA.B [SNES_WaitForCommand_waitForMessage],Y;$03B12F |
    STA.B $04                     ;$03B131 |
    INY                           ;$03B133 |
    INY                           ;$03B134 |
    LDA.B [SNES_WaitForCommand_waitForMessage],Y;$03B135 |
    STA.B $06                     ;$03B137 |
    LDY.B $39                     ;$03B139 |
    LDA.W $36FA,Y                 ;$03B13B |
    BMI CODE_03B143               ;$03B13E |
    JMP.W CODE_JP_03AF24          ;$03B140 |

CODE_03B143:
    JMP.W CODE_JP_03AF3E          ;$03B143 |
    LDA.W $36FA,Y                 ;$03B146 |
    BMI CODE_03B169               ;$03B149 |
    LDA.W $36F6,Y                 ;$03B14B |
    TAX                           ;$03B14E |
    ASL A                         ;$03B14F |
    PHA                           ;$03B150 |
    LDA.L DATA8_03B1D3,X          ;$03B151 |
    AND.W #$00FF                  ;$03B155 |
    TAY                           ;$03B158 |
    LDA.B [$18],Y                 ;$03B159 |
    STA.B $04                     ;$03B15B |
    INY                           ;$03B15D |
    INY                           ;$03B15E |
    LDA.B [$18],Y                 ;$03B15F |
    STA.B $06                     ;$03B161 |
    LDY.B $39                     ;$03B163 |
    PLX                           ;$03B165 |
    JMP.W (CODE_03B1B3,X)         ;$03B166 |

CODE_03B169:
    LDA.W $36F6,Y                 ;$03B169 |
    TAX                           ;$03B16C |
    ASL A                         ;$03B16D |
    PHA                           ;$03B16E |
    LDA.L DATA8_03B1DB,X          ;$03B16F |
    AND.W #$00FF                  ;$03B173 |
    TAY                           ;$03B176 |
    LDA.B [$18],Y                 ;$03B177 |
    STA.B $04                     ;$03B179 |
    INY                           ;$03B17B |
    INY                           ;$03B17C |
    LDA.B [$18],Y                 ;$03B17D |
    STA.B $06                     ;$03B17F |
    LDY.B $39                     ;$03B181 |
    PLX                           ;$03B183 |
    JMP.W (DATA8_03B1C3,X)        ;$03B184 |
    LDA.W $36FA,Y                 ;$03B187 |
    BPL CODE_03B18F               ;$03B18A |
    JMP.W CODE_JP_03AF24          ;$03B18C |

CODE_03B18F:
    JMP.W CODE_JP_03AF36          ;$03B18F |
    LDA.W $36FA,Y                 ;$03B192 |
    BMI CODE_03B19A               ;$03B195 |
    JMP.W CODE_JP_03AF24          ;$03B197 |

CODE_03B19A:
    JMP.W CODE_JP_03AF3E          ;$03B19A |
    LDA.W $74C9,Y                 ;$03B19D |
    BEQ CODE_03B1A5               ;$03B1A0 |
    JMP.W CODE_JP_03AF24          ;$03B1A2 |

CODE_03B1A5:
    JMP.W CODE_JP_03AF36          ;$03B1A5 |
    LDA.W $74C9,Y                 ;$03B1A8 |
    BEQ CODE_03B1B0               ;$03B1AB |
    JMP.W CODE_JP_03AF24          ;$03B1AD |

CODE_03B1B0:
    JMP.W CODE_JP_03AF3E          ;$03B1B0 |

CODE_03B1B3:
    STA.B [UpdateStatusBar]       ;$03B1B3 |
    db $A8,$B1,$A8,$B1,$A8,$B1,$A5,$B1;$03B1B5 |
    db $A5,$B1,$A5,$B1,$87,$B1    ;$03B1BD |

DATA8_03B1C3:
    db $92,$B1,$B0,$B1,$B0,$B1,$B0,$B1;$03B1C3 |
    db $9D,$B1,$9D,$B1,$9D,$B1,$92,$B1;$03B1CB |

DATA8_03B1D3:
    db $00,$04,$08,$0C,$10,$14,$18,$1C;$03B1D3 |

DATA8_03B1DB:
    db $00,$10,$14,$18,$04,$08,$0C,$1C;$03B1DB |

CODE_FL_03B1E3:
    STA.B SNES_WaitForCommand_waitForMessage;$03B1E3 |
    STX.B $16                     ;$03B1E5 |
    LDY.B $39                     ;$03B1E7 |
    LDA.W $36F6,Y                 ;$03B1E9 |
    LDX.W $36FA,Y                 ;$03B1EC |
    BPL CODE_03B1F5               ;$03B1EF |
    CLC                           ;$03B1F1 |
    ADC.W #$0008                  ;$03B1F2 |

CODE_03B1F5:
    TAX                           ;$03B1F5 |
    LDA.L DATA8_03B1D3,X          ;$03B1F6 |
    AND.W #$00FF                  ;$03B1FA |
    TAY                           ;$03B1FD |
    LDA.B [SNES_WaitForCommand_waitForMessage],Y;$03B1FE |
    STA.B $04                     ;$03B200 |
    INY                           ;$03B202 |
    INY                           ;$03B203 |
    LDA.B [SNES_WaitForCommand_waitForMessage],Y;$03B204 |
    STA.B $06                     ;$03B206 |
    JSL.L CODE_FL_03AE59          ;$03B208 |
    LDX.B $39                     ;$03B20C |
    LDA.B $04                     ;$03B20E |
    BEQ CODE_03B21A               ;$03B210 |
    BMI CODE_03B217               ;$03B212 |
    JMP.W CODE_JP_03B21D          ;$03B214 |

CODE_03B217:
    JMP.W CODE_JP_03B244          ;$03B217 |

CODE_03B21A:
    JMP.W CODE_JP_03B271          ;$03B21A |

CODE_JP_03B21D:
    LDY.B $39                     ;$03B21D |
    LDX.W $74C9,Y                 ;$03B21F |
    LDA.L DATA8_03AC1A,X          ;$03B222 |
    BEQ CODE_03B230               ;$03B226 |
    CMP.W $36FA,Y                 ;$03B228 |
    BEQ CODE_03B230               ;$03B22B |
    JMP.W CODE_JP_03B271          ;$03B22D |

CODE_03B230:
    TYX                           ;$03B230 |
    JSR.W CODE_FN_03B280          ;$03B231 |
    LDA.W #$0002                  ;$03B234 |
    LDY.W $36FA,X                 ;$03B237 |
    BPL CODE_03B23F               ;$03B23A |
    LDA.W #$0004                  ;$03B23C |

CODE_03B23F:
    STA.W $74C9,X                 ;$03B23F |
    TXY                           ;$03B242 |
    RTL                           ;$03B243 |

CODE_JP_03B244:
    EOR.W #$FFFF                  ;$03B244 |
    INC A                         ;$03B247 |
    STA.B $04                     ;$03B248 |
    LDY.B $39                     ;$03B24A |
    LDX.W $74C9,Y                 ;$03B24C |
    LDA.L DATA8_03AC1A,X          ;$03B24F |
    BEQ CODE_03B25D               ;$03B253 |
    CMP.W $36FA,Y                 ;$03B255 |
    BNE CODE_03B25D               ;$03B258 |
    JMP.W CODE_JP_03B271          ;$03B25A |

CODE_03B25D:
    TYX                           ;$03B25D |
    JSR.W CODE_FN_03B280          ;$03B25E |
    LDA.W #$0004                  ;$03B261 |
    LDY.W $36FA,X                 ;$03B264 |
    BPL CODE_03B26C               ;$03B267 |
    LDA.W #$0002                  ;$03B269 |

CODE_03B26C:
    STA.W $74C9,X                 ;$03B26C |
    TXY                           ;$03B26F |
    RTL                           ;$03B270 |

CODE_JP_03B271:
    LDX.B $39                     ;$03B271 |
    JSR.W CODE_FN_03B2A0          ;$03B273 |
    BNE CODE_03B27E               ;$03B276 |
    LDA.W #$0000                  ;$03B278 |
    STA.W $74C9,X                 ;$03B27B |

CODE_03B27E:
    TXY                           ;$03B27E |
    RTL                           ;$03B27F |

CODE_FN_03B280:
    LDA.B $A2,X                   ;$03B280 |
    CMP.B $04                     ;$03B282 |
    BEQ CODE_03B293               ;$03B284 |
    BPL CODE_03B294               ;$03B286 |
    CLC                           ;$03B288 |
    ADC.B $06                     ;$03B289 |
    CMP.B $04                     ;$03B28B |
    BMI CODE_03B291               ;$03B28D |
    LDA.B $04                     ;$03B28F |

CODE_03B291:
    STA.B $A2,X                   ;$03B291 |

CODE_03B293:
    RTS                           ;$03B293 |

CODE_03B294:
    SEC                           ;$03B294 |
    SBC.B $06                     ;$03B295 |
    CMP.B $04                     ;$03B297 |
    BPL CODE_03B29D               ;$03B299 |
    LDA.B $04                     ;$03B29B |

CODE_03B29D:
    STA.B $A2,X                   ;$03B29D |
    RTS                           ;$03B29F |

CODE_FN_03B2A0:
    LDA.B $A2,X                   ;$03B2A0 |
    BEQ CODE_03B2B0               ;$03B2A2 |
    SEC                           ;$03B2A4 |
    SBC.B $06                     ;$03B2A5 |
    BEQ CODE_03B2AB               ;$03B2A7 |
    BPL CODE_03B2AE               ;$03B2A9 |

CODE_03B2AB:
    LDA.W #$0000                  ;$03B2AB |

CODE_03B2AE:
    STA.B $A2,X                   ;$03B2AE |

CODE_03B2B0:
    RTS                           ;$03B2B0 |

CODE_FL_03B2B1:
    STY.B WorkRAM_Start           ;$03B2B1 |
    STA.B CompressedDataAddr      ;$03B2B3 |
    LDY.B $39                     ;$03B2B5 |
    LDA.W Obj_VAR5,Y              ;$03B2B7 |
    BEQ CODE_03B2C0               ;$03B2BA |
    DEC A                         ;$03B2BC |
    STA.W Obj_VAR5,Y              ;$03B2BD |

CODE_03B2C0:
    LDA.W $368E,Y                 ;$03B2C0 |
    BIT.W #$0400                  ;$03B2C3 |
    BNE CODE_03B302               ;$03B2C6 |
    BIT.W #$0800                  ;$03B2C8 |
    BNE CODE_03B2D2               ;$03B2CB |
    AND.W ButtonMap_P2Attack,Y    ;$03B2CD |
    BEQ CODE_03B300               ;$03B2D0 |

CODE_03B2D2:
    LDA.W Obj_VAR5,Y              ;$03B2D2 |
    BNE CODE_03B2E2               ;$03B2D5 |
    LDA.W #$0800                  ;$03B2D7 |
    ORA.W ButtonMap_P2Attack,Y    ;$03B2DA |
    AND.W P1_Frame_Gameplay,Y     ;$03B2DD |
    BNE CODE_03B2E7               ;$03B2E0 |

CODE_03B2E2:
    LDA.W Obj_YSpeed,Y            ;$03B2E2 |
    BMI CODE_03B300               ;$03B2E5 |

CODE_03B2E7:
    LDA.B WorkRAM_Start           ;$03B2E7 |
    STA.W Obj_YSpeed,Y            ;$03B2E9 |
    LDA.W #$000C                  ;$03B2EC |
    STA.W Obj_VAR5,Y              ;$03B2EF |
    LDA.W $74AD,Y                 ;$03B2F2 |
    CMP.W #$0002                  ;$03B2F5 |
    BNE CODE_03B300               ;$03B2F8 |
    LDA.W #$0001                  ;$03B2FA |
    STA.W $74CD,Y                 ;$03B2FD |

CODE_03B300:
    LDX.B CompressedDataAddr      ;$03B300 |

CODE_03B302:
    JSL.L CODE_FL_03B079          ;$03B302 |
    RTL                           ;$03B306 |

CODE_FL_03B307:
    STY.B WorkRAM_Start           ;$03B307 |
    STA.B CompressedDataAddr      ;$03B309 |
    LDY.B $39                     ;$03B30B |
    LDA.W $368E,Y                 ;$03B30D |
    BIT.W #$0400                  ;$03B310 |
    BNE CODE_03B339               ;$03B313 |
    BIT.W #$0800                  ;$03B315 |
    BNE CODE_03B31F               ;$03B318 |
    AND.W ButtonMap_P2Attack,Y    ;$03B31A |
    BEQ CODE_03B337               ;$03B31D |

CODE_03B31F:
    LDA.W Obj_YSpeed,Y            ;$03B31F |
    BMI CODE_03B337               ;$03B322 |
    LDA.B WorkRAM_Start           ;$03B324 |
    STA.W Obj_YSpeed,Y            ;$03B326 |
    LDA.W $74AD,Y                 ;$03B329 |
    CMP.W #$0002                  ;$03B32C |
    BNE CODE_03B337               ;$03B32F |
    LDA.W #$0001                  ;$03B331 |
    STA.W $74CD,Y                 ;$03B334 |

CODE_03B337:
    LDX.B CompressedDataAddr      ;$03B337 |

CODE_03B339:
    TXY                           ;$03B339 |
    JSL.L CODE_FL_03B04F          ;$03B33A |
    RTL                           ;$03B33E |

CODE_FL_03B33F:
    LDA.W ButtonMap_P2Attack,Y    ;$03B33F |
    ORA.W #$0C00                  ;$03B342 |
    STA.B $2C                     ;$03B345 |
    LDY.W #$0004                  ;$03B347 |
    LDA.W #$0006                  ;$03B34A |
    LDX.B $39                     ;$03B34D |
    JSL.L CODE_FL_03B357          ;$03B34F |
    JML.L CODE_FL_03A4A4          ;$03B353 |

CODE_FL_03B357:
    STA.B $28                     ;$03B357 |
    LDA.B $2C                     ;$03B359 |
    AND.W $368E,X                 ;$03B35B |
    STA.B $2A                     ;$03B35E |
    BNE CODE_03B364               ;$03B360 |
    LDY.B $28                     ;$03B362 |

CODE_03B364:
    LDA.B $A2                     ;$03B364 |
    STA.B SNES_WaitForCommand_waitForMessage;$03B366 |
    LDA.W #$00C4                  ;$03B368 |
    STA.B $16                     ;$03B36B |
    LDA.B [SNES_WaitForCommand_waitForMessage],Y;$03B36D |
    STA.B SNES_WaitForCommand_waitForMessage;$03B36F |
    LDY.W #$0002                  ;$03B371 |
    LDA.B [SNES_WaitForCommand_waitForMessage];$03B374 |
    STA.B WorkRAM_Start           ;$03B376 |
    LDA.B [SNES_WaitForCommand_waitForMessage],Y;$03B378 |
    STA.B CompressedDataAddr      ;$03B37A |
    LDA.B $2A                     ;$03B37C |
    BEQ CODE_03B390               ;$03B37E |
    AND.W #$0400                  ;$03B380 |
    BNE CODE_03B390               ;$03B383 |
    LDA.B WorkRAM_Start           ;$03B385 |
    EOR.W #$FFFF                  ;$03B387 |
    INC A                         ;$03B38A |
    STA.B WorkRAM_Start           ;$03B38B |
    JMP.W CODE_JP_03B3B3          ;$03B38D |

CODE_03B390:
    LDY.B $39                     ;$03B390 |
    LDA.W Obj_YSpeed,Y            ;$03B392 |
    CMP.B WorkRAM_Start           ;$03B395 |
    BEQ CODE_03B3A6               ;$03B397 |
    BPL CODE_03B3A7               ;$03B399 |
    ADC.B CompressedDataAddr      ;$03B39B |
    CMP.B WorkRAM_Start           ;$03B39D |
    BMI CODE_03B3A3               ;$03B39F |
    LDA.B WorkRAM_Start           ;$03B3A1 |

CODE_03B3A3:
    STA.W Obj_YSpeed,Y            ;$03B3A3 |

CODE_03B3A6:
    RTL                           ;$03B3A6 |

CODE_03B3A7:
    SBC.B CompressedDataAddr      ;$03B3A7 |
    CMP.B WorkRAM_Start           ;$03B3A9 |
    BPL CODE_03B3AF               ;$03B3AB |
    LDA.B WorkRAM_Start           ;$03B3AD |

CODE_03B3AF:
    STA.W Obj_YSpeed,Y            ;$03B3AF |
    RTL                           ;$03B3B2 |

CODE_JP_03B3B3:
    LDY.B $39                     ;$03B3B3 |
    LDA.W Obj_YSpeed,Y            ;$03B3B5 |
    CMP.B WorkRAM_Start           ;$03B3B8 |
    BEQ CODE_03B3CA               ;$03B3BA |
    BMI CODE_03B3CB               ;$03B3BC |
    SEC                           ;$03B3BE |
    SBC.B CompressedDataAddr      ;$03B3BF |
    CMP.B WorkRAM_Start           ;$03B3C1 |
    BPL CODE_03B3C7               ;$03B3C3 |
    LDA.B WorkRAM_Start           ;$03B3C5 |

CODE_03B3C7:
    STA.W Obj_YSpeed,Y            ;$03B3C7 |

CODE_03B3CA:
    RTL                           ;$03B3CA |

CODE_03B3CB:
    CLC                           ;$03B3CB |
    ADC.B CompressedDataAddr      ;$03B3CC |
    CMP.B WorkRAM_Start           ;$03B3CE |
    BMI CODE_03B3D4               ;$03B3D0 |
    LDA.B WorkRAM_Start           ;$03B3D2 |

CODE_03B3D4:
    STA.W Obj_YSpeed,Y            ;$03B3D4 |
    RTL                           ;$03B3D7 |

CODE_FL_03B3D8:
    LDY.B $39                     ;$03B3D8 |
    LDX.W $7549,Y                 ;$03B3DA |
    JSL.L CODE_FL_01D1F7          ;$03B3DD |
    JMP.W CODE_JP_03B42C          ;$03B3E1 |

CODE_FL_03B3E4:
    LDY.B $39                     ;$03B3E4 |
    LDX.W $7549,Y                 ;$03B3E6 |
    JSL.L CODE_FL_01D1F2          ;$03B3E9 |
    JMP.W CODE_JP_03B42C          ;$03B3ED |

CODE_FL_03B3F0:
    LDY.B $39                     ;$03B3F0 |
    LDX.W $7549,Y                 ;$03B3F2 |
    JSL.L CODE_FL_01D1E7          ;$03B3F5 |
    JMP.W CODE_JP_03B42C          ;$03B3F9 |

CODE_FL_03B3FC:
    LDY.B $39                     ;$03B3FC |
    LDX.W $7549,Y                 ;$03B3FE |
    JSL.L CODE_FL_01D1E2          ;$03B401 |
    JMP.W CODE_JP_03B42C          ;$03B405 |

CODE_FL_03B408:
    LDY.B $39                     ;$03B408 |
    LDX.W #$0000                  ;$03B40A |
    JSL.L CODE_FL_01D1E2          ;$03B40D |
    JMP.W CODE_JP_03B42C          ;$03B411 |

CODE_FL_03B414:
    LDY.B $39                     ;$03B414 |
    LDX.W $7549,Y                 ;$03B416 |
    JSL.L CODE_FL_01D206          ;$03B419 |
    JMP.W CODE_JP_03B42C          ;$03B41D |

CODE_FL_03B420:
    LDY.B $39                     ;$03B420 |
    LDX.W $7549,Y                 ;$03B422 |
    JSL.L CODE_FL_01D201          ;$03B425 |
    JMP.W CODE_JP_03B42C          ;$03B429 |

CODE_JP_03B42C:
    PHP                           ;$03B42C |
    PHP                           ;$03B42D |
    LDX.B $39                     ;$03B42E |
    STZ.W $36EA,X                 ;$03B430 |
    STZ.W $36EE,X                 ;$03B433 |
    PLP                           ;$03B436 |
    BEQ CODE_03B443               ;$03B437 |
    BMI CODE_03B440               ;$03B439 |
    INC.W $36EA,X                 ;$03B43B |
    BNE CODE_03B443               ;$03B43E |

CODE_03B440:
    INC.W $36EE,X                 ;$03B440 |

CODE_03B443:
    STZ.W $36E6,X                 ;$03B443 |
    BCC CODE_03B45D               ;$03B446 |
    LDA.W $76CB,X                 ;$03B448 |
    BNE CODE_03B45A               ;$03B44B |
    LDA.W $76C7,X                 ;$03B44D |
    BNE CODE_03B45A               ;$03B450 |
    LDA.W $74C9,X                 ;$03B452 |
    BNE CODE_03B45A               ;$03B455 |
    LDA.W #$0006                  ;$03B457 |

CODE_03B45A:
    STA.W $36E6,X                 ;$03B45A |

CODE_03B45D:
    LDA.W $36F6,X                 ;$03B45D |
    STA.W $744D,X                 ;$03B460 |
    LDA.W $33B2                   ;$03B463 |
    STA.W $36F6,X                 ;$03B466 |
    LDA.W $36EA,X                 ;$03B469 |
    BNE CODE_03B474               ;$03B46C |
    LDA.W #$0007                  ;$03B46E |
    STA.W $36F6,X                 ;$03B471 |

CODE_03B474:
    LDA.W $36C6,X                 ;$03B474 |
    STA.W $36CA,X                 ;$03B477 |
    LDA.W $33B4                   ;$03B47A |
    STA.W $36C6,X                 ;$03B47D |
    LDA.W $33BA                   ;$03B480 |
    STA.W $36CE,X                 ;$03B483 |
    LDA.W $33BC                   ;$03B486 |
    STA.W $36D2,X                 ;$03B489 |
    LDA.W $33BE                   ;$03B48C |
    STA.W $36D6,X                 ;$03B48F |
    LDA.W $33C2                   ;$03B492 |
    STA.W $36DA,X                 ;$03B495 |
    LDA.W $33C0                   ;$03B498 |
    STA.W $36DE,X                 ;$03B49B |
    LDA.W $33B6                   ;$03B49E |
    STA.W $7439,X                 ;$03B4A1 |
    LDA.W $33B8                   ;$03B4A4 |
    STA.W $743D,X                 ;$03B4A7 |
    LDA.W $33C4                   ;$03B4AA |
    STA.W $36F2,X                 ;$03B4AD |
    BEQ CODE_03B4B5               ;$03B4B0 |
    INC.W $36EA,X                 ;$03B4B2 |

CODE_03B4B5:
    LDY.B $39                     ;$03B4B5 |
    PLP                           ;$03B4B7 |
    RTL                           ;$03B4B8 |

CODE_FL_03B4B9:
    JSL.L CODE_FL_03B420          ;$03B4B9 |
    BCC CODE_03B4C5               ;$03B4BD |
    PHP                           ;$03B4BF |
    JSL.L CODE_FL_03ACE9          ;$03B4C0 |
    PLP                           ;$03B4C4 |

CODE_03B4C5:
    RTL                           ;$03B4C5 |

CODE_FL_03B4C6:
    JSL.L CODE_FL_03B420          ;$03B4C6 |
    BNE CODE_03B4D5               ;$03B4CA |
    BCC CODE_03B4D4               ;$03B4CC |
    PHP                           ;$03B4CE |
    JSL.L CODE_FL_03ACE9          ;$03B4CF |
    PLP                           ;$03B4D3 |

CODE_03B4D4:
    RTL                           ;$03B4D4 |

CODE_03B4D5:
    BPL CODE_03B4DC               ;$03B4D5 |
    LDA.W #$0002                  ;$03B4D7 |
    BRA CODE_03B4DF               ;$03B4DA |

CODE_03B4DC:
    LDA.W #$0000                  ;$03B4DC |

CODE_03B4DF:
    STA.W $753D,Y                 ;$03B4DF |
    LDY.W #$000A                  ;$03B4E2 |
    JML.L CODE_JL_0482AC          ;$03B4E5 |
    JSL.L CODE_FL_03B3FC          ;$03B4E9 |
    BEQ CODE_03B4F9               ;$03B4ED |
    BCS CODE_03B4F2               ;$03B4EF |
    RTL                           ;$03B4F1 |

CODE_03B4F2:
    LDY.W #$0000                  ;$03B4F2 |
    JML.L CODE_JL_0482AC          ;$03B4F5 |

CODE_03B4F9:
    LDA.W #$0004                  ;$03B4F9 |
    STA.W $74AD,Y                 ;$03B4FC |
    LDY.W #$0024                  ;$03B4FF |
    JML.L CODE_JL_0482AC          ;$03B502 |

CODE_FL_03B506:
    JSL.L CODE_FL_03B3F0          ;$03B506 |
    BEQ CODE_03B50D               ;$03B50A |
    RTL                           ;$03B50C |

CODE_03B50D:
    LDA.W #$865E                  ;$03B50D |
    JML.L CODE_JL_029648          ;$03B510 |

CODE_FL_03B514:
    JSL.L CODE_FL_03B3FC          ;$03B514 |
    BEQ CODE_03B51B               ;$03B518 |
    RTL                           ;$03B51A |

CODE_03B51B:
    LDY.W #$0012                  ;$03B51B |
    JML.L CODE_JL_0482AC          ;$03B51E |

CODE_FL_03B522:
    JSL.L CODE_FL_03B3F0          ;$03B522 |
    BEQ CODE_03B529               ;$03B526 |
    RTL                           ;$03B528 |

CODE_03B529:
    LDA.W #$865E                  ;$03B529 |
    JML.L CODE_JL_029648          ;$03B52C |

CODE_FL_03B530:
    JSL.L CODE_FL_03B3FC          ;$03B530 |
    BEQ CODE_03B537               ;$03B534 |
    RTL                           ;$03B536 |

CODE_03B537:
    LDY.W #$0012                  ;$03B537 |
    JML.L CODE_JL_0482AC          ;$03B53A |

CODE_FL_03B53E:
    LDY.B $39                     ;$03B53E |
    CLC                           ;$03B540 |
    ADC.W Obj_XPosition,Y         ;$03B541 |
    STA.W Obj_XPosition,Y         ;$03B544 |
    JMP.W CODE_FL_03B3F0          ;$03B547 |

CODE_FL_03B54A:
    LDY.B $39                     ;$03B54A |
    CLC                           ;$03B54C |
    ADC.W Obj_XPosition,Y         ;$03B54D |
    STA.W Obj_XPosition,Y         ;$03B550 |
    JMP.W CODE_FL_03B3FC          ;$03B553 |

CODE_FL_03B556:
    JSL.L CODE_FL_03B3F0          ;$03B556 |
    BCS CODE_03B55F               ;$03B55A |
    BEQ CODE_03B56E               ;$03B55C |

CODE_03B55E:
    RTL                           ;$03B55E |

CODE_03B55F:
    PHP                           ;$03B55F |
    LDY.B $39                     ;$03B560 |
    LDX.W #$000A                  ;$03B562 |
    JSL.L CODE_FL_03F3A3          ;$03B565 |
    BCC CODE_03B575               ;$03B569 |
    PLP                           ;$03B56B |
    BNE CODE_03B55E               ;$03B56C |

CODE_03B56E:
    LDA.W #$865E                  ;$03B56E |
    JML.L CODE_JL_029648          ;$03B571 |

CODE_03B575:
    PLP                           ;$03B575 |
    LDA.W #$8824                  ;$03B576 |
    JML.L CODE_JL_029648          ;$03B579 |

CODE_FL_03B57D:
    JSL.L CODE_FL_03B3FC          ;$03B57D |
    BCS CODE_03B586               ;$03B581 |
    BEQ CODE_03B595               ;$03B583 |

CODE_03B585:
    RTL                           ;$03B585 |

CODE_03B586:
    PHP                           ;$03B586 |
    LDY.B $39                     ;$03B587 |
    LDX.W #$000A                  ;$03B589 |
    JSL.L CODE_FL_03F3A3          ;$03B58C |
    BCC CODE_03B59C               ;$03B590 |
    PLP                           ;$03B592 |
    BNE CODE_03B585               ;$03B593 |

CODE_03B595:
    LDY.W #$0012                  ;$03B595 |
    JML.L CODE_JL_0482AC          ;$03B598 |

CODE_03B59C:
    PLP                           ;$03B59C |
    LDY.W #$000A                  ;$03B59D |
    JML.L CODE_JL_0482AC          ;$03B5A0 |

CODE_FL_03B5A4:
    JSL.L CODE_FL_03B3F0          ;$03B5A4 |
    BEQ CODE_03B5B5               ;$03B5A8 |
    BCS CODE_03B5D2               ;$03B5AA |
    PHP                           ;$03B5AC |

CODE_03B5AD:
    LDA.W #$0000                  ;$03B5AD |
    STA.W $7451,Y                 ;$03B5B0 |

CODE_03B5B3:
    PLP                           ;$03B5B3 |
    RTL                           ;$03B5B4 |

CODE_03B5B5:
    PHP                           ;$03B5B5 |
    LDA.W $7451,Y                 ;$03B5B6 |
    INC A                         ;$03B5B9 |
    CMP.W #$0007                  ;$03B5BA |
    BCS CODE_03B5CA               ;$03B5BD |
    STA.W $7451,Y                 ;$03B5BF |
    LDA.W #$0000                  ;$03B5C2 |
    STA.W Obj_YSpeed,Y            ;$03B5C5 |
    BRA CODE_03B5B3               ;$03B5C8 |

CODE_03B5CA:
    PLP                           ;$03B5CA |
    LDA.W #$865E                  ;$03B5CB |
    JML.L CODE_JL_029648          ;$03B5CE |

CODE_03B5D2:
    PHP                           ;$03B5D2 |
    LDX.W #$000A                  ;$03B5D3 |
    JSL.L CODE_FL_03F3A3          ;$03B5D6 |
    BCS CODE_03B5AD               ;$03B5DA |
    PLP                           ;$03B5DC |
    LDA.W #$8824                  ;$03B5DD |
    JML.L CODE_JL_029648          ;$03B5E0 |

CODE_FL_03B5E4:
    JSL.L CODE_FL_03B3FC          ;$03B5E4 |
    BEQ CODE_03B5F5               ;$03B5E8 |
    BCS CODE_03B612               ;$03B5EA |
    PHP                           ;$03B5EC |

CODE_03B5ED:
    LDA.W #$0000                  ;$03B5ED |
    STA.W $7451,Y                 ;$03B5F0 |

CODE_03B5F3:
    PLP                           ;$03B5F3 |
    RTL                           ;$03B5F4 |

CODE_03B5F5:
    PHP                           ;$03B5F5 |
    LDA.W $7451,Y                 ;$03B5F6 |
    INC A                         ;$03B5F9 |
    CMP.W #$0007                  ;$03B5FA |
    BCS CODE_03B60A               ;$03B5FD |
    STA.W $7451,Y                 ;$03B5FF |
    LDA.W #$0000                  ;$03B602 |
    STA.W Obj_YSpeed,Y            ;$03B605 |
    BRA CODE_03B5F3               ;$03B608 |

CODE_03B60A:
    PLP                           ;$03B60A |
    LDY.W #$0012                  ;$03B60B |
    JML.L CODE_JL_0482AC          ;$03B60E |

CODE_03B612:
    PHP                           ;$03B612 |
    LDX.W #$000A                  ;$03B613 |
    JSL.L CODE_FL_03F3A3          ;$03B616 |
    BCS CODE_03B5ED               ;$03B61A |
    PLP                           ;$03B61C |
    LDY.W #$000A                  ;$03B61D |
    JML.L CODE_JL_0482AC          ;$03B620 |

CODE_JL_03B624:
    JSL.L CODE_FL_03B3F0          ;$03B624 |
    BEQ CODE_03B633               ;$03B628 |
    PHP                           ;$03B62A |
    LDA.W #$0000                  ;$03B62B |

CODE_03B62E:
    STA.W $7451,Y                 ;$03B62E |

CODE_03B631:
    PLP                           ;$03B631 |
    RTL                           ;$03B632 |

CODE_03B633:
    PHP                           ;$03B633 |
    LDA.W $7451,Y                 ;$03B634 |
    INC A                         ;$03B637 |
    STA.W $7451,Y                 ;$03B638 |
    CMP.W #$0007                  ;$03B63B |
    BCS CODE_03B631               ;$03B63E |
    LDA.W Obj_YSpeed,Y            ;$03B640 |
    BPL CODE_03B64A               ;$03B643 |
    LDA.W #$0007                  ;$03B645 |
    BRA CODE_03B62E               ;$03B648 |

CODE_03B64A:
    LDA.W #$0000                  ;$03B64A |
    STA.W Obj_YSpeed,Y            ;$03B64D |
    BRA CODE_03B631               ;$03B650 |

CODE_JL_03B652:
    JSL.L CODE_FL_03B3FC          ;$03B652 |
    BEQ CODE_03B661               ;$03B656 |
    PHP                           ;$03B658 |
    LDA.W #$0000                  ;$03B659 |

CODE_03B65C:
    STA.W $7451,Y                 ;$03B65C |

CODE_03B65F:
    PLP                           ;$03B65F |
    RTL                           ;$03B660 |

CODE_03B661:
    PHP                           ;$03B661 |
    LDA.W $7451,Y                 ;$03B662 |
    INC A                         ;$03B665 |
    STA.W $7451,Y                 ;$03B666 |
    CMP.W #$0007                  ;$03B669 |
    BCS CODE_03B65F               ;$03B66C |
    LDA.W Obj_YSpeed,Y            ;$03B66E |
    BPL CODE_03B678               ;$03B671 |
    LDA.W #$0007                  ;$03B673 |
    BRA CODE_03B65C               ;$03B676 |

CODE_03B678:
    LDA.W #$0000                  ;$03B678 |
    STA.W Obj_YSpeed,Y            ;$03B67B |
    BRA CODE_03B65F               ;$03B67E |

CODE_FL_03B680:
    JSL.L CODE_FL_03B414          ;$03B680 |
    BNE CODE_03B69E               ;$03B684 |
    BCC CODE_03B69E               ;$03B686 |
    PHP                           ;$03B688 |
    JSL.L CODE_FL_03B731          ;$03B689 |
    BCS CODE_03B6A2               ;$03B68D |
    LDX.W #$000A                  ;$03B68F |
    JSL.L CODE_FL_03F3A3          ;$03B692 |
    BCC CODE_03B69F               ;$03B696 |
    JSL.L CODE_FL_03ACE9          ;$03B698 |
    PLP                           ;$03B69C |
    CLC                           ;$03B69D |

CODE_03B69E:
    RTL                           ;$03B69E |

CODE_03B69F:
    PLP                           ;$03B69F |
    SEC                           ;$03B6A0 |
    RTL                           ;$03B6A1 |

CODE_03B6A2:
    PLP                           ;$03B6A2 |
    LDA.L CODE_03B78B,X           ;$03B6A3 |
    JML.L CODE_JL_029648          ;$03B6A7 |

CODE_FL_03B6AB:
    JMP.W CODE_FL_03B414          ;$03B6AB |

CODE_FL_03B6AE:
    JSL.L CODE_FL_03B420          ;$03B6AE |
    BNE CODE_03B6CC               ;$03B6B2 |
    BCC CODE_03B6CC               ;$03B6B4 |
    PHP                           ;$03B6B6 |
    JSL.L CODE_FL_03B731          ;$03B6B7 |
    BCS CODE_03B6D0               ;$03B6BB |
    LDX.W #$000A                  ;$03B6BD |
    JSL.L CODE_FL_03F3A3          ;$03B6C0 |
    BCC CODE_03B6CD               ;$03B6C4 |
    JSL.L CODE_FL_03ACE9          ;$03B6C6 |
    PLP                           ;$03B6CA |
    CLC                           ;$03B6CB |

CODE_03B6CC:
    RTL                           ;$03B6CC |

CODE_03B6CD:
    PLP                           ;$03B6CD |
    SEC                           ;$03B6CE |
    RTL                           ;$03B6CF |

CODE_03B6D0:
    PLP                           ;$03B6D0 |
    LDA.L CODE_03B78F,X           ;$03B6D1 |
    TAY                           ;$03B6D5 |
    JML.L CODE_JL_0482AC          ;$03B6D6 |

CODE_FL_03B6DA:
    JSL.L CODE_FL_03B414          ;$03B6DA |
    BCC CODE_03B6E6               ;$03B6DE |
    PHP                           ;$03B6E0 |
    JSL.L CODE_FL_03ACE9          ;$03B6E1 |
    PLP                           ;$03B6E5 |

CODE_03B6E6:
    RTL                           ;$03B6E6 |

CODE_FL_03B6E7:
    JSL.L CODE_FL_03B420          ;$03B6E7 |
    BCC CODE_03B6F3               ;$03B6EB |
    PHP                           ;$03B6ED |
    JSL.L CODE_FL_03ACE9          ;$03B6EE |
    PLP                           ;$03B6F2 |

CODE_03B6F3:
    RTL                           ;$03B6F3 |

CODE_FL_03B6F4:
    JSL.L CODE_FL_03B414          ;$03B6F4 |
    BNE CODE_03B708               ;$03B6F8 |
    BCC CODE_03B708               ;$03B6FA |
    PHP                           ;$03B6FC |
    JSL.L CODE_FL_03B731          ;$03B6FD |
    BCS CODE_03B709               ;$03B701 |
    JSL.L CODE_FL_03ACE9          ;$03B703 |
    PLP                           ;$03B707 |

CODE_03B708:
    RTL                           ;$03B708 |

CODE_03B709:
    PLP                           ;$03B709 |
    LDA.L CODE_03B78B,X           ;$03B70A |
    JML.L CODE_JL_029648          ;$03B70E |

CODE_FL_03B712:
    JSL.L CODE_FL_03B420          ;$03B712 |
    BNE CODE_03B726               ;$03B716 |
    BCC CODE_03B726               ;$03B718 |
    PHP                           ;$03B71A |
    JSL.L CODE_FL_03B731          ;$03B71B |
    BCS CODE_03B727               ;$03B71F |
    JSL.L CODE_FL_03ACE9          ;$03B721 |
    PLP                           ;$03B725 |

CODE_03B726:
    RTL                           ;$03B726 |

CODE_03B727:
    PLP                           ;$03B727 |
    LDA.L CODE_03B78F,X           ;$03B728 |
    TAY                           ;$03B72C |
    JML.L CODE_JL_0482AC          ;$03B72D |

CODE_FL_03B731:
    LDA.W AbilityTable,Y          ;$03B731 |
    CMP.W #$0004                  ;$03B734 |
    CLC                           ;$03B737 |
    BNE CODE_03B78A               ;$03B738 |
    LDA.W Obj_YPosition,Y         ;$03B73A |
    CMP.W CurrentRoom_BoundaryTop ;$03B73D |
    CLC                           ;$03B740 |
    BMI CODE_03B78A               ;$03B741 |
    LDX.W #$0000                  ;$03B743 |
    LDY.B $39                     ;$03B746 |
    LDA.W $7491,Y                 ;$03B748 |
    CMP.W #$0014                  ;$03B74B |
    BEQ CODE_03B755               ;$03B74E |
    CMP.W #$0016                  ;$03B750 |
    BNE CODE_03B75D               ;$03B753 |

CODE_03B755:
    LDA.W $368E,Y                 ;$03B755 |
    AND.W ButtonMap_P2Attack,Y    ;$03B758 |
    BNE CODE_03B789               ;$03B75B |

CODE_03B75D:
    LDA.W $368E,Y                 ;$03B75D |
    AND.W P2_CurrentXDirectionalInput,Y;$03B760 |
    XBA                           ;$03B763 |
    TAX                           ;$03B764 |
    LDA.L DATA8_03B009,X          ;$03B765 |
    AND.W #$FF00                  ;$03B769 |
    CMP.W $36FA,Y                 ;$03B76C |
    CLC                           ;$03B76F |
    BNE CODE_03B78A               ;$03B770 |
    LDA.L DATA8_03B02A,X          ;$03B772 |
    AND.W #$00FF                  ;$03B776 |
    BEQ CODE_03B78A               ;$03B779 |
    CMP.W $74C9,Y                 ;$03B77B |
    BEQ CODE_03B786               ;$03B77E |
    LDA.W $74C9,Y                 ;$03B780 |
    CLC                           ;$03B783 |
    BNE CODE_03B78A               ;$03B784 |

CODE_03B786:
    LDX.W #$0002                  ;$03B786 |

CODE_03B789:
    SEC                           ;$03B789 |

CODE_03B78A:
    RTL                           ;$03B78A |

CODE_03B78B:
    JML.L DATA8_87E087            ;$03B78B |

CODE_03B78F:
    TRB.B WorkRAM_Start           ;$03B78F |
    ASL.B WorkRAM_Start,X         ;$03B791 |

CODE_FL_03B793:
    LDY.B $39                     ;$03B793 |
    TYX                           ;$03B795 |
    JSL.L CODE_FL_D07CD1          ;$03B796 |
    PHX                           ;$03B79A |
    LDX.W $36FA,Y                 ;$03B79B |
    BPL CODE_03B7A4               ;$03B79E |
    EOR.W #$FFFF                  ;$03B7A0 |
    INC A                         ;$03B7A3 |

CODE_03B7A4:
    STA.W $7511,Y                 ;$03B7A4 |
    CLC                           ;$03B7A7 |
    ADC.W Obj_XPosition,Y         ;$03B7A8 |
    STA.W Obj_XPosition,Y         ;$03B7AB |
    PLA                           ;$03B7AE |
    STA.W $750D,Y                 ;$03B7AF |
    CMP.W #$0000                  ;$03B7B2 |
    BMI CODE_03B7C2               ;$03B7B5 |
    LDA.W Obj_YSpeed,Y            ;$03B7B7 |
    BPL CODE_03B7C2               ;$03B7BA |
    LDA.W #$0000                  ;$03B7BC |
    STA.W $750D,Y                 ;$03B7BF |

CODE_03B7C2:
    LDA.W $750D,Y                 ;$03B7C2 |
    CLC                           ;$03B7C5 |
    ADC.W Obj_YPosition,Y         ;$03B7C6 |
    STA.W Obj_YPosition,Y         ;$03B7C9 |
    JSL.L CODE_FL_03B414          ;$03B7CC |
    PHP                           ;$03B7D0 |
    BCC CODE_03B7DD               ;$03B7D1 |
    JSL.L CODE_FL_03ACE9          ;$03B7D3 |
    LDA.W #$0000                  ;$03B7D7 |
    STA.W $7663,Y                 ;$03B7DA |

CODE_03B7DD:
    LDA.W Obj_XPosition,Y         ;$03B7DD |
    SEC                           ;$03B7E0 |
    SBC.W $7511,Y                 ;$03B7E1 |
    STA.W Obj_XPosition,Y         ;$03B7E4 |
    LDA.W Obj_YPosition,Y         ;$03B7E7 |
    SEC                           ;$03B7EA |
    SBC.W $750D,Y                 ;$03B7EB |
    STA.W Obj_YPosition,Y         ;$03B7EE |
    JSL.L CODE_FL_03B414          ;$03B7F1 |
    PHP                           ;$03B7F5 |
    BPL CODE_03B7FE               ;$03B7F6 |
    LDA.W #$0000                  ;$03B7F8 |
    STA.W Obj_YSpeed,Y            ;$03B7FB |

CODE_03B7FE:
    BCC CODE_03B80A               ;$03B7FE |
    JSL.L CODE_FL_03ACE9          ;$03B800 |
    LDA.W #$0000                  ;$03B804 |
    STA.W $7663,Y                 ;$03B807 |

CODE_03B80A:
    LDA.W #$0000                  ;$03B80A |
    PLP                           ;$03B80D |
    BEQ CODE_03B813               ;$03B80E |
    BMI CODE_03B813               ;$03B810 |
    INC A                         ;$03B812 |

CODE_03B813:
    PLP                           ;$03B813 |
    BEQ CODE_03B81B               ;$03B814 |
    BMI CODE_03B81B               ;$03B816 |
    ORA.W #$0002                  ;$03B818 |

CODE_03B81B:
    CMP.W #$0001                  ;$03B81B |
    RTL                           ;$03B81E |

CODE_FL_03B81F:
    LDY.B $39                     ;$03B81F |
    TYX                           ;$03B821 |
    JSL.L CODE_FL_D07CD1          ;$03B822 |
    PHX                           ;$03B826 |
    LDX.W $36FA,Y                 ;$03B827 |
    BPL CODE_03B830               ;$03B82A |
    EOR.W #$FFFF                  ;$03B82C |
    INC A                         ;$03B82F |

CODE_03B830:
    STA.W $7511,Y                 ;$03B830 |
    CLC                           ;$03B833 |
    ADC.W Obj_XPosition,Y         ;$03B834 |
    STA.W Obj_XPosition,Y         ;$03B837 |
    PLA                           ;$03B83A |
    STA.W $750D,Y                 ;$03B83B |
    CMP.W #$0000                  ;$03B83E |
    BMI CODE_03B84E               ;$03B841 |
    LDA.W Obj_YSpeed,Y            ;$03B843 |
    BPL CODE_03B84E               ;$03B846 |
    LDA.W #$0000                  ;$03B848 |
    STA.W $750D,Y                 ;$03B84B |

CODE_03B84E:
    LDA.W $750D,Y                 ;$03B84E |
    CLC                           ;$03B851 |
    ADC.W Obj_YPosition,Y         ;$03B852 |
    STA.W Obj_YPosition,Y         ;$03B855 |
    JSL.L CODE_FL_03B420          ;$03B858 |
    PHP                           ;$03B85C |
    BCC CODE_03B869               ;$03B85D |
    JSL.L CODE_FL_03ACE9          ;$03B85F |
    LDA.W #$0000                  ;$03B863 |
    STA.W $7663,Y                 ;$03B866 |

CODE_03B869:
    LDA.W Obj_XPosition,Y         ;$03B869 |
    SEC                           ;$03B86C |
    SBC.W $7511,Y                 ;$03B86D |
    STA.W Obj_XPosition,Y         ;$03B870 |
    LDA.W Obj_YPosition,Y         ;$03B873 |
    SEC                           ;$03B876 |
    SBC.W $750D,Y                 ;$03B877 |
    STA.W Obj_YPosition,Y         ;$03B87A |
    JSL.L CODE_FL_03B420          ;$03B87D |
    PHP                           ;$03B881 |
    BPL CODE_03B88A               ;$03B882 |
    LDA.W #$0000                  ;$03B884 |
    STA.W Obj_YSpeed,Y            ;$03B887 |

CODE_03B88A:
    BCC CODE_03B896               ;$03B88A |
    JSL.L CODE_FL_03ACE9          ;$03B88C |
    LDA.W #$0000                  ;$03B890 |
    STA.W $7663,Y                 ;$03B893 |

CODE_03B896:
    LDA.W #$0000                  ;$03B896 |
    PLP                           ;$03B899 |
    BEQ CODE_03B89F               ;$03B89A |
    BMI CODE_03B89F               ;$03B89C |
    INC A                         ;$03B89E |

CODE_03B89F:
    PLP                           ;$03B89F |
    BEQ CODE_03B8A7               ;$03B8A0 |
    BMI CODE_03B8A7               ;$03B8A2 |
    ORA.W #$0002                  ;$03B8A4 |

CODE_03B8A7:
    CMP.W #$0001                  ;$03B8A7 |
    RTL                           ;$03B8AA |

CODE_FL_03B8AB:
    LDY.B $39                     ;$03B8AB |
    LDA.W Kirby_Ability,Y         ;$03B8AD |
    DEC A                         ;$03B8B0 |
    ASL A                         ;$03B8B1 |
    ASL A                         ;$03B8B2 |
    TAX                           ;$03B8B3 |
    LDA.L DATA16_C4E2EB,X         ;$03B8B4 |
    AND.W #$00FF                  ;$03B8B8 |
    CMP.W #$0080                  ;$03B8BB |
    BCC CODE_03B8C3               ;$03B8BE |
    ORA.W #$FF00                  ;$03B8C0 |

CODE_03B8C3:
    STA.B WorkRAM_Start           ;$03B8C3 |
    LDA.L DATA16_C4E2EC,X         ;$03B8C5 |
    AND.W #$00FF                  ;$03B8C9 |
    CMP.W #$0080                  ;$03B8CC |
    BCC CODE_03B8D4               ;$03B8CF |
    ORA.W #$FF00                  ;$03B8D1 |

CODE_03B8D4:
    STA.B $12                     ;$03B8D4 |
    LDY.B $39                     ;$03B8D6 |
    LDA.B WorkRAM_Start           ;$03B8D8 |
    LDX.W $36FA,Y                 ;$03B8DA |
    BPL CODE_03B8E3               ;$03B8DD |
    EOR.W #$FFFF                  ;$03B8DF |
    INC A                         ;$03B8E2 |

CODE_03B8E3:
    STA.B $10                     ;$03B8E3 |
    CLC                           ;$03B8E5 |
    ADC.W Obj_XPosition,Y         ;$03B8E6 |
    STA.W Obj_XPosition,Y         ;$03B8E9 |
    LDA.B $12                     ;$03B8EC |
    CLC                           ;$03B8EE |
    ADC.W Obj_YPosition,Y         ;$03B8EF |
    STA.W Obj_YPosition,Y         ;$03B8F2 |
    JSL.L CODE_FL_03B414          ;$03B8F5 |
    PHP                           ;$03B8F9 |
    LDA.W Obj_XPosition,Y         ;$03B8FA |
    SEC                           ;$03B8FD |
    SBC.B $10                     ;$03B8FE |
    STA.W Obj_XPosition,Y         ;$03B900 |
    LDA.W Obj_YPosition,Y         ;$03B903 |
    SEC                           ;$03B906 |
    SBC.B $12                     ;$03B907 |
    STA.W Obj_YPosition,Y         ;$03B909 |
    JSL.L CODE_FL_03B414          ;$03B90C |
    PHP                           ;$03B910 |
    BPL CODE_03B919               ;$03B911 |
    LDA.W #$0000                  ;$03B913 |
    STA.W Obj_YSpeed,Y            ;$03B916 |

CODE_03B919:
    BCC CODE_03B91F               ;$03B919 |
    JSL.L CODE_FL_03ACE9          ;$03B91B |

CODE_03B91F:
    LDA.W #$0000                  ;$03B91F |
    PLP                           ;$03B922 |
    BEQ CODE_03B928               ;$03B923 |
    BMI CODE_03B928               ;$03B925 |
    INC A                         ;$03B927 |

CODE_03B928:
    PLP                           ;$03B928 |
    BEQ CODE_03B930               ;$03B929 |
    BMI CODE_03B930               ;$03B92B |
    ORA.W #$0002                  ;$03B92D |

CODE_03B930:
    CMP.W #$0001                  ;$03B930 |
    RTL                           ;$03B933 |

CODE_FL_03B934:
    LDX.W #$0008                  ;$03B934 |
    LDY.W #$0004                  ;$03B937 |
    JSL.L CODE_FL_03ADE4          ;$03B93A |
    JML.L CODE_FL_03B3F0          ;$03B93E |

CODE_FL_03B942:
    LDX.W #$0008                  ;$03B942 |
    LDY.W #$0004                  ;$03B945 |
    JSL.L CODE_FL_03ADE4          ;$03B948 |
    JML.L CODE_FL_03B3D8          ;$03B94C |

CODE_FL_03B950:
    LDY.B $39                     ;$03B950 |
    LDA.W $36FA,Y                 ;$03B952 |
    PHA                           ;$03B955 |
    LDX.W #$000A                  ;$03B956 |
    LDY.W #$0004                  ;$03B959 |
    JSL.L CODE_FL_03ADE4          ;$03B95C |
    PLA                           ;$03B960 |
    STA.W $36FA,Y                 ;$03B961 |
    JML.L CODE_FL_03B6AB          ;$03B964 |

CODE_FL_03B968:
    LDY.B $39                     ;$03B968 |
    LDA.W $36FA,Y                 ;$03B96A |
    PHA                           ;$03B96D |
    LDX.W #$0000                  ;$03B96E |
    LDY.W #$0004                  ;$03B971 |
    JSL.L CODE_FL_03ADE4          ;$03B974 |
    PLA                           ;$03B978 |
    STA.W $36FA,Y                 ;$03B979 |
    JML.L CODE_FL_03B6AB          ;$03B97C |

CODE_FL_03B980:
    LDY.B $39                     ;$03B980 |
    LDA.W $36FA,Y                 ;$03B982 |
    PHA                           ;$03B985 |
    LDX.W #$000A                  ;$03B986 |
    LDY.W #$0004                  ;$03B989 |
    JSL.L CODE_FL_03ADE4          ;$03B98C |
    PLA                           ;$03B990 |
    STA.W $36FA,Y                 ;$03B991 |
    JML.L CODE_FL_03B6DA          ;$03B994 |

CODE_JL_03B998:
    LDX.W #$000C                  ;$03B998 |
    LDY.W #$0004                  ;$03B99B |
    JSL.L CODE_FL_03ADE4          ;$03B99E |
    JML.L CODE_FL_03B6AB          ;$03B9A2 |

CODE_FL_03B9A6:
    LDX.W #$000C                  ;$03B9A6 |
    LDY.W #$0004                  ;$03B9A9 |
    JSL.L CODE_FL_03ADE4          ;$03B9AC |
    JML.L CODE_FL_03B6DA          ;$03B9B0 |

CODE_FL_03B9B4:
    LDX.W #$000C                  ;$03B9B4 |
    LDY.W #$0000                  ;$03B9B7 |
    JSL.L CODE_FL_03ADD1          ;$03B9BA |
    JML.L CODE_FL_03B6AB          ;$03B9BE |

CODE_FL_03B9C2:
    LDX.W #$000E                  ;$03B9C2 |
    LDY.W #$0004                  ;$03B9C5 |
    JSL.L CODE_FL_03ADE4          ;$03B9C8 |
    JML.L CODE_FL_03B3FC          ;$03B9CC |

CODE_FL_03B9D0:
    LDX.W #$000E                  ;$03B9D0 |
    LDY.W #$0004                  ;$03B9D3 |
    JSL.L CODE_FL_03ADE4          ;$03B9D6 |
    JML.L CODE_FL_03B3E4          ;$03B9DA |

CODE_FL_03B9DE:
    LDY.B $39                     ;$03B9DE |
    LDA.W $36FA,Y                 ;$03B9E0 |
    PHA                           ;$03B9E3 |
    LDX.W #$0006                  ;$03B9E4 |
    LDY.W #$0004                  ;$03B9E7 |
    JSL.L CODE_FL_03ADE4          ;$03B9EA |
    PLA                           ;$03B9EE |
    STA.W $36FA,Y                 ;$03B9EF |
    JML.L CODE_FL_03B420          ;$03B9F2 |
    LDY.B $39                     ;$03B9F6 |
    LDA.W $36FA,Y                 ;$03B9F8 |
    PHA                           ;$03B9FB |
    LDX.W #$0000                  ;$03B9FC |
    LDY.W #$0004                  ;$03B9FF |
    JSL.L CODE_FL_03ADE4          ;$03BA02 |
    PLA                           ;$03BA06 |
    STA.W $36FA,Y                 ;$03BA07 |
    JML.L CODE_FL_03B420          ;$03BA0A |

CODE_FL_03BA0E:
    LDY.B $39                     ;$03BA0E |
    LDA.W $36FA,Y                 ;$03BA10 |
    PHA                           ;$03BA13 |
    LDX.W #$0006                  ;$03BA14 |
    LDY.W #$0004                  ;$03BA17 |
    JSL.L CODE_FL_03ADE4          ;$03BA1A |
    PLA                           ;$03BA1E |
    STA.W $36FA,Y                 ;$03BA1F |
    JML.L CODE_FL_03B4B9          ;$03BA22 |

CODE_JL_03BA26:
    LDX.W #$0008                  ;$03BA26 |
    LDY.W #$0004                  ;$03BA29 |
    JSL.L CODE_FL_03ADE4          ;$03BA2C |
    JML.L CODE_FL_03B420          ;$03BA30 |

CODE_FL_03BA34:
    LDX.W #$0008                  ;$03BA34 |
    LDY.W #$0004                  ;$03BA37 |
    JSL.L CODE_FL_03ADE4          ;$03BA3A |
    JML.L CODE_FL_03B4B9          ;$03BA3E |

CODE_FL_03BA42:
    LDX.W #$0008                  ;$03BA42 |
    LDY.W #$0000                  ;$03BA45 |
    JSL.L CODE_FL_03ADD1          ;$03BA48 |
    JML.L CODE_FL_03B420          ;$03BA4C |

CODE_FL_03BA50:
    LDX.W #$0018                  ;$03BA50 |
    LDY.W #$0024                  ;$03BA53 |
    JSL.L CODE_FL_03ADD1          ;$03BA56 |
    JML.L CODE_FL_03B414          ;$03BA5A |

CODE_FL_03BA5E:
    LDX.W #$0012                  ;$03BA5E |
    LDY.W #$0008                  ;$03BA61 |
    JSL.L CODE_FL_03ADD1          ;$03BA64 |
    JML.L CODE_FL_03B420          ;$03BA68 |

CODE_FL_03BA6C:
    LDA.W $36EA,Y                 ;$03BA6C |
    BEQ CODE_03BA7F               ;$03BA6F |
    LDX.W #$0008                  ;$03BA71 |
    LDY.W #$0004                  ;$03BA74 |
    JSL.L CODE_FL_03ADE4          ;$03BA77 |
    JML.L CODE_FL_03B3F0          ;$03BA7B |

CODE_03BA7F:
    LDX.W #$000C                  ;$03BA7F |
    LDY.W #$0004                  ;$03BA82 |
    JSL.L CODE_FL_03ADE4          ;$03BA85 |
    JML.L CODE_FL_03B6DA          ;$03BA89 |

CODE_FL_03BA8D:
    LDA.W $36EA,Y                 ;$03BA8D |
    BEQ CODE_03BAA0               ;$03BA90 |
    LDX.W #$000E                  ;$03BA92 |
    LDY.W #$0004                  ;$03BA95 |
    JSL.L CODE_FL_03ADE4          ;$03BA98 |
    JML.L CODE_FL_03B3FC          ;$03BA9C |

CODE_03BAA0:
    LDX.W #$0008                  ;$03BAA0 |
    LDY.W #$0004                  ;$03BAA3 |
    JSL.L CODE_FL_03ADE4          ;$03BAA6 |
    JML.L CODE_FL_03B6E7          ;$03BAAA |

CODE_FL_03BAAE:
    LDA.W $36FA,Y                 ;$03BAAE |
    PHA                           ;$03BAB1 |
    LDA.W $36EA,Y                 ;$03BAB2 |
    BEQ CODE_03BAC9               ;$03BAB5 |
    LDX.W #$0002                  ;$03BAB7 |
    LDY.W #$0004                  ;$03BABA |
    JSL.L CODE_FL_03ADD1          ;$03BABD |
    PLA                           ;$03BAC1 |
    STA.W $36FA,Y                 ;$03BAC2 |
    JML.L CODE_FL_03B3F0          ;$03BAC5 |

CODE_03BAC9:
    LDX.W #$000A                  ;$03BAC9 |
    LDY.W #$0004                  ;$03BACC |
    JSL.L CODE_FL_03ADE4          ;$03BACF |
    PLA                           ;$03BAD3 |
    STA.W $36FA,Y                 ;$03BAD4 |
    JML.L CODE_FL_03B6DA          ;$03BAD7 |

CODE_FL_03BADB:
    LDA.W $36FA,Y                 ;$03BADB |
    PHA                           ;$03BADE |
    LDA.W $36EA,Y                 ;$03BADF |
    BEQ CODE_03BAF6               ;$03BAE2 |
    LDX.W #$0002                  ;$03BAE4 |
    LDY.W #$0004                  ;$03BAE7 |
    JSL.L CODE_FL_03ADD1          ;$03BAEA |
    PLA                           ;$03BAEE |
    STA.W $36FA,Y                 ;$03BAEF |
    JML.L CODE_FL_03B3FC          ;$03BAF2 |

CODE_03BAF6:
    LDX.W #$0006                  ;$03BAF6 |
    LDY.W #$0004                  ;$03BAF9 |
    JSL.L CODE_FL_03ADE4          ;$03BAFC |
    PLA                           ;$03BB00 |
    STA.W $36FA,Y                 ;$03BB01 |
    JML.L CODE_FL_03B6E7          ;$03BB04 |

CODE_FL_03BB08:
    LDA.W $36FA,Y                 ;$03BB08 |
    PHA                           ;$03BB0B |
    LDA.W $36EA,Y                 ;$03BB0C |
    BEQ CODE_03BB23               ;$03BB0F |
    LDX.W #$0008                  ;$03BB11 |
    LDY.W #$0004                  ;$03BB14 |
    JSL.L CODE_FL_03ADD1          ;$03BB17 |
    PLA                           ;$03BB1B |
    STA.W $36FA,Y                 ;$03BB1C |
    JML.L CODE_FL_03B3F0          ;$03BB1F |

CODE_03BB23:
    LDX.W #$000A                  ;$03BB23 |
    LDY.W #$0004                  ;$03BB26 |
    JSL.L CODE_FL_03ADE4          ;$03BB29 |
    PLA                           ;$03BB2D |
    STA.W $36FA,Y                 ;$03BB2E |
    JML.L CODE_FL_03B6DA          ;$03BB31 |

CODE_FL_03BB35:
    LDA.W $36FA,Y                 ;$03BB35 |
    PHA                           ;$03BB38 |
    LDA.W $36EA,Y                 ;$03BB39 |
    BEQ CODE_03BB50               ;$03BB3C |
    LDX.W #$000E                  ;$03BB3E |
    LDY.W #$0004                  ;$03BB41 |
    JSL.L CODE_FL_03ADD1          ;$03BB44 |
    PLA                           ;$03BB48 |
    STA.W $36FA,Y                 ;$03BB49 |
    JML.L CODE_FL_03B3FC          ;$03BB4C |

CODE_03BB50:
    LDX.W #$0006                  ;$03BB50 |
    LDY.W #$0004                  ;$03BB53 |
    JSL.L CODE_FL_03ADE4          ;$03BB56 |
    PLA                           ;$03BB5A |
    STA.W $36FA,Y                 ;$03BB5B |
    JML.L CODE_FL_03B6E7          ;$03BB5E |

CODE_FL_03BB62:
    LDA.W $36EA,Y                 ;$03BB62 |
    BEQ CODE_03BB6B               ;$03BB65 |
    JML.L CODE_FL_03B934          ;$03BB67 |

CODE_03BB6B:
    JML.L CODE_FL_03B950          ;$03BB6B |

CODE_FL_03BB6F:
    LDA.W $36EA,Y                 ;$03BB6F |
    BEQ CODE_03BB78               ;$03BB72 |
    JML.L CODE_FL_03B9C2          ;$03BB74 |

CODE_03BB78:
    JML.L CODE_FL_03B9DE          ;$03BB78 |

CODE_FL_03BB7C:
    LDA.W $35E3,Y                 ;$03BB7C |
    LDY.W #$0026                  ;$03BB7F |
    LDX.W #$0004                  ;$03BB82 |
    CMP.W #$0002                  ;$03BB85 |
    BEQ CODE_03BB90               ;$03BB88 |
    LDY.W #$0004                  ;$03BB8A |
    LDX.W #$001A                  ;$03BB8D |

CODE_03BB90:
    JSL.L CODE_FL_03ADB1          ;$03BB90 |
    LDA.W $36EA,Y                 ;$03BB94 |
    BEQ CODE_03BBA5               ;$03BB97 |
    LDA.W Obj_YSpeed,Y            ;$03BB99 |
    BMI CODE_03BBA5               ;$03BB9C |
    JSL.L CODE_FL_03B3F0          ;$03BB9E |
    BCS CODE_03BBAB               ;$03BBA2 |
    RTL                           ;$03BBA4 |

CODE_03BBA5:
    JSL.L CODE_FL_03B414          ;$03BBA5 |
    BCC CODE_03BBBD               ;$03BBA9 |

CODE_03BBAB:
    LDA.W $74C9,Y                 ;$03BBAB |
    EOR.W #$0006                  ;$03BBAE |
    STA.W $74C9,Y                 ;$03BBB1 |
    LDA.W Obj_VAR1,Y              ;$03BBB4 |
    EOR.W #$8000                  ;$03BBB7 |
    STA.W Obj_VAR1,Y              ;$03BBBA |

CODE_03BBBD:
    RTL                           ;$03BBBD |

CODE_FL_03BBBE:
    LDA.W $748D,Y                 ;$03BBBE |
    CMP.W #$0002                  ;$03BBC1 |
    PHP                           ;$03BBC4 |
    LDA.W $35E3,Y                 ;$03BBC5 |
    LDY.W #$0020                  ;$03BBC8 |
    LDX.W #$0004                  ;$03BBCB |
    CMP.W #$0002                  ;$03BBCE |
    BEQ CODE_03BBD9               ;$03BBD1 |
    LDY.W #$0004                  ;$03BBD3 |
    LDX.W #$0014                  ;$03BBD6 |

CODE_03BBD9:
    PLP                           ;$03BBD9 |
    BNE CODE_03BBDF               ;$03BBDA |
    LDY.W #$0008                  ;$03BBDC |

CODE_03BBDF:
    JSL.L CODE_FL_03ADE4          ;$03BBDF |
    LDA.W $36EA,Y                 ;$03BBE3 |
    BEQ CODE_03BBF4               ;$03BBE6 |
    LDA.W $6BE6,Y                 ;$03BBE8 |
    BMI CODE_03BBF4               ;$03BBEB |
    JSL.L CODE_FL_03B3FC          ;$03BBED |
    BCS CODE_03BBFA               ;$03BBF1 |
    RTL                           ;$03BBF3 |

CODE_03BBF4:
    JSL.L CODE_FL_03B420          ;$03BBF4 |
    BCC CODE_03BC0C               ;$03BBF8 |

CODE_03BBFA:
    LDA.W $74C9,Y                 ;$03BBFA |
    EOR.W #$0006                  ;$03BBFD |
    STA.W $74C9,Y                 ;$03BC00 |
    LDA.W Obj_VAR1,Y              ;$03BC03 |
    EOR.W #$8000                  ;$03BC06 |
    STA.W Obj_VAR1,Y              ;$03BC09 |

CODE_03BC0C:
    RTL                           ;$03BC0C |

CODE_FL_03BC0D:
    LDA.W Obj_VAR2,Y              ;$03BC0D |
    BEQ CODE_03BC20               ;$03BC10 |
    LDX.W #$000A                  ;$03BC12 |
    LDY.W #$0004                  ;$03BC15 |
    JSL.L CODE_FL_03ADD1          ;$03BC18 |
    JML.L CODE_FL_03B6AB          ;$03BC1C |

CODE_03BC20:
    JSL.L CODE_FL_03A4A4          ;$03BC20 |
    JML.L CODE_FL_03B6AB          ;$03BC24 |

CODE_FL_03BC28:
    LDA.W Obj_VAR2,Y              ;$03BC28 |
    BEQ CODE_03BC3B               ;$03BC2B |
    LDX.W #$0006                  ;$03BC2D |
    LDY.W #$0004                  ;$03BC30 |
    JSL.L CODE_FL_03ADD1          ;$03BC33 |
    JML.L CODE_FL_03B6AE          ;$03BC37 |

CODE_03BC3B:
    JSL.L CODE_FL_03A4A4          ;$03BC3B |
    JML.L CODE_FL_03B6AE          ;$03BC3F |

CODE_FL_03BC43:
    LDA.W $36EA,Y                 ;$03BC43 |
    BEQ CODE_03BC4C               ;$03BC46 |
    JML.L CODE_FL_03B934          ;$03BC48 |

CODE_03BC4C:
    JML.L CODE_FL_03B9A6          ;$03BC4C |

CODE_FL_03BC50:
    LDA.W $36EA,Y                 ;$03BC50 |
    BEQ CODE_03BC59               ;$03BC53 |
    JML.L CODE_FL_03B9C2          ;$03BC55 |

CODE_03BC59:
    JML.L CODE_FL_03BA34          ;$03BC59 |

CODE_FL_03BC5D:
    LDA.W $36EA,Y                 ;$03BC5D |
    BEQ CODE_03BC66               ;$03BC60 |
    JML.L CODE_FL_03B934          ;$03BC62 |

CODE_03BC66:
    JML.L CODE_JL_03B998          ;$03BC66 |

CODE_FL_03BC6A:
    LDA.W $36EA,Y                 ;$03BC6A |
    BEQ CODE_03BC73               ;$03BC6D |
    JML.L CODE_FL_03B9C2          ;$03BC6F |

CODE_03BC73:
    JML.L CODE_JL_03BA26          ;$03BC73 |

CODE_FL_03BC77:
    LDA.W $36EA,Y                 ;$03BC77 |
    BEQ CODE_03BC80               ;$03BC7A |
    JML.L CODE_FL_03B3F0          ;$03BC7C |

CODE_03BC80:
    JML.L CODE_FL_03B6F4          ;$03BC80 |

CODE_FL_03BC84:
    LDA.W $36EA,Y                 ;$03BC84 |
    BEQ CODE_03BC8D               ;$03BC87 |
    JML.L CODE_FL_03B3FC          ;$03BC89 |

CODE_03BC8D:
    JML.L CODE_FL_03B6E7          ;$03BC8D |

CODE_FL_03BC91:
    LDA.W $36EA,Y                 ;$03BC91 |
    BEQ CODE_03BC9C               ;$03BC94 |
    JSL.L CODE_FL_03B3FC          ;$03BC96 |
    BRA CODE_03BCA0               ;$03BC9A |

CODE_03BC9C:
    JSL.L CODE_FL_03B6AE          ;$03BC9C |

CODE_03BCA0:
    BCC CODE_03BCAD               ;$03BCA0 |
    PHP                           ;$03BCA2 |
    LDX.W #$000A                  ;$03BCA3 |
    JSL.L CODE_FL_03F3A3          ;$03BCA6 |
    BCC CODE_03BCAE               ;$03BCAA |
    PLP                           ;$03BCAC |

CODE_03BCAD:
    RTL                           ;$03BCAD |

CODE_03BCAE:
    PLP                           ;$03BCAE |
    LDY.W #$000A                  ;$03BCAF |
    JML.L CODE_JL_0482AC          ;$03BCB2 |

CODE_FL_03BCB6:
    LDA.W $36EA,Y                 ;$03BCB6 |
    BEQ CODE_03BCBF               ;$03BCB9 |
    JML.L CODE_JL_03B624          ;$03BCBB |

CODE_03BCBF:
    JSL.L CODE_FL_03B414          ;$03BCBF |
    BEQ CODE_03BCCD               ;$03BCC3 |
    PHP                           ;$03BCC5 |
    LDA.W #$0000                  ;$03BCC6 |
    STA.W $7545,Y                 ;$03BCC9 |
    PLP                           ;$03BCCC |

CODE_03BCCD:
    RTL                           ;$03BCCD |

CODE_FL_03BCCE:
    LDA.W $36EA,Y                 ;$03BCCE |
    BEQ CODE_03BCD7               ;$03BCD1 |
    JML.L CODE_JL_03B652          ;$03BCD3 |

CODE_03BCD7:
    JSL.L CODE_FL_03B420          ;$03BCD7 |
    BEQ CODE_03BCE5               ;$03BCDB |
    PHP                           ;$03BCDD |
    LDA.W #$0000                  ;$03BCDE |
    STA.W $7545,Y                 ;$03BCE1 |
    PLP                           ;$03BCE4 |

CODE_03BCE5:
    RTL                           ;$03BCE5 |

CODE_FL_03BCE6:
    LDA.W #$5EC7                  ;$03BCE6 |
    LDX.W #$00C4                  ;$03BCE9 |
    JSL.L CODE_FL_03B1E3          ;$03BCEC |
    LDX.W #$0004                  ;$03BCF0 |
    JSL.L CODE_FL_03B079          ;$03BCF3 |
    JSL.L CODE_FL_03A4A4          ;$03BCF7 |
    LDA.W $36EA,Y                 ;$03BCFB |
    BEQ CODE_03BD04               ;$03BCFE |
    JML.L CODE_FL_03B3F0          ;$03BD00 |

CODE_03BD04:
    JML.L CODE_FL_03B6AB          ;$03BD04 |

CODE_FL_03BD08:
    LDA.W #$F64D                  ;$03BD08 |
    LDX.W #$00C4                  ;$03BD0B |
    JSL.L CODE_FL_03B1E3          ;$03BD0E |
    LDY.W #$0004                  ;$03BD12 |
    JSL.L CODE_FL_03B04F          ;$03BD15 |
    JSL.L CODE_FL_03A4A4          ;$03BD19 |
    LDA.W $36EA,Y                 ;$03BD1D |
    BEQ CODE_03BD26               ;$03BD20 |
    JML.L CODE_FL_03B3FC          ;$03BD22 |

CODE_03BD26:
    JML.L CODE_FL_03B6AE          ;$03BD26 |
    LDY.B $39                     ;$03BD2A |
    LDA.W P1_Frame_Gameplay,Y     ;$03BD2C |
    AND.W ButtonMap_P2Shield,Y    ;$03BD2F |
    CLC                           ;$03BD32 |
    BEQ CODE_03BD36               ;$03BD33 |
    SEC                           ;$03BD35 |

CODE_03BD36:
    RTL                           ;$03BD36 |

CODE_FL_03BD37:
    LDY.B $39                     ;$03BD37 |
    LDA.W $368E,Y                 ;$03BD39 |
    AND.W ButtonMap_P2Shield,Y    ;$03BD3C |
    CLC                           ;$03BD3F |
    BEQ CODE_03BD43               ;$03BD40 |
    SEC                           ;$03BD42 |

CODE_03BD43:
    RTL                           ;$03BD43 |

CODE_FL_03BD44:
    LDA.W P1_Frame_Gameplay,Y     ;$03BD44 |
    AND.W ButtonMap_P2Shield,Y    ;$03BD47 |
    CLC                           ;$03BD4A |
    BEQ CODE_03BD4E               ;$03BD4B |
    SEC                           ;$03BD4D |

CODE_03BD4E:
    RTL                           ;$03BD4E |

CODE_FL_03BD4F:
    LDX.B $39                     ;$03BD4F |
    STZ.W $74C9,X                 ;$03BD51 |
    LDY.W #$0002                  ;$03BD54 |
    LDA.W $7657,X                 ;$03BD57 |
    BPL CODE_03BD5F               ;$03BD5A |
    LDY.W #$0004                  ;$03BD5C |

CODE_03BD5F:
    LDA.W $7663,X                 ;$03BD5F |
    BEQ CODE_03BD77               ;$03BD62 |
    BPL CODE_03BD71               ;$03BD64 |
    PHA                           ;$03BD66 |
    TYA                           ;$03BD67 |
    EOR.W #$0006                  ;$03BD68 |
    TAY                           ;$03BD6B |
    PLA                           ;$03BD6C |
    EOR.W #$FFFF                  ;$03BD6D |
    INC A                         ;$03BD70 |

CODE_03BD71:
    PHA                           ;$03BD71 |
    TYA                           ;$03BD72 |
    STA.W $74C9,X                 ;$03BD73 |
    PLA                           ;$03BD76 |

CODE_03BD77:
    STA.B $A2,X                   ;$03BD77 |
    LDA.W $7667,X                 ;$03BD79 |
    STA.W Obj_YSpeed,X            ;$03BD7C |
    TXY                           ;$03BD7F |
    RTL                           ;$03BD80 |

CODE_FL_03BD81:
    LDY.B $39                     ;$03BD81 |
    LDA.W Obj_XPositionFraction,Y ;$03BD83 |
    CLC                           ;$03BD86 |
    ADC.W $76A3,Y                 ;$03BD87 |
    LDA.W Obj_XPosition,Y         ;$03BD8A |
    ADC.W $76A7,Y                 ;$03BD8D |
    LDA.W Obj_YPositionFraction,Y ;$03BD90 |
    CLC                           ;$03BD93 |
    ADC.W $76AB,Y                 ;$03BD94 |
    LDA.W Obj_YPosition,Y         ;$03BD97 |
    ADC.W $76AF,Y                 ;$03BD9A |
    RTL                           ;$03BD9D |

CODE_FL_03BD9E:
    LDA.B $39                     ;$03BD9E |
    EOR.W #$0006                  ;$03BDA0 |
    TAX                           ;$03BDA3 |
    LDA.W $7505,X                 ;$03BDA4 |
    AND.W #$0001                  ;$03BDA7 |
    BNE CODE_03BDD7               ;$03BDAA |
    LDA.W $7449,X                 ;$03BDAC |
    BNE CODE_03BDD7               ;$03BDAF |
    LDA.W $748D,X                 ;$03BDB1 |
    BNE CODE_03BDD7               ;$03BDB4 |
    LDA.W $7491,X                 ;$03BDB6 |
    CMP.W #$0030                  ;$03BDB9 |
    BEQ CODE_03BDD7               ;$03BDBC |
    CMP.W #$002C                  ;$03BDBE |
    BEQ CODE_03BDD7               ;$03BDC1 |
    CMP.W #$0028                  ;$03BDC3 |
    BEQ CODE_03BDD7               ;$03BDC6 |
    CMP.W #$002A                  ;$03BDC8 |
    BEQ CODE_03BDD7               ;$03BDCB |
    CMP.W #$0032                  ;$03BDCD |
    BEQ CODE_03BDD7               ;$03BDD0 |
    CMP.W #$0016                  ;$03BDD2 |
    BNE CODE_03BDD8               ;$03BDD5 |

CODE_03BDD7:
    RTL                           ;$03BDD7 |

CODE_03BDD8:
    LDA.W $7505,X                 ;$03BDD8 |
    ORA.W #$0001                  ;$03BDDB |
    STA.W $7505,X                 ;$03BDDE |
    LDA.W $7435,X                 ;$03BDE1 |
    BEQ CODE_03BDF0               ;$03BDE4 |
    LDY.W #$87C3                  ;$03BDE6 |
    LDA.W #$0004                  ;$03BDE9 |
    JML.L CODE_FL_03BE44          ;$03BDEC |

CODE_03BDF0:
    LDY.W #$8610                  ;$03BDF0 |
    LDA.W #$0002                  ;$03BDF3 |
    JML.L CODE_FL_03BE44          ;$03BDF6 |

CODE_JL_03BDFA:
    STA.W $602A                   ;$03BDFA |
    STY.W CurrentScriptPointer    ;$03BDFD |
    LDY.B $39                     ;$03BE00 |
    LDA.W $7491,Y                 ;$03BE02 |
    STA.W $74D1,Y                 ;$03BE05 |
    LDA.W $7495,Y                 ;$03BE08 |
    STA.W $74D5,Y                 ;$03BE0B |
    LDA.W Obj_TickCallbackAddr,Y  ;$03BE0E |
    STA.W $74DD,Y                 ;$03BE11 |
    LDA.W Obj_TickCallbackBank,Y  ;$03BE14 |
    STA.W $74E1,Y                 ;$03BE17 |
    SEP #$20                      ;$03BE1A |
    LDA.W $7441,Y                 ;$03BE1C |
    STA.W $74E2,Y                 ;$03BE1F |
    LDA.W $7449,Y                 ;$03BE22 |
    STA.W $74D6,Y                 ;$03BE25 |
    REP #$20                      ;$03BE28 |
    LDA.W #$0000                  ;$03BE2A |
    STA.W $74F9,Y                 ;$03BE2D |
    TXA                           ;$03BE30 |
    CMP.W #$FFFE                  ;$03BE31 |
    BNE CODE_03BE3C               ;$03BE34 |
    LDA.W #$0002                  ;$03BE36 |
    STA.W $74F9,Y                 ;$03BE39 |

CODE_03BE3C:
    BCS CODE_03BE41               ;$03BE3C |
    STA.W Obj_Pose,Y              ;$03BE3E |

CODE_03BE41:
    JML.W [CurrentScriptPointer]  ;$03BE41 |

CODE_FL_03BE44:
    PHA                           ;$03BE44 |
    PHY                           ;$03BE45 |
    LDA.W $7491,X                 ;$03BE46 |
    STA.W $74D1,X                 ;$03BE49 |
    LDA.W $7495,X                 ;$03BE4C |
    STA.W $74D5,X                 ;$03BE4F |
    LDA.W Obj_TickCallbackAddr,X  ;$03BE52 |
    STA.W $74DD,X                 ;$03BE55 |
    LDA.W Obj_TickCallbackBank,X  ;$03BE58 |
    STA.W $74E1,X                 ;$03BE5B |
    SEP #$20                      ;$03BE5E |
    LDA.W $7441,X                 ;$03BE60 |
    STA.W $74E2,X                 ;$03BE63 |
    LDA.W $7449,X                 ;$03BE66 |
    STA.W $74D6,X                 ;$03BE69 |
    REP #$20                      ;$03BE6C |
    LDA.W Obj_Pose,X              ;$03BE6E |
    STA.W $74D9,X                 ;$03BE71 |
    PLA                           ;$03BE74 |
    STA.W Obj_TickCallbackAddr,X  ;$03BE75 |
    PLA                           ;$03BE78 |
    STA.W Obj_TickCallbackBank,X  ;$03BE79 |
    RTL                           ;$03BE7C |

CODE_JL_03BE7D:
    LDY.B $39                     ;$03BE7D |
    LDA.W $74D1,Y                 ;$03BE7F |
    STA.W $7491,Y                 ;$03BE82 |
    LDA.W $74D5,Y                 ;$03BE85 |
    AND.W #$00FF                  ;$03BE88 |
    STA.W $7495,Y                 ;$03BE8B |
    LDA.W $74D6,Y                 ;$03BE8E |
    AND.W #$00FF                  ;$03BE91 |
    STA.W $7449,Y                 ;$03BE94 |
    LDA.W $74E2,Y                 ;$03BE97 |
    AND.W #$00FF                  ;$03BE9A |
    STA.W $7441,Y                 ;$03BE9D |
    LDA.W $74DD,Y                 ;$03BEA0 |
    STA.W Obj_TickCallbackAddr,Y  ;$03BEA3 |
    STA.W CurrentScriptPointer    ;$03BEA6 |
    LDA.W $74E1,Y                 ;$03BEA9 |
    AND.W #$00FF                  ;$03BEAC |
    STA.W Obj_TickCallbackBank,Y  ;$03BEAF |
    STA.W $602A                   ;$03BEB2 |
    JML.W [CurrentScriptPointer]  ;$03BEB5 |

CODE_JL_03BEB8:
    LDY.B $39                     ;$03BEB8 |
    LDA.W $74D9,Y                 ;$03BEBA |
    STA.W Obj_Pose,Y              ;$03BEBD |
    LDA.W $74D1,Y                 ;$03BEC0 |
    STA.W $7491,Y                 ;$03BEC3 |
    LDA.W $74D5,Y                 ;$03BEC6 |
    AND.W #$00FF                  ;$03BEC9 |
    STA.W $7495,Y                 ;$03BECC |
    LDA.W $74D6,Y                 ;$03BECF |
    AND.W #$00FF                  ;$03BED2 |
    STA.W $7449,Y                 ;$03BED5 |
    LDA.W $74E2,Y                 ;$03BED8 |
    AND.W #$00FF                  ;$03BEDB |
    STA.W $7441,Y                 ;$03BEDE |
    LDA.W $74DD,Y                 ;$03BEE1 |
    STA.W Obj_TickCallbackAddr,Y  ;$03BEE4 |
    STA.W CurrentScriptPointer    ;$03BEE7 |
    LDA.W $74E1,Y                 ;$03BEEA |
    AND.W #$00FF                  ;$03BEED |
    STA.W Obj_TickCallbackBank,Y  ;$03BEF0 |
    STA.W $602A                   ;$03BEF3 |
    JML.W [CurrentScriptPointer]  ;$03BEF6 |
    LDA.W #$0004                  ;$03BEF9 |
    XBA                           ;$03BEFC |
    CLC                           ;$03BEFD |
    ADC.W #$0002                  ;$03BEFE |
    TAY                           ;$03BF01 |
    LDA.W #$8059                  ;$03BF02 |
    JML.L CODE_FL_008F64          ;$03BF05 |

CODE_FL_03BF09:
    LDY.B $39                     ;$03BF09 |
    LDA.W $7491,Y                 ;$03BF0B |
    BMI CODE_03BF32               ;$03BF0E |
    CMP.W #$0048                  ;$03BF10 |
    BEQ CODE_03BF32               ;$03BF13 |
    CMP.W #$0030                  ;$03BF15 |
    BNE CODE_03BF22               ;$03BF18 |
    LDA.W AbilityTable,Y          ;$03BF1A |
    CMP.W #$0014                  ;$03BF1D |
    BCS CODE_03BF32               ;$03BF20 |

CODE_03BF22:
    LDA.W $35EF,Y                 ;$03BF22 |
    CMP.W #$000A                  ;$03BF25 |
    BNE CODE_03BF32               ;$03BF28 |
    LDA.W Helper_Invincible,Y     ;$03BF2A |
    CMP.W #$012C                  ;$03BF2D |
    BCS CODE_03BF33               ;$03BF30 |

CODE_03BF32:
    RTL                           ;$03BF32 |

CODE_03BF33:
    LDA.W $3094                   ;$03BF33 |
    AND.W #$0003                  ;$03BF36 |
    BNE CODE_03BF45               ;$03BF39 |
    LDA.W #$1010                  ;$03BF3B |
    LDX.W #$0071                  ;$03BF3E |
    JSL.L CODE_FL_009AEB          ;$03BF41 |

CODE_03BF45:
    LDA.W $3094                   ;$03BF45 |
    AND.W #$0007                  ;$03BF48 |
    BNE CODE_03BF54               ;$03BF4B |
    LDX.W #$002B                  ;$03BF4D |
    JSL.L CODE_FL_009AEB          ;$03BF50 |

CODE_03BF54:
    LDA.W $3094                   ;$03BF54 |
    AND.W #$00FF                  ;$03BF57 |
    LDX.W #$0003                  ;$03BF5A |
    JSL.L CODE_FL_00A5F7          ;$03BF5D |
    LDY.B $39                     ;$03BF61 |
    LDA.W $32E6                   ;$03BF63 |
    BNE CODE_03BF7D               ;$03BF66 |
    LDA.W $7491,Y                 ;$03BF68 |
    CMP.W #$0026                  ;$03BF6B |
    BEQ CODE_03BF7D               ;$03BF6E |
    LDA.W #$0006                  ;$03BF70 |
    STA.W ObjVar4_Temp            ;$03BF73 |
    LDX.W #$0072                  ;$03BF76 |
    JSL.L CODE_FL_009AEB          ;$03BF79 |

CODE_03BF7D:
    RTL                           ;$03BF7D |

CODE_FL_03BF7E:
    LDX.B $39                     ;$03BF7E |
    DEC.W Obj_VAR4,X              ;$03BF80 |
    LDA.W Obj_VAR4,X              ;$03BF83 |
    BNE CODE_03BF90               ;$03BF86 |
    LDA.W #$001E                  ;$03BF88 |
    STA.W Obj_VAR4,X              ;$03BF8B |
    BNE CODE_03BF98               ;$03BF8E |

CODE_03BF90:
    CMP.W #$001E                  ;$03BF90 |
    BCC CODE_03BFAB               ;$03BF93 |
    LSR A                         ;$03BF95 |
    BCC CODE_03BFAB               ;$03BF96 |

CODE_03BF98:
    LDA.W $36FA,X                 ;$03BF98 |
    EOR.W #$8000                  ;$03BF9B |
    STA.W ObjVar1_Temp            ;$03BF9E |
    LDA.W #$F20C                  ;$03BFA1 |
    LDX.W #$0030                  ;$03BFA4 |
    JSL.L CODE_FL_009AEB          ;$03BFA7 |

CODE_03BFAB:
    RTL                           ;$03BFAB |

CODE_FL_03BFAC:
    LDA.W Obj_VAR4,Y              ;$03BFAC |
    BEQ CODE_03BFD9               ;$03BFAF |
    SEP #$20                      ;$03BFB1 |
    DEC A                         ;$03BFB3 |
    REP #$20                      ;$03BFB4 |
    BNE CODE_03BFD6               ;$03BFB6 |
    SEC                           ;$03BFB8 |
    SBC.W #$00FA                  ;$03BFB9 |
    BPL CODE_03BFC1               ;$03BFBC |
    LDA.W #$0000                  ;$03BFBE |

CODE_03BFC1:
    PHA                           ;$03BFC1 |
    LDA.W $36FA,Y                 ;$03BFC2 |
    EOR.W #$8000                  ;$03BFC5 |
    STA.W ObjVar1_Temp            ;$03BFC8 |
    LDA.W #$F20C                  ;$03BFCB |
    LDX.W #$0030                  ;$03BFCE |
    JSL.L CODE_FL_009AEB          ;$03BFD1 |
    PLA                           ;$03BFD5 |

CODE_03BFD6:
    STA.W Obj_VAR4,Y              ;$03BFD6 |

CODE_03BFD9:
    RTL                           ;$03BFD9 |
    LDA.W $36FA,Y                 ;$03BFDA |
    STA.W ObjVar1_Temp            ;$03BFDD |
    LDX.W #$0031                  ;$03BFE0 |
    JSL.L CODE_FL_009AEB          ;$03BFE3 |
    RTL                           ;$03BFE7 |

CODE_FL_03BFE8:
    LDA.W $3094                   ;$03BFE8 |
    AND.W #$000F                  ;$03BFEB |
    BNE CODE_03C000               ;$03BFEE |
    LDA.W $36FA,Y                 ;$03BFF0 |
    STA.W ObjVar1_Temp            ;$03BFF3 |
    LDA.W #$F60A                  ;$03BFF6 |
    LDX.W #$0038                  ;$03BFF9 |
    JSL.L CODE_FL_009AEB          ;$03BFFC |

CODE_03C000:
    RTL                           ;$03C000 |

CODE_FL_03C001:
    LDY.B $39                     ;$03C001 |
    LDA.W $74E9,Y                 ;$03C003 |
    BEQ CODE_03C024               ;$03C006 |
    SEP #$20                      ;$03C008 |
    DEC A                         ;$03C00A |
    REP #$20                      ;$03C00B |
    BNE CODE_03C024               ;$03C00D |
    SEC                           ;$03C00F |
    SBC.W #$0100                  ;$03C010 |
    BEQ CODE_03C024               ;$03C013 |
    ORA.W #$0004                  ;$03C015 |
    PHA                           ;$03C018 |
    LDA.W #$1818                  ;$03C019 |
    LDX.W #$002E                  ;$03C01C |
    JSL.L CODE_FL_009AEB          ;$03C01F |
    PLA                           ;$03C023 |

CODE_03C024:
    STA.W $74E9,Y                 ;$03C024 |
    RTL                           ;$03C027 |

CODE_FL_03C028:
    LDA.W $7435,Y                 ;$03C028 |
    BEQ CODE_03C03E               ;$03C02B |
    LDX.W $7545,Y                 ;$03C02D |
    LDA.L DATA8_03C2D7,X          ;$03C030 |
    AND.W #$00FF                  ;$03C034 |
    CMP.W #$0002                  ;$03C037 |
    BEQ CODE_03C04F               ;$03C03A |
    BCS CODE_03C070               ;$03C03C |

CODE_03C03E:
    LDA.W $36FA,Y                 ;$03C03E |
    STA.W ObjVar1_Temp            ;$03C041 |
    LDA.W #$F80C                  ;$03C044 |
    LDX.W #$0051                  ;$03C047 |
    JSL.L CODE_FL_009AEB          ;$03C04A |
    RTL                           ;$03C04E |

CODE_03C04F:
    LDA.W #$0000                  ;$03C04F |
    STA.W ObjVar3_Temp            ;$03C052 |
    LDA.W #$0407                  ;$03C055 |
    LDX.W #$0056                  ;$03C058 |
    JSL.L CODE_FL_009AEB          ;$03C05B |
    LDA.W #$0002                  ;$03C05F |
    STA.W ObjVar3_Temp            ;$03C062 |
    LDA.W #$FC07                  ;$03C065 |
    LDX.W #$0056                  ;$03C068 |
    JSL.L CODE_FL_009AEB          ;$03C06B |
    RTL                           ;$03C06F |

CODE_03C070:
    LDA.W #$0004                  ;$03C070 |
    STA.W ObjVar3_Temp            ;$03C073 |
    LDA.W #$0004                  ;$03C076 |
    LDX.W #$0056                  ;$03C079 |
    JSL.L CODE_FL_009AEB          ;$03C07C |
    LDA.W #$0006                  ;$03C080 |
    STA.W ObjVar3_Temp            ;$03C083 |
    LDA.W #$0004                  ;$03C086 |
    LDX.W #$0056                  ;$03C089 |
    JSL.L CODE_FL_009AEB          ;$03C08C |
    RTL                           ;$03C090 |

CODE_FL_03C091:
    LDA.W #$4000                  ;$03C091 |
    STA.W ObjVar1_Temp            ;$03C094 |
    LDA.W #$0E0C                  ;$03C097 |
    LDX.W #$0030                  ;$03C09A |
    JSL.L CODE_FL_009AEB          ;$03C09D |
    LDA.W #$C000                  ;$03C0A1 |
    STA.W ObjVar1_Temp            ;$03C0A4 |
    LDA.W #$0E0C                  ;$03C0A7 |
    LDX.W #$0030                  ;$03C0AA |
    JSL.L CODE_FL_009AEB          ;$03C0AD |
    RTL                           ;$03C0B1 |

CODE_FL_03C0B2:
    LDX.W $753D,Y                 ;$03C0B2 |
    CPX.W #$0004                  ;$03C0B5 |
    BCS CODE_03C0C3               ;$03C0B8 |
    LDA.W #$004F                  ;$03C0BA |
    JSL.L PlaySFX                 ;$03C0BD |
    LDY.B $39                     ;$03C0C1 |

CODE_03C0C3:
    LDX.W #$002B                  ;$03C0C3 |
    JML.L CODE_FL_009AEB          ;$03C0C6 |

CODE_FL_03C0CA:
    LDA.W $33E9,Y                 ;$03C0CA |
    CMP.W $36FA,Y                 ;$03C0CD |
    BEQ CODE_03C0DA               ;$03C0D0 |
    STA.W $36FA,Y                 ;$03C0D2 |
    LDA.W $74B9,Y                 ;$03C0D5 |
    BRA CODE_03C0E7               ;$03C0D8 |

CODE_03C0DA:
    LDA.W $74B9,Y                 ;$03C0DA |
    BIT.W #$0003                  ;$03C0DD |
    BEQ CODE_03C109               ;$03C0E0 |
    CMP.W Obj_VAR4,Y              ;$03C0E2 |
    BEQ CODE_03C109               ;$03C0E5 |

CODE_03C0E7:
    STA.W Obj_VAR4,Y              ;$03C0E7 |
    AND.W #$0003                  ;$03C0EA |
    ASL A                         ;$03C0ED |
    TAX                           ;$03C0EE |
    LDA.L DATA8_03C10A,X          ;$03C0EF |
    LDX.W #$00C4                  ;$03C0F3 |
    JSL.L SetScriptPointer        ;$03C0F6 |
    LDA.W #$003A                  ;$03C0FA |
    JSL.L PlaySFX                 ;$03C0FD |
    LDY.B $39                     ;$03C101 |
    LDA.W $36FA,Y                 ;$03C103 |
    STA.W $7657,Y                 ;$03C106 |

CODE_03C109:
    RTL                           ;$03C109 |

DATA8_03C10A:
    db $5A,$0B,$4F,$0B,$63,$0B,$7B,$0B;$03C10A |

CODE_FL_03C112:
    LDY.B $39                     ;$03C112 |
    LDX.W $34CD,Y                 ;$03C114 |
    LDA.W $36FA,Y                 ;$03C117 |
    STA.W ObjVar1_Temp            ;$03C11A |
    LDA.W Obj_XPositionMirror,Y   ;$03C11D |
    CLC                           ;$03C120 |
    ADC.W Obj_XPositionMirror,X   ;$03C121 |
    LSR A                         ;$03C124 |
    STA.W ObjXPos_Temp            ;$03C125 |
    LDA.W Obj_YPositionMirror,Y   ;$03C128 |
    CLC                           ;$03C12B |
    ADC.W Obj_YPositionMirror,X   ;$03C12C |
    LSR A                         ;$03C12F |
    STA.W ObjYPos_Temp            ;$03C130 |
    LDA.W #$0000                  ;$03C133 |
    LDX.W #$0032                  ;$03C136 |
    JSL.L CODE_FL_009AEB          ;$03C139 |
    LDA.W #$0002                  ;$03C13D |
    LDX.W #$0032                  ;$03C140 |
    JSL.L CODE_FL_009AEB          ;$03C143 |
    LDA.W #$0004                  ;$03C147 |
    LDX.W #$0032                  ;$03C14A |
    JSL.L CODE_FL_009AEB          ;$03C14D |
    RTL                           ;$03C151 |

CODE_FL_03C152:
    LDA.W $7491,Y                 ;$03C152 |
    BMI CODE_03C161               ;$03C155 |
    CMP.W #$0048                  ;$03C157 |
    BEQ CODE_03C161               ;$03C15A |
    CMP.W #$0032                  ;$03C15C |
    BNE CODE_03C162               ;$03C15F |

CODE_03C161:
    RTL                           ;$03C161 |


CODE_03C162:
    LDA.W $75CB,Y                 ;$03C162 |
    BEQ CODE_03C16A               ;$03C165 |
    DEC A                         ;$03C167 |
    BEQ CODE_03C16B               ;$03C168 |

CODE_03C16A:
    RTL                           ;$03C16A |

CODE_03C16B:
    TYX                           ;$03C16B |
    DEC.W $75CF,X                 ;$03C16C |
    BNE CODE_03C191               ;$03C16F |
    LDA.W Current_Lives,Y         ;$03C171 |
    BEQ CODE_03C17B               ;$03C174 |
    BMI CODE_03C17B               ;$03C176 |
    DEC.W Current_Lives,X         ;$03C178 |

CODE_03C17B:
    LDA.W #$0006                  ;$03C17B |
    STA.W $75CF,Y                 ;$03C17E |
    LDA.W $36FA,Y                 ;$03C181 |
    STA.W ObjVar1_Temp            ;$03C184 |
    LDA.W #$1414                  ;$03C187 |
    LDX.W #$0052                  ;$03C18A |
    JSL.L CODE_FL_009AEB          ;$03C18D |

CODE_03C191:
    LDX.W #$0000                  ;$03C191 |
    LDA.W $75DB,Y                 ;$03C194 |
    CMP.W #$0002                  ;$03C197 |
    BCC CODE_03C19F               ;$03C19A |
    LDX.W #$0002                  ;$03C19C |

CODE_03C19F:
    LDA.L DATA8_03C27E,X          ;$03C19F |
    STA.B WorkRAM_Start           ;$03C1A3 |
    LDA.L DATA8_03C282,X          ;$03C1A5 |
    STA.B CompressedDataAddr      ;$03C1A9 |
    LDA.L DATA8_03C286,X          ;$03C1AB |
    STA.B $04                     ;$03C1AF |
    LDX.W #$0000                  ;$03C1B1 |
    LDA.W Current_Lives,Y         ;$03C1B4 |
    BEQ CODE_03C1BB               ;$03C1B7 |
    BPL CODE_03C1E0               ;$03C1B9 |

CODE_03C1BB:
    LDA.W $75D3,Y                 ;$03C1BB |
    BPL CODE_03C1DA               ;$03C1BE |
    LDA.W $7491,Y                 ;$03C1C0 |
    BPL CODE_03C1C8               ;$03C1C3 |
    JMP.W CODE_JP_03C250          ;$03C1C5 |

CODE_03C1C8:
    CMP.W #$002A                  ;$03C1C8 |
    BEQ CODE_03C1F8               ;$03C1CB |
    CMP.W #$002C                  ;$03C1CD |
    BEQ CODE_03C1F8               ;$03C1D0 |
    CMP.W #$0032                  ;$03C1D2 |
    BEQ CODE_03C1F8               ;$03C1D5 |
    LDA.W #$0001                  ;$03C1D7 |

CODE_03C1DA:
    DEC A                         ;$03C1DA |
    BEQ CODE_JP_03C250            ;$03C1DB |
    STA.W $75D3,Y                 ;$03C1DD |

CODE_03C1E0:
    LDA.W $75D3,Y                 ;$03C1E0 |
    CMP.B WorkRAM_Start           ;$03C1E3 |
    BPL CODE_03C1F8               ;$03C1E5 |
    LDX.W #$0002                  ;$03C1E7 |
    CMP.B CompressedDataAddr      ;$03C1EA |
    BPL CODE_03C1F8               ;$03C1EC |
    LDX.W #$0004                  ;$03C1EE |
    CMP.B $04                     ;$03C1F1 |
    BPL CODE_03C1F8               ;$03C1F3 |
    LDX.W #$0006                  ;$03C1F5 |

CODE_03C1F8:
    PHX                           ;$03C1F8 |
    LDA.L DATA8_03C26E,X          ;$03C1F9 |
    STA.W $74C5,Y                 ;$03C1FD |
    LDA.L DATA8_03C276,X          ;$03C200 |
    CMP.W $75AF,Y                 ;$03C204 |
    BEQ CODE_03C211               ;$03C207 |
    TAX                           ;$03C209 |
    LDA.W #$0000                  ;$03C20A |
    JSL.L CODE_FL_03D6B9          ;$03C20D |

CODE_03C211:
    PLX                           ;$03C211 |
    LDY.B $39                     ;$03C212 |
    LDA.W $7491,Y                 ;$03C214 |
    CMP.W #$002C                  ;$03C217 |
    BEQ CODE_03C23E               ;$03C21A |
    CMP.W #$002A                  ;$03C21C |
    BEQ CODE_03C23E               ;$03C21F |
    CMP.W #$0026                  ;$03C221 |
    BEQ CODE_03C23E               ;$03C224 |
    CMP.W #$001A                  ;$03C226 |
    BEQ CODE_03C23E               ;$03C229 |
    CMP.W #$000C                  ;$03C22B |
    BEQ CODE_03C23E               ;$03C22E |
    CMP.W #$0016                  ;$03C230 |
    BEQ CODE_03C23E               ;$03C233 |
    CMP.W #$001A                  ;$03C235 |
    BEQ CODE_03C23E               ;$03C238 |
    JSL.L CODE_FL_0396C4          ;$03C23A |

CODE_03C23E:
    LDA.W $3094                   ;$03C23E |
    AND.W #$0007                  ;$03C241 |
    BNE CODE_03C24F               ;$03C244 |
    LDA.W #$002A                  ;$03C246 |
    JSL.L PlaySFX                 ;$03C249 |
    LDY.B $39                     ;$03C24D |

CODE_03C24F:
    RTL                           ;$03C24F |

CODE_JP_03C250:
    DEC A                         ;$03C250 |
    STA.W $75D3,Y                 ;$03C251 |
    LDA.W $7491,Y                 ;$03C254 |
    CMP.W #$0032                  ;$03C257 |
    BEQ CODE_03C1F8               ;$03C25A |
    CMP.W #$004E                  ;$03C25C |
    BEQ CODE_03C1F8               ;$03C25F |
    LDA.W #$0004                  ;$03C261 |
    STA.W Obj_TickCallbackBank,Y  ;$03C264 |
    LDA.W #$8F36                  ;$03C267 |
    STA.W Obj_TickCallbackAddr,Y  ;$03C26A |
    RTL                           ;$03C26D |

DATA8_03C26E:
    db $00,$02,$00,$01,$80,$00,$20,$00;$03C26E |

DATA8_03C276:
    db $80,$89,$92,$89,$A4,$89,$B2,$89;$03C276 |

DATA8_03C27E:
    db $40,$01,$F0,$00            ;$03C27E |

DATA8_03C282:
    db $DC,$00,$64,$00            ;$03C282 |

DATA8_03C286:
    db $78,$00,$64,$00            ;$03C286 |

CODE_FL_03C28A:
    LDA.W Obj_YSpeed,Y            ;$03C28A |
    CLC                           ;$03C28D |
    BPL CODE_03C2A8               ;$03C28E |
    EOR.W #$FFFF                  ;$03C290 |
    INC A                         ;$03C293 |
    AND.W #$FF00                  ;$03C294 |
    LDX.W #$002C                  ;$03C297 |
    JSL.L CODE_FL_00A5F7          ;$03C29A |
    LDY.B $39                     ;$03C29E |
    LDA.W $32E6                   ;$03C2A0 |
    CLC                           ;$03C2A3 |
    ADC.W #$001D                  ;$03C2A4 |
    SEC                           ;$03C2A7 |

CODE_03C2A8:
    RTL                           ;$03C2A8 |

CODE_FL_03C2A9:
    LDA.W #$0026                  ;$03C2A9 |
    LDX.W Wheelie_Rider           ;$03C2AC |
    BNE CODE_03C2B6               ;$03C2AF |
    LDA.W AbilityTable,Y          ;$03C2B1 |
    DEC A                         ;$03C2B4 |
    ASL A                         ;$03C2B5 |

CODE_03C2B6:
    STA.B WorkRAM_Start           ;$03C2B6 |
    LDA.W $7545,Y                 ;$03C2B8 |
    CMP.W #$0007                  ;$03C2BB |
    BCS CODE_03C2C4               ;$03C2BE |
    INC A                         ;$03C2C0 |
    STA.W $7545,Y                 ;$03C2C1 |

CODE_03C2C4:
    TAX                           ;$03C2C4 |
    LDA.L DATA8_03C2D6,X          ;$03C2C5 |
    AND.W #$00FF                  ;$03C2C9 |
    TAX                           ;$03C2CC |
    JMP.W (DATA8_03C2D0,X)        ;$03C2CD |

DATA8_03C2D0:
    db $DE,$C2,$FB,$C2,$06,$C3    ;$03C2D0 |

DATA8_03C2D6:
    db $00                        ;$03C2D6 |

DATA8_03C2D7:
    db $00,$02,$02,$02,$02,$02,$04;$03C2D7 |
    LDA.W #$0000                  ;$03C2DE |
    STA.W $74C1,Y                 ;$03C2E1 |
    LDX.B WorkRAM_Start           ;$03C2E4 |
    LDA.W $7541,Y                 ;$03C2E6 |
    BEQ CODE_03C2F3               ;$03C2E9 |
    LDA.L DATA16_C4E251,X         ;$03C2EB |
    STA.W Obj_YSpeed,Y            ;$03C2EF |
    RTL                           ;$03C2F2 |

CODE_03C2F3:
    LDA.L DATA16_C4E1D9,X         ;$03C2F3 |
    STA.W Obj_YSpeed,Y            ;$03C2F7 |
    RTL                           ;$03C2FA |
    LDX.B WorkRAM_Start           ;$03C2FB |
    LDA.L DATA16_C4E201,X         ;$03C2FD |
    STA.W Obj_YSpeed,Y            ;$03C301 |
    BRA CODE_03C30F               ;$03C304 |
    LDX.B WorkRAM_Start           ;$03C306 |
    LDA.L DATA16_C4E229,X         ;$03C308 |
    STA.W Obj_YSpeed,Y            ;$03C30C |

CODE_03C30F:
    LDA.W #$0004                  ;$03C30F |
    STA.W $74C1,Y                 ;$03C312 |
    LDA.W #$0000                  ;$03C315 |
    STA.W $74BD,Y                 ;$03C318 |
    RTL                           ;$03C31B |

CODE_FL_03C31C:
    LDA.W Obj_YSpeed,Y            ;$03C31C |
    BPL CODE_03C32E               ;$03C31F |
    LDA.W AbilityTable,Y          ;$03C321 |
    DEC A                         ;$03C324 |
    ASL A                         ;$03C325 |
    TAX                           ;$03C326 |
    LDA.L DATA16_C4E29F,X         ;$03C327 |
    STA.W Obj_YSpeed,Y            ;$03C32B |

CODE_03C32E:
    RTL                           ;$03C32E |

CODE_FL_03C32F:
    LDX.B $39                     ;$03C32F |
    LDA.W $7435,X                 ;$03C331 |
    BEQ CODE_03C33B               ;$03C334 |
    LDA.W $748D,X                 ;$03C336 |
    BNE CODE_03C348               ;$03C339 |

CODE_03C33B:
    LDA.W $748D,X                 ;$03C33B |
    CMP.W #$0006                  ;$03C33E |
    BEQ CODE_03C348               ;$03C341 |
    CMP.W #$0008                  ;$03C343 |
    BNE CODE_03C35A               ;$03C346 |

CODE_03C348:
    DEC.W $74B5,X                 ;$03C348 |
    BPL CODE_03C35A               ;$03C34B |
    LDA.W #$003C                  ;$03C34D |
    STA.W $74B5,X                 ;$03C350 |
    LDX.W #$0034                  ;$03C353 |
    JML.L CODE_FL_009AEB          ;$03C356 |

CODE_03C35A:
    RTL                           ;$03C35A |

CODE_FL_03C35B:
    LDA.W $7441,Y                 ;$03C35B |
    BNE CODE_03C379               ;$03C35E |
    LDA.W $7439,Y                 ;$03C360 |
    BEQ CODE_03C373               ;$03C363 |
    ASL A                         ;$03C365 |
    TAX                           ;$03C366 |
    LDA.W $7445,Y                 ;$03C367 |
    SEP #$20                      ;$03C36A |
    DEC A                         ;$03C36C |
    REP #$20                      ;$03C36D |
    BNE CODE_03C376               ;$03C36F |
    BRA CODE_03C37A               ;$03C371 |

CODE_03C373:
    LDA.W #$0001                  ;$03C373 |

CODE_03C376:
    STA.W $7445,Y                 ;$03C376 |

CODE_03C379:
    RTL                           ;$03C379 |

CODE_03C37A:
    XBA                           ;$03C37A |
    STA.B WorkRAM_Start           ;$03C37B |
    INC A                         ;$03C37D |
    CMP.W #$0006                  ;$03C37E |
    BCC CODE_03C386               ;$03C381 |
    LDA.W #$0000                  ;$03C383 |

CODE_03C386:
    XBA                           ;$03C386 |
    STA.B CompressedDataAddr      ;$03C387 |
    LDA.W $743D,Y                 ;$03C389 |
    STA.W ObjVar1_Temp            ;$03C38C |
    LDA.W $36C6,Y                 ;$03C38F |
    BEQ CODE_03C3B4               ;$03C392 |
    LDA.L DATA8_03C3DE,X          ;$03C394 |
    STA.B $04                     ;$03C398 |
    LDA.L DATA8_03C3E4,X          ;$03C39A |
    JSL.L CallRNG_ModA            ;$03C39E |
    CLC                           ;$03C3A2 |
    ADC.B $04                     ;$03C3A3 |
    ORA.B CompressedDataAddr      ;$03C3A5 |
    STA.W $7445,Y                 ;$03C3A7 |
    LDA.B WorkRAM_Start           ;$03C3AA |
    LDX.W #$005D                  ;$03C3AC |
    JSL.L CODE_FL_009AEB          ;$03C3AF |
    RTL                           ;$03C3B3 |

CODE_03C3B4:
    LDA.L LOOSE_OP_03C3D2,X       ;$03C3B4 |
    STA.B $04                     ;$03C3B8 |
    LDA.L DATA8_03C3D8,X          ;$03C3BA |
    JSL.L CallRNG_ModA            ;$03C3BE |
    CLC                           ;$03C3C2 |
    ADC.B $04                     ;$03C3C3 |
    ORA.B CompressedDataAddr      ;$03C3C5 |
    STA.W $7445,Y                 ;$03C3C7 |
    LDA.B WorkRAM_Start           ;$03C3CA |
    LDX.W #$005C                  ;$03C3CC |
    JSL.L CODE_FL_009AEB          ;$03C3CF |
    RTL                           ;$03C3D3 |
    db $10,$00,$08,$00            ;$03C3D4 |

DATA8_03C3D8:
    db $04,$00,$10,$00,$10,$00    ;$03C3D8 |

DATA8_03C3DE:
    db $08,$00,$20,$00,$18,$00    ;$03C3DE |

DATA8_03C3E4:
    db $10,$00,$20,$00,$18,$00,$08,$00;$03C3E4 |

CODE_FL_03C3EC:
    LDY.B $39                     ;$03C3EC |
    LDA.W $75CB,Y                 ;$03C3EE |
    BNE CODE_03C406               ;$03C3F1 |
    LDA.W $34C5,Y                 ;$03C3F3 |
    CMP.W #$FFFF                  ;$03C3F6 |
    BEQ CODE_03C405               ;$03C3F9 |
    JSL.L CODE_FL_0581B8          ;$03C3FB |
    BCS CODE_03C405               ;$03C3FF |
    JSL.L CODE_FL_0583AD          ;$03C401 |

CODE_03C405:
    RTL                           ;$03C405 |

CODE_03C406:
    JML.L CODE_FL_058151          ;$03C406 |

CODE_FL_03C40A:
    LDY.B $39                     ;$03C40A |
    LDX.W $7521,Y                 ;$03C40C |
    BEQ CODE_03C414               ;$03C40F |
    JSR.W (DATA8_03C415,X)        ;$03C411 |

CODE_03C414:
    RTL                           ;$03C414 |

DATA8_03C415:
    db $2D,$C4,$19,$C4            ;$03C415 |
    TYX                           ;$03C419 |
    LDA.W $7525,X                 ;$03C41A |
    BEQ CODE_03C42A               ;$03C41D |
    DEC.W $7525,X                 ;$03C41F |
    LDA.W $36FA,X                 ;$03C422 |
    CMP.W $7529,X                 ;$03C425 |
    BEQ CODE_03C42D               ;$03C428 |

CODE_03C42A:
    STZ.W $751D,X                 ;$03C42A |

CODE_03C42D:
    RTS                           ;$03C42D |

CODE_FL_03C42E:
    LDX.B $39                     ;$03C42E |
    CPX.W #$0002                  ;$03C430 |
    BNE CODE_03C442               ;$03C433 |
    LDA.W GamePaused              ;$03C435 |
    BNE CODE_03C442               ;$03C438 |
    LDA.W $7571                   ;$03C43A |
    BEQ CODE_03C442               ;$03C43D |
    DEC.W $7571                   ;$03C43F |

CODE_03C442:
    STZ.W $7555,X                 ;$03C442 |
    STZ.W $34C9,X                 ;$03C445 |
    STZ.W $74B9,X                 ;$03C448 |
    LDA.W #$FFFF                  ;$03C44B |
    STA.W $7501,X                 ;$03C44E |
    RTL                           ;$03C451 |
    LDA.W Current_Lives,Y         ;$03C452 |
    BEQ CODE_03C47B               ;$03C455 |
    BMI CODE_03C47B               ;$03C457 |
    LDA.W Wheelie_Rider           ;$03C459 |
    BNE CODE_03C47B               ;$03C45C |
    LDA.W $7491,Y                 ;$03C45E |
    CMP.W #$0026                  ;$03C461 |
    BEQ CODE_03C47B               ;$03C464 |
    CMP.W #$0028                  ;$03C466 |
    BEQ CODE_03C47B               ;$03C469 |
    CMP.W #$002A                  ;$03C46B |
    BEQ CODE_03C47B               ;$03C46E |
    CMP.W #$002E                  ;$03C470 |
    BEQ CODE_03C47B               ;$03C473 |
    CMP.W #$002C                  ;$03C475 |
    SEC                           ;$03C478 |
    BNE CODE_03C47C               ;$03C479 |

CODE_03C47B:
    CLC                           ;$03C47B |

CODE_03C47C:
    RTL                           ;$03C47C |

CODE_FL_03C47D:
    LDY.B $39                     ;$03C47D |
    LDA.W $7491,Y                 ;$03C47F |
    CMP.W #$0032                  ;$03C482 |
    BNE CODE_03C48E               ;$03C485 |
    LDA.W #$0000                  ;$03C487 |
    STA.W $35DF,Y                 ;$03C48A |
    RTL                           ;$03C48D |

CODE_03C48E:
    LDA.W GamePaused              ;$03C48E |
    BNE CODE_03C499               ;$03C491 |
    JSR.W CODE_FN_03C4C0          ;$03C493 |
    JSR.W CODE_FN_03C51A          ;$03C496 |

CODE_03C499:
    LDA.W $74A9,Y                 ;$03C499 |
    CMP.W #$0002                  ;$03C49C |
    BNE CODE_03C4BC               ;$03C49F |
    LDA.W Helper_Inv_Time,Y       ;$03C4A1 |
    CMP.W #$0002                  ;$03C4A4 |
    BNE CODE_03C4BC               ;$03C4A7 |
    LDA.W $35EF,Y                 ;$03C4A9 |
    CMP.W #$0002                  ;$03C4AC |
    BNE CODE_03C4BC               ;$03C4AF |
    LDA.W $35E7,Y                 ;$03C4B1 |
    CMP.W #$0002                  ;$03C4B4 |
    BNE CODE_03C4BC               ;$03C4B7 |
    LDA.W $35E3,Y                 ;$03C4B9 |

CODE_03C4BC:
    STA.W $35DF,Y                 ;$03C4BC |
    RTL                           ;$03C4BF |

CODE_FN_03C4C0:
    LDA.W Helper_Invincible,Y     ;$03C4C0 |
    BEQ CODE_03C4DE               ;$03C4C3 |
    BMI CODE_03C4DF               ;$03C4C5 |
    DEC A                         ;$03C4C7 |
    STA.W Helper_Invincible,Y     ;$03C4C8 |
    BNE CODE_03C4DF               ;$03C4CB |
    JSL.L CODE_FL_03D703          ;$03C4CD |
    LDX.W #$0000                  ;$03C4D1 |
    JSL.L CODE_FL_05AC9C          ;$03C4D4 |
    LDA.W #$0002                  ;$03C4D8 |
    STA.W $35EF,Y                 ;$03C4DB |

CODE_03C4DE:
    RTS                           ;$03C4DE |

CODE_03C4DF:
    LDY.B $39                     ;$03C4DF |
    LDA.W $35EF,Y                 ;$03C4E1 |
    CMP.W #$000A                  ;$03C4E4 |
    BNE CODE_03C4DE               ;$03C4E7 |
    LDA.W Helper_Invincible,Y     ;$03C4E9 |
    CMP.W #$012C                  ;$03C4EC |
    BNE CODE_03C4DE               ;$03C4EF |
    TYA                           ;$03C4F1 |
    EOR.W #$0006                  ;$03C4F2 |
    TAX                           ;$03C4F5 |
    LDA.W $35EF,X                 ;$03C4F6 |
    CMP.W #$000A                  ;$03C4F9 |
    BNE CODE_03C506               ;$03C4FC |
    LDA.W Helper_Invincible,X     ;$03C4FE |
    CMP.W #$012D                  ;$03C501 |
    BCS CODE_03C50A               ;$03C504 |

CODE_03C506:
    JSL.L CODE_FL_00CF6B          ;$03C506 |

CODE_03C50A:
    LDY.B $39                     ;$03C50A |
    LDA.W #$AE17                  ;$03C50C |
    JSL.L CODE_FL_05AC5F          ;$03C50F |
    LDA.W #$0100                  ;$03C513 |
    STA.W $74C5,Y                 ;$03C516 |
    RTS                           ;$03C519 |

CODE_FN_03C51A:
    LDA.W $35EB,Y                 ;$03C51A |
    BEQ CODE_03C52D               ;$03C51D |
    BMI CODE_03C52D               ;$03C51F |
    DEC A                         ;$03C521 |
    STA.W $35EB,Y                 ;$03C522 |
    BNE CODE_03C52D               ;$03C525 |
    LDA.W #$0002                  ;$03C527 |
    STA.W $35E7,Y                 ;$03C52A |

CODE_03C52D:
    RTS                           ;$03C52D |

CODE_FL_03C52E:
    LDA.W ButtonMap_P2SelectAbility,Y;$03C52E |
    LDX.W AbilityTable,Y          ;$03C531 |
    BEQ CODE_03C53D               ;$03C534 |
    LDA.L UNREACH_CFA9FD,X        ;$03C536 |
    AND.W #$00FF                  ;$03C53A |

CODE_03C53D:
    TAX                           ;$03C53D |
    LDA.W ButtonMap_P2Summon,Y    ;$03C53E |
    ORA.W #$0110                  ;$03C541 |
    AND.W Obj_VAR3,Y              ;$03C544 |
    BEQ CODE_03C54C               ;$03C547 |
    JMP.W CODE_JP_03C54F          ;$03C549 |

CODE_03C54C:
    JMP.W CODE_JP_03C56D          ;$03C54C |

CODE_JP_03C54F:
    INX                           ;$03C54F |
    INX                           ;$03C550 |
    CPX.W #$0026                  ;$03C551 |
    BCC CODE_03C559               ;$03C554 |
    LDX.W #$0000                  ;$03C556 |

CODE_03C559:
    PHX                           ;$03C559 |
    JSL.L CODE_FL_CFA9A3          ;$03C55A |
    BNE CODE_03C563               ;$03C55E |
    PLX                           ;$03C560 |
    BRA CODE_JP_03C54F            ;$03C561 |

CODE_03C563:
    PLA                           ;$03C563 |
    STA.W ButtonMap_P2SelectAbility,Y;$03C564 |
    TAX                           ;$03C567 |
    LDA.L DATA8_CFA9D5,X          ;$03C568 |
    RTL                           ;$03C56C |

CODE_JP_03C56D:
    DEX                           ;$03C56D |
    DEX                           ;$03C56E |
    BPL CODE_03C574               ;$03C56F |
    LDX.W #$0024                  ;$03C571 |

CODE_03C574:
    PHX                           ;$03C574 |
    JSL.L CODE_FL_CFA9A3          ;$03C575 |
    BNE CODE_03C57E               ;$03C579 |
    PLX                           ;$03C57B |
    BRA CODE_JP_03C56D            ;$03C57C |

CODE_03C57E:
    PLA                           ;$03C57E |
    STA.W ButtonMap_P2SelectAbility,Y;$03C57F |
    TAX                           ;$03C582 |
    LDA.L DATA8_CFA9D5,X          ;$03C583 |
    RTL                           ;$03C587 |
    LDA.W Obj_VAR5,Y              ;$03C588 |
    BEQ CODE_03C593               ;$03C58B |
    CLC                           ;$03C58D |
    BPL CODE_03C594               ;$03C58E |
    LDA.W #$0000                  ;$03C590 |

CODE_03C593:
    SEC                           ;$03C593 |

CODE_03C594:
    RTL                           ;$03C594 |

CODE_FL_03C595:
    LDA.W $7B33                   ;$03C595 |
    CMP.W #$005A                  ;$03C598 |
    BEQ CODE_03C59E               ;$03C59B |
    CLC                           ;$03C59D |

CODE_03C59E:
    RTL                           ;$03C59E |

CODE_FL_03C59F:
    LDA.W Wheelie_Rider           ;$03C59F |
    BEQ CODE_03C5BE               ;$03C5A2 |
    LDA.W Current_SubGame         ;$03C5A4 |
    CMP.W #$0004                  ;$03C5A7 |
    BNE CODE_03C5BE               ;$03C5AA |
    LDA.W Current_Level           ;$03C5AC |
    CMP.W #$0007                  ;$03C5AF |
    BNE CODE_03C5BE               ;$03C5B2 |
    LDA.W Current_Room            ;$03C5B4 |
    CMP.W #$0001                  ;$03C5B7 |
    BNE CODE_03C5BE               ;$03C5BA |
    SEC                           ;$03C5BC |
    RTL                           ;$03C5BD |

CODE_03C5BE:
    CLC                           ;$03C5BE |
    RTL                           ;$03C5BF |

CODE_FL_03C5C0:
    TYX                           ;$03C5C0 |
    LDA.W $36FA,Y                 ;$03C5C1 |
    BPL CODE_03C5CA               ;$03C5C4 |
    DEC.W Obj_XPosition,X         ;$03C5C6 |
    RTL                           ;$03C5C9 |

CODE_03C5CA:
    INC.W Obj_XPosition,X         ;$03C5CA |
    RTL                           ;$03C5CD |
    LDY.B $39                     ;$03C5CE |
    LDA.W Obj_XPositionMirror,Y   ;$03C5D0 |
    SEC                           ;$03C5D3 |
    SBC.W Screen_EntityPosX       ;$03C5D4 |
    TAX                           ;$03C5D7 |
    LDA.W Obj_YPositionMirror,Y   ;$03C5D8 |
    SEC                           ;$03C5DB |
    SBC.W Screen_EntityPosY       ;$03C5DC |
    TAY                           ;$03C5DF |
    LDA.W #$002D                  ;$03C5E0 |
    JML.L CODE_FL_05E690          ;$03C5E3 |

CODE_FL_03C5E7:
    LDA.W #$00B4                  ;$03C5E7 |
    STA.W $757F                   ;$03C5EA |
    LDA.W #$000A                  ;$03C5ED |
    STA.W $7581                   ;$03C5F0 |
    RTL                           ;$03C5F3 |


CODE_FL_03C5F4:
    STZ.W $757F                   ;$03C5F4 |
    STZ.W $7581                   ;$03C5F7 |
    RTL                           ;$03C5FA |

CODE_FL_03C5FB:
    LDA.W $36EA,Y                 ;$03C5FB |
    BEQ CODE_03C611               ;$03C5FE |
    JSL.L CODE_FL_03A483          ;$03C600 |
    LDA.W Obj_YSpeed,Y            ;$03C604 |
    PHA                           ;$03C607 |
    JSL.L CODE_FL_03B3F0          ;$03C608 |
    PLA                           ;$03C60C |
    STA.W Obj_YSpeed,Y            ;$03C60D |
    RTL                           ;$03C610 |

CODE_03C611:
    JSL.L CODE_FL_03A483          ;$03C611 |
    LDA.W Obj_YSpeed,Y            ;$03C615 |
    PHA                           ;$03C618 |
    JSL.L CODE_FL_03B6AB          ;$03C619 |
    PLA                           ;$03C61D |
    STA.W Obj_YSpeed,Y            ;$03C61E |
    RTL                           ;$03C621 |

CODE_FL_03C622:
    LDA.W $7435,Y                 ;$03C622 |
    BEQ CODE_03C633               ;$03C625 |
    LDA.W $748D,Y                 ;$03C627 |
    CMP.W #$0002                  ;$03C62A |
    BNE CODE_03C633               ;$03C62D |
    LDX.W #$0010                  ;$03C62F |
    RTL                           ;$03C632 |

CODE_03C633:
    LDY.B $39                     ;$03C633 |
    LDA.W $751D,Y                 ;$03C635 |
    BEQ CODE_03C654               ;$03C638 |
    LDA.W $7525,Y                 ;$03C63A |
    BEQ CODE_03C654               ;$03C63D |
    LDA.W #$002A                  ;$03C63F |
    LDX.W #$0038                  ;$03C642 |
    JSL.L CODE_FL_039C8E          ;$03C645 |
    BCC CODE_03C654               ;$03C649 |
    LDA.W $751D,Y                 ;$03C64B |
    CLC                           ;$03C64E |
    ADC.W #$000A                  ;$03C64F |
    TAX                           ;$03C652 |
    RTL                           ;$03C653 |

CODE_03C654:
    LDA.W #$0000                  ;$03C654 |
    STA.W $751D,Y                 ;$03C657 |
    LDA.W $36EA,Y                 ;$03C65A |
    BNE CODE_03C673               ;$03C65D |
    LDX.W #$0004                  ;$03C65F |
    LDA.W $368E,Y                 ;$03C662 |
    AND.W #$0400                  ;$03C665 |
    BNE CODE_03C672               ;$03C668 |
    LDX.W #$0008                  ;$03C66A |
    LDA.W $7541,Y                 ;$03C66D |
    BEQ CODE_03C68D               ;$03C670 |

CODE_03C672:
    RTL                           ;$03C672 |

CODE_03C673:
    LDA.W $7495,Y                 ;$03C673 |
    LDX.W #$0002                  ;$03C676 |
    CMP.W #$0004                  ;$03C679 |
    BEQ CODE_03C690               ;$03C67C |
    LDA.W #$002A                  ;$03C67E |
    LDX.W #$0038                  ;$03C681 |
    JSL.L CODE_FL_039C8E          ;$03C684 |
    LDX.W #$000A                  ;$03C688 |
    BCS CODE_03C690               ;$03C68B |

CODE_03C68D:
    LDX.W #$0000                  ;$03C68D |

CODE_03C690:
    RTL                           ;$03C690 |

CODE_FL_03C691:
    LDY.B $39                     ;$03C691 |
    LDA.W $7435,Y                 ;$03C693 |
    BEQ CODE_03C6A4               ;$03C696 |
    LDA.W $748D,Y                 ;$03C698 |
    CMP.W #$0002                  ;$03C69B |
    BNE CODE_03C6A4               ;$03C69E |
    LDX.W #$000A                  ;$03C6A0 |
    RTL                           ;$03C6A3 |

CODE_03C6A4:
    LDA.W $36EA,Y                 ;$03C6A4 |
    BNE CODE_03C6B2               ;$03C6A7 |
    LDA.W $7541,Y                 ;$03C6A9 |
    BEQ CODE_03C6D2               ;$03C6AC |
    LDX.W #$0004                  ;$03C6AE |
    RTL                           ;$03C6B1 |

CODE_03C6B2:
    JSL.L CODE_FL_058413          ;$03C6B2 |
    BCC CODE_03C6C7               ;$03C6B6 |
    TXA                           ;$03C6B8 |
    STA.W $7519,Y                 ;$03C6B9 |
    LDA.W #$0000                  ;$03C6BC |
    JSL.L CODE_FL_03CC3D          ;$03C6BF |
    LDX.W #$0006                  ;$03C6C3 |
    RTL                           ;$03C6C6 |

CODE_03C6C7:
    LDA.W $7495,Y                 ;$03C6C7 |
    LDX.W #$0002                  ;$03C6CA |
    CMP.W #$0004                  ;$03C6CD |
    BEQ CODE_03C6D5               ;$03C6D0 |

CODE_03C6D2:
    LDX.W #$0008                  ;$03C6D2 |

CODE_03C6D5:
    RTL                           ;$03C6D5 |

CODE_FL_03C6D6:
    LDY.B $39                     ;$03C6D6 |
    LDA.W $7435,Y                 ;$03C6D8 |
    BEQ CODE_03C6E9               ;$03C6DB |
    LDA.W $748D,Y                 ;$03C6DD |
    CMP.W #$0002                  ;$03C6E0 |
    BNE CODE_03C6E9               ;$03C6E3 |
    LDX.W #$000A                  ;$03C6E5 |
    RTL                           ;$03C6E8 |

CODE_03C6E9:
    LDA.W #$0601                  ;$03C6E9 |
    STA.W $74E9,Y                 ;$03C6EC |
    LDA.W $36EA,Y                 ;$03C6EF |
    BNE CODE_03C6FD               ;$03C6F2 |
    LDA.W $7541,Y                 ;$03C6F4 |
    BEQ CODE_03C722               ;$03C6F7 |
    LDX.W #$0004                  ;$03C6F9 |
    RTL                           ;$03C6FC |

CODE_03C6FD:
    LDX.W #$0002                  ;$03C6FD |
    LDA.W $7495,Y                 ;$03C700 |
    CMP.W #$0004                  ;$03C703 |
    BEQ CODE_03C725               ;$03C706 |
    JSL.L CODE_FL_03CD75          ;$03C708 |
    LDX.W #$0006                  ;$03C70C |
    BCS CODE_03C725               ;$03C70F |
    JSL.L CODE_FL_058413          ;$03C711 |
    BCC CODE_03C722               ;$03C715 |
    LDA.W #$0001                  ;$03C717 |
    JSL.L CODE_FL_03CC3D          ;$03C71A |
    LDX.W #$0008                  ;$03C71E |
    RTL                           ;$03C721 |

CODE_03C722:
    LDX.W #$0000                  ;$03C722 |

CODE_03C725:
    RTL                           ;$03C725 |

CODE_FL_03C726:
    LDY.B $39                     ;$03C726 |
    LDA.W $7435,Y                 ;$03C728 |
    BEQ CODE_03C739               ;$03C72B |
    LDA.W $748D,Y                 ;$03C72D |
    CMP.W #$0002                  ;$03C730 |
    BNE CODE_03C739               ;$03C733 |
    LDX.W #$000A                  ;$03C735 |
    RTL                           ;$03C738 |

CODE_03C739:
    JSL.L CODE_FL_058413          ;$03C739 |
    BCC CODE_03C74A               ;$03C73D |
    LDA.W #$0002                  ;$03C73F |
    JSL.L CODE_FL_03CC3D          ;$03C742 |
    LDX.W #$0006                  ;$03C746 |
    RTL                           ;$03C749 |

CODE_03C74A:
    LDY.B $39                     ;$03C74A |
    LDA.W $36EA,Y                 ;$03C74C |
    BNE CODE_03C75D               ;$03C74F |
    LDA.W $368E,Y                 ;$03C751 |
    AND.W #$0400                  ;$03C754 |
    BEQ CODE_03C768               ;$03C757 |
    LDX.W #$0004                  ;$03C759 |
    RTL                           ;$03C75C |

CODE_03C75D:
    LDX.W #$0002                  ;$03C75D |
    LDA.W $7495,Y                 ;$03C760 |
    CMP.W #$0004                  ;$03C763 |
    BEQ CODE_03C76B               ;$03C766 |

CODE_03C768:
    LDX.W #$0000                  ;$03C768 |

CODE_03C76B:
    RTL                           ;$03C76B |

CODE_FL_03C76C:
    LDY.B $39                     ;$03C76C |
    LDA.W $7435,Y                 ;$03C76E |
    BEQ CODE_03C77F               ;$03C771 |
    LDA.W $748D,Y                 ;$03C773 |
    CMP.W #$0002                  ;$03C776 |
    BNE CODE_03C77F               ;$03C779 |
    LDX.W #$000C                  ;$03C77B |
    RTL                           ;$03C77E |

CODE_03C77F:
    LDA.W $36EA,Y                 ;$03C77F |
    BNE CODE_03C7AB               ;$03C782 |
    LDA.W $7541,Y                 ;$03C784 |
    PHP                           ;$03C787 |
    LDA.W $7545,Y                 ;$03C788 |
    BEQ CODE_03C792               ;$03C78B |
    LDA.W $7519,Y                 ;$03C78D |
    BNE CODE_03C7A4               ;$03C790 |

CODE_03C792:
    LDA.W $368E,Y                 ;$03C792 |
    AND.W #$0400                  ;$03C795 |
    BEQ CODE_03C7A4               ;$03C798 |
    LDX.W #$0008                  ;$03C79A |
    PLP                           ;$03C79D |
    BEQ CODE_03C7AA               ;$03C79E |
    LDX.W #$000A                  ;$03C7A0 |
    RTL                           ;$03C7A3 |

CODE_03C7A4:
    PLP                           ;$03C7A4 |
    BEQ CODE_03C7E3               ;$03C7A5 |
    LDX.W #$0004                  ;$03C7A7 |

CODE_03C7AA:
    RTL                           ;$03C7AA |

CODE_03C7AB:
    JSL.L CODE_FL_058413          ;$03C7AB |
    BCC CODE_03C7D6               ;$03C7AF |
    PHX                           ;$03C7B1 |
    JSR.W CODE_FN_03C7E7          ;$03C7B2 |
    JSR.W CODE_FN_03C80E          ;$03C7B5 |
    PLX                           ;$03C7B8 |
    LDA.W #$0003                  ;$03C7B9 |
    JSL.L CODE_FL_03CC72          ;$03C7BC |
    JSL.L CODE_FL_058413          ;$03C7C0 |
    BCC CODE_03C7D2               ;$03C7C4 |
    PHX                           ;$03C7C6 |
    JSR.W CODE_FN_03C7E7          ;$03C7C7 |
    PLX                           ;$03C7CA |
    LDA.W #$0003                  ;$03C7CB |
    JSL.L CODE_FL_03CC3D          ;$03C7CE |

CODE_03C7D2:
    LDX.W #$0002                  ;$03C7D2 |
    RTL                           ;$03C7D5 |

CODE_03C7D6:
    LDY.B $39                     ;$03C7D6 |
    LDX.W #$0004                  ;$03C7D8 |
    LDA.W $7495,Y                 ;$03C7DB |
    CMP.W #$0004                  ;$03C7DE |
    BEQ CODE_03C7E6               ;$03C7E1 |

CODE_03C7E3:
    LDX.W #$0000                  ;$03C7E3 |

CODE_03C7E6:
    RTL                           ;$03C7E6 |

CODE_FN_03C7E7:
    LDA.W Obj_XPosition,Y         ;$03C7E7 |
    CLC                           ;$03C7EA |
    ADC.W Obj_XPositionMirror,X   ;$03C7EB |
    ROR A                         ;$03C7EE |
    STA.W ObjXPos_Temp            ;$03C7EF |
    LDA.W Obj_YPosition,Y         ;$03C7F2 |
    CLC                           ;$03C7F5 |
    ADC.W Obj_YPositionMirror,X   ;$03C7F6 |
    ROR A                         ;$03C7F9 |
    STA.W ObjYPos_Temp            ;$03C7FA |
    LDA.W $36FA,Y                 ;$03C7FD |
    STA.W ObjVar1_Temp            ;$03C800 |
    LDA.W #$0000                  ;$03C803 |
    LDX.W #$0032                  ;$03C806 |
    JSL.L CODE_FL_009AEB          ;$03C809 |
    RTS                           ;$03C80D |

CODE_FN_03C80E:
    LDA.W $36FA,Y                 ;$03C80E |
    STA.W ObjVar1_Temp            ;$03C811 |
    LDA.W Obj_XPosition,Y         ;$03C814 |
    SEC                           ;$03C817 |
    SBC.W Obj_XPositionMirror,X   ;$03C818 |
    BPL CODE_03C821               ;$03C81B |
    EOR.W #$FFFF                  ;$03C81D |
    INC A                         ;$03C820 |

CODE_03C821:
    AND.W #$00FF                  ;$03C821 |
    XBA                           ;$03C824 |
    STA.B WorkRAM_Start           ;$03C825 |
    LDA.W Obj_XPosition,Y         ;$03C827 |
    SEC                           ;$03C82A |
    SBC.W Obj_XPositionMirror,X   ;$03C82B |
    BPL CODE_03C834               ;$03C82E |
    EOR.W #$FFFF                  ;$03C830 |
    INC A                         ;$03C833 |

CODE_03C834:
    AND.W #$00FF                  ;$03C834 |
    ORA.B WorkRAM_Start           ;$03C837 |
    LDX.W #$006C                  ;$03C839 |
    JSL.L CODE_FL_009AEB          ;$03C83C |
    RTS                           ;$03C840 |

CODE_FL_03C841:
    LDY.B $39                     ;$03C841 |
    LDA.W $7435,Y                 ;$03C843 |
    BEQ CODE_03C854               ;$03C846 |
    LDA.W $748D,Y                 ;$03C848 |
    CMP.W #$0002                  ;$03C84B |
    BNE CODE_03C854               ;$03C84E |
    LDX.W #$0010                  ;$03C850 |
    RTL                           ;$03C853 |

CODE_03C854:
    LDA.W $36EA,Y                 ;$03C854 |
    BNE CODE_03C865               ;$03C857 |
    LDX.W #$0004                  ;$03C859 |
    JSR.W CODE_FN_03C8A2          ;$03C85C |
    BCC CODE_03C890               ;$03C85F |
    LDX.W #$000C                  ;$03C861 |
    RTL                           ;$03C864 |

CODE_03C865:
    LDY.B $39                     ;$03C865 |
    JSR.W CODE_FN_03C8A2          ;$03C867 |
    LDX.W #$000C                  ;$03C86A |
    BCS CODE_03C8A1               ;$03C86D |
    JSL.L CODE_FL_058413          ;$03C86F |
    BCC CODE_03C880               ;$03C873 |
    LDA.W #$0004                  ;$03C875 |
    JSL.L CODE_FL_03CC3D          ;$03C878 |
    LDX.W #$000E                  ;$03C87C |
    RTL                           ;$03C87F |

CODE_03C880:
    LDY.B $39                     ;$03C880 |
    LDX.W #$0002                  ;$03C882 |
    LDA.W $7495,Y                 ;$03C885 |
    CMP.W #$0004                  ;$03C888 |
    BEQ CODE_03C890               ;$03C88B |
    LDX.W #$0000                  ;$03C88D |

CODE_03C890:
    LDA.W $36BE,Y                 ;$03C890 |
    CMP.W #$0008                  ;$03C893 |
    BMI CODE_03C899               ;$03C896 |
    INX                           ;$03C898 |

CODE_03C899:
    LDA.L DATA8_03C8BF,X          ;$03C899 |
    AND.W #$00FF                  ;$03C89D |
    TAX                           ;$03C8A0 |

CODE_03C8A1:
    RTL                           ;$03C8A1 |

CODE_FN_03C8A2:
    LDA.W Obj_YPosition,Y         ;$03C8A2 |
    CMP.W CurrentRoom_BoundaryTop ;$03C8A5 |
    CLC                           ;$03C8A8 |
    BMI CODE_03C8BE               ;$03C8A9 |
    LDA.W $368E,Y                 ;$03C8AB |
    AND.W #$0800                  ;$03C8AE |
    CLC                           ;$03C8B1 |
    BEQ CODE_03C8BE               ;$03C8B2 |
    LDA.W $36BE,Y                 ;$03C8B4 |
    CMP.W #$0008                  ;$03C8B7 |
    CLC                           ;$03C8BA |
    BMI CODE_03C8BE               ;$03C8BB |
    SEC                           ;$03C8BD |

CODE_03C8BE:
    RTS                           ;$03C8BE |

DATA8_03C8BF:
    db $00,$02,$04,$06,$08,$0A    ;$03C8BF |

CODE_FL_03C8C5:
    LDA.W $36EA,Y                 ;$03C8C5 |
    BNE CODE_03C8D5               ;$03C8C8 |
    LDX.W #$0006                  ;$03C8CA |
    LDA.W $7541,Y                 ;$03C8CD |
    CLC                           ;$03C8D0 |
    BEQ CODE_03C8ED               ;$03C8D1 |
    BNE CODE_03C8E1               ;$03C8D3 |

CODE_03C8D5:
    LDX.W #$0002                  ;$03C8D5 |
    LDA.W $7495,Y                 ;$03C8D8 |
    CMP.W #$0004                  ;$03C8DB |
    CLC                           ;$03C8DE |
    BNE CODE_03C8ED               ;$03C8DF |

CODE_03C8E1:
    LDA.W $36BE,Y                 ;$03C8E1 |
    CMP.W #$0029                  ;$03C8E4 |
    BCC CODE_03C8EC               ;$03C8E7 |
    LDX.W #$0008                  ;$03C8E9 |

CODE_03C8EC:
    SEC                           ;$03C8EC |

CODE_03C8ED:
    RTL                           ;$03C8ED |

CODE_FL_03C8EE:
    LDX.W #$0004                  ;$03C8EE |
    LDA.W $36EA,Y                 ;$03C8F1 |
    BEQ CODE_03C912               ;$03C8F4 |
    LDA.W $36BE,Y                 ;$03C8F6 |
    CMP.W #$0029                  ;$03C8F9 |
    BCS CODE_03C921               ;$03C8FC |
    JSL.L CODE_FL_058413          ;$03C8FE |
    BCC CODE_03C90F               ;$03C902 |
    LDA.W #$0006                  ;$03C904 |
    JSL.L CODE_FL_03CC3D          ;$03C907 |
    LDX.W #$000A                  ;$03C90B |
    RTL                           ;$03C90E |

CODE_03C90F:
    LDX.W #$0000                  ;$03C90F |

CODE_03C912:
    LDA.W $36BE,Y                 ;$03C912 |
    CMP.W #$0007                  ;$03C915 |
    BCC CODE_03C924               ;$03C918 |
    INX                           ;$03C91A |
    INX                           ;$03C91B |
    CMP.W #$0029                  ;$03C91C |
    BCC CODE_03C924               ;$03C91F |

CODE_03C921:
    LDX.W #$0008                  ;$03C921 |

CODE_03C924:
    RTL                           ;$03C924 |

CODE_FL_03C925:
    LDA.W $7435,Y                 ;$03C925 |
    BEQ CODE_03C936               ;$03C928 |
    LDA.W $748D,Y                 ;$03C92A |
    CMP.W #$0002                  ;$03C92D |
    BNE CODE_03C936               ;$03C930 |
    LDX.W #$000E                  ;$03C932 |
    RTL                           ;$03C935 |

CODE_03C936:
    LDX.W $751D,Y                 ;$03C936 |
    BNE CODE_03C965               ;$03C939 |
    LDA.W $36EA,Y                 ;$03C93B |
    BNE CODE_03C957               ;$03C93E |
    LDX.W #$0008                  ;$03C940 |
    LDA.W $7541,Y                 ;$03C943 |
    BNE CODE_03C965               ;$03C946 |
    LDX.W #$000C                  ;$03C948 |
    LDA.W $368E,Y                 ;$03C94B |
    AND.W #$0400                  ;$03C94E |
    BNE CODE_03C965               ;$03C951 |
    LDX.W #$000A                  ;$03C953 |
    RTL                           ;$03C956 |

CODE_03C957:
    LDX.W #$0006                  ;$03C957 |
    LDA.W $7495,Y                 ;$03C95A |
    CMP.W #$0004                  ;$03C95D |
    BEQ CODE_03C965               ;$03C960 |
    LDX.W #$0000                  ;$03C962 |

CODE_03C965:
    RTL                           ;$03C965 |

CODE_FL_03C966:
    LDA.W $7435,Y                 ;$03C966 |
    BEQ CODE_03C977               ;$03C969 |
    LDA.W $748D,Y                 ;$03C96B |
    CMP.W #$0002                  ;$03C96E |
    BNE CODE_03C977               ;$03C971 |
    LDX.W #$000A                  ;$03C973 |
    RTL                           ;$03C976 |

CODE_03C977:
    LDA.W $36EA,Y                 ;$03C977 |
    BNE CODE_03C988               ;$03C97A |
    LDX.W #$0006                  ;$03C97C |
    LDA.W $7541,Y                 ;$03C97F |
    BNE CODE_03C996               ;$03C982 |
    LDX.W #$0008                  ;$03C984 |
    RTL                           ;$03C987 |

CODE_03C988:
    LDX.W #$0004                  ;$03C988 |
    LDA.W $7495,Y                 ;$03C98B |
    CMP.W #$0004                  ;$03C98E |
    BEQ CODE_03C996               ;$03C991 |
    LDX.W #$0000                  ;$03C993 |

CODE_03C996:
    RTL                           ;$03C996 |

CODE_FL_03C997:
    LDY.B $39                     ;$03C997 |
    LDA.W $750D,Y                 ;$03C999 |
    BEQ CODE_03C9B3               ;$03C99C |
    LDA.W #$0000                  ;$03C99E |
    STA.W $750D,Y                 ;$03C9A1 |
    LDA.W #$0100                  ;$03C9A4 |
    JSL.L CallRNG_ModA            ;$03C9A7 |
    BEQ CODE_03C9B3               ;$03C9AB |
    ASL A                         ;$03C9AD |
    CMP.W #$0006                  ;$03C9AE |
    BCC CODE_03C9C6               ;$03C9B1 |

CODE_03C9B3:
    LDA.W #$0030                  ;$03C9B3 |
    JSL.L CallRNG_ModA            ;$03C9B6 |
    BEQ CODE_03C9C6               ;$03C9BA |
    LDA.W #$0004                  ;$03C9BC |
    JSL.L CallRNG_ModA            ;$03C9BF |
    ASL A                         ;$03C9C3 |
    BRA CODE_03C9CA               ;$03C9C4 |

CODE_03C9C6:
    CLC                           ;$03C9C6 |
    ADC.W #$0008                  ;$03C9C7 |

CODE_03C9CA:
    PHA                           ;$03C9CA |
    LDX.W #$0000                  ;$03C9CB |
    LDY.B $39                     ;$03C9CE |
    LDA.W $7495,Y                 ;$03C9D0 |
    CMP.W #$0004                  ;$03C9D3 |
    BNE CODE_03C9DB               ;$03C9D6 |
    LDX.W #$0002                  ;$03C9D8 |

CODE_03C9DB:
    PLA                           ;$03C9DB |
    RTL                           ;$03C9DC |

CODE_FL_03C9DD:
    LDX.W #$0000                  ;$03C9DD |
    LDA.W $7509,Y                 ;$03C9E0 |
    BNE CODE_03C9F1               ;$03C9E3 |
    LDA.W $368E,Y                 ;$03C9E5 |
    AND.W ButtonMap_P2MoveLR,Y    ;$03C9E8 |
    BEQ CODE_03C9FF               ;$03C9EB |
    LDX.W #$0008                  ;$03C9ED |
    RTL                           ;$03C9F0 |

CODE_03C9F1:
    LDX.W #$0004                  ;$03C9F1 |
    LDA.W $7495,Y                 ;$03C9F4 |
    CMP.W #$0004                  ;$03C9F7 |
    BEQ CODE_03C9FF               ;$03C9FA |
    LDX.W #$0002                  ;$03C9FC |

CODE_03C9FF:
    RTL                           ;$03C9FF |

CODE_FL_03CA00:
    LDA.W $7435,Y                 ;$03CA00 |
    BEQ CODE_03CA11               ;$03CA03 |
    LDA.W $748D,Y                 ;$03CA05 |
    CMP.W #$0002                  ;$03CA08 |
    BNE CODE_03CA11               ;$03CA0B |
    LDX.W #$000A                  ;$03CA0D |
    RTL                           ;$03CA10 |

CODE_03CA11:
    LDX.W #$0008                  ;$03CA11 |
    LDA.W $7509,Y                 ;$03CA14 |
    CMP.W #$0010                  ;$03CA17 |
    BCS CODE_03CA33               ;$03CA1A |
    DEX                           ;$03CA1C |
    DEX                           ;$03CA1D |
    CMP.W #$0009                  ;$03CA1E |
    BCS CODE_03CA33               ;$03CA21 |
    DEX                           ;$03CA23 |
    DEX                           ;$03CA24 |
    CMP.W #$0005                  ;$03CA25 |
    BCS CODE_03CA33               ;$03CA28 |
    DEX                           ;$03CA2A |
    DEX                           ;$03CA2B |
    CMP.W #$0002                  ;$03CA2C |
    BCS CODE_03CA33               ;$03CA2F |
    DEX                           ;$03CA31 |
    DEX                           ;$03CA32 |

CODE_03CA33:
    RTL                           ;$03CA33 |

CODE_FL_03CA34:
    LDA.W $7435,Y                 ;$03CA34 |
    BEQ CODE_03CA45               ;$03CA37 |
    LDA.W $748D,Y                 ;$03CA39 |
    CMP.W #$0002                  ;$03CA3C |
    BNE CODE_03CA45               ;$03CA3F |
    LDX.W #$000A                  ;$03CA41 |
    RTL                           ;$03CA44 |

CODE_03CA45:
    LDA.W $36EA,Y                 ;$03CA45 |
    BNE CODE_03CA56               ;$03CA48 |
    LDX.W #$0004                  ;$03CA4A |
    LDA.W $7541,Y                 ;$03CA4D |
    BEQ CODE_03CA88               ;$03CA50 |
    LDX.W #$0006                  ;$03CA52 |
    RTL                           ;$03CA55 |

CODE_03CA56:
    LDY.B $39                     ;$03CA56 |
    LDA.W ButtonMap_P2Shield,Y    ;$03CA58 |
    LDX.W #$0003                  ;$03CA5B |
    LDY.W #$001E                  ;$03CA5E |
    JSL.L CODE_FL_03EC54          ;$03CA61 |
    LDX.W #$0002                  ;$03CA65 |
    BCS CODE_03CA88               ;$03CA68 |
    LDY.B $39                     ;$03CA6A |
    LDA.W $7495,Y                 ;$03CA6C |
    CMP.W #$0004                  ;$03CA6F |
    BEQ CODE_03CA88               ;$03CA72 |
    JSL.L CODE_FL_058413          ;$03CA74 |
    BCC CODE_03CA85               ;$03CA78 |
    LDA.W #$0008                  ;$03CA7A |
    JSL.L CODE_FL_03CC3D          ;$03CA7D |
    LDX.W #$0008                  ;$03CA81 |
    RTL                           ;$03CA84 |

CODE_03CA85:
    LDX.W #$0000                  ;$03CA85 |

CODE_03CA88:
    RTL                           ;$03CA88 |

CODE_FL_03CA89:
    LDA.W $7435,Y                 ;$03CA89 |
    BEQ CODE_03CA9A               ;$03CA8C |
    LDA.W $748D,Y                 ;$03CA8E |
    CMP.W #$0002                  ;$03CA91 |
    BNE CODE_03CA9A               ;$03CA94 |
    LDX.W #$0008                  ;$03CA96 |
    RTL                           ;$03CA99 |

CODE_03CA9A:
    LDA.W $36EA,Y                 ;$03CA9A |
    BNE CODE_03CAA8               ;$03CA9D |
    LDX.W #$0006                  ;$03CA9F |
    LDA.W $7541,Y                 ;$03CAA2 |
    BEQ CODE_03CAB3               ;$03CAA5 |
    RTL                           ;$03CAA7 |

CODE_03CAA8:
    LDX.W #$0004                  ;$03CAA8 |
    LDA.W $7495,Y                 ;$03CAAB |
    CMP.W #$0004                  ;$03CAAE |
    BEQ CODE_03CAB6               ;$03CAB1 |

CODE_03CAB3:
    LDX.W #$0000                  ;$03CAB3 |

CODE_03CAB6:
    RTL                           ;$03CAB6 |

CODE_FL_03CAB7:
    LDA.W $7435,Y                 ;$03CAB7 |
    BEQ CODE_03CAC8               ;$03CABA |
    LDA.W $748D,Y                 ;$03CABC |
    CMP.W #$0002                  ;$03CABF |
    BNE CODE_03CAC8               ;$03CAC2 |
    LDX.W #$001A                  ;$03CAC4 |
    RTL                           ;$03CAC7 |

CODE_03CAC8:
    LDA.W $36EA,Y                 ;$03CAC8 |
    BNE CODE_03CADC               ;$03CACB |
    LDX.W #$0006                  ;$03CACD |
    LDA.W $368E,Y                 ;$03CAD0 |
    AND.W #$0400                  ;$03CAD3 |
    BNE CODE_03CADF               ;$03CAD6 |
    LDX.W #$0002                  ;$03CAD8 |
    RTL                           ;$03CADB |

CODE_03CADC:
    LDX.W #$0000                  ;$03CADC |

CODE_03CADF:
    RTL                           ;$03CADF |

CODE_FL_03CAE0:
    TYX                           ;$03CAE0 |
    LDA.W $36EA,Y                 ;$03CAE1 |
    BNE CODE_03CB12               ;$03CAE4 |
    DEC.W $7509,X                 ;$03CAE6 |
    BEQ CODE_03CB0D               ;$03CAE9 |
    LDX.W #$0016                  ;$03CAEB |
    LDA.W $368E,Y                 ;$03CAEE |
    AND.W ButtonMap_P2Attack,Y    ;$03CAF1 |
    BNE CODE_03CB10               ;$03CAF4 |
    LDX.W #$0008                  ;$03CAF6 |
    LDA.W #$0400                  ;$03CAF9 |
    ORA.W ButtonMap_P2Shield,Y    ;$03CAFC |
    AND.W $368E,Y                 ;$03CAFF |
    BNE CODE_03CB10               ;$03CB02 |
    LDA.W $368E,Y                 ;$03CB04 |
    AND.W #$0B00                  ;$03CB07 |
    CLC                           ;$03CB0A |
    BEQ CODE_03CB47               ;$03CB0B |

CODE_03CB0D:
    LDX.W #$000A                  ;$03CB0D |

CODE_03CB10:
    SEC                           ;$03CB10 |
    RTL                           ;$03CB11 |

CODE_03CB12:
    DEC.W $7509,X                 ;$03CB12 |
    BEQ CODE_03CB43               ;$03CB15 |
    LDX.W #$0014                  ;$03CB17 |
    LDA.W $368E,Y                 ;$03CB1A |
    AND.W ButtonMap_P2Shield,Y    ;$03CB1D |
    BNE CODE_03CB46               ;$03CB20 |
    LDX.W #$0016                  ;$03CB22 |
    LDA.W $368E,Y                 ;$03CB25 |
    AND.W ButtonMap_P2Attack,Y    ;$03CB28 |
    BNE CODE_03CB46               ;$03CB2B |
    LDA.W $368E,Y                 ;$03CB2D |
    BIT.W #$0300                  ;$03CB30 |
    BNE CODE_03CB48               ;$03CB33 |
    LDX.W #$000C                  ;$03CB35 |
    BIT.W #$0800                  ;$03CB38 |
    BNE CODE_03CB46               ;$03CB3B |
    BIT.W #$0400                  ;$03CB3D |
    CLC                           ;$03CB40 |
    BEQ CODE_03CB47               ;$03CB41 |

CODE_03CB43:
    LDX.W #$000E                  ;$03CB43 |

CODE_03CB46:
    SEC                           ;$03CB46 |

CODE_03CB47:
    RTL                           ;$03CB47 |

CODE_03CB48:
    AND.W #$0300                  ;$03CB48 |
    XBA                           ;$03CB4B |
    TAX                           ;$03CB4C |
    DEX                           ;$03CB4D |
    LDA.W $36FA,Y                 ;$03CB4E |
    BPL CODE_03CB55               ;$03CB51 |
    INX                           ;$03CB53 |
    INX                           ;$03CB54 |

CODE_03CB55:
    LDA.L CODE_03CB5F,X           ;$03CB55 |
    AND.W #$00FF                  ;$03CB59 |
    TAX                           ;$03CB5C |
    SEC                           ;$03CB5D |
    RTL                           ;$03CB5E |

CODE_03CB5F:
    BPL CODE_03CB73               ;$03CB5F |
    ORA.B ($10)                   ;$03CB61 |

CODE_FL_03CB63:
    LDA.W $7435,Y                 ;$03CB63 |
    BEQ CODE_03CB74               ;$03CB66 |
    LDA.W $748D,Y                 ;$03CB68 |
    CMP.W #$0002                  ;$03CB6B |
    BNE CODE_03CB74               ;$03CB6E |
    LDX.W #$000A                  ;$03CB70 |

CODE_03CB73:
    RTL                           ;$03CB73 |

CODE_03CB74:
    LDA.W $36EA,Y                 ;$03CB74 |
    BNE CODE_03CB85               ;$03CB77 |
    LDX.W #$0006                  ;$03CB79 |
    LDA.W $7541,Y                 ;$03CB7C |
    BNE CODE_03CB9E               ;$03CB7F |
    LDX.W #$0004                  ;$03CB81 |
    RTL                           ;$03CB84 |

CODE_03CB85:
    LDX.W #$0002                  ;$03CB85 |
    LDA.W $7495,Y                 ;$03CB88 |
    CMP.W #$0004                  ;$03CB8B |
    BEQ CODE_03CB9E               ;$03CB8E |
    LDX.W #$0008                  ;$03CB90 |
    LDA.W $368E,Y                 ;$03CB93 |
    AND.W #$0800                  ;$03CB96 |
    BNE CODE_03CB9E               ;$03CB99 |
    LDX.W #$0000                  ;$03CB9B |

CODE_03CB9E:
    RTL                           ;$03CB9E |

CODE_FL_03CB9F:
    LDA.W $7435,Y                 ;$03CB9F |
    BEQ CODE_03CBAF               ;$03CBA2 |
    LDA.W $748D,Y                 ;$03CBA4 |
    CMP.W #$0002                  ;$03CBA7 |
    BNE CODE_03CBAF               ;$03CBAA |
    JMP.W CODE_FL_03CBEB          ;$03CBAC |

CODE_03CBAF:
    LDA.W $36EA,Y                 ;$03CBAF |
    BNE CODE_03CBCB               ;$03CBB2 |
    LDX.W #$0006                  ;$03CBB4 |
    LDA.W $7541,Y                 ;$03CBB7 |
    BNE CODE_03CBEA               ;$03CBBA |
    LDX.W #$0008                  ;$03CBBC |
    LDA.W $368E,Y                 ;$03CBBF |
    AND.W #$0400                  ;$03CBC2 |
    BNE CODE_03CBEA               ;$03CBC5 |
    LDX.W #$0004                  ;$03CBC7 |
    RTL                           ;$03CBCA |

CODE_03CBCB:
    LDX.W #$0002                  ;$03CBCB |
    LDA.W $7495,Y                 ;$03CBCE |
    CMP.W #$0004                  ;$03CBD1 |
    BEQ CODE_03CBEA               ;$03CBD4 |
    JSL.L CODE_FL_058413          ;$03CBD6 |
    BCC CODE_03CBE7               ;$03CBDA |
    LDA.W #$000B                  ;$03CBDC |
    JSL.L CODE_FL_03CC3D          ;$03CBDF |
    LDX.W #$000A                  ;$03CBE3 |
    RTL                           ;$03CBE6 |

CODE_03CBE7:
    LDX.W #$0000                  ;$03CBE7 |

CODE_03CBEA:
    RTL                           ;$03CBEA |

CODE_FL_03CBEB:
    LDA.W $36EA,Y                 ;$03CBEB |
    BNE CODE_03CBFB               ;$03CBEE |
    LDX.W #$000E                  ;$03CBF0 |
    LDA.W $368E,Y                 ;$03CBF3 |
    AND.W #$0400                  ;$03CBF6 |
    BNE CODE_03CBFE               ;$03CBF9 |

CODE_03CBFB:
    LDX.W #$000C                  ;$03CBFB |

CODE_03CBFE:
    RTL                           ;$03CBFE |

CODE_FL_03CBFF:
    STZ.B $2A                     ;$03CBFF |
    LDX.B $39                     ;$03CC01 |
    LDA.L CODE_03CC37,X           ;$03CC03 |
    LDX.W #$0018                  ;$03CC07 |

CODE_03CC0A:
    LDY.W Obj_Category,X          ;$03CC0A |
    BMI CODE_03CC2A               ;$03CC0D |
    BIT.W $3517,X                 ;$03CC0F |
    BEQ CODE_03CC2A               ;$03CC12 |
    STA.B $28                     ;$03CC14 |
    INC.B $2A                     ;$03CC16 |
    LDA.W #$000C                  ;$03CC18 |
    JSL.L CODE_FL_03CC3D          ;$03CC1B |
    LDA.W Obj_Table62BC,X         ;$03CC1F |
    AND.W #$BFFF                  ;$03CC22 |
    STA.W Obj_Table62BC,X         ;$03CC25 |
    LDA.B $28                     ;$03CC28 |

CODE_03CC2A:
    INX                           ;$03CC2A |
    INX                           ;$03CC2B |
    CPX.W #$0040                  ;$03CC2C |
    BCC CODE_03CC0A               ;$03CC2F |
    LDY.B $39                     ;$03CC31 |
    LDA.B $2A                     ;$03CC33 |
    BNE CODE_03CC38               ;$03CC35 |

CODE_03CC37:
    CLC                           ;$03CC37 |

CODE_03CC38:
    RTL                           ;$03CC38 |
    db $01,$00,$02,$00            ;$03CC39 |

CODE_FL_03CC3D:
    STA.W $79AE,X                 ;$03CC3D |
    LDA.W $3517,X                 ;$03CC40 |
    AND.W #$FFFC                  ;$03CC43 |
    STA.W $3517,X                 ;$03CC46 |
    LDA.B $39                     ;$03CC49 |
    STA.W Obj_VAR2,X              ;$03CC4B |
    LDA.W #$0040                  ;$03CC4E |
    LDY.W $79AE,X                 ;$03CC51 |
    CPY.W #$0007                  ;$03CC54 |
    BEQ CODE_03CC5C               ;$03CC57 |
    LDA.W #$004A                  ;$03CC59 |

CODE_03CC5C:
    XBA                           ;$03CC5C |
    ORA.W #$00D0                  ;$03CC5D |
    TAY                           ;$03CC60 |
    LDA.W #$58FB                  ;$03CC61 |
    JSL.L CODE_FL_008F64          ;$03CC64 |
    LDY.B $39                     ;$03CC68 |
    LDA.W $7479,Y                 ;$03CC6A |
    INC A                         ;$03CC6D |
    STA.W $7479,Y                 ;$03CC6E |
    RTL                           ;$03CC71 |

CODE_FL_03CC72:
    STA.W $79AE,X                 ;$03CC72 |
    LDA.W $3517,X                 ;$03CC75 |
    AND.W #$FFFC                  ;$03CC78 |
    STA.W $3517,X                 ;$03CC7B |
    LDA.B $39                     ;$03CC7E |
    STA.W Obj_VAR2,X              ;$03CC80 |
    LDA.W #$0040                  ;$03CC83 |
    LDY.W $79AE,X                 ;$03CC86 |
    CPY.W #$0007                  ;$03CC89 |
    BEQ CODE_03CC91               ;$03CC8C |
    LDA.W #$004C                  ;$03CC8E |

CODE_03CC91:
    XBA                           ;$03CC91 |
    ORA.W #$00D0                  ;$03CC92 |
    TAY                           ;$03CC95 |
    LDA.W #$58FB                  ;$03CC96 |
    JSL.L CODE_FL_008F64          ;$03CC99 |
    LDY.B $39                     ;$03CC9D |
    LDA.W $7479,Y                 ;$03CC9F |
    INC A                         ;$03CCA2 |
    STA.W $7479,Y                 ;$03CCA3 |
    RTL                           ;$03CCA6 |

CODE_FL_03CCA7:
    LDA.W #$000E                  ;$03CCA7 |
    LDX.W $36FA,Y                 ;$03CCAA |
    BPL CODE_03CCB2               ;$03CCAD |
    LDA.W #$FFF2                  ;$03CCAF |

CODE_03CCB2:
    CLC                           ;$03CCB2 |
    ADC.W Obj_XPosition,Y         ;$03CCB3 |
    TAX                           ;$03CCB6 |
    LDA.W Obj_YPosition,Y         ;$03CCB7 |
    TAY                           ;$03CCBA |
    JSL.L CODE_FL_01CDF3          ;$03CCBB |
    BCC CODE_03CCD3               ;$03CCBF |
    JSL.L CODE_FL_D3DB5C          ;$03CCC1 |
    BCS CODE_03CCD3               ;$03CCC5 |
    LDA.W #$000A                  ;$03CCC7 |
    STA.W $79AE,X                 ;$03CCCA |
    TYX                           ;$03CCCD |
    INC.W $7479,X                 ;$03CCCE |
    SEC                           ;$03CCD1 |
    RTL                           ;$03CCD2 |

CODE_03CCD3:
    CLC                           ;$03CCD3 |
    RTL                           ;$03CCD4 |
    JSL.L AS_ReadWord_L           ;$03CCD5 |
    STA.W $747D,Y                 ;$03CCD9 |
    RTL                           ;$03CCDC |
    JSL.L AS_ReadWord_L           ;$03CCDD |

CODE_FL_03CCE1:
    STA.W $747D,Y                 ;$03CCE1 |

CODE_FL_03CCE4:
    TYX                           ;$03CCE4 |
    STZ.W $7479,X                 ;$03CCE5 |
    STZ.W $7475,X                 ;$03CCE8 |
    RTL                           ;$03CCEB |

CODE_FL_03CCEC:
    LDX.W #$0004                  ;$03CCEC |
    LDA.W $36EA,Y                 ;$03CCEF |
    BEQ CODE_03CD00               ;$03CCF2 |
    DEX                           ;$03CCF4 |
    DEX                           ;$03CCF5 |
    LDA.W $7495,Y                 ;$03CCF6 |
    CMP.W #$0004                  ;$03CCF9 |
    BEQ CODE_03CD00               ;$03CCFC |
    DEX                           ;$03CCFE |
    DEX                           ;$03CCFF |

CODE_03CD00:
    RTL                           ;$03CD00 |

CODE_FL_03CD01:
    TYX                           ;$03CD01 |
    LDA.W $7509,X                 ;$03CD02 |
    BNE CODE_03CD17               ;$03CD05 |
    LDA.W $368E,X                 ;$03CD07 |
    AND.W ButtonMap_P2Shield,X    ;$03CD0A |
    BNE CODE_03CD1D               ;$03CD0D |
    LDA.W #$0008                  ;$03CD0F |
    STA.W $7509,X                 ;$03CD12 |
    BNE CODE_03CD1D               ;$03CD15 |

CODE_03CD17:
    DEC.W $7509,X                 ;$03CD17 |
    SEC                           ;$03CD1A |
    BEQ CODE_03CD1E               ;$03CD1B |

CODE_03CD1D:
    CLC                           ;$03CD1D |

CODE_03CD1E:
    RTL                           ;$03CD1E |

CODE_FL_03CD1F:
    LDA.W $750D,Y                 ;$03CD1F |
    CLC                           ;$03CD22 |
    BEQ CODE_03CD2F               ;$03CD23 |
    LDA.W #$002A                  ;$03CD25 |
    LDX.W #$0038                  ;$03CD28 |
    JSL.L CODE_FL_039C8E          ;$03CD2B |

CODE_03CD2F:
    RTL                           ;$03CD2F |

CODE_FL_03CD30:
    TYX                           ;$03CD30 |
    DEC.W $7509,X                 ;$03CD31 |
    BPL CODE_03CD4C               ;$03CD34 |
    LDA.W P1_Frame_Gameplay,X     ;$03CD36 |
    AND.W ButtonMap_P2Shield,X    ;$03CD39 |
    BEQ CODE_03CD41               ;$03CD3C |
    INC.W $750D,X                 ;$03CD3E |

CODE_03CD41:
    LDA.W Obj_VAR2,Y              ;$03CD41 |
    BEQ CODE_03CD4C               ;$03CD44 |
    LDA.W $750D,X                 ;$03CD46 |
    SEC                           ;$03CD49 |
    BNE CODE_03CD4D               ;$03CD4A |

CODE_03CD4C:
    CLC                           ;$03CD4C |

CODE_03CD4D:
    RTL                           ;$03CD4D |

CODE_FL_03CD4E:
    LDA.W $3094                   ;$03CD4E |
    AND.W #$0004                  ;$03CD51 |
    BNE CODE_03CD60               ;$03CD54 |
    LDA.W $7519,Y                 ;$03CD56 |
    LDX.W #$0080                  ;$03CD59 |
    JSL.L CODE_FL_009AEB          ;$03CD5C |

CODE_03CD60:
    RTL                           ;$03CD60 |

CODE_FL_03CD61:
    LDA.W $368E,Y                 ;$03CD61 |
    AND.W #$0C00                  ;$03CD64 |
    XBA                           ;$03CD67 |
    LSR A                         ;$03CD68 |
    TAX                           ;$03CD69 |
    RTL                           ;$03CD6A |

CODE_FL_03CD6B:
    LDA.W P1_Frame_Gameplay,Y     ;$03CD6B |
    AND.W ButtonMap_P2Shield,Y    ;$03CD6E |
    BNE CODE_FL_03CD75            ;$03CD71 |
    CLC                           ;$03CD73 |
    RTL                           ;$03CD74 |

CODE_FL_03CD75:
    CPY.W #$0004                  ;$03CD75 |
    LDA.W #$CD8B                  ;$03CD78 |
    LDY.W #$0003                  ;$03CD7B |
    LDX.W #$0008                  ;$03CD7E |
    BCS CODE_03CD87               ;$03CD81 |
    JML.L CODE_JL_03EC99          ;$03CD83 |

CODE_03CD87:
    JML.L CODE_JL_03EC99          ;$03CD87 |
    db $00,$40,$00,$08,$00,$04,$00,$00;$03CD8B |
    db $00,$40,$00,$08,$00,$00    ;$03CD93 |

CODE_FL_03CD99:
    LDA.W Obj_VAR2,Y              ;$03CD99 |
    BEQ CODE_03CDA4               ;$03CD9C |
    LDX.W Obj_VAR3,Y              ;$03CD9E |
    JMP.W (DATA8_03CDA5,X)        ;$03CDA1 |

CODE_03CDA4:
    RTL                           ;$03CDA4 |

DATA8_03CDA5:
    db $A9,$CD,$B8,$CD            ;$03CDA5 |
    LDA.W P1_Frame_Gameplay,Y     ;$03CDA9 |
    AND.W ButtonMap_P2Shield,Y    ;$03CDAC |
    BEQ CODE_03CDB7               ;$03CDAF |
    LDA.W #$0002                  ;$03CDB1 |
    STA.W Obj_VAR3,Y              ;$03CDB4 |

CODE_03CDB7:
    RTL                           ;$03CDB7 |
    LDA.W $368E,Y                 ;$03CDB8 |
    AND.W ButtonMap_P2Shield,Y    ;$03CDBB |
    BNE CODE_03CDC3               ;$03CDBE |
    STA.W Obj_VAR2,Y              ;$03CDC0 |

CODE_03CDC3:
    RTL                           ;$03CDC3 |

CODE_FL_03CDC4:
    LDY.B $39                     ;$03CDC4 |
    LDA.W P1_Frame_Gameplay,Y     ;$03CDC6 |
    AND.W ButtonMap_P2Shield,Y    ;$03CDC9 |
    CLC                           ;$03CDCC |
    BEQ CODE_03CDEE               ;$03CDCD |
    LDA.W $368E,Y                 ;$03CDCF |
    AND.W P2_CurrentXDirectionalInput,Y;$03CDD2 |
    BNE CODE_03CDDF               ;$03CDD5 |
    LDA.W $36FA,Y                 ;$03CDD7 |
    EOR.W #$8000                  ;$03CDDA |
    BRA CODE_03CDEA               ;$03CDDD |

CODE_03CDDF:
    XBA                           ;$03CDDF |
    TAX                           ;$03CDE0 |
    LDA.L DATA8_03B009,X          ;$03CDE1 |
    BEQ CODE_03CDED               ;$03CDE5 |
    AND.W #$FF00                  ;$03CDE7 |

CODE_03CDEA:
    STA.W $36FA,Y                 ;$03CDEA |

CODE_03CDED:
    SEC                           ;$03CDED |

CODE_03CDEE:
    RTL                           ;$03CDEE |

CODE_FL_03CDEF:
    LDY.B $39                     ;$03CDEF |
    LDA.W #$0200                  ;$03CDF1 |
    LDX.W $36FA,Y                 ;$03CDF4 |
    BPL CODE_03CDFC               ;$03CDF7 |
    LDA.W #$0100                  ;$03CDF9 |

CODE_03CDFC:
    AND.W $368E,Y                 ;$03CDFC |
    BEQ CODE_03CE05               ;$03CDFF |
    LDA.W Obj_VAR4,Y              ;$03CE01 |
    INC A                         ;$03CE04 |

CODE_03CE05:
    STA.W Obj_VAR4,Y              ;$03CE05 |
    CMP.W #$0010                  ;$03CE08 |
    RTL                           ;$03CE0B |

CODE_FL_03CE0C:
    LDA.W $34C9,Y                 ;$03CE0C |
    CLC                           ;$03CE0F |
    ADC.W Obj_VAR4,Y              ;$03CE10 |
    STA.W Obj_VAR4,Y              ;$03CE13 |
    CLC                           ;$03CE16 |
    BEQ CODE_03CE2C               ;$03CE17 |
    LDA.W Obj_VAR2,Y              ;$03CE19 |
    BEQ CODE_03CE2C               ;$03CE1C |
    LDA.W $36EA,Y                 ;$03CE1E |
    BEQ CODE_03CE2C               ;$03CE21 |
    LDA.W $368E,Y                 ;$03CE23 |
    AND.W ButtonMap_P2Shield,Y    ;$03CE26 |
    BEQ CODE_03CE2C               ;$03CE29 |
    SEC                           ;$03CE2B |

CODE_03CE2C:
    RTL                           ;$03CE2C |

CODE_FL_03CE2D:
    LDA.W $34C9,Y                 ;$03CE2D |
    CLC                           ;$03CE30 |
    BEQ CODE_03CE34               ;$03CE31 |
    SEC                           ;$03CE33 |

CODE_03CE34:
    RTL                           ;$03CE34 |

CODE_FL_03CE35:
    LDA.W Obj_VAR2,Y              ;$03CE35 |
    BNE CODE_FL_03CE3C            ;$03CE38 |
    CLC                           ;$03CE3A |
    RTL                           ;$03CE3B |

CODE_FL_03CE3C:
    LDY.B $39                     ;$03CE3C |
    LDA.W $32D2,Y                 ;$03CE3E |
    AND.W ButtonMap_P2Shield,Y    ;$03CE41 |
    CLC                           ;$03CE44 |
    BEQ CODE_03CE48               ;$03CE45 |
    SEC                           ;$03CE47 |

CODE_03CE48:
    RTL                           ;$03CE48 |
    LDA.W $7509,Y                 ;$03CE49 |
    STA.W $76D1                   ;$03CE4C |
    DEC A                         ;$03CE4F |
    DEC A                         ;$03CE50 |
    BPL CODE_03CE56               ;$03CE51 |
    LDA.W #$0008                  ;$03CE53 |

CODE_03CE56:
    STA.W $7509,Y                 ;$03CE56 |
    LDA.W $7435,Y                 ;$03CE59 |
    BEQ CODE_03CE66               ;$03CE5C |
    LDA.W $748D,Y                 ;$03CE5E |
    CMP.W #$0002                  ;$03CE61 |
    BEQ CODE_03CE7B               ;$03CE64 |

CODE_03CE66:
    LDA.W $36EA,Y                 ;$03CE66 |
    BEQ CODE_03CE73               ;$03CE69 |
    LDA.W #$0015                  ;$03CE6B |
    JSL.L CODE_FL_03987F          ;$03CE6E |
    RTL                           ;$03CE72 |

CODE_03CE73:
    LDA.W #$0016                  ;$03CE73 |
    JSL.L CODE_FL_03987F          ;$03CE76 |
    RTL                           ;$03CE7A |

CODE_03CE7B:
    LDA.W #$0015                  ;$03CE7B |
    JSL.L CODE_FL_03987F          ;$03CE7E |
    RTL                           ;$03CE82 |
    LDA.W $36FA,Y                 ;$03CE83 |
    STA.W ObjVar1_Temp            ;$03CE86 |
    LDX.W #$0063                  ;$03CE89 |
    JSL.L CODE_FL_009AEB          ;$03CE8C |
    RTL                           ;$03CE90 |

CODE_FL_03CE91:
    LDA.W $368E,Y                 ;$03CE91 |
    AND.W ButtonMap_P2Shield,Y    ;$03CE94 |
    BNE CODE_03CEB6               ;$03CE97 |
    LDA.W Obj_VAR5,Y              ;$03CE99 |
    BEQ CODE_03CEB9               ;$03CE9C |
    STA.W Obj_VAR3,Y              ;$03CE9E |
    LDA.W Obj_VAR2,Y              ;$03CEA1 |
    CLC                           ;$03CEA4 |
    ADC.W #$0004                  ;$03CEA5 |
    CMP.W #$0005                  ;$03CEA8 |
    BCC CODE_03CEB0               ;$03CEAB |
    LDA.W #$0004                  ;$03CEAD |

CODE_03CEB0:
    STA.W Obj_VAR2,Y              ;$03CEB0 |
    LDA.W #$0000                  ;$03CEB3 |

CODE_03CEB6:
    STA.W Obj_VAR5,Y              ;$03CEB6 |

CODE_03CEB9:
    RTL                           ;$03CEB9 |
    LDA.W Obj_VAR2,Y              ;$03CEBA |
    DEC A                         ;$03CEBD |
    STA.W Obj_VAR2,Y              ;$03CEBE |
    RTL                           ;$03CEC1 |

CODE_FL_03CEC2:
    TYX                           ;$03CEC2 |
    LDA.W $368E,X                 ;$03CEC3 |
    AND.W ButtonMap_P2Shield,X    ;$03CEC6 |
    BEQ CODE_03CEDD               ;$03CEC9 |
    INC.W $36BE,X                 ;$03CECB |
    BPL CODE_03CED3               ;$03CECE |
    DEC.W $36BE,X                 ;$03CED0 |

CODE_03CED3:
    LDA.W $36BE,X                 ;$03CED3 |
    CMP.W #$0008                  ;$03CED6 |
    BCS CODE_03CEE1               ;$03CED9 |
    BCC CODE_03CEE0               ;$03CEDB |

CODE_03CEDD:
    STA.W $36BE,X                 ;$03CEDD |

CODE_03CEE0:
    CLC                           ;$03CEE0 |

CODE_03CEE1:
    RTL                           ;$03CEE1 |
    LDA.W #$0002                  ;$03CEE2 |
    STA.W ObjVar4_Temp            ;$03CEE5 |
    LDX.W #$0072                  ;$03CEE8 |
    JSL.L CODE_FL_009AEB          ;$03CEEB |
    RTL                           ;$03CEEF |

CODE_FL_03CEF0:
    LDA.W #$0100                  ;$03CEF0 |
    LDX.W $36FA,Y                 ;$03CEF3 |
    BMI CODE_03CEFB               ;$03CEF6 |
    LDA.W #$0200                  ;$03CEF8 |

CODE_03CEFB:
    ORA.W #$0400                  ;$03CEFB |
    AND.W $368E,Y                 ;$03CEFE |
    CLC                           ;$03CF01 |
    BEQ CODE_03CF05               ;$03CF02 |
    SEC                           ;$03CF04 |

CODE_03CF05:
    RTL                           ;$03CF05 |

CODE_FL_03CF06:
    LDY.B $39                     ;$03CF06 |
    LDA.W Obj_VAR2,Y              ;$03CF08 |
    BEQ CODE_03CF15               ;$03CF0B |
    LDA.W $368E,Y                 ;$03CF0D |
    AND.W #$0C00                  ;$03CF10 |
    XBA                           ;$03CF13 |
    LSR A                         ;$03CF14 |

CODE_03CF15:
    TAX                           ;$03CF15 |
    LDA.L DATA8_03CF1E,X          ;$03CF16 |
    STA.W Obj_YSpeed,Y            ;$03CF1A |
    RTL                           ;$03CF1D |

DATA8_03CF1E:
    db $00,$00,$00,$01,$00,$FF    ;$03CF1E |
    LDA.W $36BE,Y                 ;$03CF24 |
    CMP.W #$0029                  ;$03CF27 |
    BCC CODE_03CF57               ;$03CF2A |
    TYX                           ;$03CF2C |
    LDA.W $754D,Y                 ;$03CF2D |
    BEQ CODE_03CF45               ;$03CF30 |
    DEC A                         ;$03CF32 |
    STA.W $754D,Y                 ;$03CF33 |
    CMP.W #$001D                  ;$03CF36 |
    BNE CODE_03CF44               ;$03CF39 |
    LDA.W #$0089                  ;$03CF3B |
    JSL.L PlaySFX                 ;$03CF3E |
    LDY.B $39                     ;$03CF42 |

CODE_03CF44:
    RTL                           ;$03CF44 |

CODE_03CF45:
    LDA.W $3094                   ;$03CF45 |
    AND.W #$0003                  ;$03CF48 |
    BEQ CODE_03CF44               ;$03CF4B |
    LDA.W #$008A                  ;$03CF4D |
    JSL.L PlaySFX                 ;$03CF50 |
    LDY.B $39                     ;$03CF54 |
    RTL                           ;$03CF56 |

CODE_03CF57:
    LDA.W #$001B                  ;$03CF57 |
    JSL.L CODE_FL_03987F          ;$03CF5A |
    LDA.W #$0088                  ;$03CF5E |
    JSL.L PlaySFX                 ;$03CF61 |
    LDY.B $39                     ;$03CF65 |
    RTL                           ;$03CF67 |

CODE_FL_03CF68:
    LDA.W $36BE,Y                 ;$03CF68 |
    INC A                         ;$03CF6B |
    BPL CODE_03CF6F               ;$03CF6C |
    DEC A                         ;$03CF6E |

CODE_03CF6F:
    STA.W $36BE,Y                 ;$03CF6F |
    CMP.W #$0029                  ;$03CF72 |
    BCC CODE_03CF82               ;$03CF75 |
    LDA.W $75A3,Y                 ;$03CF77 |
    BNE CODE_03CF82               ;$03CF7A |
    LDA.W #$88D0                  ;$03CF7C |
    STA.W $75A3,Y                 ;$03CF7F |

CODE_03CF82:
    LDA.W $368E,Y                 ;$03CF82 |
    AND.W ButtonMap_P2Shield,Y    ;$03CF85 |
    CLC                           ;$03CF88 |
    BNE CODE_03CF90               ;$03CF89 |
    JSL.L CODE_FL_0585E2          ;$03CF8B |
    SEC                           ;$03CF8F |

CODE_03CF90:
    RTL                           ;$03CF90 |

CODE_FL_03CF91:
    LDY.B $39                     ;$03CF91 |
    LDA.W Obj_VAR2,Y              ;$03CF93 |
    AND.W Obj_VAR4,Y              ;$03CF96 |
    CLC                           ;$03CF99 |
    BNE CODE_03CFB7               ;$03CF9A |
    LDA.W Obj_VAR2,Y              ;$03CF9C |
    ORA.W Obj_VAR4,Y              ;$03CF9F |
    BEQ CODE_03CFA9               ;$03CFA2 |
    LDA.W #$0000                  ;$03CFA4 |
    BEQ CODE_03CFB6               ;$03CFA7 |

CODE_03CFA9:
    LDA.W $368E,Y                 ;$03CFA9 |
    AND.W #$0C00                  ;$03CFAC |
    XBA                           ;$03CFAF |
    LSR A                         ;$03CFB0 |
    TAX                           ;$03CFB1 |
    LDA.L DATA8_03CFBB,X          ;$03CFB2 |

CODE_03CFB6:
    SEC                           ;$03CFB6 |

CODE_03CFB7:
    STA.W $7667,Y                 ;$03CFB7 |
    RTL                           ;$03CFBA |

DATA8_03CFBB:
    db $00,$00,$00,$01,$00,$FF    ;$03CFBB |
    LDX.W Obj_XPosition,Y         ;$03CFC1 |
    LDA.W Obj_YPosition,Y         ;$03CFC4 |
    TAY                           ;$03CFC7 |
    JSL.L CODE_FL_01C240          ;$03CFC8 |
    CPY.W #$0000                  ;$03CFCC |
    BEQ CODE_03CFED               ;$03CFCF |
    CMP.W #$0040                  ;$03CFD1 |
    BCS CODE_03CFED               ;$03CFD4 |
    PHA                           ;$03CFD6 |
    LDY.B $39                     ;$03CFD7 |
    LDA.W $7509,Y                 ;$03CFD9 |
    STA.W ObjVar1_Temp            ;$03CFDC |
    EOR.W #$8000                  ;$03CFDF |
    STA.W $7509,Y                 ;$03CFE2 |
    PLA                           ;$03CFE5 |
    LDX.W #$0065                  ;$03CFE6 |
    JSL.L CODE_FL_009AEB          ;$03CFE9 |

CODE_03CFED:
    LDY.B $39                     ;$03CFED |
    RTL                           ;$03CFEF |

CODE_FL_03CFF0:
    LDA.W Helper_Invincible,Y     ;$03CFF0 |
    BEQ CODE_03CFFD               ;$03CFF3 |
    LDA.W $35EF,Y                 ;$03CFF5 |
    CMP.W #$000A                  ;$03CFF8 |
    BEQ CODE_03D009               ;$03CFFB |

CODE_03CFFD:
    LDA.W #$0000                  ;$03CFFD |
    STA.W $35EF,Y                 ;$03D000 |
    LDA.W #$0018                  ;$03D003 |
    STA.W Helper_Invincible,Y     ;$03D006 |

CODE_03D009:
    RTL                           ;$03D009 |

CODE_FL_03D00A:
    LDX.B $39                     ;$03D00A |
    LDA.W P1_Frame_Gameplay,X     ;$03D00C |
    AND.W ButtonMap_P2Shield,X    ;$03D00F |
    BEQ CODE_03D017               ;$03D012 |
    INC.W $7509,X                 ;$03D014 |

CODE_03D017:
    RTL                           ;$03D017 |
    LDA.W $748D,Y                 ;$03D018 |
    BNE CODE_03D039               ;$03D01B |
    LDA.W $7435,Y                 ;$03D01D |
    BEQ CODE_03D02A               ;$03D020 |
    LDA.W Current_Lives,Y         ;$03D022 |
    CMP.W #$0030                  ;$03D025 |
    BEQ CODE_03D032               ;$03D028 |

CODE_03D02A:
    LDA.W Current_Lives,Y         ;$03D02A |
    CMP.W #$0046                  ;$03D02D |
    BNE CODE_03D039               ;$03D030 |

CODE_03D032:
    LDA.W #$001D                  ;$03D032 |
    JML.L CODE_FL_03987F          ;$03D035 |

CODE_03D039:
    RTL                           ;$03D039 |
    LDY.B $39                     ;$03D03A |
    LDA.W #$0020                  ;$03D03C |
    LDX.W $7657,Y                 ;$03D03F |
    BPL CODE_03D047               ;$03D042 |
    LDA.W #$FFE0                  ;$03D044 |

CODE_03D047:
    CLC                           ;$03D047 |
    ADC.W Obj_XPositionMirror,Y   ;$03D048 |
    TAX                           ;$03D04B |
    LDA.W Obj_YPositionMirror,Y   ;$03D04C |
    TAY                           ;$03D04F |
    JSL.L CODE_FL_01C362          ;$03D050 |
    CPY.W #$0000                  ;$03D054 |
    BEQ CODE_03D066               ;$03D057 |
    CMP.W #$000F                  ;$03D059 |
    BPL CODE_03D066               ;$03D05C |
    LDY.B $39                     ;$03D05E |
    LDA.W #$0100                  ;$03D060 |
    STA.W $7663,Y                 ;$03D063 |

CODE_03D066:
    RTL                           ;$03D066 |

CODE_FL_03D067:
    LDY.B $39                     ;$03D067 |
    LDA.W Obj_VAR2,Y              ;$03D069 |
    BEQ CODE_03D07B               ;$03D06C |
    LDA.W $368E,Y                 ;$03D06E |
    AND.W #$0C00                  ;$03D071 |
    XBA                           ;$03D074 |
    LSR A                         ;$03D075 |
    TAX                           ;$03D076 |
    LDA.L DATA8_03D07F,X          ;$03D077 |

CODE_03D07B:
    STA.W $7667,Y                 ;$03D07B |
    RTL                           ;$03D07E |

DATA8_03D07F:
    db $00,$00,$50,$00,$80,$FF    ;$03D07F |

CODE_FL_03D085:
    LDY.B $39                     ;$03D085 |
    LDA.W Obj_VAR2,Y              ;$03D087 |
    BNE CODE_03D096               ;$03D08A |
    LDA.W $368E,Y                 ;$03D08C |
    AND.W ButtonMap_P2Shield,Y    ;$03D08F |
    BNE CODE_03D09A               ;$03D092 |
    SEC                           ;$03D094 |
    RTL                           ;$03D095 |

CODE_03D096:
    DEC A                         ;$03D096 |
    STA.W Obj_VAR2,Y              ;$03D097 |

CODE_03D09A:
    CLC                           ;$03D09A |
    RTL                           ;$03D09B |

CODE_FL_03D09C:
    LDA.W $368E,Y                 ;$03D09C |
    AND.W #$0300                  ;$03D09F |
    XBA                           ;$03D0A2 |
    ASL A                         ;$03D0A3 |
    TAX                           ;$03D0A4 |
    BEQ CODE_03D0D4               ;$03D0A5 |
    LDA.L CODE_03D0E4,X           ;$03D0A7 |
    CMP.W $36FA,Y                 ;$03D0AB |
    BNE CODE_03D0C1               ;$03D0AE |
    LDA.W $7509,Y                 ;$03D0B0 |
    INC A                         ;$03D0B3 |
    CMP.W #$0050                  ;$03D0B4 |
    BMI CODE_03D0BC               ;$03D0B7 |
    LDA.W #$0050                  ;$03D0B9 |

CODE_03D0BC:
    STA.W $7509,Y                 ;$03D0BC |
    CLC                           ;$03D0BF |
    RTL                           ;$03D0C0 |

CODE_03D0C1:
    LDA.W $7509,Y                 ;$03D0C1 |
    DEC A                         ;$03D0C4 |
    DEC A                         ;$03D0C5 |
    CMP.W #$FF80                  ;$03D0C6 |
    CLC                           ;$03D0C9 |
    BPL CODE_03D0D0               ;$03D0CA |
    LDA.W #$FF80                  ;$03D0CC |
    SEC                           ;$03D0CF |

CODE_03D0D0:
    STA.W $7509,Y                 ;$03D0D0 |
    RTL                           ;$03D0D3 |

CODE_03D0D4:
    TYX                           ;$03D0D4 |
    LDA.W $7509,X                 ;$03D0D5 |
    BEQ CODE_03D0E4               ;$03D0D8 |
    BPL CODE_03D0E1               ;$03D0DA |
    INC.W $7509,X                 ;$03D0DC |
    BRA CODE_03D0E4               ;$03D0DF |

CODE_03D0E1:
    DEC.W $7509,X                 ;$03D0E1 |

CODE_03D0E4:
    CLC                           ;$03D0E4 |
    RTL                           ;$03D0E5 |
    db $00,$40,$00,$C0            ;$03D0E6 |

CODE_FL_03D0EA:
    LDA.W Obj_VAR2,Y              ;$03D0EA |
    BNE CODE_03D116               ;$03D0ED |
    LDA.W $7509,Y                 ;$03D0EF |
    BMI CODE_03D0FC               ;$03D0F2 |
    TYX                           ;$03D0F4 |
    DEC.W $7509,X                 ;$03D0F5 |
    BNE CODE_03D11A               ;$03D0F8 |
    SEC                           ;$03D0FA |
    RTL                           ;$03D0FB |

CODE_03D0FC:
    LDA.W $368E,Y                 ;$03D0FC |
    AND.W #$0300                  ;$03D0FF |
    XBA                           ;$03D102 |
    ASL A                         ;$03D103 |
    TAX                           ;$03D104 |
    LDA.L DATA8_03D11C,X          ;$03D105 |
    CMP.W $36FA,Y                 ;$03D109 |
    BEQ CODE_03D11A               ;$03D10C |
    LDA.W #$0010                  ;$03D10E |
    STA.W $7509,Y                 ;$03D111 |
    BNE CODE_03D11A               ;$03D114 |

CODE_03D116:
    DEC A                         ;$03D116 |
    STA.W Obj_VAR2,Y              ;$03D117 |

CODE_03D11A:
    CLC                           ;$03D11A |
    RTL                           ;$03D11B |

DATA8_03D11C:
    db $00,$00,$00,$C0,$00,$40    ;$03D11C |

CODE_FL_03D122:
    LDA.W $750D,Y                 ;$03D122 |
    DEC A                         ;$03D125 |
    BNE CODE_03D159               ;$03D126 |
    LDX.W Obj_XPosition,Y         ;$03D128 |
    LDA.W Obj_YPosition,Y         ;$03D12B |
    TAY                           ;$03D12E |
    JSL.L CODE_FL_01C240          ;$03D12F |
    CPY.W #$0000                  ;$03D133 |
    BEQ CODE_03D154               ;$03D136 |
    CMP.W #$0020                  ;$03D138 |
    BCS CODE_03D154               ;$03D13B |
    PHA                           ;$03D13D |
    LDY.B $39                     ;$03D13E |
    LDA.W $7509,Y                 ;$03D140 |
    STA.W ObjVar1_Temp            ;$03D143 |
    EOR.W #$8000                  ;$03D146 |
    STA.W $7509,Y                 ;$03D149 |
    PLA                           ;$03D14C |
    LDX.W #$0065                  ;$03D14D |
    JSL.L CODE_FL_009AEB          ;$03D150 |

CODE_03D154:
    LDY.B $39                     ;$03D154 |
    LDA.W #$0004                  ;$03D156 |

CODE_03D159:
    STA.W $750D,Y                 ;$03D159 |
    RTL                           ;$03D15C |

CODE_FL_03D15D:
    LDY.B $39                     ;$03D15D |
    LDA.W $7519,Y                 ;$03D15F |
    BMI CODE_03D193               ;$03D162 |
    DEC A                         ;$03D164 |
    BNE CODE_03D190               ;$03D165 |
    LDA.W $36FA,Y                 ;$03D167 |
    STA.W ObjVar1_Temp            ;$03D16A |
    STZ.W ObjVar3_Temp            ;$03D16D |
    LDA.W #$0C0C                  ;$03D170 |
    LDX.W #$0035                  ;$03D173 |
    JSL.L CODE_FL_009AEB          ;$03D176 |
    LDA.W $36FA,Y                 ;$03D17A |
    EOR.W #$8000                  ;$03D17D |
    STA.W ObjVar1_Temp            ;$03D180 |
    LDA.W #$F20C                  ;$03D183 |
    LDX.W #$0073                  ;$03D186 |
    JSL.L CODE_FL_009AEB          ;$03D189 |
    LDA.W #$0005                  ;$03D18D |

CODE_03D190:
    STA.W $7519,Y                 ;$03D190 |

CODE_03D193:
    RTL                           ;$03D193 |

CODE_FL_03D194:
    LDY.B $39                     ;$03D194 |
    LDA.W $7519,Y                 ;$03D196 |
    BMI CODE_03D1B7               ;$03D199 |
    DEC A                         ;$03D19B |
    BNE CODE_03D1B4               ;$03D19C |
    LDA.W $36FA,Y                 ;$03D19E |
    STA.W ObjVar1_Temp            ;$03D1A1 |
    STZ.W ObjVar3_Temp            ;$03D1A4 |
    LDA.W #$0C0C                  ;$03D1A7 |
    LDX.W #$0035                  ;$03D1AA |
    JSL.L CODE_FL_009AEB          ;$03D1AD |
    LDA.W #$0005                  ;$03D1B1 |

CODE_03D1B4:
    STA.W $7519,Y                 ;$03D1B4 |

CODE_03D1B7:
    RTL                           ;$03D1B7 |

CODE_FL_03D1B8:
    LDA.W $3094                   ;$03D1B8 |
    AND.W #$0003                  ;$03D1BB |
    BNE CODE_03D1E0               ;$03D1BE |
    LDA.W $3094                   ;$03D1C0 |
    AND.W #$0004                  ;$03D1C3 |
    PHP                           ;$03D1C6 |
    LDA.W $36FA,Y                 ;$03D1C7 |
    PLP                           ;$03D1CA |
    BEQ CODE_03D1D0               ;$03D1CB |
    EOR.W #$8000                  ;$03D1CD |

CODE_03D1D0:
    STA.W ObjVar1_Temp            ;$03D1D0 |
    STZ.W ObjVar3_Temp            ;$03D1D3 |
    LDA.W #$0C0C                  ;$03D1D6 |
    LDX.W #$0035                  ;$03D1D9 |
    JSL.L CODE_FL_009AEB          ;$03D1DC |

CODE_03D1E0:
    RTL                           ;$03D1E0 |

CODE_FL_03D1E1:
    LDA.W $36F6,Y                 ;$03D1E1 |
    ASL A                         ;$03D1E4 |
    TAX                           ;$03D1E5 |
    LDA.L DATA8_03D23B,X          ;$03D1E6 |
    PHP                           ;$03D1EA |
    BEQ CODE_03D21E               ;$03D1EB |
    LDA.L DATA8_03D25B,X          ;$03D1ED |
    CLC                           ;$03D1F1 |
    ADC.W Obj_XPositionFraction,Y ;$03D1F2 |
    STA.W Obj_XPositionFraction,Y ;$03D1F5 |
    LDA.L DATA8_03D24B,X          ;$03D1F8 |
    ADC.W Obj_XPosition,Y         ;$03D1FC |
    STA.W Obj_XPosition,Y         ;$03D1FF |
    LDA.W Obj_VAR4,Y              ;$03D202 |
    BEQ CODE_03D20A               ;$03D205 |
    DEC A                         ;$03D207 |
    BNE CODE_03D21E               ;$03D208 |

CODE_03D20A:
    LDA.L DATA8_03D26B,X          ;$03D20A |
    STA.W ObjVar1_Temp            ;$03D20E |
    LDA.W #$F20C                  ;$03D211 |
    LDX.W #$0030                  ;$03D214 |
    JSL.L CODE_FL_009AEB          ;$03D217 |
    LDA.W #$001E                  ;$03D21B |

CODE_03D21E:
    STA.W Obj_VAR4,Y              ;$03D21E |
    PLP                           ;$03D221 |
    BNE CODE_03D229               ;$03D222 |
    JSL.L CODE_FL_058151          ;$03D224 |
    RTL                           ;$03D228 |

CODE_03D229:
    BMI CODE_03D233               ;$03D229 |
    LDA.W #$0674                  ;$03D22B |
    JSL.L CODE_FL_0581A9          ;$03D22E |
    RTL                           ;$03D232 |

CODE_03D233:
    LDA.W #$066A                  ;$03D233 |
    JSL.L CODE_FL_0581A9          ;$03D236 |
    RTL                           ;$03D23A |

DATA8_03D23B:
    db $00,$00,$00,$00,$FF,$FF,$01,$00;$03D23B |
    db $00,$00,$FF,$FF,$01,$00,$00,$00;$03D243 |

DATA8_03D24B:
    db $00,$00,$00,$00,$FF,$FF,$FF,$FF;$03D24B |
    db $00,$00,$00,$00,$01,$00,$00,$00;$03D253 |

DATA8_03D25B:
    db $00,$00,$00,$00,$00,$80,$00,$00;$03D25B |
    db $00,$00,$00,$80,$00,$00,$00,$00;$03D263 |

DATA8_03D26B:
    db $00,$00,$00,$00,$00,$40,$00,$40;$03D26B |
    db $00,$00,$00,$C0,$00,$C0,$00,$00;$03D273 |

CODE_FL_03D27B:
    LDY.B $39                     ;$03D27B |
    LDA.W Obj_VAR2,Y              ;$03D27D |
    CLC                           ;$03D280 |
    BEQ CODE_03D28C               ;$03D281 |
    LDA.W P1_Frame_Gameplay,Y     ;$03D283 |
    AND.W ButtonMap_P2Shield,Y    ;$03D286 |
    BEQ CODE_03D28C               ;$03D289 |
    SEC                           ;$03D28B |

CODE_03D28C:
    RTL                           ;$03D28C |

CODE_FL_03D28D:
    LDA.W #$0600                  ;$03D28D |
    LDX.W $36C6,Y                 ;$03D290 |
    BEQ CODE_03D298               ;$03D293 |
    LDA.W #$0300                  ;$03D295 |

CODE_03D298:
    STA.W Obj_YSpeed,Y            ;$03D298 |
    RTL                           ;$03D29B |

CODE_FL_03D29C:
    TYX                           ;$03D29C |
    LDA.W $7509,Y                 ;$03D29D |
    BNE CODE_03D2AD               ;$03D2A0 |
    LDA.W $368E,Y                 ;$03D2A2 |
    AND.W ButtonMap_P2Shield,Y    ;$03D2A5 |
    BNE CODE_03D2B0               ;$03D2A8 |
    SEC                           ;$03D2AA |
    BEQ CODE_03D2B1               ;$03D2AB |

CODE_03D2AD:
    DEC.W $7509,X                 ;$03D2AD |

CODE_03D2B0:
    CLC                           ;$03D2B0 |

CODE_03D2B1:
    RTL                           ;$03D2B1 |

CODE_FL_03D2B2:
    JSL.L CODE_FL_03AC54          ;$03D2B2 |
    LDA.W P1_Frame_Gameplay,Y     ;$03D2B6 |
    AND.W ButtonMap_P2Shield,Y    ;$03D2B9 |
    CLC                           ;$03D2BC |
    BEQ CODE_03D2C0               ;$03D2BD |
    SEC                           ;$03D2BF |

CODE_03D2C0:
    RTL                           ;$03D2C0 |

CODE_FL_03D2C1:
    LDA.W $3094                   ;$03D2C1 |
    LSR A                         ;$03D2C4 |
    BCC CODE_03D2D1               ;$03D2C5 |
    LDA.W #$1010                  ;$03D2C7 |
    LDX.W #$007C                  ;$03D2CA |
    JSL.L CODE_FL_009AEB          ;$03D2CD |

CODE_03D2D1:
    RTL                           ;$03D2D1 |

CODE_FL_03D2D2:
    TXA                           ;$03D2D2 |
    STA.W Obj_VAR2,Y              ;$03D2D3 |
    LDA.W $7509,Y                 ;$03D2D6 |
    CLC                           ;$03D2D9 |
    BEQ CODE_03D2E7               ;$03D2DA |
    LDX.W Obj_VAR2,Y              ;$03D2DC |
    LDA.W #$0009                  ;$03D2DF |
    JSL.L CODE_FL_03CC3D          ;$03D2E2 |
    SEC                           ;$03D2E6 |

CODE_03D2E7:
    RTL                           ;$03D2E7 |

CODE_FL_03D2E8:
    LDA.W $368E,Y                 ;$03D2E8 |
    AND.W #$0300                  ;$03D2EB |
    XBA                           ;$03D2EE |
    LDX.W $36FA,Y                 ;$03D2EF |
    BPL CODE_03D2F8               ;$03D2F2 |
    CLC                           ;$03D2F4 |
    ADC.W #$0003                  ;$03D2F5 |

CODE_03D2F8:
    ASL A                         ;$03D2F8 |
    TAX                           ;$03D2F9 |
    LDA.L DATA8_03D316,X          ;$03D2FA |
    CLC                           ;$03D2FE |
    ADC.W $7663,Y                 ;$03D2FF |
    CMP.W #$0300                  ;$03D302 |
    BCC CODE_03D30A               ;$03D305 |
    LDA.W #$0300                  ;$03D307 |

CODE_03D30A:
    CMP.W #$0100                  ;$03D30A |
    BCS CODE_03D312               ;$03D30D |
    LDA.W #$0100                  ;$03D30F |

CODE_03D312:
    STA.W $7663,Y                 ;$03D312 |
    RTL                           ;$03D315 |

DATA8_03D316:
    db $00,$00,$40,$00,$C0,$FF,$00,$00;$03D316 |
    db $C0,$FF,$40,$00            ;$03D31E |

CODE_FL_03D322:
    TYX                           ;$03D322 |
    DEC.W $7509,X                 ;$03D323 |
    CLC                           ;$03D326 |
    BMI CODE_03D333               ;$03D327 |
    LDA.W P1_Frame_Gameplay,Y     ;$03D329 |
    AND.W ButtonMap_P2Shield,Y    ;$03D32C |
    CLC                           ;$03D32F |
    BEQ CODE_03D333               ;$03D330 |
    SEC                           ;$03D332 |

CODE_03D333:
    RTL                           ;$03D333 |
    LDA.W $7435,Y                 ;$03D334 |
    ASL A                         ;$03D337 |
    TAX                           ;$03D338 |
    LDA.W $7495,Y                 ;$03D339 |
    CMP.W #$0004                  ;$03D33C |
    BNE CODE_03D343               ;$03D33F |
    INX                           ;$03D341 |
    INX                           ;$03D342 |

CODE_03D343:
    LDA.L DATA8_03D352,X          ;$03D343 |
    STA.W $7663,Y                 ;$03D347 |
    LDA.L DATA8_03D35A,X          ;$03D34A |
    STA.W $765B,Y                 ;$03D34E |
    RTL                           ;$03D351 |

DATA8_03D352:
    db $00,$05,$00,$07,$40,$06,$C0,$08;$03D352 |

DATA8_03D35A:
    db $E4,$FF,$E0,$FF,$DD,$FF,$D8,$FF;$03D35A |
    LDX.W #$0000                  ;$03D362 |
    LDA.W $7495,Y                 ;$03D365 |
    CMP.W #$0004                  ;$03D368 |
    BNE CODE_03D36F               ;$03D36B |
    INX                           ;$03D36D |
    INX                           ;$03D36E |

CODE_03D36F:
    LDA.L DATA8_03D37D,X          ;$03D36F |
    STA.W $7663,Y                 ;$03D373 |
    LDA.W #$0000                  ;$03D376 |
    STA.W $765B,Y                 ;$03D379 |
    RTL                           ;$03D37C |

DATA8_03D37D:
    db $00,$01,$80,$01            ;$03D37D |

CODE_FL_03D381:
    TYX                           ;$03D381 |
    DEC.W Obj_VAR2,X              ;$03D382 |
    BNE CODE_03D397               ;$03D385 |
    LDA.W #$0A0A                  ;$03D387 |
    LDX.W #$0025                  ;$03D38A |
    JSL.L CODE_FL_009AEB          ;$03D38D |
    LDA.W #$0004                  ;$03D391 |
    STA.W Obj_VAR2,Y              ;$03D394 |

CODE_03D397:
    RTL                           ;$03D397 |

CODE_FL_03D398:
    LDX.W Obj_VAR2,Y              ;$03D398 |
    BEQ CODE_03D3C9               ;$03D39B |
    PHA                           ;$03D39D |
    TYX                           ;$03D39E |
    DEC.W Obj_VAR2,X              ;$03D39F |
    PLA                           ;$03D3A2 |
    CMP.W Obj_Pose,Y              ;$03D3A3 |
    BEQ CODE_03D3CA               ;$03D3A6 |
    DEC.W Obj_VAR3,X              ;$03D3A8 |
    BPL CODE_03D3C9               ;$03D3AB |
    LDA.W #$0003                  ;$03D3AD |
    STA.W Obj_VAR3,X              ;$03D3B0 |
    LDA.W #$F0F8                  ;$03D3B3 |
    STA.W ObjVar3_Temp            ;$03D3B6 |
    LDA.W Obj_VAR1,Y              ;$03D3B9 |
    STA.W ObjVar1_Temp            ;$03D3BC |
    LDA.W #$0C0C                  ;$03D3BF |
    LDX.W #$0035                  ;$03D3C2 |
    JSL.L CODE_FL_009AEB          ;$03D3C5 |

CODE_03D3C9:
    RTL                           ;$03D3C9 |

CODE_03D3CA:
    DEC.W Obj_VAR3,X              ;$03D3CA |
    BPL CODE_03D3C9               ;$03D3CD |
    LDA.W #$0007                  ;$03D3CF |
    STA.W Obj_VAR3,X              ;$03D3D2 |
    LDA.W #$8000                  ;$03D3D5 |
    STA.W ObjVar3_Temp            ;$03D3D8 |
    LDA.W #$FA00                  ;$03D3DB |
    STA.W ObjVar4_Temp            ;$03D3DE |
    LDA.W Obj_VAR1,Y              ;$03D3E1 |
    STA.W ObjVar1_Temp            ;$03D3E4 |
    LDA.W #$00EC                  ;$03D3E7 |
    LDX.W #$0042                  ;$03D3EA |
    JSL.L CODE_FL_009AEB          ;$03D3ED |
    RTL                           ;$03D3F1 |

CODE_FL_03D3F2:
    LDA.W $7435,Y                 ;$03D3F2 |
    ASL A                         ;$03D3F5 |
    STA.B WorkRAM_Start           ;$03D3F6 |
    TXA                           ;$03D3F8 |
    CLC                           ;$03D3F9 |
    ADC.B WorkRAM_Start           ;$03D3FA |
    TAX                           ;$03D3FC |
    LDA.L DATA8_03D436,X          ;$03D3FD |
    PHA                           ;$03D401 |
    LDA.L DATA8_03D42E,X          ;$03D402 |
    CLC                           ;$03D406 |
    ADC.W Obj_YPosition,Y         ;$03D407 |
    PHA                           ;$03D40A |
    LDA.L DATA8_03D426,X          ;$03D40B |
    LDX.W $36FA,Y                 ;$03D40F |
    BPL CODE_03D418               ;$03D412 |
    EOR.W #$FFFF                  ;$03D414 |
    INC A                         ;$03D417 |

CODE_03D418:
    CLC                           ;$03D418 |
    ADC.W Obj_XPosition,Y         ;$03D419 |
    TAX                           ;$03D41C |
    PLY                           ;$03D41D |
    PLA                           ;$03D41E |
    JSL.L CODE_FL_03D43E          ;$03D41F |
    LDY.B $39                     ;$03D423 |
    RTL                           ;$03D425 |

DATA8_03D426:
    db $0F,$00,$18,$00,$0F,$00,$18,$00;$03D426 |

DATA8_03D42E:
    db $00,$00,$10,$00,$00,$00,$14,$00;$03D42E |

DATA8_03D436:
    db $04,$00,$08,$00,$04,$00,$08,$00;$03D436 |

CODE_FL_03D43E:
    PHX                           ;$03D43E |
    PHY                           ;$03D43F |
    PHA                           ;$03D440 |
    JSR.W CODE_FN_03D44D          ;$03D441 |
    PLA                           ;$03D444 |
    PLY                           ;$03D445 |
    PLX                           ;$03D446 |
    BCS CODE_03D44C               ;$03D447 |
    JSR.W CODE_FN_03D461          ;$03D449 |

CODE_03D44C:
    RTL                           ;$03D44C |

CODE_FN_03D44D:
    PHA                           ;$03D44D |
    JSL.L CODE_FL_01C362          ;$03D44E |
    PLX                           ;$03D452 |
    STX.B WorkRAM_Start           ;$03D453 |
    CPY.W #$0000                  ;$03D455 |
    BEQ CODE_03D45F               ;$03D458 |
    CMP.B WorkRAM_Start           ;$03D45A |
    SEC                           ;$03D45C |
    BMI CODE_03D460               ;$03D45D |

CODE_03D45F:
    CLC                           ;$03D45F |

CODE_03D460:
    RTS                           ;$03D460 |

CODE_FN_03D461:
    PHA                           ;$03D461 |
    JSL.L CODE_FL_01C62C          ;$03D462 |
    PLX                           ;$03D466 |
    STX.B WorkRAM_Start           ;$03D467 |
    CPY.W #$0000                  ;$03D469 |
    BEQ CODE_03D475               ;$03D46C |
    CMP.B WorkRAM_Start           ;$03D46E |
    SEC                           ;$03D470 |
    BEQ CODE_03D475               ;$03D471 |
    BPL CODE_03D476               ;$03D473 |

CODE_03D475:
    CLC                           ;$03D475 |

CODE_03D476:
    RTS                           ;$03D476 |

CODE_FL_03D477:
    LDA.W $34C9,Y                 ;$03D477 |
    BEQ CODE_03D49C               ;$03D47A |
    LDA.W $7509,Y                 ;$03D47C |
    BNE CODE_03D49C               ;$03D47F |
    LDA.W Obj_VAR4,Y              ;$03D481 |
    BEQ CODE_03D49C               ;$03D484 |
    LDA.W #$0002                  ;$03D486 |
    LDX.W #$001F                  ;$03D489 |
    JSL.L CODE_FL_009AEB          ;$03D48C |
    LDA.W #$0002                  ;$03D490 |
    LDX.W #$3700                  ;$03D493 |
    LDY.W #$0008                  ;$03D496 |
    JMP.W CODE_JP_03D4B4          ;$03D499 |

CODE_03D49C:
    RTL                           ;$03D49C |
    JSL.L AS_ReadWord_L           ;$03D49D |
    STA.B $2C                     ;$03D4A1 |
    JSL.L AS_ReadByte_L           ;$03D4A3 |
    ORA.W #$3700                  ;$03D4A7 |
    STA.B $2A                     ;$03D4AA |
    JSL.L AS_ReadByte_L           ;$03D4AC |
    LDX.B $2A                     ;$03D4B0 |
    LDY.B $2C                     ;$03D4B2 |

CODE_JP_03D4B4:
    STA.W ObjVar3_Temp            ;$03D4B4 |
    STX.W ObjVar1_Temp            ;$03D4B7 |
    TYA                           ;$03D4BA |
    LDX.W #$0045                  ;$03D4BB |
    JSL.L CODE_FL_009AEB          ;$03D4BE |
    RTL                           ;$03D4C2 |
    LDA.W $368E,Y                 ;$03D4C3 |
    AND.W P2_CurrentXDirectionalInput,Y;$03D4C6 |
    BNE CODE_03D4CF               ;$03D4C9 |
    JSL.L CODE_FL_03ACE9          ;$03D4CB |

CODE_03D4CF:
    RTL                           ;$03D4CF |

CODE_FL_03D4D0:
    LDA.W $36FA,Y                 ;$03D4D0 |
    PHA                           ;$03D4D3 |
    LDA.W Obj_VAR2,Y              ;$03D4D4 |
    BEQ CODE_03D4E8               ;$03D4D7 |
    CPX.W #$0000                  ;$03D4D9 |
    BEQ CODE_03D4F6               ;$03D4DC |
    LDA.W $74C9,Y                 ;$03D4DE |
    BNE CODE_03D4F6               ;$03D4E1 |
    LDX.W #$0000                  ;$03D4E3 |
    BEQ CODE_03D4F6               ;$03D4E6 |

CODE_03D4E8:
    LDX.W #$0014                  ;$03D4E8 |
    LDA.W $368E,Y                 ;$03D4EB |
    AND.W P2_CurrentXDirectionalInput,Y;$03D4EE |
    BEQ CODE_03D4F6               ;$03D4F1 |
    LDX.W #$0016                  ;$03D4F3 |

CODE_03D4F6:
    LDY.W #$0004                  ;$03D4F6 |
    JSL.L CODE_FL_03ADD1          ;$03D4F9 |
    PLA                           ;$03D4FD |
    STA.W $36FA,Y                 ;$03D4FE |
    RTL                           ;$03D501 |

CODE_FL_03D502:
    TYX                           ;$03D502 |
    LDA.W Obj_VAR4,X              ;$03D503 |
    BMI CODE_03D522               ;$03D506 |
    PHP                           ;$03D508 |
    LDA.W $7509,X                 ;$03D509 |
    BNE CODE_03D519               ;$03D50C |
    LDA.W $368E,X                 ;$03D50E |
    AND.W ButtonMap_P2Shield,X    ;$03D511 |
    BNE CODE_03D519               ;$03D514 |
    INC.W $7509,X                 ;$03D516 |

CODE_03D519:
    PLP                           ;$03D519 |
    BEQ CODE_03D522               ;$03D51A |
    LDA.W $7509,X                 ;$03D51C |
    SEC                           ;$03D51F |
    BNE CODE_03D523               ;$03D520 |

CODE_03D522:
    CLC                           ;$03D522 |

CODE_03D523:
    RTL                           ;$03D523 |

CODE_FL_03D524:
    LDA.W $368E,Y                 ;$03D524 |
    BIT.W #$0400                  ;$03D527 |
    BNE CODE_03D532               ;$03D52A |
    AND.W ButtonMap_P2Shield,Y    ;$03D52C |
    SEC                           ;$03D52F |
    BEQ CODE_03D533               ;$03D530 |

CODE_03D532:
    CLC                           ;$03D532 |

CODE_03D533:
    RTL                           ;$03D533 |

CODE_FL_03D534:
    LDA.W $368E,Y                 ;$03D534 |
    AND.W #$0300                  ;$03D537 |
    CLC                           ;$03D53A |
    BEQ CODE_03D53E               ;$03D53B |
    SEC                           ;$03D53D |

CODE_03D53E:
    RTL                           ;$03D53E |

CODE_FL_03D53F:
    LDA.W $368E,Y                 ;$03D53F |
    AND.W #$0400                  ;$03D542 |
    CLC                           ;$03D545 |
    BEQ CODE_03D549               ;$03D546 |
    SEC                           ;$03D548 |

CODE_03D549:
    RTL                           ;$03D549 |
    LDA.W #$0000                  ;$03D54A |
    LDX.W $36FA,Y                 ;$03D54D |
    BPL CODE_03D555               ;$03D550 |
    LDA.W #$0004                  ;$03D552 |

CODE_03D555:
    PHA                           ;$03D555 |
    INC A                         ;$03D556 |
    INC A                         ;$03D557 |
    LDX.W #$0044                  ;$03D558 |
    JSL.L CODE_FL_009AEB          ;$03D55B |
    PLA                           ;$03D55F |
    LDX.W #$0044                  ;$03D560 |
    JSL.L CODE_FL_009AEB          ;$03D563 |
    RTL                           ;$03D567 |

CODE_FL_03D568:
    LDY.B $39                     ;$03D568 |
    LDA.W Shooting_State          ;$03D56A |
    BNE CODE_03D58F               ;$03D56D |
    LDA.W Wheelie_Rider           ;$03D56F |
    BNE CODE_03D58F               ;$03D572 |
    LDA.W AbilityTable,Y          ;$03D574 |
    ASL A                         ;$03D577 |
    TAX                           ;$03D578 |
    LDA.W $7435,Y                 ;$03D579 |
    BNE CODE_03D58C               ;$03D57C |
    LDA.W $748D,Y                 ;$03D57E |
    CMP.W #$0006                  ;$03D581 |
    BNE CODE_03D58C               ;$03D584 |
    JSL.L CODE_FL_03D77C          ;$03D586 |
    BRA CODE_03D58F               ;$03D58A |


CODE_03D58C:
    JSR.W (DATA8_03D5A0,X)        ;$03D58C |

CODE_03D58F:
    JSL.L CODE_FL_03D7B4          ;$03D58F |
    JSL.L CODE_FL_03D80F          ;$03D593 |
    JSL.L CODE_FL_03D851          ;$03D597 |
    JSL.L CODE_FL_03D893          ;$03D59B |
    RTL                           ;$03D59F |


DATA8_03D5A0:
    db $D2,$D5,$D2,$D5,$D2,$D5,$D2,$D5;$03D5A0 |
    db $D2,$D5,$D2,$D5,$D2,$D5,$D2,$D5;$03D5A8 |
    db $D2,$D5,$DD,$D5,$D2,$D5,$D2,$D5;$03D5B0 |
    db $EC,$D5,$D2,$D5,$D3,$D5,$D3,$D5;$03D5B8 |
    db $D3,$D5,$D2,$D5,$D2,$D5,$D2,$D5;$03D5C0 |
    db $E7,$D5,$E7,$D5,$E7,$D5,$E7,$D5;$03D5C8 |
    db $E7,$D5                    ;$03D5D0 |
    RTS                           ;$03D5D2 |
    LDA.W $7435,Y                 ;$03D5D3 |
    BNE CODE_03D5DC               ;$03D5D6 |
    JSL.L CODE_FL_03D77C          ;$03D5D8 |

CODE_03D5DC:
    RTS                           ;$03D5DC |
    LDA.W $7435,Y                 ;$03D5DD |
    BNE CODE_03D5E2               ;$03D5E0 |

CODE_03D5E2:
    JSL.L CODE_FL_03D77C          ;$03D5E2 |
    RTS                           ;$03D5E6 |
    JSL.L CODE_FL_03D77C          ;$03D5E7 |
    RTS                           ;$03D5EB |
    LDA.W $7435,Y                 ;$03D5EC |
    BNE CODE_03D60B               ;$03D5EF |
    JSL.L CODE_FL_03CA00          ;$03D5F1 |
    TXA                           ;$03D5F5 |
    CMP.W $7519,Y                 ;$03D5F6 |
    BEQ CODE_03D604               ;$03D5F9 |
    STA.W $7519,Y                 ;$03D5FB |
    LDA.W #$0001                  ;$03D5FE |
    STA.W $7593,Y                 ;$03D601 |

CODE_03D604:
    LDA.L DATA8_C48764,X          ;$03D604 |
    STA.W $7597,Y                 ;$03D608 |

CODE_03D60B:
    JSL.L CODE_FL_03D77C          ;$03D60B |
    RTS                           ;$03D60F |

CODE_FL_03D610:
    LDY.B $39                     ;$03D610 |
    BEQ CODE_03D619               ;$03D612 |
    CPY.W #$0006                  ;$03D614 |
    BCC CODE_FL_03D61D            ;$03D617 |

CODE_03D619:
    LDA.W Obj_VAR2,Y              ;$03D619 |
    TAY                           ;$03D61C |

CODE_FL_03D61D:
    LDA.W AbilityTable,Y          ;$03D61D |
    ASL A                         ;$03D620 |
    TAX                           ;$03D621 |
    LDA.W $7435,Y                 ;$03D622 |
    BEQ CODE_03D634               ;$03D625 |
    LDA.L UNREACH_C4644A,X        ;$03D627 |
    STA.W $7597,Y                 ;$03D62B |
    LDA.L UNREACH_C46422,X        ;$03D62E |
    BRA CODE_03D63F               ;$03D632 |

CODE_03D634:
    LDA.L DATA8_C463F0,X          ;$03D634 |
    STA.W $7597,Y                 ;$03D638 |
    LDA.L DATA8_C463BE,X          ;$03D63B |

CODE_03D63F:
    STA.W $758F,Y                 ;$03D63F |
    TAX                           ;$03D642 |
    LDA.W #$0001                  ;$03D643 |
    STA.W $7593,Y                 ;$03D646 |
    STA.W $759F,Y                 ;$03D649 |
    LDA.W #$0000                  ;$03D64C |
    STA.W $759B,Y                 ;$03D64F |
    STA.W $75A3,Y                 ;$03D652 |
    LDA.W Helper_Invincible,Y     ;$03D655 |
    BNE CODE_03D679               ;$03D658 |
    LDA.W #$0000                  ;$03D65A |
    STA.W $75A7,Y                 ;$03D65D |
    STA.W $75AF,Y                 ;$03D660 |
    STA.W Helper_Inv_Flash,Y      ;$03D663 |
    STA.W $75BB,Y                 ;$03D666 |
    STA.W $75BF,Y                 ;$03D669 |
    STA.W $75C7,Y                 ;$03D66C |
    INC A                         ;$03D66F |
    STA.W $75AB,Y                 ;$03D670 |
    STA.W $75B7,Y                 ;$03D673 |
    STA.W $75C3,Y                 ;$03D676 |

CODE_03D679:
    JMP.W CODE_FL_03D8EC          ;$03D679 |
    JSL.L AS_ReadWord_L           ;$03D67C |
    PHA                           ;$03D680 |
    JSL.L AS_ReadWord_L           ;$03D681 |
    TAX                           ;$03D685 |
    PLA                           ;$03D686 |

CODE_FL_03D687:
    STA.W $758F,Y                 ;$03D687 |
    TXA                           ;$03D68A |
    STA.W $7597,Y                 ;$03D68B |
    LDA.W #$0001                  ;$03D68E |
    STA.W $7593,Y                 ;$03D691 |
    RTL                           ;$03D694 |
    JSL.L AS_ReadWord_L           ;$03D695 |
    PHA                           ;$03D699 |
    JSL.L AS_ReadWord_L           ;$03D69A |
    TAX                           ;$03D69E |
    PLA                           ;$03D69F |

CODE_FL_03D6A0:
    STA.W $759B,Y                 ;$03D6A0 |
    TXA                           ;$03D6A3 |
    STA.W $75A3,Y                 ;$03D6A4 |
    LDA.W #$0001                  ;$03D6A7 |
    STA.W $759F,Y                 ;$03D6AA |
    RTL                           ;$03D6AD |
    JSL.L AS_ReadWord_L           ;$03D6AE |
    PHA                           ;$03D6B2 |
    JSL.L AS_ReadWord_L           ;$03D6B3 |
    TAX                           ;$03D6B7 |
    PLA                           ;$03D6B8 |

CODE_FL_03D6B9:
    STA.W $75A7,Y                 ;$03D6B9 |
    TXA                           ;$03D6BC |
    STA.W $75AF,Y                 ;$03D6BD |
    LDA.W #$0001                  ;$03D6C0 |
    STA.W $75AB,Y                 ;$03D6C3 |
    RTL                           ;$03D6C6 |

    JSL.L AS_ReadWord_L           ;$03D6C7 |
    PHA                           ;$03D6CB |
    JSL.L AS_ReadWord_L           ;$03D6CC |
    TAX                           ;$03D6D0 |
    PLA                           ;$03D6D1 |

CODE_FL_03D6D2:
    STA.W Helper_Inv_Flash,Y      ;$03D6D2 |
    TXA                           ;$03D6D5 |
    STA.W $75BB,Y                 ;$03D6D6 |
    LDA.W #$0001                  ;$03D6D9 |
    STA.W $75B7,Y                 ;$03D6DC |
    RTL                           ;$03D6DF |
    JSL.L AS_ReadWord_L           ;$03D6E0 |
    PHA                           ;$03D6E4 |
    JSL.L AS_ReadWord_L           ;$03D6E5 |
    TAX                           ;$03D6E9 |
    PLA                           ;$03D6EA |

CODE_FL_03D6EB:
    STA.W $75BF,Y                 ;$03D6EB |
    TXA                           ;$03D6EE |
    STA.W $75C7,Y                 ;$03D6EF |
    LDA.W #$0001                  ;$03D6F2 |
    STA.W $75C3,Y                 ;$03D6F5 |
    RTL                           ;$03D6F8 |

CODE_FL_03D6F9:
    LDA.W #$0000                  ;$03D6F9 |
    STA.W $759B,Y                 ;$03D6FC |
    STA.W $75A3,Y                 ;$03D6FF |
    RTL                           ;$03D702 |

CODE_FL_03D703:
    LDA.W #$0000                  ;$03D703 |
    STA.W $75A7,Y                 ;$03D706 |
    STA.W $75AF,Y                 ;$03D709 |
    RTL                           ;$03D70C |

CODE_FL_03D70D:
    LDA.W #$0000                  ;$03D70D |
    STA.W Helper_Inv_Flash,Y      ;$03D710 |
    STA.W $75BB,Y                 ;$03D713 |
    RTL                           ;$03D716 |

CODE_JP_03D717:
    LDA.W #$0000                  ;$03D717 |
    STA.W $75BF,Y                 ;$03D71A |
    STA.W $75C7,Y                 ;$03D71D |
    RTL                           ;$03D720 |

CODE_FL_03D721:
    LDA.W $36C6,Y                 ;$03D721 |
    BEQ CODE_03D731               ;$03D724 |
    LDA.W $748D,Y                 ;$03D726 |
    CMP.W #$0004                  ;$03D729 |
    BEQ CODE_03D731               ;$03D72C |
    JMP.W CODE_FL_03D734          ;$03D72E |

CODE_03D731:
    JMP.W CODE_FL_03D74E          ;$03D731 |

CODE_FL_03D734:
    LDA.W AbilityTable,Y          ;$03D734 |
    ASL A                         ;$03D737 |
    TAX                           ;$03D738 |
    LDA.L DATA8_C464A4,X          ;$03D739 |
    STA.W $7597,Y                 ;$03D73D |
    LDA.L DATA8_C46472,X          ;$03D740 |
    STA.W $758F,Y                 ;$03D744 |
    LDA.W #$0001                  ;$03D747 |
    STA.W $7593,Y                 ;$03D74A |
    RTL                           ;$03D74D |

CODE_FL_03D74E:
    LDY.B $39                     ;$03D74E |

CODE_FL_03D750:
    LDA.W AbilityTable,Y          ;$03D750 |
    ASL A                         ;$03D753 |
    TAX                           ;$03D754 |
    LDA.W $7435,Y                 ;$03D755 |
    BEQ CODE_03D767               ;$03D758 |
    LDA.L UNREACH_C4644A,X        ;$03D75A |
    STA.W $7597,Y                 ;$03D75E |
    LDA.L UNREACH_C46422,X        ;$03D761 |
    BRA CODE_03D772               ;$03D765 |

CODE_03D767:
    LDA.L DATA8_C463F0,X          ;$03D767 |
    STA.W $7597,Y                 ;$03D76B |
    LDA.L DATA8_C463BE,X          ;$03D76E |

CODE_03D772:
    STA.W $758F,Y                 ;$03D772 |
    LDA.W #$0001                  ;$03D775 |
    STA.W $7593,Y                 ;$03D778 |
    RTL                           ;$03D77B |

CODE_FL_03D77C:
    LDA.W $7597,Y                 ;$03D77C |
    BEQ CODE_03D78F               ;$03D77F |
    TYX                           ;$03D781 |
    LDA.W $7593,X                 ;$03D782 |
    SEP #$20                      ;$03D785 |
    DEC A                         ;$03D787 |
    REP #$20                      ;$03D788 |
    BEQ CODE_03D790               ;$03D78A |
    STA.W $7593,X                 ;$03D78C |

CODE_03D78F:
    RTL                           ;$03D78F |


CODE_03D790:
    XBA                           ;$03D790 |
    LDY.W #$00C4                  ;$03D791 |
    STY.B $16                     ;$03D794 |
    LDY.W $7597,X                 ;$03D796 |
    STY.B SNES_WaitForCommand_waitForMessage;$03D799 |

CODE_03D79B:
    TAY                           ;$03D79B |
    LDA.B [SNES_WaitForCommand_waitForMessage],Y;$03D79C |
    BEQ CODE_03D79B               ;$03D79E |
    STA.B WorkRAM_Start           ;$03D7A0 |
    INY                           ;$03D7A2 |
    INY                           ;$03D7A3 |
    LDA.B [SNES_WaitForCommand_waitForMessage],Y;$03D7A4 |
    STA.W $758F,X                 ;$03D7A6 |
    INY                           ;$03D7A9 |
    INY                           ;$03D7AA |
    TYA                           ;$03D7AB |
    XBA                           ;$03D7AC |
    ORA.B WorkRAM_Start           ;$03D7AD |
    STA.W $7593,X                 ;$03D7AF |
    TXY                           ;$03D7B2 |
    RTL                           ;$03D7B3 |

CODE_FL_03D7B4:
    LDA.W AbilityTable,Y          ;$03D7B4 |
    CMP.W #$000F                  ;$03D7B7 |
    BNE CODE_03D7CD               ;$03D7BA |
    LDA.W $7491,Y                 ;$03D7BC |
    CMP.W #$0028                  ;$03D7BF |
    BNE CODE_03D7CD               ;$03D7C2 |
    LDA.W $74D1,Y                 ;$03D7C4 |
    CMP.W #$0008                  ;$03D7C7 |
    BNE CODE_03D7CD               ;$03D7CA |
    RTL                           ;$03D7CC |


CODE_03D7CD:
    LDA.W $75A3,Y                 ;$03D7CD |
    BEQ CODE_03D7E0               ;$03D7D0 |
    TYX                           ;$03D7D2 |
    LDA.W $759F,X                 ;$03D7D3 |
    SEP #$20                      ;$03D7D6 |
    DEC A                         ;$03D7D8 |
    REP #$20                      ;$03D7D9 |
    BEQ CODE_03D7E1               ;$03D7DB |
    STA.W $759F,X                 ;$03D7DD |

CODE_03D7E0:
    RTL                           ;$03D7E0 |

CODE_03D7E1:
    XBA                           ;$03D7E1 |
    LDY.W #$00C4                  ;$03D7E2 |
    STY.B $16                     ;$03D7E5 |
    LDY.W $75A3,X                 ;$03D7E7 |
    STY.B SNES_WaitForCommand_waitForMessage;$03D7EA |

CODE_03D7EC:
    TAY                           ;$03D7EC |
    LDA.B [SNES_WaitForCommand_waitForMessage],Y;$03D7ED |
    BEQ CODE_03D7EC               ;$03D7EF |
    CMP.W #$FFFF                  ;$03D7F1 |
    BEQ CODE_03D80A               ;$03D7F4 |
    STA.B WorkRAM_Start           ;$03D7F6 |
    INY                           ;$03D7F8 |
    INY                           ;$03D7F9 |
    LDA.B [SNES_WaitForCommand_waitForMessage],Y;$03D7FA |
    STA.W $759B,X                 ;$03D7FC |
    INY                           ;$03D7FF |
    INY                           ;$03D800 |
    TYA                           ;$03D801 |
    XBA                           ;$03D802 |
    ORA.B WorkRAM_Start           ;$03D803 |
    STA.W $759F,X                 ;$03D805 |
    TXY                           ;$03D808 |
    RTL                           ;$03D809 |

CODE_03D80A:
    LDY.B $39                     ;$03D80A |
    JMP.W CODE_FL_03D6F9          ;$03D80C |

CODE_FL_03D80F:
    LDA.W $75AF,Y                 ;$03D80F |
    BEQ CODE_03D822               ;$03D812 |
    TYX                           ;$03D814 |
    LDA.W $75AB,X                 ;$03D815 |
    SEP #$20                      ;$03D818 |
    DEC A                         ;$03D81A |
    REP #$20                      ;$03D81B |
    BEQ CODE_03D823               ;$03D81D |
    STA.W $75AB,X                 ;$03D81F |

CODE_03D822:
    RTL                           ;$03D822 |


CODE_03D823:
    XBA                           ;$03D823 |
    LDY.W #$00C4                  ;$03D824 |
    STY.B $16                     ;$03D827 |
    LDY.W $75AF,X                 ;$03D829 |
    STY.B SNES_WaitForCommand_waitForMessage;$03D82C |

CODE_03D82E:
    TAY                           ;$03D82E |
    LDA.B [SNES_WaitForCommand_waitForMessage],Y;$03D82F |
    BEQ CODE_03D82E               ;$03D831 |
    CMP.W #$FFFF                  ;$03D833 |
    BEQ CODE_03D84C               ;$03D836 |
    STA.B WorkRAM_Start           ;$03D838 |
    INY                           ;$03D83A |
    INY                           ;$03D83B |
    LDA.B [SNES_WaitForCommand_waitForMessage],Y;$03D83C |
    STA.W $75A7,X                 ;$03D83E |
    INY                           ;$03D841 |
    INY                           ;$03D842 |
    TYA                           ;$03D843 |
    XBA                           ;$03D844 |
    ORA.B WorkRAM_Start           ;$03D845 |
    STA.W $75AB,X                 ;$03D847 |
    TXY                           ;$03D84A |
    RTL                           ;$03D84B |

CODE_03D84C:
    LDY.B $39                     ;$03D84C |
    JMP.W CODE_FL_03D703          ;$03D84E |

CODE_FL_03D851:
    LDA.W $75BB,Y                 ;$03D851 |
    BEQ CODE_03D864               ;$03D854 |
    TYX                           ;$03D856 |
    LDA.W $75B7,X                 ;$03D857 |
    SEP #$20                      ;$03D85A |
    DEC A                         ;$03D85C |
    REP #$20                      ;$03D85D |
    BEQ CODE_03D865               ;$03D85F |
    STA.W $75B7,X                 ;$03D861 |

CODE_03D864:
    RTL                           ;$03D864 |


CODE_03D865:
    XBA                           ;$03D865 |
    LDY.W #$00C4                  ;$03D866 |
    STY.B $16                     ;$03D869 |
    LDY.W $75BB,X                 ;$03D86B |
    STY.B SNES_WaitForCommand_waitForMessage;$03D86E |

CODE_03D870:
    TAY                           ;$03D870 |
    LDA.B [SNES_WaitForCommand_waitForMessage],Y;$03D871 |
    BEQ CODE_03D870               ;$03D873 |
    CMP.W #$FFFF                  ;$03D875 |
    BEQ CODE_03D88E               ;$03D878 |
    STA.B WorkRAM_Start           ;$03D87A |
    INY                           ;$03D87C |
    INY                           ;$03D87D |
    LDA.B [SNES_WaitForCommand_waitForMessage],Y;$03D87E |
    STA.W Helper_Inv_Flash,X      ;$03D880 |
    INY                           ;$03D883 |
    INY                           ;$03D884 |
    TYA                           ;$03D885 |
    XBA                           ;$03D886 |
    ORA.B WorkRAM_Start           ;$03D887 |
    STA.W $75B7,X                 ;$03D889 |
    TXY                           ;$03D88C |
    RTL                           ;$03D88D |

CODE_03D88E:
    LDY.B $39                     ;$03D88E |
    JMP.W CODE_FL_03D70D          ;$03D890 |

CODE_FL_03D893:
    LDA.W $75C7,Y                 ;$03D893 |
    BEQ CODE_03D8A6               ;$03D896 |
    TYX                           ;$03D898 |
    LDA.W $75C3,X                 ;$03D899 |
    SEP #$20                      ;$03D89C |
    DEC A                         ;$03D89E |
    REP #$20                      ;$03D89F |
    BEQ CODE_03D8A7               ;$03D8A1 |
    STA.W $75C3,X                 ;$03D8A3 |

CODE_03D8A6:
    RTL                           ;$03D8A6 |


CODE_03D8A7:
    XBA                           ;$03D8A7 |
    LDY.W #$00C4                  ;$03D8A8 |
    STY.B $16                     ;$03D8AB |
    LDY.W $75C7,X                 ;$03D8AD |
    STY.B SNES_WaitForCommand_waitForMessage;$03D8B0 |

CODE_03D8B2:
    TAY                           ;$03D8B2 |
    LDA.B [SNES_WaitForCommand_waitForMessage],Y;$03D8B3 |
    BEQ CODE_03D8B2               ;$03D8B5 |
    CMP.W #$FFFF                  ;$03D8B7 |
    BEQ CODE_03D8D0               ;$03D8BA |
    STA.B WorkRAM_Start           ;$03D8BC |
    INY                           ;$03D8BE |
    INY                           ;$03D8BF |
    LDA.B [SNES_WaitForCommand_waitForMessage],Y;$03D8C0 |
    STA.W $75BF,X                 ;$03D8C2 |
    INY                           ;$03D8C5 |
    INY                           ;$03D8C6 |
    TYA                           ;$03D8C7 |
    XBA                           ;$03D8C8 |
    ORA.B WorkRAM_Start           ;$03D8C9 |
    STA.W $75C3,X                 ;$03D8CB |
    TXY                           ;$03D8CE |
    RTL                           ;$03D8CF |

CODE_03D8D0:
    LDY.B $39                     ;$03D8D0 |
    JMP.W CODE_JP_03D717          ;$03D8D2 |

CODE_FL_03D8D5:
    LDX.W $75BF,Y                 ;$03D8D5 |
    BNE CODE_FL_03D8EC            ;$03D8D8 |
    LDX.W Helper_Inv_Flash,Y      ;$03D8DA |
    BNE CODE_FL_03D8EC            ;$03D8DD |
    LDX.W $75A7,Y                 ;$03D8DF |
    BNE CODE_FL_03D8EC            ;$03D8E2 |
    LDX.W $759B,Y                 ;$03D8E4 |
    BNE CODE_FL_03D8EC            ;$03D8E7 |
    LDX.W $758F,Y                 ;$03D8E9 |

CODE_FL_03D8EC:
    LDA.W #$001F                  ;$03D8EC |
    STA.B WorkRAM_Start           ;$03D8EF |
    LDA.W $7435,Y                 ;$03D8F1 |
    BEQ CODE_03D90B               ;$03D8F4 |
    CPX.W #$00EA                  ;$03D8F6 |
    BCC CODE_03D91A               ;$03D8F9 |
    CPX.W #$00F6                  ;$03D8FB |
    BCS CODE_03D91A               ;$03D8FE |
    TXA                           ;$03D900 |
    SEC                           ;$03D901 |
    SBC.W #$00EA                  ;$03D902 |
    JSL.L CODE_FL_03D950          ;$03D905 |
    BRA CODE_03D91A               ;$03D909 |

CODE_03D90B:
    CPX.W #$00EA                  ;$03D90B |
    BCC CODE_03D91A               ;$03D90E |
    CPX.W #$00F6                  ;$03D910 |
    BCS CODE_03D91A               ;$03D913 |
    LDA.W #$0015                  ;$03D915 |
    STA.B WorkRAM_Start           ;$03D918 |

CODE_03D91A:
    LDA.L UNREACH_C465BA,X        ;$03D91A |
    TAX                           ;$03D91E |
    LDA.W #$0000                  ;$03D91F |
    STA.B CompressedDataAddr      ;$03D922 |
    STX.B $04                     ;$03D924 |
    STY.B $06                     ;$03D926 |
    LDA.W #$D935                  ;$03D928 |
    LDX.W #$0003                  ;$03D92B |
    JSL.L SA1_ExecuteSNES         ;$03D92E |
    LDY.B $39                     ;$03D932 |
    RTL                           ;$03D934 |
    LDX.B $04                     ;$03D935 |
    LDY.B $06                     ;$03D937 |
    LDA.W #$0600                  ;$03D939 |
    CPY.W #$0002                  ;$03D93C |
    BEQ CODE_03D944               ;$03D93F |
    LDA.W #$0640                  ;$03D941 |

CODE_03D944:
    CLC                           ;$03D944 |
    ADC.B CompressedDataAddr      ;$03D945 |
    TAY                           ;$03D947 |
    LDA.B WorkRAM_Start           ;$03D948 |
    PHB                           ;$03D94A |
    MVN $00,$C4                   ;$03D94B |
    PLB                           ;$03D94E |
    RTL                           ;$03D94F |

CODE_FL_03D950:
    TAX                           ;$03D950 |
    LDA.W AbilityTable,Y          ;$03D951 |
    ASL A                         ;$03D954 |
    JMP.W (PTR16_03D958,X)        ;$03D955 |

PTR16_03D958:
    dw CODE_03D964                ;$03D958 |
    dw CODE_03D96B                ;$03D95A |
    dw CODE_03D972                ;$03D95C |
    dw CODE_03D979                ;$03D95E |
    dw CODE_03D980                ;$03D960 |
    dw CODE_03D987                ;$03D962 |

CODE_03D964:
    TAX                           ;$03D964 |
    LDA.L UNREACH_C464D4,X        ;$03D965 |
    TAX                           ;$03D969 |
    RTL                           ;$03D96A |

CODE_03D96B:
    TAX                           ;$03D96B |
    LDA.L UNREACH_C464FA,X        ;$03D96C |
    TAX                           ;$03D970 |
    RTL                           ;$03D971 |

CODE_03D972:
    TAX                           ;$03D972 |
    LDA.L DATA8_C46520,X          ;$03D973 |
    TAX                           ;$03D977 |
    RTL                           ;$03D978 |

CODE_03D979:
    TAX                           ;$03D979 |
    LDA.L DATA8_C46546,X          ;$03D97A |
    TAX                           ;$03D97E |
    RTL                           ;$03D97F |

CODE_03D980:
    TAX                           ;$03D980 |
    LDA.L DATA8_C4656C,X          ;$03D981 |
    TAX                           ;$03D985 |
    RTL                           ;$03D986 |

CODE_03D987:
    TAX                           ;$03D987 |
    LDA.L UNREACH_C46592,X        ;$03D988 |
    TAX                           ;$03D98C |
    RTL                           ;$03D98D |

CODE_FL_03D98E:
    LDX.W $7509,Y                 ;$03D98E |
    LDA.L PTR16_03D99B,X          ;$03D991 |
    LDX.W #$0000                  ;$03D995 |
    JMP.W CODE_FL_03D687          ;$03D998 |
PTR16_03D99B:
    dw $0048                      ;$03D99B |
    dw $004A                      ;$03D99D |
    dw $004C                      ;$03D99F |
    dw $004E                      ;$03D9A1 |
    dw $004E                      ;$03D9A3 |
    dw $0050                      ;$03D9A5 |
    dw $004A                      ;$03D9A7 |

CODE_FL_03D9A9:
    LDA.W AbilityTable,Y          ;$03D9A9 |
    CMP.W #$0007                  ;$03D9AC |
    BNE CODE_03D9B8               ;$03D9AF |
    LDA.W $36BE,Y                 ;$03D9B1 |
    BNE CODE_03D9D1               ;$03D9B4 |
    BEQ CODE_03D9CD               ;$03D9B6 |

CODE_03D9B8:
    LDA.W $7435,Y                 ;$03D9B8 |
    BNE CODE_03D9CD               ;$03D9BB |
    LDA.W $748D,Y                 ;$03D9BD |
    CMP.W #$0002                  ;$03D9C0 |
    BNE CODE_03D9CD               ;$03D9C3 |
    LDA.W $746D,Y                 ;$03D9C5 |
    ORA.W $7471,Y                 ;$03D9C8 |
    BNE CODE_03D9D1               ;$03D9CB |

CODE_03D9CD:
    JSL.L CODE_FL_03D6F9          ;$03D9CD |

CODE_03D9D1:
    LDA.W AbilityTable,Y          ;$03D9D1 |
    CMP.W #$0007                  ;$03D9D4 |
    BNE CODE_03D9F2               ;$03D9D7 |
    LDA.W $7495,Y                 ;$03D9D9 |
    CMP.W #$002E                  ;$03D9DC |
    BNE CODE_03D9F2               ;$03D9DF |
    LDA.W $36BE,Y                 ;$03D9E1 |
    CMP.W #$0029                  ;$03D9E4 |
    BCC CODE_03D9F2               ;$03D9E7 |
    LDA.W #$003D                  ;$03D9E9 |
    JSL.L PlaySFX                 ;$03D9EC |
    LDY.B $39                     ;$03D9F0 |

CODE_03D9F2:
    RTL                           ;$03D9F2 |

CODE_FL_03D9F3:
    JSL.L CODE_FL_00EE0D          ;$03D9F3 |
    BEQ CODE_03DA20               ;$03D9F7 |
    LDA.W Current_SubGame         ;$03D9F9 |
    CMP.W #$0005                  ;$03D9FC |
    BEQ CODE_03DA20               ;$03D9FF |
    LDA.W $748D,Y                 ;$03DA01 |
    CMP.W #$0002                  ;$03DA04 |
    BEQ CODE_03DA0E               ;$03DA07 |
    CMP.W #$0008                  ;$03DA09 |
    BNE CODE_03DA21               ;$03DA0C |

CODE_03DA0E:
    LDA.W $746D,Y                 ;$03DA0E |
    ORA.W $7471,Y                 ;$03DA11 |
    BEQ CODE_03DA20               ;$03DA14 |
    LDA.W #$0000                  ;$03DA16 |
    LDX.W #$89F4                  ;$03DA19 |
    JSL.L CODE_FL_03D6A0          ;$03DA1C |

CODE_03DA20:
    RTL                           ;$03DA20 |

CODE_03DA21:
    JSL.L CODE_FL_03D6F9          ;$03DA21 |
    RTL                           ;$03DA25 |

CODE_JL_03DA26:
    LDA.W Wheelie_Rider           ;$03DA26 |
    BNE CODE_03DA2F               ;$03DA29 |
    JSL.L CODE_FL_03E397          ;$03DA2B |

CODE_03DA2F:
    JSL.L CODE_FL_03973E          ;$03DA2F |
    LDA.W AbilityTable,Y          ;$03DA33 |
    CMP.W #$000C                  ;$03DA36 |
    BNE CODE_03DA44               ;$03DA39 |
    LDA.W #$0000                  ;$03DA3B |
    STA.W $7509,Y                 ;$03DA3E |
    STA.W $7515,Y                 ;$03DA41 |

CODE_03DA44:
    JSL.L CODE_FL_03EB98          ;$03DA44 |
    LDA.B $39                     ;$03DA48 |
    EOR.W #$0006                  ;$03DA4A |
    TAX                           ;$03DA4D |
    LDY.B $39                     ;$03DA4E |
    LDA.W Obj_XPosition,X         ;$03DA50 |
    STA.W Obj_XPosition,Y         ;$03DA53 |
    LDA.W Obj_YPosition,X         ;$03DA56 |
    STA.W Obj_YPosition,Y         ;$03DA59 |
    LDX.W #$003F                  ;$03DA5C |
    JSL.L CODE_FL_009AEB          ;$03DA5F |
    LDA.W #$0126                  ;$03DA63 |
    LDX.W #$0000                  ;$03DA66 |
    JSL.L CODE_FL_03D687          ;$03DA69 |
    LDA.W #$908C                  ;$03DA6D |
    JSL.L CODE_FL_059AF2          ;$03DA70 |
    LDA.W #$0025                  ;$03DA74 |
    JSL.L PlaySFX                 ;$03DA77 |
    LDY.B $39                     ;$03DA7B |
    JMP.W CODE_JL_03DA80          ;$03DA7D |

CODE_JL_03DA80:
    LDA.W #$0010                  ;$03DA80 |
    STA.W Obj_VAR2,Y              ;$03DA83 |
    LDA.W #$0003                  ;$03DA86 |
    STA.W Obj_TickCallbackBank,Y  ;$03DA89 |
    LDA.W #$DA92                  ;$03DA8C |
    STA.W Obj_TickCallbackAddr,Y  ;$03DA8F |
    JSL.L CODE_FL_03E35A          ;$03DA92 |
    JSL.L CODE_FL_03E631          ;$03DA96 |
    JML.L CODE_JP_028DD9          ;$03DA9A |

CODE_JL_03DA9E:
    LDA.W Wheelie_Rider           ;$03DA9E |
    BNE CODE_03DAAB               ;$03DAA1 |
    JSL.L CODE_FL_03E459          ;$03DAA3 |
    JML.L CODE_JL_04E10C          ;$03DAA7 |

CODE_03DAAB:
    LDA.W #$DAD1                  ;$03DAAB |
    STA.B $99                     ;$03DAAE |
    LDA.W #$FAD1                  ;$03DAB0 |
    STA.B $9E                     ;$03DAB3 |
    LDA.W #$FAE7                  ;$03DAB5 |
    STA.B $A2                     ;$03DAB8 |
    SEP #$20                      ;$03DABA |
    LDA.B #$03                    ;$03DABC |
    STA.B $9B                     ;$03DABE |
    REP #$20                      ;$03DAC0 |
    LDA.W #$0003                  ;$03DAC2 |
    STA.W Obj_TickCallbackBank,Y  ;$03DAC5 |
    LDA.W #$DA9E                  ;$03DAC8 |
    STA.W Obj_TickCallbackAddr,Y  ;$03DACB |
    JMP.W CODE_JP_03DB0B          ;$03DACE |
    db $0B,$DB,$67,$DB,$BF,$DB,$17,$DC;$03DAD1 |
    db $62,$DC,$B0,$DC,$89,$DD,$B4,$DD;$03DAD9 |
    db $26,$DE,$7C,$DE,$09,$DB,$09,$DB;$03DAE1 |
    db $09,$DB,$0B,$88,$84,$87,$C3,$87;$03DAE9 |
    db $09,$DB,$09,$DB,$09,$DB,$D2,$8C;$03DAF1 |
    db $09,$DB,$09,$DB,$09,$DB,$09,$DB;$03DAF9 |
    db $87,$DF,$09,$DB,$BD,$DE,$30,$DF;$03DB01 |

CODE_03DB09:
    BRA CODE_03DB09               ;$03DB09 |	Make the game intentionally hang here?

CODE_JP_03DB0B:
    LDX.W #$0000                  ;$03DB0B |
    JSL.L CODE_FL_038DBA          ;$03DB0E |
    LDX.W #$0000                  ;$03DB12 |
    JSL.L CODE_FL_038DB4          ;$03DB15 |
    JSL.L CODE_FL_03E683          ;$03DB19 |
    STZ.W $756B                   ;$03DB1D |
    LDA.W #$DB26                  ;$03DB20 |
    STA.W Obj_TickCallbackAddr,Y  ;$03DB23 |
    JSL.L CODE_FL_03E25F          ;$03DB26 |
    LDX.W #$005A                  ;$03DB2A |
    JSL.L CODE_FL_039590          ;$03DB2D |
    JSL.L CODE_FL_03E720          ;$03DB31 |
    BCC CODE_03DB3D               ;$03DB35 |
    LDA.W #$0036                  ;$03DB37 |
    STA.W Obj_Pose,Y              ;$03DB3A |

CODE_03DB3D:
    JSL.L CODE_FL_03F5B7          ;$03DB3D |
    LDX.W #$0000                  ;$03DB41 |
    LDY.W #$0004                  ;$03DB44 |
    JSL.L CODE_FL_03ADD1          ;$03DB47 |
    JSL.L CODE_FL_03B514          ;$03DB4B |
    JSL.L CODE_FL_03EE38          ;$03DB4F |
    JSL.L CODE_FL_03EDC6          ;$03DB53 |
    JSL.L CODE_FL_03EDE0          ;$03DB57 |
    JSL.L CODE_FL_03EE21          ;$03DB5B |
    JSL.L CODE_FL_03E4F4          ;$03DB5F |
    JML.L CODE_JL_04830C          ;$03DB63 |
    LDX.W #$0002                  ;$03DB67 |
    JSL.L CODE_FL_038DBA          ;$03DB6A |
    LDX.W #$0002                  ;$03DB6E |
    JSL.L CODE_FL_038DB4          ;$03DB71 |
    JSL.L CODE_FL_03E683          ;$03DB75 |
    STZ.W $756B                   ;$03DB79 |
    LDA.W #$DB82                  ;$03DB7C |
    STA.W Obj_TickCallbackAddr,Y  ;$03DB7F |
    JSL.L CODE_FL_03E25F          ;$03DB82 |
    LDX.W #$1364                  ;$03DB86 |
    JSL.L CODE_FL_03960B          ;$03DB89 |
    JSL.L CODE_FL_03E720          ;$03DB8D |
    BCC CODE_03DB99               ;$03DB91 |
    LDA.W #$0036                  ;$03DB93 |
    STA.W Obj_Pose,Y              ;$03DB96 |

CODE_03DB99:
    LDX.W #$0002                  ;$03DB99 |
    LDY.W #$0004                  ;$03DB9C |
    JSL.L CODE_FL_03ADD1          ;$03DB9F |
    JSL.L CODE_FL_03B57D          ;$03DBA3 |
    JSL.L CODE_FL_03EE38          ;$03DBA7 |
    JSL.L CODE_FL_03EDC6          ;$03DBAB |
    JSL.L CODE_FL_03EDE0          ;$03DBAF |
    JSL.L CODE_FL_03EE21          ;$03DBB3 |
    JSL.L CODE_FL_03E54F          ;$03DBB7 |
    JML.L CODE_JL_04830C          ;$03DBBB |
    LDX.W #$0004                  ;$03DBBF |
    JSL.L CODE_FL_038DBA          ;$03DBC2 |
    LDX.W #$0004                  ;$03DBC6 |
    JSL.L CODE_FL_038DB4          ;$03DBC9 |
    JSL.L CODE_FL_03E683          ;$03DBCD |
    STZ.W $756B                   ;$03DBD1 |
    LDA.W #$DBDA                  ;$03DBD4 |
    STA.W Obj_TickCallbackAddr,Y  ;$03DBD7 |
    JSL.L CODE_FL_03E25F          ;$03DBDA |
    LDX.W #$1374                  ;$03DBDE |
    JSL.L CODE_FL_03960B          ;$03DBE1 |
    JSL.L CODE_FL_03E720          ;$03DBE5 |
    BCC CODE_03DBF1               ;$03DBE9 |
    LDA.W #$0036                  ;$03DBEB |
    STA.W Obj_Pose,Y              ;$03DBEE |

CODE_03DBF1:
    LDX.W #$0004                  ;$03DBF1 |
    LDY.W #$0004                  ;$03DBF4 |
    JSL.L CODE_FL_03ADD1          ;$03DBF7 |
    JSL.L CODE_FL_03B5E4          ;$03DBFB |
    JSL.L CODE_FL_03EE38          ;$03DBFF |
    JSL.L CODE_FL_03EDC6          ;$03DC03 |
    JSL.L CODE_FL_03EDE0          ;$03DC07 |
    JSL.L CODE_FL_03EE21          ;$03DC0B |
    JSL.L CODE_FL_03E59C          ;$03DC0F |
    JML.L CODE_JL_04830C          ;$03DC13 |
    LDX.W #$0006                  ;$03DC17 |
    JSL.L CODE_FL_038DBA          ;$03DC1A |
    LDX.W #$0006                  ;$03DC1E |
    JSL.L CODE_FL_038DB4          ;$03DC21 |
    JSL.L CODE_FL_03E683          ;$03DC25 |
    STZ.W $756B                   ;$03DC29 |
    LDA.W #$DC32                  ;$03DC2C |
    STA.W Obj_TickCallbackAddr,Y  ;$03DC2F |
    JSL.L CODE_FL_03E25F          ;$03DC32 |
    LDA.W #$0048                  ;$03DC36 |
    STA.W Obj_Pose,Y              ;$03DC39 |
    LDX.W #$000E                  ;$03DC3C |
    LDY.W #$0004                  ;$03DC3F |
    JSL.L CODE_FL_03ADD1          ;$03DC42 |
    JSL.L CODE_FL_03B3FC          ;$03DC46 |
    JSL.L CODE_FL_03EE38          ;$03DC4A |
    JSL.L CODE_FL_03EDC6          ;$03DC4E |
    JSL.L CODE_FL_03EDE0          ;$03DC52 |
    JSL.L CODE_FL_03EE21          ;$03DC56 |
    JSL.L CODE_FL_03E5D7          ;$03DC5A |
    JML.L CODE_JL_04830C          ;$03DC5E |
    LDX.W #$0008                  ;$03DC62 |
    JSL.L CODE_FL_038DBA          ;$03DC65 |
    LDX.W #$0008                  ;$03DC69 |
    JSL.L CODE_FL_038DB4          ;$03DC6C |
    JSL.L CODE_FL_03E683          ;$03DC70 |
    INC.W $756B                   ;$03DC74 |
    LDA.W #$0B5A                  ;$03DC77 |
    LDX.W #$00C4                  ;$03DC7A |
    JSL.L SetScriptPointer        ;$03DC7D |
    LDA.W #$DC87                  ;$03DC81 |
    STA.W Obj_TickCallbackAddr,Y  ;$03DC84 |
    JSL.L CODE_FL_03E25F          ;$03DC87 |
    LDX.W #$0060                  ;$03DC8B |
    JSL.L CODE_FL_039590          ;$03DC8E |
    JSL.L CODE_FL_03C0CA          ;$03DC92 |
    JSL.L AS_BeginAltInterpreter  ;$03DC96 |
    LDX.W #$000E                  ;$03DC9A |
    LDY.W #$0004                  ;$03DC9D |
    JSL.L CODE_FL_03ADD1          ;$03DCA0 |
    JSL.L CODE_FL_03B530          ;$03DCA4 |
    JSL.L CODE_FL_03F2C1          ;$03DCA8 |
    JML.L CODE_JL_04830C          ;$03DCAC |
    JSL.L CODE_FL_028E58          ;$03DCB0 |
    JSL.L CODE_FL_03F398          ;$03DCB4 |
    BCC CODE_03DCC9               ;$03DCB8 |
    JSL.L CODE_FL_03ACE9          ;$03DCBA |
    LDA.W $36EA,Y                 ;$03DCBE |
    BEQ CODE_03DCC6               ;$03DCC1 |
    JMP.W CODE_JP_03DB0B          ;$03DCC3 |

CODE_03DCC6:
    JMP.W CODE_JP_03DE7C          ;$03DCC6 |

CODE_03DCC9:
    LDX.W #$002B                  ;$03DCC9 |
    JSL.L CODE_FL_009AEB          ;$03DCCC |
    LDX.W #$000A                  ;$03DCD0 |
    JSL.L CODE_FL_038DBA          ;$03DCD3 |
    LDX.W #$000A                  ;$03DCD7 |
    JSL.L CODE_FL_038DB4          ;$03DCDA |
    JSL.L CODE_FL_03E683          ;$03DCDE |
    INC.W $756B                   ;$03DCE2 |
    LDY.B $39                     ;$03DCE5 |
    LDA.W $753D,Y                 ;$03DCE7 |
    CMP.W #$0004                  ;$03DCEA |
    BCC CODE_03DCF3               ;$03DCED |
    JSL.L CODE_FL_03ACE9          ;$03DCEF |

CODE_03DCF3:
    LDA.W #$004F                  ;$03DCF3 |
    JSL.L PlaySFX                 ;$03DCF6 |
    LDY.B $39                     ;$03DCFA |
    LDA.W $753D,Y                 ;$03DCFC |
    TAX                           ;$03DCFF |
    CLC                           ;$03DD00 |
    ADC.W #$0036                  ;$03DD01 |
    STA.W Obj_Pose,Y              ;$03DD04 |
    LDA.L DATA8_03DD11,X          ;$03DD07 |
    STA.W Obj_TickCallbackAddr,Y  ;$03DD0B |
    JMP.W (DATA8_03DD11,X)        ;$03DD0E |

DATA8_03DD11:
    db $19,$DD,$4E,$DD,$6D,$DD,$6D,$DD;$03DD11 |
    JSL.L CODE_FL_03E25F          ;$03DD19 |
    LDX.W #$0002                  ;$03DD1D |
    LDA.W $368E,Y                 ;$03DD20 |
    AND.W P2_CurrentXDirectionalInput,Y;$03DD23 |
    BNE CODE_03DD2B               ;$03DD26 |
    LDX.W #$000E                  ;$03DD28 |

CODE_03DD2B:
    LDY.W #$0004                  ;$03DD2B |
    JSL.L CODE_FL_03ADD1          ;$03DD2E |
    JSL.L CODE_FL_03B3FC          ;$03DD32 |
    JSL.L CODE_FL_03EE38          ;$03DD36 |
    JSL.L CODE_FL_03EDC6          ;$03DD3A |
    JSL.L CODE_FL_03EDE0          ;$03DD3E |
    JSL.L CODE_FL_03EE21          ;$03DD42 |
    JSL.L CODE_FL_03F364          ;$03DD46 |
    JML.L CODE_JL_04830C          ;$03DD4A |
    JSL.L CODE_FL_03E25F          ;$03DD4E |
    TYX                           ;$03DD52 |
    DEC.W Obj_VAR2,X              ;$03DD53 |
    BMI CODE_03DD6A               ;$03DD56 |
    LDX.W #$0006                  ;$03DD58 |
    LDY.W #$0000                  ;$03DD5B |
    JSL.L CODE_FL_03ADD1          ;$03DD5E |
    JSL.L CODE_FL_03B712          ;$03DD62 |
    JML.L CODE_JL_04830C          ;$03DD66 |

CODE_03DD6A:
    JMP.W CODE_JP_03DE7C          ;$03DD6A |
    JSL.L CODE_FL_03E25F          ;$03DD6D |
    TYX                           ;$03DD71 |
    STZ.W $74BD,X                 ;$03DD72 |
    DEC.W Obj_VAR2,X              ;$03DD75 |
    BMI CODE_03DD7E               ;$03DD78 |
    JML.L CODE_JL_04830C          ;$03DD7A |

CODE_03DD7E:
    LDA.W $36EA,X                 ;$03DD7E |
    BEQ CODE_03DD86               ;$03DD81 |
    JMP.W CODE_JP_03DB0B          ;$03DD83 |

CODE_03DD86:
    JMP.W CODE_JP_03DE7C          ;$03DD86 |
    LDX.W #$000C                  ;$03DD89 |
    JSL.L CODE_FL_038DBA          ;$03DD8C |
    LDX.W #$000C                  ;$03DD90 |
    JSL.L CODE_FL_038DB4          ;$03DD93 |
    JSL.L CODE_FL_03E683          ;$03DD97 |
    INC.W $756B                   ;$03DD9B |
    LDA.W #$DDA4                  ;$03DD9E |
    STA.W Obj_TickCallbackAddr,Y  ;$03DDA1 |
    JSL.L CODE_FL_03E25F          ;$03DDA4 |
    JSL.L CODE_FL_04897C          ;$03DDA8 |
    JSL.L CODE_FL_03EDE0          ;$03DDAC |
    JML.L CODE_JL_04830C          ;$03DDB0 |
    LDX.W #$000E                  ;$03DDB4 |
    JSL.L CODE_FL_038DBA          ;$03DDB7 |
    LDX.W #$000E                  ;$03DDBB |
    JSL.L CODE_FL_038DB4          ;$03DDBE |
    JSL.L CODE_FL_03E683          ;$03DDC2 |
    STZ.W $756B                   ;$03DDC6 |
    LDA.W #$0020                  ;$03DDC9 |
    JSL.L CODE_FL_0581A9          ;$03DDCC |
    LDA.W #$002D                  ;$03DDD0 |
    JSL.L PlaySFX                 ;$03DDD3 |
    LDY.B $39                     ;$03DDD7 |
    JSL.L CODE_FL_03C2A9          ;$03DDD9 |
    LDA.W #$DDE3                  ;$03DDDD |
    STA.W Obj_TickCallbackAddr,Y  ;$03DDE0 |
    JSL.L CODE_FL_03E25F          ;$03DDE3 |
    JSL.L CODE_FL_03E972          ;$03DDE7 |
    LDA.W $7545,Y                 ;$03DDEB |
    CMP.W #$0001                  ;$03DDEE |
    BNE CODE_03DDFF               ;$03DDF1 |
    LDX.W #$0006                  ;$03DDF3 |
    LDY.W #$0004                  ;$03DDF6 |
    JSL.L CODE_FL_03ADE4          ;$03DDF9 |
    BRA CODE_03DE12               ;$03DDFD |

CODE_03DDFF:
    LDA.W $74C1,Y                 ;$03DDFF |
    BEQ CODE_03DE08               ;$03DE02 |
    DEC A                         ;$03DE04 |
    STA.W $74C1,Y                 ;$03DE05 |

CODE_03DE08:
    LDX.W #$0006                  ;$03DE08 |
    LDY.W #$0004                  ;$03DE0B |
    JSL.L CODE_FL_03ADD1          ;$03DE0E |

CODE_03DE12:
    JSL.L CODE_FL_03B4C6          ;$03DE12 |
    JSL.L CODE_FL_03EE38          ;$03DE16 |
    JSL.L CODE_FL_03EF71          ;$03DE1A |
    JSL.L CODE_FL_03F333          ;$03DE1E |
    JML.L CODE_JL_04830C          ;$03DE22 |
    LDX.W #$0010                  ;$03DE26 |
    JSL.L CODE_FL_038DBA          ;$03DE29 |
    LDX.W #$0010                  ;$03DE2D |
    JSL.L CODE_FL_038DB4          ;$03DE30 |
    JSL.L CODE_FL_03E683          ;$03DE34 |
    STZ.W $756B                   ;$03DE38 |
    LDA.W #$0020                  ;$03DE3B |
    JSL.L CODE_FL_0581A9          ;$03DE3E |
    JSL.L CODE_FL_03C2A9          ;$03DE42 |
    LDA.W #$0200                  ;$03DE46 |
    STA.W $37A2,Y                 ;$03DE49 |
    JSL.L CODE_FL_03AC95          ;$03DE4C |
    LDA.W #$DE56                  ;$03DE50 |
    STA.W Obj_TickCallbackAddr,Y  ;$03DE53 |
    JSL.L CODE_FL_03E25F          ;$03DE56 |
    JSL.L CODE_FL_03E972          ;$03DE5A |
    LDX.W #$000A                  ;$03DE5E |
    LDY.W #$0004                  ;$03DE61 |
    JSL.L CODE_FL_03ADE4          ;$03DE64 |
    JSL.L CODE_FL_03B4C6          ;$03DE68 |
    JSL.L CODE_FL_03EE38          ;$03DE6C |
    JSL.L CODE_FL_03EF71          ;$03DE70 |
    JSL.L CODE_FL_03F333          ;$03DE74 |
    JML.L CODE_JL_04830C          ;$03DE78 |

CODE_JP_03DE7C:
    LDX.W #$0012                  ;$03DE7C |
    JSL.L CODE_FL_038DBA          ;$03DE7F |
    LDX.W #$0012                  ;$03DE83 |
    JSL.L CODE_FL_038DB4          ;$03DE86 |
    JSL.L CODE_FL_03E683          ;$03DE8A |
    STZ.W $756B                   ;$03DE8E |
    LDA.W #$DE97                  ;$03DE91 |
    STA.W Obj_TickCallbackAddr,Y  ;$03DE94 |
    JSL.L CODE_FL_03E25F          ;$03DE97 |
    JSL.L CODE_FL_03E986          ;$03DE9B |
    LDX.W #$0006                  ;$03DE9F |
    LDY.W #$0004                  ;$03DEA2 |
    JSL.L CODE_FL_03ADE4          ;$03DEA5 |
    JSL.L CODE_FL_03EDB6          ;$03DEA9 |
    JSL.L CODE_FL_03B4C6          ;$03DEAD |
    JSL.L CODE_FL_03EE38          ;$03DEB1 |
    JSL.L CODE_FL_03EF71          ;$03DEB5 |
    JML.L CODE_JL_04830C          ;$03DEB9 |
    LDX.W #$0034                  ;$03DEBD |
    JSL.L CODE_FL_038DBA          ;$03DEC0 |
    LDX.W #$0034                  ;$03DEC4 |
    JSL.L CODE_FL_038DB4          ;$03DEC7 |
    JSL.L CODE_FL_03E683          ;$03DECB |
    LDA.W #$1160                  ;$03DECF |
    JSL.L CODE_FL_0581A9          ;$03DED2 |
    LDA.W #$0047                  ;$03DED6 |
    JSL.L PlaySFX                 ;$03DED9 |
    LDY.B $39                     ;$03DEDD |
    JSL.L CODE_FL_03ACE9          ;$03DEDF |
    LDA.W #$004E                  ;$03DEE3 |
    STA.W Obj_Pose,Y              ;$03DEE6 |
    LDA.W #$0B96                  ;$03DEE9 |
    LDX.W #$00C4                  ;$03DEEC |
    JSL.L SetScriptPointer        ;$03DEEF |
    LDA.W #$DEF9                  ;$03DEF3 |
    STA.W Obj_TickCallbackAddr,Y  ;$03DEF6 |
    JSL.L CODE_FL_03E25F          ;$03DEF9 |
    JSL.L AS_BeginAltInterpreter  ;$03DEFD |
    BCS CODE_03DF2C               ;$03DF01 |
    LDX.W #$0000                  ;$03DF03 |
    LDY.W #$0004                  ;$03DF06 |
    JSL.L CODE_FL_03ADD1          ;$03DF09 |
    JSL.L CODE_FL_03B3FC          ;$03DF0D |
    BEQ CODE_03DF1B               ;$03DF11 |
    JSL.L CODE_FL_03BFAC          ;$03DF13 |
    JML.L CODE_JL_04830C          ;$03DF17 |

CODE_03DF1B:
    JSL.L CODE_FL_03BD4F          ;$03DF1B |
    LDA.W AbilityTable,Y          ;$03DF1F |
    ASL A                         ;$03DF22 |
    TAX                           ;$03DF23 |
    LDA.L DATA16_C4E19E,X         ;$03DF24 |
    JSL.L CODE_FL_03AD56          ;$03DF28 |

CODE_03DF2C:
    JML.L CODE_JL_049098          ;$03DF2C |
    RTL                           ;$03DF30 |
    LDX.W #$003C                  ;$03DF31 |
    JSL.L CODE_FL_038DBA          ;$03DF34 |
    JSL.L CODE_FL_00A331          ;$03DF38 |
    JSL.L CODE_FL_05998A          ;$03DF3C |
    LDY.B $39                     ;$03DF40 |
    LDA.W #$C000                  ;$03DF42 |
    LDX.W $36D2,Y                 ;$03DF45 |
    BPL CODE_03DF4D               ;$03DF48 |
    LDA.W #$4000                  ;$03DF4A |

CODE_03DF4D:
    STA.W $36FA,Y                 ;$03DF4D |
    STA.W Kirby_FacingDirection,Y ;$03DF50 |
    JSL.L CODE_FL_0191BE          ;$03DF53 |
    LDA.W #$004D                  ;$03DF57 |
    JSL.L PlaySFX                 ;$03DF5A |
    LDY.B $39                     ;$03DF5E |
    LDA.W #$DF66                  ;$03DF60 |
    STA.W Obj_TickCallbackAddr,Y  ;$03DF63 |
    TYX                           ;$03DF66 |
    LDA.W $36D2,X                 ;$03DF67 |
    BEQ CODE_03DF80               ;$03DF6A |
    BPL CODE_03DF76               ;$03DF6C |
    INC.W Obj_XPosition,X         ;$03DF6E |
    INC.W $36D2,X                 ;$03DF71 |
    BRA CODE_03DF7C               ;$03DF74 |

CODE_03DF76:
    DEC.W Obj_XPosition,X         ;$03DF76 |
    DEC.W $36D2,X                 ;$03DF79 |

CODE_03DF7C:
    JML.L CODE_JL_04830C          ;$03DF7C |

CODE_03DF80:
    LDA.W #$DF86                  ;$03DF80 |
    STA.W Obj_TickCallbackAddr,Y  ;$03DF83 |
    RTL                           ;$03DF86 |
    LDX.W #$0030                  ;$03DF87 |
    JSL.L CODE_FL_038DBA          ;$03DF8A |
    LDX.W #$0030                  ;$03DF8E |
    JSL.L CODE_FL_038DB4          ;$03DF91 |
    JSL.L CODE_FL_03E683          ;$03DF95 |
    STZ.W $756B                   ;$03DF99 |
    LDA.W #$0001                  ;$03DF9C |
    STA.W $754D,Y                 ;$03DF9F |
    LDA.W #$0002                  ;$03DFA2 |
    LDX.W $7495,Y                 ;$03DFA5 |
    CPX.W #$0004                  ;$03DFA8 |
    BNE CODE_03DFAE               ;$03DFAB |
    DEC A                         ;$03DFAD |

CODE_03DFAE:
    STA.W Obj_VAR3,Y              ;$03DFAE |
    LDA.W #$0000                  ;$03DFB1 |
    STA.W $7451,Y                 ;$03DFB4 |
    LDA.W #$000E                  ;$03DFB7 |
    STA.W $35E3,Y                 ;$03DFBA |
    LDA.W #$0100                  ;$03DFBD |
    STA.W $37A2,Y                 ;$03DFC0 |
    JSL.L CODE_FL_03ACA8          ;$03DFC3 |
    LDA.W #$3CA6                  ;$03DFC7 |
    LDX.W #$00C4                  ;$03DFCA |
    JSL.L SetScriptPointer        ;$03DFCD |
    LDA.W #$DFD7                  ;$03DFD1 |
    STA.W Obj_TickCallbackAddr,Y  ;$03DFD4 |
    JSL.L CODE_FL_03E25F          ;$03DFD7 |
    JSL.L AS_BeginAltInterpreter  ;$03DFDB |
    BCS CODE_03DFF8               ;$03DFDF |
    LDY.W #$0004                  ;$03DFE1 |
    JSL.L CODE_FL_03B03A          ;$03DFE4 |
    JSL.L CODE_FL_03A4A4          ;$03DFE8 |
    JSL.L CODE_FL_03BCCE          ;$03DFEC |
    JSL.L CODE_FL_02D965          ;$03DFF0 |
    JML.L CODE_JL_04830C          ;$03DFF4 |

CODE_03DFF8:
    JMP.W CODE_JP_03DFFB          ;$03DFF8 |

CODE_JP_03DFFB:
    LDA.W #$0500                  ;$03DFFB |
    STA.W $37A2,Y                 ;$03DFFE |
    JSL.L CODE_FL_03AC95          ;$03E001 |

CODE_JP_03E005:
    TYX                           ;$03E005 |
    STZ.W $7515,X                 ;$03E006 |
    STZ.W $756B                   ;$03E009 |
    LDA.W #$000E                  ;$03E00C |
    STA.W $35E3,Y                 ;$03E00F |
    LDA.W #$0000                  ;$03E012 |
    LDX.W #$88D0                  ;$03E015 |
    JSL.L CODE_FL_03D6A0          ;$03E018 |
    JSL.L CODE_FL_03E6EE          ;$03E01C |
    LDA.W #$3CBB                  ;$03E020 |
    LDX.W #$00C4                  ;$03E023 |
    JSL.L SetScriptPointer        ;$03E026 |
    LDA.W #$E030                  ;$03E02A |
    STA.W Obj_TickCallbackAddr,Y  ;$03E02D |
    JSL.L CODE_FL_03E25F          ;$03E030 |
    JSL.L AS_BeginAltInterpreter  ;$03E034 |
    JSL.L CODE_FL_02DB36          ;$03E038 |
    JSL.L CODE_FL_03E231          ;$03E03C |
    JSL.L CODE_FL_04E659          ;$03E040 |
    JSL.L CODE_FL_04E589          ;$03E044 |
    JSL.L CODE_FL_03A4A4          ;$03E048 |
    JSL.L CODE_FL_03BCCE          ;$03E04C |
    BCS CODE_03E056               ;$03E050 |
    JSL.L CODE_FL_03A7C6          ;$03E052 |

CODE_03E056:
    BCC CODE_03E064               ;$03E056 |
    TYX                           ;$03E058 |
    LDA.B $A2,X                   ;$03E059 |
    CMP.W #$0200                  ;$03E05B |
    BCS CODE_03E096               ;$03E05E |
    JSL.L CODE_FL_03ACE9          ;$03E060 |

CODE_03E064:
    JSL.L CODE_FL_02D86C          ;$03E064 |
    JSL.L CODE_FL_02D852          ;$03E068 |
    BCS CODE_03E07C               ;$03E06C |
    JSL.L CODE_FL_02DADA          ;$03E06E |
    BCS CODE_03E084               ;$03E072 |
    JSL.L CODE_FL_02D965          ;$03E074 |
    JML.L CODE_JL_04830C          ;$03E078 |

CODE_03E07C:
    LDA.W #$E185                  ;$03E07C |
    STA.W Obj_TickCallbackAddr,Y  ;$03E07F |
    BRA CODE_03E09C               ;$03E082 |

CODE_03E084:
    BPL CODE_03E08E               ;$03E084 |
    LDA.W #$E0A4                  ;$03E086 |
    STA.W Obj_TickCallbackAddr,Y  ;$03E089 |
    BRA CODE_03E09C               ;$03E08C |

CODE_03E08E:
    LDA.W #$E12B                  ;$03E08E |
    STA.W Obj_TickCallbackAddr,Y  ;$03E091 |
    BRA CODE_03E09C               ;$03E094 |

CODE_03E096:
    LDA.W #$E1D4                  ;$03E096 |
    STA.W Obj_TickCallbackAddr,Y  ;$03E099 |

CODE_03E09C:
    JSL.L CODE_FL_02D965          ;$03E09C |
    JML.L CODE_JL_04830C          ;$03E0A0 |
    INC.W $756B                   ;$03E0A4 |
    JSL.L CODE_FL_03ACDE          ;$03E0A7 |
    LDA.W $36FA,Y                 ;$03E0AB |
    STA.W $7657,Y                 ;$03E0AE |
    JSL.L CODE_FL_058151          ;$03E0B1 |
    LDA.W #$0002                  ;$03E0B5 |
    STA.W $35E3,Y                 ;$03E0B8 |
    JSL.L CODE_FL_03D6F9          ;$03E0BB |
    JSL.L CODE_FL_03E6EE          ;$03E0BF |
    LDA.W #$3CCE                  ;$03E0C3 |
    LDX.W #$00C4                  ;$03E0C6 |
    JSL.L SetScriptPointer        ;$03E0C9 |
    LDA.W #$E0D3                  ;$03E0CD |
    STA.W Obj_TickCallbackAddr,Y  ;$03E0D0 |
    JSL.L CODE_FL_03E25F          ;$03E0D3 |
    JSL.L AS_BeginAltInterpreter  ;$03E0D7 |
    BCS CODE_03E0FA               ;$03E0DB |
    JSL.L CODE_FL_02DB36          ;$03E0DD |
    LDY.W #$0004                  ;$03E0E1 |
    JSL.L CODE_FL_03B03A          ;$03E0E4 |
    JSL.L CODE_FL_03A4A4          ;$03E0E8 |
    JSL.L CODE_FL_03BCCE          ;$03E0EC |
    JSL.L CODE_FL_02D852          ;$03E0F0 |
    BCS CODE_03E10F               ;$03E0F4 |
    JML.L CODE_JL_04830C          ;$03E0F6 |

CODE_03E0FA:
    LDA.W $36FA,Y                 ;$03E0FA |
    EOR.W #$FFFF                  ;$03E0FD |
    INC A                         ;$03E100 |
    STA.W $36FA,Y                 ;$03E101 |
    JSL.L CODE_FL_03BD4F          ;$03E104 |
    JSL.L CODE_FL_03AD1A          ;$03E108 |
    JMP.W CODE_JP_03E005          ;$03E10C |

CODE_03E10F:
    LDA.W $36FA,Y                 ;$03E10F |
    EOR.W #$FFFF                  ;$03E112 |
    INC A                         ;$03E115 |
    STA.W $36FA,Y                 ;$03E116 |
    JSL.L CODE_FL_03BD4F          ;$03E119 |
    JSL.L CODE_FL_03AD1A          ;$03E11D |
    LDA.W #$E185                  ;$03E121 |
    STA.W Obj_TickCallbackAddr,Y  ;$03E124 |
    JML.L CODE_JL_04830C          ;$03E127 |
    INC.W $756B                   ;$03E12B |
    JSL.L CODE_FL_03ACDE          ;$03E12E |
    JSL.L CODE_FL_058151          ;$03E132 |
    LDA.W #$0002                  ;$03E136 |
    STA.W $35E3,Y                 ;$03E139 |
    JSL.L CODE_FL_03D6F9          ;$03E13C |
    JSL.L CODE_FL_03E6EE          ;$03E140 |
    LDA.W #$3CEB                  ;$03E144 |
    LDX.W #$00C4                  ;$03E147 |
    JSL.L SetScriptPointer        ;$03E14A |
    LDA.W #$E154                  ;$03E14E |
    STA.W Obj_TickCallbackAddr,Y  ;$03E151 |
    JSL.L CODE_FL_03E25F          ;$03E154 |
    JSL.L AS_BeginAltInterpreter  ;$03E158 |
    BCS CODE_03E16E               ;$03E15C |
    JSL.L CODE_FL_02DB36          ;$03E15E |
    JSL.L CODE_FL_03A4A4          ;$03E162 |
    JSL.L CODE_FL_03B420          ;$03E166 |
    JML.L CODE_JL_04830C          ;$03E16A |

CODE_03E16E:
    LDA.W $36FA,Y                 ;$03E16E |
    EOR.W #$FFFF                  ;$03E171 |
    INC A                         ;$03E174 |
    STA.W $36FA,Y                 ;$03E175 |
    LDA.W #$0258                  ;$03E178 |
    STA.W $37A2,Y                 ;$03E17B |
    JSL.L CODE_FL_03AC95          ;$03E17E |
    JMP.W CODE_JP_03DFFB          ;$03E182 |
    STZ.W $756B                   ;$03E185 |
    JSL.L CODE_FL_058151          ;$03E188 |
    LDA.W #$3D01                  ;$03E18C |
    LDX.W #$00C4                  ;$03E18F |
    JSL.L SetScriptPointer        ;$03E192 |
    LDA.W #$E19C                  ;$03E196 |
    STA.W Obj_TickCallbackAddr,Y  ;$03E199 |
    JSL.L CODE_FL_03E25F          ;$03E19C |
    JSL.L AS_BeginAltInterpreter  ;$03E1A0 |
    BCS CODE_03E1BC               ;$03E1A4 |
    JSL.L CODE_FL_02DB36          ;$03E1A6 |
    LDX.W #$0014                  ;$03E1AA |
    LDY.W #$0004                  ;$03E1AD |
    JSL.L CODE_FL_03ADE4          ;$03E1B0 |
    JSL.L CODE_FL_03BCCE          ;$03E1B4 |
    JML.L CODE_JL_04830C          ;$03E1B8 |

CODE_03E1BC:
    LDA.W $36EA,Y                 ;$03E1BC |
    BEQ CODE_03E1D0               ;$03E1BF |
    LDA.W $7519,Y                 ;$03E1C1 |
    BEQ CODE_03E1D0               ;$03E1C4 |
    LDA.W #$DC62                  ;$03E1C6 |
    STA.W Obj_TickCallbackAddr,Y  ;$03E1C9 |
    JML.L CODE_JL_04836E          ;$03E1CC |

CODE_03E1D0:
    JML.L CODE_JL_0490FD          ;$03E1D0 |
    JSL.L CODE_FL_03AD1A          ;$03E1D4 |
    LDA.W #$0004                  ;$03E1D8 |
    LDX.W #$001F                  ;$03E1DB |
    JSL.L CODE_FL_009AEB          ;$03E1DE |
    LDA.W #$0007                  ;$03E1E2 |
    JSL.L PlaySFX                 ;$03E1E5 |
    LDY.B $39                     ;$03E1E9 |
    JSL.L CODE_FL_03ACDE          ;$03E1EB |
    LDA.W #$3D0D                  ;$03E1EF |
    LDX.W #$00C4                  ;$03E1F2 |
    JSL.L SetScriptPointer        ;$03E1F5 |
    LDA.W #$E1FF                  ;$03E1F9 |
    STA.W Obj_TickCallbackAddr,Y  ;$03E1FC |
    JSL.L CODE_FL_03E25F          ;$03E1FF |
    JSL.L AS_BeginAltInterpreter  ;$03E203 |
    BCS CODE_03E222               ;$03E207 |
    JSL.L CODE_FL_03A4A4          ;$03E209 |
    JSL.L CODE_FL_03B420          ;$03E20D |
    BEQ CODE_03E219               ;$03E211 |
    BPL CODE_03E22A               ;$03E213 |
    TYX                           ;$03E215 |
    STZ.W $7669,X                 ;$03E216 |

CODE_03E219:
    LDA.W #$0006                  ;$03E219 |
    BCS CODE_03E22D               ;$03E21C |
    JML.L CODE_JL_04830C          ;$03E21E |

CODE_03E222:
    JSL.L CODE_FL_03BD4F          ;$03E222 |
    JML.L CODE_JL_0490FD          ;$03E226 |

CODE_03E22A:
    LDA.W #$0000                  ;$03E22A |

CODE_03E22D:
    JML.L CODE_JL_0490EB          ;$03E22D |

CODE_FL_03E231:
    LDY.B $39                     ;$03E231 |
    LDA.W $36EA,Y                 ;$03E233 |
    BEQ CODE_03E25A               ;$03E236 |
    LDA.W #$0000                  ;$03E238 |
    STA.W $74C1,Y                 ;$03E23B |
    LDA.W #$0000                  ;$03E23E |
    STA.W $7545,Y                 ;$03E241 |
    LDA.W P1_Frame_Gameplay,Y     ;$03E244 |
    AND.W ButtonMap_P2Attack,Y    ;$03E247 |
    BEQ CODE_03E25A               ;$03E24A |
    LDA.W #$0004                  ;$03E24C |
    STA.W $74BD,Y                 ;$03E24F |
    JSL.L CODE_FL_03C2A9          ;$03E252 |
    JML.L CODE_FL_03C028          ;$03E256 |

CODE_03E25A:
    RTL                           ;$03E25A |

CODE_JL_03E25B:
    JML.L CODE_JL_0482AC          ;$03E25B |

CODE_FL_03E25F:
    LDA.B $39                     ;$03E25F |
    LDX.W $7AC1                   ;$03E261 |
    BNE CODE_03E269               ;$03E264 |
    EOR.W #$0006                  ;$03E266 |

CODE_03E269:
    TAX                           ;$03E269 |
    LDY.B $39                     ;$03E26A |
    LDA.W $368E,X                 ;$03E26C |
    STA.W $368E,Y                 ;$03E26F |
    LDA.W P1_Frame_Gameplay,X     ;$03E272 |
    STA.W P1_Frame_Gameplay,Y     ;$03E275 |
    RTL                           ;$03E278 |

CODE_FL_03E279:
    LDY.B $39                     ;$03E279 |
    LDA.W Wheelie_Rider           ;$03E27B |
    BNE CODE_03E281               ;$03E27E |

CODE_03E280:
    RTL                           ;$03E280 |


CODE_03E281:
    LDA.W Obj_Pose,Y              ;$03E281 |
    BMI CODE_03E280               ;$03E284 |
    STA.B WorkRAM_Start           ;$03E286 |
    AND.W #$FFFE                  ;$03E288 |
    ASL A                         ;$03E28B |
    TAX                           ;$03E28C |
    STA.B CompressedDataAddr      ;$03E28D |
    LDA.L UNREACH_C5DF7F,X        ;$03E28F |
    AND.W #$00FF                  ;$03E293 |
    STA.W Obj_ZLayer,Y            ;$03E296 |
    LDA.W Obj_XPosition,Y         ;$03E299 |
    STA.B $2A                     ;$03E29C |
    LDA.W Obj_YPosition,Y         ;$03E29E |
    STA.B $2C                     ;$03E2A1 |
    LDA.W $36FA,Y                 ;$03E2A3 |
    STA.B $28                     ;$03E2A6 |
    TYA                           ;$03E2A8 |
    EOR.W #$0006                  ;$03E2A9 |
    TAY                           ;$03E2AC |
    LDA.W Scratch0                ;$03E2AD |
    ASL A                         ;$03E2B0 |
    TAX                           ;$03E2B1 |
    LDA.L UNREACH_C5DE40,X        ;$03E2B2 |
    STA.W Obj_Pose,Y              ;$03E2B6 |
    LDX.B CompressedDataAddr      ;$03E2B9 |
    LDA.L UNREACH_C5DF7E,X        ;$03E2BB |
    AND.W #$00FF                  ;$03E2BF |
    STA.W Obj_ZLayer,Y            ;$03E2C2 |
    LDA.L UNREACH_C5DF7D,X        ;$03E2C5 |
    AND.W #$00FF                  ;$03E2C9 |
    CMP.W #$0080                  ;$03E2CC |
    BCC CODE_03E2D4               ;$03E2CF |
    ORA.W #$FF00                  ;$03E2D1 |

CODE_03E2D4:
    CLC                           ;$03E2D4 |
    ADC.W $372C                   ;$03E2D5 |
    STA.W Obj_YPosition,Y         ;$03E2D8 |
    STA.W Obj_YPositionMirror,Y   ;$03E2DB |
    LDA.L UNREACH_C5DF7C,X        ;$03E2DE |
    AND.W #$00FF                  ;$03E2E2 |
    CMP.W #$0080                  ;$03E2E5 |
    BCC CODE_03E2ED               ;$03E2E8 |
    ORA.W #$FF00                  ;$03E2EA |

CODE_03E2ED:
    LDX.B $28                     ;$03E2ED |
    BPL CODE_03E2F5               ;$03E2EF |
    EOR.W #$FFFF                  ;$03E2F1 |
    INC A                         ;$03E2F4 |

CODE_03E2F5:
    CLC                           ;$03E2F5 |
    ADC.W $372A                   ;$03E2F6 |
    STA.W Obj_XPosition,Y         ;$03E2F9 |
    STA.W Obj_XPositionMirror,Y   ;$03E2FC |
    LDA.W $3728                   ;$03E2FF |
    STA.W $36FA,Y                 ;$03E302 |
    RTL                           ;$03E305 |

CODE_FL_03E306:
    LDA.W $7491,Y                 ;$03E306 |
    CMP.W #$0000                  ;$03E309 |
    BNE CODE_03E32F               ;$03E30C |
    LDX.W Obj_XPosition,Y         ;$03E30E |
    LDA.W Obj_YPosition,Y         ;$03E311 |
    SEC                           ;$03E314 |
    SBC.W #$0010                  ;$03E315 |
    TAY                           ;$03E318 |
    JSL.L CODE_FL_01C62C          ;$03E319 |
    STY.B WorkRAM_Start           ;$03E31D |
    CPY.W #$0000                  ;$03E31F |
    BEQ CODE_03E32D               ;$03E322 |
    LDY.B $39                     ;$03E324 |
    CLC                           ;$03E326 |
    ADC.W Obj_YPosition,Y         ;$03E327 |
    STA.W Obj_YPosition,Y         ;$03E32A |

CODE_03E32D:
    LDY.B $39                     ;$03E32D |

CODE_03E32F:
    RTL                           ;$03E32F |

CODE_FL_03E330:
    PHY                           ;$03E330 |
    LDA.W Kirby_X_Pos,Y           ;$03E331 |
    STA.W Obj_XPosition,Y         ;$03E334 |
    STA.W Obj_XPositionMirror,Y   ;$03E337 |
    LDX.W Obj_XPosition,Y         ;$03E33A |
    LDA.W Obj_YPosition,Y         ;$03E33D |
    SEC                           ;$03E340 |
    SBC.W #$000C                  ;$03E341 |
    TAY                           ;$03E344 |
    JSL.L CODE_FL_01C62C          ;$03E345 |
    TYX                           ;$03E349 |
    PLY                           ;$03E34A |
    CPX.W #$0000                  ;$03E34B |
    BEQ CODE_03E357               ;$03E34E |
    CLC                           ;$03E350 |
    ADC.W Obj_YPosition,Y         ;$03E351 |
    STA.W Obj_YPosition,Y         ;$03E354 |

CODE_03E357:
    LDY.B $39                     ;$03E357 |
    RTL                           ;$03E359 |

CODE_FL_03E35A:
    JSL.L CODE_FL_03C59F          ;$03E35A |
    BCS CODE_03E396               ;$03E35E |
    LDA.W $756B                   ;$03E360 |
    BNE CODE_03E396               ;$03E363 |
    LDA.W $756D                   ;$03E365 |
    BEQ CODE_03E36E               ;$03E368 |
    DEC.W $756D                   ;$03E36A |
    RTL                           ;$03E36D |

CODE_03E36E:
    LDA.B $39                     ;$03E36E |
    EOR.W #$0006                  ;$03E370 |
    TAX                           ;$03E373 |
    LDA.W $7449,X                 ;$03E374 |
    BNE CODE_03E396               ;$03E377 |
    LDA.W P1_Frame_Gameplay,Y     ;$03E379 |
    AND.W ButtonMap_P2Jump,Y      ;$03E37C |
    BNE CODE_FL_03E397            ;$03E37F |
    LDA.W $7AC1                   ;$03E381 |
    BNE CODE_03E38E               ;$03E384 |
    LDA.W $368E,Y                 ;$03E386 |
    AND.W #$0800                  ;$03E389 |
    BEQ CODE_03E396               ;$03E38C |

CODE_03E38E:
    LDA.W P1_Frame_Gameplay,Y     ;$03E38E |
    AND.W ButtonMap_P2Attack,Y    ;$03E391 |
    BNE CODE_FL_03E397            ;$03E394 |

CODE_03E396:
    RTL                           ;$03E396 |

CODE_FL_03E397:
    JSL.L CODE_FL_03E330          ;$03E397 |
    LDA.W #$0002                  ;$03E39B |
    STA.W Obj_TickCallbackBank,Y  ;$03E39E |
    LDA.W #$83E7                  ;$03E3A1 |
    STA.W Obj_TickCallbackAddr,Y  ;$03E3A4 |
    LDA.B $39                     ;$03E3A7 |
    EOR.W #$0006                  ;$03E3A9 |
    TAX                           ;$03E3AC |
    LDA.W #$0000                  ;$03E3AD |
    STA.W $74C1,X                 ;$03E3B0 |
    SEP #$20                      ;$03E3B3 |
    LDA.B #$04                    ;$03E3B5 |
    STA.W Obj_TickCallbackBank,X  ;$03E3B7 |
    LDA.B #$04                    ;$03E3BA |
    STA.B $9B                     ;$03E3BC |
    REP #$20                      ;$03E3BE |
    LDA.W #$E11A                  ;$03E3C0 |
    STA.B $99                     ;$03E3C3 |
    LDA.W #$F413                  ;$03E3C5 |
    STA.B $9E                     ;$03E3C8 |
    LDA.W #$F429                  ;$03E3CA |
    STA.B $A2                     ;$03E3CD |
    LDY.W #$0000                  ;$03E3CF |
    LDA.B [$99],Y                 ;$03E3D2 |
    STA.W Obj_TickCallbackAddr,X  ;$03E3D4 |
    LDX.W #$003F                  ;$03E3D7 |
    JSL.L CODE_FL_009AEB          ;$03E3DA |
    JSL.L CODE_FL_03D74E          ;$03E3DE |
    STZ.W Wheelie_Rider           ;$03E3E2 |
    PHP                           ;$03E3E5 |
    PLA                           ;$03E3E6 |
    PLA                           ;$03E3E7 |
    JSL.L CODE_FL_059AE3          ;$03E3E8 |
    JSL.L CODE_FL_059B4B          ;$03E3EC |
    JML.L CODE_JP_028DD9          ;$03E3F0 |

CODE_FL_03E3F4:
    LDY.B $39                     ;$03E3F4 |

CODE_JL_03E3F6:
    LDA.W Wheelie_Rider           ;$03E3F6 |
    BEQ CODE_03E458               ;$03E3F9 |
    PHY                           ;$03E3FB |
    JSL.L CODE_FL_03E330          ;$03E3FC |
    PLY                           ;$03E400 |
    TYA                           ;$03E401 |
    EOR.W #$0006                  ;$03E402 |
    TAX                           ;$03E405 |
    LDA.W #$0000                  ;$03E406 |
    STA.W $74C1,X                 ;$03E409 |
    SEP #$20                      ;$03E40C |
    LDA.B #$04                    ;$03E40E |
    STA.B $9B                     ;$03E410 |
    REP #$20                      ;$03E412 |
    LDA.W #$E11A                  ;$03E414 |
    STA.B $99                     ;$03E417 |
    LDA.W #$F413                  ;$03E419 |
    STA.B $9E                     ;$03E41C |
    LDA.W #$F429                  ;$03E41E |
    STA.B $A2                     ;$03E421 |
    LDY.W $7491,X                 ;$03E423 |
    CPY.W #$002A                  ;$03E426 |
    BEQ CODE_03E441               ;$03E429 |
    CPY.W #$002C                  ;$03E42B |
    BEQ CODE_03E441               ;$03E42E |
    LDY.W #$0000                  ;$03E430 |
    LDA.B [$99],Y                 ;$03E433 |
    STA.W Obj_TickCallbackAddr,X  ;$03E435 |
    SEP #$20                      ;$03E438 |
    LDA.B #$04                    ;$03E43A |
    STA.W Obj_TickCallbackBank,X  ;$03E43C |
    REP #$20                      ;$03E43F |

CODE_03E441:
    TXY                           ;$03E441 |
    JSL.L CODE_FL_03D750          ;$03E442 |
    LDX.W #$003F                  ;$03E446 |
    JSL.L CODE_FL_009AEB          ;$03E449 |
    JSL.L CODE_FL_059AE3          ;$03E44D |
    JSL.L CODE_FL_059B4B          ;$03E451 |
    STZ.W Wheelie_Rider           ;$03E455 |

CODE_03E458:
    RTL                           ;$03E458 |

CODE_FL_03E459:
    LDY.B $39                     ;$03E459 |

CODE_JL_03E45B:
    LDA.W #$0000                  ;$03E45B |
    STA.W $74C1,Y                 ;$03E45E |
    SEP #$20                      ;$03E461 |
    LDA.B #$04                    ;$03E463 |
    STA.B $9B                     ;$03E465 |
    REP #$20                      ;$03E467 |
    LDA.W #$E11A                  ;$03E469 |
    STA.B $99                     ;$03E46C |
    LDA.W #$F413                  ;$03E46E |
    STA.B $9E                     ;$03E471 |
    LDA.W #$F429                  ;$03E473 |
    STA.B $A2                     ;$03E476 |
    TYA                           ;$03E478 |
    EOR.W #$0006                  ;$03E479 |
    TAX                           ;$03E47C |
    LDA.W #$83E7                  ;$03E47D |
    STA.W Obj_TickCallbackAddr,X  ;$03E480 |
    LDA.W #$0002                  ;$03E483 |
    STA.W Obj_TickCallbackBank,X  ;$03E486 |
    TXY                           ;$03E489 |
    JSL.L CODE_FL_03D750          ;$03E48A |
    JSL.L CODE_FL_03E330          ;$03E48E |
    LDX.W #$003F                  ;$03E492 |
    JSL.L CODE_FL_009AEB          ;$03E495 |
    STZ.W Wheelie_Rider           ;$03E499 |
    JSL.L CODE_FL_059AE3          ;$03E49C |
    JSL.L CODE_FL_059B4B          ;$03E4A0 |
    RTL                           ;$03E4A4 |

CODE_FL_03E4A5:
    LDA.W Wheelie_Rider           ;$03E4A5 |
    BEQ CODE_03E4F3               ;$03E4A8 |
    LDA.B $39                     ;$03E4AA |
    EOR.W #$0006                  ;$03E4AC |
    TAX                           ;$03E4AF |
    LDA.W #$83E7                  ;$03E4B0 |
    STA.W Obj_TickCallbackAddr,X  ;$03E4B3 |
    LDA.W #$0002                  ;$03E4B6 |
    STA.W Obj_TickCallbackBank,X  ;$03E4B9 |
    TXY                           ;$03E4BC |
    JSL.L CODE_FL_03D750          ;$03E4BD |
    JSL.L CODE_FL_03E330          ;$03E4C1 |
    LDX.W #$003F                  ;$03E4C5 |
    JSL.L CODE_FL_009AEB          ;$03E4C8 |
    LDA.W #$0000                  ;$03E4CC |
    STA.W $74C1,Y                 ;$03E4CF |
    SEP #$20                      ;$03E4D2 |
    LDA.B #$04                    ;$03E4D4 |
    STA.B $9B                     ;$03E4D6 |
    STA.W Obj_TickCallbackBank,Y  ;$03E4D8 |
    REP #$20                      ;$03E4DB |
    LDA.W #$E11A                  ;$03E4DD |
    STA.B $99                     ;$03E4E0 |
    LDA.W #$F413                  ;$03E4E2 |
    STA.B $9E                     ;$03E4E5 |
    LDA.W #$F429                  ;$03E4E7 |
    STA.B $A2                     ;$03E4EA |
    STZ.W Wheelie_Rider           ;$03E4EC |
    JSL.L CODE_FL_059AE3          ;$03E4EF |

CODE_03E4F3:
    RTL                           ;$03E4F3 |

CODE_FL_03E4F4:
    LDA.B $39                     ;$03E4F4 |
    LDX.W $7AC1                   ;$03E4F6 |
    BNE CODE_03E4FE               ;$03E4F9 |
    EOR.W #$0006                  ;$03E4FB |

CODE_03E4FE:
    TAY                           ;$03E4FE |
    TAX                           ;$03E4FF |
    LDA.W $368E,Y                 ;$03E500 |
    BIT.W ButtonMap_P2MoveLR,X    ;$03E503 |
    BNE CODE_03E54E               ;$03E506 |
    AND.W P2_CurrentXDirectionalInput,Y;$03E508 |
    BEQ CODE_03E54E               ;$03E50B |
    STA.B WorkRAM_Start           ;$03E50D |
    XBA                           ;$03E50F |
    TAX                           ;$03E510 |
    LDA.L DATA8_03AFE9,X          ;$03E511 |
    PHP                           ;$03E515 |
    LDX.B WorkRAM_Start           ;$03E516 |
    LDA.W #$0028                  ;$03E518 |
    JSL.L CODE_FL_03EBCB          ;$03E51B |
    LDY.W #$0002                  ;$03E51F |
    BCC CODE_03E527               ;$03E522 |
    LDY.W #$0004                  ;$03E524 |

CODE_03E527:
    LDX.W #$0001                  ;$03E527 |
    LDA.W #$0002                  ;$03E52A |
    PLP                           ;$03E52D |
    BPL CODE_03E536               ;$03E52E |
    LDX.W #$FFFF                  ;$03E530 |
    LDA.W #$0004                  ;$03E533 |

CODE_03E536:
    PHY                           ;$03E536 |
    LDY.B $39                     ;$03E537 |
    STA.W $76C7,Y                 ;$03E539 |
    LDA.W #$0000                  ;$03E53C |
    STA.W $76CB,Y                 ;$03E53F |
    TXA                           ;$03E542 |
    JSL.L CODE_FL_03B54A          ;$03E543 |
    PLY                           ;$03E547 |
    BCS CODE_03E54E               ;$03E548 |
    JML.L CODE_JL_03E25B          ;$03E54A |

CODE_03E54E:
    RTL                           ;$03E54E |

CODE_FL_03E54F:
    LDA.B $39                     ;$03E54F |
    LDX.W $7AC1                   ;$03E551 |
    BNE CODE_03E559               ;$03E554 |
    EOR.W #$0006                  ;$03E556 |

CODE_03E559:
    TAY                           ;$03E559 |
    TAX                           ;$03E55A |
    LDA.W $368E,X                 ;$03E55B |
    BIT.W ButtonMap_P2MoveLR,X    ;$03E55E |
    BNE CODE_03E580               ;$03E561 |
    AND.W P2_CurrentXDirectionalInput,X;$03E563 |
    BEQ CODE_03E579               ;$03E566 |
    TAX                           ;$03E568 |
    LDA.W #$0028                  ;$03E569 |
    JSL.L CODE_FL_03EBCB          ;$03E56C |
    BCC CODE_03E58B               ;$03E570 |
    LDY.W #$0004                  ;$03E572 |
    JML.L CODE_JL_03E25B          ;$03E575 |

CODE_03E579:
    LDY.W #$0006                  ;$03E579 |
    JML.L CODE_JL_03E25B          ;$03E57C |

CODE_03E580:
    LDA.B $A2,X                   ;$03E580 |
    BNE CODE_03E59B               ;$03E582 |
    LDY.W #$0000                  ;$03E584 |
    JML.L CODE_JL_03E25B          ;$03E587 |

CODE_03E58B:
    LDA.W $7489,Y                 ;$03E58B |
    BEQ CODE_03E59B               ;$03E58E |
    CMP.W $7485,Y                 ;$03E590 |
    BEQ CODE_03E59B               ;$03E593 |
    TYX                           ;$03E595 |
    STZ.B $A2,X                   ;$03E596 |
    STZ.W $74C9,X                 ;$03E598 |

CODE_03E59B:
    RTL                           ;$03E59B |

CODE_FL_03E59C:
    LDA.B $39                     ;$03E59C |
    LDX.W $7AC1                   ;$03E59E |
    BNE CODE_03E5A6               ;$03E5A1 |
    EOR.W #$0006                  ;$03E5A3 |

CODE_03E5A6:
    TAY                           ;$03E5A6 |
    TAX                           ;$03E5A7 |
    LDA.W $368E,Y                 ;$03E5A8 |
    BIT.W ButtonMap_P2MoveLR,X    ;$03E5AB |
    BNE CODE_03E5CF               ;$03E5AE |
    AND.W P2_CurrentXDirectionalInput,Y;$03E5B0 |
    BEQ CODE_03E5C8               ;$03E5B3 |
    LDA.W $7489,Y                 ;$03E5B5 |
    BEQ CODE_03E5D6               ;$03E5B8 |
    CMP.W $7485,Y                 ;$03E5BA |
    BEQ CODE_03E5D6               ;$03E5BD |
    LDA.W $36FA,Y                 ;$03E5BF |
    EOR.W #$8000                  ;$03E5C2 |
    STA.W $36FA,Y                 ;$03E5C5 |

CODE_03E5C8:
    LDY.W #$0006                  ;$03E5C8 |
    JML.L CODE_JL_03E25B          ;$03E5CB |

CODE_03E5CF:
    LDY.W #$0002                  ;$03E5CF |
    JML.L CODE_JL_03E25B          ;$03E5D2 |

CODE_03E5D6:
    RTL                           ;$03E5D6 |

CODE_FL_03E5D7:
    LDA.B $39                     ;$03E5D7 |
    LDX.W $7AC1                   ;$03E5D9 |
    BNE CODE_03E5E1               ;$03E5DC |
    EOR.W #$0006                  ;$03E5DE |

CODE_03E5E1:
    TAY                           ;$03E5E1 |
    LDA.W $368E,Y                 ;$03E5E2 |
    AND.W P2_CurrentXDirectionalInput,Y;$03E5E5 |
    BEQ CODE_03E623               ;$03E5E8 |
    TAX                           ;$03E5EA |
    LDA.W $7495,Y                 ;$03E5EB |
    CMP.W #$0004                  ;$03E5EE |
    BNE CODE_03E611               ;$03E5F1 |
    LDA.W $7485,Y                 ;$03E5F3 |
    CMP.W $36FA,Y                 ;$03E5F6 |
    BEQ CODE_03E60A               ;$03E5F9 |
    LDA.W #$0028                  ;$03E5FB |
    JSL.L CODE_FL_03EBCB          ;$03E5FE |
    LDY.B $39                     ;$03E602 |
    BCC CODE_03E623               ;$03E604 |
    JSL.L CODE_FL_03ACE9          ;$03E606 |

CODE_03E60A:
    LDY.W #$0004                  ;$03E60A |
    JML.L CODE_JL_03E25B          ;$03E60D |

CODE_03E611:
    LDA.W #$0028                  ;$03E611 |
    JSL.L CODE_FL_03EBCB          ;$03E614 |
    LDY.B $39                     ;$03E618 |
    BCS CODE_03E60A               ;$03E61A |
    LDY.W #$0002                  ;$03E61C |
    JML.L CODE_JL_03E25B          ;$03E61F |

CODE_03E623:
    LDX.B $39                     ;$03E623 |
    LDA.B $A2,X                   ;$03E625 |
    BNE CODE_03E630               ;$03E627 |
    LDY.W #$0000                  ;$03E629 |
    JML.L CODE_JL_03E25B          ;$03E62C |

CODE_03E630:
    RTL                           ;$03E630 |

CODE_FL_03E631:
    LDA.W $756B                   ;$03E631 |
    BEQ CODE_03E637               ;$03E634 |
    RTL                           ;$03E636 |

CODE_03E637:
    LDA.W $7AC1                   ;$03E637 |
    BEQ CODE_03E682               ;$03E63A |
    LDA.W P1_Frame_Gameplay,Y     ;$03E63C |
    AND.W ButtonMap_P2Shield,Y    ;$03E63F |
    BEQ CODE_03E682               ;$03E642 |
    LDA.W #$0039                  ;$03E644 |
    STA.W ObjVar3_Temp            ;$03E647 |
    LDX.B $39                     ;$03E64A |
    LDY.W Obj_YPosition,X         ;$03E64C |
    LDA.W $368E,X                 ;$03E64F |
    AND.W #$0F00                  ;$03E652 |
    XBA                           ;$03E655 |
    STA.W ObjVar0_Temp            ;$03E656 |
    LDA.W $36FA,X                 ;$03E659 |
    STA.W ObjVar1_Temp            ;$03E65C |
    STX.W ObjVar2_Temp            ;$03E65F |
    LDA.W ObjVar3_Temp            ;$03E662 |
    ASL A                         ;$03E665 |
    STA.W ObjVar4_Temp            ;$03E666 |
    LDA.W #$0006                  ;$03E669 |
    STA.W ObjSlotMinimum          ;$03E66C |
    LDA.W #$000A                  ;$03E66F |
    STA.W ObjSlotMaximum          ;$03E672 |
    LDA.W Obj_XPosition,X         ;$03E675 |
    TAX                           ;$03E678 |
    LDA.W #$0005                  ;$03E679 |
    JSL.L CreateNewObject         ;$03E67C |
    BCS CODE_03E682               ;$03E680 |

CODE_03E682:
    RTL                           ;$03E682 |

CODE_FL_03E683:
    LDY.B $39                     ;$03E683 |
    LDA.B $39                     ;$03E685 |
    EOR.W #$0006                  ;$03E687 |
    STA.B $2A                     ;$03E68A |
    LDX.W $7491,Y                 ;$03E68C |
    JMP.W (DATA8_03E692,X)        ;$03E68F |

DATA8_03E692:
    db $DA,$E6,$DA,$E6,$CA,$E6,$DA,$E6;$03E692 |
    db $D3,$E6,$DA,$E6,$E3,$E6,$DA,$E6;$03E69A |
    db $DA,$E6,$DA,$E6,$EC,$E6,$EC,$E6;$03E6A2 |
    db $DA,$E6,$EC,$E6,$EC,$E6,$EC,$E6;$03E6AA |
    db $EC,$E6,$EC,$E6,$EC,$E6,$EC,$E6;$03E6B2 |
    db $E3,$E6,$E3,$E6,$E3,$E6,$EC,$E6;$03E6BA |
    db $DA,$E6,$EC,$E6,$E3,$E6,$EC,$E6;$03E6C2 |
    LDX.B $2A                     ;$03E6CA |
    LDA.W #$0000                  ;$03E6CC |
    STA.W $35E3,X                 ;$03E6CF |
    RTL                           ;$03E6D2 |
    LDX.B $2A                     ;$03E6D3 |
    JSL.L CODE_FL_03E6EE          ;$03E6D5 |
    RTL                           ;$03E6D9 |
    LDX.B $2A                     ;$03E6DA |
    LDA.W $35E3,Y                 ;$03E6DC |
    STA.W $35E3,X                 ;$03E6DF |
    RTL                           ;$03E6E2 |
    LDX.B $2A                     ;$03E6E3 |
    LDA.W $35E3,Y                 ;$03E6E5 |
    STA.W $35E3,X                 ;$03E6E8 |
    RTL                           ;$03E6EB |

CODE_03E6EC:
    BRA CODE_03E6EC               ;$03E6EC |	Intentionally hang the game?

CODE_FL_03E6EE:
    LDA.B $39                     ;$03E6EE |
    TAY                           ;$03E6F0 |
    EOR.W #$0006                  ;$03E6F1 |
    TAX                           ;$03E6F4 |
    LDA.W $35E3,Y                 ;$03E6F5 |
    STA.W $35E3,X                 ;$03E6F8 |
    LDA.W $759B,Y                 ;$03E6FB |
    STA.W $759B,X                 ;$03E6FE |
    LDA.W $759F,Y                 ;$03E701 |
    STA.W $759F,X                 ;$03E704 |
    LDA.W $75A3,Y                 ;$03E707 |
    STA.W $75A3,X                 ;$03E70A |
    LDA.W Helper_Inv_Flash,Y      ;$03E70D |
    STA.W Helper_Inv_Flash,X      ;$03E710 |
    LDA.W $75B7,Y                 ;$03E713 |
    STA.W $75B7,X                 ;$03E716 |
    LDA.W $75BB,Y                 ;$03E719 |
    STA.W $75BB,X                 ;$03E71C |
    RTL                           ;$03E71F |

CODE_FL_03E720:
    TYA                           ;$03E720 |
    EOR.W #$0006                  ;$03E721 |
    TAX                           ;$03E724 |
    LDA.W $368E,Y                 ;$03E725 |
    AND.W ButtonMap_P2MoveLR,Y    ;$03E728 |
    STA.W $36E2,Y                 ;$03E72B |
    BEQ CODE_03E738               ;$03E72E |
    LDA.W #$0000                  ;$03E730 |
    STA.W $35E3,X                 ;$03E733 |
    SEC                           ;$03E736 |
    RTL                           ;$03E737 |

CODE_03E738:
    LDA.W $35E3,Y                 ;$03E738 |
    STA.W $35E3,X                 ;$03E73B |
    CLC                           ;$03E73E |
    RTL                           ;$03E73F |

CODE_FL_03E740:
    LDY.B $39                     ;$03E740 |
    TYA                           ;$03E742 |
    EOR.W #$0006                  ;$03E743 |
    TAX                           ;$03E746 |
    LDA.W $7439,Y                 ;$03E747 |
    STA.W $7439,X                 ;$03E74A |
    LDA.W $743D,Y                 ;$03E74D |
    STA.W $743D,X                 ;$03E750 |
    LDA.W $7441,Y                 ;$03E753 |
    STA.W $7441,X                 ;$03E756 |
    LDA.W $7445,Y                 ;$03E759 |
    STA.W $7445,X                 ;$03E75C |
    LDA.W $35EF,X                 ;$03E75F |
    CMP.W #$000A                  ;$03E762 |
    BNE CODE_03E76C               ;$03E765 |
    LDA.W Helper_Invincible,X     ;$03E767 |
    BNE CODE_03E772               ;$03E76A |

CODE_03E76C:
    LDA.W $35DF,Y                 ;$03E76C |
    STA.W $35DF,X                 ;$03E76F |

CODE_03E772:
    RTL                           ;$03E772 |
    RTL                           ;$03E773 |
    STA.B WorkRAM_Start           ;$03E774 |
    LDA.W $74CD,Y                 ;$03E776 |
    SEP #$20                      ;$03E779 |
    DEC A                         ;$03E77B |
    REP #$20                      ;$03E77C |
    BNE CODE_03E7B5               ;$03E77E |
    STX.B SNES_WaitForCommand_waitForMessage;$03E780 |
    TYX                           ;$03E782 |
    XBA                           ;$03E783 |
    TAY                           ;$03E784 |
    LDA.W #$00C4                  ;$03E785 |
    STA.B $16                     ;$03E788 |
    LDA.B [SNES_WaitForCommand_waitForMessage],Y;$03E78A |
    BNE CODE_03E791               ;$03E78C |
    TAY                           ;$03E78E |
    LDA.B [SNES_WaitForCommand_waitForMessage],Y;$03E78F |

CODE_03E791:
    PHA                           ;$03E791 |
    AND.W #$03FF                  ;$03E792 |
    CMP.W #$03FF                  ;$03E795 |
    BNE CODE_03E79F               ;$03E798 |
    LDA.W #$FFFF                  ;$03E79A |
    BMI CODE_03E7A2               ;$03E79D |

CODE_03E79F:
    CLC                           ;$03E79F |
    ADC.B WorkRAM_Start           ;$03E7A0 |

CODE_03E7A2:
    STA.W Obj_Pose,X              ;$03E7A2 |
    INY                           ;$03E7A5 |
    INY                           ;$03E7A6 |
    TYA                           ;$03E7A7 |
    XBA                           ;$03E7A8 |
    STA.B WorkRAM_Start           ;$03E7A9 |
    PLA                           ;$03E7AB |
    XBA                           ;$03E7AC |
    AND.W #$00FC                  ;$03E7AD |
    LSR A                         ;$03E7B0 |
    LSR A                         ;$03E7B1 |
    ADC.B WorkRAM_Start           ;$03E7B2 |
    TXY                           ;$03E7B4 |

CODE_03E7B5:
    STA.W $74CD,Y                 ;$03E7B5 |
    RTL                           ;$03E7B8 |
    RTL                           ;$03E7B9 |
    STA.B WorkRAM_Start           ;$03E7BA |
    LDA.W $74CD,Y                 ;$03E7BC |
    SEP #$20                      ;$03E7BF |
    DEC A                         ;$03E7C1 |
    REP #$20                      ;$03E7C2 |
    BNE CODE_03E7F8               ;$03E7C4 |
    STX.B SNES_WaitForCommand_waitForMessage;$03E7C6 |
    TYX                           ;$03E7C8 |
    XBA                           ;$03E7C9 |
    TAY                           ;$03E7CA |
    LDA.W #$00C4                  ;$03E7CB |
    STA.B $16                     ;$03E7CE |
    LDA.B [SNES_WaitForCommand_waitForMessage],Y;$03E7D0 |
    BEQ CODE_03E800               ;$03E7D2 |
    PHA                           ;$03E7D4 |
    AND.W #$03FF                  ;$03E7D5 |
    CMP.W #$03FF                  ;$03E7D8 |
    BNE CODE_03E7E2               ;$03E7DB |
    LDA.W #$FFFF                  ;$03E7DD |
    BMI CODE_03E7E5               ;$03E7E0 |

CODE_03E7E2:
    CLC                           ;$03E7E2 |
    ADC.B WorkRAM_Start           ;$03E7E3 |

CODE_03E7E5:
    STA.W Obj_Pose,X              ;$03E7E5 |
    INY                           ;$03E7E8 |
    INY                           ;$03E7E9 |
    TYA                           ;$03E7EA |
    XBA                           ;$03E7EB |
    STA.B WorkRAM_Start           ;$03E7EC |
    PLA                           ;$03E7EE |
    XBA                           ;$03E7EF |
    AND.W #$00FC                  ;$03E7F0 |
    LSR A                         ;$03E7F3 |
    LSR A                         ;$03E7F4 |
    ADC.B WorkRAM_Start           ;$03E7F5 |
    TXY                           ;$03E7F7 |

CODE_03E7F8:
    STA.W $74CD,Y                 ;$03E7F8 |
    LDX.W #$FFFF                  ;$03E7FB |
    CLC                           ;$03E7FE |
    RTL                           ;$03E7FF |

CODE_03E800:
    TXY                           ;$03E800 |
    SEC                           ;$03E801 |
    RTL                           ;$03E802 |
    LDA.W $74D1                   ;$03E803 |
    SEP #$20                      ;$03E806 |
    DEC A                         ;$03E808 |
    REP #$20                      ;$03E809 |
    BNE CODE_03E83C               ;$03E80B |
    STY.B WorkRAM_Start           ;$03E80D |
    XBA                           ;$03E80F |
    TAY                           ;$03E810 |
    LDA.L UNREACH_C4152C,X        ;$03E811 |
    STA.B SNES_WaitForCommand_waitForMessage;$03E815 |
    LDA.W #$00C4                  ;$03E817 |
    STA.B $16                     ;$03E81A |
    LDA.B [SNES_WaitForCommand_waitForMessage],Y;$03E81C |
    BNE CODE_03E823               ;$03E81E |
    TAY                           ;$03E820 |
    LDA.B [SNES_WaitForCommand_waitForMessage],Y;$03E821 |

CODE_03E823:
    TAX                           ;$03E823 |
    AND.W #$03FF                  ;$03E824 |
    CLC                           ;$03E827 |
    ADC.B WorkRAM_Start           ;$03E828 |
    STA.W $643A                   ;$03E82A |
    INY                           ;$03E82D |
    INY                           ;$03E82E |
    TYA                           ;$03E82F |
    XBA                           ;$03E830 |
    STA.B $04                     ;$03E831 |
    TXA                           ;$03E833 |
    XBA                           ;$03E834 |
    AND.W #$00FC                  ;$03E835 |
    LSR A                         ;$03E838 |
    LSR A                         ;$03E839 |
    ORA.B $04                     ;$03E83A |

CODE_03E83C:
    STA.W $74D1                   ;$03E83C |
    RTL                           ;$03E83F |
    LDA.W $74D1                   ;$03E840 |
    SEP #$20                      ;$03E843 |
    DEC A                         ;$03E845 |
    REP #$20                      ;$03E846 |
    BNE CODE_03E87F               ;$03E848 |
    STY.B WorkRAM_Start           ;$03E84A |
    XBA                           ;$03E84C |
    TAY                           ;$03E84D |
    LDA.L UNREACH_C4152E,X        ;$03E84E |
    STA.B SNES_WaitForCommand_waitForMessage;$03E852 |
    LDA.W #$00C4                  ;$03E854 |
    STA.B $16                     ;$03E857 |
    CPY.W #$0004                  ;$03E859 |
    BCS CODE_03E864               ;$03E85C |
    LDY.W #$0000                  ;$03E85E |
    LDA.B [SNES_WaitForCommand_waitForMessage],Y;$03E861 |
    TAY                           ;$03E863 |

CODE_03E864:
    DEY                           ;$03E864 |
    DEY                           ;$03E865 |
    LDA.B [SNES_WaitForCommand_waitForMessage],Y;$03E866 |
    TAX                           ;$03E868 |
    AND.W #$03FF                  ;$03E869 |
    CLC                           ;$03E86C |
    ADC.B WorkRAM_Start           ;$03E86D |
    STA.W $643A                   ;$03E86F |
    TYA                           ;$03E872 |
    XBA                           ;$03E873 |
    STA.B $04                     ;$03E874 |
    TXA                           ;$03E876 |
    XBA                           ;$03E877 |
    AND.W #$00FC                  ;$03E878 |
    LSR A                         ;$03E87B |
    LSR A                         ;$03E87C |
    ADC.B $04                     ;$03E87D |

CODE_03E87F:
    STA.W $74D1                   ;$03E87F |
    RTL                           ;$03E882 |

CODE_FL_03E883:
    STX.B $2A                     ;$03E883 |
    STY.B $2C                     ;$03E885 |
    LDY.B $39                     ;$03E887 |
    DEX                           ;$03E889 |
    BMI CODE_03E8A1               ;$03E88A |
    LDA.W Obj_XPosition,Y         ;$03E88C |
    SEC                           ;$03E88F |
    SBC.W Screen_EnemyPosX        ;$03E890 |
    SEC                           ;$03E893 |
    SBC.W #$0080                  ;$03E894 |
    BPL CODE_03E89D               ;$03E897 |
    EOR.W #$FFFF                  ;$03E899 |
    INC A                         ;$03E89C |

CODE_03E89D:
    CMP.B $2A                     ;$03E89D |
    BCS CODE_03E8BA               ;$03E89F |

CODE_03E8A1:
    LDX.B $2C                     ;$03E8A1 |
    DEX                           ;$03E8A3 |
    CLC                           ;$03E8A4 |
    BMI CODE_03E8BA               ;$03E8A5 |
    LDA.W Obj_YPosition,Y         ;$03E8A7 |
    SEC                           ;$03E8AA |
    SBC.W Screen_EnemyPosY        ;$03E8AB |
    SEC                           ;$03E8AE |
    SBC.W #$0060                  ;$03E8AF |
    BPL CODE_03E8B8               ;$03E8B2 |
    EOR.W #$FFFF                  ;$03E8B4 |
    INC A                         ;$03E8B7 |

CODE_03E8B8:
    CMP.B $2C                     ;$03E8B8 |

CODE_03E8BA:
    RTL                           ;$03E8BA |

CODE_FL_03E8BB:
    LDX.W $7545,Y                 ;$03E8BB |
    LDA.L DATA8_03E8DA,X          ;$03E8BE |
    AND.W #$00FF                  ;$03E8C2 |
    TAX                           ;$03E8C5 |
    LDA.L DATA8_03E8E7,X          ;$03E8C6 |
    STA.W Obj_YSpeed,Y            ;$03E8CA |
    LDA.W $7545,Y                 ;$03E8CD |
    INC A                         ;$03E8D0 |
    CMP.W #$000C                  ;$03E8D1 |
    BCS CODE_03E8D9               ;$03E8D4 |
    STA.W $7545,Y                 ;$03E8D6 |

CODE_03E8D9:
    RTL                           ;$03E8D9 |

DATA8_03E8DA:
    db $00,$00,$00,$00,$00,$00,$02,$02;$03E8DA |
    db $02,$02,$02,$02,$04        ;$03E8E2 |

DATA8_03E8E7:
    db $40,$FD,$60,$FD,$80,$FD    ;$03E8E7 |

CODE_FL_03E8ED:
    LDY.B $39                     ;$03E8ED |
    LDA.W $75CB,Y                 ;$03E8EF |
    BNE CODE_03E919               ;$03E8F2 |
    JSL.L CODE_FL_03EDB6          ;$03E8F4 |
    BCS CODE_03E913               ;$03E8F8 |
    LDA.W AbilityTable,Y          ;$03E8FA |
    ASL A                         ;$03E8FD |
    TAX                           ;$03E8FE |
    LDA.L DATA8_C41080,X          ;$03E8FF |
    BEQ CODE_03E90A               ;$03E903 |
    TAX                           ;$03E905 |
    JML.L CODE_FL_03960B          ;$03E906 |

CODE_03E90A:
    LDA.L DATA8_C40F22,X          ;$03E90A |
    TAX                           ;$03E90E |
    JML.L CODE_FL_039590          ;$03E90F |

CODE_03E913:
    LDA.W #$0036                  ;$03E913 |
    STA.W Obj_Pose,Y              ;$03E916 |

CODE_03E919:
    RTL                           ;$03E919 |

CODE_FL_03E91A:
    LDY.B $39                     ;$03E91A |
    LDA.W $75CB,Y                 ;$03E91C |
    BNE CODE_03E94D               ;$03E91F |
    JSL.L CODE_FL_03EDB6          ;$03E921 |
    BCS CODE_03E947               ;$03E925 |
    LDA.W AbilityTable,Y          ;$03E927 |
    ASL A                         ;$03E92A |
    TAX                           ;$03E92B |
    LDA.W Obj_VAR2,Y              ;$03E92C |
    BEQ CODE_03E93E               ;$03E92F |
    DEC A                         ;$03E931 |
    STA.W Obj_VAR2,Y              ;$03E932 |
    LDA.L DATA8_C410CE,X          ;$03E935 |
    TAX                           ;$03E939 |
    JML.L CODE_FL_03960B          ;$03E93A |

CODE_03E93E:
    LDA.L UNREACH_C410A8,X        ;$03E93E |
    TAX                           ;$03E942 |
    JML.L CODE_FL_03960B          ;$03E943 |

CODE_03E947:
    LDA.W #$0036                  ;$03E947 |
    STA.W Obj_Pose,Y              ;$03E94A |

CODE_03E94D:
    RTL                           ;$03E94D |

CODE_FL_03E94E:
    LDY.B $39                     ;$03E94E |
    LDA.W $75CB,Y                 ;$03E950 |
    BNE CODE_03E963               ;$03E953 |
    LDA.W AbilityTable,Y          ;$03E955 |
    ASL A                         ;$03E958 |
    TAX                           ;$03E959 |
    LDA.L DATA8_C410CE,X          ;$03E95A |
    TAX                           ;$03E95E |
    JML.L CODE_FL_03960B          ;$03E95F |

CODE_03E963:
    RTL                           ;$03E963 |

CODE_FL_03E964:
    LDY.B $39                     ;$03E964 |
    LDA.W $75CB,Y                 ;$03E966 |
    BNE CODE_03E971               ;$03E969 |
    LDA.W #$0048                  ;$03E96B |
    STA.W Obj_Pose,Y              ;$03E96E |

CODE_03E971:
    RTL                           ;$03E971 |

CODE_FL_03E972:
    LDY.B $39                     ;$03E972 |
    LDA.W $75CB,Y                 ;$03E974 |
    BNE CODE_03E985               ;$03E977 |
    LDA.W AbilityTable,Y          ;$03E979 |
    ASL A                         ;$03E97C |
    TAX                           ;$03E97D |
    LDA.L DATA8_C40F48,X          ;$03E97E |
    STA.W Obj_Pose,Y              ;$03E982 |

CODE_03E985:
    RTL                           ;$03E985 |

CODE_FL_03E986:
    LDY.B $39                     ;$03E986 |
    LDA.W $75CB,Y                 ;$03E988 |
    BNE CODE_03E999               ;$03E98B |
    LDA.W AbilityTable,Y          ;$03E98D |
    ASL A                         ;$03E990 |
    TAX                           ;$03E991 |
    LDA.L DATA8_C40F94,X          ;$03E992 |
    STA.W Obj_Pose,Y              ;$03E996 |

CODE_03E999:
    RTL                           ;$03E999 |

CODE_FL_03E99A:
    LDA.W AbilityTable,Y          ;$03E99A |
    ASL A                         ;$03E99D |
    TAX                           ;$03E99E |
    LDA.L DATA8_C40F6E,X          ;$03E99F |
    STA.W Obj_Pose,Y              ;$03E9A3 |
    LDA.L DATA16_C4E277,X         ;$03E9A6 |
    STA.W Obj_YSpeed,Y            ;$03E9AA |
    RTL                           ;$03E9AD |

CODE_FL_03E9AE:
    LDA.W AbilityTable,Y          ;$03E9AE |
    ASL A                         ;$03E9B1 |
    TAX                           ;$03E9B2 |
    LDA.L DATA8_C40FBA,X          ;$03E9B3 |
    STA.W Obj_Pose,Y              ;$03E9B7 |
    RTL                           ;$03E9BA |

CODE_FL_03E9BB:
    LDA.W Shooting_State          ;$03E9BB |
    BNE CODE_03E9CC               ;$03E9BE |
    LDA.W AbilityTable,Y          ;$03E9C0 |
    ASL A                         ;$03E9C3 |
    TAX                           ;$03E9C4 |
    LDA.L UNREACH_C40FE0,X        ;$03E9C5 |
    STA.W Obj_Pose,Y              ;$03E9C9 |

CODE_03E9CC:
    RTL                           ;$03E9CC |
    LDA.W AbilityTable,Y          ;$03E9CD |
    ASL A                         ;$03E9D0 |
    TAX                           ;$03E9D1 |
    LDA.L DATA8_C41006,X          ;$03E9D2 |
    STA.W Obj_Pose,Y              ;$03E9D6 |
    LDA.W AbilityTable,Y          ;$03E9D9 |
    SEC                           ;$03E9DC |
    SBC.W $000C                   ;$03E9DD |
    CLC                           ;$03E9E0 |
    BEQ CODE_03E9E4               ;$03E9E1 |
    SEC                           ;$03E9E3 |

CODE_03E9E4:
    RTL                           ;$03E9E4 |
    LDA.W AbilityTable,Y          ;$03E9E5 |
    ASL A                         ;$03E9E8 |
    TAX                           ;$03E9E9 |
    LDA.L LOOSE_OP_03E9F6,X       ;$03E9EA |
    STA.W Obj_Pose,Y              ;$03E9EE |
    LDA.W #$B5B9                  ;$03E9F1 |
    STA.W Obj_DrawCallback,Y      ;$03E9F4 |
    RTL                           ;$03E9F7 |
    db $6C,$00,$22,$00,$66,$00,$74,$00;$03E9F8 |
    db $00,$00,$08,$00,$1C,$00,$12,$00;$03EA00 |
    db $14,$00,$1A,$00,$02,$00,$14,$00;$03EA08 |
    db $50,$00,$14,$00,$32,$00,$90,$00;$03EA10 |
    db $9A,$00,$4E,$00,$92,$00    ;$03EA18 |

CODE_FL_03EA1E:
    LDY.B $39                     ;$03EA1E |
    LDA.W Wheelie_Rider           ;$03EA20 |
    BEQ CODE_03EA59               ;$03EA23 |
    LDA.W $36CE,Y                 ;$03EA25 |
    CMP.W #$0001                  ;$03EA28 |
    BNE CODE_03EA59               ;$03EA2B |
    LDA.W $36D2,Y                 ;$03EA2D |
    BPL CODE_03EA36               ;$03EA30 |
    EOR.W #$FFFF                  ;$03EA32 |
    INC A                         ;$03EA35 |

CODE_03EA36:
    CMP.W #$000A                  ;$03EA36 |
    BCS CODE_03EA59               ;$03EA39 |
    LDA.W $7491,Y                 ;$03EA3B |
    CMP.W #$003C                  ;$03EA3E |
    BEQ CODE_03EA59               ;$03EA41 |
    LDA.W $368E,Y                 ;$03EA43 |
    AND.W #$0800                  ;$03EA46 |
    BEQ CODE_03EA59               ;$03EA49 |
    LDA.W #$0003                  ;$03EA4B |
    STA.W Obj_TickCallbackBank,Y  ;$03EA4E |
    LDA.W #$DF31                  ;$03EA51 |
    STA.W Obj_TickCallbackAddr,Y  ;$03EA54 |
    SEC                           ;$03EA57 |
    RTL                           ;$03EA58 |

CODE_03EA59:
    CLC                           ;$03EA59 |
    RTL                           ;$03EA5A |

CODE_FL_03EA5B:
    TYX                           ;$03EA5B |
    LDA.W Shooting_State          ;$03EA5C |
    BNE CODE_03EA74               ;$03EA5F |
    LDA.W P1_Frame_Gameplay,X     ;$03EA61 |
    AND.W ButtonMap_P2Jump,X      ;$03EA64 |
    BEQ CODE_03EA74               ;$03EA67 |
    DEC.W Obj_VAR3,X              ;$03EA69 |
    BMI CODE_03EA83               ;$03EA6C |
    LDA.W #$003C                  ;$03EA6E |
    STA.W Obj_VAR4,X              ;$03EA71 |

CODE_03EA74:
    DEC.W Obj_VAR4,X              ;$03EA74 |
    BEQ CODE_03EA7B               ;$03EA77 |
    CLC                           ;$03EA79 |
    RTL                           ;$03EA7A |

CODE_03EA7B:
    LDA.W #$8D5F                  ;$03EA7B |
    STA.W Obj_TickCallbackAddr,Y  ;$03EA7E |
    SEC                           ;$03EA81 |
    RTL                           ;$03EA82 |

CODE_03EA83:
    LDA.W $75CB,Y                 ;$03EA83 |
    BNE CODE_03EA90               ;$03EA86 |
    LDA.W #$8ECC                  ;$03EA88 |
    STA.W Obj_TickCallbackAddr,Y  ;$03EA8B |
    SEC                           ;$03EA8E |
    RTL                           ;$03EA8F |

CODE_03EA90:
    LDA.W #$8F36                  ;$03EA90 |
    STA.W Obj_TickCallbackAddr,Y  ;$03EA93 |
    SEC                           ;$03EA96 |
    RTL                           ;$03EA97 |

CODE_FL_03EA98:
    LDX.W AbilityTable,Y          ;$03EA98 |
    LDA.L PTR16_C4DEF3,X          ;$03EA9B |
    AND.W #$00FF                  ;$03EA9F |
    STA.W Obj_SpriteMapBank,Y     ;$03EAA2 |
    TXA                           ;$03EAA5 |
    ASL A                         ;$03EAA6 |
    TAX                           ;$03EAA7 |
    LDA.L DATA8_C4DECC,X          ;$03EAA8 |
    STA.W Obj_SpriteMapAddr,Y     ;$03EAAC |
    LDA.W #$B19E                  ;$03EAAF |
    STA.W Obj_DrawCallback,Y      ;$03EAB2 |
    RTL                           ;$03EAB5 |

CODE_FL_03EAB6:
    LDA.W Obj_VAR0,Y              ;$03EAB6 |
    JSL.L CODE_FL_029D2F          ;$03EAB9 |
    JSL.L CODE_FL_03A28B          ;$03EABD |
    LDA.W #$0000                  ;$03EAC1 |
    STA.W $7491,Y                 ;$03EAC4 |
    JSL.L CODE_FL_03A259          ;$03EAC7 |
    JSL.L CODE_FL_03ACDE          ;$03EACB |
    JSL.L CODE_FL_03AD1A          ;$03EACF |
    JSL.L CODE_FL_03AD32          ;$03EAD3 |
    LDA.W #$0000                  ;$03EAD7 |
    STA.W $75DB,Y                 ;$03EADA |
    STA.W $75CB,Y                 ;$03EADD |
    STA.W $7583,Y                 ;$03EAE0 |
    STA.W $745D,Y                 ;$03EAE3 |
    STA.W $742F,Y                 ;$03EAE6 |
    STA.W $752D,Y                 ;$03EAE9 |
    STA.W $35FD                   ;$03EAEC |
    LDA.W #$0100                  ;$03EAEF |
    STA.W $74C5,Y                 ;$03EAF2 |
    LDA.W #$0000                  ;$03EAF5 |
    STA.W $748D,Y                 ;$03EAF8 |
    JSL.L CODE_FL_03D6F9          ;$03EAFB |
    JSL.L CODE_FL_03D703          ;$03EAFF |
    LDA.W #$0002                  ;$03EB03 |
    STA.W $35E3,Y                 ;$03EB06 |
    LDA.W #$0010                  ;$03EB09 |
    STA.W $35EF,Y                 ;$03EB0C |
    LDA.W #$0078                  ;$03EB0F |
    STA.W Helper_Invincible,Y     ;$03EB12 |
    LDA.W #$0002                  ;$03EB15 |
    STA.W $35E7,Y                 ;$03EB18 |
    LDA.W #$0000                  ;$03EB1B |
    STA.W $35EB,Y                 ;$03EB1E |
    LDA.W #$0002                  ;$03EB21 |
    STA.W Helper_Inv_Time,Y       ;$03EB24 |
    LDA.W #$0000                  ;$03EB27 |
    LDX.W #$0000                  ;$03EB2A |
    JSL.L CODE_FL_03D6EB          ;$03EB2D |
    JSL.L CODE_FL_03ACDE          ;$03EB31 |
    JSL.L CODE_FL_03AD1A          ;$03EB35 |
    JSL.L CODE_FL_03ACF8          ;$03EB39 |
    JSL.L CODE_FL_03EDAB          ;$03EB3D |
    LDA.W #$0001                  ;$03EB41 |
    STA.W $7455,Y                 ;$03EB44 |
    LDA.W #$0000                  ;$03EB47 |
    STA.W $35E3,Y                 ;$03EB4A |
    JSL.L CODE_FL_03C5E7          ;$03EB4D |
    LDA.W #$FFFF                  ;$03EB51 |
    STA.W Obj_Pose,Y              ;$03EB54 |
    JSL.L CODE_FL_03EA98          ;$03EB57 |
    RTL                           ;$03EB5B |

CODE_FL_03EB5C:
    LDA.W $75FB                   ;$03EB5C |
    BEQ CODE_03EB69               ;$03EB5F |
    LDA.W $7A12                   ;$03EB61 |
    STA.W $75FB                   ;$03EB64 |
    CLC                           ;$03EB67 |
    RTL                           ;$03EB68 |

CODE_03EB69:
    LDA.W $7A12                   ;$03EB69 |
    BEQ CODE_03EB96               ;$03EB6C |
    LDA.W $7AC1                   ;$03EB6E |
    BNE CODE_03EB96               ;$03EB71 |
    LDY.B $39                     ;$03EB73 |
    LDA.W $7491,Y                 ;$03EB75 |
    CMP.W #$0026                  ;$03EB78 |
    BEQ CODE_03EB96               ;$03EB7B |
    CMP.W #$002C                  ;$03EB7D |
    BEQ CODE_03EB96               ;$03EB80 |
    LDA.W $7505,Y                 ;$03EB82 |
    AND.W #$0001                  ;$03EB85 |
    BNE CODE_03EB96               ;$03EB88 |
    LDX.W #$0080                  ;$03EB8A |
    LDY.W #$0060                  ;$03EB8D |
    JSL.L CODE_FL_03E883          ;$03EB90 |
    BCS CODE_03EB97               ;$03EB94 |

CODE_03EB96:
    CLC                           ;$03EB96 |

CODE_03EB97:
    RTL                           ;$03EB97 |

CODE_FL_03EB98:
    LDY.B $39                     ;$03EB98 |

CODE_FL_03EB9A:
    LDA.W #$0300                  ;$03EB9A |
    STA.W P2_CurrentXDirectionalInput,Y;$03EB9D |
    LDA.W #$0400                  ;$03EBA0 |
    STA.W ButtonMap_P2MoveLR,Y    ;$03EBA3 |
    LDA.W #$0030                  ;$03EBA6 |
    STA.W ButtonMap_P2Crouch,Y    ;$03EBA9 |
    LDA.W #$4000                  ;$03EBAC |
    STA.W ButtonMap_P2Shield,Y    ;$03EBAF |
    LDA.W #$8000                  ;$03EBB2 |
    STA.W ButtonMap_P2Attack,Y    ;$03EBB5 |
    LDA.W #$0080                  ;$03EBB8 |
    STA.W ButtonMap_P2Jump,Y      ;$03EBBB |
    LDA.W #$0040                  ;$03EBBE |
    STA.W ButtonMap_P2Summon,Y    ;$03EBC1 |
    RTL                           ;$03EBC4 |
    db $00,$36,$40,$36            ;$03EBC5 |

CODE_FL_03EBC9:
    LDY.B $39                     ;$03EBC9 |

CODE_FL_03EBCB:
    STX.B WorkRAM_Start           ;$03EBCB |
    STA.B CompressedDataAddr      ;$03EBCD |
    TYX                           ;$03EBCF |
    CLC                           ;$03EBD0 |
    ADC.W $367E,X                 ;$03EBD1 |
    CMP.W #$0040                  ;$03EBD4 |
    BCC CODE_03EBDC               ;$03EBD7 |
    SBC.W #$0040                  ;$03EBD9 |

CODE_03EBDC:
    STA.B $04                     ;$03EBDC |
    LDA.L LOOSE_OP_03EBC3,X       ;$03EBDE |
    STA.B SNES_WaitForCommand_waitForMessage;$03EBE2 |
    LDY.W $367E,X                 ;$03EBE4 |

CODE_03EBE7:
    LDA.B (SNES_WaitForCommand_waitForMessage),Y;$03EBE7 |
    AND.B WorkRAM_Start           ;$03EBE9 |
    BEQ CODE_03EBFD               ;$03EBEB |
    CPY.B $04                     ;$03EBED |
    BEQ CODE_03EC14               ;$03EBEF |
    INY                           ;$03EBF1 |
    INY                           ;$03EBF2 |
    CPY.W #$0040                  ;$03EBF3 |
    BCC CODE_03EBE7               ;$03EBF6 |
    LDY.W #$0000                  ;$03EBF8 |
    BEQ CODE_03EBE7               ;$03EBFB |

CODE_03EBFD:
    LDA.B (SNES_WaitForCommand_waitForMessage),Y;$03EBFD |
    AND.B WorkRAM_Start           ;$03EBFF |
    SEC                           ;$03EC01 |
    BNE CODE_03EC15               ;$03EC02 |
    CPY.B $04                     ;$03EC04 |
    BEQ CODE_03EC14               ;$03EC06 |
    INY                           ;$03EC08 |
    INY                           ;$03EC09 |
    CPY.W #$0040                  ;$03EC0A |
    BCC CODE_03EBFD               ;$03EC0D |
    LDY.W #$0000                  ;$03EC0F |
    BEQ CODE_03EBFD               ;$03EC12 |

CODE_03EC14:
    CLC                           ;$03EC14 |

CODE_03EC15:
    TXY                           ;$03EC15 |
    RTL                           ;$03EC16 |

CODE_FL_03EC17:
    LDY.B $39                     ;$03EC17 |

CODE_FL_03EC19:
    STX.B WorkRAM_Start           ;$03EC19 |
    STA.B CompressedDataAddr      ;$03EC1B |
    TYX                           ;$03EC1D |
    CLC                           ;$03EC1E |
    ADC.W $367E,X                 ;$03EC1F |
    CMP.W #$0040                  ;$03EC22 |
    BCC CODE_03EC2A               ;$03EC25 |
    SBC.W #$0040                  ;$03EC27 |

CODE_03EC2A:
    STA.B $04                     ;$03EC2A |
    LDA.L LOOSE_OP_03EBC3,X       ;$03EC2C |
    STA.B SNES_WaitForCommand_waitForMessage;$03EC30 |
    STZ.B $06                     ;$03EC32 |
    LDY.W $367E,X                 ;$03EC34 |

CODE_03EC37:
    LDA.B (SNES_WaitForCommand_waitForMessage),Y;$03EC37 |
    AND.W #$0F00                  ;$03EC39 |
    CMP.B WorkRAM_Start           ;$03EC3C |
    BNE CODE_03EC51               ;$03EC3E |
    DEC.B CompressedDataAddr      ;$03EC40 |
    SEC                           ;$03EC42 |
    BEQ CODE_03EC52               ;$03EC43 |
    INY                           ;$03EC45 |
    INY                           ;$03EC46 |
    CPY.W #$0040                  ;$03EC47 |
    BCC CODE_03EC37               ;$03EC4A |
    LDY.W #$0000                  ;$03EC4C |
    BEQ CODE_03EC37               ;$03EC4F |

CODE_03EC51:
    CLC                           ;$03EC51 |

CODE_03EC52:
    TXY                           ;$03EC52 |
    RTL                           ;$03EC53 |

CODE_FL_03EC54:
    STA.B WorkRAM_Start           ;$03EC54 |
    STY.B CompressedDataAddr      ;$03EC56 |
    STX.B $06                     ;$03EC58 |
    LDX.B $39                     ;$03EC5A |
    LDA.L LOOSE_OP_03EBC3,X       ;$03EC5C |
    STA.B SNES_WaitForCommand_waitForMessage;$03EC60 |
    LDY.W $367E,X                 ;$03EC62 |

CODE_03EC65:
    INY                           ;$03EC65 |
    INY                           ;$03EC66 |
    CPY.W #$0040                  ;$03EC67 |
    BCC CODE_03EC6F               ;$03EC6A |
    LDY.W #$0000                  ;$03EC6C |

CODE_03EC6F:
    LDA.B (SNES_WaitForCommand_waitForMessage),Y;$03EC6F |
    AND.B WorkRAM_Start           ;$03EC71 |
    BNE CODE_03EC7B               ;$03EC73 |
    DEC.B CompressedDataAddr      ;$03EC75 |
    BEQ CODE_03EC96               ;$03EC77 |
    BRA CODE_03EC65               ;$03EC79 |

CODE_03EC7B:
    DEC.B $06                     ;$03EC7B |
    SEC                           ;$03EC7D |
    BEQ CODE_03EC97               ;$03EC7E |

CODE_03EC80:
    INY                           ;$03EC80 |
    INY                           ;$03EC81 |
    CPY.W #$0040                  ;$03EC82 |
    BCC CODE_03EC8A               ;$03EC85 |
    LDY.W #$0000                  ;$03EC87 |

CODE_03EC8A:
    DEC.B CompressedDataAddr      ;$03EC8A |
    BEQ CODE_03EC96               ;$03EC8C |
    LDA.B (SNES_WaitForCommand_waitForMessage),Y;$03EC8E |
    AND.B WorkRAM_Start           ;$03EC90 |
    BEQ CODE_03EC6F               ;$03EC92 |
    BNE CODE_03EC80               ;$03EC94 |

CODE_03EC96:
    CLC                           ;$03EC96 |

CODE_03EC97:
    TXY                           ;$03EC97 |
    RTL                           ;$03EC98 |

CODE_JL_03EC99:
    STA.B $18                     ;$03EC99 |
    STY.B $1A                     ;$03EC9B |
    STX.B CompressedDataAddr      ;$03EC9D |
    LDA.B $39                     ;$03EC9F |
    LDX.W Wheelie_Rider           ;$03ECA1 |
    BEQ CODE_03ECAE               ;$03ECA4 |
    LDX.W $7AC1                   ;$03ECA6 |
    BNE CODE_03ECAE               ;$03ECA9 |
    EOR.W #$0006                  ;$03ECAB |

CODE_03ECAE:
    TAX                           ;$03ECAE |
    LDA.L LOOSE_OP_03EBC3,X       ;$03ECAF |
    STA.B SNES_WaitForCommand_waitForMessage;$03ECB3 |
    LDY.W #$FFFE                  ;$03ECB5 |
    STY.B $0C                     ;$03ECB8 |
    LDY.W $367E,X                 ;$03ECBA |

CODE_03ECBD:
    STY.B $06                     ;$03ECBD |
    LDY.B $0C                     ;$03ECBF |
    INY                           ;$03ECC1 |
    INY                           ;$03ECC2 |
    LDA.B [$18],Y                 ;$03ECC3 |
    SEC                           ;$03ECC5 |
    BEQ CODE_03ECE9               ;$03ECC6 |
    STA.B $08                     ;$03ECC8 |
    STY.B $0C                     ;$03ECCA |
    LDA.B CompressedDataAddr      ;$03ECCC |
    STA.B Execute_AlreadyOnSNES   ;$03ECCE |
    LDY.B $06                     ;$03ECD0 |

CODE_03ECD2:
    DEC.B Execute_AlreadyOnSNES   ;$03ECD2 |
    BMI CODE_03ECE8               ;$03ECD4 |
    LDA.B (SNES_WaitForCommand_waitForMessage),Y;$03ECD6 |
    AND.B $08                     ;$03ECD8 |
    BNE CODE_03ECBD               ;$03ECDA |
    INY                           ;$03ECDC |
    INY                           ;$03ECDD |
    CPY.W #$0040                  ;$03ECDE |
    BCC CODE_03ECD2               ;$03ECE1 |
    LDY.W #$0000                  ;$03ECE3 |
    BEQ CODE_03ECD2               ;$03ECE6 |

CODE_03ECE8:
    CLC                           ;$03ECE8 |

CODE_03ECE9:
    TXY                           ;$03ECE9 |
    RTL                           ;$03ECEA |

CODE_FL_03ECEB:
    LDA.W #$0000                  ;$03ECEB |
    STA.W $36C4                   ;$03ECEE |
    STA.W $36C6                   ;$03ECF1 |
    LDA.W $770B                   ;$03ECF4 |
    BNE CODE_03ED06               ;$03ECF7 |
    STZ.W P1_Hold_Gameplay        ;$03ECF9 |
    STZ.W P2_Hold_Gameplay        ;$03ECFC |
    STZ.W P1_Frame_Gameplay       ;$03ECFF |
    STZ.W P2_Frame_Gameplay       ;$03ED02 |
    RTL                           ;$03ED05 |

CODE_03ED06:
    LDX.W P1_InputHistoryOffset   ;$03ED06 |
    LDA.W P1_InputHistory,X       ;$03ED09 |
    AND.W ButtonMap_P1MoveLR      ;$03ED0C |
    BEQ CODE_03ED14               ;$03ED0F |
    STA.W P1_LastXDirectionalInput;$03ED11 |

CODE_03ED14:
    STA.W P1_CurrentXDirectionalInput;$03ED14 |
    DEX                           ;$03ED17 |
    DEX                           ;$03ED18 |
    BPL CODE_03ED1E               ;$03ED19 |
    LDX.W #$003E                  ;$03ED1B |

CODE_03ED1E:
    STX.W P1_InputHistoryOffset   ;$03ED1E |
    LDA.W P1_Hold                 ;$03ED21 |
    AND.W #$FFF0                  ;$03ED24 |
    STA.W P1_InputHistory,X       ;$03ED27 |
    STA.W P1_Hold_Gameplay        ;$03ED2A |
    LDA.W P1_Frame                ;$03ED2D |
    AND.W #$FFF0                  ;$03ED30 |
    STA.W P2_Hold_Gameplay        ;$03ED33 |
    LDA.W $7487                   ;$03ED36 |
    STA.W $748B                   ;$03ED39 |
    LDA.W $6240                   ;$03ED3C |
    BMI CODE_03ED46               ;$03ED3F |
    LDA.W $7AC1                   ;$03ED41 |
    BEQ CODE_03ED76               ;$03ED44 |

CODE_03ED46:
    LDX.W P2_InputHistoryOffset   ;$03ED46 |
    LDA.W P2_InputHistory,X       ;$03ED49 |
    AND.W ButtonMap_P2MoveLR      ;$03ED4C |
    BEQ CODE_03ED54               ;$03ED4F |
    STA.W P2_LastXDirectionalInput;$03ED51 |

CODE_03ED54:
    STA.W P1_CurrentXDirectionalInput;$03ED54 |
    DEX                           ;$03ED57 |
    DEX                           ;$03ED58 |
    BPL CODE_03ED5E               ;$03ED59 |
    LDX.W #$003E                  ;$03ED5B |

CODE_03ED5E:
    STX.W P2_InputHistoryOffset   ;$03ED5E |
    LDA.W P2_Hold                 ;$03ED61 |
    AND.W #$FFF0                  ;$03ED64 |
    STA.W P2_InputHistory,X       ;$03ED67 |
    STA.W P1_Frame_Gameplay       ;$03ED6A |
    LDA.W P2_Frame                ;$03ED6D |
    AND.W #$FFF0                  ;$03ED70 |
    STA.W P2_Frame_Gameplay       ;$03ED73 |

CODE_03ED76:
    LDA.W $7489                   ;$03ED76 |
    STA.W $748D                   ;$03ED79 |
    RTL                           ;$03ED7C |

CODE_FL_03ED7D:
    STZ.W P2_InputHistory         ;$03ED7D |
    LDX.W #$3640                  ;$03ED80 |
    LDY.W #$3641                  ;$03ED83 |
    LDA.W #$003F                  ;$03ED86 |
    PHD                           ;$03ED89 |
    MVN $00,$00                   ;$03ED8A |
    PLD                           ;$03ED8D |
    STZ.W P2_InputHistoryOffset   ;$03ED8E |
    LDY.B $39                     ;$03ED91 |
    RTL                           ;$03ED93 |

CODE_FL_03ED94:
    STZ.W P1_InputHistory         ;$03ED94 |
    LDX.W #$3600                  ;$03ED97 |
    LDY.W #$3601                  ;$03ED9A |
    LDA.W #$003F                  ;$03ED9D |
    PHD                           ;$03EDA0 |
    MVN $00,$00                   ;$03EDA1 |
    PLD                           ;$03EDA4 |
    STZ.W P1_InputHistoryOffset   ;$03EDA5 |
    LDY.B $39                     ;$03EDA8 |
    RTL                           ;$03EDAA |

CODE_FL_03EDAB:
    CPY.W #$0002                  ;$03EDAB |
    BEQ CODE_03EDB3               ;$03EDAE |
    JMP.W CODE_FL_03ED7D          ;$03EDB0 |

CODE_03EDB3:
    JMP.W CODE_FL_03ED94          ;$03EDB3 |

CODE_FL_03EDB6:
    LDY.B $39                     ;$03EDB6 |
    LDA.W $368E,Y                 ;$03EDB8 |
    AND.W ButtonMap_P2MoveLR,Y    ;$03EDBB |
    STA.W $36E2,Y                 ;$03EDBE |
    CLC                           ;$03EDC1 |
    BEQ CODE_03EDC5               ;$03EDC2 |
    SEC                           ;$03EDC4 |

CODE_03EDC5:
    RTL                           ;$03EDC5 |

CODE_FL_03EDC6:
    LDY.B $39                     ;$03EDC6 |
    LDA.W $368E,Y                 ;$03EDC8 |
    BIT.W #$0400                  ;$03EDCB |
    BEQ CODE_03EDDF               ;$03EDCE |
    LDA.W P1_Frame_Gameplay,Y     ;$03EDD0 |
    AND.W ButtonMap_P2Attack,Y    ;$03EDD3 |
    BEQ CODE_03EDDF               ;$03EDD6 |
    LDY.W #$0034                  ;$03EDD8 |
    JML.L CODE_JL_0482AC          ;$03EDDB |

CODE_03EDDF:
    RTL                           ;$03EDDF |

CODE_FL_03EDE0:
    LDY.B $39                     ;$03EDE0 |
    LDA.W ButtonMap_P2Attack,Y    ;$03EDE2 |
    AND.W P1_Frame_Gameplay,Y     ;$03EDE5 |
    BNE CODE_03EDEB               ;$03EDE8 |
    RTL                           ;$03EDEA |

CODE_03EDEB:
    LDA.W $36C6,Y                 ;$03EDEB |
    BNE CODE_03EE1A               ;$03EDEE |
    LDA.W $7491,Y                 ;$03EDF0 |
    CMP.W #$0004                  ;$03EDF3 |
    BNE CODE_03EE0D               ;$03EDF6 |
    LDA.W $368E,Y                 ;$03EDF8 |
    AND.W P2_CurrentXDirectionalInput,Y;$03EDFB |
    BEQ CODE_03EE0D               ;$03EDFE |
    LDA.W #$0002                  ;$03EE00 |
    STA.W $7541,Y                 ;$03EE03 |
    LDY.W #$0010                  ;$03EE06 |
    JML.L CODE_JL_0482AC          ;$03EE09 |

CODE_03EE0D:
    LDA.W #$0000                  ;$03EE0D |
    STA.W $7541,Y                 ;$03EE10 |
    LDY.W #$000E                  ;$03EE13 |
    JML.L CODE_JL_0482AC          ;$03EE16 |

CODE_03EE1A:
    LDY.W #$0024                  ;$03EE1A |
    JML.L CODE_JL_0482AC          ;$03EE1D |

CODE_FL_03EE21:
    LDY.B $39                     ;$03EE21 |
    LDA.W $75CB,Y                 ;$03EE23 |
    BNE CODE_03EE30               ;$03EE26 |
    LDA.W $368E,Y                 ;$03EE28 |
    AND.W ButtonMap_P2Crouch,Y    ;$03EE2B |
    BNE CODE_03EE31               ;$03EE2E |

CODE_03EE30:
    RTL                           ;$03EE30 |

CODE_03EE31:
    LDY.W #$0008                  ;$03EE31 |
    JML.L CODE_JL_0482AC          ;$03EE34 |

CODE_FL_03EE38:
    LDY.B $39                     ;$03EE38 |
    LDA.W $75CB,Y                 ;$03EE3A |
    BNE CODE_03EE55               ;$03EE3D |
    LDX.W #$0000                  ;$03EE3F |
    LDA.W $748D,Y                 ;$03EE42 |
    BNE CODE_03EE52               ;$03EE45 |
    LDX.W AbilityTable,Y          ;$03EE47 |
    LDA.L DATA8_03EE56,X          ;$03EE4A |
    AND.W #$00FF                  ;$03EE4E |
    TAX                           ;$03EE51 |

CODE_03EE52:
    JMP.W (DATA8_03EE6A,X)        ;$03EE52 |

CODE_03EE55:
    RTL                           ;$03EE55 |

DATA8_03EE56:
    db $00,$00,$00,$00,$00,$00,$02,$00;$03EE56 |
    db $00,$00,$00,$00,$00,$00,$00,$00;$03EE5E |
    db $00,$00,$00,$00            ;$03EE66 |

DATA8_03EE6A:
    db $6E,$EE,$84,$EE            ;$03EE6A |
    LDX.B $39                     ;$03EE6E |
    LDA.W P1_Frame_Gameplay,X     ;$03EE70 |
    AND.W ButtonMap_P2Shield,X    ;$03EE73 |
    BNE CODE_03EE79               ;$03EE76 |
    RTL                           ;$03EE78 |

CODE_03EE79:
    JSL.L CODE_FL_05843C          ;$03EE79 |
    LDY.W #$0030                  ;$03EE7D |
    JML.L CODE_JL_0482AC          ;$03EE80 |
    LDX.B $39                     ;$03EE84 |
    LDA.W $36BE,X                 ;$03EE86 |
    BNE CODE_03EE97               ;$03EE89 |
    LDA.W P1_Frame_Gameplay,X     ;$03EE8B |
    AND.W ButtonMap_P2Shield,X    ;$03EE8E |
    BEQ CODE_03EE96               ;$03EE91 |
    INC.W $36BE,X                 ;$03EE93 |

CODE_03EE96:
    RTL                           ;$03EE96 |

CODE_03EE97:
    LDX.B $39                     ;$03EE97 |
    LDA.W $368E,X                 ;$03EE99 |
    AND.W ButtonMap_P2Shield,X    ;$03EE9C |
    BEQ CODE_03EEBA               ;$03EE9F |
    INC.W $36BE,X                 ;$03EEA1 |
    BPL CODE_03EEA9               ;$03EEA4 |
    DEC.W $36BE,X                 ;$03EEA6 |

CODE_03EEA9:
    LDA.W AbilityTable,X          ;$03EEA9 |
    CMP.W #$0006                  ;$03EEAC |
    BNE CODE_03EEB9               ;$03EEAF |
    LDA.W $36BE,X                 ;$03EEB1 |
    CMP.W #$0008                  ;$03EEB4 |
    BPL CODE_03EEBA               ;$03EEB7 |

CODE_03EEB9:
    RTL                           ;$03EEB9 |

CODE_03EEBA:
    JSL.L CODE_FL_05843C          ;$03EEBA |
    LDY.W #$0030                  ;$03EEBE |
    JML.L CODE_JL_0482AC          ;$03EEC1 |

CODE_FL_03EEC5:
    LDY.B $39                     ;$03EEC5 |
    LDA.W P1_Frame_Gameplay,Y     ;$03EEC7 |
    AND.W ButtonMap_P2Jump,Y      ;$03EECA |
    BEQ CODE_03EF11               ;$03EECD |
    LDA.W $752D,Y                 ;$03EECF |
    BEQ CODE_03EEE5               ;$03EED2 |
    LDA.W AbilityTable,Y          ;$03EED4 |
    CMP.W #$0010                  ;$03EED7 |
    BNE CODE_03EEF2               ;$03EEDA |
    LDA.W #$0000                  ;$03EEDC |
    STA.W $752D,Y                 ;$03EEDF |
    STA.W $35FD                   ;$03EEE2 |

CODE_03EEE5:
    LDA.W #$0000                  ;$03EEE5 |
    STA.W Obj_VAR4,Y              ;$03EEE8 |
    LDY.W #$0026                  ;$03EEEB |
    JML.L CODE_JL_0482AC          ;$03EEEE |

CODE_03EEF2:
    LDA.W #$8BB6                  ;$03EEF2 |
    STA.W Obj_TickCallbackAddr,Y  ;$03EEF5 |
    PHP                           ;$03EEF8 |
    PLA                           ;$03EEF9 |
    PLA                           ;$03EEFA |
    JML.L CODE_JL_04836E          ;$03EEFB |
    LDA.W Current_Lives,Y         ;$03EEFF |
    BEQ CODE_03EF11               ;$03EF02 |
    BMI CODE_03EF11               ;$03EF04 |
    LDA.W $368E,Y                 ;$03EF06 |
    AND.W ButtonMap_P2Jump,Y      ;$03EF09 |
    BNE CODE_03EF11               ;$03EF0C |
    JMP.W CODE_JP_03EF37          ;$03EF0E |

CODE_03EF11:
    RTL                           ;$03EF11 |
    LDY.B $39                     ;$03EF12 |
    LDA.W #$0001                  ;$03EF14 |
    STA.W $75CB,Y                 ;$03EF17 |
    STA.W $75CF,Y                 ;$03EF1A |
    STA.W $75D7,Y                 ;$03EF1D |
    LDA.W #$FFFF                  ;$03EF20 |
    STA.W $75D3,Y                 ;$03EF23 |
    LDA.W #$0000                  ;$03EF26 |
    LDX.W #$8980                  ;$03EF29 |
    JSL.L CODE_FL_03D6B9          ;$03EF2C |
    LDA.W #$000C                  ;$03EF30 |
    STA.W Helper_Inv_Time,Y       ;$03EF33 |
    RTL                           ;$03EF36 |

CODE_JP_03EF37:
    LDY.B $39                     ;$03EF37 |
    LDA.W #$0000                  ;$03EF39 |
    STA.W $75CB,Y                 ;$03EF3C |
    LDA.W #$0100                  ;$03EF3F |
    STA.W $74C5,Y                 ;$03EF42 |
    JSL.L CODE_FL_03D703          ;$03EF45 |
    LDA.W #$0002                  ;$03EF49 |
    STA.W Helper_Inv_Time,Y       ;$03EF4C |
    RTL                           ;$03EF4F |
    LDY.B $39                     ;$03EF50 |
    LDA.W Obj_VAR4,Y              ;$03EF52 |
    BEQ CODE_03EF5F               ;$03EF55 |
    DEC A                         ;$03EF57 |
    BEQ CODE_03EF69               ;$03EF58 |
    STA.W Obj_VAR4,Y              ;$03EF5A |
    CLC                           ;$03EF5D |
    RTL                           ;$03EF5E |

CODE_03EF5F:
    LDA.W $368E,Y                 ;$03EF5F |
    AND.W ButtonMap_P2Jump,Y      ;$03EF62 |
    BEQ CODE_03EF69               ;$03EF65 |
    CLC                           ;$03EF67 |
    RTL                           ;$03EF68 |

CODE_03EF69:
    LDA.W #$8D5F                  ;$03EF69 |
    STA.W Obj_TickCallbackAddr,Y  ;$03EF6C |
    SEC                           ;$03EF6F |
    RTL                           ;$03EF70 |

CODE_FL_03EF71:
    LDY.B $39                     ;$03EF71 |
    LDX.W AbilityTable,Y          ;$03EF73 |
    LDA.L LOOSE_OP_03EF9E,X       ;$03EF76 |
    BMI CODE_03EF8B               ;$03EF7A |
    LDA.W ButtonMap_P2Attack,Y    ;$03EF7C |
    AND.W P1_Frame_Gameplay,Y     ;$03EF7F |
    BEQ CODE_03EF9F               ;$03EF82 |
    LDY.W #$0018                  ;$03EF84 |
    JML.L CODE_JL_0482AC          ;$03EF87 |

CODE_03EF8B:
    LDA.W $74C1,Y                 ;$03EF8B |
    BNE CODE_03EF9F               ;$03EF8E |
    LDA.W ButtonMap_P2Attack,Y    ;$03EF90 |
    AND.W P1_Frame_Gameplay,Y     ;$03EF93 |
    BEQ CODE_03EF9F               ;$03EF96 |
    LDY.W #$000E                  ;$03EF98 |
    JML.L CODE_JL_0482AC          ;$03EF9B |

CODE_03EF9F:
    RTL                           ;$03EF9F |
    db $FF,$FF,$FF,$FF,$00,$FF,$00,$FF;$03EFA0 |
    db $FF,$FF,$FF,$00,$FF,$FF,$FF,$FF;$03EFA8 |
    db $FF,$FF,$FF                ;$03EFB0 |

CODE_FL_03EFB3:
    LDY.B $39                     ;$03EFB3 |
    LDA.W $74BD,Y                 ;$03EFB5 |
    BNE CODE_03EFC7               ;$03EFB8 |
    LDA.W $7565                   ;$03EFBA |
    BEQ CODE_03EFC7               ;$03EFBD |
    LDA.W $368E,Y                 ;$03EFBF |
    AND.W #$0800                  ;$03EFC2 |
    BNE CODE_03EFC8               ;$03EFC5 |

CODE_03EFC7:
    RTL                           ;$03EFC7 |

CODE_03EFC8:
    TYA                           ;$03EFC8 |
    EOR.W #$0006                  ;$03EFC9 |
    TAX                           ;$03EFCC |
    LDA.W $36EA,X                 ;$03EFCD |
    BEQ CODE_03EFDA               ;$03EFD0 |
    LDA.W Obj_YSpeed,Y            ;$03EFD2 |
    CMP.W #$00A0                  ;$03EFD5 |
    BMI CODE_03EFC7               ;$03EFD8 |

CODE_03EFDA:
    LDA.W $7491,X                 ;$03EFDA |
    CMP.W #$001C                  ;$03EFDD |
    BEQ CODE_03EFC7               ;$03EFE0 |
    JSL.L CODE_FL_03BD9E          ;$03EFE2 |
    LDY.W #$001C                  ;$03EFE6 |
    JML.L CODE_JL_0482AC          ;$03EFE9 |

CODE_FL_03EFED:
    LDY.B $39                     ;$03EFED |
    LDA.W $75CB,Y                 ;$03EFEF |
    BNE CODE_03F03C               ;$03EFF2 |
    LDA.W AbilityTable,Y          ;$03EFF4 |
    CMP.W #$000D                  ;$03EFF7 |
    BNE CODE_03F03C               ;$03EFFA |
    LDA.W Current_Lives,Y         ;$03EFFC |
    CMP.W #$0001                  ;$03EFFF |
    BMI CODE_03F03C               ;$03F002 |
    LDA.W $36EA,X                 ;$03F004 |
    BEQ CODE_03F03C               ;$03F007 |
    LDA.W $7449,X                 ;$03F009 |
    BNE CODE_03F03C               ;$03F00C |
    LDA.B $39                     ;$03F00E |
    EOR.W #$0006                  ;$03F010 |
    TAX                           ;$03F013 |
    LDA.W AbilityTable,X          ;$03F014 |
    CMP.W #$0015                  ;$03F017 |
    BEQ CODE_03F03C               ;$03F01A |
    CMP.W #$000B                  ;$03F01C |
    BNE CODE_03F026               ;$03F01F |
    LDA.W $7509,X                 ;$03F021 |
    BNE CODE_03F03C               ;$03F024 |

CODE_03F026:
    LDA.W Obj_YSpeed,X            ;$03F026 |
    DEC A                         ;$03F029 |
    BMI CODE_03F03C               ;$03F02A |
    LDA.W $36EA,X                 ;$03F02C |
    BNE CODE_03F03C               ;$03F02F |
    LDA.W $7449,X                 ;$03F031 |
    BNE CODE_03F03C               ;$03F034 |
    JSL.L CODE_FL_039BD9          ;$03F036 |
    BCC CODE_03F03D               ;$03F03A |

CODE_03F03C:
    RTL                           ;$03F03C |

CODE_03F03D:
    PHP                           ;$03F03D |
    PLA                           ;$03F03E |
    PLA                           ;$03F03F |
    LDY.B $39                     ;$03F040 |
    LDA.W #$DA9E                  ;$03F042 |
    STA.W Obj_TickCallbackAddr,Y  ;$03F045 |
    LDA.W #$0003                  ;$03F048 |
    STA.W Obj_TickCallbackBank,Y  ;$03F04B |
    TYA                           ;$03F04E |
    EOR.W #$0006                  ;$03F04F |
    TAX                           ;$03F052 |
    LDA.W #$DA26                  ;$03F053 |
    STA.W Obj_TickCallbackAddr,X  ;$03F056 |
    LDA.W #$0003                  ;$03F059 |
    STA.W Obj_TickCallbackBank,X  ;$03F05C |
    LDA.W $36FA,Y                 ;$03F05F |
    STA.W $36FA,X                 ;$03F062 |
    JSL.L CODE_FL_03973E          ;$03F065 |
    STZ.W $7571                   ;$03F069 |
    INC.W Wheelie_Rider           ;$03F06C |
    JML.L CODE_JL_04836E          ;$03F06F |

CODE_FL_03F073:
    JSL.L CODE_FL_039B96          ;$03F073 |
    LDA.W $756F                   ;$03F077 |
    BEQ CODE_03F086               ;$03F07A |
    LDY.B $39                     ;$03F07C |
    LDA.W #$0800                  ;$03F07E |
    AND.W $368E,Y                 ;$03F081 |
    BNE CODE_03F087               ;$03F084 |

CODE_03F086:
    RTL                           ;$03F086 |

CODE_03F087:
    LDA.W #$001A                  ;$03F087 |
    STA.W $7491,Y                 ;$03F08A |
    LDY.W #$001A                  ;$03F08D |
    JML.L CODE_JL_0482AC          ;$03F090 |

CODE_FL_03F094:
    LDA.B $39                     ;$03F094 |
    TAY                           ;$03F096 |
    EOR.W #$0006                  ;$03F097 |
    TAX                           ;$03F09A |
    LDA.W $36C6,Y                 ;$03F09B |
    BNE CODE_03F0B6               ;$03F09E |
    LDA.W #$0800                  ;$03F0A0 |
    AND.W $368E,Y                 ;$03F0A3 |
    BEQ CODE_03F0B6               ;$03F0A6 |
    LDA.W $7491,X                 ;$03F0A8 |
    CMP.W #$001A                  ;$03F0AB |
    BEQ CODE_03F0B5               ;$03F0AE |
    CMP.W #$0018                  ;$03F0B0 |
    BNE CODE_03F0B6               ;$03F0B3 |

CODE_03F0B5:
    RTL                           ;$03F0B5 |

CODE_03F0B6:
    LDA.W #$0012                  ;$03F0B6 |
    STA.W $7491,Y                 ;$03F0B9 |
    TAY                           ;$03F0BC |
    JML.L CODE_JL_0482AC          ;$03F0BD |

CODE_FL_03F0C1:
    LDY.B $39                     ;$03F0C1 |
    LDA.W #$0F00                  ;$03F0C3 |
    ORA.W ButtonMap_P2Attack,Y    ;$03F0C6 |
    AND.W $368E,Y                 ;$03F0C9 |
    BNE CODE_03F0CF               ;$03F0CC |
    RTL                           ;$03F0CE |

CODE_03F0CF:
    LDY.W #$0024                  ;$03F0CF |
    JML.L CODE_JL_0482AC          ;$03F0D2 |

CODE_FL_03F0D6:
    LDY.B $39                     ;$03F0D6 |
    TYX                           ;$03F0D8 |
    LDA.W $368E,X                 ;$03F0D9 |
    BIT.W ButtonMap_P2MoveLR,X    ;$03F0DC |
    BNE CODE_03F127               ;$03F0DF |
    AND.W P2_CurrentXDirectionalInput,X;$03F0E1 |
    BEQ CODE_03F127               ;$03F0E4 |
    STA.B WorkRAM_Start           ;$03F0E6 |
    XBA                           ;$03F0E8 |
    TAX                           ;$03F0E9 |
    LDA.L DATA8_03AFE9,X          ;$03F0EA |
    PHP                           ;$03F0EE |
    LDX.B WorkRAM_Start           ;$03F0EF |
    LDA.W #$0028                  ;$03F0F1 |
    JSL.L CODE_FL_03EBC9          ;$03F0F4 |
    LDY.W #$0002                  ;$03F0F8 |
    BCC CODE_03F100               ;$03F0FB |
    LDY.W #$0004                  ;$03F0FD |

CODE_03F100:
    LDX.W #$0001                  ;$03F100 |
    LDA.W #$0002                  ;$03F103 |
    PLP                           ;$03F106 |
    BPL CODE_03F10F               ;$03F107 |
    LDX.W #$FFFF                  ;$03F109 |
    LDA.W #$0004                  ;$03F10C |

CODE_03F10F:
    PHY                           ;$03F10F |
    LDY.B $39                     ;$03F110 |
    STA.W $76C7,Y                 ;$03F112 |
    LDA.W #$0000                  ;$03F115 |
    STA.W $76CB,Y                 ;$03F118 |
    TXA                           ;$03F11B |
    JSL.L CODE_FL_03B54A          ;$03F11C |
    PLY                           ;$03F120 |
    BCS CODE_03F127               ;$03F121 |
    JML.L CODE_JL_0482AC          ;$03F123 |

CODE_03F127:
    RTL                           ;$03F127 |
    LDY.B $39                     ;$03F128 |
    TYX                           ;$03F12A |
    LDA.W $368E,X                 ;$03F12B |
    BIT.W ButtonMap_P2Attack,X    ;$03F12E |
    BNE CODE_03F13E               ;$03F131 |
    BIT.W #$0800                  ;$03F133 |
    BNE CODE_03F13E               ;$03F136 |
    BIT.W #$0300                  ;$03F138 |
    BNE CODE_03F15E               ;$03F13B |

CODE_03F13D:
    RTL                           ;$03F13D |

CODE_03F13E:
    BIT.W #$0400                  ;$03F13E |
    BNE CODE_03F159               ;$03F141 |
    LDY.W #$0002                  ;$03F143 |
    BIT.W #$0300                  ;$03F146 |
    BEQ CODE_03F14E               ;$03F149 |
    LDY.W #$0000                  ;$03F14B |

CODE_03F14E:
    TYA                           ;$03F14E |
    STA.W $74AD,X                 ;$03F14F |
    LDY.W #$0024                  ;$03F152 |
    JML.L CODE_JL_0482AC          ;$03F155 |

CODE_03F159:
    BIT.W #$0300                  ;$03F159 |
    BEQ CODE_03F13D               ;$03F15C |

CODE_03F15E:
    LDY.W #$0002                  ;$03F15E |
    JML.L CODE_JL_0482AC          ;$03F161 |

CODE_FL_03F165:
    LDY.B $39                     ;$03F165 |
    TYX                           ;$03F167 |
    LDA.W P2_CurrentXDirectionalInput,X;$03F168 |
    AND.W $368E,X                 ;$03F16B |
    BEQ CODE_03F1AB               ;$03F16E |
    STA.B WorkRAM_Start           ;$03F170 |
    XBA                           ;$03F172 |
    TAX                           ;$03F173 |
    LDA.L DATA8_03AFE9,X          ;$03F174 |
    PHP                           ;$03F178 |
    LDX.B WorkRAM_Start           ;$03F179 |
    LDA.W #$0028                  ;$03F17B |
    JSL.L CODE_FL_03EBC9          ;$03F17E |
    LDY.W #$0002                  ;$03F182 |
    BCC CODE_03F18A               ;$03F185 |
    LDY.W #$0004                  ;$03F187 |

CODE_03F18A:
    LDA.W #$0002                  ;$03F18A |
    LDX.W #$0001                  ;$03F18D |
    PLP                           ;$03F190 |
    BPL CODE_03F199               ;$03F191 |
    LDA.W #$0004                  ;$03F193 |
    LDX.W #$FFFF                  ;$03F196 |

CODE_03F199:
    PHY                           ;$03F199 |
    LDY.B $39                     ;$03F19A |
    STA.W $76C7,X                 ;$03F19C |
    TXA                           ;$03F19F |
    JSL.L CODE_FL_03B54A          ;$03F1A0 |
    PLY                           ;$03F1A4 |
    BCS CODE_03F1AB               ;$03F1A5 |
    JML.L CODE_JL_0482AC          ;$03F1A7 |

CODE_03F1AB:
    RTL                           ;$03F1AB |

CODE_FL_03F1AC:
    LDY.B $39                     ;$03F1AC |
    TYX                           ;$03F1AE |
    LDA.W $368E,X                 ;$03F1AF |
    BIT.W ButtonMap_P2MoveLR,X    ;$03F1B2 |
    BNE CODE_03F1D4               ;$03F1B5 |
    AND.W P2_CurrentXDirectionalInput,X;$03F1B7 |
    BEQ CODE_03F1CD               ;$03F1BA |
    TAX                           ;$03F1BC |
    LDA.W #$0028                  ;$03F1BD |
    JSL.L CODE_FL_03EBC9          ;$03F1C0 |
    BCC CODE_03F1DF               ;$03F1C4 |
    LDY.W #$0004                  ;$03F1C6 |
    JML.L CODE_JL_0482AC          ;$03F1C9 |

CODE_03F1CD:
    LDY.W #$0006                  ;$03F1CD |
    JML.L CODE_JL_0482AC          ;$03F1D0 |

CODE_03F1D4:
    LDA.B $A2,X                   ;$03F1D4 |
    BNE CODE_03F1EF               ;$03F1D6 |
    LDY.W #$0000                  ;$03F1D8 |
    JML.L CODE_JL_0482AC          ;$03F1DB |

CODE_03F1DF:
    LDA.W $7489,Y                 ;$03F1DF |
    BEQ CODE_03F1EF               ;$03F1E2 |
    CMP.W $7485,Y                 ;$03F1E4 |
    BEQ CODE_03F1EF               ;$03F1E7 |
    TYX                           ;$03F1E9 |
    STZ.B $A2,X                   ;$03F1EA |
    STZ.W $74C9,X                 ;$03F1EC |

CODE_03F1EF:
    RTL                           ;$03F1EF |
    LDY.B $39                     ;$03F1F0 |
    TYX                           ;$03F1F2 |
    LDA.W $368E,X                 ;$03F1F3 |
    BIT.W #$0400                  ;$03F1F6 |
    BNE CODE_03F205               ;$03F1F9 |
    BIT.W #$0800                  ;$03F1FB |
    BNE CODE_03F20D               ;$03F1FE |
    BIT.W ButtonMap_P2Attack,X    ;$03F200 |
    BNE CODE_03F20D               ;$03F203 |

CODE_03F205:
    LDY.W #$0000                  ;$03F205 |
    LDA.B $A2,X                   ;$03F208 |
    BEQ CODE_03F21F               ;$03F20A |
    RTL                           ;$03F20C |

CODE_03F20D:
    LDY.W #$0002                  ;$03F20D |
    BIT.W #$0300                  ;$03F210 |
    BEQ CODE_03F218               ;$03F213 |
    LDY.W #$0000                  ;$03F215 |

CODE_03F218:
    TYA                           ;$03F218 |
    STA.W $74AD,X                 ;$03F219 |
    LDY.W #$0024                  ;$03F21C |

CODE_03F21F:
    JML.L CODE_JL_0482AC          ;$03F21F |

CODE_FL_03F223:
    LDY.B $39                     ;$03F223 |
    TYX                           ;$03F225 |
    LDA.W $368E,X                 ;$03F226 |
    AND.W P2_CurrentXDirectionalInput,X;$03F229 |
    BEQ CODE_03F23F               ;$03F22C |
    TAX                           ;$03F22E |
    LDA.W #$0028                  ;$03F22F |
    JSL.L CODE_FL_03EBC9          ;$03F232 |
    BCC CODE_03F251               ;$03F236 |
    LDY.W #$0004                  ;$03F238 |
    JML.L CODE_JL_0482AC          ;$03F23B |

CODE_03F23F:
    LDY.W #$0006                  ;$03F23F |
    JML.L CODE_JL_0482AC          ;$03F242 |
    LDA.B $A2,X                   ;$03F246 |
    BNE CODE_03F261               ;$03F248 |
    LDY.W #$0000                  ;$03F24A |
    JML.L CODE_JL_0482AC          ;$03F24D |

CODE_03F251:
    LDA.W $7489,Y                 ;$03F251 |
    BEQ CODE_03F261               ;$03F254 |
    CMP.W $7485,Y                 ;$03F256 |
    BEQ CODE_03F261               ;$03F259 |
    TYX                           ;$03F25B |
    STZ.B $A2,X                   ;$03F25C |
    STZ.W $74C9,X                 ;$03F25E |

CODE_03F261:
    RTL                           ;$03F261 |

CODE_FL_03F262:
    LDY.B $39                     ;$03F262 |
    TYX                           ;$03F264 |
    LDA.W $368E,Y                 ;$03F265 |
    BIT.W ButtonMap_P2MoveLR,X    ;$03F268 |
    BNE CODE_03F28C               ;$03F26B |
    AND.W P2_CurrentXDirectionalInput,Y;$03F26D |
    BEQ CODE_03F285               ;$03F270 |
    LDA.W $7489,Y                 ;$03F272 |
    BEQ CODE_03F293               ;$03F275 |
    CMP.W $7485,Y                 ;$03F277 |
    BEQ CODE_03F293               ;$03F27A |
    LDA.W $36FA,Y                 ;$03F27C |
    EOR.W #$8000                  ;$03F27F |
    STA.W $36FA,Y                 ;$03F282 |

CODE_03F285:
    LDY.W #$0006                  ;$03F285 |
    JML.L CODE_JL_0482AC          ;$03F288 |

CODE_03F28C:
    LDY.W #$0002                  ;$03F28C |
    JML.L CODE_JL_0482AC          ;$03F28F |

CODE_03F293:
    RTL                           ;$03F293 |

CODE_FL_03F294:
    LDY.B $39                     ;$03F294 |
    TYX                           ;$03F296 |
    LDA.W $368E,Y                 ;$03F297 |
    AND.W P2_CurrentXDirectionalInput,Y;$03F29A |
    BEQ CODE_03F2B2               ;$03F29D |
    LDA.W $7489,Y                 ;$03F29F |
    BEQ CODE_03F2C0               ;$03F2A2 |
    CMP.W $7485,Y                 ;$03F2A4 |
    BEQ CODE_03F2C0               ;$03F2A7 |
    LDA.W $36FA,Y                 ;$03F2A9 |
    EOR.W #$8000                  ;$03F2AC |
    STA.W $36FA,Y                 ;$03F2AF |

CODE_03F2B2:
    LDY.W #$0006                  ;$03F2B2 |
    JML.L CODE_JL_0482AC          ;$03F2B5 |
    LDY.W #$0002                  ;$03F2B9 |
    JML.L CODE_JL_0482AC          ;$03F2BC |

CODE_03F2C0:
    RTL                           ;$03F2C0 |

CODE_FL_03F2C1:
    LDY.B $39                     ;$03F2C1 |
    TYX                           ;$03F2C3 |
    LDA.W $368E,X                 ;$03F2C4 |
    AND.W ButtonMap_P2Crouch,X    ;$03F2C7 |
    BEQ CODE_03F2CD               ;$03F2CA |
    RTL                           ;$03F2CC |

CODE_03F2CD:
    LDY.W #$0012                  ;$03F2CD |
    LDA.W $36EA,X                 ;$03F2D0 |
    BEQ CODE_03F2DF               ;$03F2D3 |
    LDY.W #$0000                  ;$03F2D5 |
    LDA.B $A2,X                   ;$03F2D8 |
    BEQ CODE_03F2DF               ;$03F2DA |
    LDY.W #$0002                  ;$03F2DC |

CODE_03F2DF:
    JML.L CODE_JL_0482AC          ;$03F2DF |

CODE_FL_03F2E3:
    LDY.B $39                     ;$03F2E3 |
    LDA.W $368E,Y                 ;$03F2E5 |
    AND.W P2_CurrentXDirectionalInput,Y;$03F2E8 |
    BEQ CODE_03F326               ;$03F2EB |
    TAX                           ;$03F2ED |
    LDA.W $7495,Y                 ;$03F2EE |
    CMP.W #$0004                  ;$03F2F1 |
    BNE CODE_03F314               ;$03F2F4 |
    LDA.W $7485,Y                 ;$03F2F6 |
    CMP.W $36FA,Y                 ;$03F2F9 |
    BEQ CODE_03F30D               ;$03F2FC |
    LDA.W #$0028                  ;$03F2FE |
    JSL.L CODE_FL_03EBC9          ;$03F301 |
    LDY.B $39                     ;$03F305 |
    BCC CODE_03F326               ;$03F307 |
    JSL.L CODE_FL_03ACE9          ;$03F309 |

CODE_03F30D:
    LDY.W #$0004                  ;$03F30D |
    JML.L CODE_JL_0482AC          ;$03F310 |

CODE_03F314:
    LDA.W #$0028                  ;$03F314 |
    JSL.L CODE_FL_03EBC9          ;$03F317 |
    LDY.B $39                     ;$03F31B |
    BCS CODE_03F30D               ;$03F31D |
    LDY.W #$0002                  ;$03F31F |
    JML.L CODE_JL_0482AC          ;$03F322 |

CODE_03F326:
    TYX                           ;$03F326 |
    LDA.B $A2,X                   ;$03F327 |
    BNE CODE_03F332               ;$03F329 |
    LDY.W #$0000                  ;$03F32B |
    JML.L CODE_JL_0482AC          ;$03F32E |

CODE_03F332:
    RTL                           ;$03F332 |

CODE_FL_03F333:
    LDY.B $39                     ;$03F333 |
    LDA.W Obj_YSpeed,Y            ;$03F335 |
    BPL CODE_03F33B               ;$03F338 |
    RTL                           ;$03F33A |

CODE_03F33B:
    LDA.W #$0000                  ;$03F33B |
    STA.W $74C1,Y                 ;$03F33E |
    LDY.W #$0012                  ;$03F341 |
    JML.L CODE_JL_0482AC          ;$03F344 |

CODE_FL_03F348:
    LDY.B $39                     ;$03F348 |
    LDA.W $36F2,Y                 ;$03F34A |
    BNE CODE_03F350               ;$03F34D |
    RTL                           ;$03F34F |

CODE_03F350:
    PHP                           ;$03F350 |
    PLA                           ;$03F351 |
    PLA                           ;$03F352 |
    JML.L CODE_JL_048A6E          ;$03F353 |

CODE_FL_03F357:
    LDA.W $36F2,Y                 ;$03F357 |
    BEQ CODE_03F35D               ;$03F35A |
    RTL                           ;$03F35C |

CODE_03F35D:
    LDY.W #$0000                  ;$03F35D |
    JML.L CODE_JL_0482AC          ;$03F360 |

CODE_FL_03F364:
    LDX.B $39                     ;$03F364 |
    LDA.W $368E,X                 ;$03F366 |
    AND.W P2_CurrentXDirectionalInput,X;$03F369 |
    BEQ CODE_03F381               ;$03F36C |
    STA.B WorkRAM_Start           ;$03F36E |
    TAX                           ;$03F370 |
    LDA.W #$0028                  ;$03F371 |
    JSL.L CODE_FL_03EBC9          ;$03F374 |
    BCC CODE_03F381               ;$03F378 |
    LDY.W #$0004                  ;$03F37A |
    JML.L CODE_JL_0482AC          ;$03F37D |

CODE_03F381:
    LDX.B $39                     ;$03F381 |
    DEC.W Obj_VAR2,X              ;$03F383 |
    BPL CODE_03F397               ;$03F386 |
    LDY.W #$0002                  ;$03F388 |
    LDA.B $A2,X                   ;$03F38B |
    BNE CODE_03F392               ;$03F38D |
    LDY.W #$0000                  ;$03F38F |

CODE_03F392:
    TYA                           ;$03F392 |
    JML.L CODE_JL_0482AC          ;$03F393 |

CODE_03F397:
    RTL                           ;$03F397 |

CODE_FL_03F398:
    LDX.W $753D,Y                 ;$03F398 |
    SEC                           ;$03F39B |
    BMI CODE_03F3A6               ;$03F39C |
    CPX.W #$0008                  ;$03F39E |
    BCC CODE_03F3A6               ;$03F3A1 |

CODE_FL_03F3A3:
    JSR.W (LOOSE_OP_03F39F,X)     ;$03F3A3 |

CODE_03F3A6:
    RTL                           ;$03F3A6 |
    db $BC,$F3,$AB,$F3            ;$03F3A7 |
    TYX                           ;$03F3AB |
    LDA.B $A2,X                   ;$03F3AC |
    SEC                           ;$03F3AE |
    SBC.W #$0140                  ;$03F3AF |
    BCS CODE_03F3B6               ;$03F3B2 |
    SEC                           ;$03F3B4 |
    RTS                           ;$03F3B5 |

CODE_03F3B6:
    JSR.W CODE_FN_03F3DD          ;$03F3B6 |
    BCC CODE_03F3BC               ;$03F3B9 |
    RTS                           ;$03F3BB |

CODE_03F3BC:
    JSR.W CODE_FN_03F3CC          ;$03F3BC |
    LDA.W #$0004                  ;$03F3BF |
    BCC CODE_03F3C7               ;$03F3C2 |
    LDA.W #$0006                  ;$03F3C4 |

CODE_03F3C7:
    STA.W $753D,Y                 ;$03F3C7 |
    CLC                           ;$03F3CA |
    RTS                           ;$03F3CB |

CODE_FN_03F3CC:
    LDA.W Obj_VAR1,Y              ;$03F3CC |
    ASL A                         ;$03F3CF |
    LDA.W $36FA,Y                 ;$03F3D0 |
    BMI CODE_03F3D9               ;$03F3D3 |
    BCS CODE_03F3DB               ;$03F3D5 |

CODE_03F3D7:
    CLC                           ;$03F3D7 |
    RTS                           ;$03F3D8 |

CODE_03F3D9:
    BCS CODE_03F3D7               ;$03F3D9 |

CODE_03F3DB:
    SEC                           ;$03F3DB |
    RTS                           ;$03F3DC |

CODE_FN_03F3DD:
    LDA.W $767F,Y                 ;$03F3DD |
    LSR A                         ;$03F3E0 |
    STA.B WorkRAM_Start           ;$03F3E1 |
    LDA.W $74C9,Y                 ;$03F3E3 |
    ASL A                         ;$03F3E6 |
    ADC.B WorkRAM_Start           ;$03F3E7 |
    TAX                           ;$03F3E9 |
    LDA.L DATA8_03F3F0,X          ;$03F3EA |
    LSR A                         ;$03F3EE |
    RTS                           ;$03F3EF |

DATA8_03F3F0:
    db $01,$01,$01,$00,$00,$00,$00,$00;$03F3F0 |
    db $00,$01,$00,$00            ;$03F3F8 |

CODE_FL_03F3FC:
    LDY.B $39                     ;$03F3FC |
    LDA.W #$0002                  ;$03F3FE |
    CMP.W $36CE,Y                 ;$03F401 |
    CLC                           ;$03F404 |
    BEQ CODE_03F408               ;$03F405 |
    SEC                           ;$03F407 |

CODE_03F408:
    RTL                           ;$03F408 |
    LDX.B $39                     ;$03F409 |
    LDY.W Obj_VAR2,X              ;$03F40B |
    BNE CODE_03F428               ;$03F40E |
    LDA.W $368E,X                 ;$03F410 |
    AND.W #$0300                  ;$03F413 |
    BEQ CODE_03F42B               ;$03F416 |
    LDY.W #$0008                  ;$03F418 |
    JSL.L CODE_FL_03EC17          ;$03F41B |
    BCC CODE_03F42B               ;$03F41F |
    LDY.W #$0012                  ;$03F421 |
    JML.L CODE_JL_0482AC          ;$03F424 |

CODE_03F428:
    DEC.W Obj_VAR2,X              ;$03F428 |

CODE_03F42B:
    LDY.B $39                     ;$03F42B |
    RTL                           ;$03F42D |
    LDY.B $39                     ;$03F42E |
    LDA.W $36EA,Y                 ;$03F430 |
    BNE CODE_03F436               ;$03F433 |
    RTL                           ;$03F435 |

CODE_03F436:
    LDY.W #$0000                  ;$03F436 |
    JML.L CODE_JL_0482AC          ;$03F439 |
    DEC A                         ;$03F43D |
    CLC                           ;$03F43E |
    ADC.L DATA8_03F44F,X          ;$03F43F |
    AND.W #$00FF                  ;$03F443 |
    TAX                           ;$03F446 |
    LDA.L DATA8_03F45A,X          ;$03F447 |
    AND.W #$00FF                  ;$03F44B |
    RTL                           ;$03F44E |

DATA8_03F44F:
    db $50,$00,$0A,$00,$14,$1E,$28,$00;$03F44F |
    db $32,$3C,$46                ;$03F457 |

DATA8_03F45A:
    db $00,$01,$00,$02,$00,$01,$00,$02;$03F45A |
    db $00,$01,$01,$00,$00,$02,$01,$00;$03F462 |
    db $00,$02,$01,$00,$02,$02,$00,$00;$03F46A |
    db $00,$00,$00,$01,$01,$01,$00,$01;$03F472 |
    db $00,$00,$00,$02,$00,$01,$02,$01;$03F47A |
    db $01,$00,$00,$00,$02,$00,$00,$01;$03F482 |
    db $01,$02,$02,$02,$00,$01,$01,$01;$03F48A |
    db $00,$00,$00,$00,$00,$01,$00,$01;$03F492 |
    db $02,$01,$00,$00,$00,$02,$01,$00;$03F49A |
    db $00,$01,$01,$02,$00,$00,$02,$00;$03F4A2 |
    db $00,$00,$00,$00,$00,$00,$00,$00;$03F4AA |
    db $00,$00                    ;$03F4B2 |

CODE_FL_03F4B4:
    LDY.B $39                     ;$03F4B4 |
    TYX                           ;$03F4B6 |
    LDY.W #$0002                  ;$03F4B7 |
    LDA.W $368E,X                 ;$03F4BA |
    BIT.W ButtonMap_P2MoveLR,X    ;$03F4BD |
    BNE CODE_03F4E4               ;$03F4C0 |
    AND.W P2_CurrentXDirectionalInput,X;$03F4C2 |
    BEQ CODE_03F4EE               ;$03F4C5 |
    XBA                           ;$03F4C7 |
    TAX                           ;$03F4C8 |
    LDA.L DATA8_03B009,X          ;$03F4C9 |
    LDX.B $39                     ;$03F4CD |
    AND.W #$FF00                  ;$03F4CF |
    BEQ CODE_03F4EE               ;$03F4D2 |
    LDY.W #$0006                  ;$03F4D4 |
    CMP.W $36FA,X                 ;$03F4D7 |
    BNE CODE_03F4E4               ;$03F4DA |
    LDA.W $7509,X                 ;$03F4DC |
    BNE CODE_03F4E8               ;$03F4DF |
    LDY.W #$0004                  ;$03F4E1 |

CODE_03F4E4:
    JML.L CODE_JL_0482AC          ;$03F4E4 |

CODE_03F4E8:
    LDA.W $368E,X                 ;$03F4E8 |
    AND.W P2_CurrentXDirectionalInput,X;$03F4EB |

CODE_03F4EE:
    STA.W $7509,X                 ;$03F4EE |
    LDY.W #$0000                  ;$03F4F1 |
    LDA.B $A2,X                   ;$03F4F4 |
    BEQ CODE_03F4E4               ;$03F4F6 |
    TXY                           ;$03F4F8 |
    RTL                           ;$03F4F9 |

CODE_FL_03F4FA:
    LDY.B $39                     ;$03F4FA |
    LDA.W Current_Lives,Y         ;$03F4FC |
    BEQ CODE_03F51F               ;$03F4FF |
    BMI CODE_03F51F               ;$03F501 |
    LDA.W $36C6,Y                 ;$03F503 |
    BNE CODE_03F51F               ;$03F506 |
    LDA.W #$0000                  ;$03F508 |
    STA.W $7633,Y                 ;$03F50B |
    LDA.W AbilityTable,Y          ;$03F50E |
    CMP.W #$0004                  ;$03F511 |
    BNE CODE_03F51F               ;$03F514 |
    LDA.W $368E,Y                 ;$03F516 |
    AND.W ButtonMap_P2Shield,Y    ;$03F519 |
    SEC                           ;$03F51C |
    BNE CODE_03F520               ;$03F51D |

CODE_03F51F:
    CLC                           ;$03F51F |

CODE_03F520:
    RTL                           ;$03F520 |

CODE_FL_03F521:
    LDA.W Current_Lives,Y         ;$03F521 |
    BEQ CODE_03F555               ;$03F524 |
    BMI CODE_03F555               ;$03F526 |
    LDA.W $36C6,Y                 ;$03F528 |
    BNE CODE_03F555               ;$03F52B |
    LDA.W AbilityTable,Y          ;$03F52D |
    CMP.W #$0004                  ;$03F530 |
    BNE CODE_03F555               ;$03F533 |
    LDA.W $748D,Y                 ;$03F535 |
    CMP.W #$0000                  ;$03F538 |
    BNE CODE_03F555               ;$03F53B |
    LDA.W $368E,Y                 ;$03F53D |
    AND.W ButtonMap_P2Shield,Y    ;$03F540 |
    BEQ CODE_03F555               ;$03F543 |
    LDA.W #$0218                  ;$03F545 |
    LDX.W #$0000                  ;$03F548 |
    JSL.L CODE_FL_03D6D2          ;$03F54B |
    LDA.W #$0008                  ;$03F54F |
    STA.W $7633,Y                 ;$03F552 |

CODE_03F555:
    RTL                           ;$03F555 |

CODE_FL_03F556:
    LDY.B $39                     ;$03F556 |
    LDA.W AbilityTable,Y          ;$03F558 |
    CMP.W #$0004                  ;$03F55B |
    BNE CODE_03F57D               ;$03F55E |
    LDA.W $7633,Y                 ;$03F560 |
    BEQ CODE_03F584               ;$03F563 |
    DEC A                         ;$03F565 |
    STA.W $7633,Y                 ;$03F566 |
    BNE CODE_03F57C               ;$03F569 |
    LDX.W $7435,Y                 ;$03F56B |
    LDA.L DATA8_03F5AF,X          ;$03F56E |
    STA.W Obj_TickCallbackAddr,Y  ;$03F572 |
    LDA.L DATA8_03F5B3,X          ;$03F575 |
    STA.W Obj_TickCallbackBank,Y  ;$03F579 |

CODE_03F57C:
    RTL                           ;$03F57C |

CODE_03F57D:
    LDA.W #$0000                  ;$03F57D |
    STA.W $7633,Y                 ;$03F580 |
    RTL                           ;$03F583 |

CODE_03F584:
    LDA.W Current_Lives,Y         ;$03F584 |
    BEQ CODE_03F57C               ;$03F587 |
    BMI CODE_03F57C               ;$03F589 |
    LDA.W $36C6,Y                 ;$03F58B |
    BNE CODE_03F57C               ;$03F58E |
    LDA.W AbilityTable,Y          ;$03F590 |
    CMP.W #$0004                  ;$03F593 |
    BNE CODE_03F57C               ;$03F596 |
    LDA.W $7491,Y                 ;$03F598 |
    CMP.W #$002C                  ;$03F59B |
    BNE CODE_03F57C               ;$03F59E |
    LDA.W P1_Frame_Gameplay,Y     ;$03F5A0 |
    AND.W ButtonMap_P2Shield,Y    ;$03F5A3 |
    BEQ CODE_03F57C               ;$03F5A6 |
    LDA.W #$0008                  ;$03F5A8 |
    STA.W $7633,Y                 ;$03F5AB |
    RTL                           ;$03F5AE |

DATA8_03F5AF:
    db $66,$BF,$F0,$AC            ;$03F5AF |

DATA8_03F5B3:
    db $02,$00,$04,$00            ;$03F5B3 |

CODE_FL_03F5B7:
    LDY.B $39                     ;$03F5B7 |
    LDA.W $368E,Y                 ;$03F5B9 |
    AND.W #$0C00                  ;$03F5BC |
    STA.W $36C2,Y                 ;$03F5BF |
    RTL                           ;$03F5C2 |

CODE_FL_03F5C3:
    LDY.B $39                     ;$03F5C3 |
    LDA.W $75CB,Y                 ;$03F5C5 |
    BNE CODE_03F60F               ;$03F5C8 |
    LDA.W P1_Frame_Gameplay,Y     ;$03F5CA |
    AND.W ButtonMap_P2Summon,Y    ;$03F5CD |
    BEQ CODE_03F60F               ;$03F5D0 |
    LDA.W Current_SubGame         ;$03F5D2 |
    CMP.W #$0005                  ;$03F5D5 |
    BNE CODE_03F60F               ;$03F5D8 |
    LDA.W $7B20                   ;$03F5DA |
    AND.W #$00FF                  ;$03F5DD |
    CMP.W #$0001                  ;$03F5E0 |
    BMI CODE_03F60F               ;$03F5E3 |
    BNE CODE_03F5F0               ;$03F5E5 |
    LDX.W AbilityTable,Y          ;$03F5E7 |
    JSL.L CODE_FL_CFA9A8          ;$03F5EA |
    BNE CODE_03F60F               ;$03F5EE |

CODE_03F5F0:
    LDA.W P1_Frame_Gameplay,Y     ;$03F5F0 |
    AND.W ButtonMap_P2Summon,Y    ;$03F5F3 |
    STA.W Obj_VAR3,Y              ;$03F5F6 |
    LDA.W $7491,Y                 ;$03F5F9 |
    CMP.W #$0046                  ;$03F5FC |
    SEC                           ;$03F5FF |
    BEQ CODE_03F610               ;$03F600 |
    PHP                           ;$03F602 |
    PLA                           ;$03F603 |
    PLA                           ;$03F604 |
    LDA.W #$8ADC                  ;$03F605 |
    STA.W Obj_TickCallbackAddr,Y  ;$03F608 |
    JML.L CODE_JL_04836E          ;$03F60B |

CODE_03F60F:
    CLC                           ;$03F60F |

CODE_03F610:
    RTL                           ;$03F610 |

CODE_FL_03F611:
    LDY.B $39                     ;$03F611 |
    LDA.W P1_Frame_Gameplay,Y     ;$03F613 |
    AND.W #$D080                  ;$03F616 |
    BEQ CODE_03F623               ;$03F619 |
    LDA.W #$0000                  ;$03F61B |
    STA.W Obj_VAR5,Y              ;$03F61E |
    BRA CODE_03F654               ;$03F621 |

CODE_03F623:
    LDA.W ButtonMap_P2Summon,Y    ;$03F623 |
    ORA.W #$0330                  ;$03F626 |
    AND.W P1_Frame_Gameplay,Y     ;$03F629 |
    BEQ CODE_03F654               ;$03F62C |
    LDA.W $7B20                   ;$03F62E |
    AND.W #$00FF                  ;$03F631 |
    CMP.W #$0001                  ;$03F634 |
    BMI CODE_03F654               ;$03F637 |
    BNE CODE_03F646               ;$03F639 |
    LDX.W AbilityTable,Y          ;$03F63B |
    BEQ CODE_03F646               ;$03F63E |
    JSL.L CODE_FL_CFA9A8          ;$03F640 |
    BNE CODE_03F654               ;$03F644 |

CODE_03F646:
    LDA.W ButtonMap_P2Summon,Y    ;$03F646 |
    ORA.W #$0330                  ;$03F649 |
    AND.W $368E,Y                 ;$03F64C |
    STA.W Obj_VAR3,Y              ;$03F64F |
    SEC                           ;$03F652 |
    RTL                           ;$03F653 |

CODE_03F654:
    CLC                           ;$03F654 |
    RTL                           ;$03F655 |

CODE_JL_03F656:
    LDA.W #$0001                  ;$03F656 |
    STA.W Shooting_State          ;$03F659 |
    LDA.W #$0004                  ;$03F65C |
    STA.W $7549,Y                 ;$03F65F |
    JSL.L CODE_FL_03A28B          ;$03F662 |

CODE_JL_03F666:
    LDX.W #$004A                  ;$03F666 |
    JSL.L CODE_FL_038DBA          ;$03F669 |
    LDA.W #$0000                  ;$03F66D |
    STA.W Obj_VAR3,Y              ;$03F670 |
    LDA.W #$8E5A                  ;$03F673 |
    JSL.L CODE_FL_059AF2          ;$03F676 |
    LDA.W #$0002                  ;$03F67A |
    STA.W $35E3,Y                 ;$03F67D |
    LDA.W #$0148                  ;$03F680 |
    STA.W Obj_Pose,Y              ;$03F683 |
    LDA.W #$0210                  ;$03F686 |
    LDX.W #$0000                  ;$03F689 |
    JSL.L CODE_FL_03D687          ;$03F68C |
    LDA.W #$0003                  ;$03F690 |
    STA.W Obj_TickCallbackBank,Y  ;$03F693 |
    LDA.W #$F69C                  ;$03F696 |
    STA.W Obj_TickCallbackAddr,Y  ;$03F699 |
    LDA.W #$0148                  ;$03F69C |
    JSL.L CODE_FL_03F787          ;$03F69F |
    JSL.L CODE_FL_03F807          ;$03F6A3 |
    JSL.L CODE_FL_03A4A4          ;$03F6A7 |
    JSL.L CODE_FL_03B414          ;$03F6AB |
    JSL.L CODE_FL_03F834          ;$03F6AF |
    BCC CODE_03F6BF               ;$03F6B3 |
    LDA.W #$0000                  ;$03F6B5 |
    LDX.W #$89E4                  ;$03F6B8 |
    JSL.L CODE_FL_03D6A0          ;$03F6BB |

CODE_03F6BF:
    JSL.L CODE_FL_03F731          ;$03F6BF |
    JML.L CODE_JP_028DA5          ;$03F6C3 |

CODE_JL_03F6C7:
    LDA.W #$0001                  ;$03F6C7 |
    STA.W Shooting_State          ;$03F6CA |
    LDA.W #$0004                  ;$03F6CD |
    STA.W $7549,Y                 ;$03F6D0 |
    JSL.L CODE_FL_03A28B          ;$03F6D3 |
    JSL.L CODE_FL_03EA98          ;$03F6D7 |

CODE_JL_03F6DB:
    LDX.W #$004A                  ;$03F6DB |
    JSL.L CODE_FL_038DBA          ;$03F6DE |
    LDA.W #$0000                  ;$03F6E2 |
    STA.W Obj_VAR3,Y              ;$03F6E5 |
    LDA.W #$0002                  ;$03F6E8 |
    STA.W $35E3,Y                 ;$03F6EB |
    LDA.W #$001C                  ;$03F6EE |
    STA.W Obj_Pose,Y              ;$03F6F1 |
    LDA.W #$0214                  ;$03F6F4 |
    LDX.W #$0000                  ;$03F6F7 |
    JSL.L CODE_FL_03D687          ;$03F6FA |
    LDA.W #$0003                  ;$03F6FE |
    STA.W Obj_TickCallbackBank,Y  ;$03F701 |
    LDA.W #$F70A                  ;$03F704 |
    STA.W Obj_TickCallbackAddr,Y  ;$03F707 |
    LDA.W #$001C                  ;$03F70A |
    JSL.L CODE_FL_03F787          ;$03F70D |
    JSL.L CODE_FL_03F807          ;$03F711 |
    JSL.L CODE_FL_03A4A4          ;$03F715 |
    JSL.L CODE_FL_03B420          ;$03F719 |
    JSL.L CODE_FL_03F834          ;$03F71D |
    BCC CODE_03F72D               ;$03F721 |
    LDA.W #$0000                  ;$03F723 |
    LDX.W #$89E4                  ;$03F726 |
    JSL.L CODE_FL_03D6A0          ;$03F729 |

CODE_03F72D:
    JML.L CODE_JL_04830C          ;$03F72D |

CODE_FL_03F731:
    LDY.B $39                     ;$03F731 |
    LDA.B $39                     ;$03F733 |
    EOR.W #$0006                  ;$03F735 |
    TAX                           ;$03F738 |
    LDA.W Obj_Category,X          ;$03F739 |
    BPL CODE_03F763               ;$03F73C |
    LDA.W $368E,X                 ;$03F73E |
    AND.W #$C0C0                  ;$03F741 |
    BEQ CODE_03F763               ;$03F744 |
    LDA.W Obj_XPosition,Y         ;$03F746 |
    STA.B $2A                     ;$03F749 |
    LDA.W Obj_YPosition,Y         ;$03F74B |
    STA.B $2C                     ;$03F74E |
    LDA.W #$0012                  ;$03F750 |
    JSL.L CallRNG_ModA            ;$03F753 |
    INC A                         ;$03F757 |
    JSL.L CODE_FL_03996C          ;$03F758 |
    TAX                           ;$03F75C |
    LDA.W #$0001                  ;$03F75D |
    STA.W $7AC1                   ;$03F760 |

CODE_03F763:
    RTL                           ;$03F763 |
    LDA.W #$000A                  ;$03F764 |
    STA.W Current_Lives,X         ;$03F767 |
    STA.W HelperHP,X              ;$03F76A |
    LDA.W Current_Lives,Y         ;$03F76D |
    CMP.W #$000F                  ;$03F770 |
    LDA.W #$0005                  ;$03F773 |
    BCS CODE_03F77B               ;$03F776 |
    LDA.W #$0003                  ;$03F778 |

CODE_03F77B:
    STA.B WorkRAM_Start           ;$03F77B |
    LDA.W Current_Lives,Y         ;$03F77D |
    SEC                           ;$03F780 |
    SBC.B WorkRAM_Start           ;$03F781 |
    STA.W Current_Lives,Y         ;$03F783 |
    RTL                           ;$03F786 |

CODE_FL_03F787:
    STA.B WorkRAM_Start           ;$03F787 |
    LDA.W #$4000                  ;$03F789 |
    STA.W $36FA,Y                 ;$03F78C |
    LDA.W $368E,Y                 ;$03F78F |
    AND.W #$0F00                  ;$03F792 |
    XBA                           ;$03F795 |
    STA.B CompressedDataAddr      ;$03F796 |
    TAX                           ;$03F798 |
    LDA.L DATA8_03F7B6,X          ;$03F799 |
    AND.W #$00FF                  ;$03F79D |
    TAX                           ;$03F7A0 |
    JSR.W (DATA8_03F7C6,X)        ;$03F7A1 |
    BCC CODE_03F7B5               ;$03F7A4 |
    LDX.B CompressedDataAddr      ;$03F7A6 |
    LDA.L DATA8_03F7B6,X          ;$03F7A8 |
    AND.W #$00FF                  ;$03F7AC |
    CLC                           ;$03F7AF |
    ADC.B WorkRAM_Start           ;$03F7B0 |
    STA.W Obj_Pose,Y              ;$03F7B2 |

CODE_03F7B5:
    RTL                           ;$03F7B5 |

DATA8_03F7B6:
    db $00,$00,$00,$00,$02,$02,$02,$00;$03F7B6 |
    db $04,$04,$04,$00,$00,$00,$00,$00;$03F7BE |

DATA8_03F7C6:
    db $CC,$F7,$E1,$F7,$F3,$F7    ;$03F7C6 |
    LDA.W Obj_VAR3,Y              ;$03F7CC |
    BEQ CODE_03F7D9               ;$03F7CF |
    BPL CODE_03F7D5               ;$03F7D1 |
    INC A                         ;$03F7D3 |
    INC A                         ;$03F7D4 |

CODE_03F7D5:
    DEC A                         ;$03F7D5 |
    STA.W Obj_VAR3,Y              ;$03F7D6 |

CODE_03F7D9:
    CMP.W #$0000                  ;$03F7D9 |
    SEC                           ;$03F7DC |
    BEQ CODE_03F7E0               ;$03F7DD |
    CLC                           ;$03F7DF |

CODE_03F7E0:
    RTS                           ;$03F7E0 |
    LDA.W Obj_VAR3,Y              ;$03F7E1 |
    INC A                         ;$03F7E4 |
    CMP.W #$0004                  ;$03F7E5 |
    CLC                           ;$03F7E8 |
    BMI CODE_03F7EF               ;$03F7E9 |
    LDA.W #$0004                  ;$03F7EB |
    SEC                           ;$03F7EE |

CODE_03F7EF:
    STA.W Obj_VAR3,Y              ;$03F7EF |
    RTS                           ;$03F7F2 |
    LDA.W Obj_VAR3,Y              ;$03F7F3 |
    DEC A                         ;$03F7F6 |
    CMP.W #$FFFC                  ;$03F7F7 |
    CLC                           ;$03F7FA |
    BEQ CODE_03F7FF               ;$03F7FB |
    BPL CODE_03F803               ;$03F7FD |

CODE_03F7FF:
    LDA.W #$FFFC                  ;$03F7FF |
    SEC                           ;$03F802 |

CODE_03F803:
    STA.W Obj_VAR3,Y              ;$03F803 |
    RTS                           ;$03F806 |

CODE_FL_03F807:
    LDA.W $368E,Y                 ;$03F807 |
    AND.W #$0F00                  ;$03F80A |
    BEQ CODE_03F82A               ;$03F80D |
    XBA                           ;$03F80F |
    TAX                           ;$03F810 |
    LDA.L DATA8_03AFF9,X          ;$03F811 |
    AND.W #$FF00                  ;$03F815 |
    STA.W Obj_VAR1,Y              ;$03F818 |
    LDX.W #$0300                  ;$03F81B |
    JSL.L CODE_FL_059CC6          ;$03F81E |
    STA.W Obj_XSpeed,Y            ;$03F822 |
    TXA                           ;$03F825 |
    STA.W Obj_YSpeed,Y            ;$03F826 |
    RTL                           ;$03F829 |

CODE_03F82A:
    LDA.W #$0000                  ;$03F82A |
    STA.W Obj_XSpeed,Y            ;$03F82D |
    STA.W Obj_YSpeed,Y            ;$03F830 |
    RTL                           ;$03F833 |

CODE_FL_03F834:
    LDA.W P1_Frame_Gameplay,Y     ;$03F834 |
    AND.W #$C0C0                  ;$03F837 |
    BEQ CODE_03F889               ;$03F83A |
    LDX.W $7435,Y                 ;$03F83C |
    LDA.L DATA8_03F8C8,X          ;$03F83F |
    STA.W ObjSlotMinimum          ;$03F843 |
    LDA.L DATA8_03F8CC,X          ;$03F846 |
    STA.W ObjSlotMaximum          ;$03F84A |
    TAX                           ;$03F84D |
    DEX                           ;$03F84E |
    DEX                           ;$03F84F |
    LDA.W Obj_Category,X          ;$03F850 |
    BPL CODE_03F876               ;$03F853 |
    DEX                           ;$03F855 |
    DEX                           ;$03F856 |
    LDA.W Obj_Category,X          ;$03F857 |
    BPL CODE_03F876               ;$03F85A |
    LDA.W #$0000                  ;$03F85C |
    STA.W $76D1                   ;$03F85F |
    LDA.W #$003B                  ;$03F862 |
    JSL.L CODE_FL_0398E3          ;$03F865 |
    LDA.W #$0002                  ;$03F869 |
    STA.W $76D1                   ;$03F86C |
    LDA.W #$003B                  ;$03F86F |
    JSL.L CODE_FL_0398E3          ;$03F872 |

CODE_03F876:
    LDA.W Obj_VAR2,Y              ;$03F876 |
    BNE CODE_03F880               ;$03F879 |
    LDA.W #$0201                  ;$03F87B |
    BNE CODE_03F886               ;$03F87E |

CODE_03F880:
    AND.W #$00FF                  ;$03F880 |
    ORA.W #$0200                  ;$03F883 |

CODE_03F886:
    STA.W Obj_VAR2,Y              ;$03F886 |

CODE_03F889:
    LDA.W Obj_VAR2,Y              ;$03F889 |
    BEQ CODE_03F8BE               ;$03F88C |
    SEP #$20                      ;$03F88E |
    DEC A                         ;$03F890 |
    REP #$20                      ;$03F891 |
    BNE CODE_03F8BB               ;$03F893 |
    CMP.W #$0000                  ;$03F895 |
    BEQ CODE_03F8BB               ;$03F898 |
    SEC                           ;$03F89A |
    SBC.W #$00FA                  ;$03F89B |
    STA.W Obj_VAR2,Y              ;$03F89E |
    LDX.W $7435,Y                 ;$03F8A1 |
    LDA.L DATA8_03F8C0,X          ;$03F8A4 |
    STA.W ObjSlotMinimum          ;$03F8A8 |
    LDA.L DATA8_03F8C4,X          ;$03F8AB |
    STA.W ObjSlotMaximum          ;$03F8AF |
    LDA.W #$003A                  ;$03F8B2 |
    JSL.L CODE_FL_0398E3          ;$03F8B5 |
    SEC                           ;$03F8B9 |
    RTL                           ;$03F8BA |

CODE_03F8BB:
    STA.W Obj_VAR2,Y              ;$03F8BB |

CODE_03F8BE:
    CLC                           ;$03F8BE |
    RTL                           ;$03F8BF |

DATA8_03F8C0:
    db $06,$00,$0E,$00            ;$03F8C0 |

DATA8_03F8C4:
    db $0A,$00,$12,$00            ;$03F8C4 |

DATA8_03F8C8:
    db $0A,$00,$12,$00            ;$03F8C8 |

DATA8_03F8CC:
    db $0E,$00,$16,$00,$FF,$FF,$FF,$FF;$03F8CC |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03F8D4 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03F8DC |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03F8E4 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03F8EC |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03F8F4 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03F8FC |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03F904 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03F90C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03F914 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03F91C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03F924 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03F92C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03F934 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03F93C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03F944 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03F94C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03F954 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03F95C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03F964 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03F96C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03F974 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03F97C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03F984 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03F98C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03F994 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03F99C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03F9A4 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03F9AC |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03F9B4 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03F9BC |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03F9C4 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03F9CC |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03F9D4 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03F9DC |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03F9E4 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03F9EC |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03F9F4 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03F9FC |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FA04 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FA0C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FA14 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FA1C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FA24 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FA2C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FA34 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FA3C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FA44 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FA4C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FA54 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FA5C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FA64 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FA6C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FA74 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FA7C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FA84 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FA8C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FA94 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FA9C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FAA4 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FAAC |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FAB4 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FABC |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FAC4 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FACC |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FAD4 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FADC |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FAE4 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FAEC |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FAF4 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FAFC |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FB04 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FB0C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FB14 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FB1C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FB24 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FB2C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FB34 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FB3C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FB44 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FB4C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FB54 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FB5C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FB64 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FB6C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FB74 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FB7C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FB84 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FB8C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FB94 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FB9C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FBA4 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FBAC |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FBB4 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FBBC |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FBC4 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FBCC |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FBD4 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FBDC |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FBE4 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FBEC |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FBF4 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FBFC |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FC04 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FC0C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FC14 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FC1C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FC24 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FC2C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FC34 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FC3C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FC44 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FC4C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FC54 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FC5C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FC64 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FC6C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FC74 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FC7C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FC84 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FC8C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FC94 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FC9C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FCA4 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FCAC |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FCB4 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FCBC |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FCC4 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FCCC |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FCD4 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FCDC |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FCE4 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FCEC |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FCF4 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FCFC |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FD04 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FD0C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FD14 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FD1C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FD24 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FD2C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FD34 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FD3C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FD44 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FD4C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FD54 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FD5C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FD64 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FD6C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FD74 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FD7C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FD84 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FD8C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FD94 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FD9C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FDA4 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FDAC |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FDB4 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FDBC |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FDC4 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FDCC |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FDD4 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FDDC |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FDE4 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FDEC |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FDF4 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FDFC |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FE04 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FE0C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FE14 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FE1C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FE24 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FE2C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FE34 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FE3C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FE44 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FE4C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FE54 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FE5C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FE64 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FE6C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FE74 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FE7C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FE84 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FE8C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FE94 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FE9C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FEA4 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FEAC |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FEB4 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FEBC |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FEC4 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FECC |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FED4 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FEDC |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FEE4 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FEEC |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FEF4 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FEFC |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FF04 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FF0C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FF14 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FF1C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FF24 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FF2C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FF34 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FF3C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FF44 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FF4C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FF54 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FF5C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FF64 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FF6C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FF74 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FF7C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FF84 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FF8C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FF94 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FF9C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FFA4 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FFAC |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FFB4 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FFBC |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FFC4 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FFCC |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FFD4 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FFDC |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FFE4 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FFEC |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$03FFF4 |
    db $FF,$FF,$FF,$FF            ;$03FFFC |
