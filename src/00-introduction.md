# Prefacio

Si has trabajado en ingeniería de software en los últimos años, especialmente en sistemas de servidor y backend, probablemente te habrán bombardeado con una plétora de palabras de moda relacionadas con el almacenamiento y procesamiento de datos. ¡NoSQL! ¡Big Data! ¡Escala web! ¡Fragmentación! ¡Consistencia eventual! ACID ¡Teorema CAP! ¡Servicios en la nube! MapReduce ¡En tiempo real!.

En la última década hemos asistido a muchos avances interesantes en las bases de datos, en los sistemas distribuidos y en la forma de crear aplicaciones sobre ellas. Hay varias fuerzas impulsoras de estos avances:

Empresas de Internet como Google, Microsoft, Amazon, Facebook, LinkedIn, Netflix y Twitter manejan enormes volúmenes de datos y tráfico, lo que les obliga a crear nuevas herramientas que les permitan gestionar eficazmente tal escala.
Las empresas necesitan ser ágiles, probar hipótesis de forma barata y responder rápidamente a las nuevas perspectivas del mercado, manteniendo los ciclos de desarrollo cortos y los modelos de datos flexibles.
El software libre y de código abierto ha alcanzado un gran éxito y ahora se prefiere al software comercial o interno a medida en muchos entornos.
Las velocidades de reloj de las CPU apenas aumentan, pero los procesadores multinúcleo son estándar, y las redes son cada vez más rápidas. Esto significa que el paralelismo sólo va a aumentar.
Aunque trabajes en un equipo pequeño, ahora puedes construir sistemas distribuidos en muchas máquinas e incluso en varias regiones geográficas, gracias a la infraestructura como servicio (IaaS) como Amazon Web Services.
Ahora se espera que muchos servicios tengan una alta disponibilidad; cada vez es más inaceptable el tiempo de inactividad prolongado debido a interrupciones o mantenimiento.

Las aplicaciones de uso intensivo de datos están ampliando los límites de lo que es posible haciendo uso de estos avances tecnológicos. Llamamos a una aplicación intensiva en datos si los datos son su principal reto -la cantidad de datos, la complejidad de los datos o la velocidad a la que cambian-, a diferencia de la intensiva en computación, en la que los ciclos de la CPU son el cuello de botella.
Las herramientas y tecnologías que ayudan a las aplicaciones intensivas en datos a almacenarlos y procesarlos se han ido adaptando rápidamente a estos cambios. Se ha prestado mucha atención a los nuevos tipos de sistemas de bases de datos ("NoSQL"), pero también son muy importantes las colas de mensajes, las cachés, los índices de búsqueda, los marcos para el procesamiento por lotes y por flujos, y las tecnologías relacionadas. Muchas aplicaciones utilizan alguna combinación de ellas.
Las palabras de moda que llenan este espacio son un signo de entusiasmo por las nuevas posibilidades, lo cual es estupendo. Sin embargo, como ingenieros de software y arquitectos, también necesitamos tener una comprensión técnicamente exacta y precisa de las diversas tecnologías y sus compensaciones si queremos construir buenas aplicaciones. Para lograr esa comprensión, tenemos que profundizar más allá de las palabras de moda.
Afortunadamente, tras los rápidos cambios de la tecnología, hay principios perdurables que siguen siendo válidos, independientemente de la versión de una herramienta concreta que estés utilizando. Si comprendes esos principios, estarás en condiciones de ver dónde encaja cada herramienta, cómo hacer un buen uso de ella y cómo evitar sus trampas. Ahí es donde entra este libro.
El objetivo de este libro es ayudarte a navegar por el variado y cambiante panorama de las tecnologías de tratamiento y almacenamiento de datos. Este libro no es un tutorial de una herramienta concreta, ni un libro de texto lleno de teoría árida. En su lugar, veremos ejemplos de sistemas de datos de éxito: tecnologías que forman la base de muchas aplicaciones populares y que tienen que cumplir requisitos de escalabilidad, rendimiento y fiabilidad en producción todos los días.
Nos adentraremos en los entresijos de esos sistemas, desmenuzaremos sus algoritmos clave, discutiremos sus principios y las compensaciones que tienen que hacer. En este viaje, intentaremos encontrar formas útiles depensar en los sistemas de datos, no sólo cómo funcionan, sino también por qué funcionan así y qué preguntas debemos hacernos.
Después de leer este libro, estarás en una posición inmejorable para decidir qué tipo de tecnología es adecuada para cada fin, y comprenderás cómo pueden combinarse las herramientas para formar la base de una buena arquitectura de aplicación. No estarás preparado para construir tu propio motor de almacenamiento de bases de datos desde cero, pero afortunadamente eso rara vez es necesario. Sin embargo, desarrollarás una buena intuición sobre lo que hacen tus sistemas bajo el capó, de modo que puedas razonar sobre su comportamiento, tomar buenas decisiones de diseño y localizar cualquier problema que pueda surgir.

