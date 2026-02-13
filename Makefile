CC=avr-gcc

TARGET=atmega328p
BOARD=m328pb

BUILD_PATH=build
SRC_PATH=src

MAIN_FILE=main

ASM_LINK= -DF_CPU=16000000UL -mmcu=$(TARGET)
ASM_OBJ= -mmcu=$(TARGET) -nostdlib
ASM_HEX= -O ihex -R .eeprom
FLASH_FLAGS = -c usbasp -p m328pb

asm:
	@echo -e "#\tCreate linked asm file\n"
	@avr-gcc $(ASM_LINK) -E $(SRC_PATH)/$(MAIN_FILE).S -o $(BUILD_PATH)/$(MAIN_FILE).s
obj:
	@echo -e "#\tCreate object file\n"
	@avr-gcc $(ASM_OBJ) -g $(BUILD_PATH)/$(MAIN_FILE).s -o $(BUILD_PATH)/$(MAIN_FILE).o
hex:
	@echo -e "#\tCreate hex flash file\n"
	@avr-objcopy $(ASM_HEX) $(BUILD_PATH)/$(MAIN_FILE).o $(BUILD_PATH)/$(MAIN_FILE).hex

text: 
	@echo -e "Build of the firmware\n ------------------------- \n"

build: text asm obj hex 

flash:
	@echo -e "Flash the firmware on the board $(BOARD)\n"
	@sudo avrdude -B 4Mhz  -c usbasp -p $(BOARD) -U flash:w:$(BUILD_PATH)/$(MAIN_FILE).hex:i

info:
	@avr-size --format=avr --mcu=$(TARGET) $(BUILD_PATH)/$(MAIN_FILE).o

clean:
	@echo -e "Clean build folder\n"
	@rm -r $(BUILD_PATH)
	@mkdir -p $(BUILD_PATH)


