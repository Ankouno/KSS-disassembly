
    ORG $058000


CODE_FN_058000:
    JSL.L CODE_FL_05813A          ;$058000 |
    LDA.W #$0000                  ;$058004 |
    LDX.W $3505                   ;$058007 |
    BEQ CODE_05800D               ;$05800A |
    INC A                         ;$05800C |

CODE_05800D:
    LDX.W $3503                   ;$05800D |
    BEQ CODE_058015               ;$058010 |
    ORA.W #$0002                  ;$058012 |

CODE_058015:
    ASL A                         ;$058015 |
    TAX                           ;$058016 |
    JSR.W (DATA8_058026,X)        ;$058017 |
    JSR.W CODE_FN_05807A          ;$05801A |
    JSR.W CODE_FN_05808B          ;$05801D |
    JSR.W CODE_FN_0580F0          ;$058020 |
    RTS                           ;$058023 |
    PLA                           ;$058024 |
    RTS                           ;$058025 |

DATA8_058026:
    db $24,$80,$46,$80,$4E,$80,$2E,$80;$058026 |
    LDA.W #$0004                  ;$05802E |
    CMP.W $3503                   ;$058031 |
    BEQ CODE_05804E               ;$058034 |
    CMP.W $3505                   ;$058036 |
    BEQ CODE_058046               ;$058039 |
    LDY.W $33D9                   ;$05803B |
    LDA.W $33DD,Y                 ;$05803E |
    CMP.W $33DD                   ;$058041 |
    BPL CODE_05804E               ;$058044 |

CODE_058046:
    LDY.W #$0000                  ;$058046 |
    LDX.W $3505                   ;$058049 |
    BNE CODE_058054               ;$05804C |

CODE_05804E:
    LDY.W $33D9                   ;$05804E |
    LDX.W $3503                   ;$058051 |

CODE_058054:
    CPX.W #$0004                  ;$058054 |
    BCS CODE_058067               ;$058057 |
    LDA.W $33DD,Y                 ;$058059 |
    AND.W #$001C                  ;$05805C |
    CMP.W #$0004                  ;$05805F |
    BNE CODE_058067               ;$058062 |
    LDX.W #$0000                  ;$058064 |

CODE_058067:
    LDA.L DATA8_058074,X          ;$058067 |
    TAX                           ;$05806B |
    LDA.W $33DD,Y                 ;$05806C |
    JSL.L CODE_FL_009AEB          ;$05806F |
    RTS                           ;$058073 |

DATA8_058074:
    db $29,$00,$2A,$00,$28,$00    ;$058074 |

CODE_FN_05807A:
    INC.W $34D9                   ;$05807A |
    LDA.W $34D9                   ;$05807D |
    LSR A                         ;$058080 |
    BCC CODE_05808A               ;$058081 |
    LDX.W #$002C                  ;$058083 |
    JSL.L CODE_FL_009AEB          ;$058086 |

CODE_05808A:
    RTS                           ;$05808A |

CODE_FN_05808B:
    LDA.W $33DD                   ;$05808B |
    AND.W #$0003                  ;$05808E |
    CMP.W #$0001                  ;$058091 |
    BCC CODE_0580EF               ;$058094 |
    INC.W $34D7                   ;$058096 |
    LDA.W $34D7                   ;$058099 |
    AND.W #$0003                  ;$05809C |
    BNE CODE_0580EF               ;$05809F |
    LDA.W $34FF                   ;$0580A1 |
    STA.B $04                     ;$0580A4 |
    CLC                           ;$0580A6 |
    ADC.W $34FB                   ;$0580A7 |
    ROR A                         ;$0580AA |
    STA.B WorkRAM_Start           ;$0580AB |
    LDA.W $3501                   ;$0580AD |
    STA.B $06                     ;$0580B0 |
    CLC                           ;$0580B2 |
    ADC.W $34FD                   ;$0580B3 |
    ROR A                         ;$0580B6 |
    STA.B CompressedDataAddr      ;$0580B7 |
    JSL.L CODE_FL_059BC8          ;$0580B9 |
    AND.W #$F000                  ;$0580BD |
    LDX.W #$002D                  ;$0580C0 |
    JSL.L CODE_FL_009AEB          ;$0580C3 |
    LDA.W ObjVar0_Temp            ;$0580C7 |
    AND.W #$F000                  ;$0580CA |
    SEC                           ;$0580CD |
    SBC.W #$1000                  ;$0580CE |
    ORA.W #$0001                  ;$0580D1 |
    LDX.W #$002D                  ;$0580D4 |
    JSL.L CODE_FL_009AEB          ;$0580D7 |
    LDA.W ObjVar0_Temp            ;$0580DB |
    AND.W #$F000                  ;$0580DE |
    CLC                           ;$0580E1 |
    ADC.W #$2000                  ;$0580E2 |
    ORA.W #$0003                  ;$0580E5 |
    LDX.W #$002D                  ;$0580E8 |
    JSL.L CODE_FL_009AEB          ;$0580EB |

CODE_0580EF:
    RTS                           ;$0580EF |

CODE_FN_0580F0:
    LDA.W $33DD                   ;$0580F0 |
    AND.W #$0003                  ;$0580F3 |
    CMP.W #$0001                  ;$0580F6 |
    BCC CODE_058139               ;$0580F9 |
    LDA.W #$0004                  ;$0580FB |
    JSL.L CallRNG_ModA            ;$0580FE |
    BNE CODE_058139               ;$058102 |
    LDX.W $33D9                   ;$058104 |
    BEQ CODE_058139               ;$058107 |
    LDA.W $34F9                   ;$058109 |
    CPX.W #$0004                  ;$05810C |
    BCS CODE_058115               ;$05810F |
    EOR.W #$FFFF                  ;$058111 |
    INC A                         ;$058114 |

CODE_058115:
    AND.W #$FF00                  ;$058115 |
    STA.W ObjVar1_Temp            ;$058118 |
    LDA.W #$0000                  ;$05811B |
    LDX.W #$0032                  ;$05811E |
    JSL.L CODE_FL_009AEB          ;$058121 |
    LDA.W #$0002                  ;$058125 |
    LDX.W #$0032                  ;$058128 |
    JSL.L CODE_FL_009AEB          ;$05812B |
    LDA.W #$0004                  ;$05812F |
    LDX.W #$0032                  ;$058132 |
    JSL.L CODE_FL_009AEB          ;$058135 |

CODE_058139:
    RTS                           ;$058139 |

CODE_FL_05813A:
    LDA.W $34FF                   ;$05813A |
    CLC                           ;$05813D |
    ADC.W $34FB                   ;$05813E |
    ROR A                         ;$058141 |
    STA.W ObjXPos_Temp            ;$058142 |
    LDA.W $3501                   ;$058145 |
    CLC                           ;$058148 |
    ADC.W $34FD                   ;$058149 |
    ROR A                         ;$05814C |
    STA.W ObjYPos_Temp            ;$05814D |
    RTL                           ;$058150 |

CODE_FL_058151:
    LDX.B $39                     ;$058151 |

CODE_FL_058153:
    LDA.L CODE_058241,X           ;$058153 |
    TAY                           ;$058157 |
    LDA.W #$0001                  ;$058158 |
    STA.W $33FD,X                 ;$05815B |
    STZ.W $3401,X                 ;$05815E |
    LDA.W #$FFFF                  ;$058161 |
    STA.W $3407,Y                 ;$058164 |
    STA.W $3405,Y                 ;$058167 |
    STA.W $3403,Y                 ;$05816A |
    STA.W $3401,Y                 ;$05816D |
    STA.W $3497,Y                 ;$058170 |
    STA.W $3495,Y                 ;$058173 |
    STA.W $3493,Y                 ;$058176 |
    STA.W $3491,Y                 ;$058179 |
    TXY                           ;$05817C |
    STA.W $34C5,Y                 ;$05817D |
    SEC                           ;$058180 |
    RTL                           ;$058181 |

CODE_FL_058182:
    LDX.B $39                     ;$058182 |
    BEQ CODE_05818B               ;$058184 |
    CPX.W #$0006                  ;$058186 |
    BCC CODE_05818F               ;$058189 |

CODE_05818B:
    LDA.W Obj_VAR2,X              ;$05818B |
    TAX                           ;$05818E |

CODE_05818F:
    LDA.L CODE_058241,X           ;$05818F |
    TAY                           ;$058193 |
    LDA.W #$FFFF                  ;$058194 |
    STA.W $3497,Y                 ;$058197 |
    STA.W $3495,Y                 ;$05819A |
    STA.W $3493,Y                 ;$05819D |
    STA.W $3491,Y                 ;$0581A0 |
    TXY                           ;$0581A3 |
    RTL                           ;$0581A4 |
    JSL.L AS_ReadWord_L           ;$0581A5 |

CODE_FL_0581A9:
    PHA                           ;$0581A9 |
    JSL.L CODE_FL_058151          ;$0581AA |
    PLA                           ;$0581AE |
    CMP.W #$FFFF                  ;$0581AF |
    BEQ CODE_0581B7               ;$0581B2 |
    STA.W $34C5,Y                 ;$0581B4 |

CODE_0581B7:
    RTL                           ;$0581B7 |

CODE_FL_0581B8:
    LDY.B $39                     ;$0581B8 |
    LDX.W $75CB,Y                 ;$0581BA |
    BEQ CODE_0581C2               ;$0581BD |
    JMP.W CODE_FL_058151          ;$0581BF |

CODE_0581C2:
    STA.B SNES_WaitForCommand_waitForMessage;$0581C2 |
    LDA.W #$00C8                  ;$0581C4 |
    STA.B $16                     ;$0581C7 |
    LDX.B $39                     ;$0581C9 |
    LDA.L CODE_058241,X           ;$0581CB |
    STA.B WorkRAM_Start           ;$0581CF |
    LDA.W $33FD,X                 ;$0581D1 |
    SEC                           ;$0581D4 |
    BMI CODE_058228               ;$0581D5 |
    BEQ CODE_05822C               ;$0581D7 |
    DEC A                         ;$0581D9 |
    BNE CODE_058229               ;$0581DA |

CODE_0581DC:
    LDY.W $3401,X                 ;$0581DC |
    LDA.B [SNES_WaitForCommand_waitForMessage],Y;$0581DF |
    STA.W $33FD,X                 ;$0581E1 |
    BPL CODE_0581F9               ;$0581E4 |
    CMP.W #$FFFF                  ;$0581E6 |
    BEQ CODE_0581F6               ;$0581E9 |
    STZ.W $3401,X                 ;$0581EB |
    PHX                           ;$0581EE |
    JSL.L CODE_FL_058182          ;$0581EF |
    PLX                           ;$0581F3 |
    BRA CODE_0581DC               ;$0581F4 |

CODE_0581F6:
    JMP.W CODE_FL_058151          ;$0581F6 |

CODE_0581F9:
    STA.W $33FD,X                 ;$0581F9 |
    LDA.W $3401,X                 ;$0581FC |
    CLC                           ;$0581FF |
    ADC.W #$000A                  ;$058200 |
    STA.W $3401,X                 ;$058203 |
    TYA                           ;$058206 |
    CLC                           ;$058207 |
    ADC.B SNES_WaitForCommand_waitForMessage;$058208 |
    STA.B SNES_WaitForCommand_waitForMessage;$05820A |
    LDX.W #$0003                  ;$05820C |
    LDY.B WorkRAM_Start           ;$05820F |

CODE_058211:
    INC.B SNES_WaitForCommand_waitForMessage;$058211 |
    INC.B SNES_WaitForCommand_waitForMessage;$058213 |
    LDA.B [SNES_WaitForCommand_waitForMessage];$058215 |
    STA.W $3407,Y                 ;$058217 |
    BMI CODE_058222               ;$05821A |
    PHX                           ;$05821C |
    TAX                           ;$05821D |
    JSR.W CODE_FN_0582DF          ;$05821E |
    PLX                           ;$058221 |

CODE_058222:
    DEY                           ;$058222 |
    DEY                           ;$058223 |
    DEX                           ;$058224 |
    BPL CODE_058211               ;$058225 |
    CLC                           ;$058227 |

CODE_058228:
    RTL                           ;$058228 |

CODE_058229:
    STA.W $33FD,X                 ;$058229 |

CODE_05822C:
    LDX.W #$0003                  ;$05822C |
    LDY.B WorkRAM_Start           ;$05822F |

CODE_058231:
    LDA.W $3407,Y                 ;$058231 |
    BMI CODE_05823C               ;$058234 |
    PHX                           ;$058236 |
    TAX                           ;$058237 |
    JSR.W CODE_FN_05836A          ;$058238 |
    PLX                           ;$05823B |

CODE_05823C:
    DEY                           ;$05823C |
    DEY                           ;$05823D |
    DEX                           ;$05823E |
    BPL CODE_058231               ;$05823F |

CODE_058241:
    CLC                           ;$058241 |
    RTL                           ;$058242 |
    db $06,$00,$0E,$00            ;$058243 |

CODE_FL_058247:
    LDY.B $39                     ;$058247 |
    LDA.W $75CB,Y                 ;$058249 |
    BNE CODE_05825B               ;$05824C |
    LDA.W Wheelie_Rider           ;$05824E |
    BNE CODE_05825B               ;$058251 |
    LDA.W AbilityTable,Y          ;$058253 |
    CMP.W #$0013                  ;$058256 |
    BEQ CODE_05825C               ;$058259 |

CODE_05825B:
    RTL                           ;$05825B |

CODE_05825C:
    LDA.W $7491,Y                 ;$05825C |
    CMP.W #$000C                  ;$05825F |
    PHP                           ;$058262 |
    LDA.W Obj_Pose,Y              ;$058263 |
    BMI CODE_05828C               ;$058266 |
    AND.W #$FFFE                  ;$058268 |
    TAX                           ;$05826B |
    LDA.W $7435,Y                 ;$05826C |
    BEQ CODE_058277               ;$05826F |
    LDA.L DATA8_C4DDF6,X          ;$058271 |
    BRA CODE_05827B               ;$058275 |

CODE_058277:
    LDA.L DATA8_C4DC3E,X          ;$058277 |

CODE_05827B:
    CMP.W #$FFFF                  ;$05827B |
    BNE CODE_05828E               ;$05827E |
    TYX                           ;$058280 |
    LDA.L LOOSE_OP_0582D9,X       ;$058281 |
    TAX                           ;$058285 |
    LDA.W #$FFFF                  ;$058286 |
    STA.W $3407,X                 ;$058289 |

CODE_05828C:
    PLP                           ;$05828C |
    RTL                           ;$05828D |

CODE_05828E:
    CLC                           ;$05828E |
    ADC.W #$0002                  ;$05828F |
    STA.B SNES_WaitForCommand_waitForMessage;$058292 |
    LDA.W #$00C8                  ;$058294 |
    STA.B $16                     ;$058297 |
    TYX                           ;$058299 |
    LDA.L LOOSE_OP_0582D9,X       ;$05829A |
    TAY                           ;$05829E |
    LDA.B [SNES_WaitForCommand_waitForMessage];$05829F |
    STA.W $3407,Y                 ;$0582A1 |
    TAX                           ;$0582A4 |
    LDA.W $34A7,Y                 ;$0582A5 |
    STA.B $28                     ;$0582A8 |
    PLP                           ;$0582AA |
    BEQ CODE_0582B2               ;$0582AB |
    JSR.W CODE_FN_0582DF          ;$0582AD |
    BRA CODE_0582CB               ;$0582B0 |

CODE_0582B2:
    STX.B $06                     ;$0582B2 |
    LDX.B $39                     ;$0582B4 |
    LDA.W $36FA,X                 ;$0582B6 |
    PHA                           ;$0582B9 |
    LDA.W #$4000                  ;$0582BA |
    STA.W $36FA,X                 ;$0582BD |
    LDX.B $06                     ;$0582C0 |
    JSR.W CODE_FN_0582DF          ;$0582C2 |
    LDX.B $39                     ;$0582C5 |
    PLA                           ;$0582C7 |
    STA.W $36FA,X                 ;$0582C8 |

CODE_0582CB:
    LDA.W $3094                   ;$0582CB |
    AND.W #$000F                  ;$0582CE |
    BEQ CODE_0582D8               ;$0582D1 |
    LDA.B $28                     ;$0582D3 |
    STA.W $34A7,Y                 ;$0582D5 |

CODE_0582D8:
    LDY.B $39                     ;$0582D8 |
    RTL                           ;$0582DA |
    db $00,$00,$08,$00            ;$0582DB |

CODE_FN_0582DF:
    SEP #$20                      ;$0582DF |
    LDA.L DATA8_C811C0,X          ;$0582E1 |
    STA.W $3437,Y                 ;$0582E5 |
    LDA.L DATA8_C81383,X          ;$0582E8 |
    STA.W $3447,Y                 ;$0582EC |
    LDA.L DATA8_C81C52,X          ;$0582EF |
    STA.W $3467,Y                 ;$0582F3 |
    LDA.L DATA8_C81E15,X          ;$0582F6 |
    STA.W $3468,Y                 ;$0582FA |
    LDA.L DATA8_C81FD8,X          ;$0582FD |
    STA.W $3487,Y                 ;$058301 |
    LDA.L DATA8_C82521,X          ;$058304 |
    STA.W $3488,Y                 ;$058308 |
    LDA.L DATA8_C818CC,X          ;$05830B |
    STA.W $3457,Y                 ;$05830F |
    LDA.L DATA8_C81A8F,X          ;$058312 |
    STA.B $06                     ;$058316 |
    LDA.B #$00                    ;$058318 |
    STA.W $3438,Y                 ;$05831A |
    STA.W $3448,Y                 ;$05831D |
    STA.W $3458,Y                 ;$058320 |
    STA.B DecompressDest          ;$058323 |
    REP #$20                      ;$058325 |
    STX.B WorkRAM_Start           ;$058327 |
    STY.B CompressedDataAddr      ;$058329 |
    LDA.B $06                     ;$05832B |
    CMP.W #$0003                  ;$05832D |
    BCC CODE_058355               ;$058330 |
    LDX.B $39                     ;$058332 |
    LDA.L CODE_058241,X           ;$058334 |
    TAY                           ;$058338 |
    LDA.B $06                     ;$058339 |
    CMP.W $3497,Y                 ;$05833B |
    CLC                           ;$05833E |
    BEQ CODE_058360               ;$05833F |
    CMP.W $3495,Y                 ;$058341 |
    CLC                           ;$058344 |
    BEQ CODE_058360               ;$058345 |
    CMP.W $3493,Y                 ;$058347 |
    CLC                           ;$05834A |
    BEQ CODE_058360               ;$05834B |
    CMP.W $3491,Y                 ;$05834D |
    CLC                           ;$058350 |
    BEQ CODE_058360               ;$058351 |
    LDY.B CompressedDataAddr      ;$058353 |

CODE_058355:
    STA.W $3497,Y                 ;$058355 |
    INC.W $33DB                   ;$058358 |
    LDA.W $33DB                   ;$05835B |
    BRA CODE_058363               ;$05835E |

CODE_058360:
    LDA.W $34A7,Y                 ;$058360 |

CODE_058363:
    LDX.B WorkRAM_Start           ;$058363 |
    LDY.B CompressedDataAddr      ;$058365 |
    STA.W $34A7,Y                 ;$058367 |

CODE_FN_05836A:
    SEP #$20                      ;$05836A |
    STZ.B $01                     ;$05836C |
    STZ.B $03                     ;$05836E |
    LDA.L DATA8_C81546,X          ;$058370 |
    STA.B WorkRAM_Start           ;$058374 |
    BPL CODE_05837A               ;$058376 |
    DEC.B $01                     ;$058378 |

CODE_05837A:
    LDA.L DATA8_C81709,X          ;$05837A |
    STA.B CompressedDataAddr      ;$05837E |
    BPL CODE_058384               ;$058380 |
    DEC.B $03                     ;$058382 |

CODE_058384:
    REP #$20                      ;$058384 |
    LDX.B $39                     ;$058386 |
    LDA.W Obj_YPositionMirror,X   ;$058388 |
    CLC                           ;$05838B |
    ADC.B CompressedDataAddr      ;$05838C |
    CLC                           ;$05838E |
    ADC.W $76AF,X                 ;$05838F |
    STA.W $3427,Y                 ;$058392 |
    LDA.W $36FA,X                 ;$058395 |
    ASL A                         ;$058398 |
    LDA.B WorkRAM_Start           ;$058399 |
    BCC CODE_0583A1               ;$05839B |
    EOR.W #$FFFF                  ;$05839D |
    INC A                         ;$0583A0 |

CODE_0583A1:
    CLC                           ;$0583A1 |
    ADC.W Obj_XPositionMirror,X   ;$0583A2 |
    CLC                           ;$0583A5 |
    ADC.W $76A7,X                 ;$0583A6 |
    STA.W $3417,Y                 ;$0583A9 |
    RTS                           ;$0583AC |

CODE_FL_0583AD:
    LDA.B $39                     ;$0583AD |
    ASL A                         ;$0583AF |
    ASL A                         ;$0583B0 |
    TAY                           ;$0583B1 |
    DEY                           ;$0583B2 |
    DEY                           ;$0583B3 |
    LDA.W #$0003                  ;$0583B4 |

CODE_0583B7:
    PHA                           ;$0583B7 |
    LDX.W $3407,Y                 ;$0583B8 |
    BMI CODE_0583EF               ;$0583BB |
    LDA.W $3465,Y                 ;$0583BD |
    AND.W #$0020                  ;$0583C0 |
    BNE CODE_0583EF               ;$0583C3 |
    PHY                           ;$0583C5 |
    SEP #$20                      ;$0583C6 |
    LDA.L DATA8_C8235E,X          ;$0583C8 |
    XBA                           ;$0583CC |
    LDA.L DATA8_C8219B,X          ;$0583CD |
    REP #$20                      ;$0583D1 |
    STA.B $28                     ;$0583D3 |
    LDA.W $3437,Y                 ;$0583D5 |
    LSR A                         ;$0583D8 |
    STA.B $2A                     ;$0583D9 |
    LDA.W $3447,Y                 ;$0583DB |
    LSR A                         ;$0583DE |
    STA.B $2C                     ;$0583DF |
    LDX.W $3417,Y                 ;$0583E1 |
    LDA.W $3427,Y                 ;$0583E4 |
    TAY                           ;$0583E7 |
    LDA.B $28                     ;$0583E8 |
    JSL.L CODE_FL_019C9E          ;$0583EA |
    PLY                           ;$0583EE |

CODE_0583EF:
    DEY                           ;$0583EF |
    DEY                           ;$0583F0 |
    PLA                           ;$0583F1 |
    DEC A                         ;$0583F2 |
    BPL CODE_0583B7               ;$0583F3 |
    RTL                           ;$0583F5 |

CODE_FL_0583F6:
    LDY.W ObjCurrent              ;$0583F6 |
    LDA.W $3507,Y                 ;$0583F9 |
    BMI CODE_058412               ;$0583FC |
    LDA.W $350B,Y                 ;$0583FE |
    CLC                           ;$058401 |
    ADC.W Obj_XPositionMirror,Y   ;$058402 |
    STA.W $350B,Y                 ;$058405 |
    LDA.W $350F,Y                 ;$058408 |
    CLC                           ;$05840B |
    ADC.W Obj_YPositionMirror,Y   ;$05840C |
    STA.W $350F,Y                 ;$05840F |

CODE_058412:
    RTL                           ;$058412 |

CODE_FL_058413:
    LDX.B $39                     ;$058413 |
    LDA.L CODE_058436,X           ;$058415 |
    LDX.W #$0018                  ;$058419 |

CODE_05841C:
    LDY.W Obj_Category,X          ;$05841C |
    BMI CODE_058426               ;$05841F |
    BIT.W $3517,X                 ;$058421 |
    BNE CODE_058434               ;$058424 |

CODE_058426:
    INX                           ;$058426 |
    INX                           ;$058427 |
    CPX.W #$0040                  ;$058428 |
    BMI CODE_05841C               ;$05842B |
    LDX.W #$FFFF                  ;$05842D |
    LDY.B $39                     ;$058430 |
    CLC                           ;$058432 |
    RTL                           ;$058433 |

CODE_058434:
    LDY.B $39                     ;$058434 |

CODE_058436:
    SEC                           ;$058436 |
    RTL                           ;$058437 |
    db $01,$00,$02,$00            ;$058438 |

CODE_FL_05843C:
    LDY.B $39                     ;$05843C |
    LDA.W AbilityTable,Y          ;$05843E |
    BMI CODE_058448               ;$058441 |
    ASL A                         ;$058443 |
    TAX                           ;$058444 |
    JSR.W (DATA8_058449,X)        ;$058445 |

CODE_058448:
    RTL                           ;$058448 |

DATA8_058449:
    db $7B,$84,$7B,$84,$7C,$84,$84,$85;$058449 |
    db $FA,$84,$B4,$85,$28,$85,$7B,$84;$058451 |
    db $7B,$84,$7B,$84,$7B,$84,$3E,$86;$058459 |
    db $7B,$84,$7B,$84,$56,$85,$7B,$84;$058461 |
    db $64,$86,$9C,$86,$7B,$84,$DD,$86;$058469 |
    db $7B,$84,$7B,$84,$7B,$84,$0D,$87;$058471 |
    db $7B,$84                    ;$058479 |
    RTS                           ;$05847B |
    LDY.B $39                     ;$05847C |
    LDA.W $368E,Y                 ;$05847E |
    AND.W #$0F00                  ;$058481 |
    BEQ CODE_0584A9               ;$058484 |
    XBA                           ;$058486 |
    ASL A                         ;$058487 |
    TAX                           ;$058488 |
    LDA.L LOOSE_OP_0584A8,X       ;$058489 |
    STA.W $3513,Y                 ;$05848D |
    LDA.W #$0005                  ;$058490 |
    STA.W $3517,Y                 ;$058493 |
    LDA.L DATA16_0584D0,X         ;$058496 |
    STA.W $350B,Y                 ;$05849A |
    LDA.W #$0000                  ;$05849D |
    STA.W $350F,Y                 ;$0584A0 |
    LDA.W #$0000                  ;$0584A3 |
    STA.W $3507,Y                 ;$0584A6 |

CODE_0584A9:
    RTS                           ;$0584A9 |
    dw $0014,$0014,$0000,$000E    ;$0584AA |
    dw $0012,$0012,$0000,$000E    ;$0584B2 |
    dw $0012,$0012,$0008,$0008    ;$0584BA |
    dw $0000,$000E,$000A,$000A    ;$0584C2 |
    dw $0000,$000E,$000A          ;$0584CA |

DATA16_0584D0:
    dw $000A,$0014,$FFEC,$0000    ;$0584D0 |
    dw $0000,$0012,$FFEE,$0000    ;$0584D8 |
    dw $0000,$0012,$FFEE,$0000    ;$0584E0 |
    dw $0000,$0000,$000E,$000A    ;$0584E8 |
    dw $000A,$0000,$FFF2,$FFF6    ;$0584F0 |
    dw $FFF6                      ;$0584F8 |
    LDY.B $39                     ;$0584FA |
    LDA.W $368E,Y                 ;$0584FC |
    AND.W #$0F00                  ;$0584FF |
    BEQ CODE_058527               ;$058502 |
    LDA.W #$000E                  ;$058504 |
    STA.W $3513,Y                 ;$058507 |
    LDA.W #$000C                  ;$05850A |
    STA.W $3517,Y                 ;$05850D |
    LDA.W #$0010                  ;$058510 |
    LDX.W $36FA,Y                 ;$058513 |
    BPL CODE_05851B               ;$058516 |
    LDA.W #$FFF0                  ;$058518 |

CODE_05851B:
    STA.W $350B,Y                 ;$05851B |
    LDA.W #$0000                  ;$05851E |
    STA.W $350F,Y                 ;$058521 |
    STA.W $3507,Y                 ;$058524 |

CODE_058527:
    RTS                           ;$058527 |
    LDY.B $39                     ;$058528 |
    LDA.W $368E,Y                 ;$05852A |
    AND.W #$0F00                  ;$05852D |
    BEQ CODE_058555               ;$058530 |
    LDA.W #$0010                  ;$058532 |
    STA.W $3513,Y                 ;$058535 |
    LDA.W #$0005                  ;$058538 |
    STA.W $3517,Y                 ;$05853B |
    LDA.W #$0010                  ;$05853E |
    LDX.W $36FA,Y                 ;$058541 |
    BPL CODE_058549               ;$058544 |
    LDA.W #$FFF0                  ;$058546 |

CODE_058549:
    STA.W $350B,Y                 ;$058549 |
    LDA.W #$0000                  ;$05854C |
    STA.W $350F,Y                 ;$05854F |
    STA.W $3507,Y                 ;$058552 |

CODE_058555:
    RTS                           ;$058555 |
    LDY.B $39                     ;$058556 |
    LDA.W $368E,Y                 ;$058558 |
    AND.W #$0F00                  ;$05855B |
    BEQ CODE_058583               ;$05855E |
    LDA.W #$0013                  ;$058560 |
    STA.W $3513,Y                 ;$058563 |
    LDA.W #$000E                  ;$058566 |
    STA.W $3517,Y                 ;$058569 |
    LDA.W #$0013                  ;$05856C |
    LDX.W $36FA,Y                 ;$05856F |
    BPL CODE_058577               ;$058572 |
    LDA.W #$FFED                  ;$058574 |

CODE_058577:
    STA.W $350B,Y                 ;$058577 |
    LDA.W #$0000                  ;$05857A |
    STA.W $350F,Y                 ;$05857D |
    STA.W $3507,Y                 ;$058580 |

CODE_058583:
    RTS                           ;$058583 |
    LDY.B $39                     ;$058584 |
    LDA.W $368E,Y                 ;$058586 |
    AND.W #$0F00                  ;$058589 |
    BEQ CODE_0585B3               ;$05858C |
    LDY.B $39                     ;$05858E |
    LDA.W #$0014                  ;$058590 |
    STA.W $3513,Y                 ;$058593 |
    LDA.W #$0006                  ;$058596 |
    STA.W $3517,Y                 ;$058599 |
    LDA.W #$0014                  ;$05859C |
    LDX.W $36FA,Y                 ;$05859F |
    BPL CODE_0585A7               ;$0585A2 |
    LDA.W #$FFEC                  ;$0585A4 |

CODE_0585A7:
    STA.W $350B,Y                 ;$0585A7 |
    LDA.W #$0000                  ;$0585AA |
    STA.W $350F,Y                 ;$0585AD |
    STA.W $3507,Y                 ;$0585B0 |

CODE_0585B3:
    RTS                           ;$0585B3 |
    LDY.B $39                     ;$0585B4 |
    LDA.W $368E,Y                 ;$0585B6 |
    AND.W #$0F00                  ;$0585B9 |
    BEQ CODE_0585E1               ;$0585BC |
    LDA.W #$0017                  ;$0585BE |
    STA.W $3513,Y                 ;$0585C1 |
    LDA.W #$0004                  ;$0585C4 |
    STA.W $3517,Y                 ;$0585C7 |
    LDA.W #$0017                  ;$0585CA |
    LDX.W $36FA,Y                 ;$0585CD |
    BPL CODE_0585D5               ;$0585D0 |
    LDA.W #$FFE9                  ;$0585D2 |

CODE_0585D5:
    STA.W $350B,Y                 ;$0585D5 |
    LDA.W #$0000                  ;$0585D8 |
    STA.W $350F,Y                 ;$0585DB |
    STA.W $3507,Y                 ;$0585DE |

CODE_0585E1:
    RTS                           ;$0585E1 |

CODE_FL_0585E2:
    LDY.B $39                     ;$0585E2 |
    LDA.W $368E,Y                 ;$0585E4 |
    AND.W #$0F00                  ;$0585E7 |
    BEQ CODE_05860F               ;$0585EA |
    LDA.W #$0014                  ;$0585EC |
    STA.W $3513,Y                 ;$0585EF |
    LDA.W #$0014                  ;$0585F2 |
    STA.W $3517,Y                 ;$0585F5 |
    LDA.W #$0014                  ;$0585F8 |
    LDX.W $36FA,Y                 ;$0585FB |
    BPL CODE_058603               ;$0585FE |
    LDA.W #$FFEC                  ;$058600 |

CODE_058603:
    STA.W $350B,Y                 ;$058603 |
    LDA.W #$0000                  ;$058606 |
    STA.W $350F,Y                 ;$058609 |
    STA.W $3507,Y                 ;$05860C |

CODE_05860F:
    RTL                           ;$05860F |

CODE_FL_058610:
    LDY.B $39                     ;$058610 |
    LDA.W $368E,Y                 ;$058612 |
    AND.W #$0F00                  ;$058615 |
    BEQ CODE_05863D               ;$058618 |
    LDA.W #$0012                  ;$05861A |
    STA.W $3513,Y                 ;$05861D |
    LDA.W #$0010                  ;$058620 |
    STA.W $3517,Y                 ;$058623 |
    LDA.W #$0012                  ;$058626 |
    LDX.W $36FA,Y                 ;$058629 |
    BPL CODE_058631               ;$05862C |
    LDA.W #$FFEE                  ;$05862E |

CODE_058631:
    STA.W $350B,Y                 ;$058631 |
    LDA.W #$0000                  ;$058634 |
    STA.W $350F,Y                 ;$058637 |
    STA.W $3507,Y                 ;$05863A |

CODE_05863D:
    RTL                           ;$05863D |
    LDY.B $39                     ;$05863E |
    LDA.W #$0008                  ;$058640 |
    STA.W $3513,Y                 ;$058643 |
    LDA.W #$0008                  ;$058646 |
    STA.W $3517,Y                 ;$058649 |
    LDA.W #$000C                  ;$05864C |
    LDX.W $36FA,Y                 ;$05864F |
    BPL CODE_058657               ;$058652 |
    LDA.W #$FFF4                  ;$058654 |

CODE_058657:
    STA.W $350B,Y                 ;$058657 |
    LDA.W #$0000                  ;$05865A |
    STA.W $350F,Y                 ;$05865D |
    STA.W $3507,Y                 ;$058660 |
    RTS                           ;$058663 |
    LDA.W $7435,Y                 ;$058664 |
    BNE CODE_05867C               ;$058667 |
    LDA.W $36C6,Y                 ;$058669 |
    BNE CODE_05867C               ;$05866C |
    LDA.W $748D,Y                 ;$05866E |
    CMP.W #$0004                  ;$058671 |
    BEQ CODE_05867C               ;$058674 |
    LDA.W #$0E26                  ;$058676 |
    STA.W $34C5,Y                 ;$058679 |

CODE_05867C:
    RTS                           ;$05867C |
    LDA.W #$000E                  ;$05867D |
    STA.W $3513,Y                 ;$058680 |
    LDA.W #$000E                  ;$058683 |
    STA.W $3513,Y                 ;$058686 |
    LDA.W Obj_XPositionMirror,Y   ;$058689 |
    STA.W $350B,Y                 ;$05868C |
    LDA.W Obj_YPositionMirror,Y   ;$05868F |
    STA.W $350F,Y                 ;$058692 |
    LDA.W #$0000                  ;$058695 |
    STA.W $3507,Y                 ;$058698 |
    RTL                           ;$05869B |

    LDY.B $39                     ;$05869C |
    LDX.W $7435,Y                 ;$05869E |
    LDA.L DATA8_0586CD,X          ;$0586A1 |
    STA.W $3513,Y                 ;$0586A5 |
    LDA.L DATA8_0586D1,X          ;$0586A8 |
    STA.W $3517,Y                 ;$0586AC |
    LDA.L DATA8_0586D9,X          ;$0586AF |
    STA.W $350F,Y                 ;$0586B3 |
    LDA.L DATA8_0586D5,X          ;$0586B6 |
    LDX.W $36FA,Y                 ;$0586BA |
    BPL CODE_0586C3               ;$0586BD |
    EOR.W #$FFFF                  ;$0586BF |
    INC A                         ;$0586C2 |

CODE_0586C3:
    STA.W $350B,Y                 ;$0586C3 |
    LDA.W #$0000                  ;$0586C6 |
    STA.W $3507,Y                 ;$0586C9 |
    RTS                           ;$0586CC |

DATA8_0586CD:
    db $0A,$00,$0C,$00            ;$0586CD |

DATA8_0586D1:
    db $0E,$00,$12,$00            ;$0586D1 |

DATA8_0586D5:
    db $0E,$00,$12,$00            ;$0586D5 |

DATA8_0586D9:
    db $00,$00,$00,$00            ;$0586D9 |
    LDY.B $39                     ;$0586DD |
    LDY.B $39                     ;$0586DF |
    LDA.W $368E,Y                 ;$0586E1 |
    AND.W #$0F00                  ;$0586E4 |
    BEQ CODE_05870C               ;$0586E7 |
    LDA.W #$0010                  ;$0586E9 |
    STA.W $3513,Y                 ;$0586EC |
    LDA.W #$0006                  ;$0586EF |
    STA.W $3517,Y                 ;$0586F2 |
    LDA.W #$0010                  ;$0586F5 |
    LDX.W $36FA,Y                 ;$0586F8 |
    BPL CODE_058700               ;$0586FB |
    LDA.W #$FFF0                  ;$0586FD |

CODE_058700:
    STA.W $350B,Y                 ;$058700 |
    LDA.W #$0000                  ;$058703 |
    STA.W $350F,Y                 ;$058706 |
    STA.W $3507,Y                 ;$058709 |

CODE_05870C:
    RTS                           ;$05870C |
    LDY.B $39                     ;$05870D |
    LDA.W #$FFFF                  ;$05870F |
    STA.W $3513,Y                 ;$058712 |
    STA.W $3517,Y                 ;$058715 |
    LDA.W #$0000                  ;$058718 |
    STA.W $350B,Y                 ;$05871B |
    STA.W $350F,Y                 ;$05871E |
    STA.W $3507,Y                 ;$058721 |
    RTS                           ;$058724 |

CODE_FL_058725:
    LDA.W #$0001                  ;$058725 |
    STA.W Obj_VAR8,Y              ;$058728 |
    LDA.W #$0000                  ;$05872B |
    STA.W Obj_VAR9,Y              ;$05872E |
    LDA.W #$FFFF                  ;$058731 |
    STA.W $35C9,Y                 ;$058734 |
    RTL                           ;$058737 |

CODE_FL_058738:
    STA.B SNES_WaitForCommand_waitForMessage;$058738 |
    LDX.B $39                     ;$05873A |
    LDA.W Obj_VAR8,X              ;$05873C |
    BEQ CODE_05877D               ;$05873F |
    DEC A                         ;$058741 |
    BNE CODE_05877A               ;$058742 |
    LDA.W #$00C8                  ;$058744 |
    STA.B $16                     ;$058747 |
    LDY.W Obj_VAR9,X              ;$058749 |
    LDA.B [SNES_WaitForCommand_waitForMessage],Y;$05874C |
    BPL CODE_058762               ;$05874E |
    CMP.W #$FFFF                  ;$058750 |
    BNE CODE_05875D               ;$058753 |
    STA.W $35C9,X                 ;$058755 |
    LDA.W #$0000                  ;$058758 |
    BEQ CODE_05877A               ;$05875B |

CODE_05875D:
    LDY.W #$0000                  ;$05875D |
    LDA.B [SNES_WaitForCommand_waitForMessage],Y;$058760 |

CODE_058762:
    PHA                           ;$058762 |
    INY                           ;$058763 |
    INY                           ;$058764 |
    LDA.B [SNES_WaitForCommand_waitForMessage],Y;$058765 |
    STA.W $35C9,X                 ;$058767 |
    INY                           ;$05876A |
    INY                           ;$05876B |
    TYA                           ;$05876C |
    STA.W Obj_VAR9,X              ;$05876D |
    INC.W $33DB                   ;$058770 |
    LDA.W $33DB                   ;$058773 |
    STA.W $34B1,X                 ;$058776 |
    PLA                           ;$058779 |

CODE_05877A:
    STA.W Obj_VAR8,X              ;$05877A |

CODE_05877D:
    TXY                           ;$05877D |
    RTL                           ;$05877E |

    STA.B SNES_WaitForCommand_waitForMessage;$05877F |
    STX.B $16                     ;$058781 |

CODE_FL_058783:
    LDA.W Obj_XPositionMirror,Y   ;$058783 |
    STA.W $34FF                   ;$058786 |
    LDA.W Obj_YPositionMirror,Y   ;$058789 |
    STA.W $3501                   ;$05878C |
    LDY.W #$0000                  ;$05878F |
    SEP #$20                      ;$058792 |
    LDA.B [SNES_WaitForCommand_waitForMessage],Y;$058794 |
    STA.W $34DB                   ;$058796 |
    INY                           ;$058799 |
    LDA.B [SNES_WaitForCommand_waitForMessage],Y;$05879A |
    STA.W $34DD                   ;$05879C |
    INY                           ;$05879F |
    STZ.W $34DC                   ;$0587A0 |
    STZ.W $34DE                   ;$0587A3 |
    LDA.B [SNES_WaitForCommand_waitForMessage],Y;$0587A6 |
    STA.W $34DF                   ;$0587A8 |
    INY                           ;$0587AB |
    LDA.B [SNES_WaitForCommand_waitForMessage],Y;$0587AC |
    STA.W $34E1                   ;$0587AE |
    INY                           ;$0587B1 |
    LDA.B [SNES_WaitForCommand_waitForMessage],Y;$0587B2 |
    STA.W $34E3                   ;$0587B4 |
    INY                           ;$0587B7 |
    STZ.W $34E0                   ;$0587B8 |
    STZ.W $34E2                   ;$0587BB |
    STZ.W $34E4                   ;$0587BE |
    LDA.B [SNES_WaitForCommand_waitForMessage],Y;$0587C1 |
    STA.W $34E5                   ;$0587C3 |
    STZ.W $34E6                   ;$0587C6 |
    INY                           ;$0587C9 |
    REP #$20                      ;$0587CA |
    LDA.B [SNES_WaitForCommand_waitForMessage],Y;$0587CC |
    STA.W $34E7                   ;$0587CE |
    STZ.W $34F3                   ;$0587D1 |
    LDY.B $39                     ;$0587D4 |
    JSL.L CODE_FL_058891          ;$0587D6 |
    RTL                           ;$0587DA |

    STA.B SNES_WaitForCommand_waitForMessage;$0587DB |
    STX.B $16                     ;$0587DD |
    STA.W $790E,Y                 ;$0587DF |
    JSL.L CODE_FL_058783          ;$0587E2 |
    LDY.B $39                     ;$0587E6 |
    LDA.W $78E6,Y                 ;$0587E8 |
    BEQ CODE_0587F5               ;$0587EB |
    LDA.W $790E,Y                 ;$0587ED |
    LDY.W #$0002                  ;$0587F0 |
    BRA CODE_05880D               ;$0587F3 |


CODE_0587F5:
    LDY.W #$0000                  ;$0587F5 |
    BCC CODE_05880D               ;$0587F8 |
    LDY.W #$0006                  ;$0587FA |
    CPX.W #$0000                  ;$0587FD |
    BEQ CODE_05880D               ;$058800 |
    LDY.W #$0004                  ;$058802 |
    CPX.W #$0002                  ;$058805 |
    BEQ CODE_05880D               ;$058808 |
    LDY.W #$0000                  ;$05880A |

CODE_05880D:
    PLA                           ;$05880D |
    INC A                         ;$05880E |
    STA.B SNES_WaitForCommand_waitForMessage;$05880F |
    SEP #$20                      ;$058811 |
    PLA                           ;$058813 |
    STA.B $16                     ;$058814 |
    STA.W $602A                   ;$058816 |
    REP #$20                      ;$058819 |
    LDA.B [SNES_WaitForCommand_waitForMessage],Y;$05881B |
    STA.B SNES_WaitForCommand_waitForMessage;$05881D |
    STA.W CurrentScriptPointer    ;$05881F |
    LDY.B $39                     ;$058822 |
    JML.W [CurrentScriptPointer]  ;$058824 |

    LDY.B $39                     ;$058827 |
    LDA.W Obj_XPositionMirror,Y   ;$058829 |
    STA.W $34FF                   ;$05882C |
    LDA.W Obj_YPositionMirror,Y   ;$05882F |
    STA.W $3501                   ;$058832 |
    LDA.W #$0010                  ;$058835 |
    STA.W $34DB                   ;$058838 |
    LDA.W #$0010                  ;$05883B |
    STA.W $34DD                   ;$05883E |
    LDA.W #$0000                  ;$058841 |
    STA.W $34DF                   ;$058844 |
    LDA.W #$0000                  ;$058847 |
    STA.W $34E1                   ;$05884A |
    LDA.W #$0000                  ;$05884D |
    STA.W $34E3                   ;$058850 |
    LDA.W #$000A                  ;$058853 |
    STA.W $34E5                   ;$058856 |
    LDA.W #$0000                  ;$058859 |
    STA.W $34E7                   ;$05885C |
    JMP.W CODE_FL_058862          ;$05885F |


CODE_FL_058862:
    JSR.W CODE_FN_05949D          ;$058862 |
    LDA.W #$0000                  ;$058865 |
    JMP.W CODE_FL_058891          ;$058868 |

CODE_FL_05886B:
    JSR.W CODE_FN_05949D          ;$05886B |
    LDA.W #$0002                  ;$05886E |
    JMP.W CODE_FL_058891          ;$058871 |

CODE_JL_058874:
    LDA.W $34DF                   ;$058874 |
    AND.W #$0040                  ;$058877 |
    BEQ CODE_05887F               ;$05887A |
    JMP.W CODE_JP_059507          ;$05887C |

CODE_05887F:
    LDA.W #$0004                  ;$05887F |
    JMP.W CODE_FL_058891          ;$058882 |

CODE_FL_058885:
    LDA.W #$0006                  ;$058885 |
    JMP.W CODE_FL_058891          ;$058888 |

CODE_FL_05888B:
    LDA.W #$0008                  ;$05888B |
    JMP.W CODE_FL_058891          ;$05888E |

CODE_FL_058891:
    STA.W $3507                   ;$058891 |
    STZ.W $33FD                   ;$058894 |
    STZ.W $34F3                   ;$058897 |
    STZ.W $33F9                   ;$05889A |
    STZ.W $33F5                   ;$05889D |
    STZ.W $3503                   ;$0588A0 |
    STZ.W $3505                   ;$0588A3 |
    STZ.W $33D9                   ;$0588A6 |
    LDY.W #$000E                  ;$0588A9 |

CODE_0588AC:
    LDA.W $3407,Y                 ;$0588AC |
    BMI CODE_0588B8               ;$0588AF |
    PHY                           ;$0588B1 |
    JSR.W CODE_FN_058902          ;$0588B2 |
    PLY                           ;$0588B5 |
    BCS CODE_0588F2               ;$0588B6 |

CODE_0588B8:
    DEY                           ;$0588B8 |
    DEY                           ;$0588B9 |
    BPL CODE_0588AC               ;$0588BA |
    LDY.W $35CB                   ;$0588BC |
    BMI CODE_0588D1               ;$0588BF |

CODE_0588C1:
    STY.W $34E9                   ;$0588C1 |
    JSR.W CODE_FN_058ADC          ;$0588C4 |
    BCS CODE_0588F2               ;$0588C7 |
    LDX.W $34E9                   ;$0588C9 |
    LDY.W $358B,X                 ;$0588CC |
    BPL CODE_0588C1               ;$0588CF |

CODE_0588D1:
    LDA.B $39                     ;$0588D1 |
    CMP.W #$0016                  ;$0588D3 |
    CLC                           ;$0588D6 |
    BEQ CODE_0588EC               ;$0588D7 |
    LDY.W #$0004                  ;$0588D9 |

CODE_0588DC:
    LDA.W Obj_Category,Y          ;$0588DC |
    BMI CODE_0588E8               ;$0588DF |
    PHY                           ;$0588E1 |
    JSR.W CODE_FN_058D53          ;$0588E2 |
    PLY                           ;$0588E5 |
    BCS CODE_0588F2               ;$0588E6 |

CODE_0588E8:
    DEY                           ;$0588E8 |
    DEY                           ;$0588E9 |
    BNE CODE_0588DC               ;$0588EA |

CODE_0588EC:
    LDX.W $34F3                   ;$0588EC |
    BEQ CODE_0588F5               ;$0588EF |
    SEC                           ;$0588F1 |

CODE_0588F2:
    LDX.W $34F3                   ;$0588F2 |

CODE_0588F5:
    PHP                           ;$0588F5 |
    PHX                           ;$0588F6 |
    JSR.W CODE_FN_058000          ;$0588F7 |
    LDA.W $33EF                   ;$0588FA |
    LDY.B $39                     ;$0588FD |
    PLX                           ;$0588FF |
    PLP                           ;$058900 |
    RTL                           ;$058901 |

CODE_FN_058902:
    LDA.W $3487,Y                 ;$058902 |
    AND.W #$0002                  ;$058905 |
    BNE CODE_058940               ;$058908 |
    LDA.W $3417,Y                 ;$05890A |
    SEC                           ;$05890D |
    SBC.W $34FF                   ;$05890E |
    BPL CODE_058917               ;$058911 |
    EOR.W #$FFFF                  ;$058913 |
    INC A                         ;$058916 |

CODE_058917:
    SEC                           ;$058917 |
    SBC.W $3437,Y                 ;$058918 |
    SEC                           ;$05891B |
    SBC.W $34DB                   ;$05891C |
    BPL CODE_05893E               ;$05891F |
    STZ.W $34F7                   ;$058921 |
    LDA.W $3427,Y                 ;$058924 |
    SEC                           ;$058927 |
    SBC.W $3501                   ;$058928 |
    BPL CODE_058934               ;$05892B |
    INC.W $34F7                   ;$05892D |
    EOR.W #$FFFF                  ;$058930 |
    INC A                         ;$058933 |

CODE_058934:
    SEC                           ;$058934 |
    SBC.W $3447,Y                 ;$058935 |
    SEC                           ;$058938 |
    SBC.W $34DD                   ;$058939 |
    BMI CODE_058940               ;$05893C |

CODE_05893E:
    CLC                           ;$05893E |
    RTS                           ;$05893F |


CODE_058940:
    LDA.W $3467,Y                 ;$058940 |
    AND.W #$0010                  ;$058943 |
    BEQ CODE_05895A               ;$058946 |
    LDA.W $3457,Y                 ;$058948 |
    CMP.W #$0002                  ;$05894B |
    BNE CODE_05895A               ;$05894E |
    LDX.W $3507                   ;$058950 |
    CPX.W #$0002                  ;$058953 |
    BEQ CODE_05895A               ;$058956 |
    CLC                           ;$058958 |
    RTS                           ;$058959 |


CODE_05895A:
    LDA.W $3417,Y                 ;$05895A |
    STA.W $34FB                   ;$05895D |
    LDA.W $3427,Y                 ;$058960 |
    STA.W $34FD                   ;$058963 |
    LDA.W #$0002                  ;$058966 |
    STA.W $33EF                   ;$058969 |
    LDX.W $3507                   ;$05896C |
    JMP.W (DATA8_058972,X)        ;$05896F |

DATA8_058972:
    db $7C,$89,$01,$8A,$75,$8A,$84,$8A;$058972 |
    db $C8,$8A                    ;$05897A |
    LDA.W $3457,Y                 ;$05897C |
    STA.W $34EB                   ;$05897F |
    BNE CODE_0589A1               ;$058982 |
    LDA.W $3497,Y                 ;$058984 |
    BEQ CODE_0589A1               ;$058987 |
    LDA.W $34E1                   ;$058989 |
    AND.W #$0040                  ;$05898C |
    BEQ CODE_05899F               ;$05898F |
    LDX.W #$0002                  ;$058991 |
    CPY.W #$0008                  ;$058994 |
    BCC CODE_0589E1               ;$058997 |
    LDX.W #$0004                  ;$058999 |
    INC.W $34C9,X                 ;$05899C |

CODE_05899F:
    CLC                           ;$05899F |
    RTS                           ;$0589A0 |

CODE_0589A1:
    LDA.W $3467,Y                 ;$0589A1 |
    AND.W #$00FF                  ;$0589A4 |
    STA.W $34ED                   ;$0589A7 |
    LDA.W $3468,Y                 ;$0589AA |
    AND.W #$00FF                  ;$0589AD |
    STA.W $34EF                   ;$0589B0 |
    LDA.W $3487,Y                 ;$0589B3 |
    AND.W #$00FF                  ;$0589B6 |
    STA.W $34F1                   ;$0589B9 |
    LDA.W $3488,Y                 ;$0589BC |
    AND.W #$00FF                  ;$0589BF |
    STA.W $33F9                   ;$0589C2 |
    LDA.W $3497,Y                 ;$0589C5 |
    BEQ CODE_0589D6               ;$0589C8 |
    STY.B WorkRAM_Start           ;$0589CA |
    LDA.W $34A7,Y                 ;$0589CC |
    JSR.W CODE_FN_0597AA          ;$0589CF |
    LDY.B WorkRAM_Start           ;$0589D2 |
    BCC CODE_05899F               ;$0589D4 |

CODE_0589D6:
    LDX.W #$0002                  ;$0589D6 |
    CPY.W #$0008                  ;$0589D9 |
    BCC CODE_0589E1               ;$0589DC |
    LDX.W #$0004                  ;$0589DE |

CODE_0589E1:
    INC.W $34C9,X                 ;$0589E1 |
    LDA.B $39                     ;$0589E4 |
    STA.W $34CD,X                 ;$0589E6 |
    LDA.W $34ED                   ;$0589E9 |
    AND.W #$0010                  ;$0589EC |
    BNE CODE_0589FA               ;$0589EF |
    LDA.W $3497,Y                 ;$0589F1 |
    BEQ CODE_0589FA               ;$0589F4 |
    JSL.L CODE_FL_059696          ;$0589F6 |

CODE_0589FA:
    JSR.W CODE_FN_059465          ;$0589FA |
    TXY                           ;$0589FD |
    JMP.W CODE_JP_059113          ;$0589FE |
    LDA.W $3457,Y                 ;$058A01 |
    BNE CODE_058A0C               ;$058A04 |
    LDA.W $3497,Y                 ;$058A06 |
    CLC                           ;$058A09 |
    BNE CODE_058A41               ;$058A0A |

CODE_058A0C:
    LDA.W $3467,Y                 ;$058A0C |
    BIT.W #$0020                  ;$058A0F |
    BNE CODE_058A45               ;$058A12 |
    BIT.W #$0010                  ;$058A14 |
    BNE CODE_058A42               ;$058A17 |
    STY.B WorkRAM_Start           ;$058A19 |
    LDA.W $34A7,Y                 ;$058A1B |
    JSR.W CODE_FN_0597AA          ;$058A1E |
    LDY.B WorkRAM_Start           ;$058A21 |
    BCC CODE_058A41               ;$058A23 |
    LDA.W #$0002                  ;$058A25 |
    STA.W $34F3                   ;$058A28 |
    LDX.W #$0002                  ;$058A2B |
    CPY.W #$0008                  ;$058A2E |
    BCC CODE_058A36               ;$058A31 |
    LDX.W #$0004                  ;$058A33 |

CODE_058A36:
    LDA.W $3468,Y                 ;$058A36 |
    AND.W #$00FF                  ;$058A39 |
    JSL.L CODE_FL_059696          ;$058A3C |
    SEC                           ;$058A40 |

CODE_058A41:
    RTS                           ;$058A41 |

CODE_058A42:
    JMP.W CODE_JP_059398          ;$058A42 |


CODE_058A45:
    LDA.W $3457,Y                 ;$058A45 |
    STA.W $34EB                   ;$058A48 |
    LDA.W $3467,Y                 ;$058A4B |
    AND.W #$00FF                  ;$058A4E |
    STA.W $34ED                   ;$058A51 |
    LDA.W $3468,Y                 ;$058A54 |
    AND.W #$00FF                  ;$058A57 |
    STA.W $34EF                   ;$058A5A |
    LDA.W $3487,Y                 ;$058A5D |
    AND.W #$00FF                  ;$058A60 |
    STA.W $34F1                   ;$058A63 |
    LDX.W #$0002                  ;$058A66 |
    CPY.W #$0008                  ;$058A69 |
    BCC CODE_058A71               ;$058A6C |
    LDX.W #$0004                  ;$058A6E |

CODE_058A71:
    TXY                           ;$058A71 |
    JMP.W CODE_JP_0591CD          ;$058A72 |
    LDA.W $3457,Y                 ;$058A75 |
    BEQ CODE_058A82               ;$058A78 |
    LDA.W $3497,Y                 ;$058A7A |
    BEQ CODE_058A82               ;$058A7D |
    INC.W $33F5                   ;$058A7F |

CODE_058A82:
    CLC                           ;$058A82 |
    RTS                           ;$058A83 |
    LDA.W $3457,Y                 ;$058A84 |
    STA.W $34EB                   ;$058A87 |
    BNE CODE_058A91               ;$058A8A |
    LDA.W $3497,Y                 ;$058A8C |
    BNE CODE_058AC6               ;$058A8F |

CODE_058A91:
    LDA.W $3467,Y                 ;$058A91 |
    AND.W #$00FF                  ;$058A94 |
    STA.W $34ED                   ;$058A97 |
    LDA.W $3468,Y                 ;$058A9A |
    AND.W #$00FF                  ;$058A9D |
    STA.W $34EF                   ;$058AA0 |
    LDA.W $3487,Y                 ;$058AA3 |
    AND.W #$00FF                  ;$058AA6 |
    STA.W $34F1                   ;$058AA9 |
    LDA.W $3497,Y                 ;$058AAC |
    BNE CODE_058AC6               ;$058AAF |
    LDX.W #$0002                  ;$058AB1 |
    CPY.W #$0008                  ;$058AB4 |
    BCC CODE_058ABC               ;$058AB7 |
    LDX.W #$0004                  ;$058AB9 |

CODE_058ABC:
    INC.W $34C9,X                 ;$058ABC |
    JSR.W CODE_FN_059465          ;$058ABF |
    TXY                           ;$058AC2 |
    JMP.W CODE_JP_059113          ;$058AC3 |

CODE_058AC6:
    CLC                           ;$058AC6 |
    RTS                           ;$058AC7 |
    LDA.W $3468,Y                 ;$058AC8 |
    AND.W #$001C                  ;$058ACB |
    CMP.W #$0008                  ;$058ACE |
    CLC                           ;$058AD1 |
    BNE CODE_058ADB               ;$058AD2 |
    CMP.W #$000C                  ;$058AD4 |
    CLC                           ;$058AD7 |
    BEQ CODE_058ADB               ;$058AD8 |
    SEC                           ;$058ADA |

CODE_058ADB:
    RTS                           ;$058ADB |

CODE_FN_058ADC:
    LDX.W #$0000                  ;$058ADC |
    CPY.W #$0016                  ;$058ADF |
    BCC CODE_058AE7               ;$058AE2 |
    LDX.W #$0002                  ;$058AE4 |

CODE_058AE7:
    JMP.W (PTR16_058AEA,X)        ;$058AE7 |

PTR16_058AEA:
    dw CODE_058AEE                ;$058AEA |
    dw CODE_058C33                ;$058AEC |

CODE_058AEE:
    LDA.W Obj_VAR0,Y              ;$058AEE |
    LSR A                         ;$058AF1 |
    BCS CODE_058B40               ;$058AF2 |
    LDX.W $35C9,Y                 ;$058AF4 |
    BMI CODE_058B40               ;$058AF7 |
    SEP #$20                      ;$058AF9 |
    LDA.L DATA8_C827FE,X          ;$058AFB |
    STA.B $2A                     ;$058AFF |
    LDA.L DATA8_C82842,X          ;$058B01 |
    STA.B $2C                     ;$058B05 |
    STZ.B $2B                     ;$058B07 |
    STZ.B $2D                     ;$058B09 |
    REP #$20                      ;$058B0B |
    LDA.W Obj_XPositionMirror,Y   ;$058B0D |
    SEC                           ;$058B10 |
    SBC.W $34FF                   ;$058B11 |
    BPL CODE_058B1A               ;$058B14 |
    EOR.W #$FFFF                  ;$058B16 |
    INC A                         ;$058B19 |

CODE_058B1A:
    SEC                           ;$058B1A |
    SBC.B $2A                     ;$058B1B |
    SEC                           ;$058B1D |
    SBC.W $34DB                   ;$058B1E |
    CLC                           ;$058B21 |
    BPL CODE_058B40               ;$058B22 |
    STZ.W $34F7                   ;$058B24 |
    LDA.W Obj_YPositionMirror,Y   ;$058B27 |
    SEC                           ;$058B2A |
    SBC.W $3501                   ;$058B2B |
    BPL CODE_058B37               ;$058B2E |
    INC.W $34F7                   ;$058B30 |
    EOR.W #$FFFF                  ;$058B33 |
    INC A                         ;$058B36 |

CODE_058B37:
    SEC                           ;$058B37 |
    SBC.B $2C                     ;$058B38 |
    SEC                           ;$058B3A |
    SBC.W $34DD                   ;$058B3B |
    BMI CODE_058B42               ;$058B3E |

CODE_058B40:
    CLC                           ;$058B40 |
    RTS                           ;$058B41 |

CODE_058B42:
    LDA.W Obj_XPositionMirror,Y   ;$058B42 |
    STA.W $34FB                   ;$058B45 |
    LDA.W Obj_YPositionMirror,Y   ;$058B48 |
    STA.W $34FD                   ;$058B4B |
    LDA.W #$0004                  ;$058B4E |
    STA.W $33EF                   ;$058B51 |
    PHX                           ;$058B54 |
    LDX.W $3507                   ;$058B55 |
    JMP.W (PTR16_058B5B,X)        ;$058B58 |
PTR16_058B5B:
    dw CODE_058B65                ;$058B5B |
    dw CODE_058BD5                ;$058B5D |
    dw CODE_058BFC                ;$058B5F |
    dw CODE_058B65                ;$058B61 |
    dw CODE_058C14                ;$058B63 |

CODE_058B65:
    PLX                           ;$058B65 |
    SEP #$20                      ;$058B66 |
    LDA.L DATA8_C82886,X          ;$058B68 |
    STA.W $34EB                   ;$058B6C |
    LDA.L DATA8_C828CA,X          ;$058B6F |
    STA.W $34ED                   ;$058B73 |
    LDA.L DATA8_C8290E,X          ;$058B76 |
    STA.W $34EF                   ;$058B7A |
    LDA.L DATA8_C82952,X          ;$058B7D |
    STA.W $34F1                   ;$058B81 |
    LDA.L DATA8_C82A1E,X          ;$058B84 |
    STA.W $33F9                   ;$058B88 |
    STZ.W $34EC                   ;$058B8B |
    STZ.W $34EE                   ;$058B8E |
    STZ.W $34F0                   ;$058B91 |
    STZ.W $34F2                   ;$058B94 |
    STZ.W $33FA                   ;$058B97 |
    REP #$20                      ;$058B9A |
    STY.B WorkRAM_Start           ;$058B9C |
    STX.B CompressedDataAddr      ;$058B9E |
    LDA.W $34B1,Y                 ;$058BA0 |
    JSR.W CODE_FN_0597AA          ;$058BA3 |
    BCC CODE_058BD3               ;$058BA6 |
    LDY.B WorkRAM_Start           ;$058BA8 |
    LDA.L DATA8_C828CA,X          ;$058BAA |
    AND.W #$0008                  ;$058BAE |
    BNE CODE_058BBC               ;$058BB1 |
    LDA.W #$0001                  ;$058BB3 |
    ORA.W Obj_VAR0,Y              ;$058BB6 |
    STA.W Obj_VAR0,Y              ;$058BB9 |

CODE_058BBC:
    LDA.B $39                     ;$058BBC |
    STA.W Obj_VAR7,Y              ;$058BBE |
    LDX.W #$0002                  ;$058BC1 |
    CPY.W #$000E                  ;$058BC4 |
    BCC CODE_058BCC               ;$058BC7 |
    LDX.W #$0004                  ;$058BC9 |

CODE_058BCC:
    JSR.W CODE_FN_059465          ;$058BCC |
    TXY                           ;$058BCF |
    JMP.W CODE_JP_059113          ;$058BD0 |

CODE_058BD3:
    CLC                           ;$058BD3 |
    RTS                           ;$058BD4 |

CODE_058BD5:
    PLX                           ;$058BD5 |
    LDA.L DATA8_C828CA,X          ;$058BD6 |
    AND.W #$0008                  ;$058BDA |
    BNE CODE_058BE8               ;$058BDD |
    LDA.W #$0001                  ;$058BDF |
    ORA.W Obj_VAR0,Y              ;$058BE2 |
    STA.W Obj_VAR0,Y              ;$058BE5 |

CODE_058BE8:
    LDA.L DATA8_C828CA,X          ;$058BE8 |
    BIT.W #$0010                  ;$058BEC |
    BNE CODE_058BF9               ;$058BEF |
    LDA.W #$0002                  ;$058BF1 |
    STA.W $34F3                   ;$058BF4 |
    SEC                           ;$058BF7 |
    RTS                           ;$058BF8 |

CODE_058BF9:
    JMP.W CODE_JP_05939F          ;$058BF9 |

CODE_058BFC:
    PLX                           ;$058BFC |
    LDA.L DATA8_C828CA,X          ;$058BFD |
    AND.W #$0008                  ;$058C01 |
    BNE CODE_058C0F               ;$058C04 |
    LDA.W #$0001                  ;$058C06 |
    ORA.W Obj_VAR0,Y              ;$058C09 |
    STA.W Obj_VAR0,Y              ;$058C0C |

CODE_058C0F:
    INC.W $33F5                   ;$058C0F |
    CLC                           ;$058C12 |
    RTS                           ;$058C13 |

CODE_058C14:
    PLX                           ;$058C14 |
    LDA.L DATA8_C8290E,X          ;$058C15 |
    AND.W #$001C                  ;$058C19 |
    CMP.W #$0008                  ;$058C1C |
    CLC                           ;$058C1F |
    BNE CODE_058C32               ;$058C20 |
    CMP.W #$000C                  ;$058C22 |
    CLC                           ;$058C25 |
    BEQ CODE_058C32               ;$058C26 |
    LDA.W #$0001                  ;$058C28 |
    ORA.W Obj_VAR0,Y              ;$058C2B |
    STA.W Obj_VAR0,Y              ;$058C2E |
    SEC                           ;$058C31 |

CODE_058C32:
    RTS                           ;$058C32 |

CODE_058C33:
    LDA.W $79AE,Y                 ;$058C33 |
    BMI CODE_058C6D               ;$058C36 |
    LDA.W Obj_XPositionMirror,Y   ;$058C38 |
    SEC                           ;$058C3B |
    SBC.W $34FF                   ;$058C3C |
    BPL CODE_058C45               ;$058C3F |
    EOR.W #$FFFF                  ;$058C41 |
    INC A                         ;$058C44 |

CODE_058C45:
    SEC                           ;$058C45 |
    SBC.W $795E,Y                 ;$058C46 |
    SEC                           ;$058C49 |
    SBC.W $34DB                   ;$058C4A |
    CLC                           ;$058C4D |
    BPL CODE_058C6D               ;$058C4E |
    STZ.W $34F7                   ;$058C50 |
    LDA.W Obj_YPositionMirror,Y   ;$058C53 |
    SEC                           ;$058C56 |
    SBC.W $3501                   ;$058C57 |
    BPL CODE_058C63               ;$058C5A |
    INC.W $34F7                   ;$058C5C |
    EOR.W #$FFFF                  ;$058C5F |
    INC A                         ;$058C62 |

CODE_058C63:
    SEC                           ;$058C63 |
    SBC.W $7986,Y                 ;$058C64 |
    SEC                           ;$058C67 |
    SBC.W $34DD                   ;$058C68 |
    BMI CODE_058C6F               ;$058C6B |

CODE_058C6D:
    CLC                           ;$058C6D |
    RTS                           ;$058C6E |

CODE_058C6F:
    LDA.W Obj_XPositionMirror,Y   ;$058C6F |
    STA.W $34FB                   ;$058C72 |
    LDA.W Obj_YPositionMirror,Y   ;$058C75 |
    STA.W $34FD                   ;$058C78 |
    LDA.W #$0004                  ;$058C7B |
    STA.W $33EF                   ;$058C7E |
    LDA.W $79AE,Y                 ;$058C81 |
    AND.W #$7FFF                  ;$058C84 |
    PHA                           ;$058C87 |
    LDX.W $3507                   ;$058C88 |
    JMP.W (PTR16_058C8E,X)        ;$058C8B |
PTR16_058C8E:
    dw CODE_058C98                ;$058C8E |
    dw CODE_058CF8                ;$058C90 |
    dw CODE_058D13                ;$058C92 |
    dw CODE_058C98                ;$058C94 |
    dw CODE_058D2B                ;$058C96 |

CODE_058C98:
    PLX                           ;$058C98 |
    SEP #$20                      ;$058C99 |
    LDA.L DATA16_D02BA5,X         ;$058C9B |
    STA.W $34EB                   ;$058C9F |
    LDA.L DATA16_D02C4D,X         ;$058CA2 |
    STA.W $34ED                   ;$058CA6 |
    LDA.L DATA16_D02CA1,X         ;$058CA9 |
    STA.W $34EF                   ;$058CAD |
    LDA.L DATA16_D02CF5,X         ;$058CB0 |
    STA.W $34F1                   ;$058CB4 |
    LDA.L DATA16_D02D49,X         ;$058CB7 |
    STA.W $33F9                   ;$058CBB |
    STZ.W $33FA                   ;$058CBE |
    STZ.W $34EC                   ;$058CC1 |
    STZ.W $34EE                   ;$058CC4 |
    STZ.W $34F0                   ;$058CC7 |
    STZ.W $34F2                   ;$058CCA |
    REP #$20                      ;$058CCD |
    STY.B WorkRAM_Start           ;$058CCF |
    LDA.W $34ED                   ;$058CD1 |
    AND.W #$0008                  ;$058CD4 |
    BNE CODE_058CE2               ;$058CD7 |
    LDA.W #$8000                  ;$058CD9 |
    ORA.W $79AE,Y                 ;$058CDC |
    STA.W $79AE,Y                 ;$058CDF |

CODE_058CE2:
    LDA.W $3551,Y                 ;$058CE2 |
    JSR.W CODE_FN_0597AA          ;$058CE5 |
    BCC CODE_058CF6               ;$058CE8 |
    LDY.B WorkRAM_Start           ;$058CEA |
    LDX.W Obj_VAR2,Y              ;$058CEC |
    JSR.W CODE_FN_059465          ;$058CEF |
    TXY                           ;$058CF2 |
    JMP.W CODE_JP_059113          ;$058CF3 |

CODE_058CF6:
    CLC                           ;$058CF6 |
    RTS                           ;$058CF7 |

CODE_058CF8:
    PLX                           ;$058CF8 |
    LDA.L DATA16_D02C4D,X         ;$058CF9 |
    AND.W #$0008                  ;$058CFD |
    BNE CODE_058D0B               ;$058D00 |
    LDA.W #$8000                  ;$058D02 |
    ORA.W $79AE,Y                 ;$058D05 |
    STA.W $79AE,Y                 ;$058D08 |

CODE_058D0B:
    LDA.W #$0002                  ;$058D0B |
    STA.W $34F3                   ;$058D0E |
    SEC                           ;$058D11 |
    RTS                           ;$058D12 |

CODE_058D13:
    PLX                           ;$058D13 |
    LDA.L DATA16_D02C4D,X         ;$058D14 |
    AND.W #$0008                  ;$058D18 |
    BNE CODE_058D26               ;$058D1B |
    LDA.W #$8000                  ;$058D1D |
    ORA.W $79AE,Y                 ;$058D20 |
    STA.W $79AE,Y                 ;$058D23 |

CODE_058D26:
    INC.W $33F5                   ;$058D26 |
    CLC                           ;$058D29 |
    RTS                           ;$058D2A |

CODE_058D2B:
    PLX                           ;$058D2B |
    LDA.L DATA16_D02CA1,X         ;$058D2C |
    AND.W #$001C                  ;$058D30 |
    CMP.W #$0008                  ;$058D33 |
    CLC                           ;$058D36 |
    BNE CODE_058D52               ;$058D37 |
    CMP.W #$000C                  ;$058D39 |
    CLC                           ;$058D3C |
    BEQ CODE_058D52               ;$058D3D |
    LDA.L DATA16_D02C4D,X         ;$058D3F |
    AND.W #$0008                  ;$058D43 |
    BNE CODE_058D52               ;$058D46 |
    LDA.W #$8000                  ;$058D48 |
    ORA.W $79AE,Y                 ;$058D4B |
    STA.W $79AE,Y                 ;$058D4E |
    SEC                           ;$058D51 |

CODE_058D52:
    RTS                           ;$058D52 |


CODE_FN_058D53:
    LDA.W $7491,Y                 ;$058D53 |
    CMP.W #$0032                  ;$058D56 |
    BNE CODE_058D63               ;$058D59 |
    LDA.W $3507                   ;$058D5B |
    CMP.W #$0006                  ;$058D5E |
    BNE CODE_058D9A               ;$058D61 |

CODE_058D63:
    LDA.W $7555,Y                 ;$058D63 |
    BNE CODE_058D9A               ;$058D66 |
    TYX                           ;$058D68 |
    LDA.B $A6,X                   ;$058D69 |
    SEC                           ;$058D6B |
    SBC.W $34FF                   ;$058D6C |
    BPL CODE_058D75               ;$058D6F |
    EOR.W #$FFFF                  ;$058D71 |
    INC A                         ;$058D74 |

CODE_058D75:
    SEC                           ;$058D75 |
    SBC.W $34DB                   ;$058D76 |
    SEC                           ;$058D79 |
    SBC.B $AE,X                   ;$058D7A |
    CLC                           ;$058D7C |
    BPL CODE_058D9A               ;$058D7D |
    STZ.W $34F7                   ;$058D7F |
    LDA.B CurrentLoadedMusic,X    ;$058D82 |
    SEC                           ;$058D84 |
    SBC.W $3501                   ;$058D85 |
    BPL CODE_058D91               ;$058D88 |
    INC.W $34F7                   ;$058D8A |
    EOR.W #$FFFF                  ;$058D8D |
    INC A                         ;$058D90 |

CODE_058D91:
    SEC                           ;$058D91 |
    SBC.W $34DD                   ;$058D92 |
    SEC                           ;$058D95 |
    SBC.B $B2,X                   ;$058D96 |
    BMI CODE_058D9C               ;$058D98 |

CODE_058D9A:
    CLC                           ;$058D9A |
    RTS                           ;$058D9B |

CODE_058D9C:
    LDA.B $A6,X                   ;$058D9C |
    STA.W $34FB                   ;$058D9E |
    LDA.B CurrentLoadedMusic,X    ;$058DA1 |
    STA.W $34FD                   ;$058DA3 |
    JSR.W CODE_FN_059465          ;$058DA6 |
    LDA.W #$0000                  ;$058DA9 |
    STA.W $33EF                   ;$058DAC |
    LDA.W $35DF,Y                 ;$058DAF |
    LSR A                         ;$058DB2 |
    TAX                           ;$058DB3 |
    LDA.L DATA8_C82A62,X          ;$058DB4 |
    AND.W #$0003                  ;$058DB8 |
    TAX                           ;$058DBB |
    LDA.L DATA8_058DD6,X          ;$058DBC |
    AND.W #$00FF                  ;$058DC0 |
    STA.W $33F9                   ;$058DC3 |
    LDX.W $3507                   ;$058DC6 |
    JMP.W (PTR16_058DCC,X)        ;$058DC9 |
PTR16_058DCC:
    dw CODE_058DDA                ;$058DCC |
    dw CODE_058F5B                ;$058DCE |
    dw CODE_058F26                ;$058DD0 |
    dw CODE_058FA0                ;$058DD2 |
    dw CODE_058FCC                ;$058DD4 |

DATA8_058DD6:
    db $13,$12,$11,$11            ;$058DD6 |

CODE_058DDA:
    LDX.W $35DF,Y                 ;$058DDA |
    PHY                           ;$058DDD |
    LDA.L DATA8_C82A86,X          ;$058DDE |
    STA.B SNES_WaitForCommand_waitForMessage;$058DE2 |
    LDA.W #$00C8                  ;$058DE4 |
    STA.B $16                     ;$058DE7 |
    LDA.W $34DF                   ;$058DE9 |
    AND.W #$0007                  ;$058DEC |
    TAY                           ;$058DEF |
    LDA.B [SNES_WaitForCommand_waitForMessage],Y;$058DF0 |
    AND.W #$00FF                  ;$058DF2 |
    TAX                           ;$058DF5 |
    PLY                           ;$058DF6 |
    JMP.W (PTR16_058DFA,X)        ;$058DF7 |
PTR16_058DFA:
    dw CODE_058E26                ;$058DFA |
    dw CODE_058E02                ;$058DFC |
    dw CODE_058E5D                ;$058DFE |
    dw CODE_058E05                ;$058E00 |

CODE_058E02:
    JSR.W CODE_FN_05903D          ;$058E02 |

CODE_058E05:
    LDA.W $35DF,Y                 ;$058E05 |
    CMP.W #$000C                  ;$058E08 |
    BNE CODE_058E24               ;$058E0B |
    LDA.W $7491,Y                 ;$058E0D |
    BMI CODE_058E24               ;$058E10 |
    LDA.W $35DF                   ;$058E12 |
    BEQ CODE_058E24               ;$058E15 |
    CMP.W AbilityTable,Y          ;$058E17 |
    BEQ CODE_058E24               ;$058E1A |
    CMP.W #$0014                  ;$058E1C |
    BCS CODE_058E24               ;$058E1F |
    JMP.W CODE_JP_0590D5          ;$058E21 |

CODE_058E24:
    CLC                           ;$058E24 |
    RTS                           ;$058E25 |

CODE_058E26:
    JSR.W CODE_FN_05903D          ;$058E26 |
    LDA.W $35DF,Y                 ;$058E29 |
    LSR A                         ;$058E2C |
    TAX                           ;$058E2D |
    SEP #$20                      ;$058E2E |
    LDA.L UNREACH_C82A74,X        ;$058E30 |
    STA.W $34EB                   ;$058E34 |
    LDA.L UNREACH_C82A7D,X        ;$058E37 |
    STA.W $34ED                   ;$058E3B |
    LDA.L DATA8_C82A62,X          ;$058E3E |
    STA.W $34EF                   ;$058E42 |
    LDA.L DATA8_C82A6B,X          ;$058E45 |
    STA.W $34F1                   ;$058E49 |
    STZ.W $34EC                   ;$058E4C |
    STZ.W $34EE                   ;$058E4F |
    STZ.W $34F0                   ;$058E52 |
    STZ.W $34F2                   ;$058E55 |
    REP #$20                      ;$058E58 |
    JMP.W CODE_JP_059113          ;$058E5A |

CODE_058E5D:
    LDA.W $35DF,Y                 ;$058E5D |
    CMP.W #$0006                  ;$058E60 |
    BNE CODE_058EC1               ;$058E63 |
    LDA.W Wheelie_Rider           ;$058E65 |
    BEQ CODE_058E93               ;$058E68 |
    TYA                           ;$058E6A |
    EOR.W #$0006                  ;$058E6B |
    TAY                           ;$058E6E |
    LDA.W $34E1                   ;$058E6F |
    AND.W #$0003                  ;$058E72 |
    PHA                           ;$058E75 |
    LDA.W $74B9,Y                 ;$058E76 |
    AND.W #$0003                  ;$058E79 |
    STA.B WorkRAM_Start           ;$058E7C |
    PLA                           ;$058E7E |
    CMP.B WorkRAM_Start           ;$058E7F |
    BCC CODE_058EBE               ;$058E81 |
    STA.W $74B9,Y                 ;$058E83 |
    LDA.W $34F9                   ;$058E86 |
    STA.W $33E9,Y                 ;$058E89 |
    TYA                           ;$058E8C |
    EOR.W #$0006                  ;$058E8D |
    TAY                           ;$058E90 |
    BRA CODE_058EB0               ;$058E91 |

CODE_058E93:
    LDA.W $34E1                   ;$058E93 |
    AND.W #$0003                  ;$058E96 |
    PHA                           ;$058E99 |
    LDA.W $74B9,Y                 ;$058E9A |
    AND.W #$0003                  ;$058E9D |
    STA.B WorkRAM_Start           ;$058EA0 |
    PLA                           ;$058EA2 |
    CMP.B WorkRAM_Start           ;$058EA3 |
    BCC CODE_058EC1               ;$058EA5 |
    STA.W $74B9,Y                 ;$058EA7 |
    LDA.W $34F9                   ;$058EAA |
    STA.W $33E9,Y                 ;$058EAD |

CODE_058EB0:
    LDA.W $35DF,Y                 ;$058EB0 |
    LSR A                         ;$058EB3 |
    TAX                           ;$058EB4 |
    LDA.L DATA8_C82A62,X          ;$058EB5 |
    TYX                           ;$058EB9 |
    JSL.L CODE_FL_059696          ;$058EBA |

CODE_058EBE:
    LDA.W $35DF,Y                 ;$058EBE |

CODE_058EC1:
    CMP.W #$000C                  ;$058EC1 |
    BNE CODE_058EE0               ;$058EC4 |
    LDA.W $7491,Y                 ;$058EC6 |
    BMI CODE_058F24               ;$058EC9 |
    LDA.W $35DF                   ;$058ECB |
    BEQ CODE_058EE0               ;$058ECE |
    CMP.W AbilityTable,Y          ;$058ED0 |
    BEQ CODE_058EDD               ;$058ED3 |
    CMP.W #$0014                  ;$058ED5 |
    BCS CODE_058EE0               ;$058ED8 |
    JMP.W CODE_JP_0590D5          ;$058EDA |

CODE_058EDD:
    JMP.W CODE_JP_0590A3          ;$058EDD |


CODE_058EE0:
    LDA.W $35DF,Y                 ;$058EE0 |
    LSR A                         ;$058EE3 |
    TAX                           ;$058EE4 |
    SEP #$20                      ;$058EE5 |
    LDA.L UNREACH_C82A74,X        ;$058EE7 |
    STA.W $34EB                   ;$058EEB |
    LDA.L UNREACH_C82A7D,X        ;$058EEE |
    STA.W $34ED                   ;$058EF2 |
    LDA.L DATA8_C82A62,X          ;$058EF5 |
    STA.W $34EF                   ;$058EF9 |
    LDA.L DATA8_C82A6B,X          ;$058EFC |
    STA.W $34F1                   ;$058F00 |
    STZ.W $34EC                   ;$058F03 |
    STZ.W $34EE                   ;$058F06 |
    STZ.W $34F0                   ;$058F09 |
    STZ.W $34F2                   ;$058F0C |
    REP #$20                      ;$058F0F |
    LDA.W $34E1                   ;$058F11 |
    BIT.W #$0080                  ;$058F14 |
    BNE CODE_058F24               ;$058F17 |
    LDA.W $34EF                   ;$058F19 |
    TYX                           ;$058F1C |
    JSL.L CODE_FL_059696          ;$058F1D |
    JMP.W CODE_JP_059113          ;$058F21 |

CODE_058F24:
    CLC                           ;$058F24 |
    RTS                           ;$058F25 |

CODE_058F26:
    LDA.W $35DF,Y                 ;$058F26 |
    CMP.W #$0006                  ;$058F29 |
    BNE CODE_058F3C               ;$058F2C |
    LDA.W $34E1                   ;$058F2E |
    AND.W #$0003                  ;$058F31 |
    ORA.W #$0004                  ;$058F34 |
    LDX.W #$0000                  ;$058F37 |
    BRA CODE_058F4D               ;$058F3A |

CODE_058F3C:
    LSR A                         ;$058F3C |
    TAX                           ;$058F3D |
    LDA.L DATA8_C82A62,X          ;$058F3E |
    LDX.W #$0002                  ;$058F42 |
    BIT.W #$0080                  ;$058F45 |
    BEQ CODE_058F4D               ;$058F48 |
    LDX.W #$0004                  ;$058F4A |

CODE_058F4D:
    JSR.W (DATA8_058F55,X)        ;$058F4D |
    INC.W $33F5                   ;$058F50 |
    CLC                           ;$058F53 |
    RTS                           ;$058F54 |

DATA8_058F55:
    db $CE,$8F,$3D,$90,$53,$8F    ;$058F55 |

CODE_058F5B:
    LDA.W $35DF,Y                 ;$058F5B |
    CMP.W #$0000                  ;$058F5E |
    BEQ CODE_058F98               ;$058F61 |
    CMP.W #$0006                  ;$058F63 |
    BNE CODE_058F7C               ;$058F66 |
    LDA.W $34F9                   ;$058F68 |
    STA.W $33E9,Y                 ;$058F6B |
    LDA.W $34E1                   ;$058F6E |
    AND.W #$0003                  ;$058F71 |
    ORA.W #$0004                  ;$058F74 |
    LDX.W #$0000                  ;$058F77 |
    BRA CODE_058F8D               ;$058F7A |

CODE_058F7C:
    LSR A                         ;$058F7C |
    TAX                           ;$058F7D |
    LDA.L DATA8_C82A62,X          ;$058F7E |
    LDX.W #$0002                  ;$058F82 |
    BIT.W #$0080                  ;$058F85 |
    BEQ CODE_058F8D               ;$058F88 |
    LDX.W #$0004                  ;$058F8A |

CODE_058F8D:
    JSR.W (DATA8_058F9A,X)        ;$058F8D |
    LDA.W #$0002                  ;$058F90 |
    STA.W $34F3                   ;$058F93 |
    SEC                           ;$058F96 |
    RTS                           ;$058F97 |

CODE_058F98:
    CLC                           ;$058F98 |
    RTS                           ;$058F99 |

DATA8_058F9A:
    db $CE,$8F,$3D,$90,$98,$8F    ;$058F9A |

CODE_058FA0:
    LDA.W $35DF,Y                 ;$058FA0 |
    CMP.W #$000C                  ;$058FA3 |
    CLC                           ;$058FA6 |
    BEQ CODE_058FCB               ;$058FA7 |
    LDA.W $7449,Y                 ;$058FA9 |
    BNE CODE_058FCB               ;$058FAC |
    LDA.W $7491,Y                 ;$058FAE |
    CMP.W #$002C                  ;$058FB1 |
    CLC                           ;$058FB4 |
    BEQ CODE_058FCB               ;$058FB5 |
    LDA.W $7505,Y                 ;$058FB7 |
    AND.W #$0001                  ;$058FBA |
    CLC                           ;$058FBD |
    BNE CODE_058FCB               ;$058FBE |
    TYX                           ;$058FC0 |
    INC.W $7555,X                 ;$058FC1 |
    LDA.W #$0002                  ;$058FC4 |
    STA.W $34F3                   ;$058FC7 |
    SEC                           ;$058FCA |

CODE_058FCB:
    RTS                           ;$058FCB |

CODE_058FCC:
    CLC                           ;$058FCC |
    RTS                           ;$058FCD |

CODE_058FCE:
    STA.B WorkRAM_Start           ;$058FCE |
    AND.W #$0003                  ;$058FD0 |
    PHA                           ;$058FD3 |
    LDA.W $74B9,Y                 ;$058FD4 |
    AND.W #$0003                  ;$058FD7 |
    STA.B CompressedDataAddr      ;$058FDA |
    PLA                           ;$058FDC |
    CMP.B CompressedDataAddr      ;$058FDD |
    BCC CODE_059000               ;$058FDF |
    LDA.W Wheelie_Rider           ;$058FE1 |
    BEQ CODE_058FFB               ;$058FE4 |
    LDA.W $7435,Y                 ;$058FE6 |
    BNE CODE_058FFB               ;$058FE9 |
    TYA                           ;$058FEB |
    EOR.W #$0006                  ;$058FEC |
    TAY                           ;$058FEF |
    LDA.B WorkRAM_Start           ;$058FF0 |
    STA.W $74B9,Y                 ;$058FF2 |
    TYA                           ;$058FF5 |
    EOR.W #$0006                  ;$058FF6 |
    BRA CODE_059000               ;$058FF9 |

CODE_058FFB:
    LDA.B WorkRAM_Start           ;$058FFB |
    STA.W $74B9,Y                 ;$058FFD |

CODE_059000:
    LDA.W $34DF                   ;$059000 |
    AND.W #$0080                  ;$059003 |
    BEQ CODE_JP_059027            ;$059006 |
    LDA.W #$0002                  ;$059008 |
    STA.W $3503                   ;$05900B |
    LDA.W $34E5                   ;$05900E |
    LSR A                         ;$059011 |
    LSR A                         ;$059012 |
    JSL.L CODE_FL_0593D6          ;$059013 |
    LDA.W $35DF,Y                 ;$059017 |
    LSR A                         ;$05901A |
    TAX                           ;$05901B |
    LDA.L DATA8_C82A62,X          ;$05901C |
    TYX                           ;$059020 |
    JSL.L CODE_FL_059696          ;$059021 |
    SEC                           ;$059025 |
    RTS                           ;$059026 |

CODE_JP_059027:
    LDA.W #$0004                  ;$059027 |
    STA.W $3503                   ;$05902A |
    LDA.W $35DF,Y                 ;$05902D |
    LSR A                         ;$059030 |
    TAX                           ;$059031 |
    LDA.L DATA8_C82A62,X          ;$059032 |
    TYX                           ;$059036 |
    JSL.L CODE_FL_059696          ;$059037 |
    CLC                           ;$05903B |
    RTS                           ;$05903C |

CODE_FN_05903D:
    LDA.W $35DF,Y                 ;$05903D |
    CMP.W #$0008                  ;$059040 |
    BEQ CODE_05904A               ;$059043 |
    CMP.W #$000A                  ;$059045 |
    BNE CODE_05904D               ;$059048 |

CODE_05904A:
    JMP.W CODE_JP_059027          ;$05904A |


CODE_05904D:
    INC.W $33F5                   ;$05904D |
    LDA.W #$0002                  ;$059050 |
    STA.W $3503                   ;$059053 |
    LDA.W $34F7                   ;$059056 |
    EOR.W #$0001                  ;$059059 |
    STA.W $33E3,Y                 ;$05905C |
    LDA.W $34F9                   ;$05905F |
    EOR.W #$8000                  ;$059062 |
    STA.W $33E9,Y                 ;$059065 |
    LDA.W $34E1                   ;$059068 |
    AND.W #$001F                  ;$05906B |
    STA.W $33DD,Y                 ;$05906E |
    LDA.W $34E5                   ;$059071 |
    JSL.L CODE_FL_0593D6          ;$059074 |

CODE_FN_059078:
    TYX                           ;$059078 |
    INC.W $7555,X                 ;$059079 |
    LDA.L LOOSE_OP_059099,X       ;$05907C |
    STA.W Obj_TickCallbackAddr,X  ;$059080 |
    LDA.L DATA8_05909D,X          ;$059083 |
    SEP #$20                      ;$059087 |
    STA.W Obj_TickCallbackBank,X  ;$059089 |
    REP #$20                      ;$05908C |
    LDA.W Obj_ScriptBank,X        ;$05908E |
    AND.W #$00FF                  ;$059091 |
    ORA.W #$8000                  ;$059094 |
    STA.W Obj_ScriptBank,X        ;$059097 |
    RTS                           ;$05909A |

    db $65,$A6                    ;$05909B |

DATA8_05909D:
    db $9D,$92,$02,$00,$04,$00    ;$05909D |

CODE_JP_0590A3:
    INC.W $33F5                   ;$0590A3 |
    LDA.W #$0002                  ;$0590A6 |
    STA.W $3503                   ;$0590A9 |
    LDA.W $34F7                   ;$0590AC |
    EOR.W #$0001                  ;$0590AF |
    STA.W $33E3,Y                 ;$0590B2 |
    LDA.W $34F9                   ;$0590B5 |
    EOR.W #$8000                  ;$0590B8 |
    STA.W $33E9,Y                 ;$0590BB |
    LDA.W #$0002                  ;$0590BE |
    STA.W $33DD,Y                 ;$0590C1 |
    JSR.W CODE_FN_059078          ;$0590C4 |
    LDA.W #$0002                  ;$0590C7 |
    STA.W $33DD                   ;$0590CA |
    LDA.W #$0000                  ;$0590CD |
    STA.W $34F3                   ;$0590D0 |
    SEC                           ;$0590D3 |
    RTS                           ;$0590D4 |


CODE_JP_0590D5:
    STA.W $746D,Y                 ;$0590D5 |
    TYX                           ;$0590D8 |
    INC.W $7555,X                 ;$0590D9 |
    LDA.W #$8FE9                  ;$0590DC |
    STA.W Obj_TickCallbackAddr,Y  ;$0590DF |
    LDA.W #$0004                  ;$0590E2 |
    STA.W Obj_TickCallbackBank,Y  ;$0590E5 |
    SEP #$20                      ;$0590E8 |
    STA.W Obj_TickCallbackBank,Y  ;$0590EA |
    REP #$20                      ;$0590ED |
    LDA.W Obj_ScriptBank,Y        ;$0590EF |
    AND.W #$00FF                  ;$0590F2 |
    ORA.W #$8000                  ;$0590F5 |
    STA.W Obj_ScriptBank,Y        ;$0590F8 |
    LDA.W $34DF                   ;$0590FB |
    AND.W #$0007                  ;$0590FE |
    BEQ CODE_059105               ;$059101 |
    CLC                           ;$059103 |
    RTS                           ;$059104 |

CODE_059105:
    LDA.W #$0002                  ;$059105 |
    STA.W $33DD                   ;$059108 |
    LDA.W #$0000                  ;$05910B |
    STA.W $34F3                   ;$05910E |
    SEC                           ;$059111 |
    RTS                           ;$059112 |

CODE_JP_059113:
    STY.W $33FD                   ;$059113 |
    LDA.W $34F7                   ;$059116 |
    STA.W $33E3                   ;$059119 |
    LDA.W $34F9                   ;$05911C |
    STA.W $33E9                   ;$05911F |
    LDA.W $34ED                   ;$059122 |
    AND.W #$0030                  ;$059125 |
    LSR A                         ;$059128 |
    LSR A                         ;$059129 |
    LSR A                         ;$05912A |
    TAX                           ;$05912B |
    JMP.W (DATA8_05912F,X)        ;$05912C |

DATA8_05912F:
    db $35,$91,$0D,$93,$CD,$91    ;$05912F |

CODE_JP_059135:
    LDA.W $3507                   ;$059135 |
    CMP.W #$0006                  ;$059138 |
    BNE CODE_05915F               ;$05913B |
    LDA.W $34F1                   ;$05913D |
    AND.W #$0002                  ;$059140 |
    BNE CODE_05914B               ;$059143 |
    LDA.W #$0002                  ;$059145 |
    STA.W $3505                   ;$059148 |

CODE_05914B:
    LDA.W $34EF                   ;$05914B |
    AND.W #$001F                  ;$05914E |
    STA.W $34F5                   ;$059151 |
    STA.W $33DD                   ;$059154 |
    LDA.W #$0002                  ;$059157 |
    STA.W $34F3                   ;$05915A |
    SEC                           ;$05915D |
    RTS                           ;$05915E |

CODE_05915F:
    LDA.W $34EB                   ;$05915F |
    BEQ CODE_059195               ;$059162 |
    LDA.W $34E1                   ;$059164 |
    BIT.W #$0080                  ;$059167 |
    BNE CODE_05917F               ;$05916A |
    LDA.W $34DF                   ;$05916C |
    BIT.W #$0004                  ;$05916F |
    BEQ CODE_05917A               ;$059172 |
    LSR.W $34EB                   ;$059174 |
    LSR.W $34EB                   ;$059177 |

CODE_05917A:
    JSR.W CODE_FN_059220          ;$05917A |
    BCC CODE_05919A               ;$05917D |

CODE_05917F:
    LDA.W $34F1                   ;$05917F |
    AND.W #$0002                  ;$059182 |
    BEQ CODE_05918C               ;$059185 |
    STZ.W $3505                   ;$059187 |
    BRA CODE_059192               ;$05918A |

CODE_05918C:
    LDA.W #$0004                  ;$05918C |
    STA.W $3505                   ;$05918F |

CODE_059192:
    LDA.W #$0008                  ;$059192 |

CODE_059195:
    STA.W $34F3                   ;$059195 |
    CLC                           ;$059198 |
    RTS                           ;$059199 |

CODE_05919A:
    JSL.L CODE_FL_059299          ;$05919A |
    STA.B WorkRAM_Start           ;$05919E |
    LDA.W $34F1                   ;$0591A0 |
    AND.W #$0002                  ;$0591A3 |
    BNE CODE_0591AE               ;$0591A6 |
    LDA.W #$0002                  ;$0591A8 |
    STA.W $3505                   ;$0591AB |

CODE_0591AE:
    LDY.B $39                     ;$0591AE |
    LDA.W $77CE,Y                 ;$0591B0 |
    SEC                           ;$0591B3 |
    SBC.B WorkRAM_Start           ;$0591B4 |
    STA.W $77CE,Y                 ;$0591B6 |
    BEQ CODE_0591BD               ;$0591B9 |
    BPL CODE_0591C5               ;$0591BB |

CODE_0591BD:
    LDA.W #$0000                  ;$0591BD |
    STA.W $34F3                   ;$0591C0 |
    SEC                           ;$0591C3 |
    RTS                           ;$0591C4 |

CODE_0591C5:
    LDA.W #$0002                  ;$0591C5 |
    STA.W $34F3                   ;$0591C8 |
    SEC                           ;$0591CB |
    RTS                           ;$0591CC |

CODE_JP_0591CD:
    LDA.W $34E1                   ;$0591CD |
    AND.W #$0020                  ;$0591D0 |
    BEQ CODE_0591DD               ;$0591D3 |
    LDA.W #$0004                  ;$0591D5 |
    STA.W $34F3                   ;$0591D8 |
    CLC                           ;$0591DB |
    RTS                           ;$0591DC |

CODE_0591DD:
    TYX                           ;$0591DD |
    INC.W $7469,X                 ;$0591DE |
    LDA.W #$0012                  ;$0591E1 |
    STA.W $34F3                   ;$0591E4 |
    LDX.B $39                     ;$0591E7 |
    TYA                           ;$0591E9 |
    STA.W Obj_VAR2,X              ;$0591EA |
    LDA.W $3517,X                 ;$0591ED |
    AND.W #$FFFC                  ;$0591F0 |
    STA.W $3517,X                 ;$0591F3 |
    LDA.W $3507                   ;$0591F6 |
    CMP.W #$0006                  ;$0591F9 |
    BEQ CODE_05920F               ;$0591FC |
    LDA.W #$004A                  ;$0591FE |
    XBA                           ;$059201 |
    ORA.W #$00D0                  ;$059202 |
    TAY                           ;$059205 |
    LDA.W #$0421                  ;$059206 |
    JSL.L CODE_FL_008F64          ;$059209 |
    SEC                           ;$05920D |
    RTS                           ;$05920E |

CODE_05920F:
    LDA.W #$004A                  ;$05920F |
    XBA                           ;$059212 |
    ORA.W #$00CF                  ;$059213 |
    TAY                           ;$059216 |
    LDA.W #$78BA                  ;$059217 |
    JSL.L CODE_FL_008F64          ;$05921A |
    SEC                           ;$05921E |
    RTS                           ;$05921F |

CODE_FN_059220:
    LDA.W $34EF                   ;$059220 |
    AND.W #$001F                  ;$059223 |
    STA.W $34F5                   ;$059226 |
    STA.W $33DD                   ;$059229 |
    AND.W #$001C                  ;$05922C |
    LSR A                         ;$05922F |
    TAX                           ;$059230 |
    LDA.L DATA8_059281,X          ;$059231 |
    AND.W $34E7                   ;$059235 |
    BEQ CODE_059264               ;$059238 |
    CMP.L DATA8_05928D,X          ;$05923A |
    BEQ CODE_059272               ;$05923E |
    BCS CODE_059259               ;$059240 |
    LDA.W #$0100                  ;$059242 |
    ORA.W $33E3                   ;$059245 |
    STA.W $33E3                   ;$059248 |
    LDA.W $34EB                   ;$05924B |
    ASL A                         ;$05924E |
    CMP.W #$0100                  ;$05924F |
    BCC CODE_059257               ;$059252 |
    LDA.W #$00FF                  ;$059254 |

CODE_059257:
    CLC                           ;$059257 |
    RTS                           ;$059258 |

CODE_059259:
    LDA.W #$0300                  ;$059259 |
    ORA.W $33E3                   ;$05925C |
    STA.W $33E3                   ;$05925F |
    SEC                           ;$059262 |
    RTS                           ;$059263 |

CODE_059264:
    LDA.W #$0000                  ;$059264 |
    ORA.W $33E3                   ;$059267 |
    STA.W $33E3                   ;$05926A |
    LDA.W $34EB                   ;$05926D |
    CLC                           ;$059270 |
    RTS                           ;$059271 |

CODE_059272:
    LDA.W #$0200                  ;$059272 |
    ORA.W $33E3                   ;$059275 |
    STA.W $33E3                   ;$059278 |
    LDA.W $34EB                   ;$05927B |
    LSR A                         ;$05927E |
    CLC                           ;$05927F |
    RTS                           ;$059280 |

DATA8_059281:
    db $03,$00,$0C,$00,$30,$00,$C0,$00;$059281 |
    db $00,$03,$00,$0C            ;$059289 |

DATA8_05928D:
    db $02,$00,$08,$00,$20,$00,$80,$00;$05928D |
    db $00,$02,$00,$08            ;$059295 |

CODE_FL_059299:
    STA.B SNES_WaitForCommand_waitForMessage;$059299 |
    LDA.B SNES_WaitForCommand_waitForMessage;$05929B |
    RTL                           ;$05929D |
    STZ.W HW_MCNT                 ;$05929E |
    LDA.B SNES_WaitForCommand_waitForMessage;$0592A1 |
    STA.W HW_MA                   ;$0592A3 |
    LDA.W #$00B4                  ;$0592A6 |
    STA.W HW_MB                   ;$0592A9 |
    LDA.W #$FF00                  ;$0592AC |
    AND.W HW_MR                   ;$0592AF |
    XBA                           ;$0592B2 |
    STA.B SNES_WaitForCommand_waitForMessage;$0592B3 |
    RTL                           ;$0592B5 |


CODE_FL_0592B6:
    STA.B SNES_WaitForCommand_waitForMessage;$0592B6 |
    BIT.W WorkRAM_Start           ;$0592B8 |
    BMI CODE_0592CA               ;$0592BB |
    LDA.W #$92CA                  ;$0592BD |
    LDX.W #$0005                  ;$0592C0 |
    JSL.L SNES_ExecuteSA1         ;$0592C3 |
    LDA.B SNES_WaitForCommand_waitForMessage;$0592C7 |
    RTL                           ;$0592C9 |

CODE_0592CA:
    LDA.W #$0001                  ;$0592CA |
    STA.W HW_MCNT                 ;$0592CD |
    LDA.B SNES_WaitForCommand_waitForMessage;$0592D0 |
    XBA                           ;$0592D2 |
    LSR A                         ;$0592D3 |
    STA.W HW_MA                   ;$0592D4 |
    LDA.W DamageModifier          ;$0592D7 |
    LSR A                         ;$0592DA |
    LSR A                         ;$0592DB |
    LSR A                         ;$0592DC |
    LSR A                         ;$0592DD |
    STA.W HW_MB                   ;$0592DE |
    NOP                           ;$0592E1 |
    LDA.W HW_MR                   ;$0592E2 |
    BNE CODE_0592E8               ;$0592E5 |
    INC A                         ;$0592E7 |

CODE_0592E8:
    STA.B $16                     ;$0592E8 |
    LDA.W #$00C0                  ;$0592EA |
    JSL.L CallRNG_ModA            ;$0592ED |
    CLC                           ;$0592F1 |
    ADC.W #$00C0                  ;$0592F2 |
    STZ.W HW_MCNT                 ;$0592F5 |
    STA.W HW_MA                   ;$0592F8 |
    LDA.B $16                     ;$0592FB |
    STA.W HW_MB                   ;$0592FD |
    NOP                           ;$059300 |
    LDA.W HW_MR                   ;$059301 |
    XBA                           ;$059304 |
    ASL A                         ;$059305 |
    LDA.W $2307                   ;$059306 |
    ROL A                         ;$059309 |
    STA.B SNES_WaitForCommand_waitForMessage;$05930A |
    RTL                           ;$05930C |
    LDA.W $3507                   ;$05930D |
    CMP.W #$0006                  ;$059310 |
    BEQ CODE_05931B               ;$059313 |
    LDX.W $34EB                   ;$059315 |
    JMP.W (PTR16_05931D,X)        ;$059318 |

CODE_05931B:
    CLC                           ;$05931B |
    RTS                           ;$05931C |
PTR16_05931D:
    dw CODE_05931B                ;$05931D |
    dw CODE_059323                ;$05931F |
    dw CODE_05932C                ;$059321 |

CODE_059323:
    LDA.W #$000C                  ;$059323 |
    STA.W $34EB                   ;$059326 |
    JMP.W CODE_JP_059135          ;$059329 |

CODE_05932C:
    LDA.W $7509,Y                 ;$05932C |
    BNE CODE_059371               ;$05932F |
    LDA.W $35DF                   ;$059331 |
    BEQ CODE_059381               ;$059334 |
    CMP.W #$0010                  ;$059336 |
    BEQ CODE_05938A               ;$059339 |
    LDA.W $7435,Y                 ;$05933B |
    BEQ CODE_059358               ;$05933E |
    LDA.W $35DF                   ;$059340 |
    CMP.W #$0014                  ;$059343 |
    BCS CODE_059381               ;$059346 |
    LDA.W $35DF                   ;$059348 |
    STA.W $7509,Y                 ;$05934B |
    LDA.W $34DF                   ;$05934E |
    AND.W #$0007                  ;$059351 |
    BNE CODE_059381               ;$059354 |
    BEQ CODE_05938A               ;$059356 |

CODE_059358:
    LDA.W $35DF                   ;$059358 |
    STA.W $7509,Y                 ;$05935B |
    LDA.W $34DF                   ;$05935E |
    AND.W #$0007                  ;$059361 |
    BNE CODE_059373               ;$059364 |
    LDX.B $39                     ;$059366 |
    LDA.W #$0001                  ;$059368 |
    ORA.W $3517,X                 ;$05936B |
    STA.W $3517,X                 ;$05936E |

CODE_059371:
    CLC                           ;$059371 |
    RTS                           ;$059372 |

CODE_059373:
    LDA.W #$8000                  ;$059373 |
    ORA.W $7509,Y                 ;$059376 |
    STA.W $7509,Y                 ;$059379 |
    LDA.B $39                     ;$05937C |
    STA.W Obj_VAR2,Y              ;$05937E |

CODE_059381:
    LDA.W #$0012                  ;$059381 |
    STA.W $34EB                   ;$059384 |
    JMP.W CODE_JP_059135          ;$059387 |

CODE_05938A:
    LDA.W #$0003                  ;$05938A |
    STA.W $33DD                   ;$05938D |
    LDA.W #$0000                  ;$059390 |
    STA.W $34F3                   ;$059393 |
    SEC                           ;$059396 |
    RTS                           ;$059397 |

CODE_JP_059398:
    LDX.W $3457,Y                 ;$059398 |
    PHX                           ;$05939B |
    JMP.W (PTR16_0593AB,X)        ;$05939C |


CODE_JP_05939F:
    PHX                           ;$05939F |
    LDA.L DATA8_C82886,X          ;$0593A0 |
    AND.W #$00FF                  ;$0593A4 |
    TAX                           ;$0593A7 |
    JMP.W (PTR16_0593AB,X)        ;$0593A8 |
PTR16_0593AB:
    dw CODE_0593B1                ;$0593AB |
    dw CODE_0593B4                ;$0593AD |
    dw CODE_0593CD                ;$0593AF |

CODE_0593B1:
    PLX                           ;$0593B1 |
    CLC                           ;$0593B2 |
    RTS                           ;$0593B3 |


CODE_0593B4:
    PLX                           ;$0593B4 |
    LDA.W #$0002                  ;$0593B5 |
    CPY.W #$000E                  ;$0593B8 |
    BCC CODE_0593C0               ;$0593BB |
    LDA.W #$0004                  ;$0593BD |

CODE_0593C0:
    LDY.B $39                     ;$0593C0 |
    STA.W $79AE,Y                 ;$0593C2 |
    LDA.W #$0010                  ;$0593C5 |
    STA.W $34F3                   ;$0593C8 |
    SEC                           ;$0593CB |
    RTS                           ;$0593CC |

CODE_0593CD:
    PLX                           ;$0593CD |
    LDA.W #$0002                  ;$0593CE |
    STA.W $34F3                   ;$0593D1 |
    SEC                           ;$0593D4 |
    RTS                           ;$0593D5 |


CODE_FL_0593D6:
    STA.B WorkRAM_Start           ;$0593D6 |
    JSL.L CODE_FL_0592B6          ;$0593D8 |
    STA.B CompressedDataAddr      ;$0593DC |
    LDA.W Current_Lives,Y         ;$0593DE |
    STA.B $04                     ;$0593E1 |
    LDA.W Current_SubGame         ;$0593E3 |
    CMP.W #$0002                  ;$0593E6 |
    BNE CODE_0593EF               ;$0593E9 |
    STZ.B CompressedDataAddr      ;$0593EB |
    BRA CODE_059401               ;$0593ED |

CODE_0593EF:
    CMP.W #$0004                  ;$0593EF |
    BNE CODE_059401               ;$0593F2 |
    LDA.W $7A23                   ;$0593F4 |
    AND.W #$00FF                  ;$0593F7 |
    CMP.W #$00FF                  ;$0593FA |
    BEQ CODE_059401               ;$0593FD |
    LSR.B CompressedDataAddr      ;$0593FF |

CODE_059401:
    LDA.W Current_Lives,Y         ;$059401 |
    LDX.W $7435,Y                 ;$059404 |
    BNE CODE_05940C               ;$059407 |
    STA.W $75EB                   ;$059409 |

CODE_05940C:
    SEC                           ;$05940C |
    SBC.B CompressedDataAddr      ;$05940D |
    BEQ CODE_059413               ;$05940F |
    BPL CODE_05941B               ;$059411 |

CODE_059413:
    CLC                           ;$059413 |
    ADC.B CompressedDataAddr      ;$059414 |
    STA.B CompressedDataAddr      ;$059416 |
    LDA.W #$0000                  ;$059418 |

CODE_05941B:
    STA.W Current_Lives,Y         ;$05941B |
    LDA.W $7435,Y                 ;$05941E |
    BNE CODE_05943B               ;$059421 |
    LDA.W Current_Lives,Y         ;$059423 |
    CMP.W #$0011                  ;$059426 |
    BCS CODE_05943B               ;$059429 |
    LDA.B $04                     ;$05942B |
    CMP.W #$0011                  ;$05942D |
    BCC CODE_05943B               ;$059430 |
    PHY                           ;$059432 |
    LDX.W #$0060                  ;$059433 |
    JSL.L CODE_FL_009AEB          ;$059436 |
    PLY                           ;$05943A |

CODE_05943B:
    LDX.W $7435,Y                 ;$05943B |
    BNE CODE_05944F               ;$05943E |
    LDA.W $75ED                   ;$059440 |
    ORA.W #$0001                  ;$059443 |
    STA.W $75ED                   ;$059446 |
    LDA.B CompressedDataAddr      ;$059449 |
    JML.L CODE_JL_059951          ;$05944B |

CODE_05944F:
    RTL                           ;$05944F |
    LDA.W #$0006                  ;$059450 |
    JSL.L CallRNG_ModA            ;$059453 |
    TAX                           ;$059457 |
    LDA.L DATA8_059460,X          ;$059458 |
    AND.W #$00FF                  ;$05945C |
    RTL                           ;$05945F |


DATA8_059460:
    db $00,$04,$08,$0C,$10        ;$059460 |

CODE_FN_059465:
    STX.W $33D9                   ;$059465 |
    LDA.B $A6,X                   ;$059468 |
    CMP.W $34FF                   ;$05946A |
    LDA.W #$C000                  ;$05946D |
    BCS CODE_059475               ;$059470 |
    LDA.W #$4000                  ;$059472 |

CODE_059475:
    STA.W $34F9                   ;$059475 |
    RTS                           ;$059478 |

CODE_FL_059479:
    INC.W $33DB                   ;$059479 |
    LDA.W $33DB                   ;$05947C |
    STA.W $3551,Y                 ;$05947F |
    RTL                           ;$059482 |

CODE_FL_059483:
    LDA.W #$FFFF                  ;$059483 |
    STA.W $358B,Y                 ;$059486 |
    LDX.W $35CD                   ;$059489 |
    BMI CODE_059496               ;$05948C |
    TYA                           ;$05948E |
    STA.W $358B,X                 ;$05948F |
    STY.W $35CD                   ;$059492 |
    RTL                           ;$059495 |

CODE_059496:
    STY.W $35CB                   ;$059496 |
    STY.W $35CD                   ;$059499 |
    RTL                           ;$05949C |

CODE_FN_05949D:
    LDX.B $39                     ;$05949D |
    LDA.W $3517,X                 ;$05949F |
    AND.W #$FFFC                  ;$0594A2 |
    STA.W $3517,X                 ;$0594A5 |
    LDY.W #$0002                  ;$0594A8 |
    JSR.W CODE_FN_0594B5          ;$0594AB |
    LDY.W #$0004                  ;$0594AE |
    JSR.W CODE_FN_0594B5          ;$0594B1 |
    RTS                           ;$0594B4 |

CODE_FN_0594B5:
    LDA.W $3507,Y                 ;$0594B5 |
    BMI CODE_059506               ;$0594B8 |
    LDA.W $34E1                   ;$0594BA |
    AND.W #$0040                  ;$0594BD |
    BNE CODE_059506               ;$0594C0 |
    LDA.W $3513,Y                 ;$0594C2 |
    BMI CODE_0594F5               ;$0594C5 |
    LDA.W $350B,Y                 ;$0594C7 |
    SEC                           ;$0594CA |
    SBC.W $34FF                   ;$0594CB |
    BPL CODE_0594D4               ;$0594CE |
    EOR.W #$FFFF                  ;$0594D0 |
    INC A                         ;$0594D3 |

CODE_0594D4:
    SEC                           ;$0594D4 |
    SBC.W $3513,Y                 ;$0594D5 |
    SEC                           ;$0594D8 |
    SBC.W $34DB                   ;$0594D9 |
    BPL CODE_059506               ;$0594DC |
    LDA.W $350F,Y                 ;$0594DE |
    SEC                           ;$0594E1 |
    SBC.W $3501                   ;$0594E2 |
    BPL CODE_0594EB               ;$0594E5 |
    EOR.W #$FFFF                  ;$0594E7 |
    INC A                         ;$0594EA |

CODE_0594EB:
    SEC                           ;$0594EB |
    SBC.W $3517,Y                 ;$0594EC |
    SEC                           ;$0594EF |
    SBC.W $34DD                   ;$0594F0 |
    BPL CODE_059506               ;$0594F3 |

CODE_0594F5:
    LDA.W #$0001                  ;$0594F5 |
    CPY.W #$0002                  ;$0594F8 |
    BEQ CODE_059500               ;$0594FB |
    LDA.W #$0002                  ;$0594FD |

CODE_059500:
    ORA.W $3517,X                 ;$059500 |
    STA.W $3517,X                 ;$059503 |

CODE_059506:
    RTS                           ;$059506 |


CODE_JP_059507:
    LDY.W #$0002                  ;$059507 |
    JSR.W CODE_FN_059531          ;$05950A |
    PHP                           ;$05950D |
    LDY.W #$0004                  ;$05950E |
    JSR.W CODE_FN_059531          ;$059511 |
    LDA.W #$0000                  ;$059514 |
    ROL A                         ;$059517 |
    PLP                           ;$059518 |
    ROL A                         ;$059519 |
    TAX                           ;$05951A |
    LDA.L DATA8_05952D,X          ;$05951B |
    AND.W #$00FF                  ;$05951F |
    CLC                           ;$059522 |
    BEQ CODE_05952A               ;$059523 |
    TAX                           ;$059525 |
    LDA.W #$0000                  ;$059526 |
    SEC                           ;$059529 |

CODE_05952A:
    LDY.B $39                     ;$05952A |
    RTL                           ;$05952C |

DATA8_05952D:
    db $00,$0A,$0C,$0E            ;$05952D |

CODE_FN_059531:
    TYX                           ;$059531 |
    LDA.W Obj_Category,Y          ;$059532 |
    BMI CODE_05958B               ;$059535 |
    LDA.W $7449,Y                 ;$059537 |
    BNE CODE_05958B               ;$05953A |
    LDA.W $7555,Y                 ;$05953C |
    BNE CODE_05958B               ;$05953F |
    LDA.W $7491,Y                 ;$059541 |
    BMI CODE_05958B               ;$059544 |
    CMP.W #$0032                  ;$059546 |
    BEQ CODE_05958B               ;$059549 |
    LDA.W $35DF,Y                 ;$05954B |
    LSR A                         ;$05954E |
    TAX                           ;$05954F |
    LDA.L DATA8_C82A62,X          ;$059550 |
    AND.W #$0040                  ;$059554 |
    BNE CODE_05958B               ;$059557 |
    TYX                           ;$059559 |
    LDA.B $A6,X                   ;$05955A |
    SEC                           ;$05955C |
    SBC.W $34FF                   ;$05955D |
    BPL CODE_059566               ;$059560 |
    EOR.W #$FFFF                  ;$059562 |
    INC A                         ;$059565 |

CODE_059566:
    SEC                           ;$059566 |
    SBC.W $34DB                   ;$059567 |
    SEC                           ;$05956A |
    SBC.B $AE,X                   ;$05956B |
    CLC                           ;$05956D |
    BPL CODE_05958B               ;$05956E |
    STZ.W $34F7                   ;$059570 |
    LDA.B CurrentLoadedMusic,X    ;$059573 |
    SEC                           ;$059575 |
    SBC.W $3501                   ;$059576 |
    BPL CODE_059582               ;$059579 |
    INC.W $34F7                   ;$05957B |
    EOR.W #$FFFF                  ;$05957E |
    INC A                         ;$059581 |

CODE_059582:
    SEC                           ;$059582 |
    SBC.W $34DD                   ;$059583 |
    SEC                           ;$059586 |
    SBC.B $B2,X                   ;$059587 |
    BMI CODE_05958D               ;$059589 |

CODE_05958B:
    CLC                           ;$05958B |
    RTS                           ;$05958C |

CODE_05958D:
    SEC                           ;$05958D |
    RTS                           ;$05958E |

CODE_FL_05958F:
    LDX.B $39                     ;$05958F |
    LDA.W Obj_Table61BC,X         ;$059591 |
    INC A                         ;$059594 |
    INC A                         ;$059595 |
    ORA.W #$0040                  ;$059596 |
    XBA                           ;$059599 |
    ORA.W #$00D0                  ;$05959A |
    TYX                           ;$05959D |
    TAY                           ;$05959E |
    LDA.L LOOSE_OP_0595F3,X       ;$05959F |
    JSL.L CODE_FL_008F64          ;$0595A3 |
    LDA.W #$0032                  ;$0595A7 |
    STA.W $7491,X                 ;$0595AA |
    LDA.W #$0001                  ;$0595AD |
    STA.W $7449,X                 ;$0595B0 |
    LDA.W #$0001                  ;$0595B3 |
    STA.W $747D,X                 ;$0595B6 |
    LDA.W $34E5                   ;$0595B9 |
    LDA.W #$0000                  ;$0595BC |
    STA.W $7551,X                 ;$0595BF |
    INC.W $7555,X                 ;$0595C2 |
    LDA.W Wheelie_Rider           ;$0595C5 |
    BEQ CODE_0595F4               ;$0595C8 |
    LDA.W $7435,X                 ;$0595CA |
    BNE CODE_0595D6               ;$0595CD |
    LDY.W #$0002                  ;$0595CF |
    JML.L CODE_JL_03E3F6          ;$0595D2 |

CODE_0595D6:
    LDY.W #$0004                  ;$0595D6 |
    SEP #$20                      ;$0595D9 |
    LDA.B #$04                    ;$0595DB |
    STA.B $9B                     ;$0595DD |
    REP #$20                      ;$0595DF |
    LDA.W #$E11A                  ;$0595E1 |
    STA.B $99                     ;$0595E4 |
    LDA.W #$F413                  ;$0595E6 |
    STA.B $9E                     ;$0595E9 |
    LDA.W #$F429                  ;$0595EB |
    STA.B $A2                     ;$0595EE |
    JML.L CODE_JL_03E45B          ;$0595F0 |

CODE_0595F4:
    RTL                           ;$0595F4 |
    db $B9,$97,$45,$98            ;$0595F5 |

CODE_FL_0595F9:
    LDY.W #$0004                  ;$0595F9 |

CODE_0595FC:
    LDA.W Obj_Category,Y          ;$0595FC |
    BMI CODE_059606               ;$0595FF |
    PHY                           ;$059601 |
    JSR.W CODE_FN_05960B          ;$059602 |
    PLY                           ;$059605 |

CODE_059606:
    DEY                           ;$059606 |
    DEY                           ;$059607 |
    BNE CODE_0595FC               ;$059608 |
    RTL                           ;$05960A |

CODE_FN_05960B:
    LDA.W $7491,Y                 ;$05960B |
    CMP.W #$0032                  ;$05960E |
    BEQ CODE_059661               ;$059611 |
    LDA.W $35DF,Y                 ;$059613 |
    CMP.W #$0000                  ;$059616 |
    BEQ CODE_059661               ;$059619 |
    CMP.W #$0008                  ;$05961B |
    BEQ CODE_059661               ;$05961E |
    CMP.W #$000A                  ;$059620 |
    BEQ CODE_059661               ;$059623 |
    CMP.W #$000C                  ;$059625 |
    BEQ CODE_059661               ;$059628 |
    LDA.W $7555,Y                 ;$05962A |
    BNE CODE_059661               ;$05962D |
    TYX                           ;$05962F |
    LDA.B $A6,X                   ;$059630 |
    SEC                           ;$059632 |
    SBC.W $34FF                   ;$059633 |
    BPL CODE_05963C               ;$059636 |
    EOR.W #$FFFF                  ;$059638 |
    INC A                         ;$05963B |

CODE_05963C:
    SEC                           ;$05963C |
    SBC.W $34DB                   ;$05963D |
    SEC                           ;$059640 |
    SBC.B $AE,X                   ;$059641 |
    CLC                           ;$059643 |
    BPL CODE_059661               ;$059644 |
    STZ.W $34F7                   ;$059646 |
    LDA.B CurrentLoadedMusic,X    ;$059649 |
    SEC                           ;$05964B |
    SBC.W $3501                   ;$05964C |
    BPL CODE_059658               ;$05964F |
    INC.W $34F7                   ;$059651 |
    EOR.W #$FFFF                  ;$059654 |
    INC A                         ;$059657 |

CODE_059658:
    SEC                           ;$059658 |
    SBC.W $34DD                   ;$059659 |
    SEC                           ;$05965C |
    SBC.B $B2,X                   ;$05965D |
    BMI CODE_059663               ;$05965F |

CODE_059661:
    CLC                           ;$059661 |
    RTS                           ;$059662 |

CODE_059663:
    LDX.W $35DF,Y                 ;$059663 |
    CPX.W #$0006                  ;$059666 |
    BNE CODE_059679               ;$059669 |
    LDA.W $34E1                   ;$05966B |
    AND.W #$0003                  ;$05966E |
    ORA.W #$0004                  ;$059671 |
    LDX.W #$0000                  ;$059674 |
    BRA CODE_059688               ;$059677 |

CODE_059679:
    LDA.L DATA8_C82A62,X          ;$059679 |
    LDX.W #$0002                  ;$05967D |
    AND.W #$0080                  ;$059680 |
    BEQ CODE_059688               ;$059683 |
    LDX.W #$0004                  ;$059685 |

CODE_059688:
    JSR.W (PTR16_059690,X)        ;$059688 |
    INC.W $33F5                   ;$05968B |
    CLC                           ;$05968E |
    RTS                           ;$05968F |
PTR16_059690:
    dw CODE_058FCE                ;$059690 |
    dw CODE_FN_05903D             ;$059692 |
    dw CODE_JP_059027             ;$059694 |

CODE_FL_059696:
    PHY                           ;$059696 |
    PHX                           ;$059697 |
    TXY                           ;$059698 |
    AND.W #$0003                  ;$059699 |
    STA.B WorkRAM_Start           ;$05969C |
    LDA.W $7501,Y                 ;$05969E |
    BPL CODE_0596A6               ;$0596A1 |
    LDA.B WorkRAM_Start           ;$0596A3 |
    DEC A                         ;$0596A5 |

CODE_0596A6:
    INC A                         ;$0596A6 |
    CMP.W #$0004                  ;$0596A7 |
    BCC CODE_0596AF               ;$0596AA |
    LDA.W #$0003                  ;$0596AC |

CODE_0596AF:
    STA.W $7501,Y                 ;$0596AF |
    LDA.W $7491,Y                 ;$0596B2 |
    CMP.W #$0028                  ;$0596B5 |
    BEQ CODE_0596EA               ;$0596B8 |
    CMP.W #$002A                  ;$0596BA |
    BEQ CODE_0596EA               ;$0596BD |
    CMP.W #$001E                  ;$0596BF |
    BEQ CODE_0596EA               ;$0596C2 |
    LDA.W $7505,Y                 ;$0596C4 |
    BIT.W #$0001                  ;$0596C7 |
    BNE CODE_0596EA               ;$0596CA |
    ORA.W #$0001                  ;$0596CC |
    STA.W $7505,Y                 ;$0596CF |
    TYX                           ;$0596D2 |
    LDA.W $7435,Y                 ;$0596D3 |
    BEQ CODE_0596E0               ;$0596D6 |
    LDA.W #$0004                  ;$0596D8 |
    LDY.W #$916E                  ;$0596DB |
    BRA CODE_0596E6               ;$0596DE |

CODE_0596E0:
    LDA.W #$0002                  ;$0596E0 |
    LDY.W #$A18B                  ;$0596E3 |

CODE_0596E6:
    JSL.L CODE_FL_03BE44          ;$0596E6 |

CODE_0596EA:
    PLX                           ;$0596EA |
    PLY                           ;$0596EB |
    RTL                           ;$0596EC |

CODE_FL_0596ED:
    LDA.W $3517,Y                 ;$0596ED |
    ORA.W #$0100                  ;$0596F0 |
    STA.W $3517,Y                 ;$0596F3 |
    RTL                           ;$0596F6 |
    LDA.W $3517,Y                 ;$0596F7 |
    AND.W #$FEFF                  ;$0596FA |
    STA.W $3517,Y                 ;$0596FD |
    RTL                           ;$059700 |


CODE_FL_059701:
    LDA.W #$FFFF                  ;$059701 |
    STA.W $3551,Y                 ;$059704 |
    RTL                           ;$059707 |

CODE_FL_059708:
    TAX                           ;$059708 |
    CLC                           ;$059709 |
    ADC.W Current_Score           ;$05970A |
    STA.W Current_Score           ;$05970D |
    LDA.W #$0000                  ;$059710 |
    ADC.W $7378                   ;$059713 |
    STA.W $7378                   ;$059716 |
    TXA                           ;$059719 |
    JSL.L CODE_FL_0598D4          ;$05971A |
    RTL                           ;$05971E |

CODE_FL_05971F:
    LDA.W Current_Score           ;$05971F |
    STA.W CurrentScore_Mirror     ;$059722 |
    LDA.W $7378                   ;$059725 |
    STA.W $7374                   ;$059728 |
    RTL                           ;$05972B |

CODE_FL_05972C:
    STA.B WorkRAM_Start           ;$05972C |
    LDX.W Obj_VAR2,Y              ;$05972E |
    DEC.W $7469,X                 ;$059731 |
    AND.W #$00FF                  ;$059734 |
    CMP.W #$00FF                  ;$059737 |
    BEQ CODE_059748               ;$05973A |
    CMP.W #$0000                  ;$05973C |
    BEQ CODE_059744               ;$05973F |
    JSR.W CODE_FN_05974C          ;$059741 |

CODE_059744:
    INC.W $7465,X                 ;$059744 |
    RTL                           ;$059747 |

CODE_059748:
    INC.W $7461,X                 ;$059748 |
    RTL                           ;$05974B |

CODE_FN_05974C:
    LDX.W #$0000                  ;$05974C |
    LDA.B WorkRAM_Start           ;$05974F |
    BEQ CODE_059759               ;$059751 |
    BMI CODE_059757               ;$059753 |
    INX                           ;$059755 |
    INX                           ;$059756 |

CODE_059757:
    INX                           ;$059757 |
    INX                           ;$059758 |

CODE_059759:
    JMP.W (PTR16_05975C,X)        ;$059759 |
PTR16_05975C:
    dw CODE_059790                ;$05975C |
    dw CODE_05977F                ;$05975E |
    dw CODE_059762                ;$059760 |

CODE_059762:
    LDX.W Obj_VAR2,Y              ;$059762 |
    LDA.W $746D,X                 ;$059765 |
    BEQ CODE_059794               ;$059768 |
    BMI CODE_059794               ;$05976A |
    LDA.W $7471,X                 ;$05976C |
    BEQ CODE_05979A               ;$05976F |
    BMI CODE_05979A               ;$059771 |
    LDA.W $7471,X                 ;$059773 |
    STA.W $746D,X                 ;$059776 |
    LDA.B WorkRAM_Start           ;$059779 |
    STA.W $7471,X                 ;$05977B |
    RTS                           ;$05977E |


CODE_05977F:
    LDX.W Obj_VAR2,Y              ;$05977F |
    LDA.W $746D,X                 ;$059782 |
    BEQ CODE_059794               ;$059785 |
    BMI CODE_059794               ;$059787 |
    LDA.W $7471,X                 ;$059789 |
    BEQ CODE_05979A               ;$05978C |
    BMI CODE_05979A               ;$05978E |

CODE_059790:
    LDX.W Obj_VAR2,Y              ;$059790 |
    RTS                           ;$059793 |


CODE_059794:
    LDA.B WorkRAM_Start           ;$059794 |
    STA.W $746D,X                 ;$059796 |
    RTS                           ;$059799 |

CODE_05979A:
    LDA.B WorkRAM_Start           ;$05979A |
    STA.W $7471,X                 ;$05979C |
    RTS                           ;$05979F |

CODE_FL_0597A0:
    LDX.W Obj_VAR2,Y              ;$0597A0 |
    INC.W $7475,X                 ;$0597A3 |
    DEC.W $7479,X                 ;$0597A6 |
    RTL                           ;$0597A9 |

CODE_FN_0597AA:
    LDY.B $39                     ;$0597AA |
    PHA                           ;$0597AC |
    LDA.W $3551,Y                 ;$0597AD |
    CMP.W #$FFFF                  ;$0597B0 |
    BEQ CODE_0597C1               ;$0597B3 |
    PLA                           ;$0597B5 |
    CMP.W $3551,Y                 ;$0597B6 |
    CLC                           ;$0597B9 |
    BEQ CODE_0597C0               ;$0597BA |
    STA.W $3551,Y                 ;$0597BC |
    SEC                           ;$0597BF |

CODE_0597C0:
    RTS                           ;$0597C0 |

CODE_0597C1:
    PLA                           ;$0597C1 |
    STA.W $3551,Y                 ;$0597C2 |
    SEC                           ;$0597C5 |
    RTS                           ;$0597C6 |

CODE_FL_0597C7:
    LDY.W $7491,X                 ;$0597C7 |
    CMP.W #$0032                  ;$0597CA |
    BEQ CODE_FL_0597EF            ;$0597CD |
    STX.W $7575                   ;$0597CF |
    STA.W $7573                   ;$0597D2 |
    LDA.W #$0078                  ;$0597D5 |
    STA.W $7571                   ;$0597D8 |
    TXY                           ;$0597DB |
    LDA.W Wheelie_Rider           ;$0597DC |
    BEQ CODE_FL_0597EF            ;$0597DF |
    STZ.W $7571                   ;$0597E1 |
    PHY                           ;$0597E4 |
    TYA                           ;$0597E5 |
    EOR.W #$0006                  ;$0597E6 |
    TAY                           ;$0597E9 |
    JSL.L CODE_FL_0597EF          ;$0597EA |
    PLY                           ;$0597EE |

CODE_FL_0597EF:
    LDA.W $7435,Y                 ;$0597EF |
    BEQ CODE_059808               ;$0597F2 |
    LDX.W #$0010                  ;$0597F4 |
    LDA.W $752D,Y                 ;$0597F7 |
    BNE CODE_0597FF               ;$0597FA |
    LDX.W AbilityTable,Y          ;$0597FC |

CODE_0597FF:
    LDA.L DATA16_C4E1C5,X         ;$0597FF |
    AND.W #$00FF                  ;$059803 |
    BNE CODE_05980B               ;$059806 |

CODE_059808:
    LDA.W #$0046                  ;$059808 |

CODE_05980B:
    STA.B $28                     ;$05980B |
    STA.W HelperHP,Y              ;$05980D |
    CMP.W Current_Lives,Y         ;$059810 |
    BEQ CODE_059843               ;$059813 |
    LDA.W $7573                   ;$059815 |
    BNE CODE_05981E               ;$059818 |
    LDA.B $28                     ;$05981A |
    BRA CODE_059832               ;$05981C |

CODE_05981E:
    STA.B $2A                     ;$05981E |
    CLC                           ;$059820 |
    ADC.W Current_Lives,Y         ;$059821 |
    CMP.B $28                     ;$059824 |
    BMI CODE_059832               ;$059826 |
    LDA.B $28                     ;$059828 |
    SEC                           ;$05982A |
    SBC.W Current_Lives,Y         ;$05982B |
    STA.B $2A                     ;$05982E |
    LDA.B $28                     ;$059830 |

CODE_059832:
    STA.W Current_Lives,Y         ;$059832 |
    LDA.W $7435,Y                 ;$059835 |
    BNE CODE_059840               ;$059838 |
    LDA.B $2A                     ;$05983A |
    JSL.L CODE_FL_059918          ;$05983C |

CODE_059840:
    LDY.B $39                     ;$059840 |
    RTL                           ;$059842 |

CODE_059843:
    LDA.W $7573                   ;$059843 |
    BNE CODE_059840               ;$059846 |
    LDA.W $7435,Y                 ;$059848 |
    BNE CODE_059840               ;$05984B |
    JSL.L CODE_FL_05993F          ;$05984D |
    LDY.B $39                     ;$059851 |
    RTL                           ;$059853 |
    STZ.W $7571                   ;$059854 |
    LDA.W $7575                   ;$059857 |
    EOR.W #$0006                  ;$05985A |
    TAY                           ;$05985D |
    LDA.W $7573                   ;$05985E |
    BMI CODE_059866               ;$059861 |
    JMP.W CODE_FL_0597EF          ;$059863 |

CODE_059866:
    LDA.W #$000A                  ;$059866 |
    STA.W $35EF,Y                 ;$059869 |
    LDX.W $7575                   ;$05986C |
    LDA.W Helper_Invincible,X     ;$05986F |
    STA.W Helper_Invincible,Y     ;$059872 |
    LDA.W #$0200                  ;$059875 |
    STA.W $74C5,Y                 ;$059878 |
    LDA.W #$0000                  ;$05987B |
    LDX.W #$88C6                  ;$05987E |
    JSL.L CODE_FL_03D6B9          ;$059881 |
    LDA.W #$AE11                  ;$059885 |
    JSL.L CODE_FL_05AC5F          ;$059888 |
    RTL                           ;$05988C |


CODE_FL_05988D:
    PHA                           ;$05988D |
    LDA.W Current_SubGame         ;$05988E |
    CMP.W #$0006                  ;$059891 |
    BNE CODE_059898               ;$059894 |
    PLA                           ;$059896 |
    RTL                           ;$059897 |

CODE_059898:
    JSL.L CODE_FL_00EE0D          ;$059898 |
    BEQ CODE_0598B9               ;$05989C |
    PLA                           ;$05989E |
    CLC                           ;$05989F |
    ADC.W DamageModifier          ;$0598A0 |
    CMP.W #$0A00                  ;$0598A3 |
    BCS CODE_0598AD               ;$0598A6 |
    LDA.W #$0A00                  ;$0598A8 |
    BNE CODE_0598B5               ;$0598AB |

CODE_0598AD:
    CMP.W #$1600                  ;$0598AD |
    BCC CODE_0598B5               ;$0598B0 |
    LDA.W #$1600                  ;$0598B2 |

CODE_0598B5:
    STA.W DamageModifier          ;$0598B5 |
    RTL                           ;$0598B8 |

CODE_0598B9:
    PLA                           ;$0598B9 |
    CLC                           ;$0598BA |
    ADC.W DamageModifier          ;$0598BB |
    CMP.W #$0BB8                  ;$0598BE |
    BCS CODE_0598C8               ;$0598C1 |
    LDA.W #$0A00                  ;$0598C3 |
    BNE CODE_0598D0               ;$0598C6 |

CODE_0598C8:
    CMP.W #$1600                  ;$0598C8 |
    BCC CODE_0598D0               ;$0598CB |
    LDA.W #$1600                  ;$0598CD |

CODE_0598D0:
    STA.W DamageModifier          ;$0598D0 |
    RTL                           ;$0598D3 |


CODE_FL_0598D4:
    STA.B SNES_WaitForCommand_waitForMessage;$0598D4 |
    LDA.W WorkRAM_Start           ;$0598D6 |
    BMI CODE_0598E6               ;$0598D9 |
    LDA.W #$98E6                  ;$0598DB |
    LDX.W #$0005                  ;$0598DE |
    JSL.L SNES_ExecuteSA1         ;$0598E1 |
    RTL                           ;$0598E5 |

CODE_0598E6:
    LDA.W #$0001                  ;$0598E6 |
    STA.W HW_MCNT                 ;$0598E9 |
    LDA.B SNES_WaitForCommand_waitForMessage;$0598EC |
    CLC                           ;$0598EE |
    ADC.W $75E9                   ;$0598EF |
    STA.W HW_MA                   ;$0598F2 |
    LDA.W #$000A                  ;$0598F5 |
    STA.W HW_MB                   ;$0598F8 |
    NOP                           ;$0598FB |
    LDA.W $2308                   ;$0598FC |
    STA.W $75E9                   ;$0598FF |
    LDA.W HW_MR                   ;$059902 |
    STZ.W HW_MCNT                 ;$059905 |
    STA.W HW_MA                   ;$059908 |
    LDA.W #$FFF6                  ;$05990B |
    STA.W HW_MB                   ;$05990E |
    NOP                           ;$059911 |
    LDA.W HW_MR                   ;$059912 |
    JMP.W CODE_FL_05988D          ;$059915 |

CODE_FL_059918:
    STA.B SNES_WaitForCommand_waitForMessage;$059918 |
    LDA.W WorkRAM_Start           ;$05991A |
    BMI CODE_05992A               ;$05991D |
    LDA.W #$992A                  ;$05991F |
    LDX.W #$0005                  ;$059922 |
    JSL.L SNES_ExecuteSA1         ;$059925 |
    RTL                           ;$059929 |


CODE_05992A:
    STZ.W HW_MCNT                 ;$05992A |
    LDA.B SNES_WaitForCommand_waitForMessage;$05992D |
    STA.W HW_MA                   ;$05992F |
    LDA.W #$FFF9                  ;$059932 |
    STA.W HW_MB                   ;$059935 |
    NOP                           ;$059938 |
    LDA.W HW_MR                   ;$059939 |
    JMP.W CODE_FL_05988D          ;$05993C |

CODE_FL_05993F:
    LDA.W #$FF4D                  ;$05993F |
    JMP.W CODE_FL_05988D          ;$059942 |

CODE_FL_059945:
    LDA.W #$FFB0                  ;$059945 |
    JMP.W CODE_FL_05988D          ;$059948 |
    LDA.W #$FFC0                  ;$05994B |
    JMP.W CODE_FL_05988D          ;$05994E |


CODE_JL_059951:
    STA.B SNES_WaitForCommand_waitForMessage;$059951 |
    LDA.W WorkRAM_Start           ;$059953 |
    BMI CODE_059963               ;$059956 |
    LDA.W #$9963                  ;$059958 |
    LDX.W #$0005                  ;$05995B |
    JSL.L SNES_ExecuteSA1         ;$05995E |
    RTL                           ;$059962 |

CODE_059963:
    STZ.W HW_MCNT                 ;$059963 |
    LDA.B SNES_WaitForCommand_waitForMessage;$059966 |
    STA.W HW_MA                   ;$059968 |
    LDA.W #$000C                  ;$05996B |
    STA.W HW_MB                   ;$05996E |
    NOP                           ;$059971 |
    LDA.W HW_MR                   ;$059972 |
    JMP.W CODE_FL_05988D          ;$059975 |

CODE_FL_059978:
    LDA.W #$0080                  ;$059978 |
    JMP.W CODE_FL_05988D          ;$05997B |

CODE_FL_05997E:
    LDA.W #$0400                  ;$05997E |
    JMP.W CODE_FL_05988D          ;$059981 |

CODE_FL_059984:
    LDA.W #$0100                  ;$059984 |
    JMP.W CODE_FL_05988D          ;$059987 |

CODE_FL_05998A:
    LDA.W $75ED                   ;$05998A |
    BNE CODE_059995               ;$05998D |
    LDA.W #$FFD0                  ;$05998F |
    JMP.W CODE_FL_05988D          ;$059992 |

CODE_059995:
    RTL                           ;$059995 |
    LDA.W #$FF00                  ;$059996 |
    JMP.W CODE_FL_05988D          ;$059999 |

CODE_FL_05999C:
    LDA.W $7491,Y                 ;$05999C |
    CMP.W #$0000                  ;$05999F |
    BEQ CODE_0599B5               ;$0599A2 |
    DEC.W $75E3                   ;$0599A4 |
    BNE CODE_0599B5               ;$0599A7 |
    LDA.W #$003C                  ;$0599A9 |
    STA.W $75E3                   ;$0599AC |
    LDA.W #$FFFE                  ;$0599AF |
    JMP.W CODE_FL_05988D          ;$0599B2 |

CODE_0599B5:
    RTL                           ;$0599B5 |

CODE_FL_0599B6:
    RTL                           ;$0599B6 |

CODE_FL_0599B7:
    RTL                           ;$0599B7 |

CODE_FL_0599B8:
    LDA.W $75E7                   ;$0599B8 |
    BEQ CODE_0599C0               ;$0599BB |
    DEC.W $75E7                   ;$0599BD |

CODE_0599C0:
    RTL                           ;$0599C0 |

CODE_FL_0599C1:
    LDA.W $748D,Y                 ;$0599C1 |
    CMP.W #$0004                  ;$0599C4 |
    BNE CODE_0599E5               ;$0599C7 |
    LDA.W $75E1                   ;$0599C9 |
    BNE CODE_0599D4               ;$0599CC |
    LDA.W #$012C                  ;$0599CE |
    STA.W $75E1                   ;$0599D1 |

CODE_0599D4:
    DEC.W $75E1                   ;$0599D4 |
    BNE CODE_0599E8               ;$0599D7 |
    LDA.W #$012C                  ;$0599D9 |
    STA.W $75E1                   ;$0599DC |
    LDA.W #$FFE0                  ;$0599DF |
    JMP.W CODE_FL_05988D          ;$0599E2 |

CODE_0599E5:
    STZ.W $75E1                   ;$0599E5 |

CODE_0599E8:
    RTL                           ;$0599E8 |

CODE_FL_0599E9:
    LDA.W WorkRAM_Start           ;$0599E9 |
    BMI CODE_0599F9               ;$0599EC |
    LDA.W #$99F9                  ;$0599EE |
    LDX.W #$0005                  ;$0599F1 |
    JSL.L SNES_ExecuteSA1         ;$0599F4 |
    RTL                           ;$0599F8 |


CODE_0599F9:
    STZ.W HW_MCNT                 ;$0599F9 |
    LDA.W $75EF                   ;$0599FC |
    STA.W HW_MA                   ;$0599FF |
    LDA.W #$0180                  ;$059A02 |
    STA.W HW_MB                   ;$059A05 |
    NOP                           ;$059A08 |
    LDA.W HW_MR                   ;$059A09 |
    CLC                           ;$059A0C |
    ADC.W #$1000                  ;$059A0D |
    STA.W DamageModifier          ;$059A10 |
    RTL                           ;$059A13 |

CODE_FL_059A14:
    LDA.W #$FFA0                  ;$059A14 |
    JMP.W CODE_FL_05988D          ;$059A17 |

CODE_FL_059A1A:
    LDA.W #$FF00                  ;$059A1A |
    JMP.W CODE_FL_05988D          ;$059A1D |

CODE_FL_059A20:
    LDA.W $75F1                   ;$059A20 |
    BEQ CODE_059A2C               ;$059A23 |
    LDA.W #$FA00                  ;$059A25 |
    JSL.L CODE_FL_05988D          ;$059A28 |

CODE_059A2C:
    STZ.W $75F1                   ;$059A2C |
    RTL                           ;$059A2F |

CODE_059A30:
    LDA.W Obj_Pose,X              ;$059A30 |
    AND.W #$FFFE                  ;$059A33 |
    TAY                           ;$059A36 |
    LDA.B [$7E],Y                 ;$059A37 |
    LDY.B $80                     ;$059A39 |
    JMP.W CODE_JP_059A7D          ;$059A3B |

CODE_FL_059A3E:
    LDX.B $39                     ;$059A3E |
    LDA.W Obj_Pose,X              ;$059A40 |
    AND.W #$FFFE                  ;$059A43 |
    TAX                           ;$059A46 |
    LDA.L DATA8_C70000,X          ;$059A47 |
    LDY.W #$00C7                  ;$059A4B |
    JMP.W CODE_JP_059A7D          ;$059A4E |

CODE_FL_059A51:
    LDX.B $39                     ;$059A51 |
    LDA.W AbilityTable,X          ;$059A53 |
    CMP.W #$0012                  ;$059A56 |
    BEQ CODE_059A30               ;$059A59 |
    CMP.W #$0013                  ;$059A5B |
    BEQ CODE_059A30               ;$059A5E |
    LDA.W Obj_Pose,X              ;$059A60 |

CODE_FL_059A63:
    AND.W #$FFFE                  ;$059A63 |
    CMP.W #$014E                  ;$059A66 |
    BCC CODE_059A75               ;$059A69 |
    SBC.W #$014E                  ;$059A6B |
    TAY                           ;$059A6E |
    LDA.B [$7E],Y                 ;$059A6F |
    LDY.B $80                     ;$059A71 |
    BRA CODE_JP_059A7D            ;$059A73 |


CODE_059A75:
    TAX                           ;$059A75 |
    LDA.L DATA8_C70000,X          ;$059A76 |
    LDY.W #$00C7                  ;$059A7A |

CODE_JP_059A7D:
    STA.B SNES_WaitForCommand_waitForMessage;$059A7D |
    STY.B $16                     ;$059A7F |

CODE_059A81:
    LDA.B [SNES_WaitForCommand_waitForMessage];$059A81 |
    BNE CODE_059A88               ;$059A83 |
    LDY.B $39                     ;$059A85 |
    RTL                           ;$059A87 |


CODE_059A88:
    STA.B $32                     ;$059A88 |
    INC.B SNES_WaitForCommand_waitForMessage;$059A8A |
    INC.B SNES_WaitForCommand_waitForMessage;$059A8C |
    LDA.B [SNES_WaitForCommand_waitForMessage];$059A8E |
    STA.B $37                     ;$059A90 |
    INC.B SNES_WaitForCommand_waitForMessage;$059A92 |
    INC.B SNES_WaitForCommand_waitForMessage;$059A94 |
    LDA.B [SNES_WaitForCommand_waitForMessage];$059A96 |
    STA.B $34                     ;$059A98 |
    INC.B SNES_WaitForCommand_waitForMessage;$059A9A |
    LDA.B [SNES_WaitForCommand_waitForMessage];$059A9C |
    STA.B $35                     ;$059A9E |
    JSL.L WriteToDMAQueue         ;$059AA0 |
    INC.B SNES_WaitForCommand_waitForMessage;$059AA4 |
    INC.B SNES_WaitForCommand_waitForMessage;$059AA6 |
    BRA CODE_059A81               ;$059AA8 |

CODE_JP_059AAA:
    STA.B SNES_WaitForCommand_waitForMessage;$059AAA |
    STY.B $16                     ;$059AAC |
    LDA.W #$0003                  ;$059AAE |
    STA.B $31                     ;$059AB1 |

CODE_059AB3:
    LDA.B [SNES_WaitForCommand_waitForMessage];$059AB3 |
    BNE CODE_059ABA               ;$059AB5 |
    LDY.B $39                     ;$059AB7 |
    RTL                           ;$059AB9 |

CODE_059ABA:
    STA.B $32                     ;$059ABA |
    INC.B SNES_WaitForCommand_waitForMessage;$059ABC |
    INC.B SNES_WaitForCommand_waitForMessage;$059ABE |
    LDA.B [SNES_WaitForCommand_waitForMessage];$059AC0 |
    STA.B $37                     ;$059AC2 |
    INC.B SNES_WaitForCommand_waitForMessage;$059AC4 |
    INC.B SNES_WaitForCommand_waitForMessage;$059AC6 |
    LDA.B [SNES_WaitForCommand_waitForMessage];$059AC8 |
    STA.B $34                     ;$059ACA |
    INC.B SNES_WaitForCommand_waitForMessage;$059ACC |
    LDA.B [SNES_WaitForCommand_waitForMessage];$059ACE |
    STA.B $35                     ;$059AD0 |
    JSL.L WriteToDMABuffer        ;$059AD2 |
    INC.B SNES_WaitForCommand_waitForMessage;$059AD6 |
    INC.B SNES_WaitForCommand_waitForMessage;$059AD8 |
    BRA CODE_059AB3               ;$059ADA |

CODE_FL_059ADC:
    LDA.B [$90],Y                 ;$059ADC |
    LDY.B $92                     ;$059ADE |
    JMP.W CODE_JP_059A7D          ;$059AE0 |


CODE_FL_059AE3:
    LDA.W Kirby_Ability           ;$059AE3 |
    ASL A                         ;$059AE6 |
    TAX                           ;$059AE7 |
    LDA.L DATA8_C78DA0,X          ;$059AE8 |
    CMP.W #$FFFF                  ;$059AEC |
    BNE CODE_FL_059AF2            ;$059AEF |
    RTL                           ;$059AF1 |

CODE_FL_059AF2:
    LDY.W #$00C7                  ;$059AF2 |
    JMP.W CODE_JP_059AAA          ;$059AF5 |

CODE_FL_059AF8:
    LDA.W $643A                   ;$059AF8 |

CODE_FL_059AFB:
    AND.W #$FFFE                  ;$059AFB |
    TAY                           ;$059AFE |
    LDA.B [$81],Y                 ;$059AFF |
    LDY.B VWF_CurrentIndex        ;$059B01 |
    JMP.W CODE_JP_059A7D          ;$059B03 |

CODE_FL_059B06:
    LDY.B $39                     ;$059B06 |
    LDA.W AbilityTable,Y          ;$059B08 |
    CMP.W #$0001                  ;$059B0B |
    BEQ CODE_059B28               ;$059B0E |
    CMP.W #$0013                  ;$059B10 |
    BNE CODE_059B27               ;$059B13 |
    LDA.W Obj_Pose,Y              ;$059B15 |
    ASL A                         ;$059B18 |
    ASL A                         ;$059B19 |
    TAX                           ;$059B1A |
    LDA.L DATA8_C4D8DE,X          ;$059B1B |
    BMI CODE_059B27               ;$059B1F |
    LSR A                         ;$059B21 |
    AND.W #$FFFE                  ;$059B22 |
    BRA CODE_059B34               ;$059B25 |

CODE_059B27:
    RTL                           ;$059B27 |

CODE_059B28:
    LDA.W $643A                   ;$059B28 |
    AND.W #$FFFE                  ;$059B2B |
    SEC                           ;$059B2E |
    SBC.W $755D,Y                 ;$059B2F |
    BMI CODE_059B27               ;$059B32 |

CODE_059B34:
    TAY                           ;$059B34 |
    LDA.B [$93],Y                 ;$059B35 |
    BEQ CODE_059B27               ;$059B37 |
    LDY.B SPC_ReadAddress         ;$059B39 |
    JMP.W CODE_JP_059A7D          ;$059B3B |

CODE_FL_059B3E:
    PEA.W $007F                   ;$059B3E |
    PLB                           ;$059B41 |
    LDY.W #$8800                  ;$059B42 |
    JSL.L DecompressData          ;$059B45 |
    PLB                           ;$059B49 |
    RTL                           ;$059B4A |

CODE_FL_059B4B:
    LDA.W Helper_Ability          ;$059B4B |
    ASL A                         ;$059B4E |
    TAX                           ;$059B4F |
    LDA.L UNREACH_C78E08,X        ;$059B50 |
    CMP.W #$FFFF                  ;$059B54 |
    BNE CODE_FL_059B5A            ;$059B57 |
    RTL                           ;$059B59 |

CODE_FL_059B5A:
    LDY.W #$00C7                  ;$059B5A |
    JMP.W CODE_JP_059AAA          ;$059B5D |

CODE_FL_059B60:
    LDA.W Obj_XPositionMirror,X   ;$059B60 |
    SEC                           ;$059B63 |
    SBC.W Screen_EntityPosX       ;$059B64 |
    CMP.W #$FFF0                  ;$059B67 |
    BCS CODE_059B71               ;$059B6A |
    CMP.W #$0110                  ;$059B6C |
    BCS CODE_059B84               ;$059B6F |

CODE_059B71:
    LDA.W Obj_YPositionMirror,X   ;$059B71 |
    SEC                           ;$059B74 |
    SBC.W Screen_EntityPosY       ;$059B75 |
    CMP.W #$FFF0                  ;$059B78 |
    BCS CODE_059B82               ;$059B7B |
    CMP.W #$00F0                  ;$059B7D |
    BCS CODE_059B84               ;$059B80 |

CODE_059B82:
    SEC                           ;$059B82 |
    RTL                           ;$059B83 |


CODE_059B84:
    CLC                           ;$059B84 |
    RTL                           ;$059B85 |


CODE_FL_059B86:
    PHA                           ;$059B86 |
    AND.W #$00FF                  ;$059B87 |
    STA.B $2C                     ;$059B8A |
    PLA                           ;$059B8C |
    XBA                           ;$059B8D |
    AND.W #$00FF                  ;$059B8E |
    STA.B $2A                     ;$059B91 |
    LDA.W Obj_XPositionMirror,Y   ;$059B93 |
    SEC                           ;$059B96 |
    SBC.W Obj_XPositionMirror,X   ;$059B97 |
    BPL CODE_059BA0               ;$059B9A |
    EOR.W #$FFFF                  ;$059B9C |
    INC A                         ;$059B9F |

CODE_059BA0:
    CMP.B $2A                     ;$059BA0 |
    BCS CODE_059BB3               ;$059BA2 |
    LDA.W Obj_YPositionMirror,Y   ;$059BA4 |
    SEC                           ;$059BA7 |
    SBC.W Obj_YPositionMirror,X   ;$059BA8 |
    BPL CODE_059BB1               ;$059BAB |
    EOR.W #$FFFF                  ;$059BAD |
    INC A                         ;$059BB0 |

CODE_059BB1:
    CMP.B $2C                     ;$059BB1 |

CODE_059BB3:
    RTL                           ;$059BB3 |


CODE_FL_059BB4:
    LDA.W Obj_XPositionMirror,X   ;$059BB4 |
    STA.B WorkRAM_Start           ;$059BB7 |
    LDA.W Obj_YPositionMirror,X   ;$059BB9 |
    STA.B CompressedDataAddr      ;$059BBC |
    LDA.W Obj_XPositionMirror,Y   ;$059BBE |
    STA.B $04                     ;$059BC1 |
    LDA.W Obj_YPositionMirror,Y   ;$059BC3 |
    STA.B $06                     ;$059BC6 |

CODE_FL_059BC8:
    BIT.W WorkRAM_Start           ;$059BC8 |
    BMI CODE_059BDE               ;$059BCB |
    PHX                           ;$059BCD |
    PHY                           ;$059BCE |
    LDA.W #$9BDE                  ;$059BCF |
    LDX.W #$0005                  ;$059BD2 |
    JSL.L SNES_ExecuteSA1         ;$059BD5 |
    LDA.B $49                     ;$059BD9 |
    PLY                           ;$059BDB |
    PLX                           ;$059BDC |
    RTL                           ;$059BDD |


CODE_059BDE:
    PHX                           ;$059BDE |
    PHY                           ;$059BDF |
    LDA.B CompressedDataAddr      ;$059BE0 |
    SEC                           ;$059BE2 |
    SBC.B $06                     ;$059BE3 |
    PHA                           ;$059BE5 |
    BPL CODE_059BEC               ;$059BE6 |
    EOR.W #$FFFF                  ;$059BE8 |
    INC A                         ;$059BEB |

CODE_059BEC:
    STA.B $0C                     ;$059BEC |
    LDA.B WorkRAM_Start           ;$059BEE |
    SEC                           ;$059BF0 |
    SBC.B $04                     ;$059BF1 |
    PHA                           ;$059BF3 |
    BPL CODE_059BFA               ;$059BF4 |
    EOR.W #$FFFF                  ;$059BF6 |
    INC A                         ;$059BF9 |

CODE_059BFA:
    CMP.W #$0100                  ;$059BFA |
    BCC CODE_059C04               ;$059BFD |
    LSR A                         ;$059BFF |
    LSR.B $0C                     ;$059C00 |
    BRA CODE_059BFA               ;$059C02 |

CODE_059C04:
    STA.B Execute_AlreadyOnSNES   ;$059C04 |
    PLA                           ;$059C06 |
    BEQ CODE_059C10               ;$059C07 |
    BPL CODE_059C15               ;$059C09 |
    LDA.W #$0000                  ;$059C0B |
    BRA CODE_059C18               ;$059C0E |

CODE_059C10:
    LDA.W #$0004                  ;$059C10 |
    BRA CODE_059C18               ;$059C13 |

CODE_059C15:
    LDA.W #$0001                  ;$059C15 |

CODE_059C18:
    PLX                           ;$059C18 |
    BEQ CODE_059C1F               ;$059C19 |
    BPL CODE_059C24               ;$059C1B |
    BRA CODE_059C27               ;$059C1D |

CODE_059C1F:
    ORA.W #$0008                  ;$059C1F |
    BRA CODE_059C27               ;$059C22 |

CODE_059C24:
    ORA.W #$0002                  ;$059C24 |

CODE_059C27:
    BIT.W #$000C                  ;$059C27 |
    BEQ CODE_059C37               ;$059C2A |
    ASL A                         ;$059C2C |
    TAX                           ;$059C2D |
    LDA.L DATA16_059C8C,X         ;$059C2E |
    STA.B $49                     ;$059C32 |
    PLY                           ;$059C34 |
    PLX                           ;$059C35 |
    RTL                           ;$059C36 |

CODE_059C37:
    STA.B RAM_CommandWaitLoop     ;$059C37 |
    ASL A                         ;$059C39 |
    STA.B $08                     ;$059C3A |
    LDA.W #$0001                  ;$059C3C |
    STA.W HW_MCNT                 ;$059C3F |
    LDA.B $0C                     ;$059C42 |
    XBA                           ;$059C44 |
    BIT.W #$00FF                  ;$059C45 |
    BEQ CODE_059C4D               ;$059C48 |
    LDA.W #$FFFF                  ;$059C4A |

CODE_059C4D:
    LSR A                         ;$059C4D |
    STA.W HW_MA                   ;$059C4E |
    LDA.B Execute_AlreadyOnSNES   ;$059C51 |
    STA.W HW_MB                   ;$059C53 |
    LDX.W #$0000                  ;$059C56 |
    LDA.W HW_MR                   ;$059C59 |
    ASL A                         ;$059C5C |

CODE_059C5D:
    CMP.L DATA16_059CA6,X         ;$059C5D |
    BCC CODE_059C6A               ;$059C61 |
    INX                           ;$059C63 |
    INX                           ;$059C64 |
    CPX.W #$0020                  ;$059C65 |
    BCC CODE_059C5D               ;$059C68 |

CODE_059C6A:
    LDA.B RAM_CommandWaitLoop     ;$059C6A |
    BEQ CODE_059C7D               ;$059C6C |
    EOR.W #$0003                  ;$059C6E |
    BEQ CODE_059C7D               ;$059C71 |
    STX.B RAM_CommandWaitLoop     ;$059C73 |
    LDA.W #$0020                  ;$059C75 |
    SEC                           ;$059C78 |
    SBC.B RAM_CommandWaitLoop     ;$059C79 |
    BRA CODE_059C7E               ;$059C7B |

CODE_059C7D:
    TXA                           ;$059C7D |

CODE_059C7E:
    ASL A                         ;$059C7E |
    XBA                           ;$059C7F |
    LDX.B $08                     ;$059C80 |
    CLC                           ;$059C82 |
    ADC.L DATA16_059C8C,X         ;$059C83 |
    STA.B $49                     ;$059C87 |
    PLY                           ;$059C89 |
    PLX                           ;$059C8A |
    RTL                           ;$059C8B |

DATA16_059C8C:
    dw $4000,$8000,$0000,$C000    ;$059C8C |
    dw $8000,$FFFF,$0000,$FFFF    ;$059C94 |
    dw $4000,$C000,$FFFF,$FFFF    ;$059C9C |
    dw $0000                      ;$059CA4 |

DATA16_059CA6:
    dw $000D,$0026,$0040,$005C    ;$059CA6 |
    dw $0079,$0099,$00BE,$00E8    ;$059CAE |
    dw $011A,$0159,$01AB,$021D    ;$059CB6 |
    dw $02CB,$03FD,$06BB,$143D    ;$059CBE |

CODE_FL_059CC6:
    STX.B CompressedDataAddr      ;$059CC6 |
    STA.B $04                     ;$059CC8 |
    BIT.W WorkRAM_Start           ;$059CCA |
    BMI CODE_059CE0               ;$059CCD |
    LDA.W #$9CE0                  ;$059CCF |
    LDX.W #$0005                  ;$059CD2 |
    JSL.L SNES_ExecuteSA1         ;$059CD5 |
    LDA.B $04                     ;$059CD9 |
    LDX.B $06                     ;$059CDB |
    LDY.B $39                     ;$059CDD |
    RTL                           ;$059CDF |

CODE_059CE0:
    STZ.W HW_MCNT                 ;$059CE0 |
    LDA.B CompressedDataAddr      ;$059CE3 |
    STA.W HW_MA                   ;$059CE5 |
    LDA.B $04                     ;$059CE8 |
    SEC                           ;$059CEA |
    SBC.W #$4000                  ;$059CEB |
    JSR.W CODE_FN_059CFF          ;$059CEE |
    STA.B $06                     ;$059CF1 |
    LDA.B $04                     ;$059CF3 |
    JSR.W CODE_FN_059CFF          ;$059CF5 |
    STA.B $04                     ;$059CF8 |
    LDX.B $06                     ;$059CFA |
    LDY.B $39                     ;$059CFC |
    RTL                           ;$059CFE |

CODE_FN_059CFF:
    PHA                           ;$059CFF |
    AND.W #$7F00                  ;$059D00 |
    CMP.W #$4000                  ;$059D03 |
    BNE CODE_059D0C               ;$059D06 |
    LDA.B CompressedDataAddr      ;$059D08 |
    BRA CODE_059D1C               ;$059D0A |

CODE_059D0C:
    XBA                           ;$059D0C |
    TAX                           ;$059D0D |
    LDA.L DATA8_05EE8B,X          ;$059D0E |
    AND.W #$00FF                  ;$059D12 |
    STA.W HW_MB                   ;$059D15 |
    NOP                           ;$059D18 |
    LDA.W $2307                   ;$059D19 |

CODE_059D1C:
    PLX                           ;$059D1C |
    BPL CODE_059D23               ;$059D1D |
    EOR.W #$FFFF                  ;$059D1F |
    INC A                         ;$059D22 |

CODE_059D23:
    RTS                           ;$059D23 |

CODE_FL_059D24:
    SEP #$20                      ;$059D24 |
    ORA.B #$20                    ;$059D26 |
    STA.W Background_Color        ;$059D28 |
    TXA                           ;$059D2B |
    ORA.B #$40                    ;$059D2C |
    STA.W $3079                   ;$059D2E |
    TYA                           ;$059D31 |
    ORA.B #$80                    ;$059D32 |
    STA.W $307A                   ;$059D34 |
    REP #$20                      ;$059D37 |
    LDY.B $39                     ;$059D39 |
    RTL                           ;$059D3B |

CODE_FL_059D3C:
    PHA                           ;$059D3C |
    LDA.W $7409                   ;$059D3D |
    BPL CODE_059D4E               ;$059D40 |
    LDA.B $39                     ;$059D42 |
    STA.W $7409                   ;$059D44 |
    PLA                           ;$059D47 |
    JSL.L CODE_FL_059D51          ;$059D48 |
    CLC                           ;$059D4C |
    RTL                           ;$059D4D |

CODE_059D4E:
    PLA                           ;$059D4E |
    SEC                           ;$059D4F |
    RTL                           ;$059D50 |

CODE_FL_059D51:
    PHA                           ;$059D51 |
    LDA.W ColorAddition_Settings  ;$059D52 |
    STA.W $308F                   ;$059D55 |
    PLA                           ;$059D58 |
    SEP #$20                      ;$059D59 |
    STA.W CGADSUB_Settings        ;$059D5B |
    LDA.B #$00                    ;$059D5E |
    STA.W ColorAddition_Settings  ;$059D60 |
    REP #$20                      ;$059D63 |
    RTL                           ;$059D65 |

CODE_FL_059D66:
    LDA.W $7409                   ;$059D66 |
    CLC                           ;$059D69 |
    BMI CODE_059D7F               ;$059D6A |
    LDA.B $39                     ;$059D6C |
    CMP.W $7409                   ;$059D6E |
    SEC                           ;$059D71 |
    BNE CODE_059D7F               ;$059D72 |
    JSL.L CODE_FL_059D80          ;$059D74 |
    LDA.W #$FFFF                  ;$059D78 |
    STA.W $7409                   ;$059D7B |
    CLC                           ;$059D7E |

CODE_059D7F:
    RTL                           ;$059D7F |

CODE_FL_059D80:
    LDA.W $308F                   ;$059D80 |
    STA.W ColorAddition_Settings  ;$059D83 |
    SEP #$20                      ;$059D86 |
    LDA.B #$20                    ;$059D88 |
    STA.W Background_Color        ;$059D8A |
    LDA.B #$40                    ;$059D8D |
    STA.W $3079                   ;$059D8F |
    LDA.B #$80                    ;$059D92 |
    STA.W $307A                   ;$059D94 |
    REP #$20                      ;$059D97 |
    RTL                           ;$059D99 |

CODE_FL_059D9A:
    PHA                           ;$059D9A |
    LDA.W ColorAddition_Settings  ;$059D9B |
    STA.W $308F                   ;$059D9E |
    PLA                           ;$059DA1 |
    SEP #$20                      ;$059DA2 |
    STA.W CGADSUB_Settings        ;$059DA4 |
    LDA.B #$20                    ;$059DA7 |
    ORA.W Object_Color_WindowMask ;$059DA9 |
    STA.W Object_Color_WindowMask ;$059DAC |
    LDA.B #$00                    ;$059DAF |
    STA.W ColorObj_WindowMaskLogic;$059DB1 |
    LDA.B #$10                    ;$059DB4 |
    STA.W ColorAddition_Settings  ;$059DB6 |
    REP #$20                      ;$059DB9 |
    LDA.B $39                     ;$059DBB |
    STA.W $7409                   ;$059DBD |
    RTL                           ;$059DC0 |

CODE_FL_059DC1:
    SEP #$20                      ;$059DC1 |
    LDA.B #$DF                    ;$059DC3 |
    AND.W Object_Color_WindowMask ;$059DC5 |
    STA.W Object_Color_WindowMask ;$059DC8 |
    LDA.B #$20                    ;$059DCB |
    STA.W Background_Color        ;$059DCD |
    LDA.B #$40                    ;$059DD0 |
    STA.W $3079                   ;$059DD2 |
    LDA.B #$80                    ;$059DD5 |
    STA.W $307A                   ;$059DD7 |
    REP #$20                      ;$059DDA |
    LDA.W $308F                   ;$059DDC |
    STA.W ColorAddition_Settings  ;$059DDF |
    LDA.W #$FFFF                  ;$059DE2 |
    STA.W $7409                   ;$059DE5 |
    RTL                           ;$059DE8 |
    SEP #$20                      ;$059DE9 |
    STA.W MainScreenDesignation   ;$059DEB |
    XBA                           ;$059DEE |
    STA.W SubScreenDesignation    ;$059DEF |
    STA.W SubScreenWindowMaskDesignation;$059DF2 |
    REP #$20                      ;$059DF5 |
    LDA.W ColorAddition_Settings  ;$059DF7 |
    STA.W $308F                   ;$059DFA |
    TXA                           ;$059DFD |
    SEP #$20                      ;$059DFE |
    STA.W CGADSUB_Settings        ;$059E00 |
    LDA.B #$12                    ;$059E03 |
    STA.W ColorAddition_Settings  ;$059E05 |
    LDA.W Object_Color_WindowMask ;$059E08 |
    ORA.B #$20                    ;$059E0B |
    STA.W Object_Color_WindowMask ;$059E0D |
    REP #$20                      ;$059E10 |
    LDA.B $39                     ;$059E12 |
    STA.W $7409                   ;$059E14 |
    RTL                           ;$059E17 |

    SEP #$20                      ;$059E18 |
    STA.W MainScreenDesignation   ;$059E1A |
    XBA                           ;$059E1D |
    STA.W SubScreenDesignation    ;$059E1E |
    LDA.B #$FD                    ;$059E21 |
    AND.W ColorAddition_Settings  ;$059E23 |
    STA.W ColorAddition_Settings  ;$059E26 |
    LDA.B #$00                    ;$059E29 |
    STA.W CGADSUB_Settings        ;$059E2B |
    LDA.B #$0C                    ;$059E2E |
    STA.W Object_Color_WindowMask ;$059E30 |
    LDA.B #$20                    ;$059E33 |
    STA.W Background_Color        ;$059E35 |
    LDA.B #$40                    ;$059E38 |
    STA.W $3079                   ;$059E3A |
    LDA.B #$80                    ;$059E3D |
    STA.W $307A                   ;$059E3F |
    REP #$20                      ;$059E42 |
    LDA.W $308F                   ;$059E44 |
    STA.W ColorAddition_Settings  ;$059E47 |
    LDA.W #$FFFF                  ;$059E4A |
    STA.W $7409                   ;$059E4D |
    RTL                           ;$059E50 |

    SEP #$20                      ;$059E51 |
    ORA.W Layer34_WindowMask      ;$059E53 |
    STA.W Layer34_WindowMask      ;$059E56 |
    REP #$20                      ;$059E59 |
    RTL                           ;$059E5B |

    SEP #$20                      ;$059E5C |
    LDA.W Layer34_WindowMask      ;$059E5E |
    AND.B #$CC                    ;$059E61 |
    STA.W Layer34_WindowMask      ;$059E63 |
    REP #$20                      ;$059E66 |
    RTL                           ;$059E68 |

    STA.B $28                     ;$059E69 |
    STX.B $2A                     ;$059E6B |
    STY.B $2C                     ;$059E6D |
    LDY.W #$0000                  ;$059E6F |
    LDX.W #$0000                  ;$059E72 |
    STZ.B $06                     ;$059E75 |
    LDA.B $2C                     ;$059E77 |
    SEC                           ;$059E79 |
    SBC.B $28                     ;$059E7A |
    BEQ CODE_059E91               ;$059E7C |
    BMI CODE_059E91               ;$059E7E |
    CLC                           ;$059E80 |
    ADC.B $06                     ;$059E81 |
    CMP.W #$00E1                  ;$059E83 |
    BCS CODE_059EF6               ;$059E86 |
    INC A                         ;$059E88 |
    STA.B $06                     ;$059E89 |
    JSR.W CODE_FN_059FD2          ;$059E8B |
    LDA.W #$0000                  ;$059E8E |

CODE_059E91:
    STA.B $08                     ;$059E91 |
    LDA.B $28                     ;$059E93 |
    EOR.W #$FFFF                  ;$059E95 |
    INC A                         ;$059E98 |
    SEC                           ;$059E99 |
    SBC.B $08                     ;$059E9A |
    STA.B $0C                     ;$059E9C |
    STZ.B RAM_CommandWaitLoop     ;$059E9E |
    LDA.B RAM_CommandWaitLoop     ;$059EA0 |
    SEC                           ;$059EA2 |
    SBC.B $0C                     ;$059EA3 |
    INC A                         ;$059EA5 |
    STA.B $10                     ;$059EA6 |
    CLC                           ;$059EA8 |
    ADC.B $06                     ;$059EA9 |
    CMP.W #$00E1                  ;$059EAB |
    PHP                           ;$059EAE |
    BCC CODE_059EBF               ;$059EAF |
    SBC.W #$00E0                  ;$059EB1 |
    EOR.W #$FFFF                  ;$059EB4 |
    INC A                         ;$059EB7 |
    STA.B RAM_CommandWaitLoop     ;$059EB8 |
    CLC                           ;$059EBA |
    ADC.B $10                     ;$059EBB |
    STA.B $10                     ;$059EBD |

CODE_059EBF:
    INC.B RAM_CommandWaitLoop     ;$059EBF |
    JSR.W CODE_FN_059FF8          ;$059EC1 |
    LDA.B $06                     ;$059EC4 |
    CLC                           ;$059EC6 |
    ADC.B $10                     ;$059EC7 |
    STA.B $06                     ;$059EC9 |
    TAX                           ;$059ECB |
    PLP                           ;$059ECC |
    BCS CODE_059EF6               ;$059ECD |
    LDA.W #$0001                  ;$059ECF |
    STA.B $0C                     ;$059ED2 |
    LDA.B $28                     ;$059ED4 |
    LSR A                         ;$059ED6 |
    STA.B RAM_CommandWaitLoop     ;$059ED7 |
    STA.B $10                     ;$059ED9 |
    CLC                           ;$059EDB |
    ADC.B $06                     ;$059EDC |
    CMP.W #$00E1                  ;$059EDE |
    BCC CODE_059EF1               ;$059EE1 |
    SBC.W #$00E0                  ;$059EE3 |
    EOR.W #$FFFF                  ;$059EE6 |
    INC A                         ;$059EE9 |
    CLC                           ;$059EEA |
    ADC.B RAM_CommandWaitLoop     ;$059EEB |
    STA.B RAM_CommandWaitLoop     ;$059EED |
    STA.B $10                     ;$059EEF |

CODE_059EF1:
    INC.B RAM_CommandWaitLoop     ;$059EF1 |
    JSR.W CODE_FN_05A12D          ;$059EF3 |

CODE_059EF6:
    LDA.W #$0001                  ;$059EF6 |
    SEP #$20                      ;$059EF9 |
    STA.W $7B80,Y                 ;$059EFB |
    XBA                           ;$059EFE |
    STA.W $7B83,Y                 ;$059EFF |
    REP #$20                      ;$059F02 |
    LDA.W #$00FF                  ;$059F04 |
    STA.W $7B81,Y                 ;$059F07 |
    INY                           ;$059F0A |
    INY                           ;$059F0B |
    INY                           ;$059F0C |
    JMP.W CODE_JP_059FA7          ;$059F0D |


CODE_FL_059F10:
    STA.B $28                     ;$059F10 |
    STX.B $2A                     ;$059F12 |
    STY.B $2C                     ;$059F14 |
    LDY.W #$0000                  ;$059F16 |
    LDX.W #$0000                  ;$059F19 |
    STZ.B $06                     ;$059F1C |
    LDA.B $2C                     ;$059F1E |
    SEC                           ;$059F20 |
    SBC.B $28                     ;$059F21 |
    BEQ CODE_059F38               ;$059F23 |
    BMI CODE_059F38               ;$059F25 |
    CLC                           ;$059F27 |
    ADC.B $06                     ;$059F28 |
    CMP.W #$00E1                  ;$059F2A |
    BCS CODE_059F8D               ;$059F2D |
    INC A                         ;$059F2F |
    STA.B $06                     ;$059F30 |
    JSR.W CODE_FN_059FD2          ;$059F32 |
    LDA.W #$0000                  ;$059F35 |

CODE_059F38:
    STA.B $08                     ;$059F38 |
    LDA.B $28                     ;$059F3A |
    EOR.W #$FFFF                  ;$059F3C |
    INC A                         ;$059F3F |
    SEC                           ;$059F40 |
    SBC.B $08                     ;$059F41 |
    STA.B $0C                     ;$059F43 |
    LDA.B $28                     ;$059F45 |
    STA.B RAM_CommandWaitLoop     ;$059F47 |
    LDA.B $0C                     ;$059F49 |
    BPL CODE_059F51               ;$059F4B |
    EOR.W #$FFFF                  ;$059F4D |
    INC A                         ;$059F50 |

CODE_059F51:
    STA.B $08                     ;$059F51 |
    CLC                           ;$059F53 |
    ADC.B $06                     ;$059F54 |
    CLC                           ;$059F56 |
    ADC.B $28                     ;$059F57 |
    CMP.W #$00E1                  ;$059F59 |
    BCC CODE_059F6A               ;$059F5C |
    SBC.W #$00E0                  ;$059F5E |
    EOR.W #$FFFF                  ;$059F61 |
    INC A                         ;$059F64 |
    CLC                           ;$059F65 |
    ADC.B RAM_CommandWaitLoop     ;$059F66 |
    STA.B RAM_CommandWaitLoop     ;$059F68 |

CODE_059F6A:
    LDA.B RAM_CommandWaitLoop     ;$059F6A |
    SEC                           ;$059F6C |
    SBC.B $0C                     ;$059F6D |
    INC A                         ;$059F6F |
    STA.B $10                     ;$059F70 |
    CLC                           ;$059F72 |
    ADC.B $06                     ;$059F73 |
    CMP.W #$00E1                  ;$059F75 |
    BCC CODE_059F88               ;$059F78 |
    SBC.W #$00E0                  ;$059F7A |
    EOR.W #$FFFF                  ;$059F7D |
    INC A                         ;$059F80 |
    STA.B RAM_CommandWaitLoop     ;$059F81 |
    CLC                           ;$059F83 |
    ADC.B $10                     ;$059F84 |
    STA.B $10                     ;$059F86 |

CODE_059F88:
    INC.B RAM_CommandWaitLoop     ;$059F88 |
    JSR.W CODE_FN_059FF8          ;$059F8A |

CODE_059F8D:
    LDA.W #$0001                  ;$059F8D |
    SEP #$20                      ;$059F90 |
    STA.W $7B80,Y                 ;$059F92 |
    XBA                           ;$059F95 |
    STA.W $7B83,Y                 ;$059F96 |
    REP #$20                      ;$059F99 |
    LDA.W #$00FF                  ;$059F9B |
    STA.W $7B81,Y                 ;$059F9E |
    INY                           ;$059FA1 |
    INY                           ;$059FA2 |
    INY                           ;$059FA3 |
    JMP.W CODE_JP_059FA7          ;$059FA4 |

CODE_JP_059FA7:
    STY.B $18                     ;$059FA7 |
    LDA.W #$9FB3                  ;$059FA9 |
    LDX.W #$0005                  ;$059FAC |
    JML.L SA1_ExecuteSNES         ;$059FAF |

    LDA.W HDMA_Source_Index       ;$059FB3 |
    EOR.W #$0001                  ;$059FB6 |
    STA.W HDMA_Source_Index       ;$059FB9 |
    ASL A                         ;$059FBC |
    TAX                           ;$059FBD |
    LDA.L DATA8_059FCE,X          ;$059FBE |
    TAY                           ;$059FC2 |
    LDX.W #$7B80                  ;$059FC3 |
    LDA.B $18                     ;$059FC6 |
    PHB                           ;$059FC8 |
    MVN $7F,$00                   ;$059FC9 |
    PLB                           ;$059FCC |
    RTL                           ;$059FCD |

DATA8_059FCE:
    db $70,$71,$F0,$74            ;$059FCE |

CODE_FN_059FD2:
    CMP.W #$0080                  ;$059FD2 |
    BCC CODE_059FEB               ;$059FD5 |
    PHA                           ;$059FD7 |
    LDA.W #$007F                  ;$059FD8 |
    STA.W $7B80,Y                 ;$059FDB |
    LDA.W #$00FF                  ;$059FDE |
    STA.W $7B81,Y                 ;$059FE1 |
    INY                           ;$059FE4 |
    INY                           ;$059FE5 |
    INY                           ;$059FE6 |
    PLA                           ;$059FE7 |
    SBC.W #$007F                  ;$059FE8 |

CODE_059FEB:
    STA.W $7B80,Y                 ;$059FEB |
    LDA.W #$00FF                  ;$059FEE |
    STA.W $7B81,Y                 ;$059FF1 |
    INY                           ;$059FF4 |
    INY                           ;$059FF5 |
    INY                           ;$059FF6 |
    RTS                           ;$059FF7 |


CODE_FN_059FF8:
    LDA.B $10                     ;$059FF8 |
    CMP.W #$0080                  ;$059FFA |
    BCC CODE_05A013               ;$059FFD |
    SBC.W #$007F                  ;$059FFF |
    PHA                           ;$05A002 |
    TYA                           ;$05A003 |
    CLC                           ;$05A004 |
    ADC.W #$00FF                  ;$05A005 |
    TAX                           ;$05A008 |
    PLA                           ;$05A009 |
    ORA.W #$0080                  ;$05A00A |
    STA.W $7B80,X                 ;$05A00D |
    LDA.W #$007F                  ;$05A010 |

CODE_05A013:
    STA.B $12                     ;$05A013 |
    ORA.W #$0080                  ;$05A015 |
    STA.W $7B80,Y                 ;$05A018 |
    INC.B $12                     ;$05A01B |
    INY                           ;$05A01D |
    LDA.B $2A                     ;$05A01E |
    BMI CODE_05A02A               ;$05A020 |
    CMP.W #$0100                  ;$05A022 |
    BPL CODE_05A02D               ;$05A025 |
    JMP.W CODE_JP_05A030          ;$05A027 |


CODE_05A02A:
    JMP.W CODE_JP_05A08A          ;$05A02A |


CODE_05A02D:
    JMP.W CODE_JP_05A0D9          ;$05A02D |

CODE_JP_05A030:
    STZ.W HW_MCNT                 ;$05A030 |
    LDA.B $0C                     ;$05A033 |
    STA.B $08                     ;$05A035 |

CODE_05A037:
    CLC                           ;$05A037 |
    ADC.B $28                     ;$05A038 |
    ASL A                         ;$05A03A |
    TAX                           ;$05A03B |
    LDA.L DATA16_05A27F,X         ;$05A03C |
    STA.W HW_MA                   ;$05A040 |
    LDA.B $28                     ;$05A043 |
    SEC                           ;$05A045 |
    SBC.B $08                     ;$05A046 |
    ASL A                         ;$05A048 |
    TAX                           ;$05A049 |
    LDA.L DATA16_05A27F,X         ;$05A04A |
    STA.W HW_MB                   ;$05A04E |
    LDA.W #$00FF                  ;$05A051 |
    LDX.W $2308                   ;$05A054 |
    BEQ CODE_05A077               ;$05A057 |
    LDA.B $2A                     ;$05A059 |
    SEC                           ;$05A05B |
    SBC.W $2308                   ;$05A05C |
    BPL CODE_05A064               ;$05A05F |
    LDA.W #$0000                  ;$05A061 |

CODE_05A064:
    STA.B Execute_AlreadyOnSNES   ;$05A064 |
    LDA.B $2A                     ;$05A066 |
    CLC                           ;$05A068 |
    ADC.W $2308                   ;$05A069 |
    CMP.W #$0100                  ;$05A06C |
    BCC CODE_05A074               ;$05A06F |
    LDA.W #$00FF                  ;$05A071 |

CODE_05A074:
    XBA                           ;$05A074 |
    ORA.B Execute_AlreadyOnSNES   ;$05A075 |

CODE_05A077:
    DEC.B $12                     ;$05A077 |
    BNE CODE_05A07C               ;$05A079 |
    INY                           ;$05A07B |

CODE_05A07C:
    STA.W $7B80,Y                 ;$05A07C |
    INY                           ;$05A07F |
    INY                           ;$05A080 |
    INC.B $08                     ;$05A081 |
    LDA.B $08                     ;$05A083 |
    CMP.B RAM_CommandWaitLoop     ;$05A085 |
    BNE CODE_05A037               ;$05A087 |
    RTS                           ;$05A089 |


CODE_JP_05A08A:
    STZ.W HW_MCNT                 ;$05A08A |
    LDA.B $0C                     ;$05A08D |
    STA.B $08                     ;$05A08F |

CODE_05A091:
    CLC                           ;$05A091 |
    ADC.B $28                     ;$05A092 |
    ASL A                         ;$05A094 |
    TAX                           ;$05A095 |
    LDA.L DATA16_05A27F,X         ;$05A096 |
    STA.W HW_MA                   ;$05A09A |
    LDA.B $28                     ;$05A09D |
    SEC                           ;$05A09F |
    SBC.B $08                     ;$05A0A0 |
    ASL A                         ;$05A0A2 |
    TAX                           ;$05A0A3 |
    LDA.L DATA16_05A27F,X         ;$05A0A4 |
    STA.W HW_MB                   ;$05A0A8 |
    NOP                           ;$05A0AB |
    LDA.W $2308                   ;$05A0AC |
    BEQ CODE_05A0C3               ;$05A0AF |
    LDA.B $2A                     ;$05A0B1 |
    CLC                           ;$05A0B3 |
    ADC.W $2308                   ;$05A0B4 |
    BMI CODE_05A0C3               ;$05A0B7 |
    CMP.W #$0100                  ;$05A0B9 |
    BCC CODE_05A0C6               ;$05A0BC |
    LDA.W #$FF00                  ;$05A0BE |
    BCS CODE_05A0C6               ;$05A0C1 |

CODE_05A0C3:
    LDA.W #$00FF                  ;$05A0C3 |

CODE_05A0C6:
    DEC.B $12                     ;$05A0C6 |
    BNE CODE_05A0CB               ;$05A0C8 |
    INY                           ;$05A0CA |

CODE_05A0CB:
    STA.W $7B80,Y                 ;$05A0CB |
    INY                           ;$05A0CE |
    INY                           ;$05A0CF |
    INC.B $08                     ;$05A0D0 |
    LDA.B $08                     ;$05A0D2 |
    CMP.B RAM_CommandWaitLoop     ;$05A0D4 |
    BNE CODE_05A091               ;$05A0D6 |
    RTS                           ;$05A0D8 |


CODE_JP_05A0D9:
    STZ.W HW_MCNT                 ;$05A0D9 |
    LDA.B $0C                     ;$05A0DC |
    STA.B $08                     ;$05A0DE |

CODE_05A0E0:
    CLC                           ;$05A0E0 |
    ADC.B $28                     ;$05A0E1 |
    ASL A                         ;$05A0E3 |
    TAX                           ;$05A0E4 |
    LDA.L DATA16_05A27F,X         ;$05A0E5 |
    STA.W HW_MA                   ;$05A0E9 |
    LDA.B $28                     ;$05A0EC |
    SEC                           ;$05A0EE |
    SBC.B $08                     ;$05A0EF |
    ASL A                         ;$05A0F1 |
    TAX                           ;$05A0F2 |
    LDA.L DATA16_05A27F,X         ;$05A0F3 |
    STA.W HW_MB                   ;$05A0F7 |
    LDA.W #$00FF                  ;$05A0FA |
    LDA.W $2308                   ;$05A0FD |
    BEQ CODE_05A11A               ;$05A100 |
    LDA.B $2A                     ;$05A102 |
    SEC                           ;$05A104 |
    SBC.W $2308                   ;$05A105 |
    BMI CODE_05A114               ;$05A108 |
    CMP.W #$0100                  ;$05A10A |
    BCC CODE_05A117               ;$05A10D |
    LDA.W #$00FF                  ;$05A10F |
    BCS CODE_05A11A               ;$05A112 |

CODE_05A114:
    LDA.W #$FF00                  ;$05A114 |

CODE_05A117:
    ORA.W #$FF00                  ;$05A117 |

CODE_05A11A:
    DEC.B $12                     ;$05A11A |
    BNE CODE_05A11F               ;$05A11C |
    INY                           ;$05A11E |

CODE_05A11F:
    STA.W $7B80,Y                 ;$05A11F |
    INY                           ;$05A122 |
    INY                           ;$05A123 |
    INC.B $08                     ;$05A124 |
    LDA.B $08                     ;$05A126 |
    CMP.B RAM_CommandWaitLoop     ;$05A128 |
    BNE CODE_05A0E0               ;$05A12A |
    RTS                           ;$05A12C |

CODE_FN_05A12D:
    LDA.B $10                     ;$05A12D |
    BEQ CODE_05A167               ;$05A12F |
    CMP.W #$0080                  ;$05A131 |
    BCC CODE_05A14A               ;$05A134 |
    SBC.W #$007F                  ;$05A136 |
    PHA                           ;$05A139 |
    TYA                           ;$05A13A |
    CLC                           ;$05A13B |
    ADC.W #$00FF                  ;$05A13C |
    TAX                           ;$05A13F |
    PLA                           ;$05A140 |
    ORA.W #$0080                  ;$05A141 |
    STA.W $7B80,X                 ;$05A144 |
    LDA.W #$007F                  ;$05A147 |

CODE_05A14A:
    STA.B $12                     ;$05A14A |
    ORA.W #$0080                  ;$05A14C |
    STA.W $7B80,Y                 ;$05A14F |
    INC.B $12                     ;$05A152 |
    INY                           ;$05A154 |
    LDA.B $2A                     ;$05A155 |
    BMI CODE_05A161               ;$05A157 |
    CMP.W #$0100                  ;$05A159 |
    BPL CODE_05A164               ;$05A15C |
    JMP.W CODE_JP_05A168          ;$05A15E |


CODE_05A161:
    JMP.W CODE_JP_05A1C6          ;$05A161 |


CODE_05A164:
    JMP.W CODE_JP_05A219          ;$05A164 |


CODE_05A167:
    RTS                           ;$05A167 |


CODE_JP_05A168:
    STZ.W HW_MCNT                 ;$05A168 |
    LDA.B $0C                     ;$05A16B |
    STA.B $08                     ;$05A16D |

CODE_05A16F:
    ASL A                         ;$05A16F |
    CLC                           ;$05A170 |
    ADC.B $28                     ;$05A171 |
    ASL A                         ;$05A173 |
    TAX                           ;$05A174 |
    LDA.L DATA16_05A27F,X         ;$05A175 |
    STA.W HW_MA                   ;$05A179 |
    LDA.B $28                     ;$05A17C |
    SEC                           ;$05A17E |
    SBC.B $08                     ;$05A17F |
    SEC                           ;$05A181 |
    SBC.B $08                     ;$05A182 |
    ASL A                         ;$05A184 |
    TAX                           ;$05A185 |
    LDA.L DATA16_05A27F,X         ;$05A186 |
    STA.W HW_MB                   ;$05A18A |
    LDA.W #$00FF                  ;$05A18D |
    LDX.W $2308                   ;$05A190 |
    BEQ CODE_05A1B3               ;$05A193 |
    LDA.B $2A                     ;$05A195 |
    SEC                           ;$05A197 |
    SBC.W $2308                   ;$05A198 |
    BPL CODE_05A1A0               ;$05A19B |
    LDA.W #$0000                  ;$05A19D |

CODE_05A1A0:
    STA.B Execute_AlreadyOnSNES   ;$05A1A0 |
    LDA.B $2A                     ;$05A1A2 |
    CLC                           ;$05A1A4 |
    ADC.W $2308                   ;$05A1A5 |
    CMP.W #$0100                  ;$05A1A8 |
    BCC CODE_05A1B0               ;$05A1AB |
    LDA.W #$00FF                  ;$05A1AD |

CODE_05A1B0:
    XBA                           ;$05A1B0 |
    ORA.B Execute_AlreadyOnSNES   ;$05A1B1 |

CODE_05A1B3:
    DEC.B $12                     ;$05A1B3 |
    BNE CODE_05A1B8               ;$05A1B5 |
    INY                           ;$05A1B7 |

CODE_05A1B8:
    STA.W $7B80,Y                 ;$05A1B8 |
    INY                           ;$05A1BB |
    INY                           ;$05A1BC |
    INC.B $08                     ;$05A1BD |
    LDA.B $08                     ;$05A1BF |
    CMP.B RAM_CommandWaitLoop     ;$05A1C1 |
    BNE CODE_05A16F               ;$05A1C3 |
    RTS                           ;$05A1C5 |


CODE_JP_05A1C6:
    STZ.W HW_MCNT                 ;$05A1C6 |
    LDA.B $0C                     ;$05A1C9 |
    STA.B $08                     ;$05A1CB |

CODE_05A1CD:
    ASL A                         ;$05A1CD |
    CLC                           ;$05A1CE |
    ADC.B $28                     ;$05A1CF |
    ASL A                         ;$05A1D1 |
    TAX                           ;$05A1D2 |
    LDA.L DATA16_05A27F,X         ;$05A1D3 |
    STA.W HW_MA                   ;$05A1D7 |
    LDA.B $28                     ;$05A1DA |
    SEC                           ;$05A1DC |
    SBC.B $08                     ;$05A1DD |
    SEC                           ;$05A1DF |
    SBC.B $08                     ;$05A1E0 |
    ASL A                         ;$05A1E2 |
    TAX                           ;$05A1E3 |
    LDA.L DATA16_05A27F,X         ;$05A1E4 |
    STA.W HW_MB                   ;$05A1E8 |
    NOP                           ;$05A1EB |
    LDA.W $2308                   ;$05A1EC |
    BEQ CODE_05A203               ;$05A1EF |
    LDA.B $2A                     ;$05A1F1 |
    CLC                           ;$05A1F3 |
    ADC.W $2308                   ;$05A1F4 |
    BMI CODE_05A203               ;$05A1F7 |
    CMP.W #$0100                  ;$05A1F9 |
    BCC CODE_05A206               ;$05A1FC |
    LDA.W #$FF00                  ;$05A1FE |
    BCS CODE_05A206               ;$05A201 |

CODE_05A203:
    LDA.W #$00FF                  ;$05A203 |

CODE_05A206:
    DEC.B $12                     ;$05A206 |
    BNE CODE_05A20B               ;$05A208 |
    INY                           ;$05A20A |

CODE_05A20B:
    STA.W $7B80,Y                 ;$05A20B |
    INY                           ;$05A20E |
    INY                           ;$05A20F |
    INC.B $08                     ;$05A210 |
    LDA.B $08                     ;$05A212 |
    CMP.B RAM_CommandWaitLoop     ;$05A214 |
    BNE CODE_05A1CD               ;$05A216 |
    RTS                           ;$05A218 |


CODE_JP_05A219:
    STZ.W HW_MCNT                 ;$05A219 |
    LDA.B $0C                     ;$05A21C |
    STA.B $08                     ;$05A21E |

CODE_05A220:
    ASL A                         ;$05A220 |
    CLC                           ;$05A221 |
    ADC.B $28                     ;$05A222 |
    ASL A                         ;$05A224 |
    TAX                           ;$05A225 |
    LDA.L DATA16_05A27F,X         ;$05A226 |
    STA.W HW_MA                   ;$05A22A |
    LDA.B $28                     ;$05A22D |
    SEC                           ;$05A22F |
    SBC.B $08                     ;$05A230 |
    SEC                           ;$05A232 |
    SBC.B $08                     ;$05A233 |
    ASL A                         ;$05A235 |
    TAX                           ;$05A236 |
    LDA.L DATA16_05A27F,X         ;$05A237 |
    STA.W HW_MB                   ;$05A23B |
    LDA.W #$00FF                  ;$05A23E |
    LDA.W $2308                   ;$05A241 |
    BEQ CODE_05A25E               ;$05A244 |
    LDA.B $2A                     ;$05A246 |
    SEC                           ;$05A248 |
    SBC.W $2308                   ;$05A249 |
    BMI CODE_05A258               ;$05A24C |
    CMP.W #$0100                  ;$05A24E |
    BCC CODE_05A25B               ;$05A251 |
    LDA.W #$00FF                  ;$05A253 |
    BCS CODE_05A25E               ;$05A256 |

CODE_05A258:
    LDA.W #$FF00                  ;$05A258 |

CODE_05A25B:
    ORA.W #$FF00                  ;$05A25B |

CODE_05A25E:
    DEC.B $12                     ;$05A25E |
    BNE CODE_05A263               ;$05A260 |
    INY                           ;$05A262 |

CODE_05A263:
    STA.W $7B80,Y                 ;$05A263 |
    INY                           ;$05A266 |
    INY                           ;$05A267 |
    INC.B $08                     ;$05A268 |
    LDA.B $08                     ;$05A26A |
    CMP.B RAM_CommandWaitLoop     ;$05A26C |
    BNE CODE_05A220               ;$05A26E |
    RTS                           ;$05A270 |


CODE_FL_05A271:
    STA.B SNES_WaitForCommand_waitForMessage;$05A271 |
    STX.B $16                     ;$05A273 |
    LDA.W #$9E1A                  ;$05A275 |
    LDX.W #$0000                  ;$05A278 |
    JML.L SA1_ExecuteSNES         ;$05A27B |

DATA16_05A27F:
    dw $0000,$0100,$016A,$01BB    ;$05A27F |
    dw $0200,$023C,$0273,$02A5    ;$05A287 |
    dw $02D4,$0300,$0329,$0351    ;$05A28F |
    dw $0376,$039B,$03BD,$03DF    ;$05A297 |
    dw $0400,$041F,$043E,$045B    ;$05A29F |
    dw $0478,$0495,$04B0,$04CB    ;$05A2A7 |
    dw $04E6,$0500,$0519,$0532    ;$05A2AF |
    dw $054A,$0562,$057A,$0591    ;$05A2B7 |
    dw $05A8,$05BE,$05D4,$05EA    ;$05A2BF |
    dw $0600,$0615,$062A,$063E    ;$05A2C7 |
    dw $0653,$0667,$067B,$068E    ;$05A2CF |
    dw $06A2,$06B5,$06C8,$06DB    ;$05A2D7 |
    dw $06ED,$0700,$0712,$0724    ;$05A2DF |
    dw $0736,$0747,$0759,$076A    ;$05A2E7 |
    dw $077B,$078C,$079D,$07AE    ;$05A2EF |
    dw $07BE,$07CF,$07DF,$07EF    ;$05A2F7 |
    dw $0800,$080F,$081F,$082F    ;$05A2FF |
    dw $083F,$084E,$085D,$086D    ;$05A307 |
    dw $087C,$088B,$089A,$08A9    ;$05A30F |
    dw $08B7,$08C6,$08D4,$08E3    ;$05A317 |
    dw $08F1,$0900,$090E,$091C    ;$05A31F |
    dw $092A,$0938,$0946,$0953    ;$05A327 |
    dw $0961,$096F,$097C,$098A    ;$05A32F |
    dw $0997,$09A4,$09B2,$09BF    ;$05A337 |
    dw $09CC,$09D9,$09E6,$09F3    ;$05A33F |
    dw $0A00,$0A0C,$0A19,$0A26    ;$05A347 |
    dw $0A32,$0A3F,$0A4B,$0A58    ;$05A34F |
    dw $0A64,$0A70,$0A7C,$0A89    ;$05A357 |
    dw $0A95,$0AA1,$0AAD,$0AB9    ;$05A35F |
    dw $0AC5,$0AD1,$0ADC,$0AE8    ;$05A367 |
    dw $0AF4,$0B00,$0B0B,$0B17    ;$05A36F |
    dw $0B22,$0B2E,$0B39,$0B44    ;$05A377 |
    dw $0B50,$0B5B,$0B66,$0B72    ;$05A37F |
    dw $0B7D,$0B88,$0B93,$0B9E    ;$05A387 |
    dw $0BA9,$0BB4,$0BBF,$0BCA    ;$05A38F |
    dw $0BD5,$0BDF,$0BEA,$0BF5    ;$05A397 |
    dw $0C00,$0C0A,$0C15,$0C1F    ;$05A39F |
    dw $0C2A,$0C34,$0C3F,$0C49    ;$05A3A7 |
    dw $0C54,$0C5E,$0C68,$0C73    ;$05A3AF |
    dw $0C7D,$0C87,$0C91,$0C9C    ;$05A3B7 |
    dw $0CA6,$0CB0,$0CBA,$0CC4    ;$05A3BF |
    dw $0CCE,$0CD8,$0CE2,$0CEC    ;$05A3C7 |
    dw $0CF6,$0D00,$0D09,$0D13    ;$05A3CF |
    dw $0D1D,$0D27,$0D30,$0D3A    ;$05A3D7 |
    dw $0D44,$0D4D,$0D57,$0D61    ;$05A3DF |
    dw $0D6A,$0D74,$0D7D,$0D87    ;$05A3E7 |
    dw $0D90,$0D99,$0DA3,$0DAC    ;$05A3EF |
    dw $0DB6,$0DBF,$0DC8,$0DD1    ;$05A3F7 |
    dw $0DDB,$0DE4,$0DED,$0DF6    ;$05A3FF |
    dw $0E00,$0E09,$0E12,$0E1B    ;$05A407 |
    dw $0E24,$0E2D,$0E36,$0E3F    ;$05A40F |
    dw $0E48,$0E51,$0E5A,$0E63    ;$05A417 |
    dw $0E6C,$0E74,$0E7D,$0E86    ;$05A41F |
    dw $0E8F,$0E98,$0EA0,$0EA9    ;$05A427 |
    dw $0EB2,$0EBB,$0EC3,$0ECC    ;$05A42F |
    dw $0ED5,$0EDD,$0EE6,$0EEE    ;$05A437 |
    dw $0EF7,$0F00,$0F08,$0F11    ;$05A43F |
    dw $0F19,$0F21,$0F2A,$0F32    ;$05A447 |
    dw $0F3B,$0F43,$0F4C,$0F54    ;$05A44F |
    dw $0F5C,$0F65,$0F6D,$0F75    ;$05A457 |
    dw $0F7D,$0F86,$0F8E,$0F96    ;$05A45F |
    dw $0F9E,$0FA7,$0FAF,$0FB7    ;$05A467 |
    dw $0FBF,$0FC7,$0FCF,$0FD7    ;$05A46F |
    dw $0FDF,$0FE7,$0FEF,$0FF7    ;$05A477 |
    dw $1000,$1007,$100F,$1017    ;$05A47F |
    dw $101F,$1027,$102F,$1037    ;$05A487 |
    dw $103F,$1047,$104F,$1057    ;$05A48F |
    dw $105E,$1066,$106E,$1076    ;$05A497 |
    dw $107E,$1085,$108D,$1095    ;$05A49F |
    dw $109C,$10A4,$10AC,$10B4    ;$05A4A7 |
    dw $10BB,$10C3,$10CA,$10D2    ;$05A4AF |
    dw $10DA,$10E1,$10E9,$10F0    ;$05A4B7 |
    dw $10F8,$1100,$1107,$110F    ;$05A4BF |
    dw $1116,$111E,$1125,$112C    ;$05A4C7 |
    dw $1134,$113B,$1143,$114A    ;$05A4CF |
    dw $1152,$1159,$1160,$1168    ;$05A4D7 |
    dw $116F,$1176,$117E,$1185    ;$05A4DF |
    dw $118C,$1194,$119B,$11A2    ;$05A4E7 |
    dw $11A9,$11B1,$11B8,$11BF    ;$05A4EF |
    dw $11C6,$11CD,$11D5,$11DC    ;$05A4F7 |
    dw $11E3,$11EA,$11F1,$11F8    ;$05A4FF |
    dw $1200,$1207,$120E,$1215    ;$05A507 |
    dw $121C,$1223,$122A,$1231    ;$05A50F |
    dw $1238,$123F,$1246,$124D    ;$05A517 |
    dw $1254,$125B,$1262,$1269    ;$05A51F |
    dw $1270,$1277,$127E,$1285    ;$05A527 |
    dw $128C,$1292,$1299,$12A0    ;$05A52F |
    dw $12A7,$12AE,$12B5,$12BC    ;$05A537 |
    dw $12C2,$12C9,$12D0,$12D7    ;$05A53F |
    dw $12DE,$12E4,$12EB,$12F2    ;$05A547 |
    dw $12F9,$1300,$1306,$130D    ;$05A54F |
    dw $1314,$131A,$1321,$1328    ;$05A557 |
    dw $132E,$1335,$133C,$1342    ;$05A55F |
    dw $1349,$1350,$1356,$135D    ;$05A567 |
    dw $1364,$136A,$1371,$1377    ;$05A56F |
    dw $137E,$1384,$138B,$1392    ;$05A577 |
    dw $1398,$139F,$13A5,$13AC    ;$05A57F |
    dw $13B2,$13B9,$13BF,$13C6    ;$05A587 |
    dw $13CC,$13D3,$13D9,$13DF    ;$05A58F |
    dw $13E6,$13EC,$13F3,$13F9    ;$05A597 |
    dw $1400,$1406,$140C,$1413    ;$05A59F |
    dw $1419,$141F,$1426,$142C    ;$05A5A7 |
    dw $1432,$1439,$143F,$1445    ;$05A5AF |
    dw $144C,$1452,$1458,$145F    ;$05A5B7 |
    dw $1465,$146B,$1471,$1478    ;$05A5BF |
    dw $147E,$1484,$148A,$1491    ;$05A5C7 |
    dw $1497,$149D,$14A3,$14A9    ;$05A5CF |
    dw $14B0,$14B6,$14BC,$14C2    ;$05A5D7 |
    dw $14C8,$14CF,$14D5,$14DB    ;$05A5DF |
    dw $14E1,$14E7,$14ED,$14F3    ;$05A5E7 |
    dw $14F9,$1500,$1506,$150C    ;$05A5EF |
    dw $1512,$1518,$151E,$1524    ;$05A5F7 |
    dw $152A,$1530,$1536,$153C    ;$05A5FF |
    dw $1542,$1548,$154E,$1554    ;$05A607 |
    dw $155A,$1560,$1566,$156C    ;$05A60F |
    dw $1572,$1578,$157E,$1584    ;$05A617 |
    dw $158A,$1590,$1596,$159C    ;$05A61F |
    dw $15A2,$15A8,$15AD,$15B3    ;$05A627 |
    dw $15B9,$15BF,$15C5,$15CB    ;$05A62F |
    dw $15D1,$15D7,$15DC,$15E2    ;$05A637 |
    dw $15E8,$15EE,$15F4,$15FA    ;$05A63F |
    dw $1600,$1605,$160B,$1611    ;$05A647 |
    dw $1617,$161D,$1622,$1628    ;$05A64F |
    dw $162E,$1634,$1639,$163F    ;$05A657 |
    dw $1645,$164B,$1650,$1656    ;$05A65F |
    dw $165C,$1662,$1667,$166D    ;$05A667 |
    dw $1673,$1678,$167E,$1684    ;$05A66F |
    dw $1689,$168F,$1695,$169A    ;$05A677 |
    dw $16A0,$16A6,$16AB,$16B1    ;$05A67F |
    dw $16B7,$16BC,$16C2,$16C8    ;$05A687 |
    dw $16CD,$16D3,$16D8,$16DE    ;$05A68F |
    dw $16E4,$16E9,$16EF,$16F4    ;$05A697 |
    dw $16FA,$1700,$1705,$170B    ;$05A69F |
    dw $1710,$1716,$171B,$1721    ;$05A6A7 |
    dw $1726,$172C,$1731,$1737    ;$05A6AF |
    dw $173C,$1742,$1747,$174D    ;$05A6B7 |
    dw $1752,$1758,$175D,$1763    ;$05A6BF |
    dw $1768,$176E,$1773,$1779    ;$05A6C7 |
    dw $177E,$1784,$1789,$178E    ;$05A6CF |
    dw $1794,$1799,$179F,$17A4    ;$05A6D7 |
    dw $17AA,$17AF,$17B4,$17BA    ;$05A6DF |
    dw $17BF,$17C5,$17CA,$17CF    ;$05A6E7 |
    dw $17D5,$17DA,$17DF,$17E5    ;$05A6EF |
    dw $17EA,$17EF,$17F5,$17FA    ;$05A6F7 |
    dw $1800,$1805,$180A,$180F    ;$05A6FF |
    dw $1815,$181A,$181F,$1825    ;$05A707 |
    dw $182A,$182F,$1835,$183A    ;$05A70F |
    dw $183F,$1844,$184A,$184F    ;$05A717 |
    dw $1854,$185A,$185F,$1864    ;$05A71F |
    dw $1869,$186E,$1874,$1879    ;$05A727 |
    dw $187E,$1883,$1889,$188E    ;$05A72F |
    dw $1893,$1898,$189D,$18A3    ;$05A737 |
    dw $18A8,$18AD,$18B2,$18B7    ;$05A73F |
    dw $18BD,$18C2,$18C7,$18CC    ;$05A747 |
    dw $18D1,$18D6,$18DC,$18E1    ;$05A74F |
    dw $18E6,$18EB,$18F0,$18F5    ;$05A757 |
    dw $18FA,$1900,$1905,$190A    ;$05A75F |
    dw $190F,$1914,$1919,$191E    ;$05A767 |
    dw $1923,$1928,$192D,$1932    ;$05A76F |
    dw $1938,$193D,$1942,$1947    ;$05A777 |
    dw $194C,$1951,$1956,$195B    ;$05A77F |
    dw $1960,$1965,$196A,$196F    ;$05A787 |
    dw $1974,$1979,$197E,$1983    ;$05A78F |
    dw $1988,$198D,$1992,$1997    ;$05A797 |
    dw $199C,$19A1,$19A6,$19AB    ;$05A79F |
    dw $19B0,$19B5,$19BA,$19BF    ;$05A7A7 |
    dw $19C4,$19C9,$19CE,$19D3    ;$05A7AF |
    dw $19D8,$19DD,$19E2,$19E7    ;$05A7B7 |
    dw $19EC,$19F1,$19F6,$19FB    ;$05A7BF |
    dw $1A00,$1A04,$1A09,$1A0E    ;$05A7C7 |
    dw $1A13,$1A18,$1A1D,$1A22    ;$05A7CF |
    dw $1A27,$1A2C,$1A31,$1A35    ;$05A7D7 |
    dw $1A3A,$1A3F,$1A44,$1A49    ;$05A7DF |
    dw $1A4E,$1A53,$1A58,$1A5C    ;$05A7E7 |
    dw $1A61,$1A66,$1A6B,$1A70    ;$05A7EF |
    dw $1A75,$1A79,$1A7E,$1A83    ;$05A7F7 |
    dw $1A88,$1A8D,$1A92,$1A96    ;$05A7FF |
    dw $1A9B,$1AA0,$1AA5,$1AAA    ;$05A807 |
    dw $1AAE,$1AB3,$1AB8,$1ABD    ;$05A80F |
    dw $1AC2,$1AC6,$1ACB,$1AD0    ;$05A817 |
    dw $1AD5,$1AD9,$1ADE,$1AE3    ;$05A81F |
    dw $1AE8,$1AED,$1AF1,$1AF6    ;$05A827 |
    dw $1AFB,$1B00,$1B04,$1B09    ;$05A82F |
    dw $1B0E,$1B12,$1B17,$1B1C    ;$05A837 |
    dw $1B21,$1B25,$1B2A,$1B2F    ;$05A83F |
    dw $1B33,$1B38,$1B3D,$1B42    ;$05A847 |
    dw $1B46,$1B4B,$1B50,$1B54    ;$05A84F |
    dw $1B59,$1B5E,$1B62,$1B67    ;$05A857 |
    dw $1B6C,$1B70,$1B75,$1B7A    ;$05A85F |
    dw $1B7E,$1B83,$1B88,$1B8C    ;$05A867 |
    dw $1B91,$1B96,$1B9A,$1B9F    ;$05A86F |
    dw $1BA3,$1BA8,$1BAD,$1BB1    ;$05A877 |
    dw $1BB6,$1BBB,$1BBF,$1BC4    ;$05A87F |
    dw $1BC8,$1BCD,$1BD2,$1BD6    ;$05A887 |
    dw $1BDB,$1BDF,$1BE4,$1BE9    ;$05A88F |
    dw $1BED,$1BF2,$1BF6,$1BFB    ;$05A897 |
    dw $1C00,$1C04,$1C09,$1C0D    ;$05A89F |
    dw $1C12,$1C16,$1C1B,$1C1F    ;$05A8A7 |
    dw $1C24,$1C29,$1C2D,$1C32    ;$05A8AF |
    dw $1C36,$1C3B,$1C3F,$1C44    ;$05A8B7 |
    dw $1C48,$1C4D,$1C51,$1C56    ;$05A8BF |
    dw $1C5A,$1C5F,$1C63,$1C68    ;$05A8C7 |
    dw $1C6C,$1C71,$1C75,$1C7A    ;$05A8CF |
    dw $1C7E,$1C83,$1C87,$1C8C    ;$05A8D7 |
    dw $1C90,$1C95,$1C99,$1C9E    ;$05A8DF |
    dw $1CA2,$1CA7,$1CAB,$1CB0    ;$05A8E7 |
    dw $1CB4,$1CB9,$1CBD,$1CC1    ;$05A8EF |
    dw $1CC6,$1CCA,$1CCF,$1CD3    ;$05A8F7 |
    dw $1CD8,$1CDC,$1CE1,$1CE5    ;$05A8FF |
    dw $1CE9,$1CEE,$1CF2,$1CF7    ;$05A907 |
    dw $1CFB,$1D00,$1D04,$1D08    ;$05A90F |
    dw $1D0D,$1D11,$1D16,$1D1A    ;$05A917 |
    dw $1D1E,$1D23,$1D27,$1D2C    ;$05A91F |
    dw $1D30,$1D34,$1D39,$1D3D    ;$05A927 |
    dw $1D41,$1D46,$1D4A,$1D4F    ;$05A92F |
    dw $1D53,$1D57,$1D5C,$1D60    ;$05A937 |
    dw $1D64,$1D69,$1D6D,$1D71    ;$05A93F |
    dw $1D76,$1D7A,$1D7E,$1D83    ;$05A947 |
    dw $1D87,$1D8B,$1D90,$1D94    ;$05A94F |
    dw $1D98,$1D9D,$1DA1,$1DA5    ;$05A957 |
    dw $1DAA,$1DAE,$1DB2,$1DB7    ;$05A95F |
    dw $1DBB,$1DBF,$1DC4,$1DC8    ;$05A967 |
    dw $1DCC,$1DD0,$1DD5,$1DD9    ;$05A96F |
    dw $1DDD,$1DE2,$1DE6,$1DEA    ;$05A977 |
    dw $1DEE,$1DF3,$1DF7,$1DFB    ;$05A97F |
    dw $1E00,$1E04,$1E08,$1E0C    ;$05A987 |
    dw $1E11,$1E15,$1E19,$1E1D    ;$05A98F |
    dw $1E22,$1E26,$1E2A,$1E2E    ;$05A997 |
    dw $1E33,$1E37,$1E3B,$1E3F    ;$05A99F |
    dw $1E43,$1E48,$1E4C,$1E50    ;$05A9A7 |
    dw $1E54,$1E59,$1E5D,$1E61    ;$05A9AF |
    dw $1E65,$1E69,$1E6E,$1E72    ;$05A9B7 |
    dw $1E76,$1E7A,$1E7E,$1E83    ;$05A9BF |
    dw $1E87,$1E8B,$1E8F,$1E93    ;$05A9C7 |
    dw $1E98,$1E9C,$1EA0,$1EA4    ;$05A9CF |
    dw $1EA8,$1EAC,$1EB1,$1EB5    ;$05A9D7 |
    dw $1EB9,$1EBD,$1EC1,$1EC5    ;$05A9DF |
    dw $1ECA,$1ECE,$1ED2,$1ED6    ;$05A9E7 |
    dw $1EDA,$1EDE,$1EE3,$1EE7    ;$05A9EF |
    dw $1EEB,$1EEF,$1EF3,$1EF7    ;$05A9F7 |
    dw $1EFB,$1F00,$1F04,$1F08    ;$05A9FF |
    dw $1F0C,$1F10,$1F14,$1F18    ;$05AA07 |
    dw $1F1C,$1F20,$1F25,$1F29    ;$05AA0F |
    dw $1F2D,$1F31,$1F35,$1F39    ;$05AA17 |
    dw $1F3D,$1F41,$1F45,$1F49    ;$05AA1F |
    dw $1F4E,$1F52,$1F56,$1F5A    ;$05AA27 |
    dw $1F5E,$1F62,$1F66,$1F6A    ;$05AA2F |
    dw $1F6E,$1F72,$1F76,$1F7A    ;$05AA37 |
    dw $1F7E,$1F83,$1F87,$1F8B    ;$05AA3F |
    dw $1F8F,$1F93,$1F97,$1F9B    ;$05AA47 |
    dw $1F9F,$1FA3,$1FA7,$1FAB    ;$05AA4F |
    dw $1FAF,$1FB3,$1FB7,$1FBB    ;$05AA57 |
    dw $1FBF,$1FC3,$1FC7,$1FCB    ;$05AA5F |
    dw $1FCF,$1FD3,$1FD7,$1FDB    ;$05AA67 |
    dw $1FDF,$1FE3,$1FE7,$1FEB    ;$05AA6F |
    dw $1FEF,$1FF3,$1FF7,$1FFB    ;$05AA77 |
    dw $2000                      ;$05AA7F |

CODE_FL_05AA81:
    LDA.W #$0000                  ;$05AA81 |
    STA.W $742F,Y                 ;$05AA84 |
    STA.W $740F,Y                 ;$05AA87 |
    STA.W $7417,Y                 ;$05AA8A |
    STA.W $741B,Y                 ;$05AA8D |
    STA.W $741F,Y                 ;$05AA90 |
    STA.W $7427,Y                 ;$05AA93 |
    STA.W $742B,Y                 ;$05AA96 |
    LDA.W #$FF00                  ;$05AA99 |
    STA.W HelperMaxHP,Y           ;$05AA9C |
    LDA.W #$FFFF                  ;$05AA9F |
    STA.W $7413,Y                 ;$05AAA2 |
    STA.W $7423,Y                 ;$05AAA5 |
    LDA.W $7435,Y                 ;$05AAA8 |
    BNE CODE_05AAB6               ;$05AAAB |
    LDA.W #$0000                  ;$05AAAD |
    STA.W KirbyAbilityTempPanelIndex;$05AAB0 |
    STA.W KirbyAbilityTempPanelTimer;$05AAB3 |

CODE_05AAB6:
    RTL                           ;$05AAB6 |

CODE_FL_05AAB7:
    LDA.W $742F,Y                 ;$05AAB7 |
    BNE CODE_05AB25               ;$05AABA |
    LDA.W $741B,Y                 ;$05AABC |
    BEQ CODE_05AAC7               ;$05AABF |
    JSL.L CODE_FL_05AB81          ;$05AAC1 |
    BCS CODE_05AB0E               ;$05AAC5 |

CODE_05AAC7:
    LDA.W $7435,Y                 ;$05AAC7 |
    BNE CODE_05AAD6               ;$05AACA |
    LDA.W Wheelie_Rider           ;$05AACC |
    BEQ CODE_05AAD6               ;$05AACF |
    LDA.W #$0020                  ;$05AAD1 |
    BRA CODE_05AB0E               ;$05AAD4 |


CODE_05AAD6:
    LDA.W Shooting_State          ;$05AAD6 |
    BEQ CODE_05AAE0               ;$05AAD9 |
    LDA.W #$0014                  ;$05AADB |
    BRA CODE_05AB0E               ;$05AADE |

CODE_05AAE0:
    LDA.W $752D,Y                 ;$05AAE0 |
    BEQ CODE_05AAEA               ;$05AAE3 |
    LDA.W #$0012                  ;$05AAE5 |
    BRA CODE_05AB0E               ;$05AAE8 |

CODE_05AAEA:
    LDA.W AbilityTable,Y          ;$05AAEA |
    CMP.W #$0014                  ;$05AAED |
    BNE CODE_05AB01               ;$05AAF0 |
    LDX.W $7509,Y                 ;$05AAF2 |
    BEQ CODE_05AB01               ;$05AAF5 |
    LDA.W #$0018                  ;$05AAF7 |
    CLC                           ;$05AAFA |
    ADC.L DATA16_05AB26,X         ;$05AAFB |
    BRA CODE_05AB06               ;$05AAFF |

CODE_05AB01:
    JSR.W CODE_FN_05AB2C          ;$05AB01 |
    BCS CODE_05AB0E               ;$05AB04 |

CODE_05AB06:
    TAX                           ;$05AB06 |
    LDA.L DATA8_05ADAE,X          ;$05AB07 |
    AND.W #$00FF                  ;$05AB0B |

CODE_05AB0E:
    CMP.W $7413,Y                 ;$05AB0E |
    BNE CODE_05AB1C               ;$05AB11 |
    SEP #$20                      ;$05AB13 |
    CMP.W HelperMaxHP,Y           ;$05AB15 |
    REP #$20                      ;$05AB18 |
    BEQ CODE_05AB25               ;$05AB1A |

CODE_05AB1C:
    STA.W $7413,Y                 ;$05AB1C |
    ORA.W #$FF00                  ;$05AB1F |
    STA.W HelperMaxHP,Y           ;$05AB22 |

CODE_05AB25:
    RTL                           ;$05AB25 |


DATA16_05AB26:
    dw $0000,$0001,$0002          ;$05AB26 |

CODE_FN_05AB2C:
    LDA.W $7435,Y                 ;$05AB2C |
    BNE CODE_05AB7C               ;$05AB2F |
    JSL.L CODE_FL_00EE0D          ;$05AB31 |
    BEQ CODE_05AB7C               ;$05AB35 |
    LDA.W $748D,Y                 ;$05AB37 |
    CMP.W #$0002                  ;$05AB3A |
    BNE CODE_05AB7C               ;$05AB3D |
    LDA.W $746D,Y                 ;$05AB3F |
    BMI CODE_05AB7C               ;$05AB42 |
    AND.W #$00FF                  ;$05AB44 |
    BEQ CODE_05AB7C               ;$05AB47 |
    CMP.W #$001A                  ;$05AB49 |
    BCS CODE_05AB7C               ;$05AB4C |
    STA.B WorkRAM_Start           ;$05AB4E |
    LDA.W $7471,Y                 ;$05AB50 |
    BMI CODE_05AB7C               ;$05AB53 |
    AND.W #$00FF                  ;$05AB55 |
    BEQ CODE_05AB7C               ;$05AB58 |
    CMP.W #$001A                  ;$05AB5A |
    BCS CODE_05AB7C               ;$05AB5D |
    STA.B CompressedDataAddr      ;$05AB5F |
    LDA.W Current_SubGame         ;$05AB61 |
    CMP.W #$0005                  ;$05AB64 |
    BNE CODE_05AB77               ;$05AB67 |
    LDA.B WorkRAM_Start           ;$05AB69 |
    CMP.W #$0014                  ;$05AB6B |
    BCC CODE_05AB7C               ;$05AB6E |
    LDA.B CompressedDataAddr      ;$05AB70 |
    CMP.W #$0014                  ;$05AB72 |
    BCC CODE_05AB7C               ;$05AB75 |

CODE_05AB77:
    LDA.W #$001F                  ;$05AB77 |
    SEC                           ;$05AB7A |
    RTS                           ;$05AB7B |

CODE_05AB7C:
    LDA.W AbilityTable,Y          ;$05AB7C |
    CLC                           ;$05AB7F |
    RTS                           ;$05AB80 |

CODE_FL_05AB81:
    STA.B SNES_WaitForCommand_waitForMessage;$05AB81 |
    LDA.W #$0005                  ;$05AB83 |
    STA.B $16                     ;$05AB86 |
    LDA.W $7417,Y                 ;$05AB88 |
    SEP #$20                      ;$05AB8B |
    DEC A                         ;$05AB8D |
    REP #$20                      ;$05AB8E |
    BNE CODE_05ABBF               ;$05AB90 |
    TYX                           ;$05AB92 |
    XBA                           ;$05AB93 |

CODE_05AB94:
    TAY                           ;$05AB94 |
    LDA.B [SNES_WaitForCommand_waitForMessage],Y;$05AB95 |
    STA.B WorkRAM_Start           ;$05AB97 |
    AND.W #$00FF                  ;$05AB99 |
    BNE CODE_05ABA0               ;$05AB9C |
    BEQ CODE_05AB94               ;$05AB9E |

CODE_05ABA0:
    CMP.W #$00FF                  ;$05ABA0 |
    BEQ CODE_05ABC7               ;$05ABA3 |
    STA.B CompressedDataAddr      ;$05ABA5 |
    INY                           ;$05ABA7 |
    INY                           ;$05ABA8 |
    TYA                           ;$05ABA9 |
    XBA                           ;$05ABAA |
    ORA.B CompressedDataAddr      ;$05ABAB |
    TXY                           ;$05ABAD |
    STA.W $7417,Y                 ;$05ABAE |
    LDA.B WorkRAM_Start           ;$05ABB1 |
    XBA                           ;$05ABB3 |
    AND.W #$00FF                  ;$05ABB4 |
    CMP.W #$00FF                  ;$05ABB7 |
    CLC                           ;$05ABBA |
    BEQ CODE_05ABBE               ;$05ABBB |
    SEC                           ;$05ABBD |

CODE_05ABBE:
    RTL                           ;$05ABBE |


CODE_05ABBF:
    STA.W $7417,Y                 ;$05ABBF |
    LDA.W $7413,Y                 ;$05ABC2 |
    SEC                           ;$05ABC5 |
    RTL                           ;$05ABC6 |

CODE_05ABC7:
    TXY                           ;$05ABC7 |
    LDA.W #$0000                  ;$05ABC8 |
    STA.W $741B,Y                 ;$05ABCB |
    CLC                           ;$05ABCE |
    RTL                           ;$05ABCF |

CODE_FL_05ABD0:
    STA.W $741B,Y                 ;$05ABD0 |
    LDA.W #$0001                  ;$05ABD3 |
    STA.W $7417,Y                 ;$05ABD6 |
    RTL                           ;$05ABD9 |

CODE_FL_05ABDA:
    LDA.W $742F,Y                 ;$05ABDA |
    BNE CODE_05AC0D               ;$05ABDD |
    LDA.W $7435                   ;$05ABDF |
    BEQ CODE_05ABFB               ;$05ABE2 |
    AND.W #$00FF                  ;$05ABE4 |
    BEQ CODE_05AC0D               ;$05ABE7 |
    DEC A                         ;$05ABE9 |
    BEQ CODE_05ABF4               ;$05ABEA |
    ORA.W #$8000                  ;$05ABEC |
    STA.W $7435                   ;$05ABEF |
    BRA CODE_05AC0D               ;$05ABF2 |


CODE_05ABF4:
    STZ.W $7435                   ;$05ABF4 |
    JSL.L CODE_FL_05AC69          ;$05ABF7 |

CODE_05ABFB:
    LDA.W $742B,Y                 ;$05ABFB |
    BEQ CODE_05AC0D               ;$05ABFE |
    JSL.L CODE_FL_05AC0E          ;$05AC00 |
    BCC CODE_05AC0D               ;$05AC04 |
    INX                           ;$05AC06 |
    STA.W KirbyAbilityTempPanelIndex;$05AC07 |
    STX.W KirbyAbilityTempPanelTimer;$05AC0A |

CODE_05AC0D:
    RTL                           ;$05AC0D |


CODE_FL_05AC0E:
    STA.B SNES_WaitForCommand_waitForMessage;$05AC0E |
    LDA.W #$0005                  ;$05AC10 |
    STA.B $16                     ;$05AC13 |
    LDA.W $7427,Y                 ;$05AC15 |
    SEP #$20                      ;$05AC18 |
    DEC A                         ;$05AC1A |
    REP #$20                      ;$05AC1B |
    BNE CODE_05AC4B               ;$05AC1D |
    TYX                           ;$05AC1F |
    XBA                           ;$05AC20 |

CODE_05AC21:
    TAY                           ;$05AC21 |
    LDA.B [SNES_WaitForCommand_waitForMessage],Y;$05AC22 |
    STA.B WorkRAM_Start           ;$05AC24 |
    AND.W #$00FF                  ;$05AC26 |
    BNE CODE_05AC2D               ;$05AC29 |
    BEQ CODE_05AC21               ;$05AC2B |

CODE_05AC2D:
    CMP.W #$00FF                  ;$05AC2D |
    BEQ CODE_05AC50               ;$05AC30 |
    STA.B CompressedDataAddr      ;$05AC32 |
    INY                           ;$05AC34 |
    INY                           ;$05AC35 |
    TYA                           ;$05AC36 |
    XBA                           ;$05AC37 |
    ORA.B CompressedDataAddr      ;$05AC38 |
    TXY                           ;$05AC3A |
    STA.W $7427,Y                 ;$05AC3B |
    LDA.B WorkRAM_Start           ;$05AC3E |
    XBA                           ;$05AC40 |
    AND.W #$00FF                  ;$05AC41 |
    ORA.W #$FF00                  ;$05AC44 |
    LDX.B CompressedDataAddr      ;$05AC47 |
    SEC                           ;$05AC49 |
    RTL                           ;$05AC4A |

CODE_05AC4B:
    STA.W $7427,Y                 ;$05AC4B |
    CLC                           ;$05AC4E |
    RTL                           ;$05AC4F |

CODE_05AC50:
    TXY                           ;$05AC50 |
    LDA.W #$0000                  ;$05AC51 |
    STA.W $742B,Y                 ;$05AC54 |
    LDA.W #$FF00                  ;$05AC57 |
    LDX.W #$0000                  ;$05AC5A |
    SEC                           ;$05AC5D |
    RTL                           ;$05AC5E |

CODE_FL_05AC5F:
    STA.W $742B,Y                 ;$05AC5F |
    LDA.W #$0001                  ;$05AC62 |
    STA.W $7427,Y                 ;$05AC65 |
    RTL                           ;$05AC68 |


CODE_FL_05AC69:
    LDA.W #$0000                  ;$05AC69 |
    STA.W $7435                   ;$05AC6C |
    JSL.L CODE_FL_05AC5F          ;$05AC6F |
    LDA.W $35EF,Y                 ;$05AC73 |
    CMP.W #$000A                  ;$05AC76 |
    BNE CODE_05AC8F               ;$05AC79 |
    LDA.W Helper_Invincible,Y     ;$05AC7B |
    BEQ CODE_05AC8F               ;$05AC7E |
    CMP.W #$012C                  ;$05AC80 |
    LDA.W #$AE11                  ;$05AC83 |
    BCS CODE_05AC8B               ;$05AC86 |
    LDA.W #$AE17                  ;$05AC88 |

CODE_05AC8B:
    JSL.L CODE_FL_05AC5F          ;$05AC8B |

CODE_05AC8F:
    LDA.W #$FF00                  ;$05AC8F |
    STA.W KirbyAbilityTempPanelIndex;$05AC92 |
    LDA.W #$0000                  ;$05AC95 |
    STA.W KirbyAbilityTempPanelTimer;$05AC98 |
    RTL                           ;$05AC9B |

CODE_FL_05AC9C:
    STA.B WorkRAM_Start           ;$05AC9C |
    STX.B CompressedDataAddr      ;$05AC9E |
    LDA.W #$0000                  ;$05ACA0 |
    JSL.L CODE_FL_05AC5F          ;$05ACA3 |
    CPX.W #$001E                  ;$05ACA7 |
    BCS CODE_05ACD0               ;$05ACAA |
    LDA.W $7435,Y                 ;$05ACAC |
    BNE CODE_05ACD0               ;$05ACAF |
    LDA.L DATA16_05ACD1,X         ;$05ACB1 |
    STA.W KirbyAbilityTempPanelIndex;$05ACB5 |
    LDA.L DATA16_05ACF1,X         ;$05ACB8 |
    BPL CODE_05ACC0               ;$05ACBC |
    LDA.B WorkRAM_Start           ;$05ACBE |

CODE_05ACC0:
    STA.W KirbyAbilityTempPanelTimer;$05ACC0 |
    LDA.B CompressedDataAddr      ;$05ACC3 |
    BEQ CODE_05ACD0               ;$05ACC5 |
    LDA.W KirbyAbilityTempPanelTimer;$05ACC7 |
    ORA.W #$8000                  ;$05ACCA |
    STA.W $7435                   ;$05ACCD |

CODE_05ACD0:
    RTL                           ;$05ACD0 |

DATA16_05ACD1:
    dw $FF00,$FF01,$FF02,$FF03    ;$05ACD1 |
    dw $FF04,$FF05,$FF06,$FF07    ;$05ACD9 |
    dw $FF08,$FF09,$FF0A,$FF0B    ;$05ACE1 |
    dw $FF0C,$FF0D,$FF0E,$FF00    ;$05ACE9 |

DATA16_05ACF1:
    dw $0000,$0000,$0000,$0000    ;$05ACF1 |
    dw $0000,$0000,$0000,$0000    ;$05ACF9 |
    dw $FFFF,$0000,$0000,$0000    ;$05AD01 |
    dw $008C,$0000,$0000,$001E    ;$05AD09 |
    dw $003C,$0050,$0050          ;$05AD11 |

CODE_FL_05AD17:
    LDA.W Obj_VAR3,Y              ;$05AD17 |
    SEP #$20                      ;$05AD1A |
    DEC A                         ;$05AD1C |
    REP #$20                      ;$05AD1D |
    BNE CODE_05AD57               ;$05AD1F |
    LDA.W $7509,Y                 ;$05AD21 |
    INC A                         ;$05AD24 |
    CMP.W #$0019                  ;$05AD25 |
    BCC CODE_05AD2D               ;$05AD28 |
    LDA.W #$0000                  ;$05AD2A |

CODE_05AD2D:
    STA.W $7509,Y                 ;$05AD2D |
    TAX                           ;$05AD30 |
    LDA.L DATA8_05AD7C,X          ;$05AD31 |
    AND.W #$00FF                  ;$05AD35 |
    ORA.W #$FF00                  ;$05AD38 |
    STA.W HelperMaxHP,Y           ;$05AD3B |
    PHA                           ;$05AD3E |
    PHX                           ;$05AD3F |
    PHY                           ;$05AD40 |
    LDA.W #$0046                  ;$05AD41 |
    JSL.L PlaySFX                 ;$05AD44 |
    PLY                           ;$05AD48 |
    PLX                           ;$05AD49 |
    PLA                           ;$05AD4A |
    LDA.W $750D,Y                 ;$05AD4B |
    DEC A                         ;$05AD4E |
    BMI CODE_05AD62               ;$05AD4F |
    STA.W $750D,Y                 ;$05AD51 |
    LDA.W #$0004                  ;$05AD54 |

CODE_05AD57:
    STA.W Obj_VAR3,Y              ;$05AD57 |
    LDA.W P1_Frame_Gameplay,Y     ;$05AD5A |
    AND.W #$C0C0                  ;$05AD5D |
    BEQ CODE_05AD7A               ;$05AD60 |

CODE_05AD62:
    LDX.W $7509,Y                 ;$05AD62 |
    LDA.L DATA8_05AD95,X          ;$05AD65 |
    AND.W #$00FF                  ;$05AD69 |
    STA.W $7509,Y                 ;$05AD6C |
    LDA.W #$0000                  ;$05AD6F |
    JSL.L CODE_FL_00CE67          ;$05AD72 |
    LDY.B $39                     ;$05AD76 |
    SEC                           ;$05AD78 |
    RTL                           ;$05AD79 |

CODE_05AD7A:
    CLC                           ;$05AD7A |
    RTL                           ;$05AD7B |

DATA8_05AD7C:
    db $05,$07,$1C,$01,$0C,$04,$06,$0B;$05AD7C |
    db $0F,$1E,$08,$13,$17,$16,$0D,$11;$05AD84 |
    db $10,$03,$0A,$0E,$18,$09,$12,$1D;$05AD8C |
    db $02                        ;$05AD94 |

DATA8_05AD95:
    db $09,$01,$14,$03,$04,$08,$05,$0D;$05AD95 |
    db $07,$FE,$02,$11,$15,$18,$0A,$0C;$05AD9D |
    db $13,$0E,$0F,$12,$17,$06,$10,$FF;$05ADA5 |
    db $0B                        ;$05ADAD |

DATA8_05ADAE:
    db $15,$07,$08,$01,$0C,$06,$09,$0F;$05ADAE |
    db $04,$05,$0D,$02,$11,$0B,$03,$0A;$05ADB6 |
    db $12,$13,$0E,$10,$1C,$17,$19,$18;$05ADBE |
    db $16,$1B,$1A,$02,$00,$02,$FF,$02;$05ADC6 |
    db $00,$02,$FF,$02,$00,$02,$FF,$02;$05ADCE |
    db $00,$02,$FF,$FF,$FF,$3C,$FF,$00;$05ADD6 |
    db $00                        ;$05ADDE |

DATA8_05ADDF:
    db $E7,$AD,$ED,$AD,$FB,$AD,$FB,$AD;$05ADDF |
    db $03,$0E,$1B,$08,$FF,$FF,$03,$0E;$05ADE7 |
    db $03,$08,$03,$0E,$03,$08,$03,$0E;$05ADEF |
    db $2D,$08,$FF,$FF,$03,$0E,$03,$08;$05ADF7 |
    db $03,$0E,$03,$08,$03,$0E,$03,$08;$05ADFF |
    db $03,$0E,$03,$08,$03,$0E,$35,$08;$05AE07 |
    db $FF,$FF,$03,$0E,$05,$03,$00,$00;$05AE0F |
    db $03,$0E,$11,$03,$00,$00,$02,$0E;$05AE17 |
    db $02,$0A,$02,$0E,$02,$0A,$02,$0E;$05AE1F |
    db $02,$0A,$02,$0E,$02,$0A,$00,$00;$05AE27 |
    db $02,$00,$02,$FF,$00,$00,$15,$07;$05AE2F |
    db $08,$01,$0C,$06,$09,$0F,$04,$05;$05AE37 |
    db $0D,$02,$11,$0B,$03,$0A,$12,$13;$05AE3F |
    db $0E,$10                    ;$05AE47 |
    LDX.W Obj_VAR2,Y              ;$05AE49 |
    LDA.L LOOSE_OP_05AE5D,X       ;$05AE4C |
    STA.W Obj_DrawCallback,Y      ;$05AE50 |
    RTL                           ;$05AE53 |


CODE_FL_05AE54:
    LDX.W Obj_VAR2,Y              ;$05AE54 |
    LDA.L DATA8_05AE61,X          ;$05AE57 |
    STA.W Obj_DrawCallback,Y      ;$05AE5B |
    RTL                           ;$05AE5E |
    db $6B,$B6                    ;$05AE5F |

DATA8_05AE61:
    db $C1,$B6,$61,$B6,$B7,$B6    ;$05AE61 |

CODE_05AE67:
    LDX.W Obj_VAR3,Y              ;$05AE67 |
    LDA.L LOOSE_OP_05AE5D,X       ;$05AE6A |
    STA.W Obj_DrawCallback,Y      ;$05AE6E |
    LDX.W Obj_VAR2,Y              ;$05AE71 |
    LDA.W Obj_YPositionMirror,X   ;$05AE74 |
    CLC                           ;$05AE77 |
    ADC.W #$FFF6                  ;$05AE78 |
    STA.W Obj_YPosition,Y         ;$05AE7B |
    LDA.W #$FFFC                  ;$05AE7E |
    LDX.W Obj_VAR1,Y              ;$05AE81 |
    BPL CODE_05AE8A               ;$05AE84 |
    EOR.W #$FFFF                  ;$05AE86 |
    INC A                         ;$05AE89 |

CODE_05AE8A:
    LDX.W Obj_VAR2,Y              ;$05AE8A |
    CLC                           ;$05AE8D |
    ADC.W Obj_XPositionMirror,X   ;$05AE8E |
    STA.W Obj_XPosition,Y         ;$05AE91 |
    LDA.W $76F1,X                 ;$05AE94 |
    STA.W Obj_VAR2,Y              ;$05AE97 |
    LDA.W #CODE_FL_00A6FB                  ;$05AE9A |
    STA.W Obj_TickLoopCallback,Y  ;$05AE9D |
    LDA.W #$5D60                  ;$05AEA0 |
    LDX.W #$00C5                  ;$05AEA3 |
    JSL.L SetObjSpriteMap          ;$05AEA6 |
    LDA.W #$00C0                  ;$05AEAA |
    STA.W Obj_ZLayer,Y            ;$05AEAD |
    LDA.W #$AEF7                  ;$05AEB0 |
    LDX.W #$0005                  ;$05AEB3 |
    JSL.L CODE_FL_00E1B7          ;$05AEB6 |
    LDA.W #$FF00                  ;$05AEBA |
    JSL.L CODE_FL_00E4F2          ;$05AEBD |
    LDA.W #$FE00                  ;$05AEC1 |
    STA.W Obj_YSpeed,Y            ;$05AEC4 |
    LDA.W #$0100                  ;$05AEC7 |
    JSL.L CODE_FL_00E22A          ;$05AECA |
    LDA.W #$0102                  ;$05AECE |
    JSL.L CODE_FL_00E22A          ;$05AED1 |
    LDA.W #$AB78                  ;$05AED5 |
    STA.W Obj_DrawCallback,Y      ;$05AED8 |
    LDA.W #$9AEA                  ;$05AEDB |
    LDX.W #$00C5                  ;$05AEDE |
    JSL.L SetObjSpriteMap          ;$05AEE1 |
    LDA.W #$012A                  ;$05AEE5 |
    JSL.L CODE_FL_00E169          ;$05AEE8 |
    LDA.W #$012B                  ;$05AEEC |
    JSL.L CODE_FL_00E169          ;$05AEEF |
    JML.L DestroyUsedObject       ;$05AEF3 |
    LDX.W Obj_VAR3,Y              ;$05AEF7 |
    LDA.W AbilityTable,X          ;$05AEFA |
    CMP.W #$000B                  ;$05AEFD |
    BEQ CODE_05AF07               ;$05AF00 |
    TYX                           ;$05AF02 |
    JML.L DestroyObject_L         ;$05AF03 |


CODE_05AF07:
    RTL                           ;$05AF07 |

CODE_05AF08:
    JSL.L CODE_FL_05AE54          ;$05AF08 |
    JSL.L CODE_FL_05E5D2          ;$05AF0C |
    LDA.W Obj_VAR1,X              ;$05AF10 |
    STA.W Obj_VAR1,Y              ;$05AF13 |
    LDA.W Obj_VAR0,Y              ;$05AF16 |
    JSL.L CODE_FL_05E645          ;$05AF19 |
    LDA.W #$00C0                  ;$05AF1D |
    STA.W Obj_ZLayer,Y            ;$05AF20 |
    LDA.W #$5D0C                  ;$05AF23 |
    LDX.W #$00C5                  ;$05AF26 |
    JSL.L SetObjSpriteMap          ;$05AF29 |
    LDA.W #$FE00                  ;$05AF2D |
    JSL.L CODE_FL_00E4F2          ;$05AF30 |
    LDX.W Obj_VAR2,Y              ;$05AF34 |
    LDA.W $7435,X                 ;$05AF37 |
    BNE CODE_05AF4E               ;$05AF3A |
    LDA.W #$020A                  ;$05AF3C |
    JSL.L CODE_FL_00E22A          ;$05AF3F |
    LDA.W #$0208                  ;$05AF43 |
    JSL.L CODE_FL_00E22A          ;$05AF46 |
    JML.L DestroyUsedObject       ;$05AF4A |

CODE_05AF4E:
    LDA.W #$020E                  ;$05AF4E |
    JSL.L CODE_FL_00E22A          ;$05AF51 |
    LDA.W #$020C                  ;$05AF55 |
    JSL.L CODE_FL_00E22A          ;$05AF58 |
    JML.L DestroyUsedObject       ;$05AF5C |

CODE_05AF60:
    JSL.L CODE_FL_05AE54          ;$05AF60 |
    JSL.L CODE_FL_05E5D2          ;$05AF64 |
    LDA.W Obj_VAR0,Y              ;$05AF68 |
    JSL.L CODE_FL_05E604          ;$05AF6B |
    LDX.W Obj_VAR2,Y              ;$05AF6F |
    JMP.W (LOOSE_OP_05AF73,X)     ;$05AF72 |
    db $79,$AF,$EA,$AF            ;$05AF75 |
    LDA.W #$5E80                  ;$05AF79 |
    LDX.W #$00C5                  ;$05AF7C |
    JSL.L SetObjSpriteMap          ;$05AF7F |
    LDA.W #$00C0                  ;$05AF83 |
    STA.W Obj_ZLayer,Y            ;$05AF86 |
    LDA.W #$0004                  ;$05AF89 |
    JSL.L CallRNG_ModA            ;$05AF8C |
    CMP.W #$0004                  ;$05AF90 |

CODE_05AF93:
    BCS CODE_05AF93               ;$05AF93 |
    ASL A                         ;$05AF95 |
    TAX                           ;$05AF96 |
    JMP.W (DATA8_05AF9A,X)        ;$05AF97 |

DATA8_05AF9A:
    db $A2,$AF,$B4,$AF,$C6,$AF,$D8,$AF;$05AF9A |
    LDA.W #$0104                  ;$05AFA2 |
    JSL.L CODE_FL_00E169          ;$05AFA5 |
    LDA.W #$0105                  ;$05AFA9 |
    JSL.L CODE_FL_00E169          ;$05AFAC |
    JML.L DestroyUsedObject       ;$05AFB0 |
    LDA.W #$0106                  ;$05AFB4 |
    JSL.L CODE_FL_00E169          ;$05AFB7 |
    LDA.W #$0107                  ;$05AFBB |
    JSL.L CODE_FL_00E169          ;$05AFBE |
    JML.L DestroyUsedObject       ;$05AFC2 |
    LDA.W #$0108                  ;$05AFC6 |
    JSL.L CODE_FL_00E169          ;$05AFC9 |
    LDA.W #$0109                  ;$05AFCD |
    JSL.L CODE_FL_00E169          ;$05AFD0 |
    JML.L DestroyUsedObject       ;$05AFD4 |
    LDA.W #$010A                  ;$05AFD8 |
    JSL.L CODE_FL_00E169          ;$05AFDB |
    LDA.W #$010B                  ;$05AFDF |
    JSL.L CODE_FL_00E169          ;$05AFE2 |
    JML.L DestroyUsedObject       ;$05AFE6 |
    LDA.W #$5E98                  ;$05AFEA |
    LDX.W #$00C5                  ;$05AFED |
    JSL.L SetObjSpriteMap          ;$05AFF0 |
    LDA.W #$00C0                  ;$05AFF4 |
    STA.W Obj_ZLayer,Y            ;$05AFF7 |
    LDA.W #$0004                  ;$05AFFA |
    JSL.L CallRNG_ModA            ;$05AFFD |
    CMP.W #$0004                  ;$05B001 |

CODE_05B004:
    BCS CODE_05B004               ;$05B004 |
    ASL A                         ;$05B006 |
    TAX                           ;$05B007 |
    JMP.W (DATA8_05B00B,X)        ;$05B008 |

DATA8_05B00B:
    db $13,$B0,$25,$B0,$37,$B0,$49,$B0;$05B00B |
    LDA.W #$0104                  ;$05B013 |
    JSL.L CODE_FL_00E169          ;$05B016 |
    LDA.W #$0105                  ;$05B01A |
    JSL.L CODE_FL_00E169          ;$05B01D |
    JML.L DestroyUsedObject       ;$05B021 |
    LDA.W #$0106                  ;$05B025 |
    JSL.L CODE_FL_00E169          ;$05B028 |
    LDA.W #$0107                  ;$05B02C |
    JSL.L CODE_FL_00E169          ;$05B02F |
    JML.L DestroyUsedObject       ;$05B033 |
    LDA.W #$0108                  ;$05B037 |
    JSL.L CODE_FL_00E169          ;$05B03A |
    LDA.W #$0109                  ;$05B03E |
    JSL.L CODE_FL_00E169          ;$05B041 |
    JML.L DestroyUsedObject       ;$05B045 |
    LDA.W #$010A                  ;$05B049 |
    JSL.L CODE_FL_00E169          ;$05B04C |
    LDA.W #$010B                  ;$05B050 |
    JSL.L CODE_FL_00E169          ;$05B053 |
    JML.L DestroyUsedObject       ;$05B057 |

CODE_05B05B:
    JSL.L CODE_FL_05AE54          ;$05B05B |
    JSL.L CODE_FL_05E5D2          ;$05B05F |
    LDA.W $36FA,X                 ;$05B063 |
    STA.W Obj_VAR1,Y              ;$05B066 |
    LDA.W #$000C                  ;$05B069 |
    LDX.W Obj_VAR1,Y              ;$05B06C |
    BPL CODE_05B075               ;$05B06F |
    EOR.W #$FFFF                  ;$05B071 |
    INC A                         ;$05B074 |

CODE_05B075:
    CLC                           ;$05B075 |
    ADC.W Obj_XPosition,Y         ;$05B076 |
    STA.W Obj_XPosition,Y         ;$05B079 |
    STA.W Obj_XPositionMirror,Y   ;$05B07C |
    LDA.W Obj_YPosition,Y         ;$05B07F |
    STA.W Obj_YPositionMirror,Y   ;$05B082 |
    LDA.W #$B0E9                  ;$05B085 |
    LDX.W #$0005                  ;$05B088 |
    JSL.L CODE_FL_00E1B7          ;$05B08B |
    LDA.W #$5C74                  ;$05B08F |
    LDX.W #$00C5                  ;$05B092 |
    JSL.L SetObjSpriteMap          ;$05B095 |
    LDA.W #$00C0                  ;$05B099 |
    STA.W Obj_ZLayer,Y            ;$05B09C |

CODE_05B09F:
    JSR.W CODE_FN_05B0CE          ;$05B09F |
    LDA.W #$0104                  ;$05B0A2 |
    JSL.L CODE_FL_00E22A          ;$05B0A5 |
    BRA CODE_05B09F               ;$05B0A9 |
    LDA.W #$AB78                  ;$05B0AB |
    STA.W Obj_DrawCallback,Y      ;$05B0AE |
    LDA.W #$9AEA                  ;$05B0B1 |
    LDX.W #$00C5                  ;$05B0B4 |
    JSL.L SetObjSpriteMap          ;$05B0B7 |
    JSL.L CODE_FL_00E1BF          ;$05B0BB |
    JSL.L CODE_FL_00E465          ;$05B0BF |
    LDA.W #$0211                  ;$05B0C3 |
    JSL.L CODE_FL_00E169          ;$05B0C6 |
    JML.L DestroyUsedObject       ;$05B0CA |

CODE_FN_05B0CE:
    LDA.W Obj_VAR0,Y              ;$05B0CE |
    TAY                           ;$05B0D1 |
    LDX.B $39                     ;$05B0D2 |
    JSL.L CODE_FL_059BB4          ;$05B0D4 |
    LDY.B $39                     ;$05B0D8 |
    LDX.W #$0800                  ;$05B0DA |
    JSL.L CODE_FL_059CC6          ;$05B0DD |
    STA.W Obj_XSpeed,Y            ;$05B0E1 |
    TXA                           ;$05B0E4 |
    STA.W Obj_YSpeed,Y            ;$05B0E5 |
    RTS                           ;$05B0E8 |
    LDX.W Obj_VAR0,Y              ;$05B0E9 |
    LDA.W Obj_Category,X          ;$05B0EC |
    BMI CODE_05B0F6               ;$05B0EF |
    LDA.W Obj_VAR2,X              ;$05B0F1 |
    BPL CODE_05B0FB               ;$05B0F4 |

CODE_05B0F6:
    TYX                           ;$05B0F6 |
    JML.L DestroyObject_L         ;$05B0F7 |

CODE_05B0FB:
    LDA.W Obj_XPositionMirror,X   ;$05B0FB |
    SEC                           ;$05B0FE |
    SBC.W Obj_XPositionMirror,Y   ;$05B0FF |
    BPL CODE_05B108               ;$05B102 |
    EOR.W #$FFFF                  ;$05B104 |
    INC A                         ;$05B107 |

CODE_05B108:
    CMP.W #$0011                  ;$05B108 |
    BCS CODE_05B153               ;$05B10B |
    LDA.W Obj_YPositionMirror,X   ;$05B10D |
    SEC                           ;$05B110 |
    SBC.W Obj_YPositionMirror,Y   ;$05B111 |
    BPL CODE_05B11A               ;$05B114 |
    EOR.W #$FFFF                  ;$05B116 |
    INC A                         ;$05B119 |

CODE_05B11A:
    CMP.W #$0011                  ;$05B11A |
    BCS CODE_05B153               ;$05B11D |
    LDA.W #$B0AB                  ;$05B11F |
    STA.W Obj_ScriptAddress,Y     ;$05B122 |
    TYX                           ;$05B125 |
    STZ.W Obj_ScriptTimer,X       ;$05B126 |
    LDA.W #$0020                  ;$05B129 |
    JSL.L CallRNG_ModA            ;$05B12C |
    SEC                           ;$05B130 |
    SBC.W #$0010                  ;$05B131 |
    LDX.W Obj_VAR0,Y              ;$05B134 |
    CLC                           ;$05B137 |
    ADC.W Obj_XPositionMirror,X   ;$05B138 |
    STA.W Obj_XPosition,Y         ;$05B13B |
    LDA.W #$0020                  ;$05B13E |
    JSL.L CallRNG_ModA            ;$05B141 |
    SEC                           ;$05B145 |
    SBC.W #$0010                  ;$05B146 |
    LDX.W Obj_VAR0,Y              ;$05B149 |
    CLC                           ;$05B14C |
    ADC.W Obj_YPositionMirror,X   ;$05B14D |
    STA.W Obj_YPosition,Y         ;$05B150 |

CODE_05B153:
    RTL                           ;$05B153 |

CODE_05B154:
    LDX.W Obj_VAR2,Y              ;$05B154 |
    LDA.W Obj_VAR2,X              ;$05B157 |
    TAX                           ;$05B15A |
    LDA.L LOOSE_OP_05AE5D,X       ;$05B15B |
    STA.W Obj_DrawCallback,Y      ;$05B15F |
    JSL.L CODE_FL_05E5D2          ;$05B162 |
    LDA.W Obj_VAR0,Y              ;$05B166 |
    JSL.L CODE_FL_05E604          ;$05B169 |
    LDX.W Obj_VAR2,Y              ;$05B16D |
    LDA.W Obj_VAR2,X              ;$05B170 |
    STA.W Obj_VAR2,Y              ;$05B173 |
    LDA.W Obj_YPosition,Y         ;$05B176 |
    CLC                           ;$05B179 |
    ADC.W #$0010                  ;$05B17A |
    STA.W Obj_YPosition,Y         ;$05B17D |
    JMP.W CODE_JP_05B19F          ;$05B180 |

CODE_05B183:
    JSL.L CODE_FL_05AE54          ;$05B183 |
    JSL.L CODE_FL_05E5D2          ;$05B187 |
    LDA.W Obj_YPosition,Y         ;$05B18B |
    CLC                           ;$05B18E |
    ADC.W #$FFF4                  ;$05B18F |
    STA.W Obj_YPosition,Y         ;$05B192 |
    LDA.W #$0008                  ;$05B195 |
    LDX.W #$0010                  ;$05B198 |
    JSL.L CODE_FL_05E60E          ;$05B19B |

CODE_JP_05B19F:
    LDA.W #$0005                  ;$05B19F |
    JSL.L CallRNG_ModA            ;$05B1A2 |
    CLC                           ;$05B1A6 |
    ADC.W #$0000                  ;$05B1A7 |
    STA.W Obj_Pose,Y              ;$05B1AA |
    LDA.W #$00C0                  ;$05B1AD |
    STA.W Obj_ZLayer,Y            ;$05B1B0 |
    LDA.W #$5DF8                  ;$05B1B3 |
    LDX.W #$00C5                  ;$05B1B6 |
    JSL.L SetObjSpriteMap          ;$05B1B9 |
    JSL.L CODE_FL_00E091          ;$05B1BD |
    JML.L DestroyUsedObject       ;$05B1C1 |

CODE_05B1C5:
    JSL.L CODE_FL_05AE54          ;$05B1C5 |
    JSL.L CODE_FL_05E672          ;$05B1C9 |
    LDA.W #$00C0                  ;$05B1CD |
    STA.W Obj_ZLayer,Y            ;$05B1D0 |
    LDA.W #$5E3A                  ;$05B1D3 |
    LDX.W #$00C5                  ;$05B1D6 |
    JSL.L SetObjSpriteMap          ;$05B1D9 |
    LDA.W #$A87F                  ;$05B1DD |
    STA.W Obj_TickLoopCallback,Y  ;$05B1E0 |
    LDA.W #$B2C0                  ;$05B1E3 |
    LDX.W #$0005                  ;$05B1E6 |
    JSL.L CODE_FL_00E1B7          ;$05B1E9 |

CODE_JP_05B1ED:
    LDA.W #$0108                  ;$05B1ED |
    JSL.L CODE_FL_00E169          ;$05B1F0 |
    LDA.W #$0109                  ;$05B1F4 |
    JSL.L CODE_FL_00E169          ;$05B1F7 |
    LDA.W #$AB78                  ;$05B1FB |
    STA.W Obj_DrawCallback,Y      ;$05B1FE |
    LDA.W #$0104                  ;$05B201 |
    JSL.L CODE_FL_00E169          ;$05B204 |
    JSL.L CODE_FL_05AE54          ;$05B208 |
    LDA.W #$010A                  ;$05B20C |
    JSL.L CODE_FL_00E169          ;$05B20F |
    LDA.W #$010B                  ;$05B213 |
    JSL.L CODE_FL_00E169          ;$05B216 |
    LDA.W #$AB78                  ;$05B21A |
    STA.W Obj_DrawCallback,Y      ;$05B21D |
    LDA.W #$0105                  ;$05B220 |
    JSL.L CODE_FL_00E169          ;$05B223 |
    JSL.L CODE_FL_05AE54          ;$05B227 |
    LDA.W #$010C                  ;$05B22B |
    JSL.L CODE_FL_00E169          ;$05B22E |
    LDA.W #$010D                  ;$05B232 |
    JSL.L CODE_FL_00E169          ;$05B235 |
    LDA.W #$AB78                  ;$05B239 |
    STA.W Obj_DrawCallback,Y      ;$05B23C |
    LDA.W #$0106                  ;$05B23F |
    JSL.L CODE_FL_00E169          ;$05B242 |
    JSL.L CODE_FL_05AE54          ;$05B246 |
    LDA.W #$010E                  ;$05B24A |
    JSL.L CODE_FL_00E169          ;$05B24D |
    LDA.W #$010F                  ;$05B251 |
    JSL.L CODE_FL_00E169          ;$05B254 |
    LDA.W #$AB78                  ;$05B258 |
    STA.W Obj_DrawCallback,Y      ;$05B25B |
    LDA.W #$0107                  ;$05B25E |
    JSL.L CODE_FL_00E169          ;$05B261 |
    JSL.L CODE_FL_05AE54          ;$05B265 |
    LDA.W #$0100                  ;$05B269 |
    JSL.L CODE_FL_00E169          ;$05B26C |
    LDA.W #$0101                  ;$05B270 |
    JSL.L CODE_FL_00E169          ;$05B273 |
    LDA.W #$0102                  ;$05B277 |
    JSL.L CODE_FL_00E169          ;$05B27A |
    LDA.W #$0103                  ;$05B27E |
    JSL.L CODE_FL_00E169          ;$05B281 |
    LDA.W #$0110                  ;$05B285 |
    JSL.L CODE_FL_00E169          ;$05B288 |
    LDA.W #$0111                  ;$05B28C |
    JSL.L CODE_FL_00E169          ;$05B28F |
    LDA.W #$0112                  ;$05B293 |
    JSL.L CODE_FL_00E169          ;$05B296 |
    LDA.W #$0113                  ;$05B29A |
    JSL.L CODE_FL_00E169          ;$05B29D |
    LDA.W #$0114                  ;$05B2A1 |
    JSL.L CODE_FL_00E169          ;$05B2A4 |
    LDA.W #$0115                  ;$05B2A8 |
    JSL.L CODE_FL_00E169          ;$05B2AB |
    LDA.W #$0116                  ;$05B2AF |
    JSL.L CODE_FL_00E169          ;$05B2B2 |
    LDA.W #$0117                  ;$05B2B6 |
    JSL.L CODE_FL_00E169          ;$05B2B9 |
    JMP.W CODE_JP_05B1ED          ;$05B2BD |
    LDX.W Obj_VAR2,Y              ;$05B2C0 |
    LDA.W $7491,X                 ;$05B2C3 |
    CMP.W #$0028                  ;$05B2C6 |
    BEQ CODE_05B2D0               ;$05B2C9 |
    CMP.W #$0030                  ;$05B2CB |
    BNE CODE_05B2D1               ;$05B2CE |

CODE_05B2D0:
    RTL                           ;$05B2D0 |

CODE_05B2D1:
    TYX                           ;$05B2D1 |
    JML.L DestroyObject_L         ;$05B2D2 |

CODE_05B2D6:
    LDA.W #$9AEA                  ;$05B2D6 |
    LDX.W #$00C5                  ;$05B2D9 |
    JSL.L SetObjSpriteMap          ;$05B2DC |
    LDA.W #$00C0                  ;$05B2E0 |
    STA.W Obj_ZLayer,Y            ;$05B2E3 |
    LDA.W #$000E                  ;$05B2E6 |
    STA.W Obj_Pose,Y              ;$05B2E9 |

CODE_JP_05B2EC:
    LDX.W Obj_VAR2,Y              ;$05B2EC |
    LDA.W $7491,X                 ;$05B2EF |
    CMP.W #$0020                  ;$05B2F2 |
    BEQ CODE_05B374               ;$05B2F5 |
    CMP.W #$0022                  ;$05B2F7 |
    BEQ CODE_05B374               ;$05B2FA |
    CMP.W #$002C                  ;$05B2FC |
    BEQ CODE_05B374               ;$05B2FF |
    CMP.W #$0032                  ;$05B301 |
    BEQ CODE_05B374               ;$05B304 |
    CMP.W #$0038                  ;$05B306 |
    BEQ CODE_05B374               ;$05B309 |
    CMP.W #$0026                  ;$05B30B |
    BEQ CODE_05B374               ;$05B30E |
    CMP.W #$003A                  ;$05B310 |
    BEQ CODE_05B374               ;$05B313 |
    LDA.W AbilityTable,X          ;$05B315 |
    CMP.W #$000B                  ;$05B318 |
    BNE CODE_05B374               ;$05B31B |
    LDA.W $36FA,X                 ;$05B31D |
    STA.W Obj_VAR1,Y              ;$05B320 |
    LDA.W $750D,X                 ;$05B323 |
    BMI CODE_05B374               ;$05B326 |
    JSL.L CODE_FL_05E5D2          ;$05B328 |
    LDX.W Obj_VAR2,Y              ;$05B32C |
    LDA.W $750D,X                 ;$05B32F |
    CMP.W #$0000                  ;$05B332 |
    BPL CODE_05B33A               ;$05B335 |
    LDA.W #$0000                  ;$05B337 |

CODE_05B33A:
    CMP.W #$0010                  ;$05B33A |
    BCC CODE_05B342               ;$05B33D |
    LDA.W #$000F                  ;$05B33F |

CODE_05B342:
    XBA                           ;$05B342 |
    ASL A                         ;$05B343 |
    ASL A                         ;$05B344 |
    STA.B WorkRAM_Start           ;$05B345 |
    LDA.W #$4400                  ;$05B347 |
    SEC                           ;$05B34A |
    SBC.B WorkRAM_Start           ;$05B34B |
    LDX.W #$0014                  ;$05B34D |
    JSL.L CODE_FL_059CC6          ;$05B350 |
    LDX.W Obj_VAR1,Y              ;$05B354 |
    BPL CODE_05B35D               ;$05B357 |
    EOR.W #$FFFF                  ;$05B359 |
    INC A                         ;$05B35C |

CODE_05B35D:
    CLC                           ;$05B35D |
    ADC.W Obj_XPosition,Y         ;$05B35E |
    STA.W Obj_XPosition,Y         ;$05B361 |
    LDA.B $06                     ;$05B364 |
    CLC                           ;$05B366 |
    ADC.W Obj_YPosition,Y         ;$05B367 |
    STA.W Obj_YPosition,Y         ;$05B36A |
    JSL.L CODE_FL_00E091          ;$05B36D |
    JMP.W CODE_JP_05B2EC          ;$05B371 |

CODE_05B374:
    TYX                           ;$05B374 |
    JML.L DestroyObject_L         ;$05B375 |

CODE_05B379:
    LDX.W Obj_VAR0,Y              ;$05B379 |
    LDA.L DATA16_05B421,X         ;$05B37C |
    ORA.W Screen_Shake            ;$05B380 |
    STA.W Screen_Shake            ;$05B383 |
    LDA.L DATA16_05B461,X         ;$05B386 |
    STA.W Obj_VAR1,Y              ;$05B38A |
    LDA.W #$B39D                  ;$05B38D |
    LDX.W #$0005                  ;$05B390 |
    JSL.L CODE_FL_00E1B7          ;$05B393 |

CODE_05B397:
    JSL.L CODE_FL_00E091          ;$05B397 |
    BRA CODE_05B397               ;$05B39B |
    LDX.W Obj_VAR0,Y              ;$05B39D |
    LDA.L DATA16_05B441,X         ;$05B3A0 |
    STA.B SNES_WaitForCommand_waitForMessage;$05B3A4 |
    LDA.L DATA16_05B451,X         ;$05B3A6 |
    STA.B $18                     ;$05B3AA |
    LDA.W #$0005                  ;$05B3AC |
    STA.B $16                     ;$05B3AF |
    STA.B $1A                     ;$05B3B1 |
    LDA.L DATA16_05B421,X         ;$05B3B3 |
    AND.W Screen_Shake            ;$05B3B7 |
    BEQ CODE_05B3C2               ;$05B3BA |
    JSR.W (DATA16_05B411,X)       ;$05B3BC |
    BCS CODE_05B3C2               ;$05B3BF |
    RTL                           ;$05B3C1 |

CODE_05B3C2:
    LDA.W Screen_Shake            ;$05B3C2 |
    AND.L DATA16_05B431,X         ;$05B3C5 |
    STA.W Screen_Shake            ;$05B3C9 |
    STZ.W $305B                   ;$05B3CC |
    STZ.W $305D                   ;$05B3CF |
    LDX.B $39                     ;$05B3D2 |
    JML.L DestroyObject_L         ;$05B3D4 |
    LDA.W Obj_VAR1,Y              ;$05B3D8 |
    DEC A                         ;$05B3DB |
    BPL CODE_05B3EB               ;$05B3DC |
    SEC                           ;$05B3DE |
    RTS                           ;$05B3DF |
    LDA.W Obj_VAR1,Y              ;$05B3E0 |
    DEC A                         ;$05B3E3 |
    BPL CODE_05B3EB               ;$05B3E4 |
    LDA.L DATA16_05B461,X         ;$05B3E6 |
    DEC A                         ;$05B3EA |

CODE_05B3EB:
    STA.W Obj_VAR1,Y              ;$05B3EB |
    TAY                           ;$05B3EE |
    LDA.B [SNES_WaitForCommand_waitForMessage],Y;$05B3EF |
    AND.W #$00FF                  ;$05B3F1 |
    CMP.W #$0080                  ;$05B3F4 |
    BCC CODE_05B3FC               ;$05B3F7 |
    ORA.W #$FF00                  ;$05B3F9 |

CODE_05B3FC:
    STA.W $305B                   ;$05B3FC |
    LDA.B [$18],Y                 ;$05B3FF |
    AND.W #$00FF                  ;$05B401 |
    CMP.W #$0080                  ;$05B404 |
    BCC CODE_05B40C               ;$05B407 |
    ORA.W #$FF00                  ;$05B409 |

CODE_05B40C:
    STA.W $305D                   ;$05B40C |
    CLC                           ;$05B40F |
    RTS                           ;$05B410 |

DATA16_05B411:
    dw $B3D8,$B3D8,$B3D8,$B3E0    ;$05B411 |
    dw $B3E0,$B3E0,$B3D8,$B3E0    ;$05B419 |

DATA16_05B421:
    dw $0001,$0002,$0004,$0008    ;$05B421 |
    dw $0010,$0020,$0040,$0080    ;$05B429 |

DATA16_05B431:
    dw $00FE,$00FD,$00FB,$00F7    ;$05B431 |
    dw $00EF,$00DF,$00BF,$007F    ;$05B439 |

DATA16_05B441:
    dw $B471,$B491,$B4AF,$B489    ;$05B441 |
    dw $B491,$B4AF,$B4CF,$B4E7    ;$05B449 |

DATA16_05B451:
    dw $B47D,$B4A0,$B4BF,$B48D    ;$05B451 |
    dw $B4A0,$B4BF,$B4DB,$B4EB    ;$05B459 |

DATA16_05B461:
    dw $000C,$000F,$0010,$0004    ;$05B461 |
    dw $000F,$0010,$000C,$0004    ;$05B469 |
    dw $0000,$0000,$0000,$0000    ;$05B471 |
    dw $0000,$0000,$0300,$FD00    ;$05B479 |
    dw $0300,$FD00,$0300,$FD00    ;$05B481 |
    dw $0000,$0000,$0200,$FE00    ;$05B489 |
    dw $FD00,$FDFA,$FDFF,$FEFB    ;$05B491 |
    dw $FF01,$FEFC,$0000,$FE00    ;$05B499 |
    dw $0300,$FF01,$FFFF,$0301    ;$05B4A1 |
    dw $FE00,$0401,$FC00,$0400    ;$05B4A9 |
    dw $FAFF,$0600,$F6FE,$02FC    ;$05B4B1 |
    dw $F8FD,$00FC,$0000,$FC00    ;$05B4B9 |
    dw $0601,$FE02,$FEFE,$0602    ;$05B4C1 |
    dw $FC01,$0802,$F800,$0000    ;$05B4C9 |
    dw $0000,$0000,$0000,$0000    ;$05B4D1 |
    dw $0000,$0100,$FF00,$0100    ;$05B4D9 |
    dw $FF00,$0100,$FF00,$0000    ;$05B4E1 |
    dw $0000,$0100,$FF00          ;$05B4E9 |

DATA16_05B4EF:
    dw $DE9C,$A932,$B574,$1485    ;$05B4EF |
    dw $05A9,$8500,$A916,$9E1A    ;$05B4F7 |
    dw $00A2,$2200,$8C92,$A900    ;$05B4FF |
    dw $0413,$07A2,$2200,$9DE9    ;$05B507 |
    dw $A905,$0003,$5122,$059E    ;$05B50F |
    dw $00A9,$A200,$0000,$1FA0    ;$05B517 |
    dw $2200,$9D24,$B905,$6D56    ;$05B51F |
    dw $B948,$6986,$B9AA,$6A00    ;$05B527 |
    dw $68A8,$6922,$059E,$39A4    ;$05B52F |
    dw $9122,$00E0,$56B9,$186D    ;$05B537 |
    dw $D079,$996D,$6D56,$DEBB    ;$05B53F |
    dw $6EC4,$D910,$07A2,$2200    ;$05B547 |
    dw $9E62,$2200,$9E5C,$A905    ;$05B54F |
    dw $0013,$1822,$059E,$FFA9    ;$05B557 |
    dw $8DFF,$32DE,$00A9,$A200    ;$05B55F |
    dw $0000,$00A0,$2200,$9D24    ;$05B567 |
    dw $5C05,$E6B2,$0700,$2601    ;$05B56F |
    dw $74F0                      ;$05B577 |
    db $7F                        ;$05B579 |

CODE_05B57A:
    LDA.W Obj_XPosition,Y         ;$05B57A |
    BMI CODE_05B584               ;$05B57D |
    LDA.W Obj_YPosition,Y         ;$05B57F |
    BPL CODE_05B588               ;$05B582 |

CODE_05B584:
    JML.L DestroyUsedObject       ;$05B584 |


CODE_05B588:
    STZ.W HDMA_Source_Index       ;$05B588 |
    LDA.W #$B574                  ;$05B58B |
    STA.B SNES_WaitForCommand_waitForMessage;$05B58E |
    LDA.W #$0005                  ;$05B590 |
    STA.B $16                     ;$05B593 |
    LDA.W #$9E1A                  ;$05B595 |
    LDX.W #$0000                  ;$05B598 |
    JSL.L SA1_ExecuteSNES         ;$05B59B |
    LDA.W #$0037                  ;$05B59F |
    JSL.L CODE_FL_059D9A          ;$05B5A2 |
    LDA.W #$001F                  ;$05B5A6 |
    LDX.W #$001F                  ;$05B5A9 |
    LDY.W #$001F                  ;$05B5AC |
    JSL.L CODE_FL_059D24          ;$05B5AF |

CODE_05B5B3:
    LDA.W Obj_VAR0,Y              ;$05B5B3 |
    PHA                           ;$05B5B6 |
    LDA.W Obj_XPosition,Y         ;$05B5B7 |
    TAX                           ;$05B5BA |
    LDA.W Obj_YPosition,Y         ;$05B5BB |
    TAY                           ;$05B5BE |
    PLA                           ;$05B5BF |
    JSL.L CODE_FL_059F10          ;$05B5C0 |
    LDY.B $39                     ;$05B5C4 |
    JSL.L CODE_FL_00E091          ;$05B5C6 |
    LDA.W Obj_VAR0,Y              ;$05B5CA |
    CLC                           ;$05B5CD |
    ADC.W Obj_VAR1,Y              ;$05B5CE |
    STA.W Obj_VAR0,Y              ;$05B5D1 |
    CMP.W Obj_VAR3,Y              ;$05B5D4 |
    BCC CODE_05B5B3               ;$05B5D7 |
    LDX.W #$0007                  ;$05B5D9 |
    JSL.L DisableHDMAChannel      ;$05B5DC |
    JSL.L CODE_FL_059DC1          ;$05B5E0 |
    LDA.W #$FFFF                  ;$05B5E4 |
    STA.W HDMA_Source_Index       ;$05B5E7 |
    JML.L DestroyUsedObject       ;$05B5EA |

CODE_05B5EE:
    TXY                           ;$05B5EE |
    LDA.W Obj_VAR3,Y              ;$05B5EF |
    JSL.L CODE_FL_00E17F          ;$05B5F2 |

CODE_05B5F6:
    LDA.W Obj_VAR0,Y              ;$05B5F6 |
    AND.W #$FF00                  ;$05B5F9 |
    BPL CODE_05B601               ;$05B5FC |
    ORA.W #$00FF                  ;$05B5FE |

CODE_05B601:
    XBA                           ;$05B601 |
    JSL.L CODE_FL_00CE7B          ;$05B602 |
    LDY.B $39                     ;$05B606 |
    LDA.W Obj_VAR0,Y              ;$05B608 |
    AND.W #$00FF                  ;$05B60B |
    JSL.L CODE_FL_00E17F          ;$05B60E |
    TYX                           ;$05B612 |
    DEC.W Obj_VAR1,X              ;$05B613 |
    BPL CODE_05B5F6               ;$05B616 |
    JML.L DestroyUsedObject       ;$05B618 |

CODE_05B61C:
    JSL.L CODE_FL_00E091          ;$05B61C |
    LDA.W Obj_VAR0,Y              ;$05B620 |
    JSL.L PlaySFX                 ;$05B623 |
    JML.L DestroyUsedObject       ;$05B627 |

CODE_05B62B:
    JSL.L CODE_FL_05E5D2          ;$05B62B |
    LDA.W Obj_VAR1,X              ;$05B62F |
    EOR.W #$8000                  ;$05B632 |
    STA.W Obj_VAR1,Y              ;$05B635 |
    LDA.W Obj_ZLayer,X            ;$05B638 |
    INC A                         ;$05B63B |
    STA.W Obj_ZLayer,Y            ;$05B63C |
    LDA.W #$0008                  ;$05B63F |
    JSL.L CODE_FL_05E633          ;$05B642 |
    LDA.W #$9AEA                  ;$05B646 |
    LDX.W #$00C5                  ;$05B649 |
    JSL.L SetObjSpriteMap          ;$05B64C |
    LDA.W #$0400                  ;$05B650 |
    STA.W Obj_XSpeed,Y            ;$05B653 |
    LDA.W #$A788                  ;$05B656 |
    STA.W Obj_TickLoopCallback,Y  ;$05B659 |
    LDA.W #$021F                  ;$05B65C |
    JSL.L CODE_FL_00E169          ;$05B65F |
    LDA.W #$0220                  ;$05B663 |
    JSL.L CODE_FL_00E169          ;$05B666 |
    LDA.W #$0221                  ;$05B66A |
    JSL.L CODE_FL_00E169          ;$05B66D |
    JML.L DestroyUsedObject       ;$05B671 |

CODE_05B675:
    JSL.L CODE_FL_05E5D2          ;$05B675 |
    LDA.W Obj_VAR1,X              ;$05B679 |
    EOR.W #$8000                  ;$05B67C |
    STA.W Obj_VAR1,Y              ;$05B67F |
    LDA.W Obj_VAR0,Y              ;$05B682 |
    JSL.L CODE_FL_05E604          ;$05B685 |
    LDA.W #$9AEA                  ;$05B689 |
    LDX.W #$00C5                  ;$05B68C |
    JSL.L SetObjSpriteMap          ;$05B68F |
    LDA.W #$0800                  ;$05B693 |
    STA.W Obj_XSpeed,Y            ;$05B696 |
    LDA.W #$A788                  ;$05B699 |
    STA.W Obj_TickLoopCallback,Y  ;$05B69C |
    LDA.W #$0222                  ;$05B69F |
    JSL.L CODE_FL_00E169          ;$05B6A2 |
    LDA.W #$0223                  ;$05B6A6 |
    JSL.L CODE_FL_00E169          ;$05B6A9 |
    LDA.W #$0224                  ;$05B6AD |
    JSL.L CODE_FL_00E169          ;$05B6B0 |
    JML.L DestroyUsedObject       ;$05B6B4 |

CODE_05B6B8:
    JSL.L CODE_FL_05E5D2          ;$05B6B8 |
    LDA.W Obj_ZLayer,X            ;$05B6BC |
    INC A                         ;$05B6BF |
    STA.W Obj_ZLayer,Y            ;$05B6C0 |
    LDX.W Obj_VAR0,Y              ;$05B6C3 |
    LDA.L DATA16_05B6F3,X         ;$05B6C6 |
    STA.W Obj_Pose,Y              ;$05B6CA |
    LDA.L DATA16_05B70B,X         ;$05B6CD |
    STA.W Obj_XSpeed,Y            ;$05B6D1 |
    LDA.L DATA16_05B723,X         ;$05B6D4 |
    STA.W Obj_YSpeed,Y            ;$05B6D8 |
    LDA.W #$9AEA                  ;$05B6DB |
    LDX.W #$00C5                  ;$05B6DE |
    JSL.L SetObjSpriteMap          ;$05B6E1 |
    LDA.W #CODE_FL_00A6F1                  ;$05B6E5 |
    STA.W Obj_TickLoopCallback,Y  ;$05B6E8 |
    JSL.L CODE_FL_00E0AF          ;$05B6EB |
    JML.L DestroyUsedObject       ;$05B6EF |

DATA16_05B6F3:
    dw $0000,$0000,$0000,$0000    ;$05B6F3 |
    dw $0001,$0001,$0001,$0001    ;$05B6FB |
    dw $0000,$0000,$0000,$0000    ;$05B703 |

DATA16_05B70B:
    dw $0280,$04B3,$04B3,$0280    ;$05B70B |
    dw $FD80,$FB4D,$FB4D,$FD80    ;$05B713 |
    dw $FD00,$FEC0,$0140,$0300    ;$05B71B |

DATA16_05B723:
    dw $FBAB,$FE4A,$01B6,$0455    ;$05B723 |
    dw $FC69,$018A,$FE76,$0397    ;$05B72B |
    dw $0000,$FE40,$FE40,$0000    ;$05B733 |

CODE_05B73B:
    JSL.L CODE_FL_05E5D2          ;$05B73B |
    LDA.W Obj_ZLayer,X            ;$05B73F |
    INC A                         ;$05B742 |
    STA.W Obj_ZLayer,Y            ;$05B743 |
    LDA.W #$9AEA                  ;$05B746 |
    LDX.W #$00C5                  ;$05B749 |
    JSL.L SetObjSpriteMap          ;$05B74C |
    LDA.W #$0200                  ;$05B750 |
    STA.W Obj_XSpeed,Y            ;$05B753 |
    LDA.W #$A788                  ;$05B756 |
    STA.W Obj_TickLoopCallback,Y  ;$05B759 |
    LDA.W #$032A                  ;$05B75C |
    JSL.L CODE_FL_00E169          ;$05B75F |
    LDA.W #$032B                  ;$05B763 |
    JSL.L CODE_FL_00E169          ;$05B766 |
    JML.L DestroyUsedObject       ;$05B76A |

CODE_05B76E:
    LDA.W #$00C0                  ;$05B76E |
    STA.W Obj_ZLayer,Y            ;$05B771 |
    LDA.W #$9AEA                  ;$05B774 |
    LDX.W #$00C5                  ;$05B777 |
    JSL.L SetObjSpriteMap          ;$05B77A |
    LDA.W Obj_VAR0,Y              ;$05B77E |
    AND.W #$0003                  ;$05B781 |
    ASL A                         ;$05B784 |
    TAX                           ;$05B785 |
    JMP.W (PTR16_05B789,X)        ;$05B786 |
PTR16_05B789:
    dw CODE_05B791                ;$05B789 |
    dw CODE_05B791                ;$05B78B |
    dw CODE_JL_05B7A3             ;$05B78D |
    dw CODE_JL_05B7A3             ;$05B78F |

CODE_05B791:
    LDA.W #$010E                  ;$05B791 |
    JSL.L CODE_FL_00E169          ;$05B794 |
    LDA.W #$020F                  ;$05B798 |
    JSL.L CODE_FL_00E169          ;$05B79B |
    JML.L DestroyUsedObject       ;$05B79F |

CODE_JL_05B7A3:
    LDA.W #$020E                  ;$05B7A3 |
    JSL.L CODE_FL_00E169          ;$05B7A6 |
    LDA.W #$030F                  ;$05B7AA |
    JSL.L CODE_FL_00E169          ;$05B7AD |
    JML.L DestroyUsedObject       ;$05B7B1 |

CODE_05B7B5:
    LDA.W #$00C0                  ;$05B7B5 |
    STA.W Obj_ZLayer,Y            ;$05B7B8 |
    LDA.W #$9AEA                  ;$05B7BB |
    LDX.W #$00C5                  ;$05B7BE |
    JSL.L SetObjSpriteMap          ;$05B7C1 |
    LDA.W Obj_VAR0,Y              ;$05B7C5 |
    AND.W #$0003                  ;$05B7C8 |
    ASL A                         ;$05B7CB |
    TAX                           ;$05B7CC |
    JMP.W (PTR16_05B7D0,X)        ;$05B7CD |
PTR16_05B7D0:
    dw CODE_05B7D8                ;$05B7D0 |
    dw CODE_05B7F1                ;$05B7D2 |
    dw CODE_JL_05B811             ;$05B7D4 |
    dw CODE_JL_05B811             ;$05B7D6 |

CODE_05B7D8:
    LDA.W #$0212                  ;$05B7D8 |
    JSL.L CODE_FL_00E169          ;$05B7DB |
    LDA.W #$0118                  ;$05B7DF |
    JSL.L CODE_FL_00E169          ;$05B7E2 |
    LDA.W #$0214                  ;$05B7E6 |
    JSL.L CODE_FL_00E169          ;$05B7E9 |
    JML.L DestroyUsedObject       ;$05B7ED |

CODE_05B7F1:
    LDA.W #$0112                  ;$05B7F1 |
    JSL.L CODE_FL_00E169          ;$05B7F4 |
    LDA.W #$0119                  ;$05B7F8 |
    JSL.L CODE_FL_00E169          ;$05B7FB |
    LDA.W #$0114                  ;$05B7FF |
    JSL.L CODE_FL_00E169          ;$05B802 |
    LDA.W #$0116                  ;$05B806 |
    JSL.L CODE_FL_00E169          ;$05B809 |
    JML.L DestroyUsedObject       ;$05B80D |

CODE_JL_05B811:
    LDA.W #$0112                  ;$05B811 |
    JSL.L CODE_FL_00E169          ;$05B814 |
    LDA.W #$0119                  ;$05B818 |
    JSL.L CODE_FL_00E169          ;$05B81B |
    LDA.W #$0116                  ;$05B81F |
    JSL.L CODE_FL_00E169          ;$05B822 |
    LDA.W #$0111                  ;$05B826 |
    JSL.L CODE_FL_00E169          ;$05B829 |
    LDA.W #$0117                  ;$05B82D |
    JSL.L CODE_FL_00E169          ;$05B830 |
    JML.L DestroyUsedObject       ;$05B834 |

CODE_05B838:
    LDA.W #$00C0                  ;$05B838 |
    STA.W Obj_ZLayer,Y            ;$05B83B |
    LDA.W #$9AEA                  ;$05B83E |
    LDX.W #$00C5                  ;$05B841 |
    JSL.L SetObjSpriteMap          ;$05B844 |
    LDA.W Obj_VAR0,Y              ;$05B848 |
    AND.W #$0003                  ;$05B84B |
    ASL A                         ;$05B84E |
    TAX                           ;$05B84F |
    JMP.W (PTR16_05B853,X)        ;$05B850 |
PTR16_05B853:
    dw CODE_05B85B                ;$05B853 |
    dw CODE_05B85B                ;$05B855 |
    dw CODE_05B87F                ;$05B857 |
    dw CODE_05B87F                ;$05B859 |

CODE_05B85B:
    LDA.W #$0110                  ;$05B85B |
    JSL.L CODE_FL_00E169          ;$05B85E |
    LDA.W #$010C                  ;$05B862 |
    JSL.L CODE_FL_00E169          ;$05B865 |
    JML.L DestroyUsedObject       ;$05B869 |
    LDA.W #$0211                  ;$05B86D |
    JSL.L CODE_FL_00E169          ;$05B870 |
    LDA.W #$020D                  ;$05B874 |
    JSL.L CODE_FL_00E169          ;$05B877 |
    JML.L DestroyUsedObject       ;$05B87B |

CODE_05B87F:
    LDA.W #$0210                  ;$05B87F |
    JSL.L CODE_FL_00E169          ;$05B882 |
    LDA.W #$020D                  ;$05B886 |
    JSL.L CODE_FL_00E169          ;$05B889 |
    LDA.W #$0211                  ;$05B88D |
    JSL.L CODE_FL_00E169          ;$05B890 |
    LDA.W #$020D                  ;$05B894 |
    JSL.L CODE_FL_00E169          ;$05B897 |
    LDA.W #$0119                  ;$05B89B |
    JSL.L CODE_FL_00E169          ;$05B89E |
    JML.L DestroyUsedObject       ;$05B8A2 |

CODE_05B8A6:
    LDA.W #$0008                  ;$05B8A6 |
    JSL.L CallRNG_ModA            ;$05B8A9 |
    AND.W #$0001                  ;$05B8AD |
    LDY.B $39                     ;$05B8B0 |
    STA.W Obj_Pose,Y              ;$05B8B2 |
    JSL.L CODE_FL_05E5D2          ;$05B8B5 |
    LDA.W #$00C0                  ;$05B8B9 |
    STA.W Obj_ZLayer,Y            ;$05B8BC |
    LDA.W #$9AEA                  ;$05B8BF |
    LDX.W #$00C5                  ;$05B8C2 |
    JSL.L SetObjSpriteMap          ;$05B8C5 |
    LDA.W #CODE_FL_00A6F1                  ;$05B8C9 |
    STA.W Obj_TickLoopCallback,Y  ;$05B8CC |
    LDA.W #$0008                  ;$05B8CF |
    JSL.L CallRNG_ModA            ;$05B8D2 |
    ASL A                         ;$05B8D6 |
    TAX                           ;$05B8D7 |
    JMP.W (PTR16_05B8DB,X)        ;$05B8D8 |
PTR16_05B8DB:
    dw CODE_05B8EB                ;$05B8DB |
    dw CODE_05B916                ;$05B8DD |
    dw CODE_05B941                ;$05B8DF |
    dw CODE_05B96C                ;$05B8E1 |
    dw CODE_05B997                ;$05B8E3 |
    dw CODE_05B9C2                ;$05B8E5 |
    dw CODE_05B9ED                ;$05B8E7 |
    dw CODE_05BA18                ;$05B8E9 |

CODE_05B8EB:
    LDA.W #$0000                  ;$05B8EB |
    LDX.W #$FD00                  ;$05B8EE |
    LDY.W #$0003                  ;$05B8F1 |
    JSL.L CODE_FL_00E582          ;$05B8F4 |
    LDA.W #$0000                  ;$05B8F8 |
    LDX.W #$FE00                  ;$05B8FB |
    LDY.W #$0003                  ;$05B8FE |
    JSL.L CODE_FL_00E582          ;$05B901 |
    LDA.W #$0000                  ;$05B905 |
    LDX.W #$0000                  ;$05B908 |
    LDY.W #$0002                  ;$05B90B |
    JSL.L CODE_FL_00E582          ;$05B90E |
    JML.L DestroyUsedObject       ;$05B912 |

CODE_05B916:
    LDA.W #$0200                  ;$05B916 |
    LDX.W #$FE00                  ;$05B919 |
    LDY.W #$0003                  ;$05B91C |
    JSL.L CODE_FL_00E582          ;$05B91F |
    LDA.W #$0180                  ;$05B923 |
    LDX.W #$FE80                  ;$05B926 |
    LDY.W #$0003                  ;$05B929 |
    JSL.L CODE_FL_00E582          ;$05B92C |
    LDA.W #$0000                  ;$05B930 |
    LDX.W #$0000                  ;$05B933 |
    LDY.W #$0002                  ;$05B936 |
    JSL.L CODE_FL_00E582          ;$05B939 |
    JML.L DestroyUsedObject       ;$05B93D |

CODE_05B941:
    LDA.W #$0300                  ;$05B941 |
    LDX.W #$0000                  ;$05B944 |
    LDY.W #$0003                  ;$05B947 |
    JSL.L CODE_FL_00E582          ;$05B94A |
    LDA.W #$0200                  ;$05B94E |
    LDX.W #$0000                  ;$05B951 |
    LDY.W #$0003                  ;$05B954 |
    JSL.L CODE_FL_00E582          ;$05B957 |
    LDA.W #$0000                  ;$05B95B |
    LDX.W #$0000                  ;$05B95E |
    LDY.W #$0002                  ;$05B961 |
    JSL.L CODE_FL_00E582          ;$05B964 |
    JML.L DestroyUsedObject       ;$05B968 |

CODE_05B96C:
    LDA.W #$0200                  ;$05B96C |
    LDX.W #$0200                  ;$05B96F |
    LDY.W #$0003                  ;$05B972 |
    JSL.L CODE_FL_00E582          ;$05B975 |
    LDA.W #$0180                  ;$05B979 |
    LDX.W #$0180                  ;$05B97C |
    LDY.W #$0003                  ;$05B97F |
    JSL.L CODE_FL_00E582          ;$05B982 |
    LDA.W #$0000                  ;$05B986 |
    LDX.W #$0000                  ;$05B989 |
    LDY.W #$0002                  ;$05B98C |
    JSL.L CODE_FL_00E582          ;$05B98F |
    JML.L DestroyUsedObject       ;$05B993 |

CODE_05B997:
    LDA.W #$0000                  ;$05B997 |
    LDX.W #$0300                  ;$05B99A |
    LDY.W #$0003                  ;$05B99D |
    JSL.L CODE_FL_00E582          ;$05B9A0 |
    LDA.W #$0000                  ;$05B9A4 |
    LDX.W #$0200                  ;$05B9A7 |
    LDY.W #$0003                  ;$05B9AA |
    JSL.L CODE_FL_00E582          ;$05B9AD |
    LDA.W #$0000                  ;$05B9B1 |
    LDX.W #$0000                  ;$05B9B4 |
    LDY.W #$0002                  ;$05B9B7 |
    JSL.L CODE_FL_00E582          ;$05B9BA |
    JML.L DestroyUsedObject       ;$05B9BE |

CODE_05B9C2:
    LDA.W #$FE00                  ;$05B9C2 |
    LDX.W #$0200                  ;$05B9C5 |
    LDY.W #$0003                  ;$05B9C8 |
    JSL.L CODE_FL_00E582          ;$05B9CB |
    LDA.W #$FE80                  ;$05B9CF |
    LDX.W #$0180                  ;$05B9D2 |
    LDY.W #$0003                  ;$05B9D5 |
    JSL.L CODE_FL_00E582          ;$05B9D8 |
    LDA.W #$0000                  ;$05B9DC |
    LDX.W #$0000                  ;$05B9DF |
    LDY.W #$0002                  ;$05B9E2 |
    JSL.L CODE_FL_00E582          ;$05B9E5 |
    JML.L DestroyUsedObject       ;$05B9E9 |

CODE_05B9ED:
    LDA.W #$FD00                  ;$05B9ED |
    LDX.W #$0000                  ;$05B9F0 |
    LDY.W #$0003                  ;$05B9F3 |
    JSL.L CODE_FL_00E582          ;$05B9F6 |
    LDA.W #$FE00                  ;$05B9FA |
    LDX.W #$0000                  ;$05B9FD |
    LDY.W #$0003                  ;$05BA00 |
    JSL.L CODE_FL_00E582          ;$05BA03 |
    LDA.W #$0000                  ;$05BA07 |
    LDX.W #$0000                  ;$05BA0A |
    LDY.W #$0002                  ;$05BA0D |
    JSL.L CODE_FL_00E582          ;$05BA10 |
    JML.L DestroyUsedObject       ;$05BA14 |

CODE_05BA18:
    LDA.W #$FE00                  ;$05BA18 |
    LDX.W #$FE00                  ;$05BA1B |
    LDY.W #$0003                  ;$05BA1E |
    JSL.L CODE_FL_00E582          ;$05BA21 |
    LDA.W #$FE80                  ;$05BA25 |
    LDX.W #$FE80                  ;$05BA28 |
    LDY.W #$0003                  ;$05BA2B |
    JSL.L CODE_FL_00E582          ;$05BA2E |
    LDA.W #$0000                  ;$05BA32 |
    LDX.W #$0000                  ;$05BA35 |
    LDY.W #$0002                  ;$05BA38 |
    JSL.L CODE_FL_00E582          ;$05BA3B |
    JML.L DestroyUsedObject       ;$05BA3F |

CODE_05BA43:
    LDA.W #$00C0                  ;$05BA43 |
    STA.W Obj_ZLayer,Y            ;$05BA46 |
    LDA.W #$9AEA                  ;$05BA49 |
    LDX.W #$00C5                  ;$05BA4C |
    JSL.L SetObjSpriteMap          ;$05BA4F |
    LDA.W #$0210                  ;$05BA53 |
    JSL.L CODE_FL_00E169          ;$05BA56 |
    JML.L DestroyUsedObject       ;$05BA5A |

CODE_05BA5E:
    LDA.W Obj_VAR0,Y              ;$05BA5E |
    AND.W #$00FF                  ;$05BA61 |
    BEQ CODE_05BA6A               ;$05BA64 |
    JSL.L CODE_FL_00E17F          ;$05BA66 |

CODE_05BA6A:
    LDA.W Obj_VAR0,Y              ;$05BA6A |
    AND.W #$F000                  ;$05BA6D |
    XBA                           ;$05BA70 |
    LSR A                         ;$05BA71 |
    LSR A                         ;$05BA72 |
    LSR A                         ;$05BA73 |
    CMP.W #$001F                  ;$05BA74 |
    BCC CODE_05BA7C               ;$05BA77 |
    LDA.W #$0000                  ;$05BA79 |

CODE_05BA7C:
    TAX                           ;$05BA7C |
    LDA.L DATA16_05BABA,X         ;$05BA7D |
    STA.W Obj_XSpeed,Y            ;$05BA81 |
    LDA.L DATA16_05BADA,X         ;$05BA84 |
    STA.W Obj_YSpeed,Y            ;$05BA88 |
    LDA.W #$00C0                  ;$05BA8B |
    STA.W Obj_ZLayer,Y            ;$05BA8E |
    LDA.W #$9AEA                  ;$05BA91 |
    LDX.W #$00C5                  ;$05BA94 |
    JSL.L SetObjSpriteMap          ;$05BA97 |
    LDA.W #CODE_FL_00A6F1                  ;$05BA9B |
    STA.W Obj_TickLoopCallback,Y  ;$05BA9E |
    LDA.W #$0222                  ;$05BAA1 |
    JSL.L CODE_FL_00E169          ;$05BAA4 |
    LDA.W #$0223                  ;$05BAA8 |
    JSL.L CODE_FL_00E169          ;$05BAAB |
    LDA.W #$0224                  ;$05BAAF |
    JSL.L CODE_FL_00E169          ;$05BAB2 |
    JML.L DestroyUsedObject       ;$05BAB6 |

DATA16_05BABA:
    dw $0000,$0310,$05A8,$0764    ;$05BABA |
    dw $0800,$0764,$05A8,$0310    ;$05BAC2 |
    dw $0000,$FCF0,$FA58,$F89C    ;$05BACA |
    dw $F800,$F89C,$FA58,$FCF0    ;$05BAD2 |

DATA16_05BADA:
    dw $F800,$F89C,$FA58,$FCF0    ;$05BADA |
    dw $0000,$0310,$05A8,$0764    ;$05BAE2 |
    dw $0800,$0764,$05A8,$0310    ;$05BAEA |
    dw $0000,$FCF0,$FA58,$F89C    ;$05BAF2 |

CODE_05BAFA:
    JSL.L CODE_FL_05E5D2          ;$05BAFA |
    LDA.W Obj_VAR0,Y              ;$05BAFE |
    JSL.L CODE_FL_05E604          ;$05BB01 |
    LDA.W #$00C0                  ;$05BB05 |
    STA.W Obj_ZLayer,Y            ;$05BB08 |
    LDA.W #$9AEA                  ;$05BB0B |
    LDX.W #$00C5                  ;$05BB0E |
    JSL.L SetObjSpriteMap          ;$05BB11 |
    LDA.W #$0222                  ;$05BB15 |
    JSL.L CODE_FL_00E169          ;$05BB18 |
    LDA.W #$0223                  ;$05BB1C |
    JSL.L CODE_FL_00E169          ;$05BB1F |
    LDA.W #$0224                  ;$05BB23 |
    JSL.L CODE_FL_00E169          ;$05BB26 |
    JML.L DestroyUsedObject       ;$05BB2A |

CODE_05BB2E:
    JSL.L CODE_FL_05E5D2          ;$05BB2E |
    LDA.W Obj_VAR0,Y              ;$05BB32 |
    JSL.L CODE_FL_05E645          ;$05BB35 |
    LDA.W #$00C0                  ;$05BB39 |
    STA.W Obj_ZLayer,Y            ;$05BB3C |
    LDA.W #$9AEA                  ;$05BB3F |
    LDX.W #$00C5                  ;$05BB42 |
    JSL.L SetObjSpriteMap          ;$05BB45 |
    LDA.W #$022A                  ;$05BB49 |
    JSL.L CODE_FL_00E169          ;$05BB4C |
    LDA.W #$022B                  ;$05BB50 |
    JSL.L CODE_FL_00E169          ;$05BB53 |
    JML.L DestroyUsedObject       ;$05BB57 |

CODE_05BB5B:
    JSL.L CODE_FL_05E5D2          ;$05BB5B |
    LDA.W Obj_VAR0,Y              ;$05BB5F |
    JSL.L CODE_FL_05E645          ;$05BB62 |
    LDA.W Obj_VAR1,Y              ;$05BB66 |
    BEQ CODE_JP_05BB87            ;$05BB69 |
    LDA.W #$0007                  ;$05BB6B |
    JSL.L CallRNG_ModA            ;$05BB6E |
    ASL A                         ;$05BB72 |
    TAX                           ;$05BB73 |
    LDA.L DATA16_05BBB0,X         ;$05BB74 |
    STA.W Obj_YSpeed,Y            ;$05BB78 |
    LDA.W #$0600                  ;$05BB7B |
    STA.W Obj_XSpeed,Y            ;$05BB7E |
    LDA.W #$A788                  ;$05BB81 |
    STA.W Obj_TickLoopCallback,Y  ;$05BB84 |

CODE_JP_05BB87:
    LDA.W #$00C0                  ;$05BB87 |
    STA.W Obj_ZLayer,Y            ;$05BB8A |
    LDA.W #$9AEA                  ;$05BB8D |
    LDX.W #$00C5                  ;$05BB90 |
    JSL.L SetObjSpriteMap          ;$05BB93 |
    LDA.W #$0226                  ;$05BB97 |
    JSL.L CODE_FL_00E169          ;$05BB9A |
    LDA.W #$022A                  ;$05BB9E |
    JSL.L CODE_FL_00E169          ;$05BBA1 |
    LDA.W #$022B                  ;$05BBA5 |
    JSL.L CODE_FL_00E169          ;$05BBA8 |
    JML.L DestroyUsedObject       ;$05BBAC |

DATA16_05BBB0:
    dw $0180,$0100,$0080,$0000    ;$05BBB0 |
    dw $FF80,$FF00,$FE80          ;$05BBB8 |

CODE_05BBBE:
    JSL.L CODE_FL_05E5D2          ;$05BBBE |
    LDA.L DATA16_038081,X         ;$05BBC2 |
    STA.W Obj_DrawCallback,Y      ;$05BBC6 |
    LDA.W Obj_VAR0,Y              ;$05BBC9 |
    JSL.L CODE_FL_05E645          ;$05BBCC |
    LDA.W Obj_VAR1,Y              ;$05BBD0 |
    BEQ CODE_05BBF1               ;$05BBD3 |
    LDA.W #$0007                  ;$05BBD5 |
    JSL.L CallRNG_ModA            ;$05BBD8 |
    ASL A                         ;$05BBDC |
    TAX                           ;$05BBDD |
    LDA.L DATA16_05BBB0,X         ;$05BBDE |
    STA.W Obj_YSpeed,Y            ;$05BBE2 |
    LDA.W #$0600                  ;$05BBE5 |
    STA.W Obj_XSpeed,Y            ;$05BBE8 |
    LDA.W #$A788                  ;$05BBEB |
    STA.W Obj_TickLoopCallback,Y  ;$05BBEE |

CODE_05BBF1:
    LDA.W #$5D0C                  ;$05BBF1 |
    LDX.W #$00C5                  ;$05BBF4 |
    JSL.L SetObjSpriteMap          ;$05BBF7 |
    LDA.W #$00C0                  ;$05BBFB |
    STA.W Obj_ZLayer,Y            ;$05BBFE |
    LDA.W #$0200                  ;$05BC01 |
    JSL.L CODE_FL_00E22A          ;$05BC04 |
    LDA.W #$0204                  ;$05BC08 |
    JSL.L CODE_FL_00E22A          ;$05BC0B |
    LDA.W #$0202                  ;$05BC0F |
    JSL.L CODE_FL_00E22A          ;$05BC12 |
    JML.L DestroyUsedObject       ;$05BC16 |

CODE_05BC1A:
    JSL.L CODE_FL_05E5D2          ;$05BC1A |
    LDA.W #$A788                  ;$05BC1E |
    STA.W Obj_TickLoopCallback,Y  ;$05BC21 |
    LDA.W #$00C0                  ;$05BC24 |
    STA.W Obj_ZLayer,Y            ;$05BC27 |
    LDA.W #$9AEA                  ;$05BC2A |
    LDX.W #$00C5                  ;$05BC2D |
    JSL.L SetObjSpriteMap          ;$05BC30 |
    LDA.W #$0100                  ;$05BC34 |
    STA.W Obj_XSpeed,Y            ;$05BC37 |
    LDA.W #$032A                  ;$05BC3A |
    JSL.L CODE_FL_00E169          ;$05BC3D |
    LDA.W #$022B                  ;$05BC41 |
    JSL.L CODE_FL_00E169          ;$05BC44 |
    JML.L DestroyUsedObject       ;$05BC48 |

CODE_05BC4C:
    LDA.W #$0009                  ;$05BC4C |
    JSL.L CallRNG_ModA            ;$05BC4F |
    ASL A                         ;$05BC53 |
    TAX                           ;$05BC54 |
    LDA.L DATA16_05BCAF,X         ;$05BC55 |
    STA.W Obj_YSpeed,Y            ;$05BC59 |
    LDA.W #$0007                  ;$05BC5C |
    JSL.L CallRNG_ModA            ;$05BC5F |
    ASL A                         ;$05BC63 |
    TAX                           ;$05BC64 |
    LDA.L DATA16_05BCA1,X         ;$05BC65 |
    STA.W Obj_XSpeed,Y            ;$05BC69 |
    LDA.W Obj_VAR0,Y              ;$05BC6C |
    BEQ CODE_05BC75               ;$05BC6F |
    JSL.L CODE_FL_00E17F          ;$05BC71 |

CODE_05BC75:
    LDA.W #$0003                  ;$05BC75 |
    JSL.L CallRNG_ModA            ;$05BC78 |
    CLC                           ;$05BC7C |
    ADC.W #$0034                  ;$05BC7D |
    STA.W Obj_Pose,Y              ;$05BC80 |
    LDA.W #$00C0                  ;$05BC83 |
    STA.W Obj_ZLayer,Y            ;$05BC86 |
    LDA.W #$9AEA                  ;$05BC89 |
    LDX.W #$00C5                  ;$05BC8C |
    JSL.L SetObjSpriteMap          ;$05BC8F |
    LDA.W #$A788                  ;$05BC93 |
    STA.W Obj_TickLoopCallback,Y  ;$05BC96 |
    JSL.L CODE_FL_00E0EB          ;$05BC99 |
    JML.L DestroyUsedObject       ;$05BC9D |

DATA16_05BCA1:
    dw $0000,$0080,$0100,$0180    ;$05BCA1 |
    dw $0200,$0280,$0300          ;$05BCA9 |

DATA16_05BCAF:
    dw $F800,$F780,$F700,$F680    ;$05BCAF |
    dw $F600,$F580,$F500,$F480    ;$05BCB7 |
    dw $F400                      ;$05BCBF |

CODE_05BCC1:
    LDA.W #$BCED                  ;$05BCC1 |
    LDX.W #$0005                  ;$05BCC4 |
    JSL.L CODE_FL_00E1B7          ;$05BCC7 |
    LDA.W #$0003                  ;$05BCCB |
    STA.W Obj_VAR8,Y              ;$05BCCE |

CODE_JP_05BCD1:
    JSL.L CODE_FL_05E5D2          ;$05BCD1 |
    LDX.W #$0034                  ;$05BCD5 |
    JSL.L CODE_FL_009AEB          ;$05BCD8 |
    JSL.L CODE_FL_00E103          ;$05BCDC |
    TYX                           ;$05BCE0 |
    DEC.W Obj_VAR8,X              ;$05BCE1 |
    BEQ CODE_05BCE9               ;$05BCE4 |
    JMP.W CODE_JP_05BCD1          ;$05BCE6 |

CODE_05BCE9:
    JML.L DestroyUsedObject       ;$05BCE9 |
    LDX.W Obj_VAR2,Y              ;$05BCED |
    LDA.W $36C6,X                 ;$05BCF0 |
    BEQ CODE_05BCF6               ;$05BCF3 |
    RTL                           ;$05BCF5 |

CODE_05BCF6:
    TYX                           ;$05BCF6 |
    JML.L DestroyObject_L         ;$05BCF7 |

CODE_05BCFB:
    JSL.L CODE_FL_05E5D2          ;$05BCFB |
    LDA.W #$000C                  ;$05BCFF |
    LDX.W #$000C                  ;$05BD02 |
    JSL.L CODE_FL_05E60E          ;$05BD05 |
    LDA.W #$BDBD                  ;$05BD09 |
    LDX.W #$0005                  ;$05BD0C |
    JSL.L CODE_FL_00E1B7          ;$05BD0F |
    LDA.W #$00C0                  ;$05BD13 |
    STA.W Obj_ZLayer,Y            ;$05BD16 |
    LDA.W #$9AEA                  ;$05BD19 |
    LDX.W #$00C5                  ;$05BD1C |
    JSL.L SetObjSpriteMap          ;$05BD1F |
    LDA.W #$AB84                  ;$05BD23 |
    STA.W Obj_DrawCallback,Y      ;$05BD26 |
    LDA.W #$A788                  ;$05BD29 |
    STA.W Obj_TickLoopCallback,Y  ;$05BD2C |
    LDA.W #$FE80                  ;$05BD2F |
    STA.W Obj_YSpeed,Y            ;$05BD32 |

CODE_JL_05BD35:
    LDA.W #$002C                  ;$05BD35 |
    STA.W Obj_Pose,Y              ;$05BD38 |
    LDA.W #$0100                  ;$05BD3B |
    LDX.W #$0002                  ;$05BD3E |
    JSL.L CODE_FL_00E557          ;$05BD41 |
    LDA.W #$0080                  ;$05BD45 |
    LDX.W #$0002                  ;$05BD48 |
    JSL.L CODE_FL_00E557          ;$05BD4B |
    LDA.W #$FF00                  ;$05BD4F |
    LDX.W #$0002                  ;$05BD52 |
    JSL.L CODE_FL_00E557          ;$05BD55 |
    LDA.W #$FF80                  ;$05BD59 |
    LDX.W #$0002                  ;$05BD5C |
    JSL.L CODE_FL_00E557          ;$05BD5F |
    LDA.W #$FE00                  ;$05BD63 |
    LDX.W #$0001                  ;$05BD66 |
    JSL.L CODE_FL_00E557          ;$05BD69 |
    LDA.W #$0200                  ;$05BD6D |
    LDX.W #$0001                  ;$05BD70 |
    JSL.L CODE_FL_00E557          ;$05BD73 |
    LDA.W #$002D                  ;$05BD77 |
    STA.W Obj_Pose,Y              ;$05BD7A |
    LDA.W #$0100                  ;$05BD7D |
    LDX.W #$0002                  ;$05BD80 |
    JSL.L CODE_FL_00E557          ;$05BD83 |
    LDA.W #$0080                  ;$05BD87 |
    LDX.W #$0002                  ;$05BD8A |
    JSL.L CODE_FL_00E557          ;$05BD8D |
    LDA.W #$FF00                  ;$05BD91 |
    LDX.W #$0002                  ;$05BD94 |
    JSL.L CODE_FL_00E557          ;$05BD97 |
    LDA.W #$FF80                  ;$05BD9B |
    LDX.W #$0002                  ;$05BD9E |
    JSL.L CODE_FL_00E557          ;$05BDA1 |
    LDA.W #$FE00                  ;$05BDA5 |
    LDX.W #$0001                  ;$05BDA8 |
    JSL.L CODE_FL_00E557          ;$05BDAB |
    LDA.W #$0200                  ;$05BDAF |
    LDX.W #$0001                  ;$05BDB2 |
    JSL.L CODE_FL_00E557          ;$05BDB5 |
    JML.L CODE_JL_05BD35          ;$05BDB9 |
    JSL.L CODE_FL_01DA73          ;$05BDBD |
    BEQ CODE_05BDC4               ;$05BDC1 |
    RTL                           ;$05BDC3 |

CODE_05BDC4:
    LDX.B $39                     ;$05BDC4 |
    JML.L DestroyObject_L         ;$05BDC6 |

CODE_05BDCA:
    JSL.L CODE_FL_05E5D2          ;$05BDCA |
    LDA.W Obj_VAR3,Y              ;$05BDCE |
    JSL.L CODE_FL_05E645          ;$05BDD1 |
    LDA.W Obj_VAR0,Y              ;$05BDD5 |
    JSL.L CODE_FL_05E604          ;$05BDD8 |
    LDA.W #$00C0                  ;$05BDDC |
    STA.W Obj_ZLayer,Y            ;$05BDDF |
    LDA.W #$9BB2                  ;$05BDE2 |
    LDX.W #$00C5                  ;$05BDE5 |
    JSL.L SetObjSpriteMap          ;$05BDE8 |
    LDA.W #$A788                  ;$05BDEC |
    STA.W Obj_TickLoopCallback,Y  ;$05BDEF |
    LDA.W Obj_VAR1,Y              ;$05BDF2 |
    BPL CODE_05BE2C               ;$05BDF5 |
    LDA.W #$0101                  ;$05BDF7 |
    JSL.L CODE_FL_00E169          ;$05BDFA |
    LDA.W #$0103                  ;$05BDFE |
    JSL.L CODE_FL_00E169          ;$05BE01 |
    LDA.W #$0105                  ;$05BE05 |
    JSL.L CODE_FL_00E169          ;$05BE08 |
    LDA.W #$0107                  ;$05BE0C |
    JSL.L CODE_FL_00E169          ;$05BE0F |
    LDA.W #$0109                  ;$05BE13 |
    JSL.L CODE_FL_00E169          ;$05BE16 |
    LDA.W #$010B                  ;$05BE1A |
    JSL.L CODE_FL_00E169          ;$05BE1D |
    LDA.W #$020D                  ;$05BE21 |
    JSL.L CODE_FL_00E169          ;$05BE24 |
    JML.L DestroyUsedObject       ;$05BE28 |

CODE_05BE2C:
    LDA.W #$0100                  ;$05BE2C |
    JSL.L CODE_FL_00E169          ;$05BE2F |
    LDA.W #$0102                  ;$05BE33 |
    JSL.L CODE_FL_00E169          ;$05BE36 |
    LDA.W #$0104                  ;$05BE3A |
    JSL.L CODE_FL_00E169          ;$05BE3D |
    LDA.W #$0106                  ;$05BE41 |
    JSL.L CODE_FL_00E169          ;$05BE44 |
    LDA.W #$0108                  ;$05BE48 |
    JSL.L CODE_FL_00E169          ;$05BE4B |
    LDA.W #$010A                  ;$05BE4F |
    JSL.L CODE_FL_00E169          ;$05BE52 |
    LDA.W #$020C                  ;$05BE56 |
    JSL.L CODE_FL_00E169          ;$05BE59 |
    JML.L DestroyUsedObject       ;$05BE5D |

CODE_05BE61:
    JSL.L CODE_FL_05E5D2          ;$05BE61 |
    LDA.W #$0012                  ;$05BE65 |
    LDX.W #$0012                  ;$05BE68 |
    JSL.L CODE_FL_05E60E          ;$05BE6B |
    LDA.W #$0004                  ;$05BE6F |
    JSL.L CallRNG_ModA            ;$05BE72 |
    ASL A                         ;$05BE76 |
    TAX                           ;$05BE77 |
    LDA.L DATA16_05BE9D,X         ;$05BE78 |
    STA.W Obj_Pose,Y              ;$05BE7C |
    LDA.W #$A788                  ;$05BE7F |
    STA.W Obj_TickLoopCallback,Y  ;$05BE82 |
    LDA.W #$00C0                  ;$05BE85 |
    STA.W Obj_ZLayer,Y            ;$05BE88 |
    LDA.W #$9BB2                  ;$05BE8B |
    LDX.W #$00C5                  ;$05BE8E |
    JSL.L SetObjSpriteMap          ;$05BE91 |
    JSL.L CODE_FL_00E09D          ;$05BE95 |
    JML.L DestroyUsedObject       ;$05BE99 |

DATA16_05BE9D:
    dw $000E,$000F,$0010,$0011    ;$05BE9D |

DATA16_05BEA5:
    dw $0C80                      ;$05BEA5 |

DATA16_05BEA7:
    dw $0018,$0020                ;$05BEA7 |

DATA16_05BEAB:
    dw $000C,$0010                ;$05BEAB |

DATA16_05BEAF:
    dw $0010,$0014                ;$05BEAF |
    JSL.L CODE_FL_05E5D2          ;$05BEB3 |
    LDA.W Obj_VAR0,Y              ;$05BEB7 |
    LSR A                         ;$05BEBA |
    PHP                           ;$05BEBB |
    ASL A                         ;$05BEBC |
    TAX                           ;$05BEBD |
    LDA.L DATA16_05BEAB,X         ;$05BEBE |
    STA.B WorkRAM_Start           ;$05BEC2 |
    LDA.L DATA16_05BEAF,X         ;$05BEC4 |
    STA.B CompressedDataAddr      ;$05BEC8 |
    LDA.L DATA16_05BEA7,X         ;$05BECA |
    JSL.L CallRNG_ModA            ;$05BECE |
    SEC                           ;$05BED2 |
    SBC.B WorkRAM_Start           ;$05BED3 |
    CLC                           ;$05BED5 |
    ADC.W Obj_XPosition,Y         ;$05BED6 |
    STA.W Obj_XPosition,Y         ;$05BED9 |
    LDA.W Obj_YPosition,Y         ;$05BEDC |
    CLC                           ;$05BEDF |
    ADC.B CompressedDataAddr      ;$05BEE0 |
    STA.W Obj_YPosition,Y         ;$05BEE2 |
    LDA.W #$00C0                  ;$05BEE5 |
    STA.W Obj_ZLayer,Y            ;$05BEE8 |
    LDA.W #$9AEA                  ;$05BEEB |
    LDX.W #$00C5                  ;$05BEEE |
    JSL.L SetObjSpriteMap          ;$05BEF1 |
    LDA.W #$F800                  ;$05BEF5 |
    STA.W Obj_YSpeed,Y            ;$05BEF8 |
    LDA.W #$A788                  ;$05BEFB |
    STA.W Obj_TickLoopCallback,Y  ;$05BEFE |
    PLP                           ;$05BF01 |
    BCS CODE_05BF0F               ;$05BF02 |
    LDA.W #$051D                  ;$05BF04 |
    JSL.L CODE_FL_00E169          ;$05BF07 |
    JML.L DestroyUsedObject       ;$05BF0B |

CODE_05BF0F:
    LDA.W #$051E                  ;$05BF0F |
    JSL.L CODE_FL_00E169          ;$05BF12 |
    JML.L DestroyUsedObject       ;$05BF16 |

CODE_05BF1A:
    JSL.L CODE_FL_05E5D2          ;$05BF1A |
    LDA.W Obj_VAR0,Y              ;$05BF1E |
    JSL.L CODE_FL_05E645          ;$05BF21 |
    LDA.W #$00C0                  ;$05BF25 |
    STA.W Obj_ZLayer,Y            ;$05BF28 |
    LDA.W #$9AEA                  ;$05BF2B |
    LDX.W #$00C5                  ;$05BF2E |
    JSL.L SetObjSpriteMap          ;$05BF31 |
    LDA.W #$F800                  ;$05BF35 |
    STA.W Obj_YSpeed,Y            ;$05BF38 |
    LDA.W #$A788                  ;$05BF3B |
    STA.W Obj_TickLoopCallback,Y  ;$05BF3E |
    LDA.W $3094                   ;$05BF41 |
    AND.W #$0010                  ;$05BF44 |
    BNE CODE_05BF54               ;$05BF47 |
    LDA.W #$051D                  ;$05BF49 |
    JSL.L CODE_FL_00E169          ;$05BF4C |
    JML.L DestroyUsedObject       ;$05BF50 |

CODE_05BF54:
    LDA.W #$051E                  ;$05BF54 |
    JSL.L CODE_FL_00E169          ;$05BF57 |
    JML.L DestroyUsedObject       ;$05BF5B |

CODE_05BF5F:
    JSL.L CODE_FL_05E5D2          ;$05BF5F |
    LDA.W #$0008                  ;$05BF63 |
    LDX.W #$000C                  ;$05BF66 |
    JSL.L CODE_FL_05E60E          ;$05BF69 |
    LDA.W #$00C0                  ;$05BF6D |
    STA.W Obj_ZLayer,Y            ;$05BF70 |
    LDA.W #$9AEA                  ;$05BF73 |
    LDX.W #$00C5                  ;$05BF76 |
    JSL.L SetObjSpriteMap          ;$05BF79 |
    LDA.W #$FE00                  ;$05BF7D |
    STA.W Obj_YSpeed,Y            ;$05BF80 |
    LDA.W #$A788                  ;$05BF83 |
    STA.W Obj_TickLoopCallback,Y  ;$05BF86 |
    LDA.W #$0004                  ;$05BF89 |
    STA.W Obj_VAR8,Y              ;$05BF8C |

CODE_JP_05BF8F:
    LDA.W #$012A                  ;$05BF8F |
    JSL.L CODE_FL_00E169          ;$05BF92 |
    LDA.W #$01FF                  ;$05BF96 |
    JSL.L CODE_FL_00E169          ;$05BF99 |
    LDX.W #$0008                  ;$05BF9D |
    JSL.L CODE_FL_05E620          ;$05BFA0 |
    TYX                           ;$05BFA4 |
    DEC.W Obj_VAR8,X              ;$05BFA5 |
    BEQ CODE_05BFAD               ;$05BFA8 |
    JMP.W CODE_JP_05BF8F          ;$05BFAA |

CODE_05BFAD:
    LDA.W #$0002                  ;$05BFAD |
    STA.W Obj_VAR8,Y              ;$05BFB0 |

CODE_JP_05BFB3:
    LDA.W #$012B                  ;$05BFB3 |
    JSL.L CODE_FL_00E169          ;$05BFB6 |
    LDA.W #$01FF                  ;$05BFBA |
    JSL.L CODE_FL_00E169          ;$05BFBD |
    LDX.W #$0008                  ;$05BFC1 |
    JSL.L CODE_FL_05E620          ;$05BFC4 |
    TYX                           ;$05BFC8 |
    DEC.W Obj_VAR8,X              ;$05BFC9 |
    BEQ CODE_05BFD1               ;$05BFCC |
    JMP.W CODE_JP_05BFB3          ;$05BFCE |

CODE_05BFD1:
    JML.L DestroyUsedObject       ;$05BFD1 |

CODE_05BFD5:
    JSL.L CODE_FL_05E5D2          ;$05BFD5 |
    LDA.W #$00C0                  ;$05BFD9 |
    STA.W Obj_ZLayer,Y            ;$05BFDC |
    LDA.W #$9BB2                  ;$05BFDF |
    LDX.W #$00C5                  ;$05BFE2 |
    JSL.L SetObjSpriteMap          ;$05BFE5 |
    LDA.W #CODE_FL_00A6F1                  ;$05BFE9 |
    STA.W Obj_TickLoopCallback,Y  ;$05BFEC |
    LDX.W Obj_VAR0,Y              ;$05BFEF |
    JMP.W (PTR16_05BFF5,X)        ;$05BFF2 |
PTR16_05BFF5:
    dw CODE_05BFFD                ;$05BFF5 |
    dw CODE_05C02B                ;$05BFF7 |
    dw CODE_05C02B                ;$05BFF9 |
    dw CODE_05C02B                ;$05BFFB |

CODE_05BFFD:
    LDA.W #$0319                  ;$05BFFD |
    JSL.L CODE_FL_00E169          ;$05C000 |
    LDA.W #$021A                  ;$05C004 |
    JSL.L CODE_FL_00E169          ;$05C007 |
    LDA.W #$011B                  ;$05C00B |
    JSL.L CODE_FL_00E169          ;$05C00E |
    LDA.W #$011C                  ;$05C012 |
    JSL.L CODE_FL_00E169          ;$05C015 |
    LDA.W #$011D                  ;$05C019 |
    JSL.L CODE_FL_00E169          ;$05C01C |
    LDA.W #$021E                  ;$05C020 |
    JSL.L CODE_FL_00E169          ;$05C023 |
    JML.L DestroyUsedObject       ;$05C027 |

CODE_05C02B:
    LDA.W #$021F                  ;$05C02B |
    JSL.L CODE_FL_00E169          ;$05C02E |
    LDA.W #$0120                  ;$05C032 |
    JSL.L CODE_FL_00E169          ;$05C035 |
    LDA.W #$0121                  ;$05C039 |
    JSL.L CODE_FL_00E169          ;$05C03C |
    LDA.W #$0122                  ;$05C040 |
    JSL.L CODE_FL_00E169          ;$05C043 |
    LDA.W #$0123                  ;$05C047 |
    JSL.L CODE_FL_00E169          ;$05C04A |
    LDA.W #$0124                  ;$05C04E |
    JSL.L CODE_FL_00E169          ;$05C051 |
    LDA.W #$0125                  ;$05C055 |
    JSL.L CODE_FL_00E169          ;$05C058 |
    LDA.W #$0226                  ;$05C05C |
    JSL.L CODE_FL_00E169          ;$05C05F |
    JML.L DestroyUsedObject       ;$05C063 |


CODE_05C067:
    JSL.L CODE_FL_05E5D2          ;$05C067 |
    LDA.W #$00C0                  ;$05C06B |
    STA.W Obj_ZLayer,Y            ;$05C06E |
    LDA.W #$9BB2                  ;$05C071 |
    LDX.W #$00C5                  ;$05C074 |
    JSL.L SetObjSpriteMap          ;$05C077 |
    LDA.W #$A788                  ;$05C07B |
    STA.W Obj_TickLoopCallback,Y  ;$05C07E |
    LDA.W #$0112                  ;$05C081 |
    JSL.L CODE_FL_00E169          ;$05C084 |
    LDA.W #$0113                  ;$05C088 |
    JSL.L CODE_FL_00E169          ;$05C08B |
    LDA.W #$0114                  ;$05C08F |
    JSL.L CODE_FL_00E169          ;$05C092 |
    LDA.W #$0115                  ;$05C096 |
    JSL.L CODE_FL_00E169          ;$05C099 |
    LDA.W #$0116                  ;$05C09D |
    JSL.L CODE_FL_00E169          ;$05C0A0 |
    LDA.W #$0117                  ;$05C0A4 |
    JSL.L CODE_FL_00E169          ;$05C0A7 |
    JML.L DestroyUsedObject       ;$05C0AB |

CODE_05C0AF:
    JSL.L CODE_FL_05E5D2          ;$05C0AF |
    LDX.W Obj_VAR2,Y              ;$05C0B3 |
    LDA.W Obj_Pose,X              ;$05C0B6 |
    STA.W Obj_Pose,Y              ;$05C0B9 |
    LDA.W #$00C0                  ;$05C0BC |
    STA.W Obj_ZLayer,Y            ;$05C0BF |
    LDA.W #$A788                  ;$05C0C2 |
    STA.W Obj_TickLoopCallback,Y  ;$05C0C5 |
    LDA.W #$9AEA                  ;$05C0C8 |
    LDX.W #$00C5                  ;$05C0CB |
    JSL.L SetObjSpriteMap          ;$05C0CE |
    JSL.L CODE_FL_00E0A3          ;$05C0D2 |
    JML.L DestroyUsedObject       ;$05C0D6 |

CODE_05C0DA:
    JSL.L CODE_FL_05E5D2          ;$05C0DA |
    LDA.W #$000C                  ;$05C0DE |
    LDX.W #$000C                  ;$05C0E1 |
    JSL.L CODE_FL_05E60E          ;$05C0E4 |
    LDA.W #$00C0                  ;$05C0E8 |
    STA.W Obj_ZLayer,Y            ;$05C0EB |
    LDA.W #$9AEA                  ;$05C0EE |
    LDX.W #$00C5                  ;$05C0F1 |
    JSL.L SetObjSpriteMap          ;$05C0F4 |
    LDA.W #$FE00                  ;$05C0F8 |
    STA.W Obj_YSpeed,Y            ;$05C0FB |
    LDA.W #$A788                  ;$05C0FE |
    STA.W Obj_TickLoopCallback,Y  ;$05C101 |
    LDA.W #$0222                  ;$05C104 |
    JSL.L CODE_FL_00E169          ;$05C107 |
    LDA.W #$0223                  ;$05C10B |
    JSL.L CODE_FL_00E169          ;$05C10E |
    LDA.W #$0224                  ;$05C112 |
    JSL.L CODE_FL_00E169          ;$05C115 |
    JML.L DestroyUsedObject       ;$05C119 |

CODE_05C11D:
    JSL.L CODE_FL_05E5EB          ;$05C11D |
    LDA.W #$00C0                  ;$05C121 |
    STA.W Obj_ZLayer,Y            ;$05C124 |
    LDA.W #$9AEA                  ;$05C127 |
    LDX.W #$00C5                  ;$05C12A |
    JSL.L SetObjSpriteMap          ;$05C12D |
    LDA.W #$A788                  ;$05C131 |
    STA.W Obj_TickLoopCallback,Y  ;$05C134 |
    LDX.W Obj_VAR0,Y              ;$05C137 |
    JMP.W (DATA8_05C13D,X)        ;$05C13A |

DATA8_05C13D:
    db $4D,$C1,$95,$C1,$DF,$C1,$27,$C2;$05C13D |
    db $71,$C2,$B9,$C2,$03,$C3,$4B,$C3;$05C145 |
    LDA.W #$0003                  ;$05C14D |
    STA.W Obj_Pose,Y              ;$05C150 |
    LDA.W #$F800                  ;$05C153 |
    LDX.W #$0002                  ;$05C156 |
    JSL.L CODE_FL_00E55E          ;$05C159 |
    LDA.W #$FC00                  ;$05C15D |
    LDX.W #$0002                  ;$05C160 |
    JSL.L CODE_FL_00E55E          ;$05C163 |
    LDA.W #$0004                  ;$05C167 |
    STA.W Obj_Pose,Y              ;$05C16A |
    LDA.W #$FE00                  ;$05C16D |
    LDX.W #$0002                  ;$05C170 |
    JSL.L CODE_FL_00E55E          ;$05C173 |
    LDA.W #$0005                  ;$05C177 |
    STA.W Obj_Pose,Y              ;$05C17A |
    LDA.W #$FF00                  ;$05C17D |
    LDX.W #$0002                  ;$05C180 |
    JSL.L CODE_FL_00E55E          ;$05C183 |
    LDA.W #$0000                  ;$05C187 |
    LDX.W #$0004                  ;$05C18A |
    JSL.L CODE_FL_00E55E          ;$05C18D |
    JML.L DestroyUsedObject       ;$05C191 |
    LDA.W #$0003                  ;$05C195 |
    STA.W Obj_Pose,Y              ;$05C198 |
    LDA.W #$05A8                  ;$05C19B |
    LDX.W #$FA58                  ;$05C19E |
    LDY.W #$0002                  ;$05C1A1 |
    JSL.L CODE_FL_00E582          ;$05C1A4 |
    LDA.W #$0390                  ;$05C1A8 |
    LDX.W #$FC70                  ;$05C1AB |
    LDY.W #$0002                  ;$05C1AE |
    JSL.L CODE_FL_00E582          ;$05C1B1 |
    LDA.W #$0004                  ;$05C1B5 |
    STA.W Obj_Pose,Y              ;$05C1B8 |
    LDA.W #$016A                  ;$05C1BB |
    LDX.W #$FE96                  ;$05C1BE |
    LDY.W #$0002                  ;$05C1C1 |
    JSL.L CODE_FL_00E582          ;$05C1C4 |
    LDA.W #$0005                  ;$05C1C8 |
    STA.W Obj_Pose,Y              ;$05C1CB |
    LDA.W #$00B5                  ;$05C1CE |
    LDX.W #$FF4B                  ;$05C1D1 |
    LDY.W #$0002                  ;$05C1D4 |
    JSL.L CODE_FL_00E582          ;$05C1D7 |
    JML.L DestroyUsedObject       ;$05C1DB |
    LDA.W #$0003                  ;$05C1DF |
    STA.W Obj_Pose,Y              ;$05C1E2 |
    LDA.W #$0800                  ;$05C1E5 |
    LDX.W #$0002                  ;$05C1E8 |
    JSL.L CODE_FL_00E557          ;$05C1EB |
    LDA.W #$0400                  ;$05C1EF |
    LDX.W #$0002                  ;$05C1F2 |
    JSL.L CODE_FL_00E557          ;$05C1F5 |
    LDA.W #$0004                  ;$05C1F9 |
    STA.W Obj_Pose,Y              ;$05C1FC |
    LDA.W #$0200                  ;$05C1FF |
    LDX.W #$0002                  ;$05C202 |
    JSL.L CODE_FL_00E557          ;$05C205 |
    LDA.W #$0005                  ;$05C209 |
    STA.W Obj_Pose,Y              ;$05C20C |
    LDA.W #$0100                  ;$05C20F |
    LDX.W #$0002                  ;$05C212 |
    JSL.L CODE_FL_00E557          ;$05C215 |
    LDA.W #$0000                  ;$05C219 |
    LDX.W #$0004                  ;$05C21C |
    JSL.L CODE_FL_00E557          ;$05C21F |
    JML.L DestroyUsedObject       ;$05C223 |
    LDA.W #$0003                  ;$05C227 |
    STA.W Obj_Pose,Y              ;$05C22A |
    LDA.W #$05A8                  ;$05C22D |
    LDX.W #$05A8                  ;$05C230 |
    LDY.W #$0002                  ;$05C233 |
    JSL.L CODE_FL_00E582          ;$05C236 |
    LDA.W #$0390                  ;$05C23A |
    LDX.W #$0390                  ;$05C23D |
    LDY.W #$0002                  ;$05C240 |
    JSL.L CODE_FL_00E582          ;$05C243 |
    LDA.W #$0004                  ;$05C247 |
    STA.W Obj_Pose,Y              ;$05C24A |
    LDA.W #$016A                  ;$05C24D |
    LDX.W #$016A                  ;$05C250 |
    LDY.W #$0002                  ;$05C253 |
    JSL.L CODE_FL_00E582          ;$05C256 |
    LDA.W #$0005                  ;$05C25A |
    STA.W Obj_Pose,Y              ;$05C25D |
    LDA.W #$00B5                  ;$05C260 |
    LDX.W #$00B5                  ;$05C263 |
    LDY.W #$0002                  ;$05C266 |
    JSL.L CODE_FL_00E582          ;$05C269 |
    JML.L DestroyUsedObject       ;$05C26D |
    LDA.W #$0003                  ;$05C271 |
    STA.W Obj_Pose,Y              ;$05C274 |
    LDA.W #$0800                  ;$05C277 |
    LDX.W #$0002                  ;$05C27A |
    JSL.L CODE_FL_00E55E          ;$05C27D |
    LDA.W #$0400                  ;$05C281 |
    LDX.W #$0002                  ;$05C284 |
    JSL.L CODE_FL_00E55E          ;$05C287 |
    LDA.W #$0004                  ;$05C28B |
    STA.W Obj_Pose,Y              ;$05C28E |
    LDA.W #$0200                  ;$05C291 |
    LDX.W #$0002                  ;$05C294 |
    JSL.L CODE_FL_00E55E          ;$05C297 |
    LDA.W #$0005                  ;$05C29B |
    STA.W Obj_Pose,Y              ;$05C29E |
    LDA.W #$0100                  ;$05C2A1 |
    LDX.W #$0002                  ;$05C2A4 |
    JSL.L CODE_FL_00E55E          ;$05C2A7 |
    LDA.W #$0000                  ;$05C2AB |
    LDX.W #$0004                  ;$05C2AE |
    JSL.L CODE_FL_00E55E          ;$05C2B1 |
    JML.L DestroyUsedObject       ;$05C2B5 |
    LDA.W #$0003                  ;$05C2B9 |
    STA.W Obj_Pose,Y              ;$05C2BC |
    LDA.W #$FA58                  ;$05C2BF |
    LDX.W #$05A8                  ;$05C2C2 |
    LDY.W #$0002                  ;$05C2C5 |
    JSL.L CODE_FL_00E582          ;$05C2C8 |
    LDA.W #$FC70                  ;$05C2CC |
    LDX.W #$0390                  ;$05C2CF |
    LDY.W #$0002                  ;$05C2D2 |
    JSL.L CODE_FL_00E582          ;$05C2D5 |
    LDA.W #$0004                  ;$05C2D9 |
    STA.W Obj_Pose,Y              ;$05C2DC |
    LDA.W #$FE96                  ;$05C2DF |
    LDX.W #$016A                  ;$05C2E2 |
    LDY.W #$0002                  ;$05C2E5 |
    JSL.L CODE_FL_00E582          ;$05C2E8 |
    LDA.W #$0005                  ;$05C2EC |
    STA.W Obj_Pose,Y              ;$05C2EF |
    LDA.W #$FF4B                  ;$05C2F2 |
    LDX.W #$00B5                  ;$05C2F5 |
    LDY.W #$0002                  ;$05C2F8 |
    JSL.L CODE_FL_00E582          ;$05C2FB |
    JML.L DestroyUsedObject       ;$05C2FF |
    LDA.W #$0003                  ;$05C303 |
    STA.W Obj_Pose,Y              ;$05C306 |
    LDA.W #$F800                  ;$05C309 |
    LDX.W #$0002                  ;$05C30C |
    JSL.L CODE_FL_00E557          ;$05C30F |
    LDA.W #$FC00                  ;$05C313 |
    LDX.W #$0002                  ;$05C316 |
    JSL.L CODE_FL_00E557          ;$05C319 |
    LDA.W #$0004                  ;$05C31D |
    STA.W Obj_Pose,Y              ;$05C320 |
    LDA.W #$FE00                  ;$05C323 |
    LDX.W #$0002                  ;$05C326 |
    JSL.L CODE_FL_00E557          ;$05C329 |
    LDA.W #$0005                  ;$05C32D |
    STA.W Obj_Pose,Y              ;$05C330 |
    LDA.W #$FF00                  ;$05C333 |
    LDX.W #$0002                  ;$05C336 |
    JSL.L CODE_FL_00E557          ;$05C339 |
    LDA.W #$0000                  ;$05C33D |
    LDX.W #$0004                  ;$05C340 |
    JSL.L CODE_FL_00E557          ;$05C343 |
    JML.L DestroyUsedObject       ;$05C347 |
    LDA.W #$0003                  ;$05C34B |
    STA.W Obj_Pose,Y              ;$05C34E |
    LDA.W #$FA58                  ;$05C351 |
    LDX.W #$FA58                  ;$05C354 |
    LDY.W #$0002                  ;$05C357 |
    JSL.L CODE_FL_00E582          ;$05C35A |
    LDA.W #$FC70                  ;$05C35E |
    LDX.W #$FC70                  ;$05C361 |
    LDY.W #$0002                  ;$05C364 |
    JSL.L CODE_FL_00E582          ;$05C367 |
    LDA.W #$0004                  ;$05C36B |
    STA.W Obj_Pose,Y              ;$05C36E |
    LDA.W #$FE96                  ;$05C371 |
    LDX.W #$FE96                  ;$05C374 |
    LDY.W #$0002                  ;$05C377 |
    JSL.L CODE_FL_00E582          ;$05C37A |
    LDA.W #$0005                  ;$05C37E |
    STA.W Obj_Pose,Y              ;$05C381 |
    LDA.W #$FF04                  ;$05C384 |
    LDX.W #$FF4B                  ;$05C387 |
    LDY.W #$0002                  ;$05C38A |
    JSL.L CODE_FL_00E582          ;$05C38D |
    JML.L DestroyUsedObject       ;$05C391 |

CODE_05C395:
    JSL.L CODE_FL_05E5D2          ;$05C395 |
    LDA.W #$0002                  ;$05C399 |
    LDX.W #$003E                  ;$05C39C |
    JSL.L CODE_FL_009AEB          ;$05C39F |
    LDA.W #$0006                  ;$05C3A3 |
    LDX.W #$003E                  ;$05C3A6 |
    JSL.L CODE_FL_009AEB          ;$05C3A9 |
    LDA.W #$000A                  ;$05C3AD |
    LDX.W #$003E                  ;$05C3B0 |
    JSL.L CODE_FL_009AEB          ;$05C3B3 |
    LDA.W #$000E                  ;$05C3B7 |
    LDX.W #$003E                  ;$05C3BA |
    JSL.L CODE_FL_009AEB          ;$05C3BD |
    JSL.L CODE_FL_00E0A9          ;$05C3C1 |
    LDA.W #$0000                  ;$05C3C5 |
    LDX.W #$003E                  ;$05C3C8 |
    JSL.L CODE_FL_009AEB          ;$05C3CB |
    LDA.W #$0004                  ;$05C3CF |
    LDX.W #$003E                  ;$05C3D2 |
    JSL.L CODE_FL_009AEB          ;$05C3D5 |
    LDA.W #$0008                  ;$05C3D9 |
    LDX.W #$003E                  ;$05C3DC |
    JSL.L CODE_FL_009AEB          ;$05C3DF |
    LDA.W #$000C                  ;$05C3E3 |
    LDX.W #$003E                  ;$05C3E6 |
    JSL.L CODE_FL_009AEB          ;$05C3E9 |
    JSL.L CODE_FL_00E091          ;$05C3ED |
    JML.L DestroyUsedObject       ;$05C3F1 |

CODE_05C3F5:
    LDA.W Obj_VAR0,Y              ;$05C3F5 |
    STA.W Obj_VAR2,Y              ;$05C3F8 |
    JSL.L CODE_FL_05E5D2          ;$05C3FB |
    LDA.W #$0002                  ;$05C3FF |
    LDX.W #$003E                  ;$05C402 |
    JSL.L CODE_FL_009AEB          ;$05C405 |
    LDA.W #$0006                  ;$05C409 |
    LDX.W #$003E                  ;$05C40C |
    JSL.L CODE_FL_009AEB          ;$05C40F |
    LDA.W #$000A                  ;$05C413 |
    LDX.W #$003E                  ;$05C416 |
    JSL.L CODE_FL_009AEB          ;$05C419 |
    LDA.W #$000E                  ;$05C41D |
    LDX.W #$003E                  ;$05C420 |
    JSL.L CODE_FL_009AEB          ;$05C423 |
    JSL.L CODE_FL_00E0A9          ;$05C427 |
    JSL.L CODE_FL_05E5D2          ;$05C42B |
    LDA.W #$0000                  ;$05C42F |
    LDX.W #$003E                  ;$05C432 |
    JSL.L CODE_FL_009AEB          ;$05C435 |
    LDA.W #$0004                  ;$05C439 |
    LDX.W #$003E                  ;$05C43C |
    JSL.L CODE_FL_009AEB          ;$05C43F |
    LDA.W #$0008                  ;$05C443 |
    LDX.W #$003E                  ;$05C446 |
    JSL.L CODE_FL_009AEB          ;$05C449 |
    LDA.W #$000C                  ;$05C44D |
    LDX.W #$003E                  ;$05C450 |
    JSL.L CODE_FL_009AEB          ;$05C453 |
    JSL.L CODE_FL_00E091          ;$05C457 |
    JML.L DestroyUsedObject       ;$05C45B |

CODE_05C45F:
    JSL.L CODE_FL_00E097          ;$05C45F |
    LDA.W #$000B                  ;$05C463 |
    JSL.L PlaySFX                 ;$05C466 |
    LDY.B $39                     ;$05C46A |
    JSL.L CODE_FL_00E0EB          ;$05C46C |
    LDA.W #$000B                  ;$05C470 |
    JSL.L PlaySFX                 ;$05C473 |
    LDY.B $39                     ;$05C477 |
    JSL.L CODE_FL_00E0EB          ;$05C479 |
    LDA.W #$000B                  ;$05C47D |
    JSL.L PlaySFX                 ;$05C480 |
    LDY.B $39                     ;$05C484 |
    JSL.L CODE_FL_00E0EB          ;$05C486 |
    LDA.W #$000B                  ;$05C48A |
    JSL.L PlaySFX                 ;$05C48D |
    LDY.B $39                     ;$05C491 |
    JSL.L CODE_FL_00E0EB          ;$05C493 |
    LDA.W #$000B                  ;$05C497 |
    JSL.L PlaySFX                 ;$05C49A |
    LDY.B $39                     ;$05C49E |
    JSL.L CODE_FL_00E0EB          ;$05C4A0 |
    LDA.W #$000B                  ;$05C4A4 |
    JSL.L PlaySFX                 ;$05C4A7 |
    LDY.B $39                     ;$05C4AB |
    JSL.L CODE_FL_00E0EB          ;$05C4AD |
    LDA.W #$000B                  ;$05C4B1 |
    JSL.L PlaySFX                 ;$05C4B4 |
    LDY.B $39                     ;$05C4B8 |
    JSL.L CODE_FL_00E0EB          ;$05C4BA |
    LDA.W #$000B                  ;$05C4BE |
    JSL.L PlaySFX                 ;$05C4C1 |
    LDY.B $39                     ;$05C4C5 |
    JSL.L CODE_FL_00E0EB          ;$05C4C7 |
    LDA.W #$000B                  ;$05C4CB |
    JSL.L PlaySFX                 ;$05C4CE |
    LDY.B $39                     ;$05C4D2 |
    JSL.L CODE_FL_00E0EB          ;$05C4D4 |
    JML.L DestroyUsedObject       ;$05C4D8 |


CODE_05C4DC:
    JSL.L CODE_FL_05E5D2          ;$05C4DC |
    LDA.W Obj_VAR0,Y              ;$05C4E0 |
    JSL.L CODE_FL_05E645          ;$05C4E3 |
    LDA.W #CODE_FL_00A6F1                  ;$05C4E7 |
    STA.W Obj_TickLoopCallback,Y  ;$05C4EA |
    LDA.W Obj_VAR3,Y              ;$05C4ED |
    CMP.W #$8000                  ;$05C4F0 |
    BNE CODE_05C4F8               ;$05C4F3 |
    JSR.W CODE_FN_05C50C          ;$05C4F5 |

CODE_05C4F8:
    STA.W Obj_XSpeed,Y            ;$05C4F8 |
    LDA.W Obj_VAR4,Y              ;$05C4FB |
    CMP.W #$8000                  ;$05C4FE |
    BNE CODE_05C506               ;$05C501 |
    JSR.W CODE_FN_05C50C          ;$05C503 |

CODE_05C506:
    STA.W Obj_YSpeed,Y            ;$05C506 |
    JMP.W CODE_JP_05BB87          ;$05C509 |

CODE_FN_05C50C:
    LDA.W #$0007                  ;$05C50C |
    JSL.L CallRNG_ModA            ;$05C50F |
    ASL A                         ;$05C513 |
    TAX                           ;$05C514 |
    LDA.L DATA16_05C51A,X         ;$05C515 |
    RTS                           ;$05C519 |

DATA16_05C51A:
    dw $0180,$0100,$0080,$0000    ;$05C51A |
    dw $FF80,$FF00,$FE80          ;$05C522 |

CODE_05C528:
    LDA.W #$0040                  ;$05C528 |
    STA.W Obj_ZLayer,Y            ;$05C52B |
    LDA.W #$0000                  ;$05C52E |
    STA.W Obj_Pose,Y              ;$05C531 |
    JSL.L CODE_FL_05E5D2          ;$05C534 |
    LDA.W $76A7,X                 ;$05C538 |
    CLC                           ;$05C53B |
    ADC.W Obj_XPosition,Y         ;$05C53C |
    STA.W Obj_XPosition,Y         ;$05C53F |
    LDA.W $76AF,X                 ;$05C542 |
    CLC                           ;$05C545 |
    ADC.W Obj_YPosition,Y         ;$05C546 |
    STA.W Obj_YPosition,Y         ;$05C549 |
    LDA.W $7435,X                 ;$05C54C |
    TAX                           ;$05C54F |
    LDA.L DATA16_05C567,X         ;$05C550 |
    STA.W Obj_DrawCallback,Y      ;$05C554 |
    LDX.W Obj_VAR4,Y              ;$05C557 |
    JMP.W (PTR16_05C55D,X)        ;$05C55A |
PTR16_05C55D:
    dw CODE_05C56B                ;$05C55D |
    dw CODE_05C58C                ;$05C55F |
    dw CODE_05C5EB                ;$05C561 |
    dw CODE_05C627                ;$05C563 |
    dw CODE_05C662                ;$05C565 |

DATA16_05C567:
    dw $B3E9,$B4CA                ;$05C567 |

CODE_05C56B:
    LDA.W #CODE_FL_00A6F1                  ;$05C56B |
    STA.W Obj_TickLoopCallback,Y  ;$05C56E |
    LDX.W Obj_VAR2,Y              ;$05C571 |
    LDA.W $76AF,X                 ;$05C574 |
    CLC                           ;$05C577 |
    ADC.W Obj_YPosition,Y         ;$05C578 |
    STA.W Obj_YPosition,Y         ;$05C57B |
    LDA.W #$FC00                  ;$05C57E |
    LDX.W #$0004                  ;$05C581 |
    JSL.L CODE_FL_00E55E          ;$05C584 |
    JML.L DestroyUsedObject       ;$05C588 |

CODE_05C58C:
    LDA.W #CODE_FL_00A6F1                  ;$05C58C |
    STA.W Obj_TickLoopCallback,Y  ;$05C58F |
    LDA.W #$C5C2                  ;$05C592 |
    LDX.W #$0005                  ;$05C595 |
    JSL.L CODE_FL_00E1B7          ;$05C598 |
    LDA.W #$01FF                  ;$05C59C |
    JSL.L CODE_FL_00E169          ;$05C59F |
    LDA.W #$0800                  ;$05C5A3 |
    STA.W Obj_YSpeed,Y            ;$05C5A6 |
    LDA.W #$0100                  ;$05C5A9 |
    JSL.L CODE_FL_00E169          ;$05C5AC |
    LDA.W #$01FF                  ;$05C5B0 |
    JSL.L CODE_FL_00E169          ;$05C5B3 |
    LDA.W #$0100                  ;$05C5B7 |
    JSL.L CODE_FL_00E169          ;$05C5BA |
    JML.L DestroyUsedObject       ;$05C5BE |
    LDX.W Obj_VAR2,Y              ;$05C5C2 |
    LDA.W $7435,X                 ;$05C5C5 |
    BNE CODE_05C5D8               ;$05C5C8 |
    LDA.W Obj_Pose,X              ;$05C5CA |
    CMP.W #$0154                  ;$05C5CD |
    BEQ CODE_05C5D7               ;$05C5D0 |
    CMP.W #$0156                  ;$05C5D2 |
    BNE CODE_05C5E5               ;$05C5D5 |

CODE_05C5D7:
    RTL                           ;$05C5D7 |

CODE_05C5D8:
    LDA.W Obj_Pose,X              ;$05C5D8 |
    CMP.W #$008C                  ;$05C5DB |
    BEQ CODE_05C5D7               ;$05C5DE |
    CMP.W #$008E                  ;$05C5E0 |
    BEQ CODE_05C5D7               ;$05C5E3 |

CODE_05C5E5:
    LDX.B $39                     ;$05C5E5 |
    JML.L DestroyObject_L         ;$05C5E7 |

CODE_05C5EB:
    LDA.W #$C616                  ;$05C5EB |
    LDX.W #$0005                  ;$05C5EE |
    JSL.L CODE_FL_00E1B7          ;$05C5F1 |
    LDA.W #$0003                  ;$05C5F5 |
    STA.W Obj_VAR8,Y              ;$05C5F8 |

CODE_JP_05C5FB:
    LDA.W #$0100                  ;$05C5FB |
    JSL.L CODE_FL_00E169          ;$05C5FE |
    LDA.W #$01FF                  ;$05C602 |
    JSL.L CODE_FL_00E169          ;$05C605 |
    TYX                           ;$05C609 |
    DEC.W Obj_VAR8,X              ;$05C60A |
    BEQ CODE_05C612               ;$05C60D |
    JMP.W CODE_JP_05C5FB          ;$05C60F |

CODE_05C612:
    JML.L DestroyUsedObject       ;$05C612 |
    LDX.W Obj_VAR2,Y              ;$05C616 |
    LDA.W Obj_Pose,X              ;$05C619 |
    CMP.W Obj_VAR0,Y              ;$05C61C |
    BNE CODE_05C622               ;$05C61F |
    RTL                           ;$05C621 |

CODE_05C622:
    TYX                           ;$05C622 |
    JML.L DestroyObject_L         ;$05C623 |

CODE_05C627:
    LDA.W #$C652                  ;$05C627 |
    LDX.W #$0005                  ;$05C62A |
    JSL.L CODE_FL_00E1B7          ;$05C62D |
    LDA.W #$0004                  ;$05C631 |
    STA.W Obj_VAR8,Y              ;$05C634 |

CODE_JP_05C637:
    LDA.W #$0100                  ;$05C637 |
    JSL.L CODE_FL_00E169          ;$05C63A |
    LDA.W #$01FF                  ;$05C63E |
    JSL.L CODE_FL_00E169          ;$05C641 |
    TYX                           ;$05C645 |
    DEC.W Obj_VAR8,X              ;$05C646 |
    BEQ CODE_05C64E               ;$05C649 |
    JMP.W CODE_JP_05C637          ;$05C64B |


CODE_05C64E:
    JML.L DestroyUsedObject       ;$05C64E |

    LDX.W Obj_VAR2,Y              ;$05C652 |
    LDA.W $7491,X                 ;$05C655 |
    CMP.W #$0026                  ;$05C658 |
    BEQ CODE_05C65D               ;$05C65B |

CODE_05C65D:
    TYX                           ;$05C65D |
    JML.L DestroyObject_L         ;$05C65E |

CODE_05C662:
    LDA.W #$0002                  ;$05C662 |
    STA.W Obj_VAR8,Y              ;$05C665 |

CODE_JP_05C668:
    LDA.W #$01FF                  ;$05C668 |
    JSL.L CODE_FL_00E169          ;$05C66B |
    LDA.W #$0100                  ;$05C66F |
    JSL.L CODE_FL_00E169          ;$05C672 |
    TYX                           ;$05C676 |
    DEC.W Obj_VAR8,X              ;$05C677 |
    BEQ CODE_05C67F               ;$05C67A |
    JMP.W CODE_JP_05C668          ;$05C67C |

CODE_05C67F:
    JML.L DestroyUsedObject       ;$05C67F |

CODE_05C683:
    JSL.L CODE_FL_05E5D2          ;$05C683 |
    LDA.W $76AF,X                 ;$05C687 |
    CLC                           ;$05C68A |
    ADC.W Obj_YPosition,Y         ;$05C68B |
    STA.W Obj_YPosition,Y         ;$05C68E |
    LDA.W $36FA,X                 ;$05C691 |
    STA.W Obj_VAR1,Y              ;$05C694 |
    PHP                           ;$05C697 |
    LDA.W #$08F0                  ;$05C698 |
    JSL.L CODE_FL_05E645          ;$05C69B |
    LDA.W Obj_VAR0,Y              ;$05C69F |
    AND.W #$0007                  ;$05C6A2 |
    ASL A                         ;$05C6A5 |
    TAX                           ;$05C6A6 |
    LDA.L DATA8_05C710,X          ;$05C6A7 |
    PLP                           ;$05C6AB |
    BPL CODE_05C6B2               ;$05C6AC |
    EOR.W #$FFFF                  ;$05C6AE |
    INC A                         ;$05C6B1 |

CODE_05C6B2:
    STA.W Obj_VAR1,Y              ;$05C6B2 |
    LDX.W #$0800                  ;$05C6B5 |
    JSL.L CODE_FL_059CC6          ;$05C6B8 |
    STA.W Obj_XSpeed,Y            ;$05C6BC |
    TXA                           ;$05C6BF |
    STA.W Obj_YSpeed,Y            ;$05C6C0 |
    LDA.W #$00C0                  ;$05C6C3 |
    STA.W Obj_ZLayer,Y            ;$05C6C6 |
    LDA.W #$5E02                  ;$05C6C9 |
    LDX.W #$00C5                  ;$05C6CC |
    JSL.L SetObjSpriteMap          ;$05C6CF |
    LDA.W #$0008                  ;$05C6D3 |
    JSL.L CallRNG_ModA            ;$05C6D6 |
    ASL A                         ;$05C6DA |
    STA.W Obj_Pose,Y              ;$05C6DB |
    LDA.W #$C720                  ;$05C6DE |
    LDX.W #$0005                  ;$05C6E1 |
    JSL.L CODE_FL_00E1B7          ;$05C6E4 |
    LDA.W #CODE_FL_00A6F1                  ;$05C6E8 |
    STA.W Obj_TickLoopCallback,Y  ;$05C6EB |
    LDA.W #$0008                  ;$05C6EE |
    JSL.L CallRNG_ModA            ;$05C6F1 |
    CLC                           ;$05C6F5 |
    ADC.W #$0004                  ;$05C6F6 |
    JSL.L CODE_FL_00E17F          ;$05C6F9 |
    TYX                           ;$05C6FD |
    STZ.W Obj_XSpeed,X            ;$05C6FE |
    STZ.W Obj_YSpeed,X            ;$05C701 |
    TYX                           ;$05C704 |
    INC.W Obj_Pose,X              ;$05C705 |
    JSL.L CODE_FL_00E0BB          ;$05C708 |
    JML.L DestroyUsedObject       ;$05C70C |

DATA8_05C710:
    db $00,$80,$00,$A0,$00,$C0,$00,$E0;$05C710 |
    db $00,$00,$00,$20,$00,$40,$00,$60;$05C718 |
    LDX.W Obj_VAR2,Y              ;$05C720 |
    LDA.W AbilityTable,X          ;$05C723 |
    CMP.W #$0016                  ;$05C726 |
    BNE CODE_05C72C               ;$05C729 |
    RTL                           ;$05C72B |

CODE_05C72C:
    TYX                           ;$05C72C |
    JML.L DestroyObject_L         ;$05C72D |


CODE_05C731:
    JSL.L CODE_FL_05E5D2          ;$05C731 |
    LDA.W Obj_YPosition,Y         ;$05C735 |
    CLC                           ;$05C738 |
    ADC.W #$0008                  ;$05C739 |
    STA.W Obj_YPosition,Y         ;$05C73C |
    LDA.L LOOSE_OP_05C787,X       ;$05C73F |
    STA.W Obj_DrawCallback,Y      ;$05C743 |
    LDA.W #$00C0                  ;$05C746 |
    STA.W Obj_ZLayer,Y            ;$05C749 |
    LDA.W #$5D78                  ;$05C74C |
    LDX.W #$00C5                  ;$05C74F |
    JSL.L SetObjSpriteMap          ;$05C752 |
    LDA.W #CODE_FL_00A6F1                  ;$05C756 |
    STA.W Obj_TickLoopCallback,Y  ;$05C759 |
    LDA.W #$0800                  ;$05C75C |
    STA.W Obj_YSpeed,Y            ;$05C75F |
    LDA.W #$0108                  ;$05C762 |
    JSL.L CODE_FL_00E169          ;$05C765 |
    LDA.W #$010A                  ;$05C769 |
    JSL.L CODE_FL_00E169          ;$05C76C |
    LDA.W #$020C                  ;$05C770 |
    JSL.L CODE_FL_00E169          ;$05C773 |
    LDA.W #$020E                  ;$05C777 |
    JSL.L CODE_FL_00E169          ;$05C77A |
    LDA.W #$0210                  ;$05C77E |
    JSL.L CODE_FL_00E169          ;$05C781 |
    JML.L DestroyUsedObject       ;$05C785 |
    db $2B,$B6,$81,$B6            ;$05C789 |

CODE_05C78D:
    JSL.L CODE_FL_05E5D2          ;$05C78D |
    LDA.W $36FA,X                 ;$05C791 |
    STA.B WorkRAM_Start           ;$05C794 |
    LDA.W $36F6,X                 ;$05C796 |
    ASL A                         ;$05C799 |
    TAX                           ;$05C79A |
    LDA.L DATA8_05C837,X          ;$05C79B |
    CLC                           ;$05C79F |
    ADC.B WorkRAM_Start           ;$05C7A0 |
    STA.W Obj_VAR1,Y              ;$05C7A2 |
    LDX.W #$0300                  ;$05C7A5 |
    JSL.L CODE_FL_059CC6          ;$05C7A8 |
    STA.W Obj_XSpeed,Y            ;$05C7AC |
    TXA                           ;$05C7AF |
    STA.W Obj_YSpeed,Y            ;$05C7B0 |
    LDA.W #$0040                  ;$05C7B3 |
    STA.W Obj_ZLayer,Y            ;$05C7B6 |
    LDA.W #CODE_FL_00A6F1                  ;$05C7B9 |
    STA.W Obj_TickLoopCallback,Y  ;$05C7BC |
    LDX.W Obj_VAR2,Y              ;$05C7BF |
    LDA.W $36FA,X                 ;$05C7C2 |
    STA.W Obj_VAR1,Y              ;$05C7C5 |
    LDA.W Wheelie_Rider           ;$05C7C8 |
    BEQ CODE_05C7D0               ;$05C7CB |
    JMP.W CODE_JP_05C812          ;$05C7CD |

CODE_05C7D0:
    LDA.W $7435,X                 ;$05C7D0 |
    BNE CODE_05C7F7               ;$05C7D3 |
    LDA.W #$B569                  ;$05C7D5 |
    STA.W Obj_DrawCallback,Y      ;$05C7D8 |
    LDA.W #$5E22                  ;$05C7DB |
    LDX.W #$00C5                  ;$05C7DE |
    JSL.L SetObjSpriteMap          ;$05C7E1 |
    LDA.W #$0202                  ;$05C7E5 |
    JSL.L CODE_FL_00E169          ;$05C7E8 |
    LDA.W #$0200                  ;$05C7EC |
    JSL.L CODE_FL_00E169          ;$05C7EF |
    JML.L DestroyUsedObject       ;$05C7F3 |

CODE_05C7F7:
    LDA.W #$B591                  ;$05C7F7 |
    STA.W Obj_DrawCallback,Y      ;$05C7FA |
    LDA.W #$5E32                  ;$05C7FD |
    LDX.W #$00C5                  ;$05C800 |
    JSL.L SetObjSpriteMap          ;$05C803 |
    LDA.W #$0400                  ;$05C807 |
    JSL.L CODE_FL_00E169          ;$05C80A |
    JML.L DestroyUsedObject       ;$05C80E |

CODE_JP_05C812:
    LDA.W #$C847                  ;$05C812 |
    LDX.W #$0005                  ;$05C815 |
    JSL.L CODE_FL_00E1B7          ;$05C818 |
    LDA.W #$B569                  ;$05C81C |
    STA.W Obj_DrawCallback,Y      ;$05C81F |
    LDA.W #$5E32                  ;$05C822 |
    LDX.W #$00C5                  ;$05C825 |
    JSL.L SetObjSpriteMap          ;$05C828 |
    LDA.W #$0402                  ;$05C82C |
    JSL.L CODE_FL_00E169          ;$05C82F |
    JML.L DestroyUsedObject       ;$05C833 |

DATA8_05C837:
    db $00,$80,$C7,$71,$AA,$6A,$00,$60;$05C837 |
    db $38,$8E,$55,$95,$00,$A0,$00,$00;$05C83F |
    LDA.W Wheelie_Rider           ;$05C847 |
    BNE CODE_05C852               ;$05C84A |
    LDX.B $39                     ;$05C84C |
    JML.L DestroyObject_L         ;$05C84E |

CODE_05C852:
    RTL                           ;$05C852 |

CODE_05C853:
    JSL.L CODE_FL_05E5D2          ;$05C853 |
    LDA.W $36FA,X                 ;$05C857 |
    STA.W Obj_VAR1,Y              ;$05C85A |
    LDA.W #$C8A3                  ;$05C85D |
    LDX.W #$0005                  ;$05C860 |
    JSL.L CODE_FL_00E1B7          ;$05C863 |
    LDA.W #$00C0                  ;$05C867 |
    STA.W Obj_ZLayer,Y            ;$05C86A |
    LDA.W #$5E22                  ;$05C86D |
    LDX.W #$00C5                  ;$05C870 |
    JSL.L SetObjSpriteMap          ;$05C873 |
    LDA.W #$A788                  ;$05C877 |
    STA.W Obj_TickLoopCallback,Y  ;$05C87A |
    LDA.W #$B569                  ;$05C87D |
    STA.W Obj_DrawCallback,Y      ;$05C880 |
    LDX.W Obj_VAR2,Y              ;$05C883 |
    LDA.W $7435,X                 ;$05C886 |
    BEQ CODE_05C891               ;$05C889 |
    LDA.W #$B591                  ;$05C88B |
    STA.W Obj_DrawCallback,Y      ;$05C88E |

CODE_05C891:
    LDA.W #$0404                  ;$05C891 |
    JSL.L CODE_FL_00E169          ;$05C894 |
    LDA.W #$0406                  ;$05C898 |
    JSL.L CODE_FL_00E169          ;$05C89B |
    JML.L DestroyUsedObject       ;$05C89F |
    LDX.W #$0000                  ;$05C8A3 |
    LDY.W #$0006                  ;$05C8A6 |
    LDA.W #$0004                  ;$05C8A9 |
    JSL.L CODE_FL_D018A9          ;$05C8AC |
    RTL                           ;$05C8B0 |

CODE_05C8B1:
    LDA.W #$C933                  ;$05C8B1 |
    LDX.W #$0005                  ;$05C8B4 |
    JSL.L CODE_FL_00E1B7          ;$05C8B7 |
    LDA.W #$00C0                  ;$05C8BB |
    STA.W Obj_ZLayer,Y            ;$05C8BE |
    LDX.W Obj_VAR2,Y              ;$05C8C1 |
    INC.W $7515,X                 ;$05C8C4 |
    LDX.W Obj_VAR0,Y              ;$05C8C7 |
    LDA.L DATA16_05C8E8,X         ;$05C8CA |
    STA.W Obj_DrawCallback,Y      ;$05C8CE |
    LDA.L DATA16_05C8EE,X         ;$05C8D1 |
    STA.W Obj_SpriteMapAddr,Y     ;$05C8D5 |
    LDA.W #$00C5                  ;$05C8D8 |
    STA.W Obj_SpriteMapBank,Y     ;$05C8DB |
    LDA.L DATA16_05C8F4,X         ;$05C8DE |
    STA.W Obj_VAR3,Y              ;$05C8E2 |
    JMP.W CODE_JP_05C8FA          ;$05C8E5 |

DATA16_05C8E8:
    dw $AB78,$B6B7,$AB78          ;$05C8E8 |

DATA16_05C8EE:
    dw $5DA4,$5DCE,$5DA4          ;$05C8EE |

DATA16_05C8F4:
    dw $000A,$000A,$000A          ;$05C8F4 |

CODE_JP_05C8FA:
    JSL.L CODE_FL_05E5D2          ;$05C8FA |
    LDX.W Obj_VAR2,Y              ;$05C8FE |
    LDA.W $34C5,X                 ;$05C901 |
    BPL CODE_05C90C               ;$05C904 |
    LDA.W #$06B4                  ;$05C906 |
    STA.W $34C5,X                 ;$05C909 |

CODE_05C90C:
    LDA.W Obj_VAR3,Y              ;$05C90C |
    STA.W Obj_Pose,Y              ;$05C90F |
    JSL.L CODE_FL_00E091          ;$05C912 |
    LDX.W Obj_VAR2,Y              ;$05C916 |
    LDA.W $7491,X                 ;$05C919 |
    CMP.W #$0000                  ;$05C91C |
    BEQ CODE_05C92A               ;$05C91F |
    LDA.W #$07FF                  ;$05C921 |
    JSL.L CODE_FL_00E169          ;$05C924 |
    BRA CODE_JP_05C8FA            ;$05C928 |

CODE_05C92A:
    LDA.W #$03FF                  ;$05C92A |
    JSL.L CODE_FL_00E169          ;$05C92D |
    BRA CODE_JP_05C8FA            ;$05C931 |
    LDX.W Obj_VAR2,Y              ;$05C933 |
    LDA.W $36C6,X                 ;$05C936 |
    BNE CODE_05C956               ;$05C939 |
    LDA.W Obj_VAR0,Y              ;$05C93B |
    CMP.W #$0004                  ;$05C93E |
    BNE CODE_05C945               ;$05C941 |
    BRA CODE_05C94D               ;$05C943 |

CODE_05C945:
    LDA.W AbilityTable,X          ;$05C945 |
    CMP.W #$000C                  ;$05C948 |
    BNE CODE_05C956               ;$05C94B |

CODE_05C94D:
    LDA.W $7509,X                 ;$05C94D |
    CMP.W #$0010                  ;$05C950 |
    BCC CODE_05C956               ;$05C953 |
    RTL                           ;$05C955 |

CODE_05C956:
    STZ.W $7515,X                 ;$05C956 |
    TYX                           ;$05C959 |
    JML.L DestroyObject_L         ;$05C95A |

CODE_05C95E:
    LDA.W #$00C0                  ;$05C95E |
    STA.W Obj_ZLayer,Y            ;$05C961 |
    TYX                           ;$05C964 |
    STZ.W Obj_XPosition,X         ;$05C965 |
    STZ.W Obj_XPositionFraction,X ;$05C968 |
    STZ.W Obj_YPosition,X         ;$05C96B |
    STZ.W Obj_YPositionFraction,X ;$05C96E |
    LDX.W Obj_VAR0,Y              ;$05C971 |
    JMP.W (PTR16_05C977,X)        ;$05C974 |
PTR16_05C977:
    dw CODE_05C983                ;$05C977 |
    dw CODE_05CA43                ;$05C979 |
    dw CODE_05CB0A                ;$05C97B |
    dw CODE_05CBFD                ;$05C97D |
    dw CODE_05CC79                ;$05C97F |
    dw CODE_05CCC9                ;$05C981 |

CODE_05C983:
    LDA.W #$9AEA                  ;$05C983 |
    LDX.W #$00C5                  ;$05C986 |
    JSL.L SetObjSpriteMap          ;$05C989 |
    LDA.W #$A87F                  ;$05C98D |
    STA.W Obj_TickLoopCallback,Y  ;$05C990 |
    LDX.W Obj_VAR2,Y              ;$05C993 |
    LDA.W $7435,X                 ;$05C996 |
    BEQ CODE_05C9B7               ;$05C999 |
    LDA.W #$0000                  ;$05C99B |
    STA.W $76D1                   ;$05C99E |
    LDA.W #$0036                  ;$05C9A1 |
    JSL.L CODE_FL_03987F          ;$05C9A4 |
    LDA.W #$0002                  ;$05C9A8 |
    STA.W $76D1                   ;$05C9AB |
    LDA.W #$0036                  ;$05C9AE |
    JSL.L CODE_FL_03987F          ;$05C9B1 |
    BRA CODE_05C9D1               ;$05C9B5 |

CODE_05C9B7:
    LDA.W #$0000                  ;$05C9B7 |
    STA.W $76D1                   ;$05C9BA |
    LDA.W #$0029                  ;$05C9BD |
    JSL.L CODE_FL_03987F          ;$05C9C0 |
    LDA.W #$0002                  ;$05C9C4 |
    STA.W $76D1                   ;$05C9C7 |
    LDA.W #$0029                  ;$05C9CA |
    JSL.L CODE_FL_03987F          ;$05C9CD |

CODE_05C9D1:
    LDA.W #$020F                  ;$05C9D1 |
    JSL.L CODE_FL_00E169          ;$05C9D4 |
    LDA.W #$0211                  ;$05C9D8 |
    JSL.L CODE_FL_00E169          ;$05C9DB |
    LDA.W #$0002                  ;$05C9DF |
    LDX.W #$0078                  ;$05C9E2 |
    JSL.L CODE_FL_009AEB          ;$05C9E5 |
    LDA.W #$0002                  ;$05C9E9 |
    LDX.W #$0078                  ;$05C9EC |
    JSL.L CODE_FL_009AEB          ;$05C9EF |
    LDA.W #$0002                  ;$05C9F3 |
    LDX.W #$0078                  ;$05C9F6 |
    JSL.L CODE_FL_009AEB          ;$05C9F9 |
    LDA.W #$16FF                  ;$05C9FD |
    JSL.L CODE_FL_00E169          ;$05CA00 |
    LDA.W #$0211                  ;$05CA04 |
    JSL.L CODE_FL_00E169          ;$05CA07 |
    LDA.W #$FFFF                  ;$05CA0B |
    STA.W Obj_Pose,Y              ;$05CA0E |
    LDX.W Obj_VAR2,Y              ;$05CA11 |
    INC.W $7509,X                 ;$05CA14 |
    LDA.W #$CA2F                  ;$05CA17 |
    LDX.W #$0005                  ;$05CA1A |
    JSL.L CODE_FL_00E1B7          ;$05CA1D |
    JSL.L CODE_FL_00E0EB          ;$05CA21 |
    LDX.W Obj_VAR2,Y              ;$05CA25 |
    INC.W $7509,X                 ;$05CA28 |
    JML.L DestroyUsedObject       ;$05CA2B |
    LDX.W Obj_VAR2,Y              ;$05CA2F |
    LDA.W $7435,X                 ;$05CA32 |
    PHP                           ;$05CA35 |
    LDA.W #$017E                  ;$05CA36 |
    PLP                           ;$05CA39 |
    BEQ CODE_05CA3F               ;$05CA3A |
    LDA.W #$009C                  ;$05CA3C |

CODE_05CA3F:
    STA.W Obj_Pose,X              ;$05CA3F |
    RTL                           ;$05CA42 |

CODE_05CA43:
    JSL.L CODE_FL_05E5D2          ;$05CA43 |
    LDA.W #$0100                  ;$05CA47 |
    JSL.L CallRNG_ModA            ;$05CA4A |
    XBA                           ;$05CA4E |
    LDY.B $39                     ;$05CA4F |
    STA.W Obj_VAR1,Y              ;$05CA51 |
    LDX.W #$0200                  ;$05CA54 |
    JSL.L CODE_FL_059CC6          ;$05CA57 |
    STA.W Obj_XSpeed,Y            ;$05CA5B |
    TXA                           ;$05CA5E |
    STA.W Obj_YSpeed,Y            ;$05CA5F |
    LDX.W Obj_VAR2,Y              ;$05CA62 |
    LDA.W Obj_VAR2,X              ;$05CA65 |
    STA.W Obj_VAR2,Y              ;$05CA68 |
    TAX                           ;$05CA6B |
    LDA.W $7435,X                 ;$05CA6C |
    BEQ CODE_05CA74               ;$05CA6F |
    JMP.W CODE_JP_05CABC          ;$05CA71 |

CODE_05CA74:
    LDA.W #$5E80                  ;$05CA74 |
    LDX.W #$00C5                  ;$05CA77 |
    JSL.L SetObjSpriteMap          ;$05CA7A |
    LDA.W #$0004                  ;$05CA7E |
    STA.W Obj_VAR8,Y              ;$05CA81 |

CODE_JP_05CA84:
    LDA.W #$0104                  ;$05CA84 |
    JSL.L CODE_FL_00E169          ;$05CA87 |
    LDA.W #$0105                  ;$05CA8B |
    JSL.L CODE_FL_00E169          ;$05CA8E |
    TYX                           ;$05CA92 |
    DEC.W Obj_VAR8,X              ;$05CA93 |
    BEQ CODE_05CA9B               ;$05CA96 |
    JMP.W CODE_JP_05CA84          ;$05CA98 |

CODE_05CA9B:
    LDA.W #$0004                  ;$05CA9B |
    STA.W Obj_VAR8,Y              ;$05CA9E |

CODE_JP_05CAA1:
    LDA.W #$0106                  ;$05CAA1 |
    JSL.L CODE_FL_00E169          ;$05CAA4 |
    LDA.W #$0107                  ;$05CAA8 |
    JSL.L CODE_FL_00E169          ;$05CAAB |
    TYX                           ;$05CAAF |
    DEC.W Obj_VAR8,X              ;$05CAB0 |
    BEQ CODE_05CAB8               ;$05CAB3 |
    JMP.W CODE_JP_05CAA1          ;$05CAB5 |

CODE_05CAB8:
    JML.L DestroyUsedObject       ;$05CAB8 |

CODE_JP_05CABC:
    LDA.W #$5E98                  ;$05CABC |
    LDX.W #$00C5                  ;$05CABF |
    JSL.L SetObjSpriteMap          ;$05CAC2 |
    LDA.W #$B5B9                  ;$05CAC6 |
    STA.W Obj_DrawCallback,Y      ;$05CAC9 |
    LDA.W #$0004                  ;$05CACC |
    STA.W Obj_VAR8,Y              ;$05CACF |

CODE_JP_05CAD2:
    LDA.W #$0104                  ;$05CAD2 |
    JSL.L CODE_FL_00E169          ;$05CAD5 |
    LDA.W #$0105                  ;$05CAD9 |
    JSL.L CODE_FL_00E169          ;$05CADC |
    TYX                           ;$05CAE0 |
    DEC.W Obj_VAR8,X              ;$05CAE1 |
    BEQ CODE_05CAE9               ;$05CAE4 |
    JMP.W CODE_JP_05CAD2          ;$05CAE6 |

CODE_05CAE9:
    LDA.W #$0004                  ;$05CAE9 |
    STA.W Obj_VAR8,Y              ;$05CAEC |

CODE_JP_05CAEF:
    LDA.W #$0106                  ;$05CAEF |
    JSL.L CODE_FL_00E169          ;$05CAF2 |
    LDA.W #$0107                  ;$05CAF6 |
    JSL.L CODE_FL_00E169          ;$05CAF9 |
    TYX                           ;$05CAFD |
    DEC.W Obj_VAR8,X              ;$05CAFE |
    BEQ CODE_05CB06               ;$05CB01 |
    JMP.W CODE_JP_05CAEF          ;$05CB03 |

CODE_05CB06:
    JML.L DestroyUsedObject       ;$05CB06 |

CODE_05CB0A:
    JSL.L CODE_FL_05E5D2          ;$05CB0A |
    LDA.W $36FA,X                 ;$05CB0E |
    STA.W Obj_VAR1,Y              ;$05CB11 |
    LDA.W #$0280                  ;$05CB14 |
    EOR.W #$FFFF                  ;$05CB17 |
    INC A                         ;$05CB1A |
    STA.W Obj_XSpeed,Y            ;$05CB1B |
    LDA.W #$FB00                  ;$05CB1E |
    STA.W Obj_YSpeed,Y            ;$05CB21 |
    LDA.W #$0040                  ;$05CB24 |
    STA.W Obj_YAcceleration,Y     ;$05CB27 |
    LDA.W #$A788                  ;$05CB2A |
    STA.W Obj_TickLoopCallback,Y  ;$05CB2D |
    LDX.W Obj_VAR2,Y              ;$05CB30 |
    LDA.W $7435,X                 ;$05CB33 |
    BNE CODE_05CB86               ;$05CB36 |
    LDA.W #$B52B                  ;$05CB38 |
    STA.W Obj_DrawCallback,Y      ;$05CB3B |
    LDA.W #$CBCB                  ;$05CB3E |
    LDX.W #$0005                  ;$05CB41 |
    JSL.L CODE_FL_00E1B7          ;$05CB44 |
    LDA.W #$0074                  ;$05CB48 |
    LDX.W #$000C                  ;$05CB4B |
    JSL.L CODE_FL_00E193          ;$05CB4E |
    LDA.W #$0078                  ;$05CB52 |
    LDX.W #$000C                  ;$05CB55 |
    JSL.L CODE_FL_00E193          ;$05CB58 |
    LDA.W #$0004                  ;$05CB5C |
    STA.W Obj_VAR8,Y              ;$05CB5F |

CODE_JP_05CB62:
    LDA.W #$02FF                  ;$05CB62 |
    JSL.L CODE_FL_00E169          ;$05CB65 |
    LDA.W #$0078                  ;$05CB69 |
    LDX.W #$0002                  ;$05CB6C |
    JSL.L CODE_FL_00E193          ;$05CB6F |
    TYX                           ;$05CB73 |
    DEC.W Obj_VAR8,X              ;$05CB74 |
    BEQ CODE_05CB7C               ;$05CB77 |
    JMP.W CODE_JP_05CB62          ;$05CB79 |


CODE_05CB7C:
    LDX.W Obj_VAR2,Y              ;$05CB7C |
    INC.W Obj_VAR4,X              ;$05CB7F |
    JML.L DestroyUsedObject       ;$05CB82 |


CODE_05CB86:
    LDA.W #$B4CA                  ;$05CB86 |
    STA.W Obj_DrawCallback,Y      ;$05CB89 |
    LDA.W #$CBF0                  ;$05CB8C |
    LDX.W #$0005                  ;$05CB8F |
    JSL.L CODE_FL_00E1B7          ;$05CB92 |
    LDA.W #$0C24                  ;$05CB96 |
    JSL.L CODE_FL_00E169          ;$05CB99 |
    LDA.W #$0C28                  ;$05CB9D |
    JSL.L CODE_FL_00E169          ;$05CBA0 |
    LDA.W #$0004                  ;$05CBA4 |
    STA.W Obj_VAR8,Y              ;$05CBA7 |

CODE_JP_05CBAA:
    LDA.W #$02FF                  ;$05CBAA |
    JSL.L CODE_FL_00E169          ;$05CBAD |
    LDA.W #$0228                  ;$05CBB1 |
    JSL.L CODE_FL_00E169          ;$05CBB4 |
    TYX                           ;$05CBB8 |
    DEC.W Obj_VAR8,X              ;$05CBB9 |
    BEQ CODE_05CBC1               ;$05CBBC |
    JMP.W CODE_JP_05CBAA          ;$05CBBE |


CODE_05CBC1:
    LDX.W Obj_VAR2,Y              ;$05CBC1 |
    INC.W Obj_VAR4,X              ;$05CBC4 |
    JML.L DestroyUsedObject       ;$05CBC7 |

    LDA.W Obj_Pose,Y              ;$05CBCB |
    CMP.W #$FFFF                  ;$05CBCE |
    BEQ CODE_05CBEF               ;$05CBD1 |
    JSL.L CODE_FL_059A63          ;$05CBD3 |
    LDY.B $39                     ;$05CBD7 |
    LDA.W Obj_Pose,Y              ;$05CBD9 |
    ASL A                         ;$05CBDC |
    ASL A                         ;$05CBDD |
    TAY                           ;$05CBDE |
    LDA.B [$8A],Y                 ;$05CBDF |
    CMP.W #$FFFF                  ;$05CBE1 |
    BEQ CODE_05CBEF               ;$05CBE4 |
    LSR A                         ;$05CBE6 |
    AND.W #$3FFE                  ;$05CBE7 |
    TAY                           ;$05CBEA |
    JSL.L CODE_FL_059ADC          ;$05CBEB |

CODE_05CBEF:
    RTL                           ;$05CBEF |

    LDA.W Obj_Pose,Y              ;$05CBF0 |
    CMP.W #$FFFF                  ;$05CBF3 |
    BEQ CODE_05CBFC               ;$05CBF6 |
    JSL.L CODE_FL_059AFB          ;$05CBF8 |

CODE_05CBFC:
    RTL                           ;$05CBFC |


CODE_05CBFD:
    LDA.W #$0040                  ;$05CBFD |
    STA.W Obj_ZLayer,Y            ;$05CC00 |
    LDX.W Obj_VAR2,Y              ;$05CC03 |
    LDA.W $7435,X                 ;$05CC06 |
    BNE CODE_05CC42               ;$05CC09 |
    LDA.W #$5E80                  ;$05CC0B |
    LDX.W #$00C5                  ;$05CC0E |
    JSL.L SetObjSpriteMap          ;$05CC11 |
    JSL.L CODE_FL_05E5D2          ;$05CC15 |
    LDA.W Obj_YSpeed,X            ;$05CC19 |
    BPL CODE_05CC30               ;$05CC1C |
    LDA.W #$0400                  ;$05CC1E |
    JSL.L CODE_FL_00E169          ;$05CC21 |
    LDA.W #$0202                  ;$05CC25 |
    JSL.L CODE_FL_00E169          ;$05CC28 |
    JML.L DestroyUsedObject       ;$05CC2C |


CODE_05CC30:
    LDA.W #$0401                  ;$05CC30 |
    JSL.L CODE_FL_00E169          ;$05CC33 |
    LDA.W #$0203                  ;$05CC37 |
    JSL.L CODE_FL_00E169          ;$05CC3A |
    JML.L DestroyUsedObject       ;$05CC3E |


CODE_05CC42:
    LDA.W #$5E98                  ;$05CC42 |
    LDX.W #$00C5                  ;$05CC45 |
    JSL.L SetObjSpriteMap          ;$05CC48 |
    JSL.L CODE_FL_05E5D2          ;$05CC4C |
    LDA.W Obj_YSpeed,X            ;$05CC50 |
    BPL CODE_05CC67               ;$05CC53 |
    LDA.W #$0400                  ;$05CC55 |
    JSL.L CODE_FL_00E169          ;$05CC58 |
    LDA.W #$0202                  ;$05CC5C |
    JSL.L CODE_FL_00E169          ;$05CC5F |
    JML.L DestroyUsedObject       ;$05CC63 |


CODE_05CC67:
    LDA.W #$0401                  ;$05CC67 |
    JSL.L CODE_FL_00E169          ;$05CC6A |
    LDA.W #$0203                  ;$05CC6E |
    JSL.L CODE_FL_00E169          ;$05CC71 |
    JML.L DestroyUsedObject       ;$05CC75 |


CODE_05CC79:
    LDA.W #$0040                  ;$05CC79 |
    STA.W Obj_ZLayer,Y            ;$05CC7C |
    JSL.L CODE_FL_05E5D2          ;$05CC7F |
    LDX.W Obj_VAR2,Y              ;$05CC83 |
    LDA.W $7435,X                 ;$05CC86 |
    BNE CODE_05CCA7               ;$05CC89 |
    LDA.W #$5E80                  ;$05CC8B |
    LDX.W #$00C5                  ;$05CC8E |
    JSL.L SetObjSpriteMap          ;$05CC91 |
    LDA.W #$0200                  ;$05CC95 |
    JSL.L CODE_FL_00E169          ;$05CC98 |
    LDA.W #$0202                  ;$05CC9C |
    JSL.L CODE_FL_00E169          ;$05CC9F |
    JML.L DestroyUsedObject       ;$05CCA3 |

CODE_05CCA7:
    LDA.W #$B5B9                  ;$05CCA7 |
    STA.W Obj_DrawCallback,Y      ;$05CCAA |
    LDA.W #$5E98                  ;$05CCAD |
    LDX.W #$00C5                  ;$05CCB0 |
    JSL.L SetObjSpriteMap          ;$05CCB3 |
    LDA.W #$0200                  ;$05CCB7 |
    JSL.L CODE_FL_00E169          ;$05CCBA |
    LDA.W #$0202                  ;$05CCBE |
    JSL.L CODE_FL_00E169          ;$05CCC1 |
    JML.L DestroyUsedObject       ;$05CCC5 |

CODE_05CCC9:
    JSL.L CODE_FL_00E0EB          ;$05CCC9 |
    LDX.W Obj_VAR2,Y              ;$05CCCD |
    TXY                           ;$05CCD0 |
    JSL.L CODE_FL_03EB9A          ;$05CCD1 |
    JML.L DestroyUsedObject       ;$05CCD5 |

CODE_05CCD9:
    JSL.L CODE_FL_05E5D2          ;$05CCD9 |
    LDX.W Obj_VAR0,Y              ;$05CCDD |
    LDA.L DATA16_05CD3D,X         ;$05CCE0 |
    STA.W Obj_VAR1,Y              ;$05CCE4 |
    LDA.L DATA16_05CD45,X         ;$05CCE7 |
    CLC                           ;$05CCEB |
    ADC.W Obj_XPosition,Y         ;$05CCEC |
    STA.W Obj_XPosition,Y         ;$05CCEF |
    LDA.W #$FFE6                  ;$05CCF2 |
    CLC                           ;$05CCF5 |
    ADC.W Obj_YPosition,Y         ;$05CCF6 |
    STA.W Obj_YPosition,Y         ;$05CCF9 |
    LDA.W #$A788                  ;$05CCFC |
    STA.W Obj_TickLoopCallback,Y  ;$05CCFF |
    LDA.W #$9AEA                  ;$05CD02 |
    LDX.W #$00C5                  ;$05CD05 |
    JSL.L SetObjSpriteMap          ;$05CD08 |
    LDA.W #$0500                  ;$05CD0C |
    STA.W Obj_XSpeed,Y            ;$05CD0F |
    LDA.W #$FF80                  ;$05CD12 |
    STA.W Obj_XAcceleration,Y     ;$05CD15 |
    LDA.W #$0422                  ;$05CD18 |
    JSL.L CODE_FL_00E169          ;$05CD1B |
    LDA.W #$FF00                  ;$05CD1F |
    STA.W Obj_YSpeed,Y            ;$05CD22 |
    LDA.W #$0018                  ;$05CD25 |
    STA.W Obj_YAcceleration,Y     ;$05CD28 |
    LDA.W #$0423                  ;$05CD2B |
    JSL.L CODE_FL_00E169          ;$05CD2E |
    LDA.W #$0424                  ;$05CD32 |
    JSL.L CODE_FL_00E169          ;$05CD35 |
    JML.L DestroyUsedObject       ;$05CD39 |

DATA16_05CD3D:
    dw $4000,$C000,$4000,$C000    ;$05CD3D |

DATA16_05CD45:
    dw $000A,$0008,$FFF6,$FFF8    ;$05CD45 |

CODE_05CD4D:
    LDA.W Obj_VAR1,Y              ;$05CD4D |
    XBA                           ;$05CD50 |
    JSL.L CODE_FL_059D3C          ;$05CD51 |
    BCS CODE_05CD73               ;$05CD55 |
    LDA.W Obj_VAR1,Y              ;$05CD57 |
    AND.W #$001F                  ;$05CD5A |
    PHA                           ;$05CD5D |
    LDA.W Obj_VAR0,Y              ;$05CD5E |
    XBA                           ;$05CD61 |
    AND.W #$001F                  ;$05CD62 |
    TAX                           ;$05CD65 |
    LDA.W Obj_VAR0,Y              ;$05CD66 |
    AND.W #$001F                  ;$05CD69 |
    PLY                           ;$05CD6C |
    JSL.L CODE_FL_059D24          ;$05CD6D |
    LDY.B $39                     ;$05CD71 |

CODE_05CD73:
    LDA.W Obj_VAR3,Y              ;$05CD73 |
    BEQ CODE_05CD84               ;$05CD76 |
    JSL.L CODE_FL_00E17F          ;$05CD78 |
    JSL.L CODE_FL_059D66          ;$05CD7C |
    JML.L DestroyUsedObject       ;$05CD80 |

CODE_05CD84:
    LDA.W #$CD94                  ;$05CD84 |
    LDX.W #$0005                  ;$05CD87 |
    JSL.L CODE_FL_00E1B7          ;$05CD8A |

CODE_05CD8E:
    JSL.L CODE_FL_00E091          ;$05CD8E |
    BRA CODE_05CD8E               ;$05CD92 |
    LDA.W Obj_VAR3,Y              ;$05CD94 |
    BEQ CODE_05CDA2               ;$05CD97 |
    JSL.L CODE_FL_059D66          ;$05CD99 |
    TYX                           ;$05CD9D |
    JML.L DestroyObject_L         ;$05CD9E |

CODE_05CDA2:
    RTL                           ;$05CDA2 |

CODE_05CDA3:
    LDA.W Obj_VAR0,Y              ;$05CDA3 |
    JSL.L CODE_FL_059D3C          ;$05CDA6 |
    BCC CODE_05CDB4               ;$05CDAA |
    JSL.L CODE_FL_00E0AF          ;$05CDAC |
    JML.L DestroyUsedObject       ;$05CDB0 |


CODE_05CDB4:
    LDA.W #$001F                  ;$05CDB4 |
    LDX.W #$0000                  ;$05CDB7 |
    LDY.W #$0000                  ;$05CDBA |
    JSL.L CODE_FL_059D24          ;$05CDBD |
    JSL.L CODE_FL_00E097          ;$05CDC1 |
    LDA.W #$0000                  ;$05CDC5 |
    LDX.W #$0000                  ;$05CDC8 |
    LDY.W #$0000                  ;$05CDCB |
    JSL.L CODE_FL_059D24          ;$05CDCE |
    JSL.L CODE_FL_00E097          ;$05CDD2 |
    LDA.W #$001F                  ;$05CDD6 |
    LDX.W #$0000                  ;$05CDD9 |
    LDY.W #$0000                  ;$05CDDC |
    JSL.L CODE_FL_059D24          ;$05CDDF |
    JSL.L CODE_FL_00E097          ;$05CDE3 |
    JSL.L CODE_FL_059D66          ;$05CDE7 |
    JML.L DestroyUsedObject       ;$05CDEB |

CODE_05CDEF:
    LDX.W Obj_VAR0,Y              ;$05CDEF |
    JMP.W (PTR16_05CDF5,X)        ;$05CDF2 |
PTR16_05CDF5:
    dw CODE_05CE15                ;$05CDF5 |
    dw CODE_05CFCF                ;$05CDF7 |
    dw CODE_05D037                ;$05CDF9 |
    dw CODE_05D0B0                ;$05CDFB |
    dw CODE_05D13D                ;$05CDFD |
    dw CODE_05D1D2                ;$05CDFF |
    dw CODE_05D1F8                ;$05CE01 |
    dw CODE_05D218                ;$05CE03 |
    LDA.W Obj_VAR3,Y              ;$05CE05 |
    BNE CODE_05CE0B               ;$05CE08 |
    RTL                           ;$05CE0A |

CODE_05CE0B:
    JSL.L CODE_FL_059D66          ;$05CE0B |
    LDX.B $39                     ;$05CE0F |
    JML.L DestroyObject_L         ;$05CE11 |

CODE_05CE15:
    LDA.W #$CE05                  ;$05CE15 |
    LDX.W #$0005                  ;$05CE18 |
    JSL.L CODE_FL_00E1B7          ;$05CE1B |
    LDA.W #$0000                  ;$05CE1F |
    STA.W Obj_VAR3,Y              ;$05CE22 |
    LDA.W #$0007                  ;$05CE25 |
    JSL.L CODE_FL_059D3C          ;$05CE28 |
    BCC CODE_JP_05CE34            ;$05CE2C |

CODE_05CE2E:
    JSL.L CODE_FL_00E091          ;$05CE2E |
    BRA CODE_05CE2E               ;$05CE32 |


CODE_JP_05CE34:
    LDA.W #$001F                  ;$05CE34 |
    LDX.W #$001F                  ;$05CE37 |
    LDY.W #$0000                  ;$05CE3A |
    JSL.L CODE_FL_059D24          ;$05CE3D |
    JSL.L CODE_FL_00E097          ;$05CE41 |
    LDA.W #$0017                  ;$05CE45 |
    LDX.W #$001F                  ;$05CE48 |
    LDY.W #$0000                  ;$05CE4B |
    JSL.L CODE_FL_059D24          ;$05CE4E |
    JSL.L CODE_FL_00E097          ;$05CE52 |
    LDA.W #$000F                  ;$05CE56 |
    LDX.W #$001F                  ;$05CE59 |
    LDY.W #$0000                  ;$05CE5C |
    JSL.L CODE_FL_059D24          ;$05CE5F |
    JSL.L CODE_FL_00E097          ;$05CE63 |
    LDA.W #$0007                  ;$05CE67 |
    LDX.W #$001F                  ;$05CE6A |
    LDY.W #$0000                  ;$05CE6D |
    JSL.L CODE_FL_059D24          ;$05CE70 |
    JSL.L CODE_FL_00E097          ;$05CE74 |
    LDA.W #$0000                  ;$05CE78 |
    LDX.W #$001F                  ;$05CE7B |
    LDY.W #$0000                  ;$05CE7E |
    JSL.L CODE_FL_059D24          ;$05CE81 |
    JSL.L CODE_FL_00E097          ;$05CE85 |
    LDA.W #$0000                  ;$05CE89 |
    LDX.W #$001F                  ;$05CE8C |
    LDY.W #$0007                  ;$05CE8F |
    JSL.L CODE_FL_059D24          ;$05CE92 |
    JSL.L CODE_FL_00E097          ;$05CE96 |
    LDA.W #$0000                  ;$05CE9A |
    LDX.W #$001F                  ;$05CE9D |
    LDY.W #$000F                  ;$05CEA0 |
    JSL.L CODE_FL_059D24          ;$05CEA3 |
    JSL.L CODE_FL_00E097          ;$05CEA7 |
    LDA.W #$0000                  ;$05CEAB |
    LDX.W #$001F                  ;$05CEAE |
    LDY.W #$0017                  ;$05CEB1 |
    JSL.L CODE_FL_059D24          ;$05CEB4 |
    JSL.L CODE_FL_00E097          ;$05CEB8 |
    LDA.W #$0000                  ;$05CEBC |
    LDX.W #$001F                  ;$05CEBF |
    LDY.W #$001F                  ;$05CEC2 |
    JSL.L CODE_FL_059D24          ;$05CEC5 |
    JSL.L CODE_FL_00E097          ;$05CEC9 |
    LDA.W #$0000                  ;$05CECD |
    LDX.W #$0017                  ;$05CED0 |
    LDY.W #$001F                  ;$05CED3 |
    JSL.L CODE_FL_059D24          ;$05CED6 |
    JSL.L CODE_FL_00E097          ;$05CEDA |
    LDA.W #$0000                  ;$05CEDE |
    LDX.W #$000F                  ;$05CEE1 |
    LDY.W #$001F                  ;$05CEE4 |
    JSL.L CODE_FL_059D24          ;$05CEE7 |
    JSL.L CODE_FL_00E097          ;$05CEEB |
    LDA.W #$0000                  ;$05CEEF |
    LDX.W #$0007                  ;$05CEF2 |
    LDY.W #$001F                  ;$05CEF5 |
    JSL.L CODE_FL_059D24          ;$05CEF8 |
    JSL.L CODE_FL_00E097          ;$05CEFC |
    LDA.W #$0000                  ;$05CF00 |
    LDX.W #$0000                  ;$05CF03 |
    LDY.W #$001F                  ;$05CF06 |
    JSL.L CODE_FL_059D24          ;$05CF09 |
    JSL.L CODE_FL_00E097          ;$05CF0D |
    LDA.W #$0007                  ;$05CF11 |
    LDX.W #$0000                  ;$05CF14 |
    LDY.W #$001F                  ;$05CF17 |
    JSL.L CODE_FL_059D24          ;$05CF1A |
    JSL.L CODE_FL_00E097          ;$05CF1E |
    LDA.W #$000F                  ;$05CF22 |
    LDX.W #$0000                  ;$05CF25 |
    LDY.W #$001F                  ;$05CF28 |
    JSL.L CODE_FL_059D24          ;$05CF2B |
    JSL.L CODE_FL_00E097          ;$05CF2F |
    LDA.W #$0017                  ;$05CF33 |
    LDX.W #$0000                  ;$05CF36 |
    LDY.W #$001F                  ;$05CF39 |
    JSL.L CODE_FL_059D24          ;$05CF3C |
    JSL.L CODE_FL_00E097          ;$05CF40 |
    LDA.W #$001F                  ;$05CF44 |
    LDX.W #$0000                  ;$05CF47 |
    LDY.W #$001F                  ;$05CF4A |
    JSL.L CODE_FL_059D24          ;$05CF4D |
    JSL.L CODE_FL_00E097          ;$05CF51 |
    LDA.W #$001F                  ;$05CF55 |
    LDX.W #$0000                  ;$05CF58 |
    LDY.W #$0017                  ;$05CF5B |
    JSL.L CODE_FL_059D24          ;$05CF5E |
    JSL.L CODE_FL_00E097          ;$05CF62 |
    LDA.W #$001F                  ;$05CF66 |
    LDX.W #$0000                  ;$05CF69 |
    LDY.W #$000F                  ;$05CF6C |
    JSL.L CODE_FL_059D24          ;$05CF6F |
    JSL.L CODE_FL_00E097          ;$05CF73 |
    LDA.W #$001F                  ;$05CF77 |
    LDX.W #$0000                  ;$05CF7A |
    LDY.W #$0007                  ;$05CF7D |
    JSL.L CODE_FL_059D24          ;$05CF80 |
    JSL.L CODE_FL_00E097          ;$05CF84 |
    LDA.W #$001F                  ;$05CF88 |
    LDX.W #$0000                  ;$05CF8B |
    LDY.W #$0000                  ;$05CF8E |
    JSL.L CODE_FL_059D24          ;$05CF91 |
    JSL.L CODE_FL_00E097          ;$05CF95 |
    LDA.W #$001F                  ;$05CF99 |
    LDX.W #$0007                  ;$05CF9C |
    LDY.W #$0000                  ;$05CF9F |
    JSL.L CODE_FL_059D24          ;$05CFA2 |
    JSL.L CODE_FL_00E097          ;$05CFA6 |
    LDA.W #$001F                  ;$05CFAA |
    LDX.W #$000F                  ;$05CFAD |
    LDY.W #$0000                  ;$05CFB0 |
    JSL.L CODE_FL_059D24          ;$05CFB3 |
    JSL.L CODE_FL_00E097          ;$05CFB7 |
    LDA.W #$001F                  ;$05CFBB |
    LDX.W #$0017                  ;$05CFBE |
    LDY.W #$0000                  ;$05CFC1 |
    JSL.L CODE_FL_059D24          ;$05CFC4 |
    JSL.L CODE_FL_00E097          ;$05CFC8 |
    JMP.W CODE_JP_05CE34          ;$05CFCC |

CODE_05CFCF:
    LDA.W #$0000                  ;$05CFCF |
    STA.W Obj_VAR3,Y              ;$05CFD2 |
    LDA.W #$CE05                  ;$05CFD5 |
    LDX.W #$0005                  ;$05CFD8 |
    JSL.L CODE_FL_00E1B7          ;$05CFDB |
    JSL.L CODE_FL_059D66          ;$05CFDF |
    BCC CODE_JP_05CFEB            ;$05CFE3 |

CODE_05CFE5:
    JSL.L CODE_FL_00E091          ;$05CFE5 |
    BRA CODE_05CFE5               ;$05CFE9 |


CODE_JP_05CFEB:
    LDA.W #$0007                  ;$05CFEB |
    JSL.L CODE_FL_059D3C          ;$05CFEE |
    LDA.W #$001F                  ;$05CFF2 |
    LDX.W #$001F                  ;$05CFF5 |
    LDY.W #$001F                  ;$05CFF8 |
    JSL.L CODE_FL_059D24          ;$05CFFB |
    JSL.L CODE_FL_00E091          ;$05CFFF |
    LDA.W #$0000                  ;$05D003 |
    LDX.W #$0000                  ;$05D006 |
    LDY.W #$001F                  ;$05D009 |
    JSL.L CODE_FL_059D24          ;$05D00C |
    JSL.L CODE_FL_00E091          ;$05D010 |
    JSL.L CODE_FL_059D66          ;$05D014 |
    LDA.W #$0087                  ;$05D018 |
    JSL.L CODE_FL_059D3C          ;$05D01B |
    LDA.W #$0010                  ;$05D01F |
    LDX.W #$0010                  ;$05D022 |
    LDY.W #$0010                  ;$05D025 |
    JSL.L CODE_FL_059D24          ;$05D028 |
    JSL.L CODE_FL_00E091          ;$05D02C |
    JSL.L CODE_FL_059D66          ;$05D030 |
    JMP.W CODE_JP_05CFEB          ;$05D034 |

CODE_05D037:
    LDA.W #$0000                  ;$05D037 |
    STA.W Obj_VAR3,Y              ;$05D03A |
    LDA.W #$CE05                  ;$05D03D |
    LDX.W #$0005                  ;$05D040 |
    JSL.L CODE_FL_00E1B7          ;$05D043 |
    JSL.L CODE_FL_059D66          ;$05D047 |
    BCC CODE_JP_05D053            ;$05D04B |

CODE_05D04D:
    JSL.L CODE_FL_00E091          ;$05D04D |
    BRA CODE_05D04D               ;$05D051 |


CODE_JP_05D053:
    LDA.W #$0007                  ;$05D053 |
    JSL.L CODE_FL_059D3C          ;$05D056 |
    LDA.W #$0000                  ;$05D05A |
    LDX.W #$0000                  ;$05D05D |
    LDY.W #$001F                  ;$05D060 |
    JSL.L CODE_FL_059D24          ;$05D063 |
    JSL.L CODE_FL_00E091          ;$05D067 |
    LDA.W #$0000                  ;$05D06B |
    LDX.W #$001F                  ;$05D06E |
    LDY.W #$0000                  ;$05D071 |
    JSL.L CODE_FL_059D24          ;$05D074 |
    JSL.L CODE_FL_00E091          ;$05D078 |
    LDA.W #$001F                  ;$05D07C |
    LDX.W #$0000                  ;$05D07F |
    LDY.W #$0000                  ;$05D082 |
    JSL.L CODE_FL_059D24          ;$05D085 |
    JSL.L CODE_FL_00E091          ;$05D089 |
    JSL.L CODE_FL_059D66          ;$05D08D |
    LDA.W #$0087                  ;$05D091 |
    JSL.L CODE_FL_059D3C          ;$05D094 |
    LDA.W #$0010                  ;$05D098 |
    LDX.W #$0010                  ;$05D09B |
    LDY.W #$0010                  ;$05D09E |
    JSL.L CODE_FL_059D24          ;$05D0A1 |
    JSL.L CODE_FL_00E091          ;$05D0A5 |
    JSL.L CODE_FL_059D66          ;$05D0A9 |
    JMP.W CODE_JP_05D053          ;$05D0AD |

CODE_05D0B0:
    LDA.W #$CE05                  ;$05D0B0 |
    LDX.W #$0005                  ;$05D0B3 |
    JSL.L CODE_FL_00E1B7          ;$05D0B6 |
    LDA.W #$0000                  ;$05D0BA |
    STA.W Obj_VAR3,Y              ;$05D0BD |
    LDA.W #$0007                  ;$05D0C0 |
    JSL.L CODE_FL_059D3C          ;$05D0C3 |
    BCC CODE_JP_05D0CF            ;$05D0C7 |

CODE_05D0C9:
    JSL.L CODE_FL_00E091          ;$05D0C9 |
    BRA CODE_05D0C9               ;$05D0CD |


CODE_JP_05D0CF:
    LDA.W #$001F                  ;$05D0CF |
    LDX.W #$001F                  ;$05D0D2 |
    LDY.W #$001F                  ;$05D0D5 |
    JSL.L CODE_FL_059D24          ;$05D0D8 |
    JSL.L CODE_FL_00E091          ;$05D0DC |
    LDA.W #$0000                  ;$05D0E0 |
    LDX.W #$0000                  ;$05D0E3 |
    LDY.W #$001F                  ;$05D0E6 |
    JSL.L CODE_FL_059D24          ;$05D0E9 |
    JSL.L CODE_FL_00E091          ;$05D0ED |
    LDA.W #$001F                  ;$05D0F1 |
    LDX.W #$0000                  ;$05D0F4 |
    LDY.W #$0000                  ;$05D0F7 |
    JSL.L CODE_FL_059D24          ;$05D0FA |
    JSL.L CODE_FL_00E091          ;$05D0FE |
    JSL.L CODE_FL_059D66          ;$05D102 |
    LDA.W #$0087                  ;$05D106 |
    JSL.L CODE_FL_059D3C          ;$05D109 |
    LDA.W #$001F                  ;$05D10D |
    LDX.W #$001F                  ;$05D110 |
    LDY.W #$001F                  ;$05D113 |
    JSL.L CODE_FL_059D24          ;$05D116 |
    JSL.L CODE_FL_00E091          ;$05D11A |
    JSL.L CODE_FL_059D66          ;$05D11E |
    LDA.W #$0007                  ;$05D122 |
    JSL.L CODE_FL_059D3C          ;$05D125 |
    LDA.W #$0000                  ;$05D129 |
    LDX.W #$0000                  ;$05D12C |
    LDY.W #$0000                  ;$05D12F |
    JSL.L CODE_FL_059D24          ;$05D132 |
    JSL.L CODE_FL_00E091          ;$05D136 |
    JMP.W CODE_JP_05D0CF          ;$05D13A |

CODE_05D13D:
    LDA.W #$CE05                  ;$05D13D |
    LDX.W #$0005                  ;$05D140 |
    JSL.L CODE_FL_00E1B7          ;$05D143 |
    LDA.W #$0007                  ;$05D147 |
    JSL.L CODE_FL_059D3C          ;$05D14A |
    BCC CODE_05D154               ;$05D14E |
    JML.L DestroyUsedObject       ;$05D150 |


CODE_05D154:
    LDA.W #$0002                  ;$05D154 |
    STA.W Obj_VAR8,Y              ;$05D157 |

CODE_JP_05D15A:
    LDA.W #$001F                  ;$05D15A |
    LDX.W #$001F                  ;$05D15D |
    LDY.W #$001F                  ;$05D160 |
    JSL.L CODE_FL_059D24          ;$05D163 |
    JSL.L CODE_FL_00E091          ;$05D167 |
    LDA.W #$0000                  ;$05D16B |
    LDX.W #$0000                  ;$05D16E |
    LDY.W #$001F                  ;$05D171 |
    JSL.L CODE_FL_059D24          ;$05D174 |
    JSL.L CODE_FL_00E091          ;$05D178 |
    LDA.W #$001F                  ;$05D17C |
    LDX.W #$0000                  ;$05D17F |
    LDY.W #$0000                  ;$05D182 |
    JSL.L CODE_FL_059D24          ;$05D185 |
    JSL.L CODE_FL_00E091          ;$05D189 |
    JSL.L CODE_FL_059D66          ;$05D18D |
    LDA.W #$0087                  ;$05D191 |
    JSL.L CODE_FL_059D3C          ;$05D194 |
    LDA.W #$001F                  ;$05D198 |
    LDX.W #$001F                  ;$05D19B |
    LDY.W #$001F                  ;$05D19E |
    JSL.L CODE_FL_059D24          ;$05D1A1 |
    JSL.L CODE_FL_00E091          ;$05D1A5 |
    JSL.L CODE_FL_059D66          ;$05D1A9 |
    LDA.W #$0007                  ;$05D1AD |
    JSL.L CODE_FL_059D3C          ;$05D1B0 |
    LDA.W #$0000                  ;$05D1B4 |
    LDX.W #$0000                  ;$05D1B7 |
    LDY.W #$0000                  ;$05D1BA |
    JSL.L CODE_FL_059D24          ;$05D1BD |
    JSL.L CODE_FL_00E091          ;$05D1C1 |
    TYX                           ;$05D1C5 |
    DEC.W Obj_VAR8,X              ;$05D1C6 |
    BEQ CODE_05D1CE               ;$05D1C9 |
    JMP.W CODE_JP_05D15A          ;$05D1CB |

CODE_05D1CE:
    JML.L DestroyUsedObject       ;$05D1CE |

CODE_05D1D2:
    LDA.W #$0007                  ;$05D1D2 |
    JSL.L CODE_FL_059D3C          ;$05D1D5 |
    BCC CODE_05D1DF               ;$05D1D9 |
    JML.L DestroyUsedObject       ;$05D1DB |


CODE_05D1DF:
    LDA.W #$001F                  ;$05D1DF |
    LDX.W #$001F                  ;$05D1E2 |
    LDY.W #$001F                  ;$05D1E5 |
    JSL.L CODE_FL_059D24          ;$05D1E8 |
    JSL.L CODE_FL_00E091          ;$05D1EC |
    JSL.L CODE_FL_059D66          ;$05D1F0 |
    JML.L DestroyUsedObject       ;$05D1F4 |

CODE_05D1F8:
    LDA.W #$0007                  ;$05D1F8 |
    JSL.L CODE_FL_059D3C          ;$05D1FB |
    LDA.W #$001F                  ;$05D1FF |
    LDX.W #$0000                  ;$05D202 |
    LDY.W #$0000                  ;$05D205 |
    JSL.L CODE_FL_059D24          ;$05D208 |
    JSL.L CODE_FL_00E097          ;$05D20C |
    JSL.L CODE_FL_059D66          ;$05D210 |
    JML.L DestroyUsedObject       ;$05D214 |


CODE_05D218:
    LDA.W #$0007                  ;$05D218 |
    JSL.L CODE_FL_059D3C          ;$05D21B |
    LDA.W #$0008                  ;$05D21F |
    STA.W Obj_VAR8,Y              ;$05D222 |

CODE_JP_05D225:
    LDA.W #$001F                  ;$05D225 |
    LDX.W #$0000                  ;$05D228 |
    LDY.W #$0000                  ;$05D22B |
    JSL.L CODE_FL_059D24          ;$05D22E |
    JSL.L CODE_FL_00E091          ;$05D232 |
    LDA.W #$0000                  ;$05D236 |
    LDX.W #$0000                  ;$05D239 |
    LDY.W #$0000                  ;$05D23C |
    JSL.L CODE_FL_059D24          ;$05D23F |
    JSL.L CODE_FL_00E091          ;$05D243 |
    TYX                           ;$05D247 |
    DEC.W Obj_VAR8,X              ;$05D248 |
    BEQ CODE_05D250               ;$05D24B |
    JMP.W CODE_JP_05D225          ;$05D24D |

CODE_05D250:
    JSL.L CODE_FL_059D66          ;$05D250 |
    JML.L DestroyUsedObject       ;$05D254 |

CODE_05D258:
    LDX.W Obj_VAR2,Y              ;$05D258 |
    LDA.W Obj_VAR2,X              ;$05D25B |
    AND.W #$00FF                  ;$05D25E |
    TAX                           ;$05D261 |
    LDA.W Obj_XPositionMirror,X   ;$05D262 |
    STA.W Obj_XPosition,Y         ;$05D265 |
    LDA.W Obj_YPositionMirror,X   ;$05D268 |
    STA.W Obj_YPosition,Y         ;$05D26B |
    LDA.W #$00C0                  ;$05D26E |
    STA.W Obj_ZLayer,Y            ;$05D271 |
    LDA.W #$5EB0                  ;$05D274 |
    LDX.W #$00C5                  ;$05D277 |
    JSL.L SetObjSpriteMap          ;$05D27A |
    LDA.W #$A788                  ;$05D27E |
    STA.W Obj_TickLoopCallback,Y  ;$05D281 |
    LDA.W #$0CFF                  ;$05D284 |
    JSL.L CODE_FL_00E169          ;$05D287 |
    LDA.W #$0004                  ;$05D28B |
    STA.W Obj_VAR8,Y              ;$05D28E |

CODE_JP_05D291:
    LDA.W #$FF80                  ;$05D291 |
    LDX.W #$0080                  ;$05D294 |
    JSL.L CODE_FL_00E539          ;$05D297 |
    LDA.W #$0100                  ;$05D29B |
    JSL.L CODE_FL_00E169          ;$05D29E |
    LDA.W #$01FF                  ;$05D2A2 |
    JSL.L CODE_FL_00E169          ;$05D2A5 |
    LDA.W #$0100                  ;$05D2A9 |
    JSL.L CODE_FL_00E169          ;$05D2AC |
    LDA.W #$01FF                  ;$05D2B0 |
    JSL.L CODE_FL_00E169          ;$05D2B3 |
    LDA.W #$0100                  ;$05D2B7 |
    LDX.W #$0000                  ;$05D2BA |
    JSL.L CODE_FL_00E539          ;$05D2BD |
    LDA.W #$0101                  ;$05D2C1 |
    JSL.L CODE_FL_00E169          ;$05D2C4 |
    LDA.W #$01FF                  ;$05D2C8 |
    JSL.L CODE_FL_00E169          ;$05D2CB |
    LDA.W #$0100                  ;$05D2CF |
    JSL.L CODE_FL_00E169          ;$05D2D2 |
    LDA.W #$01FF                  ;$05D2D6 |
    JSL.L CODE_FL_00E169          ;$05D2D9 |
    LDA.W #$0000                  ;$05D2DD |
    LDX.W #$0000                  ;$05D2E0 |
    JSL.L CODE_FL_00E539          ;$05D2E3 |
    LDA.W #$0102                  ;$05D2E7 |
    JSL.L CODE_FL_00E169          ;$05D2EA |
    LDA.W #$01FF                  ;$05D2EE |
    JSL.L CODE_FL_00E169          ;$05D2F1 |
    LDA.W #$0100                  ;$05D2F5 |
    JSL.L CODE_FL_00E169          ;$05D2F8 |
    LDA.W #$01FF                  ;$05D2FC |
    JSL.L CODE_FL_00E169          ;$05D2FF |
    LDA.W #$FF80                  ;$05D303 |
    LDX.W #$FF80                  ;$05D306 |
    JSL.L CODE_FL_00E539          ;$05D309 |
    LDA.W #$0100                  ;$05D30D |
    JSL.L CODE_FL_00E169          ;$05D310 |
    LDA.W #$01FF                  ;$05D314 |
    JSL.L CODE_FL_00E169          ;$05D317 |
    LDA.W #$0101                  ;$05D31B |
    JSL.L CODE_FL_00E169          ;$05D31E |
    LDA.W #$01FF                  ;$05D322 |
    JSL.L CODE_FL_00E169          ;$05D325 |
    LDA.W #$0000                  ;$05D329 |
    LDX.W #$0000                  ;$05D32C |
    JSL.L CODE_FL_00E539          ;$05D32F |
    LDA.W #$0100                  ;$05D333 |
    JSL.L CODE_FL_00E169          ;$05D336 |
    LDA.W #$01FF                  ;$05D33A |
    JSL.L CODE_FL_00E169          ;$05D33D |
    TYX                           ;$05D341 |
    DEC.W Obj_VAR8,X              ;$05D342 |
    BEQ CODE_05D34A               ;$05D345 |
    JMP.W CODE_JP_05D291          ;$05D347 |

CODE_05D34A:
    LDA.W #$0004                  ;$05D34A |
    STA.W Obj_VAR8,Y              ;$05D34D |

CODE_JP_05D350:
    LDA.W #$0400                  ;$05D350 |
    JSL.L CODE_FL_00E169          ;$05D353 |
    LDA.W #$04FF                  ;$05D357 |
    JSL.L CODE_FL_00E169          ;$05D35A |
    TYX                           ;$05D35E |
    DEC.W Obj_VAR8,X              ;$05D35F |
    BEQ CODE_05D367               ;$05D362 |
    JMP.W CODE_JP_05D350          ;$05D364 |

CODE_05D367:
    JML.L DestroyUsedObject       ;$05D367 |


CODE_05D36B:
    JSL.L CODE_FL_05E5D2          ;$05D36B |
    LDA.W Obj_VAR1,Y              ;$05D36F |
    EOR.W #$8000                  ;$05D372 |
    STA.W Obj_VAR1,Y              ;$05D375 |
    LDA.W #$0080                  ;$05D378 |
    STA.W Obj_ZLayer,Y            ;$05D37B |
    LDA.W #$5EB0                  ;$05D37E |
    LDX.W #$00C5                  ;$05D381 |
    JSL.L SetObjSpriteMap          ;$05D384 |
    LDA.W #$A788                  ;$05D388 |
    STA.W Obj_TickLoopCallback,Y  ;$05D38B |
    LDX.W Obj_VAR0,Y              ;$05D38E |
    JMP.W (DATA8_05D394,X)        ;$05D391 |

DATA8_05D394:
    db $9A,$D3,$DD,$D3,$07,$D4    ;$05D394 |
    JSL.L CODE_FL_00E0D3          ;$05D39A |
    LDA.W #$0004                  ;$05D39E |
    STA.W Obj_VAR8,Y              ;$05D3A1 |

CODE_JP_05D3A4:
    JSL.L CODE_FL_00E09D          ;$05D3A4 |
    LDA.W Obj_VAR1,Y              ;$05D3A8 |
    STA.W ObjVar1_Temp            ;$05D3AB |
    LDA.W #$0002                  ;$05D3AE |
    LDX.W #$007A                  ;$05D3B1 |
    JSL.L CODE_FL_009AEB          ;$05D3B4 |
    JSL.L CODE_FL_00E0BB          ;$05D3B8 |
    LDA.W Obj_VAR1,Y              ;$05D3BC |
    STA.W ObjVar1_Temp            ;$05D3BF |
    LDA.W #$0004                  ;$05D3C2 |
    LDX.W #$007A                  ;$05D3C5 |
    JSL.L CODE_FL_009AEB          ;$05D3C8 |
    JSL.L CODE_FL_00E0B5          ;$05D3CC |
    TYX                           ;$05D3D0 |
    DEC.W Obj_VAR8,X              ;$05D3D1 |
    BEQ CODE_05D3D9               ;$05D3D4 |
    JMP.W CODE_JP_05D3A4          ;$05D3D6 |

CODE_05D3D9:
    JML.L DestroyUsedObject       ;$05D3D9 |
    LDA.W #$4010                  ;$05D3DD |
    JSL.L CODE_FL_05E645          ;$05D3E0 |
    LDA.W #$FE00                  ;$05D3E4 |
    LDX.W #$FF60                  ;$05D3E7 |
    JSL.L CODE_FL_00E539          ;$05D3EA |
    LDA.W #$0805                  ;$05D3EE |
    JSL.L CODE_FL_00E169          ;$05D3F1 |
    LDA.W #$0804                  ;$05D3F5 |
    JSL.L CODE_FL_00E169          ;$05D3F8 |
    LDA.W #$0803                  ;$05D3FC |
    JSL.L CODE_FL_00E169          ;$05D3FF |
    JML.L DestroyUsedObject       ;$05D403 |
    LDA.W #$40F0                  ;$05D407 |
    JSL.L CODE_FL_05E645          ;$05D40A |
    LDA.W #$FE00                  ;$05D40E |
    LDX.W #$00A0                  ;$05D411 |
    JSL.L CODE_FL_00E539          ;$05D414 |
    LDA.W #$0805                  ;$05D418 |
    JSL.L CODE_FL_00E169          ;$05D41B |
    LDA.W #$0804                  ;$05D41F |
    JSL.L CODE_FL_00E169          ;$05D422 |
    LDA.W #$0803                  ;$05D426 |
    JSL.L CODE_FL_00E169          ;$05D429 |
    JML.L DestroyUsedObject       ;$05D42D |

CODE_05D431:
    LDX.W Obj_VAR0,Y              ;$05D431 |
    JMP.W (DATA8_05D437,X)        ;$05D434 |

DATA8_05D437:
    db $3F,$D4,$A6,$D4,$F6,$D4,$8D,$D5;$05D437 |
    LDA.W #$0080                  ;$05D43F |
    STA.W Obj_ZLayer,Y            ;$05D442 |
    JSL.L CODE_FL_05E5D2          ;$05D445 |
    LDA.W #$12D0                  ;$05D449 |
    JSL.L CODE_FL_05E645          ;$05D44C |
    LDA.W #$5D74                  ;$05D450 |
    LDX.W #$00C5                  ;$05D453 |
    JSL.L SetObjSpriteMap          ;$05D456 |
    LDA.W #$FF00                  ;$05D45A |
    LDX.W #$003F                  ;$05D45D |
    JSL.L CODE_FL_00E648          ;$05D460 |
    LDA.W #$1600                  ;$05D464 |
    JSL.L CODE_FL_00E169          ;$05D467 |
    LDA.W #$0000                  ;$05D46B |
    LDX.W #$0000                  ;$05D46E |
    JSL.L CODE_FL_00E648          ;$05D471 |
    LDA.W #$0001                  ;$05D475 |
    STA.W Obj_Pose,Y              ;$05D478 |
    LDA.W #$D48B                  ;$05D47B |
    LDX.W #$0005                  ;$05D47E |
    JSL.L CODE_FL_00E1B7          ;$05D481 |

CODE_05D485:
    JSL.L CODE_FL_00E091          ;$05D485 |
    BRA CODE_05D485               ;$05D489 |
    LDX.W Obj_VAR2,Y              ;$05D48B |
    LDA.W $7491,X                 ;$05D48E |
    CMP.W #$0030                  ;$05D491 |
    BNE CODE_05D497               ;$05D494 |
    RTL                           ;$05D496 |

CODE_05D497:
    LDA.W #$0000                  ;$05D497 |
    LDX.W #$0069                  ;$05D49A |
    JSL.L CODE_FL_00E7C5          ;$05D49D |
    TYX                           ;$05D4A1 |
    JML.L DestroyObject_L         ;$05D4A2 |
    JSL.L CODE_FL_05E5D2          ;$05D4A6 |
    LDA.W #$12FC                  ;$05D4AA |
    JSL.L CODE_FL_05E645          ;$05D4AD |
    LDA.W #$0081                  ;$05D4B1 |
    STA.W Obj_ZLayer,Y            ;$05D4B4 |
    LDA.W #$B099                  ;$05D4B7 |
    STA.W Obj_DrawCallback,Y      ;$05D4BA |
    LDA.W #$EABC                  ;$05D4BD |
    LDX.W #$00C6                  ;$05D4C0 |
    JSL.L SetObjSpriteMap          ;$05D4C3 |
    LDA.W #$0014                  ;$05D4C7 |
    STA.W Obj_VAR8,Y              ;$05D4CA |

CODE_JP_05D4CD:
    LDA.W #$0203                  ;$05D4CD |
    JSL.L CODE_FL_00E169          ;$05D4D0 |
    LDA.W #$0204                  ;$05D4D4 |
    JSL.L CODE_FL_00E169          ;$05D4D7 |
    LDA.W #$0205                  ;$05D4DB |
    JSL.L CODE_FL_00E169          ;$05D4DE |
    LDA.W #$0206                  ;$05D4E2 |
    JSL.L CODE_FL_00E169          ;$05D4E5 |
    TYX                           ;$05D4E9 |
    DEC.W Obj_VAR8,X              ;$05D4EA |
    BEQ CODE_05D4F2               ;$05D4ED |
    JMP.W CODE_JP_05D4CD          ;$05D4EF |

CODE_05D4F2:
    JML.L DestroyUsedObject       ;$05D4F2 |
    JSL.L CODE_FL_05E5D2          ;$05D4F6 |
    LDA.W #$1DE2                  ;$05D4FA |
    LDX.W Obj_VAR1,Y              ;$05D4FD |
    BPL CODE_05D505               ;$05D500 |
    LDA.W #$07E2                  ;$05D502 |

CODE_05D505:
    JSL.L CODE_FL_05E645          ;$05D505 |
    LDA.W #$B099                  ;$05D509 |
    STA.W Obj_DrawCallback,Y      ;$05D50C |
    LDA.W #$EABC                  ;$05D50F |
    LDX.W #$00C6                  ;$05D512 |
    JSL.L SetObjSpriteMap          ;$05D515 |
    LDA.W #$0081                  ;$05D519 |
    STA.W Obj_ZLayer,Y            ;$05D51C |
    LDA.W #$0002                  ;$05D51F |
    STA.W Obj_VAR8,Y              ;$05D522 |

CODE_JP_05D525:
    LDA.W #$0000                  ;$05D525 |
    LDX.W #$0000                  ;$05D528 |
    JSL.L CODE_FL_00E539          ;$05D52B |
    LDA.W #$1E00                  ;$05D52F |
    JSL.L CODE_FL_00E169          ;$05D532 |
    JSL.L CODE_FL_00E127          ;$05D536 |
    LDA.W #$0057                  ;$05D53A |
    JSL.L PlaySFX                 ;$05D53D |
    LDY.B $39                     ;$05D541 |
    LDA.W #$FE00                  ;$05D543 |
    LDX.W #$0200                  ;$05D546 |
    LDY.W #$0002                  ;$05D549 |
    JSL.L CODE_FL_00E582          ;$05D54C |
    LDA.W #$0100                  ;$05D550 |
    LDX.W #$FF00                  ;$05D553 |
    LDY.W #$0004                  ;$05D556 |
    JSL.L CODE_FL_00E582          ;$05D559 |
    LDA.W #$0057                  ;$05D55D |
    JSL.L PlaySFX                 ;$05D560 |
    LDY.B $39                     ;$05D564 |
    LDA.W #$FE00                  ;$05D566 |
    LDX.W #$0200                  ;$05D569 |
    LDY.W #$0002                  ;$05D56C |
    JSL.L CODE_FL_00E582          ;$05D56F |
    LDA.W #$0100                  ;$05D573 |
    LDX.W #$FF00                  ;$05D576 |
    LDY.W #$0004                  ;$05D579 |
    JSL.L CODE_FL_00E582          ;$05D57C |
    TYX                           ;$05D580 |
    DEC.W Obj_VAR8,X              ;$05D581 |
    BEQ CODE_05D589               ;$05D584 |
    JMP.W CODE_JP_05D525          ;$05D586 |

CODE_05D589:
    JML.L DestroyUsedObject       ;$05D589 |
    JSL.L CODE_FL_05E5D2          ;$05D58D |
    LDA.W #$0AE8                  ;$05D591 |
    LDX.W Obj_VAR1,Y              ;$05D594 |
    BPL CODE_05D59C               ;$05D597 |
    LDA.W #$1AE8                  ;$05D599 |

CODE_05D59C:
    JSL.L CODE_FL_05E645          ;$05D59C |
    LDA.W #$B099                  ;$05D5A0 |
    STA.W Obj_DrawCallback,Y      ;$05D5A3 |
    LDA.W #$EABC                  ;$05D5A6 |
    LDX.W #$00C6                  ;$05D5A9 |
    JSL.L SetObjSpriteMap          ;$05D5AC |
    LDA.W #$0081                  ;$05D5B0 |
    STA.W Obj_ZLayer,Y            ;$05D5B3 |
    LDA.W #$0002                  ;$05D5B6 |
    STA.W Obj_VAR8,Y              ;$05D5B9 |

CODE_JP_05D5BC:
    LDA.W #$0058                  ;$05D5BC |
    JSL.L PlaySFX                 ;$05D5BF |
    LDY.B $39                     ;$05D5C3 |
    LDA.W #$0040                  ;$05D5C5 |
    STA.W Obj_XSpeed,Y            ;$05D5C8 |
    LDA.W #$1C02                  ;$05D5CB |
    JSL.L CODE_FL_00E169          ;$05D5CE |
    LDA.W #$0601                  ;$05D5D2 |
    JSL.L CODE_FL_00E169          ;$05D5D5 |
    LDA.W #$FFC0                  ;$05D5D9 |
    LDX.W #$0006                  ;$05D5DC |
    JSL.L CODE_FL_00E557          ;$05D5DF |
    LDA.W #$1C02                  ;$05D5E3 |
    JSL.L CODE_FL_00E169          ;$05D5E6 |
    TYX                           ;$05D5EA |
    DEC.W Obj_VAR8,X              ;$05D5EB |
    BEQ CODE_05D5F3               ;$05D5EE |
    JMP.W CODE_JP_05D5BC          ;$05D5F0 |

CODE_05D5F3:
    JML.L DestroyUsedObject       ;$05D5F3 |

CODE_05D5F7:
    JSL.L CODE_FL_05E5D2          ;$05D5F7 |
    LDA.W Obj_VAR0,Y              ;$05D5FB |
    JSL.L CODE_FL_05E604          ;$05D5FE |
    LDA.W #$00C0                  ;$05D602 |
    STA.W Obj_ZLayer,Y            ;$05D605 |
    LDA.W #$9AEA                  ;$05D608 |
    LDX.W #$00C5                  ;$05D60B |
    JSL.L SetObjSpriteMap          ;$05D60E |
    LDA.W #$0110                  ;$05D612 |
    JSL.L CODE_FL_00E169          ;$05D615 |
    LDA.W #$0111                  ;$05D619 |
    JSL.L CODE_FL_00E169          ;$05D61C |
    JML.L DestroyUsedObject       ;$05D620 |

CODE_05D624:
    JSL.L CODE_FL_05E5D2          ;$05D624 |
    LDX.W Obj_VAR0,Y              ;$05D628 |
    LDA.L DATA8_05D678,X          ;$05D62B |
    STA.W Obj_XSpeed,Y            ;$05D62F |
    LDA.L DATA8_05D680,X          ;$05D632 |
    STA.W Obj_YSpeed,Y            ;$05D636 |
    LDA.L DATA8_05D688,X          ;$05D639 |
    STA.W Obj_XAcceleration,Y     ;$05D63D |
    LDA.L DATA8_05D690,X          ;$05D640 |
    STA.W Obj_YAcceleration,Y     ;$05D644 |
    LDA.W #$9AEA                  ;$05D647 |
    LDX.W #$00C5                  ;$05D64A |
    JSL.L SetObjSpriteMap          ;$05D64D |
    LDA.W #$0402                  ;$05D651 |
    JSL.L CODE_FL_00E169          ;$05D654 |
    LDA.W #$0404                  ;$05D658 |
    JSL.L CODE_FL_00E169          ;$05D65B |
    LDA.W #$0403                  ;$05D65F |
    JSL.L CODE_FL_00E169          ;$05D662 |
    LDA.W #$0405                  ;$05D666 |
    JSL.L CODE_FL_00E169          ;$05D669 |
    LDA.W #$0800                  ;$05D66D |
    JSL.L CODE_FL_00E169          ;$05D670 |
    JML.L DestroyUsedObject       ;$05D674 |

DATA8_05D678:
    db $00,$02,$00,$02,$00,$FE,$00,$FE;$05D678 |

DATA8_05D680:
    db $00,$02,$00,$FE,$00,$02,$00,$FE;$05D680 |

DATA8_05D688:
    db $EC,$FF,$EC,$FF,$14,$00,$14,$00;$05D688 |

DATA8_05D690:
    db $EC,$FF,$14,$00,$EC,$FF,$14,$00;$05D690 |

CODE_05D698:
    JSL.L CODE_FL_05E5D2          ;$05D698 |
    LDA.W #$00C0                  ;$05D69C |
    STA.W Obj_ZLayer,Y            ;$05D69F |
    LDA.W #$9AEA                  ;$05D6A2 |
    LDX.W #$00C5                  ;$05D6A5 |
    JSL.L SetObjSpriteMap          ;$05D6A8 |
    LDA.W #$0018                  ;$05D6AC |
    STA.W Obj_Pose,Y              ;$05D6AF |
    LDX.W Obj_VAR0,Y              ;$05D6B2 |
    JMP.W (DATA8_05D6B8,X)        ;$05D6B5 |

DATA8_05D6B8:
    db $C0,$D6,$E5,$D6,$0A,$D7,$2F,$D7;$05D6B8 |
    LDA.W #$0900                  ;$05D6C0 |
    LDX.W #$0800                  ;$05D6C3 |
    JSL.L CODE_FL_00E539          ;$05D6C6 |
    LDA.W #$FF00                  ;$05D6CA |
    LDX.W #$FE80                  ;$05D6CD |
    LDY.W #$000A                  ;$05D6D0 |
    JSL.L CODE_FL_00E617          ;$05D6D3 |
    LDA.W #$0100                  ;$05D6D7 |
    LDX.W #$0006                  ;$05D6DA |
    JSL.L CODE_FL_00E5F3          ;$05D6DD |
    JML.L DestroyUsedObject       ;$05D6E1 |
    LDA.W #$F900                  ;$05D6E5 |
    LDX.W #$0000                  ;$05D6E8 |
    JSL.L CODE_FL_00E539          ;$05D6EB |
    LDA.W #$00E0                  ;$05D6EF |
    LDX.W #$FF40                  ;$05D6F2 |
    LDY.W #$0009                  ;$05D6F5 |
    JSL.L CODE_FL_00E617          ;$05D6F8 |
    LDA.W #$0280                  ;$05D6FC |
    LDX.W #$0005                  ;$05D6FF |
    JSL.L CODE_FL_00E5F3          ;$05D702 |
    JML.L DestroyUsedObject       ;$05D706 |
    LDA.W #$F700                  ;$05D70A |
    LDX.W #$0800                  ;$05D70D |
    JSL.L CODE_FL_00E539          ;$05D710 |
    LDA.W #$0100                  ;$05D714 |
    LDX.W #$FE80                  ;$05D717 |
    LDY.W #$000A                  ;$05D71A |
    JSL.L CODE_FL_00E617          ;$05D71D |
    LDA.W #$0100                  ;$05D721 |
    LDX.W #$0006                  ;$05D724 |
    JSL.L CODE_FL_00E5F3          ;$05D727 |
    JML.L DestroyUsedObject       ;$05D72B |
    LDA.W #$0700                  ;$05D72F |
    LDX.W #$0000                  ;$05D732 |
    JSL.L CODE_FL_00E539          ;$05D735 |
    LDA.W #$FF20                  ;$05D739 |
    LDX.W #$FF40                  ;$05D73C |
    LDY.W #$0009                  ;$05D73F |
    JSL.L CODE_FL_00E617          ;$05D742 |
    LDA.W #$0280                  ;$05D746 |
    LDX.W #$0005                  ;$05D749 |
    JSL.L CODE_FL_00E5F3          ;$05D74C |
    JML.L DestroyUsedObject       ;$05D750 |

CODE_05D754:
    JSL.L CODE_FL_05E5D2          ;$05D754 |
    LDA.W #$FFF2                  ;$05D758 |
    JSL.L CODE_FL_05E645          ;$05D75B |
    LDA.W #$9AEA                  ;$05D75F |
    LDX.W #$00C5                  ;$05D762 |
    JSL.L SetObjSpriteMap          ;$05D765 |
    LDA.W #$0002                  ;$05D769 |
    STA.W Obj_VAR8,Y              ;$05D76C |

CODE_JP_05D76F:
    LDA.W #$08FF                  ;$05D76F |
    JSL.L CODE_FL_00E169          ;$05D772 |
    LDA.W #$0210                  ;$05D776 |
    JSL.L CODE_FL_00E169          ;$05D779 |
    LDA.W #$0211                  ;$05D77D |
    JSL.L CODE_FL_00E169          ;$05D780 |
    TYX                           ;$05D784 |
    DEC.W Obj_VAR8,X              ;$05D785 |
    BEQ CODE_05D78D               ;$05D788 |
    JMP.W CODE_JP_05D76F          ;$05D78A |


CODE_05D78D:
    LDA.W #$0004                  ;$05D78D |
    STA.W Obj_VAR8,Y              ;$05D790 |

CODE_JP_05D793:
    LDA.W #$0111                  ;$05D793 |
    JSL.L CODE_FL_00E169          ;$05D796 |
    LDA.W #$0129                  ;$05D79A |
    JSL.L CODE_FL_00E169          ;$05D79D |
    LDA.W #$0119                  ;$05D7A1 |
    JSL.L CODE_FL_00E169          ;$05D7A4 |
    TYX                           ;$05D7A8 |
    DEC.W Obj_VAR8,X              ;$05D7A9 |
    BEQ CODE_05D7B1               ;$05D7AC |
    JMP.W CODE_JP_05D793          ;$05D7AE |


CODE_05D7B1:
    LDA.W #$FFC0                  ;$05D7B1 |
    STA.W Obj_YSpeed,Y            ;$05D7B4 |
    LDA.W #$000B                  ;$05D7B7 |
    STA.W Obj_VAR8,Y              ;$05D7BA |

CODE_JP_05D7BD:
    LDX.W #$004C                  ;$05D7BD |
    JSL.L CODE_FL_009AEB          ;$05D7C0 |
    LDA.W #$0206                  ;$05D7C4 |
    JSL.L CODE_FL_00E169          ;$05D7C7 |
    LDA.W #$0219                  ;$05D7CB |
    JSL.L CODE_FL_00E169          ;$05D7CE |
    TYX                           ;$05D7D2 |
    DEC.W Obj_VAR8,X              ;$05D7D3 |
    BEQ CODE_05D7DB               ;$05D7D6 |
    JMP.W CODE_JP_05D7BD          ;$05D7D8 |


CODE_05D7DB:
    JML.L DestroyUsedObject       ;$05D7DB |


CODE_05D7DF:
    JSL.L CODE_FL_05E5D2          ;$05D7DF |
    LDA.W #$9AEA                  ;$05D7E3 |
    LDX.W #$00C5                  ;$05D7E6 |
    JSL.L SetObjSpriteMap          ;$05D7E9 |
    LDA.W Obj_XPosition,Y         ;$05D7ED |
    STA.B WorkRAM_Start           ;$05D7F0 |
    LDA.W Obj_YPosition,Y         ;$05D7F2 |
    STA.B CompressedDataAddr      ;$05D7F5 |
    LDX.W $757D                   ;$05D7F7 |
    LDA.W Obj_XPositionMirror,X   ;$05D7FA |
    STA.B $04                     ;$05D7FD |
    LDA.W Obj_YPositionMirror,X   ;$05D7FF |
    STA.B $06                     ;$05D802 |
    JSL.L CODE_FL_059BC8          ;$05D804 |
    LDY.B $39                     ;$05D808 |
    STA.W Obj_VAR1,Y              ;$05D80A |
    LDX.W #$0C00                  ;$05D80D |
    JSL.L CODE_FL_059CC6          ;$05D810 |
    STA.W Obj_XSpeed,Y            ;$05D814 |
    TXA                           ;$05D817 |
    STA.W Obj_YSpeed,Y            ;$05D818 |
    LDA.W #$D850                  ;$05D81B |
    LDX.W #$0005                  ;$05D81E |
    JSL.L CODE_FL_00E1B7          ;$05D821 |

CODE_JP_05D825:
    LDA.W #$0122                  ;$05D825 |
    JSL.L CODE_FL_00E169          ;$05D828 |
    LDA.W #$0123                  ;$05D82C |
    JSL.L CODE_FL_00E169          ;$05D82F |
    LDA.W #$0124                  ;$05D833 |
    JSL.L CODE_FL_00E169          ;$05D836 |
    JMP.W CODE_JP_05D825          ;$05D83A |

    JSL.L CODE_FL_00E47A          ;$05D83D |
    JSL.L CODE_FL_00E1BF          ;$05D841 |
    LDA.W #$0119                  ;$05D845 |
    JSL.L CODE_FL_00E169          ;$05D848 |
    JML.L DestroyUsedObject       ;$05D84C |

    LDX.B $39                     ;$05D850 |
    JSL.L CODE_FL_059B60          ;$05D852 |
    BCC CODE_05D882               ;$05D856 |
    LDY.B $39                     ;$05D858 |
    LDX.W $757D                   ;$05D85A |
    LDA.W #$0A0A                  ;$05D85D |
    JSL.L CODE_FL_059B86          ;$05D860 |
    BCS CODE_05D881               ;$05D864 |
    LDX.W $757D                   ;$05D866 |
    LDY.B $39                     ;$05D869 |
    LDA.W Obj_XPositionMirror,X   ;$05D86B |
    STA.W Obj_XPosition,Y         ;$05D86E |
    LDA.W Obj_YPositionMirror,X   ;$05D871 |
    STA.W Obj_YPosition,Y         ;$05D874 |
    LDA.W #$D83D                  ;$05D877 |
    STA.W Obj_ScriptAddress,Y     ;$05D87A |
    TYX                           ;$05D87D |
    STZ.W Obj_ScriptTimer,X       ;$05D87E |

CODE_05D881:
    RTL                           ;$05D881 |


CODE_05D882:
    JML.L DestroyObject_L         ;$05D882 |


CODE_05D886:
    JSL.L CODE_FL_05E5D2          ;$05D886 |
    LDA.W Obj_VAR0,Y              ;$05D88A |
    JSL.L CODE_FL_05E645          ;$05D88D |
    LDA.W #$00C0                  ;$05D891 |
    STA.W Obj_ZLayer,Y            ;$05D894 |
    LDA.W #$9AEA                  ;$05D897 |
    LDX.W #$00C5                  ;$05D89A |
    JSL.L SetObjSpriteMap          ;$05D89D |
    LDA.W #$0210                  ;$05D8A1 |
    JSL.L CODE_FL_00E169          ;$05D8A4 |
    LDA.W #$0311                  ;$05D8A8 |
    JSL.L CODE_FL_00E169          ;$05D8AB |
    LDA.W #$0219                  ;$05D8AF |
    JSL.L CODE_FL_00E169          ;$05D8B2 |
    LDA.W #$021A                  ;$05D8B6 |
    JSL.L CODE_FL_00E169          ;$05D8B9 |
    JML.L DestroyUsedObject       ;$05D8BD |

CODE_05D8C1:
    JSL.L CODE_FL_05E5D2          ;$05D8C1 |
    LDA.W Obj_VAR0,Y              ;$05D8C5 |
    JSL.L CODE_FL_05E645          ;$05D8C8 |
    LDA.W #$00C0                  ;$05D8CC |
    STA.W Obj_ZLayer,Y            ;$05D8CF |
    LDA.W #$9AEA                  ;$05D8D2 |
    LDX.W #$00C5                  ;$05D8D5 |
    JSL.L SetObjSpriteMap          ;$05D8D8 |
    LDA.W #$0319                  ;$05D8DC |
    JSL.L CODE_FL_00E169          ;$05D8DF |
    JML.L DestroyUsedObject       ;$05D8E3 |


CODE_05D8E7:
    LDA.W #$DA3E                  ;$05D8E7 |
    LDX.W #$0005                  ;$05D8EA |
    JSL.L SetObjSpriteMap          ;$05D8ED |
    LDA.W #$0076                  ;$05D8F1 |
    STA.W Obj_ZLayer,Y            ;$05D8F4 |
    LDA.W #EndScript                  ;$05D8F7 |
    STA.W Obj_TickLoopCallback,Y  ;$05D8FA |
    LDA.W #$D950                  ;$05D8FD |
    LDX.W #$0005                  ;$05D900 |
    JSL.L CODE_FL_00E1B7          ;$05D903 |

CODE_05D907:
    LDA.W #$0010                  ;$05D907 |
    JSL.L CallRNG_ModA            ;$05D90A |
    CMP.W $7589                   ;$05D90E |
    BEQ CODE_05D907               ;$05D911 |
    CMP.W $758B                   ;$05D913 |
    BEQ CODE_05D907               ;$05D916 |
    CMP.W $758D                   ;$05D918 |
    BEQ CODE_05D907               ;$05D91B |
    CMP.W $758F                   ;$05D91D |
    BEQ CODE_05D907               ;$05D920 |
    LDX.W Obj_VAR0,Y              ;$05D922 |
    STA.W $7589,X                 ;$05D925 |
    ASL A                         ;$05D928 |
    TAX                           ;$05D929 |
    LDA.L DATA8_05DA1E,X          ;$05D92A |
    STA.W Obj_YPosition,Y         ;$05D92E |
    LDA.L DATA8_05D9FE,X          ;$05D931 |
    LDX.W Obj_VAR1,Y              ;$05D935 |
    BPL CODE_05D93E               ;$05D938 |
    EOR.W #$FFFF                  ;$05D93A |
    INC A                         ;$05D93D |

CODE_05D93E:
    STA.W Obj_XPosition,Y         ;$05D93E |
    LDA.W #$8000                  ;$05D941 |
    STA.W Obj_XPositionFraction,Y ;$05D944 |
    STA.W Obj_YPositionFraction,Y ;$05D947 |

CODE_05D94A:
    JSL.L CODE_FL_00E091          ;$05D94A |
    BRA CODE_05D94A               ;$05D94E |
    LDA.W #$003C                  ;$05D950 |
    LDX.W Obj_VAR1,Y              ;$05D953 |
    BMI CODE_05D95B               ;$05D956 |
    LDA.W #$FFC4                  ;$05D958 |

CODE_05D95B:
    CLC                           ;$05D95B |
    ADC.W Obj_XSpeed,Y            ;$05D95C |
    STA.W Obj_XSpeed,Y            ;$05D95F |
    JSL.L CODE_FL_03AC43          ;$05D962 |
    PHA                           ;$05D966 |
    TXA                           ;$05D967 |
    CLC                           ;$05D968 |
    ADC.W Obj_XPositionFraction,Y ;$05D969 |
    STA.W Obj_XPositionFraction,Y ;$05D96C |
    PLA                           ;$05D96F |
    ADC.W Obj_XPosition,Y         ;$05D970 |
    STA.W Obj_XPosition,Y         ;$05D973 |
    BPL CODE_05D97C               ;$05D976 |
    EOR.W #$FFFF                  ;$05D978 |
    INC A                         ;$05D97B |

CODE_05D97C:
    AND.W #$00FF                  ;$05D97C |
    LSR A                         ;$05D97F |
    LSR A                         ;$05D980 |
    LSR A                         ;$05D981 |
    LSR A                         ;$05D982 |
    INC A                         ;$05D983 |
    INC A                         ;$05D984 |
    TAX                           ;$05D985 |
    SEP #$20                      ;$05D986 |
    LDA.W Obj_YPosition,Y         ;$05D988 |
    XBA                           ;$05D98B |
    LDA.W $6AF5,Y                 ;$05D98C |
    REP #$20                      ;$05D98F |
    CMP.W #$0000                  ;$05D991 |
    PHP                           ;$05D994 |
    BPL CODE_05D99B               ;$05D995 |
    EOR.W #$FFFF                  ;$05D997 |
    INC A                         ;$05D99A |

CODE_05D99B:
    LSR A                         ;$05D99B |
    DEX                           ;$05D99C |
    BNE CODE_05D99B               ;$05D99D |
    PLP                           ;$05D99F |
    BMI CODE_05D9A6               ;$05D9A0 |
    EOR.W #$FFFF                  ;$05D9A2 |
    INC A                         ;$05D9A5 |

CODE_05D9A6:
    JSL.L CODE_FL_03AC43          ;$05D9A6 |
    PHA                           ;$05D9AA |
    TXA                           ;$05D9AB |
    CLC                           ;$05D9AC |
    ADC.W Obj_YPositionFraction,Y ;$05D9AD |
    STA.W Obj_YPositionFraction,Y ;$05D9B0 |
    PLA                           ;$05D9B3 |
    ADC.W Obj_YPosition,Y         ;$05D9B4 |
    STA.W Obj_YPosition,Y         ;$05D9B7 |
    ASL A                         ;$05D9BA |
    LDA.W #$0000                  ;$05D9BB |
    ROL A                         ;$05D9BE |
    STA.W Obj_Pose,Y              ;$05D9BF |
    LDX.W Obj_VAR2,Y              ;$05D9C2 |
    LDA.W Obj_XPosition,Y         ;$05D9C5 |
    CLC                           ;$05D9C8 |
    ADC.W Obj_XPositionMirror,X   ;$05D9C9 |
    STA.W Obj_XPositionMirror,Y   ;$05D9CC |
    LDA.W Obj_YPosition,Y         ;$05D9CF |
    CLC                           ;$05D9D2 |
    ADC.W Obj_YPositionMirror,X   ;$05D9D3 |
    STA.W Obj_YPositionMirror,Y   ;$05D9D6 |
    LDA.W Obj_XPosition,Y         ;$05D9D9 |
    BPL CODE_05D9E2               ;$05D9DC |
    EOR.W #$FFFF                  ;$05D9DE |
    INC A                         ;$05D9E1 |

CODE_05D9E2:
    CMP.W #$000C                  ;$05D9E2 |
    BCC CODE_05D9F0               ;$05D9E5 |
    LDA.W $7491,X                 ;$05D9E7 |
    CMP.W #$0030                  ;$05D9EA |
    BNE CODE_05D9F0               ;$05D9ED |
    RTL                           ;$05D9EF |

CODE_05D9F0:
    LDX.W Obj_VAR0,Y              ;$05D9F0 |
    LDA.W #$FFFF                  ;$05D9F3 |
    STA.W $7589,X                 ;$05D9F6 |
    TYX                           ;$05D9F9 |
    JML.L DestroyObject_L         ;$05D9FA |

DATA8_05D9FE:
    db $0F,$00,$14,$00,$19,$00,$1E,$00;$05D9FE |
    db $23,$00,$28,$00,$2C,$00,$2C,$00;$05DA06 |
    db $2C,$00,$2C,$00,$28,$00,$23,$00;$05DA0E |
    db $1E,$00,$19,$00,$14,$00,$0F,$00;$05DA16 |

DATA8_05DA1E:
    db $EA,$FF,$EA,$FF,$EA,$FF,$EA,$FF;$05DA1E |
    db $EA,$FF,$EA,$FF,$F2,$FF,$F9,$FF;$05DA26 |
    db $03,$00,$0A,$00,$12,$00,$12,$00;$05DA2E |
    db $12,$00,$12,$00,$12,$00,$FE,$FF;$05DA36 |
    db $42,$DA,$47,$DA,$02,$FC,$FB,$90;$05DA3E |
    db $33,$02,$FC,$FD,$90,$B3    ;$05DA46 |

CODE_05DA4C:
    LDX.W Obj_VAR2,Y              ;$05DA4C |
    LDA.W Obj_VAR1,X              ;$05DA4F |
    STA.W Obj_VAR1,Y              ;$05DA52 |
    LDA.W #$DA3E                  ;$05DA55 |
    LDX.W #$0005                  ;$05DA58 |
    JSL.L SetObjSpriteMap          ;$05DA5B |
    LDA.W #$0076                  ;$05DA5F |
    STA.W Obj_ZLayer,Y            ;$05DA62 |
    JSL.L CODE_FL_00E31E          ;$05DA65 |
    LDA.W #$DB05                  ;$05DA69 |
    LDX.W #$0005                  ;$05DA6C |
    JSL.L CODE_FL_00E1B7          ;$05DA6F |

CODE_05DA73:
    LDA.W #$0010                  ;$05DA73 |
    JSL.L CallRNG_ModA            ;$05DA76 |
    CMP.W $77AC                   ;$05DA7A |
    BEQ CODE_05DA73               ;$05DA7D |
    CMP.W $77AE                   ;$05DA7F |
    BEQ CODE_05DA73               ;$05DA82 |
    CMP.W $77B0                   ;$05DA84 |
    BEQ CODE_05DA73               ;$05DA87 |
    CMP.W $77B2                   ;$05DA89 |
    BEQ CODE_05DA73               ;$05DA8C |
    LDX.W Obj_VAR0,Y              ;$05DA8E |
    STA.W $77AC,X                 ;$05DA91 |
    ASL A                         ;$05DA94 |
    TAX                           ;$05DA95 |
    LDA.L DATA8_05DA1E,X          ;$05DA96 |
    STA.W Obj_YPosition,Y         ;$05DA9A |
    LDA.L DATA8_05D9FE,X          ;$05DA9D |
    LDX.W Obj_VAR1,Y              ;$05DAA1 |
    BPL CODE_05DAAA               ;$05DAA4 |
    EOR.W #$FFFF                  ;$05DAA6 |
    INC A                         ;$05DAA9 |

CODE_05DAAA:
    STA.W Obj_XPosition,Y         ;$05DAAA |
    LDA.W #$8000                  ;$05DAAD |
    STA.W Obj_XPositionFraction,Y ;$05DAB0 |
    STA.W Obj_YPositionFraction,Y ;$05DAB3 |
    LDA.W #$FFA0                  ;$05DAB6 |
    JSL.L CODE_FL_00E593          ;$05DAB9 |
    LDA.W Obj_YPosition,Y         ;$05DABD |
    ASL A                         ;$05DAC0 |
    LDA.W #$0000                  ;$05DAC1 |
    ROL A                         ;$05DAC4 |
    STA.W Obj_Pose,Y              ;$05DAC5 |

CODE_JP_05DAC8:
    LDA.W Obj_XPosition,Y         ;$05DAC8 |
    BPL CODE_05DAD1               ;$05DACB |
    EOR.W #$FFFF                  ;$05DACD |
    INC A                         ;$05DAD0 |

CODE_05DAD1:
    AND.W #$00FF                  ;$05DAD1 |
    LSR A                         ;$05DAD4 |
    LSR A                         ;$05DAD5 |
    LSR A                         ;$05DAD6 |
    LSR A                         ;$05DAD7 |
    INC A                         ;$05DAD8 |
    INC A                         ;$05DAD9 |
    TAX                           ;$05DADA |
    SEP #$20                      ;$05DADB |
    LDA.W Obj_YPosition,Y         ;$05DADD |
    XBA                           ;$05DAE0 |
    LDA.W $6AF5,Y                 ;$05DAE1 |
    REP #$20                      ;$05DAE4 |
    CMP.W #$0000                  ;$05DAE6 |
    PHP                           ;$05DAE9 |
    BPL CODE_05DAF0               ;$05DAEA |
    EOR.W #$FFFF                  ;$05DAEC |
    INC A                         ;$05DAEF |

CODE_05DAF0:
    LSR A                         ;$05DAF0 |
    DEX                           ;$05DAF1 |
    BNE CODE_05DAF0               ;$05DAF2 |
    PLP                           ;$05DAF4 |
    BMI CODE_05DAFB               ;$05DAF5 |
    EOR.W #$FFFF                  ;$05DAF7 |
    INC A                         ;$05DAFA |

CODE_05DAFB:
    STA.W Obj_YSpeed,Y            ;$05DAFB |
    JSL.L CODE_FL_00E091          ;$05DAFE |
    JMP.W CODE_JP_05DAC8          ;$05DB02 |
    LDA.W Obj_XPosition,Y         ;$05DB05 |
    BPL CODE_05DB0E               ;$05DB08 |
    EOR.W #$FFFF                  ;$05DB0A |
    INC A                         ;$05DB0D |

CODE_05DB0E:
    CMP.W #$000C                  ;$05DB0E |
    BCC CODE_05DB19               ;$05DB11 |
    LDA.W $7794                   ;$05DB13 |
    BEQ CODE_05DB19               ;$05DB16 |
    RTL                           ;$05DB18 |

CODE_05DB19:
    LDA.W #$FFFF                  ;$05DB19 |
    LDX.W Obj_VAR0,Y              ;$05DB1C |
    STA.W $77AC,X                 ;$05DB1F |
    JML.L DestroyUsedObject       ;$05DB22 |

CODE_05DB26:
    LDA.W #$0000                  ;$05DB26 |
    STA.W Obj_XPosition,Y         ;$05DB29 |
    STA.W Obj_YPosition,Y         ;$05DB2C |
    LDA.W #$DB5B                  ;$05DB2F |
    LDX.W #$0005                  ;$05DB32 |
    JSL.L CODE_FL_00E1B7          ;$05DB35 |
    LDA.W #$0004                  ;$05DB39 |
    STA.W Obj_VAR8,Y              ;$05DB3C |

CODE_JP_05DB3F:
    JSL.L CODE_FL_00E091          ;$05DB3F |
    LDX.W #$0039                  ;$05DB43 |
    JSL.L CODE_FL_009AEB          ;$05DB46 |
    JSL.L CODE_FL_00E09D          ;$05DB4A |
    TYX                           ;$05DB4E |
    DEC.W Obj_VAR8,X              ;$05DB4F |
    BEQ CODE_05DB57               ;$05DB52 |
    JMP.W CODE_JP_05DB3F          ;$05DB54 |

CODE_05DB57:
    JML.L DestroyUsedObject       ;$05DB57 |
    JML.L CODE_FL_00A87B          ;$05DB5B |

CODE_05DB5F:
    JSL.L CODE_FL_05E5D2          ;$05DB5F |
    LDA.W Obj_VAR0,Y              ;$05DB63 |
    JSL.L CODE_FL_05E645          ;$05DB66 |
    LDA.W #$00C0                  ;$05DB6A |
    STA.W Obj_ZLayer,Y            ;$05DB6D |
    LDA.W #$9AEA                  ;$05DB70 |
    LDX.W #$00C5                  ;$05DB73 |
    JSL.L SetObjSpriteMap          ;$05DB76 |
    LDA.W #$A788                  ;$05DB7A |
    STA.W Obj_TickLoopCallback,Y  ;$05DB7D |
    LDA.W #$FF00                  ;$05DB80 |
    LDX.W #$FE00                  ;$05DB83 |
    JSL.L CODE_FL_00E539          ;$05DB86 |
    LDA.W #$0225                  ;$05DB8A |
    JSL.L CODE_FL_00E169          ;$05DB8D |
    LDA.W #$0226                  ;$05DB91 |
    JSL.L CODE_FL_00E169          ;$05DB94 |
    LDA.W #$0227                  ;$05DB98 |
    JSL.L CODE_FL_00E169          ;$05DB9B |
    JML.L DestroyUsedObject       ;$05DB9F |

CODE_05DBA3:
    JSL.L CODE_FL_05E5D2          ;$05DBA3 |
    LDA.W Obj_VAR0,Y              ;$05DBA7 |
    JSL.L CODE_FL_05E604          ;$05DBAA |
    LDA.W #$00C0                  ;$05DBAE |
    STA.W Obj_ZLayer,Y            ;$05DBB1 |
    LDA.W #$9AEA                  ;$05DBB4 |
    LDX.W #$00C5                  ;$05DBB7 |
    JSL.L SetObjSpriteMap          ;$05DBBA |
    LDA.W Obj_VAR1,Y              ;$05DBBE |
    BPL CODE_05DC06               ;$05DBC1 |
    LDA.W #$0153                  ;$05DBC3 |
    JSL.L CODE_FL_00E169          ;$05DBC6 |
    LDA.W #$0111                  ;$05DBCA |
    JSL.L CODE_FL_00E169          ;$05DBCD |
    LDA.W #$0119                  ;$05DBD1 |
    JSL.L CODE_FL_00E169          ;$05DBD4 |
    LDA.W #$0140                  ;$05DBD8 |
    JSL.L CODE_FL_00E169          ;$05DBDB |
    LDA.W #$0142                  ;$05DBDF |
    JSL.L CODE_FL_00E169          ;$05DBE2 |
    LDA.W #$0144                  ;$05DBE6 |
    JSL.L CODE_FL_00E169          ;$05DBE9 |
    LDA.W #$0146                  ;$05DBED |
    JSL.L CODE_FL_00E169          ;$05DBF0 |
    LDA.W #$0148                  ;$05DBF4 |
    JSL.L CODE_FL_00E169          ;$05DBF7 |
    LDA.W #$014A                  ;$05DBFB |
    JSL.L CODE_FL_00E169          ;$05DBFE |
    JML.L DestroyUsedObject       ;$05DC02 |

CODE_05DC06:
    LDA.W #$0153                  ;$05DC06 |
    JSL.L CODE_FL_00E169          ;$05DC09 |
    LDA.W #$0111                  ;$05DC0D |
    JSL.L CODE_FL_00E169          ;$05DC10 |
    LDA.W #$0119                  ;$05DC14 |
    JSL.L CODE_FL_00E169          ;$05DC17 |
    LDA.W #$013F                  ;$05DC1B |
    JSL.L CODE_FL_00E169          ;$05DC1E |
    LDA.W #$0141                  ;$05DC22 |
    JSL.L CODE_FL_00E169          ;$05DC25 |
    LDA.W #$0143                  ;$05DC29 |
    JSL.L CODE_FL_00E169          ;$05DC2C |
    LDA.W #$0145                  ;$05DC30 |
    JSL.L CODE_FL_00E169          ;$05DC33 |
    LDA.W #$0147                  ;$05DC37 |
    JSL.L CODE_FL_00E169          ;$05DC3A |
    LDA.W #$0149                  ;$05DC3E |
    JSL.L CODE_FL_00E169          ;$05DC41 |
    JML.L DestroyUsedObject       ;$05DC45 |

CODE_05DC49:
    JSL.L CODE_FL_05E5D2          ;$05DC49 |
    LDA.W Obj_VAR0,Y              ;$05DC4D |
    JSL.L CODE_FL_05E604          ;$05DC50 |
    LDA.W #$00C0                  ;$05DC54 |
    STA.W Obj_ZLayer,Y            ;$05DC57 |
    LDA.W #$9AEA                  ;$05DC5A |
    LDX.W #$00C5                  ;$05DC5D |
    JSL.L SetObjSpriteMap          ;$05DC60 |
    LDX.W Obj_VAR3,Y              ;$05DC64 |
    JMP.W (DATA8_05DC6A,X)        ;$05DC67 |

DATA8_05DC6A:
    db $6E,$DC,$9B,$DC            ;$05DC6A |
    LDA.W #$FA00                  ;$05DC6E |
    STA.W Obj_YSpeed,Y            ;$05DC71 |
    LDA.W #$0101                  ;$05DC74 |
    JSL.L CODE_FL_00E169          ;$05DC77 |
    LDA.W #$0102                  ;$05DC7B |
    JSL.L CODE_FL_00E169          ;$05DC7E |
    LDA.W #$0204                  ;$05DC82 |
    JSL.L CODE_FL_00E169          ;$05DC85 |
    LDA.W #$0103                  ;$05DC89 |
    JSL.L CODE_FL_00E169          ;$05DC8C |
    LDA.W #$0100                  ;$05DC90 |
    JSL.L CODE_FL_00E169          ;$05DC93 |
    JML.L DestroyUsedObject       ;$05DC97 |
    LDA.W #$F800                  ;$05DC9B |
    STA.W Obj_YSpeed,Y            ;$05DC9E |
    LDA.W #$0124                  ;$05DCA1 |
    JSL.L CODE_FL_00E169          ;$05DCA4 |
    LDA.W #$0123                  ;$05DCA8 |
    JSL.L CODE_FL_00E169          ;$05DCAB |
    LDA.W #$0222                  ;$05DCAF |
    JSL.L CODE_FL_00E169          ;$05DCB2 |
    LDA.W #$0123                  ;$05DCB6 |
    JSL.L CODE_FL_00E169          ;$05DCB9 |
    LDA.W #$0124                  ;$05DCBD |
    JSL.L CODE_FL_00E169          ;$05DCC0 |
    JML.L DestroyUsedObject       ;$05DCC4 |

CODE_05DCC8:
    JSL.L CODE_FL_05E5D2          ;$05DCC8 |
    LDA.W #$00C0                  ;$05DCCC |
    STA.W Obj_ZLayer,Y            ;$05DCCF |
    LDA.W #$9AEA                  ;$05DCD2 |
    LDX.W #$00C5                  ;$05DCD5 |
    JSL.L SetObjSpriteMap          ;$05DCD8 |
    LDX.W Obj_VAR0,Y              ;$05DCDC |
    JMP.W (DATA8_05DCE2,X)        ;$05DCDF |

DATA8_05DCE2:
    db $F2,$DC,$4A,$DD,$FF,$DC,$61,$DD;$05DCE2 |
    db $0C,$DD,$78,$DD,$19,$DD,$8F,$DD;$05DCEA |
    LDA.W #$F700                  ;$05DCF2 |
    LDX.W #$0080                  ;$05DCF5 |
    JSL.L CODE_FL_00E648          ;$05DCF8 |
    JMP.W CODE_JP_05DD23          ;$05DCFC |
    LDA.W #$0900                  ;$05DCFF |
    LDX.W #$FF80                  ;$05DD02 |
    JSL.L CODE_FL_00E640          ;$05DD05 |
    JMP.W CODE_JP_05DD23          ;$05DD09 |
    LDA.W #$0900                  ;$05DD0C |
    LDX.W #$FF80                  ;$05DD0F |
    JSL.L CODE_FL_00E648          ;$05DD12 |
    JMP.W CODE_JP_05DD23          ;$05DD16 |
    LDA.W #$F700                  ;$05DD19 |
    LDX.W #$0080                  ;$05DD1C |
    JSL.L CODE_FL_00E640          ;$05DD1F |

CODE_JP_05DD23:
    LDA.W #$0206                  ;$05DD23 |
    JSL.L CODE_FL_00E169          ;$05DD26 |
    LDA.W #$0208                  ;$05DD2A |
    JSL.L CODE_FL_00E169          ;$05DD2D |
    LDA.W #$0207                  ;$05DD31 |
    JSL.L CODE_FL_00E169          ;$05DD34 |
    LDA.W #$0109                  ;$05DD38 |
    JSL.L CODE_FL_00E169          ;$05DD3B |
    LDA.W #$0102                  ;$05DD3F |
    JSL.L CODE_FL_00E169          ;$05DD42 |
    JML.L DestroyUsedObject       ;$05DD46 |
    LDA.W #$0600                  ;$05DD4A |
    LDX.W #$FFB0                  ;$05DD4D |
    JSL.L CODE_FL_00E640          ;$05DD50 |
    LDA.W #$FA00                  ;$05DD54 |
    LDX.W #$0050                  ;$05DD57 |
    JSL.L CODE_FL_00E648          ;$05DD5A |
    JMP.W CODE_JP_05DDA3          ;$05DD5E |
    LDA.W #$0600                  ;$05DD61 |
    LDX.W #$FFB0                  ;$05DD64 |
    JSL.L CODE_FL_00E640          ;$05DD67 |
    LDA.W #$0600                  ;$05DD6B |
    LDX.W #$FFB0                  ;$05DD6E |
    JSL.L CODE_FL_00E648          ;$05DD71 |
    JMP.W CODE_JP_05DDA3          ;$05DD75 |
    LDA.W #$FA00                  ;$05DD78 |
    LDX.W #$0050                  ;$05DD7B |
    JSL.L CODE_FL_00E640          ;$05DD7E |
    LDA.W #$0600                  ;$05DD82 |
    LDX.W #$FFB0                  ;$05DD85 |
    JSL.L CODE_FL_00E648          ;$05DD88 |
    JMP.W CODE_JP_05DDA3          ;$05DD8C |
    LDA.W #$FA00                  ;$05DD8F |
    LDX.W #$0050                  ;$05DD92 |
    JSL.L CODE_FL_00E640          ;$05DD95 |
    LDA.W #$FA00                  ;$05DD99 |
    LDX.W #$0050                  ;$05DD9C |
    JSL.L CODE_FL_00E648          ;$05DD9F |

CODE_JP_05DDA3:
    LDA.W #$0002                  ;$05DDA3 |
    STA.W Obj_VAR8,Y              ;$05DDA6 |

CODE_JP_05DDA9:
    LDA.W #$0206                  ;$05DDA9 |
    JSL.L CODE_FL_00E169          ;$05DDAC |
    LDA.W #$0208                  ;$05DDB0 |
    JSL.L CODE_FL_00E169          ;$05DDB3 |
    LDA.W #$0207                  ;$05DDB7 |
    JSL.L CODE_FL_00E169          ;$05DDBA |
    LDA.W #$0209                  ;$05DDBE |
    JSL.L CODE_FL_00E169          ;$05DDC1 |
    TYX                           ;$05DDC5 |
    DEC.W Obj_VAR8,X              ;$05DDC6 |
    BEQ CODE_05DDCE               ;$05DDC9 |
    JMP.W CODE_JP_05DDA9          ;$05DDCB |

CODE_05DDCE:
    LDA.W #$0202                  ;$05DDCE |
    JSL.L CODE_FL_00E169          ;$05DDD1 |
    LDA.W #$0200                  ;$05DDD5 |
    JSL.L CODE_FL_00E169          ;$05DDD8 |
    JML.L DestroyUsedObject       ;$05DDDC |

CODE_05DDE0:
    JSL.L CODE_FL_05E5D2          ;$05DDE0 |
    LDX.W Obj_VAR0,Y              ;$05DDE4 |
    BNE CODE_05DDEE               ;$05DDE7 |
    LDA.W Obj_VAR1,Y              ;$05DDE9 |
    BRA CODE_05DDF2               ;$05DDEC |

CODE_05DDEE:
    LDA.L DATA8_03AFF9,X          ;$05DDEE |

CODE_05DDF2:
    AND.W #$FF00                  ;$05DDF2 |
    JSL.L CODE_FL_03AC37          ;$05DDF5 |
    ASL A                         ;$05DDF9 |
    TAX                           ;$05DDFA |
    LDA.L DATA8_05DE32,X          ;$05DDFB |
    STA.W Obj_XSpeed,Y            ;$05DDFF |
    LDA.L DATA8_05DE42,X          ;$05DE02 |
    STA.W Obj_YSpeed,Y            ;$05DE06 |
    LDA.W #$00C0                  ;$05DE09 |
    STA.W Obj_ZLayer,Y            ;$05DE0C |
    LDA.W #$9AEA                  ;$05DE0F |
    LDX.W #$00C5                  ;$05DE12 |
    JSL.L SetObjSpriteMap          ;$05DE15 |
    LDA.W #$0226                  ;$05DE19 |
    JSL.L CODE_FL_00E169          ;$05DE1C |
    LDA.W #$042A                  ;$05DE20 |
    JSL.L CODE_FL_00E169          ;$05DE23 |
    LDA.W #$042B                  ;$05DE27 |
    JSL.L CODE_FL_00E169          ;$05DE2A |
    JML.L DestroyUsedObject       ;$05DE2E |

DATA8_05DE32:
    db $00,$00,$00,$FF,$00,$FF,$00,$FF;$05DE32 |
    db $00,$00,$00,$01,$00,$01,$00,$01;$05DE3A |

DATA8_05DE42:
    db $80,$00,$80,$00,$00,$00,$80,$FF;$05DE42 |
    db $80,$FF,$80,$FF,$00,$00,$80,$00;$05DE4A |

CODE_05DE52:
    JSL.L CODE_FL_05E5D2          ;$05DE52 |
    LDA.W Obj_VAR0,Y              ;$05DE56 |
    JSL.L CODE_FL_05E604          ;$05DE59 |
    LDA.W #$0008                  ;$05DE5D |
    JSL.L CallRNG_ModA            ;$05DE60 |
    AND.W #$0001                  ;$05DE64 |
    LDY.B $39                     ;$05DE67 |
    ASL A                         ;$05DE69 |
    TAX                           ;$05DE6A |
    LDA.L DATA8_05DEA8,X          ;$05DE6B |
    STA.W Obj_XSpeed,Y            ;$05DE6F |
    LDA.L DATA8_05DEAC,X          ;$05DE72 |
    STA.W Obj_XAcceleration,Y     ;$05DE76 |
    LDA.W #$FFEA                  ;$05DE79 |
    STA.W Obj_YSpeed,Y            ;$05DE7C |
    LDA.W #$00C0                  ;$05DE7F |
    STA.W Obj_ZLayer,Y            ;$05DE82 |
    LDA.W #$9AEA                  ;$05DE85 |
    LDX.W #$00C5                  ;$05DE88 |
    JSL.L SetObjSpriteMap          ;$05DE8B |
    LDA.W #$021F                  ;$05DE8F |
    JSL.L CODE_FL_00E169          ;$05DE92 |
    LDA.W #$0220                  ;$05DE96 |
    JSL.L CODE_FL_00E169          ;$05DE99 |
    LDA.W #$0421                  ;$05DE9D |
    JSL.L CODE_FL_00E169          ;$05DEA0 |
    JML.L DestroyUsedObject       ;$05DEA4 |

DATA8_05DEA8:
    db $00,$04,$00,$FC            ;$05DEA8 |

DATA8_05DEAC:
    db $C0,$FF,$40,$00            ;$05DEAC |

CODE_05DEB0:
    JSL.L CODE_FL_05E5D2          ;$05DEB0 |
    LDA.W #$4000                  ;$05DEB4 |
    STA.W Obj_VAR1,Y              ;$05DEB7 |
    LDA.W Obj_VAR0,Y              ;$05DEBA |
    JSL.L CODE_FL_05E645          ;$05DEBD |
    LDA.W #$9AEA                  ;$05DEC1 |
    LDX.W #$00C5                  ;$05DEC4 |
    JSL.L SetObjSpriteMap          ;$05DEC7 |
    LDA.W #$A788                  ;$05DECB |
    STA.W Obj_TickLoopCallback,Y  ;$05DECE |
    LDX.W Obj_VAR3,Y              ;$05DED1 |
    JMP.W (DATA8_05DED7,X)        ;$05DED4 |

DATA8_05DED7:
    db $DF,$DE,$0F,$DF,$3F,$DF,$62,$DF;$05DED7 |
    LDA.W #$0800                  ;$05DEDF |
    LDX.W #$FE00                  ;$05DEE2 |
    JSL.L CODE_FL_00E539          ;$05DEE5 |
    LDA.W #$FF00                  ;$05DEE9 |
    STA.W Obj_XAcceleration,Y     ;$05DEEC |
    LDA.W #$0119                  ;$05DEEF |
    JSL.L CODE_FL_00E169          ;$05DEF2 |
    LDA.W #$020A                  ;$05DEF6 |
    JSL.L CODE_FL_00E169          ;$05DEF9 |
    LDA.W #$0124                  ;$05DEFD |
    JSL.L CODE_FL_00E169          ;$05DF00 |
    LDA.W #$014C                  ;$05DF04 |
    JSL.L CODE_FL_00E169          ;$05DF07 |
    JML.L DestroyUsedObject       ;$05DF0B |
    LDA.W #$F800                  ;$05DF0F |
    LDX.W #$FE00                  ;$05DF12 |
    JSL.L CODE_FL_00E539          ;$05DF15 |
    LDA.W #$0100                  ;$05DF19 |
    STA.W Obj_XAcceleration,Y     ;$05DF1C |
    LDA.W #$0119                  ;$05DF1F |
    JSL.L CODE_FL_00E169          ;$05DF22 |
    LDA.W #$020B                  ;$05DF26 |
    JSL.L CODE_FL_00E169          ;$05DF29 |
    LDA.W #$0124                  ;$05DF2D |
    JSL.L CODE_FL_00E169          ;$05DF30 |
    LDA.W #$014B                  ;$05DF34 |
    JSL.L CODE_FL_00E169          ;$05DF37 |
    JML.L DestroyUsedObject       ;$05DF3B |
    LDA.W #$0600                  ;$05DF3F |
    LDX.W #$0300                  ;$05DF42 |
    JSL.L CODE_FL_00E539          ;$05DF45 |
    LDA.W #$0118                  ;$05DF49 |
    JSL.L CODE_FL_00E169          ;$05DF4C |
    LDA.W #$0110                  ;$05DF50 |
    JSL.L CODE_FL_00E169          ;$05DF53 |
    LDA.W #$011F                  ;$05DF57 |
    JSL.L CODE_FL_00E169          ;$05DF5A |
    JML.L DestroyUsedObject       ;$05DF5E |
    LDA.W #$FA00                  ;$05DF62 |
    LDX.W #$0300                  ;$05DF65 |
    JSL.L CODE_FL_00E539          ;$05DF68 |
    LDA.W #$0118                  ;$05DF6C |
    JSL.L CODE_FL_00E169          ;$05DF6F |
    LDA.W #$0110                  ;$05DF73 |
    JSL.L CODE_FL_00E169          ;$05DF76 |
    LDA.W #$011F                  ;$05DF7A |
    JSL.L CODE_FL_00E169          ;$05DF7D |
    JML.L DestroyUsedObject       ;$05DF81 |

CODE_05DF85:
    JSL.L CODE_FL_05E5D2          ;$05DF85 |
    LDA.W Obj_VAR0,Y              ;$05DF89 |
    AND.W #$FF00                  ;$05DF8C |
    XBA                           ;$05DF8F |
    BNE CODE_05DF96               ;$05DF90 |
    JSL.L CODE_FL_00E17F          ;$05DF92 |

CODE_05DF96:
    LDA.W Obj_VAR0,Y              ;$05DF96 |
    AND.W #$00FF                  ;$05DF99 |
    TAX                           ;$05DF9C |
    LDA.L DATA8_05DFE2,X          ;$05DF9D |
    STA.W Obj_XSpeed,Y            ;$05DFA1 |
    LDA.L DATA8_05DFEA,X          ;$05DFA4 |
    STA.W Obj_XAcceleration,Y     ;$05DFA8 |
    LDA.L DATA8_05DFF2,X          ;$05DFAB |
    STA.W Obj_YSpeed,Y            ;$05DFAF |
    LDA.L DATA8_05DFFA,X          ;$05DFB2 |
    STA.W Obj_YAcceleration,Y     ;$05DFB6 |
    LDA.W #$00C0                  ;$05DFB9 |
    STA.W Obj_ZLayer,Y            ;$05DFBC |
    LDA.W #$9AEA                  ;$05DFBF |
    LDX.W #$00C5                  ;$05DFC2 |
    JSL.L SetObjSpriteMap          ;$05DFC5 |
    LDA.W #$0422                  ;$05DFC9 |
    JSL.L CODE_FL_00E169          ;$05DFCC |
    LDA.W #$0423                  ;$05DFD0 |
    JSL.L CODE_FL_00E169          ;$05DFD3 |
    LDA.W #$0424                  ;$05DFD7 |
    JSL.L CODE_FL_00E169          ;$05DFDA |
    JML.L DestroyUsedObject       ;$05DFDE |

DATA8_05DFE2:
    db $00,$02,$00,$FE,$00,$02,$00,$FE;$05DFE2 |

DATA8_05DFEA:
    db $F0,$FF,$10,$00,$F0,$FF,$10,$00;$05DFEA |

DATA8_05DFF2:
    db $00,$FE,$00,$FE,$00,$02,$00,$02;$05DFF2 |

DATA8_05DFFA:
    db $10,$00,$10,$00,$F0,$FF,$F0,$FF;$05DFFA |

CODE_05E002:
    JSL.L CODE_FL_05E5D2          ;$05E002 |
    LDA.W Obj_VAR0,Y              ;$05E006 |
    STA.W Obj_VAR1,Y              ;$05E009 |
    LDA.W #$9AEA                  ;$05E00C |
    LDX.W #$00C5                  ;$05E00F |
    JSL.L SetObjSpriteMap          ;$05E012 |
    LDA.W #$A788                  ;$05E016 |
    STA.W Obj_TickLoopCallback,Y  ;$05E019 |
    LDA.W #$00C0                  ;$05E01C |
    STA.W Obj_ZLayer,Y            ;$05E01F |
    LDA.W #$0200                  ;$05E022 |
    LDX.W #$FFF0                  ;$05E025 |
    JSL.L CODE_FL_00E640          ;$05E028 |
    LDA.W #$0000                  ;$05E02C |
    LDX.W #$FFF8                  ;$05E02F |
    JSL.L CODE_FL_00E648          ;$05E032 |
    LDA.W #$082A                  ;$05E036 |
    JSL.L CODE_FL_00E169          ;$05E039 |
    LDA.W #$002B                  ;$05E03D |
    STA.W Obj_Pose,Y              ;$05E040 |
    LDA.W #$0100                  ;$05E043 |
    LDX.W #$0004                  ;$05E046 |
    JSL.L CODE_FL_00E557          ;$05E049 |
    LDA.W #$0080                  ;$05E04D |
    LDX.W #$0004                  ;$05E050 |
    JSL.L CODE_FL_00E557          ;$05E053 |
    JML.L DestroyUsedObject       ;$05E057 |

CODE_05E05B:
    JSL.L CODE_FL_05E5D2          ;$05E05B |
    LDA.W Obj_VAR0,Y              ;$05E05F |
    JSL.L CODE_FL_05E645          ;$05E062 |
    LDA.W #$9AEA                  ;$05E066 |
    LDX.W #$00C5                  ;$05E069 |
    JSL.L SetObjSpriteMap          ;$05E06C |
    LDA.W #$00C0                  ;$05E070 |
    STA.W Obj_ZLayer,Y            ;$05E073 |
    LDA.W #$0111                  ;$05E076 |
    JSL.L CODE_FL_00E169          ;$05E079 |
    LDA.W #$0129                  ;$05E07D |
    JSL.L CODE_FL_00E169          ;$05E080 |
    LDA.W #$0119                  ;$05E084 |
    JSL.L CODE_FL_00E169          ;$05E087 |
    JML.L DestroyUsedObject       ;$05E08B |

CODE_05E08F:
    JSL.L CODE_FL_05E5D2          ;$05E08F |
    LDA.W Obj_VAR0,Y              ;$05E093 |
    JSL.L CODE_FL_05E645          ;$05E096 |
    LDA.W #$9AEA                  ;$05E09A |
    LDX.W #$00C5                  ;$05E09D |
    JSL.L SetObjSpriteMap          ;$05E0A0 |
    LDA.W #$00C0                  ;$05E0A4 |
    STA.W Obj_ZLayer,Y            ;$05E0A7 |
    LDA.W #$0219                  ;$05E0AA |
    JSL.L CODE_FL_00E169          ;$05E0AD |
    JML.L DestroyUsedObject       ;$05E0B1 |


CODE_05E0B5:
    JSL.L CODE_FL_05E5D2          ;$05E0B5 |
    LDA.W #$E0DE                  ;$05E0B9 |
    LDX.W #$0005                  ;$05E0BC |
    JSL.L CODE_FL_00E1B7          ;$05E0BF |
    LDA.W #$9AEA                  ;$05E0C3 |
    LDX.W #$00C5                  ;$05E0C6 |
    JSL.L SetObjSpriteMap          ;$05E0C9 |

CODE_JP_05E0CD:
    LDA.W #$0119                  ;$05E0CD |
    JSL.L CODE_FL_00E169          ;$05E0D0 |
    LDA.W #$011A                  ;$05E0D4 |
    JSL.L CODE_FL_00E169          ;$05E0D7 |
    JMP.W CODE_JP_05E0CD          ;$05E0DB |
    LDX.W Obj_VAR0,Y              ;$05E0DE |
    LDA.W Obj_Category,X          ;$05E0E1 |
    BMI CODE_05E0E7               ;$05E0E4 |
    RTL                           ;$05E0E6 |

CODE_05E0E7:
    TYX                           ;$05E0E7 |
    JML.L DestroyObject_L         ;$05E0E8 |

CODE_05E0EC:
    JSL.L CODE_FL_05E5D2          ;$05E0EC |
    LDA.W Obj_VAR0,Y              ;$05E0F0 |
    JSL.L CODE_FL_05E645          ;$05E0F3 |
    LDA.W #$9DD2                  ;$05E0F7 |
    LDX.W #$00C5                  ;$05E0FA |
    JSL.L SetObjSpriteMap          ;$05E0FD |
    LDA.W #$00C0                  ;$05E101 |
    STA.W Obj_ZLayer,Y            ;$05E104 |
    LDA.W #$0100                  ;$05E107 |
    JSL.L CODE_FL_00E169          ;$05E10A |
    LDA.W #$0006                  ;$05E10E |
    STA.W Obj_VAR8,Y              ;$05E111 |

CODE_JP_05E114:
    TYX                           ;$05E114 |
    INC.W Obj_Pose,X              ;$05E115 |
    JSL.L CODE_FL_00E091          ;$05E118 |
    TYX                           ;$05E11C |
    DEC.W Obj_VAR8,X              ;$05E11D |
    BEQ CODE_05E125               ;$05E120 |
    JMP.W CODE_JP_05E114          ;$05E122 |

CODE_05E125:
    JML.L DestroyUsedObject       ;$05E125 |

CODE_05E129:
    JSL.L CODE_FL_05E5D2          ;$05E129 |
    LDA.W Obj_VAR0,Y              ;$05E12D |
    JSL.L CODE_FL_05E645          ;$05E130 |
    LDA.W #$9DD2                  ;$05E134 |
    LDX.W #$00C5                  ;$05E137 |
    JSL.L SetObjSpriteMap          ;$05E13A |
    LDA.W #$00C0                  ;$05E13E |
    STA.W Obj_ZLayer,Y            ;$05E141 |
    LDA.W #$0107                  ;$05E144 |
    JSL.L CODE_FL_00E169          ;$05E147 |
    LDA.W #$0017                  ;$05E14B |
    STA.W Obj_VAR8,Y              ;$05E14E |

CODE_JP_05E151:
    TYX                           ;$05E151 |
    INC.W Obj_Pose,X              ;$05E152 |
    JSL.L CODE_FL_00E091          ;$05E155 |
    TYX                           ;$05E159 |
    DEC.W Obj_VAR8,X              ;$05E15A |
    BEQ CODE_05E162               ;$05E15D |
    JMP.W CODE_JP_05E151          ;$05E15F |

CODE_05E162:
    JML.L DestroyUsedObject       ;$05E162 |

CODE_05E166:
    LDX.W Obj_VAR2,Y              ;$05E166 |
    LDA.W $36FA,X                 ;$05E169 |
    STA.W Obj_VAR1,Y              ;$05E16C |
    LDA.W #$FC00                  ;$05E16F |
    JSL.L CODE_FL_00E4F2          ;$05E172 |
    BRA CODE_05E17E               ;$05E176 |

CODE_05E178:
    LDA.W #$FC00                  ;$05E178 |
    STA.W Obj_YSpeed,Y            ;$05E17B |

CODE_05E17E:
    JSL.L CODE_FL_05E5D2          ;$05E17E |
    LDA.W #$9AEA                  ;$05E182 |
    LDX.W #$00C5                  ;$05E185 |
    JSL.L SetObjSpriteMap          ;$05E188 |
    LDA.W #$00C0                  ;$05E18C |
    STA.W Obj_ZLayer,Y            ;$05E18F |
    LDA.W #$0119                  ;$05E192 |
    JSL.L CODE_FL_00E169          ;$05E195 |
    LDA.W #$0222                  ;$05E199 |
    JSL.L CODE_FL_00E169          ;$05E19C |
    LDA.W #$0223                  ;$05E1A0 |
    JSL.L CODE_FL_00E169          ;$05E1A3 |
    LDA.W #$0224                  ;$05E1A7 |
    JSL.L CODE_FL_00E169          ;$05E1AA |
    JML.L DestroyUsedObject       ;$05E1AE |

CODE_05E1B2:
    JSL.L CODE_FL_05E5D2          ;$05E1B2 |
    LDA.W Obj_VAR0,Y              ;$05E1B6 |
    JSL.L CODE_FL_05E645          ;$05E1B9 |
    LDA.W #$0003                  ;$05E1BD |
    JSL.L CallRNG_ModA            ;$05E1C0 |
    ASL A                         ;$05E1C4 |
    TAX                           ;$05E1C5 |
    LDA.L DATA8_05E22D,X          ;$05E1C6 |
    STA.W Obj_YAcceleration,Y     ;$05E1CA |
    LDA.W #$0003                  ;$05E1CD |
    JSL.L CallRNG_ModA            ;$05E1D0 |
    ASL A                         ;$05E1D4 |
    TAX                           ;$05E1D5 |
    LDA.L DATA8_05E221,X          ;$05E1D6 |
    STA.W Obj_XSpeed,Y            ;$05E1DA |
    LDA.L DATA8_05E227,X          ;$05E1DD |
    STA.W Obj_XAcceleration,Y     ;$05E1E1 |
    LDA.W #$9AEA                  ;$05E1E4 |
    LDX.W #$00C5                  ;$05E1E7 |
    JSL.L SetObjSpriteMap          ;$05E1EA |
    LDA.W #$00C0                  ;$05E1EE |
    STA.W Obj_ZLayer,Y            ;$05E1F1 |
    LDA.W #$A788                  ;$05E1F4 |
    STA.W Obj_TickLoopCallback,Y  ;$05E1F7 |
    LDA.W #$0136                  ;$05E1FA |
    JSL.L CODE_FL_00E169          ;$05E1FD |
    LDA.W #$0126                  ;$05E201 |
    JSL.L CODE_FL_00E169          ;$05E204 |
    LDA.W #$022A                  ;$05E208 |
    JSL.L CODE_FL_00E169          ;$05E20B |
    LDA.W #$022B                  ;$05E20F |
    JSL.L CODE_FL_00E169          ;$05E212 |
    LDA.W #$0227                  ;$05E216 |
    JSL.L CODE_FL_00E169          ;$05E219 |
    JML.L DestroyUsedObject       ;$05E21D |

DATA8_05E221:
    db $00,$08,$00,$07,$80,$06    ;$05E221 |

DATA8_05E227:
    db $80,$FF,$C0,$FF,$A0,$FF    ;$05E227 |

DATA8_05E22D:
    db $A0,$FF,$60,$FF,$70,$FF    ;$05E22D |

CODE_05E233:
    LDX.W Obj_VAR2,Y              ;$05E233 |
    LDA.W $36FA,X                 ;$05E236 |
    STA.W Obj_VAR1,Y              ;$05E239 |
    JSL.L CODE_FL_05E5D2          ;$05E23C |
    LDA.W Obj_VAR0,Y              ;$05E240 |
    JSL.L CODE_FL_05E645          ;$05E243 |
    LDX.W Obj_VAR2,Y              ;$05E247 |
    LDA.W Obj_VAR0,Y              ;$05E24A |
    BPL CODE_05E259               ;$05E24D |
    LDA.W Obj_VAR1,Y              ;$05E24F |
    EOR.W #$FFFF                  ;$05E252 |
    INC A                         ;$05E255 |
    STA.W Obj_VAR1,Y              ;$05E256 |

CODE_05E259:
    LDA.W #$9AEA                  ;$05E259 |
    LDX.W #$00C5                  ;$05E25C |
    JSL.L SetObjSpriteMap          ;$05E25F |
    LDA.W #$00C0                  ;$05E263 |
    STA.W Obj_ZLayer,Y            ;$05E266 |
    LDA.W #$0211                  ;$05E269 |
    JSL.L CODE_FL_00E169          ;$05E26C |
    LDA.W #$0100                  ;$05E270 |
    JSL.L CODE_FL_00E4F2          ;$05E273 |
    LDA.W #$FC00                  ;$05E277 |
    STA.W Obj_YSpeed,Y            ;$05E27A |
    LDA.W #$0080                  ;$05E27D |
    STA.W Obj_YAcceleration,Y     ;$05E280 |
    LDA.W #$9C24                  ;$05E283 |
    LDX.W #$00C5                  ;$05E286 |
    JSL.L SetObjSpriteMap          ;$05E289 |
    LDA.W #$0106                  ;$05E28D |
    JSL.L CODE_FL_00E169          ;$05E290 |
    LDA.W #$9AEA                  ;$05E294 |
    LDX.W #$00C5                  ;$05E297 |
    JSL.L SetObjSpriteMap          ;$05E29A |
    LDA.W #$0122                  ;$05E29E |
    JSL.L CODE_FL_00E169          ;$05E2A1 |
    LDA.W #$0123                  ;$05E2A5 |
    JSL.L CODE_FL_00E169          ;$05E2A8 |
    LDA.W #$0124                  ;$05E2AC |
    JSL.L CODE_FL_00E169          ;$05E2AF |
    JML.L DestroyUsedObject       ;$05E2B3 |

CODE_05E2B7:
    LDX.W Obj_VAR2,Y              ;$05E2B7 |
    LDA.W $36FA,X                 ;$05E2BA |
    STA.W Obj_VAR1,Y              ;$05E2BD |
    JSL.L CODE_FL_05E5D2          ;$05E2C0 |
    LDA.W Obj_VAR0,Y              ;$05E2C4 |
    JSL.L CODE_FL_05E645          ;$05E2C7 |
    LDX.W Obj_VAR2,Y              ;$05E2CB |
    LDA.W Obj_VAR0,Y              ;$05E2CE |
    BPL CODE_05E2DD               ;$05E2D1 |
    LDA.W Obj_VAR1,Y              ;$05E2D3 |
    EOR.W #$FFFF                  ;$05E2D6 |
    INC A                         ;$05E2D9 |
    STA.W Obj_VAR1,Y              ;$05E2DA |

CODE_05E2DD:
    LDA.W #$9AEA                  ;$05E2DD |
    LDX.W #$00C5                  ;$05E2E0 |
    JSL.L SetObjSpriteMap          ;$05E2E3 |
    LDA.W #$00C0                  ;$05E2E7 |
    STA.W Obj_ZLayer,Y            ;$05E2EA |
    LDA.W #$0211                  ;$05E2ED |
    JSL.L CODE_FL_00E169          ;$05E2F0 |
    LDA.W #$0400                  ;$05E2F4 |
    JSL.L CODE_FL_00E4F2          ;$05E2F7 |
    LDA.W #$0080                  ;$05E2FB |
    STA.W Obj_YSpeed,Y            ;$05E2FE |
    LDA.W #$FF80                  ;$05E301 |
    JSL.L CODE_FL_00E593          ;$05E304 |
    LDA.W #$9C24                  ;$05E308 |
    LDX.W #$00C5                  ;$05E30B |
    JSL.L SetObjSpriteMap          ;$05E30E |
    LDA.W #$0206                  ;$05E312 |
    JSL.L CODE_FL_00E169          ;$05E315 |
    LDA.W #$0207                  ;$05E319 |
    JSL.L CODE_FL_00E169          ;$05E31C |
    LDA.W #$9AEA                  ;$05E320 |
    LDX.W #$00C5                  ;$05E323 |
    JSL.L SetObjSpriteMap          ;$05E326 |
    LDA.W #$0224                  ;$05E32A |
    JSL.L CODE_FL_00E169          ;$05E32D |
    JML.L DestroyUsedObject       ;$05E331 |

CODE_05E335:
    JSL.L CODE_FL_05E5D2          ;$05E335 |
    LDA.W Obj_VAR0,Y              ;$05E339 |
    JSL.L CODE_FL_05E645          ;$05E33C |
    LDA.W #$9C24                  ;$05E340 |
    LDX.W #$00C5                  ;$05E343 |
    JSL.L SetObjSpriteMap          ;$05E346 |
    LDA.W #$00C0                  ;$05E34A |
    STA.W Obj_ZLayer,Y            ;$05E34D |
    LDA.W #$0100                  ;$05E350 |
    STA.W Obj_YSpeed,Y            ;$05E353 |
    LDA.W #$0206                  ;$05E356 |
    JSL.L CODE_FL_00E169          ;$05E359 |
    LDA.W #$0207                  ;$05E35D |
    JSL.L CODE_FL_00E169          ;$05E360 |
    LDA.W #$0108                  ;$05E364 |
    JSL.L CODE_FL_00E169          ;$05E367 |
    JML.L DestroyUsedObject       ;$05E36B |

CODE_05E36F:
    JSL.L CODE_FL_05E5D2          ;$05E36F |
    LDA.W Obj_VAR1,X              ;$05E373 |
    STA.W Obj_VAR1,Y              ;$05E376 |
    LDA.W Obj_VAR0,Y              ;$05E379 |
    JSL.L CODE_FL_05E645          ;$05E37C |
    LDA.W #$9C24                  ;$05E380 |
    LDX.W #$00C5                  ;$05E383 |
    JSL.L SetObjSpriteMap          ;$05E386 |
    LDA.W #$00C0                  ;$05E38A |
    STA.W Obj_ZLayer,Y            ;$05E38D |
    LDA.W #$FF00                  ;$05E390 |
    STA.W Obj_YSpeed,Y            ;$05E393 |
    LDA.W #$0406                  ;$05E396 |
    JSL.L CODE_FL_00E169          ;$05E399 |
    LDA.W #$0407                  ;$05E39D |
    JSL.L CODE_FL_00E169          ;$05E3A0 |
    LDA.W #$9AEA                  ;$05E3A4 |
    LDX.W #$00C5                  ;$05E3A7 |
    JSL.L SetObjSpriteMap          ;$05E3AA |
    LDA.W #$0424                  ;$05E3AE |
    JSL.L CODE_FL_00E169          ;$05E3B1 |
    JML.L DestroyUsedObject       ;$05E3B5 |

CODE_05E3B9:
    JSL.L CODE_FL_05E5D2          ;$05E3B9 |
    LDA.W Obj_VAR0,Y              ;$05E3BD |
    JSL.L CODE_FL_05E645          ;$05E3C0 |
    LDA.W #$9AEA                  ;$05E3C4 |
    LDX.W #$00C5                  ;$05E3C7 |
    JSL.L SetObjSpriteMap          ;$05E3CA |
    LDA.W #$00C0                  ;$05E3CE |
    STA.W Obj_ZLayer,Y            ;$05E3D1 |
    LDA.W #$0600                  ;$05E3D4 |
    JSL.L CODE_FL_00E4F2          ;$05E3D7 |
    LDA.W #$FF00                  ;$05E3DB |
    STA.W Obj_YSpeed,Y            ;$05E3DE |
    LDA.W #$FF80                  ;$05E3E1 |
    JSL.L CODE_FL_00E593          ;$05E3E4 |
    LDA.W #$0622                  ;$05E3E8 |
    JSL.L CODE_FL_00E169          ;$05E3EB |
    LDA.W #$0623                  ;$05E3EF |
    JSL.L CODE_FL_00E169          ;$05E3F2 |
    LDA.W #$0624                  ;$05E3F6 |
    JSL.L CODE_FL_00E169          ;$05E3F9 |
    JML.L DestroyUsedObject       ;$05E3FD |

CODE_05E401:
    JSL.L CODE_FL_05E5D2          ;$05E401 |
    LDA.W Obj_VAR1,Y              ;$05E405 |
    JSL.L CODE_FL_03AC37          ;$05E408 |
    AND.W #$FFFE                  ;$05E40C |
    PHA                           ;$05E40F |
    TAX                           ;$05E410 |
    LDA.L DATA16_05E476,X         ;$05E411 |
    JSL.L CODE_FL_05E604          ;$05E415 |
    PLX                           ;$05E419 |
    LDA.W Obj_XPosition,Y         ;$05E41A |
    CLC                           ;$05E41D |
    ADC.L DATA16_05E47E,X         ;$05E41E |
    STA.W Obj_XPosition,Y         ;$05E422 |
    LDA.W Obj_YPosition,Y         ;$05E425 |
    CLC                           ;$05E428 |
    ADC.L DATA16_05E486,X         ;$05E429 |
    STA.W Obj_YPosition,Y         ;$05E42D |
    LDA.W #$0004                  ;$05E430 |
    JSL.L CallRNG_ModA            ;$05E433 |
    TAX                           ;$05E437 |
    LDA.L DATA16_05E48E,X         ;$05E438 |
    STA.W Obj_ZLayer,Y            ;$05E43C |
    LDA.W Obj_VAR0,Y              ;$05E43F |
    ASL A                         ;$05E442 |
    PHA                           ;$05E443 |
    TAX                           ;$05E444 |
    LDA.L DATA16_05E496,X         ;$05E445 |
    STA.W Obj_Pose,Y              ;$05E449 |
    LDA.L DATA16_05E4A2,X         ;$05E44C |
    TAX                           ;$05E450 |
    LDA.W Obj_VAR1,Y              ;$05E451 |
    JSL.L CODE_FL_059CC6          ;$05E454 |
    STA.W Obj_XSpeed,Y            ;$05E458 |
    TXA                           ;$05E45B |
    STA.W Obj_YSpeed,Y            ;$05E45C |
    LDA.W #$9AEA                  ;$05E45F |
    LDX.W #$00C5                  ;$05E462 |
    JSL.L SetObjSpriteMap          ;$05E465 |
    PLX                           ;$05E469 |
    LDA.L DATA16_05E4AE,X         ;$05E46A |
    JSL.L CODE_FL_00E17F          ;$05E46E |
    JML.L DestroyUsedObject       ;$05E472 |

DATA16_05E476:
    dw $1306,$0613,$1306,$0613    ;$05E476 |

DATA16_05E47E:
    dw $0000,$FFE8,$0000,$0018    ;$05E47E |

DATA16_05E486:
    dw $0018,$0000,$FFE8,$0000    ;$05E486 |

DATA16_05E48E:
    dw $0040,$00C0,$00C0,$00C0    ;$05E48E |

DATA16_05E496:
    dw $0034,$0035,$0034,$0035    ;$05E496 |
    dw $0034,$0035                ;$05E49E |

DATA16_05E4A2:
    dw $0600,$0500,$0400,$0600    ;$05E4A2 |
    dw $0500,$0400                ;$05E4AA |

DATA16_05E4AE:
    dw $0006,$0008,$000A,$0006    ;$05E4AE |
    dw $0008,$000A                ;$05E4B6 |

CODE_05E4BA:
    JSL.L CODE_FL_05E5D2          ;$05E4BA |
    LDA.W Obj_VAR1,Y              ;$05E4BE |
    JSL.L CODE_FL_03AC37          ;$05E4C1 |
    AND.W #$FFFE                  ;$05E4C5 |
    PHA                           ;$05E4C8 |
    TAX                           ;$05E4C9 |
    LDA.L DATA16_05E539,X         ;$05E4CA |
    JSL.L CODE_FL_05E604          ;$05E4CE |
    PLX                           ;$05E4D2 |
    LDA.W Obj_XPosition,Y         ;$05E4D3 |
    CLC                           ;$05E4D6 |
    ADC.L DATA16_05E541,X         ;$05E4D7 |
    STA.W Obj_XPosition,Y         ;$05E4DB |
    LDA.W Obj_YPosition,Y         ;$05E4DE |
    CLC                           ;$05E4E1 |
    ADC.L DATA16_05E549,X         ;$05E4E2 |
    STA.W Obj_YPosition,Y         ;$05E4E6 |
    LDA.W #$0004                  ;$05E4E9 |
    JSL.L CallRNG_ModA            ;$05E4EC |
    TAX                           ;$05E4F0 |
    LDA.L DATA16_05E551,X         ;$05E4F1 |
    STA.W Obj_ZLayer,Y            ;$05E4F5 |
    LDA.W Obj_VAR0,Y              ;$05E4F8 |
    ASL A                         ;$05E4FB |
    PHA                           ;$05E4FC |
    TAX                           ;$05E4FD |
    LDA.L DATA16_05E559,X         ;$05E4FE |
    STA.W Obj_Pose,Y              ;$05E502 |
    LDA.L DATA16_05E565,X         ;$05E505 |
    TAX                           ;$05E509 |
    LDA.W Obj_VAR1,Y              ;$05E50A |
    JSL.L CODE_FL_059CC6          ;$05E50D |
    STA.W Obj_XSpeed,Y            ;$05E511 |
    TXA                           ;$05E514 |
    STA.W Obj_YSpeed,Y            ;$05E515 |
    LDA.W #$9AEA                  ;$05E518 |
    LDX.W #$00C5                  ;$05E51B |
    JSL.L SetObjSpriteMap          ;$05E51E |
    LDA.W #$BDBD                  ;$05E522 |
    LDX.W #$0005                  ;$05E525 |
    JSL.L CODE_FL_00E1B7          ;$05E528 |
    PLX                           ;$05E52C |
    LDA.L DATA16_05E571,X         ;$05E52D |
    JSL.L CODE_FL_00E17F          ;$05E531 |
    JML.L DestroyUsedObject       ;$05E535 |

DATA16_05E539:
    dw $1306,$0613,$1306,$0613    ;$05E539 |

DATA16_05E541:
    dw $0000,$FFE8,$0000,$0018    ;$05E541 |

DATA16_05E549:
    dw $0018,$0000,$FFE8,$0000    ;$05E549 |

DATA16_05E551:
    dw $0040,$00C0,$00C0,$00C0    ;$05E551 |

DATA16_05E559:
    dw $002C,$002D,$002C,$002D    ;$05E559 |
    dw $002C,$002D                ;$05E561 |

DATA16_05E565:
    dw $0400,$0300,$0200,$0400    ;$05E565 |
    dw $0300,$0200                ;$05E56D |

DATA16_05E571:
    dw $000A,$000F,$0014,$000A    ;$05E571 |
    dw $000F,$0014                ;$05E579 |

CODE_05E57D:
    LDA.W #$0005                  ;$05E57D |
    STA.W Obj_VAR8,Y              ;$05E580 |

CODE_JP_05E583:
    LDA.W #$0046                  ;$05E583 |
    JSL.L PlaySFX                 ;$05E586 |
    JSL.L CODE_FL_00E0A3          ;$05E58A |
    TYX                           ;$05E58E |
    DEC.W Obj_VAR8,X              ;$05E58F |
    BEQ CODE_05E597               ;$05E592 |
    JMP.W CODE_JP_05E583          ;$05E594 |

CODE_05E597:
    JML.L DestroyUsedObject       ;$05E597 |

CODE_FL_05E59B:
    LDA.B WorkRAM_Start           ;$05E59B |
    LDX.W Obj_VAR1,Y              ;$05E59D |
    BPL CODE_05E5A6               ;$05E5A0 |
    EOR.W #$FFFF                  ;$05E5A2 |
    INC A                         ;$05E5A5 |

CODE_05E5A6:
    LDX.W Obj_VAR2,Y              ;$05E5A6 |

CODE_FL_05E5A9:
    CLC                           ;$05E5A9 |
    ADC.W Obj_XPositionMirror,X   ;$05E5AA |
    STA.W Obj_XPosition,Y         ;$05E5AD |
    LDA.W Obj_YPositionMirror,X   ;$05E5B0 |
    CLC                           ;$05E5B3 |
    ADC.B CompressedDataAddr      ;$05E5B4 |
    STA.W Obj_YPosition,Y         ;$05E5B6 |
    LDA.W #$8000                  ;$05E5B9 |
    STA.W Obj_XPositionFraction,Y ;$05E5BC |
    STA.W Obj_YPositionFraction,Y ;$05E5BF |
    RTL                           ;$05E5C2 |

CODE_FL_05E5C3:
    PHX                           ;$05E5C3 |
    LDA.B WorkRAM_Start           ;$05E5C4 |
    LDX.W Obj_VAR1,Y              ;$05E5C6 |
    BPL CODE_05E5CF               ;$05E5C9 |
    EOR.W #$FFFF                  ;$05E5CB |
    INC A                         ;$05E5CE |

CODE_05E5CF:
    PLX                           ;$05E5CF |
    BRA CODE_FL_05E5A9            ;$05E5D0 |

CODE_FL_05E5D2:
    LDX.W Obj_VAR2,Y              ;$05E5D2 |
    LDA.W Obj_XPositionMirror,X   ;$05E5D5 |
    STA.W Obj_XPosition,Y         ;$05E5D8 |
    LDA.W Obj_YPositionMirror,X   ;$05E5DB |
    STA.W Obj_YPosition,Y         ;$05E5DE |
    LDA.W #$8000                  ;$05E5E1 |
    STA.W Obj_XPositionFraction,Y ;$05E5E4 |
    STA.W Obj_YPositionFraction,Y ;$05E5E7 |
    RTL                           ;$05E5EA |


CODE_FL_05E5EB:
    LDX.W Obj_VAR2,Y              ;$05E5EB |
    LDA.W Obj_XPosition,X         ;$05E5EE |
    STA.W Obj_XPosition,Y         ;$05E5F1 |
    LDA.W Obj_YPosition,X         ;$05E5F4 |
    STA.W Obj_YPosition,Y         ;$05E5F7 |
    LDA.W #$8000                  ;$05E5FA |
    STA.W Obj_XPositionFraction,Y ;$05E5FD |
    STA.W Obj_YPositionFraction,Y ;$05E600 |
    RTL                           ;$05E603 |

CODE_FL_05E604:
    PHA                           ;$05E604 |
    AND.W #$FF00                  ;$05E605 |
    XBA                           ;$05E608 |
    TAX                           ;$05E609 |
    PLA                           ;$05E60A |
    AND.W #$00FF                  ;$05E60B |

CODE_FL_05E60E:
    PHA                           ;$05E60E |
    CPX.W #$0000                  ;$05E60F |
    BEQ CODE_05E618               ;$05E612 |
    JSL.L CODE_FL_05E620          ;$05E614 |

CODE_05E618:
    PLA                           ;$05E618 |
    BEQ CODE_05E61F               ;$05E619 |
    JSL.L CODE_FL_05E633          ;$05E61B |

CODE_05E61F:
    RTL                           ;$05E61F |

CODE_FL_05E620:
    TXA                           ;$05E620 |
    STA.B WorkRAM_Start           ;$05E621 |
    ASL A                         ;$05E623 |
    JSL.L CallRNG_ModA            ;$05E624 |
    SEC                           ;$05E628 |
    SBC.B WorkRAM_Start           ;$05E629 |
    CLC                           ;$05E62B |
    ADC.W Obj_XPosition,Y         ;$05E62C |
    STA.W Obj_XPosition,Y         ;$05E62F |
    RTL                           ;$05E632 |

CODE_FL_05E633:
    STA.B WorkRAM_Start           ;$05E633 |
    ASL A                         ;$05E635 |
    JSL.L CallRNG_ModA            ;$05E636 |
    SEC                           ;$05E63A |
    SBC.B WorkRAM_Start           ;$05E63B |
    CLC                           ;$05E63D |
    ADC.W Obj_YPosition,Y         ;$05E63E |
    STA.W Obj_YPosition,Y         ;$05E641 |
    RTL                           ;$05E644 |

CODE_FL_05E645:
    PHA                           ;$05E645 |
    AND.W #$FF00                  ;$05E646 |
    BPL CODE_05E64E               ;$05E649 |
    ORA.W #$00FF                  ;$05E64B |

CODE_05E64E:
    XBA                           ;$05E64E |
    LDX.W Obj_VAR1,Y              ;$05E64F |
    BPL CODE_05E658               ;$05E652 |
    EOR.W #$FFFF                  ;$05E654 |
    INC A                         ;$05E657 |

CODE_05E658:
    CLC                           ;$05E658 |
    ADC.W Obj_XPosition,Y         ;$05E659 |
    STA.W Obj_XPosition,Y         ;$05E65C |
    PLA                           ;$05E65F |
    XBA                           ;$05E660 |
    AND.W #$FF00                  ;$05E661 |
    BPL CODE_05E669               ;$05E664 |
    ORA.W #$00FF                  ;$05E666 |

CODE_05E669:
    XBA                           ;$05E669 |
    CLC                           ;$05E66A |
    ADC.W Obj_YPosition,Y         ;$05E66B |
    STA.W Obj_YPosition,Y         ;$05E66E |
    RTL                           ;$05E671 |

CODE_FL_05E672:
    TYX                           ;$05E672 |
    STZ.W Obj_XPosition,X         ;$05E673 |
    STZ.W Obj_XPositionFraction,X ;$05E676 |
    STZ.W Obj_YPosition,X         ;$05E679 |
    STZ.W Obj_YPositionFraction,X ;$05E67C |
    RTL                           ;$05E67F |
    JSL.L AS_ReadWord_L           ;$05E680 |
    PHA                           ;$05E684 |
    JSL.L AS_ReadWord_L           ;$05E685 |
    TAX                           ;$05E689 |
    JSL.L AS_ReadWord_L           ;$05E68A |
    TAY                           ;$05E68E |
    PLA                           ;$05E68F |

CODE_FL_05E690:
    STA.W ObjVar0_Temp            ;$05E690 |
    STX.W $372A                   ;$05E693 |
    STY.W $372C                   ;$05E696 |
    JSL.L CODE_FL_05E6CB          ;$05E699 |
    LDA.W #$0040                  ;$05E69D |
    STA.W ObjSlotMinimum          ;$05E6A0 |
    LDA.W #$007A                  ;$05E6A3 |
    STA.W ObjSlotMaximum          ;$05E6A6 |
    LDX.W $372A                   ;$05E6A9 |
    LDY.W $372C                   ;$05E6AC |
    LDA.W #$001D                  ;$05E6AF |
    JSL.L CreateNewObject         ;$05E6B2 |
    STA.W $32E0                   ;$05E6B6 |
    BCS CODE_05E6C7               ;$05E6B9 |
    TAX                           ;$05E6BB |
    LDA.W #$E718                  ;$05E6BC |
    LDX.W #$0005                  ;$05E6BF |
    JSL.L SA1_ExecuteSNES         ;$05E6C2 |
    CLC                           ;$05E6C6 |

CODE_05E6C7:
    LDA.W $32E0                   ;$05E6C7 |
    RTL                           ;$05E6CA |

CODE_FL_05E6CB:
    LDX.W #$0040                  ;$05E6CB |
    LDY.W #$0000                  ;$05E6CE |

CODE_05E6D1:
    LDA.W Obj_Category,X          ;$05E6D1 |
    CMP.W #$001D                  ;$05E6D4 |
    BNE CODE_05E6DE               ;$05E6D7 |
    JSL.L DestroyObject_L         ;$05E6D9 |
    INY                           ;$05E6DD |

CODE_05E6DE:
    INX                           ;$05E6DE |
    INX                           ;$05E6DF |
    CPX.W #$007A                  ;$05E6E0 |
    BCC CODE_05E6D1               ;$05E6E3 |
    TYA                           ;$05E6E5 |
    BEQ CODE_05E6F2               ;$05E6E6 |
    LDA.W #$E6F3                  ;$05E6E8 |
    LDX.W #$0005                  ;$05E6EB |
    JML.L SA1_ExecuteSNES         ;$05E6EE |


CODE_05E6F2:
    RTL                           ;$05E6F2 |
    LDX.W #$185D                  ;$05E6F3 |
    LDY.W #$3069                  ;$05E6F6 |
    LDA.W #$0011                  ;$05E6F9 |
    MVN $00,$00                   ;$05E6FC |
    LDA.W #$0080                  ;$05E6FF |
    TRB.W HDMA_Enable             ;$05E702 |
    STZ.W Enable_HDMA_Channel7    ;$05E705 |
    LDA.W #$E713                  ;$05E708 |
    LDX.W #$0005                  ;$05E70B |
    JSL.L SA1_ExecuteSNES         ;$05E70E |
    RTL                           ;$05E712 |
    JSL.L CODE_FL_05E73B          ;$05E713 |
    RTL                           ;$05E717 |
    JSL.L CODE_FL_05E729          ;$05E718 |
    LDX.W #$3069                  ;$05E71C |
    LDY.W #$185D                  ;$05E71F |
    LDA.W #$0011                  ;$05E722 |
    MVN $00,$00                   ;$05E725 |
    RTL                           ;$05E728 |

CODE_FL_05E729:
    LDA.W #$E734                  ;$05E729 |
    LDX.W #$0005                  ;$05E72C |
    JSL.L SA1_ExecuteSNES         ;$05E72F |
    RTL                           ;$05E733 |
    LDA.W Standard_Palette        ;$05E734 |
    STA.W $186F                   ;$05E737 |
    RTL                           ;$05E73A |

CODE_FL_05E73B:
    LDA.W #$E746                  ;$05E73B |
    LDX.W #$0005                  ;$05E73E |
    JSL.L SA1_ExecuteSNES         ;$05E741 |
    RTL                           ;$05E745 |
    LDA.W $186F                   ;$05E746 |
    STA.W Standard_Palette        ;$05E749 |
    RTL                           ;$05E74C |

CODE_05E74D:
    LDY.B $39                     ;$05E74D |
    LDA.W #$FFFF                  ;$05E74F |
    STA.W Obj_SpriteMapBank,Y     ;$05E752 |
    JSL.L CODE_FL_00E2F8          ;$05E755 |
    LDA.W #$AB90                  ;$05E759 |
    STA.W Obj_DrawCallback,Y      ;$05E75C |
    LDX.W Obj_VAR0,Y              ;$05E75F |
    BPL CODE_05E76D               ;$05E762 |
    LDA.W #$0000                  ;$05E764 |
    STA.W Obj_VAR6,Y              ;$05E767 |
    JMP.W CODE_JP_05E96C          ;$05E76A |

CODE_05E76D:
    LDA.L DATA8_05F70B,X          ;$05E76D |
    STA.W Obj_XPositionMirror,Y   ;$05E771 |
    LDA.L DATA8_05F70D,X          ;$05E774 |
    STA.W Obj_YPositionMirror,Y   ;$05E778 |
    LDA.L DATA8_05F70E,X          ;$05E77B |
    AND.W #$0080                  ;$05E77F |
    STA.W Obj_VAR2,Y              ;$05E782 |
    LDA.L DATA8_05F70E,X          ;$05E785 |
    AND.W #$007F                  ;$05E789 |
    TAX                           ;$05E78C |
    JMP.W (PTR16_05E790,X)        ;$05E78D |
PTR16_05E790:
    dw CODE_05E79A                ;$05E790 |
    dw CODE_05E7CA                ;$05E792 |
    dw CODE_05E7FF                ;$05E794 |
    dw CODE_05E82E                ;$05E796 |
    dw CODE_05E901                ;$05E798 |

CODE_05E79A:
    SEP #$20                      ;$05E79A |
    LDX.W Obj_VAR0,Y              ;$05E79C |
    LDA.L DATA8_05F70F,X          ;$05E79F |
    AND.B #$F0                    ;$05E7A3 |
    STA.W ColorAddition_Settings  ;$05E7A5 |
    LDA.L DATA8_05F710,X          ;$05E7A8 |
    STA.W CGADSUB_Settings        ;$05E7AC |
    LDA.L DATA8_05F711,X          ;$05E7AF |
    STA.W Background_Color        ;$05E7B3 |
    LDA.L DATA8_05F712,X          ;$05E7B6 |
    STA.W $3079                   ;$05E7BA |
    LDA.L DATA8_05F713,X          ;$05E7BD |
    STA.W $307A                   ;$05E7C1 |
    STZ.W SubScreenDesignation    ;$05E7C4 |
    JMP.W CODE_JP_05E851          ;$05E7C7 |


CODE_05E7CA:
    SEP #$20                      ;$05E7CA |
    LDX.W Obj_VAR0,Y              ;$05E7CC |
    LDA.L DATA8_05F70F,X          ;$05E7CF |
    AND.B #$F0                    ;$05E7D3 |
    ORA.B #$02                    ;$05E7D5 |
    STA.W ColorAddition_Settings  ;$05E7D7 |
    LDA.L DATA8_05F710,X          ;$05E7DA |
    STA.W CGADSUB_Settings        ;$05E7DE |
    LDA.L DATA8_05F711,X          ;$05E7E1 |
    STA.W Background_Color        ;$05E7E5 |
    LDA.L DATA8_05F712,X          ;$05E7E8 |
    STA.W $3079                   ;$05E7EC |
    LDA.L DATA8_05F713,X          ;$05E7EF |
    STA.W $307A                   ;$05E7F3 |
    LDA.L DATA8_05F714,X          ;$05E7F6 |
    STA.W SubScreenDesignation    ;$05E7FA |
    BRA CODE_JP_05E851            ;$05E7FD |


CODE_05E7FF:
    SEP #$20                      ;$05E7FF |
    LDX.W Obj_VAR0,Y              ;$05E801 |
    LDA.L DATA8_05F70F,X          ;$05E804 |
    AND.B #$F0                    ;$05E808 |
    ORA.B #$02                    ;$05E80A |
    STA.W ColorAddition_Settings  ;$05E80C |
    LDA.L DATA8_05F710,X          ;$05E80F |
    STA.W CGADSUB_Settings        ;$05E813 |
    LDA.B #$20                    ;$05E816 |
    STA.W Background_Color        ;$05E818 |
    LDA.B #$40                    ;$05E81B |
    STA.W $3079                   ;$05E81D |
    LDA.B #$80                    ;$05E820 |
    STA.W $307A                   ;$05E822 |
    LDA.L DATA8_05F711,X          ;$05E825 |
    STA.W SubScreenDesignation    ;$05E829 |
    BRA CODE_JP_05E851            ;$05E82C |


CODE_05E82E:
    SEP #$20                      ;$05E82E |
    LDX.W Obj_VAR0,Y              ;$05E830 |
    LDA.L DATA8_05F70F,X          ;$05E833 |
    AND.B #$C0                    ;$05E837 |
    STA.W ColorAddition_Settings  ;$05E839 |
    STZ.W CGADSUB_Settings        ;$05E83C |
    LDA.B #$20                    ;$05E83F |
    STA.W Background_Color        ;$05E841 |
    LDA.B #$40                    ;$05E844 |
    STA.W $3079                   ;$05E846 |
    LDA.B #$80                    ;$05E849 |
    STA.W $307A                   ;$05E84B |
    STZ.W SubScreenDesignation    ;$05E84E |

CODE_JP_05E851:
    LDA.W Obj_XPositionMirror,Y   ;$05E851 |
    STA.B SNES_WaitForCommand_waitForMessage;$05E854 |
    INC A                         ;$05E856 |
    STA.W Obj_XPositionMirror,Y   ;$05E857 |
    LDA.W Obj_YPositionMirror,Y   ;$05E85A |
    STA.B $16                     ;$05E85D |
    LDA.B [SNES_WaitForCommand_waitForMessage];$05E85F |
    AND.B #$01                    ;$05E861 |
    STA.W Obj_VAR1,Y              ;$05E863 |
    BNE CODE_05E884               ;$05E866 |
    LDA.W Layer12_WindowMask      ;$05E868 |
    AND.B #$CC                    ;$05E86B |
    STA.W Layer12_WindowMask      ;$05E86D |
    LDA.W Layer34_WindowMask      ;$05E870 |
    AND.B #$CC                    ;$05E873 |
    STA.W Layer34_WindowMask      ;$05E875 |
    LDA.W Object_Color_WindowMask ;$05E878 |
    AND.B #$CC                    ;$05E87B |
    ORA.B #$20                    ;$05E87D |
    LDX.W #$0041                  ;$05E87F |
    BRA CODE_05E88F               ;$05E882 |


CODE_05E884:
    STZ.W Layer12_WindowMask      ;$05E884 |
    STZ.W Layer34_WindowMask      ;$05E887 |
    LDA.B #$A0                    ;$05E88A |
    LDX.W #$0044                  ;$05E88C |

CODE_05E88F:
    STA.W Object_Color_WindowMask ;$05E88F |
    STZ.W Layer_WindowMaskLogic   ;$05E892 |
    LDA.B #$08                    ;$05E895 |
    STA.W ColorObj_WindowMaskLogic;$05E897 |
    REP #$20                      ;$05E89A |
    STX.B $28                     ;$05E89C |
    LDA.W #$EC65                  ;$05E89E |
    LDX.W #$0005                  ;$05E8A1 |
    JSL.L SA1_ExecuteSNES         ;$05E8A4 |

CODE_05E8A8:
    LDX.W Obj_XPositionMirror,Y   ;$05E8A8 |
    STX.B SNES_WaitForCommand_waitForMessage;$05E8AB |
    LDA.W Obj_YPositionMirror,Y   ;$05E8AD |
    STA.B $16                     ;$05E8B0 |
    LDA.B [SNES_WaitForCommand_waitForMessage];$05E8B2 |
    AND.W #$00FF                  ;$05E8B4 |
    CMP.W #$00FF                  ;$05E8B7 |
    BNE CODE_05E8D0               ;$05E8BA |
    INX                           ;$05E8BC |
    INX                           ;$05E8BD |
    TXA                           ;$05E8BE |
    STA.W Obj_XPositionMirror,Y   ;$05E8BF |
    LDA.B [SNES_WaitForCommand_waitForMessage];$05E8C2 |
    XBA                           ;$05E8C4 |
    AND.W #$00FF                  ;$05E8C5 |
    BEQ CODE_05E8E9               ;$05E8C8 |
    JSL.L CODE_FL_00E17F          ;$05E8CA |
    BRA CODE_05E8A8               ;$05E8CE |


CODE_05E8D0:
    LDX.W Obj_XPositionMirror,Y   ;$05E8D0 |
    LDA.W Obj_YPositionMirror,Y   ;$05E8D3 |
    LDY.W #$7B80                  ;$05E8D6 |
    JSL.L DepressOnSNES           ;$05E8D9 |
    TXA                           ;$05E8DD |
    LDY.B $39                     ;$05E8DE |
    STA.W Obj_XPositionMirror,Y   ;$05E8E0 |
    JSL.L CODE_FL_00E091          ;$05E8E3 |
    BRA CODE_05E8A8               ;$05E8E7 |


CODE_05E8E9:
    LDA.W Obj_VAR2,Y              ;$05E8E9 |
    BNE CODE_05E8F7               ;$05E8EC |
    STZ.W Enable_HDMA_Channel7    ;$05E8EE |

CODE_05E8F1:
    JSL.L CODE_FL_00E091          ;$05E8F1 |
    BRA CODE_05E8F1               ;$05E8F5 |


CODE_05E8F7:
    LDA.W #$E6F3                  ;$05E8F7 |
    LDX.W #$0005                  ;$05E8FA |
    JML.L SA1_ExecuteSNES         ;$05E8FD |


CODE_05E901:
    LDA.L DATA8_05F70E,X          ;$05E901 |
    AND.W #$0080                  ;$05E905 |
    BEQ CODE_05E90D               ;$05E908 |
    LDA.W #$0001                  ;$05E90A |

CODE_05E90D:
    ORA.W #$0005                  ;$05E90D |
    STA.W Obj_VAR1,Y              ;$05E910 |
    LDA.W #$0000                  ;$05E913 |
    STA.W Obj_VAR6,Y              ;$05E916 |
    SEP #$20                      ;$05E919 |
    LDX.W Obj_VAR0,Y              ;$05E91B |
    LDA.L DATA8_05F70F,X          ;$05E91E |
    STA.W CGADSUB_Settings        ;$05E922 |
    LDA.L DATA8_05F710,X          ;$05E925 |
    STA.W Background_Color        ;$05E929 |
    LDA.L DATA8_05F711,X          ;$05E92C |
    STA.W $3079                   ;$05E930 |
    LDA.L DATA8_05F712,X          ;$05E933 |
    STA.W $307A                   ;$05E937 |
    LDA.L DATA8_05F713,X          ;$05E93A |
    STA.W SubScreenDesignation    ;$05E93E |
    STZ.W Layer12_WindowMask      ;$05E941 |
    STZ.W Layer34_WindowMask      ;$05E944 |
    LDA.B #$A0                    ;$05E947 |
    STA.W Object_Color_WindowMask ;$05E949 |
    STZ.W Layer_WindowMaskLogic   ;$05E94C |
    LDA.B #$08                    ;$05E94F |
    STA.W ColorObj_WindowMaskLogic;$05E951 |
    REP #$20                      ;$05E954 |
    JSR.W CODE_FN_05EB68          ;$05E956 |
    JSL.L CODE_FL_05EBC9          ;$05E959 |
    LDA.W #$0044                  ;$05E95D |
    STA.B $28                     ;$05E960 |
    LDA.W #$EC65                  ;$05E962 |
    LDX.W #$0005                  ;$05E965 |
    JSL.L SA1_ExecuteSNES         ;$05E968 |

CODE_JP_05E96C:
    LDY.B $39                     ;$05E96C |
    LDA.W #$ECA2                  ;$05E96E |
    LDX.W #$0005                  ;$05E971 |
    JSL.L CODE_FL_00E1B7          ;$05E974 |
    LDA.W Obj_XPositionMirror,Y   ;$05E978 |
    STA.B SNES_WaitForCommand_waitForMessage;$05E97B |
    LDA.W Obj_YPositionMirror,Y   ;$05E97D |
    STA.B $16                     ;$05E980 |

CODE_JP_05E982:
    LDA.B [SNES_WaitForCommand_waitForMessage];$05E982 |
    INC.B SNES_WaitForCommand_waitForMessage;$05E984 |
    AND.W #$00FF                  ;$05E986 |
    TAX                           ;$05E989 |
    JMP.W (PTR16_05E98D,X)        ;$05E98A |

PTR16_05E98D:
    dw CODE_05E9A7                ;$05E98D |
    dw CODE_05E9B5                ;$05E98F |
    dw CODE_05E9DC                ;$05E991 |
    dw CODE_05EA13                ;$05E993 |
    dw CODE_05EA1C                ;$05E995 |
    dw CODE_05EA31                ;$05E997 |
    dw CODE_05EAC1                ;$05E999 |
    dw CODE_05EAD5                ;$05E99B |
    dw CODE_05EB21                ;$05E99D |
    dw CODE_05EB2F                ;$05E99F |
    dw CODE_05EAAC                ;$05E9A1 |
    dw CODE_05EB45                ;$05E9A3 |
    dw CODE_05EB51                ;$05E9A5 |

CODE_05E9A7:
    SEP #$20                      ;$05E9A7 |
    LDA.B [SNES_WaitForCommand_waitForMessage];$05E9A9 |
    STA.W ColorAddition_Settings  ;$05E9AB |
    REP #$20                      ;$05E9AE |
    INC.B SNES_WaitForCommand_waitForMessage;$05E9B0 |
    JMP.W CODE_JP_05E982          ;$05E9B2 |

CODE_05E9B5:
    LDA.B [SNES_WaitForCommand_waitForMessage];$05E9B5 |
    STA.W Obj_XSpeed,Y            ;$05E9B7 |
    INC.B SNES_WaitForCommand_waitForMessage;$05E9BA |
    INC.B SNES_WaitForCommand_waitForMessage;$05E9BC |
    LDA.B [SNES_WaitForCommand_waitForMessage];$05E9BE |
    STA.W Obj_YSpeed,Y            ;$05E9C0 |
    INC.B SNES_WaitForCommand_waitForMessage;$05E9C3 |
    INC.B SNES_WaitForCommand_waitForMessage;$05E9C5 |
    LDA.B [SNES_WaitForCommand_waitForMessage];$05E9C7 |
    STA.W Obj_XAcceleration,Y     ;$05E9C9 |
    INC.B SNES_WaitForCommand_waitForMessage;$05E9CC |
    INC.B SNES_WaitForCommand_waitForMessage;$05E9CE |
    LDA.B [SNES_WaitForCommand_waitForMessage];$05E9D0 |
    STA.W Obj_YAcceleration,Y     ;$05E9D2 |
    INC.B SNES_WaitForCommand_waitForMessage;$05E9D5 |
    INC.B SNES_WaitForCommand_waitForMessage;$05E9D7 |
    JMP.W CODE_JP_05E982          ;$05E9D9 |

CODE_05E9DC:
    LDA.B [SNES_WaitForCommand_waitForMessage];$05E9DC |
    CLC                           ;$05E9DE |
    ADC.W Obj_XSpeed,Y            ;$05E9DF |
    STA.W Obj_XSpeed,Y            ;$05E9E2 |
    INC.B SNES_WaitForCommand_waitForMessage;$05E9E5 |
    INC.B SNES_WaitForCommand_waitForMessage;$05E9E7 |
    LDA.B [SNES_WaitForCommand_waitForMessage];$05E9E9 |
    CLC                           ;$05E9EB |
    ADC.W Obj_YSpeed,Y            ;$05E9EC |
    STA.W Obj_YSpeed,Y            ;$05E9EF |
    INC.B SNES_WaitForCommand_waitForMessage;$05E9F2 |
    INC.B SNES_WaitForCommand_waitForMessage;$05E9F4 |
    LDA.B [SNES_WaitForCommand_waitForMessage];$05E9F6 |
    CLC                           ;$05E9F8 |
    ADC.W Obj_XAcceleration,Y     ;$05E9F9 |
    STA.W Obj_XAcceleration,Y     ;$05E9FC |
    INC.B SNES_WaitForCommand_waitForMessage;$05E9FF |
    INC.B SNES_WaitForCommand_waitForMessage;$05EA01 |
    LDA.B [SNES_WaitForCommand_waitForMessage];$05EA03 |
    CLC                           ;$05EA05 |
    ADC.W Obj_YAcceleration,Y     ;$05EA06 |
    STA.W Obj_YAcceleration,Y     ;$05EA09 |
    INC.B SNES_WaitForCommand_waitForMessage;$05EA0C |
    INC.B SNES_WaitForCommand_waitForMessage;$05EA0E |
    JMP.W CODE_JP_05E982          ;$05EA10 |

CODE_05EA13:
    LDA.W #$0002                  ;$05EA13 |
    STA.W Obj_VAR6,Y              ;$05EA16 |
    JMP.W CODE_JP_05E982          ;$05EA19 |

CODE_05EA1C:
    LDA.W #$0004                  ;$05EA1C |
    STA.W Obj_VAR6,Y              ;$05EA1F |
    LDA.W #$0000                  ;$05EA22 |
    STA.W Obj_VAR4,Y              ;$05EA25 |
    LDA.W #$0100                  ;$05EA28 |
    STA.W Obj_VAR5,Y              ;$05EA2B |
    JMP.W CODE_JP_05E982          ;$05EA2E |

CODE_05EA31:
    LDA.W #$0004                  ;$05EA31 |
    STA.W Obj_VAR6,Y              ;$05EA34 |
    LDA.B [SNES_WaitForCommand_waitForMessage];$05EA37 |
    STA.W Obj_VAR4,Y              ;$05EA39 |
    INC.B SNES_WaitForCommand_waitForMessage;$05EA3C |
    INC.B SNES_WaitForCommand_waitForMessage;$05EA3E |
    LDA.B [SNES_WaitForCommand_waitForMessage];$05EA40 |
    STA.W Obj_VAR5,Y              ;$05EA42 |
    INC.B SNES_WaitForCommand_waitForMessage;$05EA45 |
    INC.B SNES_WaitForCommand_waitForMessage;$05EA47 |
    JMP.W CODE_JP_05E982          ;$05EA49 |
    LDA.W #$0006                  ;$05EA4C |
    STA.W Obj_VAR6,Y              ;$05EA4F |
    LDA.B [SNES_WaitForCommand_waitForMessage];$05EA52 |
    STA.W Obj_VAR3,Y              ;$05EA54 |
    INC.B SNES_WaitForCommand_waitForMessage;$05EA57 |
    INC.B SNES_WaitForCommand_waitForMessage;$05EA59 |
    JMP.W CODE_JP_05E982          ;$05EA5B |

    LDA.B [SNES_WaitForCommand_waitForMessage];$05EA5E |
    STA.W Obj_VAR7,Y              ;$05EA60 |
    INC.B SNES_WaitForCommand_waitForMessage;$05EA63 |
    INC.B SNES_WaitForCommand_waitForMessage;$05EA65 |
    JMP.W CODE_JP_05E982          ;$05EA67 |

    LDA.B [SNES_WaitForCommand_waitForMessage];$05EA6A |
    CLC                           ;$05EA6C |
    ADC.W Obj_VAR7,Y              ;$05EA6D |
    STA.W Obj_VAR7,Y              ;$05EA70 |
    INC.B SNES_WaitForCommand_waitForMessage;$05EA73 |
    INC.B SNES_WaitForCommand_waitForMessage;$05EA75 |
    JMP.W CODE_JP_05E982          ;$05EA77 |

    LDA.B [SNES_WaitForCommand_waitForMessage];$05EA7A |
    STA.W Obj_XPositionFraction,Y ;$05EA7C |
    INC.B SNES_WaitForCommand_waitForMessage;$05EA7F |
    INC.B SNES_WaitForCommand_waitForMessage;$05EA81 |
    LDA.B [SNES_WaitForCommand_waitForMessage];$05EA83 |
    STA.W Obj_YPositionFraction,Y ;$05EA85 |
    INC.B SNES_WaitForCommand_waitForMessage;$05EA88 |
    INC.B SNES_WaitForCommand_waitForMessage;$05EA8A |
    JMP.W CODE_JP_05E982          ;$05EA8C |

    LDA.B [SNES_WaitForCommand_waitForMessage];$05EA8F |
    CLC                           ;$05EA91 |
    ADC.W Obj_XPositionFraction,Y ;$05EA92 |
    STA.W Obj_XPositionFraction,Y ;$05EA95 |
    INC.B SNES_WaitForCommand_waitForMessage;$05EA98 |
    INC.B SNES_WaitForCommand_waitForMessage;$05EA9A |
    LDA.B [SNES_WaitForCommand_waitForMessage];$05EA9C |
    CLC                           ;$05EA9E |
    ADC.W Obj_YPositionFraction,Y ;$05EA9F |
    STA.W Obj_YPositionFraction,Y ;$05EAA2 |
    INC.B SNES_WaitForCommand_waitForMessage;$05EAA5 |
    INC.B SNES_WaitForCommand_waitForMessage;$05EAA7 |
    JMP.W CODE_JP_05E982          ;$05EAA9 |


CODE_05EAAC:
    LDA.B [SNES_WaitForCommand_waitForMessage];$05EAAC |
    STA.W Obj_XPosition,Y         ;$05EAAE |
    INC.B SNES_WaitForCommand_waitForMessage;$05EAB1 |
    INC.B SNES_WaitForCommand_waitForMessage;$05EAB3 |
    LDA.B [SNES_WaitForCommand_waitForMessage];$05EAB5 |
    STA.W Obj_YPosition,Y         ;$05EAB7 |
    INC.B SNES_WaitForCommand_waitForMessage;$05EABA |
    INC.B SNES_WaitForCommand_waitForMessage;$05EABC |
    JMP.W CODE_JP_05E982          ;$05EABE |

CODE_05EAC1:
    LDA.B [SNES_WaitForCommand_waitForMessage];$05EAC1 |
    TAX                           ;$05EAC3 |
    INC.B SNES_WaitForCommand_waitForMessage;$05EAC4 |
    INC.B SNES_WaitForCommand_waitForMessage;$05EAC6 |
    LDA.B SNES_WaitForCommand_waitForMessage;$05EAC8 |
    STA.W Obj_XPositionMirror,Y   ;$05EACA |
    TXA                           ;$05EACD |
    JSL.L CODE_FL_00E17F          ;$05EACE |
    JMP.W CODE_JP_05E96C          ;$05EAD2 |

CODE_05EAD5:
    LDA.W #$FFFF                  ;$05EAD5 |
    STA.W ObjVar0_Temp            ;$05EAD8 |
    LDA.W #$001D                  ;$05EADB |
    JSL.L CreateNewObject         ;$05EADE |
    BCS CODE_05EB14               ;$05EAE2 |
    LDY.B $39                     ;$05EAE4 |
    TAX                           ;$05EAE6 |
    LDA.B [SNES_WaitForCommand_waitForMessage];$05EAE7 |
    STA.W Obj_XPositionMirror,X   ;$05EAE9 |
    INC.B SNES_WaitForCommand_waitForMessage;$05EAEC |
    INC.B SNES_WaitForCommand_waitForMessage;$05EAEE |
    LDA.B [SNES_WaitForCommand_waitForMessage];$05EAF0 |
    STA.W Obj_YPositionMirror,X   ;$05EAF2 |
    INC.B SNES_WaitForCommand_waitForMessage;$05EAF5 |
    LDA.W Obj_XPosition,Y         ;$05EAF7 |
    CLC                           ;$05EAFA |
    ADC.B [SNES_WaitForCommand_waitForMessage];$05EAFB |
    STA.W Obj_XPosition,X         ;$05EAFD |
    INC.B SNES_WaitForCommand_waitForMessage;$05EB00 |
    INC.B SNES_WaitForCommand_waitForMessage;$05EB02 |
    LDA.W Obj_YPosition,Y         ;$05EB04 |
    CLC                           ;$05EB07 |
    ADC.B [SNES_WaitForCommand_waitForMessage];$05EB08 |
    STA.W Obj_YPosition,X         ;$05EB0A |
    INC.B SNES_WaitForCommand_waitForMessage;$05EB0D |
    INC.B SNES_WaitForCommand_waitForMessage;$05EB0F |
    JMP.W CODE_JP_05E982          ;$05EB11 |

CODE_05EB14:
    LDA.B SNES_WaitForCommand_waitForMessage;$05EB14 |
    CLC                           ;$05EB16 |
    ADC.W #$0007                  ;$05EB17 |
    STA.B SNES_WaitForCommand_waitForMessage;$05EB1A |
    LDY.B $39                     ;$05EB1C |
    JMP.W CODE_JP_05E982          ;$05EB1E |


CODE_05EB21:
    LDA.W Obj_VAR0,Y              ;$05EB21 |
    BMI CODE_05EB29               ;$05EB24 |
    STZ.W Enable_HDMA_Channel7    ;$05EB26 |

CODE_05EB29:
    JSL.L CODE_FL_00E091          ;$05EB29 |
    BRA CODE_05EB29               ;$05EB2D |

CODE_05EB2F:
    LDA.W Obj_VAR0,Y              ;$05EB2F |
    BMI CODE_05EB41               ;$05EB32 |
    STZ.W Enable_HDMA_Channel7    ;$05EB34 |
    LDA.W #$E6F3                  ;$05EB37 |
    LDX.W #$0005                  ;$05EB3A |
    JSL.L SA1_ExecuteSNES         ;$05EB3D |

CODE_05EB41:
    JML.L DestroyUsedObject       ;$05EB41 |

CODE_05EB45:
    LDA.B [SNES_WaitForCommand_waitForMessage];$05EB45 |
    STA.W Obj_VAR8,Y              ;$05EB47 |
    INC.B SNES_WaitForCommand_waitForMessage;$05EB4A |
    INC.B SNES_WaitForCommand_waitForMessage;$05EB4C |
    JMP.W CODE_JP_05E982          ;$05EB4E |

CODE_05EB51:
    LDA.W Obj_VAR8,Y              ;$05EB51 |
    BEQ CODE_05EB61               ;$05EB54 |
    DEC A                         ;$05EB56 |
    STA.W Obj_VAR8,Y              ;$05EB57 |
    LDA.B [SNES_WaitForCommand_waitForMessage];$05EB5A |
    STA.B SNES_WaitForCommand_waitForMessage;$05EB5C |
    JMP.W CODE_JP_05E982          ;$05EB5E |

CODE_05EB61:
    INC.B SNES_WaitForCommand_waitForMessage;$05EB61 |
    INC.B SNES_WaitForCommand_waitForMessage;$05EB63 |
    JMP.W CODE_JP_05E982          ;$05EB65 |

CODE_FN_05EB68:
    LDY.W $32E0                   ;$05EB68 |
    LDA.W Obj_VAR1,Y              ;$05EB6B |
    BIT.W #$0004                  ;$05EB6E |
    BNE CODE_05EBB3               ;$05EB71 |
    LDA.W #$FFFF                  ;$05EB73 |
    STA.W $7B80                   ;$05EB76 |
    STZ.W $7C60                   ;$05EB79 |
    STA.W $7D40                   ;$05EB7C |
    STZ.W $7E20                   ;$05EB7F |
    LDX.W #$7B80                  ;$05EB82 |
    LDY.W #$7B82                  ;$05EB85 |
    LDA.W #$00DD                  ;$05EB88 |
    MVN $00,$00                   ;$05EB8B |
    LDX.W #$7C60                  ;$05EB8E |
    LDY.W #$7C62                  ;$05EB91 |
    LDA.W #$00DD                  ;$05EB94 |
    MVN $00,$00                   ;$05EB97 |
    LDX.W #$7D40                  ;$05EB9A |
    LDY.W #$7D42                  ;$05EB9D |
    LDA.W #$00DD                  ;$05EBA0 |
    MVN $00,$00                   ;$05EBA3 |
    LDX.W #$7E20                  ;$05EBA6 |
    LDY.W #$7E22                  ;$05EBA9 |
    LDA.W #$00DD                  ;$05EBAC |
    MVN $00,$00                   ;$05EBAF |
    RTS                           ;$05EBB2 |


CODE_05EBB3:
    LDA.W #$00FF                  ;$05EBB3 |
    STA.W $7B80                   ;$05EBB6 |
    STA.W $7B82                   ;$05EBB9 |
    LDX.W #$7B80                  ;$05EBBC |
    LDY.W #$7B84                  ;$05EBBF |
    LDA.W #$037B                  ;$05EBC2 |
    MVN $00,$00                   ;$05EBC5 |
    RTS                           ;$05EBC8 |

CODE_FL_05EBC9:
    LDA.W #$EBF4                  ;$05EBC9 |
    LDX.W #$0005                  ;$05EBCC |
    JSL.L SA1_ExecuteSNES         ;$05EBCF |
    JSR.W CODE_FN_05EB68          ;$05EBD3 |
    LDY.W $32E0                   ;$05EBD6 |
    LDA.W Obj_VAR1,Y              ;$05EBD9 |
    AND.W #$0003                  ;$05EBDC |
    ASL A                         ;$05EBDF |
    TAX                           ;$05EBE0 |
    LDA.L DATA16_05EC7E,X         ;$05EBE1 |
    STA.W Enable_HDMA_Channel7    ;$05EBE5 |
    LDA.W Obj_VAR1,Y              ;$05EBE8 |
    EOR.W #$0002                  ;$05EBEB |
    STA.W Obj_VAR1,Y              ;$05EBEE |
    LDY.B $39                     ;$05EBF1 |
    RTL                           ;$05EBF3 |
    LDY.W $32E0                   ;$05EBF4 |
    LDX.W #$7170                  ;$05EBF7 |
    LDA.W Obj_VAR1,Y              ;$05EBFA |
    BIT.W #$0002                  ;$05EBFD |
    BEQ CODE_05EC05               ;$05EC00 |
    LDX.W #$74F0                  ;$05EC02 |

CODE_05EC05:
    LDY.W #$0000                  ;$05EC05 |
    BIT.W #$0004                  ;$05EC08 |
    BNE CODE_05EC58               ;$05EC0B |
    BIT.W #$0001                  ;$05EC0D |
    BNE CODE_05EC2D               ;$05EC10 |
    SEP #$20                      ;$05EC12 |

CODE_05EC14:
    LDA.W $7B80,Y                 ;$05EC14 |
    STA.L WorkRAM_Start+$7E0000,X ;$05EC17 |
    LDA.W $7C60,Y                 ;$05EC1B |
    STA.L $7E0001,X               ;$05EC1E |
    INX                           ;$05EC22 |
    INX                           ;$05EC23 |
    INY                           ;$05EC24 |
    CPY.W #$00E0                  ;$05EC25 |
    BCC CODE_05EC14               ;$05EC28 |
    REP #$20                      ;$05EC2A |
    RTL                           ;$05EC2C |


CODE_05EC2D:
    SEP #$20                      ;$05EC2D |

CODE_05EC2F:
    LDA.W $7B80,Y                 ;$05EC2F |
    STA.L WorkRAM_Start+$7E0000,X ;$05EC32 |
    LDA.W $7C60,Y                 ;$05EC36 |
    STA.L $7E0001,X               ;$05EC39 |
    LDA.W $7D40,Y                 ;$05EC3D |
    STA.L CompressedDataAddr+$7E0000,X;$05EC40 |
    LDA.W $7E20,Y                 ;$05EC44 |
    STA.L $7E0003,X               ;$05EC47 |
    INX                           ;$05EC4B |
    INX                           ;$05EC4C |
    INX                           ;$05EC4D |
    INX                           ;$05EC4E |
    INY                           ;$05EC4F |
    CPY.W #$00E0                  ;$05EC50 |
    BCC CODE_05EC2F               ;$05EC53 |
    REP #$20                      ;$05EC55 |
    RTL                           ;$05EC57 |


CODE_05EC58:
    TXY                           ;$05EC58 |
    LDX.W #$7B80                  ;$05EC59 |
    LDA.W #$037F                  ;$05EC5C |
    PHB                           ;$05EC5F |
    MVN $7F,$00                   ;$05EC60 |
    PLB                           ;$05EC63 |
    RTL                           ;$05EC64 |
    SEP #$20                      ;$05EC65 |
    LDA.B $28                     ;$05EC67 |
    STA.W $4370                   ;$05EC69 |
    LDA.B #$05                    ;$05EC6C |
    STA.W $4374                   ;$05EC6E |
    LDA.B #$7F                    ;$05EC71 |
    STA.W $4377                   ;$05EC73 |
    LDA.B #$26                    ;$05EC76 |
    STA.W $4371                   ;$05EC78 |
    REP #$20                      ;$05EC7B |
    RTL                           ;$05EC7D |

DATA16_05EC7E:
    dw $EC86,$EC94,$EC8D,$EC9B    ;$05EC7E |
    dw $70F0,$F071,$7250,$F000    ;$05EC86 |
    dw $74F0,$D0F0,$0075,$70F0    ;$05EC8E |
    dw $F071,$7330,$F000,$74F0    ;$05EC96 |
    dw $B0F0,$0076                ;$05EC9E |
    LDY.B $39                     ;$05ECA2 |
    LDX.W Obj_VAR6,Y              ;$05ECA4 |
    JMP.W (PTR16_05ECAA,X)        ;$05ECA7 |
PTR16_05ECAA:
    dw CODE_05ED25                ;$05ECAA |
    dw CODE_05ECB0                ;$05ECAC |
    dw CODE_05ED26                ;$05ECAE |

CODE_05ECB0:
    LDA.W Obj_YAcceleration,Y     ;$05ECB0 |
    SEC                           ;$05ECB3 |
    SBC.W Obj_YSpeed,Y            ;$05ECB4 |
    BEQ CODE_05ED25               ;$05ECB7 |
    BMI CODE_05ED25               ;$05ECB9 |
    LDA.W Obj_XAcceleration,Y     ;$05ECBB |
    SEC                           ;$05ECBE |
    SBC.W Obj_XSpeed,Y            ;$05ECBF |
    BEQ CODE_05ED25               ;$05ECC2 |
    BMI CODE_05ED25               ;$05ECC4 |
    LDA.W Obj_YPosition,Y         ;$05ECC6 |
    CLC                           ;$05ECC9 |
    ADC.W Obj_YSpeed,Y            ;$05ECCA |
    BPL CODE_05ECD2               ;$05ECCD |
    LDA.W #$0000                  ;$05ECCF |

CODE_05ECD2:
    CMP.W #$00E0                  ;$05ECD2 |
    BCS CODE_05ED25               ;$05ECD5 |
    TAX                           ;$05ECD7 |
    LDA.W Obj_YPosition,Y         ;$05ECD8 |
    CLC                           ;$05ECDB |
    ADC.W Obj_YAcceleration,Y     ;$05ECDC |
    BMI CODE_05ED25               ;$05ECDF |
    CMP.W #$00E0                  ;$05ECE1 |
    BCC CODE_05ECE9               ;$05ECE4 |
    LDA.W #$00DF                  ;$05ECE6 |

CODE_05ECE9:
    STA.B WorkRAM_Start           ;$05ECE9 |
    LDA.W Obj_XPosition,Y         ;$05ECEB |
    CLC                           ;$05ECEE |
    ADC.W Obj_XSpeed,Y            ;$05ECEF |
    BPL CODE_05ECF7               ;$05ECF2 |
    LDA.W #$0000                  ;$05ECF4 |

CODE_05ECF7:
    CMP.W #$00E0                  ;$05ECF7 |
    BCS CODE_05ED25               ;$05ECFA |
    STA.B CompressedDataAddr      ;$05ECFC |
    LDA.W Obj_XPosition,Y         ;$05ECFE |
    CLC                           ;$05ED01 |
    ADC.W Obj_XAcceleration,Y     ;$05ED02 |
    BMI CODE_05ED25               ;$05ED05 |
    CMP.W #$0100                  ;$05ED07 |
    BCC CODE_05ED0F               ;$05ED0A |
    LDA.W #$00FF                  ;$05ED0C |

CODE_05ED0F:
    STA.B $04                     ;$05ED0F |

CODE_05ED11:
    STX.B $2C                     ;$05ED11 |
    LDA.B CompressedDataAddr      ;$05ED13 |
    STA.B $28                     ;$05ED15 |
    LDA.B $04                     ;$05ED17 |
    STA.B $2A                     ;$05ED19 |
    JSR.W CODE_FN_05EE5A          ;$05ED1B |
    LDX.B $2C                     ;$05ED1E |
    INX                           ;$05ED20 |
    CPX.B WorkRAM_Start           ;$05ED21 |
    BCC CODE_05ED11               ;$05ED23 |

CODE_05ED25:
    RTL                           ;$05ED25 |

CODE_05ED26:
    LDA.W Obj_XAcceleration,Y     ;$05ED26 |
    SEC                           ;$05ED29 |
    SBC.W Obj_XSpeed,Y            ;$05ED2A |
    BEQ CODE_05ED25               ;$05ED2D |
    BMI CODE_05ED25               ;$05ED2F |
    LSR A                         ;$05ED31 |
    STA.B WorkRAM_Start           ;$05ED32 |
    CLC                           ;$05ED34 |
    ADC.W Obj_XSpeed,Y            ;$05ED35 |
    CLC                           ;$05ED38 |
    ADC.W Obj_XPosition,Y         ;$05ED39 |
    STA.B $04                     ;$05ED3C |
    LDA.W Obj_YAcceleration,Y     ;$05ED3E |
    SEC                           ;$05ED41 |
    SBC.W Obj_YSpeed,Y            ;$05ED42 |
    BEQ CODE_05ED25               ;$05ED45 |
    BMI CODE_05ED25               ;$05ED47 |
    LSR A                         ;$05ED49 |
    STA.B CompressedDataAddr      ;$05ED4A |
    CLC                           ;$05ED4C |
    ADC.W Obj_YSpeed,Y            ;$05ED4D |
    CLC                           ;$05ED50 |
    ADC.W Obj_YPosition,Y         ;$05ED51 |
    STA.B $06                     ;$05ED54 |
    STZ.W HW_MCNT                 ;$05ED56 |
    LDA.B CompressedDataAddr      ;$05ED59 |
    STA.W HW_MA                   ;$05ED5B |
    LDA.W Obj_VAR4,Y              ;$05ED5E |
    ASL A                         ;$05ED61 |
    STA.W HW_MB                   ;$05ED62 |
    LDA.B $06                     ;$05ED65 |
    SEC                           ;$05ED67 |
    SBC.B CompressedDataAddr      ;$05ED68 |
    TAX                           ;$05ED6A |
    CLC                           ;$05ED6B |
    ADC.W $2307                   ;$05ED6C |
    BPL CODE_05ED74               ;$05ED6F |
    LDA.W #$0000                  ;$05ED71 |

CODE_05ED74:
    CMP.W #$00E0                  ;$05ED74 |
    BCS CODE_05ED25               ;$05ED77 |
    STA.B $08                     ;$05ED79 |
    LDA.W Obj_VAR5,Y              ;$05ED7B |
    ASL A                         ;$05ED7E |
    STA.W HW_MB                   ;$05ED7F |
    TXA                           ;$05ED82 |
    CLC                           ;$05ED83 |
    ADC.W $2307                   ;$05ED84 |
    BMI CODE_05ED25               ;$05ED87 |
    CMP.W #$00E0                  ;$05ED89 |
    BCC CODE_05ED91               ;$05ED8C |
    LDA.W #$00DF                  ;$05ED8E |

CODE_05ED91:
    STA.B Execute_AlreadyOnSNES   ;$05ED91 |
    STZ.B SNES_WaitForCommand_waitForMessage;$05ED93 |
    LDA.B WorkRAM_Start           ;$05ED95 |
    STA.B $16                     ;$05ED97 |
    STZ.B $18                     ;$05ED99 |
    STZ.B $1A                     ;$05ED9B |
    LDX.W #$0020                  ;$05ED9D |

CODE_05EDA0:
    ASL.B SNES_WaitForCommand_waitForMessage;$05EDA0 |
    ROL.B $16                     ;$05EDA2 |
    ROL.B $18                     ;$05EDA4 |
    ROL.B $1A                     ;$05EDA6 |
    SEC                           ;$05EDA8 |
    LDA.B $18                     ;$05EDA9 |
    SBC.B CompressedDataAddr      ;$05EDAB |
    TAY                           ;$05EDAD |
    LDA.B $1A                     ;$05EDAE |
    SBC.W #$0000                  ;$05EDB0 |
    BCC CODE_05EDBB               ;$05EDB3 |
    STY.B $18                     ;$05EDB5 |
    STA.B $1A                     ;$05EDB7 |
    INC.B SNES_WaitForCommand_waitForMessage;$05EDB9 |

CODE_05EDBB:
    DEX                           ;$05EDBB |
    BNE CODE_05EDA0               ;$05EDBC |
    LDA.W #$0000                  ;$05EDBE |

CODE_JP_05EDC1:
    STA.B $0C                     ;$05EDC1 |
    CLC                           ;$05EDC3 |
    ADC.B CompressedDataAddr      ;$05EDC4 |
    ASL A                         ;$05EDC6 |
    TAX                           ;$05EDC7 |
    LDA.L DATA8_05EF0B,X          ;$05EDC8 |
    STA.W HW_MA                   ;$05EDCC |
    LDA.B CompressedDataAddr      ;$05EDCF |
    SEC                           ;$05EDD1 |
    SBC.B $0C                     ;$05EDD2 |
    ASL A                         ;$05EDD4 |
    TAX                           ;$05EDD5 |
    LDA.L DATA8_05EF0B,X          ;$05EDD6 |
    STA.W HW_MB                   ;$05EDDA |
    LDX.B $16                     ;$05EDDD |
    LDY.W $2308                   ;$05EDDF |
    LDA.W HW_MR                   ;$05EDE2 |
    LSR A                         ;$05EDE5 |
    STA.W HW_MA                   ;$05EDE6 |
    STX.W HW_MB                   ;$05EDE9 |
    NOP                           ;$05EDEC |
    LDA.W HW_MR                   ;$05EDED |
    ASL A                         ;$05EDF0 |
    LDA.W $2308                   ;$05EDF1 |
    ROL A                         ;$05EDF4 |
    STA.B $18                     ;$05EDF5 |
    STY.W HW_MA                   ;$05EDF7 |
    LDA.B SNES_WaitForCommand_waitForMessage;$05EDFA |
    LSR A                         ;$05EDFC |
    STA.W HW_MB                   ;$05EDFD |
    NOP                           ;$05EE00 |
    LDA.W HW_MR                   ;$05EE01 |
    ASL A                         ;$05EE04 |
    LDA.W $2308                   ;$05EE05 |
    STX.W HW_MB                   ;$05EE08 |
    ROL A                         ;$05EE0B |
    ADC.B $18                     ;$05EE0C |
    ADC.W HW_MR                   ;$05EE0E |
    STA.B $18                     ;$05EE11 |
    LDA.B $04                     ;$05EE13 |
    SEC                           ;$05EE15 |
    SBC.B $18                     ;$05EE16 |
    STA.B $28                     ;$05EE18 |
    PHA                           ;$05EE1A |
    LDA.B $04                     ;$05EE1B |
    CLC                           ;$05EE1D |
    ADC.B $18                     ;$05EE1E |
    STA.B $2A                     ;$05EE20 |
    PHA                           ;$05EE22 |
    LDA.B $06                     ;$05EE23 |
    SEC                           ;$05EE25 |
    SBC.B $0C                     ;$05EE26 |
    STA.B $2C                     ;$05EE28 |
    CMP.B $08                     ;$05EE2A |
    BCC CODE_05EE35               ;$05EE2C |
    CMP.B Execute_AlreadyOnSNES   ;$05EE2E |
    BCS CODE_05EE35               ;$05EE30 |
    JSR.W CODE_FN_05EE5A          ;$05EE32 |

CODE_05EE35:
    PLA                           ;$05EE35 |
    STA.B $2A                     ;$05EE36 |
    PLA                           ;$05EE38 |
    STA.B $28                     ;$05EE39 |
    LDA.B $0C                     ;$05EE3B |
    BEQ CODE_05EE4F               ;$05EE3D |
    CLC                           ;$05EE3F |
    ADC.B $06                     ;$05EE40 |
    STA.B $2C                     ;$05EE42 |
    CMP.B $08                     ;$05EE44 |
    BCC CODE_05EE4F               ;$05EE46 |
    CMP.B Execute_AlreadyOnSNES   ;$05EE48 |
    BCS CODE_05EE4F               ;$05EE4A |
    JSR.W CODE_FN_05EE5A          ;$05EE4C |

CODE_05EE4F:
    LDA.B $0C                     ;$05EE4F |
    INC A                         ;$05EE51 |
    CMP.B CompressedDataAddr      ;$05EE52 |
    BCS CODE_05EE59               ;$05EE54 |
    JMP.W CODE_JP_05EDC1          ;$05EE56 |

CODE_05EE59:
    RTL                           ;$05EE59 |

CODE_FN_05EE5A:
    LDA.B $2C                     ;$05EE5A |
    ASL A                         ;$05EE5C |
    ASL A                         ;$05EE5D |
    TAY                           ;$05EE5E |
    LDA.B $28                     ;$05EE5F |
    BPL CODE_05EE67               ;$05EE61 |
    STZ.B $28                     ;$05EE63 |
    BRA CODE_05EE6E               ;$05EE65 |

CODE_05EE67:
    CMP.W #$0100                  ;$05EE67 |
    BCS CODE_05EE8A               ;$05EE6A |
    STA.B $28                     ;$05EE6C |

CODE_05EE6E:
    LDA.B $2A                     ;$05EE6E |
    BMI CODE_05EE8A               ;$05EE70 |
    CMP.W #$0100                  ;$05EE72 |
    BCC CODE_05EE7A               ;$05EE75 |
    LDA.W #$00FF                  ;$05EE77 |

CODE_05EE7A:
    XBA                           ;$05EE7A |
    ORA.B $28                     ;$05EE7B |
    LDX.W $7B80,Y                 ;$05EE7D |
    CPX.W #$00FF                  ;$05EE80 |
    BEQ CODE_05EE87               ;$05EE83 |
    INY                           ;$05EE85 |
    INY                           ;$05EE86 |

CODE_05EE87:
    STA.W $7B80,Y                 ;$05EE87 |

CODE_05EE8A:
    RTS                           ;$05EE8A |

DATA8_05EE8B:
    db $00,$06,$0C,$12,$19,$1F,$25,$2B;$05EE8B |
    db $31,$38,$3E,$44,$4A,$50,$56,$5C;$05EE93 |
    db $61,$67,$6D,$73,$78,$7E,$83,$88;$05EE9B |
    db $8E,$93,$98,$9D,$A2,$A7,$AB,$B0;$05EEA3 |
    db $B5,$B9,$BD,$C1,$C5,$C9,$CD,$D1;$05EEAB |
    db $D4,$D8,$DB,$DE,$E1,$E4,$E7,$EA;$05EEB3 |
    db $EC,$EE,$F1,$F3,$F4,$F6,$F8,$F9;$05EEBB |
    db $FB,$FC,$FD,$FE,$FE,$FF,$FF,$FF;$05EEC3 |
    db $00,$FF,$FF,$FF,$FE,$FE,$FD,$FC;$05EECB |
    db $FB,$F9,$F8,$F6,$F4,$F3,$F1,$EE;$05EED3 |
    db $EC,$EA,$E7,$E4,$E1,$DE,$DB,$D8;$05EEDB |
    db $D4,$D1,$CD,$C9,$C5,$C1,$BD,$B9;$05EEE3 |
    db $B5,$B0,$AB,$A7,$A2,$9D,$98,$93;$05EEEB |
    db $8E,$88,$83,$7E,$78,$73,$6D,$67;$05EEF3 |
    db $61,$5C,$56,$50,$4A,$44,$3E,$38;$05EEFB |
    db $31,$2B,$25,$1F,$19,$12,$0C,$06;$05EF03 |

DATA8_05EF0B:
    db $00,$00,$00,$01,$6A,$01,$BB,$01;$05EF0B |
    db $00,$02,$3C,$02,$73,$02,$A5,$02;$05EF13 |
    db $D4,$02,$00,$03,$29,$03,$51,$03;$05EF1B |
    db $76,$03,$9B,$03,$BD,$03,$DF,$03;$05EF23 |
    db $00,$04,$1F,$04,$3E,$04,$5B,$04;$05EF2B |
    db $78,$04,$95,$04,$B0,$04,$CB,$04;$05EF33 |
    db $E6,$04,$00,$05,$19,$05,$32,$05;$05EF3B |
    db $4A,$05,$62,$05,$7A,$05,$91,$05;$05EF43 |
    db $A8,$05,$BE,$05,$D4,$05,$EA,$05;$05EF4B |
    db $00,$06,$15,$06,$2A,$06,$3E,$06;$05EF53 |
    db $53,$06,$67,$06,$7B,$06,$8E,$06;$05EF5B |
    db $A2,$06,$B5,$06,$C8,$06,$DB,$06;$05EF63 |
    db $ED,$06,$00,$07,$12,$07,$24,$07;$05EF6B |
    db $36,$07,$47,$07,$59,$07,$6A,$07;$05EF73 |
    db $7B,$07,$8C,$07,$9D,$07,$AE,$07;$05EF7B |
    db $BE,$07,$CF,$07,$DF,$07,$EF,$07;$05EF83 |
    db $00,$08,$0F,$08,$1F,$08,$2F,$08;$05EF8B |
    db $3F,$08,$4E,$08,$5D,$08,$6D,$08;$05EF93 |
    db $7C,$08,$8B,$08,$9A,$08,$A9,$08;$05EF9B |
    db $B7,$08,$C6,$08,$D4,$08,$E3,$08;$05EFA3 |
    db $F1,$08,$00,$09,$0E,$09,$1C,$09;$05EFAB |
    db $2A,$09,$38,$09,$46,$09,$53,$09;$05EFB3 |
    db $61,$09,$6F,$09,$7C,$09,$8A,$09;$05EFBB |
    db $97,$09,$A4,$09,$B2,$09,$BF,$09;$05EFC3 |
    db $CC,$09,$D9,$09,$E6,$09,$F3,$09;$05EFCB |
    db $00,$0A,$0C,$0A,$19,$0A,$26,$0A;$05EFD3 |
    db $32,$0A,$3F,$0A,$4B,$0A,$58,$0A;$05EFDB |
    db $64,$0A,$70,$0A,$7C,$0A,$89,$0A;$05EFE3 |
    db $95,$0A,$A1,$0A,$AD,$0A,$B9,$0A;$05EFEB |
    db $C5,$0A,$D1,$0A,$DC,$0A,$E8,$0A;$05EFF3 |
    db $F4,$0A,$00,$0B,$0B,$0B,$17,$0B;$05EFFB |
    db $22,$0B,$2E,$0B,$39,$0B,$44,$0B;$05F003 |
    db $50,$0B,$5B,$0B,$66,$0B,$72,$0B;$05F00B |
    db $7D,$0B,$88,$0B,$93,$0B,$9E,$0B;$05F013 |
    db $A9,$0B,$B4,$0B,$BF,$0B,$CA,$0B;$05F01B |
    db $D5,$0B,$DF,$0B,$EA,$0B,$F5,$0B;$05F023 |
    db $00,$0C,$0A,$0C,$15,$0C,$1F,$0C;$05F02B |
    db $2A,$0C,$34,$0C,$3F,$0C,$49,$0C;$05F033 |
    db $54,$0C,$5E,$0C,$68,$0C,$73,$0C;$05F03B |
    db $7D,$0C,$87,$0C,$91,$0C,$9C,$0C;$05F043 |
    db $A6,$0C,$B0,$0C,$BA,$0C,$C4,$0C;$05F04B |
    db $CE,$0C,$D8,$0C,$E2,$0C,$EC,$0C;$05F053 |
    db $F6,$0C,$00,$0D,$09,$0D,$13,$0D;$05F05B |
    db $1D,$0D,$27,$0D,$30,$0D,$3A,$0D;$05F063 |
    db $44,$0D,$4D,$0D,$57,$0D,$61,$0D;$05F06B |
    db $6A,$0D,$74,$0D,$7D,$0D,$87,$0D;$05F073 |
    db $90,$0D,$99,$0D,$A3,$0D,$AC,$0D;$05F07B |
    db $B6,$0D,$BF,$0D,$C8,$0D,$D1,$0D;$05F083 |
    db $DB,$0D,$E4,$0D,$ED,$0D,$F6,$0D;$05F08B |
    db $00,$0E,$09,$0E,$12,$0E,$1B,$0E;$05F093 |
    db $24,$0E,$2D,$0E,$36,$0E,$3F,$0E;$05F09B |
    db $48,$0E,$51,$0E,$5A,$0E,$63,$0E;$05F0A3 |
    db $6C,$0E,$74,$0E,$7D,$0E,$86,$0E;$05F0AB |
    db $8F,$0E,$98,$0E,$A0,$0E,$A9,$0E;$05F0B3 |
    db $B2,$0E,$BB,$0E,$C3,$0E,$CC,$0E;$05F0BB |
    db $D5,$0E,$DD,$0E,$E6,$0E,$EE,$0E;$05F0C3 |
    db $F7,$0E,$00,$0F,$08,$0F,$11,$0F;$05F0CB |
    db $19,$0F,$21,$0F,$2A,$0F,$32,$0F;$05F0D3 |
    db $3B,$0F,$43,$0F,$4C,$0F,$54,$0F;$05F0DB |
    db $5C,$0F,$65,$0F,$6D,$0F,$75,$0F;$05F0E3 |
    db $7D,$0F,$86,$0F,$8E,$0F,$96,$0F;$05F0EB |
    db $9E,$0F,$A7,$0F,$AF,$0F,$B7,$0F;$05F0F3 |
    db $BF,$0F,$C7,$0F,$CF,$0F,$D7,$0F;$05F0FB |
    db $DF,$0F,$E7,$0F,$EF,$0F,$F7,$0F;$05F103 |
    db $00,$10,$07,$10,$0F,$10,$17,$10;$05F10B |
    db $1F,$10,$27,$10,$2F,$10,$37,$10;$05F113 |
    db $3F,$10,$47,$10,$4F,$10,$57,$10;$05F11B |
    db $5E,$10,$66,$10,$6E,$10,$76,$10;$05F123 |
    db $7E,$10,$85,$10,$8D,$10,$95,$10;$05F12B |
    db $9C,$10,$A4,$10,$AC,$10,$B4,$10;$05F133 |
    db $BB,$10,$C3,$10,$CA,$10,$D2,$10;$05F13B |
    db $DA,$10,$E1,$10,$E9,$10,$F0,$10;$05F143 |
    db $F8,$10,$00,$11,$07,$11,$0F,$11;$05F14B |
    db $16,$11,$1E,$11,$25,$11,$2C,$11;$05F153 |
    db $34,$11,$3B,$11,$43,$11,$4A,$11;$05F15B |
    db $52,$11,$59,$11,$60,$11,$68,$11;$05F163 |
    db $6F,$11,$76,$11,$7E,$11,$85,$11;$05F16B |
    db $8C,$11,$94,$11,$9B,$11,$A2,$11;$05F173 |
    db $A9,$11,$B1,$11,$B8,$11,$BF,$11;$05F17B |
    db $C6,$11,$CD,$11,$D5,$11,$DC,$11;$05F183 |
    db $E3,$11,$EA,$11,$F1,$11,$F8,$11;$05F18B |
    db $00,$12,$07,$12,$0E,$12,$15,$12;$05F193 |
    db $1C,$12,$23,$12,$2A,$12,$31,$12;$05F19B |
    db $38,$12,$3F,$12,$46,$12,$4D,$12;$05F1A3 |
    db $54,$12,$5B,$12,$62,$12,$69,$12;$05F1AB |
    db $70,$12,$77,$12,$7E,$12,$85,$12;$05F1B3 |
    db $8C,$12,$92,$12,$99,$12,$A0,$12;$05F1BB |
    db $A7,$12,$AE,$12,$B5,$12,$BC,$12;$05F1C3 |
    db $C2,$12,$C9,$12,$D0,$12,$D7,$12;$05F1CB |
    db $DE,$12,$E4,$12,$EB,$12,$F2,$12;$05F1D3 |
    db $F9,$12,$00,$13,$06,$13,$0D,$13;$05F1DB |
    db $14,$13,$1A,$13,$21,$13,$28,$13;$05F1E3 |
    db $2E,$13,$35,$13,$3C,$13,$42,$13;$05F1EB |
    db $49,$13,$50,$13,$56,$13,$5D,$13;$05F1F3 |
    db $64,$13,$6A,$13,$71,$13,$77,$13;$05F1FB |
    db $7E,$13,$84,$13,$8B,$13,$92,$13;$05F203 |
    db $98,$13,$9F,$13,$A5,$13,$AC,$13;$05F20B |
    db $B2,$13,$B9,$13,$BF,$13,$C6,$13;$05F213 |
    db $CC,$13,$D3,$13,$D9,$13,$DF,$13;$05F21B |
    db $E6,$13,$EC,$13,$F3,$13,$F9,$13;$05F223 |
    db $00,$14,$06,$14,$0C,$14,$13,$14;$05F22B |
    db $19,$14,$1F,$14,$26,$14,$2C,$14;$05F233 |
    db $32,$14,$39,$14,$3F,$14,$45,$14;$05F23B |
    db $4C,$14,$52,$14,$58,$14,$5F,$14;$05F243 |
    db $65,$14,$6B,$14,$71,$14,$78,$14;$05F24B |
    db $7E,$14,$84,$14,$8A,$14,$91,$14;$05F253 |
    db $97,$14,$9D,$14,$A3,$14,$A9,$14;$05F25B |
    db $B0,$14,$B6,$14,$BC,$14,$C2,$14;$05F263 |
    db $C8,$14,$CF,$14,$D5,$14,$DB,$14;$05F26B |
    db $E1,$14,$E7,$14,$ED,$14,$F3,$14;$05F273 |
    db $F9,$14,$00,$15,$06,$15,$0C,$15;$05F27B |
    db $12,$15,$18,$15,$1E,$15,$24,$15;$05F283 |
    db $2A,$15,$30,$15,$36,$15,$3C,$15;$05F28B |
    db $42,$15,$48,$15,$4E,$15,$54,$15;$05F293 |
    db $5A,$15,$60,$15,$66,$15,$6C,$15;$05F29B |
    db $72,$15,$78,$15,$7E,$15,$84,$15;$05F2A3 |
    db $8A,$15,$90,$15,$96,$15,$9C,$15;$05F2AB |
    db $A2,$15,$A8,$15,$AD,$15,$B3,$15;$05F2B3 |
    db $B9,$15,$BF,$15,$C5,$15,$CB,$15;$05F2BB |
    db $D1,$15,$D7,$15,$DC,$15,$E2,$15;$05F2C3 |
    db $E8,$15,$EE,$15,$F4,$15,$FA,$15;$05F2CB |
    db $00,$16,$05,$16,$0B,$16,$11,$16;$05F2D3 |
    db $17,$16,$1D,$16,$22,$16,$28,$16;$05F2DB |
    db $2E,$16,$34,$16,$39,$16,$3F,$16;$05F2E3 |
    db $45,$16,$4B,$16,$50,$16,$56,$16;$05F2EB |
    db $5C,$16,$62,$16,$67,$16,$6D,$16;$05F2F3 |
    db $73,$16,$78,$16,$7E,$16,$84,$16;$05F2FB |
    db $89,$16,$8F,$16,$95,$16,$9A,$16;$05F303 |
    db $A0,$16,$A6,$16,$AB,$16,$B1,$16;$05F30B |
    db $B7,$16,$BC,$16,$C2,$16,$C8,$16;$05F313 |
    db $CD,$16,$D3,$16,$D8,$16,$DE,$16;$05F31B |
    db $E4,$16,$E9,$16,$EF,$16,$F4,$16;$05F323 |
    db $FA,$16,$00,$17,$05,$17,$0B,$17;$05F32B |
    db $10,$17,$16,$17,$1B,$17,$21,$17;$05F333 |
    db $26,$17,$2C,$17,$31,$17,$37,$17;$05F33B |
    db $3C,$17,$42,$17,$47,$17,$4D,$17;$05F343 |
    db $52,$17,$58,$17,$5D,$17,$63,$17;$05F34B |
    db $68,$17,$6E,$17,$73,$17,$79,$17;$05F353 |
    db $7E,$17,$84,$17,$89,$17,$8E,$17;$05F35B |
    db $94,$17,$99,$17,$9F,$17,$A4,$17;$05F363 |
    db $AA,$17,$AF,$17,$B4,$17,$BA,$17;$05F36B |
    db $BF,$17,$C5,$17,$CA,$17,$CF,$17;$05F373 |
    db $D5,$17,$DA,$17,$DF,$17,$E5,$17;$05F37B |
    db $EA,$17,$EF,$17,$F5,$17,$FA,$17;$05F383 |
    db $00,$18,$05,$18,$0A,$18,$0F,$18;$05F38B |
    db $15,$18,$1A,$18,$1F,$18,$25,$18;$05F393 |
    db $2A,$18,$2F,$18,$35,$18,$3A,$18;$05F39B |
    db $3F,$18,$44,$18,$4A,$18,$4F,$18;$05F3A3 |
    db $54,$18,$5A,$18,$5F,$18,$64,$18;$05F3AB |
    db $69,$18,$6E,$18,$74,$18,$79,$18;$05F3B3 |
    db $7E,$18,$83,$18,$89,$18,$8E,$18;$05F3BB |
    db $93,$18,$98,$18,$9D,$18,$A3,$18;$05F3C3 |
    db $A8,$18,$AD,$18,$B2,$18,$B7,$18;$05F3CB |
    db $BD,$18,$C2,$18,$C7,$18,$CC,$18;$05F3D3 |
    db $D1,$18,$D6,$18,$DC,$18,$E1,$18;$05F3DB |
    db $E6,$18,$EB,$18,$F0,$18,$F5,$18;$05F3E3 |
    db $FA,$18,$00,$19,$05,$19,$0A,$19;$05F3EB |
    db $0F,$19,$14,$19,$19,$19,$1E,$19;$05F3F3 |
    db $23,$19,$28,$19,$2D,$19,$32,$19;$05F3FB |
    db $38,$19,$3D,$19,$42,$19,$47,$19;$05F403 |
    db $4C,$19,$51,$19,$56,$19,$5B,$19;$05F40B |
    db $60,$19,$65,$19,$6A,$19,$6F,$19;$05F413 |
    db $74,$19,$79,$19,$7E,$19,$83,$19;$05F41B |
    db $88,$19,$8D,$19,$92,$19,$97,$19;$05F423 |
    db $9C,$19,$A1,$19,$A6,$19,$AB,$19;$05F42B |
    db $B0,$19,$B5,$19,$BA,$19,$BF,$19;$05F433 |
    db $C4,$19,$C9,$19,$CE,$19,$D3,$19;$05F43B |
    db $D8,$19,$DD,$19,$E2,$19,$E7,$19;$05F443 |
    db $EC,$19,$F1,$19,$F6,$19,$FB,$19;$05F44B |
    db $00,$1A,$04,$1A,$09,$1A,$0E,$1A;$05F453 |
    db $13,$1A,$18,$1A,$1D,$1A,$22,$1A;$05F45B |
    db $27,$1A,$2C,$1A,$31,$1A,$35,$1A;$05F463 |
    db $3A,$1A,$3F,$1A,$44,$1A,$49,$1A;$05F46B |
    db $4E,$1A,$53,$1A,$58,$1A,$5C,$1A;$05F473 |
    db $61,$1A,$66,$1A,$6B,$1A,$70,$1A;$05F47B |
    db $75,$1A,$79,$1A,$7E,$1A,$83,$1A;$05F483 |
    db $88,$1A,$8D,$1A,$92,$1A,$96,$1A;$05F48B |
    db $9B,$1A,$A0,$1A,$A5,$1A,$AA,$1A;$05F493 |
    db $AE,$1A,$B3,$1A,$B8,$1A,$BD,$1A;$05F49B |
    db $C2,$1A,$C6,$1A,$CB,$1A,$D0,$1A;$05F4A3 |
    db $D5,$1A,$D9,$1A,$DE,$1A,$E3,$1A;$05F4AB |
    db $E8,$1A,$ED,$1A,$F1,$1A,$F6,$1A;$05F4B3 |
    db $FB,$1A,$00,$1B,$04,$1B,$09,$1B;$05F4BB |
    db $0E,$1B,$12,$1B,$17,$1B,$1C,$1B;$05F4C3 |
    db $21,$1B,$25,$1B,$2A,$1B,$2F,$1B;$05F4CB |
    db $33,$1B,$38,$1B,$3D,$1B,$42,$1B;$05F4D3 |
    db $46,$1B,$4B,$1B,$50,$1B,$54,$1B;$05F4DB |
    db $59,$1B,$5E,$1B,$62,$1B,$67,$1B;$05F4E3 |
    db $6C,$1B,$70,$1B,$75,$1B,$7A,$1B;$05F4EB |
    db $7E,$1B,$83,$1B,$88,$1B,$8C,$1B;$05F4F3 |
    db $91,$1B,$96,$1B,$9A,$1B,$9F,$1B;$05F4FB |
    db $A3,$1B,$A8,$1B,$AD,$1B,$B1,$1B;$05F503 |
    db $B6,$1B,$BB,$1B,$BF,$1B,$C4,$1B;$05F50B |
    db $C8,$1B,$CD,$1B,$D2,$1B,$D6,$1B;$05F513 |
    db $DB,$1B,$DF,$1B,$E4,$1B,$E9,$1B;$05F51B |
    db $ED,$1B,$F2,$1B,$F6,$1B,$FB,$1B;$05F523 |
    db $00,$1C,$04,$1C,$09,$1C,$0D,$1C;$05F52B |
    db $12,$1C,$16,$1C,$1B,$1C,$1F,$1C;$05F533 |
    db $24,$1C,$29,$1C,$2D,$1C,$32,$1C;$05F53B |
    db $36,$1C,$3B,$1C,$3F,$1C,$44,$1C;$05F543 |
    db $48,$1C,$4D,$1C,$51,$1C,$56,$1C;$05F54B |
    db $5A,$1C,$5F,$1C,$63,$1C,$68,$1C;$05F553 |
    db $6C,$1C,$71,$1C,$75,$1C,$7A,$1C;$05F55B |
    db $7E,$1C,$83,$1C,$87,$1C,$8C,$1C;$05F563 |
    db $90,$1C,$95,$1C,$99,$1C,$9E,$1C;$05F56B |
    db $A2,$1C,$A7,$1C,$AB,$1C,$B0,$1C;$05F573 |
    db $B4,$1C,$B9,$1C,$BD,$1C,$C1,$1C;$05F57B |
    db $C6,$1C,$CA,$1C,$CF,$1C,$D3,$1C;$05F583 |
    db $D8,$1C,$DC,$1C,$E1,$1C,$E5,$1C;$05F58B |
    db $E9,$1C,$EE,$1C,$F2,$1C,$F7,$1C;$05F593 |
    db $FB,$1C,$00,$1D,$04,$1D,$08,$1D;$05F59B |
    db $0D,$1D,$11,$1D,$16,$1D,$1A,$1D;$05F5A3 |
    db $1E,$1D,$23,$1D,$27,$1D,$2C,$1D;$05F5AB |
    db $30,$1D,$34,$1D,$39,$1D,$3D,$1D;$05F5B3 |
    db $41,$1D,$46,$1D,$4A,$1D,$4F,$1D;$05F5BB |
    db $53,$1D,$57,$1D,$5C,$1D,$60,$1D;$05F5C3 |
    db $64,$1D,$69,$1D,$6D,$1D,$71,$1D;$05F5CB |
    db $76,$1D,$7A,$1D,$7E,$1D,$83,$1D;$05F5D3 |
    db $87,$1D,$8B,$1D,$90,$1D,$94,$1D;$05F5DB |
    db $98,$1D,$9D,$1D,$A1,$1D,$A5,$1D;$05F5E3 |
    db $AA,$1D,$AE,$1D,$B2,$1D,$B7,$1D;$05F5EB |
    db $BB,$1D,$BF,$1D,$C4,$1D,$C8,$1D;$05F5F3 |
    db $CC,$1D,$D0,$1D,$D5,$1D,$D9,$1D;$05F5FB |
    db $DD,$1D,$E2,$1D,$E6,$1D,$EA,$1D;$05F603 |
    db $EE,$1D,$F3,$1D,$F7,$1D,$FB,$1D;$05F60B |
    db $00,$1E,$04,$1E,$08,$1E,$0C,$1E;$05F613 |
    db $11,$1E,$15,$1E,$19,$1E,$1D,$1E;$05F61B |
    db $22,$1E,$26,$1E,$2A,$1E,$2E,$1E;$05F623 |
    db $33,$1E,$37,$1E,$3B,$1E,$3F,$1E;$05F62B |
    db $43,$1E,$48,$1E,$4C,$1E,$50,$1E;$05F633 |
    db $54,$1E,$59,$1E,$5D,$1E,$61,$1E;$05F63B |
    db $65,$1E,$69,$1E,$6E,$1E,$72,$1E;$05F643 |
    db $76,$1E,$7A,$1E,$7E,$1E,$83,$1E;$05F64B |
    db $87,$1E,$8B,$1E,$8F,$1E,$93,$1E;$05F653 |
    db $98,$1E,$9C,$1E,$A0,$1E,$A4,$1E;$05F65B |
    db $A8,$1E,$AC,$1E,$B1,$1E,$B5,$1E;$05F663 |
    db $B9,$1E,$BD,$1E,$C1,$1E,$C5,$1E;$05F66B |
    db $CA,$1E,$CE,$1E,$D2,$1E,$D6,$1E;$05F673 |
    db $DA,$1E,$DE,$1E,$E3,$1E,$E7,$1E;$05F67B |
    db $EB,$1E,$EF,$1E,$F3,$1E,$F7,$1E;$05F683 |
    db $FB,$1E,$00,$1F,$04,$1F,$08,$1F;$05F68B |
    db $0C,$1F,$10,$1F,$14,$1F,$18,$1F;$05F693 |
    db $1C,$1F,$20,$1F,$25,$1F,$29,$1F;$05F69B |
    db $2D,$1F,$31,$1F,$35,$1F,$39,$1F;$05F6A3 |
    db $3D,$1F,$41,$1F,$45,$1F,$49,$1F;$05F6AB |
    db $4E,$1F,$52,$1F,$56,$1F,$5A,$1F;$05F6B3 |
    db $5E,$1F,$62,$1F,$66,$1F,$6A,$1F;$05F6BB |
    db $6E,$1F,$72,$1F,$76,$1F,$7A,$1F;$05F6C3 |
    db $7E,$1F,$83,$1F,$87,$1F,$8B,$1F;$05F6CB |
    db $8F,$1F,$93,$1F,$97,$1F,$9B,$1F;$05F6D3 |
    db $9F,$1F,$A3,$1F,$A7,$1F,$AB,$1F;$05F6DB |
    db $AF,$1F,$B3,$1F,$B7,$1F,$BB,$1F;$05F6E3 |
    db $BF,$1F,$C3,$1F,$C7,$1F,$CB,$1F;$05F6EB |
    db $CF,$1F,$D3,$1F,$D7,$1F,$DB,$1F;$05F6F3 |
    db $DF,$1F,$E3,$1F,$E7,$1F,$EB,$1F;$05F6FB |
    db $EF,$1F,$F3,$1F,$F7,$1F,$FB,$1F;$05F703 |

DATA8_05F70B:
    db $89,$F7                    ;$05F70B |

DATA8_05F70D:
    db $05                        ;$05F70D |

DATA8_05F70E:
    db $88                        ;$05F70E |

DATA8_05F70F:
    db $33                        ;$05F70F |

DATA8_05F710:
    db $20                        ;$05F710 |

DATA8_05F711:
    db $40                        ;$05F711 |

DATA8_05F712:
    db $81                        ;$05F712 |

DATA8_05F713:
    db $00                        ;$05F713 |

DATA8_05F714:
    db $A8,$F7,$05,$88,$33,$3F,$5F,$9F;$05F714 |
    db $00,$C7,$F7,$05,$88,$07,$20,$40;$05F71C |
    db $9F,$04,$C7,$F7,$05,$88,$03,$20;$05F724 |
    db $40,$9F,$00,$70,$F8,$05,$88,$33;$05F72C |
    db $3F,$5F,$9F,$00,$A1,$F8,$05,$88;$05F734 |
    db $33,$20,$40,$9F,$00,$35,$F9,$05;$05F73C |
    db $88,$33,$3F,$5F,$9F,$00,$54,$F9;$05F744 |
    db $05,$88,$33,$3F,$5F,$9F,$00,$73;$05F74C |
    db $F9,$05,$88,$37,$3F,$5F,$9F,$00;$05F754 |
    db $EE,$F9,$05,$88,$37,$3F,$5F,$9F;$05F75C |
    db $00,$03,$FA,$05,$88,$A2,$3F,$5F;$05F764 |
    db $9F,$00,$27,$FA,$05,$88,$A2,$3F;$05F76C |
    db $5F,$9F,$00,$4B,$FA,$05,$88,$32;$05F774 |
    db $3F,$5F,$9F,$00,$6F,$FA,$05,$88;$05F77C |
    db $33,$3F,$5F,$9F,$00,$00,$12,$02;$05F784 |
    db $80,$FF,$80,$FF,$80,$00,$80,$00;$05F78C |
    db $08,$16,$7F,$00,$0C,$01,$00,$04;$05F794 |
    db $01,$00,$01,$00,$FF,$FF,$FF,$FF;$05F79C |
    db $18,$98,$F7,$12,$00,$12,$02,$F8;$05F7A4 |
    db $FF,$F8,$FF,$08,$00,$08,$00,$08;$05F7AC |
    db $16,$0C,$00,$0C,$01,$00,$04,$FC;$05F7B4 |
    db $FF,$FC,$FF,$04,$00,$04,$00,$18;$05F7BC |
    db $B7,$F7,$12,$0E,$2B,$F8,$05,$00;$05F7C4 |
    db $00,$00,$00,$0C,$01,$00,$00,$12;$05F7CC |
    db $02,$FF,$FF,$FF,$FF,$01,$00,$01;$05F7D4 |
    db $00,$0A,$00,$00,$80,$00,$16,$0C;$05F7DC |
    db $00,$0C,$01,$00,$04,$F8,$FF,$F8;$05F7E4 |
    db $FF,$08,$00,$08,$00,$0C,$01,$00;$05F7EC |
    db $04,$04,$00,$04,$00,$FC,$FF,$FC;$05F7F4 |
    db $FF,$0C,$01,$00,$04,$F0,$FF,$F0;$05F7FC |
    db $FF,$10,$00,$10,$00,$0C,$01,$00;$05F804 |
    db $04,$08,$00,$08,$00,$F8,$FF,$F8;$05F80C |
    db $FF,$18,$E5,$F7,$06,$14,$80,$00;$05F814 |
    db $78,$00,$02,$80,$FF,$88,$FF,$80;$05F81C |
    db $00,$78,$00,$0C,$4C,$00,$12,$02;$05F824 |
    db $FF,$FF,$FF,$FF,$01,$00,$01,$00;$05F82C |
    db $0A,$81,$00,$00,$01,$16,$0C,$00;$05F834 |
    db $0C,$01,$00,$04,$F8,$FF,$FC,$FF;$05F83C |
    db $08,$00,$04,$00,$0C,$01,$00,$04;$05F844 |
    db $04,$00,$02,$00,$FC,$FF,$FE,$FF;$05F84C |
    db $0C,$01,$00,$04,$F0,$FF,$F8,$FF;$05F854 |
    db $10,$00,$08,$00,$0C,$01,$00,$04;$05F85C |
    db $08,$00,$04,$00,$F8,$FF,$FC,$FF;$05F864 |
    db $18,$3C,$F8,$12,$00,$12,$02,$00;$05F86C |
    db $00,$00,$00,$00,$00,$00,$00,$08;$05F874 |
    db $16,$02,$00,$04,$E8,$FF,$E8,$FF;$05F87C |
    db $18,$00,$18,$00,$0C,$01,$00,$18;$05F884 |
    db $7F,$F8,$16,$04,$00,$04,$F8,$FF;$05F88C |
    db $F8,$FF,$08,$00,$08,$00,$0C,$01;$05F894 |
    db $00,$18,$91,$F8,$12,$00,$22,$08;$05F89C |
    db $02,$00,$00,$00,$00,$00,$00,$00;$05F8A4 |
    db $00,$16,$04,$00,$04,$F6,$FF,$F8;$05F8AC |
    db $FF,$0A,$00,$08,$00,$0C,$01,$00;$05F8B4 |
    db $18,$B0,$F8,$16,$04,$00,$04,$F8;$05F8BC |
    db $FF,$FC,$FF,$08,$00,$04,$00,$0C;$05F8C4 |
    db $01,$00,$18,$C2,$F8,$16,$04,$00;$05F8CC |
    db $04,$FC,$FF,$FE,$FF,$04,$00,$02;$05F8D4 |
    db $00,$0C,$01,$00,$18,$D4,$F8,$02;$05F8DC |
    db $00,$00,$00,$00,$00,$00,$00,$00;$05F8E4 |
    db $16,$04,$00,$04,$F8,$FF,$F6,$FF;$05F8EC |
    db $08,$00,$0A,$00,$0C,$01,$00,$18;$05F8F4 |
    db $EF,$F8,$16,$04,$00,$04,$FC,$FF;$05F8FC |
    db $F8,$FF,$04,$00,$08,$00,$0C,$01;$05F904 |
    db $00,$18,$01,$F9,$16,$04,$00,$04;$05F90C |
    db $FE,$FF,$FC,$FF,$02,$00,$04,$00;$05F914 |
    db $0C,$01,$00,$18,$13,$F9,$16,$04;$05F91C |
    db $00,$04,$FF,$FF,$FE,$FF,$01,$00;$05F924 |
    db $02,$00,$0C,$01,$00,$18,$25,$F9;$05F92C |
    db $12,$00,$12,$02,$F0,$FF,$F0,$FF;$05F934 |
    db $10,$00,$10,$00,$08,$16,$08,$00;$05F93C |
    db $04,$FA,$FF,$FA,$FF,$06,$00,$06;$05F944 |
    db $00,$0C,$01,$00,$18,$44,$F9,$12;$05F94C |
    db $00,$12,$02,$F8,$FF,$F8,$FF,$08;$05F954 |
    db $00,$08,$00,$08,$16,$07,$00,$04;$05F95C |
    db $F8,$FF,$F8,$FF,$08,$00,$08,$00;$05F964 |
    db $0C,$01,$00,$18,$63,$F9,$12,$0E;$05F96C |
    db $B7,$F9,$05,$80,$00,$80,$00,$0C;$05F974 |
    db $01,$00,$00,$12,$14,$80,$00,$80;$05F97C |
    db $00,$02,$80,$00,$EF,$FF,$80,$00;$05F984 |
    db $F1,$FF,$06,$0C,$01,$00,$16,$04;$05F98C |
    db $00,$04,$E0,$FF,$00,$00,$00,$00;$05F994 |
    db $00,$00,$0C,$01,$00,$18,$95,$F9;$05F99C |
    db $16,$0D,$00,$04,$00,$00,$F8,$FF;$05F9A4 |
    db $00,$00,$08,$00,$0C,$01,$00,$18;$05F9AC |
    db $A7,$F9,$10,$14,$80,$00,$80,$00;$05F9B4 |
    db $02,$80,$FF,$EF,$FF,$80,$FF,$F1;$05F9BC |
    db $FF,$06,$0C,$01,$00,$16,$04,$00;$05F9C4 |
    db $04,$00,$00,$00,$00,$20,$00,$00;$05F9CC |
    db $00,$0C,$01,$00,$18,$CC,$F9,$16;$05F9D4 |
    db $0D,$00,$04,$00,$00,$F8,$FF,$00;$05F9DC |
    db $00,$08,$00,$0C,$01,$00,$18,$DE;$05F9E4 |
    db $F9,$10,$00,$12,$14,$00,$00,$00;$05F9EC |
    db $00,$02,$28,$00,$00,$00,$D8,$00;$05F9F4 |
    db $00,$01,$06,$0C,$02,$00,$12,$00;$05F9FC |
    db $22,$14,$80,$00,$80,$00,$02,$FF;$05FA04 |
    db $FF,$80,$FF,$01,$00,$80,$00,$06;$05FA0C |
    db $16,$2D,$00,$04,$FF,$FF,$00,$00;$05FA14 |
    db $01,$00,$00,$00,$0C,$04,$00,$18;$05FA1C |
    db $17,$FA,$12,$00,$22,$14,$80,$00;$05FA24 |
    db $80,$00,$02,$D0,$FF,$80,$FF,$30;$05FA2C |
    db $00,$00,$00,$06,$16,$2D,$00,$04;$05FA34 |
    db $FF,$FF,$00,$00,$01,$00,$00,$00;$05FA3C |
    db $0C,$04,$00,$18,$3B,$FA,$12,$00;$05FA44 |
    db $12,$14,$80,$00,$80,$00,$02,$00;$05FA4C |
    db $00,$80,$FF,$00,$00,$10,$00,$06;$05FA54 |
    db $16,$20,$00,$04,$FC,$FF,$00,$00;$05FA5C |
    db $04,$00,$00,$00,$0C,$01,$00,$18;$05FA64 |
    db $5F,$FA,$10,$00,$22,$14,$80,$00;$05FA6C |
    db $60,$00,$02,$00,$00,$00,$00,$00;$05FA74 |
    db $00,$00,$00,$08,$16,$2C,$00,$04;$05FA7C |
    db $FD,$FF,$FD,$FF,$03,$00,$03,$00;$05FA84 |
    db $0C,$01,$00,$18,$83,$FA,$12,$FF;$05FA8C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FA94 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FA9C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FAA4 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FAAC |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FAB4 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FABC |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FAC4 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FACC |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FAD4 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FADC |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FAE4 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FAEC |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FAF4 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FAFC |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FB04 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FB0C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FB14 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FB1C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FB24 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FB2C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FB34 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FB3C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FB44 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FB4C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FB54 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FB5C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FB64 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FB6C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FB74 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FB7C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FB84 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FB8C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FB94 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FB9C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FBA4 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FBAC |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FBB4 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FBBC |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FBC4 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FBCC |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FBD4 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FBDC |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FBE4 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FBEC |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FBF4 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FBFC |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FC04 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FC0C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FC14 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FC1C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FC24 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FC2C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FC34 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FC3C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FC44 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FC4C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FC54 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FC5C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FC64 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FC6C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FC74 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FC7C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FC84 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FC8C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FC94 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FC9C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FCA4 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FCAC |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FCB4 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FCBC |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FCC4 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FCCC |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FCD4 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FCDC |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FCE4 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FCEC |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FCF4 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FCFC |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FD04 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FD0C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FD14 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FD1C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FD24 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FD2C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FD34 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FD3C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FD44 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FD4C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FD54 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FD5C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FD64 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FD6C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FD74 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FD7C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FD84 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FD8C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FD94 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FD9C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FDA4 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FDAC |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FDB4 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FDBC |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FDC4 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FDCC |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FDD4 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FDDC |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FDE4 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FDEC |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FDF4 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FDFC |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FE04 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FE0C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FE14 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FE1C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FE24 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FE2C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FE34 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FE3C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FE44 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FE4C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FE54 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FE5C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FE64 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FE6C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FE74 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FE7C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FE84 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FE8C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FE94 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FE9C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FEA4 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FEAC |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FEB4 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FEBC |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FEC4 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FECC |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FED4 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FEDC |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FEE4 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FEEC |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FEF4 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FEFC |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FF04 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FF0C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FF14 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FF1C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FF24 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FF2C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FF34 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FF3C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FF44 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FF4C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FF54 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FF5C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FF64 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FF6C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FF74 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FF7C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FF84 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FF8C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FF94 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FF9C |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FFA4 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FFAC |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FFB4 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FFBC |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FFC4 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FFCC |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FFD4 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FFDC |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FFE4 |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FFEC |
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF;$05FFF4 |
    db $FF,$FF,$FF,$FF            ;$05FFFC |
