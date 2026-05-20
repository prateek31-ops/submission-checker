#!/bin/bash

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

echo -e "${YELLOW}Compiling solution...${NC}"

g++ solution.cpp -o build/solution.exe

if [ $? -ne 0 ]; then
    echo -e "${RED}Solution compilation failed${NC}"
    exit 1
fi

echo -e "${YELLOW}Compiling candidate...${NC}"

g++ candidate.cpp -o build/candidate.exe

if [ $? -ne 0 ]; then
    echo -e "${RED}Candidate compilation failed${NC}"
    exit 1
fi

echo -e "${YELLOW}Running tests...${NC}"

TESTS=20
passed=0

for ((i=1; i<=TESTS; i++))
do

    ./generator.sh > tests/input.txt

    ./build/solution.exe < tests/input.txt > tests/expected.txt

    start=$(date +%s%N)

    timeout 2s ./build/candidate.exe < tests/input.txt > tests/output.txt

    candidate_status=$?

    end=$(date +%s%N)

    time_taken=$(((end - start)/1000000))

    if [ $candidate_status -eq 124 ]; then

        echo ""
        echo -e "${RED}Time Limit Exceeded on testcase #$i${NC}"

        echo ""
        echo "Input:"
        cat tests/input.txt

        echo ""
        echo "========== SUMMARY =========="
        echo "Total Tests Run : $i"
        echo "Passed          : $passed"
        echo "Failed          : 1"

        exit 1
    fi

    diff tests/expected.txt tests/output.txt > /dev/null

    if [ $? -ne 0 ]; then

        echo ""
        echo -e "${RED}Testcase #$i FAILED${NC}"

        echo ""
        echo "Input:"
        cat tests/input.txt

        echo ""
        echo "Expected Output:"
        cat tests/expected.txt

        echo ""
        echo "Candidate Output:"
        cat tests/output.txt

        echo ""
        echo "========== SUMMARY =========="
        echo "Total Tests Run : $i"
        echo "Passed          : $passed"
        echo "Failed          : 1"

        exit 1
    fi

    echo -e "${GREEN}Testcase #$i PASSED (${time_taken} ms)${NC}"

    passed=$((passed + 1))

done

echo ""
echo -e "${GREEN}All testcases passed successfully${NC}"

echo ""
echo "========== SUMMARY =========="
echo "Total Tests : $TESTS"
echo "Passed      : $passed"
echo "Failed      : $((TESTS - passed))"