# Capítulo 3. Almacenamiento y recuperación

_Wer Ordnung hält, ist nur zu faul zum Suchen._

_(Si mantienes las cosas ordenadas, es que te da pereza ir a buscar)._

Proverbio alemán

![Chapter 3 banner](../images/chapter3/chapter3.png)

En el nivel más fundamental, una base de datos tiene que hacer dos cosas: cuando le das unos datos, debe almacenarlos, y cuando vuelves a pedírselos más tarde, debe devolvértelos.

En el Capítulo 2 tratamos los modelos de datos y los lenguajes de consulta, es decir, el formato en el que tú (el desarrollador de la aplicación) le das a la base de datos tus datos, y el mecanismo mediante el cual puedes volver a pedírselos más tarde. En este capítulo hablaremos de lo mismo desde el punto de vista de la base de datos: cómo podemos almacenar los datos que nos dan, y cómo podemos volver a encontrarlos cuando nos los pidan.

¿Por qué debería importarte a ti, como desarrollador de aplicaciones, cómo gestiona internamente la base de datos el almacenamiento y la recuperación? Probablemente no vas a implementar tu propio motor de almacenamiento desde cero, perosí necesitas seleccionar un motor de almacenamiento que sea adecuado para tu aplicación, de entre los muchos que hay disponibles. Para ajustar un motor de almacenamiento para que funcione bien con tu tipo de carga de trabajo, necesitas tener una idea aproximada de lo que hace el motor de almacenamiento bajo el capó.

En concreto, hay una gran diferencia entre los motores de almacenamiento optimizados para cargas de trabajo transaccionales y los optimizados para analítica. Exploraremos esa distinción más adelante en "¿Procesamiento transaccional o analítica?", y en "Almacenamiento orientado a columnas" hablaremos de una familia de motores de almacenamiento optimizados para la analítica.

Sin embargo, primero empezaremos este capítulo hablando de los motores de almacenamiento que se utilizan en los tipos de bases de datos con los que probablemente estés familiarizado: las bases de datos relacionales tradicionales, y también la mayoría de las llamadas bases de datos NoSQL. Examinaremos dos familias de motores de almacenamiento: los motores de almacenamiento con estructura de registro y los motores de almacenamiento orientados a páginas, como los árboles B.
