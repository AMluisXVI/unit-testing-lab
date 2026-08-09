#!/usr/bin/env bash
# Ejecutar DESPUES de instalar el SDK de .NET (ver README.md -> seccion Fedora 42).
# Corre desde la terminal integrada de Cursor, parado dentro de esta carpeta
# (dotnet/). Crea la solucion, la libreria CalculatorLib y el
# proyecto de tests CalculatorLib.Tests con NUnit ya configurado.

set -e

echo "==> Version de dotnet detectada:"
dotnet --version

if [ -f Calculator.sln ]; then
  echo "==> El proyecto ya existe en esta carpeta. Para regenerarlo desde cero, borra el contenido y vuelve a correr este script."
else
echo "==> Creando solucion..."
dotnet new sln -n Calculator

echo "==> Creando libreria de clases CalculatorLib..."
dotnet new classlib -n CalculatorLib -o CalculatorLib

echo "==> Creando proyecto de tests CalculatorLib.Tests (plantilla NUnit)..."
dotnet new nunit -n CalculatorLib.Tests -o CalculatorLib.Tests

echo "==> Agregando ambos proyectos a la solucion..."
dotnet sln add CalculatorLib/CalculatorLib.csproj
dotnet sln add CalculatorLib.Tests/CalculatorLib.Tests.csproj

echo "==> Conectando el proyecto de tests con la libreria..."
dotnet add CalculatorLib.Tests/CalculatorLib.Tests.csproj reference CalculatorLib/CalculatorLib.csproj

echo "==> Eliminando archivos de ejemplo generados por las plantillas..."
rm -f CalculatorLib/Class1.cs
rm -f CalculatorLib.Tests/Tests.cs
rm -f CalculatorLib.Tests/UnitTest1.cs

echo "==> Escribiendo Calculator.cs..."
cat > CalculatorLib/Calculator.cs << 'EOF'
namespace CalculatorLib;

/// <summary>
/// Clase simple para practicar unit testing con NUnit.
/// Mismo objetivo que la version en Java: probar entradas, salidas
/// y casos borde (edge cases), no construir una calculadora real.
/// </summary>
public class Calculator
{
    public int Add(int a, int b) => a + b;

    public int Divide(int a, int b)
    {
        if (b == 0)
        {
            throw new DivideByZeroException("No se puede dividir por cero");
        }
        return a / b;
    }
}
EOF

echo "==> Escribiendo CalculatorTests.cs..."
cat > CalculatorLib.Tests/CalculatorTests.cs << 'EOF'
using NUnit.Framework;
using CalculatorLib;

namespace CalculatorLib.Tests;

public class CalculatorTests
{
    private Calculator _calculator = null!;

    [SetUp]
    public void SetUp()
    {
        _calculator = new Calculator();
    }

    [Test]
    public void Add_TwoPositiveNumbers_ReturnsSum()
    {
        // 2 + 3 debe dar 5
        var result = _calculator.Add(2, 3);
        Assert.That(result, Is.EqualTo(5));
    }

    [Test]
    public void Add_NegativeNumbers_ReturnsSum()
    {
        // -2 + -3 debe dar -5
        var result = _calculator.Add(-2, -3);
        Assert.That(result, Is.EqualTo(-5));
    }

    [Test]
    public void Divide_ValidNumbers_ReturnsQuotient()
    {
        // 10 / 5 debe dar 2
        var result = _calculator.Divide(10, 5);
        Assert.That(result, Is.EqualTo(2));
    }

    [Test]
    public void Divide_NegativeNumbers_ReturnsQuotient()
    {
        // -10 / 5 debe dar -2
        var result = _calculator.Divide(-10, 5);
        Assert.That(result, Is.EqualTo(-2));
    }

    [Test]
    public void Divide_ByZero_ThrowsDivideByZeroException()
    {
        // Caso borde: dividir por cero debe lanzar excepcion
        Assert.Throws<DivideByZeroException>(() => _calculator.Divide(10, 0));
    }
}
EOF
fi

echo "==> Compilando y corriendo los tests..."
dotnet build
dotnet test

echo "==> Listo. Estructura final:"
find . -maxdepth 3 -name "*.csproj" -o -name "*.sln" -o -name "*.cs" | sort
