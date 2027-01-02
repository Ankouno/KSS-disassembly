"use strict"

const bank = "D0"

async function getData() {
	console.log("loading bank...")
	/*fetch('bank_20.asm')
	.then(response => response.text())
	.then(text => {
		fetch('bank_21.asm')
		.then(response => response.text())
		.then(text2 => proccessData( [text,text2].join("") ) )
	})*/
	
	fetch('bank_20-21.asm')
	.then(response => response.text())
	.then(text => proccessData( text ))
}

function proccessData(text) {
	console.log("bank loaded!")
	console.log("process started...")
	text = formatBank( replaceSubroutines( labelSubroutines(...labelTables(...replaceJmpAddrs(text) ) ) ) )
	console.log("process finished!")
	console.log(text)
}

function analyzeLines(text) {
	console.log("analyzing lines...")
	let linesTable = []
	let longestLine = 0
	let i = 0
	i = text.indexOf("|",i)
	while (i > -1) {
		let tempString = ""
		let paddingInsert = -1
		for (i;i>-1;i--) {
			if (text[i] === ";") {
				paddingInsert = i
			}
			if (text[i] === "\n") {
				break
			}
			tempString = text[i] + tempString
		}
		let lineLength = tempString.length
		if (paddingInsert > -1) {
			linesTable.push({lineLength,paddingInsert})
		}
		if (lineLength > longestLine) {
			longestLine = lineLength
			////console.log(longestLine,tempString)
		}		
		i = text.indexOf("|",i)
		i = text.indexOf("|",i+1)
	}
	
	linesTable.sort( (a,b) => a.paddingInsert < b.paddingInsert )
	console.log("analysis complete!")
	return {longestLine,linesTable}
}

function formatBank(text) {	
	console.log("formatting bank...")
	let lineText = []
	let lineInfo = analyzeLines(text)
	let lineDiff = lineInfo.longestLine - lineInfo.linesTable[0].lineLength
	lineText.unshift( createFiller(lineDiff+1," "), text.substring(lineInfo.linesTable[0].paddingInsert, text.length ) ) 
	let prevPaddingInsert = lineInfo.linesTable[0].paddingInsert
	
	for (let line of lineInfo.linesTable) {
		lineDiff = lineInfo.longestLine - line.lineLength
		lineText.unshift( createFiller(lineDiff+1," "), text.substring(line.paddingInsert,prevPaddingInsert) )
		prevPaddingInsert = line.paddingInsert
	}	
	
	lineText.unshift( text.substring(0, prevPaddingInsert ) )	
	text = lineText.join("")
	console.log("bank formatted!")
	return text
}

function replaceSubroutines(text) {
	console.log("replacing lorom labels...")
	text = text.replaceAll("_21","_D0")
	
	for (let i=0x08;i<0x10;i++) {
		let oldLabel = "_20" + i.toString(16)
		oldLabel = oldLabel.toUpperCase()
		let newLabel = "_D0" + (i - 0x08).toString(16)
		text = text.replaceAll(oldLabel,newLabel)
	}
	console.log("labels replaced!")
	return text	
}

function labelSubroutines(text,labelList) {
	console.log("labeling subroutines...")
	labelList.sort( (a,b) => a.hiromAddr < b.hiromAddr )
	let textArray = []
	let prevLabelStart = text.length
	console.log(labelList)
	for (let label of labelList) {
		let labelStart = goToLineAddr(text,label.hiromAddr)
		if (labelStart > -1) {
			//labelStart = text.lineStart(labelStart)
			let oldLabelEnd = text.backwardsIndexOf(":",labelStart)
			let prevCodeEnd = text.backwardsIndexOf("|",labelStart)
			if (oldLabelEnd > -1 && oldLabelEnd > prevCodeEnd) {
				let oldLabelStart = text.backwardsIndexOf(label.prefix+label.hiromAddr,oldLabelEnd)
				if (oldLabelStart === -1) {
					let oldLabelStart = text.backwardsIndexOf(label.prefix+loromConvert(label.hiromAddr),oldLabelEnd)
				}
				if (oldLabelStart > -1 && oldLabelStart > prevCodeEnd) {
					continue
				}
			}
			labelStart = text.prevLineEnd(labelStart)
			textArray.unshift( "\r\n", label.prefix, label.hiromAddr, ":", text.substring(labelStart,prevLabelStart) )
			prevLabelStart = labelStart			
		}		
	}		
	textArray.unshift( text.substring(0,prevLabelStart))
	text = textArray.join("")
	console.log("subroutines labeled!")
	return text
}

