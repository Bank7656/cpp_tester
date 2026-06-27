#!/bin/bash

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[0;33m'
BLUE='\033[0;34m'
NC='\033[0m'

run_test() {
    local args=$1
    local expected=$2

    local output=$(./megaphone $args)
    local exit_code=$?

    if [ $exit_code -ne 0 ]; then
        echo -e "${RED}[KO]${NC} Error: ./megaphone prompt"
        echo -e "${RED}[KO]${NC} Exit code: $exit_code"
        return
    fi

    if [ "$output" == "$expected" ]; then
        echo -e "${GREEN}[OK]${NC} Test passed"
    else
        echo -e "${RED}[KO]${NC} FAIL: ./program $args"
        echo -e "${RED}[KO]${NC}   Expected: '$expected'"
        echo -e "${RED}[KO]${NC}   Got:      '$output'"
    fi
}

echo -e "${BLUE}[INFO]${NC} Empty argument"
run_test "" "* LOUD AND UNBEARABLE FEEDBACK NOISE *"

echo -e "${BLUE}[INFO]${NC} Lower letter test (single argument)"
run_test "abcdefghijklmnopqrstuvwxyz0123456789" "ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"

echo -e "${BLUE}[INFO]${NC} Capital letter test (single argument)"
run_test "ABCDEFGHIJKLMNOPQRSTUVWXYz0123456789" "ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"

echo -e "${BLUE}[INFO]${NC} Lower letter test (multiple arguments)"
run_test "a b c d e f g h i j k l m n o p q r s t u v w x y z 0 1 2 3 4 5 6 7 8 9" "ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
