# Calculator: unit testing con Java + JUnit 5

![Java CI](https://github.com/AMluisXVI/unit-testing-lab/actions/workflows/java-ci.yml/badge.svg)

Proyecto equivalente al del video "Getting Started with xUnit Testing (JUnit/NUnit)",
pero adaptado para trabajar en **Cursor** en lugar de IntelliJ IDEA. Como Cursor
es un editor tipo VS Code (sin wizards de "New Project" ni "Generate > Tests"
como IntelliJ), el proyecto ya viene armado con la estructura estándar de Maven.

## Qué cambia respecto al video (IntelliJ → Cursor)

| Paso en el video (IntelliJ)                          | Equivalente en Cursor                                      |
|-------------------------------------------------------|--------------------------------------------------------------|
| New Project → Maven                                    | Ya está creado en esta carpeta (`pom.xml` en la raíz)         |
| Click checkbox para agregar JUnit 5                     | Dependencia ya declarada en `pom.xml`                         |
| Botón "Load Maven changes"                              | Se hace desde la terminal con `mvn` (ver abajo)                |
| Click derecho → Generate → Tests                        | `CalculatorTest.java` ya está creado en `src/test/java`        |
| Botón ▶ verde al lado de cada test                       | CodeLens "Run Test" / "Debug Test" (con extensión de Java) o terminal |

## Requisitos

- JDK 21 instalado (`java -version` para confirmar).
- Maven instalado (`mvn -v` para confirmar), **o** usar el wrapper si lo agregas.
- En Cursor: extensión **"Extension Pack for Java"** (`vscjava.vscode-java-pack`),
  ya sugerida en `.vscode/extensions.json`. Al abrir la carpeta, Cursor debería
  ofrecerte instalarla; acéptala para tener autocompletado, y el CodeLens
  "Run Test | Debug Test" arriba de cada método `@Test`.

## Estructura

```
junit-test/
├── pom.xml
├── .vscode/
│   └── extensions.json
├── src/
│   ├── main/java/com/example/Calculator.java
│   └── test/java/com/example/CalculatorTest.java
└── README.md
```

## Cómo correr los tests en Cursor

**Opción 1 — Terminal integrada (siempre funciona, sin importar extensiones):**

```bash
cd junit-test
mvn test
```

Vas a ver en la salida algo como `Tests run: 5, Failures: 0, Errors: 0` si todo pasa.
Si algo falla, Maven lo marca en rojo con el detalle del assertion que no se cumplió
(el equivalente al ícono rojo que aparece en IntelliJ).

**Opción 2 — CodeLens (con la extensión de Java instalada):**

Abre `CalculatorTest.java`. Justo arriba de cada método `@Test` va a aparecer
un texto pequeño "Run Test | Debug Test". Haz click en "Run Test" para correrlo
individualmente, igual que el botón ▶ de IntelliJ.

**Opción 3 — Panel de Testing:**

Con la extensión instalada, en la barra lateral izquierda aparece un ícono de
tubo de ensayo (Testing). Ahí ves los 5 tests listados y puedes correrlos todos
juntos con el botón de play en la parte superior del panel.

## Qué prueba cada test

- `testAddition`: `2 + 3` debe dar `5`.
- `testAdditionNegativeNumbers`: `-2 + -3` debe dar `-5`.
- `testDivision`: `10 / 5` debe dar `2`.
- `testDivisionNegativeNumbers`: `-10 / 5` debe dar `-2`.
- `testDivisionByZero`: dividir por `0` debe lanzar `ArithmeticException`
  (caso borde, usando `assertThrows`).

## Integración continua (CI) con GitHub Actions

Igual que en el video, pero sin los clicks de "New Directory / New File" de
IntelliJ (en Cursor simplemente se crean archivos y carpetas desde el explorador
lateral o por terminal). El pipeline ya está incluido en este proyecto en:

```
.github/workflows/java-ci.yml
```

Qué hace:

- Se dispara en cada `push` o `pull request` a la rama `main`.
- Levanta un runner Ubuntu, instala JDK 21 (coincide con tu OpenJDK local y con
  `pom.xml`; cámbialo aquí si en algún momento usas otra versión).
- Corre `mvn test`, exactamente el mismo comando que usas localmente.
- Publica el resultado de los tests como check en el Pull Request/commit
  (usando `dorny/test-reporter`), para que veas los 5 tests (o los que agregues)
  reportados directamente en GitHub, no solo en el log crudo.

### Cómo publicarlo (equivalente al "git add / commit / push" del video)

Desde la terminal integrada de Cursor, dentro de la carpeta `junit-test`:

```bash
git init                              # si el repo aún no existe
git remote add origin <URL-de-tu-repo-en-GitHub>
git add .
git commit -m "CI: agrega pipeline de GitHub Actions"
git push -u origin main
```

También puedes hacer el `add` / `commit` / `push` desde el panel de **Source
Control** de Cursor (ícono de la rama en la barra lateral) en vez de terminal,
si prefieres la parte visual.

Después del push, entra a tu repo en GitHub → pestaña **Actions** y vas a ver
el workflow "CI" corriendo. Si todo está bien configurado, en un par de
decenas de segundos debería terminar en verde (✅), igual que en el video.

## Siguiente paso sugerido

Igual que menciona el video al cierre: correr la suite regularmente (o
integrarla en un pipeline de CI) es lo que realmente atrapa errores antes de
que lleguen a producción. Como haces QA automation, este mismo esqueleto
te sirve de base para practicar TDD o para conectar luego con Selenium/Playwright
en un módulo aparte si quieres extenderlo a pruebas de integración.
