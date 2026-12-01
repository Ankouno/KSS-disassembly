
    ORG $028000


DATA8_028000:
    db $1B,$FF,$75,$00,$00,$15,$04,$B0;$028000 |
    db $16,$EC,$A6,$33,$7F,$00,$14,$FC;$028008 |
    db $96,$C7,$C0,$77,$8C,$03,$40,$00;$028010 |
    db $18,$0B,$74,$11,$23        ;$028018 |
    db $80,$03,$28,$80,$02,$01,$03;$02801D |	Unused?
    db $2B                        ;$028024 |	Unused?
    db $88                        ;$028025 |	Unused?
    db $03                        ;$028026 |	Unused?
    db $01                        ;$028027 |	Unused?
    LDA.W $73A6                   ;$028028 |
    BEQ CODE_028035               ;$02802B |
    JSL.L CODE_FL_03A4FB          ;$02802D |
    JML.L CODE_FL_03A53B          ;$028031 |

CODE_028035:
    LDA.W Lives,Y                 ;$028035 |
    CMP.W #$0011                  ;$028038 |
    BCS CODE_028044               ;$02803B |
    LDX.W #$0060                  ;$02803D |
    JSL.L CODE_FL_009AEB          ;$028040 |

CODE_028044:
    LDA.W Shooting_State          ;$028044 |
    BNE CODE_028051               ;$028047 |
    LDA.W Wheelie_Rider           ;$028049 |
    BNE CODE_028055               ;$02804C |
    JMP.W CODE_JP_0280AE          ;$02804E |

CODE_028051:
    JML.L CODE_JL_03F656          ;$028051 |

CODE_028055:
    JML.L CODE_JL_03DA26          ;$028055 |
    db $C0,$6C,$80,$02            ;$028059 |
    ORA.B DSP_SRCN,X              ;$02805D |
    BCS LOOSE_OP_028075           ;$02805F |
    db $FC,$96,$C7,$33,$7F,$00,$C0,$94;$028061 |
    db $ED,$03,$01                ;$028069 |
    LDY.B $39                     ;$02806C |
    JSL.L CODE_FL_05AC69          ;$02806E |
    JSL.L CODE_FL_03EB9A          ;$028072 |
    LDA.W #$0000                  ;$028076 |
    STA.W Obj_XSpeed,Y            ;$028079 |
    STA.W Obj_XAcceleration,Y     ;$02807C |
    STA.W Obj_YAcceleration,Y     ;$02807F |
    LDA.W $36FA,Y                 ;$028082 |
    STA.W Obj_VAR1,Y              ;$028085 |
    LDA.W Shooting_State          ;$028088 |
    BNE CODE_0280A6               ;$02808B |
    LDA.W Wheelie_Rider           ;$02808D |
    BNE CODE_0280AA               ;$028090 |
    JSL.L CODE_FL_01DA73          ;$028092 |
    STA.W $36C6,Y                 ;$028096 |
    LDA.W Obj_VAR3,Y              ;$028099 |
    STA.W Obj_TickCallbackAddr,Y  ;$02809C |
    LDA.W #$0002                  ;$02809F |
    STA.W Obj_TickCallbackBank,Y  ;$0280A2 |
    RTL                           ;$0280A5 |

CODE_0280A6:
    JML.L CODE_JL_03F666          ;$0280A6 |

CODE_0280AA:
    JML.L CODE_JL_03DA26          ;$0280AA |

CODE_JP_0280AE:
    LDA.W AbilityTable,Y          ;$0280AE |
    CMP.W #$000B                  ;$0280B1 |
    BNE CODE_0280BE               ;$0280B4 |
    LDA.W $7509,Y                 ;$0280B6 |
    BEQ CODE_0280BE               ;$0280B9 |
    JMP.W CODE_JP_02D2B4          ;$0280BB |

CODE_0280BE:
    LDX.W #$0000                  ;$0280BE |
    JSL.L CODE_FL_038DBA          ;$0280C1 |
    LDX.W $748D,Y                 ;$0280C5 |
    LDA.L DATA8_0280D2,X          ;$0280C8 |
    STA.W Obj_TickCallbackAddr,Y  ;$0280CC |
    JMP.W (DATA8_0280D2,X)        ;$0280CF |

DATA8_0280D2:
    db $E2,$80,$5D,$81,$DC,$80,$DF,$80;$0280D2 |
    db $DF,$80,$4C,$37,$91        ;$0280DA |
    JMP.W CODE_JP_028CB3          ;$0280DF |
    LDX.W #$0000                  ;$0280E2 |
    JSL.L CODE_FL_039590          ;$0280E5 |
    LDA.W Obj_Pose,Y              ;$0280E9 |
    STA.W Obj_VAR2,Y              ;$0280EC |
    LDA.W #$0CF1                  ;$0280EF |
    LDX.W #$00C4                  ;$0280F2 |
    JSL.L SetScriptPointer        ;$0280F5 |
    LDA.W #$80FF                  ;$0280F9 |
    STA.W Obj_TickCallbackAddr,Y  ;$0280FC |
    JSL.L CODE_FL_02D533          ;$0280FF |
    BCC CODE_028107               ;$028103 |
    BRA CODE_028130               ;$028105 |

CODE_028107:
    LDA.W $36F6,Y                 ;$028107 |
    BNE CODE_02811E               ;$02810A |
    LDA.W Obj_VAR2,Y              ;$02810C |
    STA.W Obj_Pose,Y              ;$02810F |
    JSL.L AS_BeginAltInterpreter  ;$028112 |
    LDA.W Obj_Pose,Y              ;$028116 |
    STA.W Obj_VAR2,Y              ;$028119 |
    BRA CODE_028125               ;$02811C |

CODE_02811E:
    LDX.W #$0000                  ;$02811E |
    JSL.L CODE_FL_039590          ;$028121 |

CODE_028125:
    JSR.W CODE_FN_0297B3          ;$028125 |
    BCC CODE_028130               ;$028128 |
    LDA.W #$004E                  ;$02812A |
    STA.W Obj_Pose,Y              ;$02812D |

CODE_028130:
    JSL.L CODE_FL_03F5B7          ;$028130 |
    LDX.W #$0000                  ;$028134 |
    LDY.W #$0004                  ;$028137 |
    JSL.L CODE_FL_03ADD1          ;$02813A |
    JSL.L CODE_FL_03B506          ;$02813E |
    JSR.W CODE_FN_029BE2          ;$028142 |
    JSR.W CODE_FN_029846          ;$028145 |
    JSR.W CODE_FN_029AA0          ;$028148 |
    JSR.W CODE_FN_029B32          ;$02814B |
    JSR.W CODE_FN_02991A          ;$02814E |
    JSR.W CODE_FN_029939          ;$028151 |
    JSR.W CODE_FN_029816          ;$028154 |
    JSR.W CODE_FN_02965C          ;$028157 |
    JMP.W CODE_JP_028DA5          ;$02815A |
    JSR.W CODE_FN_0297A3          ;$02815D |
    LDX.W #$0152                  ;$028160 |
    JSL.L CODE_FL_039590          ;$028163 |
    JSL.L CODE_FL_03F5B7          ;$028167 |
    LDX.W #$0000                  ;$02816B |
    LDY.W #$0004                  ;$02816E |
    JSL.L CODE_FL_03ADD1          ;$028171 |
    JSL.L CODE_FL_03B506          ;$028175 |
    JSR.W CODE_FN_029A4A          ;$028179 |
    JSR.W CODE_FN_029846          ;$02817C |
    JSR.W CODE_FN_029B32          ;$02817F |
    JSR.W CODE_FN_029939          ;$028182 |
    JSR.W CODE_FN_02965C          ;$028185 |
    JMP.W CODE_JP_028DA5          ;$028188 |

CODE_JP_02818B:
    LDA.W AbilityTable,Y          ;$02818B |
    CMP.W #$000B                  ;$02818E |
    BNE CODE_02819B               ;$028191 |
    LDA.W $7509,Y                 ;$028193 |
    BEQ CODE_02819B               ;$028196 |
    JMP.W CODE_JP_02D2F5          ;$028198 |

CODE_02819B:
    LDX.W #$0002                  ;$02819B |
    JSL.L CODE_FL_038DBA          ;$02819E |
    LDX.W $748D,Y                 ;$0281A2 |
    LDA.L DATA8_0281AF,X          ;$0281A5 |
    STA.W Obj_TickCallbackAddr,Y  ;$0281A9 |
    JMP.W (DATA8_0281AF,X)        ;$0281AC |

DATA8_0281AF:
    db $BF,$81,$06,$82,$B9,$81,$BC,$81;$0281AF |
    db $BC,$81,$4C,$37,$91,$4C,$B3,$8C;$0281B7 |
    LDX.W #$0634                  ;$0281BF |
    LDA.W Obj_VAR2,Y              ;$0281C2 |
    BEQ CODE_0281CE               ;$0281C5 |
    TYX                           ;$0281C7 |
    DEC.W Obj_VAR2,X              ;$0281C8 |
    LDX.W #$0642                  ;$0281CB |

CODE_0281CE:
    JSL.L CODE_FL_03960B          ;$0281CE |
    JSR.W CODE_FN_0297B3          ;$0281D2 |
    BCC CODE_0281DD               ;$0281D5 |
    LDA.W #$004E                  ;$0281D7 |
    STA.W Obj_Pose,Y              ;$0281DA |

CODE_0281DD:
    LDX.W #$0002                  ;$0281DD |
    LDY.W #$0004                  ;$0281E0 |
    JSL.L CODE_FL_03ADD1          ;$0281E3 |
    JSL.L CODE_FL_03B556          ;$0281E7 |
    JSR.W CODE_FN_029BE2          ;$0281EB |
    JSR.W CODE_FN_029846          ;$0281EE |
    JSR.W CODE_FN_029AA0          ;$0281F1 |
    JSR.W CODE_FN_029B32          ;$0281F4 |
    JSR.W CODE_FN_02991A          ;$0281F7 |
    JSR.W CODE_FN_029939          ;$0281FA |
    JSR.W CODE_FN_029816          ;$0281FD |
    JSR.W CODE_FN_0296AF          ;$028200 |
    JMP.W CODE_JP_028DA5          ;$028203 |
    LDX.W #$0650                  ;$028206 |
    LDA.W Obj_VAR2,Y              ;$028209 |
    BEQ CODE_028215               ;$02820C |
    TYX                           ;$02820E |
    DEC.W Obj_VAR2,X              ;$02820F |
    LDX.W #$065E                  ;$028212 |

CODE_028215:
    JSL.L CODE_FL_03960B          ;$028215 |
    JSR.W CODE_FN_0297A3          ;$028219 |
    LDX.W #$0002                  ;$02821C |
    LDY.W #$0004                  ;$02821F |
    JSL.L CODE_FL_03ADD1          ;$028222 |
    JSL.L CODE_FL_03B556          ;$028226 |
    JSR.W CODE_FN_029A4A          ;$02822A |
    JSR.W CODE_FN_029846          ;$02822D |
    JSR.W CODE_FN_029B32          ;$028230 |
    JSR.W CODE_FN_029939          ;$028233 |
    JSR.W CODE_FN_0296AF          ;$028236 |
    JMP.W CODE_JP_028DA5          ;$028239 |

CODE_JP_02823C:
    LDA.W AbilityTable,Y          ;$02823C |
    CMP.W #$000E                  ;$02823F |
    BNE CODE_028247               ;$028242 |
    JMP.W CODE_JP_02DCDC          ;$028244 |

CODE_028247:
    CMP.W #$000F                  ;$028247 |
    BNE CODE_02824F               ;$02824A |
    JMP.W CODE_JP_02DF5B          ;$02824C |

CODE_02824F:
    LDA.W AbilityTable,Y          ;$02824F |
    CMP.W #$000B                  ;$028252 |
    BNE CODE_02825F               ;$028255 |
    LDA.W $7509,Y                 ;$028257 |
    BEQ CODE_02825F               ;$02825A |
    JMP.W CODE_JP_02D33C          ;$02825C |

CODE_02825F:
    LDA.W #$0008                  ;$02825F |
    JSL.L PlaySFX                 ;$028262 |
    LDY.B $39                     ;$028266 |
    LDX.W #$0004                  ;$028268 |
    JSL.L CODE_FL_038DBA          ;$02826B |
    LDX.W $748D,Y                 ;$02826F |
    LDA.L DATA8_02827C,X          ;$028272 |
    STA.W Obj_TickCallbackAddr,Y  ;$028276 |
    JMP.W (DATA8_02827C,X)        ;$028279 |

DATA8_02827C:
    db $8C,$82,$C3,$82,$89,$82,$86,$82;$02827C |
    db $86,$82,$4C,$B3,$8C,$4C,$37,$91;$028284 |
    JSR.W CODE_FN_0297B3          ;$02828C |
    LDX.W #$0642                  ;$02828F |
    JSL.L CODE_FL_03960B          ;$028292 |
    LDX.W #$0004                  ;$028296 |
    LDY.W #$0004                  ;$028299 |
    JSL.L CODE_FL_03ADD1          ;$02829C |
    JSL.L CODE_FL_03B5A4          ;$0282A0 |
    JSR.W CODE_FN_029BE2          ;$0282A4 |
    JSR.W CODE_FN_029846          ;$0282A7 |
    JSR.W CODE_FN_029AA0          ;$0282AA |
    JSR.W CODE_FN_029B32          ;$0282AD |
    JSR.W CODE_FN_02991A          ;$0282B0 |
    JSR.W CODE_FN_029939          ;$0282B3 |
    JSR.W CODE_FN_029816          ;$0282B6 |
    JSR.W CODE_FN_0296F2          ;$0282B9 |
    JSL.L CODE_FL_03BF7E          ;$0282BC |
    JMP.W CODE_JP_028DA5          ;$0282C0 |
    LDX.W #$065E                  ;$0282C3 |
    JSL.L CODE_FL_03960B          ;$0282C6 |
    JSR.W CODE_FN_0297A3          ;$0282CA |
    LDX.W #$0004                  ;$0282CD |
    LDY.W #$0004                  ;$0282D0 |
    JSL.L CODE_FL_03ADD1          ;$0282D3 |
    JSL.L CODE_FL_03B5A4          ;$0282D7 |
    JSR.W CODE_FN_029A4A          ;$0282DB |
    JSR.W CODE_FN_029846          ;$0282DE |
    JSR.W CODE_FN_029B32          ;$0282E1 |
    JSR.W CODE_FN_029939          ;$0282E4 |
    JSR.W CODE_FN_0296F2          ;$0282E7 |
    JSL.L CODE_FL_03BF7E          ;$0282EA |
    JMP.W CODE_JP_028DA5          ;$0282EE |
    LDA.W AbilityTable,Y          ;$0282F1 |
    CMP.W #$000E                  ;$0282F4 |
    BNE CODE_0282FC               ;$0282F7 |
    JMP.W CODE_JP_02DD5A          ;$0282F9 |

CODE_0282FC:
    CMP.W #$000F                  ;$0282FC |
    BNE CODE_028304               ;$0282FF |
    JMP.W CODE_JP_02DFB6          ;$028301 |

CODE_028304:
    LDA.W #$0025                  ;$028304 |
    JSL.L PlaySFX                 ;$028307 |
    LDY.B $39                     ;$02830B |
    LDX.W #$0008                  ;$02830D |
    JSL.L CODE_FL_038DBA          ;$028310 |
    LDA.W #$0B5A                  ;$028314 |
    LDX.W #$00C4                  ;$028317 |
    JSL.L SetScriptPointer        ;$02831A |
    LDA.W #$8324                  ;$02831E |
    STA.W Obj_TickCallbackAddr,Y  ;$028321 |
    JSL.L CODE_FL_03C0CA          ;$028324 |
    JSL.L AS_BeginAltInterpreter  ;$028328 |
    LDX.W #$0006                  ;$02832C |
    JSL.L CODE_FL_039590          ;$02832F |
    LDX.W #$0008                  ;$028333 |
    LDY.W #$0004                  ;$028336 |
    JSL.L CODE_FL_03ADD1          ;$028339 |
    JSL.L CODE_FL_03B522          ;$02833D |
    JSR.W CODE_FN_02982D          ;$028341 |
    JMP.W CODE_JP_028DA5          ;$028344 |

CODE_JP_028347:
    LDA.W AbilityTable,Y          ;$028347 |
    CMP.W #$000B                  ;$02834A |
    BNE CODE_028357               ;$02834D |
    LDA.W $7509,Y                 ;$02834F |
    BEQ CODE_028357               ;$028352 |
    JMP.W CODE_JP_02D37F          ;$028354 |

CODE_028357:
    LDA.W #$0038                  ;$028357 |
    JSL.L PlaySFX                 ;$02835A |
    LDY.B $39                     ;$02835E |
    LDX.W #$0006                  ;$028360 |
    JSL.L CODE_FL_038DBA          ;$028363 |
    LDX.W $748D,Y                 ;$028367 |
    JMP.W (DATA8_02836D,X)        ;$02836A |

DATA8_02836D:
    db $7D,$83,$B2,$83,$7A,$83,$77,$83;$02836D |
    db $77,$83,$4C,$B3,$8C,$4C,$37,$91;$028375 |
    LDA.W #$006C                  ;$02837D |
    STA.W Obj_Pose,Y              ;$028380 |
    LDA.W #$8389                  ;$028383 |
    STA.W Obj_TickCallbackAddr,Y  ;$028386 |
    LDX.W #$0006                  ;$028389 |
    LDY.W #$0004                  ;$02838C |
    JSL.L CODE_FL_03ADD1          ;$02838F |
    JSL.L CODE_FL_03B3F0          ;$028393 |
    JSR.W CODE_FN_029BE2          ;$028397 |
    JSR.W CODE_FN_029846          ;$02839A |
    JSR.W CODE_FN_029AA0          ;$02839D |
    JSR.W CODE_FN_029B32          ;$0283A0 |
    JSR.W CODE_FN_02991A          ;$0283A3 |
    JSR.W CODE_FN_029939          ;$0283A6 |
    JSR.W CODE_FN_029816          ;$0283A9 |
    JSR.W CODE_FN_029722          ;$0283AC |
    JMP.W CODE_JP_028DA5          ;$0283AF |
    LDA.W #$0038                  ;$0283B2 |
    JSL.L PlaySFX                 ;$0283B5 |
    LDY.B $39                     ;$0283B9 |
    LDA.W #$015E                  ;$0283BB |
    STA.W Obj_Pose,Y              ;$0283BE |
    LDA.W #$83C7                  ;$0283C1 |
    STA.W Obj_TickCallbackAddr,Y  ;$0283C4 |
    LDX.W #$0006                  ;$0283C7 |
    LDY.W #$0004                  ;$0283CA |
    JSL.L CODE_FL_03ADD1          ;$0283CD |
    JSL.L CODE_FL_03B3F0          ;$0283D1 |
    JSR.W CODE_FN_029846          ;$0283D5 |
    JSR.W CODE_FN_029A4A          ;$0283D8 |
    JSR.W CODE_FN_029B32          ;$0283DB |
    JSR.W CODE_FN_029939          ;$0283DE |
    JSR.W CODE_FN_029722          ;$0283E1 |
    JMP.W CODE_JP_028DA5          ;$0283E4 |

CODE_JP_0283E7:
    LDA.W #$002D                  ;$0283E7 |
    JSL.L PlaySFX                 ;$0283EA |
    LDY.B $39                     ;$0283EE |
    LDA.W #$F300                  ;$0283F0 |
    STA.W Obj_YSpeed,Y            ;$0283F3 |
    LDA.W AbilityTable,Y          ;$0283F6 |
    CMP.W #$000B                  ;$0283F9 |
    BNE CODE_028406               ;$0283FC |
    LDA.W $7509,Y                 ;$0283FE |
    BEQ CODE_028406               ;$028401 |
    JMP.W CODE_JP_02D3B4          ;$028403 |

CODE_028406:
    LDX.W #$000E                  ;$028406 |
    JSL.L CODE_FL_038DBA          ;$028409 |
    LDA.W #$0020                  ;$02840D |
    JSL.L CODE_FL_0581A9          ;$028410 |
    LDA.W #$0001                  ;$028414 |
    STA.W $7545,Y                 ;$028417 |
    LDX.W $748D,Y                 ;$02841A |
    JMP.W (DATA8_028420,X)        ;$02841D |

DATA8_028420:
    db $30,$84,$7C,$84,$2D,$84,$2A,$84;$028420 |
    db $2A,$84,$4C,$B3,$8C,$4C,$37,$91;$028428 |
    LDA.W #$0B14                  ;$028430 |
    LDX.W #$00C4                  ;$028433 |
    JSL.L SetScriptPointer        ;$028436 |
    LDA.W #$8440                  ;$02843A |
    STA.W Obj_TickCallbackAddr,Y  ;$02843D |
    JSL.L AS_BeginAltInterpreter  ;$028440 |
    BCS CODE_028473               ;$028444 |
    JSR.W CODE_FN_0297A3          ;$028446 |
    LDX.W #$000A                  ;$028449 |
    LDY.W #$0004                  ;$02844C |
    JSL.L CODE_FL_03ADE4          ;$02844F |
    JSL.L CODE_FL_03B680          ;$028453 |
    BNE CODE_028479               ;$028457 |
    BCS CODE_028470               ;$028459 |
    JSR.W CODE_FN_029BE2          ;$02845B |
    JSR.W CODE_FN_029846          ;$02845E |
    JSR.W CODE_FN_029977          ;$028461 |
    JSR.W CODE_FN_029AA0          ;$028464 |
    JSR.W CODE_FN_029B32          ;$028467 |
    JSR.W CODE_FN_0299B5          ;$02846A |
    JMP.W CODE_JP_028DA5          ;$02846D |

CODE_028470:
    JMP.W CODE_JP_029E77          ;$028470 |

CODE_028473:
    LDA.W #$0014                  ;$028473 |
    JMP.W CODE_JP_028661          ;$028476 |

CODE_028479:
    JMP.W CODE_JP_029E51          ;$028479 |
    LDA.W #$0B25                  ;$02847C |
    LDX.W #$00C4                  ;$02847F |
    JSL.L SetScriptPointer        ;$028482 |
    LDA.W #$848C                  ;$028486 |
    STA.W Obj_TickCallbackAddr,Y  ;$028489 |
    JSL.L AS_BeginAltInterpreter  ;$02848C |
    BCS CODE_0284B4               ;$028490 |
    JSR.W CODE_FN_0297A3          ;$028492 |
    LDX.W #$000A                  ;$028495 |
    LDY.W #$0004                  ;$028498 |
    JSL.L CODE_FL_03ADE4          ;$02849B |
    JSL.L CODE_FL_03B6AB          ;$02849F |
    BNE CODE_0284B7               ;$0284A3 |
    JSR.W CODE_FN_029846          ;$0284A5 |
    JSR.W CODE_FN_029977          ;$0284A8 |
    JSR.W CODE_FN_029A4A          ;$0284AB |
    JSR.W CODE_FN_029B32          ;$0284AE |
    JMP.W CODE_JP_028DA5          ;$0284B1 |

CODE_0284B4:
    JMP.W CODE_JP_02865E          ;$0284B4 |

CODE_0284B7:
    JMP.W CODE_JP_029E51          ;$0284B7 |
    LDA.W #$F300                  ;$0284BA |
    STA.W Obj_YSpeed,Y            ;$0284BD |
    LDA.W #$0200                  ;$0284C0 |
    STA.W $37A2,Y                 ;$0284C3 |
    JSL.L CODE_FL_03AC95          ;$0284C6 |
    LDA.W AbilityTable,Y          ;$0284CA |
    CMP.W #$000B                  ;$0284CD |
    BNE CODE_0284DA               ;$0284D0 |
    LDA.W $7509,Y                 ;$0284D2 |
    BEQ CODE_0284DA               ;$0284D5 |
    JMP.W CODE_JP_02D3BE          ;$0284D7 |

CODE_0284DA:
    LDA.W #$002D                  ;$0284DA |
    JSL.L PlaySFX                 ;$0284DD |
    LDY.B $39                     ;$0284E1 |
    LDX.W #$0010                  ;$0284E3 |
    JSL.L CODE_FL_038DBA          ;$0284E6 |
    LDA.W #$0020                  ;$0284EA |
    JSL.L CODE_FL_0581A9          ;$0284ED |
    LDA.W #$0001                  ;$0284F1 |
    STA.W $7545,Y                 ;$0284F4 |
    LDX.W $748D,Y                 ;$0284F7 |
    JMP.W (DATA8_0284FD,X)        ;$0284FA |

DATA8_0284FD:
    db $0D,$85,$59,$85,$0A,$85,$07,$85;$0284FD |
    db $07,$85,$4C,$B3,$8C,$4C,$37,$91;$028505 |
    LDA.W #$0B3A                  ;$02850D |
    LDX.W #$00C4                  ;$028510 |
    JSL.L SetScriptPointer        ;$028513 |
    LDA.W #$851D                  ;$028517 |
    STA.W Obj_TickCallbackAddr,Y  ;$02851A |
    JSL.L AS_BeginAltInterpreter  ;$02851D |
    BCS CODE_028550               ;$028521 |
    JSR.W CODE_FN_0297A3          ;$028523 |
    LDX.W #$000E                  ;$028526 |
    LDY.W #$0004                  ;$028529 |
    JSL.L CODE_FL_03ADE4          ;$02852C |
    JSL.L CODE_FL_03B680          ;$028530 |
    BNE CODE_028556               ;$028534 |
    BCS CODE_02854D               ;$028536 |
    JSR.W CODE_FN_029BE2          ;$028538 |
    JSR.W CODE_FN_029846          ;$02853B |
    JSR.W CODE_FN_029977          ;$02853E |
    JSR.W CODE_FN_029AA0          ;$028541 |
    JSR.W CODE_FN_029B32          ;$028544 |
    JSR.W CODE_FN_0299B5          ;$028547 |
    JMP.W CODE_JP_028DA5          ;$02854A |

CODE_02854D:
    JMP.W CODE_JP_029E77          ;$02854D |

CODE_028550:
    LDA.W #$0014                  ;$028550 |
    JMP.W CODE_JP_028661          ;$028553 |

CODE_028556:
    JMP.W CODE_JP_029E3E          ;$028556 |
    LDA.W #$0B25                  ;$028559 |
    LDX.W #$00C4                  ;$02855C |
    JSL.L SetScriptPointer        ;$02855F |
    LDA.W #$8569                  ;$028563 |
    STA.W Obj_TickCallbackAddr,Y  ;$028566 |
    JSL.L AS_BeginAltInterpreter  ;$028569 |
    BCS CODE_028591               ;$02856D |
    JSR.W CODE_FN_0297A3          ;$02856F |
    LDX.W #$000E                  ;$028572 |
    LDY.W #$0004                  ;$028575 |
    JSL.L CODE_FL_03ADE4          ;$028578 |
    JSL.L CODE_FL_03B6AB          ;$02857C |
    BNE CODE_028594               ;$028580 |
    JSR.W CODE_FN_029846          ;$028582 |
    JSR.W CODE_FN_029977          ;$028585 |
    JSR.W CODE_FN_029A4A          ;$028588 |
    JSR.W CODE_FN_029B32          ;$02858B |
    JMP.W CODE_JP_028DA5          ;$02858E |

CODE_028591:
    JMP.W CODE_JP_02865E          ;$028591 |

CODE_028594:
    JMP.W CODE_JP_029E3E          ;$028594 |
    LDX.W #$001C                  ;$028597 |
    JSL.L CODE_FL_038DBA          ;$02859A |
    LDA.W #$F940                  ;$02859E |
    STA.W Obj_YSpeed,Y            ;$0285A1 |
    LDA.W #$0020                  ;$0285A4 |
    JSL.L CODE_FL_0581A9          ;$0285A7 |
    LDA.W #$0601                  ;$0285AB |
    STA.W $74E9,Y                 ;$0285AE |
    LDX.W $748D,Y                 ;$0285B1 |
    LDA.L DATA8_0285BE,X          ;$0285B4 |
    STA.W Obj_TickCallbackAddr,Y  ;$0285B8 |
    JMP.W (DATA8_0285BE,X)        ;$0285BB |

DATA8_0285BE:
    db $CE,$85,$01,$86,$C8,$85,$CB,$85;$0285BE |
    db $CB,$85,$4C,$37,$91,$4C,$B3,$8C;$0285C6 |
    LDA.W #$001C                  ;$0285CE |
    STA.W Obj_Pose,Y              ;$0285D1 |
    LDA.W #$85DA                  ;$0285D4 |
    STA.W Obj_TickCallbackAddr,Y  ;$0285D7 |

CODE_JP_0285DA:
    LDA.W Obj_YSpeed,Y            ;$0285DA |
    BPL CODE_0285FB               ;$0285DD |
    LDX.W #$000A                  ;$0285DF |
    LDY.W #$0004                  ;$0285E2 |
    JSL.L CODE_FL_03ADD1          ;$0285E5 |
    JSL.L CODE_FL_03B680          ;$0285E9 |
    BNE CODE_0285FE               ;$0285ED |
    BCS CODE_0285F8               ;$0285EF |
    JSL.L CODE_FL_03C001          ;$0285F1 |
    JMP.W CODE_JP_028DA5          ;$0285F5 |

CODE_0285F8:
    JMP.W CODE_JP_029E77          ;$0285F8 |

CODE_0285FB:
    JMP.W CODE_JP_028658          ;$0285FB |

CODE_0285FE:
    JMP.W CODE_JP_029E51          ;$0285FE |
    LDA.W #$015A                  ;$028601 |
    STA.W Obj_Pose,Y              ;$028604 |
    LDA.W #$85DA                  ;$028607 |
    STA.W Obj_TickCallbackAddr,Y  ;$02860A |
    JMP.W CODE_JP_0285DA          ;$02860D |
    LDA.W #$0002                  ;$028610 |
    LDX.W $36EA,Y                 ;$028613 |
    BEQ CODE_02861F               ;$028616 |
    JSL.L CODE_FL_03C091          ;$028618 |
    LDA.W #$0008                  ;$02861C |

CODE_02861F:
    STA.W $74E5,Y                 ;$02861F |
    LDX.W #$001E                  ;$028622 |
    JSL.L CODE_FL_038E9A          ;$028625 |
    LDA.W #$004E                  ;$028629 |
    STA.W Obj_Pose,Y              ;$02862C |
    LDX.W #$002B                  ;$02862F |
    JSL.L CODE_FL_009AEB          ;$028632 |
    LDA.W #$863C                  ;$028636 |
    STA.W Obj_TickCallbackAddr,Y  ;$028639 |
    TYX                           ;$02863C |
    DEC.W $74E5,X                 ;$02863D |
    BEQ CODE_028645               ;$028640 |
    JMP.W CODE_JP_028DA5          ;$028642 |

CODE_028645:
    LDA.W $7505,Y                 ;$028645 |
    AND.W #$FFFE                  ;$028648 |
    STA.W $7505,Y                 ;$02864B |
    LDA.W #$0002                  ;$02864E |
    STA.W $74A9,Y                 ;$028651 |
    JML.L CODE_JL_03BEB8          ;$028654 |

CODE_JP_028658:
    JSL.L CODE_FL_03C28A          ;$028658 |
    BCS CODE_JP_028661            ;$02865C |

CODE_JP_02865E:
    LDA.W #$001D                  ;$02865E |

CODE_JP_028661:
    STA.W Obj_VAR2,Y              ;$028661 |
    LDA.W AbilityTable,Y          ;$028664 |
    CMP.W #$000B                  ;$028667 |
    BNE CODE_028674               ;$02866A |
    LDA.W $7509,Y                 ;$02866C |
    BEQ CODE_028674               ;$02866F |
    JMP.W CODE_JP_02D3C8          ;$028671 |

CODE_028674:
    LDX.W #$0012                  ;$028674 |
    JSL.L CODE_FL_038DBA          ;$028677 |
    LDX.W $748D,Y                 ;$02867B |
    LDA.L DATA8_028699,X          ;$02867E |
    STA.W Obj_Pose,Y              ;$028682 |
    LDA.L DATA8_02868F,X          ;$028685 |
    STA.W Obj_TickCallbackAddr,Y  ;$028689 |
    JMP.W (DATA8_02868F,X)        ;$02868C |

DATA8_02868F:
    db $A9,$86,$18,$87,$A3,$86,$A6,$86;$02868F |
    db $A6,$86                    ;$028697 |

DATA8_028699:
    db $1E,$00,$62,$01,$00,$00,$00,$00;$028699 |
    db $00,$00                    ;$0286A1 |
    JMP.W CODE_JP_029137          ;$0286A3 |
    JMP.W CODE_JP_028CB3          ;$0286A6 |
    TYX                           ;$0286A9 |
    DEC.W Obj_VAR2,X              ;$0286AA |
    BNE CODE_0286C2               ;$0286AD |
    DEC.W Obj_VAR2,X              ;$0286AF |
    STZ.W $7543,X                 ;$0286B2 |
    LDA.W #$002C                  ;$0286B5 |
    JSL.L CODE_FL_0581A9          ;$0286B8 |
    LDA.W #$006E                  ;$0286BC |
    STA.W Obj_Pose,Y              ;$0286BF |

CODE_0286C2:
    JSR.W CODE_FN_0297A3          ;$0286C2 |
    LDX.W #$000A                  ;$0286C5 |
    LDY.W #$0004                  ;$0286C8 |
    JSL.L CODE_FL_03ADE4          ;$0286CB |
    JSL.L CODE_FL_03B680          ;$0286CF |
    BEQ CODE_0286DF               ;$0286D3 |
    BPL CODE_0286FC               ;$0286D5 |
    BCS CODE_0286F9               ;$0286D7 |
    LDA.W $767B,Y                 ;$0286D9 |
    STA.W Obj_YSpeed,Y            ;$0286DC |

CODE_0286DF:
    BCS CODE_0286F9               ;$0286DF |
    JSR.W CODE_FN_029BE2          ;$0286E1 |
    JSR.W CODE_FN_029846          ;$0286E4 |
    JSR.W CODE_FN_029977          ;$0286E7 |
    JSR.W CODE_FN_029AA0          ;$0286EA |
    JSR.W CODE_FN_029B32          ;$0286ED |
    JSR.W CODE_FN_0299B5          ;$0286F0 |
    JSR.W CODE_FN_0297FD          ;$0286F3 |
    JMP.W CODE_JP_028DA5          ;$0286F6 |

CODE_0286F9:
    JMP.W CODE_JP_029E77          ;$0286F9 |

CODE_0286FC:
    LDA.W #$004F                  ;$0286FC |
    LDX.W Obj_VAR2,Y              ;$0286FF |
    BPL CODE_028707               ;$028702 |
    LDA.W #$0045                  ;$028704 |

CODE_028707:
    JSL.L PlaySFX                 ;$028707 |
    LDY.B $39                     ;$02870B |
    LDA.W $7541,Y                 ;$02870D |
    BEQ CODE_028715               ;$028710 |
    JMP.W CODE_JP_029E40          ;$028712 |

CODE_028715:
    JMP.W CODE_JP_029E53          ;$028715 |
    JSR.W CODE_FN_0297A3          ;$028718 |
    LDX.W #$000A                  ;$02871B |
    LDY.W #$0004                  ;$02871E |
    JSL.L CODE_FL_03ADE4          ;$028721 |
    JSL.L CODE_FL_03B6AB          ;$028725 |
    BEQ CODE_028733               ;$028729 |
    BPL CODE_028742               ;$02872B |
    LDA.W $767B,Y                 ;$02872D |
    STA.W Obj_YSpeed,Y            ;$028730 |

CODE_028733:
    JSR.W CODE_FN_029846          ;$028733 |
    JSR.W CODE_FN_029977          ;$028736 |
    JSR.W CODE_FN_029A4A          ;$028739 |
    JSR.W CODE_FN_029B32          ;$02873C |
    JMP.W CODE_JP_028DA5          ;$02873F |

CODE_028742:
    LDA.W #$004F                  ;$028742 |
    JSL.L PlaySFX                 ;$028745 |
    LDY.B $39                     ;$028749 |
    LDA.W $7541,Y                 ;$02874B |
    BEQ CODE_028753               ;$02874E |
    JMP.W CODE_JP_029E40          ;$028750 |

CODE_028753:
    JMP.W CODE_JP_029E53          ;$028753 |

DATA8_028756:
    db $00,$00,$00,$40,$00,$C0    ;$028756 |
    LDX.W #$0014                  ;$02875C |
    JSL.L CODE_FL_038DBA          ;$02875F |
    LDA.W #$002A                  ;$028763 |
    STA.W Obj_Pose,Y              ;$028766 |
    LDA.W #$0008                  ;$028769 |
    STA.W Obj_VAR2,Y              ;$02876C |
    LDX.W $76C7,Y                 ;$02876F |
    LDA.L DATA8_028756,X          ;$028772 |
    BNE CODE_02877B               ;$028776 |
    LDA.W Obj_VAR1,Y              ;$028778 |

CODE_02877B:
    STA.W $36FA,Y                 ;$02877B |
    LDA.W #$8784                  ;$02877E |
    STA.W Obj_TickCallbackAddr,Y  ;$028781 |
    TYX                           ;$028784 |
    DEC.W Obj_VAR2,X              ;$028785 |
    BEQ CODE_028791               ;$028788 |
    JSL.L CODE_FL_03B6AB          ;$02878A |
    JMP.W CODE_JP_028DA5          ;$02878E |

CODE_028791:
    LDA.W #$002C                  ;$028791 |
    STA.W Obj_Pose,Y              ;$028794 |
    LDA.W #$F300                  ;$028797 |
    STA.W Obj_YSpeed,Y            ;$02879A |
    LDA.W #$0200                  ;$02879D |
    STA.W $37A2,Y                 ;$0287A0 |
    JSL.L CODE_FL_03ACA8          ;$0287A3 |
    LDA.W #$87B6                  ;$0287A7 |
    STA.W Obj_TickCallbackAddr,Y  ;$0287AA |
    LDA.W #$002D                  ;$0287AD |
    JSL.L PlaySFX                 ;$0287B0 |
    LDY.B $39                     ;$0287B4 |
    LDA.W Obj_YSpeed,Y            ;$0287B6 |
    BPL CODE_0287DD               ;$0287B9 |
    LDA.W $36FA,Y                 ;$0287BB |
    PHA                           ;$0287BE |
    LDX.W #$000A                  ;$0287BF |
    LDY.W #$0004                  ;$0287C2 |
    JSL.L CODE_FL_03ADE4          ;$0287C5 |
    PLA                           ;$0287C9 |
    STA.W $36FA,Y                 ;$0287CA |
    JSL.L CODE_FL_03B6F4          ;$0287CD |
    JSR.W CODE_FN_029846          ;$0287D1 |
    JSR.W CODE_FN_029AA0          ;$0287D4 |
    JSR.W CODE_FN_029B32          ;$0287D7 |
    JMP.W CODE_JP_028DA5          ;$0287DA |

CODE_0287DD:
    JMP.W CODE_JP_02865E          ;$0287DD |
    LDX.W #$0016                  ;$0287E0 |
    JSL.L CODE_FL_038DBA          ;$0287E3 |
    LDA.W #$002A                  ;$0287E7 |
    STA.W Obj_Pose,Y              ;$0287EA |
    LDA.W #$87F3                  ;$0287ED |
    STA.W Obj_TickCallbackAddr,Y  ;$0287F0 |
    JSL.L CODE_FL_03C5C0          ;$0287F3 |
    JSL.L CODE_FL_03A4A4          ;$0287F7 |
    JSL.L CODE_FL_03B6AB          ;$0287FB |
    BCC CODE_028818               ;$0287FF |
    JSR.W CODE_FN_029846          ;$028801 |
    JSR.W CODE_FN_029AA0          ;$028804 |
    JSR.W CODE_FN_029B32          ;$028807 |
    JSL.L CODE_FL_03B731          ;$02880A |
    BCC CODE_028818               ;$02880E |
    CPX.W #$0000                  ;$028810 |
    BEQ CODE_02881B               ;$028813 |
    JMP.W CODE_JP_028DA5          ;$028815 |

CODE_028818:
    JMP.W CODE_JP_029E98          ;$028818 |

CODE_02881B:
    LDA.W #$875C                  ;$02881B |
    STA.W Obj_TickCallbackAddr,Y  ;$02881E |
    JMP.W CODE_JP_028DD9          ;$028821 |

CODE_JP_028824:
    JSL.L CODE_FL_028E7C          ;$028824 |
    LDY.B $39                     ;$028828 |
    LDA.W Obj_TickCallbackAddr,Y  ;$02882A |
    CMP.W #$A665                  ;$02882D |
    BNE CODE_028835               ;$028830 |
    JMP.W CODE_JP_02A665          ;$028832 |

CODE_028835:
    LDA.W $753D,Y                 ;$028835 |
    CMP.W #$FFFF                  ;$028838 |
    BNE CODE_028840               ;$02883B |
    JMP.W CODE_JP_0280AE          ;$02883D |

CODE_028840:
    JSL.L CODE_FL_03F398          ;$028840 |
    BCC CODE_028855               ;$028844 |
    JSL.L CODE_FL_03ACE9          ;$028846 |
    LDA.W $36EA,Y                 ;$02884A |
    BEQ CODE_028852               ;$02884D |
    JMP.W CODE_JP_0280AE          ;$02884F |

CODE_028852:
    JMP.W CODE_JP_028658          ;$028852 |

CODE_028855:
    LDX.W #$000A                  ;$028855 |
    JSL.L CODE_FL_038DBA          ;$028858 |
    LDA.W $753D,Y                 ;$02885C |
    CMP.W #$0004                  ;$02885F |
    BCC CODE_02886D               ;$028862 |
    LDA.W #$004F                  ;$028864 |
    JSL.L PlaySFX                 ;$028867 |
    LDY.B $39                     ;$02886B |

CODE_02886D:
    LDX.W $748D,Y                 ;$02886D |
    JMP.W (DATA8_028873,X)        ;$028870 |

DATA8_028873:
    db $80,$88,$B1,$88,$D9,$88,$7D,$88;$028873 |
    db $7D,$88,$4C,$AE,$80        ;$02887B |
    JSL.L CODE_FL_03C0B2          ;$028880 |
    LDX.W $753D,Y                 ;$028884 |
    LDA.L DATA8_0288A1,X          ;$028887 |
    STA.W Obj_Pose,Y              ;$02888B |
    LDA.L DATA8_0288A9,X          ;$02888E |
    STA.W Obj_TickCallbackAddr,Y  ;$028892 |
    CPX.W #$0004                  ;$028895 |
    BCC CODE_02889E               ;$028898 |
    JSL.L CODE_FL_03ACE9          ;$02889A |

CODE_02889E:
    JMP.W (DATA8_0288A9,X)        ;$02889E |

DATA8_0288A1:
    db $4E,$00,$52,$00,$58,$00,$56,$00;$0288A1 |

DATA8_0288A9:
    db $13,$89,$6D,$89,$8D,$89,$8D,$89;$0288A9 |
    JSL.L CODE_FL_03C0B2          ;$0288B1 |
    LDA.W #$0152                  ;$0288B5 |
    STA.W Obj_Pose,Y              ;$0288B8 |
    LDX.W $753D,Y                 ;$0288BB |
    LDA.L DATA8_0288D1,X          ;$0288BE |
    STA.W Obj_TickCallbackAddr,Y  ;$0288C2 |
    CPX.W #$0004                  ;$0288C5 |
    BCC CODE_0288CE               ;$0288C8 |
    JSL.L CODE_FL_03ACE9          ;$0288CA |

CODE_0288CE:
    JMP.W (DATA8_0288D1,X)        ;$0288CE |

DATA8_0288D1:
    db $45,$89,$6D,$89,$8D,$89,$8D,$89;$0288D1 |
    JSL.L CODE_FL_03C0B2          ;$0288D9 |
    LDA.W #$00CA                  ;$0288DD |
    STA.W Obj_Pose,Y              ;$0288E0 |
    LDX.W $753F,Y                 ;$0288E3 |
    LDA.L CODE_0288F9,X           ;$0288E6 |
    STA.W Obj_TickCallbackAddr,Y  ;$0288EA |
    CPX.W #$0004                  ;$0288ED |
    BCC CODE_0288F6               ;$0288F0 |
    JSL.L CODE_FL_03ACE9          ;$0288F2 |

CODE_0288F6:
    JMP.W (CODE_0288F9,X)         ;$0288F6 |

CODE_0288F9:
    LDY.W $0193                   ;$0288F9 |
    BIT.W #$8901                  ;$0288FC |
    ORA.B ($89,X)                 ;$0288FF |
    TYX                           ;$028901 |
    DEC.W Obj_VAR2,X              ;$028902 |
    BMI CODE_02890A               ;$028905 |
    JMP.W CODE_JP_028DA5          ;$028907 |

CODE_02890A:
    LDA.W #$9137                  ;$02890A |
    STA.W Obj_TickCallbackAddr,Y  ;$02890D |
    JMP.W CODE_JP_028DD9          ;$028910 |
    LDX.W #$09A4                  ;$028913 |
    JSL.L CODE_FL_03954E          ;$028916 |
    LDX.W #$0002                  ;$02891A |
    LDA.W $368E,Y                 ;$02891D |
    AND.W P2_CurrentXDirectionalInput,Y;$028920 |
    BNE CODE_028928               ;$028923 |
    LDX.W #$0008                  ;$028925 |

CODE_028928:
    LDY.W #$0004                  ;$028928 |
    JSL.L CODE_FL_03AD9E          ;$02892B |
    JSL.L CODE_FL_03B3F0          ;$02892F |
    JSR.W CODE_FN_029846          ;$028933 |
    JSR.W CODE_FN_02991A          ;$028936 |
    JSR.W CODE_FN_029939          ;$028939 |
    JSR.W CODE_FN_029816          ;$02893C |
    JSR.W CODE_FN_02976F          ;$02893F |
    JMP.W CODE_JP_028DA5          ;$028942 |
    LDX.W #$0002                  ;$028945 |
    LDA.W $368E,Y                 ;$028948 |
    AND.W P2_CurrentXDirectionalInput,Y;$02894B |
    BNE CODE_028953               ;$02894E |
    LDX.W #$0008                  ;$028950 |

CODE_028953:
    LDY.W #$0004                  ;$028953 |
    JSL.L CODE_FL_03AD9E          ;$028956 |
    JSL.L CODE_FL_03B3F0          ;$02895A |
    JSR.W CODE_FN_029846          ;$02895E |
    JSR.W CODE_FN_029A4A          ;$028961 |
    JSR.W CODE_FN_029939          ;$028964 |
    JSR.W CODE_FN_02976F          ;$028967 |
    JMP.W CODE_JP_028DA5          ;$02896A |
    TYX                           ;$02896D |
    STZ.W $74BD,X                 ;$02896E |
    DEC.W Obj_VAR2,X              ;$028971 |
    BMI CODE_02898A               ;$028974 |
    LDX.W #$000A                  ;$028976 |
    LDY.W #$0000                  ;$028979 |
    JSL.L CODE_FL_03ADD1          ;$02897C |
    JSL.L CODE_FL_03B6F4          ;$028980 |
    JSR.W CODE_FN_029846          ;$028984 |
    JMP.W CODE_JP_028DA5          ;$028987 |

CODE_02898A:
    JMP.W CODE_JP_029ED4          ;$02898A |
    TYX                           ;$02898D |
    DEC.W Obj_VAR2,X              ;$02898E |
    BMI CODE_0289A7               ;$028991 |
    LDX.W #$0000                  ;$028993 |
    LDY.W #$0004                  ;$028996 |
    JSL.L CODE_FL_03ADE4          ;$028999 |
    JSL.L CODE_FL_03B414          ;$02899D |
    JSR.W CODE_FN_029846          ;$0289A1 |
    JMP.W CODE_JP_028DA5          ;$0289A4 |

CODE_0289A7:
    JMP.W CODE_JP_029ED4          ;$0289A7 |
    LDX.W #$000C                  ;$0289AA |
    JSL.L CODE_FL_038DBA          ;$0289AD |
    LDA.W #$0022                  ;$0289B1 |
    STA.W Obj_Pose,Y              ;$0289B4 |
    LDA.W #$89BD                  ;$0289B7 |
    STA.W Obj_TickCallbackAddr,Y  ;$0289BA |
    LDA.W $368E,Y                 ;$0289BD |
    AND.W #$0C00                  ;$0289C0 |
    XBA                           ;$0289C3 |
    LSR A                         ;$0289C4 |
    TAX                           ;$0289C5 |
    JSR.W (DATA8_0289D5,X)        ;$0289C6 |
    JSR.W CODE_FN_029939          ;$0289C9 |
    JSR.W CODE_FN_029AA0          ;$0289CC |
    JSR.W CODE_FN_029B32          ;$0289CF |
    JMP.W CODE_JP_028DA5          ;$0289D2 |

DATA8_0289D5:
    db $DB,$89,$09,$8A,$32,$8A    ;$0289D5 |
    LDA.W $368E,Y                 ;$0289DB |
    AND.W #$0300                  ;$0289DE |
    BEQ CODE_0289ED               ;$0289E1 |
    TAX                           ;$0289E3 |
    LDA.W #$0008                  ;$0289E4 |
    JSL.L CODE_FL_03EC17          ;$0289E7 |
    BCS CODE_0289F8               ;$0289EB |

CODE_0289ED:
    LDA.W #$0000                  ;$0289ED |
    STA.W Obj_YSpeed,Y            ;$0289F0 |
    JSL.L CODE_FL_028A69          ;$0289F3 |
    RTS                           ;$0289F7 |

CODE_0289F8:
    PLA                           ;$0289F8 |
    TYX                           ;$0289F9 |
    LDA.W #$0100                  ;$0289FA |
    STA.B $A2,X                   ;$0289FD |
    JSL.L CODE_FL_03AC54          ;$0289FF |
    LDA.W #$865E                  ;$028A03 |
    JMP.W CODE_JP_029655          ;$028A06 |
    LDA.W #$0380                  ;$028A09 |
    STA.W Obj_YSpeed,Y            ;$028A0C |
    JSL.L CODE_FL_03A4A4          ;$028A0F |
    JSL.L CODE_FL_03B414          ;$028A13 |
    BNE CODE_028A24               ;$028A17 |
    JSL.L CODE_FL_03F3FC          ;$028A19 |
    BCS CODE_028A2B               ;$028A1D |
    JSL.L CODE_FL_028A74          ;$028A1F |
    RTS                           ;$028A23 |

CODE_028A24:
    PLA                           ;$028A24 |
    LDA.W #$80AE                  ;$028A25 |
    JMP.W CODE_JP_029655          ;$028A28 |

CODE_028A2B:
    PLA                           ;$028A2B |
    LDA.W #$865E                  ;$028A2C |
    JMP.W CODE_JP_029655          ;$028A2F |
    LDA.W #$FD00                  ;$028A32 |
    STA.W Obj_YSpeed,Y            ;$028A35 |
    JSL.L CODE_FL_03A4A4          ;$028A38 |
    JSL.L CODE_FL_03B414          ;$028A3C |
    BNE CODE_028A4D               ;$028A40 |
    JSL.L CODE_FL_03F3FC          ;$028A42 |
    BCS CODE_028A58               ;$028A46 |
    JSL.L CODE_FL_028A86          ;$028A48 |
    RTS                           ;$028A4C |

CODE_028A4D:
    LDA.W #$0000                  ;$028A4D |
    STA.W Obj_YSpeed,Y            ;$028A50 |
    JSL.L CODE_FL_028A69          ;$028A53 |
    RTS                           ;$028A57 |

CODE_028A58:
    PLA                           ;$028A58 |
    LDX.W #$0000                  ;$028A59 |
    LDY.W #$FFF4                  ;$028A5C |
    JSL.L CODE_FL_03A6C3          ;$028A5F |
    LDA.W #$80AE                  ;$028A63 |
    JMP.W CODE_JP_029655          ;$028A66 |

CODE_FL_028A69:
    LDA.W $74CD,Y                 ;$028A69 |
    AND.W #$FF00                  ;$028A6C |
    INC A                         ;$028A6F |
    INC A                         ;$028A70 |
    STA.W $74CD,Y                 ;$028A71 |

CODE_FL_028A74:
    LDX.W #$0006                  ;$028A74 |
    LDA.W $748D,Y                 ;$028A77 |
    CMP.W #$0006                  ;$028A7A |
    BEQ CODE_028A82               ;$028A7D |
    LDX.W #$0004                  ;$028A7F |

CODE_028A82:
    JML.L CODE_JL_039683          ;$028A82 |

CODE_FL_028A86:
    LDX.W #$0006                  ;$028A86 |
    LDA.W $748D,Y                 ;$028A89 |
    CMP.W #$0006                  ;$028A8C |
    BEQ CODE_028A94               ;$028A8F |
    LDX.W #$0004                  ;$028A91 |

CODE_028A94:
    JML.L CODE_JL_039649          ;$028A94 |
    LDA.W #$0047                  ;$028A98 |
    JSL.L PlaySFX                 ;$028A9B |
    LDY.B $39                     ;$028A9F |
    LDX.W #$0034                  ;$028AA1 |
    JSL.L CODE_FL_038DBA          ;$028AA4 |
    LDA.W #$0014                  ;$028AA8 |
    JSL.L CODE_FL_0581A9          ;$028AAB |
    JSL.L CODE_FL_03ACE9          ;$028AAF |
    LDA.W #$0B93                  ;$028AB3 |
    LDX.W #$00C4                  ;$028AB6 |
    JSL.L SetScriptPointer        ;$028AB9 |
    LDA.W #$8AC3                  ;$028ABD |
    STA.W Obj_TickCallbackAddr,Y  ;$028AC0 |
    LDA.W $34C9,Y                 ;$028AC3 |
    BNE CODE_JP_028AF3            ;$028AC6 |
    JSL.L AS_BeginAltInterpreter  ;$028AC8 |
    BCS CODE_028AF0               ;$028ACC |
    LDX.W #$0000                  ;$028ACE |
    LDY.W #$0004                  ;$028AD1 |
    JSL.L CODE_FL_03ADD1          ;$028AD4 |
    JSL.L CODE_FL_03B3F0          ;$028AD8 |
    BEQ CODE_028AE5               ;$028ADC |
    JSL.L CODE_FL_03BFAC          ;$028ADE |
    JMP.W CODE_JP_028DA5          ;$028AE2 |

CODE_028AE5:
    JSL.L CODE_FL_03BD4F          ;$028AE5 |
    LDA.W #$0170                  ;$028AE9 |
    JSL.L CODE_FL_03AD56          ;$028AEC |

CODE_028AF0:
    JMP.W CODE_JP_029E98          ;$028AF0 |

CODE_JP_028AF3:
    JSL.L CODE_FL_03AD1A          ;$028AF3 |
    JSL.L CODE_FL_03ACDE          ;$028AF7 |
    JSL.L CODE_FL_058151          ;$028AFB |
    LDA.W #$00C0                  ;$028AFF |
    STA.W $37A2,Y                 ;$028B02 |
    JSL.L CODE_FL_03ACA8          ;$028B05 |
    LDA.W #$FC80                  ;$028B09 |
    STA.W Obj_YSpeed,Y            ;$028B0C |
    LDA.W #$3052                  ;$028B0F |
    LDX.W #$00C4                  ;$028B12 |
    JSL.L SetScriptPointer        ;$028B15 |
    LDA.W #$CB8D                  ;$028B19 |
    STA.W Obj_TickCallbackAddr,Y  ;$028B1C |
    JMP.W CODE_JP_02CB8D          ;$028B1F |
    LDX.W #$0044                  ;$028B22 |
    JSL.L CODE_FL_038DBA          ;$028B25 |
    LDA.W #$0072                  ;$028B29 |
    JSL.L CODE_FL_009C3C          ;$028B2C |
    LDA.W #$0CD7                  ;$028B30 |
    LDX.W #$00C4                  ;$028B33 |
    JSL.L SetScriptPointer        ;$028B36 |
    LDA.W #$8B40                  ;$028B3A |
    STA.W Obj_TickCallbackAddr,Y  ;$028B3D |
    JSL.L AS_BeginAltInterpreter  ;$028B40 |
    BCS CODE_028B4D               ;$028B44 |
    JSL.L CODE_FL_03A4A4          ;$028B46 |
    JMP.W CODE_JP_028DD9          ;$028B4A |

CODE_028B4D:
    JSL.L CODE_FL_00A34C          ;$028B4D |
    JMP.W CODE_JP_029ED4          ;$028B51 |
    LDX.W $748D,Y                 ;$028B54 |
    LDA.L DATA8_028B5F,X          ;$028B57 |
    STA.W Obj_Pose,Y              ;$028B5B |
    RTL                           ;$028B5E |

DATA8_028B5F:
    db $44,$00,$46,$01,$46,$01,$96,$00;$028B5F |
    db $46,$01                    ;$028B67 |
    LDX.W #$0046                  ;$028B69 |
    JSL.L CODE_FL_038DBA          ;$028B6C |
    LDA.W #$0E6B                  ;$028B70 |
    LDX.W #$00C4                  ;$028B73 |
    JSL.L SetScriptPointer        ;$028B76 |
    LDA.W #$8B80                  ;$028B7A |
    STA.W Obj_TickCallbackAddr,Y  ;$028B7D |
    LDA.W Obj_VAR2,Y              ;$028B80 |
    BPL CODE_028B93               ;$028B83 |
    LDA.W Obj_VAR5,Y              ;$028B85 |
    CMP.W #$003C                  ;$028B88 |
    BEQ CODE_028B93               ;$028B8B |
    LDA.W #$0001                  ;$028B8D |
    STA.W Obj_VAR2,Y              ;$028B90 |

CODE_028B93:
    JSL.L AS_BeginAltInterpreter  ;$028B93 |
    BCS CODE_028BCC               ;$028B97 |
    LDA.W Obj_VAR2,Y              ;$028B99 |
    BMI CODE_028BC9               ;$028B9C |
    BNE CODE_028BBA               ;$028B9E |
    LDA.W #$0046                  ;$028BA0 |
    JSL.L PlaySFX                 ;$028BA3 |
    LDY.B $39                     ;$028BA7 |
    JSL.L CODE_FL_03C52E          ;$028BA9 |
    JSL.L CODE_FL_029C71          ;$028BAD |
    LDX.W #$0218                  ;$028BB1 |
    JSL.L CODE_FL_03D8EC          ;$028BB4 |
    BRA CODE_028BC9               ;$028BB8 |

CODE_028BBA:
    JSR.W CODE_FN_029C2C          ;$028BBA |
    BCC CODE_028BC9               ;$028BBD |
    LDA.W #$0E73                  ;$028BBF |
    LDX.W #$00C4                  ;$028BC2 |
    JSL.L SetScriptPointer        ;$028BC5 |

CODE_028BC9:
    JMP.W CODE_JP_028DD9          ;$028BC9 |

CODE_028BCC:
    LDA.W #$0000                  ;$028BCC |
    STA.W Obj_VAR0,Y              ;$028BCF |
    JMP.W CODE_JP_02A3F4          ;$028BD2 |
    LDA.W AbilityTable,Y          ;$028BD5 |
    CMP.W #$0015                  ;$028BD8 |
    BNE CODE_028BE4               ;$028BDB |
    LDA.W #$0000                  ;$028BDD |
    JSL.L CODE_FL_029C71          ;$028BE0 |

CODE_028BE4:
    LDX.W #$0020                  ;$028BE4 |
    JSL.L CODE_FL_038DBA          ;$028BE7 |
    JSL.L CODE_FL_03D734          ;$028BEB |
    LDA.W #$8E6A                  ;$028BEF |
    JSL.L CODE_FL_059AF2          ;$028BF2 |
    LDA.W #$003F                  ;$028BF6 |
    JSL.L PlaySFX                 ;$028BF9 |
    LDY.B $39                     ;$028BFD |
    LDX.W $748D,Y                 ;$028BFF |
    JMP.W (DATA8_028C05,X)        ;$028C02 |

DATA8_028C05:
    db $09,$8C,$28,$8C            ;$028C05 |
    LDA.W #$0006                  ;$028C09 |
    STA.W $748D,Y                 ;$028C0C |
    LDA.W #$00A0                  ;$028C0F |
    STA.W Obj_Pose,Y              ;$028C12 |
    LDA.W #$8C1B                  ;$028C15 |
    STA.W Obj_TickCallbackAddr,Y  ;$028C18 |
    LDX.W #$0018                  ;$028C1B |
    LDY.W #$0024                  ;$028C1E |
    JSL.L CODE_FL_03ADD1          ;$028C21 |
    JMP.W CODE_JP_028C44          ;$028C25 |
    LDA.W #$0008                  ;$028C28 |
    STA.W $748D,Y                 ;$028C2B |
    LDA.W #$0162                  ;$028C2E |
    STA.W Obj_Pose,Y              ;$028C31 |
    LDA.W #$8C3A                  ;$028C34 |
    STA.W Obj_TickCallbackAddr,Y  ;$028C37 |
    LDX.W #$0018                  ;$028C3A |
    LDY.W #$001E                  ;$028C3D |
    JSL.L CODE_FL_03ADD1          ;$028C40 |

CODE_JP_028C44:
    JSL.L CODE_FL_03B414          ;$028C44 |
    BNE CODE_028C53               ;$028C48 |
    TYX                           ;$028C4A |
    DEC.W Obj_VAR4,X              ;$028C4B |
    BMI CODE_028C53               ;$028C4E |
    JMP.W CODE_JP_028DA5          ;$028C50 |

CODE_028C53:
    LDA.W #$8CB3                  ;$028C53 |
    STA.W Obj_TickCallbackAddr,Y  ;$028C56 |
    JMP.W CODE_JP_028DD9          ;$028C59 |
    LDX.W #$0022                  ;$028C5C |
    JSL.L CODE_FL_038DBA          ;$028C5F |
    LDA.W #$0000                  ;$028C63 |
    LDX.W $748D,Y                 ;$028C66 |
    CPX.W #$0006                  ;$028C69 |
    BEQ CODE_028C71               ;$028C6C |
    LDA.W #$0002                  ;$028C6E |

CODE_028C71:
    STA.W $748D,Y                 ;$028C71 |
    JSL.L CODE_FL_03D74E          ;$028C74 |
    JSL.L CODE_FL_059AE3          ;$028C78 |
    JSL.L CODE_FL_03973E          ;$028C7C |
    JSL.L CODE_FL_03EB98          ;$028C80 |
    LDA.W #$002D                  ;$028C84 |
    JSL.L PlaySFX                 ;$028C87 |
    LDY.B $39                     ;$028C8B |
    JSL.L CODE_FL_03EB98          ;$028C8D |
    LDA.W $7441,Y                 ;$028C91 |
    BNE CODE_028CAB               ;$028C94 |
    LDA.W $7439,Y                 ;$028C96 |
    BEQ CODE_028CAB               ;$028C99 |
    LDA.W $743D,Y                 ;$028C9B |
    BNE CODE_028CAB               ;$028C9E |
    LDA.W Obj_YSpeed,Y            ;$028CA0 |
    CMP.W #$0100                  ;$028CA3 |
    BPL CODE_028CB0               ;$028CA6 |

CODE_028CA8:
    JMP.W CODE_JP_0283E7          ;$028CA8 |

CODE_028CAB:
    LDA.W Obj_YSpeed,Y            ;$028CAB |
    BMI CODE_028CA8               ;$028CAE |

CODE_028CB0:
    JMP.W CODE_JP_02865E          ;$028CB0 |

CODE_JP_028CB3:
    LDX.W #$0024                  ;$028CB3 |
    JSL.L CODE_FL_038DBA          ;$028CB6 |
    LDA.W $748D,Y                 ;$028CBA |
    CMP.W #$0008                  ;$028CBD |
    BNE CODE_028CCB               ;$028CC0 |
    LDA.W #$8D09                  ;$028CC2 |
    STA.W Obj_TickCallbackAddr,Y  ;$028CC5 |
    JMP.W CODE_JP_028D09          ;$028CC8 |

CODE_028CCB:
    LDA.W #$8E6A                  ;$028CCB |
    JSL.L CODE_FL_059AF2          ;$028CCE |
    LDY.B $39                     ;$028CD2 |
    LDA.W #$8CDD                  ;$028CD4 |
    STA.W Obj_TickCallbackAddr,Y  ;$028CD7 |
    JMP.W CODE_JP_028CDD          ;$028CDA |

CODE_JP_028CDD:
    LDX.W #$0016                  ;$028CDD |
    JSL.L CODE_FL_03AE85          ;$028CE0 |
    LDX.W #$0020                  ;$028CE4 |
    LDA.W #$0024                  ;$028CE7 |
    LDY.W #$FEB0                  ;$028CEA |
    JSL.L CODE_FL_03B2B1          ;$028CED |
    JSL.L CODE_FL_03A4A4          ;$028CF1 |
    JSR.W CODE_FN_0297A3          ;$028CF5 |
    JSL.L CODE_FL_03B414          ;$028CF8 |
    JSL.L CODE_FL_039D08          ;$028CFC |
    JSR.W CODE_FN_029BE2          ;$028D00 |
    JSR.W CODE_FN_029846          ;$028D03 |
    JMP.W CODE_JP_028DA5          ;$028D06 |

CODE_JP_028D09:
    LDX.W #$0016                  ;$028D09 |
    JSL.L CODE_FL_03AE85          ;$028D0C |
    LDX.W #$0022                  ;$028D10 |
    LDA.W #$001E                  ;$028D13 |
    LDY.W #$FEB0                  ;$028D16 |
    JSL.L CODE_FL_03B2B1          ;$028D19 |
    JSL.L CODE_FL_03A4A4          ;$028D1D |
    JSR.W CODE_FN_0297A3          ;$028D21 |
    JSL.L CODE_FL_03B414          ;$028D24 |
    JSL.L CODE_FL_039D78          ;$028D28 |
    JSR.W CODE_FN_029846          ;$028D2C |
    JMP.W CODE_JP_028DA5          ;$028D2F |
    LDX.W #$003C                  ;$028D32 |
    JSL.L CODE_FL_038DBA          ;$028D35 |
    JSL.L CODE_FL_00A331          ;$028D39 |
    JSL.L CODE_FL_05998A          ;$028D3D |
    LDY.B $39                     ;$028D41 |
    LDA.W #$C000                  ;$028D43 |
    LDX.W $36D2,Y                 ;$028D46 |
    BPL CODE_028D4E               ;$028D49 |
    LDA.W #$4000                  ;$028D4B |

CODE_028D4E:
    STA.W $36FA,Y                 ;$028D4E |
    LDA.W Shooting_State          ;$028D51 |
    BNE CODE_028D94               ;$028D54 |
    LDX.W $748D,Y                 ;$028D56 |
    LDA.L DATA8_028D9B,X          ;$028D59 |
    LDX.W #$00C4                  ;$028D5D |
    JSL.L SetScriptPointer        ;$028D60 |
    JSL.L CODE_FL_0191C3          ;$028D64 |
    LDY.B $39                     ;$028D68 |
    LDA.W #$8D70                  ;$028D6A |
    STA.W Obj_TickCallbackAddr,Y  ;$028D6D |
    JSL.L AS_BeginAltInterpreter  ;$028D70 |
    BCS CODE_028D94               ;$028D74 |
    LDA.W Obj_VAR2,Y              ;$028D76 |
    BEQ CODE_028D91               ;$028D79 |
    TYX                           ;$028D7B |
    LDA.W $36D2,X                 ;$028D7C |
    BEQ CODE_028D91               ;$028D7F |
    BPL CODE_028D8B               ;$028D81 |
    INC.W Obj_XPosition,X         ;$028D83 |
    INC.W $36D2,X                 ;$028D86 |
    BRA CODE_028D91               ;$028D89 |

CODE_028D8B:
    DEC.W Obj_XPosition,X         ;$028D8B |
    DEC.W $36D2,X                 ;$028D8E |

CODE_028D91:
    JMP.W CODE_JP_028DA5          ;$028D91 |

CODE_028D94:
    LDA.W #$8D9A                  ;$028D94 |
    STA.W Obj_TickCallbackAddr,Y  ;$028D97 |
    RTL                           ;$028D9A |

DATA8_028D9B:
    db $5D,$0D,$27,$0D,$43,$0D,$7E,$0D;$028D9B |
    db $27,$0D                    ;$028DA3 |

CODE_JP_028DA5:
    LDY.B $39                     ;$028DA5 |
    JSL.L CODE_FL_029112          ;$028DA7 |
    BCS CODE_028DD5               ;$028DAB |
    LDA.W $36CE,Y                 ;$028DAD |
    CMP.W #$0001                  ;$028DB0 |
    BNE CODE_028DC6               ;$028DB3 |
    LDA.W $36D2,Y                 ;$028DB5 |
    BPL CODE_028DBE               ;$028DB8 |
    EOR.W #$FFFF                  ;$028DBA |
    INC A                         ;$028DBD |

CODE_028DBE:
    CMP.W #$000A                  ;$028DBE |
    BCS CODE_028DC6               ;$028DC1 |
    JSR.W CODE_FN_028EDC          ;$028DC3 |

CODE_028DC6:
    LDA.W $36CE,Y                 ;$028DC6 |
    CMP.W #$0002                  ;$028DC9 |
    BNE CODE_028DD1               ;$028DCC |
    JSR.W CODE_FN_028FC3          ;$028DCE |

CODE_028DD1:
    JSL.L CODE_FL_028E7C          ;$028DD1 |

CODE_028DD5:
    JSL.L CODE_FL_03C40A          ;$028DD5 |

CODE_JP_028DD9:
    LDY.B $39                     ;$028DD9 |
    JSR.W CODE_FN_02900E          ;$028DDB |
    JSR.W CODE_FN_02906D          ;$028DDE |
    JSR.W CODE_FN_0290C3          ;$028DE1 |
    JSL.L CODE_FL_03F556          ;$028DE4 |
    JSL.L CODE_FL_03C32F          ;$028DE8 |
    JSL.L CODE_FL_03C35B          ;$028DEC |
    JSL.L CODE_FL_03A4FB          ;$028DF0 |
    JSL.L CODE_FL_03A53B          ;$028DF4 |
    JSL.L CODE_FL_06E79C          ;$028DF8 |
    JSL.L CODE_FL_03C42E          ;$028DFC |
    JSL.L CODE_FL_039E39          ;$028E00 |
    JSL.L CODE_FL_03C3EC          ;$028E04 |
    JSL.L CODE_FL_058247          ;$028E08 |
    JSL.L CODE_FL_0583F6          ;$028E0C |

CODE_FL_028E10:
    LDY.B $39                     ;$028E10 |
    JSL.L CODE_FL_05AAB7          ;$028E12 |
    JSL.L CODE_FL_05ABDA          ;$028E16 |
    JSL.L CODE_FL_03D568          ;$028E1A |
    JSL.L CODE_FL_03D8D5          ;$028E1E |
    JSL.L CODE_FL_03C47D          ;$028E22 |
    JSL.L CODE_FL_03BF09          ;$028E26 |
    JSL.L CODE_FL_05999C          ;$028E2A |
    JSL.L CODE_FL_0599B6          ;$028E2E |
    JSL.L CODE_FL_0599B8          ;$028E32 |
    JSL.L CODE_FL_0599C1          ;$028E36 |
    LDX.W #$000A                  ;$028E3A |

CODE_028E3D:
    LDA.W $73F5,X                 ;$028E3D |
    BEQ CODE_028E53               ;$028E40 |
    DEC.W $73F5,X                 ;$028E42 |
    BNE CODE_028E53               ;$028E45 |
    PHX                           ;$028E47 |
    LDA.W $73E9,X                 ;$028E48 |
    LDX.W #$774F                  ;$028E4B |
    JSL.L CODE_FL_00EA62          ;$028E4E |
    PLX                           ;$028E52 |

CODE_028E53:
    DEX                           ;$028E53 |
    DEX                           ;$028E54 |
    BPL CODE_028E3D               ;$028E55 |
    RTL                           ;$028E57 |

CODE_FL_028E58:
    JSL.L CODE_FL_028E7C          ;$028E58 |
    LDY.B $39                     ;$028E5C |
    LDA.W Obj_TickCallbackAddr,Y  ;$028E5E |
    CMP.W #$929D                  ;$028E61 |
    BNE CODE_028E78               ;$028E64 |
    LDA.W Obj_TickCallbackBank,Y  ;$028E66 |
    AND.W #$00FF                  ;$028E69 |
    CMP.W #$0004                  ;$028E6C |
    BNE CODE_028E78               ;$028E6F |
    PHP                           ;$028E71 |
    PLA                           ;$028E72 |
    PLA                           ;$028E73 |
    JML.L CODE_JL_04929D          ;$028E74 |

CODE_028E78:
    JML.L CODE_FL_0482FD          ;$028E78 |

CODE_FL_028E7C:
    LDY.B $39                     ;$028E7C |
    LDA.W $36D6,Y                 ;$028E7E |
    CMP.W #$000F                  ;$028E81 |
    BCS CODE_028E8B               ;$028E84 |
    ASL A                         ;$028E86 |
    TAX                           ;$028E87 |
    JSR.W (DATA8_028E9B,X)        ;$028E88 |

CODE_028E8B:
    LDY.B $39                     ;$028E8B |
    LDA.W $36DE,Y                 ;$028E8D |
    CMP.W #$000F                  ;$028E90 |
    BCS CODE_028E9A               ;$028E93 |
    ASL A                         ;$028E95 |
    TAX                           ;$028E96 |
    JSR.W (DATA8_028EBB,X)        ;$028E97 |

CODE_028E9A:
    RTL                           ;$028E9A |

DATA8_028E9B:
    db $4B,$8F,$4B,$8F,$56,$8F,$4C,$8F;$028E9B |
    db $51,$8F,$4B,$8F,$4B,$8F,$4B,$8F;$028EA3 |
    db $4B,$8F,$4B,$8F,$4B,$8F,$4B,$8F;$028EAB |
    db $4B,$8F,$4B,$8F,$4B,$8F,$4B,$8F;$028EB3 |

DATA8_028EBB:
    db $4B,$8F,$4B,$8F,$56,$8F,$4C,$8F;$028EBB |
    db $51,$8F,$4B,$8F,$4B,$8F,$4B,$8F;$028EC3 |
    db $4B,$8F,$4B,$8F,$4B,$8F,$4B,$8F;$028ECB |
    db $4B,$8F,$4B,$8F,$4B,$8F,$4B,$8F;$028ED3 |
    RTL                           ;$028EDB |

CODE_FN_028EDC:
    LDA.W $7491,Y                 ;$028EDC |
    CMP.W #$003C                  ;$028EDF |
    BEQ CODE_028F4B               ;$028EE2 |
    CMP.W #$0000                  ;$028EE4 |
    BEQ CODE_028F16               ;$028EE7 |
    CMP.W #$0002                  ;$028EE9 |
    BEQ CODE_028F16               ;$028EEC |
    CMP.W #$0004                  ;$028EEE |
    BEQ CODE_028F16               ;$028EF1 |
    CMP.W #$000E                  ;$028EF3 |
    BEQ CODE_028F16               ;$028EF6 |
    CMP.W #$0010                  ;$028EF8 |
    BEQ CODE_028F16               ;$028EFB |
    CMP.W #$0012                  ;$028EFD |
    BEQ CODE_028F16               ;$028F00 |
    CMP.W #$0006                  ;$028F02 |
    BEQ CODE_028F16               ;$028F05 |
    CMP.W #$0018                  ;$028F07 |
    BEQ CODE_028F16               ;$028F0A |
    CMP.W #$0018                  ;$028F0C |
    BEQ CODE_028F16               ;$028F0F |
    CMP.W #$0024                  ;$028F11 |
    BNE CODE_028F4B               ;$028F14 |

CODE_028F16:
    LDX.W #$0004                  ;$028F16 |
    LDA.W Obj_Table623C,X         ;$028F19 |
    BMI CODE_028F2B               ;$028F1C |
    LDA.W $75CB,X                 ;$028F1E |
    BEQ CODE_028F2B               ;$028F21 |
    LDA.W Helper_Inv_Time,X       ;$028F23 |
    CMP.W #$000C                  ;$028F26 |
    BNE CODE_028F4B               ;$028F29 |

CODE_028F2B:
    LDA.W $368E,Y                 ;$028F2B |
    AND.W #$0800                  ;$028F2E |
    BEQ CODE_028F4B               ;$028F31 |
    LDA.W #$003C                  ;$028F33 |
    STA.W $7491,Y                 ;$028F36 |
    LDA.W #$0002                  ;$028F39 |
    STA.W Obj_TickCallbackBank,Y  ;$028F3C |
    LDA.W #$8D32                  ;$028F3F |
    STA.W Obj_TickCallbackAddr,Y  ;$028F42 |
    LDA.W #$0000                  ;$028F45 |
    STA.W $35E3,Y                 ;$028F48 |

CODE_028F4B:
    RTS                           ;$028F4B |
    LDA.W #$000B                  ;$028F4C |
    BRA CODE_028F59               ;$028F4F |
    LDA.W #$000F                  ;$028F51 |
    BRA CODE_028F59               ;$028F54 |
    LDA.W #$0002                  ;$028F56 |

CODE_028F59:
    LDX.W #$000B                  ;$028F59 |

CODE_FN_028F5C:
    STX.B IdentifySNES            ;$028F5C |
    TYX                           ;$028F5E |
    STA.W $33DD,Y                 ;$028F5F |
    LDA.W $75CB,Y                 ;$028F62 |
    BEQ CODE_028F68               ;$028F65 |
    RTS                           ;$028F67 |

CODE_028F68:
    LDA.W $7505,Y                 ;$028F68 |
    AND.W #$0001                  ;$028F6B |
    BNE CODE_028FB1               ;$028F6E |
    LDA.W Helper_Invincible,Y     ;$028F70 |
    BNE CODE_028FB1               ;$028F73 |
    LDA.W $35DF,Y                 ;$028F75 |
    CMP.W #$0000                  ;$028F78 |
    BEQ CODE_028FB1               ;$028F7B |
    CMP.W #$0008                  ;$028F7D |
    BEQ CODE_028FB1               ;$028F80 |
    CMP.W #$000A                  ;$028F82 |
    BEQ CODE_028FB1               ;$028F85 |
    LDA.W $36FA,Y                 ;$028F87 |
    EOR.W #$8000                  ;$028F8A |
    STA.W $33E9,Y                 ;$028F8D |
    STZ.W $33E3,X                 ;$028F90 |
    LDX.W $7435,Y                 ;$028F93 |
    LDA.L DATA8_028FB3,X          ;$028F96 |
    CMP.W $633A,Y                 ;$028F9A |
    BEQ CODE_028FB1               ;$028F9D |
    STA.W Obj_TickCallbackAddr,Y  ;$028F9F |
    LDA.L DATA8_028FB7,X          ;$028FA2 |
    STA.W Obj_TickCallbackBank,Y  ;$028FA6 |
    LDA.B IdentifySNES            ;$028FA9 |
    JSL.L CODE_FL_0593D6          ;$028FAB |
    SEC                           ;$028FAF |
    RTS                           ;$028FB0 |

CODE_028FB1:
    CLC                           ;$028FB1 |
    RTS                           ;$028FB2 |

DATA8_028FB3:
    db $65,$A6,$9D,$92            ;$028FB3 |

DATA8_028FB7:
    db $02,$00,$04,$00,$6E,$86,$36,$8F;$028FB7 |
    db $03,$00,$04,$00            ;$028FBF |

CODE_FN_028FC3:
    LDA.W AbilityTable,Y          ;$028FC3 |
    CMP.W #$000B                  ;$028FC6 |
    BNE CODE_028FD0               ;$028FC9 |
    LDA.W $7509,Y                 ;$028FCB |
    BNE CODE_02900D               ;$028FCE |

CODE_028FD0:
    LDA.W $748D,Y                 ;$028FD0 |
    CMP.W #$0002                  ;$028FD3 |
    BEQ CODE_02900D               ;$028FD6 |
    CMP.W #$0004                  ;$028FD8 |
    BEQ CODE_02900D               ;$028FDB |
    LDA.W $7491,Y                 ;$028FDD |
    CMP.W #$004A                  ;$028FE0 |
    BEQ CODE_02900D               ;$028FE3 |
    CMP.W #$000C                  ;$028FE5 |
    BEQ CODE_02900D               ;$028FE8 |
    CMP.W #$0030                  ;$028FEA |
    BEQ CODE_02900D               ;$028FED |
    LDA.W $368E,Y                 ;$028FEF |
    AND.W #$0C00                  ;$028FF2 |
    BEQ CODE_02900D               ;$028FF5 |
    CMP.W #$0800                  ;$028FF7 |
    BEQ CODE_029001               ;$028FFA |
    LDA.W $36EA,Y                 ;$028FFC |
    BNE CODE_02900D               ;$028FFF |

CODE_029001:
    LDA.W #$0002                  ;$029001 |
    STA.W Obj_TickCallbackBank,Y  ;$029004 |
    LDA.W #$89AA                  ;$029007 |
    STA.W Obj_TickCallbackAddr,Y  ;$02900A |

CODE_02900D:
    RTS                           ;$02900D |

CODE_FN_02900E:
    LDA.W $7455,Y                 ;$02900E |
    BNE CODE_029046               ;$029011 |
    LDA.W $36C6,Y                 ;$029013 |
    BEQ CODE_029048               ;$029016 |
    LDA.W $748D,Y                 ;$029018 |
    CMP.W #$0004                  ;$02901B |
    BEQ CODE_029047               ;$02901E |
    CMP.W #$0006                  ;$029020 |
    BEQ CODE_029046               ;$029023 |
    CMP.W #$0008                  ;$029025 |
    BEQ CODE_029046               ;$029028 |
    LDA.W #$0003                  ;$02902A |
    STA.W $747D,Y                 ;$02902D |
    LDA.W $7491,Y                 ;$029030 |
    CMP.W #$002C                  ;$029033 |
    BNE CODE_02903C               ;$029036 |
    JSL.L CODE_FL_03D703          ;$029038 |

CODE_02903C:
    LDA.W #$8BD5                  ;$02903C |
    STA.W Obj_TickCallbackAddr,Y  ;$02903F |
    JSL.L CODE_FL_058151          ;$029042 |

CODE_029046:
    RTS                           ;$029046 |

CODE_029047:
    RTS                           ;$029047 |

CODE_029048:
    LDA.W $748D,Y                 ;$029048 |
    CMP.W #$0004                  ;$02904B |
    BEQ CODE_029046               ;$02904E |
    CMP.W #$0006                  ;$029050 |
    BEQ CODE_02905A               ;$029053 |
    CMP.W #$0008                  ;$029055 |
    BNE CODE_029046               ;$029058 |

CODE_02905A:
    LDA.W $7491,Y                 ;$02905A |
    CMP.W #$002C                  ;$02905D |
    BNE CODE_029066               ;$029060 |
    JSL.L CODE_FL_03D703          ;$029062 |

CODE_029066:
    LDA.W #$8C5C                  ;$029066 |
    STA.W Obj_TickCallbackAddr,Y  ;$029069 |
    RTS                           ;$02906C |

CODE_FN_02906D:
    LDA.W Current_SubGame         ;$02906D |
    CMP.W #$0004                  ;$029070 |
    BNE CODE_029083               ;$029073 |
    LDA.W RoMK_Timer              ;$029075 |
    BNE CODE_029083               ;$029078 |
    JSL.L CODE_FL_059984          ;$02907A |
    PLA                           ;$02907E |
    JML.L CODE_JL_03866E          ;$02907F |

CODE_029083:
    LDA.W Current_SubGame         ;$029083 |
    CMP.W #$0002                  ;$029086 |
    BEQ CODE_0290A5               ;$029089 |
    LDY.B $39                     ;$02908B |
    LDA.W $745D,Y                 ;$02908D |
    BNE CODE_0290AD               ;$029090 |
    LDA.W Lives,Y                 ;$029092 |
    BEQ CODE_0290A7               ;$029095 |
    BMI CODE_0290A7               ;$029097 |
    LDA.W Obj_YPosition,Y         ;$029099 |
    SEC                           ;$02909C |
    SBC.W #$000C                  ;$02909D |
    CMP.W Room_Size_Y             ;$0290A0 |
    BPL CODE_0290AD               ;$0290A3 |

CODE_0290A5:
    CLC                           ;$0290A5 |
    RTS                           ;$0290A6 |

CODE_0290A7:
    JSL.L CODE_FL_05997E          ;$0290A7 |
    BRA CODE_0290B1               ;$0290AB |

CODE_0290AD:
    JSL.L CODE_FL_059984          ;$0290AD |

CODE_0290B1:
    PLA                           ;$0290B1 |
    LDX.W #$0012                  ;$0290B2 |
    JSL.L CODE_FL_05AC9C          ;$0290B5 |
    LDA.W #$0000                  ;$0290B9 |
    STA.W Lives,Y                 ;$0290BC |
    JML.L CODE_JL_03866E          ;$0290BF |

CODE_FN_0290C3:
    LDA.W AbilityTable,Y          ;$0290C3 |
    CMP.W #$0015                  ;$0290C6 |
    BNE CODE_0290E3               ;$0290C9 |
    LDA.W $7491,Y                 ;$0290CB |
    CMP.W #$0030                  ;$0290CE |
    BEQ CODE_0290E3               ;$0290D1 |
    CMP.W #$0032                  ;$0290D3 |
    BEQ CODE_0290E3               ;$0290D6 |
    CMP.W #$0050                  ;$0290D8 |
    BEQ CODE_0290E3               ;$0290DB |
    LDA.W #$EDFE                  ;$0290DD |
    STA.W Obj_TickCallbackAddr,Y  ;$0290E0 |

CODE_0290E3:
    RTS                           ;$0290E3 |
    LDA.W #$0000                  ;$0290E4 |
    STA.W Obj_VAR0,Y              ;$0290E7 |
    STA.W Obj_VAR1,Y              ;$0290EA |
    JSL.L CODE_FL_03AD1A          ;$0290ED |
    JSL.L CODE_FL_03AD32          ;$0290F1 |
    JSL.L CODE_FL_03ACDE          ;$0290F5 |
    LDA.W #$4000                  ;$0290F9 |
    STA.W $36FA,Y                 ;$0290FC |
    LDA.W #$0000                  ;$0290FF |
    JSL.L CODE_FL_029C71          ;$029102 |
    LDA.W #$EDC0                  ;$029106 |
    LDY.W #$00D1                  ;$029109 |
    LDX.B $39                     ;$02910C |
    JML.L CODE_FL_008F64          ;$02910E |

CODE_FL_029112:
    LDA.W $7491,Y                 ;$029112 |
    CMP.W #$002C                  ;$029115 |
    BEQ CODE_029135               ;$029118 |
    CMP.W #$002A                  ;$02911A |
    BEQ CODE_029135               ;$02911D |
    CMP.W #$003E                  ;$02911F |
    BEQ CODE_029135               ;$029122 |
    CMP.W #$0040                  ;$029124 |
    BEQ CODE_029135               ;$029127 |
    CMP.W #$003A                  ;$029129 |
    BEQ CODE_029135               ;$02912C |
    CMP.W #$0026                  ;$02912E |
    BEQ CODE_029135               ;$029131 |
    CLC                           ;$029133 |
    RTL                           ;$029134 |

CODE_029135:
    SEC                           ;$029135 |
    RTL                           ;$029136 |

CODE_JP_029137:
    LDY.B $39                     ;$029137 |
    LDA.W AbilityTable,Y          ;$029139 |
    ASL A                         ;$02913C |
    TAX                           ;$02913D |
    JMP.W (DATA8_029141,X)        ;$02913E |

DATA8_029141:
    db $75,$91,$75,$91,$75,$91,$75,$91;$029141 |
    db $75,$91,$4E,$92,$75,$91,$CC,$92;$029149 |
    db $75,$91,$75,$91,$75,$91,$75,$91;$029151 |
    db $75,$91,$75,$91,$75,$91,$75,$91;$029159 |
    db $75,$91,$75,$91,$75,$91,$75,$91;$029161 |
    db $75,$91,$75,$91,$75,$91,$75,$91;$029169 |
    db $75,$91,$75,$91            ;$029171 |
    LDA.W #$004E                  ;$029175 |
    JSL.L PlaySFX                 ;$029178 |
    LDY.B $39                     ;$02917C |
    LDX.W #$0018                  ;$02917E |
    JSL.L CODE_FL_038DBA          ;$029181 |
    LDA.W #$0000                  ;$029185 |
    STA.W Obj_VAR3,Y              ;$029188 |
    LDA.W #$9191                  ;$02918B |
    STA.W Obj_TickCallbackAddr,Y  ;$02918E |
    LDX.W #$0994                  ;$029191 |
    JSL.L CODE_FL_03954E          ;$029194 |
    LDA.W $7491,Y                 ;$029198 |
    CMP.W #$001A                  ;$02919B |
    BEQ CODE_0291D4               ;$02919E |
    TYA                           ;$0291A0 |
    EOR.W #$0006                  ;$0291A1 |
    TAX                           ;$0291A4 |
    LDA.W $7491,X                 ;$0291A5 |
    CMP.W #$001A                  ;$0291A8 |
    BEQ CODE_0291D4               ;$0291AB |
    JSR.W CODE_FN_0297A3          ;$0291AD |
    LDX.W #$0010                  ;$0291B0 |
    LDY.W #$0006                  ;$0291B3 |
    JSL.L CODE_FL_03ADD1          ;$0291B6 |
    JSL.L CODE_FL_03B6AB          ;$0291BA |
    BEQ CODE_0291CB               ;$0291BE |
    BPL CODE_0291D7               ;$0291C0 |
    LDA.W #$FD00                  ;$0291C2 |
    STA.W Obj_YSpeed,Y            ;$0291C5 |
    STA.W Obj_VAR3,Y              ;$0291C8 |

CODE_0291CB:
    JSR.W CODE_FN_0299B5          ;$0291CB |
    JSR.W CODE_FN_029846          ;$0291CE |
    JMP.W CODE_JP_028DA5          ;$0291D1 |

CODE_0291D4:
    JMP.W CODE_JP_0291EB          ;$0291D4 |

CODE_0291D7:
    LDA.W #$93AC                  ;$0291D7 |
    STA.W Obj_TickCallbackAddr,Y  ;$0291DA |
    JMP.W CODE_JP_028DD9          ;$0291DD |
    db $00,$00,$00,$00,$08,$08,$08,$00;$0291E0 |
    db $04,$04,$04                ;$0291E8 |

CODE_JP_0291EB:
    LDX.W #$001A                  ;$0291EB |
    JSL.L CODE_FL_038DBA          ;$0291EE |
    LDA.W #$0000                  ;$0291F2 |
    STA.W Obj_VAR3,Y              ;$0291F5 |
    LDA.W #$91FE                  ;$0291F8 |
    STA.W Obj_TickCallbackAddr,Y  ;$0291FB |
    LDX.W #$099C                  ;$0291FE |
    JSL.L CODE_FL_03954E          ;$029201 |
    LDA.W Obj_Pose,Y              ;$029205 |
    STA.W Obj_VAR2,Y              ;$029208 |
    LDA.W $7491,Y                 ;$02920B |
    CMP.W #$001A                  ;$02920E |
    BNE CODE_02923A               ;$029211 |
    LDA.W $7493,Y                 ;$029213 |
    CMP.W #$001A                  ;$029216 |
    BNE CODE_02923A               ;$029219 |
    JSR.W CODE_FN_0297A3          ;$02921B |
    LDX.W #$0014                  ;$02921E |
    LDY.W #$0008                  ;$029221 |
    JSL.L CODE_FL_03ADD1          ;$029224 |
    JSL.L CODE_FL_03B8AB          ;$029228 |
    BCS CODE_029241               ;$02922C |
    JSR.W CODE_FN_029846          ;$02922E |
    JSR.W CODE_FN_029AA0          ;$029231 |
    JSR.W CODE_FN_0299B5          ;$029234 |
    JMP.W CODE_JP_028DA5          ;$029237 |

CODE_02923A:
    JSL.L CODE_FL_029387          ;$02923A |
    JMP.W CODE_JP_029137          ;$02923E |

CODE_029241:
    JSL.L CODE_FL_029387          ;$029241 |
    LDA.W #$93AC                  ;$029245 |
    STA.W Obj_TickCallbackAddr,Y  ;$029248 |
    JMP.W CODE_JP_028DD9          ;$02924B |
    LDX.W #$0018                  ;$02924E |
    JSL.L CODE_FL_038DBA          ;$029251 |
    LDA.W #$02C8                  ;$029255 |
    JSL.L CODE_FL_0581A9          ;$029258 |
    LDA.W #$0000                  ;$02925C |
    STA.W $7519,Y                 ;$02925F |
    LDA.W #$9294                  ;$029262 |
    LDX.W #$0002                  ;$029265 |
    JSL.L SetScriptPointer        ;$029268 |
    LDA.W #$9272                  ;$02926C |
    STA.W Obj_TickCallbackAddr,Y  ;$02926F |
    JSL.L AS_BeginAltInterpreter  ;$029272 |
    LDX.W #$001C                  ;$029276 |
    LDY.W #$0004                  ;$029279 |
    JSL.L CODE_FL_03ADE4          ;$02927C |
    JSL.L CODE_FL_03B6F4          ;$029280 |
    BEQ CODE_029288               ;$029284 |
    BPL CODE_029291               ;$029286 |

CODE_029288:
    JSR.W CODE_FN_0299B5          ;$029288 |
    JSR.W CODE_FN_029846          ;$02928B |
    JMP.W CODE_JP_028DA5          ;$02928E |

CODE_029291:
    JMP.W CODE_JP_029E53          ;$029291 |
    db $52,$C1,$47,$02,$52,$01,$47,$03;$029294 |
    db $4E,$01,$4E,$B3,$92,$02,$47,$03;$02929C |
    db $50,$01,$47,$02,$52,$01,$47,$03;$0292A4 |
    db $4E,$01,$4E,$B3,$92,$02,$02;$0292AC |
    LDA.W $3094                   ;$0292B3 |
    LSR A                         ;$0292B6 |
    BCC CODE_0292CB               ;$0292B7 |
    LDA.W #$0000                  ;$0292B9 |
    STA.B IdentifySNES            ;$0292BC |
    LDA.W #$0000                  ;$0292BE |
    LDX.W #$0000                  ;$0292C1 |
    LDY.W #$000A                  ;$0292C4 |
    JSL.L CODE_FL_038016          ;$0292C7 |

CODE_0292CB:
    RTL                           ;$0292CB |
    LDA.W $36BE,Y                 ;$0292CC |
    CMP.W #$0029                  ;$0292CF |
    BCC CODE_0292D7               ;$0292D2 |
    JMP.W CODE_JP_02935A          ;$0292D4 |

CODE_0292D7:
    LDA.W #$0000                  ;$0292D7 |
    STA.W $36BE,Y                 ;$0292DA |
    LDX.W #$0018                  ;$0292DD |
    JSL.L CODE_FL_038DBA          ;$0292E0 |
    LDA.W $36FA,Y                 ;$0292E4 |
    EOR.W #$8000                  ;$0292E7 |
    STA.W $7509,Y                 ;$0292EA |
    LDA.W #$2A14                  ;$0292ED |
    LDX.W #$00C4                  ;$0292F0 |
    JSL.L SetScriptPointer        ;$0292F3 |
    LDA.W #$92FD                  ;$0292F7 |
    STA.W Obj_TickCallbackAddr,Y  ;$0292FA |
    JSL.L CODE_FL_029342          ;$0292FD |
    JSL.L AS_BeginAltInterpreter  ;$029301 |
    LDA.W $368E,Y                 ;$029305 |
    AND.W ButtonMap_P2Attack,Y    ;$029308 |
    PHP                           ;$02930B |
    LDY.W #$0004                  ;$02930C |
    PLP                           ;$02930F |
    BEQ CODE_029315               ;$029310 |
    LDY.W #$0030                  ;$029312 |

CODE_029315:
    LDX.W #$0010                  ;$029315 |
    JSL.L CODE_FL_03AD9E          ;$029318 |
    JSL.L CODE_FL_03B6F4          ;$02931C |
    BEQ CODE_029332               ;$029320 |
    BPL CODE_02933F               ;$029322 |
    LDA.W $368E,Y                 ;$029324 |
    AND.W ButtonMap_P2Attack,Y    ;$029327 |
    BEQ CODE_02933F               ;$02932A |
    LDA.W #$FFF4                  ;$02932C |
    STA.W Obj_YSpeed,Y            ;$02932F |

CODE_029332:
    JSR.W CODE_FN_029846          ;$029332 |
    LDA.W Obj_YSpeed,Y            ;$029335 |
    BEQ CODE_02933C               ;$029338 |
    BPL CODE_02933F               ;$02933A |

CODE_02933C:
    JMP.W CODE_JP_028DA5          ;$02933C |

CODE_02933F:
    JMP.W CODE_JP_029E98          ;$02933F |

CODE_FL_029342:
    LDA.W Room_Bound_Offset_Y     ;$029342 |
    CMP.W Obj_YPosition,Y         ;$029345 |
    BMI CODE_029359               ;$029348 |
    STA.W Obj_YPosition,Y         ;$02934A |
    LDA.W #$8000                  ;$02934D |
    STA.W Obj_YPositionFraction,Y ;$029350 |
    LDA.W #$FFF4                  ;$029353 |
    STA.W Obj_YSpeed,Y            ;$029356 |

CODE_029359:
    RTL                           ;$029359 |

CODE_JP_02935A:
    LDX.W #$001C                  ;$02935A |
    JSL.L CODE_FL_038DBA          ;$02935D |
    LDA.W #$0601                  ;$029361 |
    STA.W $74E9,Y                 ;$029364 |
    LDA.W $36FA,Y                 ;$029367 |
    EOR.W #$8000                  ;$02936A |
    STA.W $7509,Y                 ;$02936D |
    LDA.W #$2A2A                  ;$029370 |
    LDX.W #$00C4                  ;$029373 |
    JSL.L SetScriptPointer        ;$029376 |
    LDA.W #$9380                  ;$02937A |
    STA.W Obj_TickCallbackAddr,Y  ;$02937D |
    JSL.L AS_BeginAltInterpreter  ;$029380 |
    JMP.W CODE_JP_0285DA          ;$029384 |

CODE_FL_029387:
    LDY.B $39                     ;$029387 |
    LDX.W Obj_XPosition,Y         ;$029389 |
    LDA.W Obj_YPosition,Y         ;$02938C |
    SEC                           ;$02938F |
    SBC.W #$000C                  ;$029390 |
    TAY                           ;$029393 |
    JSL.L CODE_FL_01C62C          ;$029394 |
    TYX                           ;$029398 |
    LDY.B $39                     ;$029399 |
    CPX.W #$0000                  ;$02939B |
    BEQ CODE_0293AB               ;$02939E |
    CMP.W #$0018                  ;$0293A0 |
    BCS CODE_0293AB               ;$0293A3 |
    ADC.W Obj_YPosition,Y         ;$0293A5 |
    STA.W Obj_YPosition,Y         ;$0293A8 |

CODE_0293AB:
    RTL                           ;$0293AB |
    LDX.W #$0030                  ;$0293AC |
    JSL.L CODE_FL_038DBA          ;$0293AF |
    LDX.W $748F                   ;$0293B3 |
    JMP.W (DATA8_0293B9,X)        ;$0293B6 |

DATA8_0293B9:
    db $C6,$93,$54,$95,$D8,$95,$00,$94;$0293B9 |
    db $AB,$95,$C5,$93,$6B        ;$0293C1 |
    LDA.W AbilityTable,Y          ;$0293C6 |
    ASL A                         ;$0293C9 |
    TAX                           ;$0293CA |
    JMP.W (DATA8_0293CE,X)        ;$0293CB |

DATA8_0293CE:
    db $3A,$94,$48,$B4,$E1,$B6,$39,$B9;$0293CE |
    db $92,$BB,$D7,$C0,$50,$C3,$59,$C5;$0293D6 |
    db $29,$C9,$E1,$CB,$16,$CF,$D2,$D0;$0293DE |
    db $14,$D4,$57,$D5,$4C,$DB,$1A,$DE;$0293E6 |
    db $6D,$E0,$6D,$E1,$E5,$E7,$E6,$E9;$0293EE |
    db $69,$EC,$FE,$ED,$40,$F0,$56,$EE;$0293F6 |
    db $CE,$F0                    ;$0293FE |
    LDA.W AbilityTable,Y          ;$029400 |
    ASL A                         ;$029403 |
    TAX                           ;$029404 |
    JMP.W (DATA8_029408,X)        ;$029405 |

DATA8_029408:
    db $08,$96,$08,$96,$08,$96,$08,$96;$029408 |
    db $08,$96,$08,$96,$08,$96,$08,$96;$029410 |
    db $B2,$CB,$08,$96,$08,$96,$08,$96;$029418 |
    db $08,$96,$08,$96,$08,$96,$08,$96;$029420 |
    db $08,$96,$08,$96,$82,$E9,$FD,$E9;$029428 |
    db $08,$96,$08,$96,$08,$96,$08,$96;$029430 |
    db $08,$96                    ;$029438 |
    LDA.W #$004B                  ;$02943A |
    JSL.L PlaySFX                 ;$02943D |
    LDY.B $39                     ;$029441 |
    LDA.W #$0001                  ;$029443 |
    STA.W $7449,Y                 ;$029446 |
    TYX                           ;$029449 |
    LDA.W #$005A                  ;$02944A |
    STA.W $754D,Y                 ;$02944D |
    STZ.W $7459,X                 ;$029450 |
    STZ.W $746D,X                 ;$029453 |
    STZ.W $7471,X                 ;$029456 |
    STZ.W $7469,X                 ;$029459 |
    STZ.W $7465,X                 ;$02945C |
    LDA.W #$0002                  ;$02945F |
    STA.W $7509,Y                 ;$029462 |
    STA.W $750D,Y                 ;$029465 |
    LDA.W #$001E                  ;$029468 |
    STA.W $750D,Y                 ;$02946B |
    JSL.L CODE_FL_0399AB          ;$02946E |
    JSR.W CODE_FN_0294BA          ;$029472 |
    LDA.W #$0004                  ;$029475 |
    STA.W $747D,Y                 ;$029478 |
    LDA.W #$0BA4                  ;$02947B |
    LDX.W #$00C4                  ;$02947E |
    JSL.L SetScriptPointer        ;$029481 |
    LDA.W #$948B                  ;$029485 |
    STA.W Obj_TickCallbackAddr,Y  ;$029488 |
    JSL.L CODE_FL_0399BB          ;$02948B |
    JSL.L AS_BeginAltInterpreter  ;$02948F |
    TYX                           ;$029493 |
    DEC.W $754D,X                 ;$029494 |
    BPL CODE_0294AD               ;$029497 |
    STZ.W $754D,X                 ;$029499 |
    LDA.W $3094                   ;$02949C |
    AND.W #$0003                  ;$02949F |
    BEQ CODE_0294AB               ;$0294A2 |
    LDA.W #$004C                  ;$0294A4 |
    JSL.L PlaySFX                 ;$0294A7 |

CODE_0294AB:
    LDY.B $39                     ;$0294AB |

CODE_0294AD:
    JSL.L CODE_FL_03BA6C          ;$0294AD |
    JSR.W CODE_FN_0298DF          ;$0294B1 |
    JSR.W CODE_FN_029BAB          ;$0294B4 |
    JMP.W CODE_JP_028DA5          ;$0294B7 |

CODE_FN_0294BA:
    LDA.W $7495,Y                 ;$0294BA |
    CMP.W #$0004                  ;$0294BD |
    BEQ CODE_0294CF               ;$0294C0 |
    LDA.W $7541,Y                 ;$0294C2 |
    BNE CODE_0294CF               ;$0294C5 |
    LDA.W #$0000                  ;$0294C7 |
    JSL.L CODE_FL_0581A9          ;$0294CA |
    RTS                           ;$0294CE |

CODE_0294CF:
    LDA.W #$000A                  ;$0294CF |
    JSL.L CODE_FL_0581A9          ;$0294D2 |
    RTS                           ;$0294D6 |
    LDA.W #$0023                  ;$0294D7 |
    JSL.L PlaySFX                 ;$0294DA |
    LDY.B $39                     ;$0294DE |
    LDA.W #$0001                  ;$0294E0 |
    STA.W $74CD,Y                 ;$0294E3 |
    JSL.L CODE_FL_058151          ;$0294E6 |
    LDA.W #$0BAC                  ;$0294EA |
    LDX.W #$00C4                  ;$0294ED |
    JSL.L SetScriptPointer        ;$0294F0 |
    LDA.W #$94FA                  ;$0294F4 |
    STA.W Obj_TickCallbackAddr,Y  ;$0294F7 |
    JSL.L AS_BeginAltInterpreter  ;$0294FA |
    BCS CODE_029507               ;$0294FE |
    JSL.L CODE_FL_03BA6C          ;$029500 |
    JMP.W CODE_JP_028DA5          ;$029504 |

CODE_029507:
    JMP.W CODE_JP_029ED4          ;$029507 |
    LDA.W #$0029                  ;$02950A |
    JSL.L PlaySFX                 ;$02950D |
    LDY.B $39                     ;$029511 |
    LDA.W $7465,Y                 ;$029513 |
    BNE CODE_029524               ;$029516 |
    LDA.W #$0BC5                  ;$029518 |
    LDX.W #$00C4                  ;$02951B |
    JSL.L SetScriptPointer        ;$02951E |
    BRA CODE_029534               ;$029522 |

CODE_029524:
    LDA.W #$0002                  ;$029524 |
    STA.W $748D,Y                 ;$029527 |
    LDA.W #$0BB1                  ;$02952A |
    LDX.W #$00C4                  ;$02952D |
    JSL.L SetScriptPointer        ;$029530 |

CODE_029534:
    LDA.W #$0000                  ;$029534 |
    STA.W $7461,Y                 ;$029537 |
    LDA.W #$9540                  ;$02953A |
    STA.W Obj_TickCallbackAddr,Y  ;$02953D |
    JSL.L AS_BeginAltInterpreter  ;$029540 |
    BCS CODE_02954D               ;$029544 |
    JSL.L CODE_FL_03BA6C          ;$029546 |
    JMP.W CODE_JP_028DA5          ;$02954A |

CODE_02954D:
    JSL.L CODE_FL_03D9F3          ;$02954D |
    JMP.W CODE_JP_029ED4          ;$029551 |
    JSL.L CODE_FL_029577          ;$029554 |
    LDA.W #$0000                  ;$029558 |
    STA.W $748D,Y                 ;$02955B |
    LDA.W #$9564                  ;$02955E |
    STA.W Obj_TickCallbackAddr,Y  ;$029561 |
    LDX.W #$09AA                  ;$029564 |
    JSL.L CODE_FL_03954E          ;$029567 |
    BCS CODE_029574               ;$02956B |
    JSL.L CODE_FL_03BA6C          ;$02956D |
    JMP.W CODE_JP_028DA5          ;$029571 |

CODE_029574:
    JMP.W CODE_JP_029ED4          ;$029574 |

CODE_FL_029577:
    LDA.W #$0000                  ;$029577 |
    LDX.W $7495,Y                 ;$02957A |
    CPX.W #$0004                  ;$02957D |
    BNE CODE_029585               ;$029580 |
    LDA.W #$0002                  ;$029582 |

CODE_029585:
    STA.W $76D1                   ;$029585 |
    LDX.W $7465,Y                 ;$029588 |
    CPX.W #$0002                  ;$02958B |
    LDA.W #$0002                  ;$02958E |
    BCC CODE_029596               ;$029591 |
    LDA.W #$0003                  ;$029593 |

CODE_029596:
    STZ.W $76D3                   ;$029596 |
    STZ.W $76D5                   ;$029599 |
    JSL.L CODE_FL_03987F          ;$02959C |
    TYX                           ;$0295A0 |
    STZ.W $746D,X                 ;$0295A1 |
    STZ.W $7471,X                 ;$0295A4 |
    STZ.W $7465,X                 ;$0295A7 |
    RTL                           ;$0295AA |
    JSL.L CODE_FL_029577          ;$0295AB |
    LDA.W #$0000                  ;$0295AF |
    STA.W $748D,Y                 ;$0295B2 |
    LDA.W #$95BB                  ;$0295B5 |
    STA.W Obj_TickCallbackAddr,Y  ;$0295B8 |
    LDX.W #$09AA                  ;$0295BB |
    JSL.L CODE_FL_03954E          ;$0295BE |
    BCS CODE_0295D5               ;$0295C2 |
    LDX.W #$0018                  ;$0295C4 |
    LDY.W #$001E                  ;$0295C7 |
    JSL.L CODE_FL_03ADD1          ;$0295CA |
    JSL.L CODE_FL_03B414          ;$0295CE |
    JMP.W CODE_JP_028DA5          ;$0295D2 |

CODE_0295D5:
    JMP.W CODE_JP_028CB3          ;$0295D5 |
    LDA.W #$0000                  ;$0295D8 |
    STA.W $748D,Y                 ;$0295DB |
    LDA.W #$0005                  ;$0295DE |
    JSL.L CODE_FL_03987F          ;$0295E1 |
    LDA.W #$95EB                  ;$0295E5 |
    STA.W Obj_TickCallbackAddr,Y  ;$0295E8 |
    LDX.W #$09B0                  ;$0295EB |
    JSL.L CODE_FL_03954E          ;$0295EE |
    BCS CODE_029605               ;$0295F2 |
    LDX.W #$0012                  ;$0295F4 |
    LDY.W #$0006                  ;$0295F7 |
    JSL.L CODE_FL_03ADD1          ;$0295FA |
    JSL.L CODE_FL_03B414          ;$0295FE |
    JMP.W CODE_JP_028DA5          ;$029602 |

CODE_029605:
    JMP.W CODE_JP_029ED4          ;$029605 |
    LDA.W #$0010                  ;$029608 |
    STA.W Obj_VAR4,Y              ;$02960B |
    LDA.W $74AD,Y                 ;$02960E |
    CLC                           ;$029611 |
    ADC.W #$00C4                  ;$029612 |
    STA.W Obj_Pose,Y              ;$029615 |
    LDA.W #$003B                  ;$029618 |
    JSL.L PlaySFX                 ;$02961B |
    LDY.B $39                     ;$02961F |
    LDA.W #$0006                  ;$029621 |
    JSL.L CODE_FL_03987F          ;$029624 |
    LDA.W #$962E                  ;$029628 |
    STA.W Obj_TickCallbackAddr,Y  ;$02962B |
    LDX.W #$0018                  ;$02962E |
    LDY.W #$0024                  ;$029631 |
    JSL.L CODE_FL_03ADD1          ;$029634 |
    JSL.L CODE_FL_03B414          ;$029638 |
    TYX                           ;$02963C |
    DEC.W Obj_VAR4,X              ;$02963D |
    BEQ CODE_029645               ;$029640 |
    JMP.W CODE_JP_028DA5          ;$029642 |

CODE_029645:
    JMP.W CODE_JP_028CB3          ;$029645 |

CODE_JL_029648:
    PHB                           ;$029648 |
    PLX                           ;$029649 |
    PLX                           ;$02964A |
    LDY.B $39                     ;$02964B |
    STA.W Obj_TickCallbackAddr,Y  ;$02964D |
    JML.L CODE_JP_028DD9          ;$029650 |

CODE_JP_029654:
    PLX                           ;$029654 |

CODE_JP_029655:
    STA.W $633E                   ;$029655 |
    JML.L CODE_JP_028DD9          ;$029658 |

CODE_FN_02965C:
    LDY.B $39                     ;$02965C |
    TYX                           ;$02965E |
    LDA.W $368E,X                 ;$02965F |
    BIT.W ButtonMap_P2MoveLR,X    ;$029662 |
    BNE CODE_0296AC               ;$029665 |
    AND.W P2_CurrentXDirectionalInput,X;$029667 |
    BEQ CODE_0296AC               ;$02966A |
    STA.B IdentifySNES            ;$02966C |
    XBA                           ;$02966E |
    TAX                           ;$02966F |
    LDA.L DATA8_03AFE9,X          ;$029670 |
    PHP                           ;$029674 |
    LDX.B IdentifySNES            ;$029675 |
    LDA.W #$0028                  ;$029677 |
    JSL.L CODE_FL_03EBC9          ;$02967A |
    LDY.W #$818B                  ;$02967E |
    BCC CODE_029686               ;$029681 |
    LDY.W #$823C                  ;$029683 |

CODE_029686:
    LDX.W #$0001                  ;$029686 |
    LDA.W #$0002                  ;$029689 |
    PLP                           ;$02968C |
    BPL CODE_029695               ;$02968D |
    LDA.W #$0004                  ;$02968F |
    LDX.W #$FFFF                  ;$029692 |

CODE_029695:
    PHY                           ;$029695 |
    LDY.B $39                     ;$029696 |
    STA.W $76C7,Y                 ;$029698 |
    LDA.W #$0000                  ;$02969B |
    STA.W $76CB,Y                 ;$02969E |
    TXA                           ;$0296A1 |
    JSL.L CODE_FL_03B53E          ;$0296A2 |
    PLA                           ;$0296A6 |
    BCS CODE_0296AC               ;$0296A7 |
    JMP.W CODE_JP_029654          ;$0296A9 |

CODE_0296AC:
    LDY.B $39                     ;$0296AC |
    RTS                           ;$0296AE |

CODE_FN_0296AF:
    LDY.B $39                     ;$0296AF |
    TYX                           ;$0296B1 |
    LDA.W $368E,X                 ;$0296B2 |
    BIT.W ButtonMap_P2MoveLR,X    ;$0296B5 |
    BNE CODE_0296D5               ;$0296B8 |
    AND.W P2_CurrentXDirectionalInput,X;$0296BA |
    BEQ CODE_0296CF               ;$0296BD |
    TAX                           ;$0296BF |
    LDA.W #$0028                  ;$0296C0 |
    JSL.L CODE_FL_03EBC9          ;$0296C3 |
    BCC CODE_0296DF               ;$0296C7 |
    LDA.W #$823C                  ;$0296C9 |
    JMP.W CODE_JP_029654          ;$0296CC |

CODE_0296CF:
    LDA.W #$8347                  ;$0296CF |
    JMP.W CODE_JP_029654          ;$0296D2 |

CODE_0296D5:
    LDA.B $A2,X                   ;$0296D5 |
    BNE CODE_0296EF               ;$0296D7 |
    LDA.W #$80AE                  ;$0296D9 |
    JMP.W CODE_JP_029654          ;$0296DC |

CODE_0296DF:
    LDA.W $7489,Y                 ;$0296DF |
    BEQ CODE_0296EF               ;$0296E2 |
    CMP.W $7485,Y                 ;$0296E4 |
    BEQ CODE_0296EF               ;$0296E7 |
    TYX                           ;$0296E9 |
    STZ.B $A2,X                   ;$0296EA |
    STZ.W $74C9,X                 ;$0296EC |

CODE_0296EF:
    LDY.B $39                     ;$0296EF |
    RTS                           ;$0296F1 |

CODE_FN_0296F2:
    LDY.B $39                     ;$0296F2 |
    TYX                           ;$0296F4 |
    LDA.W $368E,X                 ;$0296F5 |
    BIT.W ButtonMap_P2MoveLR,X    ;$0296F8 |
    BNE CODE_02971B               ;$0296FB |
    AND.W P2_CurrentXDirectionalInput,Y;$0296FD |
    BEQ CODE_029715               ;$029700 |
    LDA.W $7489,Y                 ;$029702 |
    BEQ CODE_029721               ;$029705 |
    CMP.W $7485,Y                 ;$029707 |
    BEQ CODE_029721               ;$02970A |
    LDA.W $36FA,Y                 ;$02970C |
    EOR.W #$8000                  ;$02970F |
    STA.W $36FA,Y                 ;$029712 |

CODE_029715:
    LDA.W #$8347                  ;$029715 |
    JMP.W CODE_JP_029654          ;$029718 |

CODE_02971B:
    LDA.W #$818B                  ;$02971B |
    JMP.W CODE_JP_029654          ;$02971E |

CODE_029721:
    RTS                           ;$029721 |

CODE_FN_029722:
    LDY.B $39                     ;$029722 |
    LDA.W $368E,Y                 ;$029724 |
    AND.W P2_CurrentXDirectionalInput,Y;$029727 |
    BEQ CODE_029763               ;$02972A |
    TAX                           ;$02972C |
    LDA.W $7495,Y                 ;$02972D |
    CMP.W #$0004                  ;$029730 |
    BNE CODE_029752               ;$029733 |
    LDA.W $7485,Y                 ;$029735 |
    CMP.W $36FA,Y                 ;$029738 |
    BEQ CODE_02974C               ;$02973B |
    LDA.W #$0028                  ;$02973D |
    JSL.L CODE_FL_03EBC9          ;$029740 |
    LDY.B $39                     ;$029744 |
    BCC CODE_029763               ;$029746 |
    JSL.L CODE_FL_03ACE9          ;$029748 |

CODE_02974C:
    LDA.W #$823C                  ;$02974C |
    JMP.W CODE_JP_029654          ;$02974F |

CODE_029752:
    LDA.W #$0028                  ;$029752 |
    JSL.L CODE_FL_03EBC9          ;$029755 |
    LDY.B $39                     ;$029759 |
    BCS CODE_02974C               ;$02975B |
    LDA.W #$818B                  ;$02975D |
    JMP.W CODE_JP_029654          ;$029760 |

CODE_029763:
    TYX                           ;$029763 |
    LDA.B $A2,X                   ;$029764 |
    BNE CODE_02976E               ;$029766 |
    LDA.W #$80AE                  ;$029768 |
    JMP.W CODE_JP_029654          ;$02976B |

CODE_02976E:
    RTS                           ;$02976E |

CODE_FN_02976F:
    LDX.B $39                     ;$02976F |
    LDA.W $368E,X                 ;$029771 |
    AND.W P2_CurrentXDirectionalInput,X;$029774 |
    BEQ CODE_02978B               ;$029777 |
    STA.B IdentifySNES            ;$029779 |
    TAX                           ;$02977B |
    LDA.W #$0028                  ;$02977C |
    JSL.L CODE_FL_03EBC9          ;$02977F |
    BCC CODE_02978B               ;$029783 |
    LDA.W #$823C                  ;$029785 |
    JMP.W CODE_JP_029654          ;$029788 |

CODE_02978B:
    LDX.B $39                     ;$02978B |
    DEC.W Obj_VAR2,X              ;$02978D |
    BPL CODE_0297A0               ;$029790 |
    LDY.W #$818B                  ;$029792 |
    LDA.B $A2,X                   ;$029795 |
    BNE CODE_02979C               ;$029797 |
    LDY.W #$80AE                  ;$029799 |

CODE_02979C:
    TYA                           ;$02979C |
    JMP.W CODE_JP_029654          ;$02979D |

CODE_0297A0:
    LDY.B $39                     ;$0297A0 |
    RTS                           ;$0297A2 |

CODE_FN_0297A3:
    LDY.B $39                     ;$0297A3 |
    LDA.W $368E,Y                 ;$0297A5 |
    AND.W ButtonMap_P2MoveLR,Y    ;$0297A8 |
    CLC                           ;$0297AB |
    BEQ CODE_0297B2               ;$0297AC |
    STA.W $36E2,Y                 ;$0297AE |
    SEC                           ;$0297B1 |

CODE_0297B2:
    RTS                           ;$0297B2 |

CODE_FN_0297B3:
    JMP.W CODE_FN_0297A3          ;$0297B3 |

CODE_FN_0297B6:
    LDY.B $39                     ;$0297B6 |
    TYX                           ;$0297B8 |
    LDY.W #$818B                  ;$0297B9 |
    LDA.W $368E,X                 ;$0297BC |
    BIT.W ButtonMap_P2MoveLR,X    ;$0297BF |
    BNE CODE_0297E6               ;$0297C2 |
    AND.W P2_CurrentXDirectionalInput,X;$0297C4 |
    BEQ CODE_0297F1               ;$0297C7 |
    XBA                           ;$0297C9 |
    TAX                           ;$0297CA |
    LDA.L DATA8_03B009,X          ;$0297CB |
    LDX.B $39                     ;$0297CF |
    AND.W #$FF00                  ;$0297D1 |
    BEQ CODE_0297F1               ;$0297D4 |
    LDY.W #$8347                  ;$0297D6 |
    CMP.W $36FA,X                 ;$0297D9 |
    BNE CODE_0297E6               ;$0297DC |
    LDA.W $7509,X                 ;$0297DE |
    BNE CODE_0297EB               ;$0297E1 |
    LDY.W #$823C                  ;$0297E3 |

CODE_0297E6:
    TYA                           ;$0297E6 |
    TXY                           ;$0297E7 |
    JMP.W CODE_JP_029654          ;$0297E8 |

CODE_0297EB:
    LDA.W $368E,X                 ;$0297EB |
    AND.W P2_CurrentXDirectionalInput,X;$0297EE |

CODE_0297F1:
    STA.W $7509,X                 ;$0297F1 |
    LDY.W #$80AE                  ;$0297F4 |
    LDA.B $A2,X                   ;$0297F7 |
    BEQ CODE_0297E6               ;$0297F9 |
    TXY                           ;$0297FB |
    RTS                           ;$0297FC |

CODE_FN_0297FD:
    LDY.B $39                     ;$0297FD |
    LDA.W AbilityTable,Y          ;$0297FF |
    CMP.W #$0013                  ;$029802 |
    BNE CODE_029815               ;$029805 |
    LDA.W $368E,Y                 ;$029807 |
    AND.W #$0800                  ;$02980A |
    BEQ CODE_029815               ;$02980D |
    LDA.W #$EBA3                  ;$02980F |
    JMP.W CODE_JP_029654          ;$029812 |

CODE_029815:
    RTS                           ;$029815 |

CODE_FN_029816:
    LDY.B $39                     ;$029816 |
    JSL.L CODE_FL_00EE0D          ;$029818 |
    BEQ CODE_029826               ;$02981C |
    LDA.W $368E,Y                 ;$02981E |
    AND.W ButtonMap_P2Crouch,Y    ;$029821 |
    BNE CODE_029827               ;$029824 |

CODE_029826:
    RTS                           ;$029826 |

CODE_029827:
    LDA.W #$82F1                  ;$029827 |
    JMP.W CODE_JP_029654          ;$02982A |

CODE_FN_02982D:
    LDY.B $39                     ;$02982D |
    LDA.W $368E,Y                 ;$02982F |
    AND.W ButtonMap_P2Crouch,Y    ;$029832 |
    BEQ CODE_029838               ;$029835 |
    RTS                           ;$029837 |

CODE_029838:
    LDA.W #$80AE                  ;$029838 |
    LDX.W $74C9,Y                 ;$02983B |
    BEQ CODE_029843               ;$02983E |
    LDA.W #$818B                  ;$029840 |

CODE_029843:
    JMP.W CODE_JP_029654          ;$029843 |

CODE_FN_029846:
    LDY.B $39                     ;$029846 |
    LDX.W #$0000                  ;$029848 |
    LDA.W $748D,Y                 ;$02984B |
    BNE CODE_02985B               ;$02984E |
    LDX.W AbilityTable,Y          ;$029850 |
    LDA.L DATA8_02985E,X          ;$029853 |
    AND.W #$00FF                  ;$029857 |
    TAX                           ;$02985A |

CODE_02985B:
    JMP.W (DATA8_029877,X)        ;$02985B |

DATA8_02985E:
    db $00,$00,$00,$00,$00,$00,$02,$00;$02985E |
    db $00,$00,$00,$00,$00,$00,$00,$00;$029866 |
    db $00,$00,$00,$00,$00,$00,$00,$00;$02986E |
    db $00                        ;$029876 |

DATA8_029877:
    db $7B,$98,$9F,$98            ;$029877 |
    LDX.B $39                     ;$02987B |
    LDA.W P1_Frame_Gameplay,X     ;$02987D |
    AND.W ButtonMap_P2Shield,X    ;$029880 |
    BNE CODE_029886               ;$029883 |
    RTS                           ;$029885 |

CODE_029886:
    JSL.L CODE_FL_05843C          ;$029886 |
    LDA.W AbilityTable,Y          ;$02988A |
    CMP.W #$0018                  ;$02988D |
    BNE CODE_029899               ;$029890 |
    SEP #$20                      ;$029892 |
    INC.W $774E                   ;$029894 |
    REP #$20                      ;$029897 |

CODE_029899:
    LDA.W #$93AC                  ;$029899 |
    JMP.W CODE_JP_029654          ;$02989C |
    LDX.B $39                     ;$02989F |
    LDA.W $36BE,X                 ;$0298A1 |
    BNE CODE_0298B2               ;$0298A4 |
    LDA.W P1_Frame_Gameplay,X     ;$0298A6 |
    AND.W ButtonMap_P2Shield,X    ;$0298A9 |
    BEQ CODE_0298B1               ;$0298AC |
    INC.W $36BE,X                 ;$0298AE |

CODE_0298B1:
    RTS                           ;$0298B1 |

CODE_0298B2:
    LDX.B $39                     ;$0298B2 |
    LDA.W $368E,X                 ;$0298B4 |
    AND.W ButtonMap_P2Shield,X    ;$0298B7 |
    BEQ CODE_0298D5               ;$0298BA |
    INC.W $36BE,X                 ;$0298BC |
    BPL CODE_0298C4               ;$0298BF |
    DEC.W $36BE,X                 ;$0298C1 |

CODE_0298C4:
    LDA.W AbilityTable,X          ;$0298C4 |
    CMP.W #$0006                  ;$0298C7 |
    BNE CODE_0298D4               ;$0298CA |
    LDA.W $36BE,X                 ;$0298CC |
    CMP.W #$0008                  ;$0298CF |
    BPL CODE_0298D5               ;$0298D2 |

CODE_0298D4:
    RTS                           ;$0298D4 |

CODE_0298D5:
    JSL.L CODE_FL_05843C          ;$0298D5 |
    LDA.W #$93AC                  ;$0298D9 |
    JMP.W CODE_JP_029654          ;$0298DC |

CODE_FN_0298DF:
    LDY.B $39                     ;$0298DF |
    LDA.W $7469,Y                 ;$0298E1 |
    BNE CODE_0298F9               ;$0298E4 |
    LDA.W $7465,Y                 ;$0298E6 |
    CLC                           ;$0298E9 |
    ADC.W $7461,Y                 ;$0298EA |
    BEQ CODE_0298FE               ;$0298ED |
    JSL.L CODE_FL_058151          ;$0298EF |
    LDA.W #$950A                  ;$0298F3 |
    JMP.W CODE_JP_029654          ;$0298F6 |

CODE_0298F9:
    JSL.L CODE_FL_058151          ;$0298F9 |
    RTS                           ;$0298FD |

CODE_0298FE:
    LDA.W $750D,Y                 ;$0298FE |
    BEQ CODE_029908               ;$029901 |
    DEC A                         ;$029903 |
    STA.W $750D,Y                 ;$029904 |

CODE_029907:
    RTS                           ;$029907 |

CODE_029908:
    LDA.W $368E,Y                 ;$029908 |
    AND.W ButtonMap_P2Shield,Y    ;$02990B |
    BNE CODE_029907               ;$02990E |
    JSL.L CODE_FL_058151          ;$029910 |
    LDA.W #$94D7                  ;$029914 |
    JMP.W CODE_JP_029654          ;$029917 |

CODE_FN_02991A:
    LDY.B $39                     ;$02991A |
    JSL.L CODE_FL_00EE0D          ;$02991C |
    BEQ CODE_029938               ;$029920 |
    LDA.W $368E,Y                 ;$029922 |
    BIT.W #$0400                  ;$029925 |
    BEQ CODE_029938               ;$029928 |
    LDA.W P1_Frame_Gameplay,Y     ;$02992A |
    AND.W ButtonMap_P2Attack,Y    ;$02992D |
    BEQ CODE_029938               ;$029930 |
    LDA.W #$8A98                  ;$029932 |
    JMP.W CODE_JP_029654          ;$029935 |

CODE_029938:
    RTS                           ;$029938 |

CODE_FN_029939:
    LDY.B $39                     ;$029939 |
    LDA.W P1_Frame_Gameplay,Y     ;$02993B |
    AND.W ButtonMap_P2Attack,Y    ;$02993E |
    BNE CODE_029944               ;$029941 |
    RTS                           ;$029943 |

CODE_029944:
    LDA.W $36C6,Y                 ;$029944 |
    BNE CODE_029971               ;$029947 |
    LDA.W $7491,Y                 ;$029949 |
    CMP.W #$0004                  ;$02994C |
    BNE CODE_029965               ;$02994F |
    LDA.W $368E,Y                 ;$029951 |
    AND.W P2_CurrentXDirectionalInput,Y;$029954 |
    BEQ CODE_029965               ;$029957 |
    LDA.W #$0002                  ;$029959 |
    STA.W $7541,Y                 ;$02995C |
    LDA.W #$84BA                  ;$02995F |
    JMP.W CODE_JP_029654          ;$029962 |

CODE_029965:
    LDA.W #$0000                  ;$029965 |
    STA.W $7541,Y                 ;$029968 |
    LDA.W #$83E7                  ;$02996B |
    JMP.W CODE_JP_029654          ;$02996E |

CODE_029971:
    LDA.W #$8CB3                  ;$029971 |
    JMP.W CODE_JP_029654          ;$029974 |

CODE_FN_029977:
    LDY.B $39                     ;$029977 |
    LDA.W $74BD,Y                 ;$029979 |
    BNE CODE_02998B               ;$02997C |
    LDA.W $7565                   ;$02997E |
    BEQ CODE_02998B               ;$029981 |
    LDA.W $368E,Y                 ;$029983 |
    AND.W #$0800                  ;$029986 |
    BNE CODE_02998C               ;$029989 |

CODE_02998B:
    RTS                           ;$02998B |

CODE_02998C:
    TYA                           ;$02998C |
    EOR.W #$0006                  ;$02998D |
    TAX                           ;$029990 |
    LDA.W Obj_Table623C,X         ;$029991 |
    BMI CODE_02998B               ;$029994 |
    LDA.W $36EA,X                 ;$029996 |
    BEQ CODE_0299A3               ;$029999 |
    LDA.W Obj_YSpeed,Y            ;$02999B |
    CMP.W #$00A0                  ;$02999E |
    BMI CODE_02998B               ;$0299A1 |

CODE_0299A3:
    LDA.W $7491,X                 ;$0299A3 |
    CMP.W #$001C                  ;$0299A6 |
    BEQ CODE_02998B               ;$0299A9 |
    JSL.L CODE_FL_03BD9E          ;$0299AB |
    LDA.W #$8597                  ;$0299AF |
    JMP.W CODE_JP_029654          ;$0299B2 |

CODE_FN_0299B5:
    LDY.B $39                     ;$0299B5 |
    LDA.W $748D,Y                 ;$0299B7 |
    BEQ CODE_0299E8               ;$0299BA |
    LDA.W $36C6,Y                 ;$0299BC |
    BEQ CODE_0299CA               ;$0299BF |
    LDA.W $768B,Y                 ;$0299C1 |
    BEQ CODE_029A0C               ;$0299C4 |
    DEC A                         ;$0299C6 |
    STA.W $768B,Y                 ;$0299C7 |

CODE_0299CA:
    TYX                           ;$0299CA |
    DEC.W Obj_VAR4,X              ;$0299CB |
    BPL CODE_0299E8               ;$0299CE |
    LDA.W #$000F                  ;$0299D0 |
    STA.W Obj_VAR4,Y              ;$0299D3 |
    LDA.W ButtonMap_P2Attack,Y    ;$0299D6 |
    AND.W $368E,Y                 ;$0299D9 |
    BEQ CODE_0299F6               ;$0299DC |
    LDA.W Room_Bound_Offset_Y     ;$0299DE |
    CMP.W Obj_YPosition,Y         ;$0299E1 |
    BPL CODE_029A0C               ;$0299E4 |
    BRA CODE_0299F0               ;$0299E6 |

CODE_0299E8:
    LDA.W ButtonMap_P2Attack,Y    ;$0299E8 |
    AND.W P1_Frame_Gameplay,Y     ;$0299EB |
    BEQ CODE_029A0C               ;$0299EE |

CODE_0299F0:
    LDA.W #$9137                  ;$0299F0 |
    JMP.W CODE_JP_029654          ;$0299F3 |

CODE_0299F6:
    LDA.W Obj_VAR3,Y              ;$0299F6 |
    BEQ CODE_029A0C               ;$0299F9 |
    LDA.W ButtonMap_P2Attack,Y    ;$0299FB |
    AND.W $368E,Y                 ;$0299FE |
    BNE CODE_029A0C               ;$029A01 |
    LDA.W #$0000                  ;$029A03 |
    STA.W Obj_YSpeed,Y            ;$029A06 |
    STA.W Obj_VAR3,Y              ;$029A09 |

CODE_029A0C:
    RTS                           ;$029A0C |
    LDY.B $39                     ;$029A0D |
    TYX                           ;$029A0F |
    DEC.W Obj_VAR4,X              ;$029A10 |
    BPL CODE_029A25               ;$029A13 |
    LDA.W #$000F                  ;$029A15 |
    STA.W Obj_VAR4,Y              ;$029A18 |
    LDA.W ButtonMap_P2Attack,Y    ;$029A1B |
    AND.W $368E,Y                 ;$029A1E |
    BEQ CODE_029A33               ;$029A21 |
    BNE CODE_029A2D               ;$029A23 |

CODE_029A25:
    LDA.W ButtonMap_P2Attack,Y    ;$029A25 |
    AND.W P1_Frame_Gameplay,Y     ;$029A28 |
    BEQ CODE_029A33               ;$029A2B |

CODE_029A2D:
    LDA.W #$91EB                  ;$029A2D |
    JMP.W CODE_JP_029654          ;$029A30 |

CODE_029A33:
    LDA.W Obj_VAR3,Y              ;$029A33 |
    BEQ CODE_029A49               ;$029A36 |
    LDA.W ButtonMap_P2Attack,Y    ;$029A38 |
    AND.W $368E,Y                 ;$029A3B |
    BNE CODE_029A49               ;$029A3E |
    LDA.W #$0000                  ;$029A40 |
    STA.W Obj_YSpeed,Y            ;$029A43 |
    STA.W Obj_VAR3,Y              ;$029A46 |

CODE_029A49:
    RTS                           ;$029A49 |

CODE_FN_029A4A:
    LDY.B $39                     ;$029A4A |
    LDA.B $39                     ;$029A4C |
    EOR.W #$0006                  ;$029A4E |
    TAX                           ;$029A51 |
    LDA.W $36EA,Y                 ;$029A52 |
    BEQ CODE_029A5A               ;$029A55 |
    LDA.W #$0400                  ;$029A57 |

CODE_029A5A:
    ORA.W ButtonMap_P2Jump,Y      ;$029A5A |
    AND.W $368E,Y                 ;$029A5D |
    BNE CODE_029A85               ;$029A60 |
    LDA.W Current_SubGame         ;$029A62 |
    CMP.W #$0002                  ;$029A65 |
    BEQ CODE_029A84               ;$029A68 |
    LDA.W Obj_Table623C,X         ;$029A6A |
    BPL CODE_029A84               ;$029A6D |
    LDA.W $746D,Y                 ;$029A6F |
    ORA.W $7471,Y                 ;$029A72 |
    BEQ CODE_029A84               ;$029A75 |
    LDA.W P1_Frame_Gameplay,X     ;$029A77 |
    AND.W #$C0C0                  ;$029A7A |
    BEQ CODE_029A84               ;$029A7D |
    LDA.W #$0002                  ;$029A7F |
    BNE CODE_029A88               ;$029A82 |

CODE_029A84:
    RTS                           ;$029A84 |

CODE_029A85:
    LDA.W #$0000                  ;$029A85 |

CODE_029A88:
    STA.W Obj_VAR0,Y              ;$029A88 |
    TYX                           ;$029A8B |
    LDA.W $746D,X                 ;$029A8C |
    ORA.W $7471,X                 ;$029A8F |
    BEQ CODE_029A9A               ;$029A92 |
    LDA.W #$0001                  ;$029A94 |
    STA.W $757B                   ;$029A97 |

CODE_029A9A:
    LDA.W #$A1BC                  ;$029A9A |
    JMP.W CODE_JP_029654          ;$029A9D |

CODE_FN_029AA0:
    LDY.B $39                     ;$029AA0 |
    LDA.W $36C6,Y                 ;$029AA2 |
    BNE CODE_029ABB               ;$029AA5 |
    LDA.W ButtonMap_P2Shield,Y    ;$029AA7 |
    BEQ CODE_029ABB               ;$029AAA |
    TYA                           ;$029AAC |
    EOR.W #$0006                  ;$029AAD |
    TAX                           ;$029AB0 |
    LDA.W AbilityTable,Y          ;$029AB1 |
    BEQ CODE_029ABD               ;$029AB4 |
    CMP.W #$0014                  ;$029AB6 |
    BCC CODE_029AD1               ;$029AB9 |

CODE_029ABB:
    CLC                           ;$029ABB |
    RTS                           ;$029ABC |

CODE_029ABD:
    JSL.L CODE_FL_00EE0D          ;$029ABD |
    BEQ CODE_029ABB               ;$029AC1 |
    LDA.W P1_Frame_Gameplay,Y     ;$029AC3 |
    AND.W ButtonMap_P2Jump,Y      ;$029AC6 |
    BEQ CODE_029ABB               ;$029AC9 |
    LDA.W #$A59D                  ;$029ACB |
    JMP.W CODE_JP_029654          ;$029ACE |

CODE_029AD1:
    LDA.W P1_Frame_Gameplay,Y     ;$029AD1 |
    AND.W ButtonMap_P2Jump,Y      ;$029AD4 |
    CLC                           ;$029AD7 |
    BNE CODE_029AF2               ;$029AD8 |
    LDA.W Obj_Table623C,X         ;$029ADA |
    BPL CODE_029ABB               ;$029ADD |
    LDA.W Current_SubGame         ;$029ADF |
    CMP.W #$0002                  ;$029AE2 |
    BEQ CODE_029ABB               ;$029AE5 |
    LDA.W P1_Frame_Gameplay,X     ;$029AE7 |
    AND.W #$C0C0                  ;$029AEA |
    BEQ CODE_029ABB               ;$029AED |
    SEC                           ;$029AEF |
    BRA CODE_029B09               ;$029AF0 |

CODE_029AF2:
    LDA.W AbilityTable,Y          ;$029AF2 |
    CMP.W #$0012                  ;$029AF5 |
    BNE CODE_029B08               ;$029AF8 |
    LDA.W $7491,Y                 ;$029AFA |
    CMP.W #$0004                  ;$029AFD |
    BNE CODE_029B08               ;$029B00 |
    LDA.W #$E92F                  ;$029B02 |
    JMP.W CODE_JP_029654          ;$029B05 |

CODE_029B08:
    CLC                           ;$029B08 |

CODE_029B09:
    PHP                           ;$029B09 |
    LDA.W Current_SubGame         ;$029B0A |
    CMP.W #$0002                  ;$029B0D |
    BEQ CODE_029B17               ;$029B10 |
    LDA.W Obj_Table623C,X         ;$029B12 |
    BMI CODE_029B1E               ;$029B15 |

CODE_029B17:
    PLP                           ;$029B17 |
    LDA.W #$A49D                  ;$029B18 |
    JMP.W CODE_JP_029654          ;$029B1B |

CODE_029B1E:
    PLP                           ;$029B1E |
    LDA.W #$0000                  ;$029B1F |
    ROL A                         ;$029B22 |
    STA.W $7AC1                   ;$029B23 |
    LDA.W #$0001                  ;$029B26 |
    STA.W $7449,Y                 ;$029B29 |
    LDA.W #$A53B                  ;$029B2C |
    JMP.W CODE_JP_029654          ;$029B2F |

CODE_FN_029B32:
    RTS                           ;$029B32 |
    LDX.B $39                     ;$029B33 |
    STZ.W $74B1,X                 ;$029B35 |
    LDA.W $368E,X                 ;$029B38 |
    BIT.W ButtonMap_P2Attack,X    ;$029B3B |
    BNE CODE_029B53               ;$029B3E |
    BIT.W #$0800                  ;$029B40 |
    BNE CODE_029B5B               ;$029B43 |

CODE_029B45:
    BIT.W #$0300                  ;$029B45 |
    BEQ CODE_029B50               ;$029B48 |
    LDA.W #$818B                  ;$029B4A |
    JMP.W CODE_JP_029654          ;$029B4D |

CODE_029B50:
    LDY.B $39                     ;$029B50 |
    RTS                           ;$029B52 |

CODE_029B53:
    INC.W $74B1,X                 ;$029B53 |
    BIT.W #$0400                  ;$029B56 |
    BNE CODE_029B45               ;$029B59 |

CODE_029B5B:
    AND.W #$0300                  ;$029B5B |
    BEQ CODE_029B63               ;$029B5E |
    LDA.W #$0002                  ;$029B60 |

CODE_029B63:
    STA.W $74AD,X                 ;$029B63 |
    PLA                           ;$029B66 |
    JMP.W CODE_JP_0283E7          ;$029B67 |
    LDX.B $39                     ;$029B6A |
    LDA.W $368E,X                 ;$029B6C |
    BIT.W #$0400                  ;$029B6F |
    BNE CODE_029B7E               ;$029B72 |
    BIT.W ButtonMap_P1Jump        ;$029B74 |
    BNE CODE_029B8A               ;$029B77 |
    BIT.W #$0800                  ;$029B79 |
    BNE CODE_029B8A               ;$029B7C |

CODE_029B7E:
    BIT.W #$0300                  ;$029B7E |
    BNE CODE_029B87               ;$029B81 |
    LDA.B $A4                     ;$029B83 |
    BEQ CODE_029BA7               ;$029B85 |

CODE_029B87:
    LDY.B $39                     ;$029B87 |
    RTS                           ;$029B89 |

CODE_029B8A:
    LDY.W #$0002                  ;$029B8A |
    BIT.W #$0300                  ;$029B8D |
    BEQ CODE_029B95               ;$029B90 |
    LDY.W #$0000                  ;$029B92 |

CODE_029B95:
    STX.W $74AF                   ;$029B95 |
    STZ.W $74B1,X                 ;$029B98 |
    BIT.W #$0800                  ;$029B9B |
    BNE CODE_029BA3               ;$029B9E |
    INC.W $74B1,X                 ;$029BA0 |

CODE_029BA3:
    PLA                           ;$029BA3 |
    JMP.W CODE_JP_0283E7          ;$029BA4 |

CODE_029BA7:
    PLA                           ;$029BA7 |
    JMP.W CODE_JP_0280AE          ;$029BA8 |

CODE_FN_029BAB:
    LDY.B $39                     ;$029BAB |
    LDA.W $7509,Y                 ;$029BAD |
    BMI CODE_029BC7               ;$029BB0 |
    DEC A                         ;$029BB2 |
    STA.W $7509,Y                 ;$029BB3 |
    BNE CODE_029BC7               ;$029BB6 |
    JSL.L CODE_FL_019B9F          ;$029BB8 |
    LDY.B $39                     ;$029BBC |
    BCC CODE_029BC7               ;$029BBE |
    TYX                           ;$029BC0 |
    INC.W $7459,X                 ;$029BC1 |
    INC.W $7469,X                 ;$029BC4 |

CODE_029BC7:
    RTS                           ;$029BC7 |
    LDY.B $39                     ;$029BC8 |
    LDA.W $750D,Y                 ;$029BCA |
    BMI CODE_029BE1               ;$029BCD |
    DEC A                         ;$029BCF |
    STA.W $750D,Y                 ;$029BD0 |
    BNE CODE_029BE1               ;$029BD3 |
    LDA.W #$0005                  ;$029BD5 |
    STA.W $747D,Y                 ;$029BD8 |
    LDA.W #$FFFF                  ;$029BDB |
    STA.W $750D,Y                 ;$029BDE |

CODE_029BE1:
    RTL                           ;$029BE1 |

CODE_FN_029BE2:
    LDY.B $39                     ;$029BE2 |
    LDA.W P1_Frame_Gameplay,Y     ;$029BE4 |
    AND.W ButtonMap_P2Summon,Y    ;$029BE7 |
    BEQ CODE_029C2A               ;$029BEA |
    LDA.W Current_SubGame         ;$029BEC |
    CMP.W #$0005                  ;$029BEF |
    BNE CODE_029C2A               ;$029BF2 |
    LDA.W $7B20                   ;$029BF4 |
    AND.W #$00FF                  ;$029BF7 |
    CMP.W #$0001                  ;$029BFA |
    BMI CODE_029C2A               ;$029BFD |
    BNE CODE_029C0C               ;$029BFF |
    LDX.W AbilityTable,Y          ;$029C01 |
    BEQ CODE_029C0C               ;$029C04 |
    JSL.L CODE_FL_CFA9A8          ;$029C06 |
    BNE CODE_029C2A               ;$029C0A |

CODE_029C0C:
    LDA.W P1_Frame_Gameplay,Y     ;$029C0C |
    AND.W ButtonMap_P2Summon,Y    ;$029C0F |
    STA.W Obj_VAR3,Y              ;$029C12 |
    LDA.W $7491,Y                 ;$029C15 |
    CMP.W #$0046                  ;$029C18 |
    SEC                           ;$029C1B |
    BEQ CODE_029C2B               ;$029C1C |
    LDA.W #$0001                  ;$029C1E |
    STA.W $757B                   ;$029C21 |
    LDA.W #$8B69                  ;$029C24 |
    JMP.W CODE_JP_029654          ;$029C27 |

CODE_029C2A:
    CLC                           ;$029C2A |

CODE_029C2B:
    RTS                           ;$029C2B |

CODE_FN_029C2C:
    LDY.B $39                     ;$029C2C |
    LDA.W P1_Frame_Gameplay,Y     ;$029C2E |
    AND.W #$D080                  ;$029C31 |
    BEQ CODE_029C3E               ;$029C34 |
    LDA.W #$0000                  ;$029C36 |
    STA.W Obj_VAR5,Y              ;$029C39 |
    BRA CODE_029C6F               ;$029C3C |

CODE_029C3E:
    LDA.W ButtonMap_P2Summon,Y    ;$029C3E |
    ORA.W #$0330                  ;$029C41 |
    AND.W P1_Frame_Gameplay,Y     ;$029C44 |
    BEQ CODE_029C6F               ;$029C47 |
    LDA.W $7B20                   ;$029C49 |
    AND.W #$00FF                  ;$029C4C |
    CMP.W #$0001                  ;$029C4F |
    BMI CODE_029C6F               ;$029C52 |
    BNE CODE_029C61               ;$029C54 |
    LDX.W AbilityTable,Y          ;$029C56 |
    BEQ CODE_029C61               ;$029C59 |
    JSL.L CODE_FL_CFA9A8          ;$029C5B |
    BNE CODE_029C6F               ;$029C5F |

CODE_029C61:
    LDA.W ButtonMap_P2Summon,Y    ;$029C61 |
    ORA.W #$0330                  ;$029C64 |
    AND.W $368E,Y                 ;$029C67 |
    STA.W Obj_VAR3,Y              ;$029C6A |
    SEC                           ;$029C6D |
    RTS                           ;$029C6E |

CODE_029C6F:
    CLC                           ;$029C6F |
    RTS                           ;$029C70 |

CODE_FL_029C71:
    STA.W AbilityTable,Y          ;$029C71 |

CODE_FL_029C74:
    PHA                           ;$029C74 |
    PHY                           ;$029C75 |
    TYX                           ;$029C76 |
    JSL.L CODE_FL_039740          ;$029C77 |
    PLY                           ;$029C7B |
    PLA                           ;$029C7C |
    STA.B $28                     ;$029C7D |
    STY.B DSP_EVOLL               ;$029C7F |
    TYX                           ;$029C81 |
    STZ.W $7509,X                 ;$029C82 |
    STZ.W $750D,X                 ;$029C85 |
    STZ.W $7511,X                 ;$029C88 |
    STZ.W $7515,X                 ;$029C8B |
    STZ.W $7519,X                 ;$029C8E |
    STZ.W $7465,X                 ;$029C91 |
    STZ.W $7469,X                 ;$029C94 |
    STZ.W $7475,X                 ;$029C97 |
    STZ.W $7479,X                 ;$029C9A |
    STZ.W $36BE,X                 ;$029C9D |
    STZ.W $34D1,X                 ;$029CA0 |
    STZ.W $747D,X                 ;$029CA3 |
    STZ.W $7545,X                 ;$029CA6 |
    STZ.W $7633,X                 ;$029CA9 |
    STZ.W $752D,X                 ;$029CAC |
    STZ.W $7435,X                 ;$029CAF |
    TAX                           ;$029CB2 |
    ASL A                         ;$029CB3 |
    PHA                           ;$029CB4 |
    SEP #$20                      ;$029CB5 |
    LDA.L DATA8_C4624D,X          ;$029CB7 |
    STA.B $86                     ;$029CBB |
    LDA.L DATA8_C46298,X          ;$029CBD |
    STA.B $8C                     ;$029CC1 |
    LDA.L DATA8_C462E3,X          ;$029CC3 |
    STA.B $92                     ;$029CC7 |
    LDA.L DATA8_C461B7,X          ;$029CC9 |
    STA.B $7A                     ;$029CCD |
    LDA.L DATA8_C46202,X          ;$029CCF |
    STA.B $80                     ;$029CD3 |
    LDA.L DATA8_C462FC,X          ;$029CD5 |
    STA.W $7523                   ;$029CD9 |
    STZ.W $7524                   ;$029CDC |
    REP #$20                      ;$029CDF |
    STZ.W $751F                   ;$029CE1 |
    PLX                           ;$029CE4 |
    LDA.L DATA8_C4621B,X          ;$029CE5 |
    STA.B $84                     ;$029CE9 |
    LDA.L DATA8_C46266,X          ;$029CEB |
    STA.B $8A                     ;$029CEF |
    LDA.L DATA8_C462B1,X          ;$029CF1 |
    STA.B $90                     ;$029CF5 |
    LDA.L DATA8_C46185,X          ;$029CF7 |
    STA.B $78                     ;$029CFB |
    LDA.L DATA8_C461D0,X          ;$029CFD |
    STA.B $7E                     ;$029D01 |
    LDY.B DSP_EVOLL               ;$029D03 |
    LDA.W #$0000                  ;$029D05 |
    STA.W $748D,Y                 ;$029D08 |
    JSL.L CODE_FL_03D61D          ;$029D0B |
    JSL.L CODE_FL_058182          ;$029D0F |
    JSL.L CODE_FL_059AE3          ;$029D13 |
    LDY.B DSP_EVOLL               ;$029D17 |
    LDX.W AbilityTable,Y          ;$029D19 |
    BEQ CODE_029D28               ;$029D1C |
    LDA.L UNREACH_CFA9FD,X        ;$029D1E |
    AND.W #$00FF                  ;$029D22 |
    STA.W ButtonMap_P2SelectAbility,Y;$029D25 |

CODE_029D28:
    JSL.L CODE_FL_03EB9A          ;$029D28 |
    LDY.B $39                     ;$029D2C |
    RTL                           ;$029D2E |

CODE_FL_029D2F:
    STA.W AbilityTable,Y          ;$029D2F |
    PHA                           ;$029D32 |
    PHY                           ;$029D33 |
    TYX                           ;$029D34 |
    JSL.L CODE_FL_039740          ;$029D35 |
    PLY                           ;$029D39 |
    PLA                           ;$029D3A |
    STA.B $28                     ;$029D3B |
    STY.B DSP_EVOLL               ;$029D3D |
    TYX                           ;$029D3F |
    STZ.W $7509,X                 ;$029D40 |
    STZ.W $750D,X                 ;$029D43 |
    STZ.W $7511,X                 ;$029D46 |
    STZ.W $7515,X                 ;$029D49 |
    STZ.W $7519,X                 ;$029D4C |
    STZ.W $7465,X                 ;$029D4F |
    STZ.W $7469,X                 ;$029D52 |
    STZ.W $7475,X                 ;$029D55 |
    STZ.W $7479,X                 ;$029D58 |
    STZ.W $36BE,X                 ;$029D5B |
    STZ.W $34D1,X                 ;$029D5E |
    STZ.W $747D,X                 ;$029D61 |
    STZ.W $7545,X                 ;$029D64 |
    STZ.W $7633,X                 ;$029D67 |
    TAX                           ;$029D6A |
    ASL A                         ;$029D6B |
    STA.B $2A                     ;$029D6C |
    LDA.W #$0002                  ;$029D6E |
    STA.W $7435,Y                 ;$029D71 |
    LDA.L DATA8_C4DEF3,X          ;$029D74 |
    AND.W #$00FF                  ;$029D78 |
    STA.W Obj_SpriteMapBank,Y     ;$029D7B |
    LDA.L DATA8_C462FC,X          ;$029D7E |
    AND.W #$00FF                  ;$029D82 |
    STA.W $7521,Y                 ;$029D85 |
    LDA.B DSP_EVOLL               ;$029D88 |
    LSR A                         ;$029D8A |
    CLC                           ;$029D8B |
    ADC.B DSP_EVOLL               ;$029D8C |
    TAY                           ;$029D8E |
    SEP #$20                      ;$029D8F |
    LDA.L DATA8_C4DF9E,X          ;$029D91 |
    STA.W $377D,Y                 ;$029D95 |
    LDA.L DATA8_C4DF2C,X          ;$029D98 |
    STA.W $3783,Y                 ;$029D9C |
    LDA.L DATA8_C4DFD7,X          ;$029D9F |
    STA.W $378F,Y                 ;$029DA3 |
    LDA.L DATA8_C4E010,X          ;$029DA6 |
    STA.W $3795,Y                 ;$029DAA |
    LDA.L DATA8_C4DF65,X          ;$029DAD |
    REP #$20                      ;$029DB1 |
    AND.W #$00FF                  ;$029DB3 |
    PHA                           ;$029DB6 |
    LDX.B $2A                     ;$029DB7 |
    LDA.L DATA8_C4DF77,X          ;$029DB9 |
    STA.W $377B,Y                 ;$029DBD |
    LDA.L DATA8_C4DF05,X          ;$029DC0 |
    STA.W $3781,Y                 ;$029DC4 |
    LDA.L DATA8_C4DFB0,X          ;$029DC7 |
    STA.W $378D,Y                 ;$029DCB |
    LDA.L DATA8_C4DFE9,X          ;$029DCE |
    STA.W $3793,Y                 ;$029DD2 |
    LDY.B DSP_EVOLL               ;$029DD5 |
    LDA.L DATA8_C4DF3E,X          ;$029DD7 |
    PHA                           ;$029DDB |
    LDA.L DATA8_C4DECC,X          ;$029DDC |
    STA.W Obj_SpriteMapAddr,Y     ;$029DE0 |
    LDA.L DATA8_C4E022,X          ;$029DE3 |
    STA.W $755D,Y                 ;$029DE7 |
    LDA.L DATA8_C4E094,X          ;$029DEA |
    STA.W $7549,Y                 ;$029DEE |
    LDA.L DATA8_C4E0BA,X          ;$029DF1 |
    STA.W $379A,Y                 ;$029DF5 |
    LDA.L DATA8_C4E0E0,X          ;$029DF8 |
    STA.W $379E,Y                 ;$029DFC |
    PLX                           ;$029DFF |
    PLA                           ;$029E00 |
    JSL.L CODE_FL_059B3E          ;$029E01 |
    JSL.L CODE_FL_059B4B          ;$029E05 |
    LDY.B DSP_EVOLL               ;$029E09 |
    LDA.W #$0000                  ;$029E0B |
    STA.W $748D,Y                 ;$029E0E |
    JSL.L CODE_FL_03D61D          ;$029E11 |
    JSL.L CODE_FL_058182          ;$029E15 |
    LDY.B DSP_EVOLL               ;$029E19 |
    LDA.W #$ADDB                  ;$029E1B |
    JSL.L CODE_FL_05ABD0          ;$029E1E |
    LDX.W AbilityTable,Y          ;$029E22 |
    BEQ CODE_029E31               ;$029E25 |
    LDA.L UNREACH_CFA9FD,X        ;$029E27 |
    AND.W #$00FF                  ;$029E2B |
    STA.W ButtonMap_P2SelectAbility,Y;$029E2E |

CODE_029E31:
    JSL.L CODE_FL_03EB9A          ;$029E31 |
    LDY.B $39                     ;$029E35 |
    RTL                           ;$029E37 |

DATA8_029E38:
    db $99,$3C,$63,$4C,$D9,$8D    ;$029E38 |

CODE_JP_029E3E:
    BMI CODE_JP_029E62            ;$029E3E |

CODE_JP_029E40:
    LDA.W $368E,Y                 ;$029E40 |
    AND.W P2_CurrentXDirectionalInput,Y;$029E43 |
    BEQ CODE_JP_029E53            ;$029E46 |
    LDA.W #$823C                  ;$029E48 |
    STA.W Obj_TickCallbackAddr,Y  ;$029E4B |
    JMP.W CODE_JP_028DD9          ;$029E4E |

CODE_JP_029E51:
    BMI CODE_JP_029E62            ;$029E51 |

CODE_JP_029E53:
    LDA.W #$0000                  ;$029E53 |

CODE_JP_029E56:
    STA.W $753D,Y                 ;$029E56 |
    LDA.W #$8824                  ;$029E59 |
    STA.W Obj_TickCallbackAddr,Y  ;$029E5C |
    JMP.W CODE_JP_028DD9          ;$029E5F |

CODE_JP_029E62:
    LDA.W #$0002                  ;$029E62 |
    STA.W $753D,Y                 ;$029E65 |
    LDA.W #$8824                  ;$029E68 |
    STA.W Obj_TickCallbackAddr,Y  ;$029E6B |
    JMP.W CODE_JP_028DD9          ;$029E6E |

CODE_JP_029E71:
    LDA.W #$0004                  ;$029E71 |
    STA.W $753D,Y                 ;$029E74 |

CODE_JP_029E77:
    LDA.W #$8824                  ;$029E77 |
    STA.W Obj_TickCallbackAddr,Y  ;$029E7A |
    JMP.W CODE_JP_028DD9          ;$029E7D |

CODE_JP_029E80:
    LDA.W #$000A                  ;$029E80 |
    STA.W $753D,Y                 ;$029E83 |
    LDA.W #$8824                  ;$029E86 |
    STA.W Obj_TickCallbackAddr,Y  ;$029E89 |
    JMP.W CODE_JP_028DD9          ;$029E8C |

CODE_JP_029E8F:
    LDA.W #$8658                  ;$029E8F |
    STA.W Obj_TickCallbackAddr,Y  ;$029E92 |
    JMP.W CODE_JP_028DA5          ;$029E95 |

CODE_JP_029E98:
    LDA.W $36EA,Y                 ;$029E98 |
    BEQ CODE_029EB4               ;$029E9B |
    LDA.W $74C9,Y                 ;$029E9D |
    BEQ CODE_029EAB               ;$029EA0 |
    LDA.W #$818B                  ;$029EA2 |
    STA.W Obj_TickCallbackAddr,Y  ;$029EA5 |
    JMP.W CODE_JP_028DD9          ;$029EA8 |

CODE_029EAB:
    LDA.W #$80AE                  ;$029EAB |
    STA.W Obj_TickCallbackAddr,Y  ;$029EAE |
    JMP.W CODE_JP_028DD9          ;$029EB1 |

CODE_029EB4:
    LDA.W #$8658                  ;$029EB4 |
    STA.W Obj_TickCallbackAddr,Y  ;$029EB7 |
    JMP.W CODE_JP_028DD9          ;$029EBA |
    LDA.W $7541,Y                 ;$029EBD |
    BEQ CODE_029ECB               ;$029EC0 |
    LDA.W #$823C                  ;$029EC2 |
    STA.W Obj_TickCallbackAddr,Y  ;$029EC5 |
    JMP.W CODE_JP_028DD9          ;$029EC8 |

CODE_029ECB:
    LDA.W #$818B                  ;$029ECB |
    STA.W Obj_TickCallbackAddr,Y  ;$029ECE |
    JMP.W CODE_JP_028DD9          ;$029ED1 |

CODE_JP_029ED4:
    LDA.W $36EA,Y                 ;$029ED4 |
    BEQ CODE_029EE4               ;$029ED7 |
    LDA.W $74C9,Y                 ;$029ED9 |
    BEQ CODE_029EE1               ;$029EDC |
    JMP.W CODE_JP_02818B          ;$029EDE |

CODE_029EE1:
    JMP.W CODE_JP_0280AE          ;$029EE1 |

CODE_029EE4:
    JMP.W CODE_JP_028658          ;$029EE4 |

CODE_JP_029EE7:
    LDA.W $36EA,Y                 ;$029EE7 |
    BEQ CODE_029EF7               ;$029EEA |
    LDA.W $74C9,Y                 ;$029EEC |
    BEQ CODE_029EF4               ;$029EEF |
    JMP.W CODE_JP_02818B          ;$029EF1 |

CODE_029EF4:
    JMP.W CODE_JP_0280AE          ;$029EF4 |

CODE_029EF7:
    JMP.W CODE_JP_02EBA3          ;$029EF7 |

CODE_JP_029EFA:
    LDA.W $36EA,Y                 ;$029EFA |
    BEQ CODE_029F11               ;$029EFD |
    JSR.W CODE_FN_029846          ;$029EFF |
    JSR.W CODE_FN_02991A          ;$029F02 |
    JSR.W CODE_FN_029939          ;$029F05 |
    JSR.W CODE_FN_029816          ;$029F08 |
    JSR.W CODE_FN_02965C          ;$029F0B |
    JMP.W CODE_JP_028DA5          ;$029F0E |

CODE_029F11:
    JSR.W CODE_FN_029846          ;$029F11 |
    JSR.W CODE_FN_0299B5          ;$029F14 |
    LDA.W P1_Frame_Gameplay,Y     ;$029F17 |
    BIT.W #$0C00                  ;$029F1A |
    BNE CODE_029F27               ;$029F1D |
    AND.W P2_CurrentXDirectionalInput,Y;$029F1F |
    BEQ CODE_029F27               ;$029F22 |
    JMP.W CODE_JP_029E8F          ;$029F24 |

CODE_029F27:
    JMP.W CODE_JP_028DA5          ;$029F27 |

CODE_JP_029F2A:
    LDA.W $36EA,Y                 ;$029F2A |
    BEQ CODE_029F3E               ;$029F2D |
    JSR.W CODE_FN_02991A          ;$029F2F |
    JSR.W CODE_FN_029939          ;$029F32 |
    JSR.W CODE_FN_029816          ;$029F35 |
    JSR.W CODE_FN_02965C          ;$029F38 |
    JMP.W CODE_JP_028DA5          ;$029F3B |

CODE_029F3E:
    JSR.W CODE_FN_0299B5          ;$029F3E |
    LDA.W P1_Frame_Gameplay,Y     ;$029F41 |
    AND.W P2_CurrentXDirectionalInput,Y;$029F44 |
    BEQ CODE_029F4C               ;$029F47 |
    JMP.W CODE_JP_029E8F          ;$029F49 |

CODE_029F4C:
    JMP.W CODE_JP_028DA5          ;$029F4C |

CODE_JP_029F4F:
    LDA.W $36EA,Y                 ;$029F4F |
    BEQ CODE_029F5D               ;$029F52 |
    JSR.W CODE_FN_029939          ;$029F54 |
    JSR.W CODE_FN_029816          ;$029F57 |
    JMP.W CODE_JP_028DA5          ;$029F5A |

CODE_029F5D:
    JSR.W CODE_FN_029846          ;$029F5D |
    JSR.W CODE_FN_0299B5          ;$029F60 |
    JMP.W CODE_JP_028DA5          ;$029F63 |
    LDA.W #$0000                  ;$029F66 |
    LDX.W #$8676                  ;$029F69 |
    JSL.L CODE_FL_03D687          ;$029F6C |
    JSL.L CODE_FL_058151          ;$029F70 |
    LDX.W #$001F                  ;$029F74 |
    LDA.W #$0004                  ;$029F77 |
    JSL.L CODE_FL_009AEB          ;$029F7A |
    JSL.L CODE_FL_03AD1A          ;$029F7E |
    JSL.L CODE_FL_03ACDE          ;$029F82 |
    JSL.L CODE_FL_03D6F9          ;$029F86 |
    LDA.W #$9FDF                  ;$029F8A |
    LDX.W #$0002                  ;$029F8D |
    JSL.L SetScriptPointer        ;$029F90 |
    LDA.W #$9F9A                  ;$029F94 |
    STA.W Obj_TickCallbackAddr,Y  ;$029F97 |

CODE_JP_029F9A:
    JSL.L AS_BeginAltInterpreter  ;$029F9A |
    BCS CODE_029FB6               ;$029F9E |
    JSL.L CODE_FL_03A4A4          ;$029FA0 |
    JSL.L CODE_FL_03B414          ;$029FA4 |
    BEQ CODE_029FB1               ;$029FA8 |
    BPL CODE_029FC6               ;$029FAA |
    LDX.B $39                     ;$029FAC |
    STZ.W $7669,X                 ;$029FAE |

CODE_029FB1:
    BCS CODE_029FC1               ;$029FB1 |
    JMP.W CODE_JP_028DA5          ;$029FB3 |

CODE_029FB6:
    JSL.L CODE_FL_03BD4F          ;$029FB6 |
    JSL.L CODE_FL_03AD1A          ;$029FBA |
    JMP.W CODE_JP_028658          ;$029FBE |

CODE_029FC1:
    LDA.W #$0006                  ;$029FC1 |
    BRA CODE_029FC9               ;$029FC4 |

CODE_029FC6:
    LDA.W #$0000                  ;$029FC6 |

CODE_029FC9:
    LDY.B $39                     ;$029FC9 |
    STA.W $753D,Y                 ;$029FCB |
    LDA.W #$8824                  ;$029FCE |
    STA.W Obj_TickCallbackAddr,Y  ;$029FD1 |
    JSL.L CODE_FL_03BD4F          ;$029FD4 |
    JSL.L CODE_FL_03AD1A          ;$029FD8 |
    JMP.W CODE_JP_028DD9          ;$029FDC |
    db $52,$07,$5C,$00,$FF,$5E,$00,$FD;$029FDF |
    db $5A,$20,$00,$47,$04,$54,$00,$47;$029FE7 |
    db $02,$72,$00,$47,$0E,$74,$00,$47;$029FEF |
    db $04,$70,$00,$47,$04,$6E,$00,$02;$029FF7 |
    LDA.W Shooting_State          ;$029FFF |
    BEQ CODE_02A007               ;$02A002 |
    JMP.W CODE_JP_02A03B          ;$02A004 |

CODE_02A007:
    LDX.W #$002A                  ;$02A007 |
    JSL.L CODE_FL_039414          ;$02A00A |
    LDA.W $74ED,Y                 ;$02A00E |
    STA.W ObjVar3_Temp            ;$02A011 |
    LDA.W $74E5,Y                 ;$02A014 |
    LDX.W #$001E                  ;$02A017 |
    JSL.L CODE_FL_009AEB          ;$02A01A |
    LDA.W #$0000                  ;$02A01E |
    STA.W $74E9,Y                 ;$02A021 |
    LDA.W #$A02A                  ;$02A024 |
    STA.W Obj_TickCallbackAddr,Y  ;$02A027 |
    LDA.W $74F9,Y                 ;$02A02A |
    BEQ CODE_02A033               ;$02A02D |
    JSL.L AS_BeginAltInterpreter  ;$02A02F |

CODE_02A033:
    LDA.W $74E9,Y                 ;$02A033 |
    BNE CODE_JP_02A03B            ;$02A036 |
    JMP.W CODE_FL_028E10          ;$02A038 |

CODE_JP_02A03B:
    LDA.W #$0002                  ;$02A03B |
    STA.W $74A9,Y                 ;$02A03E |
    LDA.W $7505,Y                 ;$02A041 |
    AND.W #$FFFE                  ;$02A044 |
    STA.W $7505,Y                 ;$02A047 |
    JML.L CODE_JL_03BE7D          ;$02A04A |

CODE_02A04E:
    LDA.W #$A090                  ;$02A04E |
    LDX.W #$0002                  ;$02A051 |
    JSL.L CODE_FL_00E1B7          ;$02A054 |
    LDX.W Obj_VAR2,Y              ;$02A058 |
    LDA.W $36FA,X                 ;$02A05B |
    STA.W Obj_VAR1,Y              ;$02A05E |
    LDA.W #$0000                  ;$02A061 |
    STA.W Obj_XPosition,Y         ;$02A064 |
    STA.W Obj_YPosition,Y         ;$02A067 |
    STA.W Obj_XPositionFraction,Y ;$02A06A |
    STA.W Obj_YPositionFraction,Y ;$02A06D |
    LDX.W Obj_VAR0,Y              ;$02A070 |
    LDA.L DATA8_02A0C0,X          ;$02A073 |
    AND.W #$00FF                  ;$02A077 |
    CMP.W #$0007                  ;$02A07A |
    BCC CODE_02A082               ;$02A07D |
    LDA.W #$0006                  ;$02A07F |

CODE_02A082:
    TAX                           ;$02A082 |
    JMP.W (DATA8_02A0B8,X)        ;$02A083 |

CODE_JP_02A086:
    LDX.W Obj_VAR2,Y              ;$02A086 |
    INC.W $74E9,X                 ;$02A089 |
    JML.L DestroyUsedObject       ;$02A08C |
    JSL.L CODE_FL_00A784          ;$02A090 |
    LDX.W Obj_VAR2,Y              ;$02A094 |
    LDA.W Obj_XPosition,X         ;$02A097 |
    CLC                           ;$02A09A |
    ADC.W Obj_XPosition,Y         ;$02A09B |
    STA.W Obj_XPositionMirror,X   ;$02A09E |
    CLC                           ;$02A0A1 |
    ADC.W $76A7,X                 ;$02A0A2 |
    STA.B $A6,X                   ;$02A0A5 |
    LDA.W Obj_YPosition,X         ;$02A0A7 |
    CLC                           ;$02A0AA |
    ADC.W Obj_YPosition,Y         ;$02A0AB |
    STA.W Obj_YPositionMirror,X   ;$02A0AE |
    CLC                           ;$02A0B1 |
    ADC.W $76AF,X                 ;$02A0B2 |
    STA.B CurrentLoadedMusic,X    ;$02A0B5 |
    RTL                           ;$02A0B7 |

DATA8_02A0B8:
    db $D4,$A0,$04,$A1,$34,$A1,$34,$A1;$02A0B8 |

DATA8_02A0C0:
    db $00,$02,$04,$06,$00,$02,$04,$06;$02A0C0 |
    db $00,$04,$04,$06,$00,$04,$04,$06;$02A0C8 |
    db $00,$02,$04,$06            ;$02A0D0 |

CODE_02A0D4:
    LDA.W #$0100                  ;$02A0D4 |
    LDX.W #$FE00                  ;$02A0D7 |
    LDY.W #$0001                  ;$02A0DA |
    JSL.L CODE_FL_00E582          ;$02A0DD |
    LDA.W #$FE00                  ;$02A0E1 |
    LDX.W #$0400                  ;$02A0E4 |
    LDY.W #$0001                  ;$02A0E7 |
    JSL.L CODE_FL_00E582          ;$02A0EA |
    LDA.W #$0100                  ;$02A0EE |
    LDX.W #$FE00                  ;$02A0F1 |
    LDY.W #$0001                  ;$02A0F4 |
    JSL.L CODE_FL_00E582          ;$02A0F7 |
    TYX                           ;$02A0FB |
    DEC.W Obj_VAR3,X              ;$02A0FC |
    BPL CODE_02A0D4               ;$02A0FF |
    JMP.W CODE_JP_02A086          ;$02A101 |

CODE_02A104:
    LDA.W #$0200                  ;$02A104 |
    LDX.W #$FD00                  ;$02A107 |
    LDY.W #$0001                  ;$02A10A |
    JSL.L CODE_FL_00E582          ;$02A10D |
    LDA.W #$FE00                  ;$02A111 |
    LDX.W #$0300                  ;$02A114 |
    LDY.W #$0002                  ;$02A117 |
    JSL.L CODE_FL_00E582          ;$02A11A |
    LDA.W #$0200                  ;$02A11E |
    LDX.W #$FD00                  ;$02A121 |
    LDY.W #$0001                  ;$02A124 |
    JSL.L CODE_FL_00E582          ;$02A127 |
    TYX                           ;$02A12B |
    DEC.W Obj_VAR3,X              ;$02A12C |
    BPL CODE_02A104               ;$02A12F |
    JMP.W CODE_JP_02A086          ;$02A131 |

CODE_02A134:
    LDA.W #$0200                  ;$02A134 |
    LDX.W #$0300                  ;$02A137 |
    LDY.W #$0001                  ;$02A13A |
    JSL.L CODE_FL_00E582          ;$02A13D |
    LDA.W #$0000                  ;$02A141 |
    LDX.W #$FD00                  ;$02A144 |
    LDY.W #$0001                  ;$02A147 |
    JSL.L CODE_FL_00E582          ;$02A14A |
    LDA.W #$FE00                  ;$02A14E |
    LDX.W #$0300                  ;$02A151 |
    LDY.W #$0001                  ;$02A154 |
    JSL.L CODE_FL_00E582          ;$02A157 |
    LDA.W #$FE00                  ;$02A15B |
    LDX.W #$FD00                  ;$02A15E |
    LDY.W #$0001                  ;$02A161 |
    JSL.L CODE_FL_00E582          ;$02A164 |
    LDA.W #$0000                  ;$02A168 |
    LDX.W #$0300                  ;$02A16B |
    LDY.W #$0001                  ;$02A16E |
    JSL.L CODE_FL_00E582          ;$02A171 |
    LDA.W #$0200                  ;$02A175 |
    LDX.W #$FD00                  ;$02A178 |
    LDY.W #$0001                  ;$02A17B |
    JSL.L CODE_FL_00E582          ;$02A17E |
    TYX                           ;$02A182 |
    DEC.W Obj_VAR3,X              ;$02A183 |
    BPL CODE_02A134               ;$02A186 |
    JMP.W CODE_JP_02A086          ;$02A188 |
    LDA.W Shooting_State          ;$02A18B |
    BEQ CODE_02A193               ;$02A18E |
    JMP.W CODE_JP_02A1A9          ;$02A190 |

CODE_02A193:
    LDX.W #$0028                  ;$02A193 |
    JSL.L CODE_FL_0393DC          ;$02A196 |
    LDA.W #$A1A0                  ;$02A19A |
    STA.W Obj_TickCallbackAddr,Y  ;$02A19D |
    TYX                           ;$02A1A0 |
    DEC.W $74E5,X                 ;$02A1A1 |
    BMI CODE_JP_02A1A9            ;$02A1A4 |
    JMP.W CODE_FL_028E10          ;$02A1A6 |

CODE_JP_02A1A9:
    LDA.W #$0002                  ;$02A1A9 |
    STA.W $74A9,Y                 ;$02A1AC |
    LDA.W $7505,Y                 ;$02A1AF |
    AND.W #$FFFE                  ;$02A1B2 |
    STA.W $7505,Y                 ;$02A1B5 |
    JML.L CODE_JL_03BE7D          ;$02A1B8 |
    LDA.W #$0000                  ;$02A1BC |
    STA.W Obj_VAR2,Y              ;$02A1BF |
    STZ.W BossHP                  ;$02A1C2 |
    JSL.L CODE_FL_02A342          ;$02A1C5 |
    STA.W $7509,Y                 ;$02A1C9 |
    BCC CODE_02A1DD               ;$02A1CC |
    CLC                           ;$02A1CE |
    ADC.W #$0064                  ;$02A1CF |
    STA.W $750D,Y                 ;$02A1D2 |
    LDA.W #$0001                  ;$02A1D5 |
    STA.W Obj_VAR2,Y              ;$02A1D8 |
    BRA CODE_02A1E2               ;$02A1DB |

CODE_02A1DD:
    LDA.W $7509,Y                 ;$02A1DD |
    BEQ CODE_02A202               ;$02A1E0 |

CODE_02A1E2:
    JSL.L CODE_FL_00A331          ;$02A1E2 |
    JSL.L CODE_FL_02E107          ;$02A1E6 |
    LDA.W Obj_VAR2,Y              ;$02A1EA |
    BNE CODE_02A202               ;$02A1ED |
    STZ.W ObjVar3_Temp            ;$02A1EF |
    LDA.W #$0008                  ;$02A1F2 |
    STA.W ObjVar1_Temp            ;$02A1F5 |
    LDA.W #$E001                  ;$02A1F8 |
    LDX.W #$0022                  ;$02A1FB |
    JSL.L CODE_FL_009AEB          ;$02A1FE |

CODE_02A202:
    LDX.W #$003A                  ;$02A202 |
    JSL.L CODE_FL_038DBA          ;$02A205 |
    JSL.L CODE_FL_03ACDE          ;$02A209 |
    LDA.W $7509,Y                 ;$02A20D |
    BEQ CODE_02A21E               ;$02A210 |
    LDA.W #$0BD9                  ;$02A212 |
    LDX.W #$00C4                  ;$02A215 |
    JSL.L SetScriptPointer        ;$02A218 |
    BRA CODE_02A228               ;$02A21C |

CODE_02A21E:
    LDA.W #$0BC5                  ;$02A21E |
    LDX.W #$00C4                  ;$02A221 |
    JSL.L SetScriptPointer        ;$02A224 |

CODE_02A228:
    LDA.W #$A22E                  ;$02A228 |
    STA.W Obj_TickCallbackAddr,Y  ;$02A22B |
    JSL.L AS_BeginAltInterpreter  ;$02A22E |
    BCS CODE_02A246               ;$02A232 |

CODE_JP_02A234:
    JSL.L CODE_FL_02A32A          ;$02A234 |
    LDA.W Obj_VAR2,Y              ;$02A238 |
    BPL CODE_02A243               ;$02A23B |
    JSL.L CODE_FL_05AD17          ;$02A23D |
    BCS CODE_02A266               ;$02A241 |

CODE_02A243:
    JMP.W CODE_JP_028DA5          ;$02A243 |

CODE_02A246:
    LDA.W Obj_VAR2,Y              ;$02A246 |
    BEQ CODE_02A266               ;$02A249 |
    LDA.W #$FFFF                  ;$02A24B |
    STA.W Obj_VAR2,Y              ;$02A24E |
    LDA.W #$0001                  ;$02A251 |
    STA.W Obj_VAR3,Y              ;$02A254 |
    STA.W $742F,Y                 ;$02A257 |
    STZ.W $7435                   ;$02A25A |
    LDA.W #$A234                  ;$02A25D |
    STA.W Obj_TickCallbackAddr,Y  ;$02A260 |
    JMP.W CODE_JP_02A234          ;$02A263 |

CODE_02A266:
    LDA.W #$0000                  ;$02A266 |
    STA.W $742F,Y                 ;$02A269 |
    STA.W $7413,Y                 ;$02A26C |
    SEP #$20                      ;$02A26F |
    LDA.W $7509,Y                 ;$02A271 |
    REP #$20                      ;$02A274 |
    BPL CODE_02A2A6               ;$02A276 |
    CMP.W #$00FF                  ;$02A278 |
    BEQ CODE_02A2DE               ;$02A27B |
    LDX.W Obj_VAR4,Y              ;$02A27D |
    INC.W Obj_VAR3,X              ;$02A280 |
    JSL.L CODE_FL_00A34C          ;$02A283 |
    STZ.W ObjVar3_Temp            ;$02A287 |
    LDA.W #$0008                  ;$02A28A |
    STA.W ObjVar1_Temp            ;$02A28D |
    LDA.W #$2001                  ;$02A290 |
    LDX.W #$0022                  ;$02A293 |
    JSL.L CODE_FL_009AEB          ;$02A296 |
    LDX.W #$000C                  ;$02A29A |
    LDA.W #$0003                  ;$02A29D |
    JSR.W CODE_FN_028F5C          ;$02A2A0 |
    BCC CODE_02A2B8               ;$02A2A3 |
    RTL                           ;$02A2A5 |

CODE_02A2A6:
    BNE CODE_02A2BB               ;$02A2A6 |
    JSL.L CODE_FL_00EE0D          ;$02A2A8 |
    BEQ CODE_02A2B8               ;$02A2AC |
    INC.W BossHP                  ;$02A2AE |
    LDX.W #$0018                  ;$02A2B1 |
    JSL.L CODE_FL_05AC9C          ;$02A2B4 |

CODE_02A2B8:
    JMP.W CODE_JP_029ED4          ;$02A2B8 |

CODE_02A2BB:
    AND.W #$00FF                  ;$02A2BB |
    LDX.W $7511,Y                 ;$02A2BE |
    PHX                           ;$02A2C1 |
    JSL.L CODE_FL_029C71          ;$02A2C2 |
    PLA                           ;$02A2C6 |
    BEQ CODE_02A2CC               ;$02A2C7 |
    STA.W $7509,Y                 ;$02A2C9 |

CODE_02A2CC:
    JSL.L CODE_FL_03A28B          ;$02A2CC |
    JSL.L CODE_FL_059945          ;$02A2D0 |
    LDA.W #$ADC9                  ;$02A2D4 |
    JSL.L CODE_FL_05ABD0          ;$02A2D7 |
    JMP.W CODE_JP_02A3F4          ;$02A2DB |

CODE_02A2DE:
    LDA.W #$0000                  ;$02A2DE |
    LDX.W #$88C6                  ;$02A2E1 |
    JSL.L CODE_FL_03D6B9          ;$02A2E4 |
    LDA.W #$000A                  ;$02A2E8 |
    STA.W $35EF,Y                 ;$02A2EB |
    LDA.W #$0438                  ;$02A2EE |
    STA.W Helper_Invincible,Y     ;$02A2F1 |
    LDA.W #$AE11                  ;$02A2F4 |
    JSL.L CODE_FL_05AC5F          ;$02A2F7 |
    LDA.W #$0200                  ;$02A2FB |
    STA.W $74C5,Y                 ;$02A2FE |
    LDA.W #$0014                  ;$02A301 |
    JSL.L PlayMusic               ;$02A304 |
    JSL.L CODE_FL_00A34C          ;$02A308 |
    LDY.B $39                     ;$02A30C |
    LDX.W Obj_VAR4,Y              ;$02A30E |
    INC.W Obj_VAR3,X              ;$02A311 |
    STZ.W ObjVar3_Temp            ;$02A314 |
    LDA.W #$0008                  ;$02A317 |
    STA.W ObjVar1_Temp            ;$02A31A |
    LDA.W #$2001                  ;$02A31D |
    LDX.W #$0022                  ;$02A320 |
    JSL.L CODE_FL_009AEB          ;$02A323 |
    JMP.W CODE_JP_029ED4          ;$02A327 |

CODE_FL_02A32A:
    LDA.W $7509,Y                 ;$02A32A |
    BEQ CODE_02A341               ;$02A32D |
    LDA.W $3094                   ;$02A32F |
    AND.W #$0003                  ;$02A332 |
    BNE CODE_02A341               ;$02A335 |
    LDA.W #$1414                  ;$02A337 |
    LDX.W #$0048                  ;$02A33A |
    JSL.L CODE_FL_009AEB          ;$02A33D |

CODE_02A341:
    RTL                           ;$02A341 |

CODE_FL_02A342:
    JSL.L CODE_FL_00EE0D          ;$02A342 |
    BEQ CODE_02A376               ;$02A346 |
    LDA.W Current_SubGame         ;$02A348 |
    CMP.W #$0005                  ;$02A34B |
    BNE CODE_02A37E               ;$02A34E |
    LDA.W Current_Level           ;$02A350 |
    CMP.W #$0008                  ;$02A353 |
    BEQ CODE_02A37E               ;$02A356 |
    LDX.B $39                     ;$02A358 |
    LDA.W $746D,X                 ;$02A35A |
    BMI CODE_02A367               ;$02A35D |
    CMP.W #$0014                  ;$02A35F |
    BCS CODE_02A367               ;$02A362 |
    STZ.W $746D,X                 ;$02A364 |

CODE_02A367:
    LDA.W $7471,X                 ;$02A367 |
    BMI CODE_02A37E               ;$02A36A |
    CMP.W #$0014                  ;$02A36C |
    BCS CODE_02A37E               ;$02A36F |
    STZ.W $7471,X                 ;$02A371 |
    BRA CODE_02A37E               ;$02A374 |

CODE_02A376:
    LDX.B $39                     ;$02A376 |
    STZ.W $746D,X                 ;$02A378 |
    STZ.W $7471,X                 ;$02A37B |

CODE_02A37E:
    LDX.B $39                     ;$02A37E |
    STZ.W $7521,X                 ;$02A380 |
    STZ.W $751D,X                 ;$02A383 |
    JSR.W CODE_FN_02A393          ;$02A386 |
    STZ.W $746D,X                 ;$02A389 |
    STZ.W $7471,X                 ;$02A38C |
    STZ.W $7465,X                 ;$02A38F |
    RTL                           ;$02A392 |

CODE_FN_02A393:
    LDA.W #$0000                  ;$02A393 |
    STA.W $7511,X                 ;$02A396 |
    LDA.W $746D,X                 ;$02A399 |
    BEQ CODE_02A3D9               ;$02A39C |
    BPL CODE_02A3A7               ;$02A39E |
    LDA.W $7471,X                 ;$02A3A0 |
    BEQ CODE_02A3BE               ;$02A3A3 |
    BPL CODE_02A3D9               ;$02A3A5 |

CODE_02A3A7:
    LDA.W $7471,X                 ;$02A3A7 |
    BEQ CODE_02A3BE               ;$02A3AA |
    BMI CODE_02A3BE               ;$02A3AC |
    CLC                           ;$02A3AE |
    ADC.W $746D,X                 ;$02A3AF |

CODE_02A3B2:
    CMP.W #$0019                  ;$02A3B2 |
    BCC CODE_02A3BC               ;$02A3B5 |
    SBC.W #$0019                  ;$02A3B7 |
    BRA CODE_02A3B2               ;$02A3BA |

CODE_02A3BC:
    SEC                           ;$02A3BC |
    RTS                           ;$02A3BD |

CODE_02A3BE:
    LDA.W $746D,X                 ;$02A3BE |
    BPL CODE_02A3D4               ;$02A3C1 |
    AND.W #$00FF                  ;$02A3C3 |
    CMP.W #$0014                  ;$02A3C6 |
    BNE CODE_02A3D4               ;$02A3C9 |
    LDA.W $7583                   ;$02A3CB |
    STA.W $7511,X                 ;$02A3CE |
    LDA.W $746D,X                 ;$02A3D1 |

CODE_02A3D4:
    AND.W #$00FF                  ;$02A3D4 |
    CLC                           ;$02A3D7 |
    RTS                           ;$02A3D8 |

CODE_02A3D9:
    LDA.W $7471,X                 ;$02A3D9 |
    BPL CODE_02A3D4               ;$02A3DC |
    AND.W #$00FF                  ;$02A3DE |
    CMP.W #$0014                  ;$02A3E1 |
    BNE CODE_02A3EF               ;$02A3E4 |
    LDA.W $7583                   ;$02A3E6 |
    STA.W $7511,X                 ;$02A3E9 |
    LDA.W $746D,X                 ;$02A3EC |

CODE_02A3EF:
    AND.W #$00FF                  ;$02A3EF |
    CLC                           ;$02A3F2 |
    RTS                           ;$02A3F3 |

CODE_JP_02A3F4:
    LDY.B $39                     ;$02A3F4 |
    LDA.W #$003A                  ;$02A3F6 |
    STA.W $7491,Y                 ;$02A3F9 |
    LDA.W AbilityTable,Y          ;$02A3FC |
    ASL A                         ;$02A3FF |
    TAX                           ;$02A400 |
    LDA.L LOOSE_OP_02A46B,X       ;$02A401 |
    LDX.W #$00C4                  ;$02A405 |
    JSL.L SetScriptPointer        ;$02A408 |
    LDA.W #$0044                  ;$02A40C |
    JSL.L PlaySFX                 ;$02A40F |
    LDY.B $39                     ;$02A413 |
    STZ.W ObjVar3_Temp            ;$02A415 |
    LDA.W #$0008                  ;$02A418 |
    STA.W ObjVar1_Temp            ;$02A41B |
    LDA.W #$2001                  ;$02A41E |
    LDX.W #$0022                  ;$02A421 |
    JSL.L CODE_FL_009AEB          ;$02A424 |
    LDA.W #$A42E                  ;$02A428 |
    STA.W Obj_TickCallbackAddr,Y  ;$02A42B |
    JSL.L AS_BeginAltInterpreter  ;$02A42E |
    BCS CODE_02A437               ;$02A432 |
    JMP.W CODE_JP_028DA5          ;$02A434 |

CODE_02A437:
    JSL.L CODE_FL_00A34C          ;$02A437 |
    INC.W BossHP                  ;$02A43B |
    LDX.W Obj_VAR4,Y              ;$02A43E |
    INC.W Obj_VAR3,X              ;$02A441 |
    LDA.W AbilityTable,Y          ;$02A444 |
    CMP.W #$0015                  ;$02A447 |
    BEQ CODE_02A467               ;$02A44A |
    CMP.W #$0014                  ;$02A44C |
    BCS CODE_02A45F               ;$02A44F |
    LDA.W Obj_VAR0,Y              ;$02A451 |
    BEQ CODE_02A45F               ;$02A454 |
    STA.W $7AC1                   ;$02A456 |
    LDA.W #$A53B                  ;$02A459 |
    JMP.W CODE_JP_029655          ;$02A45C |

CODE_02A45F:
    LDA.W $7A97                   ;$02A45F |
    BNE CODE_02A46A               ;$02A462 |
    JMP.W CODE_JP_029ED4          ;$02A464 |

CODE_02A467:
    JMP.W CODE_JP_02EDFE          ;$02A467 |

CODE_02A46A:
    JMP.W CODE_JP_029E98          ;$02A46A |
    db $42,$18,$3C,$1A,$9F,$1E,$2B,$23;$02A46D |
    db $F0,$25,$4A,$41,$FC,$29,$23,$2F;$02A475 |
    db $C5,$31,$DA,$37,$B3,$36,$1C,$3A;$02A47D |
    db $8B,$3B,$2B,$3D,$16,$40,$66,$57;$02A485 |
    db $C9,$44,$7C,$4C,$05,$51,$C9,$44;$02A48D |
    db $D1,$44,$C9,$44,$C9,$44,$C9,$44;$02A495 |
    LDX.W #$003E                  ;$02A49D |
    JSL.L CODE_FL_038DBA          ;$02A4A0 |
    JSL.L CODE_FL_03ACDE          ;$02A4A4 |
    JSL.L CODE_FL_00A331          ;$02A4A8 |
    STZ.W BossHP                  ;$02A4AC |
    JSL.L CODE_FL_02E107          ;$02A4AF |
    LDA.W AbilityTable,Y          ;$02A4B3 |
    ASL A                         ;$02A4B6 |
    JSL.L CODE_FL_02A504          ;$02A4B7 |
    LDA.W AbilityTable,Y          ;$02A4BB |
    STA.W $74A5,Y                 ;$02A4BE |
    JSL.L CODE_FL_03973E          ;$02A4C1 |
    LDA.W #$0042                  ;$02A4C5 |
    JSL.L PlaySFX                 ;$02A4C8 |
    LDY.B $39                     ;$02A4CC |
    LDA.W #$0000                  ;$02A4CE |
    JSL.L CODE_FL_029C71          ;$02A4D1 |
    LDA.W #$0C4D                  ;$02A4D5 |
    LDX.W #$00C4                  ;$02A4D8 |
    JSL.L SetScriptPointer        ;$02A4DB |
    LDA.W #$A4E5                  ;$02A4DF |
    STA.W Obj_TickCallbackAddr,Y  ;$02A4E2 |
    JSL.L AS_BeginAltInterpreter  ;$02A4E5 |
    BCS CODE_02A4F2               ;$02A4E9 |
    JSL.L CODE_FL_03A4A4          ;$02A4EB |
    JMP.W CODE_JP_028DD9          ;$02A4EF |

CODE_02A4F2:
    JSL.L CODE_FL_00A34C          ;$02A4F2 |
    INC.W BossHP                  ;$02A4F6 |
    LDY.B $39                     ;$02A4F9 |
    LDX.W Obj_VAR4,Y              ;$02A4FB |
    INC.W Obj_VAR3,X              ;$02A4FE |
    JMP.W CODE_JP_029ED4          ;$02A501 |

CODE_FL_02A504:
    STA.W ObjVar0_Temp            ;$02A504 |
    LDA.W #$0001                  ;$02A507 |
    STA.W $7579                   ;$02A50A |
    LDA.W #$0006                  ;$02A50D |
    STA.W ObjSlotMinimum          ;$02A510 |
    LDA.W #$000E                  ;$02A513 |
    STA.W ObjSlotMaximum          ;$02A516 |
    LDY.B $39                     ;$02A519 |
    STY.W ObjVar2_Temp            ;$02A51B |
    LDA.W $36FA,Y                 ;$02A51E |
    STA.W ObjVar1_Temp            ;$02A521 |
    LDA.W Obj_XPosition,Y         ;$02A524 |
    STA.W ObjXPos_Temp            ;$02A527 |
    LDA.W Obj_YPosition,Y         ;$02A52A |
    STA.W ObjYPos_Temp            ;$02A52D |
    LDA.W #$0007                  ;$02A530 |
    JSL.L CreateNewObject         ;$02A533 |
    STA.W $757D                   ;$02A537 |
    RTL                           ;$02A53A |
    LDX.W #$0040                  ;$02A53B |
    JSL.L CODE_FL_038DBA          ;$02A53E |
    JSL.L CODE_FL_03ACDE          ;$02A542 |
    JSL.L CODE_FL_00A331          ;$02A546 |
    JSL.L CODE_FL_02E107          ;$02A54A |
    LDA.W #$AE1D                  ;$02A54E |
    JSL.L CODE_FL_05AC5F          ;$02A551 |
    LDA.W Obj_XPositionMirror,Y   ;$02A555 |
    STA.B $2A                     ;$02A558 |
    LDA.W Obj_YPositionMirror,Y   ;$02A55A |
    STA.B DSP_EVOLL               ;$02A55D |
    LDA.W AbilityTable,Y          ;$02A55F |
    JSL.L CODE_FL_03996C          ;$02A562 |
    LDY.B $39                     ;$02A566 |
    LDA.W #$0000                  ;$02A568 |
    JSL.L CODE_FL_029C71          ;$02A56B |
    JSL.L CODE_FL_03A28B          ;$02A56F |
    LDA.W #$0C7F                  ;$02A573 |
    LDX.W #$00C4                  ;$02A576 |
    JSL.L SetScriptPointer        ;$02A579 |
    LDA.W #$A583                  ;$02A57D |
    STA.W Obj_TickCallbackAddr,Y  ;$02A580 |
    JSL.L AS_BeginAltInterpreter  ;$02A583 |
    BCS CODE_02A58C               ;$02A587 |
    JMP.W CODE_JP_028DD9          ;$02A589 |

CODE_02A58C:
    JSL.L CODE_FL_00A34C          ;$02A58C |
    LDX.W Obj_VAR4,Y              ;$02A590 |
    INC.W Obj_VAR3,X              ;$02A593 |
    JSL.L CODE_FL_05AC69          ;$02A596 |
    JMP.W CODE_JP_029ED4          ;$02A59A |
    LDX.W #$004C                  ;$02A59D |
    JSL.L CODE_FL_038DBA          ;$02A5A0 |
    JSL.L CODE_FL_03ACDE          ;$02A5A4 |
    JSL.L CODE_FL_03AD1A          ;$02A5A8 |
    JSL.L CODE_FL_03AD32          ;$02A5AC |
    LDA.W #$0ECE                  ;$02A5B0 |
    LDX.W #$00C4                  ;$02A5B3 |
    JSL.L SetScriptPointer        ;$02A5B6 |
    LDA.W #$A5C0                  ;$02A5BA |
    STA.W Obj_TickCallbackAddr,Y  ;$02A5BD |
    JSL.L AS_BeginAltInterpreter  ;$02A5C0 |
    JSL.L CODE_FL_03BA6C          ;$02A5C4 |
    LDA.W Obj_VAR2,Y              ;$02A5C8 |
    BEQ CODE_02A5D8               ;$02A5CB |
    LDA.W $368E,Y                 ;$02A5CD |
    AND.W ButtonMap_P2Jump,Y      ;$02A5D0 |
    BEQ CODE_02A5DB               ;$02A5D3 |
    JMP.W CODE_JP_029EFA          ;$02A5D5 |

CODE_02A5D8:
    JMP.W CODE_JP_028DD9          ;$02A5D8 |

CODE_02A5DB:
    JMP.W CODE_JP_029E98          ;$02A5DB |
    JSL.L CODE_FL_00A331          ;$02A5DE |
    LDA.B $39                     ;$02A5E2 |
    EOR.W #$0006                  ;$02A5E4 |
    TAX                           ;$02A5E7 |
    LDA.W Obj_Table62BC,X         ;$02A5E8 |
    AND.W #$BFFF                  ;$02A5EB |
    STA.W Obj_Table62BC,X         ;$02A5EE |
    LDX.W #$0048                  ;$02A5F1 |
    JSL.L CODE_FL_038DBA          ;$02A5F4 |
    LDA.W #$0EBD                  ;$02A5F8 |
    LDX.W #$00C4                  ;$02A5FB |
    JSL.L SetScriptPointer        ;$02A5FE |
    LDA.W #$A608                  ;$02A602 |
    STA.W Obj_TickCallbackAddr,Y  ;$02A605 |
    JSL.L AS_BeginAltInterpreter  ;$02A608 |
    BCS CODE_02A611               ;$02A60C |
    JMP.W CODE_JP_028DD9          ;$02A60E |

CODE_02A611:
    JSL.L CODE_FL_00A34C          ;$02A611 |
    LDX.W Obj_VAR4,Y              ;$02A615 |
    INC.W Obj_VAR3,X              ;$02A618 |
    JMP.W CODE_JP_029ED4          ;$02A61B |
    LDX.W #$0050                  ;$02A61E |
    JSL.L CODE_FL_038DBA          ;$02A621 |
    JSL.L CODE_FL_03973E          ;$02A625 |
    STZ.W BossHP                  ;$02A629 |
    LDA.W #$0EFA                  ;$02A62C |
    LDX.W #$00C4                  ;$02A62F |
    JSL.L SetScriptPointer        ;$02A632 |
    LDA.W #$A63C                  ;$02A636 |
    STA.W Obj_TickCallbackAddr,Y  ;$02A639 |
    JSL.L AS_BeginAltInterpreter  ;$02A63C |
    BCS CODE_02A65C               ;$02A640 |
    LDA.W Obj_VAR2,Y              ;$02A642 |
    BEQ CODE_02A659               ;$02A645 |
    LDA.W $746D,Y                 ;$02A647 |
    JSL.L CODE_FL_029C71          ;$02A64A |
    LDX.W #$0218                  ;$02A64E |
    JSL.L CODE_FL_03D8EC          ;$02A651 |
    JSL.L CODE_FL_03A28B          ;$02A655 |

CODE_02A659:
    JMP.W CODE_JP_028DD9          ;$02A659 |

CODE_02A65C:
    LDA.W #$0000                  ;$02A65C |
    STA.W Obj_VAR0,Y              ;$02A65F |
    JMP.W CODE_JP_02A3F4          ;$02A662 |

CODE_JP_02A665:
    JSL.L CODE_FL_03D70D          ;$02A665 |
    LDA.W Shooting_State          ;$02A669 |
    BEQ CODE_02A671               ;$02A66C |
    JMP.W CODE_JP_02B0DC          ;$02A66E |

CODE_02A671:
    JSL.L CODE_FL_03C59F          ;$02A671 |
    BCC CODE_02A67A               ;$02A675 |
    JMP.W CODE_JP_02B11B          ;$02A677 |

CODE_02A67A:
    JSL.L CODE_FL_03E3F4          ;$02A67A |
    LDA.W AbilityTable,Y          ;$02A67E |
    CMP.W #$0015                  ;$02A681 |
    BNE CODE_02A68D               ;$02A684 |
    LDA.W #$0000                  ;$02A686 |
    JSL.L CODE_FL_029C71          ;$02A689 |

CODE_02A68D:
    LDA.W AbilityTable,Y          ;$02A68D |
    CMP.W #$0010                  ;$02A690 |
    BNE CODE_02A69B               ;$02A693 |
    LDA.W #$0000                  ;$02A695 |
    STA.W $7509,Y                 ;$02A698 |

CODE_02A69B:
    LDA.W AbilityTable,Y          ;$02A69B |
    CMP.W #$000B                  ;$02A69E |
    BNE CODE_02A6AF               ;$02A6A1 |
    LDA.W #$0000                  ;$02A6A3 |
    STA.W $7509,Y                 ;$02A6A6 |
    LDA.W #$000A                  ;$02A6A9 |
    STA.W $7515,Y                 ;$02A6AC |

CODE_02A6AF:
    JSL.L CODE_FL_03D6F9          ;$02A6AF |
    LDA.W #$0000                  ;$02A6B3 |
    STA.W $7633,Y                 ;$02A6B6 |
    JSL.L CODE_FL_03F521          ;$02A6B9 |
    JSL.L CODE_FL_03ACDE          ;$02A6BD |
    JSL.L CODE_FL_03AD1A          ;$02A6C1 |
    JSL.L CODE_FL_03AD32          ;$02A6C5 |
    JSL.L CODE_FL_02B3F5          ;$02A6C9 |
    LDA.W #$0001                  ;$02A6CD |
    STA.W $747D,Y                 ;$02A6D0 |
    JSL.L CODE_FL_03D721          ;$02A6D3 |
    JSL.L CODE_FL_02B253          ;$02A6D7 |
    PHX                           ;$02A6DB |
    LDA.W #$003C                  ;$02A6DC |
    STA.W $75E5                   ;$02A6DF |
    JSL.L CODE_FL_0599B7          ;$02A6E2 |
    LDX.W $7607,Y                 ;$02A6E6 |
    LDA.L DATA8_05ADDF,X          ;$02A6E9 |
    JSL.L CODE_FL_05AC5F          ;$02A6ED |
    PLX                           ;$02A6F1 |
    LDA.W #$A809                  ;$02A6F2 |
    STA.W Obj_TickCallbackAddr,Y  ;$02A6F5 |
    LDA.W Lives,Y                 ;$02A6F8 |
    BEQ CODE_02A70A               ;$02A6FB |
    BMI CODE_02A70A               ;$02A6FD |
    LDA.W $36C6,Y                 ;$02A6FF |
    BNE CODE_02A707               ;$02A702 |
    JMP.W (DATA8_02A711,X)        ;$02A704 |

CODE_02A707:
    JMP.W CODE_JP_02A74E          ;$02A707 |

CODE_02A70A:
    JSL.L CODE_FL_02A71B          ;$02A70A |
    JMP.W CODE_JP_028DD9          ;$02A70E |

DATA8_02A711:
    db $44,$A7,$44,$A7,$BB,$A7,$D9,$A7;$02A711 |
    db $6F,$A7                    ;$02A719 |

CODE_FL_02A71B:
    LDA.W $33DD,Y                 ;$02A71B |
    AND.W #$001F                  ;$02A71E |
    TAX                           ;$02A721 |
    LDA.L DATA8_02A730,X          ;$02A722 |
    AND.W #$00FF                  ;$02A726 |
    JSL.L PlaySFX                 ;$02A729 |
    LDY.B $39                     ;$02A72D |
    RTL                           ;$02A72F |

DATA8_02A730:
    db $39,$39,$39,$39,$34,$34,$33,$33;$02A730 |
    db $39,$39,$39,$2F,$0A,$09,$09,$09;$02A738 |
    db $39,$2B,$2B,$2B            ;$02A740 |
    LDA.W #$0000                  ;$02A744 |
    LDX.W #$895A                  ;$02A747 |
    JSL.L CODE_FL_03D6B9          ;$02A74A |

CODE_JP_02A74E:
    JSR.W CODE_FN_02B1FC          ;$02A74E |
    LDX.W $7607,Y                 ;$02A751 |
    JSR.W (DATA8_02A767,X)        ;$02A754 |
    STA.W Obj_Pose,Y              ;$02A757 |
    LDA.W #$0002                  ;$02A75A |
    LDY.W #$9FFF                  ;$02A75D |
    LDX.W #$FFFF                  ;$02A760 |
    JML.L CODE_JL_03BDFA          ;$02A763 |

DATA8_02A767:
    db $9F,$A7,$9F,$A7,$9F,$A7,$AF,$A7;$02A767 |
    LDA.W $7607,Y                 ;$02A76F |
    CMP.W #$0000                  ;$02A772 |
    BNE CODE_02A781               ;$02A775 |
    LDA.W #$0000                  ;$02A777 |
    LDX.W #$8976                  ;$02A77A |
    JSL.L CODE_FL_03D6B9          ;$02A77D |

CODE_02A781:
    LDX.W $7607,Y                 ;$02A781 |
    JSR.W (DATA8_02A797,X)        ;$02A784 |
    STA.W Obj_Pose,Y              ;$02A787 |
    LDA.W #$0002                  ;$02A78A |
    LDY.W #$9FFF                  ;$02A78D |
    LDX.W #$FFFF                  ;$02A790 |
    JML.L CODE_JL_03BDFA          ;$02A793 |

DATA8_02A797:
    db $9F,$A7,$B7,$A7,$B7,$A7,$B7,$A7;$02A797 |
    LDX.W $760F,Y                 ;$02A79F |
    LDA.L DATA8_C40006,X          ;$02A7A2 |
    RTS                           ;$02A7A6 |
    LDX.W $760F,Y                 ;$02A7A7 |
    LDA.L UNREACH_C4001E,X        ;$02A7AA |
    RTS                           ;$02A7AE |
    LDX.W $760F,Y                 ;$02A7AF |
    LDA.L DATA8_C40036,X          ;$02A7B2 |
    RTS                           ;$02A7B6 |
    PLA                           ;$02A7B7 |
    JMP.W CODE_JP_02AD33          ;$02A7B8 |
    JSR.W CODE_FN_02B1FC          ;$02A7BB |
    LDX.W $7607,Y                 ;$02A7BE |
    LDA.L DATA8_C4004E,X          ;$02A7C1 |
    LDX.W #$00C4                  ;$02A7C5 |
    JSL.L SetScriptPointer        ;$02A7C8 |
    LDA.W #$0002                  ;$02A7CC |
    LDY.W #$9FFF                  ;$02A7CF |
    LDX.W #$FFFE                  ;$02A7D2 |
    JML.L CODE_JL_03BDFA          ;$02A7D5 |
    JSR.W CODE_FN_02B1FC          ;$02A7D9 |
    LDA.W #$0002                  ;$02A7DC |
    STA.W $74ED,Y                 ;$02A7DF |
    LDX.W $760F,Y                 ;$02A7E2 |
    LDA.W $7607,Y                 ;$02A7E5 |
    CMP.W #$0006                  ;$02A7E8 |
    LDA.L DATA8_C40062,X          ;$02A7EB |
    BCS CODE_02A7F5               ;$02A7EF |
    LDA.L DATA8_C40056,X          ;$02A7F1 |

CODE_02A7F5:
    LDX.W #$00C4                  ;$02A7F5 |
    JSL.L SetScriptPointer        ;$02A7F8 |
    LDA.W #$0002                  ;$02A7FC |
    LDY.W #$9FFF                  ;$02A7FF |
    LDX.W #$FFFE                  ;$02A802 |
    JML.L CODE_JL_03BDFA          ;$02A805 |
    LDX.W #$002C                  ;$02A809 |
    JSL.L CODE_FL_038DBA          ;$02A80C |
    JSL.L CODE_FL_02B3DF          ;$02A810 |
    JSL.L CODE_FL_02B32F          ;$02A814 |
    LDA.W Obj_VAR1,Y              ;$02A818 |
    STA.W $7657,Y                 ;$02A81B |
    STA.W $768F,Y                 ;$02A81E |
    LDA.W $36C6,Y                 ;$02A821 |
    BNE CODE_02A83E               ;$02A824 |
    LDX.W $7607,Y                 ;$02A826 |
    LDA.L DATA8_C40000,X          ;$02A829 |
    STA.W $7623,Y                 ;$02A82D |
    LDX.W $760B,Y                 ;$02A830 |
    LDA.W $36EA,Y                 ;$02A833 |
    BEQ CODE_02A83B               ;$02A836 |
    JMP.W (DATA8_02A841,X)        ;$02A838 |

CODE_02A83B:
    JMP.W (DATA8_02A84B,X)        ;$02A83B |

CODE_02A83E:
    JMP.W CODE_JP_02A9B6          ;$02A83E |

DATA8_02A841:
    db $55,$A8,$55,$A8,$10,$AA,$B3,$AB;$02A841 |
    db $F5,$AC                    ;$02A849 |

DATA8_02A84B:
    db $AD,$A8,$AD,$A8,$75,$AA,$FF,$AB;$02A84B |
    db $14,$AD                    ;$02A853 |
    LDA.W #$0000                  ;$02A855 |
    LDX.W #$895A                  ;$02A858 |
    JSL.L CODE_FL_03D6B9          ;$02A85B |

CODE_JP_02A85F:
    JSL.L CODE_FL_02A88C          ;$02A85F |
    LDA.W $760F,Y                 ;$02A863 |
    LSR A                         ;$02A866 |
    LSR A                         ;$02A867 |
    LDA.W $7607,Y                 ;$02A868 |
    ADC.W #$0000                  ;$02A86B |
    ASL A                         ;$02A86E |
    CMP.W #$000C                  ;$02A86F |
    BCC CODE_02A877               ;$02A872 |
    JMP.W CODE_JP_02A8FC          ;$02A874 |

CODE_02A877:
    TAX                           ;$02A877 |
    LDA.L DATA8_C4006E,X          ;$02A878 |
    LDX.W #$00C4                  ;$02A87C |
    JSL.L SetScriptPointer        ;$02A87F |
    LDA.W #$AE69                  ;$02A883 |
    STA.W Obj_TickCallbackAddr,Y  ;$02A886 |
    JMP.W CODE_JP_02AE69          ;$02A889 |

CODE_FL_02A88C:
    LDX.W $760B,Y                 ;$02A88C |
    LDA.W #$0039                  ;$02A88F |
    CPX.W #$0000                  ;$02A892 |
    BEQ CODE_02A89E               ;$02A895 |
    LDX.W $7607,Y                 ;$02A897 |
    LDA.L DATA8_02A8A5,X          ;$02A89A |

CODE_02A89E:
    JSL.L PlaySFX                 ;$02A89E |
    LDY.B $39                     ;$02A8A2 |
    RTL                           ;$02A8A4 |

DATA8_02A8A5:
    db $34,$00,$34,$00,$33,$00,$33,$00;$02A8A5 |
    LDA.W #$0000                  ;$02A8AD |
    LDX.W #$895A                  ;$02A8B0 |
    JSL.L CODE_FL_03D6B9          ;$02A8B3 |

CODE_JP_02A8B7:
    JSL.L CODE_FL_02A88C          ;$02A8B7 |
    LDA.W $7607,Y                 ;$02A8BB |
    CMP.W #$0006                  ;$02A8BE |
    BCC CODE_02A8C6               ;$02A8C1 |
    JMP.W CODE_JP_02A900          ;$02A8C3 |

CODE_02A8C6:
    LDA.W #$0100                  ;$02A8C6 |
    JSL.L CODE_FL_03ACCC          ;$02A8C9 |
    LDA.W #$F400                  ;$02A8CD |
    STA.W Obj_YSpeed,Y            ;$02A8D0 |
    LDA.W #$000C                  ;$02A8D3 |
    STA.W $762B,Y                 ;$02A8D6 |
    LDA.W #$000A                  ;$02A8D9 |
    STA.W $762F,Y                 ;$02A8DC |
    LDA.W #$0003                  ;$02A8DF |
    STA.W $74BD,Y                 ;$02A8E2 |
    LDX.W $760F,Y                 ;$02A8E5 |
    LDA.L DATA8_C40080,X          ;$02A8E8 |
    LDX.W #$00C4                  ;$02A8EC |
    JSL.L SetScriptPointer        ;$02A8EF |
    LDA.W #$AFAA                  ;$02A8F3 |
    STA.W Obj_TickCallbackAddr,Y  ;$02A8F6 |
    JMP.W CODE_JP_02AFAA          ;$02A8F9 |

CODE_JP_02A8FC:
    JSL.L CODE_FL_02B1EB          ;$02A8FC |

CODE_JP_02A900:
    LDA.W #$0000                  ;$02A900 |
    STA.W $7465,Y                 ;$02A903 |
    STA.W $7469,Y                 ;$02A906 |
    STA.W $7461,Y                 ;$02A909 |
    LDA.W #$0000                  ;$02A90C |
    STA.W $748D,Y                 ;$02A90F |
    LDA.W #$0100                  ;$02A912 |
    JSL.L CODE_FL_03ACCC          ;$02A915 |
    LDA.W #$EE00                  ;$02A919 |
    STA.W Obj_YSpeed,Y            ;$02A91C |
    LDA.W #$0010                  ;$02A91F |
    STA.W $762B,Y                 ;$02A922 |
    LDA.W #$000E                  ;$02A925 |
    STA.W $762F,Y                 ;$02A928 |
    LDA.W #$0004                  ;$02A92B |
    STA.W $74BD,Y                 ;$02A92E |
    LDA.W #$0503                  ;$02A931 |
    STA.W $761B,Y                 ;$02A934 |
    LDA.W #$0000                  ;$02A937 |
    STA.W $7617,Y                 ;$02A93A |
    LDA.W #$002D                  ;$02A93D |
    STA.W $7613,Y                 ;$02A940 |
    LDA.W #$010C                  ;$02A943 |
    LDX.W #$00C4                  ;$02A946 |
    JSL.L SetScriptPointer        ;$02A949 |
    LDA.W #$AFFF                  ;$02A94D |
    STA.W Obj_TickCallbackAddr,Y  ;$02A950 |
    JMP.W CODE_JP_02AFFF          ;$02A953 |

CODE_JP_02A956:
    LDA.W #$003C                  ;$02A956 |
    STA.W $7613,Y                 ;$02A959 |
    LDA.W #$0040                  ;$02A95C |
    JSL.L CODE_FL_03ACCC          ;$02A95F |
    LDA.W #$F400                  ;$02A963 |
    STA.W Obj_YSpeed,Y            ;$02A966 |
    TYX                           ;$02A969 |
    DEC.W $7617,X                 ;$02A96A |
    LDA.W #$0014                  ;$02A96D |
    STA.W $762B,Y                 ;$02A970 |
    LDA.W #$0012                  ;$02A973 |
    STA.W $762F,Y                 ;$02A976 |
    LDA.W #$0003                  ;$02A979 |
    STA.W $74BD,Y                 ;$02A97C |
    LDA.W #$0118                  ;$02A97F |
    LDX.W #$00C4                  ;$02A982 |
    JSL.L SetScriptPointer        ;$02A985 |
    LDA.W #$AFFF                  ;$02A989 |
    STA.W Obj_TickCallbackAddr,Y  ;$02A98C |
    LDA.W #$000C                  ;$02A98F |
    LDX.W #$002F                  ;$02A992 |
    JSL.L CODE_FL_009AEB          ;$02A995 |
    RTS                           ;$02A999 |
    LDA.W #$0068                  ;$02A99A |
    STA.W Obj_Pose,Y              ;$02A99D |
    LDA.W #$0018                  ;$02A9A0 |
    STA.W $7613,Y                 ;$02A9A3 |
    LDA.W $368E,Y                 ;$02A9A6 |
    AND.W #$FFF0                  ;$02A9A9 |
    STA.W $7627,Y                 ;$02A9AC |
    LDA.W #$B09C                  ;$02A9AF |
    STA.W Obj_TickCallbackAddr,Y  ;$02A9B2 |
    RTS                           ;$02A9B5 |

CODE_JP_02A9B6:
    LDA.W #$0039                  ;$02A9B6 |
    JSL.L PlaySFX                 ;$02A9B9 |
    LDY.B $39                     ;$02A9BD |
    LDX.W $748D,Y                 ;$02A9BF |
    LDA.L DATA8_C40505,X          ;$02A9C2 |
    BEQ CODE_02A9E2               ;$02A9C6 |
    STA.W Obj_Pose,Y              ;$02A9C8 |
    LDX.W $7607,Y                 ;$02A9CB |
    LDA.L UNREACH_C40521,X        ;$02A9CE |
    LDX.W #$00C4                  ;$02A9D2 |
    JSL.L SetScriptPointer        ;$02A9D5 |
    LDA.W #$A9F6                  ;$02A9D9 |
    STA.W Obj_TickCallbackAddr,Y  ;$02A9DC |
    JMP.W CODE_JP_02A9F6          ;$02A9DF |

CODE_02A9E2:
    LDX.W $7607,Y                 ;$02A9E2 |
    LDA.L UNREACH_C40511,X        ;$02A9E5 |
    LDX.W #$00C4                  ;$02A9E9 |
    JSL.L SetScriptPointer        ;$02A9EC |
    LDA.W #$A9F6                  ;$02A9F0 |
    STA.W Obj_TickCallbackAddr,Y  ;$02A9F3 |

CODE_JP_02A9F6:
    JSL.L AS_BeginAltInterpreter  ;$02A9F6 |
    BCS CODE_02AA0D               ;$02A9FA |
    JSL.L CODE_FL_03A4A4          ;$02A9FC |
    JSL.L CODE_FL_03B414          ;$02AA00 |
    BCC CODE_02AA0A               ;$02AA04 |
    JSL.L CODE_FL_02B1C0          ;$02AA06 |

CODE_02AA0A:
    JMP.W CODE_JP_028DD9          ;$02AA0A |

CODE_02AA0D:
    JMP.W CODE_JP_02B154          ;$02AA0D |
    LDA.W #$0039                  ;$02AA10 |
    JSL.L PlaySFX                 ;$02AA13 |
    LDY.B $39                     ;$02AA17 |
    LDA.W #$0001                  ;$02AA19 |
    STA.W $761B,Y                 ;$02AA1C |
    LDA.W #$FFFF                  ;$02AA1F |
    STA.W $761F,Y                 ;$02AA22 |
    LDX.W $7607,Y                 ;$02AA25 |
    JMP.W (CODE_02AA2B,X)         ;$02AA28 |

CODE_02AA2B:
    AND.B (CurrentLoadedMusic,S),Y;$02AA2B |
    EOR.W $59AA,Y                 ;$02AA2D |
    TAX                           ;$02AA30 |
    CMP.B [CurrentLoadedMusic]    ;$02AA31 |
    LDA.W #$0030                  ;$02AA33 |
    JSL.L PlaySFX                 ;$02AA36 |
    LDY.B $39                     ;$02AA3A |
    LDA.W #$00E6                  ;$02AA3C |
    LDX.W #$0000                  ;$02AA3F |
    JSL.L CODE_FL_03D6B9          ;$02AA42 |
    LDA.W #$01E4                  ;$02AA46 |
    LDX.W #$00C4                  ;$02AA49 |
    JSL.L SetScriptPointer        ;$02AA4C |
    LDA.W #$AE69                  ;$02AA50 |
    STA.W Obj_TickCallbackAddr,Y  ;$02AA53 |
    JMP.W CODE_JP_02AE69          ;$02AA56 |
    LDA.W #$002F                  ;$02AA59 |
    JSL.L PlaySFX                 ;$02AA5C |
    LDY.B $39                     ;$02AA60 |
    LDA.W #$0212                  ;$02AA62 |
    LDX.W #$00C4                  ;$02AA65 |
    JSL.L SetScriptPointer        ;$02AA68 |
    LDA.W #$AE69                  ;$02AA6C |
    STA.W Obj_TickCallbackAddr,Y  ;$02AA6F |
    JMP.W CODE_JP_02AE69          ;$02AA72 |
    LDA.W #$002F                  ;$02AA75 |
    JSL.L PlaySFX                 ;$02AA78 |
    LDY.B $39                     ;$02AA7C |
    LDA.W #$0001                  ;$02AA7E |
    STA.W $761B,Y                 ;$02AA81 |
    LDA.W #$FFFF                  ;$02AA84 |
    STA.W $761F,Y                 ;$02AA87 |
    LDA.W $7607,Y                 ;$02AA8A |
    CMP.W #$0006                  ;$02AA8D |
    BCC CODE_02AA95               ;$02AA90 |
    JMP.W CODE_JP_02AAD4          ;$02AA92 |

CODE_02AA95:
    LDA.W #$0100                  ;$02AA95 |
    JSL.L CODE_FL_03ACCC          ;$02AA98 |
    LDA.W #$F400                  ;$02AA9C |
    STA.W Obj_YSpeed,Y            ;$02AA9F |
    LDA.W #$000C                  ;$02AAA2 |
    STA.W $762B,Y                 ;$02AAA5 |
    LDA.W #$000A                  ;$02AAA8 |
    STA.W $762F,Y                 ;$02AAAB |
    LDA.W #$0003                  ;$02AAAE |
    STA.W $74BD,Y                 ;$02AAB1 |
    LDA.W #$02C1                  ;$02AAB4 |
    LDX.W #$00C4                  ;$02AAB7 |
    JSL.L SetScriptPointer        ;$02AABA |
    LDA.W #$AFAA                  ;$02AABE |
    STA.W Obj_TickCallbackAddr,Y  ;$02AAC1 |
    JMP.W CODE_JP_02AFAA          ;$02AAC4 |
    LDA.W #$002F                  ;$02AAC7 |
    JSL.L PlaySFX                 ;$02AACA |
    LDY.B $39                     ;$02AACE |
    JSL.L CODE_FL_02B1EB          ;$02AAD0 |

CODE_JP_02AAD4:
    LDA.W #$0000                  ;$02AAD4 |
    STA.W $7465,Y                 ;$02AAD7 |
    STA.W $7469,Y                 ;$02AADA |
    STA.W $7461,Y                 ;$02AADD |
    LDA.W #$0000                  ;$02AAE0 |
    STA.W $748D,Y                 ;$02AAE3 |
    LDA.W #$00C0                  ;$02AAE6 |
    JSL.L CODE_FL_03ACCC          ;$02AAE9 |
    LDA.W #$F100                  ;$02AAED |
    STA.W Obj_YSpeed,Y            ;$02AAF0 |
    LDA.W #$0018                  ;$02AAF3 |
    STA.W $762B,Y                 ;$02AAF6 |
    LDA.W #$0016                  ;$02AAF9 |
    STA.W $762F,Y                 ;$02AAFC |
    LDA.W #$0004                  ;$02AAFF |
    STA.W $74BD,Y                 ;$02AB02 |
    LDA.W #$0028                  ;$02AB05 |
    STA.W Obj_VAR2,Y              ;$02AB08 |
    LDA.W #$0000                  ;$02AB0B |
    STA.W $7617,Y                 ;$02AB0E |
    STA.W $7613,Y                 ;$02AB11 |
    LDA.W #$028C                  ;$02AB14 |
    LDX.W #$00C4                  ;$02AB17 |
    JSL.L SetScriptPointer        ;$02AB1A |
    LDA.W #$AB24                  ;$02AB1E |
    STA.W Obj_TickCallbackAddr,Y  ;$02AB21 |
    TYX                           ;$02AB24 |
    DEC.W Obj_VAR2,X              ;$02AB25 |
    BEQ CODE_02AB2D               ;$02AB28 |
    JMP.W CODE_JP_02B008          ;$02AB2A |

CODE_02AB2D:
    LDA.W #$0001                  ;$02AB2D |
    STA.W $761F,Y                 ;$02AB30 |
    LDA.W #$00E6                  ;$02AB33 |
    LDX.W #$0000                  ;$02AB36 |
    JSL.L CODE_FL_03D6B9          ;$02AB39 |
    LDA.W #$001E                  ;$02AB3D |
    STA.W $7613,Y                 ;$02AB40 |
    LDA.W #$0010                  ;$02AB43 |
    STA.W $762B,Y                 ;$02AB46 |
    LDA.W #$02B2                  ;$02AB49 |
    LDX.W #$00C4                  ;$02AB4C |
    JSL.L SetScriptPointer        ;$02AB4F |
    LDA.W #$AFFF                  ;$02AB53 |
    STA.W Obj_TickCallbackAddr,Y  ;$02AB56 |
    JMP.W CODE_JP_02AFFF          ;$02AB59 |
    LDA.W #$0040                  ;$02AB5C |
    JSL.L CODE_FL_03ACCC          ;$02AB5F |
    LDA.W #$F400                  ;$02AB63 |
    STA.W Obj_YSpeed,Y            ;$02AB66 |
    TYX                           ;$02AB69 |
    DEC.W $7617,X                 ;$02AB6A |
    LDA.W #$0014                  ;$02AB6D |
    STA.W $762B,Y                 ;$02AB70 |
    LDA.W #$0012                  ;$02AB73 |
    STA.W $762F,Y                 ;$02AB76 |
    LDA.W #$0003                  ;$02AB79 |
    STA.W $74BD,Y                 ;$02AB7C |
    LDA.W $7613,Y                 ;$02AB7F |
    BNE CODE_02AB94               ;$02AB82 |
    LDA.W #$00E6                  ;$02AB84 |
    LDX.W #$0000                  ;$02AB87 |
    JSL.L CODE_FL_03D6B9          ;$02AB8A |
    LDA.W #$001E                  ;$02AB8E |
    STA.W $7613,Y                 ;$02AB91 |

CODE_02AB94:
    JMP.W CODE_JP_02A956          ;$02AB94 |
    LDA.W #$0068                  ;$02AB97 |
    STA.W Obj_Pose,Y              ;$02AB9A |
    LDA.W #$0018                  ;$02AB9D |
    STA.W $7613,Y                 ;$02ABA0 |
    LDA.W $368E,Y                 ;$02ABA3 |
    AND.W #$FFF0                  ;$02ABA6 |
    STA.W $7627,Y                 ;$02ABA9 |
    LDA.W #$B09C                  ;$02ABAC |
    STA.W Obj_TickCallbackAddr,Y  ;$02ABAF |
    RTS                           ;$02ABB2 |
    LDA.W #$0001                  ;$02ABB3 |
    STA.W $761B,Y                 ;$02ABB6 |
    LDX.W $7607,Y                 ;$02ABB9 |
    JMP.W (CODE_02ABBF,X)         ;$02ABBC |

CODE_02ABBF:
    CMP.B [CurrentLoadedSampleBank];$02ABBF |
    CMP.W #$C9AB                  ;$02ABC1 |
    PLB                           ;$02ABC4 |
    EOR.L CODE_0080AC,X           ;$02ABC5 |
    LDA.W #$0008                  ;$02ABC9 |
    STA.W Obj_VAR2,Y              ;$02ABCC |
    LDA.W #$ABD5                  ;$02ABCF |
    STA.W Obj_TickCallbackAddr,Y  ;$02ABD2 |
    TYX                           ;$02ABD5 |
    DEC.W Obj_VAR2,X              ;$02ABD6 |
    BEQ CODE_02ABDE               ;$02ABD9 |
    JMP.W CODE_JP_02AE69          ;$02ABDB |

CODE_02ABDE:
    LDA.W #$0000                  ;$02ABDE |
    LDX.W #$896C                  ;$02ABE1 |
    JSL.L CODE_FL_03D6B9          ;$02ABE4 |
    LDX.W $7607,Y                 ;$02ABE8 |
    LDA.L DATA8_C4007A,X          ;$02ABEB |
    LDX.W #$00C4                  ;$02ABEF |
    JSL.L SetScriptPointer        ;$02ABF2 |
    LDA.W #$AE69                  ;$02ABF6 |
    STA.W Obj_TickCallbackAddr,Y  ;$02ABF9 |
    JMP.W CODE_JP_02AE69          ;$02ABFC |
    LDA.W $7607,Y                 ;$02ABFF |
    CMP.W #$0006                  ;$02AC02 |
    BCC CODE_02AC0A               ;$02AC05 |
    JMP.W CODE_JP_02AC63          ;$02AC07 |

CODE_02AC0A:
    LDA.W #$0100                  ;$02AC0A |
    JSL.L CODE_FL_03ACCC          ;$02AC0D |
    LDA.W #$F400                  ;$02AC11 |
    STA.W Obj_YSpeed,Y            ;$02AC14 |
    LDA.W #$000C                  ;$02AC17 |
    STA.W $762B,Y                 ;$02AC1A |
    LDA.W #$000A                  ;$02AC1D |
    STA.W $762F,Y                 ;$02AC20 |
    LDA.W #$0003                  ;$02AC23 |
    STA.W $74BD,Y                 ;$02AC26 |
    LDA.W #$0008                  ;$02AC29 |
    STA.W Obj_VAR2,Y              ;$02AC2C |
    LDA.W #$AC35                  ;$02AC2F |
    STA.W Obj_TickCallbackAddr,Y  ;$02AC32 |
    TYX                           ;$02AC35 |
    DEC.W Obj_VAR2,X              ;$02AC36 |
    BEQ CODE_02AC3E               ;$02AC39 |
    JMP.W CODE_JP_02AFAA          ;$02AC3B |

CODE_02AC3E:
    LDA.W #$0000                  ;$02AC3E |
    LDX.W #$896C                  ;$02AC41 |
    JSL.L CODE_FL_03D6B9          ;$02AC44 |
    LDX.W $760F,Y                 ;$02AC48 |
    LDA.L DATA8_C40080,X          ;$02AC4B |
    LDX.W #$00C4                  ;$02AC4F |
    JSL.L SetScriptPointer        ;$02AC52 |
    LDA.W #$AFAA                  ;$02AC56 |
    STA.W Obj_TickCallbackAddr,Y  ;$02AC59 |
    JMP.W CODE_JP_02AFAA          ;$02AC5C |
    JSL.L CODE_FL_02B1EB          ;$02AC5F |

CODE_JP_02AC63:
    LDA.W #$0000                  ;$02AC63 |
    STA.W $7465,Y                 ;$02AC66 |
    STA.W $7469,Y                 ;$02AC69 |
    STA.W $7461,Y                 ;$02AC6C |
    LDA.W #$0000                  ;$02AC6F |
    STA.W $748D,Y                 ;$02AC72 |
    LDA.W #$0100                  ;$02AC75 |
    JSL.L CODE_FL_03ACCC          ;$02AC78 |
    LDA.W #$EE00                  ;$02AC7C |
    STA.W Obj_YSpeed,Y            ;$02AC7F |
    LDA.W #$0010                  ;$02AC82 |
    STA.W $762B,Y                 ;$02AC85 |
    LDA.W #$000E                  ;$02AC88 |
    STA.W $762F,Y                 ;$02AC8B |
    LDA.W #$0004                  ;$02AC8E |
    STA.W $74BD,Y                 ;$02AC91 |
    LDA.W #$0008                  ;$02AC94 |
    STA.W Obj_VAR2,Y              ;$02AC97 |
    LDA.W #$0000                  ;$02AC9A |
    STA.W $7617,Y                 ;$02AC9D |
    LDA.W #$FFFF                  ;$02ACA0 |
    STA.W Obj_VAR3,Y              ;$02ACA3 |
    LDA.W #$002D                  ;$02ACA6 |
    STA.W $7613,Y                 ;$02ACA9 |
    LDA.W #$ACB2                  ;$02ACAC |
    STA.W Obj_TickCallbackAddr,Y  ;$02ACAF |
    TYX                           ;$02ACB2 |
    DEC.W Obj_VAR2,X              ;$02ACB3 |
    BEQ CODE_02ACBB               ;$02ACB6 |
    JMP.W CODE_JP_02B008          ;$02ACB8 |

CODE_02ACBB:
    LDA.W #$0000                  ;$02ACBB |
    LDX.W #$896C                  ;$02ACBE |
    JSL.L CODE_FL_03D6B9          ;$02ACC1 |
    LDA.W #$010C                  ;$02ACC5 |
    LDX.W #$00C4                  ;$02ACC8 |
    JSL.L SetScriptPointer        ;$02ACCB |
    LDA.W #$AFFF                  ;$02ACCF |
    STA.W Obj_TickCallbackAddr,Y  ;$02ACD2 |
    JMP.W CODE_JP_02AFFF          ;$02ACD5 |
    LDA.W $7613,Y                 ;$02ACD8 |
    BNE CODE_02ACDD               ;$02ACDB |

CODE_02ACDD:
    JMP.W CODE_JP_02A956          ;$02ACDD |
    JSL.L CODE_FL_03D703          ;$02ACE0 |
    LDA.W #$038E                  ;$02ACE4 |
    LDX.W #$00C4                  ;$02ACE7 |
    JSL.L SetScriptPointer        ;$02ACEA |
    LDA.W #$B08F                  ;$02ACEE |
    STA.W Obj_TickCallbackAddr,Y  ;$02ACF1 |
    RTS                           ;$02ACF4 |
    LDA.W #$0000                  ;$02ACF5 |
    LDX.W #$8976                  ;$02ACF8 |
    JSL.L CODE_FL_03D6B9          ;$02ACFB |
    LDA.W #$002B                  ;$02ACFF |
    JSL.L PlaySFX                 ;$02AD02 |
    LDY.B $39                     ;$02AD06 |
    LDA.W #$0001                  ;$02AD08 |
    STA.W $761B,Y                 ;$02AD0B |
    STA.W $761F,Y                 ;$02AD0E |
    JMP.W CODE_JP_02A85F          ;$02AD11 |
    LDA.W #$0000                  ;$02AD14 |
    LDX.W #$8976                  ;$02AD17 |
    JSL.L CODE_FL_03D6B9          ;$02AD1A |
    LDA.W #$002B                  ;$02AD1E |
    JSL.L PlaySFX                 ;$02AD21 |
    LDY.B $39                     ;$02AD25 |
    LDA.W #$0001                  ;$02AD27 |
    STA.W $761B,Y                 ;$02AD2A |
    STA.W $761F,Y                 ;$02AD2D |
    JMP.W CODE_JP_02A8B7          ;$02AD30 |

CODE_JP_02AD33:
    LDA.W #$002B                  ;$02AD33 |
    JSL.L PlaySFX                 ;$02AD36 |
    LDY.B $39                     ;$02AD3A |
    LDX.W #$002C                  ;$02AD3C |
    JSL.L CODE_FL_038DBA          ;$02AD3F |
    LDA.W #$0000                  ;$02AD43 |
    STA.W $35E3,Y                 ;$02AD46 |
    LDA.W #$0486                  ;$02AD49 |
    LDX.W #$00C4                  ;$02AD4C |
    JSL.L SetScriptPointer        ;$02AD4F |
    LDA.W #$AD59                  ;$02AD53 |
    STA.W Obj_TickCallbackAddr,Y  ;$02AD56 |
    JSL.L AS_BeginAltInterpreter  ;$02AD59 |
    BCS CODE_02AD83               ;$02AD5D |
    JSL.L CODE_FL_03A4A4          ;$02AD5F |
    LDA.W Obj_VAR2,Y              ;$02AD63 |
    BNE CODE_02AD80               ;$02AD66 |
    LDA.W $3094                   ;$02AD68 |
    AND.W #$0001                  ;$02AD6B |
    STA.B IdentifySNES            ;$02AD6E |
    LDX.W $760F,Y                 ;$02AD70 |
    LDA.L DATA8_02AD86,X          ;$02AD73 |
    ORA.B IdentifySNES            ;$02AD77 |
    LDX.W #$0037                  ;$02AD79 |
    JSL.L CODE_FL_009AEB          ;$02AD7C |

CODE_02AD80:
    JMP.W CODE_JP_028DD9          ;$02AD80 |

CODE_02AD83:
    JMP.W CODE_JP_02B154          ;$02AD83 |

DATA8_02AD86:
    db $00,$00,$02,$00,$02,$00,$00,$00;$02AD86 |
    db $02,$00,$00,$00            ;$02AD8E |

CODE_FL_02AD92:
    JSR.W (DATA8_02AD96,X)        ;$02AD92 |
    RTL                           ;$02AD95 |

DATA8_02AD96:
    db $AE,$AD,$AE,$AD,$AF,$AD,$EF,$AD;$02AD96 |
    db $08,$AE                    ;$02AD9E |

CODE_FL_02ADA0:
    JSR.W (DATA8_02ADA4,X)        ;$02ADA0 |
    RTL                           ;$02ADA3 |

DATA8_02ADA4:
    db $2A,$AE,$2A,$AE,$AF,$AD,$EF,$AD;$02ADA4 |
    db $2A,$AE                    ;$02ADAC |
    RTS                           ;$02ADAE |
    TYX                           ;$02ADAF |
    LDA.W $761B,X                 ;$02ADB0 |
    BMI CODE_02ADD6               ;$02ADB3 |
    DEC.W $761B,X                 ;$02ADB5 |
    BNE CODE_02ADD6               ;$02ADB8 |
    LDA.W #$0003                  ;$02ADBA |
    STA.W $761B,X                 ;$02ADBD |
    LDA.W $36FA,Y                 ;$02ADC0 |
    STA.W ObjVar1_Temp            ;$02ADC3 |
    LDA.W #$0008                  ;$02ADC6 |
    STA.W ObjVar3_Temp            ;$02ADC9 |
    LDA.W #$1800                  ;$02ADCC |
    LDX.W #$0035                  ;$02ADCF |
    JSL.L CODE_FL_009AEB          ;$02ADD2 |

CODE_02ADD6:
    TYX                           ;$02ADD6 |
    LDA.W $761F,X                 ;$02ADD7 |
    BMI CODE_02ADEE               ;$02ADDA |
    DEC.W $761F,X                 ;$02ADDC |
    BNE CODE_02ADEE               ;$02ADDF |
    LDA.W #$0003                  ;$02ADE1 |
    STA.W $761F,X                 ;$02ADE4 |
    LDX.W #$0039                  ;$02ADE7 |
    JSL.L CODE_FL_009AEB          ;$02ADEA |

CODE_02ADEE:
    RTS                           ;$02ADEE |
    TYX                           ;$02ADEF |
    LDA.W $761B,X                 ;$02ADF0 |
    BMI CODE_02AE07               ;$02ADF3 |
    DEC.W $761B,X                 ;$02ADF5 |
    BNE CODE_02AE07               ;$02ADF8 |
    LDA.W #$0003                  ;$02ADFA |
    STA.W $761B,X                 ;$02ADFD |
    LDX.W #$0036                  ;$02AE00 |
    JSL.L CODE_FL_009AEB          ;$02AE03 |

CODE_02AE07:
    RTS                           ;$02AE07 |
    TYX                           ;$02AE08 |
    LDA.W $761B,X                 ;$02AE09 |
    BMI CODE_02AE29               ;$02AE0C |
    DEC.W $761B,X                 ;$02AE0E |
    BNE CODE_02AE29               ;$02AE11 |
    LDA.W #$0002                  ;$02AE13 |
    STA.W $761B,X                 ;$02AE16 |
    INC.W $761F,X                 ;$02AE19 |
    LDA.W $761F,X                 ;$02AE1C |
    AND.W #$0001                  ;$02AE1F |
    LDX.W #$0037                  ;$02AE22 |
    JSL.L CODE_FL_009AEB          ;$02AE25 |

CODE_02AE29:
    RTS                           ;$02AE29 |
    LDA.W $7617,Y                 ;$02AE2A |
    BMI CODE_02AE38               ;$02AE2D |
    LDA.W Obj_YSpeed,Y            ;$02AE2F |
    BMI CODE_02AE38               ;$02AE32 |
    JSL.L CODE_FL_03D703          ;$02AE34 |

CODE_02AE38:
    LDA.W $761B,Y                 ;$02AE38 |
    BMI CODE_02AE57               ;$02AE3B |
    SEP #$20                      ;$02AE3D |
    DEC A                         ;$02AE3F |
    REP #$20                      ;$02AE40 |
    BNE CODE_02AE54               ;$02AE42 |
    SEC                           ;$02AE44 |
    SBC.W #$00FD                  ;$02AE45 |
    PHA                           ;$02AE48 |
    LDA.W #$1818                  ;$02AE49 |
    LDX.W #$002E                  ;$02AE4C |
    JSL.L CODE_FL_009AEB          ;$02AE4F |
    PLA                           ;$02AE53 |

CODE_02AE54:
    STA.W $761B,Y                 ;$02AE54 |

CODE_02AE57:
    RTS                           ;$02AE57 |
    LDA.W $761F,Y                 ;$02AE58 |
    BPL CODE_02AE5E               ;$02AE5B |
    RTS                           ;$02AE5D |

CODE_02AE5E:
    LDA.W #$0110                  ;$02AE5E |
    LDX.W #$00C4                  ;$02AE61 |
    JSL.L SetScriptPointer        ;$02AE64 |
    RTS                           ;$02AE68 |

CODE_JP_02AE69:
    JSL.L AS_BeginAltInterpreter  ;$02AE69 |
    BCC CODE_02AE72               ;$02AE6D |
    JMP.W CODE_JP_02B154          ;$02AE6F |

CODE_02AE72:
    JSL.L CODE_FL_03A4A4          ;$02AE72 |
    JSL.L CODE_FL_03B3F0          ;$02AE76 |
    BNE CODE_02AE88               ;$02AE7A |
    LDA.W #$0010                  ;$02AE7C |
    STA.W $7613,Y                 ;$02AE7F |
    LDA.W #$AE9D                  ;$02AE82 |
    STA.W Obj_TickCallbackAddr,Y  ;$02AE85 |

CODE_02AE88:
    BCC CODE_02AE8E               ;$02AE88 |
    JSL.L CODE_FL_02B1C0          ;$02AE8A |

CODE_02AE8E:
    JSL.L CODE_FL_02B1D1          ;$02AE8E |
    LDY.B $39                     ;$02AE92 |
    LDX.W $760B,Y                 ;$02AE94 |
    JSR.W (DATA8_02AD96,X)        ;$02AE97 |
    JMP.W CODE_JP_028DD9          ;$02AE9A |
    LDX.W $760B,Y                 ;$02AE9D |
    JMP.W (DATA8_02AEA3,X)        ;$02AEA0 |

DATA8_02AEA3:
    db $F2,$AE,$F2,$AE,$C4        ;$02AEA3 |
    LDX.W LOOSE_OP_00AEAD         ;$02AEA8 |
    SBC.B ($AE)                   ;$02AEAB |
    JSR.W CODE_FN_02AEB9          ;$02AEAD |
    LDA.W #$AEFB                  ;$02AEB0 |
    STA.W Obj_TickCallbackAddr,Y  ;$02AEB3 |
    JMP.W CODE_JP_02AEFB          ;$02AEB6 |

CODE_FN_02AEB9:
    LDA.W #$00E4                  ;$02AEB9 |
    LDX.W #$0000                  ;$02AEBC |
    JSL.L CODE_FL_03D6B9          ;$02AEBF |
    RTS                           ;$02AEC3 |
    LDA.W $7607,Y                 ;$02AEC4 |
    CMP.W #$0000                  ;$02AEC7 |
    BCC CODE_02AED5               ;$02AECA |
    LDA.W #$AEFB                  ;$02AECC |
    STA.W Obj_TickCallbackAddr,Y  ;$02AECF |
    JMP.W CODE_JP_02AEFB          ;$02AED2 |

CODE_02AED5:
    JSR.W CODE_FN_02AEDB          ;$02AED5 |
    JMP.W CODE_JP_02AEF2          ;$02AED8 |

CODE_FN_02AEDB:
    LDA.W #$00E6                  ;$02AEDB |
    LDX.W #$0000                  ;$02AEDE |
    JSL.L CODE_FL_03D6B9          ;$02AEE1 |
    LDA.W #$FFFF                  ;$02AEE5 |
    STA.W $761B,Y                 ;$02AEE8 |
    LDA.W #$0001                  ;$02AEEB |
    STA.W $761F,Y                 ;$02AEEE |
    RTS                           ;$02AEF1 |

CODE_JP_02AEF2:
    LDA.W #$AF05                  ;$02AEF2 |
    STA.W Obj_TickCallbackAddr,Y  ;$02AEF5 |
    JMP.W CODE_JP_02AF05          ;$02AEF8 |

CODE_JP_02AEFB:
    TYX                           ;$02AEFB |
    SEP #$20                      ;$02AEFC |
    DEC.W Obj_VAR2,X              ;$02AEFE |
    REP #$20                      ;$02AF01 |
    BEQ CODE_02AF20               ;$02AF03 |

CODE_JP_02AF05:
    TYX                           ;$02AF05 |
    SEP #$20                      ;$02AF06 |
    DEC.W $7613,X                 ;$02AF08 |
    REP #$20                      ;$02AF0B |
    BEQ CODE_02AF20               ;$02AF0D |

CODE_JP_02AF0F:
    JSL.L AS_BeginAltInterpreter  ;$02AF0F |
    BCC CODE_02AF60               ;$02AF13 |
    LDA.W $7613,Y                 ;$02AF15 |
    AND.W #$00FF                  ;$02AF18 |
    BNE CODE_02AF20               ;$02AF1B |
    JMP.W CODE_JP_02B154          ;$02AF1D |

CODE_02AF20:
    JSL.L CODE_FL_03AD1A          ;$02AF20 |
    LDX.W $760B,Y                 ;$02AF24 |
    JSR.W (DATA8_02AF56,X)        ;$02AF27 |
    LDX.W $760F,Y                 ;$02AF2A |
    LDA.L DATA8_02AF4A,X          ;$02AF2D |
    LDX.W #$00C4                  ;$02AF31 |
    JSL.L SetScriptPointer        ;$02AF34 |
    LDA.W $7613,Y                 ;$02AF38 |
    AND.W #$FF00                  ;$02AF3B |
    STA.W $7613,Y                 ;$02AF3E |
    LDA.W #$AF0F                  ;$02AF41 |
    STA.W Obj_TickCallbackAddr,Y  ;$02AF44 |
    JMP.W CODE_JP_02AF0F          ;$02AF47 |

DATA8_02AF4A:
    db $D9,$00,$D9,$00,$02,$01,$02,$01;$02AF4A |
    db $07,$01,$07,$01            ;$02AF52 |

DATA8_02AF56:
    db $C3,$AE,$C3,$AE,$DB,$AE,$B9,$AE;$02AF56 |
    db $C3,$AE                    ;$02AF5E |

CODE_02AF60:
    LDX.W #$000C                  ;$02AF60 |
    LDY.W #$0004                  ;$02AF63 |
    JSL.L CODE_FL_03ADE4          ;$02AF66 |
    JSL.L CODE_FL_03B414          ;$02AF6A |
    BCS CODE_02AF96               ;$02AF6E |
    BEQ CODE_02AF8D               ;$02AF70 |
    LDA.W $7613,Y                 ;$02AF72 |
    BMI CODE_02AF9B               ;$02AF75 |
    ORA.W #$8000                  ;$02AF77 |
    STA.W $7613,Y                 ;$02AF7A |
    LDA.W #$FC00                  ;$02AF7D |
    STA.W Obj_YSpeed,Y            ;$02AF80 |
    LDA.W #$000C                  ;$02AF83 |
    LDX.W #$002F                  ;$02AF86 |
    JSL.L CODE_FL_009AEB          ;$02AF89 |

CODE_02AF8D:
    LDX.W $760B,Y                 ;$02AF8D |
    JSR.W (DATA8_02AD96,X)        ;$02AF90 |
    JMP.W CODE_JP_028DD9          ;$02AF93 |

CODE_02AF96:
    LDA.W #$0006                  ;$02AF96 |
    BRA CODE_02AF9E               ;$02AF99 |

CODE_02AF9B:
    LDA.W #$0000                  ;$02AF9B |

CODE_02AF9E:
    STA.W $753D,Y                 ;$02AF9E |
    LDA.W #$8824                  ;$02AFA1 |
    STA.W Obj_TickCallbackAddr,Y  ;$02AFA4 |
    JMP.W CODE_JP_02B187          ;$02AFA7 |

CODE_JP_02AFAA:
    JSL.L AS_BeginAltInterpreter  ;$02AFAA |
    BCC CODE_02AFB3               ;$02AFAE |
    JMP.W CODE_JP_02B154          ;$02AFB0 |

CODE_02AFB3:
    LDX.W $762B,Y                 ;$02AFB3 |
    LDA.W $762F,Y                 ;$02AFB6 |
    JSL.L CODE_FL_03AE04          ;$02AFB9 |
    JSL.L CODE_FL_03A4A4          ;$02AFBD |
    JSL.L CODE_FL_03B414          ;$02AFC1 |
    BCC CODE_02AFD4               ;$02AFC5 |
    PHP                           ;$02AFC7 |
    JSL.L CODE_FL_03ACBE          ;$02AFC8 |
    LDA.W $37A2,Y                 ;$02AFCC |
    LSR A                         ;$02AFCF |
    STA.W $37A2,Y                 ;$02AFD0 |
    PLP                           ;$02AFD3 |

CODE_02AFD4:
    BEQ CODE_02AFDC               ;$02AFD4 |
    BPL CODE_02AFE5               ;$02AFD6 |
    TYX                           ;$02AFD8 |
    STZ.W Obj_YSpeed,X            ;$02AFD9 |

CODE_02AFDC:
    LDX.W $760B,Y                 ;$02AFDC |
    JSR.W (DATA8_02AD96,X)        ;$02AFDF |
    JMP.W CODE_JP_028DD9          ;$02AFE2 |

CODE_02AFE5:
    LDA.W #$93AC                  ;$02AFE5 |
    LDX.W $748D,Y                 ;$02AFE8 |
    CPX.W #$0004                  ;$02AFEB |
    BEQ CODE_02AFF9               ;$02AFEE |
    LDA.W #$0000                  ;$02AFF0 |
    STA.W $753D,Y                 ;$02AFF3 |
    LDA.W #$8824                  ;$02AFF6 |

CODE_02AFF9:
    STA.W Obj_TickCallbackAddr,Y  ;$02AFF9 |
    JMP.W CODE_JP_02B187          ;$02AFFC |

CODE_JP_02AFFF:
    TYX                           ;$02AFFF |
    DEC.W $7613,X                 ;$02B000 |
    BPL CODE_JP_02B008            ;$02B003 |
    JMP.W CODE_JP_02B154          ;$02B005 |

CODE_JP_02B008:
    JSL.L AS_BeginAltInterpreter  ;$02B008 |
    LDX.W $762B,Y                 ;$02B00C |
    LDA.W $762F,Y                 ;$02B00F |
    JSL.L CODE_FL_03AE04          ;$02B012 |
    JSL.L CODE_FL_02B301          ;$02B016 |
    JSL.L CODE_FL_03A4A4          ;$02B01A |
    JSL.L CODE_FL_03B414          ;$02B01E |
    BCC CODE_02B03F               ;$02B022 |
    PHP                           ;$02B024 |
    JSL.L CODE_FL_03ACBE          ;$02B025 |
    LDA.W $7617,Y                 ;$02B029 |
    BMI CODE_02B03E               ;$02B02C |
    LDA.W #$0100                  ;$02B02E |
    STA.W $37A2,Y                 ;$02B031 |
    LDX.W $760B,Y                 ;$02B034 |
    JSR.W (DATA8_02B071,X)        ;$02B037 |
    JSL.L CODE_FL_02B1C0          ;$02B03A |

CODE_02B03E:
    PLP                           ;$02B03E |

CODE_02B03F:
    BEQ CODE_02B04D               ;$02B03F |
    BPL CODE_02B056               ;$02B041 |
    LDA.W #$00F4                  ;$02B043 |
    LDX.W #$002F                  ;$02B046 |
    JSL.L CODE_FL_009AEB          ;$02B049 |

CODE_02B04D:
    LDX.W $760B,Y                 ;$02B04D |
    JSR.W (DATA8_02ADA4,X)        ;$02B050 |
    JMP.W CODE_JP_028DD9          ;$02B053 |

CODE_02B056:
    LDA.W $7617,Y                 ;$02B056 |
    BMI CODE_02B064               ;$02B059 |
    LDX.W $760B,Y                 ;$02B05B |
    JSR.W (DATA8_02B07B,X)        ;$02B05E |
    JMP.W CODE_JP_028DD9          ;$02B061 |

CODE_02B064:
    JSL.L CODE_FL_03ACDE          ;$02B064 |
    LDX.W $760B,Y                 ;$02B068 |
    JSR.W (DATA8_02B085,X)        ;$02B06B |
    JMP.W CODE_JP_028DD9          ;$02B06E |

DATA8_02B071:
    db $5E,$AE,$5E,$AE,$58,$AE,$68,$AE;$02B071 |
    db $5E,$AE                    ;$02B079 |

DATA8_02B07B:
    db $56,$A9,$56,$A9,$5C,$AB,$D8,$AC;$02B07B |
    db $56,$A9                    ;$02B083 |

DATA8_02B085:
    db $9A,$A9,$9A,$A9,$97,$AB,$E0,$AC;$02B085 |
    db $9A,$A9                    ;$02B08D |
    JSL.L AS_BeginAltInterpreter  ;$02B08F |
    BCS CODE_02B0BC               ;$02B093 |
    JSL.L CODE_FL_03BA6C          ;$02B095 |
    JMP.W CODE_JP_028DD9          ;$02B099 |
    TYX                           ;$02B09C |
    LDA.W $368E,X                 ;$02B09D |
    AND.W #$FFF0                  ;$02B0A0 |
    CMP.W $7627,X                 ;$02B0A3 |
    BEQ CODE_02B0B0               ;$02B0A6 |
    DEC.W $7613,X                 ;$02B0A8 |
    BMI CODE_02B0BC               ;$02B0AB |
    STA.W $7627,X                 ;$02B0AD |

CODE_02B0B0:
    DEC.W $7613,X                 ;$02B0B0 |
    BMI CODE_02B0BC               ;$02B0B3 |
    JSL.L CODE_FL_03BA6C          ;$02B0B5 |
    JMP.W CODE_JP_028DD9          ;$02B0B9 |

CODE_02B0BC:
    LDA.W #$011C                  ;$02B0BC |
    LDX.W #$00C4                  ;$02B0BF |
    JSL.L SetScriptPointer        ;$02B0C2 |
    LDA.W #$B0CC                  ;$02B0C6 |
    STA.W Obj_TickCallbackAddr,Y  ;$02B0C9 |
    JSL.L AS_BeginAltInterpreter  ;$02B0CC |
    BCS CODE_02B0D9               ;$02B0D0 |
    JSL.L CODE_FL_03BA6C          ;$02B0D2 |
    JMP.W CODE_JP_028DD9          ;$02B0D6 |

CODE_02B0D9:
    JMP.W CODE_JP_02B154          ;$02B0D9 |

CODE_JP_02B0DC:
    LDA.W Lives,Y                 ;$02B0DC |
    BEQ CODE_02B118               ;$02B0DF |
    LDA.W #$00D7                  ;$02B0E1 |
    JSL.L PlaySFX                 ;$02B0E4 |
    LDY.B $39                     ;$02B0E8 |
    LDA.W #$0000                  ;$02B0EA |
    LDX.W #$001F                  ;$02B0ED |
    JSL.L CODE_FL_009AEB          ;$02B0F0 |
    LDA.W #$000A                  ;$02B0F4 |
    LDX.W #$0047                  ;$02B0F7 |
    JSL.L CODE_FL_009AEB          ;$02B0FA |
    LDA.W #$0008                  ;$02B0FE |
    STA.W $35EF,Y                 ;$02B101 |
    LDA.W #$0030                  ;$02B104 |
    STA.W Helper_Invincible,Y     ;$02B107 |
    LDA.W #$0000                  ;$02B10A |
    LDX.W #$89EA                  ;$02B10D |
    JSL.L CODE_FL_03D6B9          ;$02B110 |
    JML.L CODE_JL_03F666          ;$02B114 |

CODE_02B118:
    JMP.W CODE_JP_028DD9          ;$02B118 |

CODE_JP_02B11B:
    TYA                           ;$02B11B |
    EOR.W #$0006                  ;$02B11C |
    TAX                           ;$02B11F |
    LDA.W $33DD,Y                 ;$02B120 |
    STA.W $33DD,X                 ;$02B123 |
    LDA.W $33E3,Y                 ;$02B126 |
    STA.W $33E3,X                 ;$02B129 |
    LDA.W $33E9,Y                 ;$02B12C |
    STA.W $33E9,X                 ;$02B12F |
    LDA.W $33EF,Y                 ;$02B132 |
    STA.W $33EF,X                 ;$02B135 |
    LDA.W #$929D                  ;$02B138 |
    STA.W Obj_TickCallbackAddr,X  ;$02B13B |
    LDA.W #$0004                  ;$02B13E |
    STA.W Obj_TickCallbackBank,X  ;$02B141 |
    LDA.W #$DA80                  ;$02B144 |
    STA.W Obj_TickCallbackAddr,Y  ;$02B147 |
    LDA.W #$0003                  ;$02B14A |
    STA.W Obj_TickCallbackBank,Y  ;$02B14D |
    JML.L CODE_JL_03DA80          ;$02B150 |

CODE_JP_02B154:
    JSL.L CODE_FL_03D703          ;$02B154 |
    LDA.W #$0000                  ;$02B158 |
    STA.W $34D1,Y                 ;$02B15B |
    STA.W $7461,Y                 ;$02B15E |
    JSL.L CODE_FL_03F4FA          ;$02B161 |
    BCS CODE_02B184               ;$02B165 |
    LDA.W #$0008                  ;$02B167 |
    STA.W $35EF,Y                 ;$02B16A |
    LDA.W #$003C                  ;$02B16D |
    STA.W Helper_Invincible,Y     ;$02B170 |
    LDA.W #$0000                  ;$02B173 |
    LDX.W #$88D0                  ;$02B176 |
    JSL.L CODE_FL_03D6B9          ;$02B179 |
    JSL.L CODE_FL_03D9F3          ;$02B17D |
    JMP.W CODE_JP_029ED4          ;$02B181 |

CODE_02B184:
    JMP.W CODE_JP_02BE8A          ;$02B184 |

CODE_JP_02B187:
    JSL.L CODE_FL_03D703          ;$02B187 |
    LDA.W #$0000                  ;$02B18B |
    STA.W $34D1,Y                 ;$02B18E |
    STA.W $7461,Y                 ;$02B191 |
    JSL.L CODE_FL_03F4FA          ;$02B194 |
    BCS CODE_02B1B7               ;$02B198 |
    LDA.W #$0008                  ;$02B19A |
    STA.W $35EF,Y                 ;$02B19D |
    LDA.W #$003C                  ;$02B1A0 |
    STA.W Helper_Invincible,Y     ;$02B1A3 |
    LDA.W #$0000                  ;$02B1A6 |
    LDX.W #$88D0                  ;$02B1A9 |
    JSL.L CODE_FL_03D6B9          ;$02B1AC |
    JSL.L CODE_FL_03D9F3          ;$02B1B0 |
    JMP.W CODE_JP_028DD9          ;$02B1B4 |

CODE_02B1B7:
    LDA.W #$BE8A                  ;$02B1B7 |
    STA.W Obj_TickCallbackAddr,Y  ;$02B1BA |
    JMP.W CODE_JP_028DD9          ;$02B1BD |

CODE_FL_02B1C0:
    LDA.W $36FA,Y                 ;$02B1C0 |
    STA.W ObjVar1_Temp            ;$02B1C3 |
    LDA.W #$F400                  ;$02B1C6 |
    LDX.W #$002F                  ;$02B1C9 |
    JSL.L CODE_FL_009AEB          ;$02B1CC |
    RTL                           ;$02B1D0 |

CODE_FL_02B1D1:
    LDA.W $7623,Y                 ;$02B1D1 |
    BMI CODE_02B1EA               ;$02B1D4 |
    SEP #$20                      ;$02B1D6 |
    DEC A                         ;$02B1D8 |
    REP #$20                      ;$02B1D9 |
    BNE CODE_02B1E7               ;$02B1DB |
    SEC                           ;$02B1DD |
    SBC.W #$00FC                  ;$02B1DE |
    PHA                           ;$02B1E1 |
    JSL.L CODE_FL_02B1EB          ;$02B1E2 |
    PLA                           ;$02B1E6 |

CODE_02B1E7:
    STA.W $7623,Y                 ;$02B1E7 |

CODE_02B1EA:
    RTL                           ;$02B1EA |

CODE_FL_02B1EB:
    LDA.W $36FA,Y                 ;$02B1EB |
    STA.W ObjVar1_Temp            ;$02B1EE |
    LDA.W #$0C0C                  ;$02B1F1 |
    LDX.W #$0030                  ;$02B1F4 |
    JSL.L CODE_FL_009AEB          ;$02B1F7 |
    RTL                           ;$02B1FB |

CODE_FN_02B1FC:
    LDY.B $39                     ;$02B1FC |
    LDA.W $7633,Y                 ;$02B1FE |
    BNE CODE_02B242               ;$02B201 |
    LDA.W $7607,Y                 ;$02B203 |
    CMP.W #$0006                  ;$02B206 |
    BCC CODE_02B242               ;$02B209 |
    LDX.W $748D,Y                 ;$02B20B |
    JMP.W (DATA8_02B211,X)        ;$02B20E |

DATA8_02B211:
    db $42,$B2,$1D,$B2,$43,$B2,$42,$B2;$02B211 |
    db $1D,$B2,$42,$B2            ;$02B219 |
    TYX                           ;$02B21D |
    LDA.W $7465,X                 ;$02B21E |
    CMP.W #$0002                  ;$02B221 |
    LDY.W #$0002                  ;$02B224 |
    BCC CODE_02B22C               ;$02B227 |
    LDY.W #$0003                  ;$02B229 |

CODE_02B22C:
    STZ.W $746D,X                 ;$02B22C |
    STZ.W $7471,X                 ;$02B22F |
    STZ.W $7465,X                 ;$02B232 |
    STZ.W $76D3                   ;$02B235 |
    STZ.W $76D5                   ;$02B238 |
    TYA                           ;$02B23B |
    JSL.L CODE_FL_03987F          ;$02B23C |
    LDY.B $39                     ;$02B240 |

CODE_02B242:
    RTS                           ;$02B242 |
    LDY.W #$0005                  ;$02B243 |
    LDX.W #$0000                  ;$02B246 |
    LDA.W #$0000                  ;$02B249 |
    JSL.L CODE_FL_03987F          ;$02B24C |
    LDY.B $39                     ;$02B250 |
    RTS                           ;$02B252 |

CODE_FL_02B253:
    LDA.W $7435,Y                 ;$02B253 |
    BEQ CODE_02B271               ;$02B256 |
    LDA.W $36F2,Y                 ;$02B258 |
    BEQ CODE_02B271               ;$02B25B |
    LDA.W $33DD,Y                 ;$02B25D |
    AND.W #$0003                  ;$02B260 |
    CMP.W #$0003                  ;$02B263 |
    BNE CODE_02B271               ;$02B266 |
    LDA.W $33DD,Y                 ;$02B268 |
    AND.W #$FFFE                  ;$02B26B |
    STA.W $33DD,Y                 ;$02B26E |

CODE_02B271:
    JSL.L CODE_FL_03CCE4          ;$02B271 |
    LDA.W $33E9,Y                 ;$02B275 |
    STA.W Obj_VAR1,Y              ;$02B278 |
    STA.W $7657,Y                 ;$02B27B |
    STA.W $768F,Y                 ;$02B27E |
    LDA.W #$0000                  ;$02B281 |
    STA.W $74ED,Y                 ;$02B284 |
    LDA.W $33DD,Y                 ;$02B287 |
    AND.W #$001F                  ;$02B28A |
    STA.W $74E5,Y                 ;$02B28D |
    AND.W #$0003                  ;$02B290 |
    ASL A                         ;$02B293 |
    STA.W $7607,Y                 ;$02B294 |
    LDA.W $33DD,Y                 ;$02B297 |
    AND.W #$001C                  ;$02B29A |
    LSR A                         ;$02B29D |
    CMP.W #$0009                  ;$02B29E |
    BCC CODE_02B2A6               ;$02B2A1 |
    LDA.W #$0000                  ;$02B2A3 |

CODE_02B2A6:
    STA.W $760B,Y                 ;$02B2A6 |
    TAX                           ;$02B2A9 |
    LDA.W $33E3,Y                 ;$02B2AA |
    LSR A                         ;$02B2AD |
    LDA.W $748D,Y                 ;$02B2AE |
    BCC CODE_02B2B4               ;$02B2B1 |
    INC A                         ;$02B2B3 |

CODE_02B2B4:
    ASL A                         ;$02B2B4 |
    STA.W $760F,Y                 ;$02B2B5 |
    LDA.W $75CB,Y                 ;$02B2B8 |
    BNE CODE_02B2C1               ;$02B2BB |
    JSL.L CODE_FL_03D703          ;$02B2BD |

CODE_02B2C1:
    LDA.W #$0008                  ;$02B2C1 |
    STA.W $35E3,Y                 ;$02B2C4 |
    PHX                           ;$02B2C7 |
    JSR.W CODE_FN_02B2CD          ;$02B2C8 |
    PLX                           ;$02B2CB |
    RTL                           ;$02B2CC |

CODE_FN_02B2CD:
    LDA.W $36C6,Y                 ;$02B2CD |
    BNE CODE_02B2F0               ;$02B2D0 |
    LDA.W $760B,Y                 ;$02B2D2 |
    CMP.W #$0006                  ;$02B2D5 |
    BNE CODE_02B2F0               ;$02B2D8 |
    LDA.W $7607,Y                 ;$02B2DA |
    LDX.W $36EA,Y                 ;$02B2DD |
    BNE CODE_02B2E5               ;$02B2E0 |
    ORA.W #$0008                  ;$02B2E2 |

CODE_02B2E5:
    TAX                           ;$02B2E5 |
    LDA.L DATA8_02B2F1,X          ;$02B2E6 |
    JSL.L PlaySFX                 ;$02B2EA |
    LDY.B $39                     ;$02B2EE |

CODE_02B2F0:
    RTS                           ;$02B2F0 |

DATA8_02B2F1:
    db $0A,$00,$09,$00,$09,$00,$09,$00;$02B2F1 |
    db $09,$00,$09,$00,$09,$00,$09,$00;$02B2F9 |

CODE_FL_02B301:
    LDA.W $7617,Y                 ;$02B301 |
    BMI CODE_02B320               ;$02B304 |
    LDA.W $368E,Y                 ;$02B306 |
    AND.W #$0300                  ;$02B309 |
    BEQ CODE_02B320               ;$02B30C |
    XBA                           ;$02B30E |
    DEC A                         ;$02B30F |
    LDX.W $7657,Y                 ;$02B310 |
    BPL CODE_02B318               ;$02B313 |
    ORA.W #$0002                  ;$02B315 |

CODE_02B318:
    ASL A                         ;$02B318 |
    TAX                           ;$02B319 |
    LDA.L DATA8_02B327,X          ;$02B31A |
    BNE CODE_02B323               ;$02B31E |

CODE_02B320:
    LDA.W #$0000                  ;$02B320 |

CODE_02B323:
    STA.W $7663,Y                 ;$02B323 |
    RTL                           ;$02B326 |

DATA8_02B327:
    db $40,$00,$C0,$FF,$C0,$FF,$40,$00;$02B327 |

CODE_FL_02B32F:
    JSL.L CODE_FL_03C595          ;$02B32F |
    BCS CODE_02B373               ;$02B333 |
    LDA.W AbilityTable,Y          ;$02B335 |
    BEQ CODE_02B373               ;$02B338 |
    LDX.W $7607,Y                 ;$02B33A |
    LDA.L DATA8_02B374,X          ;$02B33D |
    JSL.L CallRNG_ModA            ;$02B341 |
    LDY.B $39                     ;$02B345 |
    CMP.W #$0000                  ;$02B347 |
    BNE CODE_02B373               ;$02B34A |
    STZ.W $7583                   ;$02B34C |
    LDA.W AbilityTable,Y          ;$02B34F |
    CMP.W #$0014                  ;$02B352 |
    BNE CODE_02B35D               ;$02B355 |
    LDA.W $7509,Y                 ;$02B357 |
    STA.W $7583                   ;$02B35A |

CODE_02B35D:
    LDA.W AbilityTable,Y          ;$02B35D |
    ASL A                         ;$02B360 |
    ORA.W #$8000                  ;$02B361 |
    JSL.L CODE_FL_02A504          ;$02B364 |
    LDA.W #$0000                  ;$02B368 |
    JSL.L CODE_FL_029C71          ;$02B36B |
    JSL.L CODE_FL_03A28B          ;$02B36F |

CODE_02B373:
    RTL                           ;$02B373 |

DATA8_02B374:
    db $18,$00,$0C,$00,$08,$00,$03,$00;$02B374 |

CODE_FL_02B37C:
    LDA.W Wheelie_Rider           ;$02B37C |
    BNE CODE_02B3B3               ;$02B37F |
    LDA.W $752D,Y                 ;$02B381 |
    BEQ CODE_02B3B3               ;$02B384 |
    LDX.W $7607,Y                 ;$02B386 |
    LDA.L DATA8_02B3B4,X          ;$02B389 |
    JSL.L CallRNG_ModA            ;$02B38D |
    LDY.B $39                     ;$02B391 |
    CMP.W #$0000                  ;$02B393 |
    BNE CODE_02B3B3               ;$02B396 |
    LDA.W #$0000                  ;$02B398 |
    STA.W $752D,Y                 ;$02B39B |
    STA.W $35FD                   ;$02B39E |
    LDA.W #$8000                  ;$02B3A1 |
    JSL.L CODE_FL_02A504          ;$02B3A4 |
    LDA.W #$0010                  ;$02B3A8 |
    JSL.L CODE_FL_029D2F          ;$02B3AB |
    JSL.L CODE_FL_03A28B          ;$02B3AF |

CODE_02B3B3:
    RTL                           ;$02B3B3 |

DATA8_02B3B4:
    db $18,$00,$0C,$00,$08,$00,$03,$00;$02B3B4 |
    LDA.W #$FFFF                  ;$02B3BC |
    STA.W $761B,Y                 ;$02B3BF |
    LDA.W #$0001                  ;$02B3C2 |
    STA.W $761F,Y                 ;$02B3C5 |
    RTL                           ;$02B3C8 |
    LDA.W #$0000                  ;$02B3C9 |
    LDX.W $760F,Y                 ;$02B3CC |
    CPX.W #$0004                  ;$02B3CF |
    BCC CODE_02B3D7               ;$02B3D2 |
    LDA.W #$0002                  ;$02B3D4 |

CODE_02B3D7:
    LDX.W #$003A                  ;$02B3D7 |
    JSL.L CODE_FL_009AEB          ;$02B3DA |
    RTL                           ;$02B3DE |

CODE_FL_02B3DF:
    LDA.W $7607,Y                 ;$02B3DF |
    AND.W #$0003                  ;$02B3E2 |
    CMP.W #$0002                  ;$02B3E5 |
    BCC CODE_02B3F4               ;$02B3E8 |
    LDA.W #$0000                  ;$02B3EA |
    LDX.W #$001F                  ;$02B3ED |
    JSL.L CODE_FL_009AEB          ;$02B3F0 |

CODE_02B3F4:
    RTL                           ;$02B3F4 |

CODE_FL_02B3F5:
    LDA.W $7435,Y                 ;$02B3F5 |
    BNE CODE_02B42A               ;$02B3F8 |
    LDA.W AbilityTable,Y          ;$02B3FA |
    BEQ CODE_02B407               ;$02B3FD |
    LDA.W #$0000                  ;$02B3FF |
    STA.W $7465,Y                 ;$02B402 |
    BRA CODE_02B42B               ;$02B405 |

CODE_02B407:
    LDA.W $748D,Y                 ;$02B407 |
    CMP.W #$0004                  ;$02B40A |
    BEQ CODE_02B423               ;$02B40D |
    LDA.W $7465,Y                 ;$02B40F |
    CLC                           ;$02B412 |
    ADC.W $7469,Y                 ;$02B413 |
    BEQ CODE_02B42B               ;$02B416 |
    LDA.W $36C8                   ;$02B418 |
    BEQ CODE_02B424               ;$02B41B |
    LDA.W #$0008                  ;$02B41D |
    STA.W $748D,Y                 ;$02B420 |

CODE_02B423:
    RTL                           ;$02B423 |

CODE_02B424:
    LDA.W #$0002                  ;$02B424 |
    STA.W $748D,Y                 ;$02B427 |

CODE_02B42A:
    RTL                           ;$02B42A |

CODE_02B42B:
    LDA.W $36C6,Y                 ;$02B42B |
    BEQ CODE_02B438               ;$02B42E |
    LDA.W #$0006                  ;$02B430 |
    STA.W $748D,Y                 ;$02B433 |
    BRA CODE_02B43E               ;$02B436 |

CODE_02B438:
    LDA.W #$0000                  ;$02B438 |
    STA.W $748D,Y                 ;$02B43B |

CODE_02B43E:
    LDA.W #$0000                  ;$02B43E |
    STA.W $7469,Y                 ;$02B441 |
    STA.W $7461,Y                 ;$02B444 |
    RTL                           ;$02B447 |
    JSL.L CODE_FL_03C622          ;$02B448 |

CODE_JP_02B44C:
    JMP.W (DATA8_02B44F,X)        ;$02B44C |

DATA8_02B44F:
    db $5F,$B4,$97,$B4,$C6,$B4,$19,$B5;$02B44F |
    db $4C,$B5,$9C,$B5,$EF,$B5,$3E,$B6;$02B457 |
    JSL.L CODE_FL_03CCEC          ;$02B45F |
    LDA.L DATA8_C41851,X          ;$02B463 |
    LDX.W #$00C4                  ;$02B467 |
    JSL.L SetScriptPointer        ;$02B46A |
    LDA.W #$B474                  ;$02B46E |
    STA.W Obj_TickCallbackAddr,Y  ;$02B471 |
    JSL.L AS_BeginAltInterpreter  ;$02B474 |
    BCS CODE_02B481               ;$02B478 |
    JSL.L CODE_FL_03BB62          ;$02B47A |
    JMP.W CODE_JP_028DA5          ;$02B47E |

CODE_02B481:
    LDA.W $36EA,Y                 ;$02B481 |
    BNE CODE_02B494               ;$02B484 |
    LDA.W $368E,Y                 ;$02B486 |
    AND.W ButtonMap_P2Shield,Y    ;$02B489 |
    BEQ CODE_02B494               ;$02B48C |
    LDX.W #$0006                  ;$02B48E |
    JMP.W CODE_JP_02B44C          ;$02B491 |

CODE_02B494:
    JMP.W CODE_JP_029ED4          ;$02B494 |
    LDA.W #$0036                  ;$02B497 |
    JSL.L CODE_FL_0581A9          ;$02B49A |
    LDA.W #$1884                  ;$02B49E |
    LDX.W #$00C4                  ;$02B4A1 |
    JSL.L SetScriptPointer        ;$02B4A4 |
    LDA.W #$B4AE                  ;$02B4A8 |
    STA.W Obj_TickCallbackAddr,Y  ;$02B4AB |
    JSL.L AS_BeginAltInterpreter  ;$02B4AE |
    BCS CODE_02B4C3               ;$02B4B2 |
    JSL.L CODE_FL_03B942          ;$02B4B4 |
    LDA.W Obj_VAR4,Y              ;$02B4B8 |
    BEQ CODE_02B4C0               ;$02B4BB |
    JMP.W CODE_JP_029EFA          ;$02B4BD |

CODE_02B4C0:
    JMP.W CODE_JP_028DA5          ;$02B4C0 |

CODE_02B4C3:
    JMP.W CODE_JP_029ED4          ;$02B4C3 |
    LDA.W #$005F                  ;$02B4C6 |
    JSL.L PlaySFX                 ;$02B4C9 |
    LDY.B $39                     ;$02B4CD |
    LDA.W #$0500                  ;$02B4CF |
    STA.W Obj_YSpeed,Y            ;$02B4D2 |
    LDA.W #$001E                  ;$02B4D5 |
    STA.W $7509,Y                 ;$02B4D8 |
    LDA.W #$0200                  ;$02B4DB |
    STA.W $37A2,Y                 ;$02B4DE |
    JSL.L CODE_FL_03AC95          ;$02B4E1 |
    LDA.W #$0060                  ;$02B4E5 |
    JSL.L CODE_FL_0581A9          ;$02B4E8 |
    LDA.W #$18AF                  ;$02B4EC |
    LDX.W #$00C4                  ;$02B4EF |
    JSL.L SetScriptPointer        ;$02B4F2 |
    LDA.W #$B4FC                  ;$02B4F6 |
    STA.W Obj_TickCallbackAddr,Y  ;$02B4F9 |
    JSL.L AS_BeginAltInterpreter  ;$02B4FC |
    JSL.L CODE_FL_03A4A4          ;$02B500 |
    JSL.L CODE_FL_03B6AB          ;$02B504 |
    BNE CODE_02B513               ;$02B508 |
    TYX                           ;$02B50A |
    DEC.W $7509,X                 ;$02B50B |
    BMI CODE_02B516               ;$02B50E |
    JMP.W CODE_JP_028DA5          ;$02B510 |

CODE_02B513:
    JMP.W CODE_JP_029E53          ;$02B513 |

CODE_02B516:
    JMP.W CODE_JP_029E8F          ;$02B516 |
    LDA.W #$005F                  ;$02B519 |
    JSL.L PlaySFX                 ;$02B51C |
    LDY.B $39                     ;$02B520 |
    LDA.W #$016E                  ;$02B522 |
    STA.W Obj_Pose,Y              ;$02B525 |
    LDA.W #$006A                  ;$02B528 |
    JSL.L CODE_FL_0581A9          ;$02B52B |
    LDA.W #$B535                  ;$02B52F |
    STA.W Obj_TickCallbackAddr,Y  ;$02B532 |
    JSL.L CODE_FL_03B950          ;$02B535 |
    BNE CODE_02B546               ;$02B539 |
    LDA.W $368E,Y                 ;$02B53B |
    AND.W ButtonMap_P2Shield,Y    ;$02B53E |
    BEQ CODE_02B549               ;$02B541 |
    JMP.W CODE_JP_028DA5          ;$02B543 |

CODE_02B546:
    JMP.W CODE_JP_029E53          ;$02B546 |

CODE_02B549:
    JMP.W CODE_JP_029E8F          ;$02B549 |
    LDA.W #$0000                  ;$02B54C |
    STA.W $7509,Y                 ;$02B54F |
    LDA.W #$0007                  ;$02B552 |
    JSL.L CODE_FL_03987F          ;$02B555 |
    LDA.W #$005F                  ;$02B559 |
    JSL.L PlaySFX                 ;$02B55C |
    LDY.B $39                     ;$02B560 |
    LDA.W #$016E                  ;$02B562 |
    STA.W Obj_Pose,Y              ;$02B565 |
    LDA.W #$0074                  ;$02B568 |
    JSL.L CODE_FL_0581A9          ;$02B56B |
    LDA.W #$B575                  ;$02B56F |
    STA.W Obj_TickCallbackAddr,Y  ;$02B572 |
    LDA.W $36FA,Y                 ;$02B575 |
    PHA                           ;$02B578 |
    LDX.W #$0000                  ;$02B579 |
    LDY.W #$0004                  ;$02B57C |
    JSL.L CODE_FL_03ADE4          ;$02B57F |
    PLA                           ;$02B583 |
    STA.W $36FA,Y                 ;$02B584 |
    JSL.L CODE_FL_03B6AB          ;$02B587 |
    BNE CODE_02B596               ;$02B58B |
    JSL.L CODE_FL_03CD01          ;$02B58D |
    BCS CODE_02B599               ;$02B591 |
    JMP.W CODE_JP_028DA5          ;$02B593 |

CODE_02B596:
    JMP.W CODE_JP_029E53          ;$02B596 |

CODE_02B599:
    JMP.W CODE_JP_029E8F          ;$02B599 |
    LDA.W #$0004                  ;$02B59C |
    STA.W $7509,Y                 ;$02B59F |
    LDA.W #$0000                  ;$02B5A2 |
    STA.W $750D,Y                 ;$02B5A5 |
    LDA.W #$007E                  ;$02B5A8 |
    JSL.L CODE_FL_0581A9          ;$02B5AB |
    JSL.L CODE_FL_058182          ;$02B5AF |
    LDA.W #$18BA                  ;$02B5B3 |
    LDX.W #$00C4                  ;$02B5B6 |
    JSL.L SetScriptPointer        ;$02B5B9 |
    LDA.W #$B5C3                  ;$02B5BD |
    STA.W Obj_TickCallbackAddr,Y  ;$02B5C0 |
    JSL.L AS_BeginAltInterpreter  ;$02B5C3 |
    BCS CODE_02B5D6               ;$02B5C7 |
    JSL.L CODE_FL_03B942          ;$02B5C9 |
    JSL.L CODE_FL_03CD30          ;$02B5CD |
    BCS CODE_02B5D6               ;$02B5D1 |
    JMP.W CODE_JP_028DA5          ;$02B5D3 |

CODE_02B5D6:
    LDX.W #$0001                  ;$02B5D6 |
    LDA.W #$0002                  ;$02B5D9 |
    JSL.L CODE_FL_039C7A          ;$02B5DC |
    JSL.L CODE_FL_03CD1F          ;$02B5E0 |
    BCC CODE_02B5EC               ;$02B5E4 |
    LDX.W #$000C                  ;$02B5E6 |
    JMP.W CODE_JP_02B44C          ;$02B5E9 |

CODE_02B5EC:
    JMP.W CODE_JP_029ED4          ;$02B5EC |
    LDA.W #$0004                  ;$02B5EF |
    STA.W $7509,Y                 ;$02B5F2 |
    LDA.W #$0000                  ;$02B5F5 |
    STA.W $750D,Y                 ;$02B5F8 |
    LDA.W #$009E                  ;$02B5FB |
    JSL.L CODE_FL_0581A9          ;$02B5FE |
    LDA.W #$18D8                  ;$02B602 |
    LDX.W #$00C4                  ;$02B605 |
    JSL.L SetScriptPointer        ;$02B608 |
    LDA.W #$B612                  ;$02B60C |
    STA.W Obj_TickCallbackAddr,Y  ;$02B60F |
    JSL.L AS_BeginAltInterpreter  ;$02B612 |
    BCS CODE_02B625               ;$02B616 |
    JSL.L CODE_FL_03B942          ;$02B618 |
    JSL.L CODE_FL_03CD30          ;$02B61C |
    BCS CODE_02B625               ;$02B620 |
    JMP.W CODE_JP_028DA5          ;$02B622 |

CODE_02B625:
    LDX.W #$0001                  ;$02B625 |
    LDA.W #$0004                  ;$02B628 |
    JSL.L CODE_FL_039C7A          ;$02B62B |
    JSL.L CODE_FL_03CD1F          ;$02B62F |
    BCC CODE_02B63B               ;$02B633 |
    LDX.W #$000E                  ;$02B635 |
    JMP.W CODE_JP_02B44C          ;$02B638 |

CODE_02B63B:
    JMP.W CODE_JP_029ED4          ;$02B63B |
    LDA.W #$0001                  ;$02B63E |
    STA.W $7449,Y                 ;$02B641 |
    STA.W $7455,Y                 ;$02B644 |
    JSL.L CODE_FL_03ACDE          ;$02B647 |
    LDA.W #$00BE                  ;$02B64B |
    JSL.L CODE_FL_0581A9          ;$02B64E |
    LDA.W #$190C                  ;$02B652 |
    LDX.W #$00C4                  ;$02B655 |
    JSL.L SetScriptPointer        ;$02B658 |
    LDA.W #$B662                  ;$02B65C |
    STA.W Obj_TickCallbackAddr,Y  ;$02B65F |
    JSL.L AS_BeginAltInterpreter  ;$02B662 |
    BCS CODE_02B673               ;$02B666 |
    JSL.L CODE_FL_03A4A4          ;$02B668 |
    JSL.L CODE_FL_03B414          ;$02B66C |
    JMP.W CODE_JP_028DA5          ;$02B670 |

CODE_02B673:
    LDA.W #$0009                  ;$02B673 |
    JSL.L CODE_FL_03987F          ;$02B676 |
    LDA.W #$016A                  ;$02B67A |
    STA.W Obj_Pose,Y              ;$02B67D |
    LDA.W #$0008                  ;$02B680 |
    STA.W $7509,Y                 ;$02B683 |
    TYX                           ;$02B686 |
    STZ.W $751D,X                 ;$02B687 |
    LDA.W #$B690                  ;$02B68A |
    STA.W Obj_TickCallbackAddr,Y  ;$02B68D |
    TYX                           ;$02B690 |
    DEC.W $7509,X                 ;$02B691 |
    BMI CODE_02B699               ;$02B694 |
    JMP.W CODE_JP_028DA5          ;$02B696 |

CODE_02B699:
    JMP.W CODE_JP_029ED4          ;$02B699 |
    LDX.W #$002E                  ;$02B69C |
    JSL.L CODE_FL_038DBA          ;$02B69F |
    LDA.W #$000C                  ;$02B6A3 |
    STA.W $7509,Y                 ;$02B6A6 |
    LDA.W #$016A                  ;$02B6A9 |
    STA.W Obj_Pose,Y              ;$02B6AC |
    LDA.W #$B6B5                  ;$02B6AF |
    STA.W Obj_TickCallbackAddr,Y  ;$02B6B2 |
    LDA.W $36EA,Y                 ;$02B6B5 |
    BEQ CODE_02B6C0               ;$02B6B8 |
    JSL.L CODE_FL_03B934          ;$02B6BA |
    BRA CODE_02B6C4               ;$02B6BE |

CODE_02B6C0:
    JSL.L CODE_FL_03B950          ;$02B6C0 |

CODE_02B6C4:
    TYX                           ;$02B6C4 |
    DEC.W $7509,X                 ;$02B6C5 |
    BMI CODE_02B6CD               ;$02B6C8 |
    JMP.W CODE_JP_029EFA          ;$02B6CA |

CODE_02B6CD:
    JMP.W CODE_JP_029E98          ;$02B6CD |
    LDA.W #$0004                  ;$02B6D0 |
    STA.W ObjVar4_Temp            ;$02B6D3 |
    LDA.W Obj_Pose,Y              ;$02B6D6 |
    LDX.W #$0072                  ;$02B6D9 |
    JSL.L CODE_FL_009AEB          ;$02B6DC |
    RTL                           ;$02B6E0 |
    JSL.L CODE_FL_03C691          ;$02B6E1 |

CODE_JP_02B6E5:
    JMP.W (DATA8_02B6E8,X)        ;$02B6E5 |

DATA8_02B6E8:
    db $F2,$B6,$12,$B7,$4E,$B7,$87,$B7;$02B6E8 |
    db $65,$B8                    ;$02B6F0 |
    LDA.W #$1AE4                  ;$02B6F2 |
    LDX.W #$00C4                  ;$02B6F5 |
    JSL.L SetScriptPointer        ;$02B6F8 |
    LDA.W #$B702                  ;$02B6FC |
    STA.W Obj_TickCallbackAddr,Y  ;$02B6FF |
    JSL.L AS_BeginAltInterpreter  ;$02B702 |
    BCS CODE_02B70F               ;$02B706 |
    JSL.L CODE_FL_03BB62          ;$02B708 |
    JMP.W CODE_JP_028DA5          ;$02B70C |

CODE_02B70F:
    JMP.W CODE_JP_029ED4          ;$02B70F |
    LDA.W #$00FC                  ;$02B712 |
    JSL.L CODE_FL_0581A9          ;$02B715 |
    LDA.W #$1B8C                  ;$02B719 |
    LDX.W #$00C4                  ;$02B71C |
    JSL.L SetScriptPointer        ;$02B71F |
    LDA.W #$B729                  ;$02B723 |
    STA.W Obj_TickCallbackAddr,Y  ;$02B726 |
    JSL.L AS_BeginAltInterpreter  ;$02B729 |
    BCS CODE_02B736               ;$02B72D |
    JSL.L CODE_FL_03B942          ;$02B72F |
    JMP.W CODE_JP_028DA5          ;$02B733 |

CODE_02B736:
    LDA.W ButtonMap_P2Shield,Y    ;$02B736 |
    LDX.W #$0003                  ;$02B739 |
    LDY.W #$001E                  ;$02B73C |
    JSL.L CODE_FL_03EC54          ;$02B73F |
    BCS CODE_02B748               ;$02B743 |
    JMP.W CODE_JP_029ED4          ;$02B745 |

CODE_02B748:
    LDX.W #$0002                  ;$02B748 |
    JMP.W CODE_JP_02B6E5          ;$02B74B |
    LDA.W #$0132                  ;$02B74E |
    JSL.L CODE_FL_0581A9          ;$02B751 |
    LDA.W #$1BB7                  ;$02B755 |
    LDX.W #$00C4                  ;$02B758 |
    JSL.L SetScriptPointer        ;$02B75B |
    LDA.W #$B765                  ;$02B75F |
    STA.W Obj_TickCallbackAddr,Y  ;$02B762 |
    JSL.L AS_BeginAltInterpreter  ;$02B765 |
    BCS CODE_02B784               ;$02B769 |
    JSL.L CODE_FL_03B980          ;$02B76B |
    BEQ CODE_02B773               ;$02B76F |
    BPL CODE_02B781               ;$02B771 |

CODE_02B773:
    LDA.W Obj_VAR4,Y              ;$02B773 |
    BEQ CODE_02B77E               ;$02B776 |
    JSR.W CODE_FN_029846          ;$02B778 |
    JSR.W CODE_FN_0299B5          ;$02B77B |

CODE_02B77E:
    JMP.W CODE_JP_028DA5          ;$02B77E |

CODE_02B781:
    JMP.W CODE_JP_029E53          ;$02B781 |

CODE_02B784:
    JMP.W CODE_JP_029ED4          ;$02B784 |
    LDA.W #$0001                  ;$02B787 |
    STA.W $7441,Y                 ;$02B78A |
    STA.W $7449,Y                 ;$02B78D |
    STA.W $740B,Y                 ;$02B790 |
    LDA.W #$0004                  ;$02B793 |
    STA.W $747D,Y                 ;$02B796 |
    LDA.W #$1C0A                  ;$02B799 |
    LDX.W #$00C4                  ;$02B79C |
    JSL.L SetScriptPointer        ;$02B79F |
    LDA.W #$B7A9                  ;$02B7A3 |
    STA.W Obj_TickCallbackAddr,Y  ;$02B7A6 |
    JSL.L AS_BeginAltInterpreter  ;$02B7A9 |
    BCS CODE_02B7B6               ;$02B7AD |
    JSL.L CODE_FL_03B934          ;$02B7AF |
    JMP.W CODE_JP_028DA5          ;$02B7B3 |

CODE_02B7B6:
    LDA.W #$0005                  ;$02B7B6 |
    STA.W $747D,Y                 ;$02B7B9 |
    LDA.W #$1C1E                  ;$02B7BC |
    LDX.W #$00C4                  ;$02B7BF |
    JSL.L SetScriptPointer        ;$02B7C2 |
    LDA.W #$B7E8                  ;$02B7C6 |
    STA.W Obj_TickCallbackAddr,Y  ;$02B7C9 |
    LDA.W #$0001                  ;$02B7CC |
    STA.W $74E5,Y                 ;$02B7CF |
    LDA.W #$0000                  ;$02B7D2 |
    STA.W $74F9,Y                 ;$02B7D5 |
    STA.W $74ED,Y                 ;$02B7D8 |
    LDA.W #$0002                  ;$02B7DB |
    LDY.W #$9FFF                  ;$02B7DE |
    LDX.W #$FFFF                  ;$02B7E1 |
    JML.L CODE_JL_03BDFA          ;$02B7E4 |
    LDA.W $7479,Y                 ;$02B7E8 |
    BEQ CODE_02B7FC               ;$02B7EB |
    JSL.L AS_BeginAltInterpreter  ;$02B7ED |
    JSL.L CODE_FL_03B934          ;$02B7F1 |
    JSL.L CODE_FL_03CD4E          ;$02B7F5 |
    JMP.W CODE_JP_028DA5          ;$02B7F9 |

CODE_02B7FC:
    LDA.W #$0164                  ;$02B7FC |
    STA.W Obj_Pose,Y              ;$02B7FF |
    LDA.W #$B827                  ;$02B802 |
    STA.W Obj_TickCallbackAddr,Y  ;$02B805 |
    LDA.W #$0006                  ;$02B808 |
    STA.W $747D,Y                 ;$02B80B |
    LDA.W #$0001                  ;$02B80E |
    STA.W $74E5,Y                 ;$02B811 |
    LDA.W #$0000                  ;$02B814 |
    STA.W $74F9,Y                 ;$02B817 |
    LDA.W #$0002                  ;$02B81A |
    LDY.W #$9FFF                  ;$02B81D |
    LDX.W #$FFFF                  ;$02B820 |
    JML.L CODE_JL_03BDFA          ;$02B823 |
    JSL.L CODE_FL_03AC54          ;$02B827 |
    BCC CODE_02B82D               ;$02B82B |

CODE_02B82D:
    JSL.L CODE_FL_03BD44          ;$02B82D |
    BCS CODE_02B83A               ;$02B831 |
    JSL.L CODE_FL_03B934          ;$02B833 |
    JMP.W CODE_JP_028DA5          ;$02B837 |

CODE_02B83A:
    LDA.W #$0007                  ;$02B83A |
    JSL.L CODE_FL_03CCE1          ;$02B83D |
    LDA.W #$1C26                  ;$02B841 |
    LDX.W #$00C4                  ;$02B844 |
    JSL.L SetScriptPointer        ;$02B847 |
    LDA.W #$B851                  ;$02B84B |
    STA.W Obj_TickCallbackAddr,Y  ;$02B84E |
    JSL.L AS_BeginAltInterpreter  ;$02B851 |
    BCS CODE_02B862               ;$02B855 |
    JSL.L CODE_FL_03B934          ;$02B857 |
    JSL.L CODE_FL_03CD4E          ;$02B85B |
    JMP.W CODE_JP_028DA5          ;$02B85F |

CODE_02B862:
    JMP.W CODE_JP_029ED4          ;$02B862 |
    LDA.W #$001E                  ;$02B865 |
    STA.W $7509,Y                 ;$02B868 |
    LDA.W #$1C35                  ;$02B86B |
    LDX.W #$00C4                  ;$02B86E |
    JSL.L SetScriptPointer        ;$02B871 |
    LDA.W #$B88D                  ;$02B875 |
    STA.W Obj_TickCallbackAddr,Y  ;$02B878 |
    LDA.W #$0000                  ;$02B87B |
    STA.B IdentifySNES            ;$02B87E |
    LDA.W #$0000                  ;$02B880 |
    LDX.W #$0000                  ;$02B883 |
    LDY.W #$0000                  ;$02B886 |
    JSL.L CODE_FL_038016          ;$02B889 |
    TYX                           ;$02B88D |
    DEC.W $7509,X                 ;$02B88E |
    BMI CODE_02B8BF               ;$02B891 |
    JSL.L CODE_FL_03BD37          ;$02B893 |
    BCC CODE_02B8A4               ;$02B897 |
    JSL.L AS_BeginAltInterpreter  ;$02B899 |
    JSL.L CODE_FL_03BB62          ;$02B89D |
    JMP.W CODE_JP_028DA5          ;$02B8A1 |

CODE_02B8A4:
    JSL.L CODE_FL_0397D1          ;$02B8A4 |
    LDA.W #$0000                  ;$02B8A8 |
    JSL.L PlaySFX                 ;$02B8AB |
    LDY.B $39                     ;$02B8AF |
    JSL.L CODE_FL_03D6F9          ;$02B8B1 |
    JSL.L CODE_FL_03AD32          ;$02B8B5 |
    LDX.W #$0000                  ;$02B8B9 |
    JMP.W CODE_JP_02B6E5          ;$02B8BC |

CODE_02B8BF:
    JSL.L CODE_FL_0397D1          ;$02B8BF |
    JSL.L CODE_FL_03AD32          ;$02B8C3 |
    LDA.W #$0001                  ;$02B8C7 |
    STA.W $754D,Y                 ;$02B8CA |
    LDA.W #$0000                  ;$02B8CD |
    LDX.W #$88D0                  ;$02B8D0 |
    JSL.L CODE_FL_03D6A0          ;$02B8D3 |
    LDA.W #$0158                  ;$02B8D7 |
    STA.W Obj_Pose,Y              ;$02B8DA |
    LDA.W #$B8E3                  ;$02B8DD |
    STA.W Obj_TickCallbackAddr,Y  ;$02B8E0 |
    TYX                           ;$02B8E3 |
    DEC.W $754D,X                 ;$02B8E4 |
    BNE CODE_02B8F8               ;$02B8E7 |
    LDA.W #$000E                  ;$02B8E9 |
    STA.W $754D,X                 ;$02B8EC |
    LDA.W #$006A                  ;$02B8EF |
    JSL.L PlaySFX                 ;$02B8F2 |
    LDY.B $39                     ;$02B8F6 |

CODE_02B8F8:
    JSL.L CODE_FL_03AC54          ;$02B8F8 |
    JSL.L CODE_FL_03BD37          ;$02B8FC |
    BCC CODE_02B909               ;$02B900 |
    JSL.L CODE_FL_03B934          ;$02B902 |
    JMP.W CODE_JP_028DA5          ;$02B906 |

CODE_02B909:
    LDA.W #$0000                  ;$02B909 |
    LDX.W #$001F                  ;$02B90C |
    JSL.L CODE_FL_009AEB          ;$02B90F |
    LDA.W $36FA,Y                 ;$02B913 |
    STA.W $7657,Y                 ;$02B916 |
    LDA.W #$1C51                  ;$02B919 |
    LDX.W #$00C4                  ;$02B91C |
    JSL.L SetScriptPointer        ;$02B91F |
    LDA.W #$B929                  ;$02B923 |
    STA.W Obj_TickCallbackAddr,Y  ;$02B926 |
    JSL.L AS_BeginAltInterpreter  ;$02B929 |
    BCS CODE_02B936               ;$02B92D |
    JSL.L CODE_FL_03B934          ;$02B92F |
    JMP.W CODE_JP_028DA5          ;$02B933 |

CODE_02B936:
    JMP.W CODE_JP_029ED4          ;$02B936 |
    JSL.L CODE_FL_03C6D6          ;$02B939 |

CODE_JP_02B93D:
    PHX                           ;$02B93D |
    JSL.L CODE_FL_03973E          ;$02B93E |
    PLX                           ;$02B942 |
    JMP.W (DATA8_02B946,X)        ;$02B943 |

DATA8_02B946:
    db $50,$B9,$7D,$B9,$BA,$B9,$E6,$B9;$02B946 |
    db $7F,$BA                    ;$02B94E |
    JSL.L CODE_FL_03CD61          ;$02B950 |
    LDA.L DATA8_C41EC7,X          ;$02B954 |
    LDX.W #$00C4                  ;$02B958 |
    JSL.L SetScriptPointer        ;$02B95B |
    LDA.W #$B965                  ;$02B95F |
    STA.W Obj_TickCallbackAddr,Y  ;$02B962 |
    JSL.L AS_BeginAltInterpreter  ;$02B965 |
    BCS CODE_02B97A               ;$02B969 |
    JSL.L CODE_FL_03BB62          ;$02B96B |
    LDA.W Obj_VAR4,Y              ;$02B96F |
    BEQ CODE_02B977               ;$02B972 |
    JMP.W CODE_JP_029EFA          ;$02B974 |

CODE_02B977:
    JMP.W CODE_JP_028DA5          ;$02B977 |

CODE_02B97A:
    JMP.W CODE_JP_029ED4          ;$02B97A |
    LDA.W #$1F76                  ;$02B97D |
    LDX.W #$00C4                  ;$02B980 |
    JSL.L SetScriptPointer        ;$02B983 |
    LDA.W #$B98D                  ;$02B987 |
    STA.W Obj_TickCallbackAddr,Y  ;$02B98A |
    LDA.W $36EA,Y                 ;$02B98D |
    BEQ CODE_02B998               ;$02B990 |
    JSL.L CODE_FL_03CD6B          ;$02B992 |
    BCS CODE_02B9B4               ;$02B996 |

CODE_02B998:
    JSL.L AS_BeginAltInterpreter  ;$02B998 |
    BCS CODE_02B9B1               ;$02B99C |
    JSL.L CODE_FL_03BB7C          ;$02B99E |
    JSL.L CODE_FL_03CD99          ;$02B9A2 |
    LDA.W Obj_VAR4,Y              ;$02B9A6 |
    BEQ CODE_02B9AE               ;$02B9A9 |
    JMP.W CODE_JP_029EFA          ;$02B9AB |

CODE_02B9AE:
    JMP.W CODE_JP_028DA5          ;$02B9AE |

CODE_02B9B1:
    JMP.W CODE_JP_029ED4          ;$02B9B1 |

CODE_02B9B4:
    LDX.W #$0006                  ;$02B9B4 |
    JMP.W CODE_JP_02B93D          ;$02B9B7 |
    LDA.W #$1F94                  ;$02B9BA |
    LDX.W #$00C4                  ;$02B9BD |
    JSL.L SetScriptPointer        ;$02B9C0 |
    LDA.W #$B9CA                  ;$02B9C4 |
    STA.W Obj_TickCallbackAddr,Y  ;$02B9C7 |
    JSL.L AS_BeginAltInterpreter  ;$02B9CA |
    BCS CODE_02B9E3               ;$02B9CE |
    JSL.L CODE_FL_03BB7C          ;$02B9D0 |
    JSL.L CODE_FL_03CD99          ;$02B9D4 |
    LDA.W Obj_VAR4,Y              ;$02B9D8 |
    BEQ CODE_02B9E0               ;$02B9DB |
    JMP.W CODE_JP_029EFA          ;$02B9DD |

CODE_02B9E0:
    JMP.W CODE_JP_028DA5          ;$02B9E0 |

CODE_02B9E3:
    JMP.W CODE_JP_029ED4          ;$02B9E3 |
    LDA.W #$0000                  ;$02B9E6 |
    STA.B IdentifySNES            ;$02B9E9 |
    LDA.W #$0008                  ;$02B9EB |
    LDX.W #$0000                  ;$02B9EE |
    LDY.W #$0006                  ;$02B9F1 |
    JSL.L CODE_FL_038016          ;$02B9F4 |
    JSL.L CODE_FL_03ACE9          ;$02B9F8 |
    LDA.W #$0043                  ;$02B9FC |
    STA.W Obj_VAR3,Y              ;$02B9FF |
    LDA.W #$0001                  ;$02BA02 |
    STA.W $7441,Y                 ;$02BA05 |
    LDA.W #$202A                  ;$02BA08 |
    LDX.W #$00C4                  ;$02BA0B |
    JSL.L SetScriptPointer        ;$02BA0E |
    LDA.W #$BA18                  ;$02BA12 |
    STA.W Obj_TickCallbackAddr,Y  ;$02BA15 |
    STZ.W $7563                   ;$02BA18 |
    TYX                           ;$02BA1B |
    DEC.W Obj_VAR3,X              ;$02BA1C |
    BEQ CODE_02BA60               ;$02BA1F |
    JSL.L AS_BeginAltInterpreter  ;$02BA21 |
    LDX.W #$0000                  ;$02BA25 |
    LDY.W #$0028                  ;$02BA28 |
    JSL.L CODE_FL_03ADD1          ;$02BA2B |
    JSL.L CODE_FL_03B414          ;$02BA2F |
    BEQ CODE_02BA3C               ;$02BA33 |
    PHP                           ;$02BA35 |
    LDA.W Obj_VAR2,Y              ;$02BA36 |
    BNE CODE_02BA43               ;$02BA39 |
    PLP                           ;$02BA3B |

CODE_02BA3C:
    JSL.L CODE_FL_03C001          ;$02BA3C |
    JMP.W CODE_JP_028DA5          ;$02BA40 |

CODE_02BA43:
    PLP                           ;$02BA43 |
    BPL CODE_02BA49               ;$02BA44 |
    JMP.W CODE_JP_029E62          ;$02BA46 |

CODE_02BA49:
    JSL.L CODE_FL_03973E          ;$02BA49 |
    LDA.W #$208E                  ;$02BA4D |
    LDX.W #$00C4                  ;$02BA50 |
    JSL.L SetScriptPointer        ;$02BA53 |
    LDA.W #$BA67                  ;$02BA57 |
    STA.W Obj_TickCallbackAddr,Y  ;$02BA5A |
    JMP.W CODE_JP_028DD9          ;$02BA5D |

CODE_02BA60:
    JSL.L CODE_FL_03973E          ;$02BA60 |
    JMP.W CODE_JP_029ED4          ;$02BA64 |
    JSL.L AS_BeginAltInterpreter  ;$02BA67 |
    BCS CODE_02BA7C               ;$02BA6B |
    JSL.L CODE_FL_03B934          ;$02BA6D |
    LDA.W Obj_VAR4,Y              ;$02BA71 |
    BEQ CODE_02BA79               ;$02BA74 |
    JMP.W CODE_JP_029EFA          ;$02BA76 |

CODE_02BA79:
    JMP.W CODE_JP_028DA5          ;$02BA79 |

CODE_02BA7C:
    JMP.W CODE_JP_029ED4          ;$02BA7C |
    LDA.W #$0001                  ;$02BA7F |
    STA.W $7441,Y                 ;$02BA82 |
    STA.W $7449,Y                 ;$02BA85 |
    STA.W $740B,Y                 ;$02BA88 |
    LDA.W #$0000                  ;$02BA8B |
    STA.W $35E3,Y                 ;$02BA8E |
    LDA.W #$0000                  ;$02BA91 |
    LDX.W #$88D0                  ;$02BA94 |
    JSL.L CODE_FL_03D6A0          ;$02BA97 |
    JSL.L CODE_FL_03ACE9          ;$02BA9B |
    LDA.W #$0004                  ;$02BA9F |
    STA.W $747D,Y                 ;$02BAA2 |
    LDA.W #$FFFF                  ;$02BAA5 |
    STA.W $7481,Y                 ;$02BAA8 |
    LDA.W #$00C5                  ;$02BAAB |
    JSL.L PlaySFX                 ;$02BAAE |
    LDY.B $39                     ;$02BAB2 |
    LDA.W #$016E                  ;$02BAB4 |
    STA.W Obj_Pose,Y              ;$02BAB7 |
    LDA.W #$BAC0                  ;$02BABA |
    STA.W Obj_TickCallbackAddr,Y  ;$02BABD |
    LDA.W $7481,Y                 ;$02BAC0 |
    BEQ CODE_02BADB               ;$02BAC3 |
    BPL CODE_02BACE               ;$02BAC5 |
    JSL.L CODE_FL_03B934          ;$02BAC7 |
    JMP.W CODE_JP_028DA5          ;$02BACB |

CODE_02BACE:
    JSL.L CODE_FL_03CCE4          ;$02BACE |
    LDA.W #$0000                  ;$02BAD2 |
    STA.W $747D,Y                 ;$02BAD5 |
    JMP.W CODE_JP_029E98          ;$02BAD8 |

CODE_02BADB:
    LDA.W #$0005                  ;$02BADB |
    STA.W $747D,Y                 ;$02BADE |
    LDA.W #$00B4                  ;$02BAE1 |
    STA.W $7509,Y                 ;$02BAE4 |
    LDA.W $36FA,Y                 ;$02BAE7 |
    STA.W $750D,Y                 ;$02BAEA |
    LDA.W #$0000                  ;$02BAED |
    STA.W Obj_VAR4,Y              ;$02BAF0 |
    LDA.W #$0170                  ;$02BAF3 |
    STA.W Obj_Pose,Y              ;$02BAF6 |
    LDA.W #$BAFF                  ;$02BAF9 |
    STA.W Obj_TickCallbackAddr,Y  ;$02BAFC |
    JSL.L CODE_FL_03CDC4          ;$02BAFF |
    BCS CODE_02BB27               ;$02BB03 |
    JSL.L CODE_FL_03A4A4          ;$02BB05 |
    JSL.L CODE_FL_03B3F0          ;$02BB09 |
    BEQ CODE_02BB1E               ;$02BB0D |
    JSL.L CODE_FL_03CDEF          ;$02BB0F |
    BCS CODE_02BB1E               ;$02BB13 |
    TYX                           ;$02BB15 |
    DEC.W $7509,X                 ;$02BB16 |
    BEQ CODE_02BB1E               ;$02BB19 |
    JMP.W CODE_JP_028DA5          ;$02BB1B |

CODE_02BB1E:
    LDA.W #$0000                  ;$02BB1E |
    STA.W $747D,Y                 ;$02BB21 |
    JMP.W CODE_JP_029E98          ;$02BB24 |

CODE_02BB27:
    LDA.W #$0158                  ;$02BB27 |
    STA.W Obj_Pose,Y              ;$02BB2A |
    LDA.W #$BB5A                  ;$02BB2D |
    STA.W Obj_TickCallbackAddr,Y  ;$02BB30 |
    LDA.W #$0006                  ;$02BB33 |
    STA.W $747D,Y                 ;$02BB36 |
    LDX.W #$0006                  ;$02BB39 |
    LDA.W $36FA,Y                 ;$02BB3C |
    CMP.W $750D,Y                 ;$02BB3F |
    BEQ CODE_02BB4D               ;$02BB42 |
    LDA.W #$0007                  ;$02BB44 |
    STA.W $747D,Y                 ;$02BB47 |
    LDX.W #$0003                  ;$02BB4A |

CODE_02BB4D:
    TXA                           ;$02BB4D |
    STA.W $7509,Y                 ;$02BB4E |
    LDA.W #$00C7                  ;$02BB51 |
    JSL.L PlaySFX                 ;$02BB54 |
    LDY.B $39                     ;$02BB58 |
    TYX                           ;$02BB5A |
    DEC.W $7509,X                 ;$02BB5B |
    BEQ CODE_02BB67               ;$02BB5E |
    JSL.L CODE_FL_03B934          ;$02BB60 |
    JMP.W CODE_JP_028DA5          ;$02BB64 |

CODE_02BB67:
    LDA.W #$0008                  ;$02BB67 |
    JSL.L CODE_FL_03CCE1          ;$02BB6A |
    LDA.W #$20A8                  ;$02BB6E |
    LDX.W #$00C4                  ;$02BB71 |
    JSL.L SetScriptPointer        ;$02BB74 |
    LDA.W #$BB7E                  ;$02BB78 |
    STA.W Obj_TickCallbackAddr,Y  ;$02BB7B |
    JSL.L AS_BeginAltInterpreter  ;$02BB7E |
    BCS CODE_02BB8F               ;$02BB82 |
    JSL.L CODE_FL_03A4A4          ;$02BB84 |
    JSL.L CODE_FL_03B3F0          ;$02BB88 |
    JMP.W CODE_JP_028DA5          ;$02BB8C |

CODE_02BB8F:
    JMP.W CODE_JP_029ED4          ;$02BB8F |
    JSL.L CODE_FL_03C726          ;$02BB92 |
    JMP.W (DATA8_02BB99,X)        ;$02BB96 |

DATA8_02BB99:
    db $A3,$BB,$4D,$BC,$74,$BC,$1D,$BD;$02BB99 |
    db $8A,$BE                    ;$02BBA1 |
    LDA.W #$0006                  ;$02BBA3 |
    STA.W $7509,Y                 ;$02BBA6 |
    LDA.W #$014E                  ;$02BBA9 |
    STA.W Obj_Pose,Y              ;$02BBAC |
    LDA.W #$BBB5                  ;$02BBAF |
    STA.W Obj_TickCallbackAddr,Y  ;$02BBB2 |
    TYX                           ;$02BBB5 |
    DEC.W $7509,X                 ;$02BBB6 |
    BMI CODE_02BBF2               ;$02BBB9 |
    LDA.W $368E,Y                 ;$02BBBB |
    AND.W ButtonMap_P2Shield,Y    ;$02BBBE |
    BEQ CODE_02BBCA               ;$02BBC1 |
    JSL.L CODE_FL_03BB62          ;$02BBC3 |
    JMP.W CODE_JP_028DA5          ;$02BBC7 |

CODE_02BBCA:
    LDA.W #$2346                  ;$02BBCA |
    LDX.W #$00C4                  ;$02BBCD |
    JSL.L SetScriptPointer        ;$02BBD0 |
    LDA.W #$BBDA                  ;$02BBD4 |
    STA.W Obj_TickCallbackAddr,Y  ;$02BBD7 |
    JSL.L AS_BeginAltInterpreter  ;$02BBDA |
    BCS CODE_02BBEF               ;$02BBDE |
    JSL.L CODE_FL_03BB62          ;$02BBE0 |
    LDA.W Obj_VAR4,Y              ;$02BBE4 |
    BEQ CODE_02BBEC               ;$02BBE7 |
    JMP.W CODE_JP_029EFA          ;$02BBE9 |

CODE_02BBEC:
    JMP.W CODE_JP_028DA5          ;$02BBEC |

CODE_02BBEF:
    JMP.W CODE_JP_029ED4          ;$02BBEF |

CODE_02BBF2:
    LDA.W #$01BA                  ;$02BBF2 |
    JSL.L CODE_FL_0581A9          ;$02BBF5 |
    LDA.W #$0000                  ;$02BBF9 |
    STA.W Obj_VAR4,Y              ;$02BBFC |
    LDA.W #$236B                  ;$02BBFF |
    LDX.W #$00C4                  ;$02BC02 |
    JSL.L SetScriptPointer        ;$02BC05 |
    LDA.W #$BC0F                  ;$02BC09 |
    STA.W Obj_TickCallbackAddr,Y  ;$02BC0C |
    JSL.L AS_BeginAltInterpreter  ;$02BC0F |
    BCS CODE_02BC22               ;$02BC13 |
    JSL.L CODE_FL_03CE0C          ;$02BC15 |
    BCS CODE_02BC25               ;$02BC19 |
    JSL.L CODE_FL_03BB62          ;$02BC1B |
    JMP.W CODE_JP_028DA5          ;$02BC1F |

CODE_02BC22:
    JMP.W CODE_JP_029ED4          ;$02BC22 |

CODE_02BC25:
    LDA.W #$2386                  ;$02BC25 |
    LDX.W #$00C4                  ;$02BC28 |
    JSL.L SetScriptPointer        ;$02BC2B |
    LDA.W #$BC35                  ;$02BC2F |
    STA.W Obj_TickCallbackAddr,Y  ;$02BC32 |
    JSL.L AS_BeginAltInterpreter  ;$02BC35 |
    BCS CODE_02BC4A               ;$02BC39 |
    JSL.L CODE_FL_03BB62          ;$02BC3B |
    LDA.W Obj_VAR4,Y              ;$02BC3F |
    BEQ CODE_02BC47               ;$02BC42 |
    JMP.W CODE_JP_029EFA          ;$02BC44 |

CODE_02BC47:
    JMP.W CODE_JP_028DA5          ;$02BC47 |

CODE_02BC4A:
    JMP.W CODE_JP_029ED4          ;$02BC4A |

CODE_JP_02BC4D:
    LDA.W #$01D0                  ;$02BC4D |
    JSL.L CODE_FL_0581A9          ;$02BC50 |
    LDA.W #$23EE                  ;$02BC54 |
    LDX.W #$00C4                  ;$02BC57 |
    JSL.L SetScriptPointer        ;$02BC5A |
    LDA.W #$BC64                  ;$02BC5E |
    STA.W Obj_TickCallbackAddr,Y  ;$02BC61 |
    JSL.L AS_BeginAltInterpreter  ;$02BC64 |
    BCS CODE_02BC71               ;$02BC68 |
    JSL.L CODE_FL_03B942          ;$02BC6A |
    JMP.W CODE_JP_028DA5          ;$02BC6E |

CODE_02BC71:
    JMP.W CODE_JP_029ED4          ;$02BC71 |
    LDA.W #$0218                  ;$02BC74 |
    JSL.L CODE_FL_0581A9          ;$02BC77 |
    LDA.W #$0400                  ;$02BC7B |
    STA.W Obj_YSpeed,Y            ;$02BC7E |
    LDA.W #$0300                  ;$02BC81 |
    STA.W $37A2,Y                 ;$02BC84 |
    JSL.L CODE_FL_03AC95          ;$02BC87 |
    LDA.W #$2429                  ;$02BC8B |
    LDX.W #$00C4                  ;$02BC8E |
    JSL.L SetScriptPointer        ;$02BC91 |
    LDA.W #$BC9B                  ;$02BC95 |
    STA.W Obj_TickCallbackAddr,Y  ;$02BC98 |
    JSL.L CODE_FL_03CE2D          ;$02BC9B |
    BCC CODE_02BCA4               ;$02BC9F |
    JMP.W CODE_JP_02BCC8          ;$02BCA1 |

CODE_02BCA4:
    JSL.L AS_BeginAltInterpreter  ;$02BCA4 |
    BCS CODE_02BCB8               ;$02BCA8 |
    JSL.L CODE_FL_03BC0D          ;$02BCAA |
    BEQ CODE_02BCB2               ;$02BCAE |
    BPL CODE_02BCBB               ;$02BCB0 |

CODE_02BCB2:
    JSR.W CODE_FN_0299B5          ;$02BCB2 |
    JMP.W CODE_JP_028DA5          ;$02BCB5 |

CODE_02BCB8:
    JMP.W CODE_JP_029ED4          ;$02BCB8 |

CODE_02BCBB:
    LDA.W #$0100                  ;$02BCBB |
    STA.W $37A2,Y                 ;$02BCBE |
    JSL.L CODE_FL_03AC95          ;$02BCC1 |
    JMP.W CODE_JP_029E53          ;$02BCC5 |

CODE_JP_02BCC8:
    JSL.L CODE_FL_03ACDE          ;$02BCC8 |
    JSL.L CODE_FL_03AD1A          ;$02BCCC |
    JSL.L CODE_FL_03AD32          ;$02BCD0 |
    LDA.W #$FB00                  ;$02BCD4 |
    STA.W Obj_YSpeed,Y            ;$02BCD7 |
    LDA.W #$2450                  ;$02BCDA |
    LDX.W #$00C4                  ;$02BCDD |
    JSL.L SetScriptPointer        ;$02BCE0 |
    LDA.W #$BCEA                  ;$02BCE4 |
    STA.W Obj_TickCallbackAddr,Y  ;$02BCE7 |
    JSL.L AS_BeginAltInterpreter  ;$02BCEA |
    BCS CODE_02BD0A               ;$02BCEE |
    LDX.W #$0000                  ;$02BCF0 |
    LDY.W #$0004                  ;$02BCF3 |
    JSL.L CODE_FL_03ADD1          ;$02BCF6 |
    JSL.L CODE_FL_03B414          ;$02BCFA |
    BEQ CODE_02BD02               ;$02BCFE |
    BPL CODE_02BD11               ;$02BD00 |

CODE_02BD02:
    LDA.W #$0008                  ;$02BD02 |
    BCS CODE_02BD14               ;$02BD05 |
    JMP.W CODE_JP_028DA5          ;$02BD07 |

CODE_02BD0A:
    JSL.L CODE_FL_03BD4F          ;$02BD0A |
    JMP.W CODE_JP_029ED4          ;$02BD0E |

CODE_02BD11:
    LDA.W #$0000                  ;$02BD11 |

CODE_02BD14:
    PHA                           ;$02BD14 |
    JSL.L CODE_FL_03BD4F          ;$02BD15 |
    PLA                           ;$02BD19 |
    JMP.W CODE_JP_029E56          ;$02BD1A |
    LDA.W #$0001                  ;$02BD1D |
    STA.W $7441,Y                 ;$02BD20 |
    STA.W $7449,Y                 ;$02BD23 |
    STA.W $7455,Y                 ;$02BD26 |
    STA.W $740B,Y                 ;$02BD29 |
    LDA.W #$0000                  ;$02BD2C |
    STA.W $35E3,Y                 ;$02BD2F |
    LDA.W #$0000                  ;$02BD32 |
    LDX.W #$88D0                  ;$02BD35 |
    JSL.L CODE_FL_03D6A0          ;$02BD38 |
    LDA.W #$0004                  ;$02BD3C |
    STA.W $747D,Y                 ;$02BD3F |
    LDA.W #$0152                  ;$02BD42 |
    STA.W Obj_Pose,Y              ;$02BD45 |
    LDA.W #$BD4E                  ;$02BD48 |
    STA.W Obj_TickCallbackAddr,Y  ;$02BD4B |
    LDA.W $36EA,Y                 ;$02BD4E |
    BNE CODE_02BD5A               ;$02BD51 |
    JSL.L CODE_FL_03B950          ;$02BD53 |
    JMP.W CODE_JP_028DA5          ;$02BD57 |

CODE_02BD5A:
    LDA.W #$0008                  ;$02BD5A |
    STA.W $7509,Y                 ;$02BD5D |
    LDA.W #$BD66                  ;$02BD60 |
    STA.W Obj_TickCallbackAddr,Y  ;$02BD63 |
    TYX                           ;$02BD66 |
    DEC.W $7509,X                 ;$02BD67 |
    BEQ CODE_02BD73               ;$02BD6A |
    JSL.L CODE_FL_03B934          ;$02BD6C |
    JMP.W CODE_JP_028DA5          ;$02BD70 |

CODE_02BD73:
    JSL.L CODE_FL_03ACDE          ;$02BD73 |
    LDA.W #$F000                  ;$02BD77 |
    STA.W $769F,Y                 ;$02BD7A |
    LDA.W #$FFFF                  ;$02BD7D |
    STA.W $7509,Y                 ;$02BD80 |
    STA.W $750D,Y                 ;$02BD83 |
    JSL.L CODE_FL_03C028          ;$02BD86 |
    LDA.W #$0017                  ;$02BD8A |
    JSL.L PlaySFX                 ;$02BD8D |
    LDY.B $39                     ;$02BD91 |
    LDA.W #$1818                  ;$02BD93 |
    LDX.W #$002E                  ;$02BD96 |
    JSL.L CODE_FL_009AEB          ;$02BD99 |
    LDA.W #$0005                  ;$02BD9D |
    STA.W $747D,Y                 ;$02BDA0 |
    LDA.W #$015E                  ;$02BDA3 |
    STA.W Obj_Pose,Y              ;$02BDA6 |
    LDA.W #$BDAF                  ;$02BDA9 |
    STA.W Obj_TickCallbackAddr,Y  ;$02BDAC |
    LDA.W $7509,Y                 ;$02BDAF |
    BPL CODE_02BDDA               ;$02BDB2 |
    JSL.L CODE_FL_03A4A4          ;$02BDB4 |
    LDA.W #$0000                  ;$02BDB8 |
    JSL.L CODE_FL_03AC7F          ;$02BDBB |
    BCC CODE_02BDD3               ;$02BDBF |
    LDA.W #$0020                  ;$02BDC1 |
    STA.W $7509,Y                 ;$02BDC4 |
    LDA.W #$FFFF                  ;$02BDC7 |
    STA.W Obj_Pose,Y              ;$02BDCA |
    LDA.W #$0006                  ;$02BDCD |
    STA.W $747D,Y                 ;$02BDD0 |

CODE_02BDD3:
    JSL.L CODE_FL_02BE6C          ;$02BDD3 |
    JMP.W CODE_JP_028DA5          ;$02BDD7 |

CODE_02BDDA:
    TXY                           ;$02BDDA |
    DEC.W $7509,X                 ;$02BDDB |
    BEQ CODE_02BDE1               ;$02BDDE |
    RTL                           ;$02BDE0 |

CODE_02BDE1:
    LDA.W $7360                   ;$02BDE1 |
    SEC                           ;$02BDE4 |
    SBC.W Obj_YPosition,Y         ;$02BDE5 |
    STA.W $76AF,Y                 ;$02BDE8 |
    LDA.W #$8000                  ;$02BDEB |
    STA.W $76AB,Y                 ;$02BDEE |
    LDA.W #$1000                  ;$02BDF1 |
    STA.W $769F,Y                 ;$02BDF4 |
    LDA.W #$0007                  ;$02BDF7 |
    STA.W $747D,Y                 ;$02BDFA |
    LDA.W #$0160                  ;$02BDFD |
    STA.W Obj_Pose,Y              ;$02BE00 |
    LDA.W #$BE09                  ;$02BE03 |
    STA.W Obj_TickCallbackAddr,Y  ;$02BE06 |
    JSL.L CODE_FL_03A4A4          ;$02BE09 |
    LDA.W $76AF,Y                 ;$02BE0D |
    BMI CODE_02BE29               ;$02BE10 |
    JSL.L CODE_FL_03B414          ;$02BE12 |
    BEQ CODE_02BE1A               ;$02BE16 |
    BPL CODE_02BE2C               ;$02BE18 |

CODE_02BE1A:
    LDA.W Obj_YSpeed,Y            ;$02BE1A |
    BNE CODE_02BE29               ;$02BE1D |
    LDA.W $769F,Y                 ;$02BE1F |
    STA.W Obj_YSpeed,Y            ;$02BE22 |
    JSL.L CODE_FL_03AD32          ;$02BE25 |

CODE_02BE29:
    JMP.W CODE_JP_028DA5          ;$02BE29 |

CODE_02BE2C:
    JSL.L CODE_FL_03AD32          ;$02BE2C |
    LDA.W #$015C                  ;$02BE30 |
    STA.W Obj_Pose,Y              ;$02BE33 |
    LDA.W #$0008                  ;$02BE36 |
    JSL.L CODE_FL_03CCE1          ;$02BE39 |
    LDA.W #$0002                  ;$02BE3D |
    LDX.W #$001F                  ;$02BE40 |
    JSL.L CODE_FL_009AEB          ;$02BE43 |
    LDA.W #$FFFF                  ;$02BE47 |
    STA.W ObjVar1_Temp            ;$02BE4A |
    STZ.W ObjVar3_Temp            ;$02BE4D |
    STZ.W ObjVar4_Temp            ;$02BE50 |
    LDA.W #$0001                  ;$02BE53 |
    LDX.W #$0000                  ;$02BE56 |
    LDY.W #$0000                  ;$02BE59 |
    JSL.L CODE_FL_D0243D          ;$02BE5C |
    LDA.W #$0011                  ;$02BE60 |
    JSL.L PlaySFX                 ;$02BE63 |
    LDY.B $39                     ;$02BE67 |
    JMP.W CODE_JP_02BCC8          ;$02BE69 |

CODE_FL_02BE6C:
    LDX.B $39                     ;$02BE6C |
    DEC.W $750D,X                 ;$02BE6E |
    BPL CODE_02BE89               ;$02BE71 |
    LDA.W #$0004                  ;$02BE73 |
    STA.W $750D,X                 ;$02BE76 |
    LDA.W #$0000                  ;$02BE79 |
    STA.W ObjVar4_Temp            ;$02BE7C |
    LDA.W Obj_Pose,Y              ;$02BE7F |
    LDX.W #$0072                  ;$02BE82 |
    JSL.L CODE_FL_009AEB          ;$02BE85 |

CODE_02BE89:
    RTL                           ;$02BE89 |

CODE_JP_02BE8A:
    LDX.W #$0030                  ;$02BE8A |
    JSL.L CODE_FL_038DBA          ;$02BE8D |
    LDA.W #$0001                  ;$02BE91 |
    STA.W $7449,Y                 ;$02BE94 |
    STA.W $7441,Y                 ;$02BE97 |
    LDA.W #$0000                  ;$02BE9A |
    STA.W $35E7,Y                 ;$02BE9D |
    LDA.W #$FFFF                  ;$02BEA0 |
    STA.W $35EB,Y                 ;$02BEA3 |
    LDA.W #$0000                  ;$02BEA6 |
    LDX.W #$89C6                  ;$02BEA9 |
    JSL.L CODE_FL_03D6A0          ;$02BEAC |
    LDA.W $36EA,Y                 ;$02BEB0 |
    BEQ CODE_02BEB8               ;$02BEB3 |
    JMP.W CODE_JP_02BEDD          ;$02BEB5 |

CODE_02BEB8:
    LDA.W #$BEBE                  ;$02BEB8 |
    STA.W Obj_TickCallbackAddr,Y  ;$02BEBB |
    LDA.W $36EA,Y                 ;$02BEBE |
    BNE CODE_JP_02BEDD            ;$02BEC1 |
    LDX.W #$000C                  ;$02BEC3 |
    LDY.W #$0004                  ;$02BEC6 |
    JSL.L CODE_FL_03AD9E          ;$02BEC9 |
    JSL.L CODE_FL_03B6F4          ;$02BECD |
    JSL.L CODE_FL_02BF44          ;$02BED1 |
    BCS CODE_02BEDA               ;$02BED5 |
    JMP.W CODE_JP_028DA5          ;$02BED7 |

CODE_02BEDA:
    JMP.W CODE_JP_029E98          ;$02BEDA |

CODE_JP_02BEDD:
    JSL.L CODE_FL_03ACDE          ;$02BEDD |
    LDA.W #$0010                  ;$02BEE1 |
    STA.W Obj_VAR2,Y              ;$02BEE4 |
    LDA.W #$BEED                  ;$02BEE7 |
    STA.W Obj_TickCallbackAddr,Y  ;$02BEEA |
    TYX                           ;$02BEED |
    DEC.W Obj_VAR2,X              ;$02BEEE |
    BEQ CODE_02BEFE               ;$02BEF1 |
    JSL.L CODE_FL_03A4A4          ;$02BEF3 |
    JSL.L CODE_FL_03B414          ;$02BEF7 |
    JMP.W CODE_JP_028DA5          ;$02BEFB |

CODE_02BEFE:
    JSL.L CODE_FL_02C05A          ;$02BEFE |
    LDA.W #$005A                  ;$02BF02 |
    STA.W Obj_VAR2,Y              ;$02BF05 |
    LDA.W #$005D                  ;$02BF08 |
    JSL.L PlaySFX                 ;$02BF0B |
    LDY.B $39                     ;$02BF0F |
    LDA.W #$FFFF                  ;$02BF11 |
    STA.W Obj_Pose,Y              ;$02BF14 |
    LDA.W #$BF1D                  ;$02BF17 |
    STA.W Obj_TickCallbackAddr,Y  ;$02BF1A |
    JSL.L CODE_FL_02BF4F          ;$02BF1D |
    BCS CODE_02BF2E               ;$02BF21 |
    JSL.L CODE_FL_03A4A4          ;$02BF23 |
    JSL.L CODE_FL_03B414          ;$02BF27 |
    JMP.W CODE_JP_028DA5          ;$02BF2B |

CODE_02BF2E:
    LDA.W $33E9,Y                 ;$02BF2E |
    EOR.W #$8000                  ;$02BF31 |
    STA.W $36FA,Y                 ;$02BF34 |
    STA.W $7657,Y                 ;$02BF37 |
    STA.W $768F,Y                 ;$02BF3A |
    JSL.L CODE_FL_03D6F9          ;$02BF3D |
    JMP.W CODE_JP_02BC4D          ;$02BF41 |

CODE_FL_02BF44:
    LDA.W $368E,Y                 ;$02BF44 |
    AND.W ButtonMap_P2Shield,Y    ;$02BF47 |
    CLC                           ;$02BF4A |
    BNE CODE_02BF4E               ;$02BF4B |
    SEC                           ;$02BF4D |

CODE_02BF4E:
    RTL                           ;$02BF4E |

CODE_FL_02BF4F:
    TYX                           ;$02BF4F |
    DEC.W Obj_VAR2,X              ;$02BF50 |
    BEQ CODE_02BF62               ;$02BF53 |
    CMP.W #$003C                  ;$02BF55 |
    BPL CODE_02BF64               ;$02BF58 |
    LDA.W P1_Frame_Gameplay,Y     ;$02BF5A |
    AND.W ButtonMap_P2Shield,Y    ;$02BF5D |
    BEQ CODE_02BF64               ;$02BF60 |

CODE_02BF62:
    SEC                           ;$02BF62 |
    RTL                           ;$02BF63 |

CODE_02BF64:
    CLC                           ;$02BF64 |
    RTL                           ;$02BF65 |
    LDX.W #$0030                  ;$02BF66 |
    JSL.L CODE_FL_038DBA          ;$02BF69 |
    LDA.W #$0001                  ;$02BF6D |
    STA.W $7449,Y                 ;$02BF70 |
    LDA.W #$0000                  ;$02BF73 |
    STA.W $35E7,Y                 ;$02BF76 |
    LDA.W #$FFFF                  ;$02BF79 |
    STA.W $35EB,Y                 ;$02BF7C |
    JSL.L CODE_FL_03D703          ;$02BF7F |
    JSL.L CODE_FL_03D70D          ;$02BF83 |
    JSL.L CODE_FL_03ACDE          ;$02BF87 |
    JSL.L CODE_FL_03AD1A          ;$02BF8B |
    JSL.L CODE_FL_03AD32          ;$02BF8F |
    LDA.W #$2491                  ;$02BF93 |
    LDX.W #$00C4                  ;$02BF96 |
    JSL.L SetScriptPointer        ;$02BF99 |
    LDA.W #$BFA3                  ;$02BF9D |
    STA.W Obj_TickCallbackAddr,Y  ;$02BFA0 |
    JSL.L AS_BeginAltInterpreter  ;$02BFA3 |
    BCS CODE_02BFB4               ;$02BFA7 |
    JSL.L CODE_FL_03A4A4          ;$02BFA9 |
    JSL.L CODE_FL_03B414          ;$02BFAD |
    JMP.W CODE_JP_028DA5          ;$02BFB1 |

CODE_02BFB4:
    LDA.W #$0000                  ;$02BFB4 |
    JSL.L CODE_FL_CF7BCD          ;$02BFB7 |
    LDA.W #$005A                  ;$02BFBB |
    STA.W Obj_VAR2,Y              ;$02BFBE |
    LDA.W #$005D                  ;$02BFC1 |
    JSL.L PlaySFX                 ;$02BFC4 |
    LDY.B $39                     ;$02BFC8 |
    LDA.W #$BFD0                  ;$02BFCA |
    STA.W Obj_TickCallbackAddr,Y  ;$02BFCD |
    JSL.L CODE_FL_02BF4F          ;$02BFD0 |
    BCS CODE_02BFE1               ;$02BFD4 |
    JSL.L CODE_FL_03A4A4          ;$02BFD6 |
    JSL.L CODE_FL_03B414          ;$02BFDA |
    JMP.W CODE_JP_028DA5          ;$02BFDE |

CODE_02BFE1:
    LDA.W $33E9,Y                 ;$02BFE1 |
    EOR.W #$8000                  ;$02BFE4 |
    STA.W $36FA,Y                 ;$02BFE7 |
    STA.W $7657,Y                 ;$02BFEA |
    STA.W $768F,Y                 ;$02BFED |
    JSL.L CODE_FL_03D6F9          ;$02BFF0 |
    LDA.W #$FD00                  ;$02BFF4 |
    STA.W Obj_YSpeed,Y            ;$02BFF7 |
    LDA.W #$015C                  ;$02BFFA |
    STA.W Obj_Pose,Y              ;$02BFFD |
    LDA.W #$C006                  ;$02C000 |
    STA.W Obj_TickCallbackAddr,Y  ;$02C003 |
    LDA.W Obj_YSpeed,Y            ;$02C006 |
    BPL CODE_02C026               ;$02C009 |
    LDX.W #$000A                  ;$02C00B |
    LDY.W #$0004                  ;$02C00E |
    JSL.L CODE_FL_03ADD1          ;$02C011 |
    JSL.L CODE_FL_03B6AB          ;$02C015 |
    BNE CODE_02C01E               ;$02C019 |
    JMP.W CODE_JP_028DA5          ;$02C01B |

CODE_02C01E:
    BPL CODE_02C023               ;$02C01E |
    JMP.W CODE_JP_029E62          ;$02C020 |

CODE_02C023:
    JMP.W CODE_JP_029E53          ;$02C023 |

CODE_02C026:
    LDA.W #$2499                  ;$02C026 |
    LDX.W #$00C4                  ;$02C029 |
    JSL.L SetScriptPointer        ;$02C02C |
    LDA.W #$C036                  ;$02C030 |
    STA.W Obj_TickCallbackAddr,Y  ;$02C033 |
    JSL.L AS_BeginAltInterpreter  ;$02C036 |
    BCS CODE_02C04F               ;$02C03A |
    LDX.W #$000A                  ;$02C03C |
    LDY.W #$0004                  ;$02C03F |
    JSL.L CODE_FL_03ADD1          ;$02C042 |
    JSL.L CODE_FL_03B6AB          ;$02C046 |
    BNE CODE_02C052               ;$02C04A |
    JMP.W CODE_JP_028DA5          ;$02C04C |

CODE_02C04F:
    JMP.W CODE_JP_029ED4          ;$02C04F |

CODE_02C052:
    BPL CODE_02C057               ;$02C052 |
    JMP.W CODE_JP_029E62          ;$02C054 |

CODE_02C057:
    JMP.W CODE_JP_029E53          ;$02C057 |

CODE_FL_02C05A:
    LDA.W #$FFFF                  ;$02C05A |
    STA.W ObjVar1_Temp            ;$02C05D |
    LDA.W #$0200                  ;$02C060 |
    STA.W ObjVar3_Temp            ;$02C063 |
    LDA.W #$FE00                  ;$02C066 |
    STA.W ObjVar4_Temp            ;$02C069 |
    LDA.W #$0001                  ;$02C06C |
    LDX.W #$0000                  ;$02C06F |
    LDY.W #$0000                  ;$02C072 |
    JSL.L CODE_FL_D0243D          ;$02C075 |
    LDA.W #$FFFF                  ;$02C079 |
    STA.W ObjVar1_Temp            ;$02C07C |
    LDA.W #$0200                  ;$02C07F |
    STA.W ObjVar3_Temp            ;$02C082 |
    LDA.W #$0200                  ;$02C085 |
    STA.W ObjVar4_Temp            ;$02C088 |
    LDA.W #$0001                  ;$02C08B |
    LDX.W #$0000                  ;$02C08E |
    LDY.W #$0000                  ;$02C091 |
    JSL.L CODE_FL_D0243D          ;$02C094 |
    LDA.W #$FFFF                  ;$02C098 |
    STA.W ObjVar1_Temp            ;$02C09B |
    LDA.W #$FE00                  ;$02C09E |
    STA.W ObjVar3_Temp            ;$02C0A1 |
    LDA.W #$0200                  ;$02C0A4 |
    STA.W ObjVar4_Temp            ;$02C0A7 |
    LDA.W #$0001                  ;$02C0AA |
    LDX.W #$0000                  ;$02C0AD |
    LDY.W #$0000                  ;$02C0B0 |
    JSL.L CODE_FL_D0243D          ;$02C0B3 |
    LDA.W #$FFFF                  ;$02C0B7 |
    STA.W ObjVar1_Temp            ;$02C0BA |
    LDA.W #$FE00                  ;$02C0BD |
    STA.W ObjVar3_Temp            ;$02C0C0 |
    LDA.W #$FE00                  ;$02C0C3 |
    STA.W ObjVar4_Temp            ;$02C0C6 |
    LDA.W #$0001                  ;$02C0C9 |
    LDX.W #$0000                  ;$02C0CC |
    LDY.W #$0000                  ;$02C0CF |
    JSL.L CODE_FL_D0243D          ;$02C0D2 |
    RTL                           ;$02C0D6 |
    JSL.L CODE_FL_03C76C          ;$02C0D7 |

CODE_JP_02C0DB:
    LDA.W #$0000                  ;$02C0DB |
    STA.W $740B,Y                 ;$02C0DE |
    JMP.W (DATA8_02C0E4,X)        ;$02C0E1 |

DATA8_02C0E4:
    db $F0,$C0,$26,$C1,$F6,$C1,$3C,$C2;$02C0E4 |
    db $7A,$C2,$F8,$C2            ;$02C0EC |
    LDA.W #$0008                  ;$02C0F0 |
    STA.W $7509,Y                 ;$02C0F3 |
    LDA.W #$2609                  ;$02C0F6 |
    LDX.W #$00C4                  ;$02C0F9 |
    JSL.L SetScriptPointer        ;$02C0FC |
    LDA.W #$C106                  ;$02C100 |
    STA.W Obj_TickCallbackAddr,Y  ;$02C103 |
    JSL.L AS_BeginAltInterpreter  ;$02C106 |
    BCS CODE_02C123               ;$02C10A |
    JSL.L CODE_FL_03CE35          ;$02C10C |
    BCC CODE_02C11C               ;$02C110 |
    LDA.W #$2611                  ;$02C112 |
    LDX.W #$00C4                  ;$02C115 |
    JSL.L SetScriptPointer        ;$02C118 |

CODE_02C11C:
    JSL.L CODE_FL_03BC43          ;$02C11C |
    JMP.W CODE_JP_028DA5          ;$02C120 |

CODE_02C123:
    JMP.W CODE_JP_029ED4          ;$02C123 |
    LDA.W #$0001                  ;$02C126 |
    STA.W $7441,Y                 ;$02C129 |
    STA.W $7449,Y                 ;$02C12C |
    STA.W $740B,Y                 ;$02C12F |
    LDA.W #$0000                  ;$02C132 |
    STA.W $35E3,Y                 ;$02C135 |
    LDA.W #$0000                  ;$02C138 |
    LDX.W #$88D0                  ;$02C13B |
    JSL.L CODE_FL_03D6A0          ;$02C13E |
    JSL.L CODE_FL_03ACDE          ;$02C142 |
    LDA.W #$0004                  ;$02C146 |
    STA.W $7509,Y                 ;$02C149 |
    LDA.W #$00C4                  ;$02C14C |
    JSL.L PlaySFX                 ;$02C14F |
    LDY.B $39                     ;$02C153 |
    LDA.W #$0004                  ;$02C155 |
    STA.W $747D,Y                 ;$02C158 |
    LDA.W #$015E                  ;$02C15B |
    STA.W Obj_Pose,Y              ;$02C15E |
    LDA.W #$C167                  ;$02C161 |
    STA.W Obj_TickCallbackAddr,Y  ;$02C164 |
    TYX                           ;$02C167 |
    DEC.W $7509,X                 ;$02C168 |
    BMI CODE_02C174               ;$02C16B |
    JSL.L CODE_FL_03B934          ;$02C16D |
    JMP.W CODE_JP_028DA5          ;$02C171 |

CODE_02C174:
    LDA.W #$0005                  ;$02C174 |
    JSL.L CODE_FL_03CCE1          ;$02C177 |
    LDA.W #$C19D                  ;$02C17B |
    STA.W Obj_TickCallbackAddr,Y  ;$02C17E |
    LDA.W #$0001                  ;$02C181 |
    STA.W $74E5,Y                 ;$02C184 |
    LDA.W #$0000                  ;$02C187 |
    STA.W $74F9,Y                 ;$02C18A |
    STA.W $74ED,Y                 ;$02C18D |
    LDA.W #$0002                  ;$02C190 |
    LDY.W #$9FFF                  ;$02C193 |
    LDX.W #$FFFF                  ;$02C196 |
    JML.L CODE_JL_03BDFA          ;$02C199 |
    LDA.W #$0004                  ;$02C19D |
    STA.W $74BD,Y                 ;$02C1A0 |
    LDA.W #$F300                  ;$02C1A3 |
    STA.W Obj_YSpeed,Y            ;$02C1A6 |
    LDA.W #$0160                  ;$02C1A9 |
    STA.W Obj_Pose,Y              ;$02C1AC |
    LDA.W #$C1B5                  ;$02C1AF |
    STA.W Obj_TickCallbackAddr,Y  ;$02C1B2 |
    LDA.W Obj_YSpeed,Y            ;$02C1B5 |
    BPL CODE_02C1CA               ;$02C1B8 |
    JSL.L CODE_FL_03CE3C          ;$02C1BA |
    BCC CODE_02C1C3               ;$02C1BE |
    JMP.W CODE_JP_02C1F0          ;$02C1C0 |

CODE_02C1C3:
    JSL.L CODE_FL_03B9A6          ;$02C1C3 |
    JMP.W CODE_JP_028DA5          ;$02C1C7 |

CODE_02C1CA:
    LDA.W #$001E                  ;$02C1CA |
    STA.W Obj_Pose,Y              ;$02C1CD |
    LDA.W #$C1D6                  ;$02C1D0 |
    STA.W Obj_TickCallbackAddr,Y  ;$02C1D3 |
    JSL.L CODE_FL_03CE3C          ;$02C1D6 |
    BCC CODE_02C1DF               ;$02C1DA |
    JMP.W CODE_JP_02C1F0          ;$02C1DC |

CODE_02C1DF:
    JSL.L CODE_FL_03B980          ;$02C1DF |
    BEQ CODE_02C1E7               ;$02C1E3 |
    BPL CODE_02C1ED               ;$02C1E5 |

CODE_02C1E7:
    JSR.W CODE_FN_0299B5          ;$02C1E7 |
    JMP.W CODE_JP_028DA5          ;$02C1EA |

CODE_02C1ED:
    JMP.W CODE_JP_029E53          ;$02C1ED |

CODE_JP_02C1F0:
    LDX.W #$0006                  ;$02C1F0 |
    JMP.W CODE_JP_02C0DB          ;$02C1F3 |
    JSL.L CODE_FL_03ACDE          ;$02C1F6 |
    LDA.W #$0000                  ;$02C1FA |
    STA.W $74BD,Y                 ;$02C1FD |
    LDA.W #$262B                  ;$02C200 |
    LDX.W #$00C4                  ;$02C203 |
    JSL.L SetScriptPointer        ;$02C206 |
    LDA.W #$C210                  ;$02C20A |
    STA.W Obj_TickCallbackAddr,Y  ;$02C20D |
    JSL.L AS_BeginAltInterpreter  ;$02C210 |
    BCS CODE_02C230               ;$02C214 |
    JSL.L CODE_FL_03B9B4          ;$02C216 |
    BCC CODE_02C22D               ;$02C21A |
    LDA.W Obj_VAR2,Y              ;$02C21C |
    BNE CODE_02C233               ;$02C21F |
    LDA.W #$0004                  ;$02C221 |
    STA.W $753D,Y                 ;$02C224 |
    JMP.W CODE_JP_029E56          ;$02C227 |
    JMP.W CODE_JP_028DD9          ;$02C22A |

CODE_02C22D:
    JMP.W CODE_JP_028DA5          ;$02C22D |

CODE_02C230:
    JMP.W CODE_JP_029ED4          ;$02C230 |

CODE_02C233:
    LDA.W #$9F70                  ;$02C233 |
    STA.W Obj_TickCallbackAddr,Y  ;$02C236 |
    JMP.W CODE_JP_028DD9          ;$02C239 |
    JSL.L CODE_FL_03ACDE          ;$02C23C |
    LDA.W #$0001                  ;$02C240 |
    STA.W $7449,Y                 ;$02C243 |
    LDA.W #$027E                  ;$02C246 |
    JSL.L CODE_FL_0581A9          ;$02C249 |
    LDA.W #$26B5                  ;$02C24D |
    LDX.W #$00C4                  ;$02C250 |
    JSL.L SetScriptPointer        ;$02C253 |
    LDA.W #$C25D                  ;$02C257 |
    STA.W Obj_TickCallbackAddr,Y  ;$02C25A |
    JSL.L AS_BeginAltInterpreter  ;$02C25D |
    BCS CODE_02C273               ;$02C261 |
    JSL.L CODE_FL_03A4A4          ;$02C263 |
    LDA.W Obj_VAR2,Y              ;$02C267 |
    BEQ CODE_02C270               ;$02C26A |
    JSL.L CODE_FL_03B414          ;$02C26C |

CODE_02C270:
    JMP.W CODE_JP_028DA5          ;$02C270 |

CODE_02C273:
    JSL.L CODE_FL_03BD4F          ;$02C273 |
    JMP.W CODE_JP_029ED4          ;$02C277 |
    LDA.W #$00C0                  ;$02C27A |
    JSL.L PlaySFX                 ;$02C27D |
    LDY.B $39                     ;$02C281 |
    JSL.L CODE_FL_03ACDE          ;$02C283 |
    LDA.W #$0001                  ;$02C287 |
    STA.W $7519,Y                 ;$02C28A |
    LDA.W #$271C                  ;$02C28D |
    LDX.W #$00C4                  ;$02C290 |
    JSL.L SetScriptPointer        ;$02C293 |
    LDA.W #$C29D                  ;$02C297 |
    STA.W Obj_TickCallbackAddr,Y  ;$02C29A |
    JSL.L AS_BeginAltInterpreter  ;$02C29D |
    JSL.L CODE_FL_03A4A4          ;$02C2A1 |
    JSL.L CODE_FL_03B414          ;$02C2A5 |
    BEQ CODE_02C2AD               ;$02C2A9 |
    BPL CODE_02C2B3               ;$02C2AB |

CODE_02C2AD:
    JSR.W CODE_FN_0299B5          ;$02C2AD |
    JMP.W CODE_JP_028DA5          ;$02C2B0 |

CODE_02C2B3:
    LDA.W #$0000                  ;$02C2B3 |
    JSL.L PlaySFX                 ;$02C2B6 |
    LDY.B $39                     ;$02C2BA |
    LDA.W #$2756                  ;$02C2BC |
    LDX.W #$00C4                  ;$02C2BF |
    JSL.L SetScriptPointer        ;$02C2C2 |
    LDA.W #$C2CC                  ;$02C2C6 |
    STA.W Obj_TickCallbackAddr,Y  ;$02C2C9 |

CODE_JP_02C2CC:
    JSL.L AS_BeginAltInterpreter  ;$02C2CC |
    BCS CODE_02C2F5               ;$02C2D0 |
    LDA.W Obj_VAR4,Y              ;$02C2D2 |
    PHP                           ;$02C2D5 |
    BEQ CODE_02C2E4               ;$02C2D6 |
    LDX.W #$0000                  ;$02C2D8 |
    LDY.W #$002A                  ;$02C2DB |
    JSL.L CODE_FL_03ADD1          ;$02C2DE |
    BRA CODE_02C2E8               ;$02C2E2 |

CODE_02C2E4:
    JSL.L CODE_FL_03A4A4          ;$02C2E4 |

CODE_02C2E8:
    JSL.L CODE_FL_03B414          ;$02C2E8 |
    PLP                           ;$02C2EC |
    BEQ CODE_02C2F2               ;$02C2ED |
    JMP.W CODE_JP_029F2A          ;$02C2EF |

CODE_02C2F2:
    JMP.W CODE_JP_028DA5          ;$02C2F2 |

CODE_02C2F5:
    JMP.W CODE_JP_029ED4          ;$02C2F5 |
    LDA.W #$00C0                  ;$02C2F8 |
    JSL.L PlaySFX                 ;$02C2FB |
    LDY.B $39                     ;$02C2FF |
    JSL.L CODE_FL_03ACDE          ;$02C301 |
    LDA.W #$0001                  ;$02C305 |
    STA.W $7519,Y                 ;$02C308 |
    LDA.W #$27A0                  ;$02C30B |
    LDX.W #$00C4                  ;$02C30E |
    JSL.L SetScriptPointer        ;$02C311 |
    LDA.W #$C31B                  ;$02C315 |
    STA.W Obj_TickCallbackAddr,Y  ;$02C318 |
    JSL.L AS_BeginAltInterpreter  ;$02C31B |
    JSL.L CODE_FL_03A4A4          ;$02C31F |
    JSL.L CODE_FL_03B414          ;$02C323 |
    BEQ CODE_02C32B               ;$02C327 |
    BPL CODE_02C334               ;$02C329 |

CODE_02C32B:
    JSR.W CODE_FN_0299B5          ;$02C32B |
    JMP.W CODE_JP_028DA5          ;$02C32E |
    JMP.W CODE_JP_029E98          ;$02C331 |

CODE_02C334:
    LDA.W #$0000                  ;$02C334 |
    JSL.L PlaySFX                 ;$02C337 |
    LDY.B $39                     ;$02C33B |
    LDA.W #$2756                  ;$02C33D |
    LDX.W #$00C4                  ;$02C340 |
    JSL.L SetScriptPointer        ;$02C343 |
    LDA.W #$C2CC                  ;$02C347 |
    STA.W Obj_TickCallbackAddr,Y  ;$02C34A |
    JMP.W CODE_JP_02C2CC          ;$02C34D |

CODE_JP_02C350:
    JSL.L CODE_FL_03C841          ;$02C350 |
    LDA.W #$0000                  ;$02C354 |
    STA.W $36BE,Y                 ;$02C357 |
    JMP.W (DATA8_02C35D,X)        ;$02C35A |

DATA8_02C35D:
    db $6D,$C3,$AC,$C3,$D4,$C3,$FB,$C3;$02C35D |
    db $22,$C4,$71,$C4,$B5,$C4,$E8,$C4;$02C365 |
    LDA.W #$0000                  ;$02C36D |
    STA.W Obj_VAR5,Y              ;$02C370 |
    LDA.W #$416C                  ;$02C373 |
    LDX.W #$00C4                  ;$02C376 |
    JSL.L SetScriptPointer        ;$02C379 |
    LDA.W #$C383                  ;$02C37D |
    STA.W Obj_TickCallbackAddr,Y  ;$02C380 |
    JSL.L CODE_FL_03CEC2          ;$02C383 |
    BCS CODE_02C3A5               ;$02C387 |
    JSL.L AS_BeginAltInterpreter  ;$02C389 |
    BCS CODE_02C3A2               ;$02C38D |
    JSL.L CODE_FL_03B942          ;$02C38F |
    JSL.L CODE_FL_03CE91          ;$02C393 |
    LDA.W Obj_VAR4,Y              ;$02C397 |
    BEQ CODE_02C39F               ;$02C39A |
    JMP.W CODE_JP_029F2A          ;$02C39C |

CODE_02C39F:
    JMP.W CODE_JP_028DA5          ;$02C39F |

CODE_02C3A2:
    JMP.W CODE_JP_029ED4          ;$02C3A2 |

CODE_02C3A5:
    JSL.L CODE_FL_03AD32          ;$02C3A5 |
    JMP.W CODE_JP_02C350          ;$02C3A9 |
    LDA.W #$41AD                  ;$02C3AC |
    LDX.W #$00C4                  ;$02C3AF |
    JSL.L SetScriptPointer        ;$02C3B2 |
    LDA.W #$C3BC                  ;$02C3B6 |
    STA.W Obj_TickCallbackAddr,Y  ;$02C3B9 |
    JSL.L AS_BeginAltInterpreter  ;$02C3BC |
    BCS CODE_02C3D1               ;$02C3C0 |
    JSL.L CODE_FL_03B942          ;$02C3C2 |
    LDA.W Obj_VAR4,Y              ;$02C3C6 |
    BEQ CODE_02C3CE               ;$02C3C9 |
    JMP.W CODE_JP_029F2A          ;$02C3CB |

CODE_02C3CE:
    JMP.W CODE_JP_028DA5          ;$02C3CE |

CODE_02C3D1:
    JMP.W CODE_JP_029ED4          ;$02C3D1 |
    LDA.W #$02F2                  ;$02C3D4 |
    JSL.L CODE_FL_0581A9          ;$02C3D7 |
    LDA.W #$41DC                  ;$02C3DB |
    LDX.W #$00C4                  ;$02C3DE |
    JSL.L SetScriptPointer        ;$02C3E1 |
    LDA.W #$C3EB                  ;$02C3E5 |
    STA.W Obj_TickCallbackAddr,Y  ;$02C3E8 |
    JSL.L AS_BeginAltInterpreter  ;$02C3EB |
    BCS CODE_02C3F8               ;$02C3EF |
    JSL.L CODE_FL_03B942          ;$02C3F1 |
    JMP.W CODE_JP_028DA5          ;$02C3F5 |

CODE_02C3F8:
    JMP.W CODE_JP_029ED4          ;$02C3F8 |
    LDA.W #$0344                  ;$02C3FB |
    JSL.L CODE_FL_0581A9          ;$02C3FE |
    LDA.W #$41F5                  ;$02C402 |
    LDX.W #$00C4                  ;$02C405 |
    JSL.L SetScriptPointer        ;$02C408 |
    LDA.W #$C412                  ;$02C40C |
    STA.W Obj_TickCallbackAddr,Y  ;$02C40F |
    JSL.L AS_BeginAltInterpreter  ;$02C412 |
    BCS CODE_02C41F               ;$02C416 |
    JSL.L CODE_FL_03B942          ;$02C418 |
    JMP.W CODE_JP_028DA5          ;$02C41C |

CODE_02C41F:
    JMP.W CODE_JP_029ED4          ;$02C41F |
    LDA.W #$0073                  ;$02C422 |
    JSL.L PlaySFX                 ;$02C425 |
    LDY.B $39                     ;$02C429 |
    LDA.W #$036E                  ;$02C42B |
    JSL.L CODE_FL_0581A9          ;$02C42E |
    LDA.W #$016E                  ;$02C432 |
    STA.W Obj_Pose,Y              ;$02C435 |
    LDA.W #$C43E                  ;$02C438 |
    STA.W Obj_TickCallbackAddr,Y  ;$02C43B |
    LDA.W $34C9,Y                 ;$02C43E |
    BNE CODE_02C452               ;$02C441 |
    JSL.L CODE_FL_03B980          ;$02C443 |
    BNE CODE_02C44F               ;$02C447 |
    JSR.W CODE_FN_0299B5          ;$02C449 |
    JMP.W CODE_JP_028DA5          ;$02C44C |

CODE_02C44F:
    JMP.W CODE_JP_029E53          ;$02C44F |

CODE_02C452:
    JSL.L CODE_FL_058151          ;$02C452 |
    JSL.L CODE_FL_03AD1A          ;$02C456 |
    JSL.L CODE_FL_03ACDE          ;$02C45A |
    LDA.W #$4213                  ;$02C45E |
    LDX.W #$00C4                  ;$02C461 |
    JSL.L SetScriptPointer        ;$02C464 |
    LDA.W #$9F9A                  ;$02C468 |
    STA.W Obj_TickCallbackAddr,Y  ;$02C46B |
    JMP.W CODE_JP_029F9A          ;$02C46E |
    LDA.W #$0378                  ;$02C471 |
    JSL.L CODE_FL_0581A9          ;$02C474 |
    LDA.W #$422D                  ;$02C478 |
    LDX.W #$00C4                  ;$02C47B |
    JSL.L SetScriptPointer        ;$02C47E |
    LDA.W #$C488                  ;$02C482 |
    STA.W Obj_TickCallbackAddr,Y  ;$02C485 |
    JSL.L AS_BeginAltInterpreter  ;$02C488 |
    BCS CODE_02C4B2               ;$02C48C |
    JSL.L CODE_FL_03BB08          ;$02C48E |
    BEQ CODE_02C4AF               ;$02C492 |
    BMI CODE_02C4AF               ;$02C494 |
    LDA.W Obj_VAR2,Y              ;$02C496 |
    BEQ CODE_02C4AF               ;$02C499 |
    LDA.W Obj_ScriptTimer,Y       ;$02C49B |
    CMP.W #$000C                  ;$02C49E |
    BCC CODE_02C4A9               ;$02C4A1 |
    LDA.W #$000C                  ;$02C4A3 |
    STA.W Obj_ScriptTimer,Y       ;$02C4A6 |

CODE_02C4A9:
    LDA.W #$0000                  ;$02C4A9 |
    STA.W Obj_VAR2,Y              ;$02C4AC |

CODE_02C4AF:
    JMP.W CODE_JP_028DA5          ;$02C4AF |

CODE_02C4B2:
    JMP.W CODE_JP_029ED4          ;$02C4B2 |
    JSL.L CODE_FL_03ACDE          ;$02C4B5 |
    LDA.W #$03AA                  ;$02C4B9 |
    JSL.L CODE_FL_0581A9          ;$02C4BC |
    LDA.W #$4256                  ;$02C4C0 |
    LDX.W #$00C4                  ;$02C4C3 |
    JSL.L SetScriptPointer        ;$02C4C6 |
    LDA.W #$C4D0                  ;$02C4CA |
    STA.W Obj_TickCallbackAddr,Y  ;$02C4CD |
    JSL.L AS_BeginAltInterpreter  ;$02C4D0 |
    BCS CODE_02C4E1               ;$02C4D4 |
    JSL.L CODE_FL_03A4A4          ;$02C4D6 |
    JSL.L CODE_FL_03B414          ;$02C4DA |
    JMP.W CODE_JP_028DA5          ;$02C4DE |

CODE_02C4E1:
    JSL.L CODE_FL_03BD4F          ;$02C4E1 |
    JMP.W CODE_JP_029ED4          ;$02C4E5 |
    LDA.W #$0001                  ;$02C4E8 |
    STA.W $7441,Y                 ;$02C4EB |
    STA.W $7449,Y                 ;$02C4EE |
    STA.W $740B,Y                 ;$02C4F1 |
    LDA.W #$0000                  ;$02C4F4 |
    STA.W $35E3,Y                 ;$02C4F7 |
    LDA.W #$0000                  ;$02C4FA |
    LDX.W #$88D0                  ;$02C4FD |
    JSL.L CODE_FL_03D6A0          ;$02C500 |
    LDA.W #$0004                  ;$02C504 |
    STA.W $747D,Y                 ;$02C507 |
    JSL.L CODE_FL_03ACDE          ;$02C50A |
    LDA.W #$016A                  ;$02C50E |
    STA.W Obj_Pose,Y              ;$02C511 |
    LDA.W #$C51A                  ;$02C514 |
    STA.W Obj_TickCallbackAddr,Y  ;$02C517 |
    JSL.L CODE_FL_03BD44          ;$02C51A |
    BCS CODE_02C527               ;$02C51E |
    JSL.L CODE_FL_03B934          ;$02C520 |
    JMP.W CODE_JP_028DA5          ;$02C524 |

CODE_02C527:
    JSL.L CODE_FL_03CEF0          ;$02C527 |
    BCS CODE_02C539               ;$02C52B |
    LDA.W #$4294                  ;$02C52D |
    LDX.W #$00C4                  ;$02C530 |
    JSL.L SetScriptPointer        ;$02C533 |
    BRA CODE_02C543               ;$02C537 |

CODE_02C539:
    LDA.W #$42CE                  ;$02C539 |
    LDX.W #$00C4                  ;$02C53C |
    JSL.L SetScriptPointer        ;$02C53F |

CODE_02C543:
    LDA.W #$C549                  ;$02C543 |
    STA.W Obj_TickCallbackAddr,Y  ;$02C546 |
    JSL.L AS_BeginAltInterpreter  ;$02C549 |
    BCS CODE_02C556               ;$02C54D |
    JSL.L CODE_FL_03B942          ;$02C54F |
    JMP.W CODE_JP_028DA5          ;$02C553 |

CODE_02C556:
    JMP.W CODE_JP_029ED4          ;$02C556 |
    LDX.W #$002E                  ;$02C559 |
    JSL.L CODE_FL_038DBA          ;$02C55C |
    JSL.L CODE_FL_03C8C5          ;$02C560 |
    BCC CODE_02C569               ;$02C564 |
    JMP.W CODE_JP_02C5CC          ;$02C566 |

CODE_02C569:
    LDA.W #$0000                  ;$02C569 |
    STA.B IdentifySNES            ;$02C56C |
    LDA.W #$0000                  ;$02C56E |
    LDX.W #$0000                  ;$02C571 |
    LDY.W #$0008                  ;$02C574 |
    JSL.L CODE_FL_038016          ;$02C577 |
    LDA.W #$2A53                  ;$02C57B |
    LDX.W #$00C4                  ;$02C57E |
    JSL.L SetScriptPointer        ;$02C581 |
    LDA.W #$C58B                  ;$02C585 |
    STA.W Obj_TickCallbackAddr,Y  ;$02C588 |
    JSL.L AS_BeginAltInterpreter  ;$02C58B |
    JSL.L CODE_FL_03AC54          ;$02C58F |
    JSL.L CODE_FL_03BA6C          ;$02C593 |
    JSL.L CODE_FL_03CF68          ;$02C597 |
    BCS CODE_02C5B4               ;$02C59B |
    LDA.W $36EA,Y                 ;$02C59D |
    BEQ CODE_02C5AE               ;$02C5A0 |
    JSR.W CODE_FN_02991A          ;$02C5A2 |
    JSR.W CODE_FN_029939          ;$02C5A5 |
    JSR.W CODE_FN_029816          ;$02C5A8 |
    JMP.W CODE_JP_028DA5          ;$02C5AB |

CODE_02C5AE:
    JSR.W CODE_FN_0299B5          ;$02C5AE |
    JMP.W CODE_JP_028DA5          ;$02C5B1 |

CODE_02C5B4:
    LDA.W #$C5C1                  ;$02C5B4 |
    STA.W Obj_TickCallbackAddr,Y  ;$02C5B7 |
    JSL.L CODE_FL_03AD32          ;$02C5BA |
    JMP.W CODE_JP_028DD9          ;$02C5BE |
    LDX.W #$0030                  ;$02C5C1 |
    JSL.L CODE_FL_038DBA          ;$02C5C4 |
    JSL.L CODE_FL_03C8EE          ;$02C5C8 |

CODE_JP_02C5CC:
    LDA.W #$0000                  ;$02C5CC |
    STA.W $36BE,Y                 ;$02C5CF |
    JMP.W (DATA8_02C5D5,X)        ;$02C5D2 |

DATA8_02C5D5:
    db $E3,$C5,$0A,$C6,$31,$C6,$81,$C6;$02C5D5 |
    db $07,$C7,$88,$C7,$E5,$C7    ;$02C5DD |
    LDA.W #$042E                  ;$02C5E3 |
    JSL.L CODE_FL_0581A9          ;$02C5E6 |
    LDA.W #$2A6A                  ;$02C5EA |
    LDX.W #$00C4                  ;$02C5ED |
    JSL.L SetScriptPointer        ;$02C5F0 |
    LDA.W #$C5FA                  ;$02C5F4 |
    STA.W Obj_TickCallbackAddr,Y  ;$02C5F7 |
    JSL.L AS_BeginAltInterpreter  ;$02C5FA |
    BCS CODE_02C607               ;$02C5FE |
    JSL.L CODE_FL_03B942          ;$02C600 |
    JMP.W CODE_JP_028DA5          ;$02C604 |

CODE_02C607:
    JMP.W CODE_JP_029ED4          ;$02C607 |
    LDA.W #$043A                  ;$02C60A |
    JSL.L CODE_FL_0581A9          ;$02C60D |
    LDA.W #$2A7C                  ;$02C611 |
    LDX.W #$00C4                  ;$02C614 |
    JSL.L SetScriptPointer        ;$02C617 |
    LDA.W #$C621                  ;$02C61B |
    STA.W Obj_TickCallbackAddr,Y  ;$02C61E |
    JSL.L AS_BeginAltInterpreter  ;$02C621 |
    BCS CODE_02C62E               ;$02C625 |
    JSL.L CODE_FL_03B942          ;$02C627 |
    JMP.W CODE_JP_028DA5          ;$02C62B |

CODE_02C62E:
    JMP.W CODE_JP_029ED4          ;$02C62E |
    JSL.L CODE_FL_03ACDE          ;$02C631 |
    LDA.W #$0446                  ;$02C635 |
    JSL.L CODE_FL_0581A9          ;$02C638 |
    LDA.W #$2A9E                  ;$02C63C |
    LDX.W #$00C4                  ;$02C63F |
    JSL.L SetScriptPointer        ;$02C642 |
    LDA.W #$C64C                  ;$02C646 |
    STA.W Obj_TickCallbackAddr,Y  ;$02C649 |
    JSL.L AS_BeginAltInterpreter  ;$02C64C |
    BCS CODE_02C669               ;$02C650 |
    JSL.L CODE_FL_03A4A4          ;$02C652 |
    JSL.L CODE_FL_03B414          ;$02C656 |
    BEQ CODE_02C65E               ;$02C65A |
    BPL CODE_02C675               ;$02C65C |

CODE_02C65E:
    BCS CODE_02C670               ;$02C65E |
    BPL CODE_02C666               ;$02C660 |
    TYX                           ;$02C662 |
    STZ.W $7667,X                 ;$02C663 |

CODE_02C666:
    JMP.W CODE_JP_028DA5          ;$02C666 |

CODE_02C669:
    JSL.L CODE_FL_03BD4F          ;$02C669 |
    JMP.W CODE_JP_029ED4          ;$02C66D |

CODE_02C670:
    LDA.W #$0004                  ;$02C670 |
    BRA CODE_02C678               ;$02C673 |

CODE_02C675:
    LDA.W #$0000                  ;$02C675 |

CODE_02C678:
    PHA                           ;$02C678 |
    JSL.L CODE_FL_03BD4F          ;$02C679 |
    PLA                           ;$02C67D |
    JMP.W CODE_JP_029E56          ;$02C67E |
    JSL.L CODE_FL_03ACDE          ;$02C681 |
    LDA.W #$0452                  ;$02C685 |
    JSL.L CODE_FL_0581A9          ;$02C688 |
    LDA.W #$2AC9                  ;$02C68C |
    LDX.W #$00C4                  ;$02C68F |
    JSL.L SetScriptPointer        ;$02C692 |
    LDA.W #$C69C                  ;$02C696 |
    STA.W Obj_TickCallbackAddr,Y  ;$02C699 |
    JSL.L AS_BeginAltInterpreter  ;$02C69C |
    BCS CODE_02C6B9               ;$02C6A0 |
    JSL.L CODE_FL_03CF06          ;$02C6A2 |
    JSL.L CODE_FL_03A4A4          ;$02C6A6 |
    JSL.L CODE_FL_03B414          ;$02C6AA |
    BPL CODE_02C6B4               ;$02C6AE |
    TYX                           ;$02C6B0 |
    STZ.W $7667,X                 ;$02C6B1 |

CODE_02C6B4:
    BCS CODE_02C6C0               ;$02C6B4 |
    JMP.W CODE_JP_028DA5          ;$02C6B6 |

CODE_02C6B9:
    JSL.L CODE_FL_03BD4F          ;$02C6B9 |
    JMP.W CODE_JP_029ED4          ;$02C6BD |

CODE_02C6C0:
    JSL.L CODE_FL_03AD1A          ;$02C6C0 |
    JSL.L CODE_FL_058151          ;$02C6C4 |
    LDA.W #$2B00                  ;$02C6C8 |
    LDX.W #$00C4                  ;$02C6CB |
    JSL.L SetScriptPointer        ;$02C6CE |
    LDA.W #$C6D8                  ;$02C6D2 |
    STA.W Obj_TickCallbackAddr,Y  ;$02C6D5 |
    JSL.L AS_BeginAltInterpreter  ;$02C6D8 |
    BCS CODE_02C6EF               ;$02C6DC |
    JSL.L CODE_FL_03A4A4          ;$02C6DE |
    JSL.L CODE_FL_03B414          ;$02C6E2 |
    BEQ CODE_02C6EA               ;$02C6E6 |
    BPL CODE_02C6FB               ;$02C6E8 |

CODE_02C6EA:
    BCS CODE_02C6F6               ;$02C6EA |
    JMP.W CODE_JP_028DA5          ;$02C6EC |

CODE_02C6EF:
    JSL.L CODE_FL_03BD4F          ;$02C6EF |
    JMP.W CODE_JP_029ED4          ;$02C6F3 |

CODE_02C6F6:
    LDA.W #$0006                  ;$02C6F6 |
    BRA CODE_02C6FE               ;$02C6F9 |

CODE_02C6FB:
    LDA.W #$0000                  ;$02C6FB |

CODE_02C6FE:
    PHA                           ;$02C6FE |
    JSL.L CODE_FL_03BD4F          ;$02C6FF |
    PLA                           ;$02C703 |
    JMP.W CODE_JP_029E56          ;$02C704 |
    JSL.L CODE_FL_03ACDE          ;$02C707 |
    LDA.W #$FFFE                  ;$02C70B |
    STA.W $7509,Y                 ;$02C70E |
    JSL.L CODE_FL_058610          ;$02C711 |
    LDA.W #$2B1E                  ;$02C715 |
    LDX.W #$00C4                  ;$02C718 |
    JSL.L SetScriptPointer        ;$02C71B |
    LDA.W #$C725                  ;$02C71F |
    STA.W Obj_TickCallbackAddr,Y  ;$02C722 |
    TYX                           ;$02C725 |
    INC.W $7509,X                 ;$02C726 |
    BNE CODE_02C73E               ;$02C729 |
    JSL.L CODE_FL_058413          ;$02C72B |
    BCC CODE_02C73E               ;$02C72F |
    LDA.W #$0005                  ;$02C731 |
    JSL.L CODE_FL_03CC3D          ;$02C734 |
    LDX.W #$000C                  ;$02C738 |
    JMP.W CODE_JP_02C5CC          ;$02C73B |

CODE_02C73E:
    JSL.L AS_BeginAltInterpreter  ;$02C73E |
    BCS CODE_02C781               ;$02C742 |
    JSL.L CODE_FL_03CF91          ;$02C744 |
    BCS CODE_02C751               ;$02C748 |
    LDX.W #$0004                  ;$02C74A |
    JSL.L CODE_FL_03B079          ;$02C74D |

CODE_02C751:
    JSL.L CODE_FL_03A4A4          ;$02C751 |
    JSL.L CODE_FL_03B414          ;$02C755 |
    LDA.W Obj_VAR4,Y              ;$02C759 |
    BNE CODE_02C77E               ;$02C75C |
    BCS CODE_02C774               ;$02C75E |
    LDA.W P1_Frame_Gameplay,Y     ;$02C760 |
    AND.W ButtonMap_P2Shield,Y    ;$02C763 |
    BNE CODE_02C774               ;$02C766 |
    LDA.W #$0010                  ;$02C768 |
    LDX.W #$0010                  ;$02C76B |
    JSL.L CODE_FL_039C8E          ;$02C76E |
    BCC CODE_02C77E               ;$02C772 |

CODE_02C774:
    LDA.W #$2B7F                  ;$02C774 |
    LDX.W #$00C4                  ;$02C777 |
    JSL.L SetScriptPointer        ;$02C77A |

CODE_02C77E:
    JMP.W CODE_JP_028DA5          ;$02C77E |

CODE_02C781:
    JSL.L CODE_FL_03CFF0          ;$02C781 |
    JMP.W CODE_JP_029ED4          ;$02C785 |
    LDA.W #$0001                  ;$02C788 |
    STA.W $7441,Y                 ;$02C78B |
    STA.W $7449,Y                 ;$02C78E |
    STA.W $740B,Y                 ;$02C791 |
    LDA.W #$0000                  ;$02C794 |
    STA.W $35E3,Y                 ;$02C797 |
    LDA.W #$0000                  ;$02C79A |
    LDX.W #$88D0                  ;$02C79D |
    JSL.L CODE_FL_03D6A0          ;$02C7A0 |
    JSL.L CODE_FL_03ACDE          ;$02C7A4 |
    LDA.W #$0004                  ;$02C7A8 |
    STA.W $747D,Y                 ;$02C7AB |
    LDA.W #$2BB1                  ;$02C7AE |
    LDX.W #$00C4                  ;$02C7B1 |
    JSL.L SetScriptPointer        ;$02C7B4 |
    LDA.W #$C7BE                  ;$02C7B8 |
    STA.W Obj_TickCallbackAddr,Y  ;$02C7BB |
    JSL.L AS_BeginAltInterpreter  ;$02C7BE |
    BCS CODE_02C7D1               ;$02C7C2 |
    JSL.L CODE_FL_03A4A4          ;$02C7C4 |
    JSL.L CODE_FL_03B3F0          ;$02C7C8 |
    BEQ CODE_02C7DB               ;$02C7CC |
    JMP.W CODE_JP_028DA5          ;$02C7CE |

CODE_02C7D1:
    LDA.W #$0007                  ;$02C7D1 |
    JSL.L CODE_FL_03CCE1          ;$02C7D4 |
    JMP.W CODE_JP_029ED4          ;$02C7D8 |

CODE_02C7DB:
    LDA.W #$0000                  ;$02C7DB |
    JSL.L CODE_FL_03CCE1          ;$02C7DE |
    JMP.W CODE_JP_029ED4          ;$02C7E2 |
    LDA.W #$0001                  ;$02C7E5 |
    STA.W $7441,Y                 ;$02C7E8 |
    STA.W $7449,Y                 ;$02C7EB |
    STA.W $7455,Y                 ;$02C7EE |
    STA.W $740B,Y                 ;$02C7F1 |
    LDA.W #$0000                  ;$02C7F4 |
    STA.W $35E3,Y                 ;$02C7F7 |
    LDA.W #$0000                  ;$02C7FA |
    LDX.W #$88D0                  ;$02C7FD |
    JSL.L CODE_FL_03D6A0          ;$02C800 |
    JSL.L CODE_FL_03ACDE          ;$02C804 |
    LDA.W #$FFFF                  ;$02C808 |
    STA.W $7509,Y                 ;$02C80B |
    LDA.W #$0004                  ;$02C80E |
    STA.W $747D,Y                 ;$02C811 |
    LDA.W #$2BF7                  ;$02C814 |
    LDX.W #$00C4                  ;$02C817 |
    JSL.L SetScriptPointer        ;$02C81A |
    LDA.W #$C824                  ;$02C81E |
    STA.W Obj_TickCallbackAddr,Y  ;$02C821 |
    LDA.W $7509,Y                 ;$02C824 |
    BPL CODE_02C859               ;$02C827 |
    JSL.L AS_BeginAltInterpreter  ;$02C829 |
    JSL.L CODE_FL_03A4A4          ;$02C82D |
    LDA.W #$0000                  ;$02C831 |
    JSL.L CODE_FL_03AC7F          ;$02C834 |
    BCC CODE_02C856               ;$02C838 |
    LDA.W #$0014                  ;$02C83A |
    STA.W $7509,Y                 ;$02C83D |
    LDA.W #$0005                  ;$02C840 |
    STA.W $747D,Y                 ;$02C843 |
    LDA.W #$0000                  ;$02C846 |
    STA.W $35E3,Y                 ;$02C849 |
    JSL.L CODE_FL_03AD32          ;$02C84C |
    LDA.W #$FFFF                  ;$02C850 |
    STA.W Obj_Pose,Y              ;$02C853 |

CODE_02C856:
    JMP.W CODE_JP_028DA5          ;$02C856 |

CODE_02C859:
    TXY                           ;$02C859 |
    DEC.W $7509,X                 ;$02C85A |
    BEQ CODE_02C860               ;$02C85D |
    RTL                           ;$02C85F |

CODE_02C860:
    LDA.W $7360                   ;$02C860 |
    SEC                           ;$02C863 |
    SBC.W Obj_YPosition,Y         ;$02C864 |
    STA.W $76AF,Y                 ;$02C867 |
    LDA.W #$8000                  ;$02C86A |
    STA.W $76AB,Y                 ;$02C86D |
    LDA.W #$1000                  ;$02C870 |
    STA.W $769F,Y                 ;$02C873 |
    JSL.L CODE_FL_03AD1A          ;$02C876 |
    LDA.W #$0006                  ;$02C87A |
    STA.W $747D,Y                 ;$02C87D |
    LDA.W #$2C34                  ;$02C880 |
    LDX.W #$00C4                  ;$02C883 |
    JSL.L SetScriptPointer        ;$02C886 |
    LDA.W #$C890                  ;$02C88A |
    STA.W Obj_TickCallbackAddr,Y  ;$02C88D |
    JSL.L AS_BeginAltInterpreter  ;$02C890 |
    LDA.W $7509,Y                 ;$02C894 |
    BNE CODE_02C8BB               ;$02C897 |
    JSL.L CODE_FL_03A4A4          ;$02C899 |
    JSL.L CODE_FL_03B414          ;$02C89D |
    LDA.W $76AF,Y                 ;$02C8A1 |
    BMI CODE_02C8B8               ;$02C8A4 |
    LDA.W $36EA,Y                 ;$02C8A6 |
    BNE CODE_02C8C8               ;$02C8A9 |
    JSL.L CODE_FL_03AD32          ;$02C8AB |
    LDA.W #$1000                  ;$02C8AF |
    STA.W Obj_YSpeed,Y            ;$02C8B2 |
    STA.W $7509,Y                 ;$02C8B5 |

CODE_02C8B8:
    JMP.W CODE_JP_028DA5          ;$02C8B8 |

CODE_02C8BB:
    JSL.L CODE_FL_03A4A4          ;$02C8BB |
    JSL.L CODE_FL_03B414          ;$02C8BF |
    BNE CODE_02C8C8               ;$02C8C3 |
    JMP.W CODE_JP_028DA5          ;$02C8C5 |

CODE_02C8C8:
    LDA.W #$2C4C                  ;$02C8C8 |
    LDX.W #$00C4                  ;$02C8CB |
    JSL.L SetScriptPointer        ;$02C8CE |
    LDA.W #$C8D8                  ;$02C8D2 |
    STA.W Obj_TickCallbackAddr,Y  ;$02C8D5 |
    JSL.L AS_BeginAltInterpreter  ;$02C8D8 |
    BCS CODE_02C8E5               ;$02C8DC |
    JSL.L CODE_FL_03A4A4          ;$02C8DE |
    JMP.W CODE_JP_028DA5          ;$02C8E2 |

CODE_02C8E5:
    LDA.W #$2C76                  ;$02C8E5 |
    LDX.W #$00C4                  ;$02C8E8 |
    JSL.L SetScriptPointer        ;$02C8EB |
    LDA.W #$C8FC                  ;$02C8EF |
    STA.W Obj_TickCallbackAddr,Y  ;$02C8F2 |
    LDA.W #$0007                  ;$02C8F5 |
    JSL.L CODE_FL_03CCE1          ;$02C8F8 |
    JSL.L AS_BeginAltInterpreter  ;$02C8FC |
    BCS CODE_02C916               ;$02C900 |
    JSL.L CODE_FL_03A4A4          ;$02C902 |
    JSL.L CODE_FL_03B414          ;$02C906 |
    BEQ CODE_02C90E               ;$02C90A |
    BPL CODE_02C91D               ;$02C90C |

CODE_02C90E:
    LDA.W #$0008                  ;$02C90E |
    BCS CODE_02C920               ;$02C911 |
    JMP.W CODE_JP_028DA5          ;$02C913 |

CODE_02C916:
    JSL.L CODE_FL_03BD4F          ;$02C916 |
    JMP.W CODE_JP_029ED4          ;$02C91A |

CODE_02C91D:
    LDA.W #$0000                  ;$02C91D |

CODE_02C920:
    PHA                           ;$02C920 |
    JSL.L CODE_FL_03BD4F          ;$02C921 |
    PLA                           ;$02C925 |
    JMP.W CODE_JP_029E56          ;$02C926 |

CODE_JP_02C929:
    JSL.L CODE_FL_03C925          ;$02C929 |
    JMP.W (DATA8_02C930,X)        ;$02C92D |

DATA8_02C930:
    db $3E,$C9,$AC,$C9,$31,$CA,$6B,$CA;$02C930 |
    db $A3,$CA,$CA,$CA,$2C,$CB    ;$02C938 |
    TYX                           ;$02C93E |
    STZ.W $7509,X                 ;$02C93F |
    LDA.W #$046A                  ;$02C942 |
    JSL.L CODE_FL_0581A9          ;$02C945 |
    JSL.L CODE_FL_058182          ;$02C949 |
    LDA.W #$2F44                  ;$02C94D |
    LDX.W #$00C4                  ;$02C950 |
    JSL.L SetScriptPointer        ;$02C953 |
    LDA.W #$C95D                  ;$02C957 |
    STA.W Obj_TickCallbackAddr,Y  ;$02C95A |
    JSL.L AS_BeginAltInterpreter  ;$02C95D |
    BCS CODE_02C994               ;$02C961 |
    JSL.L CODE_FL_03B942          ;$02C963 |
    JSL.L CODE_FL_03D00A          ;$02C967 |
    LDA.W Obj_VAR2,Y              ;$02C96B |
    BEQ CODE_02C982               ;$02C96E |
    LDA.W $7509,Y                 ;$02C970 |
    BNE CODE_02C985               ;$02C973 |
    LDX.W #$0008                  ;$02C975 |
    LDA.W #$0002                  ;$02C978 |
    JSL.L CODE_FL_039C7A          ;$02C97B |
    JMP.W CODE_JP_029F2A          ;$02C97F |

CODE_02C982:
    JMP.W CODE_JP_028DA5          ;$02C982 |

CODE_02C985:
    LDA.W #$0002                  ;$02C985 |
    STA.W $751D,Y                 ;$02C988 |
    LDA.W #$C929                  ;$02C98B |
    STA.W Obj_TickCallbackAddr,Y  ;$02C98E |
    JMP.W CODE_JP_028DD9          ;$02C991 |

CODE_02C994:
    LDA.W $7509,Y                 ;$02C994 |
    BNE CODE_02C9A6               ;$02C997 |
    LDX.W #$0008                  ;$02C999 |
    LDA.W #$0002                  ;$02C99C |
    JSL.L CODE_FL_039C7A          ;$02C99F |
    JMP.W CODE_JP_029ED4          ;$02C9A3 |

CODE_02C9A6:
    LDX.W #$0002                  ;$02C9A6 |
    JMP.W CODE_JP_02C929          ;$02C9A9 |
    JSL.L CODE_FL_03ACDE          ;$02C9AC |
    TYX                           ;$02C9B0 |
    STZ.W $7509,X                 ;$02C9B1 |
    LDA.W #$0494                  ;$02C9B4 |
    JSL.L CODE_FL_0581A9          ;$02C9B7 |
    LDA.W #$2F63                  ;$02C9BB |
    LDX.W #$00C4                  ;$02C9BE |
    JSL.L SetScriptPointer        ;$02C9C1 |
    LDA.W #$C9CB                  ;$02C9C5 |
    STA.W Obj_TickCallbackAddr,Y  ;$02C9C8 |
    JSL.L AS_BeginAltInterpreter  ;$02C9CB |
    BCS CODE_02C9F1               ;$02C9CF |
    JSL.L CODE_FL_03AC54          ;$02C9D1 |
    JSL.L CODE_FL_03A4A4          ;$02C9D5 |
    JSL.L CODE_FL_03B414          ;$02C9D9 |
    CLC                           ;$02C9DD |
    BEQ CODE_02C9E3               ;$02C9DE |
    BMI CODE_02C9E3               ;$02C9E0 |
    SEC                           ;$02C9E2 |

CODE_02C9E3:
    LDA.W Obj_VAR2,Y              ;$02C9E3 |
    BEQ CODE_02C9EA               ;$02C9E6 |
    BCS CODE_02CA12               ;$02C9E8 |

CODE_02C9EA:
    JSL.L CODE_FL_03D00A          ;$02C9EA |
    JMP.W CODE_JP_028DA5          ;$02C9EE |

CODE_02C9F1:
    JSL.L CODE_FL_03AD1A          ;$02C9F1 |
    LDA.W $36EA,Y                 ;$02C9F5 |
    BNE CODE_02CA09               ;$02C9F8 |
    LDA.W $7509,Y                 ;$02C9FA |
    BNE CODE_02CA0C               ;$02C9FD |
    LDX.W #$0008                  ;$02C9FF |
    LDA.W #$0004                  ;$02CA02 |
    JSL.L CODE_FL_039C7A          ;$02CA05 |

CODE_02CA09:
    JMP.W CODE_JP_029ED4          ;$02CA09 |

CODE_02CA0C:
    LDX.W #$0002                  ;$02CA0C |
    JMP.W CODE_JP_02C929          ;$02CA0F |

CODE_02CA12:
    JSL.L CODE_FL_03AD1A          ;$02CA12 |
    LDX.W #$0008                  ;$02CA16 |
    LDA.W #$0004                  ;$02CA19 |
    JSL.L CODE_FL_039C7A          ;$02CA1C |
    LDA.W $7509,Y                 ;$02CA20 |
    BEQ CODE_02CA2E               ;$02CA23 |
    LDA.W #$C929                  ;$02CA25 |
    STA.W Obj_TickCallbackAddr,Y  ;$02CA28 |
    JMP.W CODE_JP_028DD9          ;$02CA2B |

CODE_02CA2E:
    JMP.W CODE_JP_029E98          ;$02CA2E |
    JSL.L CODE_FL_03ACDE          ;$02CA31 |
    LDA.W #$0000                  ;$02CA35 |
    STA.W $751D,Y                 ;$02CA38 |
    LDA.W #$2F8F                  ;$02CA3B |
    LDX.W #$00C4                  ;$02CA3E |
    JSL.L SetScriptPointer        ;$02CA41 |
    LDA.W #$CA4B                  ;$02CA45 |
    STA.W Obj_TickCallbackAddr,Y  ;$02CA48 |
    JSL.L AS_BeginAltInterpreter  ;$02CA4B |
    BCS CODE_02CA68               ;$02CA4F |
    JSL.L CODE_FL_03AC54          ;$02CA51 |
    JSL.L CODE_FL_03A4A4          ;$02CA55 |
    JSL.L CODE_FL_03B3F0          ;$02CA59 |
    LDA.W Obj_VAR4,Y              ;$02CA5D |
    BEQ CODE_02CA65               ;$02CA60 |
    JMP.W CODE_JP_029EFA          ;$02CA62 |

CODE_02CA65:
    JMP.W CODE_JP_028DA5          ;$02CA65 |

CODE_02CA68:
    JMP.W CODE_JP_029ED4          ;$02CA68 |
    LDA.W #$04AA                  ;$02CA6B |
    JSL.L CODE_FL_0581A9          ;$02CA6E |
    LDA.W #$2FC7                  ;$02CA72 |
    LDX.W #$00C4                  ;$02CA75 |
    JSL.L SetScriptPointer        ;$02CA78 |
    LDA.W #$CA82                  ;$02CA7C |
    STA.W Obj_TickCallbackAddr,Y  ;$02CA7F |
    LDA.W Obj_VAR2,Y              ;$02CA82 |
    BEQ CODE_02CA93               ;$02CA85 |
    LDA.W $34C9,Y                 ;$02CA87 |
    BEQ CODE_02CA93               ;$02CA8A |
    TYX                           ;$02CA8C |
    STZ.W $7663,X                 ;$02CA8D |
    STZ.W $765B,X                 ;$02CA90 |

CODE_02CA93:
    JSL.L AS_BeginAltInterpreter  ;$02CA93 |
    BCS CODE_02CAA0               ;$02CA97 |
    JSL.L CODE_FL_03B942          ;$02CA99 |
    JMP.W CODE_JP_028DA5          ;$02CA9D |

CODE_02CAA0:
    JMP.W CODE_JP_029ED4          ;$02CAA0 |
    LDA.W #$2FEC                  ;$02CAA3 |
    LDX.W #$00C4                  ;$02CAA6 |
    JSL.L SetScriptPointer        ;$02CAA9 |
    LDA.W #$CAB3                  ;$02CAAD |
    STA.W Obj_TickCallbackAddr,Y  ;$02CAB0 |
    JSL.L AS_BeginAltInterpreter  ;$02CAB3 |
    BCS CODE_02CAC4               ;$02CAB7 |
    JSL.L CODE_FL_03B980          ;$02CAB9 |
    BEQ CODE_02CAC1               ;$02CABD |
    BPL CODE_02CAC7               ;$02CABF |

CODE_02CAC1:
    JMP.W CODE_JP_028DA5          ;$02CAC1 |

CODE_02CAC4:
    JMP.W CODE_JP_029ED4          ;$02CAC4 |

CODE_02CAC7:
    JMP.W CODE_JP_029E98          ;$02CAC7 |
    LDA.W #$005F                  ;$02CACA |
    JSL.L PlaySFX                 ;$02CACD |
    LDY.B $39                     ;$02CAD1 |
    LDA.W $7541,Y                 ;$02CAD3 |
    BEQ CODE_02CAE1               ;$02CAD6 |
    LDA.W #$04FA                  ;$02CAD8 |
    JSL.L CODE_FL_0581A9          ;$02CADB |
    BRA CODE_02CAE8               ;$02CADF |

CODE_02CAE1:
    LDA.W #$04DC                  ;$02CAE1 |
    JSL.L CODE_FL_0581A9          ;$02CAE4 |

CODE_02CAE8:
    LDA.W #$3018                  ;$02CAE8 |
    LDX.W #$00C4                  ;$02CAEB |
    JSL.L SetScriptPointer        ;$02CAEE |
    LDA.W #$CAF8                  ;$02CAF2 |
    STA.W Obj_TickCallbackAddr,Y  ;$02CAF5 |
    LDA.W Obj_VAR2,Y              ;$02CAF8 |
    BNE CODE_02CB02               ;$02CAFB |
    LDA.W $34C9,Y                 ;$02CAFD |
    BNE CODE_02CB25               ;$02CB00 |

CODE_02CB02:
    LDA.W $368E,Y                 ;$02CB02 |
    AND.W #$0400                  ;$02CB05 |
    BNE CODE_02CB22               ;$02CB08 |
    JSL.L AS_BeginAltInterpreter  ;$02CB0A |
    JSL.L CODE_FL_03B950          ;$02CB0E |
    BNE CODE_02CB1F               ;$02CB12 |
    LDA.W Obj_VAR4,Y              ;$02CB14 |
    BEQ CODE_02CB1C               ;$02CB17 |
    JMP.W CODE_JP_029EFA          ;$02CB19 |

CODE_02CB1C:
    JMP.W CODE_JP_028DA5          ;$02CB1C |

CODE_02CB1F:
    JMP.W CODE_JP_029E53          ;$02CB1F |

CODE_02CB22:
    JMP.W CODE_JP_02CB2C          ;$02CB22 |

CODE_02CB25:
    JSL.L CODE_FL_058151          ;$02CB25 |
    JMP.W CODE_JP_02CB61          ;$02CB29 |

CODE_JP_02CB2C:
    LDA.W #$005F                  ;$02CB2C |
    JSL.L PlaySFX                 ;$02CB2F |
    LDY.B $39                     ;$02CB33 |
    LDA.W #$3034                  ;$02CB35 |
    LDX.W #$00C4                  ;$02CB38 |
    JSL.L SetScriptPointer        ;$02CB3B |
    LDA.W #$CB45                  ;$02CB3F |
    STA.W Obj_TickCallbackAddr,Y  ;$02CB42 |
    LDA.W $34C9,Y                 ;$02CB45 |
    BNE CODE_02CB5A               ;$02CB48 |
    JSL.L AS_BeginAltInterpreter  ;$02CB4A |
    JSL.L CODE_FL_03B980          ;$02CB4E |
    BNE CODE_02CB57               ;$02CB52 |
    JMP.W CODE_JP_029EFA          ;$02CB54 |

CODE_02CB57:
    JMP.W CODE_JP_029E53          ;$02CB57 |

CODE_02CB5A:
    JSL.L CODE_FL_058151          ;$02CB5A |
    JMP.W CODE_JP_02CB61          ;$02CB5E |

CODE_JP_02CB61:
    JSL.L CODE_FL_03C112          ;$02CB61 |
    JSL.L CODE_FL_03AD1A          ;$02CB65 |
    JSL.L CODE_FL_03ACDE          ;$02CB69 |
    LDA.W #$0150                  ;$02CB6D |
    STA.W $37A2,Y                 ;$02CB70 |
    JSL.L CODE_FL_03ACA8          ;$02CB73 |
    LDA.W #$FC80                  ;$02CB77 |
    STA.W Obj_YSpeed,Y            ;$02CB7A |
    LDA.W #$3052                  ;$02CB7D |
    LDX.W #$00C4                  ;$02CB80 |
    JSL.L SetScriptPointer        ;$02CB83 |
    LDA.W #$CB8D                  ;$02CB87 |
    STA.W Obj_TickCallbackAddr,Y  ;$02CB8A |

CODE_JP_02CB8D:
    JSL.L AS_BeginAltInterpreter  ;$02CB8D |
    BCS CODE_02CBA9               ;$02CB91 |
    JSL.L CODE_FL_03B968          ;$02CB93 |
    BEQ CODE_02CB9B               ;$02CB97 |
    BPL CODE_02CBAC               ;$02CB99 |

CODE_02CB9B:
    LDA.W #$0006                  ;$02CB9B |
    BCS CODE_02CBAF               ;$02CB9E |
    JSR.W CODE_FN_029977          ;$02CBA0 |
    JSR.W CODE_FN_0299B5          ;$02CBA3 |
    JMP.W CODE_JP_028DA5          ;$02CBA6 |

CODE_02CBA9:
    JMP.W CODE_JP_029ED4          ;$02CBA9 |

CODE_02CBAC:
    LDA.W #$0000                  ;$02CBAC |

CODE_02CBAF:
    JMP.W CODE_JP_029E56          ;$02CBAF |
    LDA.W #$0588                  ;$02CBB2 |
    JSL.L CODE_FL_0581A9          ;$02CBB5 |
    LDA.W #$305F                  ;$02CBB9 |
    LDX.W #$00C4                  ;$02CBBC |
    JSL.L SetScriptPointer        ;$02CBBF |
    LDA.W #$CBC9                  ;$02CBC3 |
    STA.W Obj_TickCallbackAddr,Y  ;$02CBC6 |
    JSL.L AS_BeginAltInterpreter  ;$02CBC9 |
    BCS CODE_02CBDE               ;$02CBCD |
    LDA.W $36FA,Y                 ;$02CBCF |
    PHA                           ;$02CBD2 |
    JSL.L CODE_FL_03BA50          ;$02CBD3 |
    PLA                           ;$02CBD7 |
    STA.W $36FA,Y                 ;$02CBD8 |
    JMP.W CODE_JP_028DA5          ;$02CBDB |

CODE_02CBDE:
    JMP.W CODE_JP_028CB3          ;$02CBDE |
    JSL.L CODE_FL_03C966          ;$02CBE1 |

CODE_JP_02CBE5:
    JMP.W (DATA8_02CBE8,X)        ;$02CBE5 |

DATA8_02CBE8:
    db $F2,$CB,$32,$CC,$85,$CC,$2A,$CD;$02CBE8 |
    db $A9,$CD                    ;$02CBF0 |
    LDA.W #$001E                  ;$02CBF2 |
    STA.W Obj_VAR2,Y              ;$02CBF5 |
    LDA.W #$0000                  ;$02CBF8 |
    STA.W $7509,Y                 ;$02CBFB |
    LDA.W #$323C                  ;$02CBFE |
    LDX.W #$00C4                  ;$02CC01 |
    JSL.L SetScriptPointer        ;$02CC04 |
    LDA.W #$CC0E                  ;$02CC08 |
    STA.W Obj_TickCallbackAddr,Y  ;$02CC0B |
    JSL.L CODE_FL_03D09C          ;$02CC0E |
    BCS CODE_02CC28               ;$02CC12 |
    JSL.L AS_BeginAltInterpreter  ;$02CC14 |
    JSL.L CODE_FL_03BC5D          ;$02CC18 |
    JSL.L CODE_FL_03D085          ;$02CC1C |
    BCS CODE_02CC25               ;$02CC20 |
    JMP.W CODE_JP_028DA5          ;$02CC22 |

CODE_02CC25:
    JMP.W CODE_JP_029E98          ;$02CC25 |

CODE_02CC28:
    JSL.L CODE_FL_03AD32          ;$02CC28 |
    LDX.W #$0002                  ;$02CC2C |
    JMP.W CODE_JP_02CBE5          ;$02CC2F |
    LDA.W #$001E                  ;$02CC32 |
    STA.W Obj_VAR2,Y              ;$02CC35 |
    LDA.W #$FFFF                  ;$02CC38 |
    STA.W $7509,Y                 ;$02CC3B |
    LDA.W #$0000                  ;$02CC3E |
    LDX.W #$868C                  ;$02CC41 |
    JSL.L CODE_FL_03D6D2          ;$02CC44 |
    LDA.W #$05DA                  ;$02CC48 |
    JSL.L CODE_FL_0581A9          ;$02CC4B |
    LDA.W #$32B9                  ;$02CC4F |
    LDX.W #$00C4                  ;$02CC52 |
    JSL.L SetScriptPointer        ;$02CC55 |
    LDA.W #$CC5F                  ;$02CC59 |
    STA.W Obj_TickCallbackAddr,Y  ;$02CC5C |
    JSL.L CODE_FL_03D0EA          ;$02CC5F |
    BCS CODE_02CC74               ;$02CC63 |
    JSL.L AS_BeginAltInterpreter  ;$02CC65 |
    JSL.L CODE_FL_03BC5D          ;$02CC69 |
    JSL.L CODE_FL_03D1B8          ;$02CC6D |
    JMP.W CODE_JP_028DA5          ;$02CC71 |

CODE_02CC74:
    LDX.W #$0050                  ;$02CC74 |
    JSL.L CODE_FL_009AEB          ;$02CC77 |
    JSL.L CODE_FL_03D70D          ;$02CC7B |
    LDX.W #$0000                  ;$02CC7F |
    JMP.W CODE_JP_02CBE5          ;$02CC82 |
    JSL.L CODE_FL_03ACDE          ;$02CC85 |
    LDA.W #$05E4                  ;$02CC89 |
    JSL.L CODE_FL_0581A9          ;$02CC8C |
    LDA.W #$32DE                  ;$02CC90 |
    LDX.W #$00C4                  ;$02CC93 |
    JSL.L SetScriptPointer        ;$02CC96 |
    LDA.W #$CCA0                  ;$02CC9A |
    STA.W Obj_TickCallbackAddr,Y  ;$02CC9D |
    JSL.L AS_BeginAltInterpreter  ;$02CCA0 |
    BCS CODE_02CCDC               ;$02CCA4 |
    TYX                           ;$02CCA6 |
    JSL.L CODE_FL_03A4A4          ;$02CCA7 |
    JSL.L CODE_FL_03B414          ;$02CCAB |
    BCS CODE_02CCB4               ;$02CCAF |
    JMP.W CODE_JP_028DA5          ;$02CCB1 |

CODE_02CCB4:
    LDA.W Obj_VAR2,Y              ;$02CCB4 |
    BEQ CODE_02CCCD               ;$02CCB7 |
    JSL.L CODE_FL_03D70D          ;$02CCB9 |
    LDX.W #$0050                  ;$02CCBD |
    JSL.L CODE_FL_009AEB          ;$02CCC0 |
    LDA.W #$9F66                  ;$02CCC4 |
    STA.W Obj_TickCallbackAddr,Y  ;$02CCC7 |
    JMP.W CODE_JP_028DD9          ;$02CCCA |

CODE_02CCCD:
    LDA.W #$0007                  ;$02CCCD |
    JSL.L PlaySFX                 ;$02CCD0 |
    LDY.B $39                     ;$02CCD4 |
    LDA.W #$0004                  ;$02CCD6 |
    JMP.W CODE_JP_029E56          ;$02CCD9 |

CODE_02CCDC:
    LDA.W $36EA,Y                 ;$02CCDC |
    BNE CODE_02CCE8               ;$02CCDF |
    JSL.L CODE_FL_03BD4F          ;$02CCE1 |
    JMP.W CODE_JP_029ED4          ;$02CCE5 |

CODE_02CCE8:
    JSL.L CODE_FL_03AD1A          ;$02CCE8 |
    LDA.W #$33D5                  ;$02CCEC |
    LDX.W #$00C4                  ;$02CCEF |
    JSL.L SetScriptPointer        ;$02CCF2 |
    LDA.W #$CCFC                  ;$02CCF6 |
    STA.W Obj_TickCallbackAddr,Y  ;$02CCF9 |
    JSL.L AS_BeginAltInterpreter  ;$02CCFC |
    BCS CODE_02CD11               ;$02CD00 |
    JSL.L CODE_FL_03A4A4          ;$02CD02 |
    JSL.L CODE_FL_03B3F0          ;$02CD06 |
    BCS CODE_02CD1B               ;$02CD0A |
    BEQ CODE_02CD14               ;$02CD0C |
    JMP.W CODE_JP_028DA5          ;$02CD0E |

CODE_02CD11:
    JMP.W CODE_JP_029ED4          ;$02CD11 |

CODE_02CD14:
    JSL.L CODE_FL_03BD4F          ;$02CD14 |
    JMP.W CODE_JP_029E98          ;$02CD18 |

CODE_02CD1B:
    LDA.W #$0007                  ;$02CD1B |
    JSL.L PlaySFX                 ;$02CD1E |
    LDY.B $39                     ;$02CD22 |
    LDA.W #$0004                  ;$02CD24 |
    JMP.W CODE_JP_029E56          ;$02CD27 |
    JSL.L CODE_FL_03ACE9          ;$02CD2A |
    JSL.L CODE_FL_03AD5F          ;$02CD2E |
    LDA.W #$0001                  ;$02CD32 |
    STA.W $750D,Y                 ;$02CD35 |
    LDA.W $36FA,Y                 ;$02CD38 |
    STA.W $7509,Y                 ;$02CD3B |
    LDA.W #$0618                  ;$02CD3E |
    JSL.L CODE_FL_0581A9          ;$02CD41 |
    LDA.W #$32DE                  ;$02CD45 |
    LDX.W #$00C4                  ;$02CD48 |
    JSL.L SetScriptPointer        ;$02CD4B |
    LDA.W #$CD55                  ;$02CD4F |
    STA.W Obj_TickCallbackAddr,Y  ;$02CD52 |
    JSL.L AS_BeginAltInterpreter  ;$02CD55 |
    BCS CODE_02CD91               ;$02CD59 |
    TYX                           ;$02CD5B |
    JSL.L CODE_FL_03D067          ;$02CD5C |
    LDX.W #$002C                  ;$02CD60 |
    JSL.L CODE_FL_03B079          ;$02CD63 |
    JSL.L CODE_FL_03A4A4          ;$02CD67 |
    JSL.L CODE_FL_03B414          ;$02CD6B |
    BCS CODE_02CD78               ;$02CD6F |
    JSL.L CODE_FL_03D122          ;$02CD71 |
    JMP.W CODE_JP_028DA5          ;$02CD75 |

CODE_02CD78:
    LDA.W Obj_VAR2,Y              ;$02CD78 |
    BEQ CODE_02CD9A               ;$02CD7B |
    JSL.L CODE_FL_03D70D          ;$02CD7D |
    LDX.W #$0050                  ;$02CD81 |
    JSL.L CODE_FL_009AEB          ;$02CD84 |
    LDA.W #$9F66                  ;$02CD88 |
    STA.W Obj_TickCallbackAddr,Y  ;$02CD8B |
    JMP.W CODE_JP_028DD9          ;$02CD8E |

CODE_02CD91:
    LDA.W #$0000                  ;$02CD91 |
    STA.W $7541,Y                 ;$02CD94 |
    JMP.W CODE_JP_029ED4          ;$02CD97 |

CODE_02CD9A:
    LDA.W #$0007                  ;$02CD9A |
    JSL.L PlaySFX                 ;$02CD9D |
    LDY.B $39                     ;$02CDA1 |
    LDA.W #$0004                  ;$02CDA3 |
    JMP.W CODE_JP_029E56          ;$02CDA6 |
    LDA.W #$003C                  ;$02CDA9 |
    STA.W $7509,Y                 ;$02CDAC |
    LDA.W #$0000                  ;$02CDAF |
    LDX.W #$868C                  ;$02CDB2 |
    JSL.L CODE_FL_03D6D2          ;$02CDB5 |
    LDA.W #$0001                  ;$02CDB9 |
    STA.W $7519,Y                 ;$02CDBC |
    LDA.W #$064C                  ;$02CDBF |
    JSL.L CODE_FL_0581A9          ;$02CDC2 |
    LDA.W #$33DF                  ;$02CDC6 |
    LDX.W #$00C4                  ;$02CDC9 |
    JSL.L SetScriptPointer        ;$02CDCC |
    LDA.W #$CDD6                  ;$02CDD0 |
    STA.W Obj_TickCallbackAddr,Y  ;$02CDD3 |
    JSL.L AS_BeginAltInterpreter  ;$02CDD6 |
    TYX                           ;$02CDDA |
    DEC.W $7509,X                 ;$02CDDB |
    BMI CODE_02CE2E               ;$02CDDE |
    JSL.L CODE_FL_03B950          ;$02CDE0 |
    PHP                           ;$02CDE4 |
    LDA.W $7509,Y                 ;$02CDE5 |
    CMP.W #$002C                  ;$02CDE8 |
    BCC CODE_02CE0C               ;$02CDEB |
    PLP                           ;$02CDED |
    BEQ CODE_02CDFB               ;$02CDEE |
    BPL CODE_02CE38               ;$02CDF0 |
    LDA.W $74C9,Y                 ;$02CDF2 |
    EOR.W #$0006                  ;$02CDF5 |
    STA.W $74C9,Y                 ;$02CDF8 |

CODE_02CDFB:
    BCC CODE_02CE27               ;$02CDFB |
    LDA.W #$FD00                  ;$02CDFD |
    STA.W Obj_YSpeed,Y            ;$02CE00 |
    LDA.W #$CE62                  ;$02CE03 |
    STA.W Obj_TickCallbackAddr,Y  ;$02CE06 |
    JMP.W CODE_JP_028DD9          ;$02CE09 |

CODE_02CE0C:
    PLP                           ;$02CE0C |
    BEQ CODE_02CE11               ;$02CE0D |
    BPL CODE_02CE18               ;$02CE0F |

CODE_02CE11:
    BCC CODE_02CE27               ;$02CE11 |
    LDA.W #$0004                  ;$02CE13 |
    BRA CODE_02CE1B               ;$02CE16 |

CODE_02CE18:
    LDA.W #$0000                  ;$02CE18 |

CODE_02CE1B:
    STA.W $753D,Y                 ;$02CE1B |
    LDA.W #$CE58                  ;$02CE1E |
    STA.W Obj_TickCallbackAddr,Y  ;$02CE21 |
    JMP.W CODE_JP_028DD9          ;$02CE24 |

CODE_02CE27:
    JSL.L CODE_FL_03D194          ;$02CE27 |
    JMP.W CODE_JP_028DA5          ;$02CE2B |

CODE_02CE2E:
    LDX.W #$0050                  ;$02CE2E |
    JSL.L CODE_FL_009AEB          ;$02CE31 |
    JMP.W CODE_JP_029ED4          ;$02CE35 |

CODE_02CE38:
    LDA.W #$0656                  ;$02CE38 |
    JSL.L CODE_FL_0581A9          ;$02CE3B |
    LDA.W #$33FC                  ;$02CE3F |
    LDX.W #$00C4                  ;$02CE42 |
    JSL.L SetScriptPointer        ;$02CE45 |
    LDA.W #$CEA9                  ;$02CE49 |
    STA.W Obj_TickCallbackAddr,Y  ;$02CE4C |
    LDA.W #$0001                  ;$02CE4F |
    STA.W $7519,Y                 ;$02CE52 |
    JMP.W CODE_JP_028DD9          ;$02CE55 |
    LDX.W #$0050                  ;$02CE58 |
    JSL.L CODE_FL_009AEB          ;$02CE5B |
    JMP.W CODE_JP_028824          ;$02CE5F |
    JSL.L AS_BeginAltInterpreter  ;$02CE62 |
    TYX                           ;$02CE66 |
    DEC.W $7509,X                 ;$02CE67 |
    BMI CODE_02CE95               ;$02CE6A |
    LDX.W #$0000                  ;$02CE6C |
    LDY.W #$0004                  ;$02CE6F |
    JSL.L CODE_FL_03ADD1          ;$02CE72 |
    JSL.L CODE_FL_03B414          ;$02CE76 |
    BEQ CODE_02CE83               ;$02CE7A |
    BPL CODE_02CE86               ;$02CE7C |
    LDA.W #$0002                  ;$02CE7E |
    BRA CODE_02CE89               ;$02CE81 |

CODE_02CE83:
    JMP.W CODE_JP_028DA5          ;$02CE83 |

CODE_02CE86:
    LDA.W #$0000                  ;$02CE86 |

CODE_02CE89:
    STA.W $753D,Y                 ;$02CE89 |
    LDA.W #$CE9F                  ;$02CE8C |
    STA.W Obj_TickCallbackAddr,Y  ;$02CE8F |
    JMP.W CODE_JP_028DD9          ;$02CE92 |

CODE_02CE95:
    LDX.W #$0050                  ;$02CE95 |
    JSL.L CODE_FL_009AEB          ;$02CE98 |
    JMP.W CODE_JP_029ED4          ;$02CE9C |
    LDX.W #$0050                  ;$02CE9F |
    JSL.L CODE_FL_009AEB          ;$02CEA2 |
    JMP.W CODE_JP_028824          ;$02CEA6 |
    JSL.L AS_BeginAltInterpreter  ;$02CEA9 |
    BCS CODE_02CEBC               ;$02CEAD |
    JSL.L CODE_FL_03BB62          ;$02CEAF |
    BCS CODE_02CEF2               ;$02CEB3 |
    JSL.L CODE_FL_03D15D          ;$02CEB5 |
    JMP.W CODE_JP_028DA5          ;$02CEB9 |

CODE_02CEBC:
    LDA.W $36EA,Y                 ;$02CEBC |
    BNE CODE_02CECB               ;$02CEBF |
    LDX.W #$0050                  ;$02CEC1 |
    JSL.L CODE_FL_009AEB          ;$02CEC4 |
    JMP.W CODE_JP_029ED4          ;$02CEC8 |

CODE_02CECB:
    LDA.W #$341D                  ;$02CECB |
    LDX.W #$00C4                  ;$02CECE |
    JSL.L SetScriptPointer        ;$02CED1 |
    LDA.W #$CEDB                  ;$02CED5 |
    STA.W Obj_TickCallbackAddr,Y  ;$02CED8 |
    JSL.L AS_BeginAltInterpreter  ;$02CEDB |
    BCS CODE_02CEEC               ;$02CEDF |
    JSL.L CODE_FL_03B934          ;$02CEE1 |
    BCS CODE_02CEF2               ;$02CEE5 |
    BEQ CODE_02CEEF               ;$02CEE7 |
    JMP.W CODE_JP_028DA5          ;$02CEE9 |

CODE_02CEEC:
    JMP.W CODE_JP_029ED4          ;$02CEEC |

CODE_02CEEF:
    JMP.W CODE_JP_029E98          ;$02CEEF |

CODE_02CEF2:
    LDA.W #$0004                  ;$02CEF2 |
    STA.W $753D,Y                 ;$02CEF5 |
    LDA.W #$CF0C                  ;$02CEF8 |
    STA.W Obj_TickCallbackAddr,Y  ;$02CEFB |
    LDX.W #$0050                  ;$02CEFE |
    JSL.L CODE_FL_009AEB          ;$02CF01 |
    JSL.L CODE_FL_03BD4F          ;$02CF05 |
    JMP.W CODE_JP_028DD9          ;$02CF09 |
    LDX.W #$0050                  ;$02CF0C |
    JSL.L CODE_FL_009AEB          ;$02CF0F |
    JMP.W CODE_JP_028824          ;$02CF13 |
    LDA.W #$0025                  ;$02CF16 |
    JSL.L PlaySFX                 ;$02CF19 |
    LDY.B $39                     ;$02CF1D |
    JSL.L CODE_FL_03C997          ;$02CF1F |
    STA.W $7509,Y                 ;$02CF23 |
    PHX                           ;$02CF26 |
    JSL.L CODE_FL_03D98E          ;$02CF27 |
    LDA.W #$0001                  ;$02CF2B |
    STA.W $7441,Y                 ;$02CF2E |
    STA.W $7455,Y                 ;$02CF31 |
    LDA.W #$0000                  ;$02CF34 |
    STA.W Obj_VAR4,Y              ;$02CF37 |
    PLX                           ;$02CF3A |
    JMP.W (DATA8_02CF3E,X)        ;$02CF3B |

DATA8_02CF3E:
    db $42,$CF,$2D,$D0            ;$02CF3E |
    LDA.W $36EA,Y                 ;$02CF42 |
    STA.W Obj_VAR4,Y              ;$02CF45 |
    LDA.W #$3834                  ;$02CF48 |
    LDX.W #$00C4                  ;$02CF4B |
    JSL.L SetScriptPointer        ;$02CF4E |
    JSL.L CODE_FL_03ACDE          ;$02CF52 |
    LDA.W #$CF5C                  ;$02CF56 |
    STA.W Obj_TickCallbackAddr,Y  ;$02CF59 |
    LDA.W $34C9,Y                 ;$02CF5C |
    CLC                           ;$02CF5F |
    ADC.W $750D,Y                 ;$02CF60 |
    STA.W $750D,Y                 ;$02CF63 |
    JSL.L AS_BeginAltInterpreter  ;$02CF66 |
    LDA.W Obj_VAR2,Y              ;$02CF6A |
    BEQ CODE_02CF7F               ;$02CF6D |
    LDX.W $7509,Y                 ;$02CF6F |
    LDA.L DATA8_02D0C4,X          ;$02CF72 |
    TAX                           ;$02CF76 |
    JSL.L CODE_FL_039590          ;$02CF77 |
    JSL.L CODE_FL_03D28D          ;$02CF7B |

CODE_02CF7F:
    JSL.L CODE_FL_03A4A4          ;$02CF7F |
    JSL.L CODE_FL_03B414          ;$02CF83 |
    BEQ CODE_02CF8B               ;$02CF87 |
    BPL CODE_02CF9D               ;$02CF89 |

CODE_02CF8B:
    JSL.L CODE_FL_03D27B          ;$02CF8B |
    BCS CODE_02CF94               ;$02CF8F |
    JMP.W CODE_JP_028DA5          ;$02CF91 |

CODE_02CF94:
    LDA.W #$D09A                  ;$02CF94 |
    STA.W Obj_TickCallbackAddr,Y  ;$02CF97 |
    JMP.W CODE_JP_028DD9          ;$02CF9A |

CODE_02CF9D:
    LDA.W #$3899                  ;$02CF9D |
    LDX.W #$00C4                  ;$02CFA0 |
    JSL.L SetScriptPointer        ;$02CFA3 |
    JSL.L CODE_FL_058151          ;$02CFA7 |
    LDA.W #$0007                  ;$02CFAB |
    JSL.L PlaySFX                 ;$02CFAE |
    LDY.B $39                     ;$02CFB2 |
    LDA.W #$CFBA                  ;$02CFB4 |
    STA.W Obj_TickCallbackAddr,Y  ;$02CFB7 |
    JSL.L AS_BeginAltInterpreter  ;$02CFBA |
    JSL.L CODE_FL_03D28D          ;$02CFBE |
    LDX.W $7509,Y                 ;$02CFC2 |
    LDA.L DATA8_02D0C4,X          ;$02CFC5 |
    TAX                           ;$02CFC9 |
    JSL.L CODE_FL_039590          ;$02CFCA |
    JSL.L CODE_FL_03D1E1          ;$02CFCE |
    LDX.W #$0008                  ;$02CFD2 |
    LDY.W #$0000                  ;$02CFD5 |
    JSL.L CODE_FL_03AD9E          ;$02CFD8 |
    LDA.W $36EA,Y                 ;$02CFDC |
    PHA                           ;$02CFDF |
    BEQ CODE_02CFE8               ;$02CFE0 |
    JSL.L CODE_FL_03B3F0          ;$02CFE2 |
    BRA CODE_02CFEC               ;$02CFE6 |

CODE_02CFE8:
    JSL.L CODE_FL_03B6DA          ;$02CFE8 |

CODE_02CFEC:
    PLA                           ;$02CFEC |
    CMP.W $36EA,Y                 ;$02CFED |
    BEQ CODE_02D000               ;$02CFF0 |
    CMP.W #$0000                  ;$02CFF2 |
    BNE CODE_02D000               ;$02CFF5 |
    LDA.W #$0007                  ;$02CFF7 |
    JSL.L PlaySFX                 ;$02CFFA |
    LDY.B $39                     ;$02CFFE |

CODE_02D000:
    JSL.L CODE_FL_03D27B          ;$02D000 |
    BCS CODE_02D009               ;$02D004 |
    JMP.W CODE_JP_028DA5          ;$02D006 |

CODE_02D009:
    LDA.W #$D09A                  ;$02D009 |
    STA.W Obj_TickCallbackAddr,Y  ;$02D00C |
    JMP.W CODE_JP_028DD9          ;$02D00F |
    JSL.L AS_ReadByte_L           ;$02D012 |
    TAX                           ;$02D016 |
    LDA.L DATA8_02D027,X          ;$02D017 |
    LDX.W $7509,Y                 ;$02D01B |
    CLC                           ;$02D01E |
    ADC.L DATA8_02D0C4,X          ;$02D01F |
    STA.W Obj_Pose,Y              ;$02D023 |
    RTL                           ;$02D026 |

DATA8_02D027:
    db $00,$00,$02,$00,$03,$00    ;$02D027 |
    LDA.W #$0001                  ;$02D02D |
    STA.W Obj_VAR2,Y              ;$02D030 |
    LDA.W #$0000                  ;$02D033 |
    STA.W $35E3,Y                 ;$02D036 |
    LDA.W #$067E                  ;$02D039 |
    JSL.L CODE_FL_0581A9          ;$02D03C |
    LDA.W #$D046                  ;$02D040 |
    STA.W Obj_TickCallbackAddr,Y  ;$02D043 |
    LDA.W $34C9,Y                 ;$02D046 |
    CLC                           ;$02D049 |
    ADC.W $750D,Y                 ;$02D04A |
    STA.W $750D,Y                 ;$02D04D |
    LDX.W $7509,Y                 ;$02D050 |
    LDA.L DATA8_02D0C4,X          ;$02D053 |
    TAX                           ;$02D057 |
    JSL.L CODE_FL_039590          ;$02D058 |
    LDA.W $74C9,Y                 ;$02D05C |
    BNE CODE_02D065               ;$02D05F |
    JSL.L CODE_FL_03D1E1          ;$02D061 |

CODE_02D065:
    LDX.W #$0008                  ;$02D065 |
    LDY.W #$0004                  ;$02D068 |
    JSL.L CODE_FL_03ADD1          ;$02D06B |
    JSL.L CODE_FL_03B3F0          ;$02D06F |
    BEQ CODE_02D07E               ;$02D073 |
    JSL.L CODE_FL_03D27B          ;$02D075 |
    BCS CODE_02D091               ;$02D079 |
    JMP.W CODE_JP_028DA5          ;$02D07B |

CODE_02D07E:
    LDA.W #$CF52                  ;$02D07E |
    STA.W Obj_TickCallbackAddr,Y  ;$02D081 |
    LDA.W #$3886                  ;$02D084 |
    LDX.W #$00C4                  ;$02D087 |
    JSL.L SetScriptPointer        ;$02D08A |
    JMP.W CODE_JP_028DD9          ;$02D08E |

CODE_02D091:
    LDA.W #$D09A                  ;$02D091 |
    STA.W Obj_TickCallbackAddr,Y  ;$02D094 |
    JMP.W CODE_JP_028DD9          ;$02D097 |
    LDA.W #$0046                  ;$02D09A |
    LDX.W #$0000                  ;$02D09D |
    JSL.L CODE_FL_03D687          ;$02D0A0 |
    LDA.W #$38E9                  ;$02D0A4 |
    LDX.W #$00C4                  ;$02D0A7 |
    JSL.L SetScriptPointer        ;$02D0AA |
    LDA.W #$D0B4                  ;$02D0AE |
    STA.W Obj_TickCallbackAddr,Y  ;$02D0B1 |
    JSL.L AS_BeginAltInterpreter  ;$02D0B4 |
    BCS CODE_02D0C1               ;$02D0B8 |
    JSL.L CODE_FL_03BA6C          ;$02D0BA |
    JMP.W CODE_JP_028DA5          ;$02D0BE |

CODE_02D0C1:
    JMP.W CODE_JP_029ED4          ;$02D0C1 |

DATA8_02D0C4:
    db $64,$01,$6A,$01,$70,$01,$76,$01;$02D0C4 |
    db $7C,$01,$82,$01,$88,$01    ;$02D0CC |
    JSL.L CODE_FL_03C9DD          ;$02D0D2 |

CODE_JP_02D0D6:
    JMP.W (DATA8_02D0D9,X)        ;$02D0D6 |

DATA8_02D0D9:
    db $FF,$D1,$E3,$D0,$58,$D1,$9C,$D1;$02D0D9 |
    db $78,$D2                    ;$02D0E1 |
    TYX                           ;$02D0E3 |
    STZ.W $7509,X                 ;$02D0E4 |
    STZ.W $750D,X                 ;$02D0E7 |
    JSL.L CODE_FL_03AD1A          ;$02D0EA |
    LDX.W #$006E                  ;$02D0EE |
    JSL.L CODE_FL_009AEB          ;$02D0F1 |
    LDA.W #$01AA                  ;$02D0F5 |
    STA.W Obj_Pose,Y              ;$02D0F8 |
    LDA.W #$D101                  ;$02D0FB |
    STA.W Obj_TickCallbackAddr,Y  ;$02D0FE |
    JSL.L CODE_FL_03AC54          ;$02D101 |
    JSL.L CODE_FL_03BA6C          ;$02D105 |
    JSL.L CODE_FL_02D405          ;$02D109 |
    BCS CODE_02D112               ;$02D10D |
    JMP.W CODE_JP_028DA5          ;$02D10F |

CODE_02D112:
    LDA.W #$D140                  ;$02D112 |
    STA.W Obj_TickCallbackAddr,Y  ;$02D115 |
    LDA.W #$36D6                  ;$02D118 |
    LDX.W #$00C4                  ;$02D11B |
    JSL.L SetScriptPointer        ;$02D11E |
    LDA.W #$0004                  ;$02D122 |
    STA.W $7515,Y                 ;$02D125 |
    LDA.W $750D,Y                 ;$02D128 |
    STA.W $7519,Y                 ;$02D12B |
    LDA.W #$FFFF                  ;$02D12E |
    STA.W $750D,Y                 ;$02D131 |
    LDA.W #$003D                  ;$02D134 |
    JSL.L PlaySFX                 ;$02D137 |
    LDY.B $39                     ;$02D13B |
    JMP.W CODE_JP_028DD9          ;$02D13D |
    JSL.L AS_BeginAltInterpreter  ;$02D140 |
    BCS CODE_02D155               ;$02D144 |
    JSL.L CODE_FL_03BA6C          ;$02D146 |
    LDA.W Obj_VAR4,Y              ;$02D14A |
    BEQ CODE_02D152               ;$02D14D |
    JMP.W CODE_JP_029EFA          ;$02D14F |

CODE_02D152:
    JMP.W CODE_JP_028DA5          ;$02D152 |

CODE_02D155:
    JMP.W CODE_JP_029ED4          ;$02D155 |
    TYX                           ;$02D158 |
    STZ.W $7509,X                 ;$02D159 |
    STZ.W $750D,X                 ;$02D15C |
    LDA.W #$0006                  ;$02D15F |
    STA.W $7515,Y                 ;$02D162 |
    JSL.L CODE_FL_03AD1A          ;$02D165 |
    LDA.W #$003D                  ;$02D169 |
    JSL.L PlaySFX                 ;$02D16C |
    LDY.B $39                     ;$02D170 |
    LDA.W #$36E8                  ;$02D172 |
    LDX.W #$00C4                  ;$02D175 |
    JSL.L SetScriptPointer        ;$02D178 |
    LDA.W #$D182                  ;$02D17C |
    STA.W Obj_TickCallbackAddr,Y  ;$02D17F |
    JSL.L AS_BeginAltInterpreter  ;$02D182 |
    BCS CODE_02D199               ;$02D186 |
    LDX.W #$0008                  ;$02D188 |
    LDY.W #$0004                  ;$02D18B |
    JSL.L CODE_FL_03ADD1          ;$02D18E |
    JSL.L CODE_FL_03B3D8          ;$02D192 |
    JMP.W CODE_JP_028DA5          ;$02D196 |

CODE_02D199:
    JMP.W CODE_JP_029ED4          ;$02D199 |
    LDA.W #$0001                  ;$02D19C |
    STA.W $7449,Y                 ;$02D19F |
    LDA.W #$0000                  ;$02D1A2 |
    STA.W $35E3,Y                 ;$02D1A5 |
    LDA.W #$0000                  ;$02D1A8 |
    LDX.W #$88D0                  ;$02D1AB |
    JSL.L CODE_FL_03D6A0          ;$02D1AE |
    JSL.L CODE_FL_03ACE9          ;$02D1B2 |
    LDA.W #$3700                  ;$02D1B6 |
    LDX.W #$00C4                  ;$02D1B9 |
    JSL.L SetScriptPointer        ;$02D1BC |
    LDA.W #$D1C6                  ;$02D1C0 |
    STA.W Obj_TickCallbackAddr,Y  ;$02D1C3 |
    LDA.W $36EA,Y                 ;$02D1C6 |
    BEQ CODE_02D1F9               ;$02D1C9 |
    JSL.L AS_BeginAltInterpreter  ;$02D1CB |
    BCS CODE_02D1F9               ;$02D1CF |
    JSL.L CODE_FL_03BA6C          ;$02D1D1 |
    BEQ CODE_02D1FC               ;$02D1D5 |
    LDA.W Obj_VAR4,Y              ;$02D1D7 |
    BEQ CODE_02D1E8               ;$02D1DA |
    JSR.W CODE_FN_029846          ;$02D1DC |
    JSR.W CODE_FN_02991A          ;$02D1DF |
    JSR.W CODE_FN_029939          ;$02D1E2 |
    JSR.W CODE_FN_029816          ;$02D1E5 |

CODE_02D1E8:
    LDA.W $368E,Y                 ;$02D1E8 |
    AND.W P2_CurrentXDirectionalInput,Y;$02D1EB |
    BEQ CODE_02D1F6               ;$02D1EE |
    LDA.W #$823C                  ;$02D1F0 |
    JMP.W CODE_JP_029655          ;$02D1F3 |

CODE_02D1F6:
    JMP.W CODE_JP_028DA5          ;$02D1F6 |

CODE_02D1F9:
    JMP.W CODE_JP_029ED4          ;$02D1F9 |

CODE_02D1FC:
    JMP.W CODE_JP_029E98          ;$02D1FC |
    TYX                           ;$02D1FF |
    STZ.W $7515,X                 ;$02D200 |
    STZ.W $7519,X                 ;$02D203 |
    LDA.W #$0001                  ;$02D206 |
    STA.W $7449,Y                 ;$02D209 |
    LDA.W #$0026                  ;$02D20C |
    JSL.L CODE_FL_03987F          ;$02D20F |
    BCC CODE_02D221               ;$02D213 |
    LDA.W #$372D                  ;$02D215 |
    LDX.W #$00C4                  ;$02D218 |
    JSL.L SetScriptPointer        ;$02D21B |
    BRA CODE_02D22B               ;$02D21F |

CODE_02D221:
    LDA.W #$3715                  ;$02D221 |
    LDX.W #$00C4                  ;$02D224 |
    JSL.L SetScriptPointer        ;$02D227 |

CODE_02D22B:
    LDA.W #$D231                  ;$02D22B |
    STA.W Obj_TickCallbackAddr,Y  ;$02D22E |
    JSL.L AS_BeginAltInterpreter  ;$02D231 |
    BCS CODE_02D264               ;$02D235 |
    JSL.L CODE_FL_058413          ;$02D237 |
    BCC CODE_02D254               ;$02D23B |
    LDA.W #$0008                  ;$02D23D |
    STA.W $7515,Y                 ;$02D240 |
    TXA                           ;$02D243 |
    STA.W $7519,Y                 ;$02D244 |
    LDA.W #$0007                  ;$02D247 |
    JSL.L CODE_FL_03CC3D          ;$02D24A |
    LDX.W #$0006                  ;$02D24E |
    JMP.W CODE_JP_02D0D6          ;$02D251 |

CODE_02D254:
    JSL.L CODE_FL_03BA6C          ;$02D254 |
    LDA.W Obj_VAR2,Y              ;$02D258 |
    BEQ CODE_02D261               ;$02D25B |
    JSL.L CODE_FL_05843C          ;$02D25D |

CODE_02D261:
    JMP.W CODE_JP_028DA5          ;$02D261 |

CODE_02D264:
    LDA.W Obj_VAR3,Y              ;$02D264 |
    BEQ CODE_02D275               ;$02D267 |
    LDA.W #$0001                  ;$02D269 |
    STA.W $7509,Y                 ;$02D26C |
    LDA.W #$0002                  ;$02D26F |
    STA.W $7515,Y                 ;$02D272 |

CODE_02D275:
    JMP.W CODE_JP_029ED4          ;$02D275 |
    LDA.W #$0001                  ;$02D278 |
    STA.W $7441,Y                 ;$02D27B |
    STA.W $7449,Y                 ;$02D27E |
    TYX                           ;$02D281 |
    STZ.W $7515,X                 ;$02D282 |
    STZ.W $7519,X                 ;$02D285 |
    LDA.W #$373E                  ;$02D288 |
    LDX.W #$00C4                  ;$02D28B |
    JSL.L SetScriptPointer        ;$02D28E |
    LDA.W #$D298                  ;$02D292 |
    STA.W Obj_TickCallbackAddr,Y  ;$02D295 |
    JSL.L AS_BeginAltInterpreter  ;$02D298 |
    BCS CODE_02D2A5               ;$02D29C |
    JSL.L CODE_FL_03BA6C          ;$02D29E |
    JMP.W CODE_JP_028DA5          ;$02D2A2 |

CODE_02D2A5:
    LDA.W #$0000                  ;$02D2A5 |
    STA.W $7509,Y                 ;$02D2A8 |
    LDA.W #$0010                  ;$02D2AB |
    STA.W $7515,Y                 ;$02D2AE |
    JMP.W CODE_JP_029ED4          ;$02D2B1 |

CODE_JP_02D2B4:
    LDX.W #$0000                  ;$02D2B4 |
    JSL.L CODE_FL_038DBA          ;$02D2B7 |
    LDA.W #$D2C1                  ;$02D2BB |
    STA.W Obj_TickCallbackAddr,Y  ;$02D2BE |
    LDA.W $7509,Y                 ;$02D2C1 |
    BNE CODE_02D2C9               ;$02D2C4 |
    JMP.W CODE_JP_0280AE          ;$02D2C6 |

CODE_02D2C9:
    LDA.W #$019B                  ;$02D2C9 |
    STA.W Obj_Pose,Y              ;$02D2CC |
    JSR.W CODE_FN_0297A3          ;$02D2CF |
    BNE CODE_02D2DB               ;$02D2D2 |
    LDX.W #$01A4                  ;$02D2D4 |
    JSL.L CODE_FL_039590          ;$02D2D7 |

CODE_02D2DB:
    LDX.W #$0000                  ;$02D2DB |
    LDY.W #$0004                  ;$02D2DE |
    JSL.L CODE_FL_03ADD1          ;$02D2E1 |
    JSL.L CODE_FL_03B506          ;$02D2E5 |
    JSR.W CODE_FN_029846          ;$02D2E9 |
    JSR.W CODE_FN_029939          ;$02D2EC |
    JSR.W CODE_FN_02965C          ;$02D2EF |
    JMP.W CODE_JP_028DA5          ;$02D2F2 |

CODE_JP_02D2F5:
    LDX.W #$0002                  ;$02D2F5 |
    JSL.L CODE_FL_038DBA          ;$02D2F8 |
    LDA.W #$0001                  ;$02D2FC |
    STA.W $74CD,Y                 ;$02D2FF |
    LDA.W #$D308                  ;$02D302 |
    STA.W Obj_TickCallbackAddr,Y  ;$02D305 |
    LDA.W $7509,Y                 ;$02D308 |
    BNE CODE_02D310               ;$02D30B |
    JMP.W CODE_JP_02818B          ;$02D30D |

CODE_02D310:
    LDX.W #$0776                  ;$02D310 |
    JSL.L CODE_FL_03960B          ;$02D313 |
    JSR.W CODE_FN_0297A3          ;$02D317 |
    BEQ CODE_02D322               ;$02D31A |
    LDA.W #$019A                  ;$02D31C |
    STA.W Obj_Pose,Y              ;$02D31F |

CODE_02D322:
    LDX.W #$0002                  ;$02D322 |
    LDY.W #$0004                  ;$02D325 |
    JSL.L CODE_FL_03ADD1          ;$02D328 |
    JSL.L CODE_FL_03B556          ;$02D32C |
    JSR.W CODE_FN_029846          ;$02D330 |
    JSR.W CODE_FN_029939          ;$02D333 |
    JSR.W CODE_FN_0296AF          ;$02D336 |
    JMP.W CODE_JP_028DA5          ;$02D339 |

CODE_JP_02D33C:
    LDX.W #$0004                  ;$02D33C |
    JSL.L CODE_FL_038DBA          ;$02D33F |
    LDA.W #$0001                  ;$02D343 |
    STA.W $74CD,Y                 ;$02D346 |
    LDA.W #$D34F                  ;$02D349 |
    STA.W Obj_TickCallbackAddr,Y  ;$02D34C |
    LDA.W $7509,Y                 ;$02D34F |
    BNE CODE_02D357               ;$02D352 |
    JMP.W CODE_JP_02823C          ;$02D354 |

CODE_02D357:
    JSR.W CODE_FN_0297A3          ;$02D357 |
    LDX.W #$0784                  ;$02D35A |
    JSL.L CODE_FL_03960B          ;$02D35D |
    LDX.W #$0004                  ;$02D361 |
    LDY.W #$0004                  ;$02D364 |
    JSL.L CODE_FL_03ADD1          ;$02D367 |
    JSL.L CODE_FL_03B5A4          ;$02D36B |
    JSR.W CODE_FN_029846          ;$02D36F |
    JSR.W CODE_FN_029939          ;$02D372 |
    JSR.W CODE_FN_0296F2          ;$02D375 |
    JSL.L CODE_FL_03BF7E          ;$02D378 |
    JMP.W CODE_JP_028DA5          ;$02D37C |

CODE_JP_02D37F:
    LDX.W #$0006                  ;$02D37F |
    JSL.L CODE_FL_038DBA          ;$02D382 |
    LDA.W #$006C                  ;$02D386 |
    STA.W Obj_Pose,Y              ;$02D389 |
    LDA.W #$D392                  ;$02D38C |
    STA.W Obj_TickCallbackAddr,Y  ;$02D38F |
    LDA.W $7509,Y                 ;$02D392 |
    BNE CODE_02D39A               ;$02D395 |
    JMP.W CODE_JP_028347          ;$02D397 |

CODE_02D39A:
    LDX.W #$0006                  ;$02D39A |
    LDY.W #$0004                  ;$02D39D |
    JSL.L CODE_FL_03ADD1          ;$02D3A0 |
    JSL.L CODE_FL_03B3F0          ;$02D3A4 |
    JSR.W CODE_FN_029846          ;$02D3A8 |
    JSR.W CODE_FN_029939          ;$02D3AB |
    JSR.W CODE_FN_029722          ;$02D3AE |
    JMP.W CODE_JP_028DA5          ;$02D3B1 |

CODE_JP_02D3B4:
    LDX.W #$000E                  ;$02D3B4 |
    JSL.L CODE_FL_038DBA          ;$02D3B7 |
    JMP.W CODE_JP_02D3CF          ;$02D3BB |

CODE_JP_02D3BE:
    LDX.W #$0010                  ;$02D3BE |
    JSL.L CODE_FL_038DBA          ;$02D3C1 |
    JMP.W CODE_JP_02D3CF          ;$02D3C5 |

CODE_JP_02D3C8:
    LDX.W #$0012                  ;$02D3C8 |
    JSL.L CODE_FL_038DBA          ;$02D3CB |

CODE_JP_02D3CF:
    LDA.W #$D3D5                  ;$02D3CF |
    STA.W Obj_TickCallbackAddr,Y  ;$02D3D2 |
    LDA.W $7509,Y                 ;$02D3D5 |
    BNE CODE_02D3DD               ;$02D3D8 |
    JMP.W CODE_JP_02865E          ;$02D3DA |

CODE_02D3DD:
    LDX.W #$0784                  ;$02D3DD |
    JSL.L CODE_FL_03960B          ;$02D3E0 |
    JSR.W CODE_FN_0297A3          ;$02D3E4 |
    LDX.W #$000A                  ;$02D3E7 |
    LDY.W #$0004                  ;$02D3EA |
    JSL.L CODE_FL_03ADE4          ;$02D3ED |
    JSL.L CODE_FL_03B6AB          ;$02D3F1 |
    BEQ CODE_02D3F9               ;$02D3F5 |
    BPL CODE_02D402               ;$02D3F7 |

CODE_02D3F9:
    JSR.W CODE_FN_029846          ;$02D3F9 |
    JSR.W CODE_FN_029977          ;$02D3FC |
    JMP.W CODE_JP_028DA5          ;$02D3FF |

CODE_02D402:
    JMP.W CODE_JP_029ED4          ;$02D402 |

CODE_FL_02D405:
    TYX                           ;$02D405 |
    INC.W $750D,X                 ;$02D406 |
    LDA.W $368E,Y                 ;$02D409 |
    AND.W ButtonMap_P2Shield,Y    ;$02D40C |
    CLC                           ;$02D40F |
    BNE CODE_02D413               ;$02D410 |
    SEC                           ;$02D412 |

CODE_02D413:
    RTL                           ;$02D413 |
    JSL.L CODE_FL_03CA00          ;$02D414 |
    LDA.W #$0000                  ;$02D418 |
    STA.W $7509,Y                 ;$02D41B |
    JMP.W (DATA8_02D421,X)        ;$02D41E |

DATA8_02D421:
    db $2B,$D4,$64,$D4,$9D,$D4,$CF,$D4;$02D421 |
    db $01,$D5                    ;$02D429 |
    LDA.W #$0688                  ;$02D42B |
    JSL.L CODE_FL_0581A9          ;$02D42E |
    LDA.W #$3A3B                  ;$02D432 |
    LDX.W #$00C4                  ;$02D435 |
    JSL.L SetScriptPointer        ;$02D438 |
    LDA.W #$D442                  ;$02D43C |
    STA.W Obj_TickCallbackAddr,Y  ;$02D43F |
    JSL.L AS_BeginAltInterpreter  ;$02D442 |
    BCS CODE_02D461               ;$02D446 |
    LDX.W #$0008                  ;$02D448 |
    LDY.W #$0004                  ;$02D44B |
    JSL.L CODE_FL_03ADE4          ;$02D44E |
    JSL.L CODE_FL_03BC77          ;$02D452 |
    LDA.W Obj_VAR4,Y              ;$02D456 |
    BEQ CODE_02D45E               ;$02D459 |
    JMP.W CODE_JP_029EFA          ;$02D45B |

CODE_02D45E:
    JMP.W CODE_JP_028DA5          ;$02D45E |

CODE_02D461:
    JMP.W CODE_JP_029ED4          ;$02D461 |
    LDA.W #$069E                  ;$02D464 |
    JSL.L CODE_FL_0581A9          ;$02D467 |
    LDA.W #$3A56                  ;$02D46B |
    LDX.W #$00C4                  ;$02D46E |
    JSL.L SetScriptPointer        ;$02D471 |
    LDA.W #$D47B                  ;$02D475 |
    STA.W Obj_TickCallbackAddr,Y  ;$02D478 |
    JSL.L AS_BeginAltInterpreter  ;$02D47B |
    BCS CODE_02D49A               ;$02D47F |
    LDX.W #$0008                  ;$02D481 |
    LDY.W #$0004                  ;$02D484 |
    JSL.L CODE_FL_03ADE4          ;$02D487 |
    JSL.L CODE_FL_03BC77          ;$02D48B |
    LDA.W Obj_VAR4,Y              ;$02D48F |
    BEQ CODE_02D497               ;$02D492 |
    JMP.W CODE_JP_029EFA          ;$02D494 |

CODE_02D497:
    JMP.W CODE_JP_028DA5          ;$02D497 |

CODE_02D49A:
    JMP.W CODE_JP_029ED4          ;$02D49A |
    LDA.W #$3A71                  ;$02D49D |
    LDX.W #$00C4                  ;$02D4A0 |
    JSL.L SetScriptPointer        ;$02D4A3 |
    LDA.W #$D4AD                  ;$02D4A7 |
    STA.W Obj_TickCallbackAddr,Y  ;$02D4AA |
    JSL.L AS_BeginAltInterpreter  ;$02D4AD |
    BCS CODE_02D4CC               ;$02D4B1 |
    LDX.W #$0008                  ;$02D4B3 |
    LDY.W #$0004                  ;$02D4B6 |
    JSL.L CODE_FL_03ADE4          ;$02D4B9 |
    JSL.L CODE_FL_03BC77          ;$02D4BD |
    LDA.W Obj_VAR4,Y              ;$02D4C1 |
    BEQ CODE_02D4C9               ;$02D4C4 |
    JMP.W CODE_JP_029EFA          ;$02D4C6 |

CODE_02D4C9:
    JMP.W CODE_JP_028DA5          ;$02D4C9 |

CODE_02D4CC:
    JMP.W CODE_JP_029ED4          ;$02D4CC |
    LDA.W #$3A97                  ;$02D4CF |
    LDX.W #$00C4                  ;$02D4D2 |
    JSL.L SetScriptPointer        ;$02D4D5 |
    LDA.W #$D4DF                  ;$02D4D9 |
    STA.W Obj_TickCallbackAddr,Y  ;$02D4DC |
    JSL.L AS_BeginAltInterpreter  ;$02D4DF |
    BCS CODE_02D4FE               ;$02D4E3 |
    LDX.W #$0008                  ;$02D4E5 |
    LDY.W #$0004                  ;$02D4E8 |
    JSL.L CODE_FL_03ADE4          ;$02D4EB |
    JSL.L CODE_FL_03BC77          ;$02D4EF |
    LDA.W Obj_VAR4,Y              ;$02D4F3 |
    BEQ CODE_02D4FB               ;$02D4F6 |
    JMP.W CODE_JP_029EFA          ;$02D4F8 |

CODE_02D4FB:
    JMP.W CODE_JP_028DA5          ;$02D4FB |

CODE_02D4FE:
    JMP.W CODE_JP_029ED4          ;$02D4FE |
    LDA.W #$3ABD                  ;$02D501 |
    LDX.W #$00C4                  ;$02D504 |
    JSL.L SetScriptPointer        ;$02D507 |
    LDA.W #$D511                  ;$02D50B |
    STA.W Obj_TickCallbackAddr,Y  ;$02D50E |
    JSL.L AS_BeginAltInterpreter  ;$02D511 |
    BCS CODE_02D530               ;$02D515 |
    LDX.W #$0008                  ;$02D517 |
    LDY.W #$0004                  ;$02D51A |
    JSL.L CODE_FL_03ADE4          ;$02D51D |
    JSL.L CODE_FL_03BC77          ;$02D521 |
    LDA.W Obj_VAR4,Y              ;$02D525 |
    BEQ CODE_02D52D               ;$02D528 |
    JMP.W CODE_JP_029EFA          ;$02D52A |

CODE_02D52D:
    JMP.W CODE_JP_028DA5          ;$02D52D |

CODE_02D530:
    JMP.W CODE_JP_029ED4          ;$02D530 |

CODE_FL_02D533:
    LDA.W AbilityTable,Y          ;$02D533 |
    CMP.W #$000C                  ;$02D536 |
    CLC                           ;$02D539 |
    BNE CODE_02D556               ;$02D53A |
    LDA.W $7509,Y                 ;$02D53C |
    CMP.W #$0010                  ;$02D53F |
    BCC CODE_02D556               ;$02D542 |
    LDA.W #$01B6                  ;$02D544 |
    STA.W Obj_Pose,Y              ;$02D547 |
    JSR.W CODE_FN_0297B3          ;$02D54A |
    BCC CODE_02D555               ;$02D54D |
    LDA.W #$004E                  ;$02D54F |
    STA.W Obj_Pose,Y              ;$02D552 |

CODE_02D555:
    SEC                           ;$02D555 |

CODE_02D556:
    RTL                           ;$02D556 |
    LDA.W #$0001                  ;$02D557 |
    STA.W $754D,Y                 ;$02D55A |
    LDA.W #$0002                  ;$02D55D |
    LDX.W $7495,Y                 ;$02D560 |
    CPX.W #$0004                  ;$02D563 |
    BNE CODE_02D569               ;$02D566 |
    DEC A                         ;$02D568 |

CODE_02D569:
    STA.W Obj_VAR3,Y              ;$02D569 |
    LDA.W #$0000                  ;$02D56C |
    STA.W $7451,Y                 ;$02D56F |
    LDA.W #$000E                  ;$02D572 |
    STA.W $35E3,Y                 ;$02D575 |
    LDA.W #$0100                  ;$02D578 |
    STA.W $37A2,Y                 ;$02D57B |
    JSL.L CODE_FL_03ACA8          ;$02D57E |
    LDA.W #$3BFD                  ;$02D582 |
    LDX.W #$00C4                  ;$02D585 |
    JSL.L SetScriptPointer        ;$02D588 |
    LDA.W #$D592                  ;$02D58C |
    STA.W Obj_TickCallbackAddr,Y  ;$02D58F |
    JSL.L AS_BeginAltInterpreter  ;$02D592 |
    BCS CODE_02D5AE               ;$02D596 |
    LDX.W #$0004                  ;$02D598 |
    JSL.L CODE_FL_03B067          ;$02D59B |
    JSL.L CODE_FL_03A4A4          ;$02D59F |
    JSL.L CODE_FL_03BCB6          ;$02D5A3 |
    JSL.L CODE_FL_02D965          ;$02D5A7 |
    JMP.W CODE_JP_028DA5          ;$02D5AB |

CODE_02D5AE:
    JMP.W CODE_JP_02D5B1          ;$02D5AE |

CODE_JP_02D5B1:
    LDA.W #$0500                  ;$02D5B1 |
    STA.W $37A2,Y                 ;$02D5B4 |
    JSL.L CODE_FL_03AC95          ;$02D5B7 |

CODE_JP_02D5BB:
    TYX                           ;$02D5BB |
    STZ.W $7515,X                 ;$02D5BC |
    LDA.W #$000E                  ;$02D5BF |
    STA.W $35E3,Y                 ;$02D5C2 |
    LDA.W #$0000                  ;$02D5C5 |
    LDX.W #$8748                  ;$02D5C8 |
    JSL.L CODE_FL_03D6A0          ;$02D5CB |
    LDA.W #$3C12                  ;$02D5CF |
    LDX.W #$00C4                  ;$02D5D2 |
    JSL.L SetScriptPointer        ;$02D5D5 |
    LDA.W #$D5DF                  ;$02D5D9 |
    STA.W Obj_TickCallbackAddr,Y  ;$02D5DC |
    JSL.L CODE_FL_02DB36          ;$02D5DF |
    JSL.L CODE_FL_02D9BF          ;$02D5E3 |
    JSL.L CODE_FL_02DA07          ;$02D5E7 |
    JSL.L AS_BeginAltInterpreter  ;$02D5EB |
    JSL.L CODE_FL_03A4A4          ;$02D5EF |
    JSL.L CODE_FL_03BCB6          ;$02D5F3 |
    BCS CODE_02D5FD               ;$02D5F7 |
    JSL.L CODE_FL_03A7C6          ;$02D5F9 |

CODE_02D5FD:
    BCC CODE_02D60B               ;$02D5FD |
    TYX                           ;$02D5FF |
    LDA.B $A2,X                   ;$02D600 |
    CMP.W #$0200                  ;$02D602 |
    BCS CODE_02D640               ;$02D605 |
    JSL.L CODE_FL_03ACE9          ;$02D607 |

CODE_02D60B:
    JSL.L CODE_FL_02D86C          ;$02D60B |
    JSL.L CODE_FL_02D7DC          ;$02D60F |
    JSL.L CODE_FL_02D852          ;$02D613 |
    BCS CODE_02D626               ;$02D617 |
    JSL.L CODE_FL_02DADA          ;$02D619 |
    BCS CODE_02D62E               ;$02D61D |
    JSL.L CODE_FL_02D965          ;$02D61F |
    JMP.W CODE_JP_028DA5          ;$02D623 |

CODE_02D626:
    LDA.W #$D72C                  ;$02D626 |
    STA.W Obj_TickCallbackAddr,Y  ;$02D629 |
    BRA CODE_02D646               ;$02D62C |

CODE_02D62E:
    BPL CODE_02D638               ;$02D62E |
    LDA.W #$D664                  ;$02D630 |
    STA.W Obj_TickCallbackAddr,Y  ;$02D633 |
    BRA CODE_02D646               ;$02D636 |

CODE_02D638:
    LDA.W #$D6DE                  ;$02D638 |
    STA.W Obj_TickCallbackAddr,Y  ;$02D63B |
    BRA CODE_02D646               ;$02D63E |

CODE_02D640:
    LDA.W #$D777                  ;$02D640 |
    STA.W Obj_TickCallbackAddr,Y  ;$02D643 |

CODE_02D646:
    JSL.L CODE_FL_02D965          ;$02D646 |
    JMP.W CODE_JP_028DD9          ;$02D64A |
    LDA.W $36FA,Y                 ;$02D64D |
    EOR.W #$FFFF                  ;$02D650 |
    INC A                         ;$02D653 |
    STA.W $36FA,Y                 ;$02D654 |
    LDA.W #$0258                  ;$02D657 |
    STA.W $37A2,Y                 ;$02D65A |
    JSL.L CODE_FL_03AC95          ;$02D65D |
    JMP.W CODE_JP_02D5BB          ;$02D661 |
    JSL.L CODE_FL_03ACDE          ;$02D664 |
    LDA.W $36FA,Y                 ;$02D668 |
    STA.W $7657,Y                 ;$02D66B |
    JSL.L CODE_FL_058151          ;$02D66E |
    LDA.W #$0002                  ;$02D672 |
    STA.W $35E3,Y                 ;$02D675 |
    JSL.L CODE_FL_03D6F9          ;$02D678 |
    LDA.W #$3C22                  ;$02D67C |
    LDX.W #$00C4                  ;$02D67F |
    JSL.L SetScriptPointer        ;$02D682 |
    LDA.W #$D68C                  ;$02D686 |
    STA.W Obj_TickCallbackAddr,Y  ;$02D689 |
    JSL.L AS_BeginAltInterpreter  ;$02D68C |
    BCS CODE_02D6AE               ;$02D690 |
    JSL.L CODE_FL_02DB36          ;$02D692 |
    LDX.W #$0004                  ;$02D696 |
    JSL.L CODE_FL_03B067          ;$02D699 |
    JSL.L CODE_FL_03A4A4          ;$02D69D |
    JSL.L CODE_FL_03BCB6          ;$02D6A1 |
    JSL.L CODE_FL_02D852          ;$02D6A5 |
    BCS CODE_02D6C3               ;$02D6A9 |
    JMP.W CODE_JP_028DA5          ;$02D6AB |

CODE_02D6AE:
    LDA.W $36FA,Y                 ;$02D6AE |
    EOR.W #$FFFF                  ;$02D6B1 |
    INC A                         ;$02D6B4 |
    STA.W $36FA,Y                 ;$02D6B5 |
    JSL.L CODE_FL_03BD4F          ;$02D6B8 |
    JSL.L CODE_FL_03AD1A          ;$02D6BC |
    JMP.W CODE_JP_02D5BB          ;$02D6C0 |

CODE_02D6C3:
    LDA.W $36FA,Y                 ;$02D6C3 |
    EOR.W #$FFFF                  ;$02D6C6 |
    INC A                         ;$02D6C9 |
    STA.W $36FA,Y                 ;$02D6CA |
    JSL.L CODE_FL_03BD4F          ;$02D6CD |
    JSL.L CODE_FL_03AD1A          ;$02D6D1 |
    LDA.W #$D72C                  ;$02D6D5 |
    STA.W Obj_TickCallbackAddr,Y  ;$02D6D8 |
    JMP.W CODE_JP_028DA5          ;$02D6DB |
    JSL.L CODE_FL_03ACDE          ;$02D6DE |
    JSL.L CODE_FL_058151          ;$02D6E2 |
    LDA.W #$0002                  ;$02D6E6 |
    STA.W $35E3,Y                 ;$02D6E9 |
    JSL.L CODE_FL_03D6F9          ;$02D6EC |
    LDA.W #$3C3F                  ;$02D6F0 |
    LDX.W #$00C4                  ;$02D6F3 |
    JSL.L SetScriptPointer        ;$02D6F6 |
    LDA.W #$D700                  ;$02D6FA |
    STA.W Obj_TickCallbackAddr,Y  ;$02D6FD |
    JSL.L AS_BeginAltInterpreter  ;$02D700 |
    BCS CODE_02D715               ;$02D704 |
    JSL.L CODE_FL_02DB36          ;$02D706 |
    JSL.L CODE_FL_03A4A4          ;$02D70A |
    JSL.L CODE_FL_03B414          ;$02D70E |
    JMP.W CODE_JP_028DA5          ;$02D712 |

CODE_02D715:
    LDA.W $36FA,Y                 ;$02D715 |
    EOR.W #$FFFF                  ;$02D718 |
    INC A                         ;$02D71B |
    STA.W $36FA,Y                 ;$02D71C |
    LDA.W #$0258                  ;$02D71F |
    STA.W $37A2,Y                 ;$02D722 |
    JSL.L CODE_FL_03AC95          ;$02D725 |
    JMP.W CODE_JP_02D5BB          ;$02D729 |
    JSL.L CODE_FL_058151          ;$02D72C |
    LDA.W #$0002                  ;$02D730 |
    STA.W $35E3,Y                 ;$02D733 |
    LDA.W #$3C55                  ;$02D736 |
    LDX.W #$00C4                  ;$02D739 |
    JSL.L SetScriptPointer        ;$02D73C |
    LDA.W #$D746                  ;$02D740 |
    STA.W Obj_TickCallbackAddr,Y  ;$02D743 |
    JSL.L AS_BeginAltInterpreter  ;$02D746 |
    BCS CODE_02D761               ;$02D74A |
    JSL.L CODE_FL_02DB36          ;$02D74C |
    LDX.W #$001E                  ;$02D750 |
    LDY.W #$0004                  ;$02D753 |
    JSL.L CODE_FL_03ADD1          ;$02D756 |
    JSL.L CODE_FL_03BCB6          ;$02D75A |
    JMP.W CODE_JP_028DA5          ;$02D75E |

CODE_02D761:
    LDA.W $36EA,Y                 ;$02D761 |
    BEQ CODE_02D774               ;$02D764 |
    LDA.W $7519,Y                 ;$02D766 |
    BEQ CODE_02D774               ;$02D769 |
    LDA.W #$82F1                  ;$02D76B |
    STA.W Obj_TickCallbackAddr,Y  ;$02D76E |
    JMP.W CODE_JP_028DD9          ;$02D771 |

CODE_02D774:
    JMP.W CODE_JP_029ED4          ;$02D774 |
    JSL.L CODE_FL_03AD1A          ;$02D777 |
    LDX.W #$001F                  ;$02D77B |
    LDA.W #$0004                  ;$02D77E |
    JSL.L CODE_FL_009AEB          ;$02D781 |
    JSL.L CODE_FL_03ACDE          ;$02D785 |
    LDA.W #$0064                  ;$02D789 |
    LDX.W #$0000                  ;$02D78C |
    JSL.L CODE_FL_03D687          ;$02D78F |
    LDA.W #$3C7E                  ;$02D793 |
    LDX.W #$00C4                  ;$02D796 |
    JSL.L SetScriptPointer        ;$02D799 |
    LDA.W #$D7A3                  ;$02D79D |
    STA.W Obj_TickCallbackAddr,Y  ;$02D7A0 |
    JSL.L AS_BeginAltInterpreter  ;$02D7A3 |
    BCS CODE_02D7C1               ;$02D7A7 |
    JSL.L CODE_FL_03A4A4          ;$02D7A9 |
    JSL.L CODE_FL_03B414          ;$02D7AD |
    BEQ CODE_02D7B9               ;$02D7B1 |
    BPL CODE_02D7CC               ;$02D7B3 |
    TYX                           ;$02D7B5 |
    STZ.W $7667,X                 ;$02D7B6 |

CODE_02D7B9:
    LDA.W #$0006                  ;$02D7B9 |
    BCS CODE_02D7CF               ;$02D7BC |
    JMP.W CODE_JP_028DA5          ;$02D7BE |

CODE_02D7C1:
    JSL.L CODE_FL_03BD4F          ;$02D7C1 |
    JSL.L CODE_FL_03AD1A          ;$02D7C5 |
    JMP.W CODE_JP_029ED4          ;$02D7C9 |

CODE_02D7CC:
    LDA.W #$0000                  ;$02D7CC |

CODE_02D7CF:
    PHA                           ;$02D7CF |
    JSL.L CODE_FL_03BD4F          ;$02D7D0 |
    JSL.L CODE_FL_03AD1A          ;$02D7D4 |
    PLA                           ;$02D7D8 |
    JMP.W CODE_JP_029E56          ;$02D7D9 |

CODE_FL_02D7DC:
    JSL.L CODE_FL_02D81C          ;$02D7DC |
    LDX.W #$0000                  ;$02D7E0 |
    CMP.W $37A2,Y                 ;$02D7E3 |
    BEQ CODE_02D7FB               ;$02D7E6 |
    LDA.W $37A2,Y                 ;$02D7E8 |
    INX                           ;$02D7EB |
    INX                           ;$02D7EC |
    CMP.W #$0200                  ;$02D7ED |
    BPL CODE_02D7FB               ;$02D7F0 |
    INX                           ;$02D7F2 |
    INX                           ;$02D7F3 |
    CMP.W #$0100                  ;$02D7F4 |
    BPL CODE_02D7FB               ;$02D7F7 |
    INX                           ;$02D7F9 |
    INX                           ;$02D7FA |

CODE_02D7FB:
    LDA.L DATA8_02D814,X          ;$02D7FB |
    CMP.W $7515,Y                 ;$02D7FF |
    BEQ CODE_02D80D               ;$02D802 |
    STA.W $7515,Y                 ;$02D804 |
    LDA.W #$0001                  ;$02D807 |
    STA.W $74CD,Y                 ;$02D80A |

CODE_02D80D:
    LDX.W $7515,Y                 ;$02D80D |
    JML.L CODE_FL_03960B          ;$02D810 |

DATA8_02D814:
    db $52,$07,$44,$07,$3A,$07,$5C,$07;$02D814 |

CODE_FL_02D81C:
    LDA.W #$0000                  ;$02D81C |
    LDX.W $36FA,Y                 ;$02D81F |
    BPL CODE_02D827               ;$02D822 |
    LDA.W #$0008                  ;$02D824 |

CODE_02D827:
    CLC                           ;$02D827 |
    ADC.W $36F6,Y                 ;$02D828 |
    ASL A                         ;$02D82B |
    TAX                           ;$02D82C |
    LDA.L DATA8_02D832,X          ;$02D82D |
    RTL                           ;$02D831 |

DATA8_02D832:
    db $80,$03,$00,$03,$80,$02,$00,$02;$02D832 |
    db $80,$03,$00,$04,$80,$04,$00,$00;$02D83A |
    db $80,$03,$80,$03,$00,$04,$80,$04;$02D842 |
    db $00,$03,$80,$02,$00,$02,$00,$00;$02D84A |

CODE_FL_02D852:
    LDA.W ButtonMap_P2Shield,Y    ;$02D852 |
    ORA.W ButtonMap_P2Crouch,Y    ;$02D855 |
    AND.W P1_Frame_Gameplay,Y     ;$02D858 |
    CLC                           ;$02D85B |
    BEQ CODE_02D86B               ;$02D85C |
    TYX                           ;$02D85E |
    STZ.W $7519,X                 ;$02D85F |
    AND.W ButtonMap_P2Crouch,Y    ;$02D862 |
    BEQ CODE_02D86A               ;$02D865 |
    STA.W $7519,Y                 ;$02D867 |

CODE_02D86A:
    SEC                           ;$02D86A |

CODE_02D86B:
    RTL                           ;$02D86B |

CODE_FL_02D86C:
    LDA.W Obj_YSpeed,Y            ;$02D86C |
    BMI CODE_02D8B9               ;$02D86F |
    LDX.W $744D,Y                 ;$02D871 |
    LDA.W $74C9,Y                 ;$02D874 |
    CMP.W #$0004                  ;$02D877 |
    BEQ CODE_02D882               ;$02D87A |
    LDA.L DATA8_02D8F2,X          ;$02D87C |
    BRA CODE_02D886               ;$02D880 |

CODE_02D882:
    LDA.L DATA8_02D8FA,X          ;$02D882 |

CODE_02D886:
    AND.W #$00FF                  ;$02D886 |
    CLC                           ;$02D889 |
    ADC.W $36F6,Y                 ;$02D88A |
    TAX                           ;$02D88D |
    LDA.L DATA8_02D8BA,X          ;$02D88E |
    AND.W #$00FF                  ;$02D892 |
    BEQ CODE_02D8B9               ;$02D895 |
    TAX                           ;$02D897 |
    LDA.W $37A2,Y                 ;$02D898 |
    CPX.W #$0006                  ;$02D89B |
    BCS CODE_02D8A1               ;$02D89E |
    LSR A                         ;$02D8A0 |

CODE_02D8A1:
    STA.B IdentifySNES            ;$02D8A1 |
    LSR A                         ;$02D8A3 |
    LSR A                         ;$02D8A4 |
    STA.B DSP_P                   ;$02D8A5 |
    LDA.B IdentifySNES            ;$02D8A7 |
    SEC                           ;$02D8A9 |
    SBC.B DSP_P                   ;$02D8AA |
    EOR.W #$FFFF                  ;$02D8AC |
    INC A                         ;$02D8AF |
    STA.W Obj_YSpeed,Y            ;$02D8B0 |
    LDA.W #$0000                  ;$02D8B3 |
    STA.W $36EA,Y                 ;$02D8B6 |

CODE_02D8B9:
    RTL                           ;$02D8B9 |

DATA8_02D8BA:
    db $00,$00,$00,$00,$00,$00,$00,$00;$02D8BA |
    db $02,$00,$00,$00,$02,$02,$02,$02;$02D8C2 |
    db $04,$04,$00,$00,$04,$04,$04,$04;$02D8CA |
    db $06,$06,$06,$00,$06,$06,$06,$06;$02D8D2 |
    db $02,$02,$02,$02,$00,$00,$00,$02;$02D8DA |
    db $04,$04,$04,$05,$04,$00,$00,$04;$02D8E2 |
    db $06,$06,$06,$06,$06,$06,$00,$06;$02D8EA |

DATA8_02D8F2:
    db $00,$08,$10,$18,$00,$00,$00,$00;$02D8F2 |

DATA8_02D8FA:
    db $00,$00,$00,$00,$20,$28,$30,$00;$02D8FA |
    LDY.B $39                     ;$02D902 |
    LDX.W $74C9,Y                 ;$02D904 |
    LDA.L DATA8_02D951,X          ;$02D907 |
    CMP.W $36FA,Y                 ;$02D90B |
    BNE CODE_02D916               ;$02D90E |
    JSR.W CODE_FN_02D917          ;$02D910 |
    JSR.W CODE_FN_02D92C          ;$02D913 |

CODE_02D916:
    RTL                           ;$02D916 |

CODE_FN_02D917:
    LDA.W $36EA,Y                 ;$02D917 |
    BEQ CODE_02D92B               ;$02D91A |
    LDA.W $37A2,Y                 ;$02D91C |
    CMP.W #$0180                  ;$02D91F |
    BCC CODE_02D92B               ;$02D922 |
    LDX.W #$0075                  ;$02D924 |
    JSL.L CODE_FL_009AEB          ;$02D927 |

CODE_02D92B:
    RTS                           ;$02D92B |

CODE_FN_02D92C:
    LDA.W $7509,Y                 ;$02D92C |
    BEQ CODE_02D946               ;$02D92F |
    LDA.W $36EA,Y                 ;$02D931 |
    BEQ CODE_02D945               ;$02D934 |
    LDA.W $37A2,Y                 ;$02D936 |
    CMP.W #$0180                  ;$02D939 |
    BCC CODE_02D945               ;$02D93C |
    LDX.W #$0076                  ;$02D93E |
    JSL.L CODE_FL_009AEB          ;$02D941 |

CODE_02D945:
    RTS                           ;$02D945 |

CODE_02D946:
    LDA.W #$0006                  ;$02D946 |
    LDX.W #$0062                  ;$02D949 |
    JSL.L CODE_FL_009AEB          ;$02D94C |
    RTS                           ;$02D950 |

DATA8_02D951:
    db $00,$00,$00,$40,$00,$C0    ;$02D951 |
    JSL.L CODE_FL_02D965          ;$02D957 |
    JMP.W CODE_JP_028DA5          ;$02D95B |
    JSL.L CODE_FL_02D965          ;$02D95E |
    JMP.W CODE_JP_028DD9          ;$02D962 |

CODE_FL_02D965:
    LDX.B $39                     ;$02D965 |
    LDA.W $368E,X                 ;$02D967 |
    AND.W ButtonMap_P2Attack,X    ;$02D96A |
    BNE CODE_02D9A4               ;$02D96D |
    LDA.W #$0000                  ;$02D96F |
    LDA.W $36FA,X                 ;$02D972 |
    CMP.W Obj_VAR1,X              ;$02D975 |
    BEQ CODE_02D97F               ;$02D978 |
    LDA.W #$0000                  ;$02D97A |
    BEQ CODE_02D98D               ;$02D97D |

CODE_02D97F:
    LDA.B $A2,X                   ;$02D97F |
    AND.W #$FF00                  ;$02D981 |
    XBA                           ;$02D984 |
    CMP.W #$0008                  ;$02D985 |
    BCC CODE_02D98D               ;$02D988 |
    LDA.W #$0007                  ;$02D98A |

CODE_02D98D:
    ASL A                         ;$02D98D |
    TXY                           ;$02D98E |
    TAX                           ;$02D98F |
    LDA.L DATA8_02D9AF,X          ;$02D990 |
    CMP.W $34C5,Y                 ;$02D994 |
    BEQ CODE_02D9A3               ;$02D997 |
    JSL.L CODE_FL_0581A9          ;$02D999 |
    LDA.W #$000E                  ;$02D99D |
    STA.W $35E3,Y                 ;$02D9A0 |

CODE_02D9A3:
    RTL                           ;$02D9A3 |

CODE_02D9A4:
    JSL.L CODE_FL_058151          ;$02D9A4 |
    LDA.W #$0002                  ;$02D9A8 |
    STA.W $35E3,Y                 ;$02D9AB |
    RTL                           ;$02D9AE |

DATA8_02D9AF:
    db $BE,$06,$C8,$06,$D2,$06,$DC,$06;$02D9AF |
    db $E6,$06,$F0,$06,$FA,$06,$04,$07;$02D9B7 |

CODE_FL_02D9BF:
    LDX.W Obj_XPosition,Y         ;$02D9BF |
    LDA.W Obj_YPosition,Y         ;$02D9C2 |
    CLC                           ;$02D9C5 |
    ADC.W #$0006                  ;$02D9C6 |
    TAY                           ;$02D9C9 |
    JSL.L CODE_FL_01DA7C          ;$02D9CA |
    BEQ CODE_02D9F9               ;$02D9CE |
    LDA.W $37A2,Y                 ;$02D9D0 |
    CMP.W #$0180                  ;$02D9D3 |
    BCC CODE_02D9F9               ;$02D9D6 |
    LDA.W Obj_YPosition,Y         ;$02D9D8 |
    LDX.W #$0018                  ;$02D9DB |
    JSL.L CODE_FL_00A5F7          ;$02D9DE |
    LDY.B $39                     ;$02D9E2 |
    LDA.W #$0012                  ;$02D9E4 |
    SEC                           ;$02D9E7 |
    SBC.W $32E6                   ;$02D9E8 |
    CLC                           ;$02D9EB |
    ADC.W Obj_YPosition,Y         ;$02D9EC |
    LDA.W #$0000                  ;$02D9EF |
    STA.W Obj_YSpeed,Y            ;$02D9F2 |
    STA.W $7509,Y                 ;$02D9F5 |
    RTL                           ;$02D9F8 |

CODE_02D9F9:
    LDA.W #$0001                  ;$02D9F9 |
    STA.W $7509,Y                 ;$02D9FC |
    LDX.W #$0004                  ;$02D9FF |
    JSL.L CODE_FL_03B067          ;$02DA02 |
    RTL                           ;$02DA06 |

CODE_FL_02DA07:
    LDA.W Obj_YSpeed,Y            ;$02DA07 |
    BEQ CODE_02DA22               ;$02DA0A |
    LDA.W $36F6,Y                 ;$02DA0C |
    CMP.W #$0007                  ;$02DA0F |
    BNE CODE_02DA22               ;$02DA12 |
    LDA.W $7451,Y                 ;$02DA14 |
    CMP.W #$0007                  ;$02DA17 |
    LDA.W #$0000                  ;$02DA1A |
    BCC CODE_02DA22               ;$02DA1D |
    LDA.W $36F6,Y                 ;$02DA1F |

CODE_02DA22:
    STA.B IdentifySNES            ;$02DA22 |
    LDA.W $368E,Y                 ;$02DA24 |
    AND.W ButtonMap_P2Attack,Y    ;$02DA27 |
    SEC                           ;$02DA2A |
    BEQ CODE_02DA2E               ;$02DA2B |
    CLC                           ;$02DA2D |

CODE_02DA2E:
    LDA.B IdentifySNES            ;$02DA2E |
    BCS CODE_02DA36               ;$02DA30 |
    CLC                           ;$02DA32 |
    ADC.W #$0008                  ;$02DA33 |

CODE_02DA36:
    LDX.W $36FA,Y                 ;$02DA36 |
    BPL CODE_02DA3E               ;$02DA39 |
    ORA.W #$0010                  ;$02DA3B |

CODE_02DA3E:
    ASL A                         ;$02DA3E |
    TAX                           ;$02DA3F |
    LDA.W Current_SubGame         ;$02DA40 |
    CMP.W #$0002                  ;$02DA43 |
    BEQ CODE_02DA51               ;$02DA46 |
    LDA.L DATA8_02DA5A,X          ;$02DA48 |
    TAX                           ;$02DA4C |
    JML.L CODE_JL_03AE89          ;$02DA4D |

CODE_02DA51:
    LDA.L DATA8_02DA9A,X          ;$02DA51 |
    TAX                           ;$02DA55 |
    JML.L CODE_JL_03AE89          ;$02DA56 |

DATA8_02DA5A:
    db $BF,$5D,$C9,$5D,$D3,$5D,$DD,$5D;$02DA5A |
    db $E7,$5D,$F1,$5D,$FB,$5D,$05,$5E;$02DA62 |
    db $0F,$5E,$19,$5E,$23,$5E,$2D,$5E;$02DA6A |
    db $37,$5E,$41,$5E,$4B,$5E,$05,$5E;$02DA72 |
    db $BF,$5D,$E7,$5D,$F1,$5D,$FB,$5D;$02DA7A |
    db $C9,$5D,$D3,$5D,$DD,$5D,$05,$5E;$02DA82 |
    db $0F,$5E,$37,$5E,$41,$5E,$4B,$5E;$02DA8A |
    db $19,$5E,$23,$5E,$2D,$5E,$05,$5E;$02DA92 |

DATA8_02DA9A:
    db $ED,$5F,$F7,$5F,$01,$60,$0B,$60;$02DA9A |
    db $15,$60,$1F,$60,$29,$60,$33,$60;$02DAA2 |
    db $3D,$60,$47,$60,$51,$60,$5B,$60;$02DAAA |
    db $65,$60,$6F,$60,$79,$60,$33,$60;$02DAB2 |
    db $ED,$5F,$15,$60,$1F,$60,$29,$60;$02DABA |
    db $F7,$5F,$01,$60,$0B,$60,$33,$60;$02DAC2 |
    db $3D,$60,$65,$60,$6F,$60,$79,$60;$02DACA |
    db $47,$60,$51,$60,$5B,$60,$33,$60;$02DAD2 |

CODE_FL_02DADA:
    LDA.W $36EC                   ;$02DADA |
    CLC                           ;$02DADD |
    BNE CODE_02DAE5               ;$02DADE |
    LDA.W Obj_YSpeed,Y            ;$02DAE0 |
    BNE CODE_02DB0B               ;$02DAE3 |

CODE_02DAE5:
    LDA.W $368E,Y                 ;$02DAE5 |
    AND.W P2_CurrentXDirectionalInput,Y;$02DAE8 |
    XBA                           ;$02DAEB |
    TAX                           ;$02DAEC |
    LDA.L DATA8_03B009,X          ;$02DAED |
    AND.W #$FF00                  ;$02DAF1 |
    BEQ CODE_02DB0B               ;$02DAF4 |
    CMP.W $36FA,Y                 ;$02DAF6 |
    CLC                           ;$02DAF9 |
    BEQ CODE_02DB0B               ;$02DAFA |
    JSL.L CODE_FL_02DB0C          ;$02DAFC |
    LDY.B $39                     ;$02DB00 |
    LDA.W #$0000                  ;$02DB02 |
    BCS CODE_02DB0B               ;$02DB05 |
    LDA.W #$FFFF                  ;$02DB07 |
    SEC                           ;$02DB0A |

CODE_02DB0B:
    RTL                           ;$02DB0B |

CODE_FL_02DB0C:
    LDA.W #$DB2A                  ;$02DB0C |
    LDX.W $36FA,Y                 ;$02DB0F |
    BPL CODE_02DB17               ;$02DB12 |
    LDA.W #$DB30                  ;$02DB14 |

CODE_02DB17:
    CPY.W #$0004                  ;$02DB17 |
    LDY.W #$0002                  ;$02DB1A |
    LDX.W #$000C                  ;$02DB1D |
    BCS CODE_02DB26               ;$02DB20 |
    JML.L CODE_JL_03EC99          ;$02DB22 |

CODE_02DB26:
    JML.L CODE_JL_03EC99          ;$02DB26 |
    db $00,$02,$00,$01,$00,$00,$00,$01;$02DB2A |
    db $00,$02,$00,$00            ;$02DB32 |

CODE_FL_02DB36:
    TYX                           ;$02DB36 |
    DEC.W $754D,X                 ;$02DB37 |
    BNE CODE_02DB4B               ;$02DB3A |
    LDA.W #$00BA                  ;$02DB3C |
    JSL.L PlaySFX                 ;$02DB3F |
    LDY.B $39                     ;$02DB43 |
    LDA.W #$0002                  ;$02DB45 |
    STA.W $754D,Y                 ;$02DB48 |

CODE_02DB4B:
    RTL                           ;$02DB4B |
    JSL.L CODE_FL_03CA34          ;$02DB4C |
    JMP.W (DATA8_02DB53,X)        ;$02DB50 |

DATA8_02DB53:
    db $5D,$DB,$87,$DB,$BD,$DB,$FE,$DB;$02DB53 |
    db $3F,$DC                    ;$02DB5B |
    LDA.W #$001E                  ;$02DB5D |
    STA.W $7509,Y                 ;$02DB60 |
    LDA.W #$3D59                  ;$02DB63 |
    LDX.W #$00C4                  ;$02DB66 |
    JSL.L SetScriptPointer        ;$02DB69 |
    LDA.W #$DB73                  ;$02DB6D |
    STA.W Obj_TickCallbackAddr,Y  ;$02DB70 |
    JSL.L AS_BeginAltInterpreter  ;$02DB73 |
    JSL.L CODE_FL_03BA6C          ;$02DB77 |
    JSL.L CODE_FL_03D29C          ;$02DB7B |
    BCS CODE_02DB84               ;$02DB7F |
    JMP.W CODE_JP_028DA5          ;$02DB81 |

CODE_02DB84:
    JMP.W CODE_JP_029E98          ;$02DB84 |
    LDA.W #$3D8C                  ;$02DB87 |
    LDX.W #$00C4                  ;$02DB8A |
    JSL.L SetScriptPointer        ;$02DB8D |
    LDA.W #$DB97                  ;$02DB91 |
    STA.W Obj_TickCallbackAddr,Y  ;$02DB94 |
    LDA.W $34C9,Y                 ;$02DB97 |
    BEQ CODE_02DBA5               ;$02DB9A |
    LDA.W $74C9,Y                 ;$02DB9C |
    EOR.W #$0006                  ;$02DB9F |
    STA.W $74C9,Y                 ;$02DBA2 |

CODE_02DBA5:
    JSL.L AS_BeginAltInterpreter  ;$02DBA5 |
    BCS CODE_02DBBA               ;$02DBA9 |
    JSL.L CODE_FL_03BCE6          ;$02DBAB |
    LDA.W Obj_VAR4,Y              ;$02DBAF |
    BEQ CODE_02DBB7               ;$02DBB2 |
    JMP.W CODE_JP_029F4F          ;$02DBB4 |

CODE_02DBB7:
    JMP.W CODE_JP_028DA5          ;$02DBB7 |

CODE_02DBBA:
    JMP.W CODE_JP_029ED4          ;$02DBBA |
    LDA.W #$3DB3                  ;$02DBBD |
    LDX.W #$00C4                  ;$02DBC0 |
    JSL.L SetScriptPointer        ;$02DBC3 |
    LDA.W #$DBCD                  ;$02DBC7 |
    STA.W Obj_TickCallbackAddr,Y  ;$02DBCA |
    JSL.L AS_BeginAltInterpreter  ;$02DBCD |
    BCS CODE_02DBFB               ;$02DBD1 |
    LDX.W #$000A                  ;$02DBD3 |
    LDY.W #$0004                  ;$02DBD6 |
    JSL.L CODE_FL_03ADE4          ;$02DBD9 |
    LDX.W $74C9,Y                 ;$02DBDD |
    LDA.L DATA8_03AC1A,X          ;$02DBE0 |
    BEQ CODE_02DBE9               ;$02DBE4 |
    STA.W $36FA,Y                 ;$02DBE6 |

CODE_02DBE9:
    JSL.L CODE_FL_03B6AB          ;$02DBE9 |
    BEQ CODE_02DBF1               ;$02DBED |
    BPL CODE_02DBF4               ;$02DBEF |

CODE_02DBF1:
    JMP.W CODE_JP_028DA5          ;$02DBF1 |

CODE_02DBF4:
    JSL.L CODE_FL_058151          ;$02DBF4 |
    JMP.W CODE_JP_029E53          ;$02DBF8 |

CODE_02DBFB:
    JMP.W CODE_JP_029ED4          ;$02DBFB |
    LDA.W #$3E15                  ;$02DBFE |
    LDX.W #$00C4                  ;$02DC01 |
    JSL.L SetScriptPointer        ;$02DC04 |
    LDA.W #$DC0E                  ;$02DC08 |
    STA.W Obj_TickCallbackAddr,Y  ;$02DC0B |
    JSL.L AS_BeginAltInterpreter  ;$02DC0E |
    BCS CODE_02DC3C               ;$02DC12 |
    LDX.W #$000A                  ;$02DC14 |
    LDY.W #$0004                  ;$02DC17 |
    JSL.L CODE_FL_03ADE4          ;$02DC1A |
    LDX.W $74C9,Y                 ;$02DC1E |
    LDA.L DATA8_03AC1A,X          ;$02DC21 |
    BEQ CODE_02DC2A               ;$02DC25 |
    STA.W $36FA,Y                 ;$02DC27 |

CODE_02DC2A:
    JSL.L CODE_FL_03B6AB          ;$02DC2A |
    BEQ CODE_02DC32               ;$02DC2E |
    BPL CODE_02DC35               ;$02DC30 |

CODE_02DC32:
    JMP.W CODE_JP_028DA5          ;$02DC32 |

CODE_02DC35:
    JSL.L CODE_FL_058151          ;$02DC35 |
    JMP.W CODE_JP_029E53          ;$02DC39 |

CODE_02DC3C:
    JMP.W CODE_JP_029ED4          ;$02DC3C |
    LDA.W #$0001                  ;$02DC3F |
    STA.W $7449,Y                 ;$02DC42 |
    STA.W $7441,Y                 ;$02DC45 |
    STA.W $740B,Y                 ;$02DC48 |
    LDA.W #$0000                  ;$02DC4B |
    STA.W $35E7,Y                 ;$02DC4E |
    LDA.W #$003C                  ;$02DC51 |
    STA.W $35EB,Y                 ;$02DC54 |
    LDA.W #$0000                  ;$02DC57 |
    LDX.W #$88DA                  ;$02DC5A |
    JSL.L CODE_FL_03D6A0          ;$02DC5D |
    LDA.W #$0004                  ;$02DC61 |
    STA.W $747D,Y                 ;$02DC64 |
    LDA.W #$0194                  ;$02DC67 |
    STA.W Obj_Pose,Y              ;$02DC6A |
    LDA.W #$0029                  ;$02DC6D |
    JSL.L PlaySFX                 ;$02DC70 |
    LDY.B $39                     ;$02DC74 |
    LDA.W #$3E77                  ;$02DC76 |
    LDX.W #$00C4                  ;$02DC79 |
    JSL.L SetScriptPointer        ;$02DC7C |
    LDA.W #$DC86                  ;$02DC80 |
    STA.W Obj_TickCallbackAddr,Y  ;$02DC83 |
    JSL.L AS_BeginAltInterpreter  ;$02DC86 |
    BCS CODE_02DC93               ;$02DC8A |
    JSL.L CODE_FL_03BA6C          ;$02DC8C |
    JMP.W CODE_JP_028DA5          ;$02DC90 |

CODE_02DC93:
    LDA.W #$DC9F                  ;$02DC93 |
    STA.W Obj_TickCallbackAddr,Y  ;$02DC96 |
    LDA.W #$0078                  ;$02DC99 |
    STA.W $7509,Y                 ;$02DC9C |
    JSL.L CODE_FL_03D2B2          ;$02DC9F |
    BCS CODE_02DCAC               ;$02DCA3 |
    JSL.L CODE_FL_03BA6C          ;$02DCA5 |
    JMP.W CODE_JP_028DA5          ;$02DCA9 |

CODE_02DCAC:
    LDA.W #$DCCC                  ;$02DCAC |
    STA.W Obj_TickCallbackAddr,Y  ;$02DCAF |
    LDA.W #$0081                  ;$02DCB2 |
    JSL.L PlaySFX                 ;$02DCB5 |
    LDY.B $39                     ;$02DCB9 |
    LDA.W #$3E8C                  ;$02DCBB |
    LDX.W #$00C4                  ;$02DCBE |
    JSL.L SetScriptPointer        ;$02DCC1 |
    LDA.W #$0005                  ;$02DCC5 |
    JSL.L CODE_FL_03CCE1          ;$02DCC8 |
    JSL.L AS_BeginAltInterpreter  ;$02DCCC |
    BCS CODE_02DCD9               ;$02DCD0 |
    JSL.L CODE_FL_03BA6C          ;$02DCD2 |
    JMP.W CODE_JP_028DA5          ;$02DCD6 |

CODE_02DCD9:
    JMP.W CODE_JP_029E98          ;$02DCD9 |

CODE_JP_02DCDC:
    LDA.W #$0082                  ;$02DCDC |
    JSL.L PlaySFX                 ;$02DCDF |
    LDY.B $39                     ;$02DCE3 |
    LDX.W #$0004                  ;$02DCE5 |
    JSL.L CODE_FL_038DBA          ;$02DCE8 |
    LDA.W #$FFFF                  ;$02DCEC |
    STA.W $7509,Y                 ;$02DCEF |
    LDA.W #$0001                  ;$02DCF2 |
    STA.W $74CD,Y                 ;$02DCF5 |
    LDA.W #$0320                  ;$02DCF8 |
    STA.W $37A2,Y                 ;$02DCFB |
    JSL.L CODE_FL_03AC95          ;$02DCFE |
    LDA.W #$DD08                  ;$02DD02 |
    STA.W Obj_TickCallbackAddr,Y  ;$02DD05 |
    JSR.W CODE_FN_0297A3          ;$02DD08 |
    LDX.W #$0ABA                  ;$02DD0B |
    JSL.L CODE_FL_03954E          ;$02DD0E |
    LDA.W $368E,Y                 ;$02DD12 |
    AND.W P2_CurrentXDirectionalInput,Y;$02DD15 |
    PHP                           ;$02DD18 |
    LDA.W #$5E87                  ;$02DD19 |
    PLP                           ;$02DD1C |
    BNE CODE_02DD22               ;$02DD1D |
    LDA.W #$5EA7                  ;$02DD1F |

CODE_02DD22:
    LDX.W #$00C4                  ;$02DD22 |
    JSL.L CODE_FL_03B1E3          ;$02DD25 |
    LDX.W #$0004                  ;$02DD29 |
    JSL.L CODE_FL_03B079          ;$02DD2C |
    JSL.L CODE_FL_03A4A4          ;$02DD30 |
    JSL.L CODE_FL_03B5A4          ;$02DD34 |
    JSL.L CODE_FL_03BFE8          ;$02DD38 |
    JSR.W CODE_FN_029BE2          ;$02DD3C |
    JSR.W CODE_FN_029846          ;$02DD3F |
    JSR.W CODE_FN_029AA0          ;$02DD42 |
    JSR.W CODE_FN_029B32          ;$02DD45 |
    JSR.W CODE_FN_02991A          ;$02DD48 |
    JSR.W CODE_FN_029939          ;$02DD4B |
    JSR.W CODE_FN_029816          ;$02DD4E |
    JSR.W CODE_FN_0297B6          ;$02DD51 |
    JMP.W CODE_JP_028DA5          ;$02DD54 |
    JMP.W CODE_JP_029ED4          ;$02DD57 |

CODE_JP_02DD5A:
    LDA.W #$0025                  ;$02DD5A |
    JSL.L PlaySFX                 ;$02DD5D |
    LDY.B $39                     ;$02DD61 |
    LDX.W #$0008                  ;$02DD63 |
    JSL.L CODE_FL_038DBA          ;$02DD66 |
    JSL.L CODE_FL_03D70D          ;$02DD6A |
    LDA.W #$0002                  ;$02DD6E |
    STA.W $7509,Y                 ;$02DD71 |
    LDA.W #$0B5A                  ;$02DD74 |
    LDX.W #$00C4                  ;$02DD77 |
    JSL.L SetScriptPointer        ;$02DD7A |
    LDA.W #$DD84                  ;$02DD7E |
    STA.W Obj_TickCallbackAddr,Y  ;$02DD81 |
    JSL.L CODE_FL_03C0CA          ;$02DD84 |
    JSL.L AS_BeginAltInterpreter  ;$02DD88 |
    TYX                           ;$02DD8C |
    DEC.W $7509,X                 ;$02DD8D |
    BMI CODE_02DD9B               ;$02DD90 |
    LDX.W #$0180                  ;$02DD92 |
    JSL.L CODE_FL_039590          ;$02DD95 |
    BRA CODE_02DDA2               ;$02DD99 |

CODE_02DD9B:
    LDX.W #$017A                  ;$02DD9B |
    JSL.L CODE_FL_039590          ;$02DD9E |

CODE_02DDA2:
    LDX.W #$0008                  ;$02DDA2 |
    LDY.W #$0004                  ;$02DDA5 |
    JSL.L CODE_FL_03ADE4          ;$02DDA8 |
    JSL.L CODE_FL_03B522          ;$02DDAC |
    LDA.W $368E,Y                 ;$02DDB0 |
    AND.W ButtonMap_P2Crouch,Y    ;$02DDB3 |
    BEQ CODE_02DDBB               ;$02DDB6 |
    JMP.W CODE_JP_028DA5          ;$02DDB8 |

CODE_02DDBB:
    LDA.W #$DDCA                  ;$02DDBB |
    STA.W Obj_TickCallbackAddr,Y  ;$02DDBE |
    LDA.W #$0004                  ;$02DDC1 |
    STA.W $7509,Y                 ;$02DDC4 |
    JMP.W CODE_JP_028DA5          ;$02DDC7 |
    TYX                           ;$02DDCA |
    DEC.W $7509,X                 ;$02DDCB |
    BMI CODE_02DDE8               ;$02DDCE |
    LDX.W #$0180                  ;$02DDD0 |
    JSL.L CODE_FL_039590          ;$02DDD3 |
    LDX.W #$0008                  ;$02DDD7 |
    LDY.W #$0004                  ;$02DDDA |
    JSL.L CODE_FL_03ADD1          ;$02DDDD |
    JSL.L CODE_FL_03B522          ;$02DDE1 |
    JMP.W CODE_JP_028DA5          ;$02DDE5 |

CODE_02DDE8:
    JMP.W CODE_JP_029ED4          ;$02DDE8 |
    LDX.W #$002E                  ;$02DDEB |
    JSL.L CODE_FL_038DBA          ;$02DDEE |
    LDA.W #$3EA6                  ;$02DDF2 |
    LDX.W #$00C4                  ;$02DDF5 |
    JSL.L SetScriptPointer        ;$02DDF8 |
    LDA.W #$DE02                  ;$02DDFC |
    STA.W Obj_TickCallbackAddr,Y  ;$02DDFF |
    JSL.L AS_BeginAltInterpreter  ;$02DE02 |
    BCS CODE_02DE17               ;$02DE06 |
    JSL.L CODE_FL_03BA6C          ;$02DE08 |
    LDA.W Obj_VAR4,Y              ;$02DE0C |
    BEQ CODE_02DE14               ;$02DE0F |
    JMP.W CODE_JP_029EFA          ;$02DE11 |

CODE_02DE14:
    JMP.W CODE_JP_028DA5          ;$02DE14 |

CODE_02DE17:
    JMP.W CODE_JP_029ED4          ;$02DE17 |
    JSL.L CODE_FL_03CA89          ;$02DE1A |

CODE_JP_02DE1E:
    JMP.W (DATA8_02DE21,X)        ;$02DE1E |

DATA8_02DE21:
    db $29,$DE,$64,$DE,$B0,$DE,$02,$DF;$02DE21 |
    LDA.W #$07D2                  ;$02DE29 |
    JSL.L CODE_FL_0581A9          ;$02DE2C |
    LDA.W #$4030                  ;$02DE30 |
    LDX.W #$00C4                  ;$02DE33 |
    JSL.L SetScriptPointer        ;$02DE36 |
    LDA.W #$DE40                  ;$02DE3A |
    STA.W Obj_TickCallbackAddr,Y  ;$02DE3D |
    JSL.L AS_BeginAltInterpreter  ;$02DE40 |
    BCS CODE_02DE5B               ;$02DE44 |
    JSL.L CODE_FL_03BA6C          ;$02DE46 |
    LDA.W Obj_VAR4,Y              ;$02DE4A |
    BEQ CODE_02DE58               ;$02DE4D |
    JSL.L CODE_FL_02E01F          ;$02DE4F |
    BCS CODE_02DE5E               ;$02DE53 |
    JMP.W CODE_JP_029F2A          ;$02DE55 |

CODE_02DE58:
    JMP.W CODE_JP_028DA5          ;$02DE58 |

CODE_02DE5B:
    JMP.W CODE_JP_029ED4          ;$02DE5B |

CODE_02DE5E:
    LDX.W #$0002                  ;$02DE5E |
    JMP.W CODE_JP_02DE1E          ;$02DE61 |
    LDA.W #$404C                  ;$02DE64 |
    LDX.W #$00C4                  ;$02DE67 |
    JSL.L SetScriptPointer        ;$02DE6A |
    LDA.W #$DE74                  ;$02DE6E |
    STA.W Obj_TickCallbackAddr,Y  ;$02DE71 |
    JSL.L AS_BeginAltInterpreter  ;$02DE74 |
    JSL.L CODE_FL_03BA6C          ;$02DE78 |
    JSL.L CODE_FL_02E02D          ;$02DE7C |
    BCS CODE_02DE85               ;$02DE80 |
    JMP.W CODE_JP_028DA5          ;$02DE82 |

CODE_02DE85:
    LDA.W #$409E                  ;$02DE85 |
    LDX.W #$00C4                  ;$02DE88 |
    JSL.L SetScriptPointer        ;$02DE8B |
    LDA.W #$DE95                  ;$02DE8F |
    STA.W Obj_TickCallbackAddr,Y  ;$02DE92 |
    JSL.L AS_BeginAltInterpreter  ;$02DE95 |
    BCS CODE_02DEAD               ;$02DE99 |
    JSR.W CODE_FN_0297A3          ;$02DE9B |
    JSL.L CODE_FL_03BA6C          ;$02DE9E |
    LDA.W Obj_VAR4,Y              ;$02DEA2 |
    BEQ CODE_02DEAA               ;$02DEA5 |
    JMP.W CODE_JP_029EFA          ;$02DEA7 |

CODE_02DEAA:
    JMP.W CODE_JP_028DA5          ;$02DEAA |

CODE_02DEAD:
    JMP.W CODE_JP_029ED4          ;$02DEAD |
    LDA.W #$0000                  ;$02DEB0 |
    STA.W $7509,Y                 ;$02DEB3 |
    LDA.W #$002D                  ;$02DEB6 |
    STA.W $7519,Y                 ;$02DEB9 |
    LDA.W #$009D                  ;$02DEBC |
    JSL.L PlaySFX                 ;$02DEBF |
    LDY.B $39                     ;$02DEC3 |
    LDA.W #$0000                  ;$02DEC5 |
    LDX.W #$0078                  ;$02DEC8 |
    JSL.L CODE_FL_009AEB          ;$02DECB |
    LDA.W #$0000                  ;$02DECF |
    STA.W $35E3,Y                 ;$02DED2 |
    LDA.W #$FFFF                  ;$02DED5 |
    STA.W Obj_Pose,Y              ;$02DED8 |
    LDA.W #$DEE1                  ;$02DEDB |
    STA.W Obj_TickCallbackAddr,Y  ;$02DEDE |
    LDA.W $7509,Y                 ;$02DEE1 |
    CMP.W #$0002                  ;$02DEE4 |
    BEQ CODE_02DEF6               ;$02DEE7 |
    TYX                           ;$02DEE9 |
    DEC.W $7519,X                 ;$02DEEA |
    BMI CODE_02DEF6               ;$02DEED |
    JSL.L CODE_FL_03C5FB          ;$02DEEF |
    JMP.W CODE_JP_028DD9          ;$02DEF3 |

CODE_02DEF6:
    JSL.L CODE_FL_02E05E          ;$02DEF6 |
    BCC CODE_02DEFF               ;$02DEFA |
    JMP.W CODE_JP_02823C          ;$02DEFC |

CODE_02DEFF:
    JMP.W CODE_JP_02818B          ;$02DEFF |
    LDA.W #$0000                  ;$02DF02 |
    STA.W $7509,Y                 ;$02DF05 |
    LDA.W #$002D                  ;$02DF08 |
    STA.W $7519,Y                 ;$02DF0B |
    LDA.W #$009D                  ;$02DF0E |
    JSL.L PlaySFX                 ;$02DF11 |
    LDY.B $39                     ;$02DF15 |
    LDA.W #$0000                  ;$02DF17 |
    LDX.W #$0078                  ;$02DF1A |
    JSL.L CODE_FL_009AEB          ;$02DF1D |
    LDA.W #$0000                  ;$02DF21 |
    STA.W $35E3,Y                 ;$02DF24 |
    LDA.W #$FFFF                  ;$02DF27 |
    STA.W Obj_Pose,Y              ;$02DF2A |
    LDA.W #$DF33                  ;$02DF2D |
    STA.W Obj_TickCallbackAddr,Y  ;$02DF30 |
    LDA.W $7509,Y                 ;$02DF33 |
    CMP.W #$0002                  ;$02DF36 |
    BEQ CODE_02DF48               ;$02DF39 |
    TYX                           ;$02DF3B |
    DEC.W $7519,X                 ;$02DF3C |
    BMI CODE_02DF48               ;$02DF3F |
    JSL.L CODE_FL_03C5FB          ;$02DF41 |
    JMP.W CODE_JP_028DD9          ;$02DF45 |

CODE_02DF48:
    LDA.W #$000A                  ;$02DF48 |
    LDX.W #$0078                  ;$02DF4B |
    JSL.L CODE_FL_009AEB          ;$02DF4E |
    LDA.W #$0000                  ;$02DF52 |
    STA.W ButtonMap_P2Shield,Y    ;$02DF55 |
    JMP.W CODE_JP_029ED4          ;$02DF58 |

CODE_JP_02DF5B:
    LDX.W #$0004                  ;$02DF5B |
    JSL.L CODE_FL_038DBA          ;$02DF5E |
    LDA.W #$017E                  ;$02DF62 |
    STA.W Obj_Pose,Y              ;$02DF65 |
    LDA.W #$DF6E                  ;$02DF68 |
    STA.W Obj_TickCallbackAddr,Y  ;$02DF6B |
    LDA.W $3094                   ;$02DF6E |
    LSR A                         ;$02DF71 |
    BCC CODE_02DF7E               ;$02DF72 |
    LDA.W #$0008                  ;$02DF74 |
    LDX.W #$0078                  ;$02DF77 |
    JSL.L CODE_FL_009AEB          ;$02DF7A |

CODE_02DF7E:
    LDA.W $3094                   ;$02DF7E |
    AND.W #$001F                  ;$02DF81 |
    BEQ CODE_02DF8D               ;$02DF84 |
    LDA.W #$009B                  ;$02DF86 |
    JSL.L PlaySFX                 ;$02DF89 |

CODE_02DF8D:
    LDY.B $39                     ;$02DF8D |
    JSR.W CODE_FN_0297A3          ;$02DF8F |
    LDX.W #$0020                  ;$02DF92 |
    LDY.W #$0004                  ;$02DF95 |
    JSL.L CODE_FL_03ADD1          ;$02DF98 |
    JSL.L CODE_FL_03B5A4          ;$02DF9C |
    JSR.W CODE_FN_029846          ;$02DFA0 |
    JSR.W CODE_FN_029AA0          ;$02DFA3 |
    JSR.W CODE_FN_029939          ;$02DFA6 |
    JSR.W CODE_FN_029816          ;$02DFA9 |
    JSR.W CODE_FN_0296F2          ;$02DFAC |
    JSL.L CODE_FL_03D2C1          ;$02DFAF |
    JMP.W CODE_JP_028DA5          ;$02DFB3 |

CODE_JP_02DFB6:
    LDA.W #$0025                  ;$02DFB6 |
    JSL.L PlaySFX                 ;$02DFB9 |
    LDY.B $39                     ;$02DFBD |
    LDX.W #$0008                  ;$02DFBF |
    JSL.L CODE_FL_038DBA          ;$02DFC2 |
    LDA.W #$0001                  ;$02DFC6 |
    STA.W $74CD,Y                 ;$02DFC9 |
    LDA.W #$0000                  ;$02DFCC |
    LDX.W #$87BA                  ;$02DFCF |
    JSL.L CODE_FL_03D6A0          ;$02DFD2 |
    LDA.W #$0814                  ;$02DFD6 |
    JSL.L CODE_FL_0581A9          ;$02DFD9 |
    LDA.W #$0B5A                  ;$02DFDD |
    LDX.W #$00C4                  ;$02DFE0 |
    JSL.L SetScriptPointer        ;$02DFE3 |
    LDA.W #$DFED                  ;$02DFE7 |
    STA.W Obj_TickCallbackAddr,Y  ;$02DFEA |
    JSL.L CODE_FL_03C0CA          ;$02DFED |
    JSL.L AS_BeginAltInterpreter  ;$02DFF1 |
    LDX.W #$0766                  ;$02DFF5 |
    JSL.L CODE_FL_03960B          ;$02DFF8 |
    LDA.W Obj_Pose,Y              ;$02DFFC |
    CMP.W #$018A                  ;$02DFFF |
    BCC CODE_02E00B               ;$02E002 |
    LDX.W #$018A                  ;$02E004 |
    JSL.L CODE_FL_039590          ;$02E007 |

CODE_02E00B:
    LDX.W #$0008                  ;$02E00B |
    LDY.W #$0004                  ;$02E00E |
    JSL.L CODE_FL_03ADD1          ;$02E011 |
    JSL.L CODE_FL_03B522          ;$02E015 |
    JSR.W CODE_FN_02982D          ;$02E019 |
    JMP.W CODE_JP_028DA5          ;$02E01C |

CODE_FL_02E01F:
    LDA.W P1_Frame_Gameplay,Y     ;$02E01F |
    ORA.W $368E,Y                 ;$02E022 |
    AND.W ButtonMap_P2Shield,Y    ;$02E025 |
    CLC                           ;$02E028 |
    BEQ CODE_02E02C               ;$02E029 |
    SEC                           ;$02E02B |

CODE_02E02C:
    RTL                           ;$02E02C |

CODE_FL_02E02D:
    LDA.W Obj_VAR4,Y              ;$02E02D |
    BEQ CODE_02E03B               ;$02E030 |
    LDA.W $368E,Y                 ;$02E032 |
    AND.W ButtonMap_P2Shield,Y    ;$02E035 |
    SEC                           ;$02E038 |
    BEQ CODE_02E03C               ;$02E039 |

CODE_02E03B:
    CLC                           ;$02E03B |

CODE_02E03C:
    RTL                           ;$02E03C |
    TYX                           ;$02E03D |
    DEC.W $750D,X                 ;$02E03E |
    DEC.W $7509,X                 ;$02E041 |
    BPL CODE_02E056               ;$02E044 |
    LDA.W #$0005                  ;$02E046 |
    STA.W $7509,Y                 ;$02E049 |
    LDA.W #$0006                  ;$02E04C |
    LDX.W #$0078                  ;$02E04F |
    JSL.L CODE_FL_009AEB          ;$02E052 |

CODE_02E056:
    LDA.W $750D,Y                 ;$02E056 |
    CLC                           ;$02E059 |
    BNE CODE_02E05D               ;$02E05A |
    SEC                           ;$02E05C |

CODE_02E05D:
    RTL                           ;$02E05D |

CODE_FL_02E05E:
    LDA.W $368E,Y                 ;$02E05E |
    AND.W P2_CurrentXDirectionalInput,Y;$02E061 |
    SEC                           ;$02E064 |
    BNE CODE_02E06C               ;$02E065 |
    JSL.L CODE_FL_03ACE9          ;$02E067 |
    CLC                           ;$02E06B |

CODE_02E06C:
    RTL                           ;$02E06C |
    JSL.L CODE_FL_058413          ;$02E06D |
    BCS CODE_02E089               ;$02E071 |
    LDA.W $7509,Y                 ;$02E073 |
    BEQ CODE_02E092               ;$02E076 |
    AND.W #$00FF                  ;$02E078 |
    STA.W $7509,Y                 ;$02E07B |
    LDA.W Obj_VAR2,Y              ;$02E07E |
    ORA.W #$8000                  ;$02E081 |
    STA.W Obj_VAR2,Y              ;$02E084 |
    BRA CODE_02E08F               ;$02E087 |

CODE_02E089:
    JSL.L CODE_FL_03D2D2          ;$02E089 |
    BCC CODE_02E092               ;$02E08D |

CODE_02E08F:
    JMP.W CODE_JP_02E095          ;$02E08F |

CODE_02E092:
    JMP.W CODE_JP_02E147          ;$02E092 |

CODE_JP_02E095:
    JSL.L CODE_FL_00A331          ;$02E095 |
    LDY.B $39                     ;$02E099 |
    LDX.W Obj_VAR2,Y              ;$02E09B |
    BMI CODE_02E0A9               ;$02E09E |
    LDA.W Obj_Table62BC,X         ;$02E0A0 |
    AND.W #$BFFF                  ;$02E0A3 |
    STA.W Obj_Table62BC,X         ;$02E0A6 |

CODE_02E0A9:
    JSL.L CODE_FL_03ACDE          ;$02E0A9 |
    JSL.L CODE_FL_02E107          ;$02E0AD |
    JSL.L CODE_FL_02E128          ;$02E0B1 |
    JSL.L CODE_FL_02E136          ;$02E0B5 |
    LDA.W #$0004                  ;$02E0B9 |
    STA.W $747D,Y                 ;$02E0BC |
    LDA.W #$5782                  ;$02E0BF |
    LDX.W #$00C4                  ;$02E0C2 |
    JSL.L SetScriptPointer        ;$02E0C5 |
    LDA.W #$E0CF                  ;$02E0C9 |
    STA.W Obj_TickCallbackAddr,Y  ;$02E0CC |
    JSL.L AS_BeginAltInterpreter  ;$02E0CF |
    BCS CODE_02E0F3               ;$02E0D3 |
    LDA.W Obj_VAR3,Y              ;$02E0D5 |
    BEQ CODE_02E0F0               ;$02E0D8 |
    LDA.W $7509,Y                 ;$02E0DA |
    JSL.L CODE_FL_029C71          ;$02E0DD |
    LDX.W #$0218                  ;$02E0E1 |
    JSL.L CODE_FL_03D8EC          ;$02E0E4 |
    JSL.L CODE_FL_03973E          ;$02E0E8 |
    JSL.L CODE_FL_03A28B          ;$02E0EC |

CODE_02E0F0:
    JMP.W CODE_JP_028DA5          ;$02E0F0 |

CODE_02E0F3:
    JSL.L CODE_FL_00A34C          ;$02E0F3 |
    LDA.W #$0005                  ;$02E0F7 |
    JSL.L CODE_FL_03CCE1          ;$02E0FA |
    LDX.W Obj_VAR4,Y              ;$02E0FE |
    INC.W Obj_VAR3,X              ;$02E101 |
    JMP.W CODE_JP_0280AE          ;$02E104 |

CODE_FL_02E107:
    LDA.W #$0000                  ;$02E107 |
    STA.W ObjVar3_Temp            ;$02E10A |
    LDA.W #$A70F                  ;$02E10D |
    STA.W ObjVar1_Temp            ;$02E110 |
    LDA.W #$0F0F                  ;$02E113 |
    LDX.W #$0045                  ;$02E116 |
    JSL.L CODE_FL_009AEB          ;$02E119 |
    STA.W Obj_VAR4,Y              ;$02E11D |
    RTL                           ;$02E120 |
    LDX.W Obj_VAR4,Y              ;$02E121 |
    INC.W Obj_VAR3,X              ;$02E124 |
    RTL                           ;$02E127 |

CODE_FL_02E128:
    LDA.W $36FA,Y                 ;$02E128 |
    STA.W ObjVar1_Temp            ;$02E12B |
    LDX.W #$0079                  ;$02E12E |
    JSL.L CODE_FL_009AEB          ;$02E131 |
    RTL                           ;$02E135 |

CODE_FL_02E136:
    LDA.W $36FA,Y                 ;$02E136 |
    STA.W ObjVar1_Temp            ;$02E139 |
    LDA.W #$0000                  ;$02E13C |
    LDX.W #$007A                  ;$02E13F |
    JSL.L CODE_FL_009AEB          ;$02E142 |
    RTL                           ;$02E146 |

CODE_JP_02E147:
    LDA.W #$57C9                  ;$02E147 |
    LDX.W #$00C4                  ;$02E14A |
    JSL.L SetScriptPointer        ;$02E14D |
    LDA.W #$E157                  ;$02E151 |
    STA.W Obj_TickCallbackAddr,Y  ;$02E154 |
    JSL.L AS_BeginAltInterpreter  ;$02E157 |
    BCS CODE_02E164               ;$02E15B |
    JSL.L CODE_FL_03BA6C          ;$02E15D |
    JMP.W CODE_JP_028DA5          ;$02E161 |

CODE_02E164:
    LDA.W #$0006                  ;$02E164 |
    STA.W $747D,Y                 ;$02E167 |
    JMP.W CODE_JP_029ED4          ;$02E16A |
    JSL.L CODE_FL_03CAB7          ;$02E16D |

CODE_JP_02E171:
    JMP.W (DATA8_02E174,X)        ;$02E171 |

DATA8_02E174:
    db $8E,$E1,$4C,$E2,$F8,$E2,$4E,$E7;$02E174 |
    db $D2,$E6,$F2,$E6,$99,$E3,$71,$E3;$02E17C |
    db $0C,$E4,$BD,$E4,$66,$E5,$92,$E5;$02E184 |
    db $12,$E7                    ;$02E18C |
    JSL.L CODE_FL_03ACDE          ;$02E18E |
    LDA.W #$083E                  ;$02E192 |
    JSL.L CODE_FL_0581A9          ;$02E195 |
    LDA.W #$44D2                  ;$02E199 |
    LDX.W #$00C4                  ;$02E19C |
    JSL.L SetScriptPointer        ;$02E19F |
    LDA.W #$E1A9                  ;$02E1A3 |
    STA.W Obj_TickCallbackAddr,Y  ;$02E1A6 |
    JSL.L AS_BeginAltInterpreter  ;$02E1A9 |
    BCS CODE_02E1F8               ;$02E1AD |
    JSL.L CODE_FL_058413          ;$02E1AF |
    BCC CODE_02E1C2               ;$02E1B3 |
    LDA.W #$000A                  ;$02E1B5 |
    JSL.L CODE_FL_03CC3D          ;$02E1B8 |

CODE_02E1BC:
    LDX.W #$0004                  ;$02E1BC |
    JMP.W CODE_JP_02E171          ;$02E1BF |

CODE_02E1C2:
    LDA.W $34C9,Y                 ;$02E1C2 |
    BNE CODE_02E1E4               ;$02E1C5 |
    JSL.L CODE_FL_03CCA7          ;$02E1C7 |
    BCS CODE_02E1BC               ;$02E1CB |
    JSL.L CODE_FL_05843C          ;$02E1CD |
    JSL.L CODE_FL_03A4A4          ;$02E1D1 |
    JSL.L CODE_FL_03B3F0          ;$02E1D5 |
    BEQ CODE_02E1EA               ;$02E1D9 |
    BCS CODE_02E1E7               ;$02E1DB |
    JSL.L CODE_FL_03D381          ;$02E1DD |
    JMP.W CODE_JP_028DA5          ;$02E1E1 |

CODE_02E1E4:
    JMP.W CODE_JP_028AF3          ;$02E1E4 |

CODE_02E1E7:
    JMP.W CODE_JP_029E71          ;$02E1E7 |

CODE_02E1EA:
    JSL.L CODE_FL_03BD4F          ;$02E1EA |
    LDA.W #$0170                  ;$02E1EE |
    JSL.L CODE_FL_03AD56          ;$02E1F1 |
    JMP.W CODE_JP_029E98          ;$02E1F5 |

CODE_02E1F8:
    LDA.W #$0002                  ;$02E1F8 |
    STA.W $7509,X                 ;$02E1FB |
    JSL.L CODE_FL_058151          ;$02E1FE |
    LDA.W #$E212                  ;$02E202 |
    STA.W Obj_TickCallbackAddr,Y  ;$02E205 |
    LDA.W #$44F7                  ;$02E208 |
    LDX.W #$00C4                  ;$02E20B |
    JSL.L SetScriptPointer        ;$02E20E |
    JSL.L AS_BeginAltInterpreter  ;$02E212 |
    BCS CODE_02E22B               ;$02E216 |
    JSL.L CODE_FL_03A4A4          ;$02E218 |
    JSL.L CODE_FL_03B6AB          ;$02E21C |
    BEQ CODE_02E228               ;$02E220 |
    BPL CODE_02E232               ;$02E222 |
    TYX                           ;$02E224 |
    STZ.W Obj_YSpeed,X            ;$02E225 |

CODE_02E228:
    JMP.W CODE_JP_028DA5          ;$02E228 |

CODE_02E22B:
    JSL.L CODE_FL_03BD4F          ;$02E22B |
    JMP.W CODE_JP_029ED4          ;$02E22F |

CODE_02E232:
    TYX                           ;$02E232 |
    DEC.W $7509,X                 ;$02E233 |
    BEQ CODE_02E245               ;$02E236 |
    LDA.W #$44F7                  ;$02E238 |
    LDX.W #$00C4                  ;$02E23B |
    JSL.L SetScriptPointer        ;$02E23E |
    JMP.W CODE_JP_028DA5          ;$02E242 |

CODE_02E245:
    JSL.L CODE_FL_03BD4F          ;$02E245 |
    JMP.W CODE_JP_029E98          ;$02E249 |
    JSL.L CODE_FL_03ACDE          ;$02E24C |
    LDA.W #$083E                  ;$02E250 |
    JSL.L CODE_FL_0581A9          ;$02E253 |
    LDA.W #$4512                  ;$02E257 |
    LDX.W #$00C4                  ;$02E25A |
    JSL.L SetScriptPointer        ;$02E25D |
    LDA.W #$E267                  ;$02E261 |
    STA.W Obj_TickCallbackAddr,Y  ;$02E264 |
    JSL.L AS_BeginAltInterpreter  ;$02E267 |
    BCS CODE_02E2A6               ;$02E26B |
    JSL.L CODE_FL_058413          ;$02E26D |
    BCC CODE_02E280               ;$02E271 |
    LDA.W #$000A                  ;$02E273 |
    JSL.L CODE_FL_03CC3D          ;$02E276 |

CODE_02E27A:
    LDX.W #$0004                  ;$02E27A |
    JMP.W CODE_JP_02E171          ;$02E27D |

CODE_02E280:
    LDA.W $34C9,Y                 ;$02E280 |
    BNE CODE_02E2A0               ;$02E283 |
    JSL.L CODE_FL_03CCA7          ;$02E285 |
    BCS CODE_02E27A               ;$02E289 |
    JSL.L CODE_FL_05843C          ;$02E28B |
    JSL.L CODE_FL_03A4A4          ;$02E28F |
    JSL.L CODE_FL_03B414          ;$02E293 |
    BCS CODE_02E2A3               ;$02E297 |
    JSL.L CODE_FL_03D381          ;$02E299 |
    JMP.W CODE_JP_028DA5          ;$02E29D |

CODE_02E2A0:
    JMP.W CODE_JP_028AF3          ;$02E2A0 |

CODE_02E2A3:
    JMP.W CODE_JP_029E71          ;$02E2A3 |

CODE_02E2A6:
    LDA.W #$0002                  ;$02E2A6 |
    STA.W $7509,X                 ;$02E2A9 |
    JSL.L CODE_FL_058151          ;$02E2AC |
    LDA.W #$0180                  ;$02E2B0 |
    STA.W $37A2,Y                 ;$02E2B3 |
    JSL.L CODE_FL_03AC95          ;$02E2B6 |
    LDA.W #$E2CA                  ;$02E2BA |
    STA.W Obj_TickCallbackAddr,Y  ;$02E2BD |
    LDA.W #$4537                  ;$02E2C0 |
    LDX.W #$00C4                  ;$02E2C3 |
    JSL.L SetScriptPointer        ;$02E2C6 |
    JSL.L AS_BeginAltInterpreter  ;$02E2CA |
    BCS CODE_02E2EF               ;$02E2CE |
    LDX.W #$000C                  ;$02E2D0 |
    LDY.W #$0004                  ;$02E2D3 |
    JSL.L CODE_FL_03ADE4          ;$02E2D6 |
    JSL.L CODE_FL_03B414          ;$02E2DA |
    BEQ CODE_02E2E4               ;$02E2DE |
    BPL CODE_02E2F5               ;$02E2E0 |
    BCS CODE_02E2F2               ;$02E2E2 |

CODE_02E2E4:
    LDA.W Obj_VAR4,Y              ;$02E2E4 |
    BEQ CODE_02E2EC               ;$02E2E7 |
    JMP.W CODE_JP_029EFA          ;$02E2E9 |

CODE_02E2EC:
    JMP.W CODE_JP_028DA5          ;$02E2EC |

CODE_02E2EF:
    JMP.W CODE_JP_029ED4          ;$02E2EF |

CODE_02E2F2:
    JMP.W CODE_JP_029E71          ;$02E2F2 |

CODE_02E2F5:
    JMP.W CODE_JP_029E53          ;$02E2F5 |
    LDA.W #$0001                  ;$02E2F8 |
    STA.W $7441,Y                 ;$02E2FB |
    STA.W $7449,Y                 ;$02E2FE |
    STA.W $740B,Y                 ;$02E301 |
    LDA.W #$0000                  ;$02E304 |
    STA.W $35E3,Y                 ;$02E307 |
    LDA.W #$0000                  ;$02E30A |
    LDX.W #$88D0                  ;$02E30D |
    JSL.L CODE_FL_03D6A0          ;$02E310 |
    JSL.L CODE_FL_03ACE9          ;$02E314 |
    JSL.L CODE_FL_03AD1A          ;$02E318 |
    JSL.L CODE_FL_058151          ;$02E31C |
    LDA.W #$000C                  ;$02E320 |
    JSL.L PlaySFX                 ;$02E323 |
    LDY.B $39                     ;$02E327 |
    LDA.W #$4553                  ;$02E329 |
    LDX.W #$00C4                  ;$02E32C |
    JSL.L SetScriptPointer        ;$02E32F |
    LDA.W #$E339                  ;$02E333 |
    STA.W Obj_TickCallbackAddr,Y  ;$02E336 |
    JSL.L AS_BeginAltInterpreter  ;$02E339 |
    BCS CODE_02E355               ;$02E33D |
    JSL.L CODE_FL_03BA6C          ;$02E33F |
    JSL.L CODE_FL_03D322          ;$02E343 |
    BCS CODE_02E34C               ;$02E347 |
    JMP.W CODE_JP_028DA5          ;$02E349 |

CODE_02E34C:
    LDA.W #$E712                  ;$02E34C |
    STA.W Obj_TickCallbackAddr,Y  ;$02E34F |
    JMP.W CODE_JP_028DD9          ;$02E352 |

CODE_02E355:
    LDA.W #$E361                  ;$02E355 |
    STA.W Obj_TickCallbackAddr,Y  ;$02E358 |
    LDA.W #$0168                  ;$02E35B |
    STA.W $7509,Y                 ;$02E35E |
    JSL.L CODE_FL_03CAE0          ;$02E361 |
    BCS CODE_02E36E               ;$02E365 |
    JSL.L CODE_FL_03BA6C          ;$02E367 |
    JMP.W CODE_JP_028DA5          ;$02E36B |

CODE_02E36E:
    JMP.W CODE_JP_02E171          ;$02E36E |
    LDA.W #$4593                  ;$02E371 |
    LDX.W #$00C4                  ;$02E374 |
    JSL.L SetScriptPointer        ;$02E377 |
    LDA.W #$E381                  ;$02E37B |
    STA.W Obj_TickCallbackAddr,Y  ;$02E37E |
    JSL.L AS_BeginAltInterpreter  ;$02E381 |
    BCS CODE_02E396               ;$02E385 |
    JSL.L CODE_FL_03BA6C          ;$02E387 |
    LDA.W Obj_VAR4,Y              ;$02E38B |
    BEQ CODE_02E393               ;$02E38E |
    JMP.W CODE_JP_029EFA          ;$02E390 |

CODE_02E393:
    JMP.W CODE_JP_028DA5          ;$02E393 |

CODE_02E396:
    JMP.W CODE_JP_029ED4          ;$02E396 |
    LDA.W #$45DA                  ;$02E399 |
    LDX.W #$00C4                  ;$02E39C |
    JSL.L SetScriptPointer        ;$02E39F |
    LDA.W #$E3A9                  ;$02E3A3 |
    STA.W Obj_TickCallbackAddr,Y  ;$02E3A6 |
    JSL.L AS_BeginAltInterpreter  ;$02E3A9 |
    JSL.L CODE_FL_03A4A4          ;$02E3AD |
    JSL.L CODE_FL_03B414          ;$02E3B1 |
    BEQ CODE_02E3C3               ;$02E3B5 |
    BPL CODE_02E3C6               ;$02E3B7 |
    TYX                           ;$02E3B9 |
    STZ.W $7667,X                 ;$02E3BA |
    LDA.W #$0140                  ;$02E3BD |
    STA.W $765F,Y                 ;$02E3C0 |

CODE_02E3C3:
    JMP.W CODE_JP_028DA5          ;$02E3C3 |

CODE_02E3C6:
    LDA.W #$00BE                  ;$02E3C6 |
    JSL.L PlaySFX                 ;$02E3C9 |
    LDY.B $39                     ;$02E3CD |
    LDA.W #$0000                  ;$02E3CF |
    LDX.W #$001F                  ;$02E3D2 |
    JSL.L CODE_FL_009AEB          ;$02E3D5 |
    JSL.L CODE_FL_03C091          ;$02E3D9 |
    JSL.L CODE_FL_03AD1A          ;$02E3DD |
    LDA.W #$45EB                  ;$02E3E1 |
    LDX.W #$00C4                  ;$02E3E4 |
    JSL.L SetScriptPointer        ;$02E3E7 |
    LDA.W #$E3F4                  ;$02E3EB |
    STA.W Obj_TickCallbackAddr,Y  ;$02E3EE |
    JMP.W CODE_JP_028DD9          ;$02E3F1 |
    JSL.L AS_BeginAltInterpreter  ;$02E3F4 |
    BCS CODE_02E409               ;$02E3F8 |
    JSL.L CODE_FL_03BA6C          ;$02E3FA |
    LDA.W Obj_VAR4,Y              ;$02E3FE |
    BEQ CODE_02E406               ;$02E401 |
    JMP.W CODE_JP_029EFA          ;$02E403 |

CODE_02E406:
    JMP.W CODE_JP_028DA5          ;$02E406 |

CODE_02E409:
    JMP.W CODE_JP_029ED4          ;$02E409 |
    LDA.W #$FC00                  ;$02E40C |
    STA.W Obj_YSpeed,Y            ;$02E40F |
    LDA.W #$0300                  ;$02E412 |
    STA.W $37A2,Y                 ;$02E415 |
    JSL.L CODE_FL_03AC95          ;$02E418 |
    LDA.W #$4614                  ;$02E41C |
    LDX.W #$00C4                  ;$02E41F |
    JSL.L SetScriptPointer        ;$02E422 |
    LDA.W #$E42C                  ;$02E426 |
    STA.W Obj_TickCallbackAddr,Y  ;$02E429 |
    JSL.L AS_BeginAltInterpreter  ;$02E42C |
    LDX.W #$0000                  ;$02E430 |
    LDY.W #$0034                  ;$02E433 |
    JSL.L CODE_FL_03ADD1          ;$02E436 |
    JSL.L CODE_FL_03B793          ;$02E43A |
    BCS CODE_02E443               ;$02E43E |
    JMP.W CODE_JP_028DA5          ;$02E440 |

CODE_02E443:
    LDA.W #$0000                  ;$02E443 |
    LDX.W #$001F                  ;$02E446 |
    JSL.L CODE_FL_009AEB          ;$02E449 |
    JSL.L CODE_FL_03C091          ;$02E44D |
    JSL.L CODE_FL_03ACE9          ;$02E451 |
    LDA.W #$463E                  ;$02E455 |
    LDX.W #$00C4                  ;$02E458 |
    JSL.L SetScriptPointer        ;$02E45B |
    LDA.W #$E468                  ;$02E45F |
    STA.W Obj_TickCallbackAddr,Y  ;$02E462 |
    JMP.W CODE_JP_028DD9          ;$02E465 |
    JSL.L AS_BeginAltInterpreter  ;$02E468 |
    BCS CODE_02E479               ;$02E46C |
    JSL.L CODE_FL_03A4A4          ;$02E46E |
    JSL.L CODE_FL_03B3F0          ;$02E472 |
    JMP.W CODE_JP_028DA5          ;$02E476 |

CODE_02E479:
    LDA.W #$FC00                  ;$02E479 |
    STA.W Obj_YSpeed,Y            ;$02E47C |
    LDA.W #$00C0                  ;$02E47F |
    STA.W $37A2,Y                 ;$02E482 |
    JSL.L CODE_FL_03ACA8          ;$02E485 |
    LDA.W #$465A                  ;$02E489 |
    LDX.W #$00C4                  ;$02E48C |
    JSL.L SetScriptPointer        ;$02E48F |
    LDA.W #$E499                  ;$02E493 |
    STA.W Obj_TickCallbackAddr,Y  ;$02E496 |
    JSL.L AS_BeginAltInterpreter  ;$02E499 |
    BCS CODE_02E4B4               ;$02E49D |
    LDX.W #$0000                  ;$02E49F |
    LDY.W #$0004                  ;$02E4A2 |
    JSL.L CODE_FL_03ADD1          ;$02E4A5 |
    JSL.L CODE_FL_03B414          ;$02E4A9 |
    BNE CODE_02E4B7               ;$02E4AD |
    BCS CODE_02E4BA               ;$02E4AF |
    JMP.W CODE_JP_028DA5          ;$02E4B1 |

CODE_02E4B4:
    JMP.W CODE_JP_029ED4          ;$02E4B4 |

CODE_02E4B7:
    JMP.W CODE_JP_029E51          ;$02E4B7 |

CODE_02E4BA:
    JMP.W CODE_JP_029E80          ;$02E4BA |
    LDA.W #$FC00                  ;$02E4BD |
    STA.W Obj_YSpeed,Y            ;$02E4C0 |
    LDA.W #$0200                  ;$02E4C3 |
    STA.W $37A2,Y                 ;$02E4C6 |
    JSL.L CODE_FL_03ACA8          ;$02E4C9 |
    LDA.W #$4673                  ;$02E4CD |
    LDX.W #$00C4                  ;$02E4D0 |
    JSL.L SetScriptPointer        ;$02E4D3 |
    LDA.W #$E4DD                  ;$02E4D7 |
    STA.W Obj_TickCallbackAddr,Y  ;$02E4DA |
    JSL.L AS_BeginAltInterpreter  ;$02E4DD |
    LDX.W #$0000                  ;$02E4E1 |
    LDY.W #$0034                  ;$02E4E4 |
    JSL.L CODE_FL_03ADD1          ;$02E4E7 |
    JSL.L CODE_FL_03B6DA          ;$02E4EB |
    BEQ CODE_02E4F3               ;$02E4EF |
    BPL CODE_02E4F6               ;$02E4F1 |

CODE_02E4F3:
    JMP.W CODE_JP_028DA5          ;$02E4F3 |

CODE_02E4F6:
    LDA.W #$0000                  ;$02E4F6 |
    LDX.W #$001F                  ;$02E4F9 |
    JSL.L CODE_FL_009AEB          ;$02E4FC |
    JSL.L CODE_FL_03C091          ;$02E500 |
    JSL.L CODE_FL_03ACE9          ;$02E504 |
    LDA.W #$46B3                  ;$02E508 |
    LDX.W #$00C4                  ;$02E50B |
    JSL.L SetScriptPointer        ;$02E50E |
    LDA.W #$E51B                  ;$02E512 |
    STA.W Obj_TickCallbackAddr,Y  ;$02E515 |
    JMP.W CODE_JP_028DD9          ;$02E518 |
    JSL.L AS_BeginAltInterpreter  ;$02E51B |
    BCS CODE_02E52C               ;$02E51F |
    JSL.L CODE_FL_03A4A4          ;$02E521 |
    JSL.L CODE_FL_03B3F0          ;$02E525 |
    JMP.W CODE_JP_028DA5          ;$02E529 |

CODE_02E52C:
    LDA.W #$FC00                  ;$02E52C |
    STA.W Obj_YSpeed,Y            ;$02E52F |
    LDA.W #$46CD                  ;$02E532 |
    LDX.W #$00C4                  ;$02E535 |
    JSL.L SetScriptPointer        ;$02E538 |
    LDA.W #$E542                  ;$02E53C |
    STA.W Obj_TickCallbackAddr,Y  ;$02E53F |
    JSL.L AS_BeginAltInterpreter  ;$02E542 |
    BCS CODE_02E55D               ;$02E546 |
    LDX.W #$0000                  ;$02E548 |
    LDY.W #$0004                  ;$02E54B |
    JSL.L CODE_FL_03ADD1          ;$02E54E |
    JSL.L CODE_FL_03B414          ;$02E552 |
    BNE CODE_02E560               ;$02E556 |
    BCS CODE_02E563               ;$02E558 |
    JMP.W CODE_JP_028DA5          ;$02E55A |

CODE_02E55D:
    JMP.W CODE_JP_029ED4          ;$02E55D |

CODE_02E560:
    JMP.W CODE_JP_029E51          ;$02E560 |

CODE_02E563:
    JMP.W CODE_JP_029E80          ;$02E563 |
    LDA.W #$46E2                  ;$02E566 |
    LDX.W #$00C4                  ;$02E569 |
    JSL.L SetScriptPointer        ;$02E56C |
    LDA.W #$E576                  ;$02E570 |
    STA.W Obj_TickCallbackAddr,Y  ;$02E573 |
    JSL.L AS_BeginAltInterpreter  ;$02E576 |
    BCS CODE_02E58F               ;$02E57A |
    JSL.L CODE_FL_03A4A4          ;$02E57C |
    JSL.L CODE_FL_03B3D8          ;$02E580 |
    LDA.W Obj_VAR4,Y              ;$02E584 |
    BEQ CODE_02E58C               ;$02E587 |
    JMP.W CODE_JP_029EFA          ;$02E589 |

CODE_02E58C:
    JMP.W CODE_JP_028DA5          ;$02E58C |

CODE_02E58F:
    JMP.W CODE_JP_029ED4          ;$02E58F |
    LDA.W #$FA00                  ;$02E592 |
    STA.W Obj_YSpeed,Y            ;$02E595 |
    LDA.W #$0000                  ;$02E598 |
    LDX.W #$0025                  ;$02E59B |
    JSL.L CODE_FL_009AEB          ;$02E59E |
    LDA.W #$0006                  ;$02E5A2 |
    JSL.L PlaySFX                 ;$02E5A5 |
    LDY.B $39                     ;$02E5A9 |
    LDA.W #$472B                  ;$02E5AB |
    LDX.W #$00C4                  ;$02E5AE |
    JSL.L SetScriptPointer        ;$02E5B1 |
    LDA.W #$E5BB                  ;$02E5B5 |
    STA.W Obj_TickCallbackAddr,Y  ;$02E5B8 |
    JSL.L AS_BeginAltInterpreter  ;$02E5BB |
    JSL.L CODE_FL_03D2E8          ;$02E5BF |
    LDA.W Obj_YSpeed,Y            ;$02E5C3 |
    BPL CODE_02E5D1               ;$02E5C6 |
    LDX.W #$0036                  ;$02E5C8 |
    JSL.L CODE_FL_03B079          ;$02E5CB |
    BRA CODE_02E5D8               ;$02E5CF |

CODE_02E5D1:
    LDX.W #$0038                  ;$02E5D1 |
    JSL.L CODE_FL_03B079          ;$02E5D4 |

CODE_02E5D8:
    JSL.L CODE_FL_03A4A4          ;$02E5D8 |
    JSL.L CODE_FL_03B793          ;$02E5DC |
    BCS CODE_02E61B               ;$02E5E0 |
    LDA.W $36EE,Y                 ;$02E5E2 |
    BNE CODE_02E5EA               ;$02E5E5 |
    JMP.W CODE_JP_028DA5          ;$02E5E7 |

CODE_02E5EA:
    LDA.W #$0000                  ;$02E5EA |
    LDX.W #$001F                  ;$02E5ED |
    JSL.L CODE_FL_009AEB          ;$02E5F0 |
    JSL.L CODE_FL_03ACDE          ;$02E5F4 |
    JSL.L CODE_FL_03AD1A          ;$02E5F8 |
    LDA.W #$018C                  ;$02E5FC |
    STA.W Obj_Pose,Y              ;$02E5FF |
    LDA.W #$0023                  ;$02E602 |
    STA.W $747D,Y                 ;$02E605 |
    LDA.W #$478A                  ;$02E608 |
    LDX.W #$00C4                  ;$02E60B |
    JSL.L SetScriptPointer        ;$02E60E |
    LDA.W #$E6AE                  ;$02E612 |
    STA.W Obj_TickCallbackAddr,Y  ;$02E615 |
    JMP.W CODE_JP_028DD9          ;$02E618 |

CODE_02E61B:
    LDA.W #$0000                  ;$02E61B |
    LDX.W #$001F                  ;$02E61E |
    JSL.L CODE_FL_009AEB          ;$02E621 |
    JSL.L CODE_FL_03C091          ;$02E625 |
    JSL.L CODE_FL_03ACDE          ;$02E629 |
    JSL.L CODE_FL_03AD1A          ;$02E62D |
    LDA.W #$00BE                  ;$02E631 |
    JSL.L PlaySFX                 ;$02E634 |
    LDY.B $39                     ;$02E638 |
    LDA.W #$0194                  ;$02E63A |
    STA.W Obj_Pose,Y              ;$02E63D |
    LDA.W #$0022                  ;$02E640 |
    STA.W $747D,Y                 ;$02E643 |
    LDA.W #$478A                  ;$02E646 |
    LDX.W #$00C4                  ;$02E649 |
    JSL.L SetScriptPointer        ;$02E64C |
    LDA.W #$E659                  ;$02E650 |
    STA.W Obj_TickCallbackAddr,Y  ;$02E653 |
    JMP.W CODE_JP_028DD9          ;$02E656 |
    JSL.L AS_BeginAltInterpreter  ;$02E659 |
    BCS CODE_02E66A               ;$02E65D |
    JSL.L CODE_FL_03A4A4          ;$02E65F |
    JSL.L CODE_FL_03B3F0          ;$02E663 |
    JMP.W CODE_JP_028DA5          ;$02E667 |

CODE_02E66A:
    LDA.W #$FC00                  ;$02E66A |
    STA.W Obj_YSpeed,Y            ;$02E66D |
    LDA.W #$00C0                  ;$02E670 |
    STA.W $37A2,Y                 ;$02E673 |
    JSL.L CODE_FL_03ACA8          ;$02E676 |
    LDA.W #$47A0                  ;$02E67A |
    LDX.W #$00C4                  ;$02E67D |
    JSL.L SetScriptPointer        ;$02E680 |
    LDA.W #$E68A                  ;$02E684 |
    STA.W Obj_TickCallbackAddr,Y  ;$02E687 |

CODE_JP_02E68A:
    JSL.L AS_BeginAltInterpreter  ;$02E68A |
    BCS CODE_02E6A5               ;$02E68E |
    LDX.W #$0000                  ;$02E690 |
    LDY.W #$0004                  ;$02E693 |
    JSL.L CODE_FL_03ADD1          ;$02E696 |
    JSL.L CODE_FL_03B414          ;$02E69A |
    BNE CODE_02E6A8               ;$02E69E |
    BCS CODE_02E6AB               ;$02E6A0 |
    JMP.W CODE_JP_028DA5          ;$02E6A2 |

CODE_02E6A5:
    JMP.W CODE_JP_029ED4          ;$02E6A5 |

CODE_02E6A8:
    JMP.W CODE_JP_029E51          ;$02E6A8 |

CODE_02E6AB:
    JMP.W CODE_JP_029E80          ;$02E6AB |
    JSL.L AS_BeginAltInterpreter  ;$02E6AE |
    BCS CODE_02E6BF               ;$02E6B2 |
    JSL.L CODE_FL_03A4A4          ;$02E6B4 |
    JSL.L CODE_FL_03B3F0          ;$02E6B8 |
    JMP.W CODE_JP_028DA5          ;$02E6BC |

CODE_02E6BF:
    LDA.W #$47A0                  ;$02E6BF |
    LDX.W #$00C4                  ;$02E6C2 |
    JSL.L SetScriptPointer        ;$02E6C5 |
    LDA.W #$E68A                  ;$02E6C9 |
    STA.W Obj_TickCallbackAddr,Y  ;$02E6CC |
    JMP.W CODE_JP_02E68A          ;$02E6CF |
    LDA.W #$47B9                  ;$02E6D2 |
    LDX.W #$00C4                  ;$02E6D5 |
    JSL.L SetScriptPointer        ;$02E6D8 |
    LDA.W #$E6E2                  ;$02E6DC |
    STA.W Obj_TickCallbackAddr,Y  ;$02E6DF |
    JSL.L AS_BeginAltInterpreter  ;$02E6E2 |
    BCS CODE_02E6EF               ;$02E6E6 |
    JSL.L CODE_FL_03BA6C          ;$02E6E8 |
    JMP.W CODE_JP_028DA5          ;$02E6EC |

CODE_02E6EF:
    JMP.W CODE_JP_029ED4          ;$02E6EF |
    LDA.W #$4803                  ;$02E6F2 |
    LDX.W #$00C4                  ;$02E6F5 |
    JSL.L SetScriptPointer        ;$02E6F8 |
    LDA.W #$E702                  ;$02E6FC |
    STA.W Obj_TickCallbackAddr,Y  ;$02E6FF |
    JSL.L AS_BeginAltInterpreter  ;$02E702 |
    BCS CODE_02E70F               ;$02E706 |
    JSL.L CODE_FL_03BA6C          ;$02E708 |
    JMP.W CODE_JP_028DA5          ;$02E70C |

CODE_02E70F:
    JMP.W CODE_JP_029ED4          ;$02E70F |
    JSL.L CODE_FL_03ACDE          ;$02E712 |
    JSL.L CODE_FL_03AD1A          ;$02E716 |
    JSL.L CODE_FL_03AD32          ;$02E71A |
    LDA.W #$483F                  ;$02E71E |
    LDX.W #$00C4                  ;$02E721 |
    JSL.L SetScriptPointer        ;$02E724 |
    LDA.W #$E72E                  ;$02E728 |
    STA.W Obj_TickCallbackAddr,Y  ;$02E72B |
    JSL.L AS_BeginAltInterpreter  ;$02E72E |
    BCS CODE_02E74B               ;$02E732 |
    JSL.L CODE_FL_03A4A4          ;$02E734 |
    JSL.L CODE_FL_03B414          ;$02E738 |
    JSL.L CODE_FL_03A7C6          ;$02E73C |
    BCS CODE_02E745               ;$02E740 |
    JMP.W CODE_JP_028DA5          ;$02E742 |

CODE_02E745:
    LDA.W #$0000                  ;$02E745 |
    STA.W $747D,Y                 ;$02E748 |

CODE_02E74B:
    JMP.W CODE_JP_029ED4          ;$02E74B |
    LDA.W $7519,Y                 ;$02E74E |
    EOR.W #$0002                  ;$02E751 |
    STA.W $7519,Y                 ;$02E754 |
    CLC                           ;$02E757 |
    ADC.W #$017C                  ;$02E758 |
    STA.W Obj_Pose,Y              ;$02E75B |
    LDA.W #$0018                  ;$02E75E |
    STA.W Obj_VAR2,Y              ;$02E761 |
    LDA.W #$003D                  ;$02E764 |
    JSL.L PlaySFX                 ;$02E767 |
    LDY.B $39                     ;$02E76B |
    LDA.W #$0834                  ;$02E76D |
    JSL.L CODE_FL_0581A9          ;$02E770 |
    LDA.W #$E77A                  ;$02E774 |
    STA.W Obj_TickCallbackAddr,Y  ;$02E777 |
    LDA.W #$0500                  ;$02E77A |
    STA.W Obj_YSpeed,Y            ;$02E77D |
    LDA.W $34C9,Y                 ;$02E780 |
    BNE CODE_02E7A9               ;$02E783 |
    LDX.W #$000A                  ;$02E785 |
    LDY.W #$0000                  ;$02E788 |
    JSL.L CODE_FL_03ADD1          ;$02E78B |
    JSL.L CODE_FL_03B414          ;$02E78F |
    BEQ CODE_02E79D               ;$02E793 |
    BPL CODE_02E7A3               ;$02E795 |
    TYX                           ;$02E797 |
    DEC.W Obj_VAR2,X              ;$02E798 |
    BEQ CODE_02E7A6               ;$02E79B |

CODE_02E79D:
    JSR.W CODE_FN_0299B5          ;$02E79D |
    JMP.W CODE_JP_028DA5          ;$02E7A0 |

CODE_02E7A3:
    JMP.W CODE_JP_029E53          ;$02E7A3 |

CODE_02E7A6:
    JMP.W CODE_JP_029E98          ;$02E7A6 |

CODE_02E7A9:
    LDA.W $7519,Y                 ;$02E7A9 |
    EOR.W #$0002                  ;$02E7AC |
    CLC                           ;$02E7AF |
    ADC.W #$017C                  ;$02E7B0 |
    STA.W Obj_Pose,Y              ;$02E7B3 |
    LDA.W #$4875                  ;$02E7B6 |
    LDX.W #$00C4                  ;$02E7B9 |
    JSL.L SetScriptPointer        ;$02E7BC |
    LDA.W #$E7C6                  ;$02E7C0 |
    STA.W Obj_TickCallbackAddr,Y  ;$02E7C3 |
    JSL.L AS_BeginAltInterpreter  ;$02E7C6 |
    BCS CODE_02E7E2               ;$02E7CA |
    JSL.L CODE_FL_03B980          ;$02E7CC |
    BEQ CODE_02E7D4               ;$02E7D0 |
    BPL CODE_02E7DF               ;$02E7D2 |

CODE_02E7D4:
    LDA.W Obj_VAR4,Y              ;$02E7D4 |
    BEQ CODE_02E7DC               ;$02E7D7 |
    JMP.W CODE_JP_029EFA          ;$02E7D9 |

CODE_02E7DC:
    JMP.W CODE_JP_028DA5          ;$02E7DC |

CODE_02E7DF:
    JMP.W CODE_JP_029E53          ;$02E7DF |

CODE_02E7E2:
    JMP.W CODE_JP_029E98          ;$02E7E2 |
    JSL.L CODE_FL_03CB63          ;$02E7E5 |
    JMP.W (DATA8_02E7EC,X)        ;$02E7E9 |

DATA8_02E7EC:
    db $F8,$E7,$80,$E8,$B6,$E8,$DD,$E8;$02E7EC |
    db $04,$E9,$2F,$E9            ;$02E7F4 |
    LDA.W #$0000                  ;$02E7F8 |
    STA.W $7509,Y                 ;$02E7FB |
    STA.W Obj_VAR2,Y              ;$02E7FE |
    LDA.W #$0868                  ;$02E801 |
    JSL.L CODE_FL_0581A9          ;$02E804 |
    LDA.W #$4CAC                  ;$02E808 |
    LDX.W #$00C4                  ;$02E80B |
    JSL.L SetScriptPointer        ;$02E80E |
    LDA.W #$E818                  ;$02E812 |
    STA.W Obj_TickCallbackAddr,Y  ;$02E815 |
    JSL.L AS_BeginAltInterpreter  ;$02E818 |
    BCS CODE_02E838               ;$02E81C |
    JSL.L CODE_FL_03BA6C          ;$02E81E |
    LDA.W Obj_VAR2,Y              ;$02E822 |
    BEQ CODE_02E835               ;$02E825 |
    LDX.W #$0000                  ;$02E827 |
    JSL.L CODE_FL_03D3F2          ;$02E82A |
    LDA.W $7509,Y                 ;$02E82E |
    ROL A                         ;$02E831 |
    STA.W $7509,Y                 ;$02E832 |

CODE_02E835:
    JMP.W CODE_JP_028DA5          ;$02E835 |

CODE_02E838:
    LDX.W #$0002                  ;$02E838 |
    JSL.L CODE_FL_03D3F2          ;$02E83B |
    LDA.W $7509,Y                 ;$02E83F |
    BNE CODE_02E859               ;$02E842 |
    BCC CODE_02E859               ;$02E844 |
    LDA.W #$08BA                  ;$02E846 |
    JSL.L CODE_FL_0581A9          ;$02E849 |
    LDA.W #$4CD7                  ;$02E84D |
    LDX.W #$00C4                  ;$02E850 |
    JSL.L SetScriptPointer        ;$02E853 |
    BRA CODE_02E86A               ;$02E857 |

CODE_02E859:
    LDA.W #$4CF4                  ;$02E859 |
    LDX.W #$00C4                  ;$02E85C |
    JSL.L SetScriptPointer        ;$02E85F |
    LDA.W #$08C6                  ;$02E863 |
    JSL.L CODE_FL_0581A9          ;$02E866 |

CODE_02E86A:
    LDA.W #$E870                  ;$02E86A |
    STA.W Obj_TickCallbackAddr,Y  ;$02E86D |
    JSL.L AS_BeginAltInterpreter  ;$02E870 |
    BCS CODE_02E87D               ;$02E874 |
    JSL.L CODE_FL_03BA6C          ;$02E876 |
    JMP.W CODE_JP_028DA5          ;$02E87A |

CODE_02E87D:
    JMP.W CODE_JP_029ED4          ;$02E87D |
    LDA.W #$4D07                  ;$02E880 |
    LDX.W #$00C4                  ;$02E883 |
    JSL.L SetScriptPointer        ;$02E886 |
    LDA.W #$E890                  ;$02E88A |
    STA.W Obj_TickCallbackAddr,Y  ;$02E88D |
    JSL.L AS_BeginAltInterpreter  ;$02E890 |
    BCS CODE_02E8B3               ;$02E894 |
    LDX.W #$0002                  ;$02E896 |
    JSR.W CODE_FN_02E9B4          ;$02E899 |
    JSL.L CODE_FL_03B3F0          ;$02E89C |
    BEQ CODE_02E8B0               ;$02E8A0 |
    BCC CODE_02E8AD               ;$02E8A2 |
    LDA.W $74C9,Y                 ;$02E8A4 |
    EOR.W #$0006                  ;$02E8A7 |
    STA.W $74C9,Y                 ;$02E8AA |

CODE_02E8AD:
    JMP.W CODE_JP_028DA5          ;$02E8AD |

CODE_02E8B0:
    JMP.W CODE_JP_029E98          ;$02E8B0 |

CODE_02E8B3:
    JMP.W CODE_JP_029ED4          ;$02E8B3 |
    LDA.W #$4DA4                  ;$02E8B6 |
    LDX.W #$00C4                  ;$02E8B9 |
    JSL.L SetScriptPointer        ;$02E8BC |
    LDA.W #$E8C6                  ;$02E8C0 |
    STA.W Obj_TickCallbackAddr,Y  ;$02E8C3 |
    JSL.L AS_BeginAltInterpreter  ;$02E8C6 |
    BCS CODE_02E8D7               ;$02E8CA |
    JSL.L CODE_FL_03BAAE          ;$02E8CC |
    BEQ CODE_02E8D4               ;$02E8D0 |
    BPL CODE_02E8DA               ;$02E8D2 |

CODE_02E8D4:
    JMP.W CODE_JP_028DA5          ;$02E8D4 |

CODE_02E8D7:
    JMP.W CODE_JP_029ED4          ;$02E8D7 |

CODE_02E8DA:
    JMP.W CODE_JP_029E53          ;$02E8DA |
    LDA.W #$4DF0                  ;$02E8DD |
    LDX.W #$00C4                  ;$02E8E0 |
    JSL.L SetScriptPointer        ;$02E8E3 |
    LDA.W #$E8ED                  ;$02E8E7 |
    STA.W Obj_TickCallbackAddr,Y  ;$02E8EA |
    JSL.L AS_BeginAltInterpreter  ;$02E8ED |
    BCS CODE_02E8FE               ;$02E8F1 |
    JSL.L CODE_FL_03BAAE          ;$02E8F3 |
    BEQ CODE_02E8FB               ;$02E8F7 |
    BPL CODE_02E901               ;$02E8F9 |

CODE_02E8FB:
    JMP.W CODE_JP_028DA5          ;$02E8FB |

CODE_02E8FE:
    JMP.W CODE_JP_029ED4          ;$02E8FE |

CODE_02E901:
    JMP.W CODE_JP_029E53          ;$02E901 |
    LDA.W #$4E40                  ;$02E904 |
    LDX.W #$00C4                  ;$02E907 |
    JSL.L SetScriptPointer        ;$02E90A |
    LDA.W #$E914                  ;$02E90E |
    STA.W Obj_TickCallbackAddr,Y  ;$02E911 |
    JSL.L AS_BeginAltInterpreter  ;$02E914 |
    BCS CODE_02E92C               ;$02E918 |
    JSL.L CODE_FL_03BA6C          ;$02E91A |
    LDA.W #$01BE                  ;$02E91E |
    JSL.L CODE_FL_03D398          ;$02E921 |
    JSL.L CODE_FL_03D477          ;$02E925 |
    JMP.W CODE_JP_028DA5          ;$02E929 |

CODE_02E92C:
    JMP.W CODE_JP_029ED4          ;$02E92C |
    LDX.W #$002E                  ;$02E92F |
    JSL.L CODE_FL_038DBA          ;$02E932 |
    LDA.W #$0000                  ;$02E936 |
    STA.W $7519,Y                 ;$02E939 |
    LDA.W #$4E87                  ;$02E93C |
    LDX.W #$00C4                  ;$02E93F |
    JSL.L SetScriptPointer        ;$02E942 |
    LDA.W #$E94C                  ;$02E946 |
    STA.W Obj_TickCallbackAddr,Y  ;$02E949 |
    JSL.L AS_BeginAltInterpreter  ;$02E94C |
    BCS CODE_02E978               ;$02E950 |
    LDA.W $7519,Y                 ;$02E952 |
    BNE CODE_02E978               ;$02E955 |
    LDX.W #$0000                  ;$02E957 |
    JSR.W CODE_FN_02E9B4          ;$02E95A |
    JSL.L CODE_FL_03B3F0          ;$02E95D |
    BEQ CODE_02E971               ;$02E961 |
    BCC CODE_02E96E               ;$02E963 |
    LDA.W $74C9,Y                 ;$02E965 |
    EOR.W #$0006                  ;$02E968 |
    STA.W $74C9,Y                 ;$02E96B |

CODE_02E96E:
    JMP.W CODE_JP_028DA5          ;$02E96E |

CODE_02E971:
    JSL.L CODE_FL_03973E          ;$02E971 |
    JMP.W CODE_JP_029E98          ;$02E975 |

CODE_02E978:
    LDA.W #$0000                  ;$02E978 |
    JSL.L CODE_FL_029C71          ;$02E97B |
    JMP.W CODE_JP_029ED4          ;$02E97F |
    LDA.W #$4EF1                  ;$02E982 |
    LDX.W #$00C4                  ;$02E985 |
    JSL.L SetScriptPointer        ;$02E988 |
    LDA.W #$E992                  ;$02E98C |
    STA.W Obj_TickCallbackAddr,Y  ;$02E98F |
    JSL.L AS_BeginAltInterpreter  ;$02E992 |
    BCS CODE_02E9B1               ;$02E996 |
    LDA.W $36FA,Y                 ;$02E998 |
    PHA                           ;$02E99B |
    LDX.W #$0018                  ;$02E99C |
    LDY.W #$0024                  ;$02E99F |
    JSL.L CODE_FL_03ADD1          ;$02E9A2 |
    JSL.L CODE_FL_03B414          ;$02E9A6 |
    PLA                           ;$02E9AA |
    STA.W $36FA,Y                 ;$02E9AB |
    JMP.W CODE_JP_028DA5          ;$02E9AE |

CODE_02E9B1:
    JMP.W CODE_JP_028CB3          ;$02E9B1 |

CODE_FN_02E9B4:
    LDA.W $36FA,Y                 ;$02E9B4 |
    PHA                           ;$02E9B7 |
    LDA.W Obj_VAR2,Y              ;$02E9B8 |
    BEQ CODE_02E9CC               ;$02E9BB |
    CPX.W #$0000                  ;$02E9BD |
    BEQ CODE_02E9DA               ;$02E9C0 |
    LDA.W $74C9,Y                 ;$02E9C2 |
    BNE CODE_02E9DA               ;$02E9C5 |
    LDX.W #$0000                  ;$02E9C7 |
    BEQ CODE_02E9DA               ;$02E9CA |

CODE_02E9CC:
    LDX.W #$0024                  ;$02E9CC |
    LDA.W $368E,Y                 ;$02E9CF |
    AND.W P2_CurrentXDirectionalInput,Y;$02E9D2 |
    BEQ CODE_02E9DA               ;$02E9D5 |
    LDX.W #$0026                  ;$02E9D7 |

CODE_02E9DA:
    LDY.W #$0004                  ;$02E9DA |
    JSL.L CODE_FL_03AD9E          ;$02E9DD |
    PLA                           ;$02E9E1 |
    STA.W $36FA,Y                 ;$02E9E2 |
    RTS                           ;$02E9E5 |
    JSL.L CODE_FL_03CB9F          ;$02E9E6 |
    JMP.W (DATA8_02E9ED,X)        ;$02E9EA |

DATA8_02E9ED:
    db $04,$EA,$45,$EA,$84,$EA,$A4,$EA;$02E9ED |
    db $C8,$EA                    ;$02E9F5 |
    PHP                           ;$02E9F7 |
    XBA                           ;$02E9F8 |
    ASL.B $EC                     ;$02E9F9 |
    ROL.B $EC                     ;$02E9FB |
    JSL.L CODE_FL_03CBEB          ;$02E9FD |
    JMP.W (DATA8_02E9ED,X)        ;$02EA01 |
    TYX                           ;$02EA04 |
    STZ.W $7509,X                 ;$02EA05 |
    LDA.W #$512E                  ;$02EA08 |
    LDX.W #$00C4                  ;$02EA0B |
    JSL.L SetScriptPointer        ;$02EA0E |
    LDA.W #$EA18                  ;$02EA12 |
    STA.W Obj_TickCallbackAddr,Y  ;$02EA15 |
    JSL.L CODE_FL_03D502          ;$02EA18 |
    BCC CODE_02EA28               ;$02EA1C |
    LDA.W #$519C                  ;$02EA1E |
    LDX.W #$00C4                  ;$02EA21 |
    JSL.L SetScriptPointer        ;$02EA24 |

CODE_02EA28:
    JSL.L AS_BeginAltInterpreter  ;$02EA28 |
    BCS CODE_02EA42               ;$02EA2C |
    JSL.L CODE_FL_03BA6C          ;$02EA2E |
    LDA.W Obj_VAR4,Y              ;$02EA32 |
    BPL CODE_02EA3F               ;$02EA35 |
    LDA.W $36EA,Y                 ;$02EA37 |
    BEQ CODE_02EA42               ;$02EA3A |
    JMP.W CODE_JP_029EFA          ;$02EA3C |

CODE_02EA3F:
    JMP.W CODE_JP_028DA5          ;$02EA3F |

CODE_02EA42:
    JMP.W CODE_JP_029ED4          ;$02EA42 |
    LDA.W #$51CA                  ;$02EA45 |
    LDX.W #$00C4                  ;$02EA48 |
    JSL.L SetScriptPointer        ;$02EA4B |
    LDA.W #$EA55                  ;$02EA4F |
    STA.W Obj_TickCallbackAddr,Y  ;$02EA52 |
    JSL.L AS_BeginAltInterpreter  ;$02EA55 |
    BCS CODE_02EA81               ;$02EA59 |
    LDX.W #$0008                  ;$02EA5B |
    LDY.W #$0004                  ;$02EA5E |
    JSL.L CODE_FL_03ADD1          ;$02EA61 |
    JSL.L CODE_FL_03B3F0          ;$02EA65 |
    BEQ CODE_02EA7B               ;$02EA69 |
    LDA.W Obj_VAR4,Y              ;$02EA6B |
    BEQ CODE_02EA78               ;$02EA6E |
    LDA.W $36EA,Y                 ;$02EA70 |
    BEQ CODE_02EA81               ;$02EA73 |
    JMP.W CODE_JP_029EFA          ;$02EA75 |

CODE_02EA78:
    JMP.W CODE_JP_028DA5          ;$02EA78 |

CODE_02EA7B:
    LDA.W #$EBA3                  ;$02EA7B |
    JMP.W DATA8_029E38            ;$02EA7E |

CODE_02EA81:
    JMP.W CODE_JP_029ED4          ;$02EA81 |
    LDA.W #$523C                  ;$02EA84 |
    LDX.W #$00C4                  ;$02EA87 |
    JSL.L SetScriptPointer        ;$02EA8A |
    LDA.W #$EA94                  ;$02EA8E |
    STA.W Obj_TickCallbackAddr,Y  ;$02EA91 |
    JSL.L AS_BeginAltInterpreter  ;$02EA94 |
    BCS CODE_02EAA1               ;$02EA98 |
    JSL.L CODE_FL_03BB08          ;$02EA9A |
    JMP.W CODE_JP_028DA5          ;$02EA9E |

CODE_02EAA1:
    JMP.W CODE_JP_029EE7          ;$02EAA1 |
    LDA.W #$52AF                  ;$02EAA4 |
    LDX.W #$00C4                  ;$02EAA7 |
    JSL.L SetScriptPointer        ;$02EAAA |
    LDA.W #$EAB4                  ;$02EAAE |
    STA.W Obj_TickCallbackAddr,Y  ;$02EAB1 |
    JSL.L AS_BeginAltInterpreter  ;$02EAB4 |
    BCS CODE_02EAC1               ;$02EAB8 |
    JSL.L CODE_FL_03BB08          ;$02EABA |
    JMP.W CODE_JP_028DA5          ;$02EABE |

CODE_02EAC1:
    JSL.L CODE_FL_03BD4F          ;$02EAC1 |
    JMP.W CODE_JP_029EE7          ;$02EAC5 |
    LDA.W #$0300                  ;$02EAC8 |
    STA.W Obj_YSpeed,Y            ;$02EACB |
    LDA.W #$0180                  ;$02EACE |
    STA.W $37A2,Y                 ;$02EAD1 |
    JSL.L CODE_FL_03AC95          ;$02EAD4 |
    LDA.W #$52FC                  ;$02EAD8 |
    LDX.W #$00C4                  ;$02EADB |
    JSL.L SetScriptPointer        ;$02EADE |
    LDA.W #$EAE8                  ;$02EAE2 |
    STA.W Obj_TickCallbackAddr,Y  ;$02EAE5 |
    JSL.L AS_BeginAltInterpreter  ;$02EAE8 |
    JSL.L CODE_FL_03A4A4          ;$02EAEC |
    JSL.L CODE_FL_03B6AB          ;$02EAF0 |
    BNE CODE_02EB02               ;$02EAF4 |
    JSL.L CODE_FL_03D524          ;$02EAF6 |
    BCS CODE_02EB05               ;$02EAFA |
    JSR.W CODE_FN_0299B5          ;$02EAFC |
    JMP.W CODE_JP_028DA5          ;$02EAFF |

CODE_02EB02:
    JMP.W CODE_JP_029E53          ;$02EB02 |

CODE_02EB05:
    JMP.W CODE_JP_029E98          ;$02EB05 |
    LDA.W #$0001                  ;$02EB08 |
    STA.W $7441,Y                 ;$02EB0B |
    STA.W $7449,Y                 ;$02EB0E |
    STA.W $740B,Y                 ;$02EB11 |
    LDA.W #$0004                  ;$02EB14 |
    STA.W $747D,Y                 ;$02EB17 |
    LDA.W #$533C                  ;$02EB1A |
    LDX.W #$00C4                  ;$02EB1D |
    JSL.L SetScriptPointer        ;$02EB20 |
    LDA.W #$EB2A                  ;$02EB24 |
    STA.W Obj_TickCallbackAddr,Y  ;$02EB27 |
    JSL.L AS_BeginAltInterpreter  ;$02EB2A |
    BCS CODE_02EB4C               ;$02EB2E |
    LDX.W #$0008                  ;$02EB30 |
    LDY.W #$0004                  ;$02EB33 |
    JSL.L CODE_FL_03ADD1          ;$02EB36 |
    JSL.L CODE_FL_03B3F0          ;$02EB3A |
    BEQ CODE_02EB43               ;$02EB3E |
    JMP.W CODE_JP_028DA5          ;$02EB40 |

CODE_02EB43:
    LDA.W #$0000                  ;$02EB43 |
    STA.W $747D,Y                 ;$02EB46 |
    JMP.W CODE_JP_029E98          ;$02EB49 |

CODE_02EB4C:
    JSL.L CODE_FL_03D534          ;$02EB4C |
    BCS CODE_02EB65               ;$02EB50 |
    LDA.W #$0006                  ;$02EB52 |
    JSL.L CODE_FL_03CCE1          ;$02EB55 |
    LDA.W #$537B                  ;$02EB59 |
    LDX.W #$00C4                  ;$02EB5C |
    JSL.L SetScriptPointer        ;$02EB5F |
    BRA CODE_02EB76               ;$02EB63 |

CODE_02EB65:
    LDA.W #$0005                  ;$02EB65 |
    JSL.L CODE_FL_03CCE1          ;$02EB68 |
    LDA.W #$5392                  ;$02EB6C |
    LDX.W #$00C4                  ;$02EB6F |
    JSL.L SetScriptPointer        ;$02EB72 |

CODE_02EB76:
    LDA.W #$EB7C                  ;$02EB76 |
    STA.W Obj_TickCallbackAddr,Y  ;$02EB79 |
    JSL.L AS_BeginAltInterpreter  ;$02EB7C |
    BCS CODE_02EBA0               ;$02EB80 |
    LDX.W #$0008                  ;$02EB82 |
    LDY.W #$0004                  ;$02EB85 |
    JSL.L CODE_FL_03ADD1          ;$02EB88 |
    JSL.L CODE_FL_03B3F0          ;$02EB8C |
    LDA.W Obj_VAR4,Y              ;$02EB90 |
    BEQ CODE_02EB9D               ;$02EB93 |
    LDA.W $36EA,Y                 ;$02EB95 |
    BEQ CODE_02EBA0               ;$02EB98 |
    JMP.W CODE_JP_029EFA          ;$02EB9A |

CODE_02EB9D:
    JMP.W CODE_JP_028DA5          ;$02EB9D |

CODE_02EBA0:
    JMP.W CODE_JP_029ED4          ;$02EBA0 |

CODE_JP_02EBA3:
    LDX.W #$0012                  ;$02EBA3 |
    JSL.L CODE_FL_038DBA          ;$02EBA6 |
    LDA.W #$FE01                  ;$02EBAA |
    STA.W $74CD,Y                 ;$02EBAD |
    LDA.W $36FA,Y                 ;$02EBB0 |
    STA.W $7509,Y                 ;$02EBB3 |
    TYX                           ;$02EBB6 |
    STZ.W $7541,X                 ;$02EBB7 |
    LDA.W #$00A0                  ;$02EBBA |
    STA.W Obj_YSpeed,Y            ;$02EBBD |
    LDA.W #$53A6                  ;$02EBC0 |
    LDX.W #$00C4                  ;$02EBC3 |
    JSL.L SetScriptPointer        ;$02EBC6 |
    LDA.W #$EBD0                  ;$02EBCA |
    STA.W Obj_TickCallbackAddr,Y  ;$02EBCD |
    JSL.L AS_BeginAltInterpreter  ;$02EBD0 |
    LDX.W #$0028                  ;$02EBD4 |
    LDY.W #$0000                  ;$02EBD7 |
    JSL.L CODE_FL_03ADD1          ;$02EBDA |
    LDA.W #$0AC4                  ;$02EBDE |
    LDX.W #$0AD8                  ;$02EBE1 |
    JSL.L CODE_FL_0395BA          ;$02EBE4 |
    JSL.L CODE_FL_03B6AB          ;$02EBE8 |
    BNE CODE_02EC00               ;$02EBEC |
    JSR.W CODE_FN_029846          ;$02EBEE |
    JSR.W CODE_FN_029977          ;$02EBF1 |
    JSR.W CODE_FN_0299B5          ;$02EBF4 |
    JSL.L CODE_FL_03D53F          ;$02EBF7 |
    BCS CODE_02EC03               ;$02EBFB |
    JMP.W CODE_JP_028DA5          ;$02EBFD |

CODE_02EC00:
    JMP.W CODE_JP_029E53          ;$02EC00 |

CODE_02EC03:
    JMP.W CODE_JP_029E98          ;$02EC03 |
    LDA.W #$53BB                  ;$02EC06 |
    LDX.W #$00C4                  ;$02EC09 |
    JSL.L SetScriptPointer        ;$02EC0C |
    LDA.W #$EC16                  ;$02EC10 |
    STA.W Obj_TickCallbackAddr,Y  ;$02EC13 |
    JSL.L AS_BeginAltInterpreter  ;$02EC16 |
    BCS CODE_02EC23               ;$02EC1A |
    JSL.L CODE_FL_03BA50          ;$02EC1C |
    JMP.W CODE_JP_028DA5          ;$02EC20 |

CODE_02EC23:
    JMP.W CODE_JP_028CB3          ;$02EC23 |
    LDA.W #$0180                  ;$02EC26 |
    STA.W Obj_YSpeed,Y            ;$02EC29 |
    LDA.W #$00C0                  ;$02EC2C |
    STA.W $37A2,Y                 ;$02EC2F |
    JSL.L CODE_FL_03AC95          ;$02EC32 |
    LDA.W #$540A                  ;$02EC36 |
    LDX.W #$00C4                  ;$02EC39 |
    JSL.L SetScriptPointer        ;$02EC3C |
    LDA.W #$EC46                  ;$02EC40 |
    STA.W Obj_TickCallbackAddr,Y  ;$02EC43 |
    JSL.L AS_BeginAltInterpreter  ;$02EC46 |
    JSL.L CODE_FL_03A4A4          ;$02EC4A |
    JSL.L CODE_FL_03B6AB          ;$02EC4E |
    BNE CODE_02EC5D               ;$02EC52 |
    JSL.L CODE_FL_03D524          ;$02EC54 |
    BCS CODE_02EC66               ;$02EC58 |
    JMP.W CODE_JP_028DA5          ;$02EC5A |

CODE_02EC5D:
    LDA.W #$8CB3                  ;$02EC5D |
    STA.W Obj_TickCallbackAddr,Y  ;$02EC60 |
    JMP.W CODE_JP_028DD9          ;$02EC63 |

CODE_02EC66:
    JMP.W CODE_JP_028CB3          ;$02EC66 |
    JSL.L CODE_FL_00A331          ;$02EC69 |
    JSL.L CODE_FL_0397D1          ;$02EC6D |
    LDA.W #$0001                  ;$02EC71 |
    STA.W $7455,Y                 ;$02EC74 |
    STA.W $7449,Y                 ;$02EC77 |
    STA.W $7441,Y                 ;$02EC7A |
    JSL.L CODE_FL_03ACDE          ;$02EC7D |
    LDA.W #$0000                  ;$02EC81 |
    STA.W $35E3,Y                 ;$02EC84 |
    LDA.W $7509,Y                 ;$02EC87 |
    AND.W #$FFFE                  ;$02EC8A |
    CMP.W #$0005                  ;$02EC8D |
    BCC CODE_02EC95               ;$02EC90 |
    LDA.W #$0004                  ;$02EC92 |

CODE_02EC95:
    TAX                           ;$02EC95 |
    JMP.W (DATA8_02EC99,X)        ;$02EC96 |

DATA8_02EC99:
    db $9F,$EC,$0A,$ED,$63,$ED    ;$02EC99 |
    LDA.W #$0000                  ;$02EC9F |
    JSL.L CODE_FL_00CE67          ;$02ECA2 |
    LDA.W #$0000                  ;$02ECA6 |
    JSL.L PlaySFX                 ;$02ECA9 |
    LDY.B $39                     ;$02ECAD |
    LDA.W #$000E                  ;$02ECAF |
    JSL.L CODE_FL_00D2FD          ;$02ECB2 |
    LDY.B $39                     ;$02ECB6 |
    LDA.W #$0000                  ;$02ECB8 |
    LDX.W #$86CA                  ;$02ECBB |
    JSL.L CODE_FL_03D687          ;$02ECBE |
    LDA.W #$0000                  ;$02ECC2 |
    STA.B IdentifySNES            ;$02ECC5 |
    LDA.W #$0000                  ;$02ECC7 |
    LDX.W #$0000                  ;$02ECCA |
    LDY.W #$0002                  ;$02ECCD |
    JSL.L CODE_FL_038016          ;$02ECD0 |
    LDA.W #$57E7                  ;$02ECD4 |
    LDX.W #$00C4                  ;$02ECD7 |
    JSL.L SetScriptPointer        ;$02ECDA |
    LDA.W #$ECE4                  ;$02ECDE |
    STA.W Obj_TickCallbackAddr,Y  ;$02ECE1 |
    JSL.L AS_BeginAltInterpreter  ;$02ECE4 |
    BCS CODE_02ECF1               ;$02ECE8 |
    JSL.L CODE_FL_03A4A4          ;$02ECEA |
    JMP.W CODE_JP_028DD9          ;$02ECEE |

CODE_02ECF1:
    JSL.L CODE_FL_00A34C          ;$02ECF1 |
    LDY.B $39                     ;$02ECF5 |
    LDA.W $7509,Y                 ;$02ECF7 |
    CLC                           ;$02ECFA |
    ADC.W #$0002                  ;$02ECFB |
    STA.W $7509,Y                 ;$02ECFE |
    LDA.W #$80AE                  ;$02ED01 |
    STA.W Obj_TickCallbackAddr,Y  ;$02ED04 |
    JMP.W CODE_JP_028DD9          ;$02ED07 |
    LDA.W #$0000                  ;$02ED0A |
    JSL.L CODE_FL_00CE67          ;$02ED0D |
    LDA.W #$0000                  ;$02ED11 |
    JSL.L PlaySFX                 ;$02ED14 |
    LDY.B $39                     ;$02ED18 |
    LDA.W #$000F                  ;$02ED1A |
    JSL.L CODE_FL_00D2FD          ;$02ED1D |
    LDY.B $39                     ;$02ED21 |
    LDA.W #$0000                  ;$02ED23 |
    LDX.W #$86DC                  ;$02ED26 |
    JSL.L CODE_FL_03D687          ;$02ED29 |
    LDA.W #$5868                  ;$02ED2D |
    LDX.W #$00C4                  ;$02ED30 |
    JSL.L SetScriptPointer        ;$02ED33 |
    LDA.W #$ED3D                  ;$02ED37 |
    STA.W Obj_TickCallbackAddr,Y  ;$02ED3A |
    JSL.L AS_BeginAltInterpreter  ;$02ED3D |
    BCS CODE_02ED4A               ;$02ED41 |
    JSL.L CODE_FL_03A4A4          ;$02ED43 |
    JMP.W CODE_JP_028DD9          ;$02ED47 |

CODE_02ED4A:
    JSL.L CODE_FL_00A34C          ;$02ED4A |
    LDY.B $39                     ;$02ED4E |
    LDA.W $7509,Y                 ;$02ED50 |
    CLC                           ;$02ED53 |
    ADC.W #$0002                  ;$02ED54 |
    STA.W $7509,Y                 ;$02ED57 |
    LDA.W #$80AE                  ;$02ED5A |
    STA.W Obj_TickCallbackAddr,Y  ;$02ED5D |
    JMP.W CODE_JP_028DD9          ;$02ED60 |
    LDA.W #$0000                  ;$02ED63 |
    JSL.L CODE_FL_00CE67          ;$02ED66 |
    LDA.W #$0000                  ;$02ED6A |
    JSL.L PlaySFX                 ;$02ED6D |
    LDY.B $39                     ;$02ED71 |
    LDA.W #$0010                  ;$02ED73 |
    JSL.L CODE_FL_00D2FD          ;$02ED76 |
    LDY.B $39                     ;$02ED7A |
    LDA.W #$0000                  ;$02ED7C |
    LDX.W #$86EE                  ;$02ED7F |
    JSL.L CODE_FL_03D687          ;$02ED82 |
    LDA.W #$5902                  ;$02ED86 |
    LDX.W #$00C4                  ;$02ED89 |
    JSL.L SetScriptPointer        ;$02ED8C |
    LDA.W #$ED96                  ;$02ED90 |
    STA.W Obj_TickCallbackAddr,Y  ;$02ED93 |
    JSL.L AS_BeginAltInterpreter  ;$02ED96 |
    BCS CODE_02EDA3               ;$02ED9A |
    JSL.L CODE_FL_03A4A4          ;$02ED9C |
    JMP.W CODE_JP_028DD9          ;$02EDA0 |

CODE_02EDA3:
    JSL.L CODE_FL_00A34C          ;$02EDA3 |
    LDY.B $39                     ;$02EDA7 |
    LDA.W #$0000                  ;$02EDA9 |
    JSL.L CODE_FL_029C71          ;$02EDAC |
    JMP.W CODE_JP_029ED4          ;$02EDB0 |
    LDA.W #$000A                  ;$02EDB3 |
    LDX.W #$001F                  ;$02EDB6 |
    JSL.L CODE_FL_009AEB          ;$02EDB9 |
    RTL                           ;$02EDBD |
    LDX.W $7509,Y                 ;$02EDBE |
    LDA.L DATA8_02EDD0,X          ;$02EDC1 |
    LDX.W #$0047                  ;$02EDC5 |
    JSL.L CODE_FL_009AEB          ;$02EDC8 |
    STA.W Obj_VAR4,Y              ;$02EDCC |
    RTL                           ;$02EDCF |

DATA8_02EDD0:
    db $02,$00,$04,$00,$06,$00    ;$02EDD0 |
    LDX.W Obj_VAR4,Y              ;$02EDD6 |
    INC.W Obj_VAR3,X              ;$02EDD9 |
    RTL                           ;$02EDDC |
    TYX                           ;$02EDDD |
    DEC.W Obj_VAR2,X              ;$02EDDE |
    BEQ CODE_02EDFD               ;$02EDE1 |
    BPL CODE_02EDEA               ;$02EDE3 |
    LDA.W #$0000                  ;$02EDE5 |
    BEQ CODE_02EDFD               ;$02EDE8 |

CODE_02EDEA:
    LDA.W $7481,Y                 ;$02EDEA |
    CMP.W $747D,Y                 ;$02EDED |
    BMI CODE_02EDF5               ;$02EDF0 |
    STA.W $747D,Y                 ;$02EDF2 |

CODE_02EDF5:
    LDA.W $7481,Y                 ;$02EDF5 |
    BNE CODE_02EDFD               ;$02EDF8 |
    STA.W $747D,Y                 ;$02EDFA |

CODE_02EDFD:
    RTL                           ;$02EDFD |

CODE_JP_02EDFE:
    LDX.W #$0030                  ;$02EDFE |
    JSL.L CODE_FL_038DBA          ;$02EE01 |
    JSL.L CODE_FL_03ACDE          ;$02EE05 |
    JSL.L CODE_FL_03AD1A          ;$02EE09 |
    JSL.L CODE_FL_03AD32          ;$02EE0D |
    LDA.W #$5B59                  ;$02EE11 |
    LDX.W #$00C4                  ;$02EE14 |
    JSL.L SetScriptPointer        ;$02EE17 |
    LDA.W #$EE21                  ;$02EE1B |
    STA.W Obj_TickCallbackAddr,Y  ;$02EE1E |
    LDA.W $36EA,Y                 ;$02EE21 |
    PHP                           ;$02EE24 |
    JSL.L AS_BeginAltInterpreter  ;$02EE25 |
    BCS CODE_02EE46               ;$02EE29 |
    LDX.W #$0008                  ;$02EE2B |
    LDY.W #$0004                  ;$02EE2E |
    JSL.L CODE_FL_03ADD1          ;$02EE31 |
    PLP                           ;$02EE35 |
    BEQ CODE_02EE3F               ;$02EE36 |
    JSL.L CODE_FL_03B3F0          ;$02EE38 |
    JMP.W CODE_JP_028DA5          ;$02EE3C |

CODE_02EE3F:
    JSL.L CODE_FL_03B414          ;$02EE3F |
    JMP.W CODE_JP_028DA5          ;$02EE43 |

CODE_02EE46:
    LDA.W #$0000                  ;$02EE46 |
    JSL.L CODE_FL_029C71          ;$02EE49 |
    PLP                           ;$02EE4D |
    BEQ CODE_02EE53               ;$02EE4E |
    JMP.W CODE_JP_0280AE          ;$02EE50 |

CODE_02EE53:
    JMP.W CODE_JP_02865E          ;$02EE53 |
    LDA.W #$0001                  ;$02EE56 |
    STA.W $7455,Y                 ;$02EE59 |
    STA.W $7449,Y                 ;$02EE5C |
    STA.W $7441,Y                 ;$02EE5F |
    JSR.W CODE_FN_02EF78          ;$02EE62 |
    BCS CODE_02EE6A               ;$02EE65 |
    JMP.W CODE_JP_02EE84          ;$02EE67 |

CODE_02EE6A:
    STZ.W ObjVar1_Temp            ;$02EE6A |
    LDY.B $39                     ;$02EE6D |
    LDA.W #$1200                  ;$02EE6F |
    LDX.W $36FA,Y                 ;$02EE72 |
    BPL CODE_02EE7A               ;$02EE75 |
    LDA.W #$EE00                  ;$02EE77 |

CODE_02EE7A:
    LDX.W #$0030                  ;$02EE7A |
    JSL.L CODE_FL_009AEB          ;$02EE7D |
    JMP.W CODE_JP_029ED4          ;$02EE81 |

CODE_JP_02EE84:
    JSL.L CODE_FL_03973E          ;$02EE84 |
    JSL.L CODE_FL_0397D1          ;$02EE88 |
    JSL.L CODE_FL_00A331          ;$02EE8C |
    LDA.W #$0000                  ;$02EE90 |
    STA.W $35E3,Y                 ;$02EE93 |
    JSL.L CODE_FL_03ACDE          ;$02EE96 |
    JSL.L CODE_FL_03AD1A          ;$02EE9A |
    JSL.L CODE_FL_03AD32          ;$02EE9E |
    JSL.L CODE_FL_03CBFF          ;$02EEA2 |
    BCS CODE_02EEAB               ;$02EEA6 |
    JMP.W CODE_JP_02EF3F          ;$02EEA8 |

CODE_02EEAB:
    LDA.W #$0000                  ;$02EEAB |
    STA.W $7481,Y                 ;$02EEAE |
    LDA.W #$0004                  ;$02EEB1 |
    STA.W $747D,Y                 ;$02EEB4 |
    LDA.W #$59B0                  ;$02EEB7 |
    LDX.W #$00C4                  ;$02EEBA |
    JSL.L SetScriptPointer        ;$02EEBD |
    LDA.W #$EEC7                  ;$02EEC1 |
    STA.W Obj_TickCallbackAddr,Y  ;$02EEC4 |
    STZ.W $7563                   ;$02EEC7 |
    JSL.L AS_BeginAltInterpreter  ;$02EECA |
    JSL.L CODE_FL_03A4A4          ;$02EECE |
    JSR.W CODE_FN_02EEDD          ;$02EED2 |
    BCS CODE_02EEDA               ;$02EED5 |
    JMP.W CODE_JP_028DD9          ;$02EED7 |

CODE_02EEDA:
    JMP.W CODE_JP_02EEEA          ;$02EEDA |

CODE_FN_02EEDD:
    CLC                           ;$02EEDD |
    LDA.W Obj_VAR4,Y              ;$02EEDE |
    BEQ CODE_02EEE9               ;$02EEE1 |
    LDA.W $7479,Y                 ;$02EEE3 |
    BNE CODE_02EEE9               ;$02EEE6 |
    SEC                           ;$02EEE8 |

CODE_02EEE9:
    RTS                           ;$02EEE9 |

CODE_JP_02EEEA:
    LDA.W #$59F4                  ;$02EEEA |
    LDX.W #$00C4                  ;$02EEED |
    JSL.L SetScriptPointer        ;$02EEF0 |
    LDA.W #$EEFA                  ;$02EEF4 |
    STA.W Obj_TickCallbackAddr,Y  ;$02EEF7 |
    STZ.W $7563                   ;$02EEFA |
    LDA.W $7481,Y                 ;$02EEFD |
    BNE CODE_02EF08               ;$02EF00 |
    TYX                           ;$02EF02 |
    DEC.W Obj_VAR3,X              ;$02EF03 |
    BEQ CODE_02EF2B               ;$02EF06 |

CODE_02EF08:
    JSL.L AS_BeginAltInterpreter  ;$02EF08 |
    JSL.L CODE_FL_03A4A4          ;$02EF0C |
    LDA.W Obj_VAR4,Y              ;$02EF10 |
    BEQ CODE_02EF28               ;$02EF13 |
    LDA.W #$0006                  ;$02EF15 |
    JSL.L CODE_FL_03CCE1          ;$02EF18 |
    LDA.W #$0000                  ;$02EF1C |
    STA.W Obj_VAR4,Y              ;$02EF1F |
    LDA.W #$0018                  ;$02EF22 |
    STA.W Obj_VAR3,Y              ;$02EF25 |

CODE_02EF28:
    JMP.W CODE_JP_028DD9          ;$02EF28 |

CODE_02EF2B:
    LDA.W #$007F                  ;$02EF2B |
    STA.W Obj_ZLayer,Y            ;$02EF2E |
    JSL.L CODE_FL_00A34C          ;$02EF31 |
    LDA.W #$0000                  ;$02EF35 |
    JSL.L CODE_FL_029C71          ;$02EF38 |
    JMP.W CODE_JP_029ED4          ;$02EF3C |

CODE_JP_02EF3F:
    LDA.W #$5A38                  ;$02EF3F |
    LDX.W #$00C4                  ;$02EF42 |
    JSL.L SetScriptPointer        ;$02EF45 |
    LDA.W #$EF4F                  ;$02EF49 |
    STA.W Obj_TickCallbackAddr,Y  ;$02EF4C |
    STZ.W $7563                   ;$02EF4F |
    JSL.L AS_BeginAltInterpreter  ;$02EF52 |
    BCS CODE_02EF5F               ;$02EF56 |
    JSL.L CODE_FL_03A4A4          ;$02EF58 |
    JMP.W CODE_JP_028DD9          ;$02EF5C |

CODE_02EF5F:
    JSL.L CODE_FL_00A34C          ;$02EF5F |
    JMP.W CODE_JP_029ED4          ;$02EF63 |
    LDA.W $36FA,Y                 ;$02EF66 |
    STA.W ObjVar1_Temp            ;$02EF69 |
    JSL.L AS_ReadByte_L           ;$02EF6C |
    LDX.W #$007B                  ;$02EF70 |
    JSL.L CODE_FL_009AEB          ;$02EF73 |
    RTL                           ;$02EF77 |

CODE_FN_02EF78:
    LDA.W $36FA,Y                 ;$02EF78 |
    BPL CODE_02EF9A               ;$02EF7B |
    JSR.W CODE_FN_02EFF2          ;$02EF7D |
    BCC CODE_02EF99               ;$02EF80 |
    LDA.W $36FA,Y                 ;$02EF82 |
    EOR.W #$8000                  ;$02EF85 |
    STA.W $36FA,Y                 ;$02EF88 |
    JSR.W CODE_FN_02EFB7          ;$02EF8B |
    BCC CODE_02EF99               ;$02EF8E |
    LDA.W $36FA,Y                 ;$02EF90 |
    EOR.W #$8000                  ;$02EF93 |
    STA.W $36FA,Y                 ;$02EF96 |

CODE_02EF99:
    RTS                           ;$02EF99 |

CODE_02EF9A:
    JSR.W CODE_FN_02EFB7          ;$02EF9A |
    BCC CODE_02EFB6               ;$02EF9D |
    LDA.W $36FA,Y                 ;$02EF9F |
    EOR.W #$8000                  ;$02EFA2 |
    STA.W $36FA,Y                 ;$02EFA5 |
    JSR.W CODE_FN_02EFF2          ;$02EFA8 |
    BCC CODE_02EFB6               ;$02EFAB |
    LDA.W $36FA,Y                 ;$02EFAD |
    EOR.W #$8000                  ;$02EFB0 |
    STA.W $36FA,Y                 ;$02EFB3 |

CODE_02EFB6:
    RTS                           ;$02EFB6 |

CODE_FN_02EFB7:
    LDA.W Obj_XPosition,Y         ;$02EFB7 |
    CLC                           ;$02EFBA |
    ADC.W #$0012                  ;$02EFBB |
    TAX                           ;$02EFBE |
    LDA.W Obj_YPosition,Y         ;$02EFBF |
    TAY                           ;$02EFC2 |
    PHX                           ;$02EFC3 |
    PHY                           ;$02EFC4 |
    JSL.L CODE_FL_01C723          ;$02EFC5 |
    STA.B IdentifySNES            ;$02EFC9 |
    TYX                           ;$02EFCB |
    LDA.L DATA8_02F02C,X          ;$02EFCC |
    LSR A                         ;$02EFD0 |
    BCC CODE_02EFDB               ;$02EFD1 |
    LDA.B IdentifySNES            ;$02EFD3 |
    CMP.W #$0008                  ;$02EFD5 |
    CLC                           ;$02EFD8 |
    BMI CODE_02EFEC               ;$02EFD9 |

CODE_02EFDB:
    PLY                           ;$02EFDB |
    PLX                           ;$02EFDC |
    JSL.L CODE_FL_01C362          ;$02EFDD |
    STA.B IdentifySNES            ;$02EFE1 |
    TYX                           ;$02EFE3 |
    LDA.L DATA8_02F036,X          ;$02EFE4 |
    LSR A                         ;$02EFE8 |
    LDY.B $39                     ;$02EFE9 |
    RTS                           ;$02EFEB |

CODE_02EFEC:
    PLA                           ;$02EFEC |
    PLA                           ;$02EFED |
    SEC                           ;$02EFEE |
    LDY.B $39                     ;$02EFEF |
    RTS                           ;$02EFF1 |

CODE_FN_02EFF2:
    LDA.W Obj_XPosition,Y         ;$02EFF2 |
    CLC                           ;$02EFF5 |
    ADC.W #$FFEE                  ;$02EFF6 |
    TAX                           ;$02EFF9 |
    LDA.W Obj_YPosition,Y         ;$02EFFA |
    TAY                           ;$02EFFD |
    PHX                           ;$02EFFE |
    PHY                           ;$02EFFF |
    JSL.L CODE_FL_01CA71          ;$02F000 |
    STA.B IdentifySNES            ;$02F004 |
    TYX                           ;$02F006 |
    LDA.L DATA8_02F02C,X          ;$02F007 |
    LSR A                         ;$02F00B |
    BCC CODE_02F015               ;$02F00C |
    LDA.B IdentifySNES            ;$02F00E |
    CMP.W #$FFF8                  ;$02F010 |
    BPL CODE_02F026               ;$02F013 |

CODE_02F015:
    PLY                           ;$02F015 |
    PLX                           ;$02F016 |
    JSL.L CODE_FL_01C362          ;$02F017 |
    STA.B IdentifySNES            ;$02F01B |
    TYX                           ;$02F01D |
    LDA.L DATA8_02F036,X          ;$02F01E |
    LSR A                         ;$02F022 |
    LDY.B $39                     ;$02F023 |
    RTS                           ;$02F025 |

CODE_02F026:
    PLA                           ;$02F026 |
    PLA                           ;$02F027 |
    SEC                           ;$02F028 |
    LDY.B $39                     ;$02F029 |
    RTS                           ;$02F02B |

DATA8_02F02C:
    db $00,$01,$00,$01,$01,$01,$01,$01;$02F02C |
    db $01,$01                    ;$02F034 |

DATA8_02F036:
    db $00,$00,$00,$00,$00,$00,$01,$00;$02F036 |
    db $00,$01                    ;$02F03E |
    JSL.L CODE_FL_00A331          ;$02F040 |
    JSL.L CODE_FL_0397D1          ;$02F044 |
    LDA.W #$0001                  ;$02F048 |
    STA.W $7455,Y                 ;$02F04B |
    STA.W $7449,Y                 ;$02F04E |
    STA.W $7441,Y                 ;$02F051 |
    JSL.L CODE_FL_03ACDE          ;$02F054 |
    JSL.L CODE_FL_03AD1A          ;$02F058 |
    LDA.W #$0000                  ;$02F05C |
    STA.W $35E3,Y                 ;$02F05F |
    LDA.W #$0000                  ;$02F062 |
    STA.W $7509,Y                 ;$02F065 |
    LDA.W #$5B9D                  ;$02F068 |
    LDX.W #$00C4                  ;$02F06B |
    JSL.L SetScriptPointer        ;$02F06E |
    LDA.W #$F078                  ;$02F072 |
    STA.W Obj_TickCallbackAddr,Y  ;$02F075 |
    JSL.L AS_BeginAltInterpreter  ;$02F078 |
    BCS CODE_02F088               ;$02F07C |
    JSL.L CODE_FL_03A4A4          ;$02F07E |
    JSR.W CODE_FN_02F0A0          ;$02F082 |
    JMP.W CODE_JP_028DD9          ;$02F085 |

CODE_02F088:
    LDX.W Obj_VAR3,Y              ;$02F088 |
    BMI CODE_02F090               ;$02F08B |
    INC.W Obj_VAR3,X              ;$02F08D |

CODE_02F090:
    JSL.L CODE_FL_00A34C          ;$02F090 |
    LDY.B $39                     ;$02F094 |
    LDA.W #$0000                  ;$02F096 |
    JSL.L CODE_FL_029C71          ;$02F099 |
    JMP.W CODE_JP_029ED4          ;$02F09D |

CODE_FN_02F0A0:
    LDX.B $39                     ;$02F0A0 |
    LDA.W Obj_VAR2,X              ;$02F0A2 |
    BEQ CODE_02F0BF               ;$02F0A5 |
    DEC.W $7509,X                 ;$02F0A7 |
    BPL CODE_02F0BF               ;$02F0AA |
    LDA.W #$0003                  ;$02F0AC |
    STA.W $7509,X                 ;$02F0AF |
    LDA.W Obj_VAR2,X              ;$02F0B2 |
    INC.W Obj_VAR2,X              ;$02F0B5 |
    LDX.W #$0074                  ;$02F0B8 |
    JSL.L CODE_FL_009AEB          ;$02F0BB |

CODE_02F0BF:
    RTS                           ;$02F0BF |
    LDA.W #$0000                  ;$02F0C0 |
    LDX.W #$0047                  ;$02F0C3 |
    JSL.L CODE_FL_009AEB          ;$02F0C6 |
    STA.W Obj_VAR3,Y              ;$02F0CA |
    RTL                           ;$02F0CD |
    JSL.L CODE_FL_03ACDE          ;$02F0CE |
    JSL.L CODE_FL_0397D1          ;$02F0D2 |
    LDA.W #$0004                  ;$02F0D6 |
    STA.W $7509,Y                 ;$02F0D9 |
    LDA.W #$0000                  ;$02F0DC |
    STA.W $7515,Y                 ;$02F0DF |
    LDA.W #$0001                  ;$02F0E2 |
    STA.W $7455,Y                 ;$02F0E5 |
    STA.W $7449,Y                 ;$02F0E8 |
    STA.W $7441,Y                 ;$02F0EB |
    LDA.W #$F24F                  ;$02F0EE |
    LDX.W #$0002                  ;$02F0F1 |
    JSL.L SA1_ExecuteSNES         ;$02F0F4 |
    LDA.W #$0000                  ;$02F0F8 |
    STA.W $35E3,Y                 ;$02F0FB |
    LDA.W #$5A7C                  ;$02F0FE |
    LDX.W #$00C4                  ;$02F101 |
    JSL.L SetScriptPointer        ;$02F104 |
    LDA.W #$F10E                  ;$02F108 |
    STA.W Obj_TickCallbackAddr,Y  ;$02F10B |
    JSL.L AS_BeginAltInterpreter  ;$02F10E |
    BCS CODE_02F123               ;$02F112 |
    JSL.L CODE_FL_03A4A4          ;$02F114 |
    JSL.L CODE_FL_00A8C6          ;$02F118 |
    JSL.L CODE_FL_02F168          ;$02F11C |
    JMP.W CODE_JP_028DD9          ;$02F120 |

CODE_02F123:
    LDA.W #$F268                  ;$02F123 |
    LDX.W #$0002                  ;$02F126 |
    JSL.L SA1_ExecuteSNES         ;$02F129 |
    JSL.L CODE_FL_00A34C          ;$02F12D |
    LDA.W #$0000                  ;$02F131 |
    JSL.L CODE_FL_029C71          ;$02F134 |
    JMP.W CODE_JP_029ED4          ;$02F138 |
    JSL.L CODE_FL_02F1E5          ;$02F13B |
    CMP.W #$0004                  ;$02F13F |
    BCS CODE_02F167               ;$02F142 |
    LDA.W Obj_XPositionMirror,Y   ;$02F144 |
    SEC                           ;$02F147 |
    SBC.W $735E                   ;$02F148 |
    TAX                           ;$02F14B |
    LDA.W Obj_YPositionMirror,Y   ;$02F14C |
    SEC                           ;$02F14F |
    SBC.W $7360                   ;$02F150 |
    TAY                           ;$02F153 |
    LDA.W $7B33                   ;$02F154 |
    BNE CODE_02F160               ;$02F157 |
    LDA.W #$0012                  ;$02F159 |
    JML.L CODE_FL_05E690          ;$02F15C |

CODE_02F160:
    LDA.W #$001B                  ;$02F160 |
    JSL.L CODE_FL_05E690          ;$02F163 |

CODE_02F167:
    RTL                           ;$02F167 |

CODE_FL_02F168:
    JSL.L CODE_FL_02F1E5          ;$02F168 |
    TAX                           ;$02F16C |
    JMP.W (DATA8_02F170,X)        ;$02F16D |

DATA8_02F170:
    db $76,$F1,$B7,$F1            ;$02F170 |
    LDA.W AS_Script_Pointers_index57 ;$02F174 |
    ORA.W #$E275                  ;$02F177 |
    JSR.W LOOSE_OP_02C23A         ;$02F17A |
    JSR.W $21D0                   ;$02F17D |
    CLC                           ;$02F180 |
    ADC.W #$0200                  ;$02F181 |
    XBA                           ;$02F184 |
    CMP.W #$0008                  ;$02F185 |
    BCC CODE_02F18D               ;$02F188 |
    LDA.W #$0000                  ;$02F18A |

CODE_02F18D:
    TAX                           ;$02F18D |
    ORA.W #$0400                  ;$02F18E |
    XBA                           ;$02F191 |
    PHA                           ;$02F192 |
    LDA.L DATA8_02F1A5,X          ;$02F193 |
    LDX.W #$0006                  ;$02F197 |
    JSL.L LoadDMATable            ;$02F19A |
    LDY.B $39                     ;$02F19E |
    PLA                           ;$02F1A0 |
    STA.W $7509,Y                 ;$02F1A1 |
    RTL                           ;$02F1A4 |

DATA8_02F1A5:
    db $83,$CA,$8C,$CA,$95,$CA,$9E,$CA;$02F1A5 |
    LDA.W #$F1B8                  ;$02F1AD |
    LDX.W #$0002                  ;$02F1B0 |
    JSL.L SA1_ExecuteSNES         ;$02F1B3 |
    RTL                           ;$02F1B7 |
    LDY.B $39                     ;$02F1B8 |
    LDA.W $7515,Y                 ;$02F1BA |
    DEC A                         ;$02F1BD |
    BPL CODE_02F1C3               ;$02F1BE |
    LDA.W #$0004                  ;$02F1C0 |

CODE_02F1C3:
    STA.W $7515,Y                 ;$02F1C3 |
    AND.W #$00FE                  ;$02F1C6 |
    TAX                           ;$02F1C9 |
    LDA.L DATA8_02F1D9,X          ;$02F1CA |
    LDX.W #$0002                  ;$02F1CE |
    LDY.W #$0001                  ;$02F1D1 |
    JSL.L WritePal                ;$02F1D4 |
    RTL                           ;$02F1D8 |

DATA8_02F1D9:
    db $DF,$F1,$E1,$F1,$E3,$F1,$FF,$7F;$02F1D9 |
    db $00,$00,$00,$7C            ;$02F1E1 |

CODE_FL_02F1E5:
    LDA.W $7B33                   ;$02F1E5 |
    BEQ CODE_02F1FD               ;$02F1E8 |
    LDX.W #$0004                  ;$02F1EA |
    CMP.W #$0055                  ;$02F1ED |
    BEQ CODE_02F1FA               ;$02F1F0 |
    CMP.W #$0056                  ;$02F1F2 |
    BEQ CODE_02F1FA               ;$02F1F5 |
    LDX.W #$0002                  ;$02F1F7 |

CODE_02F1FA:
    TXA                           ;$02F1FA |
    SEC                           ;$02F1FB |
    RTL                           ;$02F1FC |

CODE_02F1FD:
    LDX.W #$0000                  ;$02F1FD |
    TXA                           ;$02F200 |
    CLC                           ;$02F201 |
    RTL                           ;$02F202 |
    LDA.W #$0006                  ;$02F203 |
    LDX.W #$CE0F                  ;$02F206 |
    LDY.W DecompressedDataDest    ;$02F209 |
    STY.B $34                     ;$02F20C |
    PEA.W $007E                   ;$02F20E |
    PLB                           ;$02F211 |
    JSL.L DecompressData          ;$02F212 |
    PLB                           ;$02F216 |
    STY.W DecompressedDataDest    ;$02F217 |
    LDA.W #$0003                  ;$02F21A |
    STA.B $31                     ;$02F21D |
    LDA.W #$0800                  ;$02F21F |
    STA.B $32                     ;$02F222 |
    LDA.W #$007E                  ;$02F224 |
    STA.B P1_ResetRepeat          ;$02F227 |
    LDA.W #$5000                  ;$02F229 |
    STA.B $37                     ;$02F22C |
    JSL.L WriteToDMABuffer        ;$02F22E |
    LDA.W #$0003                  ;$02F232 |
    STA.B $31                     ;$02F235 |
    LDA.W #$00F0                  ;$02F237 |
    STA.B $32                     ;$02F23A |
    LDA.W #$CAAF                  ;$02F23C |
    STA.B $34                     ;$02F23F |
    LDA.W #$0006                  ;$02F241 |
    STA.B P1_ResetRepeat          ;$02F244 |
    LDA.W #$4000                  ;$02F246 |
    STA.B $37                     ;$02F249 |
    JML.L WriteToDMABuffer        ;$02F24B |
    LDA.W Standard_Palette        ;$02F24F |
    STA.W $75F3                   ;$02F252 |
    LDA.W $0502                   ;$02F255 |
    STA.W $75F5                   ;$02F258 |
    LDA.W $0504                   ;$02F25B |
    STA.W $75F7                   ;$02F25E |
    LDA.W $0506                   ;$02F261 |
    STA.W $75F9                   ;$02F264 |
    RTL                           ;$02F267 |
    LDA.W $75F3                   ;$02F268 |
    STA.W Standard_Palette        ;$02F26B |
    LDA.W $75F5                   ;$02F26E |
    STA.W $0502                   ;$02F271 |
    LDA.W $75F7                   ;$02F274 |
    STA.W $0504                   ;$02F277 |
    LDA.W $75F9                   ;$02F27A |
    STA.W $0506                   ;$02F27D |
    RTL                           ;$02F280 |
    db $00,$00,$00,$00,$00,$00,$01,$01;$02F281 |
    db $03,$02,$04,$06,$06,$04,$08,$0C;$02F289 |
    db $00,$00,$00,$00,$00,$00,$01,$01;$02F291 |
    db $03,$02,$07,$04,$07,$04,$0F,$08;$02F299 |
    db $00,$00,$3E,$3E,$E5,$C3,$03,$81;$02F2A1 |
    db $33,$01,$31,$03,$01,$03,$03,$01;$02F2A9 |
    db $00,$00,$3E,$3E,$FF,$C1,$FF,$01;$02F2B1 |
    db $CF,$01,$CF,$01,$FF,$01,$FF,$01;$02F2B9 |
    db $00,$00,$00,$00,$F9,$F9,$B7,$36;$02F2C1 |
    db $65,$7D,$DB,$E7,$DB,$E7,$67,$7F;$02F2C9 |
    db $00,$00,$00,$00,$F9,$F9,$CE,$FF;$02F2D1 |
    db $83,$FF,$00,$E7,$00,$E7,$80,$FF;$02F2D9 |
    db $00,$00,$F0,$F0,$68,$68,$FC,$84;$02F2E1 |
    db $F4,$84,$74,$94,$64,$24,$C4,$CC;$02F2E9 |
    db $00,$00,$F0,$F0,$68,$98,$84,$0C;$02F2F1 |
    db $84,$0C,$94,$8C,$A4,$DC,$4C,$FC;$02F2F9 |
    db $1F,$1F,$31,$23,$6C,$40,$AC,$C0;$02F301 |
    db $A0,$C0,$54,$63,$3F,$3F,$1F,$17;$02F309 |
    db $1F,$1F,$3F,$21,$73,$40,$F3,$80;$02F311 |
    db $FF,$80,$7F,$61,$3F,$3F,$1F,$17;$02F319 |
    db $FF,$CE,$FF,$FE,$FF,$FE,$7F,$3D;$02F321 |
    db $0F,$1F,$85,$03,$B0,$C0,$3E,$3E;$02F329 |
    db $CE,$4E,$FE,$7E,$FE,$FE,$FD,$3C;$02F331 |
    db $FF,$0F,$FF,$01,$FF,$80,$FF,$FE;$02F339 |
    db $EF,$63,$F9,$78,$F9,$F8,$FB,$B8;$02F341 |
    db $B3,$B1,$CF,$C7,$3F,$6A,$67,$30;$02F349 |
    db $63,$5F,$78,$47,$F8,$47,$B8,$C7;$02F351 |
    db $B1,$CF,$C7,$FE,$EA,$3C,$F0,$38;$02F359 |
    db $FC,$E4,$E4,$62,$EA,$4A,$DA,$CA;$02F361 |
    db $FE,$4A,$FC,$14,$FC,$6C,$BA,$BA;$02F369 |
    db $E4,$FC,$62,$FE,$4A,$F6,$CA,$E6;$02F371 |
    db $4A,$86,$14,$0C,$6C,$1C,$B6,$7E;$02F379 |
    db $5E,$7F,$40,$7F,$50,$6F,$50,$74;$02F381 |
    db $44,$64,$4C,$46,$2A,$2A,$23,$33;$02F389 |
    db $60,$40,$78,$70,$7F,$4E,$6B,$54;$02F391 |
    db $7B,$54,$79,$76,$35,$3E,$3C,$2F;$02F399 |
    db $32,$CF,$00,$F7,$04,$F9,$00,$45;$02F3A1 |
    db $45,$C5,$45,$EF,$EE,$EE,$F3,$F3;$02F3A9 |
    db $01,$01,$0F,$03,$FF,$01,$BB,$44;$02F3B1 |
    db $3A,$C4,$10,$EF,$11,$EF,$0C,$FE;$02F3B9 |
    db $D1,$20,$8F,$30,$E0,$FF,$7F,$DD;$02F3C1 |
    db $5F,$CF,$2F,$66,$07,$61,$7B,$F0;$02F3C9 |
    db $3F,$40,$3F,$60,$FF,$30,$DD,$BF;$02F3D1 |
    db $CF,$BD,$E6,$DD,$E1,$FE,$F0,$7E;$02F3D9 |
    db $BA,$42,$3B,$C3,$7D,$C5,$FD,$C5;$02F3E1 |
    db $FD,$C7,$FD,$CF,$DC,$CE,$FA,$6A;$02F3E9 |
    db $C1,$27,$C0,$27,$C6,$63,$C6,$E3;$02F3F1 |
    db $C6,$E3,$CE,$E3,$CF,$E3,$6B,$C7;$02F3F9 |
    db $00,$00,$80,$80,$80,$80,$C0,$C0;$02F401 |
    db $C0,$C0,$A0,$A0,$F0,$F0,$C8,$C8;$02F409 |
    db $00,$00,$80,$80,$80,$80,$C0,$C0;$02F411 |
    db $C0,$C0,$E0,$E0,$B0,$F0,$A8,$F8;$02F419 |
    db $00,$00,$00,$00,$00,$00,$00,$00;$02F421 |
    db $00,$00,$00,$00,$00,$00,$00,$00;$02F429 |
    db $00,$00,$00,$00,$00,$00,$00,$00;$02F431 |
    db $00,$00,$00,$00,$00,$00,$00,$00;$02F439 |
    db $00,$00,$00,$00,$00,$00,$00,$00;$02F441 |
    db $00,$00,$00,$00,$00,$00,$00,$00;$02F449 |
    db $00,$00,$00,$00,$00,$00,$00,$00;$02F451 |
    db $00,$00,$00,$00,$00,$00,$00,$00;$02F459 |
    db $00,$00,$00,$00,$00,$00,$00,$00;$02F461 |
    db $00,$00,$00,$00,$00,$00,$00,$00;$02F469 |
    db $00,$00,$00,$00,$00,$00,$00,$00;$02F471 |
    db $00,$00,$00,$00,$00,$00,$00,$00;$02F479 |
    db $0C,$08,$0E,$08,$0B,$0C,$0C,$0F;$02F481 |
    db $1F,$13,$1F,$17,$1F,$15,$1F,$15;$02F489 |
    db $0F,$08,$0F,$08,$0F,$08,$0F,$0C;$02F491 |
    db $13,$1B,$17,$17,$15,$15,$15,$15;$02F499 |
    db $01,$00,$18,$00,$F0,$08,$3C,$FE;$02F4A1 |
    db $FF,$E3,$FF,$7C,$7F,$7E,$7F,$4E;$02F4A9 |
    db $FF,$00,$FF,$00,$FF,$00,$FF,$3C;$02F4B1 |
    db $E3,$E1,$7C,$DC,$7E,$FE,$4E,$CE;$02F4B9 |
    db $7F,$FF,$3F,$FF,$1F,$7F,$26,$16;$02F4C1 |
    db $10,$0C,$85,$C3,$C0,$F1,$D1,$5E;$02F4C9 |
    db $80,$FF,$C0,$7F,$E0,$3F,$F9,$1F;$02F4D1 |
    db $FF,$0F,$FF,$83,$FF,$60,$5F,$7C;$02F4D9 |
    db $B8,$A8,$B0,$B0,$30,$10,$30,$10;$02F4E1 |
    db $70,$10,$F0,$10,$70,$F0,$98,$78;$02F4E9 |
    db $68,$F8,$70,$F0,$F0,$F0,$F0,$F0;$02F4F1 |
    db $F0,$F0,$F0,$F0,$F0,$F0,$F8,$18;$02F4F9 |
    db $76,$76,$86,$F7,$86,$B6,$87,$B7;$02F501 |
    db $81,$B6,$76,$70,$31,$38,$1F,$7F;$02F509 |
    db $7F,$77,$FE,$A7,$FF,$A7,$FF,$A7;$02F511 |
    db $FF,$A0,$79,$70,$3F,$30,$6F,$6F;$02F519 |
    db $DC,$DC,$39,$B9,$62,$73,$C4,$C7;$02F521 |
    db $18,$1F,$20,$3F,$CE,$FF,$62,$FF;$02F529 |
    db $3F,$FC,$7F,$F9,$FF,$E2,$FF,$C4;$02F531 |
    db $FF,$19,$FF,$21,$F1,$C1,$81,$01;$02F539 |
    db $DE,$62,$B0,$C7,$70,$C9,$42,$9C;$02F541 |
    db $40,$30,$8C,$A0,$CC,$20,$C0,$20;$02F549 |
    db $E2,$61,$C7,$CF,$CF,$91,$9F,$B0;$02F551 |
    db $3F,$A0,$B3,$40,$33,$40,$3F,$40;$02F559 |
    db $15,$DD,$57,$6F,$27,$3F,$77,$9F;$02F561 |
    db $3F,$CF,$97,$47,$9F,$6F,$9A,$62;$02F569 |
    db $E3,$FF,$81,$EF,$01,$FF,$81,$9F;$02F571 |
    db $C1,$4F,$C1,$2F,$E9,$27,$E1,$27;$02F579 |
    db $50,$7F,$88,$DF,$E1,$87,$7F,$7F;$02F581 |
    db $00,$00,$00,$00,$00,$00,$00,$00;$02F589 |
    db $7C,$50,$FF,$8C,$DF,$83,$7F,$7F;$02F591 |
    db $00,$00,$00,$00,$00,$00,$00,$00;$02F599 |
    db $06,$FF,$01,$FF,$FE,$FF,$F2,$F3;$02F5A1 |
    db $01,$01,$00,$00,$00,$00,$00,$00;$02F5A9 |
    db $01,$00,$FF,$03,$FF,$FE,$F3,$F2;$02F5B1 |
    db $01,$01,$00,$00,$00,$00,$00,$00;$02F5B9 |
    db $82,$E4,$01,$83,$B1,$00,$B1,$00;$02F5C1 |
    db $FF,$FF,$00,$00,$00,$00,$00,$00;$02F5C9 |
    db $FC,$C3,$FF,$01,$CF,$00,$CF,$00;$02F5D1 |
    db $FF,$FF,$00,$00,$00,$00,$00,$00;$02F5D9 |
    db $F6,$13,$45,$46,$FB,$8B,$7F,$FF;$02F5E1 |
    db $80,$80,$00,$00,$00,$00,$00,$00;$02F5E9 |
    db $13,$0F,$46,$BF,$8B,$FC,$FF,$7F;$02F5F1 |
    db $80,$80,$00,$00,$00,$00,$00,$00;$02F5F9 |
    db $F4,$F4,$D4,$D4,$28,$88,$F0,$B0;$02F601 |
    db $C0,$C0,$00,$00,$00,$00,$00,$00;$02F609 |
    db $94,$EC,$94,$EC,$88,$D8,$B0,$30;$02F611 |
    db $C0,$C0,$00,$00,$00,$00,$00,$00;$02F619 |
    db $00,$00,$00,$00,$00,$00,$00,$00;$02F621 |
    db $00,$00,$00,$00,$00,$00,$00,$00;$02F629 |
    db $00,$00,$00,$00,$00,$00,$00,$00;$02F631 |
    db $00,$00,$00,$00,$00,$00,$00,$00;$02F639 |
    db $00,$00,$00,$00,$00,$00,$00,$00;$02F641 |
    db $00,$00,$00,$00,$00,$00,$00,$00;$02F649 |
    db $00,$00,$00,$00,$00,$00,$00,$00;$02F651 |
    db $00,$00,$00,$00,$00,$00,$00,$00;$02F659 |
    db $00,$00,$00,$00,$00,$00,$00,$00;$02F661 |
    db $00,$00,$00,$00,$00,$00,$00,$00;$02F669 |
    db $00,$00,$00,$00,$00,$00,$00,$00;$02F671 |
    db $00,$00,$00,$00,$00,$00,$00,$00;$02F679 |
    db $00,$00,$00,$00,$00,$00,$00,$00;$02F681 |
    db $01,$01,$03,$02,$04,$06,$06,$04;$02F689 |
    db $00,$00,$00,$00,$00,$00,$00,$00;$02F691 |
    db $01,$01,$03,$02,$07,$04,$07,$04;$02F699 |
    db $00,$00,$00,$00,$3C,$3C,$E2,$C6;$02F6A1 |
    db $03,$83,$02,$02,$62,$02,$62,$02;$02F6A9 |
    db $00,$00,$00,$00,$3C,$3C,$FE,$C2;$02F6B1 |
    db $FF,$03,$FF,$03,$9F,$03,$9F,$03;$02F6B9 |
    db $00,$00,$01,$01,$03,$02,$FF,$FF;$02F6C1 |
    db $7B,$7B,$E6,$FE,$DB,$E7,$DB,$E7;$02F6C9 |
    db $00,$00,$01,$01,$02,$03,$FF,$FE;$02F6D1 |
    db $87,$FF,$01,$FF,$00,$E7,$00,$E7;$02F6D9 |
    db $F0,$F0,$68,$68,$FC,$04,$F4,$04;$02F6E1 |
    db $74,$14,$A4,$A4,$C4,$CC,$B8,$A8;$02F6E9 |
    db $F0,$F0,$68,$98,$04,$0C,$04,$0C;$02F6F1 |
    db $14,$8C,$A4,$DC,$4C,$FC,$68,$F8;$02F6F9 |
    db $1F,$17,$1F,$15,$1F,$15,$1F,$17;$02F701 |
    db $1F,$1F,$33,$38,$46,$60,$91,$CE;$02F709 |
    db $17,$17,$15,$15,$15,$15,$17,$17;$02F711 |
    db $1F,$1F,$3C,$30,$79,$40,$FF,$8E;$02F719 |
    db $7F,$7E,$7F,$4E,$FF,$CE,$FF,$FE;$02F721 |
    db $FF,$FE,$3F,$7D,$0F,$1F,$01,$03;$02F729 |
    db $7E,$FE,$4E,$CE,$CE,$4E,$FE,$7E;$02F731 |
    db $FE,$FE,$FD,$3C,$FF,$0F,$FF,$01;$02F739 |
    db $DF,$CF,$F9,$78,$F9,$78,$FB,$78;$02F741 |
    db $F3,$F1,$AF,$A7,$F7,$6A,$87,$F1;$02F749 |
    db $CF,$7F,$78,$47,$78,$47,$78,$47;$02F751 |
    db $F1,$4F,$A7,$DE,$6A,$FC,$F1,$98;$02F759 |
    db $FC,$E4,$E4,$62,$EA,$4A,$DA,$CA;$02F761 |
    db $FE,$4A,$FC,$14,$FC,$6C,$BA,$BA;$02F769 |
    db $E4,$FC,$62,$FE,$4A,$F6,$CA,$E6;$02F771 |
    db $4A,$86,$14,$0C,$6C,$1C,$B6,$7E;$02F779 |
    db $5E,$7F,$40,$7F,$50,$6F,$50,$74;$02F781 |
    db $44,$64,$4C,$46,$2A,$2A,$23,$33;$02F789 |
    db $60,$40,$78,$70,$7F,$4E,$6B,$54;$02F791 |
    db $7B,$54,$79,$76,$35,$3E,$3C,$2F;$02F799 |
    db $32,$CF,$00,$F7,$04,$F9,$00,$45;$02F7A1 |
    db $45,$C5,$45,$EF,$EE,$EE,$F3,$F3;$02F7A9 |
    db $01,$01,$0F,$03,$FF,$01,$BB,$44;$02F7B1 |
    db $3A,$C4,$10,$EF,$11,$EF,$0C,$FE;$02F7B9 |
    db $D1,$20,$8F,$30,$E0,$FF,$7F,$DD;$02F7C1 |
    db $5F,$CF,$2F,$66,$07,$61,$7B,$F0;$02F7C9 |
    db $3F,$40,$3F,$60,$FF,$30,$DD,$BF;$02F7D1 |
    db $CF,$BD,$E6,$DD,$E1,$FE,$F0,$7E;$02F7D9 |
    db $BA,$42,$3B,$C3,$7D,$C5,$FD,$C5;$02F7E1 |
    db $FD,$C7,$FD,$CF,$DC,$CE,$FA,$6A;$02F7E9 |
    db $C1,$27,$C0,$27,$C6,$63,$C6,$E3;$02F7F1 |
    db $C6,$E3,$CE,$E3,$CF,$E3,$6B,$C7;$02F7F9 |
    db $00,$00,$80,$80,$80,$80,$C0,$C0;$02F801 |
    db $C0,$C0,$A0,$A0,$F0,$F0,$C8,$C8;$02F809 |
    db $00,$00,$80,$80,$80,$80,$C0,$C0;$02F811 |
    db $C0,$C0,$E0,$E0,$B0,$F0,$A8,$F8;$02F819 |
    db $00,$00,$00,$00,$00,$00,$00,$00;$02F821 |
    db $00,$00,$00,$00,$00,$00,$00,$00;$02F829 |
    db $00,$00,$00,$00,$00,$00,$00,$00;$02F831 |
    db $00,$00,$00,$00,$00,$00,$00,$00;$02F839 |
    db $00,$00,$00,$00,$00,$00,$00,$00;$02F841 |
    db $00,$00,$00,$00,$00,$00,$00,$00;$02F849 |
    db $00,$00,$00,$00,$00,$00,$00,$00;$02F851 |
    db $00,$00,$00,$00,$00,$00,$00,$00;$02F859 |
    db $00,$00,$00,$00,$00,$00,$00,$00;$02F861 |
    db $00,$00,$00,$00,$00,$00,$00,$00;$02F869 |
    db $00,$00,$00,$00,$00,$00,$00,$00;$02F871 |
    db $00,$00,$00,$00,$00,$00,$00,$00;$02F879 |
    db $0A,$0C,$08,$0C,$08,$0C,$0A,$0C;$02F881 |
    db $0B,$0C,$0C,$0F,$0B,$0B,$17,$13;$02F889 |
    db $0F,$08,$0F,$08,$0F,$08,$0F,$08;$02F891 |
    db $0F,$08,$0F,$0C,$0B,$0F,$13,$1B;$02F899 |
    db $07,$02,$04,$03,$00,$01,$18,$00;$02F8A1 |
    db $E8,$10,$3C,$FE,$FF,$F3,$FF,$7C;$02F8A9 |
    db $FF,$03,$FF,$01,$FF,$00,$FF,$00;$02F8B1 |
    db $FF,$00,$FF,$3C,$F3,$E1,$7C,$DC;$02F8B9 |
    db $E7,$FF,$7F,$7F,$3F,$BF,$9C,$7C;$02F8C1 |
    db $21,$1C,$08,$07,$41,$80,$F0,$FF;$02F8C9 |
    db $00,$FF,$80,$FF,$C0,$FF,$E3,$7F;$02F8D1 |
    db $FF,$1F,$FF,$03,$FF,$00,$FF,$F0;$02F8D9 |
    db $B0,$B0,$B0,$90,$30,$10,$70,$10;$02F8E1 |
    db $F0,$10,$F0,$F0,$90,$70,$38,$F8;$02F8E9 |
    db $70,$F0,$70,$F0,$F0,$F0,$F0,$F0;$02F8F1 |
    db $F0,$F0,$F0,$F0,$F0,$10,$F8,$F8;$02F8F9 |
    db $88,$D1,$E7,$C0,$DF,$E0,$AF,$B0;$02F901 |
    db $A3,$BC,$40,$7F,$2F,$3F,$1F,$7F;$02F909 |
    db $FF,$91,$F8,$C0,$FF,$C0,$FF,$A0;$02F911 |
    db $FF,$B8,$7F,$67,$30,$20,$60,$60;$02F919 |
    db $40,$80,$00,$62,$01,$1C,$C4,$03;$02F921 |
    db $C0,$3F,$0C,$FF,$86,$FF,$32,$CF;$02F929 |
    db $FF,$80,$FF,$62,$FF,$1C,$FF,$03;$02F931 |
    db $FF,$19,$F3,$C1,$01,$01,$01,$01;$02F939 |
    db $1E,$22,$30,$47,$70,$C9,$42,$9C;$02F941 |
    db $40,$30,$8C,$A0,$CC,$20,$C0,$20;$02F949 |
    db $E2,$21,$C7,$4F,$CF,$91,$9F,$B0;$02F951 |
    db $3F,$A0,$B3,$40,$33,$40,$3F,$40;$02F959 |
    db $15,$DD,$57,$6F,$27,$3F,$77,$9F;$02F961 |
    db $3F,$CF,$97,$47,$9F,$6F,$9A,$62;$02F969 |
    db $E3,$FF,$81,$EF,$01,$FF,$81,$9F;$02F971 |
    db $C1,$4F,$C1,$2F,$E9,$27,$E1,$27;$02F979 |
    db $50,$7F,$88,$DF,$E1,$87,$7F,$7F;$02F981 |
    db $00,$00,$00,$00,$00,$00,$00,$00;$02F989 |
    db $7C,$50,$FF,$8C,$DF,$83,$7F,$7F;$02F991 |
    db $00,$00,$00,$00,$00,$00,$00,$00;$02F999 |
    db $06,$FF,$01,$FF,$FE,$FF,$F2,$F3;$02F9A1 |
    db $01,$01,$00,$00,$00,$00,$00,$00;$02F9A9 |
    db $01,$00,$FF,$03,$FF,$FE,$F3,$F2;$02F9B1 |
    db $01,$01,$00,$00,$00,$00,$00,$00;$02F9B9 |
    db $82,$E4,$01,$83,$B1,$00,$B1,$00;$02F9C1 |
    db $FF,$FF,$00,$00,$00,$00,$00,$00;$02F9C9 |
    db $FC,$C3,$FF,$01,$CF,$00,$CF,$00;$02F9D1 |
    db $FF,$FF,$00,$00,$00,$00,$00,$00;$02F9D9 |
    db $F6,$13,$45,$46,$FB,$8B,$7F,$FF;$02F9E1 |
    db $80,$80,$00,$00,$00,$00,$00,$00;$02F9E9 |
    db $13,$0F,$46,$BF,$8B,$FC,$FF,$7F;$02F9F1 |
    db $80,$80,$00,$00,$00,$00,$00,$00;$02F9F9 |
    db $F4,$F4,$D4,$D4,$28,$88,$F0,$B0;$02FA01 |
    db $C0,$C0,$00,$00,$00,$00,$00,$00;$02FA09 |
    db $94,$EC,$94,$EC,$88,$D8,$B0,$30;$02FA11 |
    db $C0,$C0,$00,$00,$00,$00,$00,$00;$02FA19 |
    db $00,$00,$00,$00,$00,$00,$00,$00;$02FA21 |
    db $00,$00,$00,$00,$00,$00,$00,$00;$02FA29 |
    db $00,$00,$00,$00,$00,$00,$00,$00;$02FA31 |
    db $00,$00,$00,$00,$00,$00,$00,$00;$02FA39 |
    db $00,$00,$00,$00,$00,$00,$00,$00;$02FA41 |
    db $00,$00,$00,$00,$00,$00,$00,$00;$02FA49 |
    db $00,$00,$00,$00,$00,$00,$00,$00;$02FA51 |
    db $00,$00,$00,$00,$00,$00,$00,$00;$02FA59 |
    db $00,$00,$00,$00,$00,$00,$00,$00;$02FA61 |
    db $00,$00,$00,$00,$00,$00,$00,$00;$02FA69 |
    db $00,$00,$00,$00,$00,$00,$00,$00;$02FA71 |
    db $00,$00,$00,$00,$00,$00,$00,$00;$02FA79 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FA81 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FA89 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FA91 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FA99 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FAA1 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FAA9 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FAB1 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FAB9 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FAC1 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FAC9 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FAD1 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FAD9 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FAE1 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FAE9 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FAF1 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FAF9 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FB01 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FB09 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FB11 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FB19 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FB21 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FB29 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FB31 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FB39 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FB41 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FB49 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FB51 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FB59 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FB61 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FB69 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FB71 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FB79 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FB81 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FB89 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FB91 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FB99 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FBA1 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FBA9 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FBB1 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FBB9 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FBC1 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FBC9 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FBD1 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FBD9 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FBE1 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FBE9 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FBF1 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FBF9 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FC01 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FC09 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FC11 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FC19 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FC21 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FC29 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FC31 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FC39 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FC41 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FC49 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FC51 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FC59 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FC61 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FC69 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FC71 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FC79 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FC81 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FC89 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FC91 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FC99 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FCA1 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FCA9 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FCB1 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FCB9 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FCC1 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FCC9 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FCD1 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FCD9 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FCE1 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FCE9 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FCF1 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FCF9 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FD01 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FD09 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FD11 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FD19 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FD21 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FD29 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FD31 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FD39 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FD41 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FD49 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FD51 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FD59 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FD61 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FD69 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FD71 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FD79 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FD81 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FD89 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FD91 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FD99 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FDA1 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FDA9 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FDB1 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FDB9 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FDC1 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FDC9 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FDD1 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FDD9 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FDE1 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FDE9 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FDF1 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FDF9 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FE01 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FE09 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FE11 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FE19 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FE21 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FE29 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FE31 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FE39 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FE41 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FE49 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FE51 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FE59 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FE61 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FE69 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FE71 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FE79 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FE81 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FE89 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FE91 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FE99 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FEA1 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FEA9 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FEB1 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FEB9 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FEC1 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FEC9 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FED1 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FED9 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FEE1 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FEE9 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FEF1 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FEF9 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FF01 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FF09 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FF11 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FF19 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FF21 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FF29 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FF31 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FF39 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FF41 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FF49 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FF51 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FF59 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FF61 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FF69 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FF71 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FF79 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FF81 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FF89 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FF91 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FF99 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FFA1 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FFA9 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FFB1 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FFB9 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FFC1 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FFC9 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FFD1 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FFD9 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FFE1 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FFE9 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FFF1 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF;$02FFF9 |
