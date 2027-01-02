; Basic macros to make readability and editing better

; Determine a specific revision of the ROM
function ver_is_j0(v) = equal(v,!__VER_J0)
function ver_is_j1(v) = equal(v,!__VER_J1)
function ver_is_j2(v) = equal(v,!__VER_J2)
function ver_is_u(v) = equal(v,!__VER_U)
function ver_is_pal(v) = equal(v,!__VER_E)

function ver_is_japanese(v) = or(or(equal(v,!__VER_J0),equal(v,!__VER_J1)),equal(v,!__VER_J2))
function ver_is_english(v) = or(equal(v,!__VER_U),equal(v,!__VER_E))

; Retrieve the index of a given table
function GetIndex(table, entry, size) = (entry-table)/size
; Functions for retrieving indexes from various tables
function TextIndex(textaddr) = GetIndex(TextDataPointers, textaddr, 2)*2

; Macro for simply writing a long address to the A and X registers
; This pattern is used for passing between the S-CPU and SA-1, and for loading DMA tables
;  For some reason there are rare circumstances where the code writes X first instead of A.
;  Even though these two fundamentally do the same thing, this is accounted for to get a ROM match.
macro LoadLongToAX(addr, ...)
    if sizeof(...) > 0
        !swap = <...[0]>
        if !swap == 1
            LDX.W #<addr>>>16
            LDA.W #<addr>
        elseif !swap == 2
            LDA.W #<addr>>>16
            LDX.W #<addr>
        elseif !swap == 0
            LDA.W #<addr>
            LDX.W #<addr>>>16
        else
            warn "Macro LoadLongToAX has invalid first instruction parameter."
        endif
    ; Default
    else
        LDA.W #<addr>
        LDX.W #<addr>>>16
    endif
endmacro

; Loads a 24-bit pointer to a 24-bit memory address (with the address being written to formatted as a single byte)
; Used in cases where an address is written to the scrap pointers located in $37XX.
; Technically 32-bit as most of the time it ignores the fourth byte
macro LoadLongToAddr(addr, dest)
    LDA.W #<addr>
    STA.B <dest>
    LDA.W #<addr>>>16
    STA.B <dest>+2
endmacro

; Macro for building the corkboard panels on the corkboard screen
macro WriteCorkboardPanelGFX(subgame_offset, x_pos, y_pos, height, width)
    !pos #= (<x_pos>*$2)+(<y_pos>*$40)+$7000
    !counter #= <height>
    !offset #= 0

    while !counter > 0
        LDY.W #!pos+(!offset*$40)
        PHB
        LDX.W #<subgame_offset>+(!offset*(<width>*2))
        LDA.W #(<width>*2)-1
        MVN $7E,$7E
        PLB

        !offset #= !offset+1
        !counter #= !counter-1
    endwhile
endmacro

; Create a table while also creating index constants for each entry
macro RegisterTable(name, bytesize, ...)
    <name>:

    !i = 0
    while !i < sizeof(...)

        !<...[!i]>_Index #= !i*<bytesize>

        if <bytesize> == 1
            db <...[!i]>
        elseif <bytesize> == 2
            dw <...[!i]>
        elseif <bytesize> == 3
            dl <...[!i]>
        endif

        !i #= !i+1
    endwhile
endmacro