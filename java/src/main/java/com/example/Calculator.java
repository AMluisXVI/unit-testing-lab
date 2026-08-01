package com.example;

/**
 * Clase simple para practicar unit testing con JUnit 5.
 * No es una calculadora real: el objetivo es probar entradas,
 * salidas y casos borde (edge cases), tal como en el video de referencia.
 */
public class Calculator {

    public int add(int a, int b) {
        return a + b;
    }

    public int divide(int a, int b) {
        if (b == 0) {
            throw new ArithmeticException("No se puede dividir por cero");
        }
        return a / b;
    }
}
