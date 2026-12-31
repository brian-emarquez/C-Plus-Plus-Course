<div align="center">

# Curso de C++

**De cero a programación orientada a objetos, con ejemplos cortos en español**

[![CI](https://github.com/brian-emarquez/C-Plus-Plus-Course/actions/workflows/c-cpp.yml/badge.svg)](https://github.com/brian-emarquez/C-Plus-Plus-Course/actions/workflows/c-cpp.yml)
[![Licencia: MIT](https://img.shields.io/badge/licencia-MIT-blue.svg)](LICENSE)
![Plataforma: Windows](https://img.shields.io/badge/plataforma-Windows-blue)
[![Estrellas](https://img.shields.io/github/stars/brian-emarquez/C-Plus-Plus-Course?style=flat)](https://github.com/brian-emarquez/C-Plus-Plus-Course/stargazers)

<img src="images/logoban.gif" alt="Banner del curso de C++" width="600">

</div>

Este repositorio reúne 76 lecciones de C++, desde el primer "Hola mundo" hasta clases, punteros y algoritmos de ordenamiento. Cada carpeta contiene un ejemplo o ejercicio independiente, así que puedes seguir el orden propuesto o ir directo al tema que necesites.

## Contenido

- [Empezar](#empezar)
- [Lecciones](#lecciones)
- [Guías](#guías)
- [Sobre C++](#sobre-c)
- [Recursos](#recursos)
- [Contribuir](#contribuir)
- [Licencia](#licencia)

## Empezar

Los ejemplos están pensados para **Windows**: muchos usan `conio.h` o `system("pause")`, que no funcionan igual en Linux o macOS.

```powershell
git clone https://github.com/brian-emarquez/C-Plus-Plus-Course.git
cd C-Plus-Plus-Course
```

### Con Visual Studio

1. Instala [Visual Studio](https://visualstudio.microsoft.com/es/) con la carga de trabajo **Desarrollo para el escritorio con C++**.
2. Abre el archivo `.sln` de la lección. Si no tiene, abre su `.cpp` y compílalo como se explica abajo.
3. Pulsa <kbd>Ctrl</kbd> + <kbd>F5</kbd> para compilar y ejecutar.

Los proyectos se crearon con Visual Studio 2019 (herramientas `v142`). Si usas una versión posterior y te pide esas herramientas, haz clic derecho en la solución y elige **Redestinar solución**.

### Con Visual Studio Code

1. Instala [Visual Studio Code](https://code.visualstudio.com/) y el compilador [MinGW-w64](https://www.mingw-w64.org/).
2. Comprueba que el compilador responde con `g++ --version`.
3. Instala las extensiones **C/C++** y **Code Runner**.
4. Abre un `.cpp` y ejecútalo con Code Runner, o compílalo desde la terminal:

```powershell
g++ "HolaMundoCplusplus/HolaMundoc.cpp" -o hola.exe
.\hola.exe
```

<details>
<summary>Ver la instalación en imágenes</summary>

**Extensión C/C++**

![Instalación de la extensión C/C++](images/Instalar_c++.gif)

**Extensión Code Runner**

![Instalación de Code Runner](images/code_runner.gif)

**Extensión C++ Intellisense (opcional)**

![Instalación de C++ Intellisense](images/c++intellisense.gif)

**Configuración de Code Runner**

![Configuración de Code Runner](images/configuracion.gif)

</details>

### Compilar todo a la vez

Con Visual Studio instalado, este script compila todos los ejemplos, salvo `Graphic`, y deja los ejecutables en `build/`:

```powershell
powershell -ExecutionPolicy Bypass -File .github/scripts/build.ps1
```

Para compilar solo algunas carpetas, agrega un filtro, por ejemplo `-Filter "Puntero*"`.

## Lecciones

| Tema | Lecciones |
| --- | :---: |
| [Introducción y entrada/salida](#introducción-y-entradasalida) | 01–06 |
| [Expresiones y operadores](#expresiones-y-operadores) | 07–16 |
| [Condicionales](#condicionales) | 17–18 |
| [Bucles](#bucles) | 19–23 |
| [Arreglos](#arreglos) | 24–27 |
| [Matrices](#matrices) | 28–30 |
| [Cadenas](#cadenas) | 31–39 |
| [Funciones](#funciones) | 40–49 |
| [Estructuras](#estructuras) | 50–54 |
| [Punteros](#punteros) | 55–57 |
| [Clases y objetos](#clases-y-objetos) | 58–70 |
| [Ordenamiento y búsqueda](#ordenamiento-y-búsqueda) | 71–75 |
| [Interfaz gráfica](#interfaz-gráfica) | 76 |

### Introducción y entrada/salida

| N.º | Lección |
| :---: | --- |
| 01 | [Hola mundo en C](HolaMundoC/) |
| 02 | [Hola mundo en C++](HolaMundoCplusplus/) |
| 03 | [Tipos de datos básicos](Tipos%20de%20datos/) |
| 04 | [Leer datos del teclado](EntradaDatos/) |
| 05 | [Calculadora básica](Calculadora/) |
| 06 | [Simulador de cajero automático](Cajero%20Automatico/) |

### Expresiones y operadores

| N.º | Lección |
| :---: | --- |
| 07 | [Operaciones aritméticas básicas](Operaciones%201/) |
| 08 | [Expresión `(a / b) + 1`](Operaciones%202/) |
| 09 | [Expresión con fracciones anidadas](Operaciones%203/) |
| 10 | [Nota final con media ponderada](Operaciones%204/) |
| 11 | [Raíz cuadrada y potencia con `sqrt` y `pow`](Operaciones%205/) |
| 12 | [Las cuatro operaciones con decimales](Operaciones%20Matematicas/) |
| 13 | [Intercambiar dos variables](Intercambio%20de%20valores/) |
| 14 | [Intercambiar dos variables, otra versión](IntercambioVariables/) |
| 15 | [Intercambiar con `swap()`](Funcion%20-%20Swap/) |
| 16 | [Tamaño de cada tipo con `sizeof`](Funcion%20Sizeof/) |

### Condicionales

| N.º | Lección |
| :---: | --- |
| 17 | [`if` / `else`](Condicional%20-%20IF/) |
| 18 | [`switch`](Condicional%20-%20Switch/) |

### Bucles

| N.º | Lección |
| :---: | --- |
| 19 | [`while`](Bucle%20-%20while/) |
| 20 | [`do while`](Bucle%20-%20Do%20While/) |
| 21 | [`for`](Bucle%20-%20For/) |
| 22 | [Ejercicio: tabla de multiplicar](Bucle%20-%20For%20-%20Ejercicio%201/) |
| 23 | [Ejercicio: serie de Fibonacci](Serie%20fibonacci/) |

### Arreglos

| N.º | Lección |
| :---: | --- |
| 24 | [Sumar los elementos de un arreglo](Arrays/) |
| 25 | [Unir dos arreglos en uno nuevo](Array%20%20Almacenado%20de%20Contenido/) |
| 26 | [Encontrar el elemento mayor](Array%20Mayor%20elemento/) |
| 27 | [Recorrer un arreglo con sus índices](Arrays%20con%20Indices/) |

### Matrices

| N.º | Lección |
| :---: | --- |
| 28 | [Matrices bidimensionales](Matrices/) |
| 29 | [Comprobar si una matriz es simétrica](Matrices%20II/) |
| 30 | [Copiar una matriz en otra (pendiente: solo tiene el enunciado)](Matrices%20Copy%20Content%20to%20Another%20Array/) |

### Cadenas

| N.º | Lección |
| :---: | --- |
| 31 | [Declarar y leer cadenas](Cadenas/) |
| 32 | [Longitud de una cadena](Logitud%20de%20Cadena/) |
| 33 | [Comparar cadenas](Cadenas%20-%20Comparar%20cadenas/) |
| 34 | [Concatenar con `strcat()`](Cadenas%20-%20Concatenar%20una%20cadena%20con%20otra%20-%20Funci%C3%B3n%20strcat%28%29/) |
| 35 | [Invertir una cadena](Cadenas%20-%20Invertir%20una%20cadena/) |
| 36 | [Convertir a mayúsculas](Cadenas%20-%20Pasar%20un%20palabra%20a%20MAYUSCULAS/) |
| 37 | [Convertir a minúsculas](Cadenas%20-%20Pasar%20un%20a%20Palabra%20a%20Minusculas/) |
| 38 | [Convertir una cadena en número](Cadenas%20-%20Transformar%20una%20Cadena%20a%20numeros/) |
| 39 | [Ejercicio: contar las vocales de una frase](Cadenas%20-%20Ejercicio%20Contando%20cada%20vocal%20en%20una%20frase/) |

### Funciones

| N.º | Lección |
| :---: | --- |
| 40 | [Declarar y usar funciones](Funciones2/) |
| 41 | [Ejercicio: multiplicación](Funciones2-Ejercicio/) |
| 42 | [Ejercicio: potencia](Funciones2-EjercicioII-ElevacionNumero/) |
| 43 | [Plantillas de función](Funciones2%20-%20Plantillas%20de%20Funcion/) |
| 44 | [Ejercicio: plantilla que muestra cualquier tipo](Funciones2-EjercicioIII-EnviandoDatos/) |
| 45 | [Parámetros por referencia](Funciones2%20-%20ParametrosPorReferencia/) |
| 46 | [Devolver varios valores](Funciones2%20-%20DevolverValoresMultiples/) |
| 47 | [Recursividad](Funciones2%20-%20Recursividad/) |
| 48 | [Suma recursiva](Funciones2%20RecursividadSuma/) |
| 49 | [Potencia recursiva](Funciones2%20%20-%20ElevacionNumeroRecursividad/) |

### Estructuras

| N.º | Lección |
| :---: | --- |
| 50 | [Estructuras básicas](Estructuras%20Basicas/) |
| 51 | [Estructuras anidadas](Estructuras%20anidadas/) |
| 52 | [Ejercicio: categoría de un corredor](Estrutura%20Ejercicio%20-%20CategoriaCorredor/) |
| 53 | [Ejercicio: mayor y menor salario (incompleto: no imprime el resultado)](Estructuras%20EjercicioII-EmpleadoMayorMenorSalario/) |
| 54 | [Ejercicio: promedio de un alumno](EstructuraEjercicio%20-%20EstructurasAnidadasPromedio/) |

### Punteros

| N.º | Lección |
| :---: | --- |
| 55 | [Direcciones de memoria y punteros](Puntero/) |
| 56 | [Par o impar usando punteros](Puntero%20-%20Numero%20Par%20e%20Impar/) |
| 57 | [Punteros dobles y triples](PunteroDoble/) |

### Clases y objetos

| N.º | Lección |
| :---: | --- |
| 58 | [Primera clase y sus funciones](Funciones/) |
| 59 | [Clase con una función miembro](Funciones%20II%20-%20una%20clase%20con%20una%20funcion%20miembro/) |
| 60 | [Función miembro con un parámetro](Funciones%20con%20un%20Parametro/) |
| 61 | [Miembros de datos](Funciones%20-%20Mienbros%20de%20datos/) |
| 62 | [Miembros de datos, segunda parte](Funciones%20III%20-%20miembros%20de%20datos/) |
| 63 | [Inicializar objetos con constructores](Funciones%20IV%20-Objetos%20mediante%20Constructores/) |
| 64 | [Clase en un archivo separado](Funciones%20V%20-%20Colocar%20una%20clase%20en%20un%20harchivo%20separado/) |
| 65 | [Separar interfaz e implementación](Funciones%20VI%20-%20Separa%20la%20interfaz%20de%20la%20implementacion/) |
| 66 | [Constructores](Constructores/) |
| 67 | [Constructores y métodos de acceso](Constructoes%20y%20Modificadores/) |
| 68 | [Acceso `public`](Public/) |
| 69 | [Acceso `private`](Private/) |
| 70 | [Acceso `protected`](Protected/) |

### Ordenamiento y búsqueda

| N.º | Lección |
| :---: | --- |
| 71 | [Método burbuja](Ordenamientos%20%20-%20M%C3%A9todo%20Burbuja/) |
| 72 | [Método burbuja recursivo](Ordenamientos%20%20-%20Metodo%20Burbuja%20Recursivo/) |
| 73 | [Ordenamiento por selección](Ordenamiento%20por%20Selecci%C3%B3n/) |
| 74 | [Ordenamiento por inserción](Ordenamiento-porInsercion/) |
| 75 | [Búsqueda binaria](Busqueda%20Binaia/) |

### Interfaz gráfica

| N.º | Lección |
| :---: | --- |
| 76 | [Formulario con C++/CLI y Windows Forms](Graphic/) |

Esta última lección necesita la extensión [C++/CLR Windows Forms](https://marketplace.visualstudio.com/items?itemName=RichardKaiser.CppWinformsVS2019VSIX001) para Visual Studio 2019.

<details>
<summary>Ver la configuración del proyecto gráfico</summary>

**Vinculador → Sistema**

![Configuración del sistema del vinculador](images/configuracion/configure1.png)

**Vinculador → Avanzado**

![Configuración avanzada del vinculador](images/configuracion/configure2.png)

**Resultado**

![Ejemplo de interfaz gráfica](images/graphics.png)

</details>

## Guías

- [Paradigmas de programación](Paradigmas%20de%20Programacion/)
- [Cambiar el estándar de C++ en Visual Studio](CambiarEstandar/)
- [Licencias de software](Licencias/)

## Sobre C++

Bjarne Stroustrup empezó a diseñar C++ en 1979 para añadir a C mecanismos de manipulación de objetos. Es un lenguaje compilado, de tipado estático y multiparadigma: admite programación estructurada, orientada a objetos y genérica.

| Tipo | Uso |
| --- | --- |
| `char` | Caracteres |
| `short`, `int`, `long`, `long long` | Enteros |
| `float`, `double`, `long double` | Números en coma flotante |
| `bool` | Verdadero o falso |
| `void` | Ausencia de valor |

El modificador `unsigned` crea enteros sin signo, que admiten valores positivos más grandes.

**Función, procedimiento y método**

- **Función**: bloque de código que recibe parámetros y devuelve un valor.
- **Procedimiento**: función que no devuelve nada; en C++ se declara `void`.
- **Método**: función que pertenece a una clase; en C++ se llama *función miembro*.

## Recursos

- [Resolviendo problemas con C++](https://www.udemy.com/course/resolviendo-problemas-con-c/), de Alejandro Miguel Taboada: el curso de Udemy en el que se basa este material.
- *C++ Cómo Programar*, de Paul y Harvey Deitel, 9.ª edición (ISBN 978-607-32-2739-1).
- [Sitio web de Bjarne Stroustrup](https://www.stroustrup.com).
- [Índice TIOBE](https://www.tiobe.com/tiobe-index/) de popularidad de lenguajes.
- [Lista de Spotify para programar](https://open.spotify.com/playlist/5WeJBsezZBzGxr3bI0k68e).

Otros repositorios del autor: [C# Training](https://github.com/brian-emarquez/C-Sharp-Training) y [Learning Microsoft SQL Server](https://github.com/brian-emarquez/Learning-Microsoft-SQL-SERVER).

## Contribuir

Las correcciones y los ejemplos nuevos son bienvenidos. Lee la [guía de contribución](CONTRIBUTING.md) antes de abrir un pull request.

Si el curso te sirve, puedes dejar una estrella ⭐ o [hacer una donación por PayPal](https://www.paypal.com/donate?hosted_button_id=98U3T62494H9Y).

## Licencia

Publicado por [Brian Marquez](https://github.com/brian-emarquez) bajo la [licencia MIT](LICENSE).
