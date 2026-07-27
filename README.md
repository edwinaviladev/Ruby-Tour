# Ruby Tour 🚀

Un recorrido práctico por Ruby organizado en niveles, desde los fundamentos hasta
temas intermedios y programación orientada a objetos. Cada archivo es una
lección independiente que puedes ejecutar y modificar.

## Requisitos

- Ruby 4.0.6 o superior
- Bundler (opcional, para gems de desarrollo)

## Cómo usar este repositorio

Cada archivo `.rb` es autónomo. Puedes ejecutarlo directamente:

```bash
ruby 01_beginner/01_output.rb
ruby 02_collections/01_arrays.rb
ruby 03_oop/01_classes.rb
```

O puedes recorrerlos en orden, ya que están diseñados como una progresión.

## Estructura

```
ruby-tour/
├── 01_beginner/           # Fundamentos del lenguaje
│   ├── 01_output.rb       #   Output, puts, print, p, pp
│   ├── 02_variables.rb    #   Variables, constantes, asignaciones
│   ├── 03_types.rb        #   Tipos de datos y conversiones
│   ├── 04_strings.rb      #   Strings, interpolación, métodos
│   ├── 05_operators.rb    #   Operadores aritméticos, lógicos, comparación
│   ├── 06_conditionals.rb #   if, elsif, unless, case, truthy/falsy
│   ├── 07_loops.rb        #   times, each, while, until, enumerables
│   └── 08_methods.rb      #   Métodos, argumentos, bloques, yield
│
├── 02_collections/        # Colecciones y estructuras de datos
│   ├── 01_arrays.rb       #   Arrays: creación, acceso, manipulación
│   ├── 02_hashes.rb       #   Hashes: creación, acceso, transformación
│   ├── 03_symbols.rb      #   Symbols: inmutables, identificadores, &:method
│   ├── 04_ranges.rb       #   Ranges: inclusivos, exclusivos, case, paginación
│   ├── 05_blocks.rb       #   Blocks: yield, Proc, lambda, &block
│   └── 06_enumerables.rb  #   Enumerable: map, select, reduce, group_by, etc.
│
├── 03_oop/                # Programación orientada a objetos
│   ├── 01_classes.rb      #   Clases, initialize, métodos, interacción
│   ├── 02_attributes.rb   #   attr_reader, attr_writer, attr_accessor
│   ├── 03_encapsulation.rb #  public, private, protected
│   ├── 04_inheritance.rb  #   Herencia, super, polimorfismo
│   ├── 05_modules.rb      #   Módulos: include, extend, prepend, namespace
│   ├── 06_composition.rb  #   Composición, estrategias, delegación
│   └── 07_self.rb         #   self, métodos de clase, factory, encadenamiento
│
├── 04_intermediate/       # Temas intermedios
│   ├── 01_procs.rb        #   Procs: creación, call, closures, &block
│   ├── 02_lambdas.rb      #   Lambdas: sintaxis, vs Proc, pipeline
│   ├── 03_splat.rb        #   Splat y double splat: *, **, desestructuración
│   ├── 04_exceptions.rb   #   Excepciones: rescue, raise, ensure, custom errors
│   ├── 05_files.rb        #   Archivos: File, Dir, FileUtils, E/S
│   ├── 06_json.rb         #   JSON: generate, parse, pretty_generate, repositorios
│   ├── 07_dates.rb        #   Fechas: Time, Date, strftime, cálculos
│   └── 08_regex.rb        #   Expresiones regulares: match, scan, gsub, grupos
│
├── Gemfile                # Dependencias del proyecto
├── Gemfile.lock
├── .ruby-version          # Versión de Ruby del proyecto
└── .gitignore
```

## Ruta de aprendizaje recomendada

| Nivel | Módulo | Temas |
|---|---|---|
| **Principiante** | `01_beginner/01` a `01_beginner/08` | Sintaxis, tipos, control de flujo, métodos |
| **Colecciones** | `02_collections/01` a `02_collections/06` | Arrays, hashes, symbols, bloques, Enumerable |
| **POO** | `03_oop/01` a `03_oop/07` | Clases, atributos, encapsulación, herencia, módulos, composición |
| **Intermedio** | `04_intermediate/01` a `04_intermediate/08` | Procs, lambdas, splat, excepciones, archivos, JSON, fechas, regex |

## Convenciones del proyecto

- `# frozen_string_literal: true` al inicio de cada archivo
- Encabezado con nombre de archivo, tema y nivel de dificultad
- Código comentado en español, explicando concepto antes del ejemplo
- Ejemplos prácticos al final de cada archivo
- Números de archivo para orden de aprendizaje

## Desarrollo

Para contribuir o trabajar localmente:

```bash
bundle install
bundle exec rubocop   # Si instalaste las gems de desarrollo
```

## Licencia

MIT
