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
        var result = _calculator.Add(2, 3);
        Assert.That(result, Is.EqualTo(5));
    }

    [Test]
    public void Add_NegativeNumbers_ReturnsSum()
    {
        var result = _calculator.Add(-2, -3);
        Assert.That(result, Is.EqualTo(-5));
    }

    [Test]
    public void Divide_ValidNumbers_ReturnsQuotient()
    {
        var result = _calculator.Divide(10, 5);
        Assert.That(result, Is.EqualTo(2));
    }

    [Test]
    public void Divide_NegativeNumbers_ReturnsQuotient()
    {
        var result = _calculator.Divide(-10, 5);
        Assert.That(result, Is.EqualTo(-2));
    }

    [Test]
    public void Divide_ByZero_ThrowsDivideByZeroException()
    {
        Assert.Throws<DivideByZeroException>(() => _calculator.Divide(10, 0));
    }
}