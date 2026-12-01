# Calculator: unit testing con C# + NUnit

![.NET CI](https://github.com/AMluisXVI/unit-testing-lab/actions/workflows/dotnet-ci.yml/badge.svg)

Versión en C# / NUnit del mismo ejercicio que hiciste en Java (JUnit): una
clase `Calculator` con `Add` y `Divide`, 5 pruebas unitarias, y un pipeline
de GitHub Actions que las corre en cada push.

El proyecto ya viene generado y commiteado en esta carpeta (`Calculator.sln`,
`CalculatorLib` y `CalculatorLib.Tests`), así que no hace falta correr nada
para empezar. El script `setup.sh` queda solo como bootstrap para regenerar
los archivos de .NET desde cero con el SDK real en una carpeta vacía, si
alguna vez quieres replicar el ejercicio — no es necesario para este repo
clonado.

## 1. Instalar el SDK de .NET en Fedora 42

Fedora empaqueta el SDK de .NET en sus propios repos (no hace falta agregar
el repositorio de Microsoft). Se recomienda usar la versión LTS actual, **.NET 8**:

```bash
sudo dnf install dotnet-sdk-8.0
dotnet --version
```

Si quieres la versión más nueva (.NET 10, no LTS) en vez de la 8:

```bash
sudo dnf install dotnet-sdk-10.0
```

En ese caso cambia `net8.0` por `net10.0` en los `.csproj` que genere el
script, y `dotnet-version: '8.0.x'` por `'10.0.x'` en `.github/workflows/dotnet-ci.yml`.

**Nota Fedora 42 conocida:** algunos usuarios reportan que tras instalar el
SDK con `dnf`, `dotnet --list-sdks` sale vacío o `dotnet` no se reconoce.
Si te pasa:

```bash
which dotnet          # confirma que apunta a /usr/bin/dotnet (el de dnf)
dotnet --info          # revisa que liste el SDK instalado
sudo dnf reinstall dotnet-sdk-8.0
```

Si tienes instalado además el script de Microsoft (`~/.dotnet`) o una versión
por Snap/Homebrew, pueden chocar entre sí — usa solo una fuente de instalación.

## 2. Generar el proyecto (solo si arrancas de cero)

En este repo el proyecto **ya está generado y commiteado**, así que no
necesitas correr nada para empezar: instala el SDK y pasa directo a
"Correr los tests en Cursor".

`setup.sh` queda únicamente para bootstrapping. Si lo corres en una carpeta
donde `Calculator.sln` ya existe (por ejemplo, en este repo), detecta el
proyecto existente y salta directo a compilar y correr los tests. Para
regenerar la estructura desde cero, copia el script a una carpeta vacía y
correlo ahí con el SDK instalado:

```bash
cd dotnet
./setup.sh
```

El script:

1. Crea la solución `Calculator.sln`.
2. Crea la librería `CalculatorLib` (equivalente a la clase `Calculator` del video).
3. Crea el proyecto de tests `CalculatorLib.Tests` con la plantilla oficial de
   NUnit (`dotnet new nunit`), que ya trae los paquetes NuGet correctos y
   actualizados — evitando que yo te fije versiones desactualizadas a mano.
4. Conecta ambos proyectos (`dotnet add reference`).
5. Sobrescribe los archivos de ejemplo con el código real: `Calculator.cs` y
   `CalculatorTests.cs` (5 pruebas).
6. Compila y corre los tests automáticamente al final (`dotnet build` + `dotnet test`).

Si todo sale bien, terminas viendo algo como `Passed! - Failed: 0, Passed: 5`.

## Estructura resultante

```
dotnet/
├── setup.sh                    (bootstrap opcional, solo para arrancar de cero)
├── .gitignore
├── Calculator.sln
├── CalculatorLib/
│   ├── CalculatorLib.csproj
│   └── Calculator.cs
└── CalculatorLib.Tests/
    ├── CalculatorLib.Tests.csproj
    ├── GlobalUsings.cs
    └── CalculatorTests.cs
```

El pipeline de CI está en la raíz del repo: `.github/workflows/dotnet-ci.yml`.

## Qué prueba cada test

- `Add_TwoPositiveNumbers_ReturnsSum`: `2 + 3 = 5`.
- `Add_NegativeNumbers_ReturnsSum`: `-2 + -3 = -5`.
- `Divide_ValidNumbers_ReturnsQuotient`: `10 / 5 = 2`.
- `Divide_NegativeNumbers_ReturnsQuotient`: `-10 / 5 = -2`.
- `Divide_ByZero_ThrowsDivideByZeroException`: caso borde, division por cero
  debe lanzar excepción (`Assert.Throws`, equivalente al `assertThrows` de JUnit).

## Correr los tests en Cursor (día a día)

**Terminal:**

```bash
dotnet test
```

**Con la extensión "C# Dev Kit" o "C#" (ms-dotnettools.csdevkit / ms-dotnettools.csharp)
instalada en Cursor:** aparece el mismo CodeLens "Run Test | Debug Test" arriba
de cada método `[Test]`, y un panel de Testing en la barra lateral — igual que
con la extensión de Java.

## Publicar a GitHub y activar el CI

Igual que hiciste con el proyecto de Java:

```bash
git init
git remote add origin <URL-de-tu-repo-en-GitHub>
git add .
git commit -m "Calculator + NUnit tests + CI"
git push -u origin main
```

El workflow en `.github/workflows/dotnet-ci.yml`:

- Se dispara en cada `push`/`pull request` a `main` (y manualmente con el botón
  "Run workflow", gracias a `workflow_dispatch`).
- Instala .NET 8 en un runner Ubuntu.
- Corre `dotnet restore`, `dotnet build` y `dotnet test`, generando resultados
  en formato TRX.
- Publica los resultados como reporte **"NUnit Results"** (con
  `dorny/test-reporter`), igual que el "JUnit Results" del proyecto de Java.

Verifica en la pestaña **Actions** de tu repo que el workflow ".NET CI" termine
en verde, igual que hiciste con el de Java. El detalle de los tests (5/5) lo ves
en la pestaña **Summary** del run, bajo el reporte "NUnit Results".

## Comparación rápida Java (JUnit) vs .NET (NUnit)

| Concepto              | Java / JUnit                          | C# / NUnit                              |
|------------------------|-----------------------------------------|--------------------------------------------|
| Anotación de test        | `@Test`                                 | `[Test]`                                    |
| Setup antes de cada test | `@BeforeEach`                           | `[SetUp]`                                   |
| Assert de igualdad       | `assertEquals(esperado, actual)`        | `Assert.That(actual, Is.EqualTo(esperado))` |
| Assert de excepción      | `assertThrows(Clase.class, () -> ...)`  | `Assert.Throws<Clase>(() => ...)`           |
| Runner de build/test     | Maven (`mvn test`)                      | .NET CLI (`dotnet test`)                    |
| Acción de CI para el lenguaje | `actions/setup-java`               | `actions/setup-dotnet`                      |
