# Capítulo 2. Modelos de datos y lenguajes de consulta

_Los límites de mi lengua significan los límites de mi mundo._

Ludwig Wittgenstein, Tractatus Logico-Philosophicus (1922)

![Chapter2 banner](../images/chapter2/chapter-2.png)

Los modelos de datos son quizás la parte más importante del desarrollo de software, porque tienen un efecto muy profundo: no sólo en cómo se escribe el software, sino también en cómo pensamos sobre el problema que estamos resolviendo.

La mayoría de las aplicaciones se construyen superponiendo un modelo de datos sobre otro. Para cada capa, la pregunta clave es: ¿cómo se representa en términos de la capa inmediatamente inferior? Por ejemplo:

1. Como desarrollador de aplicaciones, observas el mundo real (en el que hay personas, organizaciones, bienes, acciones, flujos de dinero, sensores, etc.) y lo modelas en términos de objetos o estructuras de datos, y API que manipulan esas estructuras de datos. Esas estructuras suelen ser específicas de tu aplicación.
2. Cuando quieres almacenar esas estructuras de datos, las expresas en términos de un modelo de datos de propósito general, como documentos JSON o XML, tablas en una base de datos relacional o un modelo de grafos.
3. Los ingenieros que construyeron tu software de base de datos decidieron una forma de representar esos datos JSON/XML/relacionales/gráficos en términos de bytes en la memoria, en el disco o en una red. La representación puede permitir que los datos se consulten, busquen, manipulen y procesen de diversas formas.
4. En niveles aún más bajos, los ingenieros de hardware han descubierto cómo representar bytes en términos de corrientes eléctricas, pulsos de luz, campos magnéticos y más.

En una aplicación compleja puede haber más niveles intermedios, como API construidas sobre API, pero la idea básica sigue siendo la misma: cada capa oculta la complejidad de las capas inferiores proporcionando un modelo de datos limpio. Estas abstracciones permiten que distintos grupos de personas -por ejemplo, los ingenieros del proveedor de la base de datos y los desarrolladores de aplicaciones que utilizan su base de datos- trabajen juntos de forma eficaz.

Hay muchos tipos diferentes de modelos de datos, y cada modelo de datos incorpora suposiciones sobre cómo se va a utilizar. Algunos tipos de uso son fáciles y otros no; algunas operaciones son rápidas y otras funcionan mal; algunas transformaciones de datos resultan naturales y otras incómodas.

Puede costar mucho esfuerzo dominar un solo modelo de datos (piensa en cuántos libros hay sobre modelado relacional de datos). Construir software ya es bastante difícil, incluso cuando se trabaja con un solo modelo de datos y sin preocuparse de su funcionamiento interno. Pero como el modelo de datos tiene un efecto tan profundo sobre lo que puede y no puede hacer el software que tiene encima, es importante elegir uno que sea apropiado para la aplicación.

En este capítulo examinaremos una serie de modelos de datos de uso general para el almacenamiento y la consulta de datos (punto 2 de la lista anterior). En concreto, compararemos el modelo relacional, el modelo documental y algunos modelos de datos basados en grafos. También estudiaremos varios lenguajes de consulta y compararemos sus casos de uso. En el Capítulo 3 analizaremos cómo funcionan los motores de almacenamiento; es decir, cómo se implementan realmente estos modelos de datos (punto 3 de la lista).

## Modelo relacional frente a modelo documental

El modelo de datos más conocido hoy en día es probablemente el de SQL, basado en el modelo relacional propuesto por Edgar Codd en 1970 [1]: los datos se organizan en relaciones (llamadas tablas en SQL), donde cada relación es una colección desordenada de tuplas(filas en SQL).

El modelo relacional era una propuesta teórica, y mucha gente dudaba entonces de que pudiera aplicarse con eficacia. Sin embargo, a mediados de la década de 1980, los sistemas de gestión de bases de datos relacionales (RDBMS) y SQL se habían convertido en las herramientas elegidas por la mayoría de las personas que necesitaban almacenar y consultar datos con algún tipo de estructura regular. El dominio de las bases de datos relacionales ha durado unos 25-30 años, una eternidad en la historia de la informática.

Las raíces de las bases de datos relacionales se encuentran en el procesamiento de datos empresariales, que se realizaba en ordenadores centrales en las décadas de 1960 y 1970. Los casos de uso parecen mundanos desde la perspectiva actual: normalmente procesamiento de transacciones (introducción de ventas o transacciones bancarias, reservas aéreas, mantenimiento de existencias en almacenes) y procesamiento por lotes (facturación de clientes, nóminas, informes).

Otras bases de datos de la época obligaban a los desarrolladores de aplicaciones a pensar mucho en la representación interna de los datos en la base de datos. El objetivo del modelo relacional era ocultar ese detalle de implementación tras una interfaz más limpia.

A lo largo de los años, ha habido muchos enfoques competidores para el almacenamiento y la consulta de datos. En los años 70 y principios de los 80, el modelo de red y el modelo jerárquico eran las principales alternativas, pero el modelo relacional llegó a dominarlas. Las bases de datos de objetos aparecieron y desaparecieron de nuevo a finales de los 80 y principios de los 90. Las bases de datos XML aparecieron a principios de la década de 2000, pero sólo han visto una adopción de nicho. Cada competidor del modelo relacional generó mucho revuelo en su momento, pero nunca perduró [2].

A medida que los ordenadores se hicieron mucho más potentes y se conectaron en red, empezaron a utilizarse para fines cada vez más diversos. Y, sorprendentemente, las bases de datos relacionales resultaron generalizarse muy bien, más allá de su ámbito original de procesamiento de datos empresariales, a una amplia variedad de casos de uso. Gran parte de lo que ves hoy en la web sigue funcionando con bases de datos relacionales, ya sean publicaciones en línea, debates, redes sociales, comercio electrónico, juegos, aplicaciones de productividad de software como servicio o muchas otras cosas.

### El nacimiento de NoSQL

Ahora, en la década de 2010, NoSQL es el último intento de derrocar el dominio del modelo relacional. El nombre "NoSQL" es desafortunado, ya que en realidad no se refiere a ninguna tecnología en particular: originalmente se pensó simplemente como un hashtag pegadizo de Twitter para una reunión sobre bases de datos de código abierto, distribuidas y no relacionales en 2009 [3]. Sin embargo, el término tocó una fibra sensible y se extendió rápidamente por la comunidad de startups web y más allá. Una serie de interesantes sistemas de bases de datos se asocian ahora con el hashtag #NoSQL, y se ha reinterpretado retroactivamente como No Sólo SQL[4].

Hay varias fuerzas impulsoras detrás de la adopción de las bases de datos NoSQL, entre ellas:

- Necesidad de una escalabilidad mayor que la que pueden alcanzar fácilmente las bases de datos relacionales, incluidos conjuntos de datos muy grandes o un rendimiento de escritura muy elevado.
- Una preferencia generalizada por el software libre y de código abierto frente a los productos de bases de datos comerciales
- Operaciones de consulta especializadas que no están bien soportadas por el modelo relacional
- Frustración con la restrictividad de los esquemas relacionales y deseo de un modelo de datos más dinámico y expresivo [5]

Diferentes aplicaciones tienen diferentes requisitos, y la mejor elección de tecnología para un caso de uso puede muy bien ser diferente de la mejor elección para otro caso de uso. Por tanto, parece probable que en un futuro previsible se sigan utilizando bases de datos relacionales junto con una amplia variedad de almacenes de datos no relacionales, una idea que a veces se denomina persistencia políglota[3].

### El desajuste objeto-relacional

Hoy en día, la mayoría del desarrollo de aplicaciones se realiza en lenguajes de programación orientados a objetos, lo que conduce a una crítica común del modelo de datos SQL: si los datos se almacenan en tablas relacionales, se requiere una incómoda capa de traducción entre los objetos del código de la aplicación y el modelo de base de datos de tablas, filas y columnas. La desconexión entre los modelos se denomina a veces desajuste de impedancia.i

Los marcos de mapeo objeto-relacional (ORM) como ActiveRecord e Hibernate reducen la cantidad de código repetitivo necesario para esta capa de traducción, pero no pueden ocultar completamente las diferencias entre los dos modelos.

Por ejemplo, la Figura 2-1 ilustra cómo podría expresarse un currículum (un perfil de LinkedIn) en un esquema relacional. El perfil en su conjunto puede identificarse mediante un identificador único, `user_id`. Los campos como `first_name` y `last_name` aparecen exactamente una vez por usuario, por lo que pueden modelarse como columnas de la tabla `users`. Sin embargo, la mayoría de las personas han tenido más de un trabajo en su carrera (cargos), y las personas pueden tener un número variable de periodos de educación y cualquier número de datos de contacto. Existe una relación de uno a muchos entre el usuario y estos elementos, que puede representarse de varias formas:

- En el modelo SQL tradicional (anterior a SQL:1999), la representación normalizada más habitual consiste en poner los cargos, la formación y la información de contacto en tablas separadas, con una referencia de clave externa a la tabla `users`, como en la Figura 2-1.
- Versiones posteriores del estándar SQL añadieron soporte para tipos de datos estructurados y datos XML; esto permitió almacenar datos multivaluados en una sola fila, con soporte para consultas e indexación dentro de esos documentos. Estas características están soportadas en diversos grados por Oracle, IBM DB2, MS SQL Server y PostgreSQL [6,7]. Varias bases de datos, como IBM DB2, MySQL y PostgreSQL, también soportan un tipo de datos JSON [8].
- Una tercera opción es codificar los empleos, la formación y la información de contacto como un documento JSON o XML, almacenarlo en una columna de texto de la base de datos y dejar que la aplicación interprete su estructura y contenido. En esta configuración, normalmente no puedes utilizar la base de datos para consultar los valores dentro de esa columna codificada.

![Image example 2-1](../images/chapter2/image-2-1.png)

Figura 2-1. Representación de un perfil de LinkedIn mediante un esquema relacional. Foto de Bill Gates cortesía de Wikimedia Commons, Ricardo Stuckert, Agencia Brasil.

Para una estructura de datos como un currículum, que en su mayor parte es un documento autocontenido, una representación JSON puede ser bastante apropiada: véase el Ejemplo 2-1. JSON tiene el atractivo de ser mucho más sencillo que XML. Las bases de datos orientadas a documentos como MongoDB [9], RethinkDB [10], CouchDB [11] y Espresso [12] admiten este modelo de datos.

#### Ejemplo 2-1. Representar un perfil de LinkedIn como un documento JSON

![Example code 2-1-1](../images/chapter2/example-2-1-1.png)
![Example code 2-1-2](../images/chapter2/example-2-1-2.png)

Algunos desarrolladores consideran que el modelo JSON reduce el desajuste de impedancias entre el código de la aplicación y la capa de almacenamiento. Sin embargo, como veremos en el Capítulo 4, también hay problemas con JSON como formato de codificación de datos. La falta de un esquema se cita a menudo como una ventaja; hablaremos de ello en "Flexibilidad del esquema en el modelo de documento".