## ¿Quién debería leer este libro?

Si desarrollas aplicaciones que tienen algún tipo de servidor/backend para almacenar o procesar datos, y tus aplicaciones utilizan Internet (por ejemplo, aplicaciones web, aplicaciones móviles o sensores conectados a Internet), este libro es para ti.

Este libro está dirigido a ingenieros de software, arquitectos de software y directores técnicos a los que les encanta programar. Es especialmente relevante si tienes que tomar decisiones sobre la arquitectura de los sistemas en los que trabajas; por ejemplo, si tienes que elegir herramientas para resolver un problema determinado y averiguar cuál es la mejor forma de aplicarlas. Pero incluso si no puedes elegir tus herramientas, este libro te ayudará a comprender mejor sus puntos fuertes y débiles.

Deberías tener alguna experiencia en la creación de aplicaciones basadas en web o servicios de red, y estar familiarizado con las bases de datos relacionales y SQL. Las bases de datos no relacionales y otras herramientas relacionadas con los datos que conozcas son una ventaja, pero no un requisito. Es útil tener conocimientos generales de protocolos de red comunes como TCP y HTTP. Tu elección de lenguaje de programación o framework no supone ninguna diferencia para este libro.

Si algo de lo siguiente es cierto para ti, este libro te resultará valioso:

- Quieres aprender a hacer que los sistemas de datos sean escalables, por ejemplo, para soportar aplicaciones web o móviles con millones de usuarios.
- Necesitas que las aplicaciones estén altamente disponibles (minimizando el tiempo de inactividad) y sean robustas desde el punto de vista operativo.
- Buscas formas de hacer que los sistemas sean más fáciles de mantener a largo plazo, aunque crezcan y cambien los requisitos y las tecnologías.
- Tienes una curiosidad natural por el funcionamiento de las cosas y quieres saber qué ocurre dentro de los principales sitios web y servicios en línea.

Este libro desmenuza los entresijos de varias bases de datos y sistemas de procesamiento de datos, y es muy divertido explorar las brillantes ideas que subyacen en su diseño.

A veces, cuando se habla de sistemas de datos escalables, la gente hace comentarios del tipo: "No eres Google ni Amazon. Deja de preocuparte por la escala y utiliza simplemente una base de datos relacional". Hay algo de verdad en esa afirmación: construir para una escala que no necesitas es un esfuerzo inútil y puede encerrarte en un diseño inflexible. En efecto, es una forma de optimización prematura. Sin embargo, también es importante elegir la herramienta adecuada para el trabajo, y las diferentes tecnologías tienen cada una sus propios puntos fuertes y débiles. Como veremos, las bases de datos relacionales son importantes, pero no son la última palabra en el tratamiento de datos.

## Alcance de este libro

Este libro no pretende dar instrucciones detalladas sobre cómo instalar o utilizar paquetes de software o API específicos, puesto que ya existe abundante documentación al respecto. En su lugar, tratamos los diversos principios y compensaciones que son fundamentales para los sistemas de datos, y exploramos las diferentes decisiones de diseño adoptadas por los distintos productos.

En las ediciones de libros electrónicos hemos incluido enlaces al texto completo de recursos en línea. Todos los enlaces fueron verificados en el momento de su publicación, pero desgraciadamente tienden a romperse con frecuencia debido a la naturaleza de la web. Si te encuentras con un enlace roto, o si estás leyendo una copia impresa de este libro, puedes buscar referencias utilizando un motor de búsqueda. En el caso de artículos académicos, puedes buscar el título en Google Scholar para encontrar archivos PDF de libre acceso. Alternativamente, puedes encontrar todas las referencias en https://github.com/ept/ddia-references, donde mantenemos enlaces actualizados.
Nos ocupamos principalmente de la arquitectura de los sistemas de datos y de las formas en que se integran en aplicaciones intensivas en datos. Este libro no tiene espacio para cubrir la implementación, las operaciones, la seguridad, la gestión y otras áreas: son temas complejos e importantes, y no les haríamos justicia convirtiéndolos en notas superficiales en este libro. Merecen libros propios.

