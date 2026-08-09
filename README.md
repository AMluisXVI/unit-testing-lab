# unit-testing-lab

![Java CI](https://github.com/AMluisXVI/unit-testing-lab/actions/workflows/java-ci.yml/badge.svg)
![.NET CI](https://github.com/AMluisXVI/unit-testing-lab/actions/workflows/dotnet-ci.yml/badge.svg)

Ejercicio de unit testing + CI, implementado en dos stacks en paralelo
para comparar herramientas: Java/JUnit y C#/NUnit.

## Estructura

```
unit-testing-lab/
├── java/       -> Calculator + JUnit 5, ver java/README.md
├── dotnet/      -> CalculatorLib + NUnit, ver dotnet/README.md
└── .github/workflows/
    ├── java-ci.yml     (se dispara solo con cambios en java/**)
    └── dotnet-ci.yml   (se dispara solo con cambios en dotnet/**)
```

## Correr los tests localmente

| Stack  | Comando                          |
|--------|-----------------------------------|
| Java   | `cd java && mvn test`             |
| .NET   | `cd dotnet && dotnet test`        |

## CI

Cada carpeta tiene su propio pipeline de GitHub Actions, filtrado por
`paths` para que un cambio en `dotnet/` no dispare el workflow de Java
y viceversa. Ver la pestaña **Actions** del repo para el historial de runs.

Detalle de cada proyecto (versiones, dependencias, casos de prueba) en
`java/README.md` y `dotnet/README.md`.