La representación JSON tiene mejor localidad que el esquema mulatabla dela Figura 2-1. Si quieres obtener un perfil en el ejemplo relacional, tienes que realizar varias consultas (consultar cada tabla en user_id) o realizar una complicada unión multidireccional entre la tabla users y sus tablas subordinadas. En la representación JSON, toda la información relevante está en un solo lugar, y basta con una consulta.

Las relaciones de uno a muchos desde el perfil del usuario hasta sus cargos, historial educativo e información de contacto implican una estructura de árbol en los datos, y la representación JSON hace explícita esta estructura de árbol (ver Figura 2-2).

![Image example 2-2](../images/chapter2/image-2-2.png)

Figura 2-2. Relaciones uno a muchos formando una estructura de árbol.

### Relaciones Muchos-a-Uno y Muchos-a-Muchos

En el Ejemplo 2-1 de la sección anterior, `region_id` y `industry_id` se dan como ID, no como cadenas de texto plano `"Greater Seattle Area"` y `"Philanthropy"`. ¿Por qué?

Si la interfaz de usuario tiene campos de texto libre para introducir la región y la industria, tiene sentido almacenarlos como cadenas de texto sin formato. Pero tiene ventajas disponer de listas normalizadas de regiones geográficas e industrias, y dejar que los usuarios elijan de una lista desplegable o de un autocompletador:

- Estilo y ortografía coherentes en todos los perfiles
- Evitar la ambigüedad (por ejemplo, si hay varias ciudades con el mismo nombre)
- Facilidad de actualización: el nombre se almacena en un solo lugar, por lo que es fácil actualizarlo de forma generalizada si alguna vez hay que cambiarlo (por ejemplo, el cambio de nombre de una ciudad debido a acontecimientos políticos).
- Apoyo a la localización: cuando el sitio se traduce a otros idiomas, las listas estandarizadas pueden localizarse, de modo que la región y la industria puedan mostrarse en el idioma del espectador.
- Mejor búsqueda: por ejemplo, una búsqueda de filántropos en el estado de Washington puede coincidir con este perfil, porque la lista de regiones puede codificar el hecho de que Seattle está en Washington (lo que no se desprende de la cadena `"Greater Seattle Area"`).

Almacenar un ID o una cadena de texto es una cuestión de duplicación. Cuando utilizas un ID, la información con significado para los humanos (como la palabra Filantropía) se almacena en un solo lugar, y todo lo que hace referencia a ella utiliza un ID (que sólo tiene significado dentro de la base de datos). Cuando almacenas el texto directamente, estás duplicando la información con significado para los humanos en cada registro que la utiliza.

La ventaja de utilizar un ID es que, como no tiene significado para los humanos, nunca necesita cambiar: el ID puede seguir siendo el mismo, aunque cambie la información que identifica. Cualquier cosa que tenga significado para los humanos puede tener que cambiar en algún momento en el futuro, y si esa información está duplicada, habrá que actualizar todas las copias redundantes. Esto conlleva gastos de escritura y el riesgo de incoherencias (cuando algunas copias de la información se actualizan, pero otras no). Eliminar esa duplicación es la idea clave de la normalización en las bases de datos.ii

> **Nota**
> A los administradores y desarrolladores de bases de datos les encanta discutir sobre la normalización y la desnormalización, pero por ahora suspenderemos el juicio. En la Parte III de este libro volveremos sobre este tema y exploraremos formas sistemáticas de tratar el almacenamiento en caché, la desnormalización y los datos derivados.

Por desgracia, normalizar estos datos requiere relaciones de muchos a uno (muchas personas viven en una región concreta, muchas personas trabajan en un sector concreto), que no encajan bien en el modelo de documento. En las bases de datos relacionales, es normal referirse a filas de otras tablas por ID, porque las uniones son fáciles. En las bases de datos de documentos, las uniones no son necesarias para las estructuras de árbol de uno a muchos, y el soporte para las uniones suele ser débil.iii

Si la propia base de datos no admite uniones, tendrás que emular una unión en el código de la aplicación haciendo varias consultas a la base de datos. (En este caso, las listas de regiones e industrias son probablemente lo suficientemente pequeñas y cambian con lentitud como para que la aplicación pueda simplemente mantenerlas en memoria. No obstante, el trabajo de realizar la unión se desplaza de la base de datos al código de la aplicación).

Además, aunque la versión inicial de una aplicación se ajuste bien a un modelo de documento sin uniones, los datos tienen tendencia a interconectarse más a medida que se añaden funciones a las aplicaciones. Por ejemplo, considera algunos cambios que podríamos hacer en el ejemplo del currículum:

_Organizaciones y escuelas como entidades_

En la descripción anterior, `organization` (la empresa donde trabajó el usuario) y `school_name`(dónde estudió) son sólo cadenas. ¿Quizás deberían ser referencias a entidades?Entonces, cada organización, escuela o universidad podría tener su propia página web (con logotipo, noticias, etc.); cada currículum podría enlazar con las organizaciones y escuelas que menciona, e incluir sus logotipos y otra información (véase la Figura 2-3 para ver un ejemplo de LinkedIn).

_Recomendaciones_

Supongamos que quieres añadir una nueva función: un usuario puede escribir una recomendación para otro usuario. La recomendación se muestra en el currículum del usuario recomendado, junto con el nombre y la foto del usuario que hace la recomendación. Si el recomendador actualiza su foto, las recomendaciones que haya escrito deberán reflejar la nueva foto. Por lo tanto, la recomendación debe tener una referencia al perfil del autor.

![Image example 2-3](../images/chapter2/image-2-3.png)

Figura 2-3. El nombre de la empresa no es sólo una cadena, sino un enlace a una entidad de la empresa. Captura de pantalla de linkedin.com.

La Figura 2-4 ilustra cómo estas nuevas funciones requieren relaciones de muchos a muchos. Los datos de cada rectángulo de puntos pueden agruparse en un documento, pero las referencias a organizaciones, escuelas y otros usuarios deben representarse como referencias, y requieren uniones cuando se consultan.

![Image example 2-4](../images/chapter2/image-2-4.png)

Figura 2-4. Ampliación de currículos con relaciones de muchos a muchos.

### ¿Están repitiendo la historia las bases de datos de documentos?

Aunque las relaciones y uniones de muchos a muchos se utilizan habitualmente en las bases de datos relacionales, las bases de datos documentales y NoSQL reabrieron el debate sobre la mejor forma de representar dichas relaciones en una base de datos. Este debate es mucho más antiguo que NoSQL; de hecho, se remonta a los primeros sistemas informáticos de bases de datos.

La base de datos más popular para el procesamiento de datos empresariales en la década de 1970 fue el Sistema de Gestión de la Información (IMS) de IBM, desarrollado originalmente para el mantenimiento de existencias en el programa espacial Apolo y lanzado comercialmente por primera vez en 1968 [13]. Todavía se utiliza y se mantiene en la actualidad, ejecutándose en OS/390 en mainframes IBM [14].

El diseño de IMS utilizaba un modelo de datos bastante simple llamado modelo jerárquico, que tiene algunas similitudes notables con el modelo JSON utilizado por las bases de datos de documentos [2]. Representaba todos los datos como un árbol de registros anidados dentro de registros, muy parecido a la estructura JSON de la Figura 2-2.

Al igual que las bases de datos de documentos, IMS funcionaba bien para las relaciones de uno a muchos, pero dificultaba las relaciones de muchos a muchos, y no admitía las uniones. Los desarrolladores tenían que decidir si duplicar (desnormalizar) los datos o resolver manualmente las referencias de un registro a otro. Estos problemas de los años 60 y 70 eran muy parecidos a los que los desarrolladores se encuentran hoy con las bases de datos de documentos [15].

Se propusieron varias soluciones para resolver las limitaciones del modelo jerárquico. Las dos más destacadas fueron el modelo relacional (que se convirtió en SQL, y se apoderó del mundo) y el modelo de red (que al principio tuvo muchos seguidores, pero que con el tiempo se desvaneció en la oscuridad). El "gran debate" entre estos dos bandos duró gran parte de la década de 1970 [2].

Dado que el problema que resolvían los dos modelos sigue siendo tan relevante hoy en día, merece la pena volver brevemente sobre este debate a la luz de la actualidad.

#### El modelo de red

El modelo de red fue estandarizado por un comité denominado Conferencia sobre Lenguajes de Sistemas de Datos (CODASYL) e implementado por varios proveedores de bases de datos diferentes; también se conoce comomodelo CODASYL [16].

El modelo CODASYL era una generalización del modelo jerárquico. En la estructura de árbol del modelo jerárquico, cada registro tiene exactamente un padre; en el modelo de red, un registro puede tener varios padres. Por ejemplo, podría haber un registro para la región `"Greater Seattle Area"`, y cada usuario que viviera en esa región podría estar vinculado a él. Esto permitía modelar relaciones de muchos a uno y de muchos a muchos.

Los enlaces entre registros en el modelo de red no eran claves externas, sino más bien punteros en un lenguaje de programación (aunque seguían almacenándose en disco). La única forma de acceder a un registro era seguir una ruta desde un registro raíz a lo largo de estas cadenas de enlaces. Esto se llamaba ruta de acceso.

En el caso más sencillo, una ruta de acceso podría ser como el recorrido de una lista enlazada: empieza en la cabeza de la lista, y mira un registro cada vez hasta que encuentres el que quieres. Pero en un mundo de relaciones de muchos a muchos, varios caminos diferentes pueden llevar al mismo registro, y un programador que trabajara con el modelo de red tenía que llevar la cuenta de estos diferentes caminos de acceso en su cabeza.

Una consulta en CODASYL se realizaba moviendo un cursor por la base de datos iterando sobre listas de registros y siguiendo rutas de acceso. Si un registro tenía varios padres (es decir, varios punteros entrantes de otros registros), el código de la aplicación tenía que hacer un seguimiento de las distintas relaciones. Incluso los miembros del comité CODASYL admitieron que esto era como navegar por un espacio de datosde n dimensiones[17].

Aunque la selección manual de rutas de acceso permitía aprovechar al máximo las limitadísimas capacidades de hardware de los años 70 (como las unidades de cinta, cuyas búsquedas son extremadamente lentas), el problema era que hacían que el código de consulta y actualización de la base de datos fuera complicado e inflexible. Tanto con el modelo jerárquico como con el de red, si no tenías una ruta de acceso a los datos que querías, te encontrabas en una situación difícil. Podías cambiar las rutas de acceso, pero entonces tenías que revisar un montón de código de consulta de la base de datos escrito a mano y reescribirlo para manejar las nuevas rutas de acceso. Era difícil hacer cambios en el modelo de datos de una aplicación.

#### El modelo relacional

Lo que hizo el modelo relacional, por el contrario, fue poner todos los datos al descubierto: una relación (tabla) es simplemente una colección de tuplas (filas), y ya está. No hay estructuras anidadas laberínticas, ni complicadas rutas de acceso que seguir si quieres consultar los datos. Puedes leer cualquiera o todas las filas de una tabla, seleccionando las que cumplan una condición arbitraria. Puedes leer una fila concreta designando algunas columnas como clave y haciendo coincidencias con ellas. Puedes insertar una nueva fila en cualquier tabla sin preocuparte de las relaciones de clave foránea hacia y desde otras tablas.iv