Muchas de las tecnologías descritas en este libro entran dentro del ámbito de la palabra de moda Big Data. Sin embargo, el término "Big Data" está tan sobreutilizado e infradefinido que no resulta útil en un debate serio de ingeniería. Este libro utiliza términos menos ambiguos, como sistemas de nodo único frente a sistemas distribuidos, o sistemas de procesamiento en línea/interactivos frente a sistemas fuera de línea/por lotes.
Este libro se inclina hacia el software libre y de código abierto (FOSS), porque leer, modificar y ejecutar el código fuente es una forma estupenda de comprender en detalle cómo funciona algo. Las plataformas abiertas también reducen el riesgo de dependencia del proveedor. Sin embargo, cuando procede, también hablamos de software propietario (software de código cerrado, software como servicio o software interno de las empresas que sólo se describe en la literatura pero no se hace público).

## Resumen de este libro

Este libro está organizado en tres partes:

1. En la Parte I, tratamos las ideas fundamentales que sustentan el diseño de aplicaciones intensivas en datos. Empezamos en el Capítulo 1 hablando de lo que realmente intentamos conseguir: fiabilidad, escalabilidad y mantenibilidad; cómo debemos pensar en ellas; y cómo podemos conseguirlas. En el Capítulo 2 comparamos varios modelos de datos y lenguajes de consulta diferentes, y vemos cómo se adecuan a distintas situaciones. Enel Capítulo 3 hablamos de los motores de almacenamiento: cómo organizan las bases de datos los datos en el disco para que podamos volver a encontrarlos con eficacia. El Capítulo 4 trata de los formatos de codificación de datos (serialización) y de la evolución de los esquemas a lo largo del tiempo.
2. En la Parte II, pasamos de los datos almacenados en una máquina a los datos distribuidos en varias máquinas. Esto suele ser necesario para la escalabilidad, pero conlleva una serie de retos únicos. Primero tratamos la replicación(Capítulo 5), la partición/distribución(Capítulo 6) y las transacciones(Capítulo 7). A continuación, profundizamos en los problemas de los sistemas distribuidos(Capítulo 8) y en lo que significa lograr coherencia y consenso en un sistema distribuido(Capítulo 9).
3. En la Parte III, hablamos de los sistemas que derivan unos conjuntos de datos de otros. Los datos derivados suelen darse en sistemas heterogéneos: cuando no hay una base de datos que pueda hacerlo todo bien, las aplicaciones necesitan integrar varias bases de datos diferentes, cachés, índices, etc. En el Capítulo10 empezamos con un enfoque de procesamiento por lotes de los datos derivados, y lo ampliamos con el procesamiento por flujos en el Capítulo 11. Por último, en el Capítulo 12 lo unimos todo y discutimos enfoques para construir aplicaciones fiables, escalables y mantenibles en el futuro.

## Referencias y otras lecturas

La mayor parte de lo que tratamos en este libro ya se ha dicho en otros lugares de una forma u otra: en presentaciones de congresos, artículos de investigación, entradas de blog, código, rastreadores de errores, listas de correo y folclore de ingeniería. Este libro resume las ideas más importantes de muchas fuentes distintas, e incluye referencias a la bibliografía original a lo largo del texto. Las referencias al final de cada capítulo son un gran recurso si quieres profundizar en un área, y la mayoría de ellas están disponibles gratuitamente en Internet.

## Aprendizaje en línea O'Reilly

> **NOTA**
> Durante más de 40 años, O'Reilly Media ha proporcionado formación tecnológica y empresarial, conocimientos y perspectivas para ayudar a las empresas a alcanzar el éxito.

Nuestra red única de expertos e innovadores comparten sus conocimientos y experiencia a través de libros, artículos y nuestra plataforma de aprendizaje online. La plataforma de aprendizaje en línea de O'Reilly te ofrece acceso bajo demanda a cursos de formación en directo, rutas de aprendizaje en profundidad, entornos de codificación interactivos y una amplia colección de textos y vídeos de O'Reilly y de más de 200 editoriales. Para más información, visita http://oreilly.com.

## Cómo contactar con nosotros

Dirige tus comentarios y preguntas sobre este libro a la editorial:

O'Reilly Media, Inc.

1005 Gravenstein Highway Norte

Sebastopol, CA 95472

800-998-9938 (en Estados Unidos o Canadá)

707-829-0515 (internacional o local)

707-829-0104 (fax)

