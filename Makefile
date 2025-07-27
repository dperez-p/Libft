# **************************************************************************** #
#                                                                              #
#                                                         :::      ::::::::    #
#    Makefile                                           :+:      :+:    :+:    #
#                                                     +:+ +:+         +:+      #
#    By: dperez-p <dperez-p@student.42malaga.com    +#+  +:+       +#+         #
#                                                 +#+#+#+#+#+   +#+            #
#    Created: 2025/04/22 10:02:35 by dperez-p          #+#    #+#              #
#    Updated: 2025/05/14 15:29:13 by dperez-p         ###   ########.fr        #
#                                                                              #
# **************************************************************************** #

# Variables

NAME = libft.a
SRC = ft_isalnum.c ft_isalpha.c ft_isascii.c ft_isdigit.c ft_isprint.c \
	  ft_strlen.c ft_memset.c ft_bzero.c ft_memcpy.c ft_memmove.c \
	  ft_strlcpy.c ft_strlcat.c ft_toupper.c ft_tolower.c ft_strchr.c \
	  ft_strrchr.c ft_memchr.c ft_strncmp.c ft_memcmp.c ft_strnstr.c \
	  ft_atoi.c ft_calloc.c ft_substr.c ft_strdup.c ft_strtrim.c \
	  ft_strjoin.c ft_split.c ft_itoa.c ft_putchar_fd.c ft_putnbr_fd.c \
	  ft_putstr_fd.c ft_putendl_fd.c ft_striteri.c ft_strmapi.c

SRC_BONUS = ft_lstnew_bonus.c ft_lstadd_front_bonus.c ft_lstsize_bonus.c \
			ft_lstlast_bonus.c ft_lstadd_back_bonus.c ft_lstdelone_bonus.c \
			ft_lstclear_bonus.c ft_lstiter_bonus.c ft_lstmap_bonus.c

OFILES = $(SRC:.c=.o)
BOFILES = $(SRC_BONUS:.c=.o)

CC = cc
CFLAGS = -Wall -Wextra -Werror

all: $(NAME)

$(NAME): $(OFILES)
	$(AR) -r $@ $?

bonus: $(OFILES) $(BOFILES)
	$(AR) -r $(NAME) $?

%.o: %.c
	$(CC) -c $(CFLAGS) $?

clean:
	rm -f $(OFILES) $(BOFILES)

fclean: clean
	rm -f $(NAME)

re: fclean all

.PHONY: all bonus clean fclean re