En una base de datos relacional, el optimizador de consultas decide automáticamente qué partes de la consulta ejecutar y en qué orden, y qué índices utilizar. Esas elecciones son efectivamente la "ruta de acceso", pero la gran diferencia es que las hace automáticamente el optimizador de consultas, no el desarrollador de la aplicación, por lo que rara vez tenemos que pensar en ellas.

Si quieres consultar tus datos de nuevas formas, sólo tienes que declarar un nuevo índice, y las consultas utilizarán automáticamente los índices que sean más apropiados. No necesitas cambiar tus consultas para aprovechar un nuevo índice. (Véase también "Lenguajes de consulta de datos".) Así, el modelo relacional facilitó mucho la incorporación de nuevas funciones a las aplicaciones.

Los optimizadores de consultas para bases de datos relacionales son bestias complicadas, y han consumido muchos años de esfuerzos de investigación y desarrollo [18]. Pero una idea clave del modelo relacional era ésta: sólo tienes que crear un optimizador de consultas una vez, y luego todas las aplicaciones que utilicen la base de datos podrán beneficiarse de él. Si no tienes un optimizador de consultas, es más fácil codificar a mano las rutas de acceso para una consulta concreta que escribir un optimizador de propósito general, pero la solución de propósito general gana a la larga.

#### Comparación con bases de datos de documentos

Las bases de datos de documentos volvieron al modelo jerárquico en un aspecto: el almacenamiento de registros anidados (relaciones de uno a muchos, como `positions`, `education`, y `contact_info` en la Figura 2-1) dentro de su registro padre, en lugar de en una tabla separada.

Sin embargo, cuando se trata de representar relaciones muchos-a-uno y muchos-a-muchos, las bases de datos relacionales y documentales no son fundamentalmente diferentes: en ambos casos, se hace referencia al elemento relacionado mediante un identificador único, que se denomina clave externa en el modelo relacional y referencia al documento en el modelo documental [9]. Ese identificador se resuelve en tiempo de lectura mediante un join o consultas de seguimiento. Hasta la fecha, las bases de datos de documentos no han seguido el camino de CODASYL.

### Bases de datos relacionales frente a bases de datos documentales en la actualidad

Hay muchas diferencias a tener en cuenta al comparar las bases de datos relacionales con las bases de datos documentales, incluidas sus propiedades de tolerancia a fallos (véase el Capítulo 5) y el manejo de la concurrencia (véaseel Capítulo 7). En este capítulo, nos centraremos únicamente en las diferencias en el modelo de datos.

Los principales argumentos a favor del modelo de datos de documentos son la flexibilidad del esquema, el mejor rendimiento debido a la localización y que, para algunas aplicaciones, está más cerca de las estructuras de datos utilizadas por la aplicación. El modelo relacional contrarresta proporcionando un mejor soporte para las uniones y las relaciones muchos-a-uno y muchos-a-muchos.

#### ¿Qué modelo de datos conduce a un código de aplicación más sencillo?

Si los datos de tu aplicación tienen una estructura similar a la de un documento (es decir, un árbol de relaciones uno a muchos, en el que normalmente todo el árbol se carga a la vez), probablemente sea buena idea utilizar un modelo de documento. La técnica relacional de trituración -dividir una estructura similar a un documento en varias tablas (como, `education`, y `contact_info` en la Figura 2-1)- puede dar lugar a esquemas engorrosos y a un código de aplicación innecesariamente complicado.

El modelo documental tiene limitaciones: por ejemplo, no puedes referirte directamente a un elemento anidado dentro de un documento, sino que tienes que decir algo como "el segundo elemento de la lista de posiciones para el usuario 251" (muy parecido a una ruta de acceso en el modelo jerárquico). Sin embargo, mientras los documentos no estén demasiado anidados, esto no suele ser un problema.

La escasa compatibilidad con las uniones en las bases de datos de documentos puede o no ser un problema, dependiendo de la aplicación. Por ejemplo, es posible que las relaciones de muchos a muchos nunca sean necesarias en una aplicación analítica que utilice una base de datos de documentos para registrar qué acontecimientos ocurrieron y en qué momento [19].

Sin embargo, si tu aplicación utiliza relaciones de muchos a muchos, el modelo de documento resulta menos atractivo. Es posible reducir la necesidad de uniones desnormalizando, pero entonces el código de la aplicación tiene que hacer un trabajo adicional para mantener la coherencia de los datos desnormalizados. Las uniones pueden emularse en el código de la aplicación haciendo múltiples peticiones a la base de datos, pero eso también traslada complejidad a la aplicación y suele ser más lento que una unión realizada por código especializado dentro de la base de datos. En estos casos, utilizar un modelo de documento puede dar lugar a un código de aplicación significativamente más complejo y a un peor rendimiento [15].

No es posible decir en general qué modelo de datos conduce a un código de aplicación más sencillo; depende del tipo de relaciones que existan entre los elementos de datos. Para datos muy interconectados, el modelo de documento es incómodo, el modelo relacional es aceptable, y los modelos de grafos (véase"Modelos de datos similares a grafos") son los más naturales.

#### Flexibilidad del esquema en el modelo de documento

La mayoría de las bases de datos de documentos, y el soporte JSON de las bases de datos relacionales, no aplican ningún esquema a los datos de los documentos. El soporte XML en las bases de datos relacionales suele venir con una validación opcional del esquema. Sin esquema significa que se pueden añadir claves y valores arbitrarios a un documento, y que al leerlo, los clientes no tienen garantías sobre qué campos pueden contener los documentos.

Las bases de datos de documentos a veces se denominan sin esquema, pero eso es engañoso, ya que el código que lee los datos suele asumir algún tipo de estructura, es decir, hay un esquema implícito, pero la base de datos no lo impone [20]. Un término más preciso es esquema-en-lectura (la estructura de los datos es implícita, y sólo se interpreta cuando se leen los datos), en contraste conesquema-en-escritura (el enfoque tradicional de las bases de datos relacionales, donde el esquema es explícito y la base de datos se asegura de que todos los datos escritos se ajustan a él) [21].

El esquema en lectura es similar a la comprobación de tipos dinámica (en tiempo de ejecución) en los lenguajes de programación, mientras que el esquema en escritura es similar a la comprobación de tipos estática (en tiempo de compilación). Al igual que los defensores de la comprobación de tipos estática y dinámica mantienen grandes debates sobre sus méritos relativos [22], la aplicación de esquemas en bases de datos es un tema polémico, y en general no hay una respuesta correcta o incorrecta.

La diferencia entre los enfoques es especialmente notable en situaciones en las que una aplicación quiere cambiar el formato de sus datos. Por ejemplo, supongamos que actualmente almacenas el nombre completo de cada usuario en un campo, y en su lugar quieres almacenar el nombre y los apellidos por separado [23]. En una base de datos de documentos, sólo tendrías que empezar a escribir nuevos documentos con los nuevos campos y tener código en la aplicación que se encargue del caso cuando se lean documentos antiguos. Por ejemplo:

![Example code 2-2-1](../images/chapter2/example-2-2-1.png)

Por otra parte, en un esquema de base de datos "tipado estáticamente", normalmente realizarías una migración del tipo

![Example code 2-3-1](../images/chapter2/example-2-3-1.png)

Los cambios de esquema tienen la mala reputación de ser lentos y requerir tiempo de inactividad. Esta reputación no es del todo merecida: la mayoría de los sistemas de bases de datos relacionales ejecutan la sentencia `ALTER TABLE` en unos pocos milisegundos. MySQL es una excepción notable: copia toda la tabla en `ALTER TABLE`, lo que puede suponer minutos o incluso horas de inactividad cuando se modifica una tabla grande, aunque existen varias herramientas para evitar esta limitación [24,25,26].

Ejecutar la sentencia `UPDATE` en una tabla grande probablemente será lento en cualquier base de datos, ya que hay que reescribir cada fila. Si eso no es aceptable, la aplicación puede dejar `first_name` en su valor por defecto de `NULL` y rellenarlo en tiempo de lectura, como haría con una base de datos de documentos.

El enfoque de esquema en lectura es ventajoso si los elementos de la colección no tienen todos la misma estructura por alguna razón (es decir, los datos son heterogéneos), por ejemplo, porque:

- Hay muchos tipos diferentes de objetos, y no es factible poner cada tipo de objeto en su propia tabla.
- La estructura de los datos está determinada por sistemas externos sobre los que no tienes control y que pueden cambiar en cualquier momento.

En situaciones como éstas, un esquema puede perjudicar más que ayudar, y los documentos sin esquema pueden ser un modelo de datos mucho más natural. Pero en los casos en que se espera que todos los registros tengan la misma estructura, los esquemas son un mecanismo útil para documentar y hacer cumplir esa estructura. Hablaremos de los esquemas y de la evolución de los esquemas con más detalle en el Capítulo 4.

#### Localidad de datos para consultas

Un documento suele almacenarse como una única cadena continua, codificada como JSON, XML o una variante binaria de los mismos (como BSON de MongoDB). Si tu aplicación necesita acceder a menudo a todo el documento (por ejemplo, para representarlo en una página web), esta localidad de almacenamiento supone una ventaja de rendimiento. Si los datos están divididos en varias tablas, como en la Figura 2-1, se necesitan varias búsquedas en el índice para recuperarlos todos, lo que puede requerir más búsquedas en disco y llevar más tiempo.

La ventaja de la localidad sólo se aplica si necesitas grandes partes del documento al mismo tiempo. Normalmente, la base de datos tiene que cargar todo el documento, aunque sólo accedas a una pequeña parte, lo que puede ser un derroche en documentos grandes. En las actualizaciones de un documento, suele ser necesario reescribir todo el documento; sólo las modificaciones que no cambian el tamaño codificado de un documento pueden realizarse fácilmente en su lugar [19]. Por estas razones, en general se recomienda mantener los documentos bastante pequeños y evitar las escrituras que aumenten el tamaño de un documento [9]. Estas limitaciones de rendimiento reducen significativamente el conjunto de situaciones en las que las bases de datos de documentos son útiles.

Merece la pena señalar que la idea de agrupar datos relacionados por razones de localización no se limita al modelo de documento. Por ejemplo, la base de datos Spanner de Google ofrece las mismas propiedades de localidad en un modelo de datos relacional, al permitir que el esquema declare que las filas de una tabla deben estar intercaladas (anidadas) dentro de una tabla padre [27]. Oracle permite lo mismo, utilizando una característica llamada tablas de clúster de índices de múltiples tablas[28]. El concepto de familia de columnas en el modelo de datos Bigtable (utilizado en Cassandra y HBase) tiene un propósito similar de gestionar la localidad [29].

También veremos más sobre la localidad en el capítulo 3.

#### Convergencia de las bases de datos documentales y relacionales

La mayoría de los sistemas de bases de datos relacionales (salvo MySQL) son compatibles con XML desde mediados de la década de 2000. Esto incluye funciones para realizar modificaciones locales en documentos XML y la capacidad de indexar y consultar dentro de documentos XML, lo que permite a las aplicaciones utilizar modelos de datos muy similares a los que utilizarían al usar una base de datos de documentos.

