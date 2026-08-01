package com.example;

import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.BeforeEach;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;

class CalculatorTest {

    private Calculator calculator;

    @BeforeEach
    void setUp() {
        calculator = new Calculator();
    }

    @Test
    void testAddition() {
        // 2 + 3 debe dar 5
        int result = calculator.add(2, 3);
        assertEquals(5, result);
    }

    @Test
    void testAdditionNegativeNumbers() {
        // -2 + -3 debe dar -5
        int result = calculator.add(-2, -3);
        assertEquals(-5, result);
    }

    @Test
    void testDivision() {
        // 10 / 5 debe dar 2
        int result = calculator.divide(10, 5);
        assertEquals(2, result);
    }

    @Test
    void testDivisionNegativeNumbers() {
        // -10 / 5 debe dar -2
        int result = calculator.divide(-10, 5);
        assertEquals(-2, result);
    }

    @Test
    void testDivisionByZero() {
        // Caso borde: dividir por cero debe lanzar excepcion, no crashear "silenciosamente"
        assertThrows(ArithmeticException.class, () -> calculator.divide(10, 0));
    }
}
