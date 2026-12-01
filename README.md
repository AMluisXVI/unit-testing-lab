<div align="center">

<img src=".github/readme/header.svg" width="100%" alt="unit-testing-lab"/>

[![Java CI](https://github.com/AMluisXVI/unit-testing-lab/actions/workflows/java-ci.yml/badge.svg)](https://github.com/AMluisXVI/unit-testing-lab/actions/workflows/java-ci.yml) [![.NET CI](https://github.com/AMluisXVI/unit-testing-lab/actions/workflows/dotnet-ci.yml/badge.svg)](https://github.com/AMluisXVI/unit-testing-lab/actions/workflows/dotnet-ci.yml) ![Java](https://img.shields.io/badge/Java_21-000000?style=flat-square&logo=openjdk&logoColor=E76F00) ![JUnit 5](https://img.shields.io/badge/JUnit_5-000000?style=flat-square&logo=junit5&logoColor=25A162) ![C#](https://img.shields.io/badge/C%23-000000?style=flat-square&logo=dotnet&logoColor=512BD4) ![NUnit](https://img.shields.io/badge/NUnit-512BD4?style=flat-square)

</div>

> **In short (EN):** the same unit-testing exercise (a `Calculator` class) implemented in two stacks, **Java + JUnit 5** and **C# + NUnit**,
> each with its own GitHub Actions pipeline filtered by path. It shows test structure (setup, arrange/act/assert),
> edge cases such as negative numbers and division by zero, and CI that only runs what changed.

Ejercicio de unit testing + CI, implementado en dos stacks en paralelo
para comparar herramientas: Java/JUnit y C#/NUnit.

<a id="casos-de-prueba"></a>
<img src=".github/readme/s01.svg" width="100%" alt="Casos de prueba"/>


| Caso | Java (JUnit 5) | C# (NUnit) |
|---|---|---|
| Suma de positivos | `testAddition` | `Add_TwoPositiveNumbers_ReturnsSum` |
| Suma de negativos | `testAdditionNegativeNumbers` | `Add_NegativeNumbers_ReturnsSum` |
| División válida | `testDivision` | `Divide_ValidNumbers_ReturnsQuotient` |
| División con negativos | `testDivisionNegativeNumbers` | `Divide_NegativeNumbers_ReturnsQuotient` |
| División por cero lanza excepción | `testDivisionByZero` | `Divide_ByZero_ThrowsDivideByZeroException` |

<a id="estructura"></a>
<img src=".github/readme/s02.svg" width="100%" alt="Estructura"/>


```
unit-testing-lab/
├── java/       -> Calculator + JUnit 5, ver java/README.md
├── dotnet/      -> CalculatorLib + NUnit, ver dotnet/README.md
└── .github/workflows/
    ├── java-ci.yml     (se dispara solo con cambios en java/**)
    └── dotnet-ci.yml   (se dispara solo con cambios en dotnet/**)
```

<a id="correr-los-tests-localmente"></a>
<img src=".github/readme/s03.svg" width="100%" alt="Correr los tests localmente"/>


| Stack  | Comando                          |
|--------|-----------------------------------|
| Java   | `cd java && mvn test`             |
| .NET   | `cd dotnet && dotnet test`        |

<a id="ci"></a>
<img src=".github/readme/s04.svg" width="100%" alt="CI"/>


Cada carpeta tiene su propio pipeline de GitHub Actions, filtrado por
`paths` para que un cambio en `dotnet/` no dispare el workflow de Java
y viceversa. Ver la pestaña **Actions** del repo para el historial de runs.

Detalle de cada proyecto (versiones, dependencias, casos de prueba) en
`java/README.md` y `dotnet/README.md`.

<br>

<div align="center">

<a href="https://github.com/AMluisXVI"><img src="https://img.shields.io/badge/MORE_PROJECTS-000000?style=flat-square&logo=github&logoColor=e6edf3"/></a>
<a href="https://amluisxvi.github.io"><img src="https://img.shields.io/badge/PORTFOLIO-000000?style=flat-square&logo=googlechrome&logoColor=ffb86c"/></a>
<a href="https://www.linkedin.com/in/amluis16/"><img src="https://img.shields.io/badge/LINKEDIN-000000?style=flat-square&logo=linkedin&logoColor=58a6ff"/></a>

<br><br>
<img src=".github/readme/footer.svg" width="100%"/>

</div>
