#include <stdio.h>
#include <stdlib.h>

struct Node {
    int label;
    struct Node* next;
};

struct Node* createNode(int label) {
    struct Node* newNode = (struct Node*)malloc(sizeof(struct Node));
    newNode->label = label;
    newNode->next = NULL;
    return newNode;
}

/*
 * Iterative linked-list reversal.
 * Avoids deep recursion (O(N) stack frames), which reduces:
 *   - call/return overhead
 *   - stack memory traffic and stack-growth faults
 *   - branch-misprediction pressure on return addresses
 * This particularly benefits DerivO3CPU (OOO + branch prediction).
 */
struct Node* reverse(struct Node* head) {
    struct Node* prev = NULL;
    struct Node* curr = head;
    struct Node* next = NULL;

    while (curr != NULL) {
        next = curr->next;
        curr->next = prev;
        prev = curr;
        curr = next;
    }
    return prev;
}

int main() {
    struct Node* head = NULL;
    struct Node* current = NULL;

    for (int i = 1; i <= 10000; i++) {
        if (head == NULL) {
            head = createNode(i);
            current = head;
        } else {
            current->next = createNode(i);
            current = current->next;
        }
    }

    reverse(head);

    return 0;
}