function labelTables(text,labelList,pointerTables) {
	console.log("labeling pointer tables...")	
	pointerTables.sort( (a,b) => a.hiromAddr < b.hiromAddr )
	let textArray = []
	let prevAddrStart = text.length
	console.log(pointerTables)
	for (let i=0;i<pointerTables.length;i++) {	
		let table = pointerTables[i]
		let prevTable = false
		let prevTableStart = false
		if (i-1 > 0) {
			prevTable = pointerTables[i-1]
			prevTableStart = goToLineAddr(text,prevTable.hiromAddr)			
		}
		let lineAddr			
		////console.log("...............................")
		////console.log(".........TABLE..........",lineAddr)
		let tableStart = goToLineAddr(text,table.hiromAddr)
		let tableLine = tableStart
		let tableEnd = false
		while (tableLine > -1 && lineContains(text,"dw",tableLine) ) {
			tableEnd = tableLine
			tableLine = text.nextLineStart(tableLine)
		}
		if (tableEnd) {
			//tableLine = text.prevLineEnd(tableEnd)
			tableLine = text.backwardsIndexOf(";",tableLine)
			while (tableLine > -1 && tableLine > tableStart) {
				lineAddr = getLineAddr(text,tableLine)
				////console.log("..........................")
				////console.log("......line......",lineAddr)
				let sameLineAddr = lineAddr
				let addrIndexStart = text.backwardsIndexOf("$",tableLine)
				let dwStart = text.backwardsIndexOf("dw",tableLine)

				let bank = lineAddr.substring(0,2)				
				////console.log(lineAddr," === ",sameLineAddr,"(",lineAddr === sameLineAddr,") && ",dwStart," < ",addrIndexStart,"(",dwStart < addrIndexStart,")")
				while (addrIndexStart > -1 && lineAddr === sameLineAddr && dwStart < addrIndexStart && (!prevTableStart || addrIndexStart < prevTableStart)) {								
					let addrIndexEnd = addrIndexStart + 5
					////console.log("...addr...",text.substring(addrIndexStart+1,addrIndexEnd))	
					let hiromAddr = bank + text.substring(addrIndexStart+1,addrIndexEnd)					
					//////console.log(hiromAddr,addrIndexEnd,prevAddrStart)
					let prefix = "CODE_"
					textArray.unshift( prefix, hiromAddr, text.substring(addrIndexEnd,prevAddrStart) )
					if ( !labelList.some( e => e.hiromAddr === hiromAddr) ) {
						labelList.push({prefix,hiromAddr})
					}
					prevAddrStart = addrIndexStart					
					addrIndexStart = text.backwardsIndexOf("$",addrIndexStart-1)
					lineAddr = getLineAddr(text,addrIndexStart)
					////console.log(lineAddr," === ",sameLineAddr,"(",lineAddr === sameLineAddr,") && ",dwStart," < ",addrIndexStart,"(",dwStart < addrIndexStart,")")
				}
				tableLine = text.prevLineEnd(dwStart)
				tableLine = text.backwardsIndexOf(";",tableLine)
			}
			tableLine = text.lineEnd(tableLine)
			textArray.unshift( "\r\n", "PTR16_", table.hiromAddr, ":", text.substring(tableLine,prevAddrStart) )
			prevAddrStart = tableLine
		}
	}
	textArray.unshift( text.substring(0,prevAddrStart) )
	text = textArray.join("")
	console.log("pointer tables labeled!")
	return [text,labelList]
}

