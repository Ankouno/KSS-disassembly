
    ORG $048000


AS_Init_HelperSpawn:
    db $16,$EC,$A6,$40,$FF,$1B,$86,$73;$048000 |
    db $00,$FF,$02,$01,$03,$11,$80,$04;$048008 |
    db $01                        ;$048010 |
    LDA.W Obj_VAR0,Y              ;$048011 |
    JSL.L CODE_FL_029D2F          ;$048014 |
    JSL.L CODE_FL_03A28B          ;$048018 |
    LDA.W #$0040                  ;$04801C |
    STA.W $7491,Y                 ;$04801F |
    JSL.L CODE_FL_03A259          ;$048022 |
    JSL.L CODE_FL_03ACDE          ;$048026 |
    JSL.L CODE_FL_03AD1A          ;$04802A |
    JSL.L CODE_FL_03AD32          ;$04802E |
    LDA.W #$0000                  ;$048032 |
    STA.W $75DB,Y                 ;$048035 |
    STA.W $75CB,Y                 ;$048038 |
    STA.W $7583,Y                 ;$04803B |
    STA.W $745D,Y                 ;$04803E |
    STA.W $742F,Y                 ;$048041 |
    STA.W $752D,Y                 ;$048044 |
    STA.W $35FD                   ;$048047 |
    LDA.W #$0100                  ;$04804A |
    STA.W $74C5,Y                 ;$04804D |
    LDA.W #$0000                  ;$048050 |
    STA.W $748D,Y                 ;$048053 |
    JSL.L CODE_FL_03D6F9          ;$048056 |
    JSL.L CODE_FL_03D703          ;$04805A |
    JSL.L CODE_FL_03D70D          ;$04805E |
    LDA.W #$0002                  ;$048062 |
    STA.W $35E3,Y                 ;$048065 |
    LDA.W #$0010                  ;$048068 |
    STA.W $35EF,Y                 ;$04806B |
    LDA.W #$003C                  ;$04806E |
    STA.W Helper_Invincible,Y     ;$048071 |
    LDA.W #$0002                  ;$048074 |
    STA.W $35E7,Y                 ;$048077 |
    LDA.W #$0000                  ;$04807A |
    STA.W $35EB,Y                 ;$04807D |
    LDA.W #$0002                  ;$048080 |
    STA.W Helper_Inv_Time,Y       ;$048083 |
    LDA.W #$0000                  ;$048086 |
    LDX.W #$0000                  ;$048089 |
    JSL.L CODE_FL_03D6EB          ;$04808C |
    JSL.L CODE_FL_03ACF8          ;$048090 |
    JSL.L CODE_FL_03EDAB          ;$048094 |
    LDA.W #$0001                  ;$048098 |
    STA.W $7455,Y                 ;$04809B |
    LDA.W #$0000                  ;$04809E |
    STA.W $35E3,Y                 ;$0480A1 |
    JSL.L CODE_FL_03C5E7          ;$0480A4 |
    LDA.W Shooting_State          ;$0480A8 |
    BEQ CODE_0480B1               ;$0480AB |
    JML.L CODE_JL_03F6C7          ;$0480AD |

CODE_0480B1:
    LDA.W #$1648                  ;$0480B1 |
    LDX.W #$00C4                  ;$0480B4 |
    JSL.L SetScriptPointer        ;$0480B7 |
    LDA.W #$80C1                  ;$0480BB |
    STA.W Obj_TickCallbackAddr,Y  ;$0480BE |
    JSL.L AS_BeginAltInterpreter  ;$0480C1 |
    BCS CODE_0480E2               ;$0480C5 |
    JSL.L CODE_FL_03A4A4          ;$0480C7 |
    JSL.L CODE_FL_03B420          ;$0480CB |
    BPL CODE_0480DF               ;$0480CF |
    LDA.W Obj_YAcceleration,Y     ;$0480D1 |
    EOR.W #$FFFF                  ;$0480D4 |
    INC A                         ;$0480D7 |
    SEC                           ;$0480D8 |
    SBC.W #$0100                  ;$0480D9 |
    STA.W Obj_YSpeed,Y            ;$0480DC |

CODE_0480DF:
    JMP.W CODE_JL_04836E          ;$0480DF |

CODE_0480E2:
    JML.L CODE_JL_0490FD          ;$0480E2 |

DATA8_0480E6:
    db $1B,$86,$73,$00,$FF,$02,$01,$03;$0480E6 |
    db $F2,$80,$04,$01            ;$0480EE |
    JSL.L CODE_FL_03EAB6          ;$0480F2 |
    LDA.W #$80FC                  ;$0480F6 |
    STA.W Obj_TickCallbackAddr,Y  ;$0480F9 |
    RTL                           ;$0480FC |

AS_Init_Helper:
    db $33,$7C,$00,$18,$0B,$74,$11,$0B;$0480FD |
    db $81,$03,$E2,$81,$04,$01,$03,$51;$048105 |
    db $8A,$03,$01,$C0,$22,$81,$04,$15;$04810D |
    db $9E,$B1,$16,$EC,$A6,$33,$7C,$00;$048115 |
    db $C0,$7D,$ED,$03,$01        ;$04811D |
    LDY.B $39                     ;$048122 |
    JSL.L CODE_FL_03EB9A          ;$048124 |
    LDA.W #$0000                  ;$048128 |
    STA.W Obj_XSpeed,Y            ;$04812B |
    STA.W Obj_XAcceleration,Y     ;$04812E |
    STA.W Obj_YAcceleration,Y     ;$048131 |
    LDA.W $36FA,Y                 ;$048134 |
    STA.W Obj_VAR1,Y              ;$048137 |
    LDA.W Current_Lives,Y         ;$04813A |
    BEQ CODE_048166               ;$04813D |
    BMI CODE_048166               ;$04813F |
    LDA.W Wheelie_Rider           ;$048141 |
    BNE CODE_048173               ;$048144 |
    LDX.B $39                     ;$048146 |
    LDY.W Obj_VAR3,X              ;$048148 |
    CPY.W #$002C                  ;$04814B |
    BEQ CODE_048177               ;$04814E |
    CPY.W #$0038                  ;$048150 |
    BCC CODE_048158               ;$048153 |
    LDY.W #$0000                  ;$048155 |

CODE_048158:
    LDA.B [$99],Y                 ;$048158 |
    STA.W Obj_TickCallbackAddr,X  ;$04815A |
    LDA.B $9B                     ;$04815D |
    AND.W #$00FF                  ;$04815F |
    STA.W Obj_TickCallbackBank,X  ;$048162 |
    RTL                           ;$048165 |

CODE_048166:
    LDA.W #$0004                  ;$048166 |
    STA.W Obj_TickCallbackBank,Y  ;$048169 |
    LDA.W #$8ECC                  ;$04816C |
    STA.W Obj_TickCallbackAddr,Y  ;$04816F |
    RTL                           ;$048172 |

CODE_048173:
    JML.L CODE_JL_03DA9E          ;$048173 |

CODE_048177:
    LDA.W #$929D                  ;$048177 |
    STA.W Obj_TickCallbackAddr,X  ;$04817A |
    LDA.W #$0004                  ;$04817D |
    STA.W Obj_TickCallbackBank,X  ;$048180 |
    RTL                           ;$048183 |

CODE_FL_048184:
    LDY.W #$0004                  ;$048184 |
    LDA.W Obj_Category,Y          ;$048187 |
    BMI CODE_0481E1               ;$04818A |
    CMP.W #$0002                  ;$04818C |
    BEQ CODE_04819B               ;$04818F |
    CMP.W #$0004                  ;$048191 |
    BEQ CODE_04819B               ;$048194 |
    CMP.W #$0003                  ;$048196 |
    BNE CODE_0481E1               ;$048199 |

CODE_04819B:
    LDA.W Wheelie_Rider           ;$04819B |
    BNE CODE_0481E1               ;$04819E |
    LDA.W Obj_Table62BC,Y         ;$0481A0 |
    AND.W #$4000                  ;$0481A3 |
    BNE CODE_0481E1               ;$0481A6 |
    LDA.W $7491,Y                 ;$0481A8 |
    BMI CODE_0481E1               ;$0481AB |
    LDA.W $7AC1                   ;$0481AD |
    BNE CODE_0481E1               ;$0481B0 |
    LDA.W $7495                   ;$0481B2 |
    CMP.W #$0032                  ;$0481B5 |
    BEQ CODE_0481C2               ;$0481B8 |
    LDA.W P2_Hold                 ;$0481BA |
    STA.W $7AC1                   ;$0481BD |
    BNE CODE_0481C6               ;$0481C0 |

CODE_0481C2:
    JML.L CODE_JL_06D81D          ;$0481C2 |

CODE_0481C6:
    JSL.L CODE_FL_03C5E7          ;$0481C6 |
    LDY.W #$0004                  ;$0481CA |
    LDA.W #$0000                  ;$0481CD |
    LDX.W #$8A34                  ;$0481D0 |
    JSL.L CODE_FL_03D6EB          ;$0481D3 |
    LDA.W #$0004                  ;$0481D7 |
    LDX.W #$0040                  ;$0481DA |
    JSL.L CODE_FL_009AEB          ;$0481DD |

CODE_0481E1:
    RTL                           ;$0481E1 |
    JSL.L CODE_FL_04821F          ;$0481E2 |
    LDA.W #$0000                  ;$0481E6 |
    LDX.W #$0000                  ;$0481E9 |
    JSL.L CODE_FL_03D6EB          ;$0481EC |
    JSL.L CODE_FL_03C5E7          ;$0481F0 |
    LDA.W #$81FA                  ;$0481F4 |
    STA.W Obj_TickCallbackAddr,Y  ;$0481F7 |
    LDA.W $73A6                   ;$0481FA |
    BEQ CODE_048207               ;$0481FD |
    JSL.L CODE_FL_03A4FB          ;$0481FF |
    JML.L CODE_FL_03A5CB          ;$048203 |

CODE_048207:
    LDA.W Shooting_State          ;$048207 |
    BNE CODE_048217               ;$04820A |
    LDA.W Wheelie_Rider           ;$04820C |
    BNE CODE_04821B               ;$04820F |
    LDY.W #$0000                  ;$048211 |
    JMP.W CODE_JP_04827B          ;$048214 |

CODE_048217:
    JML.L CODE_JL_03F6C7          ;$048217 |

CODE_04821B:
    JML.L CODE_JL_03DA9E          ;$04821B |

CODE_FL_04821F:
    LDA.W Obj_VAR0,Y              ;$04821F |
    JSL.L CODE_FL_029D2F          ;$048222 |
    JSL.L CODE_FL_03A28B          ;$048226 |
    JSL.L CODE_FL_03ACDE          ;$04822A |
    JSL.L CODE_FL_03AD1A          ;$04822E |
    JSL.L CODE_FL_03AD32          ;$048232 |
    JSL.L CODE_FL_03EDAB          ;$048236 |
    JSL.L CODE_FL_058151          ;$04823A |
    LDA.W #$0000                  ;$04823E |
    STA.W $748D,Y                 ;$048241 |
    LDA.W #$0002                  ;$048244 |
    STA.W $35E3,Y                 ;$048247 |
    JSL.L CODE_FL_038D42          ;$04824A |
    JSL.L CODE_FL_03ACDE          ;$04824E |
    JSL.L CODE_FL_03AD1A          ;$048252 |
    JSL.L CODE_FL_03AD32          ;$048256 |
    JSL.L CODE_FL_03ACF8          ;$04825A |
    LDA.W #EndScript                  ;$04825E |
    STA.W Obj_TickLoopCallback,Y  ;$048261 |
    LDA.W #$B19E                  ;$048264 |
    STA.W Obj_DrawCallback,Y      ;$048267 |
    LDX.W $7549,Y                 ;$04826A |
    JSL.L CODE_FL_01D201          ;$04826D |
    LDY.B $39                     ;$048271 |
    LDA.W #$ADDB                  ;$048273 |
    JSL.L CODE_FL_05ABD0          ;$048276 |
    RTL                           ;$04827A |

CODE_JP_04827B:
    LDX.B $39                     ;$04827B |
    LDA.W AbilityTable,X          ;$04827D |
    ASL A                         ;$048280 |
    TAX                           ;$048281 |
    LDA.L DATA16_C4E048,X         ;$048282 |
    STA.W CurrentScriptPointer    ;$048286 |
    LDA.L DATA16_C4E06E,X         ;$048289 |
    AND.W #$00FF                  ;$04828D |
    STA.W $602A                   ;$048290 |
    TYX                           ;$048293 |
    JML.W [CurrentScriptPointer]  ;$048294 |
    LDX.B $39                     ;$048297 |
    LDA.W AbilityTable,X          ;$048299 |
    ASL A                         ;$04829C |
    TAX                           ;$04829D |
    SEP #$20                      ;$04829E |
    LDA.L DATA16_C4E06E,X         ;$0482A0 |
    STA.W $63BA                   ;$0482A4 |
    REP #$20                      ;$0482A7 |
    JMP.W CODE_JP_0482AF          ;$0482A9 |

CODE_JL_0482AC:
    PHB                           ;$0482AC |
    PLA                           ;$0482AD |
    PLA                           ;$0482AE |

CODE_JP_0482AF:
    LDA.W Wheelie_Rider           ;$0482AF |
    BNE CODE_0482D4               ;$0482B2 |
    LDA.W $3799                   ;$0482B4 |
    CMP.W #$DAD1                  ;$0482B7 |
    BNE CODE_0482D4               ;$0482BA |
    LDA.W $379B                   ;$0482BC |
    AND.W #$00FF                  ;$0482BF |
    CMP.W #$0003                  ;$0482C2 |
    BNE CODE_0482D4               ;$0482C5 |
    SEP #$20                      ;$0482C7 |
    LDA.B #$04                    ;$0482C9 |
    STA.B $9B                     ;$0482CB |
    REP #$20                      ;$0482CD |
    LDA.W #$E11A                  ;$0482CF |
    STA.B $99                     ;$0482D2 |

CODE_0482D4:
    LDX.B $39                     ;$0482D4 |
    LDA.B [$99],Y                 ;$0482D6 |
    STA.W Obj_TickCallbackAddr,X  ;$0482D8 |
    LDA.W $379B                   ;$0482DB |
    AND.W #$00FF                  ;$0482DE |
    STA.W Obj_TickCallbackBank,X  ;$0482E1 |
    JMP.W CODE_JL_04836E          ;$0482E4 |

CODE_JP_0482E7:
    PLA                           ;$0482E7 |
    PHB                           ;$0482E8 |
    PLA                           ;$0482E9 |

CODE_JP_0482EA:
    LDA.B [$99],Y                 ;$0482EA |
    STA.W $6340                   ;$0482EC |
    STA.W CurrentScriptPointer    ;$0482EF |
    LDA.W $63BA                   ;$0482F2 |
    STA.W $602A                   ;$0482F5 |
    LDY.B $39                     ;$0482F8 |
    JML.W [CurrentScriptPointer]  ;$0482FA |

CODE_FL_0482FD:
    LDA.W $748D,Y                 ;$0482FD |
    CMP.W #$0002                  ;$048300 |
    BEQ CODE_048306               ;$048303 |
    RTL                           ;$048305 |

CODE_048306:
    LDY.W #$0024                  ;$048306 |
    JMP.W CODE_JP_0482E7          ;$048309 |

CODE_JL_04830C:
    LDY.B $39                     ;$04830C |
    LDA.W $752D,Y                 ;$04830E |
    CMP.W $35FD                   ;$048311 |
    BEQ CODE_04831C               ;$048314 |
    LDA.W $35FD                   ;$048316 |
    STA.W $752D,Y                 ;$048319 |

CODE_04831C:
    LDA.W Shooting_State          ;$04831C |
    BNE CODE_04834D               ;$04831F |
    JSL.L CODE_FL_03EB5C          ;$048321 |
    BCS CODE_04834A               ;$048325 |
    LDY.B $39                     ;$048327 |
    LDA.W $7491,Y                 ;$048329 |
    CMP.W #$0026                  ;$04832C |
    BEQ CODE_04834D               ;$04832F |
    CMP.W #$002C                  ;$048331 |
    BEQ CODE_04834D               ;$048334 |
    LDA.W $7505,Y                 ;$048336 |
    AND.W #$0001                  ;$048339 |
    BNE CODE_04834D               ;$04833C |
    LDX.W #$00E0                  ;$04833E |
    LDY.W #$0090                  ;$048341 |
    JSL.L CODE_FL_03E883          ;$048344 |
    BCC CODE_04834D               ;$048348 |

CODE_04834A:
    JSR.W CODE_FN_048545          ;$04834A |

CODE_04834D:
    JSL.L CODE_FL_029112          ;$04834D |
    BCS CODE_04836A               ;$048351 |
    LDY.B $39                     ;$048353 |
    JSL.L CODE_FL_03EA1E          ;$048355 |
    BCS CODE_JL_04836E            ;$048359 |
    LDA.W $36CE,Y                 ;$04835B |
    CMP.W #$0002                  ;$04835E |
    BNE CODE_048366               ;$048361 |
    JSR.W CODE_FN_04843F          ;$048363 |

CODE_048366:
    JSL.L CODE_FL_028E7C          ;$048366 |

CODE_04836A:
    JSL.L CODE_FL_03C40A          ;$04836A |

CODE_JL_04836E:
    LDY.B $39                     ;$04836E |
    JSR.W CODE_FN_0483D9          ;$048370 |
    JSR.W CODE_FN_0484CA          ;$048373 |
    JSL.L CODE_FL_03F556          ;$048376 |
    JSL.L CODE_FL_03C32F          ;$04837A |
    JSL.L CODE_FL_03C35B          ;$04837E |
    JSL.L CODE_FL_03A4FB          ;$048382 |
    JSL.L CODE_FL_03A5CB          ;$048386 |
    JSL.L CODE_FL_03C42E          ;$04838A |
    JSL.L CODE_FL_039E39          ;$04838E |
    JSL.L CODE_FL_03C3EC          ;$048392 |
    JSL.L CODE_FL_058247          ;$048396 |
    JSL.L CODE_FL_0583F6          ;$04839A |
    LDA.W Shooting_State          ;$04839E |
    BNE CODE_FL_0483AF            ;$0483A1 |
    JSL.L CODE_FL_039A40          ;$0483A3 |
    JSL.L CODE_FL_039B42          ;$0483A7 |
    JSL.L CODE_FL_039A87          ;$0483AB |

CODE_FL_0483AF:
    LDY.B $39                     ;$0483AF |
    JSL.L CODE_FL_03E279          ;$0483B1 |
    LDY.B $39                     ;$0483B5 |
    JSL.L CODE_FL_05AAB7          ;$0483B7 |
    JSL.L CODE_FL_03C152          ;$0483BB |
    JSL.L CODE_FL_03D568          ;$0483BF |
    JSL.L CODE_FL_03D8D5          ;$0483C3 |
    JSL.L CODE_FL_03C47D          ;$0483C7 |
    JSL.L CODE_FL_03BF09          ;$0483CB |
    LDA.W Wheelie_Rider           ;$0483CF |
    BEQ CODE_0483D8               ;$0483D2 |
    JSL.L CODE_FL_03E740          ;$0483D4 |

CODE_0483D8:
    RTL                           ;$0483D8 |

CODE_FN_0483D9:
    LDA.W $7455,Y                 ;$0483D9 |
    BNE CODE_048413               ;$0483DC |
    LDA.W $36C6,Y                 ;$0483DE |
    BEQ CODE_048414               ;$0483E1 |
    LDA.W $748D,Y                 ;$0483E3 |
    BNE CODE_048413               ;$0483E6 |
    JSL.L CODE_FL_03E4A5          ;$0483E8 |
    LDY.B $39                     ;$0483EC |
    LDA.W $7491,Y                 ;$0483EE |
    CMP.W #$002C                  ;$0483F1 |
    BNE CODE_0483FA               ;$0483F4 |
    JSL.L CODE_FL_03D703          ;$0483F6 |

CODE_0483FA:
    LDA.W $75CB,Y                 ;$0483FA |
    BEQ CODE_048403               ;$0483FD |
    JSL.L CODE_FL_049CCC          ;$0483FF |

CODE_048403:
    TYX                           ;$048403 |
    LDA.W #$0002                  ;$048404 |
    STA.W $748D,X                 ;$048407 |
    LDY.W #$0020                  ;$04840A |
    LDA.B [$99],Y                 ;$04840D |
    STA.W Obj_TickCallbackAddr,X  ;$04840F |
    TXY                           ;$048412 |

CODE_048413:
    RTS                           ;$048413 |

CODE_048414:
    LDA.W $748D,Y                 ;$048414 |
    BEQ CODE_048413               ;$048417 |
    LDA.W #$0000                  ;$048419 |
    STA.W $748D,Y                 ;$04841C |
    LDA.W $7491,Y                 ;$04841F |
    CMP.W #$002C                  ;$048422 |
    BNE CODE_04842B               ;$048425 |
    JSL.L CODE_FL_03D703          ;$048427 |

CODE_04842B:
    LDA.W $75CB,Y                 ;$04842B |
    BEQ CODE_048434               ;$04842E |
    JSL.L CODE_FL_049CCC          ;$048430 |

CODE_048434:
    TYX                           ;$048434 |
    LDY.W #$0022                  ;$048435 |
    LDA.B [$99],Y                 ;$048438 |
    STA.W Obj_TickCallbackAddr,X  ;$04843A |
    TXY                           ;$04843D |
    RTS                           ;$04843E |

CODE_FN_04843F:
    LDA.W $748D,Y                 ;$04843F |
    CMP.W #$0004                  ;$048442 |
    BEQ CODE_048470               ;$048445 |
    LDA.W $7491,Y                 ;$048447 |
    CMP.W #$000C                  ;$04844A |
    BEQ CODE_048470               ;$04844D |
    CMP.W #$0030                  ;$04844F |
    BEQ CODE_048470               ;$048452 |
    LDA.W $368E,Y                 ;$048454 |
    AND.W #$0C00                  ;$048457 |
    BEQ CODE_048470               ;$04845A |
    CMP.W #$0800                  ;$04845C |
    BEQ CODE_048466               ;$04845F |
    LDA.W $36EA,Y                 ;$048461 |
    BNE CODE_048470               ;$048464 |

CODE_048466:
    TYX                           ;$048466 |
    LDY.W #$000C                  ;$048467 |
    LDA.B [$99],Y                 ;$04846A |
    STA.W Obj_TickCallbackAddr,X  ;$04846C |
    TXY                           ;$04846F |

CODE_048470:
    RTS                           ;$048470 |
    LDA.W $3094                   ;$048471 |
    AND.W #$000F                  ;$048474 |
    BNE CODE_04849A               ;$048477 |
    LDY.B $39                     ;$048479 |
    LDA.W P2_Hold                 ;$04847B |
    AND.W #$2000                  ;$04847E |
    BEQ CODE_04849A               ;$048481 |
    LDA.W P2_Hold                 ;$048483 |
    AND.W #$4040                  ;$048486 |
    BEQ CODE_04849A               ;$048489 |
    CMP.W #$4040                  ;$04848B |
    BEQ CODE_04849A               ;$04848E |
    CMP.W #$0040                  ;$048490 |
    BEQ CODE_04849B               ;$048493 |
    CMP.W #$4000                  ;$048495 |
    BEQ CODE_0484A9               ;$048498 |

CODE_04849A:
    RTL                           ;$04849A |

CODE_04849B:
    LDA.W AbilityTable,Y          ;$04849B |
    INC A                         ;$04849E |
    CMP.W #$0014                  ;$04849F |
    BCC CODE_0484A7               ;$0484A2 |
    LDA.W #$0001                  ;$0484A4 |

CODE_0484A7:
    BRA CODE_0484B4               ;$0484A7 |

CODE_0484A9:
    LDA.W AbilityTable,Y          ;$0484A9 |
    DEC A                         ;$0484AC |
    BEQ CODE_0484B1               ;$0484AD |
    BPL CODE_0484B4               ;$0484AF |

CODE_0484B1:
    LDA.W #$0013                  ;$0484B1 |

CODE_0484B4:
    STA.W Obj_VAR0,Y              ;$0484B4 |
    PHP                           ;$0484B7 |
    PLA                           ;$0484B8 |
    PLA                           ;$0484B9 |
    JSL.L CODE_FL_03973E          ;$0484BA |
    LDY.W #$0004                  ;$0484BE |
    LDA.W #$80FD                  ;$0484C1 |
    LDX.B $39                     ;$0484C4 |
    JML.L CODE_FL_008F64          ;$0484C6 |

CODE_FN_0484CA:
    LDY.B $39                     ;$0484CA |
    LDA.W $7491,Y                 ;$0484CC |
    CMP.W #$0040                  ;$0484CF |
    BEQ CODE_0484F2               ;$0484D2 |
    CMP.W #$0054                  ;$0484D4 |
    BEQ CODE_0484F2               ;$0484D7 |
    LDA.W $75CB,Y                 ;$0484D9 |
    BEQ CODE_0484E8               ;$0484DC |
    LDA.W $745D,Y                 ;$0484DE |
    CMP.W #$0002                  ;$0484E1 |
    BNE CODE_0484F2               ;$0484E4 |
    BEQ CODE_048522               ;$0484E6 |

CODE_0484E8:
    LDA.W $745D,Y                 ;$0484E8 |
    BNE CODE_0484F4               ;$0484EB |
    LDA.W Current_Lives,Y         ;$0484ED |
    BEQ CODE_0484F9               ;$0484F0 |

CODE_0484F2:
    CLC                           ;$0484F2 |
    RTS                           ;$0484F3 |

CODE_0484F4:
    CMP.W #$0002                  ;$0484F4 |
    BEQ CODE_048507               ;$0484F7 |

CODE_0484F9:
    PLX                           ;$0484F9 |
    LDA.W #$0004                  ;$0484FA |
    STA.W Obj_TickCallbackBank,Y  ;$0484FD |
    LDA.W #$8ECC                  ;$048500 |
    STA.W Obj_TickCallbackAddr,Y  ;$048503 |
    RTL                           ;$048506 |

CODE_048507:
    LDA.W Wheelie_Rider           ;$048507 |
    BEQ CODE_048522               ;$04850A |
    LDA.B $39                     ;$04850C |
    EOR.W #$0006                  ;$04850E |
    TAX                           ;$048511 |
    STZ.W Current_Lives,X         ;$048512 |
    LDA.W #$866E                  ;$048515 |
    STA.W Obj_TickCallbackAddr,X  ;$048518 |
    LDA.W #$0003                  ;$04851B |
    STA.W Obj_TickCallbackBank,X  ;$04851E |
    RTS                           ;$048521 |

CODE_048522:
    LDA.W #$0000                  ;$048522 |
    STA.W $745D,Y                 ;$048525 |
    LDA.W $7491,Y                 ;$048528 |
    CMP.W #$0026                  ;$04852B |
    BEQ CODE_0484F2               ;$04852E |
    CMP.W #$002C                  ;$048530 |
    BEQ CODE_0484F2               ;$048533 |
    PLA                           ;$048535 |
    LDY.B $39                     ;$048536 |
    LDA.W #$0004                  ;$048538 |
    STA.W Obj_TickCallbackBank,Y  ;$04853B |
    LDA.W #$8D52                  ;$04853E |
    STA.W Obj_TickCallbackAddr,Y  ;$048541 |
    RTL                           ;$048544 |

CODE_FN_048545:
    LDY.B $39                     ;$048545 |
    LDA.W #$0004                  ;$048547 |
    STA.W Obj_TickCallbackBank,Y  ;$04854A |
    LDA.W #$8CD2                  ;$04854D |
    STA.W Obj_TickCallbackAddr,Y  ;$048550 |
    LDA.W #$0014                  ;$048553 |
    STA.W Obj_VAR4,Y              ;$048556 |
    RTS                           ;$048559 |

CODE_JP_04855A:
    JSL.L CODE_FL_03E8ED          ;$04855A |
    JSL.L CODE_FL_03F5B7          ;$04855E |
    JSL.L CODE_FL_03F348          ;$048562 |
    LDX.W #$0000                  ;$048566 |
    LDY.W #$0004                  ;$048569 |
    JSL.L CODE_FL_03ADD1          ;$04856C |
    JSL.L CODE_FL_03EDB6          ;$048570 |
    JSL.L CODE_FL_03B514          ;$048574 |
    JSL.L CODE_FL_03F5C3          ;$048578 |
    JSL.L CODE_FL_03EE38          ;$04857C |
    JSL.L CODE_FL_03EDC6          ;$048580 |
    JSL.L CODE_FL_03EDE0          ;$048584 |
    JSL.L CODE_FL_03EE21          ;$048588 |
    JSL.L CODE_FL_03EEC5          ;$04858C |
    JSL.L CODE_FL_03EFED          ;$048590 |
    JSL.L CODE_FL_03F0D6          ;$048594 |
    JMP.W CODE_JL_04830C          ;$048598 |

CODE_JP_04859B:
    JSL.L CODE_FL_03E91A          ;$04859B |
    JSL.L CODE_FL_03F348          ;$04859F |
    LDX.W #$0002                  ;$0485A3 |
    LDY.W #$0004                  ;$0485A6 |
    JSL.L CODE_FL_03ADD1          ;$0485A9 |
    JSL.L CODE_FL_03EDB6          ;$0485AD |
    JSL.L CODE_FL_03B57D          ;$0485B1 |
    JSL.L CODE_FL_03F5C3          ;$0485B5 |
    JSL.L CODE_FL_03EE38          ;$0485B9 |
    JSL.L CODE_FL_03EDC6          ;$0485BD |
    JSL.L CODE_FL_03EDE0          ;$0485C1 |
    JSL.L CODE_FL_03EE21          ;$0485C5 |
    JSL.L CODE_FL_03EEC5          ;$0485C9 |
    JSL.L CODE_FL_03EFED          ;$0485CD |
    JSL.L CODE_FL_03F1AC          ;$0485D1 |
    JMP.W CODE_JL_04830C          ;$0485D5 |

CODE_JP_0485D8:
    JSL.L CODE_FL_03E94E          ;$0485D8 |
    JSL.L CODE_FL_03F348          ;$0485DC |
    LDX.W #$0004                  ;$0485E0 |
    LDY.W #$0004                  ;$0485E3 |
    JSL.L CODE_FL_03ADD1          ;$0485E6 |
    JSL.L CODE_FL_03EDB6          ;$0485EA |
    JSL.L CODE_FL_03B5E4          ;$0485EE |
    JSL.L CODE_FL_03F5C3          ;$0485F2 |
    JSL.L CODE_FL_03EE38          ;$0485F6 |
    JSL.L CODE_FL_03EDC6          ;$0485FA |
    JSL.L CODE_FL_03EDE0          ;$0485FE |
    JSL.L CODE_FL_03EE21          ;$048602 |
    JSL.L CODE_FL_03EEC5          ;$048606 |
    JSL.L CODE_FL_03EFED          ;$04860A |
    JSL.L CODE_FL_03F262          ;$04860E |
    JSL.L CODE_FL_03BF7E          ;$048612 |
    JMP.W CODE_JL_04830C          ;$048616 |

CODE_JP_048619:
    JSL.L CODE_FL_03F348          ;$048619 |
    JSL.L CODE_FL_03C0CA          ;$04861D |
    JSL.L AS_BeginAltInterpreter  ;$048621 |
    LDX.W #$000E                  ;$048625 |
    LDY.W #$0004                  ;$048628 |
    JSL.L CODE_FL_03ADD1          ;$04862B |
    JSL.L CODE_FL_03B530          ;$04862F |
    JSL.L CODE_FL_03F2C1          ;$048633 |
    JMP.W CODE_JL_04830C          ;$048637 |

CODE_JP_04863A:
    JSL.L CODE_FL_03E964          ;$04863A |
    JSL.L CODE_FL_03F348          ;$04863E |
    LDX.W #$000E                  ;$048642 |
    LDY.W #$0004                  ;$048645 |
    JSL.L CODE_FL_03ADD1          ;$048648 |
    JSL.L CODE_FL_03B3FC          ;$04864C |
    JSL.L CODE_FL_03F5C3          ;$048650 |
    JSL.L CODE_FL_03EE38          ;$048654 |
    JSL.L CODE_FL_03EDC6          ;$048658 |
    JSL.L CODE_FL_03EDE0          ;$04865C |
    JSL.L CODE_FL_03EE21          ;$048660 |
    JSL.L CODE_FL_03EEC5          ;$048664 |
    JSL.L CODE_FL_03EFED          ;$048668 |
    JSL.L CODE_FL_03F2E3          ;$04866C |
    JMP.W CODE_JL_04830C          ;$048670 |

CODE_JP_048673:
    JSL.L CODE_FL_03F348          ;$048673 |
    LDA.W $34C9,Y                 ;$048677 |
    BNE CODE_JP_0486AE            ;$04867A |
    JSL.L AS_BeginAltInterpreter  ;$04867C |
    BCS CODE_0486AA               ;$048680 |
    LDX.W #$0000                  ;$048682 |
    LDY.W #$0004                  ;$048685 |
    JSL.L CODE_FL_03ADD1          ;$048688 |
    JSL.L CODE_FL_03B3FC          ;$04868C |
    BEQ CODE_048699               ;$048690 |
    JSL.L CODE_FL_03BFAC          ;$048692 |
    JMP.W CODE_JL_04830C          ;$048696 |

CODE_048699:
    JSL.L CODE_FL_03BD4F          ;$048699 |
    LDA.W AbilityTable,Y          ;$04869D |
    ASL A                         ;$0486A0 |
    TAX                           ;$0486A1 |
    LDA.L DATA16_C4E19E,X         ;$0486A2 |
    JSL.L CODE_FL_03AD56          ;$0486A6 |

CODE_0486AA:
    JML.L CODE_JL_049098          ;$0486AA |

CODE_JP_0486AE:
    JSL.L CODE_FL_03AD1A          ;$0486AE |
    JSL.L CODE_FL_03ACDE          ;$0486B2 |
    LDA.W #$00C0                  ;$0486B6 |
    STA.W $37A2,Y                 ;$0486B9 |
    JSL.L CODE_FL_03ACA8          ;$0486BC |
    LDA.W #$FC80                  ;$0486C0 |
    STA.W Obj_YSpeed,Y            ;$0486C3 |
    LDA.W AbilityTable,Y          ;$0486C6 |
    ASL A                         ;$0486C9 |
    TAX                           ;$0486CA |
    LDA.L DATA8_C40F94,X          ;$0486CB |
    STA.W Obj_Pose,Y              ;$0486CF |
    JSL.L CODE_FL_058151          ;$0486D2 |
    LDA.W #$179F                  ;$0486D6 |
    LDX.W #$00C4                  ;$0486D9 |
    JSL.L SetScriptPointer        ;$0486DC |
    LDA.W #$D5FF                  ;$0486E0 |
    STA.W Obj_TickCallbackAddr,Y  ;$0486E3 |
    JMP.W CODE_JP_04D5FF          ;$0486E6 |

CODE_JP_0486E9:
    JSL.L CODE_FL_03E972          ;$0486E9 |

CODE_JP_0486ED:
    JSL.L CODE_FL_03F348          ;$0486ED |
    LDA.W $7545,Y                 ;$0486F1 |
    CMP.W #$0001                  ;$0486F4 |
    BNE CODE_048705               ;$0486F7 |
    LDX.W #$0006                  ;$0486F9 |
    LDY.W #$0004                  ;$0486FC |
    JSL.L CODE_FL_03ADE4          ;$0486FF |
    BRA CODE_048718               ;$048703 |

CODE_048705:
    LDA.W $74C1,Y                 ;$048705 |
    BEQ CODE_04870E               ;$048708 |
    DEC A                         ;$04870A |
    STA.W $74C1,Y                 ;$04870B |

CODE_04870E:
    LDX.W #$0006                  ;$04870E |
    LDY.W #$0004                  ;$048711 |
    JSL.L CODE_FL_03ADD1          ;$048714 |

CODE_048718:
    JSL.L CODE_FL_03B6AE          ;$048718 |
    BNE CODE_048742               ;$04871C |
    BCS CODE_04873F               ;$04871E |
    JSL.L CODE_FL_03F5C3          ;$048720 |
    JSL.L CODE_FL_03EE38          ;$048724 |
    JSL.L CODE_FL_03EFB3          ;$048728 |
    JSL.L CODE_FL_03EF71          ;$04872C |
    JSL.L CODE_FL_03F073          ;$048730 |
    JSL.L CODE_FL_03EEC5          ;$048734 |
    JSL.L CODE_FL_03F333          ;$048738 |
    JMP.W CODE_JL_04830C          ;$04873C |

CODE_04873F:
    JMP.W CODE_JP_0490F0          ;$04873F |

CODE_048742:
    JMP.W CODE_JP_0490E1          ;$048742 |

CODE_JP_048745:
    JSL.L CODE_FL_03E972          ;$048745 |
    JSL.L CODE_FL_03F348          ;$048749 |
    LDX.W #$000A                  ;$04874D |
    LDY.W #$0004                  ;$048750 |
    JSL.L CODE_FL_03ADE4          ;$048753 |
    JSL.L CODE_FL_03B6AE          ;$048757 |
    BNE CODE_048781               ;$04875B |
    BCS CODE_04877E               ;$04875D |
    JSL.L CODE_FL_03F5C3          ;$04875F |
    JSL.L CODE_FL_03EE38          ;$048763 |
    JSL.L CODE_FL_03EFB3          ;$048767 |
    JSL.L CODE_FL_03EF71          ;$04876B |
    JSL.L CODE_FL_03F073          ;$04876F |
    JSL.L CODE_FL_03EEC5          ;$048773 |
    JSL.L CODE_FL_03F333          ;$048777 |
    JMP.W CODE_JL_04830C          ;$04877B |

CODE_04877E:
    JMP.W CODE_JP_0490F0          ;$04877E |

CODE_048781:
    JMP.W CODE_JP_0490E1          ;$048781 |
    LDX.W #$001C                  ;$048784 |
    JSL.L CODE_FL_038DBA          ;$048787 |
    JSL.L CODE_FL_03E99A          ;$04878B |
    LDA.W #$0020                  ;$04878F |
    JSL.L CODE_FL_0581A9          ;$048792 |
    LDA.W #$879C                  ;$048796 |
    STA.W Obj_TickCallbackAddr,Y  ;$048799 |

CODE_JP_04879C:
    JSL.L CODE_FL_03F348          ;$04879C |
    LDX.W #$0006                  ;$0487A0 |
    LDY.W #$0004                  ;$0487A3 |
    JSL.L CODE_FL_03ADD1          ;$0487A6 |
    JSL.L CODE_FL_03B6AE          ;$0487AA |
    BNE CODE_0487C0               ;$0487AE |
    BCS CODE_0487BD               ;$0487B0 |
    JSL.L CODE_FL_03C001          ;$0487B2 |
    JSL.L CODE_FL_03F333          ;$0487B6 |
    JMP.W CODE_JL_04830C          ;$0487BA |

CODE_0487BD:
    JMP.W CODE_JP_0490F0          ;$0487BD |

CODE_0487C0:
    JMP.W CODE_JP_0490E1          ;$0487C0 |
    LDA.W #$0002                  ;$0487C3 |
    LDX.W $36EA,Y                 ;$0487C6 |
    BEQ CODE_0487CE               ;$0487C9 |
    LDA.W #$0008                  ;$0487CB |

CODE_0487CE:
    STA.W $74E5,Y                 ;$0487CE |
    LDX.W #$001E                  ;$0487D1 |
    JSL.L CODE_FL_038E9A          ;$0487D4 |
    LDA.W #$0036                  ;$0487D8 |
    STA.W Obj_Pose,Y              ;$0487DB |
    LDX.W #$002B                  ;$0487DE |
    JSL.L CODE_FL_009AEB          ;$0487E1 |
    LDA.W #$87EB                  ;$0487E5 |
    STA.W Obj_TickCallbackAddr,Y  ;$0487E8 |
    TYX                           ;$0487EB |
    DEC.W $74E5,X                 ;$0487EC |
    BEQ CODE_0487F8               ;$0487EF |
    JSL.L CODE_FL_039B42          ;$0487F1 |
    JMP.W CODE_JL_04830C          ;$0487F5 |

CODE_0487F8:
    LDA.W $7505,Y                 ;$0487F8 |
    AND.W #$FFFE                  ;$0487FB |
    STA.W $7505,Y                 ;$0487FE |
    LDA.W #$0002                  ;$048801 |
    STA.W $74A9,Y                 ;$048804 |
    JML.L CODE_JL_03BEB8          ;$048807 |
    LDX.W #$001A                  ;$04880B |
    JSL.L CODE_FL_038DBA          ;$04880E |
    JSL.L CODE_FL_03ACDE          ;$048812 |
    JSL.L CODE_FL_03E9AE          ;$048816 |
    LDA.W #$8820                  ;$04881A |
    STA.W Obj_TickCallbackAddr,Y  ;$04881D |
    JSL.L CODE_FL_03A64D          ;$048820 |
    JSL.L CODE_FL_01DA73          ;$048824 |
    STA.W $36C6,Y                 ;$048828 |
    JSL.L CODE_FL_03F094          ;$04882B |
    JSL.L CODE_FL_03EE38          ;$04882F |
    JMP.W CODE_JL_04830C          ;$048833 |

CODE_JP_048836:
    JSL.L CODE_FL_03E986          ;$048836 |
    JSL.L CODE_FL_03F348          ;$04883A |
    LDX.W #$0006                  ;$04883E |
    LDY.W #$0004                  ;$048841 |
    JSL.L CODE_FL_03ADE4          ;$048844 |
    JSL.L CODE_FL_03EDB6          ;$048848 |
    JSL.L CODE_FL_03B6AE          ;$04884C |
    BEQ CODE_04885C               ;$048850 |
    BPL CODE_048880               ;$048852 |
    BCS CODE_04887D               ;$048854 |
    LDA.W $767B,Y                 ;$048856 |
    STA.W Obj_YSpeed,Y            ;$048859 |

CODE_04885C:
    BCS CODE_04887D               ;$04885C |
    JSL.L CODE_FL_03F5C3          ;$04885E |
    JSL.L CODE_FL_03EE38          ;$048862 |
    JSL.L CODE_FL_03EFB3          ;$048866 |
    JSL.L CODE_FL_03EF71          ;$04886A |
    JSL.L CODE_FL_03F073          ;$04886E |
    JSL.L CODE_FL_03EEC5          ;$048872 |
    JSL.L CODE_FL_04FFA6          ;$048876 |
    JMP.W CODE_JL_04830C          ;$04887A |

CODE_04887D:
    JMP.W CODE_JP_0490F0          ;$04887D |

CODE_048880:
    LDY.B $39                     ;$048880 |
    LDA.W $7541,Y                 ;$048882 |
    BEQ CODE_04888A               ;$048885 |
    JMP.W CODE_JP_0490C2          ;$048887 |

CODE_04888A:
    JML.L CODE_JL_0490E8          ;$04888A |

CODE_JP_04888E:
    JSL.L CODE_FL_03F348          ;$04888E |
    LDX.W #$002B                  ;$048892 |
    JSL.L CODE_FL_009AEB          ;$048895 |
    LDX.W #$000A                  ;$048899 |
    JSL.L CODE_FL_038DBA          ;$04889C |
    LDA.W $753D,Y                 ;$0488A0 |
    CMP.W #$0004                  ;$0488A3 |
    BCC CODE_0488AC               ;$0488A6 |
    JSL.L CODE_FL_03ACE9          ;$0488A8 |

CODE_0488AC:
    LDA.W $7AC1                   ;$0488AC |
    BEQ CODE_0488BA               ;$0488AF |
    LDA.W #$004F                  ;$0488B1 |
    JSL.L PlaySFX                 ;$0488B4 |
    LDY.B $39                     ;$0488B8 |

CODE_0488BA:
    LDA.W $753D,Y                 ;$0488BA |
    TAX                           ;$0488BD |
    CLC                           ;$0488BE |
    ADC.W #$0036                  ;$0488BF |
    STA.W Obj_Pose,Y              ;$0488C2 |
    LDA.L DATA8_0488CF,X          ;$0488C5 |
    STA.W Obj_TickCallbackAddr,Y  ;$0488C9 |
    JMP.W (DATA8_0488CF,X)        ;$0488CC |

DATA8_0488CF:
    db $D7,$88,$0F,$89,$35,$89,$35,$89;$0488CF |
    LDX.W #$0002                  ;$0488D7 |
    LDA.W $368E,Y                 ;$0488DA |
    AND.W P2_CurrentXDirectionalInput,Y;$0488DD |
    BNE CODE_0488E5               ;$0488E0 |
    LDX.W #$000E                  ;$0488E2 |

CODE_0488E5:
    LDY.W #$0004                  ;$0488E5 |
    JSL.L CODE_FL_03ADD1          ;$0488E8 |
    JSL.L CODE_FL_03B3FC          ;$0488EC |
    JSL.L CODE_FL_03EE38          ;$0488F0 |
    JSL.L CODE_FL_03EDC6          ;$0488F4 |
    JSL.L CODE_FL_03EDE0          ;$0488F8 |
    JSL.L CODE_FL_03EE21          ;$0488FC |
    JSL.L CODE_FL_03EEC5          ;$048900 |
    JSL.L CODE_FL_03EFED          ;$048904 |
    JSL.L CODE_FL_03F364          ;$048908 |
    JMP.W CODE_JL_04830C          ;$04890C |
    TYX                           ;$04890F |
    STZ.W $74BD,X                 ;$048910 |
    DEC.W Obj_VAR2,X              ;$048913 |
    BMI CODE_048931               ;$048916 |
    LDX.W #$0006                  ;$048918 |
    LDY.W #$0000                  ;$04891B |
    JSL.L CODE_FL_03ADD1          ;$04891E |
    JSL.L CODE_FL_03B712          ;$048922 |
    JSL.L CODE_FL_03EE38          ;$048926 |
    JSL.L CODE_FL_03EEC5          ;$04892A |
    JMP.W CODE_JL_04830C          ;$04892E |

CODE_048931:
    JML.L CODE_JL_0490FD          ;$048931 |
    JSL.L CODE_FL_03EEC5          ;$048935 |
    TYX                           ;$048939 |
    DEC.W Obj_VAR2,X              ;$04893A |
    BMI CODE_048954               ;$04893D |
    LDX.W #$0000                  ;$04893F |
    LDY.W #$0004                  ;$048942 |
    JSL.L CODE_FL_03ADE4          ;$048945 |
    JSL.L CODE_FL_03B420          ;$048949 |
    JSL.L CODE_FL_03EE38          ;$04894D |
    JMP.W CODE_JL_04830C          ;$048951 |

CODE_048954:
    JML.L CODE_JL_0490FD          ;$048954 |

CODE_JP_048958:
    LDX.W #$000C                  ;$048958 |
    JSL.L CODE_FL_038DBA          ;$04895B |
    LDA.W AbilityTable,Y          ;$04895F |
    ASL A                         ;$048962 |
    TAX                           ;$048963 |
    LDA.L DATA8_C41052,X          ;$048964 |
    STA.W Obj_Pose,Y              ;$048968 |
    LDA.W #$8971                  ;$04896B |
    STA.W Obj_TickCallbackAddr,Y  ;$04896E |
    JSL.L CODE_FL_04897C          ;$048971 |
    JSL.L CODE_FL_03EDE0          ;$048975 |
    JMP.W CODE_JL_04830C          ;$048979 |

CODE_FL_04897C:
    LDA.W $368E,Y                 ;$04897C |
    AND.W #$0C00                  ;$04897F |
    XBA                           ;$048982 |
    LSR A                         ;$048983 |
    TAX                           ;$048984 |
    JSR.W (CODE_04898F,X)         ;$048985 |
    BCS CODE_04898B               ;$048988 |
    RTL                           ;$04898A |

CODE_04898B:
    JML.L CODE_JL_0482AC          ;$04898B |

CODE_04898F:
    STA.B [$89],Y                 ;$04898F |
    DEC.W $0A89,X                 ;$048991 |
    TXA                           ;$048994 |
    STA.B [$89],Y                 ;$048995 |
    LDY.B $39                     ;$048997 |
    LDA.W Wheelie_Rider           ;$048999 |
    BEQ CODE_0489A9               ;$04899C |
    LDA.B $39                     ;$04899E |
    LDX.W $7AC1                   ;$0489A0 |
    BNE CODE_0489A8               ;$0489A3 |
    EOR.W #$0006                  ;$0489A5 |

CODE_0489A8:
    TAY                           ;$0489A8 |

CODE_0489A9:
    LDA.W $368E,Y                 ;$0489A9 |
    AND.W #$0300                  ;$0489AC |
    BEQ CODE_0489BD               ;$0489AF |
    TAX                           ;$0489B1 |
    LDA.W #$0008                  ;$0489B2 |
    JSL.L CODE_FL_03EC19          ;$0489B5 |
    LDY.B $39                     ;$0489B9 |
    BCS CODE_0489C9               ;$0489BB |

CODE_0489BD:
    LDA.W #$0000                  ;$0489BD |
    STA.W Obj_YSpeed,Y            ;$0489C0 |
    JSL.L CODE_FL_048A47          ;$0489C3 |
    CLC                           ;$0489C7 |
    RTS                           ;$0489C8 |

CODE_0489C9:
    LDA.W AbilityTable,Y          ;$0489C9 |
    ASL A                         ;$0489CC |
    TAX                           ;$0489CD |
    LDA.L DATA16_C4E12C,X         ;$0489CE |
    STA.W $37A2,Y                 ;$0489D2 |
    JSL.L CODE_FL_03AC54          ;$0489D5 |
    LDY.W #$0012                  ;$0489D9 |
    SEC                           ;$0489DC |
    RTS                           ;$0489DD |
    LDA.W AbilityTable,Y          ;$0489DE |
    ASL A                         ;$0489E1 |
    TAX                           ;$0489E2 |
    LDA.L DATA16_C4E152,X         ;$0489E3 |
    STA.W Obj_YSpeed,Y            ;$0489E7 |
    JSL.L CODE_FL_03A4A4          ;$0489EA |
    JSL.L CODE_FL_03B420          ;$0489EE |
    BNE CODE_048A00               ;$0489F2 |
    JSL.L CODE_FL_03F3FC          ;$0489F4 |
    BCS CODE_048A05               ;$0489F8 |
    JSL.L CODE_FL_048A52          ;$0489FA |
    CLC                           ;$0489FE |
    RTS                           ;$0489FF |

CODE_048A00:
    LDY.W #$0000                  ;$048A00 |
    SEC                           ;$048A03 |
    RTS                           ;$048A04 |

CODE_048A05:
    LDY.W #$0012                  ;$048A05 |
    SEC                           ;$048A08 |
    RTS                           ;$048A09 |
    LDA.W AbilityTable,Y          ;$048A0A |
    ASL A                         ;$048A0D |
    TAX                           ;$048A0E |
    LDA.L DATA16_C4E178,X         ;$048A0F |
    STA.W Obj_YSpeed,Y            ;$048A13 |
    JSL.L CODE_FL_03A4A4          ;$048A16 |
    JSL.L CODE_FL_03B420          ;$048A1A |
    BNE CODE_048A2C               ;$048A1E |
    JSL.L CODE_FL_03F3FC          ;$048A20 |
    BCS CODE_048A38               ;$048A24 |
    JSL.L CODE_FL_048A60          ;$048A26 |
    CLC                           ;$048A2A |
    RTS                           ;$048A2B |

CODE_048A2C:
    LDA.W #$0000                  ;$048A2C |
    STA.W Obj_YSpeed,Y            ;$048A2F |
    JSL.L CODE_FL_048A47          ;$048A32 |
    CLC                           ;$048A36 |
    RTS                           ;$048A37 |

CODE_048A38:
    LDX.W #$0000                  ;$048A38 |
    LDY.W #$FFF4                  ;$048A3B |
    JSL.L CODE_FL_03A6C3          ;$048A3E |
    LDY.W #$0000                  ;$048A42 |
    SEC                           ;$048A45 |
    RTS                           ;$048A46 |

CODE_FL_048A47:
    LDA.W $74CD,Y                 ;$048A47 |
    AND.W #$FF00                  ;$048A4A |
    INC A                         ;$048A4D |
    INC A                         ;$048A4E |
    STA.W $74CD,Y                 ;$048A4F |

CODE_FL_048A52:
    LDA.W AbilityTable,Y          ;$048A52 |
    ASL A                         ;$048A55 |
    TAX                           ;$048A56 |
    LDA.L PTR16_C4E106,X          ;$048A57 |
    TAX                           ;$048A5B |
    JML.L CODE_JL_039683          ;$048A5C |

CODE_FL_048A60:
    LDA.W AbilityTable,Y          ;$048A60 |
    ASL A                         ;$048A63 |
    TAX                           ;$048A64 |
    LDA.L PTR16_C4E106,X          ;$048A65 |
    TAX                           ;$048A69 |
    JML.L CODE_JL_039649          ;$048A6A |

CODE_JL_048A6E:
    LDX.W #$0036                  ;$048A6E |
    JSL.L CODE_FL_038DBA          ;$048A71 |
    LDA.W #$0036                  ;$048A75 |
    STA.W Obj_Pose,Y              ;$048A78 |
    LDA.W #$8A81                  ;$048A7B |
    STA.W Obj_TickCallbackAddr,Y  ;$048A7E |
    JSL.L CODE_FL_03AC54          ;$048A81 |
    JSL.L CODE_FL_03A4A4          ;$048A85 |
    JSL.L CODE_FL_03EDB6          ;$048A89 |
    JSL.L CODE_FL_03B408          ;$048A8D |
    LDA.W $36E6,Y                 ;$048A91 |
    PHA                           ;$048A94 |
    JSL.L CODE_FL_03B3FC          ;$048A95 |
    PLA                           ;$048A99 |
    STA.W $36E6,Y                 ;$048A9A |
    JSL.L CODE_FL_03EEC5          ;$048A9D |
    JSL.L CODE_FL_03F357          ;$048AA1 |
    JMP.W CODE_JL_04830C          ;$048AA5 |
    LDX.W #$0044                  ;$048AA8 |
    JSL.L CODE_FL_038DBA          ;$048AAB |
    LDA.W AbilityTable,Y          ;$048AAF |
    ASL A                         ;$048AB2 |
    TAX                           ;$048AB3 |
    LDA.L DATA8_C4102C,X          ;$048AB4 |
    STA.W Obj_Pose,Y              ;$048AB8 |
    LDA.W #$1554                  ;$048ABB |
    LDX.W #$00C4                  ;$048ABE |
    JSL.L SetScriptPointer        ;$048AC1 |
    LDA.W #$8ACB                  ;$048AC5 |
    STA.W Obj_TickCallbackAddr,Y  ;$048AC8 |
    JSL.L AS_BeginAltInterpreter  ;$048ACB |
    BCS CODE_048AD8               ;$048ACF |
    JSL.L CODE_FL_03A4A4          ;$048AD1 |
    JMP.W CODE_JL_04836E          ;$048AD5 |

CODE_048AD8:
    JML.L CODE_JL_0490FD          ;$048AD8 |
    JSL.L CODE_FL_03C5F4          ;$048ADC |
    LDX.W #$0046                  ;$048AE0 |
    JSL.L CODE_FL_038DBA          ;$048AE3 |
    LDA.W #$17B8                  ;$048AE7 |
    LDX.W #$00C4                  ;$048AEA |
    JSL.L SetScriptPointer        ;$048AED |
    LDA.W #$8AF7                  ;$048AF1 |
    STA.W Obj_TickCallbackAddr,Y  ;$048AF4 |
    LDA.W Obj_VAR2,Y              ;$048AF7 |
    BPL CODE_048B0A               ;$048AFA |
    LDA.W Obj_VAR5,Y              ;$048AFC |
    CMP.W #$003C                  ;$048AFF |
    BEQ CODE_048B0A               ;$048B02 |
    LDA.W #$0001                  ;$048B04 |
    STA.W Obj_VAR2,Y              ;$048B07 |

CODE_048B0A:
    JSL.L AS_BeginAltInterpreter  ;$048B0A |
    BCS CODE_048B48               ;$048B0E |
    LDA.W Obj_VAR2,Y              ;$048B10 |
    BMI CODE_048B45               ;$048B13 |
    BNE CODE_048B35               ;$048B15 |
    LDA.W #$0046                  ;$048B17 |
    JSL.L PlaySFX                 ;$048B1A |
    LDY.B $39                     ;$048B1E |
    JSL.L CODE_FL_03C52E          ;$048B20 |
    JSL.L CODE_FL_029D2F          ;$048B24 |
    LDX.W #$0218                  ;$048B28 |
    JSL.L CODE_FL_03D8EC          ;$048B2B |
    JSL.L CODE_FL_03E972          ;$048B2F |
    BRA CODE_048B45               ;$048B33 |

CODE_048B35:
    JSL.L CODE_FL_03F611          ;$048B35 |
    BCC CODE_048B45               ;$048B39 |
    LDA.W #$17C0                  ;$048B3B |
    LDX.W #$00C4                  ;$048B3E |
    JSL.L SetScriptPointer        ;$048B41 |

CODE_048B45:
    JMP.W CODE_JL_04836E          ;$048B45 |

CODE_048B48:
    JSL.L CODE_FL_03C5E7          ;$048B48 |
    LDA.W #$180B                  ;$048B4C |
    LDX.W #$00C4                  ;$048B4F |
    JSL.L SetScriptPointer        ;$048B52 |
    LDA.W #$8B5C                  ;$048B56 |
    STA.W Obj_TickCallbackAddr,Y  ;$048B59 |
    JSL.L AS_BeginAltInterpreter  ;$048B5C |
    BCS CODE_048B65               ;$048B60 |
    JMP.W CODE_JL_04836E          ;$048B62 |

CODE_048B65:
    LDX.W Obj_VAR4,Y              ;$048B65 |
    INC.W Obj_VAR3,X              ;$048B68 |
    JML.L CODE_JL_0490FD          ;$048B6B |
    LDX.W #$0050                  ;$048B6F |
    JSL.L CODE_FL_038DBA          ;$048B72 |
    JSL.L CODE_FL_03EA98          ;$048B76 |
    JSL.L CODE_FL_03973E          ;$048B7A |
    LDA.W #$15F8                  ;$048B7E |
    LDX.W #$00C4                  ;$048B81 |
    JSL.L SetScriptPointer        ;$048B84 |
    LDA.W #$8B8E                  ;$048B88 |
    STA.W Obj_TickCallbackAddr,Y  ;$048B8B |
    JSL.L AS_BeginAltInterpreter  ;$048B8E |
    BCS CODE_048BB2               ;$048B92 |
    LDA.W Obj_VAR2,Y              ;$048B94 |
    BEQ CODE_048BAF               ;$048B97 |
    LDA.W $746D,Y                 ;$048B99 |
    JSL.L CODE_FL_029D2F          ;$048B9C |
    LDX.W #$0218                  ;$048BA0 |
    JSL.L CODE_FL_03D8EC          ;$048BA3 |
    JSL.L CODE_FL_03E972          ;$048BA7 |
    JSL.L CODE_FL_03A28B          ;$048BAB |

CODE_048BAF:
    JMP.W CODE_JL_04836E          ;$048BAF |

CODE_048BB2:
    JML.L CODE_JL_0490FD          ;$048BB2 |
    LDA.W #$0000                  ;$048BB6 |
    STA.W $752D,Y                 ;$048BB9 |
    STA.W $35FD                   ;$048BBC |
    LDA.W #$0010                  ;$048BBF |
    JSL.L CODE_FL_029D2F          ;$048BC2 |
    JSL.L CODE_FL_03A28B          ;$048BC6 |
    LDA.W #$8000                  ;$048BCA |
    JSL.L CODE_FL_02A504          ;$048BCD |
    LDX.W #$002E                  ;$048BD1 |
    JSL.L CODE_FL_038DBA          ;$048BD4 |
    LDA.W #$5C56                  ;$048BD8 |
    LDX.W #$00C4                  ;$048BDB |
    JSL.L SetScriptPointer        ;$048BDE |
    LDA.W #$8BE8                  ;$048BE2 |
    STA.W Obj_TickCallbackAddr,Y  ;$048BE5 |
    JSL.L AS_BeginAltInterpreter  ;$048BE8 |
    BCS CODE_048BF6               ;$048BEC |
    JSL.L CODE_FL_03BA8D          ;$048BEE |
    JML.L CODE_JL_049198          ;$048BF2 |

CODE_048BF6:
    JML.L CODE_JL_0490FD          ;$048BF6 |
    LDX.W #$0048                  ;$048BFA |
    JSL.L CODE_FL_038DBA          ;$048BFD |
    JSL.L CODE_FL_03ACDE          ;$048C01 |
    JSL.L CODE_FL_03AD1A          ;$048C05 |
    JSL.L CODE_FL_03AD32          ;$048C09 |
    JSL.L CODE_FL_00A331          ;$048C0D |
    LDA.W $752D,Y                 ;$048C11 |
    BEQ CODE_048C26               ;$048C14 |
    LDA.W #$0000                  ;$048C16 |
    STA.W $752D,Y                 ;$048C19 |
    STA.W $35FD                   ;$048C1C |
    LDA.W #$0010                  ;$048C1F |
    JSL.L CODE_FL_029D2F          ;$048C22 |

CODE_048C26:
    LDX.W Obj_VAR2,Y              ;$048C26 |
    LDA.W Obj_Table62BC,X         ;$048C29 |
    AND.W #$BFFF                  ;$048C2C |
    STA.W Obj_Table62BC,X         ;$048C2F |
    LDX.B $39                     ;$048C32 |
    JSL.L CODE_FL_03973E          ;$048C34 |
    LDA.B $39                     ;$048C38 |
    EOR.W #$0006                  ;$048C3A |
    TAX                           ;$048C3D |
    JSL.L CODE_FL_039740          ;$048C3E |
    STZ.W $7563                   ;$048C42 |
    LDA.W AbilityTable,Y          ;$048C45 |
    ASL A                         ;$048C48 |
    TAX                           ;$048C49 |
    LDA.L UNREACH_C78E32,X        ;$048C4A |
    CMP.W #$FFFF                  ;$048C4E |
    BEQ CODE_048C57               ;$048C51 |
    JSL.L CODE_FL_059B5A          ;$048C53 |

CODE_048C57:
    LDY.B $39                     ;$048C57 |
    LDA.W #$AE2F                  ;$048C59 |
    JSL.L CODE_FL_05ABD0          ;$048C5C |
    LDA.W #$0000                  ;$048C60 |
    LDX.W #$8A20                  ;$048C63 |
    JSL.L CODE_FL_03D6A0          ;$048C66 |
    LDA.W #$16E3                  ;$048C6A |
    LDX.W #$00C4                  ;$048C6D |
    JSL.L SetScriptPointer        ;$048C70 |
    LDA.W #$8C7A                  ;$048C74 |
    STA.W Obj_TickCallbackAddr,Y  ;$048C77 |
    JSL.L AS_BeginAltInterpreter  ;$048C7A |
    BCS CODE_048C9B               ;$048C7E |
    JSL.L CODE_FL_03A4A4          ;$048C80 |
    JSL.L CODE_FL_03B420          ;$048C84 |
    BPL CODE_048C98               ;$048C88 |
    LDA.W Obj_YAcceleration,Y     ;$048C8A |
    EOR.W #$FFFF                  ;$048C8D |
    INC A                         ;$048C90 |
    SEC                           ;$048C91 |
    SBC.W #$0100                  ;$048C92 |
    STA.W Obj_YSpeed,Y            ;$048C95 |

CODE_048C98:
    JMP.W CODE_JL_04836E          ;$048C98 |

CODE_048C9B:
    LDA.W AbilityTable,Y          ;$048C9B |
    ASL A                         ;$048C9E |
    ORA.W #$C000                  ;$048C9F |
    JSL.L CODE_FL_02A504          ;$048CA2 |
    LDA.W #$FFFF                  ;$048CA6 |
    STA.W AbilityTable,Y          ;$048CA9 |
    LDX.B $39                     ;$048CAC |
    JML.L DestroyObject_L         ;$048CAE |

CODE_JP_048CB2:
    LDX.W #$0010                  ;$048CB2 |
    LDY.W #$0008                  ;$048CB5 |
    JSL.L CODE_FL_03ADD1          ;$048CB8 |
    JSL.L CODE_FL_03B420          ;$048CBC |
    BNE CODE_048CCB               ;$048CC0 |
    TYX                           ;$048CC2 |
    DEC.W Obj_VAR4,X              ;$048CC3 |
    BMI CODE_048CCB               ;$048CC6 |
    JMP.W CODE_JL_04830C          ;$048CC8 |

CODE_048CCB:
    LDY.W #$0024                  ;$048CCB |
    JML.L CODE_JP_0482AF          ;$048CCE |
    LDX.W #$0026                  ;$048CD2 |
    JSL.L CODE_FL_038DBA          ;$048CD5 |
    LDA.B $39                     ;$048CD9 |
    EOR.W #$0006                  ;$048CDB |
    TAX                           ;$048CDE |
    LDA.W $7491,X                 ;$048CDF |
    CMP.W #$004E                  ;$048CE2 |
    BNE CODE_048CEA               ;$048CE5 |
    JMP.W CODE_JP_048D59          ;$048CE7 |

CODE_048CEA:
    LDA.W #$0001                  ;$048CEA |
    STA.W Obj_VAR2,Y              ;$048CED |
    LDA.W #$0014                  ;$048CF0 |
    STA.W Obj_VAR4,Y              ;$048CF3 |
    LDA.W #$0004                  ;$048CF6 |
    STA.W Obj_VAR3,Y              ;$048CF9 |
    LDA.W #$8D02                  ;$048CFC |
    STA.W Obj_TickCallbackAddr,Y  ;$048CFF |
    JSL.L CODE_FL_03E9BB          ;$048D02 |
    LDA.W $36C6,Y                 ;$048D06 |
    BEQ CODE_048D1B               ;$048D09 |
    LDX.W #$0012                  ;$048D0B |
    LDY.W #$0008                  ;$048D0E |
    JSL.L CODE_FL_03ADD1          ;$048D11 |
    JSL.L CODE_FL_03B420          ;$048D15 |
    BRA CODE_048D1F               ;$048D19 |

CODE_048D1B:
    JSL.L CODE_FL_03BA8D          ;$048D1B |

CODE_048D1F:
    TYX                           ;$048D1F |
    DEC.W Obj_VAR2,X              ;$048D20 |
    BNE CODE_048D38               ;$048D23 |
    LDA.W #$0006                  ;$048D25 |
    STA.W Obj_VAR2,Y              ;$048D28 |
    LDA.W $36FA,Y                 ;$048D2B |
    STA.W ObjVar1_Temp            ;$048D2E |
    LDX.W #$003D                  ;$048D31 |
    JSL.L CODE_FL_009AEB          ;$048D34 |

CODE_048D38:
    JSL.L CODE_FL_03EA5B          ;$048D38 |
    BCS CODE_048D41               ;$048D3C |
    JMP.W CODE_JL_04830C          ;$048D3E |

CODE_048D41:
    JSL.L CODE_FL_03973E          ;$048D41 |
    JSL.L CODE_FL_03EB98          ;$048D45 |
    LDA.W #$0000                  ;$048D49 |
    STA.W $36C6,Y                 ;$048D4C |
    JMP.W CODE_JL_04836E          ;$048D4F |
    LDX.W #$0026                  ;$048D52 |
    JSL.L CODE_FL_038DBA          ;$048D55 |

CODE_JP_048D59:
    LDA.W #$8D5F                  ;$048D59 |
    STA.W Obj_TickCallbackAddr,Y  ;$048D5C |
    LDA.B $39                     ;$048D5F |
    TAX                           ;$048D61 |
    EOR.W #$0006                  ;$048D62 |
    TAY                           ;$048D65 |
    JSL.L CODE_FL_059BB4          ;$048D66 |
    LDY.B $39                     ;$048D6A |
    STA.W Obj_VAR1,Y              ;$048D6C |
    LDA.W #$0001                  ;$048D6F |
    STA.W Obj_VAR2,Y              ;$048D72 |
    STA.W Obj_VAR4,Y              ;$048D75 |
    JSL.L CODE_FL_048EB6          ;$048D78 |
    JSL.L CODE_FL_03D70D          ;$048D7C |
    LDA.W #$0048                  ;$048D80 |
    JSL.L PlaySFX                 ;$048D83 |
    LDY.B $39                     ;$048D87 |
    LDA.W #$17A2                  ;$048D89 |
    LDX.W #$00C4                  ;$048D8C |
    JSL.L SetScriptPointer        ;$048D8F |
    LDA.W #$8D99                  ;$048D93 |
    STA.W Obj_TickCallbackAddr,Y  ;$048D96 |
    JSL.L AS_BeginAltInterpreter  ;$048D99 |
    JSL.L CODE_FL_039BF6          ;$048D9D |
    LDY.B $39                     ;$048DA1 |
    BCC CODE_048DDE               ;$048DA3 |
    JSL.L CODE_FL_048E87          ;$048DA5 |
    JSL.L CODE_FL_00A6ED          ;$048DA9 |
    LDX.B $39                     ;$048DAD |
    DEC.W Obj_VAR4,X              ;$048DAF |
    BNE CODE_048DC4               ;$048DB2 |
    LDA.W #$0004                  ;$048DB4 |
    STA.W Obj_VAR4,X              ;$048DB7 |
    LDA.W #$0000                  ;$048DBA |
    LDX.W #$0025                  ;$048DBD |
    JSL.L CODE_FL_009AEB          ;$048DC0 |

CODE_048DC4:
    LDX.B $39                     ;$048DC4 |
    DEC.W Obj_VAR2,X              ;$048DC6 |
    BNE CODE_048DDB               ;$048DC9 |
    LDA.W #$0003                  ;$048DCB |
    STA.W Obj_VAR2,X              ;$048DCE |
    LDA.W Obj_VAR1,X              ;$048DD1 |
    LDX.W #$003C                  ;$048DD4 |
    JSL.L CODE_FL_009AEB          ;$048DD7 |

CODE_048DDB:
    JMP.W CODE_JL_04836E          ;$048DDB |

CODE_048DDE:
    LDY.B $39                     ;$048DDE |
    LDA.W #$0000                  ;$048DE0 |
    STA.W $35E3,Y                 ;$048DE3 |
    LDA.W #$8DEC                  ;$048DE6 |
    STA.W Obj_TickCallbackAddr,Y  ;$048DE9 |
    JSL.L AS_BeginAltInterpreter  ;$048DEC |
    LDA.W ObjCurrent              ;$048DF0 |
    EOR.W #$0006                  ;$048DF3 |
    TAX                           ;$048DF6 |
    LDA.W Obj_XPosition,X         ;$048DF7 |
    STA.W Obj_XPosition,Y         ;$048DFA |
    LDA.W Obj_YPosition,X         ;$048DFD |
    STA.W Obj_YPosition,Y         ;$048E00 |
    LDA.W Obj_XPositionFraction,X ;$048E03 |
    STA.W Obj_XPositionFraction,Y ;$048E06 |
    LDA.W Obj_YPositionFraction,X ;$048E09 |
    STA.W Obj_YPositionFraction,Y ;$048E0C |
    LDA.W $7491,X                 ;$048E0F |
    CMP.W #$0032                  ;$048E12 |
    BEQ CODE_048E2C               ;$048E15 |
    CMP.W #$004E                  ;$048E17 |
    BEQ CODE_048E2C               ;$048E1A |
    LDA.W Shooting_State          ;$048E1C |
    BNE CODE_048E2C               ;$048E1F |
    LDA.W $368E,Y                 ;$048E21 |
    AND.W ButtonMap_P2Jump,Y      ;$048E24 |
    BEQ CODE_048E2C               ;$048E27 |
    JMP.W CODE_JL_04830C          ;$048E29 |

CODE_048E2C:
    JSL.L CODE_FL_03EA98          ;$048E2C |
    TYA                           ;$048E30 |
    EOR.W #$0006                  ;$048E31 |
    TAX                           ;$048E34 |
    LDA.W $36FA,X                 ;$048E35 |
    STA.W $36FA,Y                 ;$048E38 |
    STA.W Obj_VAR1,Y              ;$048E3B |
    LDX.W #$003F                  ;$048E3E |
    JSL.L CODE_FL_009AEB          ;$048E41 |
    LDA.W #$0008                  ;$048E45 |
    STA.W $7567                   ;$048E48 |
    JSL.L CODE_FL_03D74E          ;$048E4B |
    LDY.B $39                     ;$048E4F |
    TYA                           ;$048E51 |
    EOR.W #$0006                  ;$048E52 |
    TAX                           ;$048E55 |
    LDA.W Obj_XPositionMirror,X   ;$048E56 |
    STA.W Obj_XPosition,Y         ;$048E59 |
    LDA.W Obj_YPositionMirror,X   ;$048E5C |
    STA.W Obj_YPosition,Y         ;$048E5F |
    LDA.W #$0000                  ;$048E62 |
    STA.W Obj_XSpeed,Y            ;$048E65 |
    STA.W Obj_YSpeed,Y            ;$048E68 |
    STA.W $7455,Y                 ;$048E6B |
    STA.W $748D,Y                 ;$048E6E |
    LDA.W #$0040                  ;$048E71 |
    JSL.L PlaySFX                 ;$048E74 |
    LDY.B $39                     ;$048E78 |
    LDA.W Shooting_State          ;$048E7A |
    BNE CODE_048E83               ;$048E7D |
    JML.L CODE_JL_0490FD          ;$048E7F |

CODE_048E83:
    JML.L CODE_JL_03F6DB          ;$048E83 |

CODE_FL_048E87:
    LDA.B $39                     ;$048E87 |
    TAX                           ;$048E89 |
    EOR.W #$0006                  ;$048E8A |
    TAY                           ;$048E8D |
    JSL.L CODE_FL_059BB4          ;$048E8E |
    LDX.B $39                     ;$048E92 |
    LDY.W #$0400                  ;$048E94 |
    SEC                           ;$048E97 |
    SBC.W Obj_VAR1,X              ;$048E98 |
    BPL CODE_048EA4               ;$048E9B |
    EOR.W #$FFFF                  ;$048E9D |
    INC A                         ;$048EA0 |
    LDY.W #$FC00                  ;$048EA1 |

CODE_048EA4:
    CMP.W #$0400                  ;$048EA4 |
    BCC CODE_048EB5               ;$048EA7 |
    TYA                           ;$048EA9 |
    CLC                           ;$048EAA |
    ADC.W Obj_VAR1,X              ;$048EAB |
    STA.W Obj_VAR1,X              ;$048EAE |
    JML.L CODE_FL_048EB6          ;$048EB1 |

CODE_048EB5:
    RTL                           ;$048EB5 |

CODE_FL_048EB6:
    LDY.B $39                     ;$048EB6 |
    LDA.W Obj_VAR1,Y              ;$048EB8 |
    LDY.B $39                     ;$048EBB |
    LDX.W #$0600                  ;$048EBD |
    JSL.L CODE_FL_059CC6          ;$048EC0 |
    STA.W Obj_XSpeed,Y            ;$048EC4 |
    TXA                           ;$048EC7 |
    STA.W Obj_YSpeed,Y            ;$048EC8 |
    RTL                           ;$048ECB |
    LDA.W Shooting_State          ;$048ECC |
    BEQ CODE_048ED4               ;$048ECF |
    JMP.W CODE_JP_048FB7          ;$048ED1 |

CODE_048ED4:
    JSL.L CODE_FL_03A39F          ;$048ED4 |
    LDA.W $75CB,Y                 ;$048ED8 |
    PHA                           ;$048EDB |
    LDX.W #$0052                  ;$048EDC |
    JSL.L CODE_FL_038DBA          ;$048EDF |
    LDA.W Wheelie_Rider           ;$048EE3 |
    BEQ CODE_048EEC               ;$048EE6 |
    JSL.L CODE_FL_03E459          ;$048EE8 |

CODE_048EEC:
    LDA.W #$0003                  ;$048EEC |
    STA.W $33DD,Y                 ;$048EEF |
    LDA.W $36FA,Y                 ;$048EF2 |
    EOR.W #$8000                  ;$048EF5 |
    STA.W $33E9,Y                 ;$048EF8 |
    TYX                           ;$048EFB |
    STZ.W $33E3,X                 ;$048EFC |
    PLA                           ;$048EFF |
    BNE CODE_048F33               ;$048F00 |
    LDA.W #$FFFF                  ;$048F02 |
    STA.W ObjVar1_Temp            ;$048F05 |
    STZ.W ObjVar3_Temp            ;$048F08 |
    STZ.W ObjVar4_Temp            ;$048F0B |
    LDA.W #$0001                  ;$048F0E |
    LDX.W #$0000                  ;$048F11 |
    LDY.W #$0000                  ;$048F14 |
    JSL.L CODE_FL_D0243D          ;$048F17 |
    LDA.W #$0003                  ;$048F1B |
    LDX.W #$0046                  ;$048F1E |
    JSL.L CODE_FL_009AEB          ;$048F21 |
    LDA.W Current_Lives,Y         ;$048F25 |
    BEQ CODE_048F2C               ;$048F28 |
    BPL CODE_048F33               ;$048F2A |

CODE_048F2C:
    JSL.L CODE_FL_059978          ;$048F2C |
    JMP.W CODE_JL_04929D          ;$048F30 |

CODE_048F33:
    JMP.W CODE_JP_049C34          ;$048F33 |
    STZ.W $7563                   ;$048F36 |
    LDY.B $39                     ;$048F39 |
    LDA.W #$0002                  ;$048F3B |
    STA.W $75CB,Y                 ;$048F3E |
    LDA.W #$FFFF                  ;$048F41 |
    STA.W $7491,Y                 ;$048F44 |
    LDA.W #$0001                  ;$048F47 |
    STA.W $7449,Y                 ;$048F4A |
    JSL.L CODE_FL_03ACDE          ;$048F4D |
    JSL.L CODE_FL_03AD1A          ;$048F51 |
    JSL.L CODE_FL_03AD32          ;$048F55 |
    JSL.L CODE_FL_058151          ;$048F59 |
    LDA.W #$0000                  ;$048F5D |
    STA.W $35E3,Y                 ;$048F60 |
    LDA.W #$FFC0                  ;$048F63 |
    STA.W $37A2,Y                 ;$048F66 |
    JSL.L CODE_FL_03AC95          ;$048F69 |
    LDA.W #$FE80                  ;$048F6D |
    STA.W Obj_YSpeed,Y            ;$048F70 |
    JSL.L CODE_FL_03EA98          ;$048F73 |
    LDA.W #$1562                  ;$048F77 |
    LDX.W #$00C4                  ;$048F7A |
    JSL.L SetScriptPointer        ;$048F7D |
    LDA.W #$8F87                  ;$048F81 |
    STA.W Obj_TickCallbackAddr,Y  ;$048F84 |
    JSL.L AS_BeginAltInterpreter  ;$048F87 |
    BCS CODE_048F94               ;$048F8B |
    JSL.L CODE_FL_03A4A4          ;$048F8D |
    JMP.W CODE_JL_04836E          ;$048F91 |

CODE_048F94:
    LDA.W #$FFFF                  ;$048F94 |
    STA.W AbilityTable,Y          ;$048F97 |
    LDX.B $39                     ;$048F9A |
    JML.L DestroyObject_L         ;$048F9C |
    LDA.W Obj_XPositionMirror,Y   ;$048FA0 |
    SEC                           ;$048FA3 |
    SBC.W Screen_EntityPosX       ;$048FA4 |
    TAX                           ;$048FA7 |
    LDA.W Obj_YPositionMirror,Y   ;$048FA8 |
    SEC                           ;$048FAB |
    SBC.W Screen_EntityPosY       ;$048FAC |
    TAY                           ;$048FAF |
    LDA.W #$0024                  ;$048FB0 |
    JML.L CODE_FL_05E690          ;$048FB3 |

CODE_JP_048FB7:
    LDA.W #$FFFF                  ;$048FB7 |
    STA.W $7491,Y                 ;$048FBA |
    JSL.L CODE_FL_03ACDE          ;$048FBD |
    JSL.L CODE_FL_03AD1A          ;$048FC1 |
    JSL.L CODE_FL_03AD32          ;$048FC5 |
    JSL.L CODE_FL_058151          ;$048FC9 |
    LDA.W #$0000                  ;$048FCD |
    STA.W $35E3,Y                 ;$048FD0 |
    LDA.W #$0000                  ;$048FD3 |
    JSL.L CODE_FL_CF7BCD          ;$048FD6 |
    LDA.W #$FFFF                  ;$048FDA |
    STA.W AbilityTable,Y          ;$048FDD |
    STA.W $7491,Y                 ;$048FE0 |
    LDX.B $39                     ;$048FE3 |
    JML.L DestroyObject_L         ;$048FE5 |
    LDA.W #$0000                  ;$048FE9 |
    STA.W $75CB,Y                 ;$048FEC |
    STA.W $752D,Y                 ;$048FEF |
    STA.W $35FD                   ;$048FF2 |
    LDA.W $75DB,Y                 ;$048FF5 |
    INC A                         ;$048FF8 |
    BPL CODE_048FFC               ;$048FF9 |
    DEC A                         ;$048FFB |

CODE_048FFC:
    STA.W $75DB,Y                 ;$048FFC |
    LDA.W #$0054                  ;$048FFF |
    STA.W $7491,Y                 ;$049002 |
    JSL.L CODE_FL_059A14          ;$049005 |

CODE_JP_049009:
    JSL.L CODE_FL_03973E          ;$049009 |
    JSL.L CODE_FL_03E972          ;$04900D |
    LDA.W #$0001                  ;$049011 |
    STA.W $7455,Y                 ;$049014 |
    JSL.L CODE_FL_03A36F          ;$049017 |
    JSL.L CODE_FL_03ACDE          ;$04901B |
    JSL.L CODE_FL_03AD1A          ;$04901F |
    JSL.L CODE_FL_03AD32          ;$049023 |
    LDA.W #$0002                  ;$049027 |
    STA.W $35EF,Y                 ;$04902A |
    LDA.W #$0000                  ;$04902D |
    STA.W Helper_Invincible,Y     ;$049030 |
    LDA.W #$0002                  ;$049033 |
    STA.W Helper_Inv_Time,Y       ;$049036 |
    JSL.L CODE_FL_03D703          ;$049039 |
    LDA.W #$1740                  ;$04903D |
    LDX.W #$00C4                  ;$049040 |
    JSL.L SetScriptPointer        ;$049043 |
    LDA.W #$904D                  ;$049047 |
    STA.W Obj_TickCallbackAddr,Y  ;$04904A |
    JSL.L AS_BeginAltInterpreter  ;$04904D |
    BCS CODE_049075               ;$049051 |
    LDA.W Obj_VAR2,Y              ;$049053 |
    BEQ CODE_049072               ;$049056 |
    LDA.W $746D,Y                 ;$049058 |
    JSL.L CODE_FL_029D2F          ;$04905B |
    LDX.W #$0218                  ;$04905F |
    JSL.L CODE_FL_03D8EC          ;$049062 |
    JSL.L CODE_FL_03E972          ;$049066 |
    JSL.L CODE_FL_03A28B          ;$04906A |
    JSL.L CODE_FL_03A259          ;$04906E |

CODE_049072:
    JMP.W CODE_JL_04836E          ;$049072 |

CODE_049075:
    LDA.W #$0100                  ;$049075 |
    STA.W $74C5,Y                 ;$049078 |
    LDA.W #$0000                  ;$04907B |
    STA.W $35EF,Y                 ;$04907E |
    LDA.W #$005A                  ;$049081 |
    STA.W Helper_Invincible,Y     ;$049084 |
    LDA.W $36FA,Y                 ;$049087 |
    STA.W Obj_VAR1,Y              ;$04908A |
    LDX.W #$003F                  ;$04908D |
    JSL.L CODE_FL_009AEB          ;$049090 |
    JML.L CODE_JL_0490FD          ;$049094 |

CODE_JL_049098:
    LDX.B $39                     ;$049098 |
    LDY.W #$0012                  ;$04909A |
    LDA.W $36EA,X                 ;$04909D |
    BEQ CODE_0490AD               ;$0490A0 |
    LDY.W #$0000                  ;$0490A2 |
    LDA.W $74C9,X                 ;$0490A5 |
    BEQ CODE_0490AD               ;$0490A8 |
    LDY.W #$0002                  ;$0490AA |

CODE_0490AD:
    LDA.B [$99],Y                 ;$0490AD |
    STA.W Obj_TickCallbackAddr,X  ;$0490AF |
    JMP.W CODE_JL_04836E          ;$0490B2 |

CODE_JL_0490B5:
    LDX.B $39                     ;$0490B5 |
    LDY.W #$0012                  ;$0490B7 |
    LDA.B [$99],Y                 ;$0490BA |
    STA.W Obj_TickCallbackAddr,X  ;$0490BC |
    JMP.W CODE_JL_04836E          ;$0490BF |

CODE_JP_0490C2:
    LDX.B $39                     ;$0490C2 |
    LDA.W $368E,X                 ;$0490C4 |
    AND.W P2_CurrentXDirectionalInput,X;$0490C7 |
    BEQ CODE_JL_0490E8            ;$0490CA |
    LDY.W #$0004                  ;$0490CC |
    LDA.B [$99],Y                 ;$0490CF |
    STA.W Obj_TickCallbackAddr,X  ;$0490D1 |
    JMP.W CODE_JL_04836E          ;$0490D4 |

CODE_JL_0490D7:
    LDA.W #$000A                  ;$0490D7 |
    BRA CODE_JL_0490EB            ;$0490DA |

CODE_JL_0490DC:
    LDA.W #$0004                  ;$0490DC |
    BRA CODE_JL_0490EB            ;$0490DF |

CODE_JP_0490E1:
    BPL CODE_JL_0490E8            ;$0490E1 |

CODE_JL_0490E3:
    LDA.W #$0002                  ;$0490E3 |
    BRA CODE_JL_0490EB            ;$0490E6 |

CODE_JL_0490E8:
    LDA.W #$0000                  ;$0490E8 |

CODE_JL_0490EB:
    LDX.B $39                     ;$0490EB |
    STA.W $753D,X                 ;$0490ED |

CODE_JP_0490F0:
    LDY.W #$000A                  ;$0490F0 |
    LDA.B [$99],Y                 ;$0490F3 |
    LDX.B $39                     ;$0490F5 |
    STA.W Obj_TickCallbackAddr,X  ;$0490F7 |
    JMP.W CODE_JL_04836E          ;$0490FA |

CODE_JL_0490FD:
    LDX.B $39                     ;$0490FD |
    LDY.W #$0012                  ;$0490FF |
    LDA.W $36EA,X                 ;$049102 |
    BEQ CODE_049112               ;$049105 |
    LDY.W #$0000                  ;$049107 |
    LDA.W $74C9,X                 ;$04910A |
    BEQ CODE_049112               ;$04910D |
    LDY.W #$0002                  ;$04910F |

CODE_049112:
    LDA.B [$99],Y                 ;$049112 |
    STA.W CurrentScriptPointer    ;$049114 |
    LDA.B $9B                     ;$049117 |
    AND.W #$00FF                  ;$049119 |
    STA.W Obj_TickCallbackBank,X  ;$04911C |
    STA.W $602A                   ;$04911F |
    TXY                           ;$049122 |
    JML.W [CurrentScriptPointer]  ;$049123 |
    LDX.W #$002A                  ;$049126 |
    JSL.L CODE_FL_039414          ;$049129 |
    LDA.W $74ED,Y                 ;$04912D |
    STA.W ObjVar3_Temp            ;$049130 |
    LDA.W $74E5,Y                 ;$049133 |
    LDX.W #$001E                  ;$049136 |
    JSL.L CODE_FL_009AEB          ;$049139 |
    LDA.W #$0000                  ;$04913D |
    STA.W $74E9,Y                 ;$049140 |
    LDA.W #$9149                  ;$049143 |
    STA.W Obj_TickCallbackAddr,Y  ;$049146 |
    LDA.W $74F9,Y                 ;$049149 |
    BEQ CODE_049152               ;$04914C |
    JSL.L AS_BeginAltInterpreter  ;$04914E |

CODE_049152:
    LDA.W $74E9,Y                 ;$049152 |
    BNE CODE_04915B               ;$049155 |
    JMP.W CODE_FL_0483AF          ;$049157 |
    RTL                           ;$04915A |

CODE_04915B:
    LDA.W #$0002                  ;$04915B |
    STA.W $74A9,Y                 ;$04915E |
    LDA.W $7505,Y                 ;$049161 |
    AND.W #$FFFE                  ;$049164 |
    STA.W $7505,Y                 ;$049167 |
    JML.L CODE_JL_03BE7D          ;$04916A |
    LDX.W #$0028                  ;$04916E |
    JSL.L CODE_FL_0393DC          ;$049171 |
    LDA.W #$917B                  ;$049175 |
    STA.W Obj_TickCallbackAddr,Y  ;$049178 |
    TYX                           ;$04917B |
    DEC.W $74E5,X                 ;$04917C |
    BMI CODE_049185               ;$04917F |
    JMP.W CODE_FL_0483AF          ;$049181 |
    RTL                           ;$049184 |

CODE_049185:
    LDA.W #$0002                  ;$049185 |
    STA.W $74A9,Y                 ;$049188 |
    LDA.W $7505,Y                 ;$04918B |
    AND.W #$FFFE                  ;$04918E |
    STA.W $7505,Y                 ;$049191 |
    JML.L CODE_JL_03BE7D          ;$049194 |

CODE_JL_049198:
    LDA.W $36EA,Y                 ;$049198 |
    BEQ CODE_0491B4               ;$04919B |
    JSL.L CODE_FL_03EE38          ;$04919D |
    JSL.L CODE_FL_03EDE0          ;$0491A1 |
    JSL.L CODE_FL_03EE21          ;$0491A5 |
    JSL.L CODE_FL_03EEC5          ;$0491A9 |
    JSL.L CODE_FL_03F0D6          ;$0491AD |
    JMP.W CODE_JL_04830C          ;$0491B1 |

CODE_0491B4:
    JSL.L CODE_FL_03EE38          ;$0491B4 |
    LDA.W P1_Frame_Gameplay,Y     ;$0491B8 |
    BIT.W #$0C00                  ;$0491BB |
    BNE CODE_0491C9               ;$0491BE |
    AND.W P2_CurrentXDirectionalInput,Y;$0491C0 |
    BEQ CODE_0491C9               ;$0491C3 |
    JML.L CODE_JL_0490B5          ;$0491C5 |

CODE_0491C9:
    JMP.W CODE_JL_04830C          ;$0491C9 |

CODE_JL_0491CC:
    LDA.W $36EA,Y                 ;$0491CC |
    BEQ CODE_0491E4               ;$0491CF |
    JSL.L CODE_FL_03EDE0          ;$0491D1 |
    JSL.L CODE_FL_03EE21          ;$0491D5 |
    JSL.L CODE_FL_03EEC5          ;$0491D9 |
    JSL.L CODE_FL_03F0D6          ;$0491DD |
    JMP.W CODE_JL_04830C          ;$0491E1 |

CODE_0491E4:
    LDA.W P1_Frame_Gameplay,Y     ;$0491E4 |
    AND.W P2_CurrentXDirectionalInput,Y;$0491E7 |
    BEQ CODE_0491F0               ;$0491EA |
    JML.L CODE_JL_0490B5          ;$0491EC |

CODE_0491F0:
    JMP.W CODE_JL_04830C          ;$0491F0 |

CODE_JL_0491F3:
    LDA.W $36EA,Y                 ;$0491F3 |
    BEQ CODE_049204               ;$0491F6 |
    JSL.L CODE_FL_03EDE0          ;$0491F8 |
    JSL.L CODE_FL_03EE21          ;$0491FC |
    JSL.L CODE_FL_03EEC5          ;$049200 |

CODE_049204:
    JMP.W CODE_JL_04830C          ;$049204 |
    LDA.W #$0108                  ;$049207 |
    LDX.W #$0000                  ;$04920A |
    JSL.L CODE_FL_03D687          ;$04920D |
    JSL.L CODE_FL_058151          ;$049211 |
    LDX.W #$001F                  ;$049215 |
    LDA.W #$0004                  ;$049218 |
    JSL.L CODE_FL_009AEB          ;$04921B |
    JSL.L CODE_FL_03D6F9          ;$04921F |
    JSL.L CODE_FL_03AD1A          ;$049223 |
    JSL.L CODE_FL_03ACDE          ;$049227 |
    LDA.W #$182C                  ;$04922B |
    LDX.W #$00C4                  ;$04922E |
    JSL.L SetScriptPointer        ;$049231 |
    LDA.W #$923B                  ;$049235 |
    STA.W Obj_TickCallbackAddr,Y  ;$049238 |

CODE_JP_04923B:
    JSL.L AS_BeginAltInterpreter  ;$04923B |
    BCS CODE_049259               ;$04923F |
    JSL.L CODE_FL_03A4A4          ;$049241 |
    JSL.L CODE_FL_03B420          ;$049245 |
    BEQ CODE_049251               ;$049249 |
    BPL CODE_049261               ;$04924B |
    TYX                           ;$04924D |
    STZ.W $7669,X                 ;$04924E |

CODE_049251:
    LDA.W #$0006                  ;$049251 |
    BCS CODE_049264               ;$049254 |
    JMP.W CODE_JL_04830C          ;$049256 |

CODE_049259:
    JSL.L CODE_FL_03BD4F          ;$049259 |
    JML.L CODE_JL_0490FD          ;$04925D |

CODE_049261:
    LDA.W #$0000                  ;$049261 |

CODE_049264:
    JML.L CODE_JL_0490EB          ;$049264 |
    JSL.L AS_BeginAltInterpreter  ;$049268 |
    BCS CODE_049288               ;$04926C |
    LDX.W #$0000                  ;$04926E |
    LDY.W #$0004                  ;$049271 |
    JSL.L CODE_FL_03ADE4          ;$049274 |
    JSL.L CODE_FL_03B420          ;$049278 |
    BEQ CODE_049280               ;$04927C |
    BPL CODE_049290               ;$04927E |

CODE_049280:
    LDA.W #$0008                  ;$049280 |
    BCS CODE_049293               ;$049283 |
    JMP.W CODE_JL_04830C          ;$049285 |

CODE_049288:
    JSL.L CODE_FL_03BD4F          ;$049288 |
    JML.L CODE_JL_0490FD          ;$04928C |

CODE_049290:
    LDA.W #$0000                  ;$049290 |

CODE_049293:
    PHA                           ;$049293 |
    JSL.L CODE_FL_03BD4F          ;$049294 |
    PLA                           ;$049298 |
    JML.L CODE_JL_0490EB          ;$049299 |

CODE_JL_04929D:
    JSL.L CODE_FL_03EA98          ;$04929D |
    LDA.W Shooting_State          ;$0492A1 |
    BEQ CODE_0492A9               ;$0492A4 |
    JMP.W CODE_JP_049BE0          ;$0492A6 |

CODE_0492A9:
    LDA.W AbilityTable,Y          ;$0492A9 |
    CMP.W #$000B                  ;$0492AC |
    BNE CODE_0492BD               ;$0492AF |
    LDA.W #$0000                  ;$0492B1 |
    STA.W $7509,Y                 ;$0492B4 |
    LDA.W #$000A                  ;$0492B7 |
    STA.W $7515,Y                 ;$0492BA |

CODE_0492BD:
    JSL.L CODE_FL_03D6F9          ;$0492BD |
    LDA.W #$0000                  ;$0492C1 |
    STA.W $7633,Y                 ;$0492C4 |
    JSL.L CODE_FL_03F521          ;$0492C7 |
    JSL.L CODE_FL_03ACDE          ;$0492CB |
    JSL.L CODE_FL_03AD1A          ;$0492CF |
    JSL.L CODE_FL_03AD32          ;$0492D3 |
    JSL.L CODE_FL_02B253          ;$0492D7 |
    PHX                           ;$0492DB |
    JSL.L CODE_FL_0492FC          ;$0492DC |
    LDA.W #$944B                  ;$0492E0 |
    STA.W Obj_TickCallbackAddr,Y  ;$0492E3 |
    PLX                           ;$0492E6 |
    LDA.W $36C6,Y                 ;$0492E7 |
    BNE CODE_0492EF               ;$0492EA |
    JMP.W (DATA8_0492F2,X)        ;$0492EC |

CODE_0492EF:
    JMP.W CODE_JP_049392          ;$0492EF |

DATA8_0492F2:
    db $88,$93,$88,$93,$0F,$94,$2A,$94;$0492F2 |
    db $B0,$93                    ;$0492FA |

CODE_FL_0492FC:
    LDA.W Wheelie_Rider           ;$0492FC |
    BNE CODE_049302               ;$0492FF |
    RTL                           ;$049301 |

CODE_049302:
    JSL.L CODE_FL_03C59F          ;$049302 |
    BCS CODE_049387               ;$049306 |
    LDA.W $760B,Y                 ;$049308 |
    CMP.W #$0008                  ;$04930B |
    BEQ CODE_04931C               ;$04930E |
    LDA.W $7607,Y                 ;$049310 |
    LSR A                         ;$049313 |
    AND.W #$0003                  ;$049314 |
    CMP.W #$0003                  ;$049317 |
    BNE CODE_049387               ;$04931A |

CODE_04931C:
    LDA.B $39                     ;$04931C |
    EOR.W #$0006                  ;$04931E |
    TAX                           ;$049321 |
    LDA.W $7491,X                 ;$049322 |
    CMP.W #$0028                  ;$049325 |
    BEQ CODE_049387               ;$049328 |
    CMP.W #$002C                  ;$04932A |
    BEQ CODE_049387               ;$04932D |
    LDA.W $35EF,X                 ;$04932F |
    CMP.W #$000A                  ;$049332 |
    BNE CODE_04933C               ;$049335 |
    LDA.W Helper_Invincible,X     ;$049337 |
    BNE CODE_049387               ;$04933A |

CODE_04933C:
    LDA.W $33DD,Y                 ;$04933C |
    STA.W $33DD,X                 ;$04933F |
    LDA.W $33E3,Y                 ;$049342 |
    STA.W $33E3,X                 ;$049345 |
    LDA.W $33E9,Y                 ;$049348 |
    STA.W $33E9,X                 ;$04934B |
    LDA.W $33EF,Y                 ;$04934E |
    STA.W $33EF,X                 ;$049351 |
    LDA.W #$A665                  ;$049354 |
    STA.W Obj_TickCallbackAddr,X  ;$049357 |
    LDA.W #$0002                  ;$04935A |
    STA.W Obj_TickCallbackBank,X  ;$04935D |
    TXY                           ;$049360 |
    JSL.L CODE_FL_03E330          ;$049361 |
    SEP #$20                      ;$049365 |
    LDA.B #$04                    ;$049367 |
    STA.B $9B                     ;$049369 |
    REP #$20                      ;$04936B |
    LDA.W #$E11A                  ;$04936D |
    STA.B $99                     ;$049370 |
    LDA.W #$F413                  ;$049372 |
    STA.B $9E                     ;$049375 |
    LDA.W #$F429                  ;$049377 |
    STA.B $A2                     ;$04937A |
    STZ.W Wheelie_Rider           ;$04937C |
    JSL.L CODE_FL_059B4B          ;$04937F |
    JSL.L CODE_FL_059AE3          ;$049383 |

CODE_049387:
    RTL                           ;$049387 |
    LDA.W #$0000                  ;$049388 |
    LDX.W #$895A                  ;$04938B |
    JSL.L CODE_FL_03D6B9          ;$04938E |

CODE_JP_049392:
    LDX.W $7607,Y                 ;$049392 |
    JSR.W (DATA8_0493A8,X)        ;$049395 |
    STA.W Obj_Pose,Y              ;$049398 |
    LDA.W #$0004                  ;$04939B |
    LDY.W #$9126                  ;$04939E |
    LDX.W #$FFFF                  ;$0493A1 |
    JML.L CODE_JL_03BDFA          ;$0493A4 |

DATA8_0493A8:
    db $E0,$93,$E0,$93,$E0,$93,$FA,$93;$0493A8 |
    LDA.W $7607,Y                 ;$0493B0 |
    CMP.W #$0000                  ;$0493B3 |
    BNE CODE_0493C2               ;$0493B6 |
    LDA.W #$0000                  ;$0493B8 |
    LDX.W #$8976                  ;$0493BB |
    JSL.L CODE_FL_03D6B9          ;$0493BE |

CODE_0493C2:
    LDX.W $7607,Y                 ;$0493C2 |
    JSR.W (CODE_0493D8,X)         ;$0493C5 |
    STA.W Obj_Pose,Y              ;$0493C8 |
    LDA.W #$0004                  ;$0493CB |
    LDY.W #$9126                  ;$0493CE |
    LDX.W #$FFFF                  ;$0493D1 |
    JML.L CODE_JL_03BDFA          ;$0493D4 |

CODE_0493D8:
    CPX.W #$0B93                  ;$0493D8 |
    STY.B $0B,X                   ;$0493DB |
    STY.B $0B,X                   ;$0493DD |
    STY.B HUD_Lives,X             ;$0493DF |
    db $F2,$36                    ;$0493E1 |
    BNE CODE_049407               ;$0493E3 |
    LDX.W $760F,Y                 ;$0493E5 |
    LDA.L DATA16_C4E35D,X         ;$0493E8 |
    RTS                           ;$0493EC |
    LDA.W $36F2,Y                 ;$0493ED |
    BNE CODE_049407               ;$0493F0 |
    LDX.W $760F,Y                 ;$0493F2 |
    LDA.L DATA16_C4E369,X         ;$0493F5 |
    RTS                           ;$0493F9 |
    LDA.W $36F2,Y                 ;$0493FA |
    BNE CODE_049407               ;$0493FD |
    LDX.W $760F,Y                 ;$0493FF |
    LDA.L DATA16_C4E375,X         ;$049402 |
    RTS                           ;$049406 |

CODE_049407:
    LDA.W #$0036                  ;$049407 |
    RTS                           ;$04940A |
    PLA                           ;$04940B |
    JMP.W CODE_JP_04992E          ;$04940C |
    LDX.W $7607,Y                 ;$04940F |
    LDA.L DATA16_C4E381,X         ;$049412 |
    LDX.W #$00C4                  ;$049416 |
    JSL.L SetScriptPointer        ;$049419 |
    LDA.W #$0004                  ;$04941D |
    LDY.W #$9126                  ;$049420 |
    LDX.W #$FFFE                  ;$049423 |
    JML.L CODE_JL_03BDFA          ;$049426 |
    LDA.W #$0002                  ;$04942A |
    STA.W $74ED,Y                 ;$04942D |
    LDX.W $7607,Y                 ;$049430 |
    LDA.L DATA16_C4E389,X         ;$049433 |
    LDX.W #$00C4                  ;$049437 |
    JSL.L SetScriptPointer        ;$04943A |
    LDA.W #$0004                  ;$04943E |
    LDY.W #$9126                  ;$049441 |
    LDX.W #$FFFE                  ;$049444 |
    JML.L CODE_JL_03BDFA          ;$049447 |
    LDX.W #$002C                  ;$04944B |
    JSL.L CODE_FL_038DBA          ;$04944E |
    JSL.L CODE_FL_02B3DF          ;$049452 |
    JSL.L CODE_FL_02B37C          ;$049456 |
    LDA.W Obj_VAR1,Y              ;$04945A |
    STA.W $7657,Y                 ;$04945D |
    STA.W $768F,Y                 ;$049460 |
    LDA.W $36C6,Y                 ;$049463 |
    BNE CODE_049480               ;$049466 |
    LDX.W $7607,Y                 ;$049468 |
    LDA.L DATA8_C40000,X          ;$04946B |
    STA.W $7623,Y                 ;$04946F |
    LDX.W $760B,Y                 ;$049472 |
    LDA.W $36EA,Y                 ;$049475 |
    BEQ CODE_04947D               ;$049478 |
    JMP.W (DATA8_049483,X)        ;$04947A |

CODE_04947D:
    JMP.W (DATA8_04948D,X)        ;$04947D |

CODE_049480:
    JMP.W CODE_JP_0495D5          ;$049480 |

DATA8_049483:
    db $97,$94,$97,$94,$0C,$96,$AE,$97;$049483 |
    db $F0,$98                    ;$04948B |

DATA8_04948D:
    db $C4,$94,$C4,$94,$68,$96,$FA,$97;$04948D |
    db $0F,$99                    ;$049495 |
    LDA.W #$0000                  ;$049497 |
    LDX.W #$895A                  ;$04949A |
    JSL.L CODE_FL_03D6B9          ;$04949D |

CODE_JP_0494A1:
    JSL.L CODE_FL_02A88C          ;$0494A1 |
    LDX.W $7607,Y                 ;$0494A5 |
    CPX.W #$0006                  ;$0494A8 |
    BCC CODE_0494B0               ;$0494AB |
    JMP.W CODE_JP_049517          ;$0494AD |

CODE_0494B0:
    LDA.L DATA16_C4E391,X         ;$0494B0 |
    LDX.W #$00C4                  ;$0494B4 |
    JSL.L SetScriptPointer        ;$0494B7 |
    LDA.W #$9976                  ;$0494BB |
    STA.W Obj_TickCallbackAddr,Y  ;$0494BE |
    JMP.W CODE_JP_049976          ;$0494C1 |
    LDA.W #$0000                  ;$0494C4 |
    LDX.W #$895A                  ;$0494C7 |
    JSL.L CODE_FL_03D6B9          ;$0494CA |

CODE_JP_0494CE:
    JSL.L CODE_FL_02A88C          ;$0494CE |
    LDA.W $7607,Y                 ;$0494D2 |
    CMP.W #$0006                  ;$0494D5 |
    BCC CODE_0494DD               ;$0494D8 |
    JMP.W CODE_JP_04951B          ;$0494DA |

CODE_0494DD:
    LDA.W AbilityTable,Y          ;$0494DD |
    ASL A                         ;$0494E0 |
    TAX                           ;$0494E1 |
    LDA.W #$000E                  ;$0494E2 |
    STA.W $762B,Y                 ;$0494E5 |
    LDA.W #$000C                  ;$0494E8 |
    STA.W $762F,Y                 ;$0494EB |
    LDA.L UNREACH_C4E829,X        ;$0494EE |
    STA.W $74BD,Y                 ;$0494F2 |
    LDA.L DATA8_C4E875,X          ;$0494F5 |
    STA.W Obj_YSpeed,Y            ;$0494F9 |
    LDA.L DATA8_C4E84F,X          ;$0494FC |
    JSL.L CODE_FL_03ACCC          ;$049500 |
    LDA.W #$E42A                  ;$049504 |
    LDX.W #$00C4                  ;$049507 |
    JSL.L SetScriptPointer        ;$04950A |
    LDA.W #$9AA9                  ;$04950E |
    STA.W Obj_TickCallbackAddr,Y  ;$049511 |
    JMP.W CODE_JP_049AA9          ;$049514 |

CODE_JP_049517:
    JSL.L CODE_FL_02B1EB          ;$049517 |

CODE_JP_04951B:
    LDA.W #$0000                  ;$04951B |
    STA.W $748D,Y                 ;$04951E |
    LDA.W AbilityTable,Y          ;$049521 |
    ASL A                         ;$049524 |
    TAX                           ;$049525 |
    LDA.W #$0012                  ;$049526 |
    STA.W $762B,Y                 ;$049529 |
    LDA.W #$0010                  ;$04952C |
    STA.W $762F,Y                 ;$04952F |
    LDA.L DATA8_C4E89B,X          ;$049532 |
    STA.W $74BD,Y                 ;$049536 |
    LDA.L DATA8_C4E8E7,X          ;$049539 |
    STA.W Obj_YSpeed,Y            ;$04953D |
    LDA.L DATA8_C4E8C1,X          ;$049540 |
    JSL.L CODE_FL_03ACCC          ;$049544 |
    LDA.W #$0503                  ;$049548 |
    STA.W $761B,Y                 ;$04954B |
    LDA.W #$0000                  ;$04954E |
    STA.W $7617,Y                 ;$049551 |
    LDA.W #$002D                  ;$049554 |
    STA.W $7613,Y                 ;$049557 |
    LDA.W #$E401                  ;$04955A |
    LDX.W #$00C4                  ;$04955D |
    JSL.L SetScriptPointer        ;$049560 |
    LDA.W #$9AF1                  ;$049564 |
    STA.W Obj_TickCallbackAddr,Y  ;$049567 |
    JMP.W CODE_JP_049AF1          ;$04956A |

CODE_JP_04956D:
    TYX                           ;$04956D |
    DEC.W $7617,X                 ;$04956E |
    LDA.W #$003C                  ;$049571 |
    STA.W $7613,Y                 ;$049574 |
    LDA.W AbilityTable,Y          ;$049577 |
    ASL A                         ;$04957A |
    TAX                           ;$04957B |
    LDA.W #$0016                  ;$04957C |
    STA.W $762B,Y                 ;$04957F |
    LDA.W #$0014                  ;$049582 |
    STA.W $762F,Y                 ;$049585 |
    LDA.L DATA8_C4E90D,X          ;$049588 |
    STA.W $74BD,Y                 ;$04958C |
    LDA.L UNREACH_C4E959,X        ;$04958F |
    STA.W Obj_YSpeed,Y            ;$049593 |
    LDA.L UNREACH_C4E933,X        ;$049596 |
    JSL.L CODE_FL_03ACCC          ;$04959A |
    LDA.W #$E40D                  ;$04959E |
    LDX.W #$00C4                  ;$0495A1 |
    JSL.L SetScriptPointer        ;$0495A4 |
    LDA.W #$9AF1                  ;$0495A8 |
    STA.W Obj_TickCallbackAddr,Y  ;$0495AB |
    LDA.W #$000C                  ;$0495AE |
    LDX.W #$002F                  ;$0495B1 |
    JSL.L CODE_FL_009AEB          ;$0495B4 |
    RTS                           ;$0495B8 |
    LDA.W #$004A                  ;$0495B9 |
    STA.W Obj_Pose,Y              ;$0495BC |
    LDA.W #$0018                  ;$0495BF |
    STA.W $7613,Y                 ;$0495C2 |
    LDA.W $368E,Y                 ;$0495C5 |
    AND.W #$FFF0                  ;$0495C8 |
    STA.W $7627,Y                 ;$0495CB |
    LDA.W #$9BA0                  ;$0495CE |
    STA.W Obj_TickCallbackAddr,Y  ;$0495D1 |
    RTS                           ;$0495D4 |

CODE_JP_0495D5:
    LDA.W #$0039                  ;$0495D5 |
    JSL.L PlaySFX                 ;$0495D8 |
    LDY.B $39                     ;$0495DC |
    LDX.W $7607,Y                 ;$0495DE |
    LDA.L DATA8_C4E732,X          ;$0495E1 |
    LDX.W #$00C4                  ;$0495E5 |
    JSL.L SetScriptPointer        ;$0495E8 |
    LDA.W #$95F2                  ;$0495EC |
    STA.W Obj_TickCallbackAddr,Y  ;$0495EF |
    JSL.L AS_BeginAltInterpreter  ;$0495F2 |
    BCS CODE_049609               ;$0495F6 |
    JSL.L CODE_FL_03A4A4          ;$0495F8 |
    JSL.L CODE_FL_03B420          ;$0495FC |
    BCC CODE_049606               ;$049600 |
    JSL.L CODE_FL_02B1C0          ;$049602 |

CODE_049606:
    JMP.W CODE_JL_04836E          ;$049606 |

CODE_049609:
    JMP.W CODE_JP_049C34          ;$049609 |
    LDA.W #$0001                  ;$04960C |
    STA.W $761B,Y                 ;$04960F |
    LDA.W #$FFFF                  ;$049612 |
    STA.W $761F,Y                 ;$049615 |
    LDX.W $7607,Y                 ;$049618 |
    JMP.W (DATA8_04961E,X)        ;$04961B |

DATA8_04961E:
    db $26,$96,$4C,$96,$4C,$96,$C2,$96;$04961E |
    LDA.W #$0030                  ;$049626 |
    JSL.L PlaySFX                 ;$049629 |
    LDY.B $39                     ;$04962D |
    LDA.W #$00E6                  ;$04962F |
    LDX.W #$0000                  ;$049632 |
    JSL.L CODE_FL_03D6B9          ;$049635 |
    LDA.W #$E4CF                  ;$049639 |
    LDX.W #$00C4                  ;$04963C |
    JSL.L SetScriptPointer        ;$04963F |
    LDA.W #$9976                  ;$049643 |
    STA.W Obj_TickCallbackAddr,Y  ;$049646 |
    JMP.W CODE_JP_049976          ;$049649 |
    LDA.W #$002F                  ;$04964C |
    JSL.L PlaySFX                 ;$04964F |
    LDY.B $39                     ;$049653 |
    LDA.W #$E4FD                  ;$049655 |
    LDX.W #$00C4                  ;$049658 |
    JSL.L SetScriptPointer        ;$04965B |
    LDA.W #$9976                  ;$04965F |
    STA.W Obj_TickCallbackAddr,Y  ;$049662 |
    JMP.W CODE_JP_049976          ;$049665 |
    LDA.W #$002F                  ;$049668 |
    JSL.L PlaySFX                 ;$04966B |
    LDY.B $39                     ;$04966F |
    LDA.W #$0001                  ;$049671 |
    STA.W $761B,Y                 ;$049674 |
    LDA.W #$FFFF                  ;$049677 |
    STA.W $761F,Y                 ;$04967A |
    LDA.W $7607,Y                 ;$04967D |
    CMP.W #$0006                  ;$049680 |
    BCC CODE_049688               ;$049683 |
    JMP.W CODE_JP_0496CF          ;$049685 |

CODE_049688:
    LDA.W AbilityTable,Y          ;$049688 |
    ASL A                         ;$04968B |
    TAX                           ;$04968C |
    LDA.W #$000E                  ;$04968D |
    STA.W $762B,Y                 ;$049690 |
    LDA.W #$000C                  ;$049693 |
    STA.W $762F,Y                 ;$049696 |
    LDA.L UNREACH_C4E829,X        ;$049699 |
    STA.W $74BD,Y                 ;$04969D |
    LDA.L DATA8_C4E875,X          ;$0496A0 |
    STA.W Obj_YSpeed,Y            ;$0496A4 |
    LDA.L DATA8_C4E84F,X          ;$0496A7 |
    JSL.L CODE_FL_03ACCC          ;$0496AB |
    LDA.W #$E577                  ;$0496AF |
    LDX.W #$00C4                  ;$0496B2 |
    JSL.L SetScriptPointer        ;$0496B5 |
    LDA.W #$9AA9                  ;$0496B9 |
    STA.W Obj_TickCallbackAddr,Y  ;$0496BC |
    JMP.W CODE_JP_049AA9          ;$0496BF |
    LDA.W #$002F                  ;$0496C2 |
    JSL.L PlaySFX                 ;$0496C5 |
    LDY.B $39                     ;$0496C9 |
    JSL.L CODE_FL_02B1EB          ;$0496CB |

CODE_JP_0496CF:
    LDA.W #$0000                  ;$0496CF |
    STA.W $748D,Y                 ;$0496D2 |
    LDA.W AbilityTable,Y          ;$0496D5 |
    ASL A                         ;$0496D8 |
    TAX                           ;$0496D9 |
    LDA.W #$001A                  ;$0496DA |
    STA.W $762B,Y                 ;$0496DD |
    LDA.W #$0018                  ;$0496E0 |
    STA.W $762F,Y                 ;$0496E3 |
    LDA.L UNREACH_C4E97F,X        ;$0496E6 |
    STA.W $74BD,Y                 ;$0496EA |
    LDA.L DATA8_C4E9CB,X          ;$0496ED |
    STA.W Obj_YSpeed,Y            ;$0496F1 |
    LDA.L DATA8_C4E9A5,X          ;$0496F4 |
    JSL.L CODE_FL_03ACCC          ;$0496F8 |
    LDA.W #$0028                  ;$0496FC |
    STA.W Obj_VAR2,Y              ;$0496FF |
    LDA.W #$0000                  ;$049702 |
    STA.W $7617,Y                 ;$049705 |
    STA.W $7613,Y                 ;$049708 |
    LDA.W #$E5F3                  ;$04970B |
    LDX.W #$00C4                  ;$04970E |
    JSL.L SetScriptPointer        ;$049711 |
    LDA.W #$971B                  ;$049715 |
    STA.W Obj_TickCallbackAddr,Y  ;$049718 |
    TYX                           ;$04971B |
    DEC.W Obj_VAR2,X              ;$04971C |
    BEQ CODE_049724               ;$04971F |
    JMP.W CODE_JP_049AFA          ;$049721 |

CODE_049724:
    LDA.W #$0001                  ;$049724 |
    STA.W $761F,Y                 ;$049727 |
    LDA.W #$00E6                  ;$04972A |
    LDX.W #$0000                  ;$04972D |
    JSL.L CODE_FL_03D6B9          ;$049730 |
    LDA.W #$001E                  ;$049734 |
    STA.W $7613,Y                 ;$049737 |
    LDA.W #$0012                  ;$04973A |
    STA.W $762B,Y                 ;$04973D |
    LDA.W #$E619                  ;$049740 |
    LDX.W #$00C4                  ;$049743 |
    JSL.L SetScriptPointer        ;$049746 |
    LDA.W #$9AF1                  ;$04974A |
    STA.W Obj_TickCallbackAddr,Y  ;$04974D |
    JMP.W CODE_JP_049AF1          ;$049750 |
    LDA.W AbilityTable,Y          ;$049753 |
    ASL A                         ;$049756 |
    TAX                           ;$049757 |
    LDA.W #$001A                  ;$049758 |
    STA.W $762B,Y                 ;$04975B |
    LDA.W #$0018                  ;$04975E |
    STA.W $762F,Y                 ;$049761 |
    LDA.L DATA8_C4E9F1,X          ;$049764 |
    STA.W $74BD,Y                 ;$049768 |
    LDA.L UNREACH_C4EA3D,X        ;$04976B |
    STA.W Obj_YSpeed,Y            ;$04976F |
    LDA.L UNREACH_C4EA17,X        ;$049772 |
    JSL.L CODE_FL_03ACCC          ;$049776 |
    LDA.W $7613,Y                 ;$04977A |
    BNE CODE_04978F               ;$04977D |
    LDA.W #$00E6                  ;$04977F |
    LDX.W #$0000                  ;$049782 |
    JSL.L CODE_FL_03D6B9          ;$049785 |
    LDA.W #$001E                  ;$049789 |
    STA.W $7613,Y                 ;$04978C |

CODE_04978F:
    JMP.W CODE_JP_04956D          ;$04978F |
    LDA.W #$004A                  ;$049792 |
    STA.W Obj_Pose,Y              ;$049795 |
    LDA.W #$0018                  ;$049798 |
    STA.W $7613,Y                 ;$04979B |
    LDA.W $368E,Y                 ;$04979E |
    AND.W #$FFF0                  ;$0497A1 |
    STA.W $7627,Y                 ;$0497A4 |
    LDA.W #$9BA0                  ;$0497A7 |
    STA.W Obj_TickCallbackAddr,Y  ;$0497AA |
    RTS                           ;$0497AD |
    LDA.W #$0001                  ;$0497AE |
    STA.W $761B,Y                 ;$0497B1 |
    LDX.W $7607,Y                 ;$0497B4 |
    JMP.W (PTR16_0497BA,X)        ;$0497B7 |
PTR16_0497BA:
    dw CODE_0497C2                ;$0497BA |
    dw CODE_0497C4                ;$0497BC |
    dw CODE_0497C4                ;$0497BE |
    dw CODE_04985E                ;$0497C0 |

CODE_0497C2:
    BRA CODE_0497C4               ;$0497C2 |


CODE_0497C4:
    LDA.W #$0008                  ;$0497C4 |
    STA.W Obj_VAR2,Y              ;$0497C7 |
    LDA.W #$97D0                  ;$0497CA |
    STA.W Obj_TickCallbackAddr,Y  ;$0497CD |
    TYX                           ;$0497D0 |
    DEC.W Obj_VAR2,X              ;$0497D1 |
    BEQ CODE_0497D9               ;$0497D4 |
    JMP.W CODE_JP_049976          ;$0497D6 |


CODE_0497D9:
    LDA.W #$0000                  ;$0497D9 |
    LDX.W #$896C                  ;$0497DC |
    JSL.L CODE_FL_03D6B9          ;$0497DF |
    LDX.W $7607,Y                 ;$0497E3 |
    LDA.L DATA8_C4E68A,X          ;$0497E6 |
    LDX.W #$00C4                  ;$0497EA |
    JSL.L SetScriptPointer        ;$0497ED |
    LDA.W #$9976                  ;$0497F1 |
    STA.W Obj_TickCallbackAddr,Y  ;$0497F4 |
    JMP.W CODE_JP_049976          ;$0497F7 |
    LDA.W $7607,Y                 ;$0497FA |
    CMP.W #$0006                  ;$0497FD |
    BCC CODE_049805               ;$049800 |
    JMP.W CODE_JP_049862          ;$049802 |

CODE_049805:
    LDA.W AbilityTable,Y          ;$049805 |
    ASL A                         ;$049808 |
    TAX                           ;$049809 |
    LDA.W #$000E                  ;$04980A |
    STA.W $762B,Y                 ;$04980D |
    LDA.W #$000C                  ;$049810 |
    STA.W $762F,Y                 ;$049813 |
    LDA.L UNREACH_C4E829,X        ;$049816 |
    STA.W $74BD,Y                 ;$04981A |
    LDA.L DATA8_C4E875,X          ;$04981D |
    STA.W Obj_YSpeed,Y            ;$049821 |
    LDA.L DATA8_C4E84F,X          ;$049824 |
    JSL.L CODE_FL_03ACCC          ;$049828 |
    LDA.W #$0008                  ;$04982C |
    STA.W Obj_VAR2,Y              ;$04982F |
    LDA.W #$9838                  ;$049832 |
    STA.W Obj_TickCallbackAddr,Y  ;$049835 |
    TYX                           ;$049838 |
    DEC.W Obj_VAR2,X              ;$049839 |
    BEQ CODE_049841               ;$04983C |
    JMP.W CODE_JP_049AA9          ;$04983E |

CODE_049841:
    LDA.W #$0000                  ;$049841 |
    LDX.W #$896C                  ;$049844 |
    JSL.L CODE_FL_03D6B9          ;$049847 |
    LDA.W #$E42A                  ;$04984B |
    LDX.W #$00C4                  ;$04984E |
    JSL.L SetScriptPointer        ;$049851 |
    LDA.W #$9AA9                  ;$049855 |
    STA.W Obj_TickCallbackAddr,Y  ;$049858 |
    JMP.W CODE_JP_049AA9          ;$04985B |

CODE_04985E:
    JSL.L CODE_FL_02B1EB          ;$04985E |

CODE_JP_049862:
    LDA.W #$0000                  ;$049862 |
    STA.W $748D,Y                 ;$049865 |
    LDA.W AbilityTable,Y          ;$049868 |
    ASL A                         ;$04986B |
    TAX                           ;$04986C |
    LDA.W #$0012                  ;$04986D |
    STA.W $762B,Y                 ;$049870 |
    LDA.W #$0010                  ;$049873 |
    STA.W $762F,Y                 ;$049876 |
    LDA.L DATA8_C4E89B,X          ;$049879 |
    STA.W $74BD,Y                 ;$04987D |
    LDA.L DATA8_C4E8E7,X          ;$049880 |
    STA.W Obj_YSpeed,Y            ;$049884 |
    LDA.L DATA8_C4E8C1,X          ;$049887 |
    JSL.L CODE_FL_03ACCC          ;$04988B |
    LDA.W #$0008                  ;$04988F |
    STA.W Obj_VAR2,Y              ;$049892 |
    LDA.W #$0000                  ;$049895 |
    STA.W $7617,Y                 ;$049898 |
    LDA.W #$FFFF                  ;$04989B |
    STA.W Obj_VAR3,Y              ;$04989E |
    LDA.W #$002D                  ;$0498A1 |
    STA.W $7613,Y                 ;$0498A4 |
    LDA.W #$98AD                  ;$0498A7 |
    STA.W Obj_TickCallbackAddr,Y  ;$0498AA |
    TYX                           ;$0498AD |
    DEC.W Obj_VAR2,X              ;$0498AE |
    BEQ CODE_0498B6               ;$0498B1 |
    JMP.W CODE_JP_049AFA          ;$0498B3 |

CODE_0498B6:
    LDA.W #$0000                  ;$0498B6 |
    LDX.W #$896C                  ;$0498B9 |
    JSL.L CODE_FL_03D6B9          ;$0498BC |
    LDA.W #$E401                  ;$0498C0 |
    LDX.W #$00C4                  ;$0498C3 |
    JSL.L SetScriptPointer        ;$0498C6 |
    LDA.W #$9AF1                  ;$0498CA |
    STA.W Obj_TickCallbackAddr,Y  ;$0498CD |
    JMP.W CODE_JP_049AF1          ;$0498D0 |
    LDA.W $7613,Y                 ;$0498D3 |
    BNE CODE_0498D8               ;$0498D6 |

CODE_0498D8:
    JMP.W CODE_JP_04956D          ;$0498D8 |
    JSL.L CODE_FL_03D703          ;$0498DB |
    LDA.W #$E664                  ;$0498DF |
    LDX.W #$00C4                  ;$0498E2 |
    JSL.L SetScriptPointer        ;$0498E5 |
    LDA.W #$9B93                  ;$0498E9 |
    STA.W Obj_TickCallbackAddr,Y  ;$0498EC |
    RTS                           ;$0498EF |
    LDA.W #$0000                  ;$0498F0 |
    LDX.W #$8976                  ;$0498F3 |
    JSL.L CODE_FL_03D6B9          ;$0498F6 |
    LDA.W #$002B                  ;$0498FA |
    JSL.L PlaySFX                 ;$0498FD |
    LDY.B $39                     ;$049901 |
    LDA.W #$0001                  ;$049903 |
    STA.W $761B,Y                 ;$049906 |
    STA.W $761F,Y                 ;$049909 |
    JMP.W CODE_JP_0494A1          ;$04990C |
    LDA.W #$0000                  ;$04990F |
    LDX.W #$8976                  ;$049912 |
    JSL.L CODE_FL_03D6B9          ;$049915 |
    LDA.W #$002B                  ;$049919 |
    JSL.L PlaySFX                 ;$04991C |
    LDY.B $39                     ;$049920 |
    LDA.W #$0001                  ;$049922 |
    STA.W $761B,Y                 ;$049925 |
    STA.W $761F,Y                 ;$049928 |
    JMP.W CODE_JP_0494CE          ;$04992B |

CODE_JP_04992E:
    LDA.W #$002B                  ;$04992E |
    JSL.L PlaySFX                 ;$049931 |
    LDY.B $39                     ;$049935 |
    LDX.W #$002C                  ;$049937 |
    JSL.L CODE_FL_038DBA          ;$04993A |
    LDA.W #$0000                  ;$04993E |
    STA.W $35E3,Y                 ;$049941 |
    LDA.W #$E6C0                  ;$049944 |
    LDX.W #$00C4                  ;$049947 |
    JSL.L SetScriptPointer        ;$04994A |
    LDA.W #$9954                  ;$04994E |
    STA.W Obj_TickCallbackAddr,Y  ;$049951 |
    JSL.L AS_BeginAltInterpreter  ;$049954 |
    BCS CODE_049973               ;$049958 |
    JSL.L CODE_FL_03A4A4          ;$04995A |
    LDA.W Obj_VAR2,Y              ;$04995E |
    BNE CODE_049970               ;$049961 |
    LDA.W $3094                   ;$049963 |
    AND.W #$0001                  ;$049966 |
    LDX.W #$0037                  ;$049969 |
    JSL.L CODE_FL_009AEB          ;$04996C |

CODE_049970:
    JMP.W CODE_JL_04836E          ;$049970 |

CODE_049973:
    JMP.W CODE_JP_049C34          ;$049973 |

CODE_JP_049976:
    JSL.L AS_BeginAltInterpreter  ;$049976 |
    BCC CODE_04997F               ;$04997A |
    JMP.W CODE_JP_049C34          ;$04997C |

CODE_04997F:
    JSL.L CODE_FL_03A4A4          ;$04997F |
    JSL.L CODE_FL_03B3FC          ;$049983 |
    BNE CODE_049995               ;$049987 |
    LDA.W #$0010                  ;$049989 |
    STA.W $7613,Y                 ;$04998C |
    LDA.W #$99AB                  ;$04998F |
    STA.W Obj_TickCallbackAddr,Y  ;$049992 |

CODE_049995:
    BCC CODE_04999B               ;$049995 |
    JSL.L CODE_FL_02B1C0          ;$049997 |

CODE_04999B:
    JSL.L CODE_FL_02B1D1          ;$04999B |
    LDY.B $39                     ;$04999F |
    LDX.W $760B,Y                 ;$0499A1 |
    JSL.L CODE_FL_02AD92          ;$0499A4 |
    JMP.W CODE_JL_04836E          ;$0499A8 |
    LDX.W $760B,Y                 ;$0499AB |
    JMP.W (DATA8_0499B1,X)        ;$0499AE |

DATA8_0499B1:
    db $00,$9A,$00,$9A,$D2,$99,$BB,$99;$0499B1 |
    db $00,$9A                    ;$0499B9 |
    JSR.W CODE_FN_0499C7          ;$0499BB |
    LDA.W #$9A09                  ;$0499BE |
    STA.W Obj_TickCallbackAddr,Y  ;$0499C1 |
    JMP.W CODE_JP_049A09          ;$0499C4 |

CODE_FN_0499C7:
    LDA.W #$00E4                  ;$0499C7 |
    LDX.W #$0000                  ;$0499CA |
    JSL.L CODE_FL_03D6B9          ;$0499CD |
    RTS                           ;$0499D1 |
    LDA.W $7607,Y                 ;$0499D2 |
    CMP.W #$0000                  ;$0499D5 |
    BCC CODE_0499E3               ;$0499D8 |
    LDA.W #$9A09                  ;$0499DA |
    STA.W Obj_TickCallbackAddr,Y  ;$0499DD |
    JMP.W CODE_JP_049A09          ;$0499E0 |

CODE_0499E3:
    JSR.W CODE_FN_0499E9          ;$0499E3 |
    JMP.W CODE_JP_049A00          ;$0499E6 |

CODE_FN_0499E9:
    LDA.W #$00E6                  ;$0499E9 |
    LDX.W #$0000                  ;$0499EC |
    JSL.L CODE_FL_03D6B9          ;$0499EF |
    LDA.W #$FFFF                  ;$0499F3 |
    STA.W $761B,Y                 ;$0499F6 |
    LDA.W #$0001                  ;$0499F9 |
    STA.W $761F,Y                 ;$0499FC |
    RTS                           ;$0499FF |

CODE_JP_049A00:
    LDA.W #$9A13                  ;$049A00 |
    STA.W Obj_TickCallbackAddr,Y  ;$049A03 |
    JMP.W CODE_JP_049A13          ;$049A06 |

CODE_JP_049A09:
    TYX                           ;$049A09 |
    SEP #$20                      ;$049A0A |
    DEC.W Obj_VAR2,X              ;$049A0C |
    REP #$20                      ;$049A0F |
    BEQ CODE_049A2E               ;$049A11 |

CODE_JP_049A13:
    TYX                           ;$049A13 |
    SEP #$20                      ;$049A14 |
    DEC.W $7613,X                 ;$049A16 |
    REP #$20                      ;$049A19 |
    BEQ CODE_049A2E               ;$049A1B |

CODE_JP_049A1D:
    JSL.L AS_BeginAltInterpreter  ;$049A1D |
    BCC CODE_049A61               ;$049A21 |
    LDA.W $7613,Y                 ;$049A23 |
    AND.W #$00FF                  ;$049A26 |
    BNE CODE_049A2E               ;$049A29 |
    JMP.W CODE_JP_049C34          ;$049A2B |

CODE_049A2E:
    JSL.L CODE_FL_03AD1A          ;$049A2E |
    LDX.W $760B,Y                 ;$049A32 |
    JSR.W (DATA8_049A57,X)        ;$049A35 |
    LDX.W $760F,Y                 ;$049A38 |
    LDA.W #$E3D8                  ;$049A3B |
    LDX.W #$00C4                  ;$049A3E |
    JSL.L SetScriptPointer        ;$049A41 |
    LDA.W $7613,Y                 ;$049A45 |
    AND.W #$FF00                  ;$049A48 |
    STA.W $7613,Y                 ;$049A4B |
    LDA.W #$9A1D                  ;$049A4E |
    STA.W Obj_TickCallbackAddr,Y  ;$049A51 |
    JMP.W CODE_JP_049A1D          ;$049A54 |

DATA8_049A57:
    db $D1,$99,$D1,$99,$E9,$99,$C7,$99;$049A57 |
    db $D1,$99                    ;$049A5F |

CODE_049A61:
    LDX.W #$0008                  ;$049A61 |
    LDY.W #$0004                  ;$049A64 |
    JSL.L CODE_FL_03ADD1          ;$049A67 |
    JSL.L CODE_FL_03B420          ;$049A6B |
    BCS CODE_049A98               ;$049A6F |
    BEQ CODE_049A8E               ;$049A71 |
    LDA.W $7613,Y                 ;$049A73 |
    BMI CODE_049A9D               ;$049A76 |
    ORA.W #$8000                  ;$049A78 |
    STA.W $7613,Y                 ;$049A7B |
    LDA.W #$FC00                  ;$049A7E |
    STA.W Obj_YSpeed,Y            ;$049A81 |
    LDA.W #$000C                  ;$049A84 |
    LDX.W #$002F                  ;$049A87 |
    JSL.L CODE_FL_009AEB          ;$049A8A |

CODE_049A8E:
    LDX.W $760B,Y                 ;$049A8E |
    JSL.L CODE_FL_02AD92          ;$049A91 |
    JMP.W CODE_JL_04836E          ;$049A95 |

CODE_049A98:
    LDA.W #$0006                  ;$049A98 |
    BRA CODE_049AA0               ;$049A9B |

CODE_049A9D:
    LDA.W #$0000                  ;$049A9D |

CODE_049AA0:
    STA.W $753D,Y                 ;$049AA0 |
    LDA.W #$000A                  ;$049AA3 |
    JMP.W CODE_JP_049C7D          ;$049AA6 |

CODE_JP_049AA9:
    JSL.L AS_BeginAltInterpreter  ;$049AA9 |
    BCC CODE_049AB2               ;$049AAD |
    JMP.W CODE_JP_049C34          ;$049AAF |

CODE_049AB2:
    LDX.W $762B,Y                 ;$049AB2 |
    LDA.W $762F,Y                 ;$049AB5 |
    JSL.L CODE_FL_03AE15          ;$049AB8 |
    JSL.L CODE_FL_03A4A4          ;$049ABC |
    JSL.L CODE_FL_03B420          ;$049AC0 |
    BCC CODE_049AD3               ;$049AC4 |
    PHP                           ;$049AC6 |
    JSL.L CODE_FL_03ACBE          ;$049AC7 |
    LDA.W $37A2,Y                 ;$049ACB |
    LSR A                         ;$049ACE |
    STA.W $37A2,Y                 ;$049ACF |
    PLP                           ;$049AD2 |

CODE_049AD3:
    BEQ CODE_049ADB               ;$049AD3 |
    BPL CODE_049AE5               ;$049AD5 |
    TYX                           ;$049AD7 |
    STZ.W Obj_YSpeed,X            ;$049AD8 |

CODE_049ADB:
    LDX.W $760B,Y                 ;$049ADB |
    JSL.L CODE_FL_02AD92          ;$049ADE |
    JMP.W CODE_JL_04836E          ;$049AE2 |

CODE_049AE5:
    LDA.W #$0000                  ;$049AE5 |
    STA.W $753D,Y                 ;$049AE8 |
    LDA.W #$000A                  ;$049AEB |
    JMP.W CODE_JP_049C7D          ;$049AEE |

CODE_JP_049AF1:
    TYX                           ;$049AF1 |
    DEC.W $7613,X                 ;$049AF2 |
    BPL CODE_JP_049AFA            ;$049AF5 |
    JMP.W CODE_JP_049C34          ;$049AF7 |

CODE_JP_049AFA:
    JSL.L AS_BeginAltInterpreter  ;$049AFA |
    LDX.W $762B,Y                 ;$049AFE |
    LDA.W $762F,Y                 ;$049B01 |
    JSL.L CODE_FL_03AE15          ;$049B04 |
    JSL.L CODE_FL_02B301          ;$049B08 |
    JSL.L CODE_FL_03A4A4          ;$049B0C |
    JSL.L CODE_FL_03B420          ;$049B10 |
    BCC CODE_049B31               ;$049B14 |
    PHP                           ;$049B16 |
    JSL.L CODE_FL_03ACBE          ;$049B17 |
    LDA.W $7617,Y                 ;$049B1B |
    BMI CODE_049B30               ;$049B1E |
    LDA.W #$0100                  ;$049B20 |
    STA.W $37A2,Y                 ;$049B23 |
    LDX.W $760B,Y                 ;$049B26 |
    JSR.W (DATA8_049B64,X)        ;$049B29 |
    JSL.L CODE_FL_02B1C0          ;$049B2C |

CODE_049B30:
    PLP                           ;$049B30 |

CODE_049B31:
    BEQ CODE_049B3F               ;$049B31 |
    BPL CODE_049B49               ;$049B33 |
    LDA.W #$00F4                  ;$049B35 |
    LDX.W #$002F                  ;$049B38 |
    JSL.L CODE_FL_009AEB          ;$049B3B |

CODE_049B3F:
    LDX.W $760B,Y                 ;$049B3F |
    JSL.L CODE_FL_02ADA0          ;$049B42 |
    JMP.W CODE_JL_04836E          ;$049B46 |

CODE_049B49:
    LDA.W $7617,Y                 ;$049B49 |
    BMI CODE_049B57               ;$049B4C |
    LDX.W $760B,Y                 ;$049B4E |
    JSR.W (DATA8_049B6E,X)        ;$049B51 |
    JMP.W CODE_JL_04836E          ;$049B54 |

CODE_049B57:
    JSL.L CODE_FL_03ACDE          ;$049B57 |
    LDX.W $760B,Y                 ;$049B5B |
    JSR.W (DATA8_049B78,X)        ;$049B5E |
    JMP.W CODE_JL_04836E          ;$049B61 |

DATA8_049B64:
    db $88,$9B,$88,$9B,$82,$9B,$92,$9B;$049B64 |
    db $88,$9B                    ;$049B6C |

DATA8_049B6E:
    db $6D,$95,$6D,$95,$53,$97,$D3,$98;$049B6E |
    db $6D,$95                    ;$049B76 |

DATA8_049B78:
    db $B9,$95,$B9,$95,$92,$97,$DB,$98;$049B78 |
    db $B9,$95                    ;$049B80 |
    LDA.W $761F,Y                 ;$049B82 |
    BPL CODE_049B88               ;$049B85 |
    RTS                           ;$049B87 |

CODE_049B88:
    LDA.W #$E405                  ;$049B88 |
    LDX.W #$00C4                  ;$049B8B |
    JSL.L SetScriptPointer        ;$049B8E |
    RTS                           ;$049B92 |
    JSL.L AS_BeginAltInterpreter  ;$049B93 |
    BCS CODE_049BC0               ;$049B97 |
    JSL.L CODE_FL_03BA8D          ;$049B99 |
    JMP.W CODE_JL_04836E          ;$049B9D |
    TYX                           ;$049BA0 |
    LDA.W $368E,X                 ;$049BA1 |
    AND.W #$FFF0                  ;$049BA4 |
    CMP.W $7627,X                 ;$049BA7 |
    BEQ CODE_049BB4               ;$049BAA |
    DEC.W $7613,X                 ;$049BAC |
    BMI CODE_049BC0               ;$049BAF |
    STA.W $7627,X                 ;$049BB1 |

CODE_049BB4:
    DEC.W $7613,X                 ;$049BB4 |
    BMI CODE_049BC0               ;$049BB7 |
    JSL.L CODE_FL_03BA8D          ;$049BB9 |
    JMP.W CODE_JL_04836E          ;$049BBD |

CODE_049BC0:
    LDA.W #$E411                  ;$049BC0 |
    LDX.W #$00C4                  ;$049BC3 |
    JSL.L SetScriptPointer        ;$049BC6 |
    LDA.W #$9BD0                  ;$049BCA |
    STA.W Obj_TickCallbackAddr,Y  ;$049BCD |
    JSL.L AS_BeginAltInterpreter  ;$049BD0 |
    BCS CODE_049BDD               ;$049BD4 |
    JSL.L CODE_FL_03BA8D          ;$049BD6 |
    JMP.W CODE_JL_04836E          ;$049BDA |

CODE_049BDD:
    JMP.W CODE_JP_049C34          ;$049BDD |

CODE_JP_049BE0:
    LDA.W Current_Lives,Y         ;$049BE0 |
    BEQ CODE_049C1C               ;$049BE3 |
    LDA.W #$00D7                  ;$049BE5 |
    JSL.L PlaySFX                 ;$049BE8 |
    LDY.B $39                     ;$049BEC |
    LDA.W #$0000                  ;$049BEE |
    LDX.W #$001F                  ;$049BF1 |
    JSL.L CODE_FL_009AEB          ;$049BF4 |
    LDA.W #$000A                  ;$049BF8 |
    LDX.W #$0047                  ;$049BFB |
    JSL.L CODE_FL_009AEB          ;$049BFE |
    LDA.W #$0008                  ;$049C02 |
    STA.W $35EF,Y                 ;$049C05 |
    LDA.W #$0030                  ;$049C08 |
    STA.W Helper_Invincible,Y     ;$049C0B |
    LDA.W #$0000                  ;$049C0E |
    LDX.W #$89EA                  ;$049C11 |
    JSL.L CODE_FL_03D6B9          ;$049C14 |
    JML.L CODE_JL_03F6DB          ;$049C18 |

CODE_049C1C:
    LDA.W #$0002                  ;$049C1C |
    LDX.W #$001F                  ;$049C1F |
    JSL.L CODE_FL_009AEB          ;$049C22 |
    LDA.W #$000C                  ;$049C26 |
    LDX.W #$0047                  ;$049C29 |
    JSL.L CODE_FL_009AEB          ;$049C2C |
    JML.L CODE_JP_048FB7          ;$049C30 |

CODE_JP_049C34:
    JSL.L CODE_FL_03D703          ;$049C34 |
    LDA.W #$0000                  ;$049C38 |
    STA.W $34D1,Y                 ;$049C3B |
    LDA.W $75CB,Y                 ;$049C3E |
    BEQ CODE_049C49               ;$049C41 |
    JSL.L CODE_FL_049CCC          ;$049C43 |
    BRA CODE_049C59               ;$049C47 |

CODE_049C49:
    JSL.L CODE_FL_03F4FA          ;$049C49 |
    BCS CODE_049C7A               ;$049C4D |
    LDA.W #$0000                  ;$049C4F |
    LDX.W #$88D0                  ;$049C52 |
    JSL.L CODE_FL_03D6B9          ;$049C55 |

CODE_049C59:
    JSL.L CODE_FL_03A2E5          ;$049C59 |
    BCS CODE_049C6B               ;$049C5D |
    LDA.W #$0008                  ;$049C5F |
    STA.W $35EF,Y                 ;$049C62 |
    LDA.W #$003C                  ;$049C65 |
    STA.W Helper_Invincible,Y     ;$049C68 |

CODE_049C6B:
    LDX.W $748D,Y                 ;$049C6B |
    BEQ CODE_049C76               ;$049C6E |
    LDY.W #$0024                  ;$049C70 |
    JMP.W CODE_JP_0482EA          ;$049C73 |

CODE_049C76:
    JML.L CODE_JL_0490FD          ;$049C76 |

CODE_049C7A:
    JMP.W CODE_JP_04AC35          ;$049C7A |

CODE_JP_049C7D:
    JSL.L CODE_FL_03D703          ;$049C7D |
    LDA.W #$0000                  ;$049C81 |
    STA.W $34D1,Y                 ;$049C84 |
    LDA.W $75CB,Y                 ;$049C87 |
    BEQ CODE_049C92               ;$049C8A |
    JSL.L CODE_FL_049CCC          ;$049C8C |
    BRA CODE_049CA2               ;$049C90 |

CODE_049C92:
    JSL.L CODE_FL_03F4FA          ;$049C92 |
    BCS CODE_049CC3               ;$049C96 |
    LDA.W #$0000                  ;$049C98 |
    LDX.W #$88D0                  ;$049C9B |
    JSL.L CODE_FL_03D6B9          ;$049C9E |

CODE_049CA2:
    JSL.L CODE_FL_03A2E5          ;$049CA2 |
    BCS CODE_049CB4               ;$049CA6 |
    LDA.W #$0008                  ;$049CA8 |
    STA.W $35EF,Y                 ;$049CAB |
    LDA.W #$003C                  ;$049CAE |
    STA.W Helper_Invincible,Y     ;$049CB1 |

CODE_049CB4:
    LDX.W $748D,Y                 ;$049CB4 |
    BEQ CODE_049CBF               ;$049CB7 |
    LDY.W #$0024                  ;$049CB9 |
    JMP.W CODE_JP_0482EA          ;$049CBC |

CODE_049CBF:
    JML.L CODE_JL_0490FD          ;$049CBF |

CODE_049CC3:
    LDA.W #$AC35                  ;$049CC3 |
    STA.W Obj_TickCallbackAddr,Y  ;$049CC6 |
    JMP.W CODE_JL_04836E          ;$049CC9 |

CODE_FL_049CCC:
    LDA.W $752D,Y                 ;$049CCC |
    BEQ CODE_049CE5               ;$049CCF |
    LDA.W #$0010                  ;$049CD1 |
    JSL.L CODE_FL_029D2F          ;$049CD4 |
    JSL.L CODE_FL_03A28B          ;$049CD8 |
    LDA.W #$0000                  ;$049CDC |
    STA.W $752D,Y                 ;$049CDF |
    STA.W $35FD                   ;$049CE2 |

CODE_049CE5:
    LDX.W #$0000                  ;$049CE5 |
    LDA.W $75DB,Y                 ;$049CE8 |
    CMP.W #$0002                  ;$049CEB |
    BCC CODE_049CF3               ;$049CEE |
    LDX.W #$0002                  ;$049CF0 |

CODE_049CF3:
    LDA.L DATA8_049D01,X          ;$049CF3 |
    STA.W $75D3,Y                 ;$049CF7 |
    LDA.W #$000C                  ;$049CFA |
    STA.W Helper_Inv_Time,Y       ;$049CFD |
    RTL                           ;$049D00 |

DATA8_049D01:
    db $A4,$01,$22,$01            ;$049D01 |
    LDY.B $39                     ;$049D05 |
    SEP #$20                      ;$049D07 |
    LDA.B #$04                    ;$049D09 |
    STA.W Obj_TickCallbackBank,Y  ;$049D0B |
    REP #$20                      ;$049D0E |
    JMP.W (DATA8_049D13,X)        ;$049D10 |

DATA8_049D13:
    db $4D,$9D,$61,$9D,$75,$9D,$89,$9D;$049D13 |
    db $9D,$9D,$FF,$9D,$1B,$9E,$1E,$9E;$049D1B |
    db $3D,$9E,$62,$9E,$4B,$9D,$4B,$9D;$049D23 |
    db $4B,$9D,$0B,$88,$84,$87,$C3,$87;$049D2B |
    db $76,$9E,$8C,$9E,$A3,$9E,$D2,$8C;$049D33 |
    db $4B,$9D,$4B,$9D,$4B,$9D,$14,$9F;$049D3B |
    db $4A,$9F,$4B,$9D,$CB,$9D,$4B,$9D;$049D43 |

CODE_049D4B:
    BRA CODE_049D4B               ;$049D4B |

CODE_JP_049D4D:
    JSL.L CODE_FL_0482FD          ;$049D4D |
    LDX.W #$0000                  ;$049D51 |
    JSL.L CODE_FL_038DBA          ;$049D54 |
    LDA.W #$855A                  ;$049D58 |
    STA.W Obj_TickCallbackAddr,Y  ;$049D5B |
    JMP.W CODE_JP_04855A          ;$049D5E |
    JSL.L CODE_FL_0482FD          ;$049D61 |
    LDX.W #$0002                  ;$049D65 |
    JSL.L CODE_FL_038DBA          ;$049D68 |
    LDA.W #$859B                  ;$049D6C |
    STA.W Obj_TickCallbackAddr,Y  ;$049D6F |
    JMP.W CODE_JP_04859B          ;$049D72 |
    JSL.L CODE_FL_0482FD          ;$049D75 |
    LDX.W #$0004                  ;$049D79 |
    JSL.L CODE_FL_038DBA          ;$049D7C |
    LDA.W #$85D8                  ;$049D80 |
    STA.W Obj_TickCallbackAddr,Y  ;$049D83 |
    JMP.W CODE_JP_0485D8          ;$049D86 |
    JSL.L CODE_FL_0482FD          ;$049D89 |
    LDX.W #$0006                  ;$049D8D |
    JSL.L CODE_FL_038DBA          ;$049D90 |
    LDA.W #$863A                  ;$049D94 |
    STA.W Obj_TickCallbackAddr,Y  ;$049D97 |
    JMP.W CODE_JP_04863A          ;$049D9A |
    JSL.L CODE_FL_0482FD          ;$049D9D |
    LDA.W #$0025                  ;$049DA1 |
    JSL.L PlaySFX                 ;$049DA4 |
    LDY.B $39                     ;$049DA8 |
    LDX.W #$0008                  ;$049DAA |
    JSL.L CODE_FL_038DBA          ;$049DAD |
    LDA.W #$0B5A                  ;$049DB1 |
    LDX.W #$00C4                  ;$049DB4 |
    JSL.L SetScriptPointer        ;$049DB7 |
    LDA.W #$9DC1                  ;$049DBB |
    STA.W Obj_TickCallbackAddr,Y  ;$049DBE |
    LDX.W #$005E                  ;$049DC1 |
    JSL.L CODE_FL_039590          ;$049DC4 |
    JMP.W CODE_JP_048619          ;$049DC8 |
    LDX.W #$0034                  ;$049DCB |
    JSL.L CODE_FL_038DBA          ;$049DCE |
    LDA.W #$10D0                  ;$049DD2 |
    JSL.L CODE_FL_0581A9          ;$049DD5 |
    LDA.W #$0047                  ;$049DD9 |
    JSL.L PlaySFX                 ;$049DDC |
    LDY.B $39                     ;$049DE0 |
    JSL.L CODE_FL_03ACE9          ;$049DE2 |
    LDA.W #$004C                  ;$049DE6 |
    STA.W Obj_Pose,Y              ;$049DE9 |
    LDA.W #$0B96                  ;$049DEC |
    LDX.W #$00C4                  ;$049DEF |
    JSL.L SetScriptPointer        ;$049DF2 |
    LDA.W #$8673                  ;$049DF6 |
    STA.W Obj_TickCallbackAddr,Y  ;$049DF9 |
    JMP.W CODE_JP_048673          ;$049DFC |
    JSL.L CODE_FL_028E58          ;$049DFF |
    JSL.L CODE_FL_03F398          ;$049E03 |
    BCC CODE_049E18               ;$049E07 |
    JSL.L CODE_FL_03ACE9          ;$049E09 |
    LDA.W $36EA,Y                 ;$049E0D |
    BEQ CODE_049E15               ;$049E10 |
    JMP.W CODE_JP_049D4D          ;$049E12 |

CODE_049E15:
    JMP.W CODE_JP_049E62          ;$049E15 |

CODE_049E18:
    JMP.W CODE_JP_04888E          ;$049E18 |
    JMP.W CODE_JP_048958          ;$049E1B |
    JSL.L CODE_FL_0482FD          ;$049E1E |
    LDX.W #$000E                  ;$049E22 |
    JSL.L CODE_FL_038DBA          ;$049E25 |
    LDA.W #$0020                  ;$049E29 |
    JSL.L CODE_FL_0581A9          ;$049E2C |
    JSL.L CODE_FL_03C2A9          ;$049E30 |
    LDA.W #$86E9                  ;$049E34 |
    STA.W Obj_TickCallbackAddr,Y  ;$049E37 |
    JMP.W CODE_JP_0486E9          ;$049E3A |
    JSL.L CODE_FL_0482FD          ;$049E3D |
    LDX.W #$0010                  ;$049E41 |
    JSL.L CODE_FL_038DBA          ;$049E44 |
    LDA.W #$0020                  ;$049E48 |
    JSL.L CODE_FL_0581A9          ;$049E4B |
    JSL.L CODE_FL_03C2A9          ;$049E4F |
    LDA.W #$006C                  ;$049E53 |
    STA.W Obj_Pose,Y              ;$049E56 |
    LDA.W #$8745                  ;$049E59 |
    STA.W Obj_TickCallbackAddr,Y  ;$049E5C |
    JMP.W CODE_JP_048745          ;$049E5F |

CODE_JP_049E62:
    JSL.L CODE_FL_0482FD          ;$049E62 |
    LDX.W #$0012                  ;$049E66 |
    JSL.L CODE_FL_038DBA          ;$049E69 |
    LDA.W #$8836                  ;$049E6D |
    STA.W Obj_TickCallbackAddr,Y  ;$049E70 |
    JMP.W CODE_JP_048836          ;$049E73 |
    LDX.W #$0020                  ;$049E76 |
    JSL.L CODE_FL_038DBA          ;$049E79 |
    LDA.W #$006E                  ;$049E7D |
    STA.W Obj_Pose,Y              ;$049E80 |
    LDA.W #$8CB2                  ;$049E83 |
    STA.W Obj_TickCallbackAddr,Y  ;$049E86 |
    JMP.W CODE_JP_048CB2          ;$049E89 |
    LDX.W #$0022                  ;$049E8C |
    JSL.L CODE_FL_038DBA          ;$049E8F |
    JSL.L CODE_FL_03C31C          ;$049E93 |
    LDA.W #$002D                  ;$049E97 |
    JSL.L PlaySFX                 ;$049E9A |
    LDY.B $39                     ;$049E9E |
    JMP.W CODE_JP_049E62          ;$049EA0 |

CODE_JP_049EA3:
    LDX.W #$0024                  ;$049EA3 |
    JSL.L CODE_FL_038DBA          ;$049EA6 |
    LDA.W #$9EB0                  ;$049EAA |
    STA.W Obj_TickCallbackAddr,Y  ;$049EAD |
    LDY.W #$0010                  ;$049EB0 |
    JSL.L CODE_FL_03AE29          ;$049EB3 |
    LDX.W #$000A                  ;$049EB7 |
    LDA.W #$0008                  ;$049EBA |
    LDY.W #$FE70                  ;$049EBD |
    JSL.L CODE_FL_03B307          ;$049EC0 |
    JSL.L CODE_FL_03A4A4          ;$049EC4 |
    JSL.L CODE_FL_03EDB6          ;$049EC8 |
    JSL.L CODE_FL_03B420          ;$049ECC |
    JSL.L CODE_FL_039DC4          ;$049ED0 |
    JSR.W (CODE_049EE6,X)         ;$049ED4 |
    JSL.L CODE_FL_03F5C3          ;$049ED7 |
    JSL.L CODE_FL_03EE38          ;$049EDB |
    JSL.L CODE_FL_03EEC5          ;$049EDF |
    JMP.W CODE_JL_04830C          ;$049EE3 |

CODE_049EE6:
    CPX.W LOOSE_OP_00EC9E         ;$049EE6 |
    STZ.W LOOSE_OP_009F0D,X       ;$049EE9 |
    LDX.W #$1142                  ;$049EEC |
    JSL.L CODE_FL_03960B          ;$049EEF |
    LDA.W $74CD,Y                 ;$049EF3 |
    AND.W #$FF00                  ;$049EF6 |
    CMP.W #$0200                  ;$049EF9 |
    BNE CODE_049F0C               ;$049EFC |
    LDA.W $7AC1                   ;$049EFE |
    BEQ CODE_049F0C               ;$049F01 |
    LDA.W #$003F                  ;$049F03 |
    JSL.L PlaySFX                 ;$049F06 |
    LDY.B $39                     ;$049F0A |

CODE_049F0C:
    RTS                           ;$049F0C |
    LDA.W #$006E                  ;$049F0D |
    STA.W Obj_Pose,Y              ;$049F10 |
    RTS                           ;$049F13 |
    LDX.W #$002E                  ;$049F14 |
    JSL.L CODE_FL_038DBA          ;$049F17 |
    LDA.W #$000C                  ;$049F1B |
    STA.W $7509,Y                 ;$049F1E |
    LDA.W #$00A0                  ;$049F21 |
    STA.W Obj_Pose,Y              ;$049F24 |
    LDA.W #$9F2D                  ;$049F27 |
    STA.W Obj_TickCallbackAddr,Y  ;$049F2A |
    LDA.W $36EA,Y                 ;$049F2D |
    BEQ CODE_049F38               ;$049F30 |
    JSL.L CODE_FL_03B9C2          ;$049F32 |
    BRA CODE_049F3C               ;$049F36 |

CODE_049F38:
    JSL.L CODE_FL_03B9DE          ;$049F38 |

CODE_049F3C:
    TYX                           ;$049F3C |
    DEC.W $7509,X                 ;$049F3D |
    BMI CODE_049F46               ;$049F40 |
    JML.L CODE_JL_049198          ;$049F42 |

CODE_049F46:
    JML.L CODE_JL_049098          ;$049F46 |
    LDX.W #$0030                  ;$049F4A |
    JSL.L CODE_FL_038DBA          ;$049F4D |
    JSL.L CODE_FL_03C622          ;$049F51 |

CODE_JP_049F55:
    JMP.W (DATA8_049F58,X)        ;$049F55 |

DATA8_049F58:
    db $6A,$9F,$A3,$9F,$D4,$9F,$29,$A0;$049F58 |
    db $5E,$A0,$B0,$A0,$04,$A1,$54,$A1;$049F60 |
    db $B3,$A1                    ;$049F68 |
    JSL.L CODE_FL_03CCEC          ;$049F6A |
    LDA.L DATA8_C4194E,X          ;$049F6E |
    LDX.W #$00C4                  ;$049F72 |
    JSL.L SetScriptPointer        ;$049F75 |
    LDA.W #$9F7F                  ;$049F79 |
    STA.W Obj_TickCallbackAddr,Y  ;$049F7C |
    JSL.L AS_BeginAltInterpreter  ;$049F7F |
    BCS CODE_049F8C               ;$049F83 |
    JSL.L CODE_FL_03BB6F          ;$049F85 |
    JMP.W CODE_JL_04830C          ;$049F89 |

CODE_049F8C:
    LDA.W $36EA,Y                 ;$049F8C |
    BNE CODE_049F9F               ;$049F8F |
    LDA.W $368E,Y                 ;$049F91 |
    AND.W ButtonMap_P2Shield,Y    ;$049F94 |
    BEQ CODE_049F9F               ;$049F97 |
    LDX.W #$0006                  ;$049F99 |
    JMP.W CODE_JP_049F55          ;$049F9C |

CODE_049F9F:
    JML.L CODE_JL_0490FD          ;$049F9F |
    LDA.W #$0036                  ;$049FA3 |
    JSL.L CODE_FL_0581A9          ;$049FA6 |
    LDA.W #$1981                  ;$049FAA |
    LDX.W #$00C4                  ;$049FAD |
    JSL.L SetScriptPointer        ;$049FB0 |
    LDA.W #$9FBA                  ;$049FB4 |
    STA.W Obj_TickCallbackAddr,Y  ;$049FB7 |
    JSL.L AS_BeginAltInterpreter  ;$049FBA |
    BCS CODE_049FD0               ;$049FBE |
    JSL.L CODE_FL_03B9D0          ;$049FC0 |
    LDA.W Obj_VAR4,Y              ;$049FC4 |
    BEQ CODE_049FCD               ;$049FC7 |
    JML.L CODE_JL_049198          ;$049FC9 |

CODE_049FCD:
    JMP.W CODE_JL_04830C          ;$049FCD |

CODE_049FD0:
    JML.L CODE_JL_0490FD          ;$049FD0 |
    LDA.W #$005F                  ;$049FD4 |
    JSL.L PlaySFX                 ;$049FD7 |
    LDY.B $39                     ;$049FDB |
    LDA.W #$0500                  ;$049FDD |
    STA.W Obj_YSpeed,Y            ;$049FE0 |
    LDA.W #$001E                  ;$049FE3 |
    STA.W $7509,Y                 ;$049FE6 |
    LDA.W #$0200                  ;$049FE9 |
    STA.W $37A2,Y                 ;$049FEC |
    JSL.L CODE_FL_03AC95          ;$049FEF |
    LDA.W #$0060                  ;$049FF3 |
    JSL.L CODE_FL_0581A9          ;$049FF6 |
    LDA.W #$19AC                  ;$049FFA |
    LDX.W #$00C4                  ;$049FFD |
    JSL.L SetScriptPointer        ;$04A000 |
    LDA.W #$A00A                  ;$04A004 |
    STA.W Obj_TickCallbackAddr,Y  ;$04A007 |
    JSL.L AS_BeginAltInterpreter  ;$04A00A |
    JSL.L CODE_FL_03A4A4          ;$04A00E |
    JSL.L CODE_FL_03B6AE          ;$04A012 |
    BNE CODE_04A021               ;$04A016 |
    TYX                           ;$04A018 |
    DEC.W $7509,X                 ;$04A019 |
    BMI CODE_04A025               ;$04A01C |
    JMP.W CODE_JL_04830C          ;$04A01E |

CODE_04A021:
    JML.L CODE_JL_0490E8          ;$04A021 |

CODE_04A025:
    JML.L CODE_JL_0490B5          ;$04A025 |
    LDA.W #$005F                  ;$04A029 |
    JSL.L PlaySFX                 ;$04A02C |
    LDY.B $39                     ;$04A030 |
    LDA.W #$00A4                  ;$04A032 |
    STA.W Obj_Pose,Y              ;$04A035 |
    LDA.W #$006A                  ;$04A038 |
    JSL.L CODE_FL_0581A9          ;$04A03B |
    LDA.W #$A045                  ;$04A03F |
    STA.W Obj_TickCallbackAddr,Y  ;$04A042 |
    JSL.L CODE_FL_03B9DE          ;$04A045 |
    BNE CODE_04A056               ;$04A049 |
    LDA.W $368E,Y                 ;$04A04B |
    AND.W ButtonMap_P2Shield,Y    ;$04A04E |
    BEQ CODE_04A05A               ;$04A051 |
    JMP.W CODE_JL_04830C          ;$04A053 |

CODE_04A056:
    JML.L CODE_JL_0490E8          ;$04A056 |

CODE_04A05A:
    JML.L CODE_JL_0490B5          ;$04A05A |
    LDA.W #$0000                  ;$04A05E |
    STA.W $7509,Y                 ;$04A061 |
    LDA.W #$0007                  ;$04A064 |
    JSL.L CODE_FL_03987F          ;$04A067 |
    LDA.W #$005F                  ;$04A06B |
    JSL.L PlaySFX                 ;$04A06E |
    LDY.B $39                     ;$04A072 |
    LDA.W #$00A4                  ;$04A074 |
    STA.W Obj_Pose,Y              ;$04A077 |
    LDA.W #$0074                  ;$04A07A |
    JSL.L CODE_FL_0581A9          ;$04A07D |
    LDA.W #$A087                  ;$04A081 |
    STA.W Obj_TickCallbackAddr,Y  ;$04A084 |
    LDA.W $36FA,Y                 ;$04A087 |
    PHA                           ;$04A08A |
    LDX.W #$0000                  ;$04A08B |
    LDY.W #$0004                  ;$04A08E |
    JSL.L CODE_FL_03ADE4          ;$04A091 |
    PLA                           ;$04A095 |
    STA.W $36FA,Y                 ;$04A096 |
    JSL.L CODE_FL_03B6AE          ;$04A099 |
    BNE CODE_04A0A8               ;$04A09D |
    JSL.L CODE_FL_03CD01          ;$04A09F |
    BCS CODE_04A0AC               ;$04A0A3 |
    JMP.W CODE_JL_04830C          ;$04A0A5 |

CODE_04A0A8:
    JML.L CODE_JL_0490E8          ;$04A0A8 |

CODE_04A0AC:
    JML.L CODE_JL_0490B5          ;$04A0AC |
    LDA.W #$0004                  ;$04A0B0 |
    STA.W $7509,Y                 ;$04A0B3 |
    LDA.W #$0000                  ;$04A0B6 |
    STA.W $750D,Y                 ;$04A0B9 |
    LDA.W #$007E                  ;$04A0BC |
    JSL.L CODE_FL_0581A9          ;$04A0BF |
    JSL.L CODE_FL_058182          ;$04A0C3 |
    LDA.W #$19B7                  ;$04A0C7 |
    LDX.W #$00C4                  ;$04A0CA |
    JSL.L SetScriptPointer        ;$04A0CD |
    LDA.W #$A0D7                  ;$04A0D1 |
    STA.W Obj_TickCallbackAddr,Y  ;$04A0D4 |
    JSL.L AS_BeginAltInterpreter  ;$04A0D7 |
    BCS CODE_04A0EA               ;$04A0DB |
    JSL.L CODE_FL_03B9D0          ;$04A0DD |
    JSL.L CODE_FL_03CD30          ;$04A0E1 |
    BCS CODE_04A0EA               ;$04A0E5 |
    JMP.W CODE_JL_04830C          ;$04A0E7 |

CODE_04A0EA:
    LDX.W #$0001                  ;$04A0EA |
    LDA.W #$0002                  ;$04A0ED |
    JSL.L CODE_FL_039C7A          ;$04A0F0 |
    JSL.L CODE_FL_03CD1F          ;$04A0F4 |
    BCC CODE_04A100               ;$04A0F8 |
    LDX.W #$000C                  ;$04A0FA |
    JMP.W CODE_JP_049F55          ;$04A0FD |

CODE_04A100:
    JML.L CODE_JL_0490FD          ;$04A100 |
    LDA.W #$0004                  ;$04A104 |
    STA.W $7509,Y                 ;$04A107 |
    LDA.W #$0000                  ;$04A10A |
    STA.W $750D,Y                 ;$04A10D |
    LDA.W #$009E                  ;$04A110 |
    JSL.L CODE_FL_0581A9          ;$04A113 |
    LDA.W #$19D5                  ;$04A117 |
    LDX.W #$00C4                  ;$04A11A |
    JSL.L SetScriptPointer        ;$04A11D |
    LDA.W #$A127                  ;$04A121 |
    STA.W Obj_TickCallbackAddr,Y  ;$04A124 |
    JSL.L AS_BeginAltInterpreter  ;$04A127 |
    BCS CODE_04A13A               ;$04A12B |
    JSL.L CODE_FL_03B9D0          ;$04A12D |
    JSL.L CODE_FL_03CD30          ;$04A131 |
    BCS CODE_04A13A               ;$04A135 |
    JMP.W CODE_JL_04830C          ;$04A137 |

CODE_04A13A:
    LDX.W #$0001                  ;$04A13A |
    LDA.W #$0004                  ;$04A13D |
    JSL.L CODE_FL_039C7A          ;$04A140 |
    JSL.L CODE_FL_03CD1F          ;$04A144 |
    BCC CODE_04A150               ;$04A148 |
    LDX.W #$000E                  ;$04A14A |
    JMP.W CODE_JP_049F55          ;$04A14D |

CODE_04A150:
    JML.L CODE_JL_0490FD          ;$04A150 |
    LDA.W #$0001                  ;$04A154 |
    STA.W $7449,Y                 ;$04A157 |
    STA.W $7455,Y                 ;$04A15A |
    JSL.L CODE_FL_03ACDE          ;$04A15D |
    LDA.W #$00BE                  ;$04A161 |
    JSL.L CODE_FL_0581A9          ;$04A164 |
    LDA.W #$19FA                  ;$04A168 |
    LDX.W #$00C4                  ;$04A16B |
    JSL.L SetScriptPointer        ;$04A16E |
    LDA.W #$A178                  ;$04A172 |
    STA.W Obj_TickCallbackAddr,Y  ;$04A175 |
    JSL.L AS_BeginAltInterpreter  ;$04A178 |
    BCS CODE_04A189               ;$04A17C |
    JSL.L CODE_FL_03A4A4          ;$04A17E |
    JSL.L CODE_FL_03B420          ;$04A182 |
    JMP.W CODE_JL_04830C          ;$04A186 |

CODE_04A189:
    LDA.W #$0009                  ;$04A189 |
    JSL.L CODE_FL_03987F          ;$04A18C |
    LDA.W #$00A0                  ;$04A190 |
    STA.W Obj_Pose,Y              ;$04A193 |
    LDA.W #$0008                  ;$04A196 |
    STA.W $7509,Y                 ;$04A199 |
    TYX                           ;$04A19C |
    STZ.W $751D,X                 ;$04A19D |
    LDA.W #$A1A6                  ;$04A1A0 |
    STA.W Obj_TickCallbackAddr,Y  ;$04A1A3 |
    TYX                           ;$04A1A6 |
    DEC.W $7509,X                 ;$04A1A7 |
    BMI CODE_04A1AF               ;$04A1AA |
    JMP.W CODE_JL_04830C          ;$04A1AC |

CODE_04A1AF:
    JML.L CODE_JL_0490FD          ;$04A1AF |
    LDA.W #$007E                  ;$04A1B3 |
    JSL.L CODE_FL_0581A9          ;$04A1B6 |
    JSL.L CODE_FL_058182          ;$04A1BA |
    LDA.W #$19B7                  ;$04A1BE |
    LDX.W #$00C4                  ;$04A1C1 |
    JSL.L SetScriptPointer        ;$04A1C4 |
    LDA.W #$A1CE                  ;$04A1C8 |
    STA.W Obj_TickCallbackAddr,Y  ;$04A1CB |
    JSL.L AS_BeginAltInterpreter  ;$04A1CE |
    BCS CODE_04A1DB               ;$04A1D2 |
    JSL.L CODE_FL_03BA5E          ;$04A1D4 |
    JMP.W CODE_JL_04830C          ;$04A1D8 |

CODE_04A1DB:
    JMP.W CODE_JP_049EA3          ;$04A1DB |
    LDY.B $39                     ;$04A1DE |
    SEP #$20                      ;$04A1E0 |
    LDA.B #$04                    ;$04A1E2 |
    STA.W Obj_TickCallbackBank,Y  ;$04A1E4 |
    REP #$20                      ;$04A1E7 |
    JMP.W (DATA8_04A1EC,X)        ;$04A1E9 |

DATA8_04A1EC:
    db $26,$A2,$3A,$A2,$4E,$A2,$62,$A2;$04A1EC |
    db $76,$A2,$D8,$A2,$F4,$A2,$F7,$A2;$04A1F4 |
    db $16,$A3,$3F,$A3,$24,$A2,$24,$A2;$04A1FC |
    db $24,$A2,$0B,$88,$84,$87,$C3,$87;$04A204 |
    db $53,$A3,$69,$A3,$80,$A3,$D2,$8C;$04A20C |
    db $24,$A2,$24,$A2,$24,$A2,$24,$A2;$04A214 |
    db $F1,$A3,$24,$A2,$A4,$A2,$24,$A2;$04A21C |

CODE_04A224:
    BRA CODE_04A224               ;$04A224 |

CODE_JP_04A226:
    JSL.L CODE_FL_0482FD          ;$04A226 |
    LDX.W #$0000                  ;$04A22A |
    JSL.L CODE_FL_038DBA          ;$04A22D |
    LDA.W #$855A                  ;$04A231 |
    STA.W Obj_TickCallbackAddr,Y  ;$04A234 |
    JMP.W CODE_JP_04855A          ;$04A237 |
    JSL.L CODE_FL_0482FD          ;$04A23A |
    LDX.W #$0002                  ;$04A23E |
    JSL.L CODE_FL_038DBA          ;$04A241 |
    LDA.W #$859B                  ;$04A245 |
    STA.W Obj_TickCallbackAddr,Y  ;$04A248 |
    JMP.W CODE_JP_04859B          ;$04A24B |
    JSL.L CODE_FL_0482FD          ;$04A24E |
    LDX.W #$0004                  ;$04A252 |
    JSL.L CODE_FL_038DBA          ;$04A255 |
    LDA.W #$85D8                  ;$04A259 |
    STA.W Obj_TickCallbackAddr,Y  ;$04A25C |
    JMP.W CODE_JP_0485D8          ;$04A25F |
    JSL.L CODE_FL_0482FD          ;$04A262 |
    LDX.W #$0006                  ;$04A266 |
    JSL.L CODE_FL_038DBA          ;$04A269 |
    LDA.W #$863A                  ;$04A26D |
    STA.W Obj_TickCallbackAddr,Y  ;$04A270 |
    JMP.W CODE_JP_04863A          ;$04A273 |
    JSL.L CODE_FL_0482FD          ;$04A276 |
    LDA.W #$0025                  ;$04A27A |
    JSL.L PlaySFX                 ;$04A27D |
    LDY.B $39                     ;$04A281 |
    LDX.W #$0008                  ;$04A283 |
    JSL.L CODE_FL_038DBA          ;$04A286 |
    LDA.W #$0B5A                  ;$04A28A |
    LDX.W #$00C4                  ;$04A28D |
    JSL.L SetScriptPointer        ;$04A290 |
    LDA.W #$A29A                  ;$04A294 |
    STA.W Obj_TickCallbackAddr,Y  ;$04A297 |
    LDX.W #$005E                  ;$04A29A |
    JSL.L CODE_FL_039590          ;$04A29D |
    JMP.W CODE_JP_048619          ;$04A2A1 |
    LDX.W #$0034                  ;$04A2A4 |
    JSL.L CODE_FL_038DBA          ;$04A2A7 |
    LDA.W #$10DC                  ;$04A2AB |
    JSL.L CODE_FL_0581A9          ;$04A2AE |
    LDA.W #$0047                  ;$04A2B2 |
    JSL.L PlaySFX                 ;$04A2B5 |
    LDY.B $39                     ;$04A2B9 |
    JSL.L CODE_FL_03ACE9          ;$04A2BB |
    LDA.W #$004C                  ;$04A2BF |
    STA.W Obj_Pose,Y              ;$04A2C2 |
    LDA.W #$0B96                  ;$04A2C5 |
    LDX.W #$00C4                  ;$04A2C8 |
    JSL.L SetScriptPointer        ;$04A2CB |
    LDA.W #$8673                  ;$04A2CF |
    STA.W Obj_TickCallbackAddr,Y  ;$04A2D2 |
    JMP.W CODE_JP_048673          ;$04A2D5 |
    JSL.L CODE_FL_028E58          ;$04A2D8 |
    JSL.L CODE_FL_03F398          ;$04A2DC |
    BCC CODE_04A2F1               ;$04A2E0 |
    JSL.L CODE_FL_03ACE9          ;$04A2E2 |
    LDA.W $36EA,Y                 ;$04A2E6 |
    BEQ CODE_04A2EE               ;$04A2E9 |
    JMP.W CODE_JP_04A226          ;$04A2EB |

CODE_04A2EE:
    JMP.W CODE_JP_04A33F          ;$04A2EE |

CODE_04A2F1:
    JMP.W CODE_JP_04888E          ;$04A2F1 |
    JMP.W CODE_JP_048958          ;$04A2F4 |
    JSL.L CODE_FL_0482FD          ;$04A2F7 |
    LDX.W #$000E                  ;$04A2FB |
    JSL.L CODE_FL_038DBA          ;$04A2FE |
    LDA.W #$0020                  ;$04A302 |
    JSL.L CODE_FL_0581A9          ;$04A305 |
    JSL.L CODE_FL_03C2A9          ;$04A309 |
    LDA.W #$86E9                  ;$04A30D |
    STA.W Obj_TickCallbackAddr,Y  ;$04A310 |
    JMP.W CODE_JP_0486E9          ;$04A313 |
    JSL.L CODE_FL_0482FD          ;$04A316 |
    LDX.W #$0010                  ;$04A31A |
    JSL.L CODE_FL_038DBA          ;$04A31D |
    LDA.W #$0020                  ;$04A321 |
    JSL.L CODE_FL_0581A9          ;$04A324 |
    JSL.L CODE_FL_03C2A9          ;$04A328 |
    LDA.W #$0240                  ;$04A32C |
    STA.W $37A2,Y                 ;$04A32F |
    JSL.L CODE_FL_03AC95          ;$04A332 |
    LDA.W #$8745                  ;$04A336 |
    STA.W Obj_TickCallbackAddr,Y  ;$04A339 |
    JMP.W CODE_JP_048745          ;$04A33C |

CODE_JP_04A33F:
    JSL.L CODE_FL_0482FD          ;$04A33F |
    LDX.W #$0012                  ;$04A343 |
    JSL.L CODE_FL_038DBA          ;$04A346 |
    LDA.W #$8836                  ;$04A34A |
    STA.W Obj_TickCallbackAddr,Y  ;$04A34D |
    JMP.W CODE_JP_048836          ;$04A350 |
    LDX.W #$0020                  ;$04A353 |
    JSL.L CODE_FL_038DBA          ;$04A356 |
    LDA.W #$006E                  ;$04A35A |
    STA.W Obj_Pose,Y              ;$04A35D |
    LDA.W #$8CB2                  ;$04A360 |
    STA.W Obj_TickCallbackAddr,Y  ;$04A363 |
    JMP.W CODE_JP_048CB2          ;$04A366 |
    LDX.W #$0022                  ;$04A369 |
    JSL.L CODE_FL_038DBA          ;$04A36C |
    JSL.L CODE_FL_03C31C          ;$04A370 |
    LDA.W #$002D                  ;$04A374 |
    JSL.L PlaySFX                 ;$04A377 |
    LDY.B $39                     ;$04A37B |
    JMP.W CODE_JP_04A33F          ;$04A37D |

CODE_JP_04A380:
    LDX.W #$0024                  ;$04A380 |
    JSL.L CODE_FL_038DBA          ;$04A383 |
    LDA.W #$A38D                  ;$04A387 |
    STA.W Obj_TickCallbackAddr,Y  ;$04A38A |
    LDY.W #$0010                  ;$04A38D |
    JSL.L CODE_FL_03AE29          ;$04A390 |
    LDX.W #$000A                  ;$04A394 |
    LDA.W #$0008                  ;$04A397 |
    LDY.W #$FEC0                  ;$04A39A |
    JSL.L CODE_FL_03B307          ;$04A39D |
    JSL.L CODE_FL_03A4A4          ;$04A3A1 |
    JSL.L CODE_FL_03EDB6          ;$04A3A5 |
    JSL.L CODE_FL_03B420          ;$04A3A9 |
    JSL.L CODE_FL_039DC4          ;$04A3AD |
    JSR.W (DATA8_04A3C3,X)        ;$04A3B1 |
    JSL.L CODE_FL_03F5C3          ;$04A3B4 |
    JSL.L CODE_FL_03EE38          ;$04A3B8 |
    JSL.L CODE_FL_03EEC5          ;$04A3BC |
    JMP.W CODE_JL_04830C          ;$04A3C0 |

DATA8_04A3C3:
    db $C9,$A3,$C9,$A3,$EA,$A3    ;$04A3C3 |
    LDX.W #$116C                  ;$04A3C9 |
    JSL.L CODE_FL_03960B          ;$04A3CC |
    LDA.W $74CD,Y                 ;$04A3D0 |
    AND.W #$FF00                  ;$04A3D3 |
    CMP.W #$0200                  ;$04A3D6 |
    BNE CODE_04A3E9               ;$04A3D9 |
    LDA.W $7AC1                   ;$04A3DB |
    BEQ CODE_04A3E9               ;$04A3DE |
    LDA.W #$003F                  ;$04A3E0 |
    JSL.L PlaySFX                 ;$04A3E3 |
    LDY.B $39                     ;$04A3E7 |

CODE_04A3E9:
    RTS                           ;$04A3E9 |
    LDA.W #$006E                  ;$04A3EA |
    STA.W Obj_Pose,Y              ;$04A3ED |
    RTS                           ;$04A3F0 |
    LDX.W #$0030                  ;$04A3F1 |
    JSL.L CODE_FL_038DBA          ;$04A3F4 |
    JSL.L CODE_FL_03C691          ;$04A3F8 |

CODE_JP_04A3FC:
    JMP.W (DATA8_04A3FF,X)        ;$04A3FC |

DATA8_04A3FF:
    db $0B,$A4,$2C,$A4,$69,$A4,$99,$A4;$04A3FF |
    db $78,$A5,$4D,$A6            ;$04A407 |
    LDA.W #$1C75                  ;$04A40B |
    LDX.W #$00C4                  ;$04A40E |
    JSL.L SetScriptPointer        ;$04A411 |
    LDA.W #$A41B                  ;$04A415 |
    STA.W Obj_TickCallbackAddr,Y  ;$04A418 |
    JSL.L AS_BeginAltInterpreter  ;$04A41B |
    BCS CODE_04A428               ;$04A41F |
    JSL.L CODE_FL_03BB6F          ;$04A421 |
    JMP.W CODE_JL_04830C          ;$04A425 |

CODE_04A428:
    JML.L CODE_JL_0490FD          ;$04A428 |
    LDA.W #$00FC                  ;$04A42C |
    JSL.L CODE_FL_0581A9          ;$04A42F |
    LDA.W #$1D1D                  ;$04A433 |
    LDX.W #$00C4                  ;$04A436 |
    JSL.L SetScriptPointer        ;$04A439 |
    LDA.W #$A443                  ;$04A43D |
    STA.W Obj_TickCallbackAddr,Y  ;$04A440 |
    JSL.L AS_BeginAltInterpreter  ;$04A443 |
    BCS CODE_04A450               ;$04A447 |
    JSL.L CODE_FL_03B9D0          ;$04A449 |
    JMP.W CODE_JL_04830C          ;$04A44D |

CODE_04A450:
    LDA.W ButtonMap_P2Shield,Y    ;$04A450 |
    LDX.W #$0003                  ;$04A453 |
    LDY.W #$001E                  ;$04A456 |
    JSL.L CODE_FL_03EC54          ;$04A459 |
    BCS CODE_04A463               ;$04A45D |
    JML.L CODE_JL_0490FD          ;$04A45F |

CODE_04A463:
    LDX.W #$0002                  ;$04A463 |
    JMP.W CODE_JP_04A3FC          ;$04A466 |
    LDA.W #$0132                  ;$04A469 |
    JSL.L CODE_FL_0581A9          ;$04A46C |
    LDA.W #$1D48                  ;$04A470 |
    LDX.W #$00C4                  ;$04A473 |
    JSL.L SetScriptPointer        ;$04A476 |
    LDA.W #$A480                  ;$04A47A |
    STA.W Obj_TickCallbackAddr,Y  ;$04A47D |
    JSL.L AS_BeginAltInterpreter  ;$04A480 |
    BCS CODE_04A495               ;$04A484 |
    JSL.L CODE_FL_03BA0E          ;$04A486 |
    BEQ CODE_04A48E               ;$04A48A |
    BPL CODE_04A491               ;$04A48C |

CODE_04A48E:
    JMP.W CODE_JL_04830C          ;$04A48E |

CODE_04A491:
    JML.L CODE_JL_0490E8          ;$04A491 |

CODE_04A495:
    JML.L CODE_JL_0490FD          ;$04A495 |
    LDA.W #$0001                  ;$04A499 |
    STA.W $7441,Y                 ;$04A49C |
    STA.W $7449,Y                 ;$04A49F |
    STA.W $740B,Y                 ;$04A4A2 |
    LDA.W #$0004                  ;$04A4A5 |
    STA.W $747D,Y                 ;$04A4A8 |
    LDA.W #$1D88                  ;$04A4AB |
    LDX.W #$00C4                  ;$04A4AE |
    JSL.L SetScriptPointer        ;$04A4B1 |
    LDA.W #$A4BB                  ;$04A4B5 |
    STA.W Obj_TickCallbackAddr,Y  ;$04A4B8 |
    JSL.L AS_BeginAltInterpreter  ;$04A4BB |
    BCS CODE_04A4C8               ;$04A4BF |
    JSL.L CODE_FL_03B9C2          ;$04A4C1 |
    JMP.W CODE_JL_04830C          ;$04A4C5 |

CODE_04A4C8:
    LDA.W #$0005                  ;$04A4C8 |
    STA.W $747D,Y                 ;$04A4CB |
    LDA.W #$1D9C                  ;$04A4CE |
    LDX.W #$00C4                  ;$04A4D1 |
    JSL.L SetScriptPointer        ;$04A4D4 |
    LDA.W #$A4FA                  ;$04A4D8 |
    STA.W Obj_TickCallbackAddr,Y  ;$04A4DB |
    LDA.W #$0001                  ;$04A4DE |
    STA.W $74E5,Y                 ;$04A4E1 |
    LDA.W #$0000                  ;$04A4E4 |
    STA.W $74F9,Y                 ;$04A4E7 |
    STA.W $74ED,Y                 ;$04A4EA |
    LDA.W #$0004                  ;$04A4ED |
    LDY.W #$9126                  ;$04A4F0 |
    LDX.W #$FFFF                  ;$04A4F3 |
    JML.L CODE_JL_03BDFA          ;$04A4F6 |
    LDA.W $7479,Y                 ;$04A4FA |
    BEQ CODE_04A50E               ;$04A4FD |
    JSL.L AS_BeginAltInterpreter  ;$04A4FF |
    JSL.L CODE_FL_03B9C2          ;$04A503 |
    JSL.L CODE_FL_03CD4E          ;$04A507 |
    JMP.W CODE_JL_04830C          ;$04A50B |

CODE_04A50E:
    LDA.W #$009C                  ;$04A50E |
    STA.W Obj_Pose,Y              ;$04A511 |
    LDA.W #$A539                  ;$04A514 |
    STA.W Obj_TickCallbackAddr,Y  ;$04A517 |
    LDA.W #$0006                  ;$04A51A |
    STA.W $747D,Y                 ;$04A51D |
    LDA.W #$0001                  ;$04A520 |
    STA.W $74E5,Y                 ;$04A523 |
    LDA.W #$0000                  ;$04A526 |
    STA.W $74F9,Y                 ;$04A529 |
    LDA.W #$0004                  ;$04A52C |
    LDY.W #$9126                  ;$04A52F |
    LDX.W #$FFFF                  ;$04A532 |
    JML.L CODE_JL_03BDFA          ;$04A535 |
    JSL.L CODE_FL_03AC54          ;$04A539 |
    BCC CODE_04A53F               ;$04A53D |

CODE_04A53F:
    JSL.L CODE_FL_03BD44          ;$04A53F |
    BCS CODE_04A54C               ;$04A543 |
    JSL.L CODE_FL_03B9C2          ;$04A545 |
    JMP.W CODE_JL_04830C          ;$04A549 |

CODE_04A54C:
    LDA.W #$0007                  ;$04A54C |
    JSL.L CODE_FL_03CCE1          ;$04A54F |
    LDA.W #$1DA4                  ;$04A553 |
    LDX.W #$00C4                  ;$04A556 |
    JSL.L SetScriptPointer        ;$04A559 |
    LDA.W #$A563                  ;$04A55D |
    STA.W Obj_TickCallbackAddr,Y  ;$04A560 |
    JSL.L AS_BeginAltInterpreter  ;$04A563 |
    BCS CODE_04A574               ;$04A567 |
    JSL.L CODE_FL_03B9C2          ;$04A569 |
    JSL.L CODE_FL_03CD4E          ;$04A56D |
    JMP.W CODE_JL_04830C          ;$04A571 |

CODE_04A574:
    JML.L CODE_JL_0490FD          ;$04A574 |
    LDA.W #$001E                  ;$04A578 |
    STA.W $7509,Y                 ;$04A57B |
    LDA.W #$1DB3                  ;$04A57E |
    LDX.W #$00C4                  ;$04A581 |
    JSL.L SetScriptPointer        ;$04A584 |
    LDA.W #$A5A0                  ;$04A588 |
    STA.W Obj_TickCallbackAddr,Y  ;$04A58B |
    LDA.W #$0000                  ;$04A58E |
    STA.B WorkRAM_Start           ;$04A591 |
    LDA.W #$0000                  ;$04A593 |
    LDX.W #$0000                  ;$04A596 |
    LDY.W #$0000                  ;$04A599 |
    JSL.L CODE_FL_038016          ;$04A59C |
    TYX                           ;$04A5A0 |
    DEC.W $7509,X                 ;$04A5A1 |
    BMI CODE_04A5D2               ;$04A5A4 |
    JSL.L CODE_FL_03BD37          ;$04A5A6 |
    BCC CODE_04A5B7               ;$04A5AA |
    JSL.L AS_BeginAltInterpreter  ;$04A5AC |
    JSL.L CODE_FL_03BB6F          ;$04A5B0 |
    JMP.W CODE_JL_04830C          ;$04A5B4 |

CODE_04A5B7:
    JSL.L CODE_FL_0397D1          ;$04A5B7 |
    LDA.W #$0000                  ;$04A5BB |
    JSL.L PlaySFX                 ;$04A5BE |
    LDY.B $39                     ;$04A5C2 |
    JSL.L CODE_FL_03D6F9          ;$04A5C4 |
    JSL.L CODE_FL_03AD32          ;$04A5C8 |
    LDX.W #$0000                  ;$04A5CC |
    JMP.W CODE_JP_04A3FC          ;$04A5CF |

CODE_04A5D2:
    JSL.L CODE_FL_0397D1          ;$04A5D2 |
    JSL.L CODE_FL_03AD32          ;$04A5D6 |
    LDA.W #$0001                  ;$04A5DA |
    STA.W $754D,Y                 ;$04A5DD |
    LDA.W #$0000                  ;$04A5E0 |
    LDX.W #$88D0                  ;$04A5E3 |
    JSL.L CODE_FL_03D6A0          ;$04A5E6 |
    LDA.W #$0090                  ;$04A5EA |
    STA.W Obj_Pose,Y              ;$04A5ED |
    LDA.W #$A5F6                  ;$04A5F0 |
    STA.W Obj_TickCallbackAddr,Y  ;$04A5F3 |
    TYX                           ;$04A5F6 |
    DEC.W $754D,X                 ;$04A5F7 |
    BNE CODE_04A60B               ;$04A5FA |
    LDA.W #$000E                  ;$04A5FC |
    STA.W $754D,X                 ;$04A5FF |
    LDA.W #$006A                  ;$04A602 |
    JSL.L PlaySFX                 ;$04A605 |
    LDY.B $39                     ;$04A609 |

CODE_04A60B:
    JSL.L CODE_FL_03AC54          ;$04A60B |
    JSL.L CODE_FL_03BD37          ;$04A60F |
    BCC CODE_04A61C               ;$04A613 |
    JSL.L CODE_FL_03B9C2          ;$04A615 |
    JMP.W CODE_JL_04830C          ;$04A619 |

CODE_04A61C:
    LDA.W #$0000                  ;$04A61C |
    LDX.W #$001F                  ;$04A61F |
    JSL.L CODE_FL_009AEB          ;$04A622 |
    LDA.W $36FA,Y                 ;$04A626 |
    STA.W $7657,Y                 ;$04A629 |
    LDA.W #$1DD3                  ;$04A62C |
    LDX.W #$00C4                  ;$04A62F |
    JSL.L SetScriptPointer        ;$04A632 |
    LDA.W #$A63C                  ;$04A636 |
    STA.W Obj_TickCallbackAddr,Y  ;$04A639 |
    JSL.L AS_BeginAltInterpreter  ;$04A63C |
    BCS CODE_04A649               ;$04A640 |
    JSL.L CODE_FL_03B9C2          ;$04A642 |
    JMP.W CODE_JL_04830C          ;$04A646 |

CODE_04A649:
    JML.L CODE_JL_0490FD          ;$04A649 |
    LDA.W #$1DF7                  ;$04A64D |
    LDX.W #$00C4                  ;$04A650 |
    JSL.L SetScriptPointer        ;$04A653 |
    LDA.W #$A65D                  ;$04A657 |
    STA.W Obj_TickCallbackAddr,Y  ;$04A65A |
    JSL.L AS_BeginAltInterpreter  ;$04A65D |
    BCS CODE_04A66A               ;$04A661 |
    JSL.L CODE_FL_03BA5E          ;$04A663 |
    JMP.W CODE_JL_04830C          ;$04A667 |

CODE_04A66A:
    JMP.W CODE_JP_04A380          ;$04A66A |
    LDY.B $39                     ;$04A66D |
    SEP #$20                      ;$04A66F |
    LDA.B #$04                    ;$04A671 |
    STA.W Obj_TickCallbackBank,Y  ;$04A673 |
    REP #$20                      ;$04A676 |
    JMP.W (DATA8_04A67B,X)        ;$04A678 |

DATA8_04A67B:
    db $B5,$A6,$C9,$A6,$DD,$A6,$F1,$A6;$04A67B |
    db $05,$A7,$67,$A7,$83,$A7,$86,$A7;$04A683 |
    db $A5,$A7,$CE,$A7,$80,$A8,$03,$A9;$04A68B |
    db $B3,$A6,$0B,$88,$84,$87,$C3,$87;$04A693 |
    db $E2,$A7,$F8,$A7,$0F,$A8,$D2,$8C;$04A69B |
    db $B3,$A6,$B3,$A6,$B3,$A6,$B3,$A6;$04A6A3 |
    db $47,$A9,$B3,$A6,$33,$A7,$B3,$A6;$04A6AB |

CODE_04A6B3:
    BRA CODE_04A6B3               ;$04A6B3 |

CODE_JP_04A6B5:
    JSL.L CODE_FL_0482FD          ;$04A6B5 |
    LDX.W #$0000                  ;$04A6B9 |
    JSL.L CODE_FL_038DBA          ;$04A6BC |
    LDA.W #$855A                  ;$04A6C0 |
    STA.W Obj_TickCallbackAddr,Y  ;$04A6C3 |
    JMP.W CODE_JP_04855A          ;$04A6C6 |
    JSL.L CODE_FL_0482FD          ;$04A6C9 |
    LDX.W #$0002                  ;$04A6CD |
    JSL.L CODE_FL_038DBA          ;$04A6D0 |
    LDA.W #$859B                  ;$04A6D4 |
    STA.W Obj_TickCallbackAddr,Y  ;$04A6D7 |
    JMP.W CODE_JP_04859B          ;$04A6DA |
    JSL.L CODE_FL_0482FD          ;$04A6DD |
    LDX.W #$0004                  ;$04A6E1 |
    JSL.L CODE_FL_038DBA          ;$04A6E4 |
    LDA.W #$85D8                  ;$04A6E8 |
    STA.W Obj_TickCallbackAddr,Y  ;$04A6EB |
    JMP.W CODE_JP_0485D8          ;$04A6EE |
    JSL.L CODE_FL_0482FD          ;$04A6F1 |
    LDX.W #$0006                  ;$04A6F5 |
    JSL.L CODE_FL_038DBA          ;$04A6F8 |
    LDA.W #$863A                  ;$04A6FC |
    STA.W Obj_TickCallbackAddr,Y  ;$04A6FF |
    JMP.W CODE_JP_04863A          ;$04A702 |
    JSL.L CODE_FL_0482FD          ;$04A705 |
    LDA.W #$0025                  ;$04A709 |
    JSL.L PlaySFX                 ;$04A70C |
    LDY.B $39                     ;$04A710 |
    LDX.W #$0008                  ;$04A712 |
    JSL.L CODE_FL_038DBA          ;$04A715 |
    LDA.W #$0B5A                  ;$04A719 |
    LDX.W #$00C4                  ;$04A71C |
    JSL.L SetScriptPointer        ;$04A71F |
    LDA.W #$A729                  ;$04A723 |
    STA.W Obj_TickCallbackAddr,Y  ;$04A726 |
    LDX.W #$005E                  ;$04A729 |
    JSL.L CODE_FL_039590          ;$04A72C |
    JMP.W CODE_JP_048619          ;$04A730 |
    LDX.W #$0034                  ;$04A733 |
    JSL.L CODE_FL_038DBA          ;$04A736 |
    LDA.W #$10F4                  ;$04A73A |
    JSL.L CODE_FL_0581A9          ;$04A73D |
    LDA.W #$0047                  ;$04A741 |
    JSL.L PlaySFX                 ;$04A744 |
    LDY.B $39                     ;$04A748 |
    JSL.L CODE_FL_03ACE9          ;$04A74A |
    LDA.W #$004C                  ;$04A74E |
    STA.W Obj_Pose,Y              ;$04A751 |
    LDA.W #$0B96                  ;$04A754 |
    LDX.W #$00C4                  ;$04A757 |
    JSL.L SetScriptPointer        ;$04A75A |
    LDA.W #$8673                  ;$04A75E |
    STA.W Obj_TickCallbackAddr,Y  ;$04A761 |
    JMP.W CODE_JP_048673          ;$04A764 |
    JSL.L CODE_FL_028E58          ;$04A767 |
    JSL.L CODE_FL_03F398          ;$04A76B |
    BCC CODE_04A780               ;$04A76F |
    JSL.L CODE_FL_03ACE9          ;$04A771 |
    LDA.W $36EA,Y                 ;$04A775 |
    BEQ CODE_04A77D               ;$04A778 |
    JMP.W CODE_JP_04A6B5          ;$04A77A |

CODE_04A77D:
    JMP.W CODE_JP_04A7CE          ;$04A77D |

CODE_04A780:
    JMP.W CODE_JP_04888E          ;$04A780 |
    JMP.W CODE_JP_048958          ;$04A783 |
    JSL.L CODE_FL_0482FD          ;$04A786 |
    LDX.W #$000E                  ;$04A78A |
    JSL.L CODE_FL_038DBA          ;$04A78D |
    LDA.W #$0020                  ;$04A791 |
    JSL.L CODE_FL_0581A9          ;$04A794 |
    JSL.L CODE_FL_03C2A9          ;$04A798 |
    LDA.W #$86E9                  ;$04A79C |
    STA.W Obj_TickCallbackAddr,Y  ;$04A79F |
    JMP.W CODE_JP_0486E9          ;$04A7A2 |
    JSL.L CODE_FL_0482FD          ;$04A7A5 |
    LDX.W #$0010                  ;$04A7A9 |
    JSL.L CODE_FL_038DBA          ;$04A7AC |
    LDA.W #$0020                  ;$04A7B0 |
    JSL.L CODE_FL_0581A9          ;$04A7B3 |
    JSL.L CODE_FL_03C2A9          ;$04A7B7 |
    LDA.W #$0300                  ;$04A7BB |
    STA.W $37A2,Y                 ;$04A7BE |
    JSL.L CODE_FL_03AC95          ;$04A7C1 |
    LDA.W #$8745                  ;$04A7C5 |
    STA.W Obj_TickCallbackAddr,Y  ;$04A7C8 |
    JMP.W CODE_JP_048745          ;$04A7CB |

CODE_JP_04A7CE:
    JSL.L CODE_FL_0482FD          ;$04A7CE |
    LDX.W #$0012                  ;$04A7D2 |
    JSL.L CODE_FL_038DBA          ;$04A7D5 |
    LDA.W #$8836                  ;$04A7D9 |
    STA.W Obj_TickCallbackAddr,Y  ;$04A7DC |
    JMP.W CODE_JP_048836          ;$04A7DF |
    LDX.W #$0020                  ;$04A7E2 |
    JSL.L CODE_FL_038DBA          ;$04A7E5 |
    LDA.W #$006E                  ;$04A7E9 |
    STA.W Obj_Pose,Y              ;$04A7EC |
    LDA.W #$8CB2                  ;$04A7EF |
    STA.W Obj_TickCallbackAddr,Y  ;$04A7F2 |
    JMP.W CODE_JP_048CB2          ;$04A7F5 |
    LDX.W #$0022                  ;$04A7F8 |
    JSL.L CODE_FL_038DBA          ;$04A7FB |
    JSL.L CODE_FL_03C31C          ;$04A7FF |
    LDA.W #$002D                  ;$04A803 |
    JSL.L PlaySFX                 ;$04A806 |
    LDY.B $39                     ;$04A80A |
    JMP.W CODE_JP_04A7CE          ;$04A80C |

CODE_JP_04A80F:
    LDX.W #$0024                  ;$04A80F |
    JSL.L CODE_FL_038DBA          ;$04A812 |
    LDA.W #$A81C                  ;$04A816 |
    STA.W Obj_TickCallbackAddr,Y  ;$04A819 |
    LDY.W #$0010                  ;$04A81C |
    JSL.L CODE_FL_03AE29          ;$04A81F |
    LDX.W #$000A                  ;$04A823 |
    LDA.W #$0008                  ;$04A826 |
    LDY.W #$FEB0                  ;$04A829 |
    JSL.L CODE_FL_03B307          ;$04A82C |
    JSL.L CODE_FL_03A4A4          ;$04A830 |
    JSL.L CODE_FL_03EDB6          ;$04A834 |
    JSL.L CODE_FL_03B420          ;$04A838 |
    JSL.L CODE_FL_039DC4          ;$04A83C |
    JSR.W (DATA8_04A852,X)        ;$04A840 |
    JSL.L CODE_FL_03F5C3          ;$04A843 |
    JSL.L CODE_FL_03EE38          ;$04A847 |
    JSL.L CODE_FL_03EEC5          ;$04A84B |
    JMP.W CODE_JL_04830C          ;$04A84F |

DATA8_04A852:
    db $58,$A8,$58,$A8,$79,$A8    ;$04A852 |
    LDX.W #$11C0                  ;$04A858 |
    JSL.L CODE_FL_03960B          ;$04A85B |
    LDA.W $74CD,Y                 ;$04A85F |
    AND.W #$FF00                  ;$04A862 |
    CMP.W #$0200                  ;$04A865 |
    BNE CODE_04A878               ;$04A868 |
    LDA.W $7AC1                   ;$04A86A |
    BEQ CODE_04A878               ;$04A86D |
    LDA.W #$003F                  ;$04A86F |
    JSL.L PlaySFX                 ;$04A872 |
    LDY.B $39                     ;$04A876 |

CODE_04A878:
    RTS                           ;$04A878 |
    LDA.W #$006E                  ;$04A879 |
    STA.W Obj_Pose,Y              ;$04A87C |
    RTS                           ;$04A87F |
    LDX.W #$0014                  ;$04A880 |
    JSL.L CODE_FL_038DBA          ;$04A883 |
    LDA.W #$009C                  ;$04A887 |
    STA.W Obj_Pose,Y              ;$04A88A |
    LDA.W #$0008                  ;$04A88D |
    STA.W Obj_VAR2,Y              ;$04A890 |
    LDX.W $76C7,Y                 ;$04A893 |
    LDA.L DATA8_028756,X          ;$04A896 |
    BNE CODE_04A89F               ;$04A89A |
    LDA.W Obj_VAR1,Y              ;$04A89C |

CODE_04A89F:
    STA.W $36FA,Y                 ;$04A89F |
    LDA.W #$A8A8                  ;$04A8A2 |
    STA.W Obj_TickCallbackAddr,Y  ;$04A8A5 |
    TYX                           ;$04A8A8 |
    DEC.W Obj_VAR2,X              ;$04A8A9 |
    BEQ CODE_04A8B5               ;$04A8AC |
    JSL.L CODE_FL_03B6AE          ;$04A8AE |
    JMP.W CODE_JL_04830C          ;$04A8B2 |

CODE_04A8B5:
    LDA.W #$0094                  ;$04A8B5 |
    STA.W Obj_Pose,Y              ;$04A8B8 |
    LDA.W #$F600                  ;$04A8BB |
    STA.W Obj_YSpeed,Y            ;$04A8BE |
    LDA.W #$0200                  ;$04A8C1 |
    STA.W $37A2,Y                 ;$04A8C4 |
    JSL.L CODE_FL_03ACA8          ;$04A8C7 |
    LDA.W #$A8DA                  ;$04A8CB |
    STA.W Obj_TickCallbackAddr,Y  ;$04A8CE |
    LDA.W #$002D                  ;$04A8D1 |
    JSL.L PlaySFX                 ;$04A8D4 |
    LDY.B $39                     ;$04A8D8 |
    LDA.W Obj_YSpeed,Y            ;$04A8DA |
    BPL CODE_04A900               ;$04A8DD |
    LDA.W $36FA,Y                 ;$04A8DF |
    PHA                           ;$04A8E2 |
    LDX.W #$0006                  ;$04A8E3 |
    LDY.W #$0004                  ;$04A8E6 |
    JSL.L CODE_FL_03ADE4          ;$04A8E9 |
    PLA                           ;$04A8ED |
    STA.W $36FA,Y                 ;$04A8EE |
    JSL.L CODE_FL_03B712          ;$04A8F1 |
    JSL.L CODE_FL_03EE38          ;$04A8F5 |
    JSL.L CODE_FL_03EEC5          ;$04A8F9 |
    JMP.W CODE_JL_04830C          ;$04A8FD |

CODE_04A900:
    JMP.W CODE_JP_04A7CE          ;$04A900 |
    LDX.W #$0016                  ;$04A903 |
    JSL.L CODE_FL_038DBA          ;$04A906 |
    LDA.W #$009C                  ;$04A90A |
    STA.W Obj_Pose,Y              ;$04A90D |
    LDA.W #$A916                  ;$04A910 |
    STA.W Obj_TickCallbackAddr,Y  ;$04A913 |
    JSL.L CODE_FL_03C5C0          ;$04A916 |
    JSL.L CODE_FL_03A4A4          ;$04A91A |
    JSL.L CODE_FL_03B420          ;$04A91E |
    BCC CODE_04A93A               ;$04A922 |
    JSL.L CODE_FL_03EE38          ;$04A924 |
    JSL.L CODE_FL_03B731          ;$04A928 |
    BCC CODE_04A93A               ;$04A92C |
    CPX.W #$0000                  ;$04A92E |
    BEQ CODE_04A93E               ;$04A931 |
    JSL.L CODE_FL_03EEC5          ;$04A933 |
    JMP.W CODE_JL_04830C          ;$04A937 |

CODE_04A93A:
    JML.L CODE_JL_049098          ;$04A93A |

CODE_04A93E:
    LDA.W #$A880                  ;$04A93E |
    STA.W Obj_TickCallbackAddr,Y  ;$04A941 |
    JMP.W CODE_JL_04836E          ;$04A944 |
    LDX.W #$0030                  ;$04A947 |
    JSL.L CODE_FL_038DBA          ;$04A94A |
    JSL.L CODE_FL_03C726          ;$04A94E |
    JMP.W (DATA8_04A955,X)        ;$04A952 |

DATA8_04A955:
    db $61,$A9,$10,$AA,$38,$AA,$E6,$AA;$04A955 |
    db $35,$AC,$E6,$AD            ;$04A95D |
    LDA.W #$0006                  ;$04A961 |
    STA.W $7509,Y                 ;$04A964 |
    LDA.W #$0086                  ;$04A967 |
    STA.W Obj_Pose,Y              ;$04A96A |
    LDA.W #$A973                  ;$04A96D |
    STA.W Obj_TickCallbackAddr,Y  ;$04A970 |
    TYX                           ;$04A973 |
    DEC.W $7509,X                 ;$04A974 |
    BMI CODE_04A9B2               ;$04A977 |
    LDA.W $368E,Y                 ;$04A979 |
    AND.W ButtonMap_P2Shield,Y    ;$04A97C |
    BEQ CODE_04A988               ;$04A97F |
    JSL.L CODE_FL_03BB6F          ;$04A981 |
    JMP.W CODE_JL_04830C          ;$04A985 |

CODE_04A988:
    LDA.W #$24A6                  ;$04A988 |
    LDX.W #$00C4                  ;$04A98B |
    JSL.L SetScriptPointer        ;$04A98E |
    LDA.W #$A998                  ;$04A992 |
    STA.W Obj_TickCallbackAddr,Y  ;$04A995 |
    JSL.L AS_BeginAltInterpreter  ;$04A998 |
    BCS CODE_04A9AE               ;$04A99C |
    JSL.L CODE_FL_03BB6F          ;$04A99E |
    LDA.W Obj_VAR4,Y              ;$04A9A2 |
    BEQ CODE_04A9AB               ;$04A9A5 |
    JML.L CODE_JL_049198          ;$04A9A7 |

CODE_04A9AB:
    JMP.W CODE_JL_04830C          ;$04A9AB |

CODE_04A9AE:
    JML.L CODE_JL_0490FD          ;$04A9AE |

CODE_04A9B2:
    LDA.W #$01BA                  ;$04A9B2 |
    JSL.L CODE_FL_0581A9          ;$04A9B5 |
    LDA.W #$0000                  ;$04A9B9 |
    STA.W Obj_VAR4,Y              ;$04A9BC |
    LDA.W #$24CA                  ;$04A9BF |
    LDX.W #$00C4                  ;$04A9C2 |
    JSL.L SetScriptPointer        ;$04A9C5 |
    LDA.W #$A9CF                  ;$04A9C9 |
    STA.W Obj_TickCallbackAddr,Y  ;$04A9CC |
    JSL.L AS_BeginAltInterpreter  ;$04A9CF |
    BCS CODE_04A9E2               ;$04A9D3 |
    JSL.L CODE_FL_03CE0C          ;$04A9D5 |
    BCS CODE_04A9E6               ;$04A9D9 |
    JSL.L CODE_FL_03BB6F          ;$04A9DB |
    JMP.W CODE_JL_04830C          ;$04A9DF |

CODE_04A9E2:
    JML.L CODE_JL_0490FD          ;$04A9E2 |

CODE_04A9E6:
    LDA.W #$24E5                  ;$04A9E6 |
    LDX.W #$00C4                  ;$04A9E9 |
    JSL.L SetScriptPointer        ;$04A9EC |
    LDA.W #$A9F6                  ;$04A9F0 |
    STA.W Obj_TickCallbackAddr,Y  ;$04A9F3 |
    JSL.L AS_BeginAltInterpreter  ;$04A9F6 |
    BCS CODE_04AA0C               ;$04A9FA |
    JSL.L CODE_FL_03BB6F          ;$04A9FC |
    LDA.W Obj_VAR4,Y              ;$04AA00 |
    BEQ CODE_04AA09               ;$04AA03 |
    JML.L CODE_JL_049198          ;$04AA05 |

CODE_04AA09:
    JMP.W CODE_JL_04830C          ;$04AA09 |

CODE_04AA0C:
    JML.L CODE_JL_0490FD          ;$04AA0C |

CODE_JP_04AA10:
    LDA.W #$01D0                  ;$04AA10 |
    JSL.L CODE_FL_0581A9          ;$04AA13 |
    LDA.W #$254D                  ;$04AA17 |
    LDX.W #$00C4                  ;$04AA1A |
    JSL.L SetScriptPointer        ;$04AA1D |
    LDA.W #$AA27                  ;$04AA21 |
    STA.W Obj_TickCallbackAddr,Y  ;$04AA24 |
    JSL.L AS_BeginAltInterpreter  ;$04AA27 |
    BCS CODE_04AA34               ;$04AA2B |
    JSL.L CODE_FL_03B9D0          ;$04AA2D |
    JMP.W CODE_JL_04830C          ;$04AA31 |

CODE_04AA34:
    JML.L CODE_JL_0490FD          ;$04AA34 |
    LDA.W #$0218                  ;$04AA38 |
    JSL.L CODE_FL_0581A9          ;$04AA3B |
    LDA.W #$0400                  ;$04AA3F |
    STA.W Obj_YSpeed,Y            ;$04AA42 |
    LDA.W #$0300                  ;$04AA45 |
    STA.W $37A2,Y                 ;$04AA48 |
    JSL.L CODE_FL_03AC95          ;$04AA4B |
    LDA.W #$258A                  ;$04AA4F |
    LDX.W #$00C4                  ;$04AA52 |
    JSL.L SetScriptPointer        ;$04AA55 |
    LDA.W #$AA5F                  ;$04AA59 |
    STA.W Obj_TickCallbackAddr,Y  ;$04AA5C |
    JSL.L CODE_FL_03CE2D          ;$04AA5F |
    BCC CODE_04AA68               ;$04AA63 |
    JMP.W CODE_JP_04AA8F          ;$04AA65 |

CODE_04AA68:
    JSL.L AS_BeginAltInterpreter  ;$04AA68 |
    BCS CODE_04AA7D               ;$04AA6C |
    JSL.L CODE_FL_03BC28          ;$04AA6E |
    BEQ CODE_04AA76               ;$04AA72 |
    BPL CODE_04AA81               ;$04AA74 |

CODE_04AA76:
    JSL.L CODE_FL_03EF71          ;$04AA76 |
    JMP.W CODE_JL_04830C          ;$04AA7A |

CODE_04AA7D:
    JML.L CODE_JL_0490FD          ;$04AA7D |

CODE_04AA81:
    LDA.W #$0100                  ;$04AA81 |
    STA.W $37A2,Y                 ;$04AA84 |
    JSL.L CODE_FL_03AC95          ;$04AA87 |
    JML.L CODE_JL_0490E8          ;$04AA8B |

CODE_JP_04AA8F:
    JSL.L CODE_FL_03ACDE          ;$04AA8F |
    JSL.L CODE_FL_03AD1A          ;$04AA93 |
    JSL.L CODE_FL_03AD32          ;$04AA97 |
    LDA.W #$FB00                  ;$04AA9B |
    STA.W Obj_YSpeed,Y            ;$04AA9E |
    LDA.W #$25A3                  ;$04AAA1 |
    LDX.W #$00C4                  ;$04AAA4 |
    JSL.L SetScriptPointer        ;$04AAA7 |
    LDA.W #$AAB1                  ;$04AAAB |
    STA.W Obj_TickCallbackAddr,Y  ;$04AAAE |
    JSL.L AS_BeginAltInterpreter  ;$04AAB1 |
    BCS CODE_04AAD1               ;$04AAB5 |
    LDX.W #$0000                  ;$04AAB7 |
    LDY.W #$0004                  ;$04AABA |
    JSL.L CODE_FL_03ADD1          ;$04AABD |
    JSL.L CODE_FL_03B420          ;$04AAC1 |
    BEQ CODE_04AAC9               ;$04AAC5 |
    BPL CODE_04AAD9               ;$04AAC7 |

CODE_04AAC9:
    LDA.W #$0008                  ;$04AAC9 |
    BCS CODE_04AADC               ;$04AACC |
    JMP.W CODE_JL_04830C          ;$04AACE |

CODE_04AAD1:
    JSL.L CODE_FL_03BD4F          ;$04AAD1 |
    JML.L CODE_JL_0490FD          ;$04AAD5 |

CODE_04AAD9:
    LDA.W #$0000                  ;$04AAD9 |

CODE_04AADC:
    PHA                           ;$04AADC |
    JSL.L CODE_FL_03BD4F          ;$04AADD |
    PLA                           ;$04AAE1 |
    JML.L CODE_JL_0490EB          ;$04AAE2 |
    LDA.W #$0001                  ;$04AAE6 |
    STA.W $7441,Y                 ;$04AAE9 |
    STA.W $7449,Y                 ;$04AAEC |
    STA.W $7455,Y                 ;$04AAEF |
    STA.W $740B,Y                 ;$04AAF2 |
    LDA.W #$0000                  ;$04AAF5 |
    STA.W $35E3,Y                 ;$04AAF8 |
    LDA.W #$0000                  ;$04AAFB |
    LDX.W #$88D0                  ;$04AAFE |
    JSL.L CODE_FL_03D6A0          ;$04AB01 |
    LDA.W #$0004                  ;$04AB05 |
    STA.W $747D,Y                 ;$04AB08 |
    LDA.W #$008A                  ;$04AB0B |
    STA.W Obj_Pose,Y              ;$04AB0E |
    LDA.W #$AB17                  ;$04AB11 |
    STA.W Obj_TickCallbackAddr,Y  ;$04AB14 |
    LDA.W $36EA,Y                 ;$04AB17 |
    BNE CODE_04AB23               ;$04AB1A |
    JSL.L CODE_FL_03B9DE          ;$04AB1C |
    JMP.W CODE_JL_04830C          ;$04AB20 |

CODE_04AB23:
    LDA.W #$0008                  ;$04AB23 |
    STA.W $7509,Y                 ;$04AB26 |
    LDA.W #$AB2F                  ;$04AB29 |
    STA.W Obj_TickCallbackAddr,Y  ;$04AB2C |
    TYX                           ;$04AB2F |
    DEC.W $7509,X                 ;$04AB30 |
    BEQ CODE_04AB3C               ;$04AB33 |
    JSL.L CODE_FL_03B9C2          ;$04AB35 |
    JMP.W CODE_JL_04830C          ;$04AB39 |

CODE_04AB3C:
    JSL.L CODE_FL_03ACDE          ;$04AB3C |
    LDA.W #$F000                  ;$04AB40 |
    STA.W $769F,Y                 ;$04AB43 |
    LDA.W #$FFFF                  ;$04AB46 |
    STA.W $7509,Y                 ;$04AB49 |
    STA.W $750D,Y                 ;$04AB4C |
    JSL.L CODE_FL_03C028          ;$04AB4F |
    LDA.W #$0017                  ;$04AB53 |
    JSL.L PlaySFX                 ;$04AB56 |
    LDY.B $39                     ;$04AB5A |
    LDA.W #$1818                  ;$04AB5C |
    LDX.W #$002E                  ;$04AB5F |
    JSL.L CODE_FL_009AEB          ;$04AB62 |
    LDA.W #$0005                  ;$04AB66 |
    STA.W $747D,Y                 ;$04AB69 |
    LDA.W #$0096                  ;$04AB6C |
    STA.W Obj_Pose,Y              ;$04AB6F |
    LDA.W #$AB78                  ;$04AB72 |
    STA.W Obj_TickCallbackAddr,Y  ;$04AB75 |
    LDA.W $7509,Y                 ;$04AB78 |
    BPL CODE_04ABA3               ;$04AB7B |
    JSL.L CODE_FL_03A4A4          ;$04AB7D |
    LDA.W #$0000                  ;$04AB81 |
    JSL.L CODE_FL_03AC7F          ;$04AB84 |
    BCC CODE_04AB9C               ;$04AB88 |
    LDA.W #$0020                  ;$04AB8A |
    STA.W $7509,Y                 ;$04AB8D |
    LDA.W #$FFFF                  ;$04AB90 |
    STA.W Obj_Pose,Y              ;$04AB93 |
    LDA.W #$0006                  ;$04AB96 |
    STA.W $747D,Y                 ;$04AB99 |

CODE_04AB9C:
    JSL.L CODE_FL_02BE6C          ;$04AB9C |
    JMP.W CODE_JL_04830C          ;$04ABA0 |

CODE_04ABA3:
    TXY                           ;$04ABA3 |
    DEC.W $7509,X                 ;$04ABA4 |
    BEQ CODE_04ABAA               ;$04ABA7 |
    RTL                           ;$04ABA9 |

CODE_04ABAA:
    LDA.W Screen_EntityPosY       ;$04ABAA |
    SEC                           ;$04ABAD |
    SBC.W Obj_YPosition,Y         ;$04ABAE |
    STA.W $76AF,Y                 ;$04ABB1 |
    LDA.W #$8000                  ;$04ABB4 |
    STA.W $76AB,Y                 ;$04ABB7 |
    LDA.W #$1000                  ;$04ABBA |
    STA.W $769F,Y                 ;$04ABBD |
    LDA.W #$0007                  ;$04ABC0 |
    STA.W $747D,Y                 ;$04ABC3 |
    LDA.W #$0098                  ;$04ABC6 |
    STA.W Obj_Pose,Y              ;$04ABC9 |
    LDA.W #$ABD2                  ;$04ABCC |
    STA.W Obj_TickCallbackAddr,Y  ;$04ABCF |
    JSL.L CODE_FL_03A4A4          ;$04ABD2 |
    LDA.W $76AF,Y                 ;$04ABD6 |
    BMI CODE_04ABF2               ;$04ABD9 |
    JSL.L CODE_FL_03B420          ;$04ABDB |
    BEQ CODE_04ABE3               ;$04ABDF |
    BPL CODE_04ABF5               ;$04ABE1 |

CODE_04ABE3:
    LDA.W Obj_YSpeed,Y            ;$04ABE3 |
    BNE CODE_04ABF2               ;$04ABE6 |
    LDA.W $769F,Y                 ;$04ABE8 |
    STA.W Obj_YSpeed,Y            ;$04ABEB |
    JSL.L CODE_FL_03AD32          ;$04ABEE |

CODE_04ABF2:
    JMP.W CODE_JL_04830C          ;$04ABF2 |

CODE_04ABF5:
    JSL.L CODE_FL_03AD32          ;$04ABF5 |
    LDA.W #$0094                  ;$04ABF9 |
    STA.W Obj_Pose,Y              ;$04ABFC |
    LDA.W #$0008                  ;$04ABFF |
    JSL.L CODE_FL_03CCE1          ;$04AC02 |
    LDA.W #$0002                  ;$04AC06 |
    LDX.W #$001F                  ;$04AC09 |
    JSL.L CODE_FL_009AEB          ;$04AC0C |
    LDA.W #$FFFF                  ;$04AC10 |
    STA.W ObjVar1_Temp            ;$04AC13 |
    STZ.W ObjVar3_Temp            ;$04AC16 |
    STZ.W ObjVar4_Temp            ;$04AC19 |
    LDA.W #$0001                  ;$04AC1C |
    LDX.W #$0000                  ;$04AC1F |
    LDY.W #$0000                  ;$04AC22 |
    JSL.L CODE_FL_D0243D          ;$04AC25 |
    LDA.W #$0011                  ;$04AC29 |
    JSL.L PlaySFX                 ;$04AC2C |
    LDY.B $39                     ;$04AC30 |
    JMP.W CODE_JP_04AA8F          ;$04AC32 |

CODE_JP_04AC35:
    LDX.W #$0030                  ;$04AC35 |
    JSL.L CODE_FL_038DBA          ;$04AC38 |
    LDA.W #$0001                  ;$04AC3C |
    STA.W $7449,Y                 ;$04AC3F |
    LDA.W #$0000                  ;$04AC42 |
    STA.W $35E7,Y                 ;$04AC45 |
    LDA.W #$FFFF                  ;$04AC48 |
    STA.W $35EB,Y                 ;$04AC4B |
    LDA.W #$0000                  ;$04AC4E |
    LDX.W #$89C6                  ;$04AC51 |
    JSL.L CODE_FL_03D6A0          ;$04AC54 |
    LDA.W $36EA,Y                 ;$04AC58 |
    BEQ CODE_04AC60               ;$04AC5B |
    JMP.W CODE_JP_04AC86          ;$04AC5D |

CODE_04AC60:
    LDA.W #$AC66                  ;$04AC60 |
    STA.W Obj_TickCallbackAddr,Y  ;$04AC63 |
    LDA.W $36EA,Y                 ;$04AC66 |
    BNE CODE_JP_04AC86            ;$04AC69 |
    LDX.W #$0008                  ;$04AC6B |
    LDY.W #$0004                  ;$04AC6E |
    JSL.L CODE_FL_03ADD1          ;$04AC71 |
    JSL.L CODE_FL_03B4B9          ;$04AC75 |
    JSL.L CODE_FL_02BF44          ;$04AC79 |
    BCS CODE_04AC82               ;$04AC7D |
    JMP.W CODE_JL_04830C          ;$04AC7F |

CODE_04AC82:
    JML.L CODE_JL_049098          ;$04AC82 |

CODE_JP_04AC86:
    JSL.L CODE_FL_03ACDE          ;$04AC86 |
    LDA.W #$0010                  ;$04AC8A |
    STA.W Obj_VAR2,Y              ;$04AC8D |
    LDA.W #$AC96                  ;$04AC90 |
    STA.W Obj_TickCallbackAddr,Y  ;$04AC93 |
    TYX                           ;$04AC96 |
    DEC.W Obj_VAR2,X              ;$04AC97 |
    BEQ CODE_04ACA7               ;$04AC9A |
    JSL.L CODE_FL_03A4A4          ;$04AC9C |
    JSL.L CODE_FL_03B420          ;$04ACA0 |
    JMP.W CODE_JL_04830C          ;$04ACA4 |

CODE_04ACA7:
    LDA.W #$0000                  ;$04ACA7 |
    JSL.L CODE_FL_CF7BCD          ;$04ACAA |
    LDA.W #$005A                  ;$04ACAE |
    STA.W Obj_VAR2,Y              ;$04ACB1 |
    LDA.W #$005D                  ;$04ACB4 |
    JSL.L PlaySFX                 ;$04ACB7 |
    LDY.B $39                     ;$04ACBB |
    LDA.W #$FFFF                  ;$04ACBD |
    STA.W Obj_Pose,Y              ;$04ACC0 |
    LDA.W #$ACC9                  ;$04ACC3 |
    STA.W Obj_TickCallbackAddr,Y  ;$04ACC6 |
    JSL.L CODE_FL_02BF4F          ;$04ACC9 |
    BCS CODE_04ACDA               ;$04ACCD |
    JSL.L CODE_FL_03A4A4          ;$04ACCF |
    JSL.L CODE_FL_03B420          ;$04ACD3 |
    JMP.W CODE_JL_04830C          ;$04ACD7 |

CODE_04ACDA:
    LDA.W $33E9,Y                 ;$04ACDA |
    EOR.W #$8000                  ;$04ACDD |
    STA.W $36FA,Y                 ;$04ACE0 |
    STA.W $7657,Y                 ;$04ACE3 |
    STA.W $768F,Y                 ;$04ACE6 |
    JSL.L CODE_FL_03D6F9          ;$04ACE9 |
    JMP.W CODE_JP_04AA10          ;$04ACED |
    LDX.W #$0030                  ;$04ACF0 |
    JSL.L CODE_FL_038DBA          ;$04ACF3 |
    LDA.W #$0001                  ;$04ACF7 |
    STA.W $7449,Y                 ;$04ACFA |
    LDA.W #$0000                  ;$04ACFD |
    STA.W $35E7,Y                 ;$04AD00 |
    LDA.W #$FFFF                  ;$04AD03 |
    STA.W $35EB,Y                 ;$04AD06 |
    JSL.L CODE_FL_03D703          ;$04AD09 |
    JSL.L CODE_FL_03D70D          ;$04AD0D |
    JSL.L CODE_FL_03ACDE          ;$04AD11 |
    JSL.L CODE_FL_03AD1A          ;$04AD15 |
    JSL.L CODE_FL_03AD32          ;$04AD19 |
    LDA.W #$25DF                  ;$04AD1D |
    LDX.W #$00C4                  ;$04AD20 |
    JSL.L SetScriptPointer        ;$04AD23 |
    LDA.W #$AD2D                  ;$04AD27 |
    STA.W Obj_TickCallbackAddr,Y  ;$04AD2A |
    JSL.L AS_BeginAltInterpreter  ;$04AD2D |
    BCS CODE_04AD3E               ;$04AD31 |
    JSL.L CODE_FL_03A4A4          ;$04AD33 |
    JSL.L CODE_FL_03B420          ;$04AD37 |
    JMP.W CODE_JL_04830C          ;$04AD3B |

CODE_04AD3E:
    JSL.L CODE_FL_02C05A          ;$04AD3E |
    LDA.W #$005A                  ;$04AD42 |
    STA.W Obj_VAR2,Y              ;$04AD45 |
    LDA.W #$005D                  ;$04AD48 |
    JSL.L PlaySFX                 ;$04AD4B |
    LDY.B $39                     ;$04AD4F |
    LDA.W #$AD57                  ;$04AD51 |
    STA.W Obj_TickCallbackAddr,Y  ;$04AD54 |
    JSL.L CODE_FL_02BF4F          ;$04AD57 |
    BCS CODE_04AD68               ;$04AD5B |
    JSL.L CODE_FL_03A4A4          ;$04AD5D |
    JSL.L CODE_FL_03B420          ;$04AD61 |
    JMP.W CODE_JL_04830C          ;$04AD65 |

CODE_04AD68:
    LDA.W $33E9,Y                 ;$04AD68 |
    EOR.W #$8000                  ;$04AD6B |
    STA.W $36FA,Y                 ;$04AD6E |
    STA.W $7657,Y                 ;$04AD71 |
    STA.W $768F,Y                 ;$04AD74 |
    JSL.L CODE_FL_03D6F9          ;$04AD77 |
    LDA.W #$FD00                  ;$04AD7B |
    STA.W Obj_YSpeed,Y            ;$04AD7E |
    LDA.W #$0094                  ;$04AD81 |
    STA.W Obj_Pose,Y              ;$04AD84 |
    LDA.W #$AD8D                  ;$04AD87 |
    STA.W Obj_TickCallbackAddr,Y  ;$04AD8A |
    LDA.W Obj_YSpeed,Y            ;$04AD8D |
    BPL CODE_04ADAF               ;$04AD90 |
    LDX.W #$0006                  ;$04AD92 |
    LDY.W #$0004                  ;$04AD95 |
    JSL.L CODE_FL_03ADD1          ;$04AD98 |
    JSL.L CODE_FL_03B6AE          ;$04AD9C |
    BNE CODE_04ADA5               ;$04ADA0 |
    JMP.W CODE_JL_04830C          ;$04ADA2 |

CODE_04ADA5:
    BPL CODE_04ADAB               ;$04ADA5 |
    JML.L CODE_JL_0490E3          ;$04ADA7 |

CODE_04ADAB:
    JML.L CODE_JL_0490E8          ;$04ADAB |

CODE_04ADAF:
    LDA.W #$25E7                  ;$04ADAF |
    LDX.W #$00C4                  ;$04ADB2 |
    JSL.L SetScriptPointer        ;$04ADB5 |
    LDA.W #$ADBF                  ;$04ADB9 |
    STA.W Obj_TickCallbackAddr,Y  ;$04ADBC |
    JSL.L AS_BeginAltInterpreter  ;$04ADBF |
    BCS CODE_04ADD8               ;$04ADC3 |
    LDX.W #$0006                  ;$04ADC5 |
    LDY.W #$0004                  ;$04ADC8 |
    JSL.L CODE_FL_03ADD1          ;$04ADCB |
    JSL.L CODE_FL_03B6AE          ;$04ADCF |
    BNE CODE_04ADDC               ;$04ADD3 |
    JMP.W CODE_JL_04830C          ;$04ADD5 |

CODE_04ADD8:
    JML.L CODE_JL_0490FD          ;$04ADD8 |

CODE_04ADDC:
    BPL CODE_04ADE2               ;$04ADDC |
    JML.L CODE_JL_0490E3          ;$04ADDE |

CODE_04ADE2:
    JML.L CODE_JL_0490E8          ;$04ADE2 |
    LDA.W #$01BA                  ;$04ADE6 |
    JSL.L CODE_FL_0581A9          ;$04ADE9 |
    LDA.W #$24C7                  ;$04ADED |
    LDX.W #$00C4                  ;$04ADF0 |
    JSL.L SetScriptPointer        ;$04ADF3 |
    LDA.W #$ADFD                  ;$04ADF7 |
    STA.W Obj_TickCallbackAddr,Y  ;$04ADFA |
    JSL.L AS_BeginAltInterpreter  ;$04ADFD |
    BCS CODE_04AE0A               ;$04AE01 |
    JSL.L CODE_FL_03BA5E          ;$04AE03 |
    JMP.W CODE_JL_04830C          ;$04AE07 |

CODE_04AE0A:
    JMP.W CODE_JP_04A80F          ;$04AE0A |
    LDY.B $39                     ;$04AE0D |
    SEP #$20                      ;$04AE0F |
    LDA.B #$04                    ;$04AE11 |
    STA.W Obj_TickCallbackBank,Y  ;$04AE13 |
    REP #$20                      ;$04AE16 |
    JMP.W (DATA8_04AE1B,X)        ;$04AE18 |

DATA8_04AE1B:
    db $55,$AE,$69,$AE,$7D,$AE,$91,$AE;$04AE1B |
    db $A5,$AE,$07,$AF,$23,$AF,$26,$AF;$04AE23 |
    db $45,$AF,$6E,$AF,$53,$AE,$53,$AE;$04AE2B |
    db $20,$B0,$0B,$88,$84,$87,$C3,$87;$04AE33 |
    db $82,$AF,$98,$AF,$AF,$AF,$D2,$8C;$04AE3B |
    db $53,$AE,$53,$AE,$53,$AE,$53,$AE;$04AE43 |
    db $77,$B0,$53,$AE,$D3,$AE,$53,$AE;$04AE4B |

CODE_04AE53:
    BRA CODE_04AE53               ;$04AE53 |

CODE_JP_04AE55:
    JSL.L CODE_FL_0482FD          ;$04AE55 |
    LDX.W #$0000                  ;$04AE59 |
    JSL.L CODE_FL_038DBA          ;$04AE5C |
    LDA.W #$855A                  ;$04AE60 |
    STA.W Obj_TickCallbackAddr,Y  ;$04AE63 |
    JMP.W CODE_JP_04855A          ;$04AE66 |
    JSL.L CODE_FL_0482FD          ;$04AE69 |
    LDX.W #$0002                  ;$04AE6D |
    JSL.L CODE_FL_038DBA          ;$04AE70 |
    LDA.W #$859B                  ;$04AE74 |
    STA.W Obj_TickCallbackAddr,Y  ;$04AE77 |
    JMP.W CODE_JP_04859B          ;$04AE7A |
    JSL.L CODE_FL_0482FD          ;$04AE7D |
    LDX.W #$0004                  ;$04AE81 |
    JSL.L CODE_FL_038DBA          ;$04AE84 |
    LDA.W #$85D8                  ;$04AE88 |
    STA.W Obj_TickCallbackAddr,Y  ;$04AE8B |
    JMP.W CODE_JP_0485D8          ;$04AE8E |
    JSL.L CODE_FL_0482FD          ;$04AE91 |
    LDX.W #$0006                  ;$04AE95 |
    JSL.L CODE_FL_038DBA          ;$04AE98 |
    LDA.W #$863A                  ;$04AE9C |
    STA.W Obj_TickCallbackAddr,Y  ;$04AE9F |
    JMP.W CODE_JP_04863A          ;$04AEA2 |
    JSL.L CODE_FL_0482FD          ;$04AEA5 |
    LDA.W #$0025                  ;$04AEA9 |
    JSL.L PlaySFX                 ;$04AEAC |
    LDY.B $39                     ;$04AEB0 |
    LDX.W #$0008                  ;$04AEB2 |
    JSL.L CODE_FL_038DBA          ;$04AEB5 |
    LDA.W #$0B5A                  ;$04AEB9 |
    LDX.W #$00C4                  ;$04AEBC |
    JSL.L SetScriptPointer        ;$04AEBF |
    LDA.W #$AEC9                  ;$04AEC3 |
    STA.W Obj_TickCallbackAddr,Y  ;$04AEC6 |
    LDX.W #$005E                  ;$04AEC9 |
    JSL.L CODE_FL_039590          ;$04AECC |
    JMP.W CODE_JP_048619          ;$04AED0 |
    LDX.W #$0034                  ;$04AED3 |
    JSL.L CODE_FL_038DBA          ;$04AED6 |
    LDA.W #$1100                  ;$04AEDA |
    JSL.L CODE_FL_0581A9          ;$04AEDD |
    LDA.W #$0047                  ;$04AEE1 |
    JSL.L PlaySFX                 ;$04AEE4 |
    LDY.B $39                     ;$04AEE8 |
    JSL.L CODE_FL_03ACE9          ;$04AEEA |
    LDA.W #$004C                  ;$04AEEE |
    STA.W Obj_Pose,Y              ;$04AEF1 |
    LDA.W #$0B96                  ;$04AEF4 |
    LDX.W #$00C4                  ;$04AEF7 |
    JSL.L SetScriptPointer        ;$04AEFA |
    LDA.W #$8673                  ;$04AEFE |
    STA.W Obj_TickCallbackAddr,Y  ;$04AF01 |
    JMP.W CODE_JP_048673          ;$04AF04 |
    JSL.L CODE_FL_028E58          ;$04AF07 |
    JSL.L CODE_FL_03F398          ;$04AF0B |
    BCC CODE_04AF20               ;$04AF0F |
    JSL.L CODE_FL_03ACE9          ;$04AF11 |
    LDA.W $36EA,Y                 ;$04AF15 |
    BEQ CODE_04AF1D               ;$04AF18 |
    JMP.W CODE_JP_04AE55          ;$04AF1A |

CODE_04AF1D:
    JMP.W CODE_JP_04AF6E          ;$04AF1D |

CODE_04AF20:
    JMP.W CODE_JP_04888E          ;$04AF20 |
    JMP.W CODE_JP_048958          ;$04AF23 |
    JSL.L CODE_FL_0482FD          ;$04AF26 |
    LDX.W #$000E                  ;$04AF2A |
    JSL.L CODE_FL_038DBA          ;$04AF2D |
    LDA.W #$0020                  ;$04AF31 |
    JSL.L CODE_FL_0581A9          ;$04AF34 |
    JSL.L CODE_FL_03C2A9          ;$04AF38 |
    LDA.W #$86E9                  ;$04AF3C |
    STA.W Obj_TickCallbackAddr,Y  ;$04AF3F |
    JMP.W CODE_JP_0486E9          ;$04AF42 |
    JSL.L CODE_FL_0482FD          ;$04AF45 |
    LDX.W #$0010                  ;$04AF49 |
    JSL.L CODE_FL_038DBA          ;$04AF4C |
    LDA.W #$0020                  ;$04AF50 |
    JSL.L CODE_FL_0581A9          ;$04AF53 |
    JSL.L CODE_FL_03C2A9          ;$04AF57 |
    LDA.W #$0200                  ;$04AF5B |
    STA.W $37A2,Y                 ;$04AF5E |
    JSL.L CODE_FL_03AC95          ;$04AF61 |
    LDA.W #$8745                  ;$04AF65 |
    STA.W Obj_TickCallbackAddr,Y  ;$04AF68 |
    JMP.W CODE_JP_048745          ;$04AF6B |

CODE_JP_04AF6E:
    JSL.L CODE_FL_0482FD          ;$04AF6E |
    LDX.W #$0012                  ;$04AF72 |
    JSL.L CODE_FL_038DBA          ;$04AF75 |
    LDA.W #$8836                  ;$04AF79 |
    STA.W Obj_TickCallbackAddr,Y  ;$04AF7C |
    JMP.W CODE_JP_048836          ;$04AF7F |
    LDX.W #$0020                  ;$04AF82 |
    JSL.L CODE_FL_038DBA          ;$04AF85 |
    LDA.W #$006E                  ;$04AF89 |
    STA.W Obj_Pose,Y              ;$04AF8C |
    LDA.W #$8CB2                  ;$04AF8F |
    STA.W Obj_TickCallbackAddr,Y  ;$04AF92 |
    JMP.W CODE_JP_048CB2          ;$04AF95 |
    LDX.W #$0022                  ;$04AF98 |
    JSL.L CODE_FL_038DBA          ;$04AF9B |
    JSL.L CODE_FL_03C31C          ;$04AF9F |
    LDA.W #$002D                  ;$04AFA3 |
    JSL.L PlaySFX                 ;$04AFA6 |
    LDY.B $39                     ;$04AFAA |
    JMP.W CODE_JP_04AF6E          ;$04AFAC |

CODE_JP_04AFAF:
    LDX.W #$0024                  ;$04AFAF |
    JSL.L CODE_FL_038DBA          ;$04AFB2 |
    LDA.W #$AFBC                  ;$04AFB6 |
    STA.W Obj_TickCallbackAddr,Y  ;$04AFB9 |
    LDY.W #$0010                  ;$04AFBC |
    JSL.L CODE_FL_03AE29          ;$04AFBF |
    LDX.W #$000A                  ;$04AFC3 |
    LDA.W #$0008                  ;$04AFC6 |
    LDY.W #$FE80                  ;$04AFC9 |
    JSL.L CODE_FL_03B307          ;$04AFCC |
    JSL.L CODE_FL_03A4A4          ;$04AFD0 |
    JSL.L CODE_FL_03EDB6          ;$04AFD4 |
    JSL.L CODE_FL_03B420          ;$04AFD8 |
    JSL.L CODE_FL_039DC4          ;$04AFDC |
    JSR.W (DATA8_04AFF2,X)        ;$04AFE0 |
    JSL.L CODE_FL_03F5C3          ;$04AFE3 |
    JSL.L CODE_FL_03EE38          ;$04AFE7 |
    JSL.L CODE_FL_03EEC5          ;$04AFEB |
    JMP.W CODE_JL_04830C          ;$04AFEF |

DATA8_04AFF2:
    db $F8,$AF,$F8,$AF,$19,$B0    ;$04AFF2 |
    LDX.W #$11EA                  ;$04AFF8 |
    JSL.L CODE_FL_03960B          ;$04AFFB |
    LDA.W $74CD,Y                 ;$04AFFF |
    AND.W #$FF00                  ;$04B002 |
    CMP.W #$0200                  ;$04B005 |
    BNE CODE_04B018               ;$04B008 |
    LDA.W $7AC1                   ;$04B00A |
    BEQ CODE_04B018               ;$04B00D |
    LDA.W #$003F                  ;$04B00F |
    JSL.L PlaySFX                 ;$04B012 |
    LDY.B $39                     ;$04B016 |

CODE_04B018:
    RTS                           ;$04B018 |
    LDA.W #$006E                  ;$04B019 |
    STA.W Obj_Pose,Y              ;$04B01C |
    RTS                           ;$04B01F |
    LDX.W #$0018                  ;$04B020 |
    JSL.L CODE_FL_038DBA          ;$04B023 |
    JSL.L CODE_FL_03E8BB          ;$04B027 |
    LDA.W #$0000                  ;$04B02B |
    STA.W $7519,Y                 ;$04B02E |
    LDA.W #$02C8                  ;$04B031 |
    JSL.L CODE_FL_0581A9          ;$04B034 |
    LDA.W #$29B3                  ;$04B038 |
    LDX.W #$00C4                  ;$04B03B |
    JSL.L SetScriptPointer        ;$04B03E |
    LDA.W #$B048                  ;$04B042 |
    STA.W Obj_TickCallbackAddr,Y  ;$04B045 |
    JSL.L AS_BeginAltInterpreter  ;$04B048 |
    LDX.W #$0014                  ;$04B04C |
    LDY.W #$0004                  ;$04B04F |
    JSL.L CODE_FL_03ADE4          ;$04B052 |
    JSL.L CODE_FL_03B6E7          ;$04B056 |
    BEQ CODE_04B05E               ;$04B05A |
    BPL CODE_04B073               ;$04B05C |

CODE_04B05E:
    JSL.L CODE_FL_03EE38          ;$04B05E |
    LDA.W $7AC1                   ;$04B062 |
    BNE CODE_04B06C               ;$04B065 |
    LDA.W Obj_VAR2,Y              ;$04B067 |
    BNE CODE_04B070               ;$04B06A |

CODE_04B06C:
    JSL.L CODE_FL_03EF71          ;$04B06C |

CODE_04B070:
    JMP.W CODE_JL_04830C          ;$04B070 |

CODE_04B073:
    JML.L CODE_JL_0490E8          ;$04B073 |
    LDX.W #$0030                  ;$04B077 |
    JSL.L CODE_FL_038DBA          ;$04B07A |
    JSL.L CODE_FL_03C76C          ;$04B07E |

CODE_JP_04B082:
    LDA.W #$0000                  ;$04B082 |
    STA.W $740B,Y                 ;$04B085 |
    JMP.W (DATA8_04B08B,X)        ;$04B088 |

DATA8_04B08B:
    db $99,$B0,$D0,$B0,$A2,$B1,$EA,$B1;$04B08B |
    db $29,$B2,$AA,$B2,$04,$B3    ;$04B093 |
    LDA.W #$0008                  ;$04B099 |
    STA.W $7509,Y                 ;$04B09C |
    LDA.W #$27DE                  ;$04B09F |
    LDX.W #$00C4                  ;$04B0A2 |
    JSL.L SetScriptPointer        ;$04B0A5 |
    LDA.W #$B0AF                  ;$04B0A9 |
    STA.W Obj_TickCallbackAddr,Y  ;$04B0AC |
    JSL.L AS_BeginAltInterpreter  ;$04B0AF |
    BCS CODE_04B0CC               ;$04B0B3 |
    JSL.L CODE_FL_03CE35          ;$04B0B5 |
    BCC CODE_04B0C5               ;$04B0B9 |
    LDA.W #$27E6                  ;$04B0BB |
    LDX.W #$00C4                  ;$04B0BE |
    JSL.L SetScriptPointer        ;$04B0C1 |

CODE_04B0C5:
    JSL.L CODE_FL_03BC50          ;$04B0C5 |
    JMP.W CODE_JL_04830C          ;$04B0C9 |

CODE_04B0CC:
    JML.L CODE_JL_0490FD          ;$04B0CC |
    LDA.W #$0001                  ;$04B0D0 |
    STA.W $7441,Y                 ;$04B0D3 |
    STA.W $7449,Y                 ;$04B0D6 |
    STA.W $740B,Y                 ;$04B0D9 |
    LDA.W #$0000                  ;$04B0DC |
    STA.W $35E3,Y                 ;$04B0DF |
    LDA.W #$0000                  ;$04B0E2 |
    LDX.W #$88D0                  ;$04B0E5 |
    JSL.L CODE_FL_03D6A0          ;$04B0E8 |
    JSL.L CODE_FL_03ACDE          ;$04B0EC |
    LDA.W #$0004                  ;$04B0F0 |
    STA.W $7509,Y                 ;$04B0F3 |
    LDA.W #$00C4                  ;$04B0F6 |
    JSL.L PlaySFX                 ;$04B0F9 |
    LDY.B $39                     ;$04B0FD |
    LDA.W #$0004                  ;$04B0FF |
    STA.W $747D,Y                 ;$04B102 |
    LDA.W #$0096                  ;$04B105 |
    STA.W Obj_Pose,Y              ;$04B108 |
    LDA.W #$B111                  ;$04B10B |
    STA.W Obj_TickCallbackAddr,Y  ;$04B10E |
    TYX                           ;$04B111 |
    DEC.W $7509,X                 ;$04B112 |
    BMI CODE_04B11E               ;$04B115 |
    JSL.L CODE_FL_03B9C2          ;$04B117 |
    JMP.W CODE_JL_04830C          ;$04B11B |

CODE_04B11E:
    LDA.W #$0005                  ;$04B11E |
    JSL.L CODE_FL_03CCE1          ;$04B121 |
    LDA.W #$B147                  ;$04B125 |
    STA.W Obj_TickCallbackAddr,Y  ;$04B128 |
    LDA.W #$0001                  ;$04B12B |
    STA.W $74E5,Y                 ;$04B12E |
    LDA.W #$0000                  ;$04B131 |
    STA.W $74F9,Y                 ;$04B134 |
    STA.W $74ED,Y                 ;$04B137 |
    LDA.W #$0004                  ;$04B13A |
    LDY.W #$9126                  ;$04B13D |
    LDX.W #$FFFF                  ;$04B140 |
    JML.L CODE_JL_03BDFA          ;$04B143 |
    LDA.W #$0004                  ;$04B147 |
    STA.W $74BD,Y                 ;$04B14A |
    LDA.W #$F800                  ;$04B14D |
    STA.W Obj_YSpeed,Y            ;$04B150 |
    LDA.W #$0098                  ;$04B153 |
    STA.W Obj_Pose,Y              ;$04B156 |
    LDA.W #$B15F                  ;$04B159 |
    STA.W Obj_TickCallbackAddr,Y  ;$04B15C |
    LDA.W Obj_YSpeed,Y            ;$04B15F |
    BPL CODE_04B174               ;$04B162 |
    JSL.L CODE_FL_03CE3C          ;$04B164 |
    BCC CODE_04B16D               ;$04B168 |
    JMP.W CODE_JP_04B19C          ;$04B16A |

CODE_04B16D:
    JSL.L CODE_FL_03BA34          ;$04B16D |
    JMP.W CODE_JL_04830C          ;$04B171 |

CODE_04B174:
    LDA.W #$006E                  ;$04B174 |
    STA.W Obj_Pose,Y              ;$04B177 |
    LDA.W #$B180                  ;$04B17A |
    STA.W Obj_TickCallbackAddr,Y  ;$04B17D |
    JSL.L CODE_FL_03CE3C          ;$04B180 |
    BCC CODE_04B189               ;$04B184 |
    JMP.W CODE_JP_04B19C          ;$04B186 |

CODE_04B189:
    JSL.L CODE_FL_03BA0E          ;$04B189 |
    BEQ CODE_04B191               ;$04B18D |
    BPL CODE_04B198               ;$04B18F |

CODE_04B191:
    JSL.L CODE_FL_03EF71          ;$04B191 |
    JMP.W CODE_JL_04830C          ;$04B195 |

CODE_04B198:
    JML.L CODE_JL_0490E8          ;$04B198 |

CODE_JP_04B19C:
    LDX.W #$0006                  ;$04B19C |
    JMP.W CODE_JP_04B082          ;$04B19F |
    JSL.L CODE_FL_03ACDE          ;$04B1A2 |
    LDA.W #$0000                  ;$04B1A6 |
    STA.W $74BD,Y                 ;$04B1A9 |
    LDA.W #$2800                  ;$04B1AC |
    LDX.W #$00C4                  ;$04B1AF |
    JSL.L SetScriptPointer        ;$04B1B2 |
    LDA.W #$B1BC                  ;$04B1B6 |
    STA.W Obj_TickCallbackAddr,Y  ;$04B1B9 |
    JSL.L AS_BeginAltInterpreter  ;$04B1BC |
    BCS CODE_04B1DD               ;$04B1C0 |
    JSL.L CODE_FL_03BA42          ;$04B1C2 |
    BCC CODE_04B1DA               ;$04B1C6 |
    LDA.W Obj_VAR2,Y              ;$04B1C8 |
    BNE CODE_04B1E1               ;$04B1CB |
    LDA.W #$0004                  ;$04B1CD |
    STA.W $753D,Y                 ;$04B1D0 |
    JML.L CODE_JL_0490EB          ;$04B1D3 |
    JMP.W CODE_JL_04836E          ;$04B1D7 |

CODE_04B1DA:
    JMP.W CODE_JL_04830C          ;$04B1DA |

CODE_04B1DD:
    JML.L CODE_JL_0490FD          ;$04B1DD |

CODE_04B1E1:
    LDA.W #$9211                  ;$04B1E1 |
    STA.W Obj_TickCallbackAddr,Y  ;$04B1E4 |
    JMP.W CODE_JL_04836E          ;$04B1E7 |
    JSL.L CODE_FL_03ACDE          ;$04B1EA |
    LDA.W #$0001                  ;$04B1EE |
    STA.W $7449,Y                 ;$04B1F1 |
    LDA.W #$027E                  ;$04B1F4 |
    JSL.L CODE_FL_0581A9          ;$04B1F7 |
    LDA.W #$288A                  ;$04B1FB |
    LDX.W #$00C4                  ;$04B1FE |
    JSL.L SetScriptPointer        ;$04B201 |
    LDA.W #$B20B                  ;$04B205 |
    STA.W Obj_TickCallbackAddr,Y  ;$04B208 |
    JSL.L AS_BeginAltInterpreter  ;$04B20B |
    BCS CODE_04B221               ;$04B20F |
    JSL.L CODE_FL_03A4A4          ;$04B211 |
    LDA.W Obj_VAR2,Y              ;$04B215 |
    BEQ CODE_04B21E               ;$04B218 |
    JSL.L CODE_FL_03B420          ;$04B21A |

CODE_04B21E:
    JMP.W CODE_JL_04830C          ;$04B21E |

CODE_04B221:
    JSL.L CODE_FL_03BD4F          ;$04B221 |
    JML.L CODE_JL_0490FD          ;$04B225 |
    LDA.W #$00C0                  ;$04B229 |
    JSL.L PlaySFX                 ;$04B22C |
    LDY.B $39                     ;$04B230 |
    JSL.L CODE_FL_03ACDE          ;$04B232 |
    LDA.W #$0001                  ;$04B236 |
    STA.W $7519,Y                 ;$04B239 |
    LDA.W #$28F1                  ;$04B23C |
    LDX.W #$00C4                  ;$04B23F |
    JSL.L SetScriptPointer        ;$04B242 |
    LDA.W #$B24C                  ;$04B246 |
    STA.W Obj_TickCallbackAddr,Y  ;$04B249 |
    JSL.L AS_BeginAltInterpreter  ;$04B24C |
    JSL.L CODE_FL_03A4A4          ;$04B250 |
    JSL.L CODE_FL_03B420          ;$04B254 |
    BEQ CODE_04B25C               ;$04B258 |
    BPL CODE_04B263               ;$04B25A |

CODE_04B25C:
    JSL.L CODE_FL_03EF71          ;$04B25C |
    JMP.W CODE_JL_04830C          ;$04B260 |

CODE_04B263:
    LDA.W #$0000                  ;$04B263 |
    JSL.L PlaySFX                 ;$04B266 |
    LDY.B $39                     ;$04B26A |
    LDA.W #$292B                  ;$04B26C |
    LDX.W #$00C4                  ;$04B26F |
    JSL.L SetScriptPointer        ;$04B272 |
    LDA.W #$B27C                  ;$04B276 |
    STA.W Obj_TickCallbackAddr,Y  ;$04B279 |

CODE_JP_04B27C:
    JSL.L AS_BeginAltInterpreter  ;$04B27C |
    BCS CODE_04B2A6               ;$04B280 |
    LDA.W Obj_VAR4,Y              ;$04B282 |
    PHP                           ;$04B285 |
    BEQ CODE_04B294               ;$04B286 |
    LDX.W #$0000                  ;$04B288 |
    LDY.W #$0020                  ;$04B28B |
    JSL.L CODE_FL_03ADD1          ;$04B28E |
    BRA CODE_04B298               ;$04B292 |

CODE_04B294:
    JSL.L CODE_FL_03A4A4          ;$04B294 |

CODE_04B298:
    JSL.L CODE_FL_03B420          ;$04B298 |
    PLP                           ;$04B29C |
    BEQ CODE_04B2A3               ;$04B29D |
    JML.L CODE_JL_0491CC          ;$04B29F |

CODE_04B2A3:
    JMP.W CODE_JL_04830C          ;$04B2A3 |

CODE_04B2A6:
    JML.L CODE_JL_0490FD          ;$04B2A6 |
    LDA.W #$00C0                  ;$04B2AA |
    JSL.L PlaySFX                 ;$04B2AD |
    LDY.B $39                     ;$04B2B1 |
    JSL.L CODE_FL_03ACDE          ;$04B2B3 |
    LDA.W #$0001                  ;$04B2B7 |
    STA.W $7519,Y                 ;$04B2BA |
    LDA.W #$2975                  ;$04B2BD |
    LDX.W #$00C4                  ;$04B2C0 |
    JSL.L SetScriptPointer        ;$04B2C3 |
    LDA.W #$B2CD                  ;$04B2C7 |
    STA.W Obj_TickCallbackAddr,Y  ;$04B2CA |
    JSL.L AS_BeginAltInterpreter  ;$04B2CD |
    JSL.L CODE_FL_03A4A4          ;$04B2D1 |
    JSL.L CODE_FL_03B420          ;$04B2D5 |
    BEQ CODE_04B2DD               ;$04B2D9 |
    BPL CODE_04B2E8               ;$04B2DB |

CODE_04B2DD:
    JSL.L CODE_FL_03EF71          ;$04B2DD |
    JMP.W CODE_JL_04830C          ;$04B2E1 |
    JML.L CODE_JL_049098          ;$04B2E4 |

CODE_04B2E8:
    LDA.W #$0000                  ;$04B2E8 |
    JSL.L PlaySFX                 ;$04B2EB |
    LDY.B $39                     ;$04B2EF |
    LDA.W #$292B                  ;$04B2F1 |
    LDX.W #$00C4                  ;$04B2F4 |
    JSL.L SetScriptPointer        ;$04B2F7 |
    LDA.W #$B27C                  ;$04B2FB |
    STA.W Obj_TickCallbackAddr,Y  ;$04B2FE |
    JMP.W CODE_JP_04B27C          ;$04B301 |
    LDA.W #$0008                  ;$04B304 |
    STA.W $7509,Y                 ;$04B307 |
    LDA.W #$29DA                  ;$04B30A |
    LDX.W #$00C4                  ;$04B30D |
    JSL.L SetScriptPointer        ;$04B310 |
    LDA.W #$B31A                  ;$04B314 |
    STA.W Obj_TickCallbackAddr,Y  ;$04B317 |
    JSL.L AS_BeginAltInterpreter  ;$04B31A |
    BCS CODE_04B337               ;$04B31E |
    JSL.L CODE_FL_03CE35          ;$04B320 |
    BCC CODE_04B330               ;$04B324 |
    LDA.W #$29E2                  ;$04B326 |
    LDX.W #$00C4                  ;$04B329 |
    JSL.L SetScriptPointer        ;$04B32C |

CODE_04B330:
    JSL.L CODE_FL_03BA5E          ;$04B330 |
    JMP.W CODE_JL_04830C          ;$04B334 |

CODE_04B337:
    JMP.W CODE_JP_04AFAF          ;$04B337 |
    LDY.B $39                     ;$04B33A |
    SEP #$20                      ;$04B33C |
    LDA.B #$04                    ;$04B33E |
    STA.W Obj_TickCallbackBank,Y  ;$04B340 |
    REP #$20                      ;$04B343 |
    JMP.W (DATA8_04B348,X)        ;$04B345 |

DATA8_04B348:
    db $82,$B3,$96,$B3,$AA,$B3,$BE,$B3;$04B348 |
    db $D2,$B3,$34,$B4,$50,$B4,$53,$B4;$04B350 |
    db $72,$B4,$9B,$B4,$80,$B3,$80,$B3;$04B358 |
    db $80,$B3,$0B,$88,$84,$87,$C3,$87;$04B360 |
    db $AF,$B4,$C5,$B4,$DC,$B4,$D2,$8C;$04B368 |
    db $80,$B3,$80,$B3,$80,$B3,$80,$B3;$04B370 |
    db $4D,$B5,$80,$B3,$00,$B4,$80,$B3;$04B378 |

CODE_04B380:
    BRA CODE_04B380               ;$04B380 |

CODE_JP_04B382:
    JSL.L CODE_FL_0482FD          ;$04B382 |
    LDX.W #$0000                  ;$04B386 |
    JSL.L CODE_FL_038DBA          ;$04B389 |
    LDA.W #$855A                  ;$04B38D |
    STA.W Obj_TickCallbackAddr,Y  ;$04B390 |
    JMP.W CODE_JP_04855A          ;$04B393 |
    JSL.L CODE_FL_0482FD          ;$04B396 |
    LDX.W #$0002                  ;$04B39A |
    JSL.L CODE_FL_038DBA          ;$04B39D |
    LDA.W #$859B                  ;$04B3A1 |
    STA.W Obj_TickCallbackAddr,Y  ;$04B3A4 |
    JMP.W CODE_JP_04859B          ;$04B3A7 |
    JSL.L CODE_FL_0482FD          ;$04B3AA |
    LDX.W #$0004                  ;$04B3AE |
    JSL.L CODE_FL_038DBA          ;$04B3B1 |
    LDA.W #$85D8                  ;$04B3B5 |
    STA.W Obj_TickCallbackAddr,Y  ;$04B3B8 |
    JMP.W CODE_JP_0485D8          ;$04B3BB |
    JSL.L CODE_FL_0482FD          ;$04B3BE |
    LDX.W #$0006                  ;$04B3C2 |
    JSL.L CODE_FL_038DBA          ;$04B3C5 |
    LDA.W #$863A                  ;$04B3C9 |
    STA.W Obj_TickCallbackAddr,Y  ;$04B3CC |
    JMP.W CODE_JP_04863A          ;$04B3CF |
    JSL.L CODE_FL_0482FD          ;$04B3D2 |
    LDA.W #$0025                  ;$04B3D6 |
    JSL.L PlaySFX                 ;$04B3D9 |
    LDY.B $39                     ;$04B3DD |
    LDX.W #$0008                  ;$04B3DF |
    JSL.L CODE_FL_038DBA          ;$04B3E2 |
    LDA.W #$0B5A                  ;$04B3E6 |
    LDX.W #$00C4                  ;$04B3E9 |
    JSL.L SetScriptPointer        ;$04B3EC |
    LDA.W #$B3F6                  ;$04B3F0 |
    STA.W Obj_TickCallbackAddr,Y  ;$04B3F3 |
    LDX.W #$005E                  ;$04B3F6 |
    JSL.L CODE_FL_039590          ;$04B3F9 |
    JMP.W CODE_JP_048619          ;$04B3FD |
    LDX.W #$0034                  ;$04B400 |
    JSL.L CODE_FL_038DBA          ;$04B403 |
    LDA.W #$1130                  ;$04B407 |
    JSL.L CODE_FL_0581A9          ;$04B40A |
    LDA.W #$0047                  ;$04B40E |
    JSL.L PlaySFX                 ;$04B411 |
    LDY.B $39                     ;$04B415 |
    JSL.L CODE_FL_03ACE9          ;$04B417 |
    LDA.W #$004C                  ;$04B41B |
    STA.W Obj_Pose,Y              ;$04B41E |
    LDA.W #$0B96                  ;$04B421 |
    LDX.W #$00C4                  ;$04B424 |
    JSL.L SetScriptPointer        ;$04B427 |
    LDA.W #$8673                  ;$04B42B |
    STA.W Obj_TickCallbackAddr,Y  ;$04B42E |
    JMP.W CODE_JP_048673          ;$04B431 |

CODE_JP_04B434:
    JSL.L CODE_FL_028E58          ;$04B434 |
    JSL.L CODE_FL_03F398          ;$04B438 |
    BCC CODE_04B44D               ;$04B43C |
    JSL.L CODE_FL_03ACE9          ;$04B43E |
    LDA.W $36EA,Y                 ;$04B442 |
    BEQ CODE_04B44A               ;$04B445 |
    JMP.W CODE_JP_04B382          ;$04B447 |

CODE_04B44A:
    JMP.W CODE_JP_04B49B          ;$04B44A |

CODE_04B44D:
    JMP.W CODE_JP_04888E          ;$04B44D |
    JMP.W CODE_JP_048958          ;$04B450 |
    JSL.L CODE_FL_0482FD          ;$04B453 |
    LDX.W #$000E                  ;$04B457 |
    JSL.L CODE_FL_038DBA          ;$04B45A |
    LDA.W #$0020                  ;$04B45E |
    JSL.L CODE_FL_0581A9          ;$04B461 |
    JSL.L CODE_FL_03C2A9          ;$04B465 |
    LDA.W #$86E9                  ;$04B469 |
    STA.W Obj_TickCallbackAddr,Y  ;$04B46C |
    JMP.W CODE_JP_0486E9          ;$04B46F |
    JSL.L CODE_FL_0482FD          ;$04B472 |
    LDX.W #$0010                  ;$04B476 |
    JSL.L CODE_FL_038DBA          ;$04B479 |
    LDA.W #$0020                  ;$04B47D |
    JSL.L CODE_FL_0581A9          ;$04B480 |
    JSL.L CODE_FL_03C2A9          ;$04B484 |
    LDA.W #$02A0                  ;$04B488 |
    STA.W $37A2,Y                 ;$04B48B |
    JSL.L CODE_FL_03AC95          ;$04B48E |
    LDA.W #$8745                  ;$04B492 |
    STA.W Obj_TickCallbackAddr,Y  ;$04B495 |
    JMP.W CODE_JP_048745          ;$04B498 |

CODE_JP_04B49B:
    JSL.L CODE_FL_0482FD          ;$04B49B |
    LDX.W #$0012                  ;$04B49F |
    JSL.L CODE_FL_038DBA          ;$04B4A2 |
    LDA.W #$8836                  ;$04B4A6 |
    STA.W Obj_TickCallbackAddr,Y  ;$04B4A9 |
    JMP.W CODE_JP_048836          ;$04B4AC |
    LDX.W #$0020                  ;$04B4AF |
    JSL.L CODE_FL_038DBA          ;$04B4B2 |
    LDA.W #$006E                  ;$04B4B6 |
    STA.W Obj_Pose,Y              ;$04B4B9 |
    LDA.W #$8CB2                  ;$04B4BC |
    STA.W Obj_TickCallbackAddr,Y  ;$04B4BF |
    JMP.W CODE_JP_048CB2          ;$04B4C2 |
    LDX.W #$0022                  ;$04B4C5 |
    JSL.L CODE_FL_038DBA          ;$04B4C8 |
    JSL.L CODE_FL_03C31C          ;$04B4CC |
    LDA.W #$002D                  ;$04B4D0 |
    JSL.L PlaySFX                 ;$04B4D3 |
    LDY.B $39                     ;$04B4D7 |
    JMP.W CODE_JP_04B49B          ;$04B4D9 |

CODE_JP_04B4DC:
    LDX.W #$0024                  ;$04B4DC |
    JSL.L CODE_FL_038DBA          ;$04B4DF |
    LDA.W #$B4E9                  ;$04B4E3 |
    STA.W Obj_TickCallbackAddr,Y  ;$04B4E6 |
    LDY.W #$0010                  ;$04B4E9 |
    JSL.L CODE_FL_03AE29          ;$04B4EC |
    LDX.W #$000A                  ;$04B4F0 |
    LDA.W #$0008                  ;$04B4F3 |
    LDY.W #$FE60                  ;$04B4F6 |
    JSL.L CODE_FL_03B307          ;$04B4F9 |
    JSL.L CODE_FL_03A4A4          ;$04B4FD |
    JSL.L CODE_FL_03EDB6          ;$04B501 |
    JSL.L CODE_FL_03B420          ;$04B505 |
    JSL.L CODE_FL_039DC4          ;$04B509 |
    JSR.W (DATA8_04B51F,X)        ;$04B50D |
    JSL.L CODE_FL_03F5C3          ;$04B510 |
    JSL.L CODE_FL_03EE38          ;$04B514 |
    JSL.L CODE_FL_03EEC5          ;$04B518 |
    JMP.W CODE_JL_04830C          ;$04B51C |

DATA8_04B51F:
    db $25,$B5,$25,$B5,$46,$B5    ;$04B51F |
    LDX.W #$12AA                  ;$04B525 |
    JSL.L CODE_FL_03960B          ;$04B528 |
    LDA.W $74CD,Y                 ;$04B52C |
    AND.W #$FF00                  ;$04B52F |
    CMP.W #$0200                  ;$04B532 |
    BNE CODE_04B545               ;$04B535 |
    LDA.W $7AC1                   ;$04B537 |
    BEQ CODE_04B545               ;$04B53A |
    LDA.W #$003F                  ;$04B53C |
    JSL.L PlaySFX                 ;$04B53F |
    LDY.B $39                     ;$04B543 |

CODE_04B545:
    RTS                           ;$04B545 |
    LDA.W #$006E                  ;$04B546 |
    STA.W Obj_Pose,Y              ;$04B549 |
    RTS                           ;$04B54C |
    LDX.W #$0030                  ;$04B54D |
    JSL.L CODE_FL_038DBA          ;$04B550 |
    JSL.L CODE_FL_03C966          ;$04B554 |

CODE_JP_04B558:
    JMP.W (DATA8_04B55B,X)        ;$04B558 |

DATA8_04B55B:
    db $67,$B5,$A8,$B5,$FB,$B5,$A5,$B6;$04B55B |
    db $26,$B7,$91,$B8            ;$04B563 |
    LDA.W #$001E                  ;$04B567 |
    STA.W Obj_VAR2,Y              ;$04B56A |
    LDA.W #$0000                  ;$04B56D |
    STA.W $7509,Y                 ;$04B570 |
    LDA.W #$343B                  ;$04B573 |
    LDX.W #$00C4                  ;$04B576 |
    JSL.L SetScriptPointer        ;$04B579 |
    LDA.W #$B583                  ;$04B57D |
    STA.W Obj_TickCallbackAddr,Y  ;$04B580 |
    JSL.L CODE_FL_03D09C          ;$04B583 |
    BCS CODE_04B59E               ;$04B587 |
    JSL.L AS_BeginAltInterpreter  ;$04B589 |
    JSL.L CODE_FL_03BC6A          ;$04B58D |
    JSL.L CODE_FL_03D085          ;$04B591 |
    BCS CODE_04B59A               ;$04B595 |
    JMP.W CODE_JL_04830C          ;$04B597 |

CODE_04B59A:
    JML.L CODE_JL_049098          ;$04B59A |

CODE_04B59E:
    JSL.L CODE_FL_03AD32          ;$04B59E |
    LDX.W #$0002                  ;$04B5A2 |
    JMP.W CODE_JP_04B558          ;$04B5A5 |
    LDA.W #$001E                  ;$04B5A8 |
    STA.W Obj_VAR2,Y              ;$04B5AB |
    LDA.W #$FFFF                  ;$04B5AE |
    STA.W $7509,Y                 ;$04B5B1 |
    LDA.W #$0000                  ;$04B5B4 |
    LDX.W #$868C                  ;$04B5B7 |
    JSL.L CODE_FL_03D6D2          ;$04B5BA |
    LDA.W #$05DA                  ;$04B5BE |
    JSL.L CODE_FL_0581A9          ;$04B5C1 |
    LDA.W #$34B8                  ;$04B5C5 |
    LDX.W #$00C4                  ;$04B5C8 |
    JSL.L SetScriptPointer        ;$04B5CB |
    LDA.W #$B5D5                  ;$04B5CF |
    STA.W Obj_TickCallbackAddr,Y  ;$04B5D2 |
    JSL.L CODE_FL_03D0EA          ;$04B5D5 |
    BCS CODE_04B5EA               ;$04B5D9 |
    JSL.L AS_BeginAltInterpreter  ;$04B5DB |
    JSL.L CODE_FL_03BC6A          ;$04B5DF |
    JSL.L CODE_FL_03D1B8          ;$04B5E3 |
    JMP.W CODE_JL_04830C          ;$04B5E7 |

CODE_04B5EA:
    JSL.L CODE_FL_03D70D          ;$04B5EA |
    LDX.W #$0050                  ;$04B5EE |
    JSL.L CODE_FL_009AEB          ;$04B5F1 |
    LDX.W #$0000                  ;$04B5F5 |
    JMP.W CODE_JP_04B558          ;$04B5F8 |
    JSL.L CODE_FL_03ACDE          ;$04B5FB |
    LDA.W #$05E4                  ;$04B5FF |
    JSL.L CODE_FL_0581A9          ;$04B602 |
    LDA.W #$34DD                  ;$04B606 |
    LDX.W #$00C4                  ;$04B609 |
    JSL.L SetScriptPointer        ;$04B60C |
    LDA.W #$B616                  ;$04B610 |
    STA.W Obj_TickCallbackAddr,Y  ;$04B613 |
    JSL.L AS_BeginAltInterpreter  ;$04B616 |
    BCS CODE_04B653               ;$04B61A |
    TYX                           ;$04B61C |
    JSL.L CODE_FL_03A4A4          ;$04B61D |
    JSL.L CODE_FL_03B420          ;$04B621 |
    BCS CODE_04B62A               ;$04B625 |
    JMP.W CODE_JL_04830C          ;$04B627 |

CODE_04B62A:
    LDA.W Obj_VAR2,Y              ;$04B62A |
    BEQ CODE_04B643               ;$04B62D |
    JSL.L CODE_FL_03D70D          ;$04B62F |
    LDX.W #$0050                  ;$04B633 |
    JSL.L CODE_FL_009AEB          ;$04B636 |
    LDA.W #$9207                  ;$04B63A |
    STA.W Obj_TickCallbackAddr,Y  ;$04B63D |
    JMP.W CODE_JL_04836E          ;$04B640 |

CODE_04B643:
    LDA.W #$0007                  ;$04B643 |
    JSL.L PlaySFX                 ;$04B646 |
    LDY.B $39                     ;$04B64A |
    LDA.W #$0004                  ;$04B64C |
    JML.L CODE_JL_0490EB          ;$04B64F |

CODE_04B653:
    LDA.W $36EA,Y                 ;$04B653 |
    BNE CODE_04B660               ;$04B656 |
    JSL.L CODE_FL_03BD4F          ;$04B658 |
    JML.L CODE_JL_0490FD          ;$04B65C |

CODE_04B660:
    JSL.L CODE_FL_03AD1A          ;$04B660 |
    LDA.W #$35D4                  ;$04B664 |
    LDX.W #$00C4                  ;$04B667 |
    JSL.L SetScriptPointer        ;$04B66A |
    LDA.W #$B674                  ;$04B66E |
    STA.W Obj_TickCallbackAddr,Y  ;$04B671 |
    JSL.L AS_BeginAltInterpreter  ;$04B674 |
    BCS CODE_04B689               ;$04B678 |
    JSL.L CODE_FL_03A4A4          ;$04B67A |
    JSL.L CODE_FL_03B3FC          ;$04B67E |
    BCS CODE_04B695               ;$04B682 |
    BEQ CODE_04B68D               ;$04B684 |
    JMP.W CODE_JL_04830C          ;$04B686 |

CODE_04B689:
    JML.L CODE_JL_0490FD          ;$04B689 |

CODE_04B68D:
    JSL.L CODE_FL_03BD4F          ;$04B68D |
    JML.L CODE_JL_049098          ;$04B691 |

CODE_04B695:
    LDA.W #$0007                  ;$04B695 |
    JSL.L PlaySFX                 ;$04B698 |
    LDY.B $39                     ;$04B69C |
    LDA.W #$0004                  ;$04B69E |
    JML.L CODE_JL_0490EB          ;$04B6A1 |
    JSL.L CODE_FL_03ACE9          ;$04B6A5 |
    JSL.L CODE_FL_03AD5F          ;$04B6A9 |
    LDA.W #$0001                  ;$04B6AD |
    STA.W $750D,Y                 ;$04B6B0 |
    LDA.W $36FA,Y                 ;$04B6B3 |
    STA.W $7509,Y                 ;$04B6B6 |
    LDA.W #$0618                  ;$04B6B9 |
    JSL.L CODE_FL_0581A9          ;$04B6BC |
    LDA.W #$34DD                  ;$04B6C0 |
    LDX.W #$00C4                  ;$04B6C3 |
    JSL.L SetScriptPointer        ;$04B6C6 |
    LDA.W #$B6D0                  ;$04B6CA |
    STA.W Obj_TickCallbackAddr,Y  ;$04B6CD |
    JSL.L AS_BeginAltInterpreter  ;$04B6D0 |
    BCS CODE_04B70C               ;$04B6D4 |
    TYX                           ;$04B6D6 |
    JSL.L CODE_FL_03D067          ;$04B6D7 |
    LDY.W #$0020                  ;$04B6DB |
    JSL.L CODE_FL_03B04F          ;$04B6DE |
    JSL.L CODE_FL_03A4A4          ;$04B6E2 |
    JSL.L CODE_FL_03B420          ;$04B6E6 |
    BCS CODE_04B6F3               ;$04B6EA |
    JSL.L CODE_FL_03D122          ;$04B6EC |
    JMP.W CODE_JL_04830C          ;$04B6F0 |

CODE_04B6F3:
    LDA.W Obj_VAR2,Y              ;$04B6F3 |
    BEQ CODE_04B716               ;$04B6F6 |
    JSL.L CODE_FL_03D70D          ;$04B6F8 |
    LDX.W #$0050                  ;$04B6FC |
    JSL.L CODE_FL_009AEB          ;$04B6FF |
    LDA.W #$9207                  ;$04B703 |
    STA.W Obj_TickCallbackAddr,Y  ;$04B706 |
    JMP.W CODE_JL_04836E          ;$04B709 |

CODE_04B70C:
    LDA.W #$0000                  ;$04B70C |
    STA.W $7541,Y                 ;$04B70F |
    JML.L CODE_JL_0490FD          ;$04B712 |

CODE_04B716:
    LDA.W #$0007                  ;$04B716 |
    JSL.L PlaySFX                 ;$04B719 |
    LDY.B $39                     ;$04B71D |
    LDA.W #$0004                  ;$04B71F |
    JML.L CODE_JL_0490EB          ;$04B722 |
    LDA.W #$003C                  ;$04B726 |
    STA.W $7509,Y                 ;$04B729 |
    LDA.W #$0000                  ;$04B72C |
    LDX.W #$868C                  ;$04B72F |
    JSL.L CODE_FL_03D6D2          ;$04B732 |
    LDA.W #$0001                  ;$04B736 |
    STA.W $7519,Y                 ;$04B739 |
    LDA.W #$064C                  ;$04B73C |
    JSL.L CODE_FL_0581A9          ;$04B73F |
    LDA.W #$35DE                  ;$04B743 |
    LDX.W #$00C4                  ;$04B746 |
    JSL.L SetScriptPointer        ;$04B749 |
    LDA.W #$B753                  ;$04B74D |
    STA.W Obj_TickCallbackAddr,Y  ;$04B750 |
    JSL.L AS_BeginAltInterpreter  ;$04B753 |
    TYX                           ;$04B757 |
    DEC.W $7509,X                 ;$04B758 |
    BMI CODE_04B7AB               ;$04B75B |
    JSL.L CODE_FL_03B9DE          ;$04B75D |
    PHP                           ;$04B761 |
    LDA.W $7509,Y                 ;$04B762 |
    CMP.W #$002C                  ;$04B765 |
    BCC CODE_04B789               ;$04B768 |
    PLP                           ;$04B76A |
    BEQ CODE_04B778               ;$04B76B |
    BPL CODE_04B7B6               ;$04B76D |
    LDA.W $74C9,Y                 ;$04B76F |
    EOR.W #$0006                  ;$04B772 |
    STA.W $74C9,Y                 ;$04B775 |

CODE_04B778:
    BCC CODE_04B7A4               ;$04B778 |
    LDA.W #$FD00                  ;$04B77A |
    STA.W Obj_YSpeed,Y            ;$04B77D |
    LDA.W #$B7E0                  ;$04B780 |
    STA.W Obj_TickCallbackAddr,Y  ;$04B783 |
    JMP.W CODE_JL_04836E          ;$04B786 |

CODE_04B789:
    PLP                           ;$04B789 |
    BEQ CODE_04B78E               ;$04B78A |
    BPL CODE_04B795               ;$04B78C |

CODE_04B78E:
    BCC CODE_04B7A4               ;$04B78E |
    LDA.W #$0004                  ;$04B790 |
    BRA CODE_04B798               ;$04B793 |

CODE_04B795:
    LDA.W #$0000                  ;$04B795 |

CODE_04B798:
    STA.W $753D,Y                 ;$04B798 |
    LDA.W #$B7D6                  ;$04B79B |
    STA.W Obj_TickCallbackAddr,Y  ;$04B79E |
    JMP.W CODE_JL_04836E          ;$04B7A1 |

CODE_04B7A4:
    JSL.L CODE_FL_03D194          ;$04B7A4 |
    JMP.W CODE_JL_04830C          ;$04B7A8 |

CODE_04B7AB:
    LDX.W #$0050                  ;$04B7AB |
    JSL.L CODE_FL_009AEB          ;$04B7AE |
    JML.L CODE_JL_0490FD          ;$04B7B2 |

CODE_04B7B6:
    LDA.W #$0656                  ;$04B7B6 |
    JSL.L CODE_FL_0581A9          ;$04B7B9 |
    LDA.W #$35FB                  ;$04B7BD |
    LDX.W #$00C4                  ;$04B7C0 |
    JSL.L SetScriptPointer        ;$04B7C3 |
    LDA.W #$B828                  ;$04B7C7 |
    STA.W Obj_TickCallbackAddr,Y  ;$04B7CA |
    LDA.W #$0001                  ;$04B7CD |
    STA.W $7519,Y                 ;$04B7D0 |
    JMP.W CODE_JL_04836E          ;$04B7D3 |
    LDX.W #$0050                  ;$04B7D6 |
    JSL.L CODE_FL_009AEB          ;$04B7D9 |
    JMP.W CODE_JP_04B434          ;$04B7DD |
    JSL.L AS_BeginAltInterpreter  ;$04B7E0 |
    TYX                           ;$04B7E4 |
    DEC.W $7509,X                 ;$04B7E5 |
    BMI CODE_04B813               ;$04B7E8 |
    LDX.W #$0000                  ;$04B7EA |
    LDY.W #$0004                  ;$04B7ED |
    JSL.L CODE_FL_03ADD1          ;$04B7F0 |
    JSL.L CODE_FL_03B420          ;$04B7F4 |
    BEQ CODE_04B801               ;$04B7F8 |
    BPL CODE_04B804               ;$04B7FA |
    LDA.W #$0002                  ;$04B7FC |
    BRA CODE_04B807               ;$04B7FF |

CODE_04B801:
    JMP.W CODE_JL_04830C          ;$04B801 |

CODE_04B804:
    LDA.W #$0000                  ;$04B804 |

CODE_04B807:
    STA.W $753D,Y                 ;$04B807 |
    LDA.W #$B81E                  ;$04B80A |
    STA.W Obj_TickCallbackAddr,Y  ;$04B80D |
    JMP.W CODE_JL_04836E          ;$04B810 |

CODE_04B813:
    LDX.W #$0050                  ;$04B813 |
    JSL.L CODE_FL_009AEB          ;$04B816 |
    JML.L CODE_JL_0490FD          ;$04B81A |
    LDX.W #$0050                  ;$04B81E |
    JSL.L CODE_FL_009AEB          ;$04B821 |
    JMP.W CODE_JP_04B434          ;$04B825 |
    JSL.L AS_BeginAltInterpreter  ;$04B828 |
    BCS CODE_04B83B               ;$04B82C |
    JSL.L CODE_FL_03BB6F          ;$04B82E |
    BCS CODE_04B86D               ;$04B832 |
    JSL.L CODE_FL_03D15D          ;$04B834 |
    JMP.W CODE_JL_04830C          ;$04B838 |

CODE_04B83B:
    LDA.W $36EA,Y                 ;$04B83B |
    BNE CODE_04B844               ;$04B83E |
    JML.L CODE_JL_0490FD          ;$04B840 |

CODE_04B844:
    LDA.W #$361C                  ;$04B844 |
    LDX.W #$00C4                  ;$04B847 |
    JSL.L SetScriptPointer        ;$04B84A |
    LDA.W #$B854                  ;$04B84E |
    STA.W Obj_TickCallbackAddr,Y  ;$04B851 |
    JSL.L AS_BeginAltInterpreter  ;$04B854 |
    BCS CODE_04B865               ;$04B858 |
    JSL.L CODE_FL_03B9C2          ;$04B85A |
    BCS CODE_04B86D               ;$04B85E |
    BEQ CODE_04B869               ;$04B860 |
    JMP.W CODE_JL_04830C          ;$04B862 |

CODE_04B865:
    JML.L CODE_JL_0490FD          ;$04B865 |

CODE_04B869:
    JML.L CODE_JL_049098          ;$04B869 |

CODE_04B86D:
    LDA.W #$0004                  ;$04B86D |
    STA.W $753D,Y                 ;$04B870 |
    LDA.W #$B887                  ;$04B873 |
    STA.W Obj_TickCallbackAddr,Y  ;$04B876 |
    LDX.W #$0050                  ;$04B879 |
    JSL.L CODE_FL_009AEB          ;$04B87C |
    JSL.L CODE_FL_03BD4F          ;$04B880 |
    JMP.W CODE_JL_04836E          ;$04B884 |
    LDX.W #$0050                  ;$04B887 |
    JSL.L CODE_FL_009AEB          ;$04B88A |
    JMP.W CODE_JP_04B434          ;$04B88E |
    LDA.W #$001E                  ;$04B891 |
    STA.W Obj_VAR2,Y              ;$04B894 |
    LDA.W #$0000                  ;$04B897 |
    STA.W $7509,Y                 ;$04B89A |
    LDA.W #$363A                  ;$04B89D |
    LDX.W #$00C4                  ;$04B8A0 |
    JSL.L SetScriptPointer        ;$04B8A3 |
    LDA.W #$B8AD                  ;$04B8A7 |
    STA.W Obj_TickCallbackAddr,Y  ;$04B8AA |
    JSL.L AS_BeginAltInterpreter  ;$04B8AD |
    JSL.L CODE_FL_03BA5E          ;$04B8B1 |
    JSL.L CODE_FL_03D085          ;$04B8B5 |
    BCS CODE_04B8BE               ;$04B8B9 |
    JMP.W CODE_JL_04830C          ;$04B8BB |

CODE_04B8BE:
    JMP.W CODE_JP_04B4DC          ;$04B8BE |
    LDY.B $39                     ;$04B8C1 |
    SEP #$20                      ;$04B8C3 |
    LDA.B #$04                    ;$04B8C5 |
    STA.W Obj_TickCallbackBank,Y  ;$04B8C7 |
    REP #$20                      ;$04B8CA |
    JMP.W (DATA8_04B8CF,X)        ;$04B8CC |

DATA8_04B8CF:
    db $09,$B9,$1D,$B9,$31,$B9,$45,$B9;$04B8CF |
    db $59,$B9,$BB,$B9,$D7,$B9,$DA,$B9;$04B8D7 |
    db $F9,$B9,$22,$BA,$07,$B9,$07,$B9;$04B8DF |
    db $07,$B9,$0B,$88,$84,$87,$C3,$87;$04B8E7 |
    db $36,$BA,$4C,$BA,$63,$BA,$D2,$8C;$04B8EF |
    db $07,$B9,$07,$B9,$07,$B9,$07,$B9;$04B8F7 |
    db $D4,$BA,$07,$B9,$87,$B9,$07,$B9;$04B8FF |

CODE_04B907:
    BRA CODE_04B907               ;$04B907 |

CODE_JP_04B909:
    JSL.L CODE_FL_0482FD          ;$04B909 |
    LDX.W #$0000                  ;$04B90D |
    JSL.L CODE_FL_038DBA          ;$04B910 |
    LDA.W #$855A                  ;$04B914 |
    STA.W Obj_TickCallbackAddr,Y  ;$04B917 |
    JMP.W CODE_JP_04855A          ;$04B91A |
    JSL.L CODE_FL_0482FD          ;$04B91D |
    LDX.W #$0002                  ;$04B921 |
    JSL.L CODE_FL_038DBA          ;$04B924 |
    LDA.W #$859B                  ;$04B928 |
    STA.W Obj_TickCallbackAddr,Y  ;$04B92B |
    JMP.W CODE_JP_04859B          ;$04B92E |
    JSL.L CODE_FL_0482FD          ;$04B931 |
    LDX.W #$0004                  ;$04B935 |
    JSL.L CODE_FL_038DBA          ;$04B938 |
    LDA.W #$85D8                  ;$04B93C |
    STA.W Obj_TickCallbackAddr,Y  ;$04B93F |
    JMP.W CODE_JP_0485D8          ;$04B942 |
    JSL.L CODE_FL_0482FD          ;$04B945 |
    LDX.W #$0006                  ;$04B949 |
    JSL.L CODE_FL_038DBA          ;$04B94C |
    LDA.W #$863A                  ;$04B950 |
    STA.W Obj_TickCallbackAddr,Y  ;$04B953 |
    JMP.W CODE_JP_04863A          ;$04B956 |
    JSL.L CODE_FL_0482FD          ;$04B959 |
    LDA.W #$0025                  ;$04B95D |
    JSL.L PlaySFX                 ;$04B960 |
    LDY.B $39                     ;$04B964 |
    LDX.W #$0008                  ;$04B966 |
    JSL.L CODE_FL_038DBA          ;$04B969 |
    LDA.W #$0B5A                  ;$04B96D |
    LDX.W #$00C4                  ;$04B970 |
    JSL.L SetScriptPointer        ;$04B973 |
    LDA.W #$B97D                  ;$04B977 |
    STA.W Obj_TickCallbackAddr,Y  ;$04B97A |
    LDX.W #$005C                  ;$04B97D |
    JSL.L CODE_FL_039590          ;$04B980 |
    JMP.W CODE_JP_048619          ;$04B984 |
    LDX.W #$0034                  ;$04B987 |
    JSL.L CODE_FL_038DBA          ;$04B98A |
    LDA.W #$113C                  ;$04B98E |
    JSL.L CODE_FL_0581A9          ;$04B991 |
    LDA.W #$0047                  ;$04B995 |
    JSL.L PlaySFX                 ;$04B998 |
    LDY.B $39                     ;$04B99C |
    JSL.L CODE_FL_03ACE9          ;$04B99E |
    LDA.W #$004C                  ;$04B9A2 |
    STA.W Obj_Pose,Y              ;$04B9A5 |
    LDA.W #$0B96                  ;$04B9A8 |
    LDX.W #$00C4                  ;$04B9AB |
    JSL.L SetScriptPointer        ;$04B9AE |
    LDA.W #$8673                  ;$04B9B2 |
    STA.W Obj_TickCallbackAddr,Y  ;$04B9B5 |
    JMP.W CODE_JP_048673          ;$04B9B8 |
    JSL.L CODE_FL_028E58          ;$04B9BB |
    JSL.L CODE_FL_03F398          ;$04B9BF |
    BCC CODE_04B9D4               ;$04B9C3 |
    JSL.L CODE_FL_03ACE9          ;$04B9C5 |
    LDA.W $36EA,Y                 ;$04B9C9 |
    BEQ CODE_04B9D1               ;$04B9CC |
    JMP.W CODE_JP_04B909          ;$04B9CE |

CODE_04B9D1:
    JMP.W CODE_JP_04BA22          ;$04B9D1 |

CODE_04B9D4:
    JMP.W CODE_JP_04888E          ;$04B9D4 |
    JMP.W CODE_JP_048958          ;$04B9D7 |
    JSL.L CODE_FL_0482FD          ;$04B9DA |
    LDX.W #$000E                  ;$04B9DE |
    JSL.L CODE_FL_038DBA          ;$04B9E1 |
    LDA.W #$0020                  ;$04B9E5 |
    JSL.L CODE_FL_0581A9          ;$04B9E8 |
    JSL.L CODE_FL_03C2A9          ;$04B9EC |
    LDA.W #$86E9                  ;$04B9F0 |
    STA.W Obj_TickCallbackAddr,Y  ;$04B9F3 |
    JMP.W CODE_JP_0486E9          ;$04B9F6 |
    JSL.L CODE_FL_0482FD          ;$04B9F9 |
    LDX.W #$0010                  ;$04B9FD |
    JSL.L CODE_FL_038DBA          ;$04BA00 |
    LDA.W #$0020                  ;$04BA04 |
    JSL.L CODE_FL_0581A9          ;$04BA07 |
    JSL.L CODE_FL_03C2A9          ;$04BA0B |
    LDA.W #$0300                  ;$04BA0F |
    STA.W $37A2,Y                 ;$04BA12 |
    JSL.L CODE_FL_03AC95          ;$04BA15 |
    LDA.W #$8745                  ;$04BA19 |
    STA.W Obj_TickCallbackAddr,Y  ;$04BA1C |
    JMP.W CODE_JP_048745          ;$04BA1F |

CODE_JP_04BA22:
    JSL.L CODE_FL_0482FD          ;$04BA22 |
    LDX.W #$0012                  ;$04BA26 |
    JSL.L CODE_FL_038DBA          ;$04BA29 |
    LDA.W #$8836                  ;$04BA2D |
    STA.W Obj_TickCallbackAddr,Y  ;$04BA30 |
    JMP.W CODE_JP_048836          ;$04BA33 |
    LDX.W #$0020                  ;$04BA36 |
    JSL.L CODE_FL_038DBA          ;$04BA39 |
    LDA.W #$0072                  ;$04BA3D |
    STA.W Obj_Pose,Y              ;$04BA40 |
    LDA.W #$8CB2                  ;$04BA43 |
    STA.W Obj_TickCallbackAddr,Y  ;$04BA46 |
    JMP.W CODE_JP_048CB2          ;$04BA49 |
    LDX.W #$0022                  ;$04BA4C |
    JSL.L CODE_FL_038DBA          ;$04BA4F |
    JSL.L CODE_FL_03C31C          ;$04BA53 |
    LDA.W #$002D                  ;$04BA57 |
    JSL.L PlaySFX                 ;$04BA5A |
    LDY.B $39                     ;$04BA5E |
    JMP.W CODE_JP_04BA22          ;$04BA60 |
    LDX.W #$0024                  ;$04BA63 |
    JSL.L CODE_FL_038DBA          ;$04BA66 |
    LDA.W #$BA70                  ;$04BA6A |
    STA.W Obj_TickCallbackAddr,Y  ;$04BA6D |
    LDY.W #$0010                  ;$04BA70 |
    JSL.L CODE_FL_03AE29          ;$04BA73 |
    LDX.W #$000A                  ;$04BA77 |
    LDA.W #$0008                  ;$04BA7A |
    LDY.W #$FD80                  ;$04BA7D |
    JSL.L CODE_FL_03B307          ;$04BA80 |
    JSL.L CODE_FL_03A4A4          ;$04BA84 |
    JSL.L CODE_FL_03EDB6          ;$04BA88 |
    JSL.L CODE_FL_03B420          ;$04BA8C |
    JSL.L CODE_FL_039DC4          ;$04BA90 |
    JSR.W (DATA8_04BAA6,X)        ;$04BA94 |
    JSL.L CODE_FL_03F5C3          ;$04BA97 |
    JSL.L CODE_FL_03EE38          ;$04BA9B |
    JSL.L CODE_FL_03EEC5          ;$04BA9F |
    JMP.W CODE_JL_04830C          ;$04BAA3 |

DATA8_04BAA6:
    db $AC,$BA,$AC,$BA,$CD,$BA    ;$04BAA6 |
    LDX.W #$12C8                  ;$04BAAC |
    JSL.L CODE_FL_03960B          ;$04BAAF |
    LDA.W $74CD,Y                 ;$04BAB3 |
    AND.W #$FF00                  ;$04BAB6 |
    CMP.W #$0200                  ;$04BAB9 |
    BNE CODE_04BACC               ;$04BABC |
    LDA.W $7AC1                   ;$04BABE |
    BEQ CODE_04BACC               ;$04BAC1 |
    LDA.W #$003F                  ;$04BAC3 |
    JSL.L PlaySFX                 ;$04BAC6 |
    LDY.B $39                     ;$04BACA |

CODE_04BACC:
    RTS                           ;$04BACC |
    LDA.W #$0072                  ;$04BACD |
    STA.W Obj_Pose,Y              ;$04BAD0 |
    RTS                           ;$04BAD3 |
    LDX.W #$0030                  ;$04BAD4 |
    JSL.L CODE_FL_038DBA          ;$04BAD7 |
    LDA.W #$0025                  ;$04BADB |
    JSL.L PlaySFX                 ;$04BADE |
    LDY.B $39                     ;$04BAE2 |
    JSL.L CODE_FL_03C997          ;$04BAE4 |
    STA.W $7509,Y                 ;$04BAE8 |
    PHX                           ;$04BAEB |
    JSL.L CODE_FL_03D98E          ;$04BAEC |
    LDA.W #$0001                  ;$04BAF0 |
    STA.W $7441,Y                 ;$04BAF3 |
    STA.W $7455,Y                 ;$04BAF6 |
    LDA.W #$0000                  ;$04BAF9 |
    STA.W Obj_VAR4,Y              ;$04BAFC |
    PLX                           ;$04BAFF |
    JMP.W (DATA8_04BB03,X)        ;$04BB00 |

DATA8_04BB03:
    db $07,$BB,$F2,$BB            ;$04BB03 |
    LDA.W $36EA,Y                 ;$04BB07 |
    STA.W Obj_VAR4,Y              ;$04BB0A |
    LDA.W #$3928                  ;$04BB0D |
    LDX.W #$00C4                  ;$04BB10 |
    JSL.L SetScriptPointer        ;$04BB13 |
    JSL.L CODE_FL_03ACDE          ;$04BB17 |
    LDA.W #$BB21                  ;$04BB1B |
    STA.W Obj_TickCallbackAddr,Y  ;$04BB1E |
    LDA.W $34C9,Y                 ;$04BB21 |
    CLC                           ;$04BB24 |
    ADC.W $750D,Y                 ;$04BB25 |
    STA.W $750D,Y                 ;$04BB28 |
    JSL.L AS_BeginAltInterpreter  ;$04BB2B |
    LDA.W Obj_VAR2,Y              ;$04BB2F |
    BEQ CODE_04BB44               ;$04BB32 |
    LDX.W $7509,Y                 ;$04BB34 |
    LDA.L DATA8_04BC8A,X          ;$04BB37 |
    TAX                           ;$04BB3B |
    JSL.L CODE_FL_039590          ;$04BB3C |
    JSL.L CODE_FL_03D28D          ;$04BB40 |

CODE_04BB44:
    JSL.L CODE_FL_03A4A4          ;$04BB44 |
    JSL.L CODE_FL_03B420          ;$04BB48 |
    BEQ CODE_04BB50               ;$04BB4C |
    BPL CODE_04BB62               ;$04BB4E |

CODE_04BB50:
    JSL.L CODE_FL_03D27B          ;$04BB50 |
    BCS CODE_04BB59               ;$04BB54 |
    JMP.W CODE_JL_04830C          ;$04BB56 |

CODE_04BB59:
    LDA.W #$BC5F                  ;$04BB59 |
    STA.W Obj_TickCallbackAddr,Y  ;$04BB5C |
    JMP.W CODE_JL_04836E          ;$04BB5F |

CODE_04BB62:
    LDA.W #$398D                  ;$04BB62 |
    LDX.W #$00C4                  ;$04BB65 |
    JSL.L SetScriptPointer        ;$04BB68 |
    JSL.L CODE_FL_058151          ;$04BB6C |
    LDA.W #$0007                  ;$04BB70 |
    JSL.L PlaySFX                 ;$04BB73 |
    LDY.B $39                     ;$04BB77 |
    LDA.W #$BB7F                  ;$04BB79 |
    STA.W Obj_TickCallbackAddr,Y  ;$04BB7C |
    JSL.L AS_BeginAltInterpreter  ;$04BB7F |
    JSL.L CODE_FL_03D28D          ;$04BB83 |
    LDX.W $7509,Y                 ;$04BB87 |
    LDA.L DATA8_04BC8A,X          ;$04BB8A |
    TAX                           ;$04BB8E |
    JSL.L CODE_FL_039590          ;$04BB8F |
    JSL.L CODE_FL_03D1E1          ;$04BB93 |
    LDX.W #$000E                  ;$04BB97 |
    LDY.W #$0000                  ;$04BB9A |
    JSL.L CODE_FL_03ADD1          ;$04BB9D |
    LDA.W $36EA,Y                 ;$04BBA1 |
    PHA                           ;$04BBA4 |
    BEQ CODE_04BBAD               ;$04BBA5 |
    JSL.L CODE_FL_03B3FC          ;$04BBA7 |
    BRA CODE_04BBB1               ;$04BBAB |

CODE_04BBAD:
    JSL.L CODE_FL_03B6E7          ;$04BBAD |

CODE_04BBB1:
    PLA                           ;$04BBB1 |
    CMP.W $36EA,Y                 ;$04BBB2 |
    BEQ CODE_04BBC5               ;$04BBB5 |
    CMP.W #$0000                  ;$04BBB7 |
    BNE CODE_04BBC5               ;$04BBBA |
    LDA.W #$0007                  ;$04BBBC |
    JSL.L PlaySFX                 ;$04BBBF |
    LDY.B $39                     ;$04BBC3 |

CODE_04BBC5:
    JSL.L CODE_FL_03D27B          ;$04BBC5 |
    BCS CODE_04BBCE               ;$04BBC9 |
    JMP.W CODE_JL_04830C          ;$04BBCB |

CODE_04BBCE:
    LDA.W #$BC5F                  ;$04BBCE |
    STA.W Obj_TickCallbackAddr,Y  ;$04BBD1 |
    JMP.W CODE_JL_04836E          ;$04BBD4 |
    JSL.L AS_ReadByte_L           ;$04BBD7 |
    TAX                           ;$04BBDB |
    LDA.L DATA8_04BBEC,X          ;$04BBDC |
    LDX.W $7509,Y                 ;$04BBE0 |
    CLC                           ;$04BBE3 |
    ADC.L DATA8_04BC8A,X          ;$04BBE4 |
    STA.W Obj_Pose,Y              ;$04BBE8 |
    RTL                           ;$04BBEB |

DATA8_04BBEC:
    db $00,$00,$02,$00,$03,$00,$A9,$01;$04BBEC |
    db $00,$99,$4A,$6E,$A9,$00,$00,$99;$04BBF4 |
    db $E3,$35,$A9,$7E,$06,$22,$A9,$81;$04BBFC |
    db $05,$A9,$0B,$BC,$99,$3C,$63,$B9;$04BC04 |
    db $C9,$34,$18,$79,$0D,$75,$99,$0D;$04BC0C |
    db $75,$BE,$09,$75,$BF        ;$04BC14 |
    TXA                           ;$04BC19 |
    LDY.W CODE_00AA04,X           ;$04BC1A |
    JSL.L CODE_FL_039590          ;$04BC1D |
    LDA.W $74C9,Y                 ;$04BC21 |
    BNE CODE_04BC2A               ;$04BC24 |
    JSL.L CODE_FL_03D1E1          ;$04BC26 |

CODE_04BC2A:
    LDX.W #$000E                  ;$04BC2A |
    LDY.W #$0004                  ;$04BC2D |
    JSL.L CODE_FL_03ADD1          ;$04BC30 |
    JSL.L CODE_FL_03B3FC          ;$04BC34 |
    BEQ CODE_04BC43               ;$04BC38 |
    JSL.L CODE_FL_03D27B          ;$04BC3A |
    BCS CODE_04BC56               ;$04BC3E |
    JMP.W CODE_JL_04830C          ;$04BC40 |

CODE_04BC43:
    LDA.W #$BB17                  ;$04BC43 |
    STA.W Obj_TickCallbackAddr,Y  ;$04BC46 |
    LDA.W #$397A                  ;$04BC49 |
    LDX.W #$00C4                  ;$04BC4C |
    JSL.L SetScriptPointer        ;$04BC4F |
    JMP.W CODE_JL_04836E          ;$04BC53 |

CODE_04BC56:
    LDA.W #$BC5F                  ;$04BC56 |
    STA.W Obj_TickCallbackAddr,Y  ;$04BC59 |
    JMP.W CODE_JL_04836E          ;$04BC5C |
    LDA.W #$010A                  ;$04BC5F |
    LDX.W #$0000                  ;$04BC62 |
    JSL.L CODE_FL_03D687          ;$04BC65 |
    LDA.W #$39DD                  ;$04BC69 |
    LDX.W #$00C4                  ;$04BC6C |
    JSL.L SetScriptPointer        ;$04BC6F |
    LDA.W #$BC79                  ;$04BC73 |
    STA.W Obj_TickCallbackAddr,Y  ;$04BC76 |
    JSL.L AS_BeginAltInterpreter  ;$04BC79 |
    BCS CODE_04BC86               ;$04BC7D |
    JSL.L CODE_FL_03BA8D          ;$04BC7F |
    JMP.W CODE_JL_04830C          ;$04BC83 |

CODE_04BC86:
    JML.L CODE_JL_0490FD          ;$04BC86 |

DATA8_04BC8A:
    db $8A,$00,$90,$00,$96,$00,$9C,$00;$04BC8A |
    db $A2,$00,$A8,$00,$AE,$00    ;$04BC92 |
    LDY.B $39                     ;$04BC98 |
    SEP #$20                      ;$04BC9A |
    LDA.B #$04                    ;$04BC9C |
    STA.W Obj_TickCallbackBank,Y  ;$04BC9E |
    REP #$20                      ;$04BCA1 |
    JMP.W (DATA8_04BCA6,X)        ;$04BCA3 |

DATA8_04BCA6:
    db $E0,$BC,$F4,$BC,$08,$BD,$87,$BD;$04BCA6 |
    db $9B,$BD,$5C,$BE,$78,$BE,$7B,$BE;$04BCAE |
    db $9A,$BE,$C3,$BE,$DE,$BC,$DE,$BC;$04BCB6 |
    db $DE,$BC,$0B,$88,$84,$87,$C3,$87;$04BCBE |
    db $D7,$BE,$ED,$BE,$04,$BF,$D2,$8C;$04BCC6 |
    db $DE,$BC,$DE,$BC,$DE,$BC,$3A,$C1;$04BCCE |
    db $75,$BF,$DE,$BC,$28,$BE,$DE,$BC;$04BCD6 |

CODE_04BCDE:
    BRA CODE_04BCDE               ;$04BCDE |

CODE_JP_04BCE0:
    JSL.L CODE_FL_0482FD          ;$04BCE0 |
    LDX.W #$0000                  ;$04BCE4 |
    JSL.L CODE_FL_038DBA          ;$04BCE7 |
    LDA.W #$855A                  ;$04BCEB |
    STA.W Obj_TickCallbackAddr,Y  ;$04BCEE |
    JMP.W CODE_JP_04855A          ;$04BCF1 |
    JSL.L CODE_FL_0482FD          ;$04BCF4 |
    LDX.W #$0002                  ;$04BCF8 |
    JSL.L CODE_FL_038DBA          ;$04BCFB |
    LDA.W #$859B                  ;$04BCFF |
    STA.W Obj_TickCallbackAddr,Y  ;$04BD02 |
    JMP.W CODE_JP_04859B          ;$04BD05 |
    JSL.L CODE_FL_0482FD          ;$04BD08 |
    LDX.W #$0004                  ;$04BD0C |
    JSL.L CODE_FL_038DBA          ;$04BD0F |
    LDA.W #$FFFF                  ;$04BD13 |
    STA.W $7509,Y                 ;$04BD16 |
    LDA.W #$0001                  ;$04BD19 |
    STA.W $74CD,Y                 ;$04BD1C |
    LDA.W #$0320                  ;$04BD1F |
    STA.W $37A2,Y                 ;$04BD22 |
    JSL.L CODE_FL_03AC95          ;$04BD25 |
    LDA.W #$BD2F                  ;$04BD29 |
    STA.W Obj_TickCallbackAddr,Y  ;$04BD2C |
    JSL.L CODE_FL_03EDB6          ;$04BD2F |
    LDX.W #$154A                  ;$04BD33 |
    JSL.L CODE_FL_03954E          ;$04BD36 |
    LDA.W $368E,Y                 ;$04BD3A |
    AND.W P2_CurrentXDirectionalInput,Y;$04BD3D |
    PHP                           ;$04BD40 |
    LDA.W #$F60D                  ;$04BD41 |
    PLP                           ;$04BD44 |
    BNE CODE_04BD4A               ;$04BD45 |
    LDA.W #$F62D                  ;$04BD47 |

CODE_04BD4A:
    LDX.W #$00C4                  ;$04BD4A |
    JSL.L CODE_FL_03B1E3          ;$04BD4D |
    LDY.W #$0004                  ;$04BD51 |
    JSL.L CODE_FL_03B04F          ;$04BD54 |
    JSL.L CODE_FL_03A4A4          ;$04BD58 |
    JSL.L CODE_FL_03B3FC          ;$04BD5C |
    JSL.L CODE_FL_03BFE8          ;$04BD60 |
    JSL.L CODE_FL_03F5C3          ;$04BD64 |
    JSL.L CODE_FL_03EE38          ;$04BD68 |
    JSL.L CODE_FL_03EDC6          ;$04BD6C |
    JSL.L CODE_FL_03EDE0          ;$04BD70 |
    JSL.L CODE_FL_03EE21          ;$04BD74 |
    JSL.L CODE_FL_03EEC5          ;$04BD78 |
    JSL.L CODE_FL_03F4B4          ;$04BD7C |
    JMP.W CODE_JL_04830C          ;$04BD80 |
    JML.L CODE_JL_0490FD          ;$04BD83 |
    JSL.L CODE_FL_0482FD          ;$04BD87 |
    LDX.W #$0006                  ;$04BD8B |
    JSL.L CODE_FL_038DBA          ;$04BD8E |
    LDA.W #$863A                  ;$04BD92 |
    STA.W Obj_TickCallbackAddr,Y  ;$04BD95 |
    JMP.W CODE_JP_04863A          ;$04BD98 |
    JSL.L CODE_FL_0482FD          ;$04BD9B |
    LDX.W #$0008                  ;$04BD9F |
    JSL.L CODE_FL_038DBA          ;$04BDA2 |
    JSL.L CODE_FL_03D70D          ;$04BDA6 |
    LDA.W #$0002                  ;$04BDAA |
    STA.W $7509,Y                 ;$04BDAD |
    LDA.W #$0B5A                  ;$04BDB0 |
    LDX.W #$00C4                  ;$04BDB3 |
    JSL.L SetScriptPointer        ;$04BDB6 |
    LDA.W #$BDC0                  ;$04BDBA |
    STA.W Obj_TickCallbackAddr,Y  ;$04BDBD |
    JSL.L CODE_FL_03C0CA          ;$04BDC0 |
    JSL.L AS_BeginAltInterpreter  ;$04BDC4 |
    TYX                           ;$04BDC8 |
    DEC.W $7509,X                 ;$04BDC9 |
    BMI CODE_04BDD7               ;$04BDCC |
    LDX.W #$008C                  ;$04BDCE |
    JSL.L CODE_FL_039590          ;$04BDD1 |
    BRA CODE_04BDDE               ;$04BDD5 |

CODE_04BDD7:
    LDX.W #$0086                  ;$04BDD7 |
    JSL.L CODE_FL_039590          ;$04BDDA |

CODE_04BDDE:
    LDX.W #$000E                  ;$04BDDE |
    LDY.W #$0004                  ;$04BDE1 |
    JSL.L CODE_FL_03ADE4          ;$04BDE4 |
    JSL.L CODE_FL_03B530          ;$04BDE8 |
    LDA.W $368E,Y                 ;$04BDEC |
    AND.W ButtonMap_P2Crouch,Y    ;$04BDEF |
    BEQ CODE_04BDF7               ;$04BDF2 |
    JMP.W CODE_JL_04830C          ;$04BDF4 |

CODE_04BDF7:
    LDA.W #$BE06                  ;$04BDF7 |
    STA.W Obj_TickCallbackAddr,Y  ;$04BDFA |
    LDA.W #$0004                  ;$04BDFD |
    STA.W $7509,Y                 ;$04BE00 |
    JMP.W CODE_JL_04830C          ;$04BE03 |
    TYX                           ;$04BE06 |
    DEC.W $7509,X                 ;$04BE07 |
    BMI CODE_04BE24               ;$04BE0A |
    LDX.W #$008C                  ;$04BE0C |
    JSL.L CODE_FL_039590          ;$04BE0F |
    LDX.W #$000E                  ;$04BE13 |
    LDY.W #$0004                  ;$04BE16 |
    JSL.L CODE_FL_03ADE4          ;$04BE19 |
    JSL.L CODE_FL_03B3E4          ;$04BE1D |
    JMP.W CODE_JL_04830C          ;$04BE21 |

CODE_04BE24:
    JML.L CODE_JL_0490FD          ;$04BE24 |
    LDX.W #$0034                  ;$04BE28 |
    JSL.L CODE_FL_038DBA          ;$04BE2B |
    LDA.W #$116C                  ;$04BE2F |
    JSL.L CODE_FL_0581A9          ;$04BE32 |
    LDA.W #$0047                  ;$04BE36 |
    JSL.L PlaySFX                 ;$04BE39 |
    LDY.B $39                     ;$04BE3D |
    JSL.L CODE_FL_03ACE9          ;$04BE3F |
    LDA.W #$004C                  ;$04BE43 |
    STA.W Obj_Pose,Y              ;$04BE46 |
    LDA.W #$0B96                  ;$04BE49 |
    LDX.W #$00C4                  ;$04BE4C |
    JSL.L SetScriptPointer        ;$04BE4F |
    LDA.W #$8673                  ;$04BE53 |
    STA.W Obj_TickCallbackAddr,Y  ;$04BE56 |
    JMP.W CODE_JP_048673          ;$04BE59 |
    JSL.L CODE_FL_028E58          ;$04BE5C |
    JSL.L CODE_FL_03F398          ;$04BE60 |
    BCC CODE_04BE75               ;$04BE64 |
    JSL.L CODE_FL_03ACE9          ;$04BE66 |
    LDA.W $36EA,Y                 ;$04BE6A |
    BEQ CODE_04BE72               ;$04BE6D |
    JMP.W CODE_JP_04BCE0          ;$04BE6F |

CODE_04BE72:
    JMP.W CODE_JP_04BEC3          ;$04BE72 |

CODE_04BE75:
    JMP.W CODE_JP_04888E          ;$04BE75 |
    JMP.W CODE_JP_048958          ;$04BE78 |
    JSL.L CODE_FL_0482FD          ;$04BE7B |
    LDX.W #$000E                  ;$04BE7F |
    JSL.L CODE_FL_038DBA          ;$04BE82 |
    LDA.W #$0020                  ;$04BE86 |
    JSL.L CODE_FL_0581A9          ;$04BE89 |
    JSL.L CODE_FL_03C2A9          ;$04BE8D |
    LDA.W #$86E9                  ;$04BE91 |
    STA.W Obj_TickCallbackAddr,Y  ;$04BE94 |
    JMP.W CODE_JP_0486E9          ;$04BE97 |
    JSL.L CODE_FL_0482FD          ;$04BE9A |
    LDX.W #$0010                  ;$04BE9E |
    JSL.L CODE_FL_038DBA          ;$04BEA1 |
    LDA.W #$0020                  ;$04BEA5 |
    JSL.L CODE_FL_0581A9          ;$04BEA8 |
    JSL.L CODE_FL_03C2A9          ;$04BEAC |
    LDA.W #$02B0                  ;$04BEB0 |
    STA.W $37A2,Y                 ;$04BEB3 |
    JSL.L CODE_FL_03AC95          ;$04BEB6 |
    LDA.W #$8745                  ;$04BEBA |
    STA.W Obj_TickCallbackAddr,Y  ;$04BEBD |
    JMP.W CODE_JP_048745          ;$04BEC0 |

CODE_JP_04BEC3:
    JSL.L CODE_FL_0482FD          ;$04BEC3 |
    LDX.W #$0012                  ;$04BEC7 |
    JSL.L CODE_FL_038DBA          ;$04BECA |
    LDA.W #$8836                  ;$04BECE |
    STA.W Obj_TickCallbackAddr,Y  ;$04BED1 |
    JMP.W CODE_JP_048836          ;$04BED4 |
    LDX.W #$0020                  ;$04BED7 |
    JSL.L CODE_FL_038DBA          ;$04BEDA |
    LDA.W #$006E                  ;$04BEDE |
    STA.W Obj_Pose,Y              ;$04BEE1 |
    LDA.W #$8CB2                  ;$04BEE4 |
    STA.W Obj_TickCallbackAddr,Y  ;$04BEE7 |
    JMP.W CODE_JP_048CB2          ;$04BEEA |
    LDX.W #$0022                  ;$04BEED |
    JSL.L CODE_FL_038DBA          ;$04BEF0 |
    JSL.L CODE_FL_03C31C          ;$04BEF4 |
    LDA.W #$002D                  ;$04BEF8 |
    JSL.L PlaySFX                 ;$04BEFB |
    LDY.B $39                     ;$04BEFF |
    JMP.W CODE_JP_04BEC3          ;$04BF01 |
    LDX.W #$0024                  ;$04BF04 |
    JSL.L CODE_FL_038DBA          ;$04BF07 |
    LDA.W #$BF11                  ;$04BF0B |
    STA.W Obj_TickCallbackAddr,Y  ;$04BF0E |
    LDY.W #$0010                  ;$04BF11 |
    JSL.L CODE_FL_03AE29          ;$04BF14 |
    LDX.W #$000A                  ;$04BF18 |
    LDA.W #$0008                  ;$04BF1B |
    LDY.W #$FE70                  ;$04BF1E |
    JSL.L CODE_FL_03B307          ;$04BF21 |
    JSL.L CODE_FL_03A4A4          ;$04BF25 |
    JSL.L CODE_FL_03EDB6          ;$04BF29 |
    JSL.L CODE_FL_03B420          ;$04BF2D |
    JSL.L CODE_FL_039DC4          ;$04BF31 |
    JSR.W (DATA8_04BF47,X)        ;$04BF35 |
    JSL.L CODE_FL_03F5C3          ;$04BF38 |
    JSL.L CODE_FL_03EE38          ;$04BF3C |
    JSL.L CODE_FL_03EEC5          ;$04BF40 |
    JMP.W CODE_JL_04830C          ;$04BF44 |

DATA8_04BF47:
    db $4D,$BF,$4D,$BF,$6E,$BF    ;$04BF47 |
    LDX.W #$139A                  ;$04BF4D |
    JSL.L CODE_FL_03960B          ;$04BF50 |
    LDA.W $74CD,Y                 ;$04BF54 |
    AND.W #$FF00                  ;$04BF57 |
    CMP.W #$0200                  ;$04BF5A |
    BNE CODE_04BF6D               ;$04BF5D |
    LDA.W $7AC1                   ;$04BF5F |
    BEQ CODE_04BF6D               ;$04BF62 |
    LDA.W #$003F                  ;$04BF64 |
    JSL.L PlaySFX                 ;$04BF67 |
    LDY.B $39                     ;$04BF6B |

CODE_04BF6D:
    RTS                           ;$04BF6D |
    LDA.W #$006E                  ;$04BF6E |
    STA.W Obj_Pose,Y              ;$04BF71 |
    RTS                           ;$04BF74 |
    LDX.W #$0030                  ;$04BF75 |
    JSL.L CODE_FL_038DBA          ;$04BF78 |
    JSL.L CODE_FL_03CA34          ;$04BF7C |
    JMP.W (DATA8_04BF83,X)        ;$04BF80 |

DATA8_04BF83:
    db $8F,$BF,$BA,$BF,$F2,$BF,$35,$C0;$04BF83 |
    db $78,$C0,$0F,$C1            ;$04BF8B |
    LDA.W #$001E                  ;$04BF8F |
    STA.W $7509,Y                 ;$04BF92 |
    LDA.W #$3EB8                  ;$04BF95 |
    LDX.W #$00C4                  ;$04BF98 |
    JSL.L SetScriptPointer        ;$04BF9B |
    LDA.W #$BFA5                  ;$04BF9F |
    STA.W Obj_TickCallbackAddr,Y  ;$04BFA2 |
    JSL.L AS_BeginAltInterpreter  ;$04BFA5 |
    JSL.L CODE_FL_03BA8D          ;$04BFA9 |
    JSL.L CODE_FL_03D29C          ;$04BFAD |
    BCS CODE_04BFB6               ;$04BFB1 |
    JMP.W CODE_JL_04830C          ;$04BFB3 |

CODE_04BFB6:
    JML.L CODE_JL_049098          ;$04BFB6 |
    LDA.W #$3EEB                  ;$04BFBA |
    LDX.W #$00C4                  ;$04BFBD |
    JSL.L SetScriptPointer        ;$04BFC0 |
    LDA.W #$BFCA                  ;$04BFC4 |
    STA.W Obj_TickCallbackAddr,Y  ;$04BFC7 |
    LDA.W $34C9,Y                 ;$04BFCA |
    BEQ CODE_04BFD8               ;$04BFCD |
    LDA.W $74C9,Y                 ;$04BFCF |
    EOR.W #$0006                  ;$04BFD2 |
    STA.W $74C9,Y                 ;$04BFD5 |

CODE_04BFD8:
    JSL.L AS_BeginAltInterpreter  ;$04BFD8 |
    BCS CODE_04BFEE               ;$04BFDC |
    JSL.L CODE_FL_03BD08          ;$04BFDE |
    LDA.W Obj_VAR4,Y              ;$04BFE2 |
    BEQ CODE_04BFEB               ;$04BFE5 |
    JML.L CODE_JL_0491F3          ;$04BFE7 |

CODE_04BFEB:
    JMP.W CODE_JL_04830C          ;$04BFEB |

CODE_04BFEE:
    JML.L CODE_JL_0490FD          ;$04BFEE |
    LDA.W #$3F12                  ;$04BFF2 |
    LDX.W #$00C4                  ;$04BFF5 |
    JSL.L SetScriptPointer        ;$04BFF8 |
    LDA.W #$C002                  ;$04BFFC |
    STA.W Obj_TickCallbackAddr,Y  ;$04BFFF |
    JSL.L AS_BeginAltInterpreter  ;$04C002 |
    BCS CODE_04C031               ;$04C006 |
    LDX.W #$0006                  ;$04C008 |
    LDY.W #$0004                  ;$04C00B |
    JSL.L CODE_FL_03ADE4          ;$04C00E |
    LDX.W $74C9,Y                 ;$04C012 |
    LDA.L DATA8_03AC1A,X          ;$04C015 |
    BEQ CODE_04C01E               ;$04C019 |
    STA.W $36FA,Y                 ;$04C01B |

CODE_04C01E:
    JSL.L CODE_FL_03B6AE          ;$04C01E |
    BEQ CODE_04C026               ;$04C022 |
    BPL CODE_04C029               ;$04C024 |

CODE_04C026:
    JMP.W CODE_JL_04830C          ;$04C026 |

CODE_04C029:
    JSL.L CODE_FL_058151          ;$04C029 |
    JML.L CODE_JL_0490E8          ;$04C02D |

CODE_04C031:
    JML.L CODE_JL_0490FD          ;$04C031 |
    LDA.W #$3F74                  ;$04C035 |
    LDX.W #$00C4                  ;$04C038 |
    JSL.L SetScriptPointer        ;$04C03B |
    LDA.W #$C045                  ;$04C03F |
    STA.W Obj_TickCallbackAddr,Y  ;$04C042 |
    JSL.L AS_BeginAltInterpreter  ;$04C045 |
    BCS CODE_04C074               ;$04C049 |
    LDX.W #$0006                  ;$04C04B |
    LDY.W #$0004                  ;$04C04E |
    JSL.L CODE_FL_03ADE4          ;$04C051 |
    LDX.W $74C9,Y                 ;$04C055 |
    LDA.L DATA8_03AC1A,X          ;$04C058 |
    BEQ CODE_04C061               ;$04C05C |
    STA.W $36FA,Y                 ;$04C05E |

CODE_04C061:
    JSL.L CODE_FL_03B6AE          ;$04C061 |
    BEQ CODE_04C069               ;$04C065 |
    BPL CODE_04C06C               ;$04C067 |

CODE_04C069:
    JMP.W CODE_JL_04830C          ;$04C069 |

CODE_04C06C:
    JSL.L CODE_FL_058151          ;$04C06C |
    JML.L CODE_JL_0490E8          ;$04C070 |

CODE_04C074:
    JML.L CODE_JL_0490FD          ;$04C074 |
    LDA.W #$0001                  ;$04C078 |
    STA.W $7449,Y                 ;$04C07B |
    STA.W $7441,Y                 ;$04C07E |
    STA.W $740B,Y                 ;$04C081 |
    LDA.W #$0000                  ;$04C084 |
    STA.W $35E7,Y                 ;$04C087 |
    LDA.W #$003C                  ;$04C08A |
    STA.W $35EB,Y                 ;$04C08D |
    LDA.W #$0000                  ;$04C090 |
    LDX.W #$88DA                  ;$04C093 |
    JSL.L CODE_FL_03D6A0          ;$04C096 |
    LDA.W #$0004                  ;$04C09A |
    STA.W $747D,Y                 ;$04C09D |
    LDA.W #$00A0                  ;$04C0A0 |
    STA.W Obj_Pose,Y              ;$04C0A3 |
    LDA.W #$0029                  ;$04C0A6 |
    JSL.L PlaySFX                 ;$04C0A9 |
    LDY.B $39                     ;$04C0AD |
    LDA.W #$3FD6                  ;$04C0AF |
    LDX.W #$00C4                  ;$04C0B2 |
    JSL.L SetScriptPointer        ;$04C0B5 |
    LDA.W #$C0BF                  ;$04C0B9 |
    STA.W Obj_TickCallbackAddr,Y  ;$04C0BC |
    JSL.L AS_BeginAltInterpreter  ;$04C0BF |
    BCS CODE_04C0CC               ;$04C0C3 |
    JSL.L CODE_FL_03BA8D          ;$04C0C5 |
    JMP.W CODE_JL_04830C          ;$04C0C9 |

CODE_04C0CC:
    LDA.W #$C0D8                  ;$04C0CC |
    STA.W Obj_TickCallbackAddr,Y  ;$04C0CF |
    LDA.W #$0078                  ;$04C0D2 |
    STA.W $7509,Y                 ;$04C0D5 |
    JSL.L CODE_FL_03D2B2          ;$04C0D8 |
    BCS CODE_04C0E5               ;$04C0DC |
    JSL.L CODE_FL_03BA8D          ;$04C0DE |
    JMP.W CODE_JL_04830C          ;$04C0E2 |

CODE_04C0E5:
    LDA.W #$C0FE                  ;$04C0E5 |
    STA.W Obj_TickCallbackAddr,Y  ;$04C0E8 |
    LDA.W #$0081                  ;$04C0EB |
    JSL.L PlaySFX                 ;$04C0EE |
    LDY.B $39                     ;$04C0F2 |
    LDA.W #$3FF1                  ;$04C0F4 |
    LDX.W #$00C4                  ;$04C0F7 |
    JSL.L SetScriptPointer        ;$04C0FA |
    JSL.L AS_BeginAltInterpreter  ;$04C0FE |
    BCS CODE_04C10B               ;$04C102 |
    JSL.L CODE_FL_03BA8D          ;$04C104 |
    JMP.W CODE_JL_04830C          ;$04C108 |

CODE_04C10B:
    JML.L CODE_JL_049098          ;$04C10B |
    LDA.W #$001E                  ;$04C10F |
    STA.W $7509,Y                 ;$04C112 |
    LDA.W #$3EB8                  ;$04C115 |
    LDX.W #$00C4                  ;$04C118 |
    JSL.L SetScriptPointer        ;$04C11B |
    LDA.W #$C125                  ;$04C11F |
    STA.W Obj_TickCallbackAddr,Y  ;$04C122 |
    JSL.L AS_BeginAltInterpreter  ;$04C125 |
    JSL.L CODE_FL_03BA5E          ;$04C129 |
    JSL.L CODE_FL_03D29C          ;$04C12D |
    BCS CODE_04C136               ;$04C131 |
    JMP.W CODE_JL_04830C          ;$04C133 |

CODE_04C136:
    JML.L CODE_JL_049098          ;$04C136 |
    LDX.W #$002E                  ;$04C13A |
    JSL.L CODE_FL_038DBA          ;$04C13D |
    LDA.W #$400D                  ;$04C141 |
    LDX.W #$00C4                  ;$04C144 |
    JSL.L SetScriptPointer        ;$04C147 |
    LDA.W #$C151                  ;$04C14B |
    STA.W Obj_TickCallbackAddr,Y  ;$04C14E |
    JSL.L AS_BeginAltInterpreter  ;$04C151 |
    BCS CODE_04C167               ;$04C155 |
    JSL.L CODE_FL_03BA8D          ;$04C157 |
    LDA.W Obj_VAR4,Y              ;$04C15B |
    BEQ CODE_04C164               ;$04C15E |
    JML.L CODE_JL_049198          ;$04C160 |

CODE_04C164:
    JMP.W CODE_JL_04830C          ;$04C164 |

CODE_04C167:
    JML.L CODE_JL_0490FD          ;$04C167 |
    LDY.B $39                     ;$04C16B |
    SEP #$20                      ;$04C16D |
    LDA.B #$04                    ;$04C16F |
    STA.W Obj_TickCallbackBank,Y  ;$04C171 |
    REP #$20                      ;$04C174 |
    JMP.W (DATA8_04C179,X)        ;$04C176 |

DATA8_04C179:
    db $B3,$C1,$C7,$C1,$DB,$C1,$EF,$C1;$04C179 |
    db $03,$C2,$65,$C2,$81,$C2,$84,$C2;$04C181 |
    db $A3,$C2,$CC,$C2,$B1,$C1,$B1,$C1;$04C189 |
    db $B1,$C1,$0B,$88,$84,$87,$C3,$87;$04C191 |
    db $E0,$C2,$F6,$C2,$0D,$C3,$D2,$8C;$04C199 |
    db $B1,$C1,$B1,$C1,$B1,$C1,$B1,$C1;$04C1A1 |
    db $7E,$C3,$B1,$C1,$31,$C2,$B1,$C1;$04C1A9 |

CODE_04C1B1:
    BRA CODE_04C1B1               ;$04C1B1 |

CODE_JP_04C1B3:
    JSL.L CODE_FL_0482FD          ;$04C1B3 |
    LDX.W #$0000                  ;$04C1B7 |
    JSL.L CODE_FL_038DBA          ;$04C1BA |
    LDA.W #$855A                  ;$04C1BE |
    STA.W Obj_TickCallbackAddr,Y  ;$04C1C1 |
    JMP.W CODE_JP_04855A          ;$04C1C4 |
    JSL.L CODE_FL_0482FD          ;$04C1C7 |
    LDX.W #$0002                  ;$04C1CB |
    JSL.L CODE_FL_038DBA          ;$04C1CE |
    LDA.W #$859B                  ;$04C1D2 |
    STA.W Obj_TickCallbackAddr,Y  ;$04C1D5 |
    JMP.W CODE_JP_04859B          ;$04C1D8 |
    JSL.L CODE_FL_0482FD          ;$04C1DB |
    LDX.W #$0004                  ;$04C1DF |
    JSL.L CODE_FL_038DBA          ;$04C1E2 |
    LDA.W #$85D8                  ;$04C1E6 |
    STA.W Obj_TickCallbackAddr,Y  ;$04C1E9 |
    JMP.W CODE_JP_0485D8          ;$04C1EC |
    JSL.L CODE_FL_0482FD          ;$04C1EF |
    LDX.W #$0006                  ;$04C1F3 |
    JSL.L CODE_FL_038DBA          ;$04C1F6 |
    LDA.W #$863A                  ;$04C1FA |
    STA.W Obj_TickCallbackAddr,Y  ;$04C1FD |
    JMP.W CODE_JP_04863A          ;$04C200 |
    JSL.L CODE_FL_0482FD          ;$04C203 |
    LDA.W #$0025                  ;$04C207 |
    JSL.L PlaySFX                 ;$04C20A |
    LDY.B $39                     ;$04C20E |
    LDX.W #$0008                  ;$04C210 |
    JSL.L CODE_FL_038DBA          ;$04C213 |
    LDA.W #$0B5A                  ;$04C217 |
    LDX.W #$00C4                  ;$04C21A |
    JSL.L SetScriptPointer        ;$04C21D |
    LDA.W #$C227                  ;$04C221 |
    STA.W Obj_TickCallbackAddr,Y  ;$04C224 |
    LDX.W #$0076                  ;$04C227 |
    JSL.L CODE_FL_039590          ;$04C22A |
    JMP.W CODE_JP_048619          ;$04C22E |
    LDX.W #$0034                  ;$04C231 |
    JSL.L CODE_FL_038DBA          ;$04C234 |
    LDA.W #$10E8                  ;$04C238 |
    JSL.L CODE_FL_0581A9          ;$04C23B |
    LDA.W #$0047                  ;$04C23F |
    JSL.L PlaySFX                 ;$04C242 |
    LDY.B $39                     ;$04C246 |
    JSL.L CODE_FL_03ACE9          ;$04C248 |
    LDA.W #$004C                  ;$04C24C |
    STA.W Obj_Pose,Y              ;$04C24F |
    LDA.W #$0B96                  ;$04C252 |
    LDX.W #$00C4                  ;$04C255 |
    JSL.L SetScriptPointer        ;$04C258 |
    LDA.W #$8673                  ;$04C25C |
    STA.W Obj_TickCallbackAddr,Y  ;$04C25F |
    JMP.W CODE_JP_048673          ;$04C262 |
    JSL.L CODE_FL_028E58          ;$04C265 |
    JSL.L CODE_FL_03F398          ;$04C269 |
    BCC CODE_04C27E               ;$04C26D |
    JSL.L CODE_FL_03ACE9          ;$04C26F |
    LDA.W $36EA,Y                 ;$04C273 |
    BEQ CODE_04C27B               ;$04C276 |
    JMP.W CODE_JP_04C1B3          ;$04C278 |

CODE_04C27B:
    JMP.W CODE_JP_04C2CC          ;$04C27B |

CODE_04C27E:
    JMP.W CODE_JP_04888E          ;$04C27E |
    JMP.W CODE_JP_048958          ;$04C281 |
    JSL.L CODE_FL_0482FD          ;$04C284 |
    LDX.W #$000E                  ;$04C288 |
    JSL.L CODE_FL_038DBA          ;$04C28B |
    LDA.W #$0020                  ;$04C28F |
    JSL.L CODE_FL_0581A9          ;$04C292 |
    JSL.L CODE_FL_03C2A9          ;$04C296 |
    LDA.W #$86E9                  ;$04C29A |
    STA.W Obj_TickCallbackAddr,Y  ;$04C29D |
    JMP.W CODE_JP_0486E9          ;$04C2A0 |
    JSL.L CODE_FL_0482FD          ;$04C2A3 |
    LDX.W #$0010                  ;$04C2A7 |
    JSL.L CODE_FL_038DBA          ;$04C2AA |
    LDA.W #$0020                  ;$04C2AE |
    JSL.L CODE_FL_0581A9          ;$04C2B1 |
    JSL.L CODE_FL_03C2A9          ;$04C2B5 |
    LDA.W #$02A0                  ;$04C2B9 |
    STA.W $37A2,Y                 ;$04C2BC |
    JSL.L CODE_FL_03AC95          ;$04C2BF |
    LDA.W #$8745                  ;$04C2C3 |
    STA.W Obj_TickCallbackAddr,Y  ;$04C2C6 |
    JMP.W CODE_JP_048745          ;$04C2C9 |

CODE_JP_04C2CC:
    JSL.L CODE_FL_0482FD          ;$04C2CC |
    LDX.W #$0012                  ;$04C2D0 |
    JSL.L CODE_FL_038DBA          ;$04C2D3 |
    LDA.W #$8836                  ;$04C2D7 |
    STA.W Obj_TickCallbackAddr,Y  ;$04C2DA |
    JMP.W CODE_JP_048836          ;$04C2DD |
    LDX.W #$0020                  ;$04C2E0 |
    JSL.L CODE_FL_038DBA          ;$04C2E3 |
    LDA.W #$008A                  ;$04C2E7 |
    STA.W Obj_Pose,Y              ;$04C2EA |
    LDA.W #$8CB2                  ;$04C2ED |
    STA.W Obj_TickCallbackAddr,Y  ;$04C2F0 |
    JMP.W CODE_JP_048CB2          ;$04C2F3 |
    LDX.W #$0022                  ;$04C2F6 |
    JSL.L CODE_FL_038DBA          ;$04C2F9 |
    JSL.L CODE_FL_03C31C          ;$04C2FD |
    LDA.W #$002D                  ;$04C301 |
    JSL.L PlaySFX                 ;$04C304 |
    LDY.B $39                     ;$04C308 |
    JMP.W CODE_JP_04C2CC          ;$04C30A |

CODE_JP_04C30D:
    LDX.W #$0024                  ;$04C30D |
    JSL.L CODE_FL_038DBA          ;$04C310 |
    LDA.W #$C31A                  ;$04C314 |
    STA.W Obj_TickCallbackAddr,Y  ;$04C317 |
    LDY.W #$0010                  ;$04C31A |
    JSL.L CODE_FL_03AE29          ;$04C31D |
    LDX.W #$000A                  ;$04C321 |
    LDA.W #$0008                  ;$04C324 |
    LDY.W #$FE70                  ;$04C327 |
    JSL.L CODE_FL_03B307          ;$04C32A |
    JSL.L CODE_FL_03A4A4          ;$04C32E |
    JSL.L CODE_FL_03EDB6          ;$04C332 |
    JSL.L CODE_FL_03B420          ;$04C336 |
    JSL.L CODE_FL_039DC4          ;$04C33A |
    JSR.W (DATA8_04C350,X)        ;$04C33E |
    JSL.L CODE_FL_03F5C3          ;$04C341 |
    JSL.L CODE_FL_03EE38          ;$04C345 |
    JSL.L CODE_FL_03EEC5          ;$04C349 |
    JMP.W CODE_JL_04830C          ;$04C34D |

DATA8_04C350:
    db $56,$C3,$56,$C3,$77,$C3    ;$04C350 |
    LDX.W #$1196                  ;$04C356 |
    JSL.L CODE_FL_03960B          ;$04C359 |
    LDA.W $74CD,Y                 ;$04C35D |
    AND.W #$FF00                  ;$04C360 |
    CMP.W #$0200                  ;$04C363 |
    BNE CODE_04C376               ;$04C366 |
    LDA.W $7AC1                   ;$04C368 |
    BEQ CODE_04C376               ;$04C36B |
    LDA.W #$003F                  ;$04C36D |
    JSL.L PlaySFX                 ;$04C370 |
    LDY.B $39                     ;$04C374 |

CODE_04C376:
    RTS                           ;$04C376 |
    LDA.W #$008A                  ;$04C377 |
    STA.W Obj_Pose,Y              ;$04C37A |
    RTS                           ;$04C37D |
    LDX.W #$0030                  ;$04C37E |
    JSL.L CODE_FL_038DBA          ;$04C381 |
    JSL.L CODE_FL_03C6D6          ;$04C385 |

CODE_JP_04C389:
    PHX                           ;$04C389 |
    JSL.L CODE_FL_03973E          ;$04C38A |
    PLX                           ;$04C38E |
    JMP.W (DATA8_04C392,X)        ;$04C38F |

DATA8_04C392:
    db $9E,$C3,$CD,$C3,$0C,$C4,$3A,$C4;$04C392 |
    db $D7,$C4,$ED,$C5            ;$04C39A |
    JSL.L CODE_FL_03CD61          ;$04C39E |
    LDA.L DATA8_C420B5,X          ;$04C3A2 |
    LDX.W #$00C4                  ;$04C3A6 |
    JSL.L SetScriptPointer        ;$04C3A9 |
    LDA.W #$C3B3                  ;$04C3AD |
    STA.W Obj_TickCallbackAddr,Y  ;$04C3B0 |
    JSL.L AS_BeginAltInterpreter  ;$04C3B3 |
    BCS CODE_04C3C9               ;$04C3B7 |
    JSL.L CODE_FL_03BB6F          ;$04C3B9 |
    LDA.W Obj_VAR4,Y              ;$04C3BD |
    BEQ CODE_04C3C6               ;$04C3C0 |
    JML.L CODE_JL_049198          ;$04C3C2 |

CODE_04C3C6:
    JMP.W CODE_JL_04830C          ;$04C3C6 |

CODE_04C3C9:
    JML.L CODE_JL_0490FD          ;$04C3C9 |
    LDA.W #$2164                  ;$04C3CD |
    LDX.W #$00C4                  ;$04C3D0 |
    JSL.L SetScriptPointer        ;$04C3D3 |
    LDA.W #$C3DD                  ;$04C3D7 |
    STA.W Obj_TickCallbackAddr,Y  ;$04C3DA |
    LDA.W $36EA,Y                 ;$04C3DD |
    BEQ CODE_04C3E8               ;$04C3E0 |
    JSL.L CODE_FL_03CD6B          ;$04C3E2 |
    BCS CODE_04C406               ;$04C3E6 |

CODE_04C3E8:
    JSL.L AS_BeginAltInterpreter  ;$04C3E8 |
    BCS CODE_04C402               ;$04C3EC |
    JSL.L CODE_FL_03BBBE          ;$04C3EE |
    JSL.L CODE_FL_03CD99          ;$04C3F2 |
    LDA.W Obj_VAR4,Y              ;$04C3F6 |
    BEQ CODE_04C3FF               ;$04C3F9 |
    JML.L CODE_JL_049198          ;$04C3FB |

CODE_04C3FF:
    JMP.W CODE_JL_04830C          ;$04C3FF |

CODE_04C402:
    JML.L CODE_JL_0490FD          ;$04C402 |

CODE_04C406:
    LDX.W #$0006                  ;$04C406 |
    JMP.W CODE_JP_04C389          ;$04C409 |
    LDA.W #$2182                  ;$04C40C |
    LDX.W #$00C4                  ;$04C40F |
    JSL.L SetScriptPointer        ;$04C412 |
    LDA.W #$C41C                  ;$04C416 |
    STA.W Obj_TickCallbackAddr,Y  ;$04C419 |
    JSL.L AS_BeginAltInterpreter  ;$04C41C |
    BCS CODE_04C436               ;$04C420 |
    JSL.L CODE_FL_03BBBE          ;$04C422 |
    JSL.L CODE_FL_03CD99          ;$04C426 |
    LDA.W Obj_VAR4,Y              ;$04C42A |
    BEQ CODE_04C433               ;$04C42D |
    JML.L CODE_JL_049198          ;$04C42F |

CODE_04C433:
    JMP.W CODE_JL_04830C          ;$04C433 |

CODE_04C436:
    JML.L CODE_JL_0490FD          ;$04C436 |
    LDA.W #$0000                  ;$04C43A |
    STA.B WorkRAM_Start           ;$04C43D |
    LDA.W #$0008                  ;$04C43F |
    LDX.W #$0000                  ;$04C442 |
    LDY.W #$0006                  ;$04C445 |
    JSL.L CODE_FL_038016          ;$04C448 |
    JSL.L CODE_FL_03ACE9          ;$04C44C |
    LDA.W #$003F                  ;$04C450 |
    STA.W Obj_VAR3,Y              ;$04C453 |
    LDA.W #$0001                  ;$04C456 |
    STA.W $7441,Y                 ;$04C459 |
    LDA.W #$2214                  ;$04C45C |
    LDX.W #$00C4                  ;$04C45F |
    JSL.L SetScriptPointer        ;$04C462 |
    LDA.W #$C46C                  ;$04C466 |
    STA.W Obj_TickCallbackAddr,Y  ;$04C469 |
    STZ.W $7563                   ;$04C46C |
    TYX                           ;$04C46F |
    DEC.W Obj_VAR3,X              ;$04C470 |
    BEQ CODE_04C4B5               ;$04C473 |
    JSL.L AS_BeginAltInterpreter  ;$04C475 |
    LDX.W #$0000                  ;$04C479 |
    LDY.W #$0022                  ;$04C47C |
    JSL.L CODE_FL_03ADD1          ;$04C47F |
    JSL.L CODE_FL_03B420          ;$04C483 |
    BEQ CODE_04C490               ;$04C487 |
    PHP                           ;$04C489 |
    LDA.W Obj_VAR2,Y              ;$04C48A |
    BNE CODE_04C497               ;$04C48D |
    PLP                           ;$04C48F |

CODE_04C490:
    JSL.L CODE_FL_03C001          ;$04C490 |
    JMP.W CODE_JL_04830C          ;$04C494 |

CODE_04C497:
    PLP                           ;$04C497 |
    BPL CODE_04C49E               ;$04C498 |
    JML.L CODE_JL_0490E3          ;$04C49A |

CODE_04C49E:
    JSL.L CODE_FL_03973E          ;$04C49E |
    LDA.W #$2278                  ;$04C4A2 |
    LDX.W #$00C4                  ;$04C4A5 |
    JSL.L SetScriptPointer        ;$04C4A8 |
    LDA.W #$C4BD                  ;$04C4AC |
    STA.W Obj_TickCallbackAddr,Y  ;$04C4AF |
    JMP.W CODE_JL_04836E          ;$04C4B2 |

CODE_04C4B5:
    JSL.L CODE_FL_03973E          ;$04C4B5 |
    JML.L CODE_JL_0490FD          ;$04C4B9 |
    JSL.L AS_BeginAltInterpreter  ;$04C4BD |
    BCS CODE_04C4D3               ;$04C4C1 |
    JSL.L CODE_FL_03B9C2          ;$04C4C3 |
    LDA.W Obj_VAR4,Y              ;$04C4C7 |
    BEQ CODE_04C4D0               ;$04C4CA |
    JML.L CODE_JL_049198          ;$04C4CC |

CODE_04C4D0:
    JMP.W CODE_JL_04830C          ;$04C4D0 |

CODE_04C4D3:
    JML.L CODE_JL_0490FD          ;$04C4D3 |
    LDA.W #$0001                  ;$04C4D7 |
    STA.W $7441,Y                 ;$04C4DA |
    STA.W $7449,Y                 ;$04C4DD |
    STA.W $740B,Y                 ;$04C4E0 |
    LDA.W #$0000                  ;$04C4E3 |
    STA.W $35E3,Y                 ;$04C4E6 |
    LDA.W #$0000                  ;$04C4E9 |
    LDX.W #$88D0                  ;$04C4EC |
    JSL.L CODE_FL_03D6A0          ;$04C4EF |
    JSL.L CODE_FL_03ACE9          ;$04C4F3 |
    LDA.W #$0004                  ;$04C4F7 |
    STA.W $747D,Y                 ;$04C4FA |
    LDA.W #$FFFF                  ;$04C4FD |
    STA.W $7481,Y                 ;$04C500 |
    LDA.W #$00C5                  ;$04C503 |
    JSL.L PlaySFX                 ;$04C506 |
    LDY.B $39                     ;$04C50A |
    LDA.W #$00C2                  ;$04C50C |
    STA.W Obj_Pose,Y              ;$04C50F |
    LDA.W #$C518                  ;$04C512 |
    STA.W Obj_TickCallbackAddr,Y  ;$04C515 |
    LDA.W $7481,Y                 ;$04C518 |
    BEQ CODE_04C534               ;$04C51B |
    BPL CODE_04C526               ;$04C51D |
    JSL.L CODE_FL_03B9C2          ;$04C51F |
    JMP.W CODE_JL_04830C          ;$04C523 |

CODE_04C526:
    JSL.L CODE_FL_03CCE4          ;$04C526 |
    LDA.W #$0000                  ;$04C52A |
    STA.W $747D,Y                 ;$04C52D |
    JML.L CODE_JL_049098          ;$04C530 |

CODE_04C534:
    LDA.W #$0005                  ;$04C534 |
    STA.W $747D,Y                 ;$04C537 |
    LDA.W #$00B4                  ;$04C53A |
    STA.W $7509,Y                 ;$04C53D |
    LDA.W $36FA,Y                 ;$04C540 |
    STA.W $750D,Y                 ;$04C543 |
    LDA.W #$0000                  ;$04C546 |
    STA.W Obj_VAR4,Y              ;$04C549 |
    LDA.W #$00C4                  ;$04C54C |
    STA.W Obj_Pose,Y              ;$04C54F |
    LDA.W #$C558                  ;$04C552 |
    STA.W Obj_TickCallbackAddr,Y  ;$04C555 |
    JSL.L CODE_FL_03CDC4          ;$04C558 |
    BCS CODE_04C581               ;$04C55C |
    JSL.L CODE_FL_03A4A4          ;$04C55E |
    JSL.L CODE_FL_03B3FC          ;$04C562 |
    BEQ CODE_04C577               ;$04C566 |
    JSL.L CODE_FL_03CDEF          ;$04C568 |
    BCS CODE_04C577               ;$04C56C |
    TYX                           ;$04C56E |
    DEC.W $7509,X                 ;$04C56F |
    BEQ CODE_04C577               ;$04C572 |
    JMP.W CODE_JL_04830C          ;$04C574 |

CODE_04C577:
    LDA.W #$0000                  ;$04C577 |
    STA.W $747D,Y                 ;$04C57A |
    JML.L CODE_JL_049098          ;$04C57D |

CODE_04C581:
    LDA.W #$00AC                  ;$04C581 |
    STA.W Obj_Pose,Y              ;$04C584 |
    LDA.W #$C5B4                  ;$04C587 |
    STA.W Obj_TickCallbackAddr,Y  ;$04C58A |
    LDA.W #$0006                  ;$04C58D |
    STA.W $747D,Y                 ;$04C590 |
    LDX.W #$0006                  ;$04C593 |
    LDA.W $36FA,Y                 ;$04C596 |
    CMP.W $750D,Y                 ;$04C599 |
    BEQ CODE_04C5A7               ;$04C59C |
    LDA.W #$0007                  ;$04C59E |
    STA.W $747D,Y                 ;$04C5A1 |
    LDX.W #$0003                  ;$04C5A4 |

CODE_04C5A7:
    TXA                           ;$04C5A7 |
    STA.W $7509,Y                 ;$04C5A8 |
    LDA.W #$00C7                  ;$04C5AB |
    JSL.L PlaySFX                 ;$04C5AE |
    LDY.B $39                     ;$04C5B2 |
    TYX                           ;$04C5B4 |
    DEC.W $7509,X                 ;$04C5B5 |
    BEQ CODE_04C5C1               ;$04C5B8 |
    JSL.L CODE_FL_03B9C2          ;$04C5BA |
    JMP.W CODE_JL_04830C          ;$04C5BE |

CODE_04C5C1:
    LDA.W #$0008                  ;$04C5C1 |
    JSL.L CODE_FL_03CCE1          ;$04C5C4 |
    LDA.W #$2292                  ;$04C5C8 |
    LDX.W #$00C4                  ;$04C5CB |
    JSL.L SetScriptPointer        ;$04C5CE |
    LDA.W #$C5D8                  ;$04C5D2 |
    STA.W Obj_TickCallbackAddr,Y  ;$04C5D5 |
    JSL.L AS_BeginAltInterpreter  ;$04C5D8 |
    BCS CODE_04C5E9               ;$04C5DC |
    JSL.L CODE_FL_03A4A4          ;$04C5DE |
    JSL.L CODE_FL_03B3FC          ;$04C5E2 |
    JMP.W CODE_JL_04830C          ;$04C5E6 |

CODE_04C5E9:
    JML.L CODE_JL_0490FD          ;$04C5E9 |
    LDA.W #$229F                  ;$04C5ED |
    LDX.W #$00C4                  ;$04C5F0 |
    JSL.L SetScriptPointer        ;$04C5F3 |
    LDA.W #$C5FD                  ;$04C5F7 |
    STA.W Obj_TickCallbackAddr,Y  ;$04C5FA |
    JSL.L AS_BeginAltInterpreter  ;$04C5FD |
    BCS CODE_04C60E               ;$04C601 |
    JSL.L CODE_FL_03BBBE          ;$04C603 |
    JSL.L CODE_FL_03CD99          ;$04C607 |
    JMP.W CODE_JL_04830C          ;$04C60B |

CODE_04C60E:
    JMP.W CODE_JP_04C30D          ;$04C60E |
    LDY.B $39                     ;$04C611 |
    SEP #$20                      ;$04C613 |
    LDA.B #$04                    ;$04C615 |
    STA.W Obj_TickCallbackBank,Y  ;$04C617 |
    REP #$20                      ;$04C61A |
    JMP.W (DATA8_04C61F,X)        ;$04C61C |

DATA8_04C61F:
    db $59,$C6,$6D,$C6,$81,$C6,$95,$C6;$04C61F |
    db $A9,$C6,$0B,$C7,$27,$C7,$2A,$C7;$04C627 |
    db $49,$C7,$72,$C7,$57,$C6,$57,$C6;$04C62F |
    db $24,$C8,$0B,$88,$84,$87,$C3,$87;$04C637 |
    db $86,$C7,$9C,$C7,$B3,$C7,$D2,$8C;$04C63F |
    db $57,$C6,$57,$C6,$57,$C6,$57,$C6;$04C647 |
    db $CF,$C8,$57,$C6,$D7,$C6,$57,$C6;$04C64F |

CODE_04C657:
    BRA CODE_04C657               ;$04C657 |

CODE_JP_04C659:
    JSL.L CODE_FL_0482FD          ;$04C659 |
    LDX.W #$0000                  ;$04C65D |
    JSL.L CODE_FL_038DBA          ;$04C660 |
    LDA.W #$855A                  ;$04C664 |
    STA.W Obj_TickCallbackAddr,Y  ;$04C667 |
    JMP.W CODE_JP_04855A          ;$04C66A |
    JSL.L CODE_FL_0482FD          ;$04C66D |
    LDX.W #$0002                  ;$04C671 |
    JSL.L CODE_FL_038DBA          ;$04C674 |
    LDA.W #$859B                  ;$04C678 |
    STA.W Obj_TickCallbackAddr,Y  ;$04C67B |
    JMP.W CODE_JP_04859B          ;$04C67E |
    JSL.L CODE_FL_0482FD          ;$04C681 |
    LDX.W #$0004                  ;$04C685 |
    JSL.L CODE_FL_038DBA          ;$04C688 |
    LDA.W #$85D8                  ;$04C68C |
    STA.W Obj_TickCallbackAddr,Y  ;$04C68F |
    JMP.W CODE_JP_0485D8          ;$04C692 |
    JSL.L CODE_FL_0482FD          ;$04C695 |
    LDX.W #$0006                  ;$04C699 |
    JSL.L CODE_FL_038DBA          ;$04C69C |
    LDA.W #$863A                  ;$04C6A0 |
    STA.W Obj_TickCallbackAddr,Y  ;$04C6A3 |
    JMP.W CODE_JP_04863A          ;$04C6A6 |
    JSL.L CODE_FL_0482FD          ;$04C6A9 |
    LDA.W #$0025                  ;$04C6AD |
    JSL.L PlaySFX                 ;$04C6B0 |
    LDY.B $39                     ;$04C6B4 |
    LDX.W #$0008                  ;$04C6B6 |
    JSL.L CODE_FL_038DBA          ;$04C6B9 |
    LDA.W #$0B5A                  ;$04C6BD |
    LDX.W #$00C4                  ;$04C6C0 |
    JSL.L SetScriptPointer        ;$04C6C3 |
    LDA.W #$C6CD                  ;$04C6C7 |
    STA.W Obj_TickCallbackAddr,Y  ;$04C6CA |
    LDX.W #$005E                  ;$04C6CD |
    JSL.L CODE_FL_039590          ;$04C6D0 |
    JMP.W CODE_JP_048619          ;$04C6D4 |
    LDX.W #$0034                  ;$04C6D7 |
    JSL.L CODE_FL_038DBA          ;$04C6DA |
    LDA.W #$1118                  ;$04C6DE |
    JSL.L CODE_FL_0581A9          ;$04C6E1 |
    LDA.W #$0047                  ;$04C6E5 |
    JSL.L PlaySFX                 ;$04C6E8 |
    LDY.B $39                     ;$04C6EC |
    JSL.L CODE_FL_03ACE9          ;$04C6EE |
    LDA.W #$004C                  ;$04C6F2 |
    STA.W Obj_Pose,Y              ;$04C6F5 |
    LDA.W #$0B96                  ;$04C6F8 |
    LDX.W #$00C4                  ;$04C6FB |
    JSL.L SetScriptPointer        ;$04C6FE |
    LDA.W #$8673                  ;$04C702 |
    STA.W Obj_TickCallbackAddr,Y  ;$04C705 |
    JMP.W CODE_JP_048673          ;$04C708 |
    JSL.L CODE_FL_028E58          ;$04C70B |
    JSL.L CODE_FL_03F398          ;$04C70F |
    BCC CODE_04C724               ;$04C713 |
    JSL.L CODE_FL_03ACE9          ;$04C715 |
    LDA.W $36EA,Y                 ;$04C719 |
    BEQ CODE_04C721               ;$04C71C |
    JMP.W CODE_JP_04C659          ;$04C71E |

CODE_04C721:
    JMP.W CODE_JP_04C772          ;$04C721 |

CODE_04C724:
    JMP.W CODE_JP_04888E          ;$04C724 |
    JMP.W CODE_JP_048958          ;$04C727 |
    JSL.L CODE_FL_0482FD          ;$04C72A |
    LDX.W #$000E                  ;$04C72E |
    JSL.L CODE_FL_038DBA          ;$04C731 |
    LDA.W #$0020                  ;$04C735 |
    JSL.L CODE_FL_0581A9          ;$04C738 |
    JSL.L CODE_FL_03C2A9          ;$04C73C |
    LDA.W #$86E9                  ;$04C740 |
    STA.W Obj_TickCallbackAddr,Y  ;$04C743 |
    JMP.W CODE_JP_0486E9          ;$04C746 |
    JSL.L CODE_FL_0482FD          ;$04C749 |
    LDX.W #$0010                  ;$04C74D |
    JSL.L CODE_FL_038DBA          ;$04C750 |
    LDA.W #$0020                  ;$04C754 |
    JSL.L CODE_FL_0581A9          ;$04C757 |
    JSL.L CODE_FL_03C2A9          ;$04C75B |
    LDA.W #$02A0                  ;$04C75F |
    STA.W $37A2,Y                 ;$04C762 |
    JSL.L CODE_FL_03AC95          ;$04C765 |
    LDA.W #$8745                  ;$04C769 |
    STA.W Obj_TickCallbackAddr,Y  ;$04C76C |
    JMP.W CODE_JP_048745          ;$04C76F |

CODE_JP_04C772:
    JSL.L CODE_FL_0482FD          ;$04C772 |
    LDX.W #$0012                  ;$04C776 |
    JSL.L CODE_FL_038DBA          ;$04C779 |
    LDA.W #$8836                  ;$04C77D |
    STA.W Obj_TickCallbackAddr,Y  ;$04C780 |
    JMP.W CODE_JP_048836          ;$04C783 |
    LDX.W #$0020                  ;$04C786 |
    JSL.L CODE_FL_038DBA          ;$04C789 |
    LDA.W #$006E                  ;$04C78D |
    STA.W Obj_Pose,Y              ;$04C790 |
    LDA.W #$8CB2                  ;$04C793 |
    STA.W Obj_TickCallbackAddr,Y  ;$04C796 |
    JMP.W CODE_JP_048CB2          ;$04C799 |
    LDX.W #$0022                  ;$04C79C |
    JSL.L CODE_FL_038DBA          ;$04C79F |
    JSL.L CODE_FL_03C31C          ;$04C7A3 |
    LDA.W #$002D                  ;$04C7A7 |
    JSL.L PlaySFX                 ;$04C7AA |
    LDY.B $39                     ;$04C7AE |
    JMP.W CODE_JP_04C772          ;$04C7B0 |
    LDX.W #$0024                  ;$04C7B3 |
    JSL.L CODE_FL_038DBA          ;$04C7B6 |
    LDA.W #$C7C0                  ;$04C7BA |
    STA.W Obj_TickCallbackAddr,Y  ;$04C7BD |
    LDY.W #$0010                  ;$04C7C0 |
    JSL.L CODE_FL_03AE29          ;$04C7C3 |
    LDX.W #$000A                  ;$04C7C7 |
    LDA.W #$0008                  ;$04C7CA |
    LDY.W #$FE30                  ;$04C7CD |
    JSL.L CODE_FL_03B307          ;$04C7D0 |
    JSL.L CODE_FL_03A4A4          ;$04C7D4 |
    JSL.L CODE_FL_03EDB6          ;$04C7D8 |
    JSL.L CODE_FL_03B420          ;$04C7DC |
    JSL.L CODE_FL_039DC4          ;$04C7E0 |
    JSR.W (DATA8_04C7F6,X)        ;$04C7E4 |
    JSL.L CODE_FL_03F5C3          ;$04C7E7 |
    JSL.L CODE_FL_03EE38          ;$04C7EB |
    JSL.L CODE_FL_03EEC5          ;$04C7EF |
    JMP.W CODE_JL_04830C          ;$04C7F3 |

DATA8_04C7F6:
    db $FC,$C7,$FC,$C7,$1D,$C8    ;$04C7F6 |
    LDX.W #$123E                  ;$04C7FC |
    JSL.L CODE_FL_03960B          ;$04C7FF |
    LDA.W $74CD,Y                 ;$04C803 |
    AND.W #$FF00                  ;$04C806 |
    CMP.W #$0200                  ;$04C809 |
    BNE CODE_04C81C               ;$04C80C |
    LDA.W $7AC1                   ;$04C80E |
    BEQ CODE_04C81C               ;$04C811 |
    LDA.W #$003F                  ;$04C813 |
    JSL.L PlaySFX                 ;$04C816 |
    LDY.B $39                     ;$04C81A |

CODE_04C81C:
    RTS                           ;$04C81C |
    LDA.W #$006E                  ;$04C81D |
    STA.W Obj_Pose,Y              ;$04C820 |
    RTS                           ;$04C823 |
    LDA.W $36BE,Y                 ;$04C824 |
    CMP.W #$0029                  ;$04C827 |
    BCC CODE_04C82F               ;$04C82A |
    JMP.W CODE_JP_04C8A2          ;$04C82C |

CODE_04C82F:
    LDA.W #$0000                  ;$04C82F |
    STA.W $36BE,Y                 ;$04C832 |
    LDX.W #$0018                  ;$04C835 |
    JSL.L CODE_FL_038DBA          ;$04C838 |
    LDA.W $36FA,Y                 ;$04C83C |
    EOR.W #$8000                  ;$04C83F |
    STA.W $7509,Y                 ;$04C842 |
    LDA.W #$2EDC                  ;$04C845 |
    LDX.W #$00C4                  ;$04C848 |
    JSL.L SetScriptPointer        ;$04C84B |
    LDA.W #$C855                  ;$04C84F |
    STA.W Obj_TickCallbackAddr,Y  ;$04C852 |
    JSL.L AS_BeginAltInterpreter  ;$04C855 |
    LDA.W $7AC1                   ;$04C859 |
    BNE CODE_04C863               ;$04C85C |
    LDA.W Obj_VAR2,Y              ;$04C85E |
    BEQ CODE_04C870               ;$04C861 |

CODE_04C863:
    LDA.W $368E,Y                 ;$04C863 |
    AND.W ButtonMap_P2Attack,Y    ;$04C866 |
    PHP                           ;$04C869 |
    LDY.W #$0004                  ;$04C86A |
    PLP                           ;$04C86D |
    BEQ CODE_04C873               ;$04C86E |

CODE_04C870:
    LDY.W #$0020                  ;$04C870 |

CODE_04C873:
    LDX.W #$0006                  ;$04C873 |
    JSL.L CODE_FL_03ADD1          ;$04C876 |
    JSL.L CODE_FL_03B6E7          ;$04C87A |
    BEQ CODE_04C890               ;$04C87E |
    BPL CODE_04C89E               ;$04C880 |
    LDA.W $368E,Y                 ;$04C882 |
    AND.W ButtonMap_P2Attack,Y    ;$04C885 |
    BEQ CODE_04C89E               ;$04C888 |
    LDA.W #$FFF8                  ;$04C88A |
    STA.W Obj_YSpeed,Y            ;$04C88D |

CODE_04C890:
    JSL.L CODE_FL_03EE38          ;$04C890 |
    LDA.W Obj_YSpeed,Y            ;$04C894 |
    BEQ CODE_04C89B               ;$04C897 |
    BPL CODE_04C89E               ;$04C899 |

CODE_04C89B:
    JMP.W CODE_JL_04830C          ;$04C89B |

CODE_04C89E:
    JML.L CODE_JL_049098          ;$04C89E |

CODE_JP_04C8A2:
    LDX.W #$001C                  ;$04C8A2 |
    JSL.L CODE_FL_038DBA          ;$04C8A5 |
    LDA.W #$0601                  ;$04C8A9 |
    STA.W $74E9,Y                 ;$04C8AC |
    LDA.W $36FA,Y                 ;$04C8AF |
    EOR.W #$8000                  ;$04C8B2 |
    STA.W $7509,Y                 ;$04C8B5 |
    LDA.W #$2EFA                  ;$04C8B8 |
    LDX.W #$00C4                  ;$04C8BB |
    JSL.L SetScriptPointer        ;$04C8BE |
    LDA.W #$C8C8                  ;$04C8C2 |
    STA.W Obj_TickCallbackAddr,Y  ;$04C8C5 |
    JSL.L AS_BeginAltInterpreter  ;$04C8C8 |
    JMP.W CODE_JP_04879C          ;$04C8CC |
    LDA.W $748D,Y                 ;$04C8CF |
    CMP.W #$0002                  ;$04C8D2 |
    BNE CODE_04C8DA               ;$04C8D5 |
    JMP.W CODE_JP_04CCCA          ;$04C8D7 |

CODE_04C8DA:
    LDX.W #$002E                  ;$04C8DA |
    JSL.L CODE_FL_038DBA          ;$04C8DD |
    JSL.L CODE_FL_03C8C5          ;$04C8E1 |
    BCC CODE_04C8EA               ;$04C8E5 |
    JMP.W CODE_JP_04C951          ;$04C8E7 |

CODE_04C8EA:
    LDA.W #$0000                  ;$04C8EA |
    STA.B WorkRAM_Start           ;$04C8ED |
    LDA.W #$0000                  ;$04C8EF |
    LDX.W #$0000                  ;$04C8F2 |
    LDY.W #$0008                  ;$04C8F5 |
    JSL.L CODE_FL_038016          ;$04C8F8 |
    LDA.W #$2C9C                  ;$04C8FC |
    LDX.W #$00C4                  ;$04C8FF |
    JSL.L SetScriptPointer        ;$04C902 |
    LDA.W #$C90C                  ;$04C906 |
    STA.W Obj_TickCallbackAddr,Y  ;$04C909 |
    JSL.L AS_BeginAltInterpreter  ;$04C90C |
    JSL.L CODE_FL_03AC54          ;$04C910 |
    JSL.L CODE_FL_03BA8D          ;$04C914 |
    JSL.L CODE_FL_03CF68          ;$04C918 |
    BCS CODE_04C939               ;$04C91C |
    LDA.W $36EA,Y                 ;$04C91E |
    BEQ CODE_04C932               ;$04C921 |
    JSL.L CODE_FL_03EDE0          ;$04C923 |
    JSL.L CODE_FL_03EE21          ;$04C927 |
    JSL.L CODE_FL_03EEC5          ;$04C92B |
    JMP.W CODE_JL_04830C          ;$04C92F |

CODE_04C932:
    JSL.L CODE_FL_03EDE0          ;$04C932 |
    JMP.W CODE_JL_04830C          ;$04C936 |

CODE_04C939:
    LDA.W #$C946                  ;$04C939 |
    STA.W Obj_TickCallbackAddr,Y  ;$04C93C |
    JSL.L CODE_FL_03AD32          ;$04C93F |
    JMP.W CODE_JL_04836E          ;$04C943 |
    LDX.W #$0030                  ;$04C946 |
    JSL.L CODE_FL_038DBA          ;$04C949 |
    JSL.L CODE_FL_03C8EE          ;$04C94D |

CODE_JP_04C951:
    LDA.W #$0000                  ;$04C951 |
    STA.W $36BE,Y                 ;$04C954 |
    JMP.W (DATA8_04C95A,X)        ;$04C957 |

DATA8_04C95A:
    db $68,$C9,$90,$C9,$B8,$C9,$0A,$CA;$04C95A |
    db $A3,$CA,$35,$CB,$84,$CB    ;$04C962 |
    LDA.W #$042E                  ;$04C968 |
    JSL.L CODE_FL_0581A9          ;$04C96B |
    LDA.W #$2CB3                  ;$04C96F |
    LDX.W #$00C4                  ;$04C972 |
    JSL.L SetScriptPointer        ;$04C975 |
    LDA.W #$C97F                  ;$04C979 |
    STA.W Obj_TickCallbackAddr,Y  ;$04C97C |
    JSL.L AS_BeginAltInterpreter  ;$04C97F |
    BCS CODE_04C98C               ;$04C983 |
    JSL.L CODE_FL_03B9D0          ;$04C985 |
    JMP.W CODE_JL_04830C          ;$04C989 |

CODE_04C98C:
    JML.L CODE_JL_0490FD          ;$04C98C |
    LDA.W #$043A                  ;$04C990 |
    JSL.L CODE_FL_0581A9          ;$04C993 |
    LDA.W #$2CC5                  ;$04C997 |
    LDX.W #$00C4                  ;$04C99A |
    JSL.L SetScriptPointer        ;$04C99D |
    LDA.W #$C9A7                  ;$04C9A1 |
    STA.W Obj_TickCallbackAddr,Y  ;$04C9A4 |
    JSL.L AS_BeginAltInterpreter  ;$04C9A7 |
    BCS CODE_04C9B4               ;$04C9AB |
    JSL.L CODE_FL_03B9D0          ;$04C9AD |
    JMP.W CODE_JL_04830C          ;$04C9B1 |

CODE_04C9B4:
    JML.L CODE_JL_0490FD          ;$04C9B4 |
    JSL.L CODE_FL_03ACDE          ;$04C9B8 |
    LDA.W #$0446                  ;$04C9BC |
    JSL.L CODE_FL_0581A9          ;$04C9BF |
    LDA.W #$2CE7                  ;$04C9C3 |
    LDX.W #$00C4                  ;$04C9C6 |
    JSL.L SetScriptPointer        ;$04C9C9 |
    LDA.W #$C9D3                  ;$04C9CD |
    STA.W Obj_TickCallbackAddr,Y  ;$04C9D0 |
    JSL.L AS_BeginAltInterpreter  ;$04C9D3 |
    BCS CODE_04C9F0               ;$04C9D7 |
    JSL.L CODE_FL_03A4A4          ;$04C9D9 |
    JSL.L CODE_FL_03B420          ;$04C9DD |
    BEQ CODE_04C9E5               ;$04C9E1 |
    BPL CODE_04C9FD               ;$04C9E3 |

CODE_04C9E5:
    BCS CODE_04C9F8               ;$04C9E5 |
    BPL CODE_04C9ED               ;$04C9E7 |
    TYX                           ;$04C9E9 |
    STZ.W $7667,X                 ;$04C9EA |

CODE_04C9ED:
    JMP.W CODE_JL_04830C          ;$04C9ED |

CODE_04C9F0:
    JSL.L CODE_FL_03BD4F          ;$04C9F0 |
    JML.L CODE_JL_0490FD          ;$04C9F4 |

CODE_04C9F8:
    LDA.W #$0004                  ;$04C9F8 |
    BRA CODE_04CA00               ;$04C9FB |

CODE_04C9FD:
    LDA.W #$0000                  ;$04C9FD |

CODE_04CA00:
    PHA                           ;$04CA00 |
    JSL.L CODE_FL_03BD4F          ;$04CA01 |
    PLA                           ;$04CA05 |
    JML.L CODE_JL_0490EB          ;$04CA06 |
    LDA.W #$0000                  ;$04CA0A |
    STA.W $35E3,Y                 ;$04CA0D |
    LDA.W #$0000                  ;$04CA10 |
    LDX.W #$88D0                  ;$04CA13 |
    JSL.L CODE_FL_03D6A0          ;$04CA16 |
    JSL.L CODE_FL_03ACDE          ;$04CA1A |
    LDA.W #$0452                  ;$04CA1E |
    JSL.L CODE_FL_0581A9          ;$04CA21 |
    LDA.W #$2D12                  ;$04CA25 |
    LDX.W #$00C4                  ;$04CA28 |
    JSL.L SetScriptPointer        ;$04CA2B |
    LDA.W #$CA35                  ;$04CA2F |
    STA.W Obj_TickCallbackAddr,Y  ;$04CA32 |
    JSL.L AS_BeginAltInterpreter  ;$04CA35 |
    BCS CODE_04CA52               ;$04CA39 |
    JSL.L CODE_FL_03CF06          ;$04CA3B |
    JSL.L CODE_FL_03A4A4          ;$04CA3F |
    JSL.L CODE_FL_03B420          ;$04CA43 |
    BPL CODE_04CA4D               ;$04CA47 |
    TYX                           ;$04CA49 |
    STZ.W $7667,X                 ;$04CA4A |

CODE_04CA4D:
    BCS CODE_04CA5A               ;$04CA4D |
    JMP.W CODE_JL_04830C          ;$04CA4F |

CODE_04CA52:
    JSL.L CODE_FL_03BD4F          ;$04CA52 |
    JML.L CODE_JL_0490FD          ;$04CA56 |

CODE_04CA5A:
    JSL.L CODE_FL_03AD1A          ;$04CA5A |
    JSL.L CODE_FL_058151          ;$04CA5E |
    LDA.W #$2D49                  ;$04CA62 |
    LDX.W #$00C4                  ;$04CA65 |
    JSL.L SetScriptPointer        ;$04CA68 |
    LDA.W #$CA72                  ;$04CA6C |
    STA.W Obj_TickCallbackAddr,Y  ;$04CA6F |
    JSL.L AS_BeginAltInterpreter  ;$04CA72 |
    BCS CODE_04CA89               ;$04CA76 |
    JSL.L CODE_FL_03A4A4          ;$04CA78 |
    JSL.L CODE_FL_03B420          ;$04CA7C |
    BEQ CODE_04CA84               ;$04CA80 |
    BPL CODE_04CA96               ;$04CA82 |

CODE_04CA84:
    BCS CODE_04CA91               ;$04CA84 |
    JMP.W CODE_JL_04830C          ;$04CA86 |

CODE_04CA89:
    JSL.L CODE_FL_03BD4F          ;$04CA89 |
    JML.L CODE_JL_0490FD          ;$04CA8D |

CODE_04CA91:
    LDA.W #$0006                  ;$04CA91 |
    BRA CODE_04CA99               ;$04CA94 |

CODE_04CA96:
    LDA.W #$0000                  ;$04CA96 |

CODE_04CA99:
    PHA                           ;$04CA99 |
    JSL.L CODE_FL_03BD4F          ;$04CA9A |
    PLA                           ;$04CA9E |
    JML.L CODE_JL_0490EB          ;$04CA9F |
    LDA.W #$0000                  ;$04CAA3 |
    STA.W $35E3,Y                 ;$04CAA6 |
    LDA.W #$0000                  ;$04CAA9 |
    LDX.W #$88D0                  ;$04CAAC |
    JSL.L CODE_FL_03D6A0          ;$04CAAF |
    JSL.L CODE_FL_03ACDE          ;$04CAB3 |
    LDA.W #$FFFE                  ;$04CAB7 |
    STA.W $7509,Y                 ;$04CABA |
    JSL.L CODE_FL_058610          ;$04CABD |
    LDA.W #$2D5B                  ;$04CAC1 |
    LDX.W #$00C4                  ;$04CAC4 |
    JSL.L SetScriptPointer        ;$04CAC7 |
    LDA.W #$CAD1                  ;$04CACB |
    STA.W Obj_TickCallbackAddr,Y  ;$04CACE |
    TYX                           ;$04CAD1 |
    INC.W $7509,X                 ;$04CAD2 |
    BNE CODE_04CAEA               ;$04CAD5 |
    JSL.L CODE_FL_058413          ;$04CAD7 |
    BCC CODE_04CAEA               ;$04CADB |
    LDA.W #$0005                  ;$04CADD |
    JSL.L CODE_FL_03CC3D          ;$04CAE0 |
    LDX.W #$000C                  ;$04CAE4 |
    JMP.W CODE_JP_04C951          ;$04CAE7 |

CODE_04CAEA:
    JSL.L AS_BeginAltInterpreter  ;$04CAEA |
    BCS CODE_04CB2D               ;$04CAEE |
    JSL.L CODE_FL_03CF91          ;$04CAF0 |
    BCS CODE_04CAFD               ;$04CAF4 |
    LDY.W #$0004                  ;$04CAF6 |
    JSL.L CODE_FL_03B04F          ;$04CAF9 |

CODE_04CAFD:
    JSL.L CODE_FL_03A4A4          ;$04CAFD |
    JSL.L CODE_FL_03B420          ;$04CB01 |
    LDA.W Obj_VAR4,Y              ;$04CB05 |
    BNE CODE_04CB2A               ;$04CB08 |
    BCS CODE_04CB20               ;$04CB0A |
    LDA.W P1_Frame_Gameplay,Y     ;$04CB0C |
    AND.W ButtonMap_P2Shield,Y    ;$04CB0F |
    BNE CODE_04CB20               ;$04CB12 |
    LDA.W #$0010                  ;$04CB14 |
    LDX.W #$0010                  ;$04CB17 |
    JSL.L CODE_FL_039C8E          ;$04CB1A |
    BCC CODE_04CB2A               ;$04CB1E |

CODE_04CB20:
    LDA.W #$2DBF                  ;$04CB20 |
    LDX.W #$00C4                  ;$04CB23 |
    JSL.L SetScriptPointer        ;$04CB26 |

CODE_04CB2A:
    JMP.W CODE_JL_04830C          ;$04CB2A |

CODE_04CB2D:
    JSL.L CODE_FL_03CFF0          ;$04CB2D |
    JML.L CODE_JL_0490FD          ;$04CB31 |
    LDA.W #$0001                  ;$04CB35 |
    STA.W $7441,Y                 ;$04CB38 |
    STA.W $7449,Y                 ;$04CB3B |
    STA.W $740B,Y                 ;$04CB3E |
    JSL.L CODE_FL_03ACDE          ;$04CB41 |
    LDA.W #$0004                  ;$04CB45 |
    STA.W $747D,Y                 ;$04CB48 |
    LDA.W #$2DF1                  ;$04CB4B |
    LDX.W #$00C4                  ;$04CB4E |
    JSL.L SetScriptPointer        ;$04CB51 |
    LDA.W #$CB5B                  ;$04CB55 |
    STA.W Obj_TickCallbackAddr,Y  ;$04CB58 |
    JSL.L AS_BeginAltInterpreter  ;$04CB5B |
    BCS CODE_04CB6E               ;$04CB5F |
    JSL.L CODE_FL_03A4A4          ;$04CB61 |
    JSL.L CODE_FL_03B3FC          ;$04CB65 |
    BEQ CODE_04CB79               ;$04CB69 |
    JMP.W CODE_JL_04830C          ;$04CB6B |

CODE_04CB6E:
    LDA.W #$0007                  ;$04CB6E |
    JSL.L CODE_FL_03CCE1          ;$04CB71 |
    JML.L CODE_JL_0490FD          ;$04CB75 |

CODE_04CB79:
    LDA.W #$0000                  ;$04CB79 |
    JSL.L CODE_FL_03CCE1          ;$04CB7C |
    JML.L CODE_JL_0490FD          ;$04CB80 |
    LDA.W #$0001                  ;$04CB84 |
    STA.W $7441,Y                 ;$04CB87 |
    STA.W $7449,Y                 ;$04CB8A |
    STA.W $7455,Y                 ;$04CB8D |
    STA.W $740B,Y                 ;$04CB90 |
    LDA.W #$0000                  ;$04CB93 |
    STA.W $35E3,Y                 ;$04CB96 |
    LDA.W #$0000                  ;$04CB99 |
    LDX.W #$88D0                  ;$04CB9C |
    JSL.L CODE_FL_03D6A0          ;$04CB9F |
    JSL.L CODE_FL_03ACDE          ;$04CBA3 |
    LDA.W #$FFFF                  ;$04CBA7 |
    STA.W $7509,Y                 ;$04CBAA |
    LDA.W #$0004                  ;$04CBAD |
    STA.W $747D,Y                 ;$04CBB0 |
    LDA.W #$2E37                  ;$04CBB3 |
    LDX.W #$00C4                  ;$04CBB6 |
    JSL.L SetScriptPointer        ;$04CBB9 |
    LDA.W #$CBC3                  ;$04CBBD |
    STA.W Obj_TickCallbackAddr,Y  ;$04CBC0 |
    LDA.W $7509,Y                 ;$04CBC3 |
    BPL CODE_04CBF8               ;$04CBC6 |
    JSL.L AS_BeginAltInterpreter  ;$04CBC8 |
    JSL.L CODE_FL_03A4A4          ;$04CBCC |
    LDA.W #$0000                  ;$04CBD0 |
    JSL.L CODE_FL_03AC7F          ;$04CBD3 |
    BCC CODE_04CBF5               ;$04CBD7 |
    LDA.W #$0014                  ;$04CBD9 |
    STA.W $7509,Y                 ;$04CBDC |
    LDA.W #$0005                  ;$04CBDF |
    STA.W $747D,Y                 ;$04CBE2 |
    LDA.W #$0000                  ;$04CBE5 |
    STA.W $35E3,Y                 ;$04CBE8 |
    JSL.L CODE_FL_03AD32          ;$04CBEB |
    LDA.W #$FFFF                  ;$04CBEF |
    STA.W Obj_Pose,Y              ;$04CBF2 |

CODE_04CBF5:
    JMP.W CODE_JL_04830C          ;$04CBF5 |

CODE_04CBF8:
    TXY                           ;$04CBF8 |
    DEC.W $7509,X                 ;$04CBF9 |
    BEQ CODE_04CBFF               ;$04CBFC |
    RTL                           ;$04CBFE |

CODE_04CBFF:
    LDA.W Screen_EntityPosY       ;$04CBFF |
    SEC                           ;$04CC02 |
    SBC.W Obj_YPosition,Y         ;$04CC03 |
    STA.W $76AF,Y                 ;$04CC06 |
    LDA.W #$8000                  ;$04CC09 |
    STA.W $76AB,Y                 ;$04CC0C |
    LDA.W #$1000                  ;$04CC0F |
    STA.W $769F,Y                 ;$04CC12 |
    JSL.L CODE_FL_03AD1A          ;$04CC15 |
    LDA.W #$0006                  ;$04CC19 |
    STA.W $747D,Y                 ;$04CC1C |
    LDA.W #$2E74                  ;$04CC1F |
    LDX.W #$00C4                  ;$04CC22 |
    JSL.L SetScriptPointer        ;$04CC25 |
    LDA.W #$CC2F                  ;$04CC29 |
    STA.W Obj_TickCallbackAddr,Y  ;$04CC2C |
    JSL.L AS_BeginAltInterpreter  ;$04CC2F |
    LDA.W $7509,Y                 ;$04CC33 |
    BNE CODE_04CC5A               ;$04CC36 |
    JSL.L CODE_FL_03A4A4          ;$04CC38 |
    JSL.L CODE_FL_03B420          ;$04CC3C |
    LDA.W $76AF,Y                 ;$04CC40 |
    BMI CODE_04CC57               ;$04CC43 |
    LDA.W $36EA,Y                 ;$04CC45 |
    BNE CODE_04CC67               ;$04CC48 |
    JSL.L CODE_FL_03AD32          ;$04CC4A |
    LDA.W #$1000                  ;$04CC4E |
    STA.W Obj_YSpeed,Y            ;$04CC51 |
    STA.W $7509,Y                 ;$04CC54 |

CODE_04CC57:
    JMP.W CODE_JL_04830C          ;$04CC57 |

CODE_04CC5A:
    JSL.L CODE_FL_03A4A4          ;$04CC5A |
    JSL.L CODE_FL_03B420          ;$04CC5E |
    BNE CODE_04CC67               ;$04CC62 |
    JMP.W CODE_JL_04830C          ;$04CC64 |

CODE_04CC67:
    LDA.W #$2E8C                  ;$04CC67 |
    LDX.W #$00C4                  ;$04CC6A |
    JSL.L SetScriptPointer        ;$04CC6D |
    LDA.W #$CC77                  ;$04CC71 |
    STA.W Obj_TickCallbackAddr,Y  ;$04CC74 |
    JSL.L AS_BeginAltInterpreter  ;$04CC77 |
    BCS CODE_04CC84               ;$04CC7B |
    JSL.L CODE_FL_03A4A4          ;$04CC7D |
    JMP.W CODE_JL_04830C          ;$04CC81 |

CODE_04CC84:
    LDA.W #$2EB6                  ;$04CC84 |
    LDX.W #$00C4                  ;$04CC87 |
    JSL.L SetScriptPointer        ;$04CC8A |
    LDA.W #$CC9B                  ;$04CC8E |
    STA.W Obj_TickCallbackAddr,Y  ;$04CC91 |
    LDA.W #$0007                  ;$04CC94 |
    JSL.L CODE_FL_03CCE1          ;$04CC97 |
    JSL.L AS_BeginAltInterpreter  ;$04CC9B |
    BCS CODE_04CCB5               ;$04CC9F |
    JSL.L CODE_FL_03A4A4          ;$04CCA1 |
    JSL.L CODE_FL_03B420          ;$04CCA5 |
    BEQ CODE_04CCAD               ;$04CCA9 |
    BPL CODE_04CCBD               ;$04CCAB |

CODE_04CCAD:
    LDA.W #$0008                  ;$04CCAD |
    BCS CODE_04CCC0               ;$04CCB0 |
    JMP.W CODE_JL_04830C          ;$04CCB2 |

CODE_04CCB5:
    JSL.L CODE_FL_03BD4F          ;$04CCB5 |
    JML.L CODE_JL_0490FD          ;$04CCB9 |

CODE_04CCBD:
    LDA.W #$0000                  ;$04CCBD |

CODE_04CCC0:
    PHA                           ;$04CCC0 |
    JSL.L CODE_FL_03BD4F          ;$04CCC1 |
    PLA                           ;$04CCC5 |
    JML.L CODE_JL_0490EB          ;$04CCC6 |

CODE_JP_04CCCA:
    LDX.W #$0030                  ;$04CCCA |
    JSL.L CODE_FL_038DBA          ;$04CCCD |
    LDA.W #$0000                  ;$04CCD1 |
    STA.B WorkRAM_Start           ;$04CCD4 |
    LDA.W #$0000                  ;$04CCD6 |
    LDX.W #$0000                  ;$04CCD9 |
    LDY.W #$0008                  ;$04CCDC |
    JSL.L CODE_FL_038016          ;$04CCDF |
    LDA.W #$2C9C                  ;$04CCE3 |
    LDX.W #$00C4                  ;$04CCE6 |
    JSL.L SetScriptPointer        ;$04CCE9 |
    LDA.W #$CCF3                  ;$04CCED |
    STA.W Obj_TickCallbackAddr,Y  ;$04CCF0 |
    LDA.W #$0000                  ;$04CCF3 |
    STA.W $36BE,Y                 ;$04CCF6 |
    JSL.L AS_BeginAltInterpreter  ;$04CCF9 |
    JSL.L CODE_FL_03BA5E          ;$04CCFD |
    LDA.W $368E,Y                 ;$04CD01 |
    AND.W ButtonMap_P2Shield,Y    ;$04CD04 |
    BEQ CODE_04CD0C               ;$04CD07 |
    JMP.W CODE_JL_04830C          ;$04CD09 |

CODE_04CD0C:
    LDA.W #$C7B3                  ;$04CD0C |
    STA.W Obj_TickCallbackAddr,Y  ;$04CD0F |
    JMP.W CODE_JL_04836E          ;$04CD12 |
    LDY.B $39                     ;$04CD15 |
    SEP #$20                      ;$04CD17 |
    LDA.B #$04                    ;$04CD19 |
    STA.W Obj_TickCallbackBank,Y  ;$04CD1B |
    REP #$20                      ;$04CD1E |
    JMP.W (DATA8_04CD23,X)        ;$04CD20 |

DATA8_04CD23:
    db $5D,$CD,$71,$CD,$85,$CD,$99,$CD;$04CD23 |
    db $AD,$CD,$0F,$CE,$2B,$CE,$2E,$CE;$04CD2B |
    db $4D,$CE,$76,$CE,$5B,$CD,$5B,$CD;$04CD33 |
    db $5B,$CD,$0B,$88,$84,$87,$C3,$87;$04CD3B |
    db $8A,$CE,$A0,$CE,$B7,$CE,$D2,$8C;$04CD43 |
    db $5B,$CD,$5B,$CD,$5B,$CD,$5B,$CD;$04CD4B |
    db $28,$CF,$5B,$CD,$DB,$CD,$5B,$CD;$04CD53 |

CODE_04CD5B:
    BRA CODE_04CD5B               ;$04CD5B |

CODE_JP_04CD5D:
    JSL.L CODE_FL_0482FD          ;$04CD5D |
    LDX.W #$0000                  ;$04CD61 |
    JSL.L CODE_FL_038DBA          ;$04CD64 |
    LDA.W #$855A                  ;$04CD68 |
    STA.W Obj_TickCallbackAddr,Y  ;$04CD6B |
    JMP.W CODE_JP_04855A          ;$04CD6E |
    JSL.L CODE_FL_0482FD          ;$04CD71 |
    LDX.W #$0002                  ;$04CD75 |
    JSL.L CODE_FL_038DBA          ;$04CD78 |
    LDA.W #$859B                  ;$04CD7C |
    STA.W Obj_TickCallbackAddr,Y  ;$04CD7F |
    JMP.W CODE_JP_04859B          ;$04CD82 |
    JSL.L CODE_FL_0482FD          ;$04CD85 |
    LDX.W #$0004                  ;$04CD89 |
    JSL.L CODE_FL_038DBA          ;$04CD8C |
    LDA.W #$85D8                  ;$04CD90 |
    STA.W Obj_TickCallbackAddr,Y  ;$04CD93 |
    JMP.W CODE_JP_0485D8          ;$04CD96 |
    JSL.L CODE_FL_0482FD          ;$04CD99 |
    LDX.W #$0006                  ;$04CD9D |
    JSL.L CODE_FL_038DBA          ;$04CDA0 |
    LDA.W #$863A                  ;$04CDA4 |
    STA.W Obj_TickCallbackAddr,Y  ;$04CDA7 |
    JMP.W CODE_JP_04863A          ;$04CDAA |
    JSL.L CODE_FL_0482FD          ;$04CDAD |
    LDA.W #$0025                  ;$04CDB1 |
    JSL.L PlaySFX                 ;$04CDB4 |
    LDY.B $39                     ;$04CDB8 |
    LDX.W #$0008                  ;$04CDBA |
    JSL.L CODE_FL_038DBA          ;$04CDBD |
    LDA.W #$0B5A                  ;$04CDC1 |
    LDX.W #$00C4                  ;$04CDC4 |
    JSL.L SetScriptPointer        ;$04CDC7 |
    LDA.W #$CDD1                  ;$04CDCB |
    STA.W Obj_TickCallbackAddr,Y  ;$04CDCE |
    LDX.W #$005E                  ;$04CDD1 |
    JSL.L CODE_FL_039590          ;$04CDD4 |
    JMP.W CODE_JP_048619          ;$04CDD8 |
    LDX.W #$0034                  ;$04CDDB |
    JSL.L CODE_FL_038DBA          ;$04CDDE |
    LDA.W #$110C                  ;$04CDE2 |
    JSL.L CODE_FL_0581A9          ;$04CDE5 |
    LDA.W #$0047                  ;$04CDE9 |
    JSL.L PlaySFX                 ;$04CDEC |
    LDY.B $39                     ;$04CDF0 |
    JSL.L CODE_FL_03ACE9          ;$04CDF2 |
    LDA.W #$004C                  ;$04CDF6 |
    STA.W Obj_Pose,Y              ;$04CDF9 |
    LDA.W #$0B96                  ;$04CDFC |
    LDX.W #$00C4                  ;$04CDFF |
    JSL.L SetScriptPointer        ;$04CE02 |
    LDA.W #$8673                  ;$04CE06 |
    STA.W Obj_TickCallbackAddr,Y  ;$04CE09 |
    JMP.W CODE_JP_048673          ;$04CE0C |
    JSL.L CODE_FL_028E58          ;$04CE0F |
    JSL.L CODE_FL_03F398          ;$04CE13 |
    BCC CODE_04CE28               ;$04CE17 |
    JSL.L CODE_FL_03ACE9          ;$04CE19 |
    LDA.W $36EA,Y                 ;$04CE1D |
    BEQ CODE_04CE25               ;$04CE20 |
    JMP.W CODE_JP_04CD5D          ;$04CE22 |

CODE_04CE25:
    JMP.W CODE_JP_04CE76          ;$04CE25 |

CODE_04CE28:
    JMP.W CODE_JP_04888E          ;$04CE28 |
    JMP.W CODE_JP_048958          ;$04CE2B |
    JSL.L CODE_FL_0482FD          ;$04CE2E |
    LDX.W #$000E                  ;$04CE32 |
    JSL.L CODE_FL_038DBA          ;$04CE35 |
    LDA.W #$0020                  ;$04CE39 |
    JSL.L CODE_FL_0581A9          ;$04CE3C |
    JSL.L CODE_FL_03C2A9          ;$04CE40 |
    LDA.W #$86E9                  ;$04CE44 |
    STA.W Obj_TickCallbackAddr,Y  ;$04CE47 |
    JMP.W CODE_JP_0486E9          ;$04CE4A |
    JSL.L CODE_FL_0482FD          ;$04CE4D |
    LDX.W #$0010                  ;$04CE51 |
    JSL.L CODE_FL_038DBA          ;$04CE54 |
    LDA.W #$0020                  ;$04CE58 |
    JSL.L CODE_FL_0581A9          ;$04CE5B |
    JSL.L CODE_FL_03C2A9          ;$04CE5F |
    LDA.W #$0270                  ;$04CE63 |
    STA.W $37A2,Y                 ;$04CE66 |
    JSL.L CODE_FL_03AC95          ;$04CE69 |
    LDA.W #$8745                  ;$04CE6D |
    STA.W Obj_TickCallbackAddr,Y  ;$04CE70 |
    JMP.W CODE_JP_048745          ;$04CE73 |

CODE_JP_04CE76:
    JSL.L CODE_FL_0482FD          ;$04CE76 |
    LDX.W #$0012                  ;$04CE7A |
    JSL.L CODE_FL_038DBA          ;$04CE7D |
    LDA.W #$8836                  ;$04CE81 |
    STA.W Obj_TickCallbackAddr,Y  ;$04CE84 |
    JMP.W CODE_JP_048836          ;$04CE87 |
    LDX.W #$0020                  ;$04CE8A |
    JSL.L CODE_FL_038DBA          ;$04CE8D |
    LDA.W #$006E                  ;$04CE91 |
    STA.W Obj_Pose,Y              ;$04CE94 |
    LDA.W #$8CB2                  ;$04CE97 |
    STA.W Obj_TickCallbackAddr,Y  ;$04CE9A |
    JMP.W CODE_JP_048CB2          ;$04CE9D |
    LDX.W #$0022                  ;$04CEA0 |
    JSL.L CODE_FL_038DBA          ;$04CEA3 |
    JSL.L CODE_FL_03C31C          ;$04CEA7 |
    LDA.W #$002D                  ;$04CEAB |
    JSL.L PlaySFX                 ;$04CEAE |
    LDY.B $39                     ;$04CEB2 |
    JMP.W CODE_JP_04CE76          ;$04CEB4 |

CODE_JP_04CEB7:
    LDX.W #$0024                  ;$04CEB7 |
    JSL.L CODE_FL_038DBA          ;$04CEBA |
    LDA.W #$CEC4                  ;$04CEBE |
    STA.W Obj_TickCallbackAddr,Y  ;$04CEC1 |
    LDY.W #$0010                  ;$04CEC4 |
    JSL.L CODE_FL_03AE29          ;$04CEC7 |
    LDX.W #$000A                  ;$04CECB |
    LDA.W #$0008                  ;$04CECE |
    LDY.W #$FE60                  ;$04CED1 |
    JSL.L CODE_FL_03B307          ;$04CED4 |
    JSL.L CODE_FL_03A4A4          ;$04CED8 |
    JSL.L CODE_FL_03EDB6          ;$04CEDC |
    JSL.L CODE_FL_03B420          ;$04CEE0 |
    JSL.L CODE_FL_039DC4          ;$04CEE4 |
    JSR.W (DATA8_04CEFA,X)        ;$04CEE8 |
    JSL.L CODE_FL_03F5C3          ;$04CEEB |
    JSL.L CODE_FL_03EE38          ;$04CEEF |
    JSL.L CODE_FL_03EEC5          ;$04CEF3 |
    JMP.W CODE_JL_04830C          ;$04CEF7 |

DATA8_04CEFA:
    db $00,$CF,$00,$CF,$21,$CF    ;$04CEFA |
    LDX.W #$1214                  ;$04CF00 |
    JSL.L CODE_FL_03960B          ;$04CF03 |
    LDA.W $74CD,Y                 ;$04CF07 |
    AND.W #$FF00                  ;$04CF0A |
    CMP.W #$0200                  ;$04CF0D |
    BNE CODE_04CF20               ;$04CF10 |
    LDA.W $7AC1                   ;$04CF12 |
    BEQ CODE_04CF20               ;$04CF15 |
    LDA.W #$003F                  ;$04CF17 |
    JSL.L PlaySFX                 ;$04CF1A |
    LDY.B $39                     ;$04CF1E |

CODE_04CF20:
    RTS                           ;$04CF20 |
    LDA.W #$006E                  ;$04CF21 |
    STA.W Obj_Pose,Y              ;$04CF24 |
    RTS                           ;$04CF27 |
    LDX.W #$0030                  ;$04CF28 |
    JSL.L CODE_FL_038DBA          ;$04CF2B |

CODE_JP_04CF2F:
    JSL.L CODE_FL_03C841          ;$04CF2F |
    LDA.W #$0000                  ;$04CF33 |
    STA.W $36BE,Y                 ;$04CF36 |
    JMP.W (DATA8_04CF3C,X)        ;$04CF39 |

DATA8_04CF3C:
    db $4E,$CF,$8F,$CF,$B9,$CF,$E1,$CF;$04CF3C |
    db $09,$D0,$5A,$D0,$9F,$D0,$D3,$D0;$04CF44 |
    db $45,$D1                    ;$04CF4C |
    LDA.W #$0000                  ;$04CF4E |
    STA.W Obj_VAR5,Y              ;$04CF51 |
    LDA.W #$4303                  ;$04CF54 |
    LDX.W #$00C4                  ;$04CF57 |
    JSL.L SetScriptPointer        ;$04CF5A |
    LDA.W #$CF64                  ;$04CF5E |
    STA.W Obj_TickCallbackAddr,Y  ;$04CF61 |
    JSL.L CODE_FL_03CEC2          ;$04CF64 |
    BCS CODE_04CF88               ;$04CF68 |
    JSL.L AS_BeginAltInterpreter  ;$04CF6A |
    BCS CODE_04CF84               ;$04CF6E |
    JSL.L CODE_FL_03B9D0          ;$04CF70 |
    JSL.L CODE_FL_03CE91          ;$04CF74 |
    LDA.W Obj_VAR4,Y              ;$04CF78 |
    BEQ CODE_04CF81               ;$04CF7B |
    JML.L CODE_JL_0491CC          ;$04CF7D |

CODE_04CF81:
    JMP.W CODE_JL_04830C          ;$04CF81 |

CODE_04CF84:
    JML.L CODE_JL_0490FD          ;$04CF84 |

CODE_04CF88:
    JSL.L CODE_FL_03AD32          ;$04CF88 |
    JMP.W CODE_JP_04CF2F          ;$04CF8C |
    LDA.W #$4344                  ;$04CF8F |
    LDX.W #$00C4                  ;$04CF92 |
    JSL.L SetScriptPointer        ;$04CF95 |
    LDA.W #$CF9F                  ;$04CF99 |
    STA.W Obj_TickCallbackAddr,Y  ;$04CF9C |
    JSL.L AS_BeginAltInterpreter  ;$04CF9F |
    BCS CODE_04CFB5               ;$04CFA3 |
    JSL.L CODE_FL_03B9D0          ;$04CFA5 |
    LDA.W Obj_VAR4,Y              ;$04CFA9 |
    BEQ CODE_04CFB2               ;$04CFAC |
    JML.L CODE_JL_0491CC          ;$04CFAE |

CODE_04CFB2:
    JMP.W CODE_JL_04830C          ;$04CFB2 |

CODE_04CFB5:
    JML.L CODE_JL_0490FD          ;$04CFB5 |
    LDA.W #$02F2                  ;$04CFB9 |
    JSL.L CODE_FL_0581A9          ;$04CFBC |
    LDA.W #$4373                  ;$04CFC0 |
    LDX.W #$00C4                  ;$04CFC3 |
    JSL.L SetScriptPointer        ;$04CFC6 |
    LDA.W #$CFD0                  ;$04CFCA |
    STA.W Obj_TickCallbackAddr,Y  ;$04CFCD |
    JSL.L AS_BeginAltInterpreter  ;$04CFD0 |
    BCS CODE_04CFDD               ;$04CFD4 |
    JSL.L CODE_FL_03B9D0          ;$04CFD6 |
    JMP.W CODE_JL_04830C          ;$04CFDA |

CODE_04CFDD:
    JML.L CODE_JL_0490FD          ;$04CFDD |
    LDA.W #$0344                  ;$04CFE1 |
    JSL.L CODE_FL_0581A9          ;$04CFE4 |
    LDA.W #$438C                  ;$04CFE8 |
    LDX.W #$00C4                  ;$04CFEB |
    JSL.L SetScriptPointer        ;$04CFEE |
    LDA.W #$CFF8                  ;$04CFF2 |
    STA.W Obj_TickCallbackAddr,Y  ;$04CFF5 |
    JSL.L AS_BeginAltInterpreter  ;$04CFF8 |
    BCS CODE_04D005               ;$04CFFC |
    JSL.L CODE_FL_03B9D0          ;$04CFFE |
    JMP.W CODE_JL_04830C          ;$04D002 |

CODE_04D005:
    JML.L CODE_JL_0490FD          ;$04D005 |
    LDA.W #$0073                  ;$04D009 |
    JSL.L PlaySFX                 ;$04D00C |
    LDY.B $39                     ;$04D010 |
    LDA.W #$036E                  ;$04D012 |
    JSL.L CODE_FL_0581A9          ;$04D015 |
    LDA.W #$00A6                  ;$04D019 |
    STA.W Obj_Pose,Y              ;$04D01C |
    LDA.W #$D025                  ;$04D01F |
    STA.W Obj_TickCallbackAddr,Y  ;$04D022 |
    LDA.W $34C9,Y                 ;$04D025 |
    BNE CODE_04D03B               ;$04D028 |
    JSL.L CODE_FL_03BA0E          ;$04D02A |
    BNE CODE_04D037               ;$04D02E |
    JSL.L CODE_FL_03EDE0          ;$04D030 |
    JMP.W CODE_JL_04830C          ;$04D034 |

CODE_04D037:
    JML.L CODE_JL_0490E8          ;$04D037 |

CODE_04D03B:
    JSL.L CODE_FL_058151          ;$04D03B |
    JSL.L CODE_FL_03AD1A          ;$04D03F |
    JSL.L CODE_FL_03ACDE          ;$04D043 |
    LDA.W #$43AA                  ;$04D047 |
    LDX.W #$00C4                  ;$04D04A |
    JSL.L SetScriptPointer        ;$04D04D |
    LDA.W #$923B                  ;$04D051 |
    STA.W Obj_TickCallbackAddr,Y  ;$04D054 |
    JMP.W CODE_JP_04923B          ;$04D057 |
    LDA.W #$0378                  ;$04D05A |
    JSL.L CODE_FL_0581A9          ;$04D05D |
    LDA.W #$43C4                  ;$04D061 |
    LDX.W #$00C4                  ;$04D064 |
    JSL.L SetScriptPointer        ;$04D067 |
    LDA.W #$D071                  ;$04D06B |
    STA.W Obj_TickCallbackAddr,Y  ;$04D06E |
    JSL.L AS_BeginAltInterpreter  ;$04D071 |
    BCS CODE_04D09B               ;$04D075 |
    JSL.L CODE_FL_03BB35          ;$04D077 |
    BEQ CODE_04D098               ;$04D07B |
    BMI CODE_04D098               ;$04D07D |
    LDA.W Obj_VAR2,Y              ;$04D07F |
    BEQ CODE_04D098               ;$04D082 |
    LDA.W Obj_ScriptTimer,Y       ;$04D084 |
    CMP.W #$000C                  ;$04D087 |
    BCC CODE_04D092               ;$04D08A |
    LDA.W #$000C                  ;$04D08C |
    STA.W Obj_ScriptTimer,Y       ;$04D08F |

CODE_04D092:
    LDA.W #$0000                  ;$04D092 |
    STA.W Obj_VAR2,Y              ;$04D095 |

CODE_04D098:
    JMP.W CODE_JL_04830C          ;$04D098 |

CODE_04D09B:
    JML.L CODE_JL_0490FD          ;$04D09B |
    JSL.L CODE_FL_03ACDE          ;$04D09F |
    LDA.W #$03AA                  ;$04D0A3 |
    JSL.L CODE_FL_0581A9          ;$04D0A6 |
    LDA.W #$43ED                  ;$04D0AA |
    LDX.W #$00C4                  ;$04D0AD |
    JSL.L SetScriptPointer        ;$04D0B0 |
    LDA.W #$D0BA                  ;$04D0B4 |
    STA.W Obj_TickCallbackAddr,Y  ;$04D0B7 |
    JSL.L AS_BeginAltInterpreter  ;$04D0BA |
    BCS CODE_04D0CB               ;$04D0BE |
    JSL.L CODE_FL_03A4A4          ;$04D0C0 |
    JSL.L CODE_FL_03B420          ;$04D0C4 |
    JMP.W CODE_JL_04830C          ;$04D0C8 |

CODE_04D0CB:
    JSL.L CODE_FL_03BD4F          ;$04D0CB |
    JML.L CODE_JL_0490FD          ;$04D0CF |
    LDA.W #$0001                  ;$04D0D3 |
    STA.W $7441,Y                 ;$04D0D6 |
    STA.W $7449,Y                 ;$04D0D9 |
    STA.W $740B,Y                 ;$04D0DC |
    LDA.W #$0000                  ;$04D0DF |
    STA.W $35E3,Y                 ;$04D0E2 |
    LDA.W #$0000                  ;$04D0E5 |
    LDX.W #$88D0                  ;$04D0E8 |
    JSL.L CODE_FL_03D6A0          ;$04D0EB |
    LDA.W #$0004                  ;$04D0EF |
    STA.W $747D,Y                 ;$04D0F2 |
    JSL.L CODE_FL_03ACDE          ;$04D0F5 |
    LDA.W #$00A2                  ;$04D0F9 |
    STA.W Obj_Pose,Y              ;$04D0FC |
    LDA.W #$D105                  ;$04D0FF |
    STA.W Obj_TickCallbackAddr,Y  ;$04D102 |
    JSL.L CODE_FL_03BD44          ;$04D105 |
    BCS CODE_04D112               ;$04D109 |
    JSL.L CODE_FL_03B9C2          ;$04D10B |
    JMP.W CODE_JL_04830C          ;$04D10F |

CODE_04D112:
    JSL.L CODE_FL_03CEF0          ;$04D112 |
    BCC CODE_04D124               ;$04D116 |
    LDA.W $36FA,Y                 ;$04D118 |
    EOR.W #$8000                  ;$04D11B |
    STA.W $36FA,Y                 ;$04D11E |
    STA.W $7657,Y                 ;$04D121 |

CODE_04D124:
    LDA.W #$442B                  ;$04D124 |
    LDX.W #$00C4                  ;$04D127 |
    JSL.L SetScriptPointer        ;$04D12A |
    LDA.W #$D134                  ;$04D12E |
    STA.W Obj_TickCallbackAddr,Y  ;$04D131 |
    JSL.L AS_BeginAltInterpreter  ;$04D134 |
    BCS CODE_04D141               ;$04D138 |
    JSL.L CODE_FL_03B9D0          ;$04D13A |
    JMP.W CODE_JL_04830C          ;$04D13E |

CODE_04D141:
    JML.L CODE_JL_0490FD          ;$04D141 |
    LDA.W #$449A                  ;$04D145 |
    LDX.W #$00C4                  ;$04D148 |
    JSL.L SetScriptPointer        ;$04D14B |
    LDA.W #$D155                  ;$04D14F |
    STA.W Obj_TickCallbackAddr,Y  ;$04D152 |
    JSL.L AS_BeginAltInterpreter  ;$04D155 |
    BCS CODE_04D16F               ;$04D159 |
    JSL.L CODE_FL_03BA5E          ;$04D15B |
    LDA.W Obj_VAR4,Y              ;$04D15F |
    BEQ CODE_04D16C               ;$04D162 |
    JSL.L CODE_FL_03EE38          ;$04D164 |
    JSL.L CODE_FL_03F0C1          ;$04D168 |

CODE_04D16C:
    JMP.W CODE_JL_04830C          ;$04D16C |

CODE_04D16F:
    JMP.W CODE_JP_04CEB7          ;$04D16F |
    LDY.B $39                     ;$04D172 |
    SEP #$20                      ;$04D174 |
    LDA.B #$04                    ;$04D176 |
    STA.W Obj_TickCallbackBank,Y  ;$04D178 |
    REP #$20                      ;$04D17B |
    JMP.W (DATA8_04D180,X)        ;$04D17D |

DATA8_04D180:
    db $BA,$D1,$CE,$D1,$E2,$D1,$F6,$D1;$04D180 |
    db $0A,$D2,$6C,$D2,$88,$D2,$8B,$D2;$04D188 |
    db $AA,$D2,$D3,$D2,$B8,$D1,$B8,$D1;$04D190 |
    db $B8,$D1,$0B,$88,$84,$87,$C3,$87;$04D198 |
    db $E7,$D2,$FD,$D2,$14,$D3,$D2,$8C;$04D1A0 |
    db $B8,$D1,$B8,$D1,$B8,$D1,$B8,$D1;$04D1A8 |
    db $85,$D3,$B8,$D1,$38,$D2,$B8,$D1;$04D1B0 |

CODE_04D1B8:
    BRA CODE_04D1B8               ;$04D1B8 |

CODE_JP_04D1BA:
    JSL.L CODE_FL_0482FD          ;$04D1BA |
    LDX.W #$0000                  ;$04D1BE |
    JSL.L CODE_FL_038DBA          ;$04D1C1 |
    LDA.W #$855A                  ;$04D1C5 |
    STA.W Obj_TickCallbackAddr,Y  ;$04D1C8 |
    JMP.W CODE_JP_04855A          ;$04D1CB |
    JSL.L CODE_FL_0482FD          ;$04D1CE |
    LDX.W #$0002                  ;$04D1D2 |
    JSL.L CODE_FL_038DBA          ;$04D1D5 |
    LDA.W #$859B                  ;$04D1D9 |
    STA.W Obj_TickCallbackAddr,Y  ;$04D1DC |
    JMP.W CODE_JP_04859B          ;$04D1DF |
    JSL.L CODE_FL_0482FD          ;$04D1E2 |
    LDX.W #$0004                  ;$04D1E6 |
    JSL.L CODE_FL_038DBA          ;$04D1E9 |
    LDA.W #$85D8                  ;$04D1ED |
    STA.W Obj_TickCallbackAddr,Y  ;$04D1F0 |
    JMP.W CODE_JP_0485D8          ;$04D1F3 |
    JSL.L CODE_FL_0482FD          ;$04D1F6 |
    LDX.W #$0006                  ;$04D1FA |
    JSL.L CODE_FL_038DBA          ;$04D1FD |
    LDA.W #$863A                  ;$04D201 |
    STA.W Obj_TickCallbackAddr,Y  ;$04D204 |
    JMP.W CODE_JP_04863A          ;$04D207 |
    JSL.L CODE_FL_0482FD          ;$04D20A |
    LDA.W #$0025                  ;$04D20E |
    JSL.L PlaySFX                 ;$04D211 |
    LDY.B $39                     ;$04D215 |
    LDX.W #$0008                  ;$04D217 |
    JSL.L CODE_FL_038DBA          ;$04D21A |
    LDA.W #$0B5A                  ;$04D21E |
    LDX.W #$00C4                  ;$04D221 |
    JSL.L SetScriptPointer        ;$04D224 |
    LDA.W #$D22E                  ;$04D228 |
    STA.W Obj_TickCallbackAddr,Y  ;$04D22B |
    LDX.W #$005E                  ;$04D22E |
    JSL.L CODE_FL_039590          ;$04D231 |
    JMP.W CODE_JP_048619          ;$04D235 |
    LDX.W #$0034                  ;$04D238 |
    JSL.L CODE_FL_038DBA          ;$04D23B |
    LDA.W #$1124                  ;$04D23F |
    JSL.L CODE_FL_0581A9          ;$04D242 |
    LDA.W #$0047                  ;$04D246 |
    JSL.L PlaySFX                 ;$04D249 |
    LDY.B $39                     ;$04D24D |
    JSL.L CODE_FL_03ACE9          ;$04D24F |
    LDA.W #$004C                  ;$04D253 |
    STA.W Obj_Pose,Y              ;$04D256 |
    LDA.W #$0B96                  ;$04D259 |
    LDX.W #$00C4                  ;$04D25C |
    JSL.L SetScriptPointer        ;$04D25F |
    LDA.W #$8673                  ;$04D263 |
    STA.W Obj_TickCallbackAddr,Y  ;$04D266 |
    JMP.W CODE_JP_048673          ;$04D269 |
    JSL.L CODE_FL_028E58          ;$04D26C |
    JSL.L CODE_FL_03F398          ;$04D270 |
    BCC CODE_04D285               ;$04D274 |
    JSL.L CODE_FL_03ACE9          ;$04D276 |
    LDA.W $36EA,Y                 ;$04D27A |
    BEQ CODE_04D282               ;$04D27D |
    JMP.W CODE_JP_04D1BA          ;$04D27F |

CODE_04D282:
    JMP.W CODE_JP_04D2D3          ;$04D282 |

CODE_04D285:
    JMP.W CODE_JP_04888E          ;$04D285 |
    JMP.W CODE_JP_048958          ;$04D288 |
    JSL.L CODE_FL_0482FD          ;$04D28B |
    LDX.W #$000E                  ;$04D28F |
    JSL.L CODE_FL_038DBA          ;$04D292 |
    LDA.W #$0020                  ;$04D296 |
    JSL.L CODE_FL_0581A9          ;$04D299 |
    JSL.L CODE_FL_03C2A9          ;$04D29D |
    LDA.W #$86E9                  ;$04D2A1 |
    STA.W Obj_TickCallbackAddr,Y  ;$04D2A4 |
    JMP.W CODE_JP_0486E9          ;$04D2A7 |
    JSL.L CODE_FL_0482FD          ;$04D2AA |
    LDX.W #$0010                  ;$04D2AE |
    JSL.L CODE_FL_038DBA          ;$04D2B1 |
    LDA.W #$0020                  ;$04D2B5 |
    JSL.L CODE_FL_0581A9          ;$04D2B8 |
    JSL.L CODE_FL_03C2A9          ;$04D2BC |
    LDA.W #$0240                  ;$04D2C0 |
    STA.W $37A2,Y                 ;$04D2C3 |
    JSL.L CODE_FL_03AC95          ;$04D2C6 |
    LDA.W #$8745                  ;$04D2CA |
    STA.W Obj_TickCallbackAddr,Y  ;$04D2CD |
    JMP.W CODE_JP_048745          ;$04D2D0 |

CODE_JP_04D2D3:
    JSL.L CODE_FL_0482FD          ;$04D2D3 |
    LDX.W #$0012                  ;$04D2D7 |
    JSL.L CODE_FL_038DBA          ;$04D2DA |
    LDA.W #$8836                  ;$04D2DE |
    STA.W Obj_TickCallbackAddr,Y  ;$04D2E1 |
    JMP.W CODE_JP_048836          ;$04D2E4 |
    LDX.W #$0020                  ;$04D2E7 |
    JSL.L CODE_FL_038DBA          ;$04D2EA |
    LDA.W #$0072                  ;$04D2EE |
    STA.W Obj_Pose,Y              ;$04D2F1 |
    LDA.W #$8CB2                  ;$04D2F4 |
    STA.W Obj_TickCallbackAddr,Y  ;$04D2F7 |
    JMP.W CODE_JP_048CB2          ;$04D2FA |
    LDX.W #$0022                  ;$04D2FD |
    JSL.L CODE_FL_038DBA          ;$04D300 |
    JSL.L CODE_FL_03C31C          ;$04D304 |
    LDA.W #$002D                  ;$04D308 |
    JSL.L PlaySFX                 ;$04D30B |
    LDY.B $39                     ;$04D30F |
    JMP.W CODE_JP_04D2D3          ;$04D311 |

CODE_JP_04D314:
    LDX.W #$0024                  ;$04D314 |
    JSL.L CODE_FL_038DBA          ;$04D317 |
    LDA.W #$D321                  ;$04D31B |
    STA.W Obj_TickCallbackAddr,Y  ;$04D31E |
    LDY.W #$0010                  ;$04D321 |
    JSL.L CODE_FL_03AE29          ;$04D324 |
    LDX.W #$000A                  ;$04D328 |
    LDA.W #$0008                  ;$04D32B |
    LDY.W #$FE70                  ;$04D32E |
    JSL.L CODE_FL_03B307          ;$04D331 |
    JSL.L CODE_FL_03A4A4          ;$04D335 |
    JSL.L CODE_FL_03EDB6          ;$04D339 |
    JSL.L CODE_FL_03B420          ;$04D33D |
    JSL.L CODE_FL_039DC4          ;$04D341 |
    JSR.W (DATA8_04D357,X)        ;$04D345 |
    JSL.L CODE_FL_03F5C3          ;$04D348 |
    JSL.L CODE_FL_03EE38          ;$04D34C |
    JSL.L CODE_FL_03EEC5          ;$04D350 |
    JMP.W CODE_JL_04830C          ;$04D354 |

DATA8_04D357:
    db $5D,$D3,$5D,$D3,$7E,$D3    ;$04D357 |
    LDX.W #$1268                  ;$04D35D |
    JSL.L CODE_FL_03960B          ;$04D360 |
    LDA.W $74CD,Y                 ;$04D364 |
    AND.W #$FF00                  ;$04D367 |
    CMP.W #$0200                  ;$04D36A |
    BNE CODE_04D37D               ;$04D36D |
    LDA.W $7AC1                   ;$04D36F |
    BEQ CODE_04D37D               ;$04D372 |
    LDA.W #$003F                  ;$04D374 |
    JSL.L PlaySFX                 ;$04D377 |
    LDY.B $39                     ;$04D37B |

CODE_04D37D:
    RTS                           ;$04D37D |
    LDA.W #$0072                  ;$04D37E |
    STA.W Obj_Pose,Y              ;$04D381 |
    RTS                           ;$04D384 |

CODE_JP_04D385:
    LDX.W #$0030                  ;$04D385 |
    JSL.L CODE_FL_038DBA          ;$04D388 |
    JSL.L CODE_FL_03C925          ;$04D38C |
    JMP.W (DATA8_04D393,X)        ;$04D390 |

DATA8_04D393:
    db $A3,$D3,$13,$D4,$9A,$D4,$D6,$D4;$04D393 |
    db $0F,$D5,$38,$D5,$9C,$D5,$24,$D6;$04D39B |
    TYX                           ;$04D3A3 |
    STZ.W $7509,X                 ;$04D3A4 |
    LDA.W #$046A                  ;$04D3A7 |
    JSL.L CODE_FL_0581A9          ;$04D3AA |
    JSL.L CODE_FL_058182          ;$04D3AE |
    LDA.W #$3085                  ;$04D3B2 |
    LDX.W #$00C4                  ;$04D3B5 |
    JSL.L SetScriptPointer        ;$04D3B8 |
    LDA.W #$D3C2                  ;$04D3BC |
    STA.W Obj_TickCallbackAddr,Y  ;$04D3BF |
    JSL.L AS_BeginAltInterpreter  ;$04D3C2 |
    BCS CODE_04D3FA               ;$04D3C6 |
    JSL.L CODE_FL_03B9D0          ;$04D3C8 |
    JSL.L CODE_FL_03D00A          ;$04D3CC |
    LDA.W Obj_VAR2,Y              ;$04D3D0 |
    BEQ CODE_04D3E8               ;$04D3D3 |
    LDA.W $7509,Y                 ;$04D3D5 |
    BNE CODE_04D3EB               ;$04D3D8 |
    LDX.W #$0008                  ;$04D3DA |
    LDA.W #$0002                  ;$04D3DD |
    JSL.L CODE_FL_039C7A          ;$04D3E0 |
    JML.L CODE_JL_0491CC          ;$04D3E4 |

CODE_04D3E8:
    JMP.W CODE_JL_04830C          ;$04D3E8 |

CODE_04D3EB:
    LDA.W #$0002                  ;$04D3EB |
    STA.W $751D,Y                 ;$04D3EE |
    LDA.W #$D385                  ;$04D3F1 |
    STA.W Obj_TickCallbackAddr,Y  ;$04D3F4 |
    JMP.W CODE_JL_04836E          ;$04D3F7 |

CODE_04D3FA:
    LDA.W $7509,Y                 ;$04D3FA |
    BNE CODE_04D40D               ;$04D3FD |
    LDX.W #$0008                  ;$04D3FF |
    LDA.W #$0002                  ;$04D402 |
    JSL.L CODE_FL_039C7A          ;$04D405 |
    JML.L CODE_JL_0490FD          ;$04D409 |

CODE_04D40D:
    LDX.W #$0002                  ;$04D40D |
    JMP.W CODE_JP_04D385          ;$04D410 |
    JSL.L CODE_FL_03ACDE          ;$04D413 |
    TYX                           ;$04D417 |
    STZ.W $7509,X                 ;$04D418 |
    LDA.W #$0494                  ;$04D41B |
    JSL.L CODE_FL_0581A9          ;$04D41E |
    LDA.W #$30A4                  ;$04D422 |
    LDX.W #$00C4                  ;$04D425 |
    JSL.L SetScriptPointer        ;$04D428 |
    LDA.W #$D432                  ;$04D42C |
    STA.W Obj_TickCallbackAddr,Y  ;$04D42F |
    JSL.L AS_BeginAltInterpreter  ;$04D432 |
    BCS CODE_04D458               ;$04D436 |
    JSL.L CODE_FL_03AC54          ;$04D438 |
    JSL.L CODE_FL_03A4A4          ;$04D43C |
    JSL.L CODE_FL_03B420          ;$04D440 |
    CLC                           ;$04D444 |
    BEQ CODE_04D44A               ;$04D445 |
    BMI CODE_04D44A               ;$04D447 |
    SEC                           ;$04D449 |

CODE_04D44A:
    LDA.W Obj_VAR2,Y              ;$04D44A |
    BEQ CODE_04D451               ;$04D44D |
    BCS CODE_04D47A               ;$04D44F |

CODE_04D451:
    JSL.L CODE_FL_03D00A          ;$04D451 |
    JMP.W CODE_JL_04830C          ;$04D455 |

CODE_04D458:
    JSL.L CODE_FL_03AD1A          ;$04D458 |
    LDA.W $36EA,Y                 ;$04D45C |
    BNE CODE_04D470               ;$04D45F |
    LDA.W $7509,Y                 ;$04D461 |
    BNE CODE_04D474               ;$04D464 |
    LDX.W #$0008                  ;$04D466 |
    LDA.W #$0004                  ;$04D469 |
    JSL.L CODE_FL_039C7A          ;$04D46C |

CODE_04D470:
    JML.L CODE_JL_0490FD          ;$04D470 |

CODE_04D474:
    LDX.W #$0002                  ;$04D474 |
    JMP.W CODE_JP_04D385          ;$04D477 |

CODE_04D47A:
    JSL.L CODE_FL_03AD1A          ;$04D47A |
    LDX.W #$0008                  ;$04D47E |
    LDA.W #$0004                  ;$04D481 |
    JSL.L CODE_FL_039C7A          ;$04D484 |
    LDA.W $7509,Y                 ;$04D488 |
    BEQ CODE_04D496               ;$04D48B |
    LDA.W #$D385                  ;$04D48D |
    STA.W Obj_TickCallbackAddr,Y  ;$04D490 |
    JMP.W CODE_JL_04836E          ;$04D493 |

CODE_04D496:
    JML.L CODE_JL_049098          ;$04D496 |
    JSL.L CODE_FL_03ACDE          ;$04D49A |
    LDA.W #$0000                  ;$04D49E |
    STA.W $751D,Y                 ;$04D4A1 |
    LDA.W #$30CF                  ;$04D4A4 |
    LDX.W #$00C4                  ;$04D4A7 |
    JSL.L SetScriptPointer        ;$04D4AA |
    LDA.W #$D4B4                  ;$04D4AE |
    STA.W Obj_TickCallbackAddr,Y  ;$04D4B1 |
    JSL.L AS_BeginAltInterpreter  ;$04D4B4 |
    BCS CODE_04D4D2               ;$04D4B8 |
    JSL.L CODE_FL_03AC54          ;$04D4BA |
    JSL.L CODE_FL_03A4A4          ;$04D4BE |
    JSL.L CODE_FL_03B3FC          ;$04D4C2 |
    LDA.W Obj_VAR4,Y              ;$04D4C6 |
    BEQ CODE_04D4CF               ;$04D4C9 |
    JML.L CODE_JL_049198          ;$04D4CB |

CODE_04D4CF:
    JMP.W CODE_JL_04830C          ;$04D4CF |

CODE_04D4D2:
    JML.L CODE_JL_0490FD          ;$04D4D2 |
    LDA.W #$04AA                  ;$04D4D6 |
    JSL.L CODE_FL_0581A9          ;$04D4D9 |
    LDA.W #$3107                  ;$04D4DD |
    LDX.W #$00C4                  ;$04D4E0 |
    JSL.L SetScriptPointer        ;$04D4E3 |
    LDA.W #$D4ED                  ;$04D4E7 |
    STA.W Obj_TickCallbackAddr,Y  ;$04D4EA |
    LDA.W Obj_VAR2,Y              ;$04D4ED |
    BEQ CODE_04D4FE               ;$04D4F0 |
    LDA.W $34C9,Y                 ;$04D4F2 |
    BEQ CODE_04D4FE               ;$04D4F5 |
    TYX                           ;$04D4F7 |
    STZ.W $7663,X                 ;$04D4F8 |
    STZ.W $765B,X                 ;$04D4FB |

CODE_04D4FE:
    JSL.L AS_BeginAltInterpreter  ;$04D4FE |
    BCS CODE_04D50B               ;$04D502 |
    JSL.L CODE_FL_03B9D0          ;$04D504 |
    JMP.W CODE_JL_04830C          ;$04D508 |

CODE_04D50B:
    JML.L CODE_JL_0490FD          ;$04D50B |
    LDA.W #$312C                  ;$04D50F |
    LDX.W #$00C4                  ;$04D512 |
    JSL.L SetScriptPointer        ;$04D515 |
    LDA.W #$D51F                  ;$04D519 |
    STA.W Obj_TickCallbackAddr,Y  ;$04D51C |
    JSL.L AS_BeginAltInterpreter  ;$04D51F |
    BCS CODE_04D530               ;$04D523 |
    JSL.L CODE_FL_03BA0E          ;$04D525 |
    BEQ CODE_04D52D               ;$04D529 |
    BPL CODE_04D534               ;$04D52B |

CODE_04D52D:
    JMP.W CODE_JL_04830C          ;$04D52D |

CODE_04D530:
    JML.L CODE_JL_0490FD          ;$04D530 |

CODE_04D534:
    JML.L CODE_JL_049098          ;$04D534 |
    LDA.W #$005F                  ;$04D538 |
    JSL.L PlaySFX                 ;$04D53B |
    LDY.B $39                     ;$04D53F |
    LDA.W $7541,Y                 ;$04D541 |
    BEQ CODE_04D54F               ;$04D544 |
    LDA.W #$04FA                  ;$04D546 |
    JSL.L CODE_FL_0581A9          ;$04D549 |
    BRA CODE_04D556               ;$04D54D |

CODE_04D54F:
    LDA.W #$04DC                  ;$04D54F |
    JSL.L CODE_FL_0581A9          ;$04D552 |

CODE_04D556:
    LDA.W #$3158                  ;$04D556 |
    LDX.W #$00C4                  ;$04D559 |
    JSL.L SetScriptPointer        ;$04D55C |
    LDA.W #$D566                  ;$04D560 |
    STA.W Obj_TickCallbackAddr,Y  ;$04D563 |
    LDA.W Obj_VAR2,Y              ;$04D566 |
    BNE CODE_04D570               ;$04D569 |
    LDA.W $34C9,Y                 ;$04D56B |
    BNE CODE_04D595               ;$04D56E |

CODE_04D570:
    LDA.W $368E,Y                 ;$04D570 |
    AND.W #$0400                  ;$04D573 |
    BNE CODE_04D592               ;$04D576 |
    JSL.L AS_BeginAltInterpreter  ;$04D578 |
    JSL.L CODE_FL_03B9DE          ;$04D57C |
    BNE CODE_04D58E               ;$04D580 |
    LDA.W Obj_VAR4,Y              ;$04D582 |
    BEQ CODE_04D58B               ;$04D585 |
    JML.L CODE_JL_049198          ;$04D587 |

CODE_04D58B:
    JMP.W CODE_JL_04830C          ;$04D58B |

CODE_04D58E:
    JML.L CODE_JL_0490E8          ;$04D58E |

CODE_04D592:
    JMP.W CODE_JP_04D59C          ;$04D592 |

CODE_04D595:
    JSL.L CODE_FL_058151          ;$04D595 |
    JMP.W CODE_JP_04D5D3          ;$04D599 |

CODE_JP_04D59C:
    LDA.W #$005F                  ;$04D59C |
    JSL.L PlaySFX                 ;$04D59F |
    LDY.B $39                     ;$04D5A3 |
    LDA.W #$3174                  ;$04D5A5 |
    LDX.W #$00C4                  ;$04D5A8 |
    JSL.L SetScriptPointer        ;$04D5AB |
    LDA.W #$D5B5                  ;$04D5AF |
    STA.W Obj_TickCallbackAddr,Y  ;$04D5B2 |
    LDA.W $34C9,Y                 ;$04D5B5 |
    BNE CODE_04D5CC               ;$04D5B8 |
    JSL.L AS_BeginAltInterpreter  ;$04D5BA |
    JSL.L CODE_FL_03BA0E          ;$04D5BE |
    BNE CODE_04D5C8               ;$04D5C2 |
    JML.L CODE_JL_049198          ;$04D5C4 |

CODE_04D5C8:
    JML.L CODE_JL_0490E8          ;$04D5C8 |

CODE_04D5CC:
    JSL.L CODE_FL_058151          ;$04D5CC |
    JMP.W CODE_JP_04D5D3          ;$04D5D0 |

CODE_JP_04D5D3:
    JSL.L CODE_FL_03C112          ;$04D5D3 |
    JSL.L CODE_FL_03AD1A          ;$04D5D7 |
    JSL.L CODE_FL_03ACDE          ;$04D5DB |
    LDA.W #$0150                  ;$04D5DF |
    STA.W $37A2,Y                 ;$04D5E2 |
    JSL.L CODE_FL_03ACA8          ;$04D5E5 |
    LDA.W #$FC80                  ;$04D5E9 |
    STA.W Obj_YSpeed,Y            ;$04D5EC |
    LDA.W #$3192                  ;$04D5EF |
    LDX.W #$00C4                  ;$04D5F2 |
    JSL.L SetScriptPointer        ;$04D5F5 |
    LDA.W #$D5FF                  ;$04D5F9 |
    STA.W Obj_TickCallbackAddr,Y  ;$04D5FC |

CODE_JP_04D5FF:
    JSL.L AS_BeginAltInterpreter  ;$04D5FF |
    BCS CODE_04D619               ;$04D603 |
    JSL.L CODE_FL_03B9DE          ;$04D605 |
    BEQ CODE_04D60D               ;$04D609 |
    BPL CODE_04D61D               ;$04D60B |

CODE_04D60D:
    LDA.W #$0006                  ;$04D60D |
    BCS CODE_04D620               ;$04D610 |
    JSL.L CODE_FL_03EFB3          ;$04D612 |
    JMP.W CODE_JL_04830C          ;$04D616 |

CODE_04D619:
    JML.L CODE_JL_0490FD          ;$04D619 |

CODE_04D61D:
    LDA.W #$0000                  ;$04D61D |

CODE_04D620:
    JML.L CODE_JL_0490EB          ;$04D620 |
    LDA.W #$0588                  ;$04D624 |
    JSL.L CODE_FL_0581A9          ;$04D627 |
    LDA.W #$319F                  ;$04D62B |
    LDX.W #$00C4                  ;$04D62E |
    JSL.L SetScriptPointer        ;$04D631 |
    LDA.W #$D63B                  ;$04D635 |
    STA.W Obj_TickCallbackAddr,Y  ;$04D638 |
    JSL.L AS_BeginAltInterpreter  ;$04D63B |
    BCS CODE_04D650               ;$04D63F |
    LDA.W $36FA,Y                 ;$04D641 |
    PHA                           ;$04D644 |
    JSL.L CODE_FL_03BA5E          ;$04D645 |
    PLA                           ;$04D649 |
    STA.W $36FA,Y                 ;$04D64A |
    JMP.W CODE_JL_04830C          ;$04D64D |

CODE_04D650:
    JMP.W CODE_JP_04D314          ;$04D650 |
    LDY.B $39                     ;$04D653 |
    SEP #$20                      ;$04D655 |
    LDA.B #$04                    ;$04D657 |
    STA.W Obj_TickCallbackBank,Y  ;$04D659 |
    REP #$20                      ;$04D65C |
    JMP.W (DATA8_04D661,X)        ;$04D65E |

DATA8_04D661:
    db $9B,$D6,$B7,$D6,$D3,$D6,$EF,$D6;$04D661 |
    db $0B,$D7,$6D,$D7,$89,$D7,$8C,$D7;$04D669 |
    db $B3,$D7,$E4,$D7,$99,$D6,$99,$D6;$04D671 |
    db $99,$D6,$0B,$88,$84,$87,$C3,$87;$04D679 |
    db $00,$D8,$16,$D8,$2D,$D8,$D2,$8C;$04D681 |
    db $99,$D6,$99,$D6,$99,$D6,$99,$D6;$04D689 |
    db $B9,$D8,$99,$D6,$39,$D7,$99,$D6;$04D691 |

CODE_04D699:
    BRA CODE_04D699               ;$04D699 |

CODE_JP_04D69B:
    JSL.L CODE_FL_0482FD          ;$04D69B |
    LDX.W #$0000                  ;$04D69F |
    JSL.L CODE_FL_038DBA          ;$04D6A2 |
    LDA.W $7509,Y                 ;$04D6A6 |
    BEQ CODE_04D6AE               ;$04D6A9 |
    JMP.W CODE_JP_04DB06          ;$04D6AB |

CODE_04D6AE:
    LDA.W #$855A                  ;$04D6AE |
    STA.W Obj_TickCallbackAddr,Y  ;$04D6B1 |
    JMP.W CODE_JP_04855A          ;$04D6B4 |

CODE_JP_04D6B7:
    JSL.L CODE_FL_0482FD          ;$04D6B7 |
    LDX.W #$0002                  ;$04D6BB |
    JSL.L CODE_FL_038DBA          ;$04D6BE |
    LDA.W $7509,Y                 ;$04D6C2 |
    BEQ CODE_04D6CA               ;$04D6C5 |
    JMP.W CODE_JP_04DB48          ;$04D6C7 |

CODE_04D6CA:
    LDA.W #$859B                  ;$04D6CA |
    STA.W Obj_TickCallbackAddr,Y  ;$04D6CD |
    JMP.W CODE_JP_04859B          ;$04D6D0 |

CODE_JP_04D6D3:
    JSL.L CODE_FL_0482FD          ;$04D6D3 |
    LDX.W #$0004                  ;$04D6D7 |
    JSL.L CODE_FL_038DBA          ;$04D6DA |
    LDA.W $7509,Y                 ;$04D6DE |
    BEQ CODE_04D6E6               ;$04D6E1 |
    JMP.W CODE_JP_04DB97          ;$04D6E3 |

CODE_04D6E6:
    LDA.W #$85D8                  ;$04D6E6 |
    STA.W Obj_TickCallbackAddr,Y  ;$04D6E9 |
    JMP.W CODE_JP_0485D8          ;$04D6EC |

CODE_JP_04D6EF:
    JSL.L CODE_FL_0482FD          ;$04D6EF |
    LDX.W #$0006                  ;$04D6F3 |
    JSL.L CODE_FL_038DBA          ;$04D6F6 |
    LDA.W $7509,Y                 ;$04D6FA |
    BEQ CODE_04D702               ;$04D6FD |
    JMP.W CODE_JP_04DBDB          ;$04D6FF |

CODE_04D702:
    LDA.W #$863A                  ;$04D702 |
    STA.W Obj_TickCallbackAddr,Y  ;$04D705 |
    JMP.W CODE_JP_04863A          ;$04D708 |
    JSL.L CODE_FL_0482FD          ;$04D70B |
    LDA.W #$0025                  ;$04D70F |
    JSL.L PlaySFX                 ;$04D712 |
    LDY.B $39                     ;$04D716 |
    LDX.W #$0008                  ;$04D718 |
    JSL.L CODE_FL_038DBA          ;$04D71B |
    LDA.W #$0B5A                  ;$04D71F |
    LDX.W #$00C4                  ;$04D722 |
    JSL.L SetScriptPointer        ;$04D725 |
    LDA.W #$D72F                  ;$04D729 |
    STA.W Obj_TickCallbackAddr,Y  ;$04D72C |
    LDX.W #$005E                  ;$04D72F |
    JSL.L CODE_FL_039590          ;$04D732 |
    JMP.W CODE_JP_048619          ;$04D736 |
    LDX.W #$0034                  ;$04D739 |
    JSL.L CODE_FL_038DBA          ;$04D73C |
    LDA.W #$1148                  ;$04D740 |
    JSL.L CODE_FL_0581A9          ;$04D743 |
    LDA.W #$0047                  ;$04D747 |
    JSL.L PlaySFX                 ;$04D74A |
    LDY.B $39                     ;$04D74E |
    JSL.L CODE_FL_03ACE9          ;$04D750 |
    LDA.W #$004C                  ;$04D754 |
    STA.W Obj_Pose,Y              ;$04D757 |
    LDA.W #$0B96                  ;$04D75A |
    LDX.W #$00C4                  ;$04D75D |
    JSL.L SetScriptPointer        ;$04D760 |
    LDA.W #$8673                  ;$04D764 |
    STA.W Obj_TickCallbackAddr,Y  ;$04D767 |
    JMP.W CODE_JP_048673          ;$04D76A |
    JSL.L CODE_FL_028E58          ;$04D76D |
    JSL.L CODE_FL_03F398          ;$04D771 |
    BCC CODE_04D786               ;$04D775 |
    JSL.L CODE_FL_03ACE9          ;$04D777 |
    LDA.W $36EA,Y                 ;$04D77B |
    BEQ CODE_04D783               ;$04D77E |
    JMP.W CODE_JP_04D69B          ;$04D780 |

CODE_04D783:
    JMP.W CODE_JP_04D7E4          ;$04D783 |

CODE_04D786:
    JMP.W CODE_JP_04888E          ;$04D786 |
    JMP.W CODE_JP_048958          ;$04D789 |
    JSL.L CODE_FL_0482FD          ;$04D78C |
    LDX.W #$000E                  ;$04D790 |
    JSL.L CODE_FL_038DBA          ;$04D793 |
    LDA.W #$0020                  ;$04D797 |
    JSL.L CODE_FL_0581A9          ;$04D79A |
    LDA.W $7509,Y                 ;$04D79E |
    BEQ CODE_04D7A6               ;$04D7A1 |
    JMP.W CODE_JP_04DC1B          ;$04D7A3 |

CODE_04D7A6:
    JSL.L CODE_FL_03C2A9          ;$04D7A6 |
    LDA.W #$86E9                  ;$04D7AA |
    STA.W Obj_TickCallbackAddr,Y  ;$04D7AD |
    JMP.W CODE_JP_0486E9          ;$04D7B0 |
    JSL.L CODE_FL_0482FD          ;$04D7B3 |
    LDX.W #$0010                  ;$04D7B7 |
    JSL.L CODE_FL_038DBA          ;$04D7BA |
    LDA.W #$0020                  ;$04D7BE |
    JSL.L CODE_FL_0581A9          ;$04D7C1 |
    LDA.W $7509,Y                 ;$04D7C5 |
    BEQ CODE_04D7CD               ;$04D7C8 |
    JMP.W CODE_JP_04DC5F          ;$04D7CA |

CODE_04D7CD:
    JSL.L CODE_FL_03C2A9          ;$04D7CD |
    LDA.W #$0220                  ;$04D7D1 |
    STA.W $37A2,Y                 ;$04D7D4 |
    JSL.L CODE_FL_03AC95          ;$04D7D7 |
    LDA.W #$8745                  ;$04D7DB |
    STA.W Obj_TickCallbackAddr,Y  ;$04D7DE |
    JMP.W CODE_JP_048745          ;$04D7E1 |

CODE_JP_04D7E4:
    JSL.L CODE_FL_0482FD          ;$04D7E4 |
    LDX.W #$0012                  ;$04D7E8 |
    JSL.L CODE_FL_038DBA          ;$04D7EB |
    LDA.W $7509,Y                 ;$04D7EF |
    BEQ CODE_04D7F7               ;$04D7F2 |
    JMP.W CODE_JP_04DCAD          ;$04D7F4 |

CODE_04D7F7:
    LDA.W #$8836                  ;$04D7F7 |
    STA.W Obj_TickCallbackAddr,Y  ;$04D7FA |
    JMP.W CODE_JP_048836          ;$04D7FD |
    LDX.W #$0020                  ;$04D800 |
    JSL.L CODE_FL_038DBA          ;$04D803 |
    LDA.W #$006E                  ;$04D807 |
    STA.W Obj_Pose,Y              ;$04D80A |
    LDA.W #$8CB2                  ;$04D80D |
    STA.W Obj_TickCallbackAddr,Y  ;$04D810 |
    JMP.W CODE_JP_048CB2          ;$04D813 |
    LDX.W #$0022                  ;$04D816 |
    JSL.L CODE_FL_038DBA          ;$04D819 |
    JSL.L CODE_FL_03C31C          ;$04D81D |
    LDA.W #$002D                  ;$04D821 |
    JSL.L PlaySFX                 ;$04D824 |
    LDY.B $39                     ;$04D828 |
    JMP.W CODE_JP_04D7E4          ;$04D82A |

CODE_JP_04D82D:
    LDX.W #$0024                  ;$04D82D |
    JSL.L CODE_FL_038DBA          ;$04D830 |
    LDA.W #$D83A                  ;$04D834 |
    STA.W Obj_TickCallbackAddr,Y  ;$04D837 |
    LDY.W #$0010                  ;$04D83A |
    JSL.L CODE_FL_03AE29          ;$04D83D |
    LDX.W #$000A                  ;$04D841 |
    LDA.W #$0008                  ;$04D844 |
    LDY.W #$FE60                  ;$04D847 |
    JSL.L CODE_FL_03B307          ;$04D84A |
    JSL.L CODE_FL_03A4A4          ;$04D84E |
    JSL.L CODE_FL_03EDB6          ;$04D852 |
    JSL.L CODE_FL_03B420          ;$04D856 |
    JSL.L CODE_FL_039DC4          ;$04D85A |
    JSR.W (DATA8_04D870,X)        ;$04D85E |
    JSL.L CODE_FL_03F5C3          ;$04D861 |
    JSL.L CODE_FL_03EE38          ;$04D865 |
    JSL.L CODE_FL_03EEC5          ;$04D869 |
    JMP.W CODE_JL_04830C          ;$04D86D |

DATA8_04D870:
    db $76,$D8,$76,$D8,$A5,$D8    ;$04D870 |
    LDA.W $7509,Y                 ;$04D876 |
    BNE CODE_04D884               ;$04D879 |
    LDX.W #$130A                  ;$04D87B |
    JSL.L CODE_FL_03960B          ;$04D87E |
    BRA CODE_04D88B               ;$04D882 |

CODE_04D884:
    LDX.W #$14B0                  ;$04D884 |
    JSL.L CODE_FL_03960B          ;$04D887 |

CODE_04D88B:
    LDA.W $74CD,Y                 ;$04D88B |
    AND.W #$FF00                  ;$04D88E |
    CMP.W #$0200                  ;$04D891 |
    BNE CODE_04D8A4               ;$04D894 |
    LDA.W $7AC1                   ;$04D896 |
    BEQ CODE_04D8A4               ;$04D899 |
    LDA.W #$003F                  ;$04D89B |
    JSL.L PlaySFX                 ;$04D89E |
    LDY.B $39                     ;$04D8A2 |

CODE_04D8A4:
    RTS                           ;$04D8A4 |
    LDA.W $7509,Y                 ;$04D8A5 |
    BEQ CODE_04D8B2               ;$04D8A8 |
    LDX.W #$14B0                  ;$04D8AA |
    JSL.L CODE_FL_03960B          ;$04D8AD |
    RTS                           ;$04D8B1 |

CODE_04D8B2:
    LDA.W #$006E                  ;$04D8B2 |
    STA.W Obj_Pose,Y              ;$04D8B5 |
    RTS                           ;$04D8B8 |
    LDX.W #$0030                  ;$04D8B9 |
    JSL.L CODE_FL_038DBA          ;$04D8BC |
    JSL.L CODE_FL_03C9DD          ;$04D8C0 |

CODE_JP_04D8C4:
    JMP.W (DATA8_04D8C7,X)        ;$04D8C4 |

DATA8_04D8C7:
    db $32,$DA,$D1,$D8,$84,$D9,$C9,$D9;$04D8C7 |
    db $C9,$DA                    ;$04D8CF |
    TYX                           ;$04D8D1 |
    STZ.W $7509,X                 ;$04D8D2 |
    STZ.W $750D,X                 ;$04D8D5 |
    JSL.L CODE_FL_03AD1A          ;$04D8D8 |
    LDX.W #$006E                  ;$04D8DC |
    JSL.L CODE_FL_009AEB          ;$04D8DF |
    LDA.W #$009E                  ;$04D8E3 |
    STA.W Obj_Pose,Y              ;$04D8E6 |
    LDA.W #$D8EF                  ;$04D8E9 |
    STA.W Obj_TickCallbackAddr,Y  ;$04D8EC |
    JSL.L CODE_FL_03AC54          ;$04D8EF |
    LDA.W $748D,Y                 ;$04D8F3 |
    CMP.W #$0002                  ;$04D8F6 |
    BNE CODE_04D908               ;$04D8F9 |
    JSL.L CODE_FL_03BA5E          ;$04D8FB |
    JSL.L CODE_FL_02D405          ;$04D8FF |
    BCS CODE_04D915               ;$04D903 |
    JMP.W CODE_JL_04830C          ;$04D905 |

CODE_04D908:
    JSL.L CODE_FL_03BA8D          ;$04D908 |
    JSL.L CODE_FL_02D405          ;$04D90C |
    BCS CODE_04D915               ;$04D910 |
    JMP.W CODE_JL_04830C          ;$04D912 |

CODE_04D915:
    LDA.W #$D943                  ;$04D915 |
    STA.W Obj_TickCallbackAddr,Y  ;$04D918 |
    LDA.W #$3758                  ;$04D91B |
    LDX.W #$00C4                  ;$04D91E |
    JSL.L SetScriptPointer        ;$04D921 |
    LDA.W #$0004                  ;$04D925 |
    STA.W $7515,Y                 ;$04D928 |
    LDA.W $750D,Y                 ;$04D92B |
    STA.W $7519,Y                 ;$04D92E |
    LDA.W #$FFFF                  ;$04D931 |
    STA.W $750D,Y                 ;$04D934 |
    LDA.W #$003D                  ;$04D937 |
    JSL.L PlaySFX                 ;$04D93A |
    LDY.B $39                     ;$04D93E |
    JMP.W CODE_JL_04836E          ;$04D940 |
    JSL.L AS_BeginAltInterpreter  ;$04D943 |
    BCS CODE_04D975               ;$04D947 |
    LDA.W $748D,Y                 ;$04D949 |
    CMP.W #$0002                  ;$04D94C |
    BNE CODE_04D965               ;$04D94F |
    JSL.L CODE_FL_03BA5E          ;$04D951 |
    LDA.W Obj_VAR4,Y              ;$04D955 |
    BEQ CODE_04D962               ;$04D958 |
    JSL.L CODE_FL_03EE38          ;$04D95A |
    JSL.L CODE_FL_03F0C1          ;$04D95E |

CODE_04D962:
    JMP.W CODE_JL_04830C          ;$04D962 |

CODE_04D965:
    JSL.L CODE_FL_03BA8D          ;$04D965 |
    LDA.W Obj_VAR4,Y              ;$04D969 |
    BEQ CODE_04D972               ;$04D96C |
    JML.L CODE_JL_049198          ;$04D96E |

CODE_04D972:
    JMP.W CODE_JL_04830C          ;$04D972 |

CODE_04D975:
    LDA.W $748D,Y                 ;$04D975 |
    CMP.W #$0002                  ;$04D978 |
    BNE CODE_04D980               ;$04D97B |
    JMP.W CODE_JP_04D82D          ;$04D97D |

CODE_04D980:
    JML.L CODE_JL_0490FD          ;$04D980 |
    TYX                           ;$04D984 |
    STZ.W $7509,X                 ;$04D985 |
    STZ.W $750D,X                 ;$04D988 |
    LDA.W #$0006                  ;$04D98B |
    STA.W $7515,Y                 ;$04D98E |
    JSL.L CODE_FL_03AD1A          ;$04D991 |
    LDA.W #$003D                  ;$04D995 |
    JSL.L PlaySFX                 ;$04D998 |
    LDY.B $39                     ;$04D99C |
    LDA.W #$376A                  ;$04D99E |
    LDX.W #$00C4                  ;$04D9A1 |
    JSL.L SetScriptPointer        ;$04D9A4 |
    LDA.W #$D9AE                  ;$04D9A8 |
    STA.W Obj_TickCallbackAddr,Y  ;$04D9AB |
    JSL.L AS_BeginAltInterpreter  ;$04D9AE |
    BCS CODE_04D9C5               ;$04D9B2 |
    LDX.W #$000E                  ;$04D9B4 |
    LDY.W #$0004                  ;$04D9B7 |
    JSL.L CODE_FL_03ADD1          ;$04D9BA |
    JSL.L CODE_FL_03B3E4          ;$04D9BE |
    JMP.W CODE_JL_04830C          ;$04D9C2 |

CODE_04D9C5:
    JML.L CODE_JL_0490FD          ;$04D9C5 |
    LDA.W #$0001                  ;$04D9C9 |
    STA.W $7449,Y                 ;$04D9CC |
    LDA.W #$0000                  ;$04D9CF |
    STA.W $35E3,Y                 ;$04D9D2 |
    LDA.W #$0000                  ;$04D9D5 |
    LDX.W #$88D0                  ;$04D9D8 |
    JSL.L CODE_FL_03D6A0          ;$04D9DB |
    JSL.L CODE_FL_03ACE9          ;$04D9DF |
    LDA.W #$3782                  ;$04D9E3 |
    LDX.W #$00C4                  ;$04D9E6 |
    JSL.L SetScriptPointer        ;$04D9E9 |
    LDA.W #$D9F3                  ;$04D9ED |
    STA.W Obj_TickCallbackAddr,Y  ;$04D9F0 |
    LDA.W $36EA,Y                 ;$04D9F3 |
    BEQ CODE_04DA2A               ;$04D9F6 |
    JSL.L AS_BeginAltInterpreter  ;$04D9F8 |
    BCS CODE_04DA2A               ;$04D9FC |
    JSL.L CODE_FL_03BA8D          ;$04D9FE |
    BEQ CODE_04DA2E               ;$04DA02 |
    LDA.W Obj_VAR4,Y              ;$04DA04 |
    BEQ CODE_04DA19               ;$04DA07 |
    JSL.L CODE_FL_03EE38          ;$04DA09 |
    JSL.L CODE_FL_03EDC6          ;$04DA0D |
    JSL.L CODE_FL_03EDE0          ;$04DA11 |
    JSL.L CODE_FL_03EE21          ;$04DA15 |

CODE_04DA19:
    LDA.W P1_Frame_Gameplay,Y     ;$04DA19 |
    AND.W P2_CurrentXDirectionalInput,Y;$04DA1C |
    BEQ CODE_04DA27               ;$04DA1F |
    LDY.W #$0004                  ;$04DA21 |
    JMP.W CODE_JP_0482AF          ;$04DA24 |

CODE_04DA27:
    JMP.W CODE_JL_04830C          ;$04DA27 |

CODE_04DA2A:
    JML.L CODE_JL_0490FD          ;$04DA2A |

CODE_04DA2E:
    JML.L CODE_JL_049098          ;$04DA2E |
    TYX                           ;$04DA32 |
    STZ.W $7515,X                 ;$04DA33 |
    STZ.W $7519,X                 ;$04DA36 |
    LDA.W #$0001                  ;$04DA39 |
    STA.W $7449,Y                 ;$04DA3C |
    STA.W $7455,Y                 ;$04DA3F |
    LDA.W #$0026                  ;$04DA42 |
    JSL.L CODE_FL_03987F          ;$04DA45 |
    BCC CODE_04DA57               ;$04DA49 |
    LDA.W #$37AF                  ;$04DA4B |
    LDX.W #$00C4                  ;$04DA4E |
    JSL.L SetScriptPointer        ;$04DA51 |
    BRA CODE_04DA61               ;$04DA55 |

CODE_04DA57:
    LDA.W #$3797                  ;$04DA57 |
    LDX.W #$00C4                  ;$04DA5A |
    JSL.L SetScriptPointer        ;$04DA5D |

CODE_04DA61:
    LDA.W #$DA67                  ;$04DA61 |
    STA.W Obj_TickCallbackAddr,Y  ;$04DA64 |
    JSL.L AS_BeginAltInterpreter  ;$04DA67 |
    BCS CODE_04DAA9               ;$04DA6B |
    LDA.W $748D,Y                 ;$04DA6D |
    CMP.W #$0002                  ;$04DA70 |
    BNE CODE_04DA7C               ;$04DA73 |
    JSL.L CODE_FL_03BA5E          ;$04DA75 |
    JMP.W CODE_JL_04830C          ;$04DA79 |

CODE_04DA7C:
    JSL.L CODE_FL_058413          ;$04DA7C |
    BCC CODE_04DA99               ;$04DA80 |
    LDA.W #$0008                  ;$04DA82 |
    STA.W $7515,Y                 ;$04DA85 |
    TXA                           ;$04DA88 |
    STA.W $7519,Y                 ;$04DA89 |
    LDA.W #$0007                  ;$04DA8C |
    JSL.L CODE_FL_03CC3D          ;$04DA8F |
    LDX.W #$0006                  ;$04DA93 |
    JMP.W CODE_JP_04D8C4          ;$04DA96 |

CODE_04DA99:
    JSL.L CODE_FL_03BA8D          ;$04DA99 |
    LDA.W Obj_VAR2,Y              ;$04DA9D |
    BEQ CODE_04DAA6               ;$04DAA0 |
    JSL.L CODE_FL_05843C          ;$04DAA2 |

CODE_04DAA6:
    JMP.W CODE_JL_04830C          ;$04DAA6 |

CODE_04DAA9:
    LDA.W Obj_VAR3,Y              ;$04DAA9 |
    BEQ CODE_04DABA               ;$04DAAC |
    LDA.W #$0001                  ;$04DAAE |
    STA.W $7509,Y                 ;$04DAB1 |
    LDA.W #$0002                  ;$04DAB4 |
    STA.W $7515,Y                 ;$04DAB7 |

CODE_04DABA:
    LDA.W $748D,Y                 ;$04DABA |
    CMP.W #$0002                  ;$04DABD |
    BNE CODE_04DAC5               ;$04DAC0 |
    JMP.W CODE_JP_04D82D          ;$04DAC2 |

CODE_04DAC5:
    JML.L CODE_JL_0490FD          ;$04DAC5 |
    LDA.W #$0001                  ;$04DAC9 |
    STA.W $7441,Y                 ;$04DACC |
    STA.W $7449,Y                 ;$04DACF |
    TYX                           ;$04DAD2 |
    STZ.W $7515,X                 ;$04DAD3 |
    STZ.W $7519,X                 ;$04DAD6 |
    LDA.W #$37C0                  ;$04DAD9 |
    LDX.W #$00C4                  ;$04DADC |
    JSL.L SetScriptPointer        ;$04DADF |
    LDA.W #$DAE9                  ;$04DAE3 |
    STA.W Obj_TickCallbackAddr,Y  ;$04DAE6 |
    JSL.L AS_BeginAltInterpreter  ;$04DAE9 |
    BCS CODE_04DAF6               ;$04DAED |
    JSL.L CODE_FL_03BA8D          ;$04DAEF |
    JMP.W CODE_JL_04830C          ;$04DAF3 |

CODE_04DAF6:
    LDA.W #$0000                  ;$04DAF6 |
    STA.W $7509,Y                 ;$04DAF9 |
    LDA.W #$0010                  ;$04DAFC |
    STA.W $7515,Y                 ;$04DAFF |
    JML.L CODE_JL_0490FD          ;$04DB02 |

CODE_JP_04DB06:
    LDA.W #$DB0C                  ;$04DB06 |
    STA.W Obj_TickCallbackAddr,Y  ;$04DB09 |
    LDA.W $7509,Y                 ;$04DB0C |
    BNE CODE_04DB14               ;$04DB0F |
    JMP.W CODE_JP_04D69B          ;$04DB11 |

CODE_04DB14:
    LDA.W #$008E                  ;$04DB14 |
    STA.W Obj_Pose,Y              ;$04DB17 |
    JSL.L CODE_FL_03EDB6          ;$04DB1A |
    BNE CODE_04DB27               ;$04DB1E |
    LDX.W #$0098                  ;$04DB20 |
    JSL.L CODE_FL_039590          ;$04DB23 |

CODE_04DB27:
    LDX.W #$0000                  ;$04DB27 |
    LDY.W #$0004                  ;$04DB2A |
    JSL.L CODE_FL_03ADD1          ;$04DB2D |
    JSL.L CODE_FL_03B514          ;$04DB31 |
    JSL.L CODE_FL_03EE38          ;$04DB35 |
    JSL.L CODE_FL_03EDE0          ;$04DB39 |
    JSL.L CODE_FL_03EEC5          ;$04DB3D |
    JSL.L CODE_FL_03F0D6          ;$04DB41 |
    JMP.W CODE_JL_04830C          ;$04DB45 |

CODE_JP_04DB48:
    LDX.W #$0002                  ;$04DB48 |
    JSL.L CODE_FL_038DBA          ;$04DB4B |
    LDA.W #$0001                  ;$04DB4F |
    STA.W $74CD,Y                 ;$04DB52 |
    LDA.W #$DB5B                  ;$04DB55 |
    STA.W Obj_TickCallbackAddr,Y  ;$04DB58 |
    LDA.W $7509,Y                 ;$04DB5B |
    BNE CODE_04DB63               ;$04DB5E |
    JMP.W CODE_JP_04D6B7          ;$04DB60 |

CODE_04DB63:
    LDX.W #$14A2                  ;$04DB63 |
    JSL.L CODE_FL_03960B          ;$04DB66 |
    JSL.L CODE_FL_03EDB6          ;$04DB6A |
    BEQ CODE_04DB76               ;$04DB6E |
    LDA.W #$008E                  ;$04DB70 |
    STA.W Obj_Pose,Y              ;$04DB73 |

CODE_04DB76:
    LDX.W #$0002                  ;$04DB76 |
    LDY.W #$0004                  ;$04DB79 |
    JSL.L CODE_FL_03ADD1          ;$04DB7C |
    JSL.L CODE_FL_03B57D          ;$04DB80 |
    JSL.L CODE_FL_03EE38          ;$04DB84 |
    JSL.L CODE_FL_03EDE0          ;$04DB88 |
    JSL.L CODE_FL_03EEC5          ;$04DB8C |
    JSL.L CODE_FL_03F1AC          ;$04DB90 |
    JMP.W CODE_JL_04830C          ;$04DB94 |

CODE_JP_04DB97:
    LDA.W #$0001                  ;$04DB97 |
    STA.W $74CD,Y                 ;$04DB9A |
    LDA.W #$DBA3                  ;$04DB9D |
    STA.W Obj_TickCallbackAddr,Y  ;$04DBA0 |
    LDA.W $7509,Y                 ;$04DBA3 |
    BNE CODE_04DBAB               ;$04DBA6 |
    JMP.W CODE_JP_04D6D3          ;$04DBA8 |

CODE_04DBAB:
    JSL.L CODE_FL_03EDB6          ;$04DBAB |
    LDX.W #$14B0                  ;$04DBAF |
    JSL.L CODE_FL_03960B          ;$04DBB2 |
    LDX.W #$0004                  ;$04DBB6 |
    LDY.W #$0004                  ;$04DBB9 |
    JSL.L CODE_FL_03ADD1          ;$04DBBC |
    JSL.L CODE_FL_03B5E4          ;$04DBC0 |
    JSL.L CODE_FL_03EE38          ;$04DBC4 |
    JSL.L CODE_FL_03EDE0          ;$04DBC8 |
    JSL.L CODE_FL_03EEC5          ;$04DBCC |
    JSL.L CODE_FL_03F262          ;$04DBD0 |
    JSL.L CODE_FL_03BF7E          ;$04DBD4 |
    JMP.W CODE_JL_04830C          ;$04DBD8 |

CODE_JP_04DBDB:
    LDA.W #$0090                  ;$04DBDB |
    STA.W Obj_Pose,Y              ;$04DBDE |
    LDA.W #$DBE7                  ;$04DBE1 |
    STA.W Obj_TickCallbackAddr,Y  ;$04DBE4 |
    LDA.W $7509,Y                 ;$04DBE7 |
    BNE CODE_04DBEF               ;$04DBEA |
    JMP.W CODE_JP_04D6EF          ;$04DBEC |

CODE_04DBEF:
    JSL.L CODE_FL_03EDB6          ;$04DBEF |
    LDX.W #$0098                  ;$04DBF3 |
    JSL.L CODE_FL_039590          ;$04DBF6 |
    LDX.W #$0004                  ;$04DBFA |
    LDY.W #$0004                  ;$04DBFD |
    JSL.L CODE_FL_03ADD1          ;$04DC00 |
    JSL.L CODE_FL_03B3FC          ;$04DC04 |
    JSL.L CODE_FL_03EE38          ;$04DC08 |
    JSL.L CODE_FL_03EDE0          ;$04DC0C |
    JSL.L CODE_FL_03EEC5          ;$04DC10 |
    JSL.L CODE_FL_03F2E3          ;$04DC14 |
    JMP.W CODE_JL_04830C          ;$04DC18 |

CODE_JP_04DC1B:
    LDA.W #$0001                  ;$04DC1B |
    STA.W $74CD,Y                 ;$04DC1E |
    JSL.L CODE_FL_03C2A9          ;$04DC21 |
    LDA.W #$DC2B                  ;$04DC25 |
    STA.W Obj_TickCallbackAddr,Y  ;$04DC28 |
    LDA.W $7509,Y                 ;$04DC2B |
    BNE CODE_04DC33               ;$04DC2E |
    JMP.W CODE_JP_04D7E4          ;$04DC30 |

CODE_04DC33:
    LDX.W #$14B0                  ;$04DC33 |
    JSL.L CODE_FL_03960B          ;$04DC36 |
    LDX.W #$0006                  ;$04DC3A |
    LDY.W #$0004                  ;$04DC3D |
    JSL.L CODE_FL_03ADE4          ;$04DC40 |
    JSL.L CODE_FL_03B6AE          ;$04DC44 |
    BEQ CODE_04DC4C               ;$04DC48 |
    BPL CODE_04DC5B               ;$04DC4A |

CODE_04DC4C:
    JSL.L CODE_FL_03EE38          ;$04DC4C |
    JSL.L CODE_FL_03EFB3          ;$04DC50 |
    JSL.L CODE_FL_03EEC5          ;$04DC54 |
    JMP.W CODE_JL_04830C          ;$04DC58 |

CODE_04DC5B:
    JML.L CODE_JL_0490FD          ;$04DC5B |

CODE_JP_04DC5F:
    LDA.W #$0001                  ;$04DC5F |
    STA.W $74CD,Y                 ;$04DC62 |
    JSL.L CODE_FL_03C2A9          ;$04DC65 |
    LDA.W #$0220                  ;$04DC69 |
    STA.W $37A2,Y                 ;$04DC6C |
    JSL.L CODE_FL_03AC95          ;$04DC6F |
    LDA.W #$DC79                  ;$04DC73 |
    STA.W Obj_TickCallbackAddr,Y  ;$04DC76 |
    LDA.W $7509,Y                 ;$04DC79 |
    BNE CODE_04DC81               ;$04DC7C |
    JMP.W CODE_JP_04D7E4          ;$04DC7E |

CODE_04DC81:
    LDX.W #$14B0                  ;$04DC81 |
    JSL.L CODE_FL_03960B          ;$04DC84 |
    LDX.W #$000A                  ;$04DC88 |
    LDY.W #$0004                  ;$04DC8B |
    JSL.L CODE_FL_03ADE4          ;$04DC8E |
    JSL.L CODE_FL_03B6AE          ;$04DC92 |
    BEQ CODE_04DC9A               ;$04DC96 |
    BPL CODE_04DCA9               ;$04DC98 |

CODE_04DC9A:
    JSL.L CODE_FL_03EE38          ;$04DC9A |
    JSL.L CODE_FL_03EFB3          ;$04DC9E |
    JSL.L CODE_FL_03EEC5          ;$04DCA2 |
    JMP.W CODE_JL_04830C          ;$04DCA6 |

CODE_04DCA9:
    JML.L CODE_JL_0490FD          ;$04DCA9 |

CODE_JP_04DCAD:
    LDA.W #$DCB3                  ;$04DCAD |
    STA.W Obj_TickCallbackAddr,Y  ;$04DCB0 |
    LDA.W $7509,Y                 ;$04DCB3 |
    BNE CODE_04DCBB               ;$04DCB6 |
    JMP.W CODE_JP_04D7E4          ;$04DCB8 |

CODE_04DCBB:
    LDX.W #$14B0                  ;$04DCBB |
    JSL.L CODE_FL_03960B          ;$04DCBE |
    JSL.L CODE_FL_03EDB6          ;$04DCC2 |
    LDX.W #$0006                  ;$04DCC6 |
    LDY.W #$0004                  ;$04DCC9 |
    JSL.L CODE_FL_03ADE4          ;$04DCCC |
    JSL.L CODE_FL_03B6AE          ;$04DCD0 |
    BEQ CODE_04DCD8               ;$04DCD4 |
    BPL CODE_04DCE7               ;$04DCD6 |

CODE_04DCD8:
    JSL.L CODE_FL_03EE38          ;$04DCD8 |
    JSL.L CODE_FL_03EFB3          ;$04DCDC |
    JSL.L CODE_FL_03EEC5          ;$04DCE0 |
    JMP.W CODE_JL_04830C          ;$04DCE4 |

CODE_04DCE7:
    JML.L CODE_JL_0490FD          ;$04DCE7 |
    LDY.B $39                     ;$04DCEB |
    SEP #$20                      ;$04DCED |
    LDA.B #$04                    ;$04DCEF |
    STA.W Obj_TickCallbackBank,Y  ;$04DCF1 |
    REP #$20                      ;$04DCF4 |
    JMP.W (DATA8_04DCF9,X)        ;$04DCF6 |

DATA8_04DCF9:
    db $33,$DD,$72,$DD,$C4,$DD,$0A,$DE;$04DCF9 |
    db $47,$DE,$95,$DE,$B1,$DE,$33,$DD;$04DD01 |
    db $33,$DD,$33,$DD,$31,$DD,$31,$DD;$04DD09 |
    db $31,$DD,$0B,$88,$84,$87,$C3,$87;$04DD11 |
    db $B4,$DE,$CB,$DE,$D9,$DE,$D2,$8C;$04DD19 |
    db $31,$DD,$31,$DD,$31,$DD,$31,$DD;$04DD21 |
    db $67,$DF,$31,$DD,$31,$DD,$31,$DD;$04DD29 |

CODE_04DD31:
    BRA CODE_04DD31               ;$04DD31 |

CODE_JP_04DD33:
    JSL.L CODE_FL_0482FD          ;$04DD33 |
    LDX.W #$0000                  ;$04DD37 |
    JSL.L CODE_FL_038DBA          ;$04DD3A |
    LDA.W #$DD44                  ;$04DD3E |
    STA.W Obj_TickCallbackAddr,Y  ;$04DD41 |
    LDX.W #$1334                  ;$04DD44 |
    JSL.L CODE_FL_03960B          ;$04DD47 |
    JSL.L CODE_FL_03EDB6          ;$04DD4B |
    JSL.L CODE_FL_03F348          ;$04DD4F |
    JSL.L CODE_FL_03B33F          ;$04DD53 |
    JSL.L CODE_FL_03BC91          ;$04DD57 |
    JSL.L CODE_FL_03F5C3          ;$04DD5B |
    JSL.L CODE_FL_03EE38          ;$04DD5F |
    JSL.L CODE_FL_03EE21          ;$04DD63 |
    JSL.L CODE_FL_03EEC5          ;$04DD67 |
    JSL.L CODE_FL_03F165          ;$04DD6B |
    JMP.W CODE_JL_04830C          ;$04DD6F |
    JSL.L CODE_FL_0482FD          ;$04DD72 |
    LDX.W #$0002                  ;$04DD76 |
    JSL.L CODE_FL_038DBA          ;$04DD79 |
    LDA.W #$DD83                  ;$04DD7D |
    STA.W Obj_TickCallbackAddr,Y  ;$04DD80 |
    LDX.W #$1340                  ;$04DD83 |
    LDA.W Obj_VAR2,Y              ;$04DD86 |
    BEQ CODE_04DD92               ;$04DD89 |
    TYX                           ;$04DD8B |
    DEC.W Obj_VAR2,X              ;$04DD8C |
    LDX.W #$1358                  ;$04DD8F |

CODE_04DD92:
    JSL.L CODE_FL_03960B          ;$04DD92 |
    JSL.L CODE_FL_03EDB6          ;$04DD96 |
    JSL.L CODE_FL_03F348          ;$04DD9A |
    LDY.W #$0002                  ;$04DD9E |
    JSL.L CODE_FL_03AE29          ;$04DDA1 |
    JSL.L CODE_FL_03B33F          ;$04DDA5 |
    JSL.L CODE_FL_03BC91          ;$04DDA9 |
    JSL.L CODE_FL_03F5C3          ;$04DDAD |
    JSL.L CODE_FL_03EE38          ;$04DDB1 |
    JSL.L CODE_FL_03EE21          ;$04DDB5 |
    JSL.L CODE_FL_03EEC5          ;$04DDB9 |
    JSL.L CODE_FL_03F223          ;$04DDBD |
    JMP.W CODE_JL_04830C          ;$04DDC1 |
    JSL.L CODE_FL_0482FD          ;$04DDC4 |
    LDX.W #$0004                  ;$04DDC8 |
    JSL.L CODE_FL_038DBA          ;$04DDCB |
    LDA.W #$DDD5                  ;$04DDCF |
    STA.W Obj_TickCallbackAddr,Y  ;$04DDD2 |
    LDX.W #$1358                  ;$04DDD5 |
    JSL.L CODE_FL_03960B          ;$04DDD8 |
    JSL.L CODE_FL_03EDB6          ;$04DDDC |
    JSL.L CODE_FL_03F348          ;$04DDE0 |
    LDY.W #$0004                  ;$04DDE4 |
    JSL.L CODE_FL_03AE29          ;$04DDE7 |
    JSL.L CODE_FL_03B33F          ;$04DDEB |
    JSL.L CODE_FL_03BC91          ;$04DDEF |
    JSL.L CODE_FL_03F5C3          ;$04DDF3 |
    JSL.L CODE_FL_03EE38          ;$04DDF7 |
    JSL.L CODE_FL_03EE21          ;$04DDFB |
    JSL.L CODE_FL_03EEC5          ;$04DDFF |
    JSL.L CODE_FL_03F294          ;$04DE03 |
    JMP.W CODE_JL_04830C          ;$04DE07 |
    JSL.L CODE_FL_0482FD          ;$04DE0A |
    LDX.W #$0006                  ;$04DE0E |
    JSL.L CODE_FL_038DBA          ;$04DE11 |
    LDA.W #$0048                  ;$04DE15 |
    STA.W Obj_Pose,Y              ;$04DE18 |
    LDA.W #$DE21                  ;$04DE1B |
    STA.W Obj_TickCallbackAddr,Y  ;$04DE1E |
    JSL.L CODE_FL_03F348          ;$04DE21 |
    LDY.W #$000E                  ;$04DE25 |
    JSL.L CODE_FL_03AE29          ;$04DE28 |
    JSL.L CODE_FL_03B33F          ;$04DE2C |
    JSL.L CODE_FL_03BC91          ;$04DE30 |
    JSL.L CODE_FL_03F5C3          ;$04DE34 |
    JSL.L CODE_FL_03EE38          ;$04DE38 |
    JSL.L CODE_FL_03EE21          ;$04DE3C |
    JSL.L CODE_FL_03F2E3          ;$04DE40 |
    JMP.W CODE_JL_04830C          ;$04DE44 |
    JSL.L CODE_FL_0482FD          ;$04DE47 |
    LDA.W #$0025                  ;$04DE4B |
    JSL.L PlaySFX                 ;$04DE4E |
    LDY.B $39                     ;$04DE52 |
    LDX.W #$0008                  ;$04DE54 |
    JSL.L CODE_FL_038DBA          ;$04DE57 |
    LDA.W #$0000                  ;$04DE5B |
    STA.W Obj_YSpeed,Y            ;$04DE5E |
    LDA.W #$0B5A                  ;$04DE61 |
    LDX.W #$00C4                  ;$04DE64 |
    JSL.L SetScriptPointer        ;$04DE67 |
    LDA.W #$DE71                  ;$04DE6B |
    STA.W Obj_TickCallbackAddr,Y  ;$04DE6E |
    LDA.W #$0062                  ;$04DE71 |
    STA.W Obj_Pose,Y              ;$04DE74 |
    JSL.L CODE_FL_03F348          ;$04DE77 |
    JSL.L CODE_FL_03C0CA          ;$04DE7B |
    JSL.L AS_BeginAltInterpreter  ;$04DE7F |
    LDY.W #$000E                  ;$04DE83 |
    JSL.L CODE_FL_03AE29          ;$04DE86 |
    JSL.L CODE_FL_03BC91          ;$04DE8A |
    JSL.L CODE_FL_03F2C1          ;$04DE8E |
    JMP.W CODE_JL_04830C          ;$04DE92 |
    JSL.L CODE_FL_028E58          ;$04DE95 |
    JSL.L CODE_FL_03F398          ;$04DE99 |
    BCC CODE_04DEAE               ;$04DE9D |
    JSL.L CODE_FL_03ACE9          ;$04DE9F |
    LDA.W $36EA,Y                 ;$04DEA3 |
    BEQ CODE_04DEAB               ;$04DEA6 |
    JMP.W CODE_JP_04DD33          ;$04DEA8 |

CODE_04DEAB:
    JMP.W CODE_JP_04DD33          ;$04DEAB |

CODE_04DEAE:
    JMP.W CODE_JP_04888E          ;$04DEAE |
    JMP.W CODE_JP_048958          ;$04DEB1 |
    LDX.W #$0020                  ;$04DEB4 |
    JSL.L CODE_FL_038DBA          ;$04DEB7 |
    LDA.W #$DEC1                  ;$04DEBB |
    STA.W Obj_TickCallbackAddr,Y  ;$04DEBE |
    LDX.W #$1340                  ;$04DEC1 |
    JSL.L CODE_FL_03960B          ;$04DEC4 |
    JMP.W CODE_JP_048CB2          ;$04DEC8 |
    LDX.W #$0022                  ;$04DECB |
    JSL.L CODE_FL_038DBA          ;$04DECE |
    JSL.L CODE_FL_03C31C          ;$04DED2 |
    JMP.W CODE_JP_04DD33          ;$04DED6 |

CODE_JP_04DED9:
    LDX.W #$0024                  ;$04DED9 |
    JSL.L CODE_FL_038DBA          ;$04DEDC |
    LDA.W #$DEE6                  ;$04DEE0 |
    STA.W Obj_TickCallbackAddr,Y  ;$04DEE3 |
    LDY.W #$0010                  ;$04DEE6 |
    JSL.L CODE_FL_03AE29          ;$04DEE9 |
    LDX.W #$000A                  ;$04DEED |
    LDA.W #$0008                  ;$04DEF0 |
    LDY.W #$FE60                  ;$04DEF3 |
    JSL.L CODE_FL_03B307          ;$04DEF6 |
    JSL.L CODE_FL_03A4A4          ;$04DEFA |
    JSL.L CODE_FL_03EDB6          ;$04DEFE |
    JSL.L CODE_FL_03B420          ;$04DF02 |
    JSL.L CODE_FL_039DC4          ;$04DF06 |
    JSR.W (DATA8_04DF1C,X)        ;$04DF0A |
    JSL.L CODE_FL_03F5C3          ;$04DF0D |
    JSL.L CODE_FL_03EE38          ;$04DF11 |
    JSL.L CODE_FL_03EEC5          ;$04DF15 |
    JMP.W CODE_JL_04830C          ;$04DF19 |

DATA8_04DF1C:
    db $22,$DF,$43,$DF,$5F,$DF    ;$04DF1C |
    LDX.W #$1340                  ;$04DF22 |
    JSL.L CODE_FL_03960B          ;$04DF25 |
    LDA.W $74CD,Y                 ;$04DF29 |
    AND.W #$FF00                  ;$04DF2C |
    CMP.W #$0200                  ;$04DF2F |
    BNE CODE_04DF42               ;$04DF32 |
    LDA.W $7AC1                   ;$04DF34 |
    BEQ CODE_04DF42               ;$04DF37 |
    LDA.W #$003F                  ;$04DF39 |
    JSL.L PlaySFX                 ;$04DF3C |
    LDY.B $39                     ;$04DF40 |

CODE_04DF42:
    RTS                           ;$04DF42 |
    LDX.W #$1334                  ;$04DF43 |
    JSL.L CODE_FL_03960B          ;$04DF46 |
    LDA.W $74CD,Y                 ;$04DF4A |
    AND.W #$FF00                  ;$04DF4D |
    CMP.W #$0200                  ;$04DF50 |
    BNE CODE_04DF5E               ;$04DF53 |
    LDA.W #$003F                  ;$04DF55 |
    JSL.L PlaySFX                 ;$04DF58 |
    LDY.B $39                     ;$04DF5C |

CODE_04DF5E:
    RTS                           ;$04DF5E |
    LDX.W #$1334                  ;$04DF5F |
    JSL.L CODE_FL_03960B          ;$04DF62 |
    RTS                           ;$04DF66 |
    LDX.W #$0030                  ;$04DF67 |
    JSL.L CODE_FL_038DBA          ;$04DF6A |
    JSL.L CODE_FL_03CA00          ;$04DF6E |
    LDA.W #$0000                  ;$04DF72 |
    STA.W $7509,Y                 ;$04DF75 |
    JMP.W (DATA8_04DF7B,X)        ;$04DF78 |

DATA8_04DF7B:
    db $87,$DF,$BE,$DF,$F5,$DF,$25,$E0;$04DF7B |
    db $55,$E0,$85,$E0            ;$04DF83 |
    LDA.W #$0688                  ;$04DF87 |
    JSL.L CODE_FL_0581A9          ;$04DF8A |
    LDA.W #$3AE3                  ;$04DF8E |
    LDX.W #$00C4                  ;$04DF91 |
    JSL.L SetScriptPointer        ;$04DF94 |
    LDA.W #$DF9E                  ;$04DF98 |
    STA.W Obj_TickCallbackAddr,Y  ;$04DF9B |
    JSL.L AS_BeginAltInterpreter  ;$04DF9E |
    BCS CODE_04DFBB               ;$04DFA2 |
    JSL.L CODE_FL_03B33F          ;$04DFA4 |
    JSL.L CODE_FL_03BC91          ;$04DFA8 |
    JSL.L CODE_FL_03BC84          ;$04DFAC |
    LDA.W Obj_VAR4,Y              ;$04DFB0 |
    BEQ CODE_04DFB8               ;$04DFB3 |
    JMP.W CODE_JP_04E0DB          ;$04DFB5 |

CODE_04DFB8:
    JMP.W CODE_JL_04830C          ;$04DFB8 |

CODE_04DFBB:
    JMP.W CODE_JP_04DD33          ;$04DFBB |
    LDA.W #$069E                  ;$04DFBE |
    JSL.L CODE_FL_0581A9          ;$04DFC1 |
    LDA.W #$3AFE                  ;$04DFC5 |
    LDX.W #$00C4                  ;$04DFC8 |
    JSL.L SetScriptPointer        ;$04DFCB |
    LDA.W #$DFD5                  ;$04DFCF |
    STA.W Obj_TickCallbackAddr,Y  ;$04DFD2 |
    JSL.L AS_BeginAltInterpreter  ;$04DFD5 |
    BCS CODE_04DFF2               ;$04DFD9 |
    JSL.L CODE_FL_03B33F          ;$04DFDB |
    JSL.L CODE_FL_03BC91          ;$04DFDF |
    JSL.L CODE_FL_03BC84          ;$04DFE3 |
    LDA.W Obj_VAR4,Y              ;$04DFE7 |
    BEQ CODE_04DFEF               ;$04DFEA |
    JMP.W CODE_JP_04E0DB          ;$04DFEC |

CODE_04DFEF:
    JMP.W CODE_JL_04830C          ;$04DFEF |

CODE_04DFF2:
    JMP.W CODE_JP_04DD33          ;$04DFF2 |
    LDA.W #$3B19                  ;$04DFF5 |
    LDX.W #$00C4                  ;$04DFF8 |
    JSL.L SetScriptPointer        ;$04DFFB |
    LDA.W #$E005                  ;$04DFFF |
    STA.W Obj_TickCallbackAddr,Y  ;$04E002 |
    JSL.L AS_BeginAltInterpreter  ;$04E005 |
    BCS CODE_04E022               ;$04E009 |
    JSL.L CODE_FL_03B33F          ;$04E00B |
    JSL.L CODE_FL_03BC91          ;$04E00F |
    JSL.L CODE_FL_03BC84          ;$04E013 |
    LDA.W Obj_VAR4,Y              ;$04E017 |
    BEQ CODE_04E01F               ;$04E01A |
    JMP.W CODE_JP_04E0DB          ;$04E01C |

CODE_04E01F:
    JMP.W CODE_JL_04830C          ;$04E01F |

CODE_04E022:
    JMP.W CODE_JP_04DD33          ;$04E022 |
    LDA.W #$3B3F                  ;$04E025 |
    LDX.W #$00C4                  ;$04E028 |
    JSL.L SetScriptPointer        ;$04E02B |
    LDA.W #$E035                  ;$04E02F |
    STA.W Obj_TickCallbackAddr,Y  ;$04E032 |
    JSL.L AS_BeginAltInterpreter  ;$04E035 |
    BCS CODE_04E052               ;$04E039 |
    JSL.L CODE_FL_03B33F          ;$04E03B |
    JSL.L CODE_FL_03BC91          ;$04E03F |
    JSL.L CODE_FL_03BC84          ;$04E043 |
    LDA.W Obj_VAR4,Y              ;$04E047 |
    BEQ CODE_04E04F               ;$04E04A |
    JMP.W CODE_JP_04E0DB          ;$04E04C |

CODE_04E04F:
    JMP.W CODE_JL_04830C          ;$04E04F |

CODE_04E052:
    JMP.W CODE_JP_04DD33          ;$04E052 |
    LDA.W #$3B65                  ;$04E055 |
    LDX.W #$00C4                  ;$04E058 |
    JSL.L SetScriptPointer        ;$04E05B |
    LDA.W #$E065                  ;$04E05F |
    STA.W Obj_TickCallbackAddr,Y  ;$04E062 |
    JSL.L AS_BeginAltInterpreter  ;$04E065 |
    BCS CODE_04E082               ;$04E069 |
    JSL.L CODE_FL_03B33F          ;$04E06B |
    JSL.L CODE_FL_03BC91          ;$04E06F |
    JSL.L CODE_FL_03BC84          ;$04E073 |
    LDA.W Obj_VAR4,Y              ;$04E077 |
    BEQ CODE_04E07F               ;$04E07A |
    JMP.W CODE_JP_04E0DB          ;$04E07C |

CODE_04E07F:
    JMP.W CODE_JL_04830C          ;$04E07F |

CODE_04E082:
    JMP.W CODE_JP_04DD33          ;$04E082 |
    LDA.W #$0688                  ;$04E085 |
    JSL.L CODE_FL_0581A9          ;$04E088 |
    LDA.W #$3AE3                  ;$04E08C |
    LDX.W #$00C4                  ;$04E08F |
    JSL.L SetScriptPointer        ;$04E092 |
    LDA.W #$E09C                  ;$04E096 |
    STA.W Obj_TickCallbackAddr,Y  ;$04E099 |
    JSL.L AS_BeginAltInterpreter  ;$04E09C |
    BCS CODE_04E0A9               ;$04E0A0 |
    JSL.L CODE_FL_03BA5E          ;$04E0A2 |
    JMP.W CODE_JL_04830C          ;$04E0A6 |

CODE_04E0A9:
    JMP.W CODE_JP_04DED9          ;$04E0A9 |
    LDA.W AbilityTable,Y          ;$04E0AC |
    CMP.W #$000C                  ;$04E0AF |
    CLC                           ;$04E0B2 |
    BNE CODE_04E0DA               ;$04E0B3 |
    LDA.W $7509,Y                 ;$04E0B5 |
    CMP.W #$0010                  ;$04E0B8 |
    BCC CODE_04E0DA               ;$04E0BB |
    LDA.W #$009C                  ;$04E0BD |
    STA.W Obj_Pose,Y              ;$04E0C0 |
    LDA.W $7515,Y                 ;$04E0C3 |
    BNE CODE_04E0D9               ;$04E0C6 |
    LDA.W #$0002                  ;$04E0C8 |
    LDX.W #$0077                  ;$04E0CB |
    JSL.L CODE_FL_009AEB          ;$04E0CE |
    LDA.W #$06B4                  ;$04E0D2 |
    JSL.L CODE_FL_0581A9          ;$04E0D5 |

CODE_04E0D9:
    SEC                           ;$04E0D9 |

CODE_04E0DA:
    RTL                           ;$04E0DA |

CODE_JP_04E0DB:
    LDA.W $36EA,Y                 ;$04E0DB |
    BEQ CODE_04E0F7               ;$04E0DE |
    JSL.L CODE_FL_03EE38          ;$04E0E0 |
    JSL.L CODE_FL_03EDE0          ;$04E0E4 |
    JSL.L CODE_FL_03EE21          ;$04E0E8 |
    JSL.L CODE_FL_03EEC5          ;$04E0EC |
    JSL.L CODE_FL_03F165          ;$04E0F0 |
    JMP.W CODE_JL_04830C          ;$04E0F4 |

CODE_04E0F7:
    JSL.L CODE_FL_03EE38          ;$04E0F7 |
    LDA.W $368E,Y                 ;$04E0FB |
    AND.W #$0F00                  ;$04E0FE |
    BEQ CODE_04E109               ;$04E101 |
    LDA.W #$DD33                  ;$04E103 |
    STA.W Obj_TickCallbackAddr,Y  ;$04E106 |

CODE_04E109:
    JMP.W CODE_JL_04830C          ;$04E109 |

CODE_JL_04E10C:
    LDY.B $39                     ;$04E10C |
    SEP #$20                      ;$04E10E |
    LDA.B #$04                    ;$04E110 |
    STA.W Obj_TickCallbackBank,Y  ;$04E112 |
    REP #$20                      ;$04E115 |
    JMP.W (DATA8_04E11A,X)        ;$04E117 |

DATA8_04E11A:
    db $54,$E1,$68,$E1,$7C,$E1,$90,$E1;$04E11A |
    db $A4,$E1,$06,$E2,$22,$E2,$25,$E2;$04E122 |
    db $44,$E2,$6D,$E2,$52,$E1,$52,$E1;$04E12A |
    db $52,$E1,$0B,$88,$84,$87,$C3,$87;$04E132 |
    db $81,$E2,$97,$E2,$AE,$E2,$D2,$8C;$04E13A |
    db $52,$E1,$52,$E1,$52,$E1,$52,$E1;$04E142 |
    db $1B,$E3,$52,$E1,$D2,$E1,$52,$E1;$04E14A |

CODE_04E152:
    BRA CODE_04E152               ;$04E152 |

CODE_JP_04E154:
    JSL.L CODE_FL_0482FD          ;$04E154 |
    LDX.W #$0000                  ;$04E158 |
    JSL.L CODE_FL_038DBA          ;$04E15B |
    LDA.W #$855A                  ;$04E15F |
    STA.W Obj_TickCallbackAddr,Y  ;$04E162 |
    JMP.W CODE_JP_04855A          ;$04E165 |
    JSL.L CODE_FL_0482FD          ;$04E168 |
    LDX.W #$0002                  ;$04E16C |
    JSL.L CODE_FL_038DBA          ;$04E16F |
    LDA.W #$859B                  ;$04E173 |
    STA.W Obj_TickCallbackAddr,Y  ;$04E176 |
    JMP.W CODE_JP_04859B          ;$04E179 |
    JSL.L CODE_FL_0482FD          ;$04E17C |
    LDX.W #$0004                  ;$04E180 |
    JSL.L CODE_FL_038DBA          ;$04E183 |
    LDA.W #$85D8                  ;$04E187 |
    STA.W Obj_TickCallbackAddr,Y  ;$04E18A |
    JMP.W CODE_JP_0485D8          ;$04E18D |
    JSL.L CODE_FL_0482FD          ;$04E190 |
    LDX.W #$0006                  ;$04E194 |
    JSL.L CODE_FL_038DBA          ;$04E197 |
    LDA.W #$863A                  ;$04E19B |
    STA.W Obj_TickCallbackAddr,Y  ;$04E19E |
    JMP.W CODE_JP_04863A          ;$04E1A1 |
    JSL.L CODE_FL_0482FD          ;$04E1A4 |
    LDA.W #$0025                  ;$04E1A8 |
    JSL.L PlaySFX                 ;$04E1AB |
    LDY.B $39                     ;$04E1AF |
    LDX.W #$0008                  ;$04E1B1 |
    JSL.L CODE_FL_038DBA          ;$04E1B4 |
    LDA.W #$0B5A                  ;$04E1B8 |
    LDX.W #$00C4                  ;$04E1BB |
    JSL.L SetScriptPointer        ;$04E1BE |
    LDA.W #$E1C8                  ;$04E1C2 |
    STA.W Obj_TickCallbackAddr,Y  ;$04E1C5 |
    LDX.W #$0060                  ;$04E1C8 |
    JSL.L CODE_FL_039590          ;$04E1CB |
    JMP.W CODE_JP_048619          ;$04E1CF |
    LDX.W #$0034                  ;$04E1D2 |
    JSL.L CODE_FL_038DBA          ;$04E1D5 |
    LDA.W #$1160                  ;$04E1D9 |
    JSL.L CODE_FL_0581A9          ;$04E1DC |
    LDA.W #$0047                  ;$04E1E0 |
    JSL.L PlaySFX                 ;$04E1E3 |
    LDY.B $39                     ;$04E1E7 |
    JSL.L CODE_FL_03ACE9          ;$04E1E9 |
    LDA.W #$004C                  ;$04E1ED |
    STA.W Obj_Pose,Y              ;$04E1F0 |
    LDA.W #$0B96                  ;$04E1F3 |
    LDX.W #$00C4                  ;$04E1F6 |
    JSL.L SetScriptPointer        ;$04E1F9 |
    LDA.W #$8673                  ;$04E1FD |
    STA.W Obj_TickCallbackAddr,Y  ;$04E200 |
    JMP.W CODE_JP_048673          ;$04E203 |
    JSL.L CODE_FL_028E58          ;$04E206 |
    JSL.L CODE_FL_03F398          ;$04E20A |
    BCC CODE_04E21F               ;$04E20E |
    JSL.L CODE_FL_03ACE9          ;$04E210 |
    LDA.W $36EA,Y                 ;$04E214 |
    BEQ CODE_04E21C               ;$04E217 |
    JMP.W CODE_JP_04E154          ;$04E219 |

CODE_04E21C:
    JMP.W CODE_JP_04E26D          ;$04E21C |

CODE_04E21F:
    JMP.W CODE_JP_04888E          ;$04E21F |
    JMP.W CODE_JP_048958          ;$04E222 |
    JSL.L CODE_FL_0482FD          ;$04E225 |
    LDX.W #$000E                  ;$04E229 |
    JSL.L CODE_FL_038DBA          ;$04E22C |
    LDA.W #$0020                  ;$04E230 |
    JSL.L CODE_FL_0581A9          ;$04E233 |
    JSL.L CODE_FL_03C2A9          ;$04E237 |
    LDA.W #$86E9                  ;$04E23B |
    STA.W Obj_TickCallbackAddr,Y  ;$04E23E |
    JMP.W CODE_JP_0486E9          ;$04E241 |
    JSL.L CODE_FL_0482FD          ;$04E244 |
    LDX.W #$0010                  ;$04E248 |
    JSL.L CODE_FL_038DBA          ;$04E24B |
    LDA.W #$0020                  ;$04E24F |
    JSL.L CODE_FL_0581A9          ;$04E252 |
    JSL.L CODE_FL_03C2A9          ;$04E256 |
    LDA.W #$0200                  ;$04E25A |
    STA.W $37A2,Y                 ;$04E25D |
    JSL.L CODE_FL_03AC95          ;$04E260 |
    LDA.W #$8745                  ;$04E264 |
    STA.W Obj_TickCallbackAddr,Y  ;$04E267 |
    JMP.W CODE_JP_048745          ;$04E26A |

CODE_JP_04E26D:
    JSL.L CODE_FL_0482FD          ;$04E26D |
    LDX.W #$0012                  ;$04E271 |
    JSL.L CODE_FL_038DBA          ;$04E274 |
    LDA.W #$8836                  ;$04E278 |
    STA.W Obj_TickCallbackAddr,Y  ;$04E27B |
    JMP.W CODE_JP_048836          ;$04E27E |
    LDX.W #$0020                  ;$04E281 |
    JSL.L CODE_FL_038DBA          ;$04E284 |
    LDA.W #$006A                  ;$04E288 |
    STA.W Obj_Pose,Y              ;$04E28B |
    LDA.W #$8CB2                  ;$04E28E |
    STA.W Obj_TickCallbackAddr,Y  ;$04E291 |
    JMP.W CODE_JP_048CB2          ;$04E294 |
    LDX.W #$0022                  ;$04E297 |
    JSL.L CODE_FL_038DBA          ;$04E29A |
    JSL.L CODE_FL_03C31C          ;$04E29E |
    LDA.W #$002D                  ;$04E2A2 |
    JSL.L PlaySFX                 ;$04E2A5 |
    LDY.B $39                     ;$04E2A9 |
    JMP.W CODE_JP_04E26D          ;$04E2AB |
    LDX.W #$0024                  ;$04E2AE |
    JSL.L CODE_FL_038DBA          ;$04E2B1 |
    LDA.W #$E2BB                  ;$04E2B5 |
    STA.W Obj_TickCallbackAddr,Y  ;$04E2B8 |
    LDY.W #$0010                  ;$04E2BB |
    JSL.L CODE_FL_03AE29          ;$04E2BE |
    LDX.W #$000A                  ;$04E2C2 |
    LDA.W #$0008                  ;$04E2C5 |
    LDY.W #$FEE0                  ;$04E2C8 |
    JSL.L CODE_FL_03B307          ;$04E2CB |
    JSL.L CODE_FL_03A4A4          ;$04E2CF |
    JSL.L CODE_FL_03EDB6          ;$04E2D3 |
    JSL.L CODE_FL_03B420          ;$04E2D7 |
    JSL.L CODE_FL_039DC4          ;$04E2DB |
    JSR.W (DATA8_04E2ED,X)        ;$04E2DF |
    JSL.L CODE_FL_03F5C3          ;$04E2E2 |
    JSL.L CODE_FL_03EEC5          ;$04E2E6 |
    JMP.W CODE_JL_04830C          ;$04E2EA |

DATA8_04E2ED:
    db $F3,$E2,$F3,$E2,$14,$E3    ;$04E2ED |
    LDX.W #$1364                  ;$04E2F3 |
    JSL.L CODE_FL_03960B          ;$04E2F6 |
    LDA.W $74CD,Y                 ;$04E2FA |
    AND.W #$FF00                  ;$04E2FD |
    CMP.W #$0200                  ;$04E300 |
    BNE CODE_04E313               ;$04E303 |
    LDA.W $7AC1                   ;$04E305 |
    BEQ CODE_04E313               ;$04E308 |
    LDA.W #$003F                  ;$04E30A |
    JSL.L PlaySFX                 ;$04E30D |
    LDY.B $39                     ;$04E311 |

CODE_04E313:
    RTS                           ;$04E313 |
    LDA.W #$006A                  ;$04E314 |
    STA.W Obj_Pose,Y              ;$04E317 |
    RTS                           ;$04E31A |
    LDA.W #$0001                  ;$04E31B |
    STA.W $754D,Y                 ;$04E31E |
    LDX.W #$0030                  ;$04E321 |
    JSL.L CODE_FL_038DBA          ;$04E324 |
    LDA.W #$0002                  ;$04E328 |
    LDX.W $7495,Y                 ;$04E32B |
    CPX.W #$0004                  ;$04E32E |
    BNE CODE_04E334               ;$04E331 |
    DEC A                         ;$04E333 |

CODE_04E334:
    STA.W Obj_VAR3,Y              ;$04E334 |
    LDA.W #$0000                  ;$04E337 |
    STA.W $7451,Y                 ;$04E33A |
    LDA.W #$000E                  ;$04E33D |
    STA.W $35E3,Y                 ;$04E340 |
    LDA.W #$0000                  ;$04E343 |
    LDX.W #$88D0                  ;$04E346 |
    JSL.L CODE_FL_03D6A0          ;$04E349 |
    LDA.W #$0100                  ;$04E34D |
    STA.W $37A2,Y                 ;$04E350 |
    JSL.L CODE_FL_03ACA8          ;$04E353 |
    LDA.W #$3CA6                  ;$04E357 |
    LDX.W #$00C4                  ;$04E35A |
    JSL.L SetScriptPointer        ;$04E35D |
    LDA.W #$E367                  ;$04E361 |
    STA.W Obj_TickCallbackAddr,Y  ;$04E364 |
    JSL.L AS_BeginAltInterpreter  ;$04E367 |
    BCS CODE_04E387               ;$04E36B |
    LDY.W #$0004                  ;$04E36D |
    JSL.L CODE_FL_03B03A          ;$04E370 |
    JSL.L CODE_FL_03A4A4          ;$04E374 |
    JSL.L CODE_FL_03BCCE          ;$04E378 |
    JSL.L CODE_FL_02D965          ;$04E37C |
    JSL.L CODE_FL_03EFED          ;$04E380 |
    JMP.W CODE_JL_04830C          ;$04E384 |

CODE_04E387:
    JMP.W CODE_JP_04E38A          ;$04E387 |

CODE_JP_04E38A:
    LDA.W #$0500                  ;$04E38A |
    STA.W $37A2,Y                 ;$04E38D |
    JSL.L CODE_FL_03AC95          ;$04E390 |

CODE_JP_04E394:
    TYX                           ;$04E394 |
    STZ.W $7515,X                 ;$04E395 |
    LDA.W #$000E                  ;$04E398 |
    STA.W $35E3,Y                 ;$04E39B |
    LDA.W #$0000                  ;$04E39E |
    LDX.W #$88D0                  ;$04E3A1 |
    JSL.L CODE_FL_03D6A0          ;$04E3A4 |
    LDA.W #$3CBB                  ;$04E3A8 |
    LDX.W #$00C4                  ;$04E3AB |
    JSL.L SetScriptPointer        ;$04E3AE |
    LDA.W #$E3B8                  ;$04E3B2 |
    STA.W Obj_TickCallbackAddr,Y  ;$04E3B5 |
    JSL.L CODE_FL_02DB36          ;$04E3B8 |
    JSL.L CODE_FL_04E659          ;$04E3BC |
    JSL.L CODE_FL_04E589          ;$04E3C0 |
    JSL.L AS_BeginAltInterpreter  ;$04E3C4 |
    JSL.L CODE_FL_03A4A4          ;$04E3C8 |
    JSL.L CODE_FL_03BCCE          ;$04E3CC |
    BCS CODE_04E3D6               ;$04E3D0 |
    JSL.L CODE_FL_03A7C6          ;$04E3D2 |

CODE_04E3D6:
    BCC CODE_04E3E4               ;$04E3D6 |
    TYX                           ;$04E3D8 |
    LDA.B $A2,X                   ;$04E3D9 |
    CMP.W #$0200                  ;$04E3DB |
    BCS CODE_04E419               ;$04E3DE |
    JSL.L CODE_FL_03ACE9          ;$04E3E0 |

CODE_04E3E4:
    JSL.L CODE_FL_02D86C          ;$04E3E4 |
    JSL.L CODE_FL_02D852          ;$04E3E8 |
    BCS CODE_04E3FF               ;$04E3EC |
    JSL.L CODE_FL_02DADA          ;$04E3EE |
    BCS CODE_04E407               ;$04E3F2 |
    JSL.L CODE_FL_02D965          ;$04E3F4 |
    JSL.L CODE_FL_03EFED          ;$04E3F8 |
    JMP.W CODE_JL_04830C          ;$04E3FC |

CODE_04E3FF:
    LDA.W #$E505                  ;$04E3FF |
    STA.W Obj_TickCallbackAddr,Y  ;$04E402 |
    BRA CODE_04E41F               ;$04E405 |

CODE_04E407:
    BPL CODE_04E411               ;$04E407 |
    LDA.W #$E43D                  ;$04E409 |
    STA.W Obj_TickCallbackAddr,Y  ;$04E40C |
    BRA CODE_04E41F               ;$04E40F |

CODE_04E411:
    LDA.W #$E4B7                  ;$04E411 |
    STA.W Obj_TickCallbackAddr,Y  ;$04E414 |
    BRA CODE_04E41F               ;$04E417 |

CODE_04E419:
    LDA.W #$E555                  ;$04E419 |
    STA.W Obj_TickCallbackAddr,Y  ;$04E41C |

CODE_04E41F:
    JSL.L CODE_FL_02D965          ;$04E41F |
    JMP.W CODE_JL_04836E          ;$04E423 |
    LDA.W $36FA,Y                 ;$04E426 |
    EOR.W #$FFFF                  ;$04E429 |
    INC A                         ;$04E42C |
    STA.W $36FA,Y                 ;$04E42D |
    LDA.W #$0258                  ;$04E430 |
    STA.W $37A2,Y                 ;$04E433 |
    JSL.L CODE_FL_03AC95          ;$04E436 |
    JMP.W CODE_JP_04E394          ;$04E43A |
    JSL.L CODE_FL_03ACDE          ;$04E43D |
    LDA.W $36FA,Y                 ;$04E441 |
    STA.W $7657,Y                 ;$04E444 |
    JSL.L CODE_FL_058151          ;$04E447 |
    LDA.W #$000E                  ;$04E44B |
    STA.W $35E3,Y                 ;$04E44E |
    JSL.L CODE_FL_03D6F9          ;$04E451 |
    LDA.W #$3CCE                  ;$04E455 |
    LDX.W #$00C4                  ;$04E458 |
    JSL.L SetScriptPointer        ;$04E45B |
    LDA.W #$E465                  ;$04E45F |
    STA.W Obj_TickCallbackAddr,Y  ;$04E462 |
    JSL.L AS_BeginAltInterpreter  ;$04E465 |
    BCS CODE_04E487               ;$04E469 |
    JSL.L CODE_FL_02DB36          ;$04E46B |
    LDY.W #$0004                  ;$04E46F |
    JSL.L CODE_FL_03B03A          ;$04E472 |
    JSL.L CODE_FL_03A4A4          ;$04E476 |
    JSL.L CODE_FL_03BCCE          ;$04E47A |
    JSL.L CODE_FL_02D852          ;$04E47E |
    BCS CODE_04E49C               ;$04E482 |
    JMP.W CODE_JL_04830C          ;$04E484 |

CODE_04E487:
    LDA.W $36FA,Y                 ;$04E487 |
    EOR.W #$FFFF                  ;$04E48A |
    INC A                         ;$04E48D |
    STA.W $36FA,Y                 ;$04E48E |
    JSL.L CODE_FL_03BD4F          ;$04E491 |
    JSL.L CODE_FL_03AD1A          ;$04E495 |
    JMP.W CODE_JP_04E394          ;$04E499 |

CODE_04E49C:
    LDA.W $36FA,Y                 ;$04E49C |
    EOR.W #$FFFF                  ;$04E49F |
    INC A                         ;$04E4A2 |
    STA.W $36FA,Y                 ;$04E4A3 |
    JSL.L CODE_FL_03BD4F          ;$04E4A6 |
    JSL.L CODE_FL_03AD1A          ;$04E4AA |
    LDA.W #$E505                  ;$04E4AE |
    STA.W Obj_TickCallbackAddr,Y  ;$04E4B1 |
    JMP.W CODE_JL_04830C          ;$04E4B4 |
    JSL.L CODE_FL_03ACDE          ;$04E4B7 |
    JSL.L CODE_FL_058151          ;$04E4BB |
    LDA.W #$0002                  ;$04E4BF |
    STA.W $35E3,Y                 ;$04E4C2 |
    JSL.L CODE_FL_03D6F9          ;$04E4C5 |
    LDA.W #$3CEB                  ;$04E4C9 |
    LDX.W #$00C4                  ;$04E4CC |
    JSL.L SetScriptPointer        ;$04E4CF |
    LDA.W #$E4D9                  ;$04E4D3 |
    STA.W Obj_TickCallbackAddr,Y  ;$04E4D6 |
    JSL.L AS_BeginAltInterpreter  ;$04E4D9 |
    BCS CODE_04E4EE               ;$04E4DD |
    JSL.L CODE_FL_02DB36          ;$04E4DF |
    JSL.L CODE_FL_03A4A4          ;$04E4E3 |
    JSL.L CODE_FL_03B420          ;$04E4E7 |
    JMP.W CODE_JL_04830C          ;$04E4EB |

CODE_04E4EE:
    LDA.W $36FA,Y                 ;$04E4EE |
    EOR.W #$FFFF                  ;$04E4F1 |
    INC A                         ;$04E4F4 |
    STA.W $36FA,Y                 ;$04E4F5 |
    LDA.W #$0258                  ;$04E4F8 |
    STA.W $37A2,Y                 ;$04E4FB |
    JSL.L CODE_FL_03AC95          ;$04E4FE |
    JMP.W CODE_JP_04E38A          ;$04E502 |
    JSL.L CODE_FL_058151          ;$04E505 |
    LDA.W #$0002                  ;$04E509 |
    STA.W $35E3,Y                 ;$04E50C |
    LDA.W #$3D01                  ;$04E50F |
    LDX.W #$00C4                  ;$04E512 |
    JSL.L SetScriptPointer        ;$04E515 |
    LDA.W #$E51F                  ;$04E519 |
    STA.W Obj_TickCallbackAddr,Y  ;$04E51C |
    JSL.L AS_BeginAltInterpreter  ;$04E51F |
    BCS CODE_04E53E               ;$04E523 |
    JSL.L CODE_FL_02DB36          ;$04E525 |
    LDX.W #$0014                  ;$04E529 |
    LDY.W #$0004                  ;$04E52C |
    JSL.L CODE_FL_03ADD1          ;$04E52F |
    JSL.L CODE_FL_03BCCE          ;$04E533 |
    JSL.L CODE_FL_03EFED          ;$04E537 |
    JMP.W CODE_JL_04830C          ;$04E53B |

CODE_04E53E:
    LDA.W $36EA,Y                 ;$04E53E |
    BEQ CODE_04E551               ;$04E541 |
    LDA.W $7519,Y                 ;$04E543 |
    BEQ CODE_04E551               ;$04E546 |
    LDA.W #$E1A4                  ;$04E548 |
    STA.W Obj_TickCallbackAddr,Y  ;$04E54B |
    JMP.W CODE_JL_04836E          ;$04E54E |

CODE_04E551:
    JML.L CODE_JL_0490FD          ;$04E551 |
    JSL.L CODE_FL_03AD1A          ;$04E555 |
    LDA.W #$0004                  ;$04E559 |
    LDX.W #$001F                  ;$04E55C |
    JSL.L CODE_FL_009AEB          ;$04E55F |
    LDA.W $7AC1                   ;$04E563 |
    BEQ CODE_04E571               ;$04E566 |
    LDA.W #$0007                  ;$04E568 |
    JSL.L PlaySFX                 ;$04E56B |
    LDY.B $39                     ;$04E56F |

CODE_04E571:
    JSL.L CODE_FL_03ACDE          ;$04E571 |
    LDA.W #$3D0D                  ;$04E575 |
    LDX.W #$00C4                  ;$04E578 |
    JSL.L SetScriptPointer        ;$04E57B |
    LDA.W #$923B                  ;$04E57F |
    STA.W Obj_TickCallbackAddr,Y  ;$04E582 |
    JML.L CODE_JP_04923B          ;$04E585 |

CODE_FL_04E589:
    LDA.W Obj_YSpeed,Y            ;$04E589 |
    BEQ CODE_04E5A7               ;$04E58C |
    LDA.W $36F6,Y                 ;$04E58E |
    LDA.W $36F6,Y                 ;$04E591 |
    CMP.W #$0007                  ;$04E594 |
    BNE CODE_04E5A7               ;$04E597 |
    LDA.W $7451,Y                 ;$04E599 |
    CMP.W #$0007                  ;$04E59C |
    LDA.W #$0000                  ;$04E59F |
    BCC CODE_04E5A7               ;$04E5A2 |
    LDA.W $36F6,Y                 ;$04E5A4 |

CODE_04E5A7:
    STA.B WorkRAM_Start           ;$04E5A7 |
    LDA.W $368E,Y                 ;$04E5A9 |
    AND.W ButtonMap_P2Attack,Y    ;$04E5AC |
    SEC                           ;$04E5AF |
    BEQ CODE_04E5B3               ;$04E5B0 |
    CLC                           ;$04E5B2 |

CODE_04E5B3:
    LDA.B WorkRAM_Start           ;$04E5B3 |
    BCS CODE_04E5BB               ;$04E5B5 |
    CLC                           ;$04E5B7 |
    ADC.W #$0008                  ;$04E5B8 |

CODE_04E5BB:
    LDX.W $36FA,Y                 ;$04E5BB |
    BPL CODE_04E5C3               ;$04E5BE |
    ORA.W #$0010                  ;$04E5C0 |

CODE_04E5C3:
    ASL A                         ;$04E5C3 |
    TAX                           ;$04E5C4 |
    LDA.W Wheelie_Rider           ;$04E5C5 |
    BEQ CODE_04E5D0               ;$04E5C8 |
    LDA.L DATA8_04E619,X          ;$04E5CA |
    BRA CODE_04E5D4               ;$04E5CE |

CODE_04E5D0:
    LDA.L DATA8_04E5D9,X          ;$04E5D0 |

CODE_04E5D4:
    TAX                           ;$04E5D4 |
    JML.L CODE_JL_03AE89          ;$04E5D5 |

DATA8_04E5D9:
    db $E9,$F4,$F3,$F4,$FD,$F4,$07,$F5;$04E5D9 |
    db $11,$F5,$1B,$F5,$25,$F5,$2F,$F5;$04E5E1 |
    db $39,$F5,$43,$F5,$4D,$F5,$57,$F5;$04E5E9 |
    db $61,$F5,$6B,$F5,$75,$F5,$2F,$F5;$04E5F1 |
    db $E9,$F4,$11,$F5,$1B,$F5,$25,$F5;$04E5F9 |
    db $F3,$F4,$FD,$F4,$07,$F5,$2F,$F5;$04E601 |
    db $39,$F5,$61,$F5,$6B,$F5,$75,$F5;$04E609 |
    db $43,$F5,$4D,$F5,$57,$F5,$2F,$F5;$04E611 |

DATA8_04E619:
    db $A7,$FB,$B1,$FB,$BB,$FB,$C5,$FB;$04E619 |
    db $CF,$FB,$D9,$FB,$E3,$FB,$ED,$FB;$04E621 |
    db $A7,$FB,$B1,$FB,$BB,$FB,$C5,$FB;$04E629 |
    db $CF,$FB,$D9,$FB,$E3,$FB,$ED,$FB;$04E631 |
    db $A7,$FB,$CF,$FB,$D9,$FB,$E3,$FB;$04E639 |
    db $B1,$FB,$BB,$FB,$C5,$FB,$ED,$FB;$04E641 |
    db $A7,$FB,$CF,$FB,$D9,$FB,$E3,$FB;$04E649 |
    db $B1,$FB,$BB,$FB,$C5,$FB,$ED,$FB;$04E651 |

CODE_FL_04E659:
    LDX.W Obj_XPosition,Y         ;$04E659 |
    LDA.W Obj_YPosition,Y         ;$04E65C |
    CLC                           ;$04E65F |
    ADC.W #$0006                  ;$04E660 |
    TAY                           ;$04E663 |
    JSL.L CODE_FL_01DA7C          ;$04E664 |
    BEQ CODE_04E693               ;$04E668 |
    LDA.W $37A2,Y                 ;$04E66A |
    CMP.W #$0180                  ;$04E66D |
    BCC CODE_04E693               ;$04E670 |
    LDA.W Obj_YPosition,Y         ;$04E672 |
    LDX.W #$0018                  ;$04E675 |
    JSL.L CODE_FL_00A5F7          ;$04E678 |
    LDY.B $39                     ;$04E67C |
    LDA.W #$0012                  ;$04E67E |
    SEC                           ;$04E681 |
    SBC.W $32E6                   ;$04E682 |
    CLC                           ;$04E685 |
    ADC.W Obj_YPosition,Y         ;$04E686 |
    LDA.W #$0000                  ;$04E689 |
    STA.W Obj_YSpeed,Y            ;$04E68C |
    STA.W $7509,Y                 ;$04E68F |
    RTL                           ;$04E692 |

CODE_04E693:
    LDA.W #$0001                  ;$04E693 |
    STA.W $7509,Y                 ;$04E696 |
    LDY.W #$0004                  ;$04E699 |
    JSL.L CODE_FL_03B03A          ;$04E69C |
    RTL                           ;$04E6A0 |
    LDY.B $39                     ;$04E6A1 |
    SEP #$20                      ;$04E6A3 |
    LDA.B #$04                    ;$04E6A5 |
    STA.W Obj_TickCallbackBank,Y  ;$04E6A7 |
    REP #$20                      ;$04E6AA |
    JMP.W (DATA8_04E6AF,X)        ;$04E6AC |

DATA8_04E6AF:
    db $E9,$E6,$FD,$E6,$11,$E7,$77,$E7;$04E6AF |
    db $8B,$E7,$24,$E8,$40,$E8,$43,$E8;$04E6B7 |
    db $62,$E8,$8B,$E8,$E7,$E6,$E7,$E6;$04E6BF |
    db $E7,$E6,$0B,$88,$84,$87,$C3,$87;$04E6C7 |
    db $9F,$E8,$B5,$E8,$CC,$E8,$D2,$8C;$04E6CF |
    db $E7,$E6,$E7,$E6,$E7,$E6,$E7,$E6;$04E6D7 |
    db $3D,$E9,$E7,$E6,$F0,$E7,$E7,$E6;$04E6DF |

CODE_04E6E7:
    BRA CODE_04E6E7               ;$04E6E7 |

CODE_JP_04E6E9:
    JSL.L CODE_FL_0482FD          ;$04E6E9 |
    LDX.W #$0000                  ;$04E6ED |
    JSL.L CODE_FL_038DBA          ;$04E6F0 |
    LDA.W #$855A                  ;$04E6F4 |
    STA.W Obj_TickCallbackAddr,Y  ;$04E6F7 |
    JMP.W CODE_JP_04855A          ;$04E6FA |

CODE_JP_04E6FD:
    JSL.L CODE_FL_0482FD          ;$04E6FD |
    LDX.W #$0002                  ;$04E701 |
    JSL.L CODE_FL_038DBA          ;$04E704 |
    LDA.W #$859B                  ;$04E708 |
    STA.W Obj_TickCallbackAddr,Y  ;$04E70B |
    JMP.W CODE_JP_04859B          ;$04E70E |

CODE_JP_04E711:
    JSL.L CODE_FL_0482FD          ;$04E711 |
    LDX.W #$0004                  ;$04E715 |
    JSL.L CODE_FL_038DBA          ;$04E718 |
    LDA.W #$009C                  ;$04E71C |
    STA.W Obj_Pose,Y              ;$04E71F |
    LDA.W #$E728                  ;$04E722 |
    STA.W Obj_TickCallbackAddr,Y  ;$04E725 |
    LDA.W $3094                   ;$04E728 |
    LSR A                         ;$04E72B |
    BCC CODE_04E738               ;$04E72C |
    LDA.W #$0008                  ;$04E72E |
    LDX.W #$0078                  ;$04E731 |
    JSL.L CODE_FL_009AEB          ;$04E734 |

CODE_04E738:
    LDA.W $7AC1                   ;$04E738 |
    BEQ CODE_04E74E               ;$04E73B |
    LDA.W $3094                   ;$04E73D |
    AND.W #$001F                  ;$04E740 |
    BEQ CODE_04E74C               ;$04E743 |
    LDA.W #$009B                  ;$04E745 |
    JSL.L PlaySFX                 ;$04E748 |

CODE_04E74C:
    LDY.B $39                     ;$04E74C |

CODE_04E74E:
    JSL.L CODE_FL_03EDB6          ;$04E74E |
    LDX.W #$0004                  ;$04E752 |
    LDY.W #$0004                  ;$04E755 |
    JSL.L CODE_FL_03ADD1          ;$04E758 |
    JSL.L CODE_FL_03B5E4          ;$04E75C |
    JSL.L CODE_FL_03EE38          ;$04E760 |
    JSL.L CODE_FL_03EDE0          ;$04E764 |
    JSL.L CODE_FL_03EE21          ;$04E768 |
    JSL.L CODE_FL_03F262          ;$04E76C |
    JSL.L CODE_FL_03D2C1          ;$04E770 |
    JMP.W CODE_JL_04830C          ;$04E774 |
    JSL.L CODE_FL_0482FD          ;$04E777 |
    LDX.W #$0006                  ;$04E77B |
    JSL.L CODE_FL_038DBA          ;$04E77E |
    LDA.W #$863A                  ;$04E782 |
    STA.W Obj_TickCallbackAddr,Y  ;$04E785 |
    JMP.W CODE_JP_04863A          ;$04E788 |
    JSL.L CODE_FL_0482FD          ;$04E78B |
    LDX.W #$0008                  ;$04E78F |
    JSL.L CODE_FL_038DBA          ;$04E792 |
    LDA.W #$0001                  ;$04E796 |
    STA.W $74CD,Y                 ;$04E799 |
    LDA.W #$0000                  ;$04E79C |
    LDX.W #$87BA                  ;$04E79F |
    JSL.L CODE_FL_03D6A0          ;$04E7A2 |
    LDA.W #$0814                  ;$04E7A6 |
    JSL.L CODE_FL_0581A9          ;$04E7A9 |
    LDA.W #$0B5A                  ;$04E7AD |
    LDX.W #$00C4                  ;$04E7B0 |
    JSL.L SetScriptPointer        ;$04E7B3 |
    LDA.W #$E7BD                  ;$04E7B7 |
    STA.W Obj_TickCallbackAddr,Y  ;$04E7BA |
    JSL.L CODE_FL_03C0CA          ;$04E7BD |
    JSL.L AS_BeginAltInterpreter  ;$04E7C1 |
    LDX.W #$076E                  ;$04E7C5 |
    JSL.L CODE_FL_03960B          ;$04E7C8 |
    LDA.W Obj_Pose,Y              ;$04E7CC |
    CMP.W #$00A8                  ;$04E7CF |
    BCC CODE_04E7DB               ;$04E7D2 |
    LDX.W #$00A8                  ;$04E7D4 |
    JSL.L CODE_FL_039590          ;$04E7D7 |

CODE_04E7DB:
    LDX.W #$000E                  ;$04E7DB |
    LDY.W #$0004                  ;$04E7DE |
    JSL.L CODE_FL_03ADD1          ;$04E7E1 |
    JSL.L CODE_FL_03B530          ;$04E7E5 |
    JSL.L CODE_FL_03F2C1          ;$04E7E9 |
    JMP.W CODE_JL_04830C          ;$04E7ED |
    LDX.W #$0034                  ;$04E7F0 |
    JSL.L CODE_FL_038DBA          ;$04E7F3 |
    LDA.W #$1178                  ;$04E7F7 |
    JSL.L CODE_FL_0581A9          ;$04E7FA |
    LDA.W #$0047                  ;$04E7FE |
    JSL.L PlaySFX                 ;$04E801 |
    LDY.B $39                     ;$04E805 |
    JSL.L CODE_FL_03ACE9          ;$04E807 |
    LDA.W #$004C                  ;$04E80B |
    STA.W Obj_Pose,Y              ;$04E80E |
    LDA.W #$0B96                  ;$04E811 |
    LDX.W #$00C4                  ;$04E814 |
    JSL.L SetScriptPointer        ;$04E817 |
    LDA.W #$8673                  ;$04E81B |
    STA.W Obj_TickCallbackAddr,Y  ;$04E81E |
    JMP.W CODE_JP_048673          ;$04E821 |
    JSL.L CODE_FL_028E58          ;$04E824 |
    JSL.L CODE_FL_03F398          ;$04E828 |
    BCC CODE_04E83D               ;$04E82C |
    JSL.L CODE_FL_03ACE9          ;$04E82E |
    LDA.W $36EA,Y                 ;$04E832 |
    BEQ CODE_04E83A               ;$04E835 |
    JMP.W CODE_JP_04E6E9          ;$04E837 |

CODE_04E83A:
    JMP.W CODE_JP_04E88B          ;$04E83A |

CODE_04E83D:
    JMP.W CODE_JP_04888E          ;$04E83D |
    JMP.W CODE_JP_048958          ;$04E840 |
    JSL.L CODE_FL_0482FD          ;$04E843 |
    LDX.W #$000E                  ;$04E847 |
    JSL.L CODE_FL_038DBA          ;$04E84A |
    LDA.W #$0020                  ;$04E84E |
    JSL.L CODE_FL_0581A9          ;$04E851 |
    JSL.L CODE_FL_03C2A9          ;$04E855 |
    LDA.W #$86E9                  ;$04E859 |
    STA.W Obj_TickCallbackAddr,Y  ;$04E85C |
    JMP.W CODE_JP_0486E9          ;$04E85F |
    JSL.L CODE_FL_0482FD          ;$04E862 |
    LDX.W #$0010                  ;$04E866 |
    JSL.L CODE_FL_038DBA          ;$04E869 |
    LDA.W #$0020                  ;$04E86D |
    JSL.L CODE_FL_0581A9          ;$04E870 |
    JSL.L CODE_FL_03C2A9          ;$04E874 |
    LDA.W #$02A0                  ;$04E878 |
    STA.W $37A2,Y                 ;$04E87B |
    JSL.L CODE_FL_03AC95          ;$04E87E |
    LDA.W #$8745                  ;$04E882 |
    STA.W Obj_TickCallbackAddr,Y  ;$04E885 |
    JMP.W CODE_JP_048745          ;$04E888 |

CODE_JP_04E88B:
    JSL.L CODE_FL_0482FD          ;$04E88B |
    LDX.W #$0012                  ;$04E88F |
    JSL.L CODE_FL_038DBA          ;$04E892 |
    LDA.W #$8836                  ;$04E896 |
    STA.W Obj_TickCallbackAddr,Y  ;$04E899 |
    JMP.W CODE_JP_048836          ;$04E89C |
    LDX.W #$0020                  ;$04E89F |
    JSL.L CODE_FL_038DBA          ;$04E8A2 |
    LDA.W #$006E                  ;$04E8A6 |
    STA.W Obj_Pose,Y              ;$04E8A9 |
    LDA.W #$8CB2                  ;$04E8AC |
    STA.W Obj_TickCallbackAddr,Y  ;$04E8AF |
    JMP.W CODE_JP_048CB2          ;$04E8B2 |
    LDX.W #$0022                  ;$04E8B5 |
    JSL.L CODE_FL_038DBA          ;$04E8B8 |
    JSL.L CODE_FL_03C31C          ;$04E8BC |
    LDA.W #$002D                  ;$04E8C0 |
    JSL.L PlaySFX                 ;$04E8C3 |
    LDY.B $39                     ;$04E8C7 |
    JMP.W CODE_JP_04E88B          ;$04E8C9 |

CODE_JP_04E8CC:
    LDX.W #$0024                  ;$04E8CC |
    JSL.L CODE_FL_038DBA          ;$04E8CF |
    LDA.W #$E8D9                  ;$04E8D3 |
    STA.W Obj_TickCallbackAddr,Y  ;$04E8D6 |
    LDY.W #$0010                  ;$04E8D9 |
    JSL.L CODE_FL_03AE29          ;$04E8DC |
    LDX.W #$000A                  ;$04E8E0 |
    LDA.W #$0008                  ;$04E8E3 |
    LDY.W #$FE60                  ;$04E8E6 |
    JSL.L CODE_FL_03B307          ;$04E8E9 |
    JSL.L CODE_FL_03A4A4          ;$04E8ED |
    JSL.L CODE_FL_03EDB6          ;$04E8F1 |
    JSL.L CODE_FL_03B420          ;$04E8F5 |
    JSL.L CODE_FL_039DC4          ;$04E8F9 |
    JSR.W (DATA8_04E90F,X)        ;$04E8FD |
    JSL.L CODE_FL_03F5C3          ;$04E900 |
    JSL.L CODE_FL_03EE38          ;$04E904 |
    JSL.L CODE_FL_03EEC5          ;$04E908 |
    JMP.W CODE_JL_04830C          ;$04E90C |

DATA8_04E90F:
    db $15,$E9,$15,$E9,$36,$E9    ;$04E90F |
    LDX.W #$13DC                  ;$04E915 |
    JSL.L CODE_FL_03960B          ;$04E918 |
    LDA.W $74CD,Y                 ;$04E91C |
    AND.W #$FF00                  ;$04E91F |
    CMP.W #$0200                  ;$04E922 |
    BNE CODE_04E935               ;$04E925 |
    LDA.W $7AC1                   ;$04E927 |
    BEQ CODE_04E935               ;$04E92A |
    LDA.W #$003F                  ;$04E92C |
    JSL.L PlaySFX                 ;$04E92F |
    LDY.B $39                     ;$04E933 |

CODE_04E935:
    RTS                           ;$04E935 |
    LDA.W #$006E                  ;$04E936 |
    STA.W Obj_Pose,Y              ;$04E939 |
    RTS                           ;$04E93C |
    LDX.W #$0030                  ;$04E93D |
    JSL.L CODE_FL_038DBA          ;$04E940 |
    JSL.L CODE_FL_03CA89          ;$04E944 |

CODE_JP_04E948:
    JMP.W (DATA8_04E94B,X)        ;$04E948 |

DATA8_04E94B:
    db $55,$E9,$92,$E9,$E1,$E9,$2F,$EA;$04E94B |
    db $85,$EA                    ;$04E953 |
    LDA.W #$07D2                  ;$04E955 |
    JSL.L CODE_FL_0581A9          ;$04E958 |
    LDA.W #$40BD                  ;$04E95C |
    LDX.W #$00C4                  ;$04E95F |
    JSL.L SetScriptPointer        ;$04E962 |
    LDA.W #$E96C                  ;$04E966 |
    STA.W Obj_TickCallbackAddr,Y  ;$04E969 |
    JSL.L AS_BeginAltInterpreter  ;$04E96C |
    BCS CODE_04E988               ;$04E970 |
    JSL.L CODE_FL_03BA8D          ;$04E972 |
    LDA.W Obj_VAR4,Y              ;$04E976 |
    BEQ CODE_04E985               ;$04E979 |
    JSL.L CODE_FL_02E01F          ;$04E97B |
    BCS CODE_04E98C               ;$04E97F |
    JML.L CODE_JL_0491CC          ;$04E981 |

CODE_04E985:
    JMP.W CODE_JL_04830C          ;$04E985 |

CODE_04E988:
    JML.L CODE_JL_0490FD          ;$04E988 |

CODE_04E98C:
    LDX.W #$0002                  ;$04E98C |
    JMP.W CODE_JP_04E948          ;$04E98F |
    LDA.W #$40D9                  ;$04E992 |
    LDX.W #$00C4                  ;$04E995 |
    JSL.L SetScriptPointer        ;$04E998 |
    LDA.W #$E9A2                  ;$04E99C |
    STA.W Obj_TickCallbackAddr,Y  ;$04E99F |
    JSL.L AS_BeginAltInterpreter  ;$04E9A2 |
    JSL.L CODE_FL_03BA8D          ;$04E9A6 |
    JSL.L CODE_FL_02E02D          ;$04E9AA |
    BCS CODE_04E9B3               ;$04E9AE |
    JMP.W CODE_JL_04830C          ;$04E9B0 |

CODE_04E9B3:
    LDA.W #$412B                  ;$04E9B3 |
    LDX.W #$00C4                  ;$04E9B6 |
    JSL.L SetScriptPointer        ;$04E9B9 |
    LDA.W #$E9C3                  ;$04E9BD |
    STA.W Obj_TickCallbackAddr,Y  ;$04E9C0 |
    JSL.L AS_BeginAltInterpreter  ;$04E9C3 |
    BCS CODE_04E9DD               ;$04E9C7 |
    JSL.L CODE_FL_03EDB6          ;$04E9C9 |
    JSL.L CODE_FL_03BA8D          ;$04E9CD |
    LDA.W Obj_VAR4,Y              ;$04E9D1 |
    BEQ CODE_04E9DA               ;$04E9D4 |
    JML.L CODE_JL_049198          ;$04E9D6 |

CODE_04E9DA:
    JMP.W CODE_JL_04830C          ;$04E9DA |

CODE_04E9DD:
    JML.L CODE_JL_0490FD          ;$04E9DD |
    LDA.W #$0000                  ;$04E9E1 |
    STA.W $7509,Y                 ;$04E9E4 |
    LDA.W #$002D                  ;$04E9E7 |
    STA.W $7519,Y                 ;$04E9EA |
    LDA.W #$009D                  ;$04E9ED |
    JSL.L PlaySFX                 ;$04E9F0 |
    LDY.B $39                     ;$04E9F4 |
    LDA.W #$0000                  ;$04E9F6 |
    LDX.W #$0078                  ;$04E9F9 |
    JSL.L CODE_FL_009AEB          ;$04E9FC |
    LDA.W #$0000                  ;$04EA00 |
    STA.W $35E3,Y                 ;$04EA03 |
    LDA.W #$FFFF                  ;$04EA06 |
    STA.W Obj_Pose,Y              ;$04EA09 |
    LDA.W #$EA12                  ;$04EA0C |
    STA.W Obj_TickCallbackAddr,Y  ;$04EA0F |
    LDA.W $7509,Y                 ;$04EA12 |
    CMP.W #$0002                  ;$04EA15 |
    BEQ CODE_04EA23               ;$04EA18 |
    TYX                           ;$04EA1A |
    DEC.W $7519,X                 ;$04EA1B |
    BMI CODE_04EA23               ;$04EA1E |
    JMP.W CODE_JL_04836E          ;$04EA20 |

CODE_04EA23:
    JSL.L CODE_FL_02E05E          ;$04EA23 |
    BCC CODE_04EA2C               ;$04EA27 |
    JMP.W CODE_JP_04E711          ;$04EA29 |

CODE_04EA2C:
    JMP.W CODE_JP_04E6FD          ;$04EA2C |
    LDA.W #$0000                  ;$04EA2F |
    STA.W $7509,Y                 ;$04EA32 |
    LDA.W #$002D                  ;$04EA35 |
    STA.W $7519,Y                 ;$04EA38 |
    LDA.W #$009D                  ;$04EA3B |
    JSL.L PlaySFX                 ;$04EA3E |
    LDY.B $39                     ;$04EA42 |
    LDA.W #$0000                  ;$04EA44 |
    LDX.W #$0078                  ;$04EA47 |
    JSL.L CODE_FL_009AEB          ;$04EA4A |
    LDA.W #$0000                  ;$04EA4E |
    STA.W $35E3,Y                 ;$04EA51 |
    LDA.W #$FFFF                  ;$04EA54 |
    STA.W Obj_Pose,Y              ;$04EA57 |
    LDA.W #$EA60                  ;$04EA5A |
    STA.W Obj_TickCallbackAddr,Y  ;$04EA5D |
    LDA.W $7509,Y                 ;$04EA60 |
    CMP.W #$0002                  ;$04EA63 |
    BEQ CODE_04EA71               ;$04EA66 |
    TYX                           ;$04EA68 |
    DEC.W $7519,X                 ;$04EA69 |
    BMI CODE_04EA71               ;$04EA6C |
    JMP.W CODE_JL_04836E          ;$04EA6E |

CODE_04EA71:
    LDA.W #$000A                  ;$04EA71 |
    LDX.W #$0078                  ;$04EA74 |
    JSL.L CODE_FL_009AEB          ;$04EA77 |
    LDA.W #$0000                  ;$04EA7B |
    STA.W ButtonMap_P2Shield,Y    ;$04EA7E |
    JML.L CODE_JL_0490FD          ;$04EA81 |
    LDA.W #$07D2                  ;$04EA85 |
    JSL.L CODE_FL_0581A9          ;$04EA88 |
    LDA.W #$40BD                  ;$04EA8C |
    LDX.W #$00C4                  ;$04EA8F |
    JSL.L SetScriptPointer        ;$04EA92 |
    LDA.W #$EA9C                  ;$04EA96 |
    STA.W Obj_TickCallbackAddr,Y  ;$04EA99 |
    JSL.L AS_BeginAltInterpreter  ;$04EA9C |
    BCS CODE_04EAA9               ;$04EAA0 |
    JSL.L CODE_FL_03BA5E          ;$04EAA2 |
    JMP.W CODE_JL_04830C          ;$04EAA6 |

CODE_04EAA9:
    JMP.W CODE_JP_04E8CC          ;$04EAA9 |
    LDY.B $39                     ;$04EAAC |
    SEP #$20                      ;$04EAAE |
    LDA.B #$04                    ;$04EAB0 |
    STA.W Obj_TickCallbackBank,Y  ;$04EAB2 |
    REP #$20                      ;$04EAB5 |
    JMP.W (DATA8_04EABA,X)        ;$04EAB7 |

DATA8_04EABA:
    db $F4,$EA,$0E,$EB,$28,$EB,$42,$EB;$04EABA |
    db $5C,$EB,$D0,$EB,$F2,$EB,$FB,$EB;$04EAC2 |
    db $20,$EC,$4F,$EC,$F2,$EA,$F2,$EA;$04EACA |
    db $F2,$EA,$0B,$88,$84,$87,$C3,$87;$04EAD2 |
    db $69,$EC,$85,$EC,$A2,$EC,$D2,$8C;$04EADA |
    db $F2,$EA,$F2,$EA,$F2,$EA,$F2,$EA;$04EAE2 |
    db $19,$ED,$F2,$EA,$96,$EB,$F2,$EA;$04EAEA |

CODE_04EAF2:
    BRA CODE_04EAF2               ;$04EAF2 |

CODE_JP_04EAF4:
    JSL.L CODE_FL_0482FD          ;$04EAF4 |
    LDX.W #$0000                  ;$04EAF8 |
    JSL.L CODE_FL_038DBA          ;$04EAFB |
    LDA.W #$007C                  ;$04EAFF |
    STA.W Obj_ZLayer,Y            ;$04EB02 |
    LDA.W #$855A                  ;$04EB05 |
    STA.W Obj_TickCallbackAddr,Y  ;$04EB08 |
    JMP.W CODE_JP_04855A          ;$04EB0B |
    JSL.L CODE_FL_0482FD          ;$04EB0E |
    LDX.W #$0002                  ;$04EB12 |
    JSL.L CODE_FL_038DBA          ;$04EB15 |
    LDA.W #$007C                  ;$04EB19 |
    STA.W Obj_ZLayer,Y            ;$04EB1C |
    LDA.W #$859B                  ;$04EB1F |
    STA.W Obj_TickCallbackAddr,Y  ;$04EB22 |
    JMP.W CODE_JP_04859B          ;$04EB25 |
    JSL.L CODE_FL_0482FD          ;$04EB28 |
    LDX.W #$0004                  ;$04EB2C |
    JSL.L CODE_FL_038DBA          ;$04EB2F |
    LDA.W #$007C                  ;$04EB33 |
    STA.W Obj_ZLayer,Y            ;$04EB36 |
    LDA.W #$85D8                  ;$04EB39 |
    STA.W Obj_TickCallbackAddr,Y  ;$04EB3C |
    JMP.W CODE_JP_0485D8          ;$04EB3F |
    JSL.L CODE_FL_0482FD          ;$04EB42 |
    LDX.W #$0006                  ;$04EB46 |
    JSL.L CODE_FL_038DBA          ;$04EB49 |
    LDA.W #$007C                  ;$04EB4D |
    STA.W Obj_ZLayer,Y            ;$04EB50 |
    LDA.W #$863A                  ;$04EB53 |
    STA.W Obj_TickCallbackAddr,Y  ;$04EB56 |
    JMP.W CODE_JP_04863A          ;$04EB59 |
    JSL.L CODE_FL_0482FD          ;$04EB5C |
    LDA.W #$0025                  ;$04EB60 |
    JSL.L PlaySFX                 ;$04EB63 |
    LDY.B $39                     ;$04EB67 |
    LDX.W #$0008                  ;$04EB69 |
    JSL.L CODE_FL_038DBA          ;$04EB6C |
    LDA.W #$0040                  ;$04EB70 |
    STA.W Obj_ZLayer,Y            ;$04EB73 |
    LDA.W #$0000                  ;$04EB76 |
    STA.W $35E3,Y                 ;$04EB79 |
    LDA.W #$0B5A                  ;$04EB7C |
    LDX.W #$00C4                  ;$04EB7F |
    JSL.L SetScriptPointer        ;$04EB82 |
    LDA.W #$EB8C                  ;$04EB86 |
    STA.W Obj_TickCallbackAddr,Y  ;$04EB89 |
    LDX.W #$005E                  ;$04EB8C |
    JSL.L CODE_FL_039590          ;$04EB8F |
    JMP.W CODE_JP_048619          ;$04EB93 |
    LDX.W #$0034                  ;$04EB96 |
    JSL.L CODE_FL_038DBA          ;$04EB99 |
    LDA.W #$007C                  ;$04EB9D |
    STA.W Obj_ZLayer,Y            ;$04EBA0 |
    LDA.W #$1184                  ;$04EBA3 |
    JSL.L CODE_FL_0581A9          ;$04EBA6 |
    LDA.W #$0047                  ;$04EBAA |
    JSL.L PlaySFX                 ;$04EBAD |
    LDY.B $39                     ;$04EBB1 |
    JSL.L CODE_FL_03ACE9          ;$04EBB3 |
    LDA.W #$004C                  ;$04EBB7 |
    STA.W Obj_Pose,Y              ;$04EBBA |
    LDA.W #$0B96                  ;$04EBBD |
    LDX.W #$00C4                  ;$04EBC0 |
    JSL.L SetScriptPointer        ;$04EBC3 |
    LDA.W #$8673                  ;$04EBC7 |
    STA.W Obj_TickCallbackAddr,Y  ;$04EBCA |
    JMP.W CODE_JP_048673          ;$04EBCD |
    JSL.L CODE_FL_028E58          ;$04EBD0 |
    JSL.L CODE_FL_03F398          ;$04EBD4 |
    BCC CODE_04EBE9               ;$04EBD8 |
    JSL.L CODE_FL_03ACE9          ;$04EBDA |
    LDA.W $36EA,Y                 ;$04EBDE |
    BEQ CODE_04EBE6               ;$04EBE1 |
    JMP.W CODE_JP_04EAF4          ;$04EBE3 |

CODE_04EBE6:
    JMP.W CODE_JP_04EC4F          ;$04EBE6 |

CODE_04EBE9:
    LDA.W #$007C                  ;$04EBE9 |
    STA.W Obj_ZLayer,Y            ;$04EBEC |
    JMP.W CODE_JP_04888E          ;$04EBEF |
    LDA.W #$007C                  ;$04EBF2 |
    STA.W Obj_ZLayer,Y            ;$04EBF5 |
    JMP.W CODE_JP_048958          ;$04EBF8 |
    JSL.L CODE_FL_0482FD          ;$04EBFB |
    LDX.W #$000E                  ;$04EBFF |
    JSL.L CODE_FL_038DBA          ;$04EC02 |
    LDA.W #$007C                  ;$04EC06 |
    STA.W Obj_ZLayer,Y            ;$04EC09 |
    LDA.W #$0020                  ;$04EC0C |
    JSL.L CODE_FL_0581A9          ;$04EC0F |
    JSL.L CODE_FL_03C2A9          ;$04EC13 |
    LDA.W #$86E9                  ;$04EC17 |
    STA.W Obj_TickCallbackAddr,Y  ;$04EC1A |
    JMP.W CODE_JP_0486E9          ;$04EC1D |
    JSL.L CODE_FL_0482FD          ;$04EC20 |
    LDX.W #$0010                  ;$04EC24 |
    JSL.L CODE_FL_038DBA          ;$04EC27 |
    LDA.W #$007C                  ;$04EC2B |
    STA.W Obj_ZLayer,Y            ;$04EC2E |
    LDA.W #$0020                  ;$04EC31 |
    JSL.L CODE_FL_0581A9          ;$04EC34 |
    JSL.L CODE_FL_03C2A9          ;$04EC38 |
    LDA.W #$0280                  ;$04EC3C |
    STA.W $37A2,Y                 ;$04EC3F |
    JSL.L CODE_FL_03AC95          ;$04EC42 |
    LDA.W #$8745                  ;$04EC46 |
    STA.W Obj_TickCallbackAddr,Y  ;$04EC49 |
    JMP.W CODE_JP_048745          ;$04EC4C |

CODE_JP_04EC4F:
    JSL.L CODE_FL_0482FD          ;$04EC4F |
    LDX.W #$0012                  ;$04EC53 |
    JSL.L CODE_FL_038DBA          ;$04EC56 |
    LDA.W #$007C                  ;$04EC5A |
    STA.W Obj_ZLayer,Y            ;$04EC5D |
    LDA.W #$8836                  ;$04EC60 |
    STA.W Obj_TickCallbackAddr,Y  ;$04EC63 |
    JMP.W CODE_JP_048836          ;$04EC66 |
    LDX.W #$0020                  ;$04EC69 |
    JSL.L CODE_FL_038DBA          ;$04EC6C |
    LDA.W #$007C                  ;$04EC70 |
    STA.W Obj_ZLayer,Y            ;$04EC73 |
    LDA.W #$0074                  ;$04EC76 |
    STA.W Obj_Pose,Y              ;$04EC79 |
    LDA.W #$8CB2                  ;$04EC7C |
    STA.W Obj_TickCallbackAddr,Y  ;$04EC7F |
    JMP.W CODE_JP_048CB2          ;$04EC82 |
    LDX.W #$0022                  ;$04EC85 |
    JSL.L CODE_FL_038DBA          ;$04EC88 |
    JSL.L CODE_FL_03C31C          ;$04EC8C |
    LDA.W #$007C                  ;$04EC90 |
    STA.W Obj_ZLayer,Y            ;$04EC93 |
    LDA.W #$002D                  ;$04EC96 |
    JSL.L PlaySFX                 ;$04EC99 |
    LDY.B $39                     ;$04EC9D |
    JMP.W CODE_JP_04EC4F          ;$04EC9F |

CODE_JP_04ECA2:
    LDX.W #$0024                  ;$04ECA2 |
    JSL.L CODE_FL_038DBA          ;$04ECA5 |
    LDA.W #$007C                  ;$04ECA9 |
    STA.W Obj_ZLayer,Y            ;$04ECAC |
    LDA.W #$ECB5                  ;$04ECAF |
    STA.W Obj_TickCallbackAddr,Y  ;$04ECB2 |
    LDY.W #$0010                  ;$04ECB5 |
    JSL.L CODE_FL_03AE29          ;$04ECB8 |
    LDX.W #$000A                  ;$04ECBC |
    LDA.W #$0008                  ;$04ECBF |
    LDY.W #$FE70                  ;$04ECC2 |
    JSL.L CODE_FL_03B307          ;$04ECC5 |
    JSL.L CODE_FL_03A4A4          ;$04ECC9 |
    JSL.L CODE_FL_03EDB6          ;$04ECCD |
    JSL.L CODE_FL_03B420          ;$04ECD1 |
    JSL.L CODE_FL_039DC4          ;$04ECD5 |
    JSR.W (DATA8_04ECEB,X)        ;$04ECD9 |
    JSL.L CODE_FL_03F5C3          ;$04ECDC |
    JSL.L CODE_FL_03EE38          ;$04ECE0 |
    JSL.L CODE_FL_03EEC5          ;$04ECE4 |
    JMP.W CODE_JL_04830C          ;$04ECE8 |

DATA8_04ECEB:
    db $F1,$EC,$F1,$EC,$12,$ED    ;$04ECEB |
    LDX.W #$1406                  ;$04ECF1 |
    JSL.L CODE_FL_03960B          ;$04ECF4 |
    LDA.W $74CD,Y                 ;$04ECF8 |
    AND.W #$FF00                  ;$04ECFB |
    CMP.W #$0200                  ;$04ECFE |
    BNE CODE_04ED11               ;$04ED01 |
    LDA.W $7AC1                   ;$04ED03 |
    BEQ CODE_04ED11               ;$04ED06 |
    LDA.W #$003F                  ;$04ED08 |
    JSL.L PlaySFX                 ;$04ED0B |
    LDY.B $39                     ;$04ED0F |

CODE_04ED11:
    RTS                           ;$04ED11 |
    LDA.W #$0074                  ;$04ED12 |
    STA.W Obj_Pose,Y              ;$04ED15 |
    RTS                           ;$04ED18 |
    LDX.W #$0030                  ;$04ED19 |
    JSL.L CODE_FL_038DBA          ;$04ED1C |
    LDA.W #$007C                  ;$04ED20 |
    STA.W Obj_ZLayer,Y            ;$04ED23 |
    LDA.W #$0001                  ;$04ED26 |
    STA.W $7455,Y                 ;$04ED29 |
    LDA.W $748D,Y                 ;$04ED2C |
    CMP.W #$0002                  ;$04ED2F |
    BNE CODE_04ED37               ;$04ED32 |
    JMP.W CODE_JP_04ED97          ;$04ED34 |

CODE_04ED37:
    LDA.W #$0000                  ;$04ED37 |
    STA.W $7509,Y                 ;$04ED3A |
    LDA.W #$008E                  ;$04ED3D |
    STA.W Obj_Pose,Y              ;$04ED40 |
    LDA.W #$0034                  ;$04ED43 |
    JSL.L CODE_FL_03987F          ;$04ED46 |
    TXA                           ;$04ED4A |
    STA.W $7519,Y                 ;$04ED4B |
    LDA.W #$5C5B                  ;$04ED4E |
    LDX.W #$00C4                  ;$04ED51 |
    JSL.L SetScriptPointer        ;$04ED54 |
    LDA.W #$ED5E                  ;$04ED58 |
    STA.W Obj_TickCallbackAddr,Y  ;$04ED5B |
    JSL.L AS_BeginAltInterpreter  ;$04ED5E |
    BCS CODE_04ED73               ;$04ED62 |
    LDX.W $7519,Y                 ;$04ED64 |
    LDA.W Obj_Category,X          ;$04ED67 |
    BMI CODE_04ED73               ;$04ED6A |
    JSL.L CODE_FL_03BA8D          ;$04ED6C |
    JMP.W CODE_JL_04830C          ;$04ED70 |

CODE_04ED73:
    LDA.W $7509,Y                 ;$04ED73 |
    BEQ CODE_04ED7D               ;$04ED76 |
    CMP.W #$0014                  ;$04ED78 |
    BCC CODE_04ED85               ;$04ED7B |

CODE_04ED7D:
    JSL.L CODE_FL_03973E          ;$04ED7D |
    JML.L CODE_JL_0490FD          ;$04ED81 |

CODE_04ED85:
    LDA.W #$0001                  ;$04ED85 |
    STA.W $752D,Y                 ;$04ED88 |
    STA.W $35FD                   ;$04ED8B |
    LDA.W $7509,Y                 ;$04ED8E |
    STA.W $746D,Y                 ;$04ED91 |
    JMP.W CODE_JP_049009          ;$04ED94 |

CODE_JP_04ED97:
    LDA.W #$0000                  ;$04ED97 |
    STA.W $7509,Y                 ;$04ED9A |
    LDA.W #$008E                  ;$04ED9D |
    STA.W Obj_Pose,Y              ;$04EDA0 |
    LDA.W #$0034                  ;$04EDA3 |
    JSL.L CODE_FL_03987F          ;$04EDA6 |
    TXA                           ;$04EDAA |
    STA.W $7519,Y                 ;$04EDAB |
    LDA.W #$5C5B                  ;$04EDAE |
    LDX.W #$00C4                  ;$04EDB1 |
    JSL.L SetScriptPointer        ;$04EDB4 |
    LDA.W #$EDBE                  ;$04EDB8 |
    STA.W Obj_TickCallbackAddr,Y  ;$04EDBB |
    JSL.L AS_BeginAltInterpreter  ;$04EDBE |
    BCS CODE_04EDDD               ;$04EDC2 |
    LDX.W $7519,Y                 ;$04EDC4 |
    LDA.W Obj_Category,X          ;$04EDC7 |
    BMI CODE_04EDD3               ;$04EDCA |
    JSL.L CODE_FL_03BA5E          ;$04EDCC |
    JMP.W CODE_JL_04830C          ;$04EDD0 |

CODE_04EDD3:
    LDA.W $7509,Y                 ;$04EDD3 |
    BEQ CODE_04EDDD               ;$04EDD6 |
    CMP.W #$0014                  ;$04EDD8 |
    BCC CODE_04EDE4               ;$04EDDB |

CODE_04EDDD:
    JSL.L CODE_FL_03973E          ;$04EDDD |
    JMP.W CODE_JP_04ECA2          ;$04EDE1 |

CODE_04EDE4:
    LDA.W #$0001                  ;$04EDE4 |
    STA.W $752D,Y                 ;$04EDE7 |
    STA.W $35FD                   ;$04EDEA |
    LDA.W $7509,Y                 ;$04EDED |
    STA.W $746D,Y                 ;$04EDF0 |
    JMP.W CODE_JP_049009          ;$04EDF3 |
    LDY.B $39                     ;$04EDF6 |
    SEP #$20                      ;$04EDF8 |
    LDA.B #$04                    ;$04EDFA |
    STA.W Obj_TickCallbackBank,Y  ;$04EDFC |
    REP #$20                      ;$04EDFF |
    JMP.W (DATA8_04EE04,X)        ;$04EE01 |

DATA8_04EE04:
    db $3E,$EE,$52,$EE,$66,$EE,$7A,$EE;$04EE04 |
    db $8E,$EE,$F0,$EE,$0C,$EF,$0F,$EF;$04EE0C |
    db $47,$EF,$70,$EF,$3C,$EE,$3C,$EE;$04EE14 |
    db $3C,$EE,$0B,$88,$84,$87,$C3,$87;$04EE1C |
    db $88,$EF,$9E,$EF,$B5,$EF,$D2,$8C;$04EE24 |
    db $3C,$EE,$3C,$EE,$3C,$EE,$3C,$EE;$04EE2C |
    db $2A,$F0,$3C,$EE,$BC,$EE,$3C,$EE;$04EE34 |

CODE_04EE3C:
    BRA CODE_04EE3C               ;$04EE3C |

CODE_JP_04EE3E:
    JSL.L CODE_FL_0482FD          ;$04EE3E |
    LDX.W #$0000                  ;$04EE42 |
    JSL.L CODE_FL_038DBA          ;$04EE45 |
    LDA.W #$855A                  ;$04EE49 |
    STA.W Obj_TickCallbackAddr,Y  ;$04EE4C |
    JMP.W CODE_JP_04855A          ;$04EE4F |
    JSL.L CODE_FL_0482FD          ;$04EE52 |
    LDX.W #$0002                  ;$04EE56 |
    JSL.L CODE_FL_038DBA          ;$04EE59 |
    LDA.W #$859B                  ;$04EE5D |
    STA.W Obj_TickCallbackAddr,Y  ;$04EE60 |
    JMP.W CODE_JP_04859B          ;$04EE63 |
    JSL.L CODE_FL_0482FD          ;$04EE66 |
    LDX.W #$0004                  ;$04EE6A |
    JSL.L CODE_FL_038DBA          ;$04EE6D |
    LDA.W #$85D8                  ;$04EE71 |
    STA.W Obj_TickCallbackAddr,Y  ;$04EE74 |
    JMP.W CODE_JP_0485D8          ;$04EE77 |
    JSL.L CODE_FL_0482FD          ;$04EE7A |
    LDX.W #$0006                  ;$04EE7E |
    JSL.L CODE_FL_038DBA          ;$04EE81 |
    LDA.W #$863A                  ;$04EE85 |
    STA.W Obj_TickCallbackAddr,Y  ;$04EE88 |
    JMP.W CODE_JP_04863A          ;$04EE8B |
    JSL.L CODE_FL_0482FD          ;$04EE8E |
    LDA.W #$0025                  ;$04EE92 |
    JSL.L PlaySFX                 ;$04EE95 |
    LDY.B $39                     ;$04EE99 |
    LDX.W #$0008                  ;$04EE9B |
    JSL.L CODE_FL_038DBA          ;$04EE9E |
    LDA.W #$0B5A                  ;$04EEA2 |
    LDX.W #$00C4                  ;$04EEA5 |
    JSL.L SetScriptPointer        ;$04EEA8 |
    LDA.W #$EEB2                  ;$04EEAC |
    STA.W Obj_TickCallbackAddr,Y  ;$04EEAF |
    LDX.W #$0060                  ;$04EEB2 |
    JSL.L CODE_FL_039590          ;$04EEB5 |
    JMP.W CODE_JP_048619          ;$04EEB9 |
    LDX.W #$0034                  ;$04EEBC |
    JSL.L CODE_FL_038DBA          ;$04EEBF |
    LDA.W #$1190                  ;$04EEC3 |
    JSL.L CODE_FL_0581A9          ;$04EEC6 |
    LDA.W #$0047                  ;$04EECA |
    JSL.L PlaySFX                 ;$04EECD |
    LDY.B $39                     ;$04EED1 |
    JSL.L CODE_FL_03ACE9          ;$04EED3 |
    LDA.W #$004C                  ;$04EED7 |
    STA.W Obj_Pose,Y              ;$04EEDA |
    LDA.W #$0B96                  ;$04EEDD |
    LDX.W #$00C4                  ;$04EEE0 |
    JSL.L SetScriptPointer        ;$04EEE3 |
    LDA.W #$8673                  ;$04EEE7 |
    STA.W Obj_TickCallbackAddr,Y  ;$04EEEA |
    JMP.W CODE_JP_048673          ;$04EEED |
    JSL.L CODE_FL_028E58          ;$04EEF0 |
    JSL.L CODE_FL_03F398          ;$04EEF4 |
    BCC CODE_04EF09               ;$04EEF8 |
    JSL.L CODE_FL_03ACE9          ;$04EEFA |
    LDA.W $36EA,Y                 ;$04EEFE |
    BEQ CODE_04EF06               ;$04EF01 |
    JMP.W CODE_JP_04EE3E          ;$04EF03 |

CODE_04EF06:
    JMP.W CODE_JP_04EF70          ;$04EF06 |

CODE_04EF09:
    JMP.W CODE_JP_04888E          ;$04EF09 |
    JMP.W CODE_JP_048958          ;$04EF0C |
    JSL.L CODE_FL_0482FD          ;$04EF0F |
    LDX.W #$000E                  ;$04EF13 |
    JSL.L CODE_FL_038DBA          ;$04EF16 |
    LDA.W #$0020                  ;$04EF1A |
    JSL.L CODE_FL_0581A9          ;$04EF1D |
    JSL.L CODE_FL_03C2A9          ;$04EF21 |
    LDA.W #$006E                  ;$04EF25 |
    STA.W Obj_Pose,Y              ;$04EF28 |
    LDA.W #$4C5E                  ;$04EF2B |
    LDX.W #$00C4                  ;$04EF2E |
    JSL.L SetScriptPointer        ;$04EF31 |
    LDA.W #$EF3B                  ;$04EF35 |
    STA.W Obj_TickCallbackAddr,Y  ;$04EF38 |
    LDA.W $7545,Y                 ;$04EF3B |
    BEQ CODE_04EF44               ;$04EF3E |
    JSL.L AS_BeginAltInterpreter  ;$04EF40 |

CODE_04EF44:
    JMP.W CODE_JP_0486ED          ;$04EF44 |
    JSL.L CODE_FL_0482FD          ;$04EF47 |
    LDX.W #$0010                  ;$04EF4B |
    JSL.L CODE_FL_038DBA          ;$04EF4E |
    LDA.W #$0020                  ;$04EF52 |
    JSL.L CODE_FL_0581A9          ;$04EF55 |
    JSL.L CODE_FL_03C2A9          ;$04EF59 |
    LDA.W #$0260                  ;$04EF5D |
    STA.W $37A2,Y                 ;$04EF60 |
    JSL.L CODE_FL_03AC95          ;$04EF63 |
    LDA.W #$8745                  ;$04EF67 |
    STA.W Obj_TickCallbackAddr,Y  ;$04EF6A |
    JMP.W CODE_JP_048745          ;$04EF6D |

CODE_JP_04EF70:
    JSL.L CODE_FL_03E306          ;$04EF70 |
    JSL.L CODE_FL_0482FD          ;$04EF74 |
    LDX.W #$0012                  ;$04EF78 |
    JSL.L CODE_FL_038DBA          ;$04EF7B |
    LDA.W #$8836                  ;$04EF7F |
    STA.W Obj_TickCallbackAddr,Y  ;$04EF82 |
    JMP.W CODE_JP_048836          ;$04EF85 |
    LDX.W #$0020                  ;$04EF88 |
    JSL.L CODE_FL_038DBA          ;$04EF8B |
    LDA.W #$0072                  ;$04EF8F |
    STA.W Obj_Pose,Y              ;$04EF92 |
    LDA.W #$8CB2                  ;$04EF95 |
    STA.W Obj_TickCallbackAddr,Y  ;$04EF98 |
    JMP.W CODE_JP_048CB2          ;$04EF9B |
    LDX.W #$0022                  ;$04EF9E |
    JSL.L CODE_FL_038DBA          ;$04EFA1 |
    JSL.L CODE_FL_03C31C          ;$04EFA5 |
    LDA.W #$002D                  ;$04EFA9 |
    JSL.L PlaySFX                 ;$04EFAC |
    LDY.B $39                     ;$04EFB0 |
    JMP.W CODE_JP_04EF70          ;$04EFB2 |

CODE_JP_04EFB5:
    LDX.W #$0024                  ;$04EFB5 |
    JSL.L CODE_FL_038DBA          ;$04EFB8 |
    LDA.W #$EFC2                  ;$04EFBC |
    STA.W Obj_TickCallbackAddr,Y  ;$04EFBF |
    JSL.L CODE_FL_03F348          ;$04EFC2 |
    LDY.W #$0010                  ;$04EFC6 |
    JSL.L CODE_FL_03AE29          ;$04EFC9 |
    LDX.W #$000A                  ;$04EFCD |
    LDA.W #$0008                  ;$04EFD0 |
    LDY.W #$FE60                  ;$04EFD3 |
    JSL.L CODE_FL_03B307          ;$04EFD6 |
    JSL.L CODE_FL_03A4A4          ;$04EFDA |
    JSL.L CODE_FL_03EDB6          ;$04EFDE |
    JSL.L CODE_FL_03B420          ;$04EFE2 |
    JSL.L CODE_FL_039DC4          ;$04EFE6 |
    JSR.W (DATA8_04EFFC,X)        ;$04EFEA |
    JSL.L CODE_FL_03F5C3          ;$04EFED |
    JSL.L CODE_FL_03EE38          ;$04EFF1 |
    JSL.L CODE_FL_03EEC5          ;$04EFF5 |
    JMP.W CODE_JL_04830C          ;$04EFF9 |

DATA8_04EFFC:
    db $02,$F0,$02,$F0,$23,$F0    ;$04EFFC |
    LDX.W #$1430                  ;$04F002 |
    JSL.L CODE_FL_03960B          ;$04F005 |
    LDA.W $74CD,Y                 ;$04F009 |
    AND.W #$FF00                  ;$04F00C |
    CMP.W #$0200                  ;$04F00F |
    BNE CODE_04F022               ;$04F012 |
    LDA.W $7AC1                   ;$04F014 |
    BEQ CODE_04F022               ;$04F017 |
    LDA.W #$003F                  ;$04F019 |
    JSL.L PlaySFX                 ;$04F01C |
    LDY.B $39                     ;$04F020 |

CODE_04F022:
    RTS                           ;$04F022 |
    LDA.W #$0072                  ;$04F023 |
    STA.W Obj_Pose,Y              ;$04F026 |
    RTS                           ;$04F029 |
    LDX.W #$0030                  ;$04F02A |
    JSL.L CODE_FL_038DBA          ;$04F02D |
    JSL.L CODE_FL_03CAB7          ;$04F031 |

CODE_JP_04F035:
    JMP.W (DATA8_04F038,X)        ;$04F035 |

DATA8_04F038:
    db $54,$F0,$20,$F1,$D5,$F1,$81,$F6;$04F038 |
    db $FC,$F5,$1D,$F6,$80,$F2,$52,$F2;$04F040 |
    db $F9,$F2,$B9,$F3,$71,$F4,$A9,$F4;$04F048 |
    db $3E,$F6,$1E,$F7            ;$04F050 |
    JSL.L CODE_FL_03ACDE          ;$04F054 |
    LDA.W #$085E                  ;$04F058 |
    JSL.L CODE_FL_0581A9          ;$04F05B |
    LDA.W #$4898                  ;$04F05F |
    LDX.W #$00C4                  ;$04F062 |
    JSL.L SetScriptPointer        ;$04F065 |
    LDA.W #$F06F                  ;$04F069 |
    STA.W Obj_TickCallbackAddr,Y  ;$04F06C |
    JSL.L CODE_FL_03F348          ;$04F06F |
    JSL.L AS_BeginAltInterpreter  ;$04F073 |
    BCS CODE_04F0CA               ;$04F077 |
    JSL.L CODE_FL_058413          ;$04F079 |
    BCC CODE_04F08C               ;$04F07D |
    LDA.W #$000A                  ;$04F07F |
    JSL.L CODE_FL_03CC3D          ;$04F082 |

CODE_04F086:
    LDX.W #$0004                  ;$04F086 |
    JMP.W CODE_JP_04F035          ;$04F089 |

CODE_04F08C:
    LDA.W $34C9,Y                 ;$04F08C |
    BNE CODE_04F0AE               ;$04F08F |
    JSL.L CODE_FL_03CCA7          ;$04F091 |
    BCS CODE_04F086               ;$04F095 |
    JSL.L CODE_FL_05843C          ;$04F097 |
    JSL.L CODE_FL_03A4A4          ;$04F09B |
    JSL.L CODE_FL_03B3FC          ;$04F09F |
    BEQ CODE_04F0B5               ;$04F0A3 |
    BCS CODE_04F0B1               ;$04F0A5 |
    JSL.L CODE_FL_03D381          ;$04F0A7 |
    JMP.W CODE_JL_04830C          ;$04F0AB |

CODE_04F0AE:
    JMP.W CODE_JP_0486AE          ;$04F0AE |

CODE_04F0B1:
    JML.L CODE_JL_0490DC          ;$04F0B1 |

CODE_04F0B5:
    JSL.L CODE_FL_03BD4F          ;$04F0B5 |
    LDA.W AbilityTable,Y          ;$04F0B9 |
    ASL A                         ;$04F0BC |
    TAX                           ;$04F0BD |
    LDA.L DATA16_C4E19E,X         ;$04F0BE |
    JSL.L CODE_FL_03AD56          ;$04F0C2 |
    JML.L CODE_JL_049098          ;$04F0C6 |

CODE_04F0CA:
    LDA.W #$0002                  ;$04F0CA |
    STA.W $7509,X                 ;$04F0CD |
    JSL.L CODE_FL_058151          ;$04F0D0 |
    LDA.W #$F0E4                  ;$04F0D4 |
    STA.W Obj_TickCallbackAddr,Y  ;$04F0D7 |
    LDA.W #$48BD                  ;$04F0DA |
    LDX.W #$00C4                  ;$04F0DD |
    JSL.L SetScriptPointer        ;$04F0E0 |
    JSL.L AS_BeginAltInterpreter  ;$04F0E4 |
    BCS CODE_04F0FD               ;$04F0E8 |
    JSL.L CODE_FL_03A4A4          ;$04F0EA |
    JSL.L CODE_FL_03B6AE          ;$04F0EE |
    BEQ CODE_04F0FA               ;$04F0F2 |
    BPL CODE_04F105               ;$04F0F4 |
    TYX                           ;$04F0F6 |
    STZ.W Obj_YSpeed,X            ;$04F0F7 |

CODE_04F0FA:
    JMP.W CODE_JL_04830C          ;$04F0FA |

CODE_04F0FD:
    JSL.L CODE_FL_03BD4F          ;$04F0FD |
    JML.L CODE_JL_0490FD          ;$04F101 |

CODE_04F105:
    TYX                           ;$04F105 |
    DEC.W $7509,X                 ;$04F106 |
    BEQ CODE_04F118               ;$04F109 |
    LDA.W #$48BD                  ;$04F10B |
    LDX.W #$00C4                  ;$04F10E |
    JSL.L SetScriptPointer        ;$04F111 |
    JMP.W CODE_JL_04830C          ;$04F115 |

CODE_04F118:
    JSL.L CODE_FL_03BD4F          ;$04F118 |
    JML.L CODE_JL_049098          ;$04F11C |
    JSL.L CODE_FL_03ACDE          ;$04F120 |
    LDA.W #$085E                  ;$04F124 |
    JSL.L CODE_FL_0581A9          ;$04F127 |
    LDA.W #$48D8                  ;$04F12B |
    LDX.W #$00C4                  ;$04F12E |
    JSL.L SetScriptPointer        ;$04F131 |
    LDA.W #$F13B                  ;$04F135 |
    STA.W Obj_TickCallbackAddr,Y  ;$04F138 |
    JSL.L CODE_FL_03F348          ;$04F13B |
    JSL.L AS_BeginAltInterpreter  ;$04F13F |
    BCS CODE_04F17F               ;$04F143 |
    JSL.L CODE_FL_058413          ;$04F145 |
    BCC CODE_04F158               ;$04F149 |
    LDA.W #$000A                  ;$04F14B |
    JSL.L CODE_FL_03CC3D          ;$04F14E |

CODE_04F152:
    LDX.W #$0004                  ;$04F152 |
    JMP.W CODE_JP_04F035          ;$04F155 |

CODE_04F158:
    LDA.W $34C9,Y                 ;$04F158 |
    BNE CODE_04F178               ;$04F15B |
    JSL.L CODE_FL_03CCA7          ;$04F15D |
    BCS CODE_04F152               ;$04F161 |
    JSL.L CODE_FL_05843C          ;$04F163 |
    JSL.L CODE_FL_03A4A4          ;$04F167 |
    JSL.L CODE_FL_03B420          ;$04F16B |
    BCS CODE_04F17B               ;$04F16F |
    JSL.L CODE_FL_03D381          ;$04F171 |
    JMP.W CODE_JL_04830C          ;$04F175 |

CODE_04F178:
    JMP.W CODE_JP_0486AE          ;$04F178 |

CODE_04F17B:
    JML.L CODE_JL_0490DC          ;$04F17B |

CODE_04F17F:
    LDA.W #$0002                  ;$04F17F |
    STA.W $7509,X                 ;$04F182 |
    JSL.L CODE_FL_058151          ;$04F185 |
    LDA.W #$0180                  ;$04F189 |
    STA.W $37A2,Y                 ;$04F18C |
    JSL.L CODE_FL_03AC95          ;$04F18F |
    LDA.W #$F1A3                  ;$04F193 |
    STA.W Obj_TickCallbackAddr,Y  ;$04F196 |
    LDA.W #$48FD                  ;$04F199 |
    LDX.W #$00C4                  ;$04F19C |
    JSL.L SetScriptPointer        ;$04F19F |
    JSL.L AS_BeginAltInterpreter  ;$04F1A3 |
    BCS CODE_04F1C9               ;$04F1A7 |
    LDX.W #$0008                  ;$04F1A9 |
    LDY.W #$0004                  ;$04F1AC |
    JSL.L CODE_FL_03ADE4          ;$04F1AF |
    JSL.L CODE_FL_03B420          ;$04F1B3 |
    BEQ CODE_04F1BD               ;$04F1B7 |
    BPL CODE_04F1D1               ;$04F1B9 |
    BCS CODE_04F1CD               ;$04F1BB |

CODE_04F1BD:
    LDA.W Obj_VAR4,Y              ;$04F1BD |
    BEQ CODE_04F1C6               ;$04F1C0 |
    JML.L CODE_JL_049198          ;$04F1C2 |

CODE_04F1C6:
    JMP.W CODE_JL_04830C          ;$04F1C6 |

CODE_04F1C9:
    JML.L CODE_JL_0490FD          ;$04F1C9 |

CODE_04F1CD:
    JML.L CODE_JL_0490DC          ;$04F1CD |

CODE_04F1D1:
    JML.L CODE_JL_0490E8          ;$04F1D1 |
    LDA.W #$0001                  ;$04F1D5 |
    STA.W $7441,Y                 ;$04F1D8 |
    STA.W $7449,Y                 ;$04F1DB |
    STA.W $740B,Y                 ;$04F1DE |
    LDA.W #$0000                  ;$04F1E1 |
    STA.W $35E3,Y                 ;$04F1E4 |
    LDA.W #$0000                  ;$04F1E7 |
    LDX.W #$88D0                  ;$04F1EA |
    JSL.L CODE_FL_03D6A0          ;$04F1ED |
    JSL.L CODE_FL_03ACE9          ;$04F1F1 |
    JSL.L CODE_FL_03AD1A          ;$04F1F5 |
    JSL.L CODE_FL_058151          ;$04F1F9 |
    LDA.W #$000C                  ;$04F1FD |
    JSL.L PlaySFX                 ;$04F200 |
    LDY.B $39                     ;$04F204 |
    LDA.W #$4919                  ;$04F206 |
    LDX.W #$00C4                  ;$04F209 |
    JSL.L SetScriptPointer        ;$04F20C |
    LDA.W #$F216                  ;$04F210 |
    STA.W Obj_TickCallbackAddr,Y  ;$04F213 |
    JSL.L CODE_FL_03F348          ;$04F216 |
    JSL.L AS_BeginAltInterpreter  ;$04F21A |
    BCS CODE_04F236               ;$04F21E |
    JSL.L CODE_FL_03BA8D          ;$04F220 |
    JSL.L CODE_FL_03D322          ;$04F224 |
    BCS CODE_04F22D               ;$04F228 |
    JMP.W CODE_JL_04830C          ;$04F22A |

CODE_04F22D:
    LDA.W #$F63E                  ;$04F22D |
    STA.W Obj_TickCallbackAddr,Y  ;$04F230 |
    JMP.W CODE_JL_04836E          ;$04F233 |

CODE_04F236:
    LDA.W #$F242                  ;$04F236 |
    STA.W Obj_TickCallbackAddr,Y  ;$04F239 |
    LDA.W #$0168                  ;$04F23C |
    STA.W $7509,Y                 ;$04F23F |
    JSL.L CODE_FL_03CAE0          ;$04F242 |
    BCS CODE_04F24F               ;$04F246 |
    JSL.L CODE_FL_03BA8D          ;$04F248 |
    JMP.W CODE_JL_04830C          ;$04F24C |

CODE_04F24F:
    JMP.W CODE_JP_04F035          ;$04F24F |
    LDA.W #$4959                  ;$04F252 |
    LDX.W #$00C4                  ;$04F255 |
    JSL.L SetScriptPointer        ;$04F258 |
    LDA.W #$F262                  ;$04F25C |
    STA.W Obj_TickCallbackAddr,Y  ;$04F25F |
    JSL.L CODE_FL_03F348          ;$04F262 |
    JSL.L AS_BeginAltInterpreter  ;$04F266 |
    BCS CODE_04F27C               ;$04F26A |
    JSL.L CODE_FL_03BA8D          ;$04F26C |
    LDA.W Obj_VAR4,Y              ;$04F270 |
    BEQ CODE_04F279               ;$04F273 |
    JML.L CODE_JL_049198          ;$04F275 |

CODE_04F279:
    JMP.W CODE_JL_04830C          ;$04F279 |

CODE_04F27C:
    JML.L CODE_JL_0490FD          ;$04F27C |
    LDA.W #$49A0                  ;$04F280 |
    LDX.W #$00C4                  ;$04F283 |
    JSL.L SetScriptPointer        ;$04F286 |
    LDA.W #$F290                  ;$04F28A |
    STA.W Obj_TickCallbackAddr,Y  ;$04F28D |
    JSL.L CODE_FL_03F348          ;$04F290 |
    JSL.L AS_BeginAltInterpreter  ;$04F294 |
    JSL.L CODE_FL_03A4A4          ;$04F298 |
    JSL.L CODE_FL_03B420          ;$04F29C |
    BEQ CODE_04F2AE               ;$04F2A0 |
    BPL CODE_04F2B1               ;$04F2A2 |
    TYX                           ;$04F2A4 |
    STZ.W $7667,X                 ;$04F2A5 |
    LDA.W #$0140                  ;$04F2A8 |
    STA.W $765F,Y                 ;$04F2AB |

CODE_04F2AE:
    JMP.W CODE_JL_04830C          ;$04F2AE |

CODE_04F2B1:
    LDA.W #$00BE                  ;$04F2B1 |
    JSL.L PlaySFX                 ;$04F2B4 |
    LDY.B $39                     ;$04F2B8 |
    LDA.W #$0000                  ;$04F2BA |
    LDX.W #$001F                  ;$04F2BD |
    JSL.L CODE_FL_009AEB          ;$04F2C0 |
    JSL.L CODE_FL_03C091          ;$04F2C4 |
    JSL.L CODE_FL_03AD1A          ;$04F2C8 |
    LDA.W #$49B1                  ;$04F2CC |
    LDX.W #$00C4                  ;$04F2CF |
    JSL.L SetScriptPointer        ;$04F2D2 |
    LDA.W #$F2DF                  ;$04F2D6 |
    STA.W Obj_TickCallbackAddr,Y  ;$04F2D9 |
    JMP.W CODE_JL_04836E          ;$04F2DC |
    JSL.L AS_BeginAltInterpreter  ;$04F2DF |
    BCS CODE_04F2F5               ;$04F2E3 |
    JSL.L CODE_FL_03BA8D          ;$04F2E5 |
    LDA.W Obj_VAR4,Y              ;$04F2E9 |
    BEQ CODE_04F2F2               ;$04F2EC |
    JML.L CODE_JL_049198          ;$04F2EE |

CODE_04F2F2:
    JMP.W CODE_JL_04830C          ;$04F2F2 |

CODE_04F2F5:
    JML.L CODE_JL_0490FD          ;$04F2F5 |
    LDA.W #$FC00                  ;$04F2F9 |
    STA.W Obj_YSpeed,Y            ;$04F2FC |
    LDA.W #$0300                  ;$04F2FF |
    STA.W $37A2,Y                 ;$04F302 |
    JSL.L CODE_FL_03AC95          ;$04F305 |
    LDA.W #$49DA                  ;$04F309 |
    LDX.W #$00C4                  ;$04F30C |
    JSL.L SetScriptPointer        ;$04F30F |
    LDA.W #$F319                  ;$04F313 |
    STA.W Obj_TickCallbackAddr,Y  ;$04F316 |
    JSL.L CODE_FL_03F348          ;$04F319 |
    JSL.L AS_BeginAltInterpreter  ;$04F31D |
    LDX.W #$0000                  ;$04F321 |
    LDY.W #$0020                  ;$04F324 |
    JSL.L CODE_FL_03ADD1          ;$04F327 |
    JSL.L CODE_FL_03B81F          ;$04F32B |
    BCS CODE_04F334               ;$04F32F |
    JMP.W CODE_JL_04830C          ;$04F331 |

CODE_04F334:
    LDA.W #$0000                  ;$04F334 |
    LDX.W #$001F                  ;$04F337 |
    JSL.L CODE_FL_009AEB          ;$04F33A |
    JSL.L CODE_FL_03C091          ;$04F33E |
    JSL.L CODE_FL_03ACE9          ;$04F342 |
    LDA.W #$4A04                  ;$04F346 |
    LDX.W #$00C4                  ;$04F349 |
    JSL.L SetScriptPointer        ;$04F34C |
    LDA.W #$F359                  ;$04F350 |
    STA.W Obj_TickCallbackAddr,Y  ;$04F353 |
    JMP.W CODE_JL_04836E          ;$04F356 |
    JSL.L CODE_FL_03F348          ;$04F359 |
    JSL.L AS_BeginAltInterpreter  ;$04F35D |
    BCS CODE_04F36E               ;$04F361 |
    JSL.L CODE_FL_03A4A4          ;$04F363 |
    JSL.L CODE_FL_03B3FC          ;$04F367 |
    JMP.W CODE_JL_04830C          ;$04F36B |

CODE_04F36E:
    LDA.W #$FC00                  ;$04F36E |
    STA.W Obj_YSpeed,Y            ;$04F371 |
    LDA.W #$00C0                  ;$04F374 |
    STA.W $37A2,Y                 ;$04F377 |
    JSL.L CODE_FL_03ACA8          ;$04F37A |
    LDA.W #$4A20                  ;$04F37E |
    LDX.W #$00C4                  ;$04F381 |
    JSL.L SetScriptPointer        ;$04F384 |
    LDA.W #$F38E                  ;$04F388 |
    STA.W Obj_TickCallbackAddr,Y  ;$04F38B |
    JSL.L CODE_FL_03F348          ;$04F38E |
    JSL.L AS_BeginAltInterpreter  ;$04F392 |
    BCS CODE_04F3AD               ;$04F396 |
    LDX.W #$0000                  ;$04F398 |
    LDY.W #$0004                  ;$04F39B |
    JSL.L CODE_FL_03ADD1          ;$04F39E |
    JSL.L CODE_FL_03B420          ;$04F3A2 |
    BNE CODE_04F3B1               ;$04F3A6 |
    BCS CODE_04F3B5               ;$04F3A8 |
    JMP.W CODE_JL_04830C          ;$04F3AA |

CODE_04F3AD:
    JML.L CODE_JL_0490FD          ;$04F3AD |

CODE_04F3B1:
    JML.L CODE_JP_0490E1          ;$04F3B1 |

CODE_04F3B5:
    JML.L CODE_JL_0490D7          ;$04F3B5 |
    LDA.W #$FC00                  ;$04F3B9 |
    STA.W Obj_YSpeed,Y            ;$04F3BC |
    LDA.W #$0200                  ;$04F3BF |
    STA.W $37A2,Y                 ;$04F3C2 |
    JSL.L CODE_FL_03ACA8          ;$04F3C5 |
    LDA.W #$4A39                  ;$04F3C9 |
    LDX.W #$00C4                  ;$04F3CC |
    JSL.L SetScriptPointer        ;$04F3CF |
    LDA.W #$F3D9                  ;$04F3D3 |
    STA.W Obj_TickCallbackAddr,Y  ;$04F3D6 |
    JSL.L CODE_FL_03F348          ;$04F3D9 |
    JSL.L AS_BeginAltInterpreter  ;$04F3DD |
    LDX.W #$0000                  ;$04F3E1 |
    LDY.W #$0020                  ;$04F3E4 |
    JSL.L CODE_FL_03ADD1          ;$04F3E7 |
    JSL.L CODE_FL_03B6E7          ;$04F3EB |
    BEQ CODE_04F3F3               ;$04F3EF |
    BPL CODE_04F3F6               ;$04F3F1 |

CODE_04F3F3:
    JMP.W CODE_JL_04830C          ;$04F3F3 |

CODE_04F3F6:
    LDA.W #$0000                  ;$04F3F6 |
    LDX.W #$001F                  ;$04F3F9 |
    JSL.L CODE_FL_009AEB          ;$04F3FC |
    JSL.L CODE_FL_03C091          ;$04F400 |
    JSL.L CODE_FL_03ACE9          ;$04F404 |
    LDA.W #$4A79                  ;$04F408 |
    LDX.W #$00C4                  ;$04F40B |
    JSL.L SetScriptPointer        ;$04F40E |
    LDA.W #$F41B                  ;$04F412 |
    STA.W Obj_TickCallbackAddr,Y  ;$04F415 |
    JMP.W CODE_JL_04836E          ;$04F418 |
    JSL.L CODE_FL_03F348          ;$04F41B |
    JSL.L AS_BeginAltInterpreter  ;$04F41F |
    BCS CODE_04F430               ;$04F423 |
    JSL.L CODE_FL_03A4A4          ;$04F425 |
    JSL.L CODE_FL_03B3FC          ;$04F429 |
    JMP.W CODE_JL_04830C          ;$04F42D |

CODE_04F430:
    LDA.W #$FC00                  ;$04F430 |
    STA.W Obj_YSpeed,Y            ;$04F433 |
    LDA.W #$4A93                  ;$04F436 |
    LDX.W #$00C4                  ;$04F439 |
    JSL.L SetScriptPointer        ;$04F43C |
    LDA.W #$F446                  ;$04F440 |
    STA.W Obj_TickCallbackAddr,Y  ;$04F443 |
    JSL.L CODE_FL_03F348          ;$04F446 |
    JSL.L AS_BeginAltInterpreter  ;$04F44A |
    BCS CODE_04F465               ;$04F44E |
    LDX.W #$0000                  ;$04F450 |
    LDY.W #$0004                  ;$04F453 |
    JSL.L CODE_FL_03ADD1          ;$04F456 |
    JSL.L CODE_FL_03B420          ;$04F45A |
    BNE CODE_04F469               ;$04F45E |
    BCS CODE_04F46D               ;$04F460 |
    JMP.W CODE_JL_04830C          ;$04F462 |

CODE_04F465:
    JML.L CODE_JL_0490FD          ;$04F465 |

CODE_04F469:
    JML.L CODE_JP_0490E1          ;$04F469 |

CODE_04F46D:
    JML.L CODE_JL_0490D7          ;$04F46D |
    LDA.W #$0001                  ;$04F471 |
    STA.W $7441,Y                 ;$04F474 |
    LDA.W #$4AA8                  ;$04F477 |
    LDX.W #$00C4                  ;$04F47A |
    JSL.L SetScriptPointer        ;$04F47D |
    LDA.W #$F487                  ;$04F481 |
    STA.W Obj_TickCallbackAddr,Y  ;$04F484 |
    JSL.L CODE_FL_03F348          ;$04F487 |
    JSL.L AS_BeginAltInterpreter  ;$04F48B |
    BCS CODE_04F4A5               ;$04F48F |
    JSL.L CODE_FL_03A4A4          ;$04F491 |
    JSL.L CODE_FL_03B3E4          ;$04F495 |
    LDA.W Obj_VAR4,Y              ;$04F499 |
    BEQ CODE_04F4A2               ;$04F49C |
    JML.L CODE_JL_049198          ;$04F49E |

CODE_04F4A2:
    JMP.W CODE_JL_04830C          ;$04F4A2 |

CODE_04F4A5:
    JML.L CODE_JL_0490FD          ;$04F4A5 |
    LDA.W #$FA00                  ;$04F4A9 |
    STA.W Obj_YSpeed,Y            ;$04F4AC |
    LDA.W #$0000                  ;$04F4AF |
    LDX.W #$0025                  ;$04F4B2 |
    JSL.L CODE_FL_009AEB          ;$04F4B5 |
    LDA.W #$0006                  ;$04F4B9 |
    JSL.L PlaySFX                 ;$04F4BC |
    LDY.B $39                     ;$04F4C0 |
    LDA.W #$4AF1                  ;$04F4C2 |
    LDX.W #$00C4                  ;$04F4C5 |
    JSL.L SetScriptPointer        ;$04F4C8 |
    LDA.W #$F4D2                  ;$04F4CC |
    STA.W Obj_TickCallbackAddr,Y  ;$04F4CF |
    JSL.L CODE_FL_03F348          ;$04F4D2 |
    JSL.L AS_BeginAltInterpreter  ;$04F4D6 |
    JSL.L CODE_FL_03D2E8          ;$04F4DA |
    LDA.W Obj_YSpeed,Y            ;$04F4DE |
    BPL CODE_04F4EC               ;$04F4E1 |
    LDY.W #$0022                  ;$04F4E3 |
    JSL.L CODE_FL_03B04F          ;$04F4E6 |
    BRA CODE_04F4F3               ;$04F4EA |

CODE_04F4EC:
    LDY.W #$0024                  ;$04F4EC |
    JSL.L CODE_FL_03B04F          ;$04F4EF |

CODE_04F4F3:
    JSL.L CODE_FL_03A4A4          ;$04F4F3 |
    JSL.L CODE_FL_03B81F          ;$04F4F7 |
    BCS CODE_04F536               ;$04F4FB |
    LDA.W $36EE,Y                 ;$04F4FD |
    BNE CODE_04F505               ;$04F500 |
    JMP.W CODE_JL_04830C          ;$04F502 |

CODE_04F505:
    LDA.W #$0000                  ;$04F505 |
    LDX.W #$001F                  ;$04F508 |
    JSL.L CODE_FL_009AEB          ;$04F50B |
    JSL.L CODE_FL_03ACDE          ;$04F50F |
    JSL.L CODE_FL_03AD1A          ;$04F513 |
    LDA.W #$00A6                  ;$04F517 |
    STA.W Obj_Pose,Y              ;$04F51A |
    LDA.W #$0023                  ;$04F51D |
    STA.W $747D,Y                 ;$04F520 |
    LDA.W #$4B50                  ;$04F523 |
    LDX.W #$00C4                  ;$04F526 |
    JSL.L SetScriptPointer        ;$04F529 |
    LDA.W #$F5D4                  ;$04F52D |
    STA.W Obj_TickCallbackAddr,Y  ;$04F530 |
    JMP.W CODE_JL_04836E          ;$04F533 |

CODE_04F536:
    LDA.W #$0000                  ;$04F536 |
    LDX.W #$001F                  ;$04F539 |
    JSL.L CODE_FL_009AEB          ;$04F53C |
    JSL.L CODE_FL_03C091          ;$04F540 |
    JSL.L CODE_FL_03ACDE          ;$04F544 |
    JSL.L CODE_FL_03AD1A          ;$04F548 |
    LDA.W #$00BE                  ;$04F54C |
    JSL.L PlaySFX                 ;$04F54F |
    LDY.B $39                     ;$04F553 |
    LDA.W #$00AE                  ;$04F555 |
    STA.W Obj_Pose,Y              ;$04F558 |
    LDA.W #$0022                  ;$04F55B |
    STA.W $747D,Y                 ;$04F55E |
    LDA.W #$4B50                  ;$04F561 |
    LDX.W #$00C4                  ;$04F564 |
    JSL.L SetScriptPointer        ;$04F567 |
    LDA.W #$F574                  ;$04F56B |
    STA.W Obj_TickCallbackAddr,Y  ;$04F56E |
    JMP.W CODE_JL_04836E          ;$04F571 |
    JSL.L CODE_FL_03F348          ;$04F574 |
    JSL.L AS_BeginAltInterpreter  ;$04F578 |
    BCS CODE_04F589               ;$04F57C |
    JSL.L CODE_FL_03A4A4          ;$04F57E |
    JSL.L CODE_FL_03B3FC          ;$04F582 |
    JMP.W CODE_JL_04830C          ;$04F586 |

CODE_04F589:
    LDA.W #$FC00                  ;$04F589 |
    STA.W Obj_YSpeed,Y            ;$04F58C |
    LDA.W #$00C0                  ;$04F58F |
    STA.W $37A2,Y                 ;$04F592 |
    JSL.L CODE_FL_03ACA8          ;$04F595 |
    LDA.W #$4B66                  ;$04F599 |
    LDX.W #$00C4                  ;$04F59C |
    JSL.L SetScriptPointer        ;$04F59F |
    LDA.W #$F5A9                  ;$04F5A3 |
    STA.W Obj_TickCallbackAddr,Y  ;$04F5A6 |

CODE_JP_04F5A9:
    JSL.L CODE_FL_03F348          ;$04F5A9 |
    JSL.L AS_BeginAltInterpreter  ;$04F5AD |
    BCS CODE_04F5C8               ;$04F5B1 |
    LDX.W #$0000                  ;$04F5B3 |
    LDY.W #$0004                  ;$04F5B6 |
    JSL.L CODE_FL_03ADD1          ;$04F5B9 |
    JSL.L CODE_FL_03B420          ;$04F5BD |
    BNE CODE_04F5CC               ;$04F5C1 |
    BCS CODE_04F5D0               ;$04F5C3 |
    JMP.W CODE_JL_04830C          ;$04F5C5 |

CODE_04F5C8:
    JML.L CODE_JL_0490FD          ;$04F5C8 |

CODE_04F5CC:
    JML.L CODE_JP_0490E1          ;$04F5CC |

CODE_04F5D0:
    JML.L CODE_JL_0490D7          ;$04F5D0 |
    JSL.L CODE_FL_03F348          ;$04F5D4 |
    JSL.L AS_BeginAltInterpreter  ;$04F5D8 |
    BCS CODE_04F5E9               ;$04F5DC |
    JSL.L CODE_FL_03A4A4          ;$04F5DE |
    JSL.L CODE_FL_03B3FC          ;$04F5E2 |
    JMP.W CODE_JL_04830C          ;$04F5E6 |

CODE_04F5E9:
    LDA.W #$4B66                  ;$04F5E9 |
    LDX.W #$00C4                  ;$04F5EC |
    JSL.L SetScriptPointer        ;$04F5EF |
    LDA.W #$F5A9                  ;$04F5F3 |
    STA.W Obj_TickCallbackAddr,Y  ;$04F5F6 |
    JMP.W CODE_JP_04F5A9          ;$04F5F9 |
    LDA.W #$4B7F                  ;$04F5FC |
    LDX.W #$00C4                  ;$04F5FF |
    JSL.L SetScriptPointer        ;$04F602 |
    LDA.W #$F60C                  ;$04F606 |
    STA.W Obj_TickCallbackAddr,Y  ;$04F609 |
    JSL.L AS_BeginAltInterpreter  ;$04F60C |
    BCS CODE_04F619               ;$04F610 |
    JSL.L CODE_FL_03BA8D          ;$04F612 |
    JMP.W CODE_JL_04830C          ;$04F616 |

CODE_04F619:
    JML.L CODE_JL_0490FD          ;$04F619 |
    LDA.W #$4BC9                  ;$04F61D |
    LDX.W #$00C4                  ;$04F620 |
    JSL.L SetScriptPointer        ;$04F623 |
    LDA.W #$F62D                  ;$04F627 |
    STA.W Obj_TickCallbackAddr,Y  ;$04F62A |
    JSL.L AS_BeginAltInterpreter  ;$04F62D |
    BCS CODE_04F63A               ;$04F631 |
    JSL.L CODE_FL_03BA8D          ;$04F633 |
    JMP.W CODE_JL_04830C          ;$04F637 |

CODE_04F63A:
    JML.L CODE_JL_0490FD          ;$04F63A |
    JSL.L CODE_FL_03ACDE          ;$04F63E |
    JSL.L CODE_FL_03AD1A          ;$04F642 |
    JSL.L CODE_FL_03AD32          ;$04F646 |
    LDA.W #$0001                  ;$04F64A |
    STA.W $7441,Y                 ;$04F64D |
    LDA.W #$4C05                  ;$04F650 |
    LDX.W #$00C4                  ;$04F653 |
    JSL.L SetScriptPointer        ;$04F656 |
    LDA.W #$F660                  ;$04F65A |
    STA.W Obj_TickCallbackAddr,Y  ;$04F65D |
    JSL.L AS_BeginAltInterpreter  ;$04F660 |
    BCS CODE_04F67D               ;$04F664 |
    JSL.L CODE_FL_03A4A4          ;$04F666 |
    JSL.L CODE_FL_03B420          ;$04F66A |
    JSL.L CODE_FL_03A7C6          ;$04F66E |
    BCS CODE_04F677               ;$04F672 |
    JMP.W CODE_JL_04830C          ;$04F674 |

CODE_04F677:
    LDA.W #$0000                  ;$04F677 |
    STA.W $747D,Y                 ;$04F67A |

CODE_04F67D:
    JML.L CODE_JL_0490FD          ;$04F67D |
    LDA.W $7519,Y                 ;$04F681 |
    EOR.W #$0002                  ;$04F684 |
    STA.W $7519,Y                 ;$04F687 |
    CLC                           ;$04F68A |
    ADC.W #$0096                  ;$04F68B |
    STA.W Obj_Pose,Y              ;$04F68E |
    LDA.W #$0018                  ;$04F691 |
    STA.W Obj_VAR2,Y              ;$04F694 |
    LDA.W #$003D                  ;$04F697 |
    JSL.L PlaySFX                 ;$04F69A |
    LDY.B $39                     ;$04F69E |
    LDA.W #$0854                  ;$04F6A0 |
    JSL.L CODE_FL_0581A9          ;$04F6A3 |
    LDA.W #$F6AD                  ;$04F6A7 |
    STA.W Obj_TickCallbackAddr,Y  ;$04F6AA |
    LDA.W #$0500                  ;$04F6AD |
    STA.W Obj_YSpeed,Y            ;$04F6B0 |
    LDA.W $34C9,Y                 ;$04F6B3 |
    BNE CODE_04F6DF               ;$04F6B6 |
    LDX.W #$0006                  ;$04F6B8 |
    LDY.W #$0000                  ;$04F6BB |
    JSL.L CODE_FL_03ADD1          ;$04F6BE |
    JSL.L CODE_FL_03B420          ;$04F6C2 |
    BEQ CODE_04F6D0               ;$04F6C6 |
    BPL CODE_04F6D7               ;$04F6C8 |
    TYX                           ;$04F6CA |
    DEC.W Obj_VAR2,X              ;$04F6CB |
    BEQ CODE_04F6DB               ;$04F6CE |

CODE_04F6D0:
    JSL.L CODE_FL_03EDE0          ;$04F6D0 |
    JMP.W CODE_JL_04830C          ;$04F6D4 |

CODE_04F6D7:
    JML.L CODE_JL_0490E8          ;$04F6D7 |

CODE_04F6DB:
    JML.L CODE_JL_049098          ;$04F6DB |

CODE_04F6DF:
    LDA.W $7519,Y                 ;$04F6DF |
    EOR.W #$0002                  ;$04F6E2 |
    CLC                           ;$04F6E5 |
    ADC.W #$0096                  ;$04F6E6 |
    STA.W Obj_Pose,Y              ;$04F6E9 |
    LDA.W #$4C3B                  ;$04F6EC |
    LDX.W #$00C4                  ;$04F6EF |
    JSL.L SetScriptPointer        ;$04F6F2 |
    LDA.W #$F6FC                  ;$04F6F6 |
    STA.W Obj_TickCallbackAddr,Y  ;$04F6F9 |
    JSL.L AS_BeginAltInterpreter  ;$04F6FC |
    BCS CODE_04F71A               ;$04F700 |
    JSL.L CODE_FL_03BA0E          ;$04F702 |
    BEQ CODE_04F70A               ;$04F706 |
    BPL CODE_04F716               ;$04F708 |

CODE_04F70A:
    LDA.W Obj_VAR4,Y              ;$04F70A |
    BEQ CODE_04F713               ;$04F70D |
    JML.L CODE_JL_049198          ;$04F70F |

CODE_04F713:
    JMP.W CODE_JL_04830C          ;$04F713 |

CODE_04F716:
    JML.L CODE_JL_0490E8          ;$04F716 |

CODE_04F71A:
    JML.L CODE_JL_049098          ;$04F71A |
    LDA.W #$4C69                  ;$04F71E |
    LDX.W #$00C4                  ;$04F721 |
    JSL.L SetScriptPointer        ;$04F724 |
    LDA.W #$F72E                  ;$04F728 |
    STA.W Obj_TickCallbackAddr,Y  ;$04F72B |
    JSL.L AS_BeginAltInterpreter  ;$04F72E |
    BCS CODE_04F73B               ;$04F732 |
    JSL.L CODE_FL_03BA5E          ;$04F734 |
    JMP.W CODE_JL_04830C          ;$04F738 |

CODE_04F73B:
    JMP.W CODE_JP_04EFB5          ;$04F73B |
    LDY.B $39                     ;$04F73E |
    SEP #$20                      ;$04F740 |
    LDA.B #$04                    ;$04F742 |
    STA.W Obj_TickCallbackBank,Y  ;$04F744 |
    REP #$20                      ;$04F747 |
    JMP.W (DATA8_04F74C,X)        ;$04F749 |

DATA8_04F74C:
    db $86,$F7,$9A,$F7,$AE,$F7,$C2,$F7;$04F74C |
    db $D6,$F7,$38,$F8,$54,$F8,$57,$F8;$04F754 |
    db $76,$F8,$9F,$F8,$84,$F7,$84,$F7;$04F75C |
    db $84,$F7,$0B,$88,$84,$87,$C3,$87;$04F764 |
    db $B7,$F8,$CD,$F8,$E4,$F8,$D2,$8C;$04F76C |
    db $84,$F7,$84,$F7,$84,$F7,$84,$F7;$04F774 |
    db $59,$F9,$84,$F7,$04,$F8,$84,$F7;$04F77C |

CODE_04F784:
    BRA CODE_04F784               ;$04F784 |

CODE_JP_04F786:
    JSL.L CODE_FL_0482FD          ;$04F786 |
    LDX.W #$0000                  ;$04F78A |
    JSL.L CODE_FL_038DBA          ;$04F78D |
    LDA.W #$855A                  ;$04F791 |
    STA.W Obj_TickCallbackAddr,Y  ;$04F794 |
    JMP.W CODE_JP_04855A          ;$04F797 |
    JSL.L CODE_FL_0482FD          ;$04F79A |
    LDX.W #$0002                  ;$04F79E |
    JSL.L CODE_FL_038DBA          ;$04F7A1 |
    LDA.W #$859B                  ;$04F7A5 |
    STA.W Obj_TickCallbackAddr,Y  ;$04F7A8 |
    JMP.W CODE_JP_04859B          ;$04F7AB |
    JSL.L CODE_FL_0482FD          ;$04F7AE |
    LDX.W #$0004                  ;$04F7B2 |
    JSL.L CODE_FL_038DBA          ;$04F7B5 |
    LDA.W #$85D8                  ;$04F7B9 |
    STA.W Obj_TickCallbackAddr,Y  ;$04F7BC |
    JMP.W CODE_JP_0485D8          ;$04F7BF |
    JSL.L CODE_FL_0482FD          ;$04F7C2 |
    LDX.W #$0006                  ;$04F7C6 |
    JSL.L CODE_FL_038DBA          ;$04F7C9 |
    LDA.W #$863A                  ;$04F7CD |
    STA.W Obj_TickCallbackAddr,Y  ;$04F7D0 |
    JMP.W CODE_JP_04863A          ;$04F7D3 |
    JSL.L CODE_FL_0482FD          ;$04F7D6 |
    LDA.W #$0025                  ;$04F7DA |
    JSL.L PlaySFX                 ;$04F7DD |
    LDY.B $39                     ;$04F7E1 |
    LDX.W #$0008                  ;$04F7E3 |
    JSL.L CODE_FL_038DBA          ;$04F7E6 |
    LDA.W #$0B5A                  ;$04F7EA |
    LDX.W #$00C4                  ;$04F7ED |
    JSL.L SetScriptPointer        ;$04F7F0 |
    LDA.W #$F7FA                  ;$04F7F4 |
    STA.W Obj_TickCallbackAddr,Y  ;$04F7F7 |
    LDX.W #$005C                  ;$04F7FA |
    JSL.L CODE_FL_039590          ;$04F7FD |
    JMP.W CODE_JP_048619          ;$04F801 |
    LDX.W #$0034                  ;$04F804 |
    JSL.L CODE_FL_038DBA          ;$04F807 |
    LDA.W #$119C                  ;$04F80B |
    JSL.L CODE_FL_0581A9          ;$04F80E |
    LDA.W #$0047                  ;$04F812 |
    JSL.L PlaySFX                 ;$04F815 |
    LDY.B $39                     ;$04F819 |
    JSL.L CODE_FL_03ACE9          ;$04F81B |
    LDA.W #$004C                  ;$04F81F |
    STA.W Obj_Pose,Y              ;$04F822 |
    LDA.W #$0B96                  ;$04F825 |
    LDX.W #$00C4                  ;$04F828 |
    JSL.L SetScriptPointer        ;$04F82B |
    LDA.W #$8673                  ;$04F82F |
    STA.W Obj_TickCallbackAddr,Y  ;$04F832 |
    JMP.W CODE_JP_048673          ;$04F835 |
    JSL.L CODE_FL_028E58          ;$04F838 |
    JSL.L CODE_FL_03F398          ;$04F83C |
    BCC CODE_04F851               ;$04F840 |
    JSL.L CODE_FL_03ACE9          ;$04F842 |
    LDA.W $36EA,Y                 ;$04F846 |
    BEQ CODE_04F84E               ;$04F849 |
    JMP.W CODE_JP_04F786          ;$04F84B |

CODE_04F84E:
    JMP.W CODE_JP_04F89F          ;$04F84E |

CODE_04F851:
    JMP.W CODE_JP_04888E          ;$04F851 |
    JMP.W CODE_JP_048958          ;$04F854 |
    JSL.L CODE_FL_0482FD          ;$04F857 |
    LDX.W #$000E                  ;$04F85B |
    JSL.L CODE_FL_038DBA          ;$04F85E |
    LDA.W #$0020                  ;$04F862 |
    JSL.L CODE_FL_0581A9          ;$04F865 |
    JSL.L CODE_FL_03C2A9          ;$04F869 |
    LDA.W #$86E9                  ;$04F86D |
    STA.W Obj_TickCallbackAddr,Y  ;$04F870 |
    JMP.W CODE_JP_0486E9          ;$04F873 |
    JSL.L CODE_FL_0482FD          ;$04F876 |
    LDX.W #$0010                  ;$04F87A |
    JSL.L CODE_FL_038DBA          ;$04F87D |
    LDA.W #$0020                  ;$04F881 |
    JSL.L CODE_FL_0581A9          ;$04F884 |
    JSL.L CODE_FL_03C2A9          ;$04F888 |
    LDA.W #$02A0                  ;$04F88C |
    STA.W $37A2,Y                 ;$04F88F |
    JSL.L CODE_FL_03AC95          ;$04F892 |
    LDA.W #$8745                  ;$04F896 |
    STA.W Obj_TickCallbackAddr,Y  ;$04F899 |
    JMP.W CODE_JP_048745          ;$04F89C |

CODE_JP_04F89F:
    JSL.L CODE_FL_03E306          ;$04F89F |
    JSL.L CODE_FL_0482FD          ;$04F8A3 |
    LDX.W #$0012                  ;$04F8A7 |
    JSL.L CODE_FL_038DBA          ;$04F8AA |
    LDA.W #$8836                  ;$04F8AE |
    STA.W Obj_TickCallbackAddr,Y  ;$04F8B1 |
    JMP.W CODE_JP_048836          ;$04F8B4 |
    LDX.W #$0020                  ;$04F8B7 |
    JSL.L CODE_FL_038DBA          ;$04F8BA |
    LDA.W #$006C                  ;$04F8BE |
    STA.W Obj_Pose,Y              ;$04F8C1 |
    LDA.W #$8CB2                  ;$04F8C4 |
    STA.W Obj_TickCallbackAddr,Y  ;$04F8C7 |
    JMP.W CODE_JP_048CB2          ;$04F8CA |
    LDX.W #$0022                  ;$04F8CD |
    JSL.L CODE_FL_038DBA          ;$04F8D0 |
    JSL.L CODE_FL_03C31C          ;$04F8D4 |
    LDA.W #$002D                  ;$04F8D8 |
    JSL.L PlaySFX                 ;$04F8DB |
    LDY.B $39                     ;$04F8DF |
    JMP.W CODE_JP_04F89F          ;$04F8E1 |

CODE_JP_04F8E4:
    LDX.W #$0024                  ;$04F8E4 |
    JSL.L CODE_FL_038DBA          ;$04F8E7 |
    LDA.W #$F8F1                  ;$04F8EB |
    STA.W Obj_TickCallbackAddr,Y  ;$04F8EE |
    JSL.L CODE_FL_03F348          ;$04F8F1 |
    LDY.W #$0010                  ;$04F8F5 |
    JSL.L CODE_FL_03AE29          ;$04F8F8 |
    LDX.W #$000A                  ;$04F8FC |
    LDA.W #$0008                  ;$04F8FF |
    LDY.W #$FE90                  ;$04F902 |
    JSL.L CODE_FL_03B307          ;$04F905 |
    JSL.L CODE_FL_03A4A4          ;$04F909 |
    JSL.L CODE_FL_03EDB6          ;$04F90D |
    JSL.L CODE_FL_03B420          ;$04F911 |
    JSL.L CODE_FL_039DC4          ;$04F915 |
    JSR.W (DATA8_04F92B,X)        ;$04F919 |
    JSL.L CODE_FL_03F5C3          ;$04F91C |
    JSL.L CODE_FL_03EE38          ;$04F920 |
    JSL.L CODE_FL_03EEC5          ;$04F924 |
    JMP.W CODE_JL_04830C          ;$04F928 |

DATA8_04F92B:
    db $31,$F9,$31,$F9,$52,$F9    ;$04F92B |
    LDX.W #$145A                  ;$04F931 |
    JSL.L CODE_FL_03960B          ;$04F934 |
    LDA.W $74CD,Y                 ;$04F938 |
    AND.W #$FF00                  ;$04F93B |
    CMP.W #$0200                  ;$04F93E |
    BNE CODE_04F951               ;$04F941 |
    LDA.W $7AC1                   ;$04F943 |
    BEQ CODE_04F951               ;$04F946 |
    LDA.W #$003F                  ;$04F948 |
    JSL.L PlaySFX                 ;$04F94B |
    LDY.B $39                     ;$04F94F |

CODE_04F951:
    RTS                           ;$04F951 |
    LDA.W #$006C                  ;$04F952 |
    STA.W Obj_Pose,Y              ;$04F955 |
    RTS                           ;$04F958 |
    LDX.W #$0030                  ;$04F959 |
    JSL.L CODE_FL_038DBA          ;$04F95C |
    JSL.L CODE_FL_03CB63          ;$04F960 |
    JMP.W (DATA8_04F967,X)        ;$04F964 |

DATA8_04F967:
    db $73,$F9,$00,$FA,$3D,$FA,$6A,$FA;$04F967 |
    db $97,$FA,$C7,$FA            ;$04F96F |
    LDA.W #$0000                  ;$04F973 |
    STA.W $7509,Y                 ;$04F976 |
    STA.W Obj_VAR2,Y              ;$04F979 |
    LDA.W #$0E30                  ;$04F97C |
    JSL.L CODE_FL_0581A9          ;$04F97F |
    LDA.W #$4F3D                  ;$04F983 |
    LDX.W #$00C4                  ;$04F986 |
    JSL.L SetScriptPointer        ;$04F989 |
    LDA.W #$F993                  ;$04F98D |
    STA.W Obj_TickCallbackAddr,Y  ;$04F990 |
    JSL.L CODE_FL_03F348          ;$04F993 |
    JSL.L AS_BeginAltInterpreter  ;$04F997 |
    BCS CODE_04F9B7               ;$04F99B |
    JSL.L CODE_FL_03BA8D          ;$04F99D |
    LDA.W Obj_VAR2,Y              ;$04F9A1 |
    BEQ CODE_04F9B4               ;$04F9A4 |
    LDX.W #$0000                  ;$04F9A6 |
    JSL.L CODE_FL_03D3F2          ;$04F9A9 |
    LDA.W $7509,Y                 ;$04F9AD |
    ROL A                         ;$04F9B0 |
    STA.W $7509,Y                 ;$04F9B1 |

CODE_04F9B4:
    JMP.W CODE_JL_04830C          ;$04F9B4 |

CODE_04F9B7:
    LDX.W #$0002                  ;$04F9B7 |
    JSL.L CODE_FL_03D3F2          ;$04F9BA |
    LDA.W $7509,Y                 ;$04F9BE |
    BNE CODE_04F9D8               ;$04F9C1 |
    BCC CODE_04F9D8               ;$04F9C3 |
    LDA.W #$0E82                  ;$04F9C5 |
    JSL.L CODE_FL_0581A9          ;$04F9C8 |
    LDA.W #$4F5D                  ;$04F9CC |
    LDX.W #$00C4                  ;$04F9CF |
    JSL.L SetScriptPointer        ;$04F9D2 |
    BRA CODE_04F9E9               ;$04F9D6 |

CODE_04F9D8:
    LDA.W #$4F7A                  ;$04F9D8 |
    LDX.W #$00C4                  ;$04F9DB |
    JSL.L SetScriptPointer        ;$04F9DE |
    LDA.W #$0E8E                  ;$04F9E2 |
    JSL.L CODE_FL_0581A9          ;$04F9E5 |

CODE_04F9E9:
    LDA.W #$F9EF                  ;$04F9E9 |
    STA.W Obj_TickCallbackAddr,Y  ;$04F9EC |
    JSL.L AS_BeginAltInterpreter  ;$04F9EF |
    BCS CODE_04F9FC               ;$04F9F3 |
    JSL.L CODE_FL_03BA8D          ;$04F9F5 |
    JMP.W CODE_JL_04830C          ;$04F9F9 |

CODE_04F9FC:
    JML.L CODE_JL_0490FD          ;$04F9FC |
    LDA.W #$4F87                  ;$04FA00 |
    LDX.W #$00C4                  ;$04FA03 |
    JSL.L SetScriptPointer        ;$04FA06 |
    LDA.W #$FA10                  ;$04FA0A |
    STA.W Obj_TickCallbackAddr,Y  ;$04FA0D |
    JSL.L CODE_FL_03F348          ;$04FA10 |
    JSL.L AS_BeginAltInterpreter  ;$04FA14 |
    BCS CODE_04FA39               ;$04FA18 |
    LDX.W #$0002                  ;$04FA1A |
    JSL.L CODE_FL_03D4D0          ;$04FA1D |
    JSL.L CODE_FL_03B3FC          ;$04FA21 |
    BEQ CODE_04FA35               ;$04FA25 |
    BCC CODE_04FA32               ;$04FA27 |
    LDA.W $74C9,Y                 ;$04FA29 |
    EOR.W #$0006                  ;$04FA2C |
    STA.W $74C9,Y                 ;$04FA2F |

CODE_04FA32:
    JMP.W CODE_JL_04830C          ;$04FA32 |

CODE_04FA35:
    JML.L CODE_JL_049098          ;$04FA35 |

CODE_04FA39:
    JML.L CODE_JL_0490FD          ;$04FA39 |
    LDA.W #$5024                  ;$04FA3D |
    LDX.W #$00C4                  ;$04FA40 |
    JSL.L SetScriptPointer        ;$04FA43 |
    LDA.W #$FA4D                  ;$04FA47 |
    STA.W Obj_TickCallbackAddr,Y  ;$04FA4A |
    JSL.L CODE_FL_03F348          ;$04FA4D |
    JSL.L AS_BeginAltInterpreter  ;$04FA51 |
    BCS CODE_04FA62               ;$04FA55 |
    JSL.L CODE_FL_03BADB          ;$04FA57 |
    BEQ CODE_04FA5F               ;$04FA5B |
    BPL CODE_04FA66               ;$04FA5D |

CODE_04FA5F:
    JMP.W CODE_JL_04830C          ;$04FA5F |

CODE_04FA62:
    JML.L CODE_JL_0490FD          ;$04FA62 |

CODE_04FA66:
    JML.L CODE_JL_0490E8          ;$04FA66 |
    LDA.W #$5070                  ;$04FA6A |
    LDX.W #$00C4                  ;$04FA6D |
    JSL.L SetScriptPointer        ;$04FA70 |
    LDA.W #$FA7A                  ;$04FA74 |
    STA.W Obj_TickCallbackAddr,Y  ;$04FA77 |
    JSL.L CODE_FL_03F348          ;$04FA7A |
    JSL.L AS_BeginAltInterpreter  ;$04FA7E |
    BCS CODE_04FA8F               ;$04FA82 |
    JSL.L CODE_FL_03BADB          ;$04FA84 |
    BEQ CODE_04FA8C               ;$04FA88 |
    BPL CODE_04FA93               ;$04FA8A |

CODE_04FA8C:
    JMP.W CODE_JL_04830C          ;$04FA8C |

CODE_04FA8F:
    JML.L CODE_JL_0490FD          ;$04FA8F |

CODE_04FA93:
    JML.L CODE_JL_0490E8          ;$04FA93 |
    LDA.W #$50BE                  ;$04FA97 |
    LDX.W #$00C4                  ;$04FA9A |
    JSL.L SetScriptPointer        ;$04FA9D |
    LDA.W #$FAA7                  ;$04FAA1 |
    STA.W Obj_TickCallbackAddr,Y  ;$04FAA4 |
    JSL.L CODE_FL_03F348          ;$04FAA7 |
    JSL.L AS_BeginAltInterpreter  ;$04FAAB |
    BCS CODE_04FAC3               ;$04FAAF |
    JSL.L CODE_FL_03BA8D          ;$04FAB1 |
    LDA.W #$009C                  ;$04FAB5 |
    JSL.L CODE_FL_03D398          ;$04FAB8 |
    JSL.L CODE_FL_03D477          ;$04FABC |
    JMP.W CODE_JL_04830C          ;$04FAC0 |

CODE_04FAC3:
    JML.L CODE_JL_0490FD          ;$04FAC3 |
    LDA.W #$5024                  ;$04FAC7 |
    LDX.W #$00C4                  ;$04FACA |
    JSL.L SetScriptPointer        ;$04FACD |
    LDA.W #$FAD7                  ;$04FAD1 |
    STA.W Obj_TickCallbackAddr,Y  ;$04FAD4 |
    JSL.L CODE_FL_03F348          ;$04FAD7 |
    JSL.L AS_BeginAltInterpreter  ;$04FADB |
    BCS CODE_04FAF0               ;$04FADF |
    LDA.W $36FA,Y                 ;$04FAE1 |
    PHA                           ;$04FAE4 |
    JSL.L CODE_FL_03BA5E          ;$04FAE5 |
    PLA                           ;$04FAE9 |
    STA.W $36FA,Y                 ;$04FAEA |
    JMP.W CODE_JL_04830C          ;$04FAED |

CODE_04FAF0:
    JMP.W CODE_JP_04F8E4          ;$04FAF0 |
    LDY.B $39                     ;$04FAF3 |
    SEP #$20                      ;$04FAF5 |
    LDA.B #$04                    ;$04FAF7 |
    STA.W Obj_TickCallbackBank,Y  ;$04FAF9 |
    REP #$20                      ;$04FAFC |
    JMP.W (DATA8_04FB01,X)        ;$04FAFE |

DATA8_04FB01:
    db $3B,$FB,$4F,$FB,$63,$FB,$77,$FB;$04FB01 |
    db $8B,$FB,$ED,$FB,$09,$FC,$0C,$FC;$04FB09 |
    db $2B,$FC,$54,$FC,$39,$FB,$39,$FB;$04FB11 |
    db $39,$FB,$0B,$88,$84,$87,$C3,$87;$04FB19 |
    db $68,$FC,$7E,$FC,$95,$FC,$D2,$8C;$04FB21 |
    db $39,$FB,$39,$FB,$39,$FB,$39,$FB;$04FB29 |
    db $06,$FD,$39,$FB,$B9,$FB,$39,$FB;$04FB31 |

CODE_04FB39:
    BRA CODE_04FB39               ;$04FB39 |

CODE_JP_04FB3B:
    JSL.L CODE_FL_0482FD          ;$04FB3B |
    LDX.W #$0000                  ;$04FB3F |
    JSL.L CODE_FL_038DBA          ;$04FB42 |
    LDA.W #$855A                  ;$04FB46 |
    STA.W Obj_TickCallbackAddr,Y  ;$04FB49 |
    JMP.W CODE_JP_04855A          ;$04FB4C |

CODE_JP_04FB4F:
    JSL.L CODE_FL_0482FD          ;$04FB4F |
    LDX.W #$0002                  ;$04FB53 |
    JSL.L CODE_FL_038DBA          ;$04FB56 |
    LDA.W #$859B                  ;$04FB5A |
    STA.W Obj_TickCallbackAddr,Y  ;$04FB5D |
    JMP.W CODE_JP_04859B          ;$04FB60 |
    JSL.L CODE_FL_0482FD          ;$04FB63 |
    LDX.W #$0004                  ;$04FB67 |
    JSL.L CODE_FL_038DBA          ;$04FB6A |
    LDA.W #$85D8                  ;$04FB6E |
    STA.W Obj_TickCallbackAddr,Y  ;$04FB71 |
    JMP.W CODE_JP_0485D8          ;$04FB74 |
    JSL.L CODE_FL_0482FD          ;$04FB77 |
    LDX.W #$0006                  ;$04FB7B |
    JSL.L CODE_FL_038DBA          ;$04FB7E |
    LDA.W #$863A                  ;$04FB82 |
    STA.W Obj_TickCallbackAddr,Y  ;$04FB85 |
    JMP.W CODE_JP_04863A          ;$04FB88 |
    JSL.L CODE_FL_0482FD          ;$04FB8B |
    LDA.W #$0025                  ;$04FB8F |
    JSL.L PlaySFX                 ;$04FB92 |
    LDY.B $39                     ;$04FB96 |
    LDX.W #$0008                  ;$04FB98 |
    JSL.L CODE_FL_038DBA          ;$04FB9B |
    LDA.W #$0B5A                  ;$04FB9F |
    LDX.W #$00C4                  ;$04FBA2 |
    JSL.L SetScriptPointer        ;$04FBA5 |
    LDA.W #$FBAF                  ;$04FBA9 |
    STA.W Obj_TickCallbackAddr,Y  ;$04FBAC |
    LDX.W #$005E                  ;$04FBAF |
    JSL.L CODE_FL_039590          ;$04FBB2 |
    JMP.W CODE_JP_048619          ;$04FBB6 |
    LDX.W #$0034                  ;$04FBB9 |
    JSL.L CODE_FL_038DBA          ;$04FBBC |
    LDA.W #$11A8                  ;$04FBC0 |
    JSL.L CODE_FL_0581A9          ;$04FBC3 |
    LDA.W #$0047                  ;$04FBC7 |
    JSL.L PlaySFX                 ;$04FBCA |
    LDY.B $39                     ;$04FBCE |
    JSL.L CODE_FL_03ACE9          ;$04FBD0 |
    LDA.W #$004C                  ;$04FBD4 |
    STA.W Obj_Pose,Y              ;$04FBD7 |
    LDA.W #$0B96                  ;$04FBDA |
    LDX.W #$00C4                  ;$04FBDD |
    JSL.L SetScriptPointer        ;$04FBE0 |
    LDA.W #$8673                  ;$04FBE4 |
    STA.W Obj_TickCallbackAddr,Y  ;$04FBE7 |
    JMP.W CODE_JP_048673          ;$04FBEA |
    JSL.L CODE_FL_028E58          ;$04FBED |
    JSL.L CODE_FL_03F398          ;$04FBF1 |
    BCC CODE_04FC06               ;$04FBF5 |
    JSL.L CODE_FL_03ACE9          ;$04FBF7 |
    LDA.W $36EA,Y                 ;$04FBFB |
    BEQ CODE_04FC03               ;$04FBFE |
    JMP.W CODE_JP_04FB3B          ;$04FC00 |

CODE_04FC03:
    JMP.W CODE_JP_04FC54          ;$04FC03 |

CODE_04FC06:
    JMP.W CODE_JP_04888E          ;$04FC06 |
    JMP.W CODE_JP_048958          ;$04FC09 |
    JSL.L CODE_FL_0482FD          ;$04FC0C |
    LDX.W #$000E                  ;$04FC10 |
    JSL.L CODE_FL_038DBA          ;$04FC13 |
    LDA.W #$0020                  ;$04FC17 |
    JSL.L CODE_FL_0581A9          ;$04FC1A |
    JSL.L CODE_FL_03C2A9          ;$04FC1E |
    LDA.W #$86E9                  ;$04FC22 |
    STA.W Obj_TickCallbackAddr,Y  ;$04FC25 |
    JMP.W CODE_JP_0486E9          ;$04FC28 |
    JSL.L CODE_FL_0482FD          ;$04FC2B |
    LDX.W #$0010                  ;$04FC2F |
    JSL.L CODE_FL_038DBA          ;$04FC32 |
    LDA.W #$0020                  ;$04FC36 |
    JSL.L CODE_FL_0581A9          ;$04FC39 |
    JSL.L CODE_FL_03C2A9          ;$04FC3D |
    LDA.W #$0240                  ;$04FC41 |
    STA.W $37A2,Y                 ;$04FC44 |
    JSL.L CODE_FL_03AC95          ;$04FC47 |
    LDA.W #$8745                  ;$04FC4B |
    STA.W Obj_TickCallbackAddr,Y  ;$04FC4E |
    JMP.W CODE_JP_048745          ;$04FC51 |

CODE_JP_04FC54:
    JSL.L CODE_FL_0482FD          ;$04FC54 |
    LDX.W #$0012                  ;$04FC58 |
    JSL.L CODE_FL_038DBA          ;$04FC5B |
    LDA.W #$8836                  ;$04FC5F |
    STA.W Obj_TickCallbackAddr,Y  ;$04FC62 |
    JMP.W CODE_JP_048836          ;$04FC65 |
    LDX.W #$0020                  ;$04FC68 |
    JSL.L CODE_FL_038DBA          ;$04FC6B |
    LDA.W #$006E                  ;$04FC6F |
    STA.W Obj_Pose,Y              ;$04FC72 |
    LDA.W #$8CB2                  ;$04FC75 |
    STA.W Obj_TickCallbackAddr,Y  ;$04FC78 |
    JMP.W CODE_JP_048CB2          ;$04FC7B |
    LDX.W #$0022                  ;$04FC7E |
    JSL.L CODE_FL_038DBA          ;$04FC81 |
    JSL.L CODE_FL_03C31C          ;$04FC85 |
    LDA.W #$002D                  ;$04FC89 |
    JSL.L PlaySFX                 ;$04FC8C |
    LDY.B $39                     ;$04FC90 |
    JMP.W CODE_JP_04FC54          ;$04FC92 |

CODE_JP_04FC95:
    LDX.W #$0024                  ;$04FC95 |
    JSL.L CODE_FL_038DBA          ;$04FC98 |
    LDA.W #$FCA2                  ;$04FC9C |
    STA.W Obj_TickCallbackAddr,Y  ;$04FC9F |
    LDY.W #$0010                  ;$04FCA2 |
    JSL.L CODE_FL_03AE29          ;$04FCA5 |
    LDX.W #$000A                  ;$04FCA9 |
    LDA.W #$0008                  ;$04FCAC |
    LDY.W #$FEC0                  ;$04FCAF |
    JSL.L CODE_FL_03B307          ;$04FCB2 |
    JSL.L CODE_FL_03A4A4          ;$04FCB6 |
    JSL.L CODE_FL_03EDB6          ;$04FCBA |
    JSL.L CODE_FL_03B420          ;$04FCBE |
    JSL.L CODE_FL_039DC4          ;$04FCC2 |
    JSR.W (DATA8_04FCD8,X)        ;$04FCC6 |
    JSL.L CODE_FL_03F5C3          ;$04FCC9 |
    JSL.L CODE_FL_03EE38          ;$04FCCD |
    JSL.L CODE_FL_03EEC5          ;$04FCD1 |
    JMP.W CODE_JL_04830C          ;$04FCD5 |

DATA8_04FCD8:
    db $DE,$FC,$DE,$FC,$FF,$FC    ;$04FCD8 |
    LDX.W #$1478                  ;$04FCDE |
    JSL.L CODE_FL_03960B          ;$04FCE1 |
    LDA.W $74CD,Y                 ;$04FCE5 |
    AND.W #$FF00                  ;$04FCE8 |
    CMP.W #$0200                  ;$04FCEB |
    BNE CODE_04FCFE               ;$04FCEE |
    LDA.W $7AC1                   ;$04FCF0 |
    BEQ CODE_04FCFE               ;$04FCF3 |
    LDA.W #$003F                  ;$04FCF5 |
    JSL.L PlaySFX                 ;$04FCF8 |
    LDY.B $39                     ;$04FCFC |

CODE_04FCFE:
    RTS                           ;$04FCFE |
    LDA.W #$006E                  ;$04FCFF |
    STA.W Obj_Pose,Y              ;$04FD02 |
    RTS                           ;$04FD05 |
    LDX.W #$0030                  ;$04FD06 |
    JSL.L CODE_FL_038DBA          ;$04FD09 |
    JSL.L CODE_FL_03CB9F          ;$04FD0D |
    JMP.W (DATA8_04FD14,X)        ;$04FD11 |

DATA8_04FD14:
    db $24,$FD,$67,$FD,$AB,$FD,$CB,$FD;$04FD14 |
    db $EF,$FD,$2E,$FE,$CC,$FE,$EC,$FE;$04FD1C |
    TYX                           ;$04FD24 |
    STZ.W $7509,X                 ;$04FD25 |
    LDA.W #$544A                  ;$04FD28 |
    LDX.W #$00C4                  ;$04FD2B |
    JSL.L SetScriptPointer        ;$04FD2E |
    LDA.W #$FD38                  ;$04FD32 |
    STA.W Obj_TickCallbackAddr,Y  ;$04FD35 |
    JSL.L CODE_FL_03D502          ;$04FD38 |
    BCC CODE_04FD48               ;$04FD3C |
    LDA.W #$54B8                  ;$04FD3E |
    LDX.W #$00C4                  ;$04FD41 |
    JSL.L SetScriptPointer        ;$04FD44 |

CODE_04FD48:
    JSL.L AS_BeginAltInterpreter  ;$04FD48 |
    BCS CODE_04FD63               ;$04FD4C |
    JSL.L CODE_FL_03BA8D          ;$04FD4E |
    LDA.W Obj_VAR4,Y              ;$04FD52 |
    BPL CODE_04FD60               ;$04FD55 |
    LDA.W $36EA,Y                 ;$04FD57 |
    BEQ CODE_04FD63               ;$04FD5A |
    JML.L CODE_JL_049198          ;$04FD5C |

CODE_04FD60:
    JMP.W CODE_JL_04830C          ;$04FD60 |

CODE_04FD63:
    JML.L CODE_JL_0490FD          ;$04FD63 |
    LDA.W #$54E6                  ;$04FD67 |
    LDX.W #$00C4                  ;$04FD6A |
    JSL.L SetScriptPointer        ;$04FD6D |
    LDA.W #$FD77                  ;$04FD71 |
    STA.W Obj_TickCallbackAddr,Y  ;$04FD74 |
    JSL.L AS_BeginAltInterpreter  ;$04FD77 |
    BCS CODE_04FDA7               ;$04FD7B |
    LDX.W #$000E                  ;$04FD7D |
    LDY.W #$0004                  ;$04FD80 |
    JSL.L CODE_FL_03ADD1          ;$04FD83 |
    JSL.L CODE_FL_03B3FC          ;$04FD87 |
    BEQ CODE_04FD9E               ;$04FD8B |
    LDA.W Obj_VAR4,Y              ;$04FD8D |
    BEQ CODE_04FD9B               ;$04FD90 |
    LDA.W $36EA,Y                 ;$04FD92 |
    BEQ CODE_04FDA7               ;$04FD95 |
    JML.L CODE_JL_049198          ;$04FD97 |

CODE_04FD9B:
    JMP.W CODE_JL_04830C          ;$04FD9B |

CODE_04FD9E:
    LDA.W #$FF2F                  ;$04FD9E |
    STA.W Obj_TickCallbackAddr,Y  ;$04FDA1 |
    JMP.W CODE_JL_04836E          ;$04FDA4 |

CODE_04FDA7:
    JML.L CODE_JL_0490FD          ;$04FDA7 |
    LDA.W #$5558                  ;$04FDAB |
    LDX.W #$00C4                  ;$04FDAE |
    JSL.L SetScriptPointer        ;$04FDB1 |
    LDA.W #$FDBB                  ;$04FDB5 |
    STA.W Obj_TickCallbackAddr,Y  ;$04FDB8 |
    JSL.L AS_BeginAltInterpreter  ;$04FDBB |
    BCS CODE_04FDC8               ;$04FDBF |
    JSL.L CODE_FL_03BB35          ;$04FDC1 |
    JMP.W CODE_JL_04830C          ;$04FDC5 |

CODE_04FDC8:
    JMP.W CODE_JP_04FF93          ;$04FDC8 |
    LDA.W #$55CB                  ;$04FDCB |
    LDX.W #$00C4                  ;$04FDCE |
    JSL.L SetScriptPointer        ;$04FDD1 |
    LDA.W #$FDDB                  ;$04FDD5 |
    STA.W Obj_TickCallbackAddr,Y  ;$04FDD8 |
    JSL.L AS_BeginAltInterpreter  ;$04FDDB |
    BCS CODE_04FDE8               ;$04FDDF |
    JSL.L CODE_FL_03BB35          ;$04FDE1 |
    JMP.W CODE_JL_04830C          ;$04FDE5 |

CODE_04FDE8:
    JSL.L CODE_FL_03BD4F          ;$04FDE8 |
    JMP.W CODE_JP_04FF93          ;$04FDEC |
    LDA.W #$0300                  ;$04FDEF |
    STA.W Obj_YSpeed,Y            ;$04FDF2 |
    LDA.W #$0180                  ;$04FDF5 |
    STA.W $37A2,Y                 ;$04FDF8 |
    JSL.L CODE_FL_03AC95          ;$04FDFB |
    LDA.W #$5618                  ;$04FDFF |
    LDX.W #$00C4                  ;$04FE02 |
    JSL.L SetScriptPointer        ;$04FE05 |
    LDA.W #$FE0F                  ;$04FE09 |
    STA.W Obj_TickCallbackAddr,Y  ;$04FE0C |
    JSL.L AS_BeginAltInterpreter  ;$04FE0F |
    JSL.L CODE_FL_03A4A4          ;$04FE13 |
    JSL.L CODE_FL_03B6AE          ;$04FE17 |
    BNE CODE_04FE26               ;$04FE1B |
    JSL.L CODE_FL_03D524          ;$04FE1D |
    BCS CODE_04FE2A               ;$04FE21 |
    JMP.W CODE_JL_04830C          ;$04FE23 |

CODE_04FE26:
    JML.L CODE_JL_0490E8          ;$04FE26 |

CODE_04FE2A:
    JML.L CODE_JL_049098          ;$04FE2A |
    LDA.W #$0001                  ;$04FE2E |
    STA.W $7441,Y                 ;$04FE31 |
    STA.W $7449,Y                 ;$04FE34 |
    STA.W $740B,Y                 ;$04FE37 |
    LDA.W #$0004                  ;$04FE3A |
    STA.W $747D,Y                 ;$04FE3D |
    LDA.W #$5658                  ;$04FE40 |
    LDX.W #$00C4                  ;$04FE43 |
    JSL.L SetScriptPointer        ;$04FE46 |
    LDA.W #$FE50                  ;$04FE4A |
    STA.W Obj_TickCallbackAddr,Y  ;$04FE4D |
    JSL.L AS_BeginAltInterpreter  ;$04FE50 |
    BCS CODE_04FE73               ;$04FE54 |
    LDX.W #$000E                  ;$04FE56 |
    LDY.W #$0004                  ;$04FE59 |
    JSL.L CODE_FL_03ADD1          ;$04FE5C |
    JSL.L CODE_FL_03B3FC          ;$04FE60 |
    BEQ CODE_04FE69               ;$04FE64 |
    JMP.W CODE_JL_04830C          ;$04FE66 |

CODE_04FE69:
    LDA.W #$0000                  ;$04FE69 |
    STA.W $747D,Y                 ;$04FE6C |
    JML.L CODE_JL_049098          ;$04FE6F |

CODE_04FE73:
    JSL.L CODE_FL_03D534          ;$04FE73 |
    BCS CODE_04FE8C               ;$04FE77 |
    LDA.W #$0006                  ;$04FE79 |
    JSL.L CODE_FL_03CCE1          ;$04FE7C |
    LDA.W #$5697                  ;$04FE80 |
    LDX.W #$00C4                  ;$04FE83 |
    JSL.L SetScriptPointer        ;$04FE86 |
    BRA CODE_04FE9D               ;$04FE8A |

CODE_04FE8C:
    LDA.W #$0005                  ;$04FE8C |
    JSL.L CODE_FL_03CCE1          ;$04FE8F |
    LDA.W #$56AE                  ;$04FE93 |
    LDX.W #$00C4                  ;$04FE96 |
    JSL.L SetScriptPointer        ;$04FE99 |

CODE_04FE9D:
    LDA.W #$FEA3                  ;$04FE9D |
    STA.W Obj_TickCallbackAddr,Y  ;$04FEA0 |
    JSL.L AS_BeginAltInterpreter  ;$04FEA3 |
    BCS CODE_04FEC8               ;$04FEA7 |
    LDX.W #$000E                  ;$04FEA9 |
    LDY.W #$0004                  ;$04FEAC |
    JSL.L CODE_FL_03ADD1          ;$04FEAF |
    JSL.L CODE_FL_03B3FC          ;$04FEB3 |
    LDA.W Obj_VAR4,Y              ;$04FEB7 |
    BEQ CODE_04FEC5               ;$04FEBA |
    LDA.W $36EA,Y                 ;$04FEBC |
    BEQ CODE_04FEC8               ;$04FEBF |
    JML.L CODE_JL_049198          ;$04FEC1 |

CODE_04FEC5:
    JMP.W CODE_JL_04830C          ;$04FEC5 |

CODE_04FEC8:
    JML.L CODE_JL_0490FD          ;$04FEC8 |
    LDA.W #$56D7                  ;$04FECC |
    LDX.W #$00C4                  ;$04FECF |
    JSL.L SetScriptPointer        ;$04FED2 |
    LDA.W #$FEDC                  ;$04FED6 |
    STA.W Obj_TickCallbackAddr,Y  ;$04FED9 |
    JSL.L AS_BeginAltInterpreter  ;$04FEDC |
    BCS CODE_04FEE9               ;$04FEE0 |
    JSL.L CODE_FL_03BA5E          ;$04FEE2 |
    JMP.W CODE_JL_04830C          ;$04FEE6 |

CODE_04FEE9:
    JMP.W CODE_JP_04FC95          ;$04FEE9 |
    LDA.W #$0180                  ;$04FEEC |
    STA.W Obj_YSpeed,Y            ;$04FEEF |
    LDA.W #$00C0                  ;$04FEF2 |
    STA.W $37A2,Y                 ;$04FEF5 |
    JSL.L CODE_FL_03AC95          ;$04FEF8 |
    LDA.W #$5726                  ;$04FEFC |
    LDX.W #$00C4                  ;$04FEFF |
    JSL.L SetScriptPointer        ;$04FF02 |
    LDA.W #$FF0C                  ;$04FF06 |
    STA.W Obj_TickCallbackAddr,Y  ;$04FF09 |
    JSL.L AS_BeginAltInterpreter  ;$04FF0C |
    JSL.L CODE_FL_03A4A4          ;$04FF10 |
    JSL.L CODE_FL_03B6AE          ;$04FF14 |
    BNE CODE_04FF23               ;$04FF18 |
    JSL.L CODE_FL_03D524          ;$04FF1A |
    BCS CODE_04FF2C               ;$04FF1E |
    JMP.W CODE_JL_04830C          ;$04FF20 |

CODE_04FF23:
    LDA.W #$FC95                  ;$04FF23 |
    STA.W Obj_TickCallbackAddr,Y  ;$04FF26 |
    JMP.W CODE_JL_04836E          ;$04FF29 |

CODE_04FF2C:
    JMP.W CODE_JP_04FC95          ;$04FF2C |
    LDX.W #$0012                  ;$04FF2F |
    JSL.L CODE_FL_038DBA          ;$04FF32 |
    LDA.W #$FE01                  ;$04FF36 |
    STA.W $74CD,Y                 ;$04FF39 |
    LDA.W $36FA,Y                 ;$04FF3C |
    STA.W $7509,Y                 ;$04FF3F |
    TYX                           ;$04FF42 |
    STZ.W $7541,X                 ;$04FF43 |
    LDA.W #$00A0                  ;$04FF46 |
    STA.W Obj_YSpeed,Y            ;$04FF49 |
    LDA.W #$56C2                  ;$04FF4C |
    LDX.W #$00C4                  ;$04FF4F |
    JSL.L SetScriptPointer        ;$04FF52 |
    LDA.W #$FF5C                  ;$04FF56 |
    STA.W Obj_TickCallbackAddr,Y  ;$04FF59 |
    JSL.L AS_BeginAltInterpreter  ;$04FF5C |
    LDX.W #$0014                  ;$04FF60 |
    LDY.W #$0000                  ;$04FF63 |
    JSL.L CODE_FL_03ADD1          ;$04FF66 |
    LDA.W #$0AEC                  ;$04FF6A |
    LDX.W #$0B00                  ;$04FF6D |
    JSL.L CODE_FL_0395BA          ;$04FF70 |
    JSL.L CODE_FL_03B6AE          ;$04FF74 |
    BNE CODE_04FF8B               ;$04FF78 |
    JSL.L CODE_FL_03EE38          ;$04FF7A |
    JSL.L CODE_FL_03EFB3          ;$04FF7E |
    JSL.L CODE_FL_03D53F          ;$04FF82 |
    BCS CODE_04FF8F               ;$04FF86 |
    JMP.W CODE_JL_04830C          ;$04FF88 |

CODE_04FF8B:
    JML.L CODE_JL_0490E8          ;$04FF8B |

CODE_04FF8F:
    JML.L CODE_JL_049098          ;$04FF8F |

CODE_JP_04FF93:
    LDA.W $36EA,Y                 ;$04FF93 |
    BEQ CODE_04FFA3               ;$04FF96 |
    LDA.W $74C9,Y                 ;$04FF98 |
    BEQ CODE_04FFA0               ;$04FF9B |
    JMP.W CODE_JP_04FB4F          ;$04FF9D |

CODE_04FFA0:
    JMP.W CODE_JP_04FB3B          ;$04FFA0 |

CODE_04FFA3:
    JMP.W CODE_JP_04FC54          ;$04FFA3 |

CODE_FL_04FFA6:
    LDA.W AbilityTable,Y          ;$04FFA6 |
    CMP.W #$0013                  ;$04FFA9 |
    BNE CODE_04FFC7               ;$04FFAC |
    LDA.W Obj_YSpeed,Y            ;$04FFAE |
    BMI CODE_04FFC7               ;$04FFB1 |
    LDA.W $368E,Y                 ;$04FFB3 |
    AND.W #$0800                  ;$04FFB6 |
    BEQ CODE_04FFC7               ;$04FFB9 |
    LDA.W #$FF2F                  ;$04FFBB |
    STA.W Obj_TickCallbackAddr,Y  ;$04FFBE |
    PHP                           ;$04FFC1 |
    PLA                           ;$04FFC2 |
    PLA                           ;$04FFC3 |
    JMP.W CODE_JL_04836E          ;$04FFC4 |

CODE_04FFC7:
    RTL                           ;$04FFC7 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$04FFC8 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$04FFD0 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$04FFD8 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$04FFE0 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$04FFE8 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$04FFF0 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$04FFF8 |
