import address_conversion as convert

ROM_PATH = "Kirby Super Star (USA).sfc"

def write_level_data(offset):
    with open(ROM_PATH, "rb") as rom:
        with open("level_disassembler_output.asm", "a", encoding = "utf-8") as file:
            rom.seek(offset)

            index = rom.read(0x02).hex().upper()
            music = rom.read(0x02).hex().upper()
            bgdisplay = rom.read(0x01).hex().upper()
            graphicsratio = rom.read(0x01).hex().upper()
            bgscrollspeed = rom.read(0x01).hex().upper()  # top 4 bits Y, lower 4 bits X
            mapscrollsettings = rom.read(0x01).hex().upper()
            dark = rom.read(0x01).hex().upper()
            bgpos = rom.read(0x02).hex().upper()

            altentranceobjparam = rom.read(0x01).hex().upper()
            altentranceobj = rom.read(0x01).hex().upper()
            altentrancex = rom.read(0x02).hex().upper()
            altentrancey = rom.read(0x02).hex().upper()

            initscreenposx = rom.read(0x02).hex().upper()
            initscreenposy = rom.read(0x02).hex().upper()

            wind = rom.read(0x01).hex().upper()
            hascheckpoint = rom.read(0x01).hex().upper()

            byteAA = rom.read(0x01).hex().upper()

            roomgraphic = rom.read(0x01).hex().upper()
            roomcolordarkness = rom.read(0x02).hex().upper()
            roomtilepattern = rom.read(0x02).hex().upper()

            bggraphic = rom.read(0x01).hex().upper()
            bgcolordarkness = rom.read(0x02).hex().upper()
            bgtilepattern = rom.read(0x01).hex().upper()

            bganimation = rom.read(0x08).hex().upper()

            byte55 = rom.read(0x01).hex().upper()

            enemygraphics = rom.read(0x05).hex().upper()

            byte99_1 = rom.read(0x01).hex().upper()

            enemycolors = rom.read(0x05).hex().upper()

            byte99_2 = rom.read(0x01).hex().upper()

            respawnposx = rom.read(0x02).hex().upper()
            respawnposy = rom.read(0x02).hex().upper()

            # Calculate door data
            door_data_size = rom.read(0x02).hex().upper()
            door_list_print = ""
            doornum = 0
            while True:
                checkterminate = rom.read(0x02).hex().upper()
                if checkterminate == "FFFF":
                    door_list_print += f"Door List End: {checkterminate}\n"
                    break
                rom.seek(-2,1)

                doornum += 1
                doordestroom = rom.read(0x02).hex().upper()
                doorsourcex = rom.read(0x02).hex().upper()
                doorsourcey = rom.read(0x02).hex().upper()
                doordestx = rom.read(0x02).hex().upper()
                doordesty = rom.read(0x02).hex().upper()

                door_list_print += (
                    f"Door {doornum}:\n"
                    f"\tDoor Destination Room: {doordestroom}\n"
                    f"\tDoor Source X: {doorsourcex}\n"
                    f"\tDoor Source Y: {doorsourcey}\n"
                    f"\tDoor Destination X: {doordestx}\n"
                    f"\tDoor Destination Y: {doordesty}\n"
                )

            # Calculate switch activation data
            switch_data_size = rom.read(0x02).hex().upper()
            switch_list_print = ""
            switchnum = 0
            while True:
                checkterminate = rom.read(0x02).hex().upper()
                if checkterminate == "FFFF":
                    switch_list_print += f"Switch List End: {checkterminate}\n"
                    break
                rom.seek(-2,1)

                switchnum += 1
                switchtype = rom.read(0x01).hex().upper()
                switch_list_print += (
                    f"Switch {switchnum}\n"
                    f"\tSwitch type {switchtype}\n"
                )

                if switchtype == "00":
                    tilequantity = rom.read(0x01).hex().upper()
                    for tilenum in range(int(tilequantity, 16)):
                        tilex = rom.read(0x02).hex().upper()
                        tiley = rom.read(0x02).hex().upper()
                        switch_list_print += (
                            f"\tTile {tilenum}\n"
                            f"\t\tX pos: {tilex}\n"
                            f"\t\tY pos: {tiley}\n"
                        )

                elif switchtype == "01":
                    shutternumber = rom.read(0x01).hex().upper()
                    shuttertimer = rom.read(0x02).hex().upper()
                    switch_list_print += (
                        f"\tShutterID: {shutternumber}\n"
                        f"\t\tTimer: {shuttertimer}\n"
                    )

                else:
                    objquantity = rom.read(0x01).hex().upper()
                    for objnum in range(int(objquantity, 16)):
                        objparam = rom.read(0x01).hex().upper()
                        obj = rom.read(0x01).hex().upper()
                        objx = rom.read(0x02).hex().upper()
                        objy = rom.read(0x02).hex().upper()
                        switch_list_print += (
                            f"\tObject {objnum}\n"
                            f"\t\tObject Param: {objparam}\n"
                            f"\t\tObject: {obj}\n"
                            f"\t\tObject X: {objx}\n"
                            f"\t\tObject Y: {objy}\n"
                        )

            # Calculate object summon data
            obj_list_print = ""
            summon_data_size = rom.read(0x02).hex().upper()

            # Do a check here because the object summon list could be completely empty. Otherwise it'll have the header data at the start.
            checkterminate = rom.read(0x02).hex().upper()
            if checkterminate == "FFFF":
                obj_list_print += f"\nObject List End: {checkterminate}\n"
            else:
                rom.seek(-2,1)
                objectgroup = 0
                while True:
                    objectgroup += 1
                    checkterminate = rom.read(0x02).hex().upper()
                    if checkterminate == "FFFF":
                        obj_list_print += f"\nObject List End: {checkterminate}\n"
                        break
                    rom.seek(-2,1)

                    summon_killenemies = rom.read(0x01).hex().upper()
                    summon_01 = rom.read(0x01).hex().upper()
                    summon_02 = rom.read(0x01).hex().upper()
                    summon_03 = rom.read(0x01).hex().upper()
                    summon_04 = rom.read(0x01).hex().upper()
                    executeondefeat = rom.read(0x01).hex().upper()

                    obj_list_print += (
                        f"\nObject Spawner {objectgroup}:"
                        f"\n\tKill enemies on summon: {summon_killenemies}"
                        f"\n\tSummon UNK01: {summon_01}"
                        f"\n\tSummon UNK02: {summon_02}"
                        f"\n\tSummon UNK03: {summon_03}"
                        f"\n\tSummon UNK03: {summon_04}"
                        f"\n\tExecute on Defeat: {executeondefeat}"
                    )

                    # Spawn a door when defeated
                    if executeondefeat == "01":
                        doorx = rom.read(0x02).hex().upper()
                        doory = rom.read(0x02).hex().upper()
                        obj_list_print += (
                            f"\n\t\tDoor Spawn X: {doorx}"
                            f"\n\t\tDoor Spawn Y: {doory}"
                        )

                    # Spawn a warp star
                    elif executeondefeat == "02":
                        starparam = rom.read(0x01).hex().upper()
                        starx = rom.read(0x02).hex().upper()
                        stary = rom.read(0x02).hex().upper()
                        obj_list_print += (
                            f"\n\t\tStar Param: {starparam}"
                            f"\n\t\tStar Spawn X: {starx}"
                            f"\n\t\tStar Spawn Y: {stary}"
                        )

                    # Spawn an object
                    elif executeondefeat == "03":
                        objparam = rom.read(0x01).hex().upper()
                        obj = rom.read(0x01).hex().upper()
                        objx = rom.read(0x02).hex().upper()
                        objy = rom.read(0x02).hex().upper()
                        obj_list_print += (
                            f"\n\t\tObject Param: {objparam}"
                            f"\n\t\tObject: {obj}"
                            f"\n\t\tObj Spawn X: {objx}"
                            f"\n\t\tObj Spawn Y: {objy}"
                        )

                    # Get data for the bosses that spawn from the spawner 
                    # Check to see if this spawner is one that spawns waves of enemies
                    objcount = rom.read(0x01).hex().upper()



                    for obj in range(int(objcount, 16)):
                        objparam = rom.read(0x01).hex().upper()
                        objid = rom.read(0x01).hex().upper()
                        objx = rom.read(0x02).hex().upper()
                        objy = rom.read(0x02).hex().upper()
                        obj_list_print += (
                            f"\n\tObject {obj}:"
                            f"\n\t\tObject Param: {objparam}"
                            f"\n\t\tObject: {objid}"
                            f"\n\t\tObj Spawn X: {objx}"
                            f"\n\t\tObj Spawn Y: {objy}"
                        )


            # Calculate all three groups of breakable block data
            breakable_blocks_print = ["", "", ""]
            breakables_size = [0, 0, 0]
            for x in range(3):
                block_num = 0
                breakable_blocks_print[x] = ""
                breakables_size[x] = rom.read(0x02).hex().upper()

                while True:
                    checkterminate = rom.read(0x02).hex().upper()
                    if checkterminate == "FFFF":
                        breakable_blocks_print[x] += f"Breakables {x+1} End: {checkterminate}\n"
                        break
                    else:
                        rom.seek(-2,1)

                    block_num += 1
                    tilelocation = rom.read(0x02).hex().upper()
                    tiledestination = rom.read(0x02).hex().upper()
                    tilesource = rom.read(0x02).hex().upper()
    
                    breakable_blocks_print[x] += (
                        f"Tile {block_num}:\n"
                        f"\tTile Location: {tilelocation}\n"
                        f"\tTileID After: {tiledestination}\n"
                        f"\tTileID Before: {tilesource}\n"
                    )

            destructibles_print = ""
            for x in range(3):
                destructibles_print += f"\nBreakables {x+1} Size: {breakables_size[x]}"
                destructibles_print += f"\n{breakable_blocks_print[x]}"


            byte_EF3D = rom.read(0x02).hex().upper()
            roomsizex = rom.read(0x02).hex().upper()
            roomsizey = rom.read(0x02).hex().upper()
            leveldatastart = hex(rom.tell())



            data = (
                f"Index: {index} \nMusic: {music}"
                f"\nBG Display: {bgdisplay} \nGraphics Ratio: {graphicsratio}"
                f"\nBG Scroll: {bgscrollspeed} \nMap Scroll: {mapscrollsettings}"
                f"\nDark: {dark} \nBG Offset: {bgpos}"

                f"\nAlt Entrance ObjParam: {altentranceobjparam}"
                f"\nAlt Entrance Object: {altentranceobj}"
                f"\nAlt Entrance X: {altentrancex}"
                f"\nAlt Entrance Y: {altentrancey}"

                f"\nInit Screen Pos X: {initscreenposx}"
                f"\nInit Screen Pos Y: {initscreenposy}"

                f"\nWind: {wind}, \nHas Checkpoint: {hascheckpoint}"
                f"\nAA: {byteAA}"

                f"\nRoom Graphic: {roomgraphic}"
                f"\nRoom Color + Darkness: {roomcolordarkness}"
                f"\nRoom Tile Pattern: {roomtilepattern}"
                f"\nBG Graphic: {bggraphic}"
                f"\nBG Color + Darkness: {bgcolordarkness}"
                f"\nBG Tile Pattern: {bgtilepattern}"
                f"\nBG Animation: {bganimation}"
                f"\n55: {byte55}"

                f"\nEnemy Graphics: {enemygraphics}"
                f"\n99: {byte99_1}"

                f"\nEnemy Colors: {enemycolors}"
                f"\n99: {byte99_2}"

                f"\nRespawn X: {respawnposx}"
                f"\nRespawn Y: {respawnposy}"

                f"\n\nDoor Data Size: {door_data_size}"
                f"\n{door_list_print}"

                f"\nSwitch Data Size: {switch_data_size}"
                f"\n{switch_list_print}"

                f"\nObj Summon Data Size: {summon_data_size}"
                f"\n{obj_list_print}"

                f"\n{destructibles_print}"

                f"\nEF3D: {byte_EF3D}\n"
                f"\nRoom Size X: {roomsizex}"
                f"\nRoom Size Y: {roomsizey}\n"
                f"\nLevel Data Start: {leveldatastart}"
            )

            print(data)


def main():
    with open ("level_disassembler_output.asm", "w", encoding="utf-8") as file:
        file.write("")

    offset = convert.hiromToPc(0xf4cc81)
    write_level_data(offset)



if __name__ == "__main__":
    main()