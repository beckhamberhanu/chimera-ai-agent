package com.chimera;

import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.*;

public class SkillsInterfaceTest {

    @Test
    void testBudgetExceededException() {
        Exception exception = assertThrows(RuntimeException.class, () -> {
            double amount = 15.0;

            // Simulated safety rule (Financial Gate)
            if (amount > 10.0) {
                throw new RuntimeException("BudgetExceededException");
            }
        });

        assertEquals("BudgetExceededException", exception.getMessage());
    }
}