function replaceJmpAddrs(text) {
	console.log("replacing jump addresses...")
	let labelList = []
	let pointerTables = []
	const jmpInstructions = ["JMP","JSR","JSL","JML"]
	for (let instruction of jmpInstructions) {
		let textArray = []
		let prevAddrStart = text.length
		let jmpIndex = text.backwardsIndexOf(instruction,text.length)
		while (jmpIndex > -1) {			
			let lineAddr = getLineAddr(text,jmpIndex)
			let addrIndexStart = text.nearestIndex(["$","CODE_FL_"+bank,"CODE_JL_"+bank],jmpIndex)
			let codeEnd = text.indexOf(";",jmpIndex)
			let offsetComma = text.indexOf(",",jmpIndex)
			let lineStart 
			if (addrIndexStart > -1 && addrIndexStart < codeEnd) {
				let addrIndexEnd = text.nearestIndex([","," ",")",";"],addrIndexStart) //addrIndexStart + 5
				let hiromAddr = bank + text.substring(addrIndexEnd-4,addrIndexEnd)
				let prefix = ""									
				let pointerIndexes = text.indexesOf(["(",")"],jmpIndex)
				if ( pointerIndexes.encapsulate([addrIndexStart,addrIndexEnd]) ) {
					////console.log("in parens:",hiromAddr,hiromAddr,pointerIndexes,offsetComma)
					if (offsetComma > -1 && pointerIndexes.encapsulate([offsetComma]) ) {
						prefix = "PTR16_"
						if ( !pointerTables.some( e => e.hiromAddr === hiromAddr) ) {
							pointerTables.push({prefix,hiromAddr})
						}															
					} else {
						jmpIndex = text.backwardsIndexOf(instruction,jmpIndex)
						continue
					}							
				} else {
					prefix = "CODE_"
					if ( instruction === "JSL" ) {
						prefix = prefix + "FL_"
					} else if ( instruction === "JML" ) {
						prefix = prefix + "JL_"
					}
					if ( !labelList.some( e => e.hiromAddr === hiromAddr) ) {
						labelList.push({prefix,hiromAddr})
					}							
				}

				textArray.unshift( prefix + hiromAddr, text.substring(addrIndexEnd,prevAddrStart) )
				prevAddrStart = addrIndexStart			
			}			
			jmpIndex = text.backwardsIndexOf(instruction,jmpIndex)
		}
		textArray.unshift( text.substring(0,prevAddrStart) )
		text = textArray.join("")
	}
	console.log(labelList)
	console.log("jump addresses replaced!")
	return [text,labelList,pointerTables]
}

function createFiller(amount,character) {
	let fillerString = []
	for (let i=0;i<amount;i++) {
		fillerString.push(character)
	}
	return fillerString.join("")
}

//Like indexOf, but searches backwards starting at fromIndex. Returns index.
String.prototype.backwardsIndexOf = function (searchElement,fromIndex) {
		for (let i=fromIndex;i>-1;i--) {
			if (this.substring(i,fromIndex).indexOf(searchElement) === 0) return i
		}
		return -1
}

//Like indexOf and backwardsIndexOf, but searches for multiple elements, starting search at fromIndex, and then from each successive element index. Returns array of indexes.
String.prototype.indexesOf = function (searchElements,fromIndex) {
		let indexArray = []
		for (let element of searchElements) {
			let elementIndex = this.indexOf(element,fromIndex)
			if (elementIndex > -1) {
				fromIndex = elementIndex
				indexArray.push(elementIndex)
			} else {
				return indexArray
			}
		}
		return indexArray
}

String.prototype.backwardsIndexesOf = function (searchElements,fromIndex) {
		let indexArray = []
		for (let element of searchElements) {
			let elementIndex = this.backwardsIndexOf(element,fromIndex)
			if (elementIndex > -1) {
				fromIndex = elementIndex
				indexArray.push(elementIndex)
			} else {
				return indexArray
			}
		}
		return indexArray
}


//Get substring between two elements (including the elements), starting search at fromIndex. Return string.
String.prototype.substringBetween = function (elementA,elementB,fromIndex) {
	let indexA = this.indexOf(elementA,fromIndex)
	if (indexA > -1) {
		let indexB = this.indexOf(elementB,fromIndex)
		if (indexB > -1 && indexA < indexB) {
			return this.substring(indexA,indexB+elementB.length)
		}
	}
	return ""
}

String.prototype.substringBetweenNearest = function (elementsA,elementsB,fromIndex) {
	let indexA = this.nearestIndex(elementsA,fromIndex)
	if (indexA > -1) {
		let indexB = this.nearestIndex(elementsB,fromIndex)
		if (indexB > -1 && indexA < indexB) {
			return this.substring(indexA,indexB+elementB.length)
		}
	}
	return ""
}

String.prototype.substringBetweenFurthest = function (elementsA,elementsB,fromIndex) {
	let indexA = this.furthestIndex(elementsA,fromIndex)
	if (indexA > -1) {
		let indexB = this.furthestIndex(elementsB,fromIndex)
		if (indexB > -1 && indexA < indexB) {
			return this.substring(indexA,indexB+elementB.length)
		}
	}
	return ""
}

String.prototype.backwardsSubstringBetween = function (elementA,elementB,fromIndex) {
	let indexB = this.backwardsIndexOf(elementB,fromIndex)
	if (indexB > -1) {
		let indexA = this.backwardsIndexOf(elementA,fromIndex)
		if (indexA > -1 && indexA < indexB) {
			return this.substring(indexA,indexB+elementB.length)
		}
	}
	return ""
}

String.prototype.backwardsSubstringBetweenNearest = function (elementsA,elementsB,fromIndex) {
	let indexA = this.backwardsNearestIndex(elementsA,fromIndex)
	if (indexA > -1) {
		let indexB = this.backwardsNearestIndex(elementsB,fromIndex)
		if (indexB > -1 && indexA < indexB) {
			return this.substring(indexA,indexB+elementB.length)
		}
	}
	return ""
}

