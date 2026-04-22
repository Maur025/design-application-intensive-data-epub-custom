Prefacio
Si has trabajado en ingeniería de software en los últimos años, especialmente en sistemas de servidor y backend, es probable que hayas sido bombardeado con una gran cantidad de palabras de moda relacionadas con el almacenamiento y procesamiento de datos. ¡NoSQL! ¡Big Data! ¡Escala web! ¡Sharding! ¡Consistencia eventual! ¡ACID! ¡Teorema CAP! ¡Servicios en la nube! ¡MapReduce! ¡En tiempo real!

En la última década, hemos visto muchos desarrollos interesantes en bases de datos, sistemas distribuidos y en la forma en que construimos aplicaciones sobre ellos. Hay varias fuerzas impulsoras detrás de estos desarrollos:

- Las empresas de Internet como Google, Yahoo!, Amazon, Facebook, LinkedIn, Microsoft y Twitter manejan enormes volúmenes de datos y tráfico, lo que las obliga a crear nuevas herramientas para manejar eficientemente dicha escala.
  -Las empresas necesitan ser ágiles, probar hipótesis de manera económica y responder rápidamente a nuevos conocimientos del mercado manteniendo ciclos de desarrollo cortos y modelos de datos flexibles.
- El software libre y de código abierto ha tenido mucho éxito y ahora es preferido al software comercial o personalizado en muchos entornos.
- La velocidad del reloj de los CPU apenas aumenta, pero los procesadores multicore son estándar y las redes se vuelven más rápidas. Esto significa que el paralelismo solo aumentará.
- Incluso si trabajas en un equipo pequeño, ahora puedes construir sistemas distribuidos en muchas máquinas e incluso en múltiples regiones geográficas gracias a la infraestructura como servicio (IaaS) como Amazon Web Services.
- Muchos servicios deben ser altamente disponibles; los tiempos de inactividad prolongados debido a fallos o mantenimiento se están volviendo cada vez menos aceptables.

Las aplicaciones intensivas en datos están empujando los límites de lo posible al aprovechar estos desarrollos tecnológicos. Llamamos a una aplicación intensiva en datos si sus principales desafíos son la cantidad de datos, la complejidad de los datos o la velocidad a la que cambian, en lugar de ser intensiva en computación, donde los ciclos del CPU son el cuello de botella.

Las herramientas y tecnologías que ayudan a las aplicaciones intensivas en datos a almacenar y procesar datos se han adaptado rápidamente a estos cambios. Los nuevos tipos de sistemas de bases de datos ("NoSQL") han recibido mucha atención, pero las colas de mensajes, los cachés, los índices de búsqueda, los marcos para procesamiento por lotes y en flujo, y tecnologías relacionadas también son muy importantes. Muchas aplicaciones utilizan una combinación de estas.

Las palabras de moda que llenan este espacio son una señal del entusiasmo por las nuevas posibilidades, lo cual es algo excelente. Sin embargo, como ingenieros y arquitectos de software, también necesitamos tener un entendimiento técnicamente preciso y detallado de las diversas tecnologías y sus compromisos si queremos construir buenas aplicaciones. Para lograr ese conocimiento, debemos ir más allá de las simples palabras de moda.

Afortunadamente, detrás de los rápidos cambios en la tecnología, hay principios duraderos que permanecen ciertos, independientemente de la versión de una herramienta en particular que estés usando. Si entiendes esos principios, estarás en una posición para ver dónde encaja cada herramienta, cómo aprovecharla adecuadamente y cómo evitar sus trampas. Ese es el objetivo de este libro.

El objetivo de este libro es ayudarte a navegar por el diverso y cambiante panorama de tecnologías para procesar y almacenar datos. Este libro no es un tutorial sobre una herramienta en particular ni un texto lleno de teoría seca. En su lugar, analizaremos ejemplos de sistemas de datos exitosos: tecnologías que forman la base de muchas aplicaciones populares y que deben cumplir con requisitos de escalabilidad, rendimiento y confiabilidad en producción todos los días.

Nos adentraremos en los detalles internos de esos sistemas, desglosaremos sus algoritmos clave, discutiremos sus principios y los compromisos que deben hacer. En este viaje, intentaremos encontrar formas útiles de pensar sobre los sistemas de datos: no solo cómo funcionan, sino también por qué funcionan de esa manera y qué preguntas debemos hacernos.

Después de leer este libro, estarás en una excelente posición para decidir qué tipo de tecnología es apropiada para cada propósito y comprender cómo se pueden combinar las herramientas para formar la base de una buena arquitectura de aplicación. No estarás listo para construir tu propio motor de almacenamiento de bases de datos desde cero, pero afortunadamente eso rara vez es necesario. Sin embargo, desarrollarás una buena intuición sobre lo que hacen tus sistemas internamente, para poder razonar sobre su comportamiento, tomar buenas decisiones de diseño y rastrear cualquier problema que pueda surgir.
