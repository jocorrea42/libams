

NAME = libasm.a
BONUS_NAME = libasm_bonus.a
SRC = src/*.s
BONUS_SRC = src/bonus/*.s
WRAPPERS = wrappers/*.c
WRAPPERS_BONUS = wrappers/wrappers_bonus/*.c
INCLUDE = -Iinclude
OBJ_DIR = obj
OBJS = $(patsubst src/%.s,$(OBJ_DIR)/%.o,$(wildcard src/*.s))
BONUS_OBJS = $(patsubst src/bonus/%.s,$(OBJ_DIR)/%.o,$(wildcard src/bonus/*.s))

NASM = nasm
NASMFLAGS = -f elf64
CC = gcc
CFLAGS = -Wall -Wextra -Werror $(INCLUDE)

all: $(NAME)

bonus: $(OBJS) $(BONUS_OBJS)
	ar rcs $(NAME) $(OBJS) $(BONUS_OBJS)

$(NAME): $(OBJS)
	ar rcs $@ $^

$(BONUS_NAME): $(BONUS_OBJS)
	ar rcs $@ $^

$(OBJ_DIR)/%.o: src/%.s | $(OBJ_DIR)
	$(NASM) $(NASMFLAGS) $< -o $@

$(OBJ_DIR)/%.o: src/bonus/%.s | $(OBJ_DIR)
	$(NASM) $(NASMFLAGS) $< -o $@

$(OBJ_DIR):
	mkdir -p $(OBJ_DIR)

# test: all
# 	$(CC) $(CFLAGS) tester/main.c $(WRAPPERS) $(NAME) -L. -lasm -o test

# test_bonus: bonus
# 	$(CC) $(CFLAGS) tester/main_bonus.c $(WRAPPERS_BONUS) -L. -lasm_bonus -lasm -o test_bonus

# test_no_wrappers: all
# 	$(CC) $(CFLAGS) tester/main_no_wrapper.c $(NAME) -L. -lasm -o test_no_wrappers

# test_bonus_no_wrappers: bonus
# 	$(CC) $(CFLAGS) tester/main_bonus_no_wrappers.c $(BONUS_NAME) -L. -lasm_bonus -lasm -o test_bonus_no_wrappers

clean:
	rm -f $(OBJ_DIR)/*.o

fclean: clean
	rm -f $(NAME) $(BONUS_NAME) test test_bonus
	rm -rf $(OBJ_DIR)

re: fclean all

.PHONY: all bonus clean fclean re