PostgreSQL desde la versión 9.3 [8], MySQL desde la versión 5.7, e IBM DB2 desde la versión 10.5 [30] también tienen un nivel similar de soporte para documentos JSON. Dada la popularidad de JSON para las API web, es probable que otras bases de datos relacionales sigan sus pasos y añadan compatibilidad con JSON.

En cuanto a la base de datos de documentos, RethinkDB admite uniones de tipo relacional en su lenguaje de consulta, y algunos controladores de MongoDB resuelven automáticamente las referencias de los documentos (realizando de hecho una unión en el lado del cliente, aunque es probable que sea más lenta que una unión realizada en la base de datos, ya que requiere viajes de ida y vuelta adicionales por la red y está menos optimizada).

Parece que las bases de datos relacionales y documentales se están pareciendo más con el tiempo, y eso es bueno: los modelos de datos se complementan.v Si una base de datos es capaz de manejar datos de tipo documental y también realizar consultas relacionales sobre ellos, las aplicaciones pueden utilizar la combinación de características que mejor se adapte a sus necesidades.

Un híbrido de los modelos relacional y documental es un buen camino para las bases de datos en el futuro.

## Lenguajes de consulta de datos

Cuando se introdujo el modelo relacional, se incluyó una nueva forma de consultar los datos: SQL es un lenguaje de consulta declarativo, mientras que IMS y CODASYL consultaban la base de datos utilizando código imperativo ¿Qué significa esto?
Muchos lenguajes de programación de uso común son imperativos. Por ejemplo, si tienes una lista de especies animales, podrías escribir algo así para devolver sólo los tiburones de la lista:

![Example code 2-4-1](../images/chapter2/example-2-4-1.png)

En el álgebra relacional, escribirías en su lugar:

_tiburones = σfamilia= "Tiburones" (animales)_

donde σ (la letra griega sigma) es el operador de selección, que devuelve sólo los animales que cumplen la condición familia = "Tiburones".
Cuando se definió SQL, siguió bastante de cerca la estructura del álgebra relacional:

![Example code 2-5-1](../images/chapter2/example-2-5-1.png)

Un lenguaje imperativo indica al ordenador que realice ciertas operaciones en un orden determinado. Puedes imaginarte recorriendo el código línea a línea, evaluando condiciones, actualizando variables y decidiendo si dar otra vuelta al bucle.

En un lenguaje de consulta declarativo, como SQL o el álgebra relacional, sólo especificas el patrón de los datos que deseas -qué condiciones deben cumplir los resultados y cómo quieres que se transformen los datos (por ejemplo, ordenados, agrupados y agregados)-, pero no cómo lograr ese objetivo. Corresponde al optimizador de consultas del sistema de base de datos decidir qué índices y qué métodos de unión utilizar, y en qué orden ejecutar las distintas partes de la consulta.

Un lenguaje de consulta declarativo es atractivo porque suele ser más conciso y fácil de trabajar que una API imperativa. Pero lo más importante es que también oculta los detalles de implementación del motor de la base de datos, lo que hace posible que el sistema de base de datos introduzca mejoras de rendimiento sin necesidad de realizar cambios en las consultas.

Por ejemplo, en el código imperativo mostrado al principio de esta sección, la lista de animales aparece en un orden determinado. Si la base de datos quiere recuperar espacio de disco no utilizado entre bastidores, puede que tenga que mover los registros, cambiando el orden en que aparecen los animales. ¿Puede hacerlo la base de datos de forma segura, sin romper las consultas?

El ejemplo SQL no garantiza ningún orden concreto, por lo que no le importa si el orden cambia. Pero si la consulta se escribe como código imperativo, la base de datos nunca puede estar segura de si el código se basa en el orden o no. El hecho de que SQL tenga una funcionalidad más limitada da a la base de datos mucho más margen para las optimizaciones automáticas.

Por último, los lenguajes declarativos suelen prestarse a la ejecución paralela. Hoy en día, las CPU se hacen más rápidas añadiendo más núcleos, no funcionando a velocidades de reloj significativamente más altas que antes [31]. El código imperativo es muy difícil de paralelizar en múltiples núcleos y múltiples máquinas, porque especifica instrucciones que deben ejecutarse en un orden concreto. Los lenguajes declarativos tienen más posibilidades de ser más rápidos en la ejecución paralela porque sólo especifican el patrón de los resultados, no el algoritmo que se utiliza para determinar los resultados. La base de datos es libre de utilizar una implementación paralela del lenguaje de consulta, si procede [32].

### Consultas declarativas en la Web

Las ventajas de los lenguajes de consulta declarativos no se limitan sólo a las bases de datos. Para ilustrarlo, comparemos los enfoques declarativo e imperativo en un entorno completamente distinto: un navegador web.

Supongamos que tienes un sitio web sobre animales del océano. El usuario está viendo actualmente la página sobre tiburones, así que marcas el elemento de navegación "Tiburones" como seleccionado actualmente, de esta forma:

![Example code 2-6-1](../images/chapter2/example-2-6-1.png)

1. El elemento seleccionado se marca con la clase CSS "selected".

2. ` <p>Sharks</p>` es el título de la página seleccionada en ese momento.

Supongamos ahora que quieres que el título de la página seleccionada en ese momento tenga un fondo azul, de modo que quede resaltado visualmente. Esto es fácil, utilizando CSS:

![Example code 2-7-1](../images/chapter2/example-2-7-1.png)

Aquí el selector CSS `li.selected > p` declara el patrón de elementos a los que queremos aplicar el estilo azul: a saber, todos los elementos `<p>` cuyo padre directo sea un elemento `<li>` con una clase CSS de `selected`. El elemento `<p>Sharks</p>` del ejemplo coincide con este patrón, pero `<p>Whales</p>` no coincide porque su padre `<li>` carece de `class="selected"`.

Si utilizaras XSL en lugar de CSS, podrías hacer algo parecido:

![Example code 2-8-1](../images/chapter2/example-2-8-1.png)

Aquí, la expresión XPath `li[@class='selected']/p` es equivalente al selector CSS `li.selected > p` del ejemplo anterior. Lo que CSS y XSL tienen en común es que ambos son lenguajes declarativos para especificar el estilo de un documento.

Imagina cómo sería la vida si tuvieras que utilizar un enfoque imperativo. En JavaScript, utilizando el núcleo de la API del Modelo de Objetos del Documento (DOM), el resultado podría ser algo parecido a esto:

![Example code 2-9-1](../images/chapter2/example-2-9-1.png)
![Example code 2-9-2](../images/chapter2/example-2-9-2.png)

Este JavaScript establece imperativamente que el elemento `<p>Sharks</p>` tenga un fondo azul, pero el código es horrible. No sólo es mucho más largo y difícil de entender que los equivalentes CSS y XSL, sino que además tiene algunos problemas graves:

- Si se elimina la clase `selected` (por ejemplo, porque el usuario hace clic en una página diferente), el color azul no se eliminará, aunque se vuelva a ejecutar el código, y por tanto el elemento permanecerá resaltado hasta que se vuelva a cargar toda la página. Con CSS, el navegador detecta automáticamente cuándo deja de aplicarse la regla `li.selected > p` y elimina el fondo azul en cuanto se elimina la clase `selected`.
- Si quieres aprovechar una nueva API, como `document.getElementsByClassName("selected")` o incluso `document.evaluate()` -que puede mejorar el rendimiento-, tienes que reescribir el código. Por otra parte, los proveedores de navegadores pueden mejorar el rendimiento de CSS y XPath sin romper la compatibilidad.

En un navegador web, utilizar estilos CSS declarativos es mucho mejor que manipular estilos imperativamente en JavaScript. Del mismo modo, en las bases de datos, los lenguajes de consulta declarativos como SQL resultaron ser mucho mejores que las API de consulta imperativas.vi

### Consulta MapReduce

MapReduce es un modelo de programación para procesar grandes cantidades de datos en masa a través de muchas máquinas, popularizado por Google [33]. Algunos almacenes de datos NoSQL, como MongoDB y CouchDB, admiten una forma limitada de MapReduce como mecanismo para realizar consultas de sólo lectura en muchos documentos.

MapReduce en general se describe con más detalle en el Capítulo 10. Por ahora, sólo discutiremos brevemente el uso del modelo por parte de MongoDB.

MapReduce no es ni un lenguaje de consulta declarativo ni una API de consulta totalmente imperativa, sino algo intermedio: la lógica de la consulta se expresa con fragmentos de código, que el marco de procesamiento llama repetidamente. Se basa en las funciones `map` (también conocidas como `collect`) y `reduce` (también conocidas como `fold` o `inject`) que existen en muchos lenguajes de programación funcionales.

Por poner un ejemplo, imagina que eres biólogo marino y añades un registro de observación a tu base de datos cada vez que ves animales en el océano. Ahora quieres generar un informe que diga cuántos tiburones has avistado al mes.

En PostgreSQL podrías expresar esa consulta así:

![Example code 2-10-1](../images/chapter2/example-2-10-1.png)
![Example code 2-10-2](../images/chapter2/example-2-10-2.png)

1. La función `date_trunc('month', timestamp)` determina el mes del calendario que contiene `timestamp`, y devuelve otra marca de tiempo que representa el comienzo de ese mes. En otras palabras, redondea una marca de tiempo al mes más cercano.

Esta consulta primero filtra las observaciones para que sólo aparezcan las especies de la familia `Sharks`, luego agrupa las observaciones por el mes natural en que se produjeron y, por último, suma el número de animales vistos en todas las observaciones de ese mes.

Lo mismo puede expresarse con la función MapReduce de MongoDB de la siguiente manera:

![Example code 2-11-1](../images/chapter2/example-2-11-1.png)

1. El filtro para considerar sólo las especies de tiburones puede especificarse declarativamente (se trata de una extensión específica de MongoDB para MapReduce).

2. La función JavaScript `map` se llama una vez por cada documento que coincida con `query`, con `this` establecido en el objeto documento.

3. La función `map` emite una clave (una cadena formada por el año y el mes, como `"2013-12"` o `"2014-1"`) y un valor (el número de animales de esa observación).

4. Los pares clave-valor emitidos por `map` se agrupan por clave. Para todos los pares clave-valor con la misma clave (es decir, el mismo mes y año), se llama una vez a la función `reduce`.

5. La función `reduce` suma el número de animales de todas las observaciones de un mes concreto.

6. El resultado final se escribe en la colección `monthlySharkReport`.

Por ejemplo, supongamos que la colección `observations` contiene estos dos documentos:

![Example code 2-12-1](../images/chapter2/example-2-12-1.png)
![Example code 2-12-2](../images/chapter2/example-2-12-2.png)

La función `map` se llamaría una vez por cada documento, dando como resultado `emit("1995-12", 3)` y `emit("1995-12", 4)`. Posteriormente, se llamaría a la función `reduce` con `reduce("1995-12", [3, 4])`, devolviendo `7`.