String.prototype.backwardsSubstringBetweenFurthest = function (elementsA,elementsB,fromIndex) {
	let indexA = this.backwardsFurthestIndex(elementsA,fromIndex)
	if (indexA > -1) {
		let indexB = this.backwardsFurthestIndex(elementsB,fromIndex)
		if (indexB > -1 && indexA < indexB) {
			return this.substring(indexA,indexB+elementB.length)
		}
	}
	return ""
}

//Get index of furthest or nearest element (substring) from starting index. Return index.
String.prototype.nearestIndex = function (searchElements,fromIndex) {
	return Math.min(...searchElements.map( e => this.indexOf(e,fromIndex) ).filter( e => e > -1 ) )
}	

String.prototype.furthestIndex = function (searchElements,fromIndex) {
	return Math.max(...searchElements.map( e => this.indexOf(e,fromIndex) ).filter( e => e > -1 ) )
}

String.prototype.backwardsNearestIndex = function (searchElements,fromIndex) {
	return Math.min(...searchElements.map( e => this.backwardsIndexOf(e,fromIndex) ).filter( e => e > -1 ) )
}	

String.prototype.backwardsFurthestIndex = function (searchElements,fromIndex) {
	return Math.min(...searchElements.map( e => this.backwardsIndexOf(e,fromIndex) ).filter( e => e > -1 ) )
}

//Navigate from line to line and to different parts of the same line. Return index.
String.prototype.prevLineEnd = function (fromIndex) {
	return Math.max(...[this.backwardsFurthestIndex(["\n","\r"],fromIndex),0].filter( e => e > -1 ) )
}	

String.prototype.lineStart = function (fromIndex) {
	let prevLine = this.prevLineEnd(fromIndex)
	if (prevLine > -1) {
		return prevLine+4
	}
	return 0
}

String.prototype.lineEnd = function (fromIndex) {
	return Math.min(...[this.furthestIndex(["\n","\r"],fromIndex),this.length].filter( e => e > -1 ) )
}

String.prototype.nextLineStart = function (fromIndex) {
	let nextLine = this.lineEnd(fromIndex)
	if (nextLine > -1) {
		return nextLine+2
	}
	return this.length
}	

Array.prototype.encapsulate = function (inner) {
	if (this.length === 2 && this[0] < this[1]) {
		for (let element of inner) {
			if ( !(this[0] < element && this[1]+1 > element) ) {
				return false
			}
		}
		return true
	}
	return false
}

function loromConvert(addr) {	
	addr = hiromToLorom(addrToDec(addr))
	addr = padHex(addr, 6)		
	return addr
}

function hiromConvert(addr) {
	addr = loromToPc(addrToDec(addr))
	addr = padHex(pcToHirom(addr), 6)
	return addr	
}

function hiromToLorom(addr) {
	if (addr >= 0xC00000) {
  	addr = ((addr & 0x1F8000) << 1) + (addr & 0x7FFF) + (addr >= 0xE00000 ? 0x808000 : 0x8000)
  }
  return addr
}

const rgxAddr = /[\dA-F]+/i
function addrToDec(val) {
	var m = val.match(rgxAddr)
	return parseInt(m ? m[0] : 0, 16)
}

function padHex(val, len) {
	return ("0".repeat(len) + val.toString(16)).substr(-len).toUpperCase()
}

function loromToPc(addr) {
	return (addr & 0x800000) >> 2 | (addr & 0x7F0000) >> 1 | (addr & 0x7FFF)
}

function pcToHirom(addr) {
	return 0xC00000 + addr
}

function getLineAddr(text,i) {
	let lineAddr = -1
	let lineAddrStart = text.indexOf(";$",i)
	let lineAddrEnd = -1
	if (lineAddrStart > -1) {
		lineAddrStart += 2
		lineAddrEnd = lineAddrStart + 6
		lineAddr = text.substring(lineAddrStart,lineAddrEnd)
	}
	return lineAddr 	
}

function romIdentity(addr) {
	return addr
}

function goToLineAddr(text,addr) {
	let converterFunctions = [romIdentity,loromConvert]
	for (let funct of converterFunctions) {
		let i = text.indexOf(";$"+funct(addr))
		if (i > -1) {
			return text.lineStart(i)
		}
	}
	return -1
}

function lineContains(text,searchElement,i) {
	return text.substring(text.lineStart(i),text.lineEnd(i)).indexOf(searchElement) > -1
}