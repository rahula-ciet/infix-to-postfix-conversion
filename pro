#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <ctype.h>

#define MAX 1000

// Stack for operators
char stack[MAX][MAX];
int top = -1;

void push(char *op) {
    strcpy(stack[++top], op);
}

char *pop() {
    return stack[top--];
}

char *peek() {
    return stack[top];
}

// precedence of operators
int precedence(char *op) {
    if (strcmp(op, "^") == 0) return 3;
    if (strcmp(op, "*") == 0 || strcmp(op, "/") == 0) return 2;
    if (strcmp(op, "+") == 0 || strcmp(op, "-") == 0) return 1;
    return 0;
}

// check if operator
int isOperator(char *s) {
    return (strcmp(s, "+") == 0 || strcmp(s, "-") == 0 ||
            strcmp(s, "*") == 0 || strcmp(s, "/") == 0 ||
            strcmp(s, "^") == 0);
}

int main() {
    int N;
    scanf("%d\n", &N);

    for (int t = 0; t < N; t++) {
        char expr[MAX];
        fgets(expr, MAX, stdin);

        char *token = strtok(expr, " \n");
        char output[MAX][MAX];
        int outIndex = 0;

        top = -1; // reset stack

        while (token != NULL && strcmp(token, "?") != 0) {
            if (isdigit(token[0])) {
                // operand -> add to output
                strcpy(output[outIndex++], token);
            } else if (strcmp(token, "(") == 0) {
                push(token);
            } else if (strcmp(token, ")") == 0) {
                while (top != -1 && strcmp(peek(), "(") != 0) {
                    strcpy(output[outIndex++], pop());
                }
                pop(); // pop "("
            } else if (isOperator(token)) {
                while (top != -1 && precedence(peek()) >= precedence(token)) {
                    strcpy(output[outIndex++], pop());
                }
                push(token);
            }
            token = strtok(NULL, " \n");
        }

        while (top != -1) {
            strcpy(output[outIndex++], pop());
        }

        // print result
        for (int i = 0; i < outIndex; i++) {
            printf("%s", output[i]);
            if (i < outIndex - 1) printf(" ");
        }
        printf("\n");
    }

    return 0;
}