Las funciones `map` y `reduce` están algo restringidas en cuanto a lo que pueden hacer. Deben ser funcionespuras, lo que significa que sólo utilizan los datos que se les pasan como entrada, no pueden realizar consultas adicionales a la base de datos y no deben tener efectos secundarios. Estas restricciones permiten a la base de datos ejecutar las funciones en cualquier lugar, en cualquier orden, y volver a ejecutarlas en caso de fallo. Sin embargo, no dejan de ser potentes: pueden analizar cadenas, llamar a funciones de biblioteca, realizar cálculos, etc.

MapReduce es un modelo de programación de nivel bastante bajo para la ejecución distribuida en un clúster de máquinas. Los lenguajes de consulta de alto nivel como SQL pueden implementarse como una cadena de operaciones MapReduce (ver Capítulo 10), pero también hay muchas implementaciones distribuidas de SQL que no utilizan MapReduce. Ten en cuenta que no hay nada en SQL que lo limite a ejecutarse en una sola máquina, y que MapReduce no tiene el monopolio de la ejecución distribuida de consultas.

Poder utilizar código JavaScript en medio de una consulta es una gran característica para las consultas avanzadas, pero no se limita a MapReduce: algunas bases de datos SQL también pueden ampliarse con funciones JavaScript [34].

Un problema de usabilidad de MapReduce es que tienes que escribir dos funciones JavaScript cuidadosamente coordinadas, lo que a menudo es más difícil que escribir una sola consulta. Además, un lenguaje de consulta declarativo ofrece más oportunidades para que un optimizador de consultas mejore el rendimiento de una consulta. Por estas razones, MongoDB 2.2 añadió soporte para un lenguaje de consulta declarativo denominado canal de agregación[9]. En este lenguaje, la misma consulta de recuento de tiburones tiene este aspecto

![Example code 2-13-1](../images/chapter2/example-2-13-1.png)

El lenguaje de canalización de agregación es similar en expresividad a un subconjunto de SQL, pero utiliza una sintaxis basada en JSON en lugar de la sintaxis de estilo frase en inglés de SQL; la diferencia es quizá una cuestión de gustos. La moraleja de la historia es que un sistema NoSQL puede encontrarse accidentalmente reinventando SQL, aunque sea disfrazado.

## Modelos de Datos Gráficos (Grafos)

Hemos visto antes que las relaciones de muchos a muchos son una característica distintiva importante entre los distintos modelos de datos. Si tu aplicación tiene principalmente relaciones de uno a muchos (datos estructurados en árbol) o no tiene relaciones entre registros, el modelo de documento es el adecuado.

Pero, ¿qué ocurre si las relaciones de muchos a muchos son muy comunes en tus datos? El modelo relacional puede manejar casos sencillos de relaciones muchos a muchos, pero a medida que las conexiones dentro de tus datos se hacen más complejas, resulta más natural empezar a modelar tus datos como un grafo.

Un grafo está formado por dos tipos de objetos: vértices (también llamados nodos o entidades) yperímetros (también llamados relaciones o arcos). Muchos tipos de datos pueden modelarse como un grafo. Algunos ejemplos típicos son:

_Gráficos sociales_

Los vértices son personas, y los perímetros indican qué personas se conocen entre sí.

_El gráfico web_

Los vértices son páginas web, y los perímetros indican enlaces HTML a otras páginas.

_Redes de carreteras o ferroviarias_

Los vértices son cruces, y los perímetros representan las carreteras o líneas de ferrocarril entre ellos.

Sobre estos grafos pueden operar algoritmos bien conocidos: por ejemplo, los sistemas de navegación de los coches buscan el camino más corto entre dos puntos de una red de carreteras, y el PageRank puede utilizarse sobre el grafo de la web para determinar la popularidad de una página web y, por tanto, su clasificación en los resultados de las búsquedas.
En los ejemplos que acabamos de dar, todos los vértices de un grafo representan el mismo tipo de cosa (personas, páginas web o cruces de carreteras, respectivamente). Sin embargo, los grafos no se limitan a datos tan homogéneos: un uso igualmente potente de los grafos es proporcionar una forma coherente de almacenar tipos de objetos completamente distintos en un único almacén de datos. Por ejemplo, Facebook mantiene un único grafo con muchos tipos diferentes de vértices y perímetros: los vértices representan personas, ubicaciones, eventos, registros y comentarios realizados por los usuarios; los perímetros indican qué personas son amigas entre sí, qué registro se produjo en qué ubicación, quién comentó qué publicación, quién asistió a qué evento, etc. [35].
En esta sección utilizaremos el ejemplo de la Figura 2-5. Podría tomarse de una red social o de una base de datos genealógica: muestra a dos personas, Lucy de Idaho y Alain de Beaune, Francia. Están casados y viven en Londres.

![Image example 2-5](../images/chapter2/image-2-5.png)

Figura 2-5. Ejemplo de datos estructurados en forma de gráfico (las cajas representan vértices, las flechas perímetros).

Existen varias formas diferentes, aunque relacionadas, de estructurar y consultar datos en grafos. En esta sección hablaremos del modelo de grafos de propiedades (implementado por Neo4j, Titan e InfiniteGraph) y del modelo de almacenes triples (implementado por Datomic, AllegroGraph y otros). Examinaremos tres lenguajes de consulta declarativos para grafos: Cypher, SPARQL y Datalog. Conceptos similares aparecen en otros lenguajes de consulta de grafos como Gremlin [36] y en marcos de procesamiento de grafos como Pregel (véase el Capítulo 10).

### Gráficos de propiedades

En el modelo del grafo de propiedades, cada vértice está formado por:

- Un identificador único
- Un conjunto de perímetros salientes
- Un conjunto de perímetros entrantes
- Una colección de propiedades (pares clave-valor)

Cada perímetro consta de:

- Un identificador único
- El vértice en el que empieza el perímetro (el vértice de la cola)
- El vértice en el que termina el perímetro (el vértice de la cabeza)
- Una etiqueta para describir el tipo de relación entre los dos vértices
- Una colección de propiedades (pares clave-valor)

Puedes pensar que un almacén de grafos consta de dos tablas relacionales, una para vértices y otra para aristas, como se muestra en el Ejemplo 2-2 (este esquema utiliza el tipo de datos PostgreSQL json para almacenar las propiedades de cada vértice o perímetro). Para cada arista se almacenan el vértice de cabecera y el de cola; si quieres el conjunto de aristas entrantes o salientes de un vértice, puedes consultar la tabla `edges` mediante `head_vertex` o `tail_vertex`, respectivamente.

#### Ejemplo 2-2. Representar un grafo de propiedades utilizando un esquema relacional

![Example code 2-14-1](../images/chapter2/example-2-14-1.png)

Algunos aspectos importantes de este modelo son

1. Cualquier vértice puede tener un perímetro que lo conecte con cualquier otro vértice. No hay ningún esquema que restrinja qué tipos de cosas pueden o no pueden asociarse.
2. Dado cualquier vértice, puedes encontrar eficazmente tanto sus perímetros de entrada como de salida, y así recorrer el grafo -es decir, seguir un camino a través de una cadena de vértices- tanto hacia delante como hacia atrás. (Por eso el Ejemplo 2-2 tiene índices en las `columnas tail_vertex` y `head_vertex`).
3. Utilizando diferentes etiquetas para distintos tipos de relaciones, puedes almacenar varios tipos diferentes de información en un solo gráfico, sin dejar de mantener un modelo de datos limpio.

Estas características dan a los gráficos una gran flexibilidad para el modelado de datos, como se ilustra en la Figura 2-5. La figura muestra algunas cosas que serían difíciles de expresar en un esquema relacional tradicional, como los diferentes tipos de estructuras regionales de los distintos países (Francia tiene departamentos y regiones, mientras que EE.UU. tiene condados y estados), peculiaridades de la historia como un país dentro de otro país (ignorando por ahora los entresijos de los estados soberanos y las naciones), y diferente granularidad de los datos (la residencia actual de Lucy se especifica como una ciudad, mientras que su lugar de nacimiento sólo se especifica a nivel de estado).

Podrías imaginar ampliar el gráfico para incluir también muchos otros datos sobre Lucy y Alain, u otras personas. Por ejemplo, podrías utilizarlo para indicar cualquier alergia alimentaria que tengan (introduciendo un vértice para cada alérgeno, y un perímetro entre una persona y un alérgeno para indicar una alergia), y vincular los alérgenos con un conjunto de vértices que muestren qué alimentos contienen qué sustancias. Entonces podrías escribir una consulta para averiguar qué es seguro que coma cada persona.Los grafos son buenos para la evolucionabilidad: a medida que añades funciones a tu aplicación, un grafo puede ampliarse fácilmente para adaptarse a los cambios en las estructuras de datos de tu aplicación.

### El lenguaje de consulta Cypher

Cypher es un lenguaje de consulta declarativo para grafos de propiedades, creado para la base de datos de grafos Neo4j [37]. (Debe su nombre a un personaje de la película Matrixy no está relacionado con las cifras de la criptografía [38].)

El Ejemplo 2-3 muestra la consulta Cypher para insertar la parte izquierda de la Figura 2-5 en una base de datos de grafos. El resto del grafo puede añadirse de forma similar y se omite para facilitar la lectura. A cada vértice se le da un nombre simbólico como `USA` o `Idaho`, y otras partes de la consulta pueden utilizar esos nombres para crear perímetros entre los vértices, utilizando una notación de flecha:`(Idaho) -[:WITHIN]-> (USA)` crea un perímetro etiquetado `WITHIN`, con `Idaho` como nodo de cola y `USA` como nodo de cabeza.

#### Ejemplo 2-3. Un subconjunto de los datos de la Figura 2-5, representado como una consulta Cypher

![Example code 2-15-1](../images/chapter2/example-2-15-1.png)

Cuando todos los vértices y perímetros de la Figura 2-5 se hayan añadido a la base de datos, podremos empezar a hacer preguntas interesantes: por ejemplo, encontrar los nombres de todas las personas que emigraron de Estados Unidos a Europa. Para ser más precisos, aquí queremos encontrar todos los vértices que tengan un perímetro `BORN_IN` hacia un lugar dentro de EE.UU., y también un perímetro `LIVING_IN` hacia un lugar dentro de Europa, y devolver la propiedad `name` de cada uno de esos vértices.

El Ejemplo 2-4 muestra cómo expresar esa consulta en Cypher. La misma notación de flecha se utiliza en una cláusula `MATCH` para encontrar patrones en el grafo: `(person) -[:BORN_IN]-> ()` coincide con dos vértices cualesquiera que estén relacionados por un perímetro etiquetado `BORN_IN`. El vértice de cola de esa arista está ligado a la variable `person`, y el vértice de cabeza se deja sin nombrar.

#### Ejemplo 2-4. Consulta Cypher para encontrar personas que emigraron de EE.UU. a Europa

![Example code 2-16-1](../images/chapter2/example-2-16-1.png)
![Example code 2-16-2](../images/chapter2/example-2-16-2.png)

La consulta puede leerse como sigue:

Encuentra cualquier vértice (llámalo `person`) que cumpla las dos condiciones siguientes:

1. `person` tiene un perímetro `BORN_IN` saliente hacia algún vértice. Desde ese vértice, puedes seguir una cadena de aristas `WITHIN` salientes hasta que finalmente llegues a un vértice de tipo `Location`, cuya propiedad `name` es igual a `"United States"`.
2. Ese mismo vértice `person` también tiene una arista `LIVES_IN` saliente. Siguiendo ese perímetro, y luego una cadena de perímetros `WITHIN` salientes, se llega finalmente a un vértice de tipo `Location`, cuya propiedad `name` es igual a `"Europe"`.

Para cada uno de esos vértices de `person`, devuelve la propiedad name.

Hay varias formas posibles de ejecutar la consulta. La descripción que se da aquí sugiere que empieces escaneando todas las personas de la base de datos, examines el lugar de nacimiento y residencia de cada persona y devuelvas sólo las personas que cumplan los criterios.

Pero, de forma equivalente, podrías empezar por los dos vértices `Location` y trabajar hacia atrás. Si existe un índice en la propiedad `name`, probablemente puedas encontrar eficazmente los dos vértices que representan a EE.UU. y Europa. A continuación, puedes proceder a encontrar todas las ubicaciones (estados, regiones, ciudades, etc.) de EE.UU. y Europa respectivamente siguiendo todos los perímetros `WITHIN` entrantes. Por último, puedes buscar personas que puedan encontrarse a través de un perímetro `BORN_IN` o `LIVES_IN` entrante en uno de los vértices de ubicación.

Como es típico de un lenguaje de consulta declarativo, no necesitas especificar estos detalles de ejecución al escribir la consulta: el optimizador de consultas elige automáticamente la estrategia que se prevé más eficiente, para que puedas dedicarte a escribir el resto de tu aplicación.

### Consultas gráficas en SQL

El ejemplo 2-2 sugería que los datos de grafos pueden representarse en una base de datos relacional. Pero si colocamos los datos del grafo en una estructura relacional, ¿podemos consultarlos también con SQL?

La respuesta es sí, pero con cierta dificultad. En una base de datos relacional, normalmente sabes de antemano qué uniones necesitas en tu consulta. En una consulta de grafos, puede que tengas que recorrer un número variable de perímetros antes de encontrar el vértice que buscas, es decir, el número de uniones no está fijado de antemano.

En nuestro ejemplo, eso ocurre en la regla `() -[:WITHIN*0..]-> ()` de la consulta Cypher. El perímetro `LIVES_IN` de una persona puede apuntar a cualquier tipo de ubicación: una calle, una ciudad, un distrito, una región, un estado, etc. Una ciudad puede ser `WITHIN` una región, una región `WITHIN` un estado, un estado `WITHIN` un país, etc. El perímetro `LIVES_IN` puede apuntar directamente al vértice de ubicación que buscas, o puede estar a varios niveles de distancia en la jerarquía de ubicaciones.

En Cypher, `:WITHIN*0..` expresa ese hecho de forma muy concisa: significa "seguir un perímetro `WITHIN`, cero o más veces". Es como el operador `*` en una expresión regular.

Desde SQL:1999, esta idea de rutas transversales de longitud variable en una consulta puede expresarse utilizando algo llamado expresiones comunes de tabla recursivas (la sintaxis `WITH RECURSIVE` ). El Ejemplo 2-5 muestra la misma consulta -encontrar los nombres de las personas que emigraron de EE.UU. a Europa- expresada en SQL utilizando esta técnica (admitida en PostgreSQL, IBM DB2, Oracle y SQL Server). Sin embargo, la sintaxis es muy torpe en comparación con Cypher.

#### Ejemplo 2-5. La misma consulta que en el Ejemplo 2-4, escrita en SQL utilizando expresiones recursivas de tabla común

![Example code 2-17-1](../images/chapter2/example-2-17-1.png)
![Example code 2-17-2](../images/chapter2/example-2-17-2.png)
![Example code 2-17-3](../images/chapter2/example-2-17-3.png)
![Example code 2-17-4](../images/chapter2/example-2-17-4.png)

1. Primero encuentra el vértice cuya propiedad `name` tenga el valor `"United States"`, y conviértelo en el primer elemento del conjunto de vértices `in_usa`.

2. Sigue todas las aristas `within` entrantes desde los vértices del conjunto `in_usa`, y añádelas al mismo conjunto, hasta que se hayan visitado todos los perímetros `within` entrantes.

3. Haz lo mismo empezando por el vértice cuya propiedad `name` tenga el valor `"Europe"`, y construye el conjunto de vértices `in_europe`.

4. Para cada uno de los vértices del conjunto `in_usa`, sigue los perímetros entrantes de `born_in` para encontrar personas que hayan nacido en algún lugar de Estados Unidos.

5. Del mismo modo, para cada uno de los vértices del conjunto `in_europe`, sigue los perímetros `lives_in` entrantes para encontrar personas que vivan en Europa.

6. Por último, interseca el conjunto de personas nacidas en EEUU con el conjunto de personas que viven en Europa, uniéndolos.

Si la misma consulta puede escribirse en 4 líneas en un lenguaje de consulta, pero requiere 29 líneas en otro, eso sólo demuestra que los distintos modelos de datos están diseñados para satisfacer casos de uso diferentes. Es importante elegir un modelo de datos que sea adecuado para tu aplicación.

### Almacenes triples y SPARQL

El modelo de los almacenes triples es, en su mayor parte, equivalente al modelo de los grafos de propiedades, utilizando palabras diferentes para describir las mismas ideas. No obstante, merece la pena hablar de él, porque existen varias herramientas y lenguajes para los almacenes triples que pueden ser valiosas adiciones a tu caja de herramientas para construir aplicaciones.

En un almacén triple, toda la información se almacena en forma de enunciados tripartitos muy sencillos:(sujeto, predicado, objeto). Por ejemplo, en el triple(Juan, le gusta, plátanos), Juan es el sujeto, le gusta es el predicado (verbo) y plátanos es el objeto.

El sujeto de una triple equivale a un vértice de un grafo. El objeto es una de dos cosas:

1. Un valor en un tipo de dato primitivo, como una cadena o un número. En ese caso, el predicado y el objeto de la tripleta equivalen a la clave y el valor de una propiedad del vértice sujeto. Por ejemplo,(lucy, edad, 33) es como un vértice `lucy` con las propiedades `{"age":33}`.
2. Otro vértice del grafo. En ese caso, el predicado es un perímetro del grafo, el sujeto es el vértice de la cola y el objeto es el vértice de la cabeza. Por ejemplo, en(lucy, marriedTo, alain) el sujeto y el objeto lucy y alain son ambos vértices, y el predicado marriedTo es la etiqueta del perímetro que los conecta.

El Ejemplo 2-6 muestra los mismos datos que en el Ejemplo 2-3, escritos como triplas en un formato llamado Tortuga, un subconjunto de la Notación3(N3) [39].

#### Ejemplo 2-6. Un subconjunto de los datos de la Figura 2-5, representados como triplas Turtle

![Example code 2-18-1](../images/chapter2/example-2-18-1.png)

En este ejemplo, los vértices del grafo se escriben como `_:someName`. El nombre no significa nada fuera de este archivo; sólo existe porque, de otro modo, no sabríamos qué triples se refieren al mismo vértice. Cuando el predicado representa un perímetro, el objeto es un vértice, como en `_:idaho :within _:usa`. Cuando el predicado es una propiedad, el objeto es un literal de cadena, como en `_:usa :name "United States"`.

Es bastante repetitivo repetir el mismo tema una y otra vez, pero afortunadamente puedes utilizar el punto y coma para decir varias cosas sobre el mismo tema. Esto hace que el formato Tortuga sea bastante agradable y legible: véase el Ejemplo 2-7.

#### Ejemplo 2-7. Una forma más concisa de escribir los datos del Ejemplo 2-6

![Example code 2-19-1](../images/chapter2/example-2-19-1.png)
![Example code 2-19-2](../images/chapter2/example-2-19-2.png)

#### La web semántica

Si lees más sobre los almacenes triples, es posible que te veas inmerso en una vorágine de artículos escritos sobre la web semántica. El modelo de datos de triple almacén es completamente independiente de la web semántica; por ejemplo, Datomic [40] es un triple almacén que no pretende tener nada que ver con ella.vii Pero dado que ambos están tan estrechamente relacionados en la mente de muchas personas, deberíamos hablar brevemente de ellos.

La web semántica es fundamentalmente una idea sencilla y razonable: los sitios web ya publican información en forma de texto e imágenes para que la lean los humanos, así que ¿por qué no publican también información como datos legibles por máquinas para que los lean los ordenadores? El Marco de Descripción de Recursos (RDF) [41] se concibió como un mecanismo para que diferentes sitios web publicaran datos en un formato coherente, permitiendo que los datos de diferentes sitios web se combinaran automáticamente en una red de datos:una especie de "base de datos de todo" en Internet.

Desgraciadamente, la web semántica se exageró a principios de la década de 2000, pero hasta ahora no ha dado muestras de realizarse en la práctica, lo que ha hecho que mucha gente se muestre cínica al respecto. También ha sufrido una plétora vertiginosa de acrónimos, propuestas de normas demasiado complejas y arrogancia.

Sin embargo, si miras más allá de esos fallos, también hay mucho trabajo bueno que ha surgido del proyecto de la web semántica. Las triplas pueden ser un buen modelo de datos interno para las aplicaciones, aunque no tengas interés en publicar datos RDF en la web semántica.

#### El modelo de datos RDF

El lenguaje Turtle que utilizamos en el Ejemplo 2-7 es un formato legible por humanos para los datos RDF. A veces, el RDF también se escribe en formato XML, que hace lo mismo de forma mucho más verbosas-véaseel Ejemplo 2-8. Es preferible utilizar Turtle/N3, ya que es mucho más agradable a la vista, y herramientas como Apache Jena [42] pueden convertir automáticamente entre diferentes formatos RDF si es necesario.

#### Ejemplo 2-8. Los datos del Ejemplo 2-7, expresados mediante la sintaxis RDF/XML

![Example code 2-20-1](../images/chapter2/example-2-20-1.png)

RDF tiene algunas peculiaridades debido a que está diseñado para el intercambio de datos a través de Internet. El sujeto, el predicado y el objeto de un triple suelen ser URI. Por ejemplo, un predicado puede ser un URI como `<http://my-company.com/namespace#within>` o `<http://my-company.com/namespace#lives_in>`, en lugar de `WITHIN` o `LIVES_IN`. El razonamiento que subyace a este diseño es que deberías poder combinar tus datos con los de otra persona, y si ésta da un significado diferente a la palabra `within` o `lives_in`, no tendrás ningún conflicto porque sus predicados son en realidad `<http://other.org/foo#within>` y `<http://other.org/foo#lives_in>`.

La URL `<http://my-company.com/namespace>` no tiene por qué resolver a nada: desde el punto de vista de RDF, es simplemente un espacio de nombres. Para evitar posibles confusiones con las URL `http://`, los ejemplos de esta sección utilizan URI no resolubles como `urn:example:within`. Afortunadamente, puedes especificar este prefijo una sola vez al principio del archivo y olvidarte de él.

