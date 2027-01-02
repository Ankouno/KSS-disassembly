# Kirby Super Star Disassembly
This is a work in progress disassembly of the US version of Kirby Super Star, with the stretch goal of supporting all ROM versions. The purpose of this disassembly is to gain a general understanding of how the game operates for research purposes, and to allow easier modification to the game. There will also be focus on code readability and recreating many of the scripting utilities that HAL used while developing KSS.

# How to Assemble
Since this is currently a work in progress disassembly, you will need an original US Kirby Super Star ROM to fill in the blanks until the assembly is in a complete state.
1. Clone the repository (click the big green button at the top)
2. Compile [asar 2.0](https://github.com/RPGHacker/asar/tree/asar_2_beta) and place it in the project folder.
3. Place an original US ROM of Kirby Super Star in the folder and name it `Kirby Super Star (USA).sfc`.
4. Run `make_test_u.bat`.
5. You should now have `out.sfc` which is the assembled file. The batch file will notify if the assembled ROM matches.

# Status
See `main_u.asm` for the current banks that are disassembled. Anything currently disassembled may have errors and/or have undocumented labels.

Kirby Super Star reads banks in both LoROM and HiROM format. Banks 00-07 are read as LoROM, CA-FF are read as HiROM. The disassembly will refer to these banks as such.

# Contribution
Anyone can contribute to this project. Most of this disassembly is being done through [DiztinGUIsh](https://github.com/DizTools/DiztinGUIsh), Mesen's CDL, and various custom scripts that can be found in the `Tools` folder. Feel free to introduce other disassembly methods or tools.

There are no plans to use LLMs or generative AI to assist in the process of this disassembly in any form. Pull requests using GenAI will be met with high scrutiny.