Tenemos una página web para este libro, donde se enumeran erratas, ejemplos y cualquier información adicional. Puedes acceder a esta página en http://bit.ly/designing-data-intensive-apps.

Para hacer comentarios o preguntas técnicas sobre este libro, envía un correo electrónico a bookquestions@oreilly.com.

Para obtener noticias y más información sobre nuestros libros y cursos, consulta nuestro sitio web en http://www.oreilly.com.

Encuéntranos en Facebook: http://facebook.com/oreilly

Síguenos en Twitter: http://twitter.com/oreillymedia

Míranos en YouTube: http://www.youtube.com/oreillymedia

## Agradecimientos

Este libro es una amalgama y sistematización de un gran número de ideas y conocimientos de otras personas, que combina la experiencia tanto de la investigación académica como de la práctica industrial. En informática tendemos a sentirnos atraídos por las cosas nuevas y brillantes, pero creo que tenemos mucho que aprender de las cosas que se han hecho antes. Este libro tiene más de 800 referencias a artículos, entradas de blog, charlas, documentación y mucho más, y han sido un recurso de aprendizaje inestimable para mí. Estoy muy agradecido a los autores de este material por compartir sus conocimientos.

También he aprendido mucho de las conversaciones personales, gracias a un gran número de personas que han dedicado su tiempo a discutir ideas o a explicarme pacientemente las cosas. En particular, quiero dar las gracias a Joe Adler, Ross Anderson, Peter Bailis, Márton Balassi, Alastair Beresford, Mark Callaghan, Mat Clayton, Patrick Collison, Sean Cribbs, Shirshanka Das, Niklas Ekström, Stephan Ewen, Alan Fekete, Gyula Fóra, Camille Fournier, Andres Freund, John Garbutt, Seth Gilbert, Tom Haggett, Pat Helland, Joe Hellerstein, Jakob Homan, Heidi Howard, John Hugg, Julian Hyde, Conrad Irwin, Evan Jones, Flavio Junqueira, Jessica Kerr, Kyle Kingsbury, Jay Kreps, Carl Lerche, Nicolas Liochon, Steve Loughran, Lee Mallabone, Nathan Marz, Caitie McCaffrey, Josie McLellan, Christopher Meiklejohn, Ian Meyers, Neha Narkhede, Neha Narula, Cathy O'Neil, Onora O'Neill, Ludovic Orban, Zoran Perkov, Julia Powles, Chris Riccomini, Henry Robinson, David Rosenthal, Jennifer Rullmann, Matthew Sackman, Martin Scholl, Amit Sela, Gwen Shapira, Greg Spurrier, Sam Stokes, Ben Stopford, Tom Stuart, Diana Vasile, Rahul Vohra, Pete Warden y Brett Wooldridge.
Varias personas más han contribuido de forma inestimable a la redacción de este libro revisando borradores y aportando sus comentarios. Por estas contribuciones estoy especialmente en deuda con Raul Agepati, Tyler Akidau, Mattias Andersson, Sasha Baranov, Veena Basavaraj, David Beyer, Jim Brikman, Paul Carey, Raúl Castro Fernández, Joseph Chow, Derek Elkins, Sam Elliott, Alexander Gallego, Mark Grover, Stu Halloway, Heidi Howard, Nicola Kleppmann, Stefan Kruppa, Bjorn Madsen, Sander Mak, Stefan Podkowinski, Phil Potter, Hamid Ramazani, Sam Stokes y Ben Summers. Por supuesto, asumo toda la responsabilidad por los errores u opiniones desagradables que puedan quedar en este libro.

Por ayudar a que este libro se hiciera realidad, y por su paciencia con mi lentitud al escribir y mis peticiones inusuales, doy las gracias a mis editores Marie Beaugureau, Mike Loukides, Ann Spencer y a todo el equipo de O'Reilly. Por ayudarme a encontrar las palabras adecuadas, doy las gracias a Rachel Head. Por darme tiempo y libertad para escribir a pesar de otros compromisos laborales, doy las gracias a Alastair Beresford, Susan Goodhue, Neha Narkhede y Kevin Scott.

Merecen un agradecimiento muy especial Shabbir Diwan y Edie Freedman, que ilustraron con gran esmero los mapas que acompañan a los capítulos. Es maravilloso que asumieran la idea poco convencional de crear mapas, y que los hicieran tan bellos y convincentes.

Por último, mi amor va para mi familia y mis amigos, sin los cuales no habría podido superar este proceso de escritura que me ha llevado casi cuatro años. Sois los mejores.