#### El lenguaje de consulta SPARQL

SPARQL es un lenguaje de consulta para almacenes triples que utiliza el modelo de datos RDF [43]. (Es un acrónimo de Protocolo SPARQL y Lenguaje de Consulta RDF, pronunciado "sparkle".) Es anterior a Cypher, y como la concordancia de patrones de Cypher está tomada de SPARQL, se parecen bastante [37].

La misma consulta anterior -encontrar personas que se han trasladado de EE.UU. a Europa- es aún más concisa en SPARQL que en Cypher (véase el Ejemplo 2-9).

#### Ejemplo 2-9. La misma consulta del Ejemplo 2-4, expresada en SPARQL

![Example code 2-21-1](../images/chapter2/example-2-21-1.png)

La estructura es muy similar. Las dos expresiones siguientes son equivalentes (las variables empiezan por un signo de interrogación en SPARQL):

![Example code 2-22-1](../images/chapter2/example-2-22-1.png)

Como RDF no distingue entre propiedades y perímetros, sino que utiliza predicados para ambos, puedes utilizar la misma sintaxis para emparejar propiedades. En la siguiente expresión, la variable `usa` está ligada a cualquier vértice que tenga una propiedad `name` cuyo valor sea la cadena `"United States"`:

![Example code 2-23-1](../images/chapter2/example-2-23-1.png)

SPARQL es un buen lenguaje de consulta; aunque la web semántica nunca llegue a existir, puede ser una poderosa herramienta para que las aplicaciones la utilicen internamente.

#### Bases de datos de grafos comparadas con el modelo de red

En "¿Están repitiendo la historia las bases de datos de documentos?" hablamos de cómo el CODASYL y el modelo relacional competían por resolver el problema de las relaciones de muchos a muchos en IMS. A primera vista, el modelo de red de CODASYL se parece al modelo gráfico. ¿Son las bases de datos gráficas la segunda venida de CODASYL disfrazada?

No. Difieren en varios aspectos importantes:

- En CODASYL, una base de datos tenía un esquema que especificaba qué tipo de registro podía anidarse dentro de otro tipo de registro. En una base de datos gráfica, no existe tal restricción: cualquier vértice puede tener un perímetro hacia cualquier otro vértice. Esto da mucha más flexibilidad a las aplicaciones para adaptarse a los requisitos cambiantes.
- En CODASYL, la única forma de llegar a un registro concreto era recorrer una de las rutas de acceso al mismo. En una base de datos de grafos, puedes referirte directamente a cualquier vértice por su ID único, o puedes utilizar un índice para encontrar vértices con un valor concreto.
- En CODASYL, los hijos de un registro eran un conjunto ordenado, por lo que la base de datos tenía que mantener ese orden (lo que tenía consecuencias para la disposición del almacenamiento) y las aplicaciones que insertaban nuevos registros en la base de datos tenían que preocuparse de las posiciones de los nuevos registros en esos conjuntos. En una base de datos de grafos, los vértices y perímetros no están ordenados (sólo puedes ordenar los resultados al hacer una consulta).
- En CODASYL, todas las consultas eran imperativas, difíciles de escribir y se rompían fácilmente con los cambios en el esquema. En una base de datos de grafos, puedes escribir tu recorrido en código imperativo si quieres, pero la mayoría de las bases de datos de grafos también admiten lenguajes de consulta declarativos de alto nivel, como Cypher o SPARQL.

### La Fundación: Datalog

Datalog es un lenguaje mucho más antiguo que SPARQL o Cypher, ya que fue ampliamente estudiado por académicos en los años 80 [44,45,46]. Es menos conocido entre los ingenieros de software, pero no por ello deja de ser importante, ya que proporciona la base sobre la que se asientan los lenguajes de consulta posteriores.

En la práctica, Datalog se utiliza en algunos sistemas de datos: por ejemplo, es el lenguaje de consulta de Datomic [40], y Cascalog [47] es una implementación de Datalog para consultar grandes conjuntos de datos en Hadoop.viii

El modelo de datos de Datalog es similar al modelo de almacén triple, generalizado un poco. En lugar de escribir un triple como(sujeto, predicado, objeto), lo escribimos como predicado(sujeto, objeto).El Ejemplo 2-10 muestra cómo escribir los datos de nuestro ejemplo en Datalog.

#### Ejemplo 2-10. Un subconjunto de los datos de la Figura 2-5, representado como hechos Datalog

![Example code 2-24-1](../images/chapter2/example-2-24-1.png)

Ahora que hemos definido los datos, podemos escribir la misma consulta que antes, como se muestra en el Ejemplo 2-11. Su aspecto es un poco diferente del equivalente en Cypher o SPARQL, pero no dejes que eso te desanime. Datalog es un subconjunto de Prolog, que quizá hayas visto antes si has estudiado informática.

#### Ejemplo 2-11. La misma consulta del Ejemplo 2-4, expresada en Datalog

![Example code 2-25-1](../images/chapter2/example-2-25-1.png)
![Example code 2-25-2](../images/chapter2/example-2-25-2.png)

Cypher y SPARQL se lanzan enseguida con `SELECT`, pero Datalog da un pequeño paso cada vez. Definimos reglas que informan a la base de datos sobre nuevos predicados: aquí definimos dos nuevos predicados,`within_recursive` y `migrated`. Estos predicados no son triplas almacenadas en la base de datos, sino que se derivan de datos o de otras reglas. Las reglas pueden referirse a otras reglas, igual que las funciones pueden llamar a otras funciones o llamarse recursivamente a sí mismas. De este modo, las consultas complejas pueden construirse poco a poco.

En las reglas, las palabras que empiezan por mayúscula son variables, y los predicados se emparejan como en Cypher y SPARQL. Por ejemplo, `name(Location, Name)` coincide con el triple `name(namerica, 'North America')` con los enlaces variables `Location = namerica` y `Name = 'North America'`.

Una regla se aplica si el sistema puede encontrar una coincidencia para todos los predicados de la parte derecha del operador `:-`. Cuando se aplica la regla, es como si el lado izquierdo de `:-` se añadiera a la base de datos (con las variables sustituidas por los valores con los que coinciden).

Una posible forma de aplicar las normas es la siguiente:

1. `name(namerica, 'North America')` existe en la base de datos, por lo que se aplica la regla 1. Genera `within_recursive(namerica, 'North America')`.
2. `within(usa, namerica)` existe en la base de datos y el paso anterior generó `within_recursive(namerica, 'North America')`, por lo que se aplica la regla 2. Genera `within_recursive(usa, 'North America')`.
3. `within(idaho, usa)` existe en la base de datos y el paso anterior generó `within_recursive(usa, 'North America')`, por lo que se aplica la regla 2. Genera `within_recursive(idaho, 'North America')`.

Mediante la aplicación repetida de las reglas 1 y 2, el predicado `within_recursive` puede decirnos todos los lugares de Norteamérica (o cualquier otro nombre de lugar) que contiene nuestra base de datos. Este proceso se ilustra en la Figura 2-6.

![Image example 2-6](../images/chapter2/image-2-6.png)

Figura 2-6. Determinación de que Idaho está en Norteamérica, utilizando las reglas Datalog del Ejemplo 2-11.

Ahora la regla 3 puede encontrar personas que hayan nacido en algún lugar `BornIn` y vivan en algún lugar `LivingIn`. Consultando con `BornIn = 'United States'` y `LivingIn = 'Europe'`, y dejando a la persona como variable Who, pedimos al sistema Datalog que averigüe qué valores pueden aparecer para la variable `Who`. Así, finalmente obtenemos la misma respuesta que en las consultas Cypher y SPARQL anteriores.

El enfoque Datalog requiere un tipo de pensamiento diferente al de los otros lenguajes de consulta tratados en este capítulo, pero es un enfoque muy potente, porque las reglas pueden combinarse y reutilizarse en diferentes consultas. Es menos práctico para consultas sencillas y puntuales, pero puede funcionar mejor si tus datos son complejos.

## Resumen

Los modelos de datos son un tema enorme, y en este capítulo hemos echado un vistazo rápido a una amplia variedad de modelos diferentes. No hemos tenido espacio para entrar en todos los detalles de cada modelo, pero esperamos que la visión general haya sido suficiente para abrirte el apetito y averiguar más sobre el modelo que mejor se adapte a los requisitos de tu aplicación.

Históricamente, los datos empezaron representándose como un gran árbol (el modelo jerárquico), pero eso no servía para representar relaciones de muchos a muchos, así que se inventó el modelo relacional para resolver ese problema. Más recientemente, los desarrolladores descubrieron que algunas aplicaciones tampoco encajan bien en el modelo relacional. Los nuevos almacenes de datos no relacionales "NoSQL" han divergido en dos direcciones principales:

1. Las bases de datos de documentos se dirigen a casos de uso en los que los datos vienen en documentos autocontenidos y las relaciones entre un documento y otro son escasas.
2. Las bases de datos de grafos van en la dirección opuesta, dirigiéndose a casos de uso en los que cualquier cosa está potencialmente relacionada con todo.

Los tres modelos (documento, relacional y grafo) se utilizan mucho hoy en día, y cada uno es bueno en su dominio respectivo. Un modelo puede emularse en términos de otro modelo -por ejemplo, los datos gráficos pueden representarse en una base de datos relacional-, pero el resultado suele ser incómodo. Por eso tenemos diferentes sistemas para diferentes propósitos, no una única solución válida para todos.

Una cosa que tienen en común las bases de datos de documentos y gráficos es que no suelen imponer un esquema para los datos que almacenan, lo que puede facilitar la adaptación de las aplicaciones a requisitos cambiantes. Sin embargo, lo más probable es que tu aplicación siga asumiendo que los datos tienen una estructura determinada; sólo es cuestión de si el esquema es explícito (se impone al escribir) o implícito (se asume al leer).

Cada modelo de datos viene acompañado de su propio lenguaje o marco de consulta, y hemos hablado de varios ejemplos: SQL, MapReduce, el canal de agregación de MongoDB, Cypher, SPARQL y Datalog. También hablamos de CSS y XSL/XPath, que no son lenguajes de consulta de bases de datos, pero tienen paralelismos interesantes.

Aunque hemos cubierto mucho terreno, aún quedan muchos modelos de datos sin mencionar. Por poner sólo unos breves ejemplos:

- Los investigadores que trabajan con datos genómicos a menudo necesitan realizar búsquedas de similitud de secuencias, lo que significa tomar una cadena muy larga (que representa una molécula de ADN) y compararla con una gran base de datos de cadenas que son similares, pero no idénticas. Ninguna de las bases de datos descritas aquí puede manejar este tipo de uso, por lo que los investigadores han escrito software especializado en bases de datos genómicas como GenBank [48].
- Los físicos de partículas llevan décadas haciendo análisis de datos a gran escala al estilo Big Data, ¡y proyectos como el Gran Colisionador de Hadrones (LHC) trabajan ahora con cientos de petabytes! A tal escala se requieren soluciones personalizadas para evitar que el coste del hardware se descontrole [49].
- Podría decirse que la búsqueda de texto completo es un tipo de modelo de datos que se utiliza con frecuencia junto con las bases de datos. La recuperación de información es un amplio tema especializado que no trataremos con gran detalle en este libro, pero tocaremos los índices de búsqueda en el Capítulo 3 y en la Parte III.

Tenemos que dejarlo ahí por ahora. En el próximo capítulo analizaremos algunas de las ventajas y desventajas que entran en juego al aplicar los modelos de datos descritos en este capítulo.

> **Notas a pie de página**

> i Término tomado de la electrónica. Todo circuito eléctrico tiene una determinada impedancia (resistencia a la corriente alterna) en sus entradas y salidas. Cuando conectas la salida de un circuito a la entrada de otro, la transferencia de potencia a través de la conexión se maximiza si las impedancias de salida y entrada de los dos circuitos coinciden. Un desajuste de impedancias puede provocar reflexiones de señal y otros problemas.

> ii La literatura sobre el modelo relacional distingue varias formas normales diferentes, pero las distinciones tienen poco interés práctico. Como regla general, si se duplican valores que podrían almacenarse en un solo lugar, el esquema no está normalizado.

> iii En el momento de escribir esto, las uniones están soportadas en RethinkDB, no están soportadas en MongoDB, y sólo están soportadas en vistas predeclaradas en CouchDB.

> iv Las restricciones de clave foránea te permiten restringir las modificaciones, pero el modelo relacional no exige tales restricciones. Incluso con restricciones, las uniones sobre claves foráneas se realizan en tiempo de consulta, mientras que en CODASYL, la unión se realizaba efectivamente en tiempo de inserción.

> v La descripción original de Codd del modelo relacional [1] permitía en realidad algo bastante similar a los documentos JSON dentro de un esquema relacional. Lo llamó dominios no simples. La idea era que un valor de una fila no tenía por qué ser sólo un tipo de dato primitivo, como un número o una cadena, sino que también podía ser una relación anidada (tabla), por lo que puedes tener una estructura de árbol anidada arbitrariamente como valor, de forma muy parecida a la compatibilidad con JSON o XML que se añadió a SQL más de 30 años después.

> vi Tanto IMS como CODASYL utilizaban API de consulta imperativa. Las aplicaciones solían utilizar código COBOL para iterar sobre los registros de la base de datos, registro a registro [2,16].

> vii Técnicamente, Datomic utiliza 5-tuplas en lugar de triplas; los dos campos adicionales son metadatos para el versionado.

> viii Datomic y Cascalog utilizan una sintaxis de expresiones S de Clojure para Datalog. En los ejemplos siguientes utilizamos una sintaxis Prolog, que es un poco más fácil de leer, pero esto no supone ninguna diferencia funcional.

## Referencias

[1] Edgar F. Codd: "Un modelo relacional de datos para grandes bancos de datos compartidos", Communications of the ACM, volumen 13, número 6, páginas 377-387, junio de 1970.doi:10.1145/362384.362685

[2] Michael Stonebraker y Joseph M. Hellerstein: "What Goes Around Comes Around", en Readings in Database Systems, 4ª edición, MIT Press, páginas 2-41, 2005. ISBN: 978-0-262-69314-1

[3] Pramod J. Sadalage y Martin Fowler: NoSQL Destilado. Addison-Wesley, agosto de 2012. ISBN: 978-0-321-82662-6

[4] Eric Evans: "NoSQL: ¿Qué hay en un nombre?", blog.sym-link.com, 30 de octubre de 2009.

[5] James Phillips: "Sorpresas en nuestra encuesta de adopción de NoSQL", blog.couchbase.com, 8 de febrero de 2012.

[6] Michael Wagner:SQL/XML:2006 - Evaluierung der Standardkonformität ausgewählter Datenbanksysteme. Diplomica Verlag, Hamburgo, 2010. ISBN: 978-3-836-64609-3

[7] "Datos XML (SQL Server)", documentación de SQL Server, docs.microsoft.com, 2013.

[8] "Documentación de PostgreSQL 9.3.1", The PostgreSQL Global Development Group, 2013.

[9] "Manual de MongoDB 2.4", MongoDB, Inc. 2013.

[10] "Documentación de RethinkDB 1.11", rethinkdb.com, 2013.

[11] "Documentación de Apache CouchDB 1.6", docs.couchdb.org, 2014.

[12] Lin Qiao, Kapil Surlaker, Shirshanka Das y otros: "On Brewing Fresh Espresso: LinkedIn's Distributed Data Serving Platform", en la Conferencia Internacional ACM sobre Gestión de Datos (SIGMOD), junio de 2013.

[13] Rick Long, Mark Harrington, Robert Hain y Geoff Nicholls:IMS Primer. IBM Redbook SG24-5352-00, IBM International Technical Support Organization, enero de 2000.

[14] Stephen D. Bartlett: "IBM's IMS-Myths, Realities, and Opportunities", The Clipper Group Navigator, TCG2013015LI, julio de 2013.

[15] Sarah Mei: "Por qué nunca deberías usar MongoDB",sarahmei.com, 11 de noviembre de 2013.

[16] J. S. Knowles y D. M. R. Bell: "The CODASYL Model", en Databases-Role and Structure: An Advanced Course, editado por P. M. Stocker, P. M. D. Gray y M. P. Atkinson, páginas 19-56, Cambridge University Press, 1984. ISBN: 978-0-521-25430-4

[17] Charles W. Bachman: "El programador como navegante",Communications of the ACM, volumen 16, número 11, páginas 653-658, noviembre de 1973.doi:10.1145/355611.362534

[18] Joseph M. Hellerstein, Michael Stonebraker y James Hamilton: "Arquitectura de un sistema de bases de datos",Foundations and Trends in Databases, volumen 1, número 2, páginas 141-259, noviembre de 2007.doi:10.1561/1900000002

[19] Sandeep Parikh y Kelly Stirman: "Diseño de esquemas para datos de series temporales en MongoDB", blog.mongodb.org, 30 de octubre de 2013.

[20] Martin Fowler: "Estructuras de datos sin esquema",martinfowler.com, 7 de enero de 2013.

[21] Amr Awadallah: "Schema-on-Read vs. Schema-on-Write", en Berkeley EECS RAD Lab Retreat, Santa Cruz, CA, mayo de 2009.

[22] Martin Odersky: "El problema con los tipos", en Strange Loop, septiembre de 2013.

[23] Conrad Irwin: "MongoDB-Confessions of a PostgreSQL Lover", en la HTML5DevConf, octubre de 2013.

[24] "Documentación del kit de herramientas Percona: pt-online-schema-change", Percona Ireland Ltd., 2013.

[25] Rany Keddo, Tobias Bielohlawek y Tobias Schmidt: "Gran Migrador de Hadrones", SoundCloud, 2013.

[26] Shlomi Noach: "gh-ost: GitHub's Online Schema Migration Tool for MySQL", githubengineering.com, 1 de agosto de 2016.

[27] James C. Corbett, Jeffrey Dean, Michael Epstein y otros: "Spanner: Google's Globally-Distributed Database", en el 10º Simposio USENIX sobre Diseño e Implementación de Sistemas Operativos (OSDI), octubre de 2012.

[28] Donald K. Burleson: "Reduce I/O with Oracle Cluster Tables", dba-oracle.com.

[29] Fay Chang, Jeffrey Dean, Sanjay Ghemawat y otros: "Bigtable: A Distributed Storage System for Structured Data", en el 7º Simposio USENIX sobre Diseño e Implementación de Sistemas Operativos (OSDI), noviembre de 2006.

[30] Bobbie J. Cochrane y Kathy A. McKnight: "DB2 JSON Capabilities, Part 1: Introduction to DB2 JSON", IBM developerWorks, 20 de junio de 2013.

[31] Herb Sutter: "Se acabó el almuerzo gratis: un giro fundamental hacia la concurrencia en el software", Dr. Dobb's Journal, volumen 30, número 3, páginas 202-210, marzo de 2005.

[32] Joseph M. Hellerstein: "El imperativo declarativo: Experiencias y conjeturas en lógica distribuida", Ingeniería Eléctrica y Ciencias Informáticas, Universidad de California en Berkeley, Informe técnico UCB/EECS-2010-90, junio de 2010.

[33] Jeffrey Dean y Sanjay Ghemawat: "MapReduce: Simplified Data Processing on Large Clusters", en el 6º Simposio USENIX sobre Diseño e Implementación de Sistemas Operativos (OSDI), diciembre de 2004.

[34] Craig Kerstiens: "JavaScript en tu Postgres",blog.heroku.com, 5 de junio de 2013.

[35] Nathan Bronson, Zach Amsden, George Cabrera y otros: "TAO: Facebook's Distributed Data Store for the Social Graph", enla Conferencia Técnica Anual de USENIX (USENIX ATC), junio de 2013.

[36] "Documentación de Apache TinkerPop3.2.3", tinkerpop.apache.org, octubre de 2016.

[37] "Manual de Neo4j v2.0.0", Neo Technology, 2013.

[38] Emil Eifrem:correspondencia en Twitter, 3 de enero de 2014.

[39] David Beckett y Tim Berners-Lee: "Turtle - Terse RDF Triple Language," W3C Team Submission, 28 de marzo de 2011.

[40] "Recursos de Desarrollo Datómico", Metadata Partners, LLC, 2013.

[41] Grupo de trabajo RDF del W3C: "Marco de descripción de recursos (RDF)",w3.org, 10 de febrero de 2004.

[42] "Apache Jena", Fundación para el Software Apache.

[43] Steve Harris, Andy Seaborne y Eric Prud'hommeaux: "Lenguaje de consulta SPARQL 1.1", Recomendación del W3C, marzo de 2013.

[44] Todd J. Green, Shan Shan Huang, Boon Thau Loo y Wenchao Zhou: "Datalog and Recursive Query Processing", Foundations and Trends in Databases, volumen 5, número 2, páginas 105-195, noviembre de 2013.doi:10.1561/1900000017

[45] Stefano Ceri, Georg Gottlob y Letizia Tanca: "Lo que siempre quisiste saber sobre Datalog (y nunca te atreviste a preguntar)", IEEE Transactions on Knowledge and Data Engineering, volumen 1, número 1, páginas 146-166, marzo de 1989.doi:10.1109/69.43410

[46] Serge Abiteboul, Richard Hull y Victor Vianu:Fundamentos de las Bases de Datos. Addison-Wesley, 1995. ISBN: 978-0-201-53771-0, disponible en línea en webdam.inria.fr/Alice

[47] Nathan Marz: "Cascalog", github.com.

[48] Dennis A. Benson, Ilene Karsch-Mizrachi, David J. Lipman y otros: "GenBank",Nucleic Acids Research, volumen 36, número de la base de datos, páginas D25-D30, diciembre de 2007.doi:10.1093/nar/gkm929

[49] Fons Rademakers: "ROOT for Big Data Analysis", en el Taller sobre el Futuro de la Gestión de Big Data, Londres, Reino Unido, junio de 2013.
