# Evaluación Final – Módulo 05: Bases de Datos Relacionales

Desarrollo completo de la evaluación final del módulo 05, donde se trabajan consultas SQL y normalización de datos utilizando PostgreSQL.


## Parte 1 – Consultas SQL

### Creación de tablas base y carga de datos

Se crearon las tablas `reparto_soltera_otra_vez` y `reparto_papi_ricky` con sus respectivos datos desde Visual Studio Code y luego se ejecutan en pgAdmin.

**Script base en VS Code:**

![Script base VSC](img/01.1-parte-1-scriptbase-vsc.png)

**Ejecución en pgAdmin:**

![Script base pgAdmin](img/01.2-parte-1-scriptbase-pgadmin.png)

**Verificación de datos cargados:**

![Verificación base](img/01.3-verificacion-base-pgadmin.png)


### Consulta 1  

**Actores que participaron en ambas teleseries**, mostrando el sueldo en cada un8 y el sueldo total.

![Consulta 1](img/02.1-parte-1-colsuta-1.png)


### Consulta 2  

**Actores que participaron exclusivamente en _Soltera otra vez_** y que tienen un sueldo mayor a 90.

![Consulta 2](img/02.2-parte-1-colsuta-2.png)


### Consulta 3  

**Actores que participaron solo en una teleserie (no en ambas)** y que tienen un sueldo inferior a 85.

![Consulta 3](img/02.3-parte-1-colsuta-3.png)



## Parte 2 – Normalización y Modelo Relacional

### Diagrama Entidad Relación

El siguiente diagrama representa el modelo Entidad Relación utilizado en la Parte 2, mostrando la relación entre actores, teleseries y la tabla intermedia reparto_actores.

![Diagrama ER](er/03-diagrama.png)


### Creación de tablas normalizadas

Se crean las tablas normalizadas:
- `actores`
- `teleseries`
- `reparto_actores`

Estas tablas permiten eliminar redundancia y manejar correctamente las relaciones entre actores y teleseries.

![Creación tablas](img/04.1-creacion-tablas.png)


### Verificación de tablas creadas

Se verifica que las tablas contienen los datos correctamente.

**Tabla actores:**

![Verificación actores](img/04.2-verificacion-tabla-1.png)


**Tabla teleseries:**

![Verificación teleseries](img/04.3-verificacion-tabla-2.png)


**Tabla reparto_actores:**

![Verificación reparto_actores](img/04.4-verificacion-tabla-3.png)



## Consulta Final

Se realiza una consulta que muestra **los actores de reparto por teleserie**, excluyendo protagonistas y secundarios.

![Consulta final](img/04.5-consulta-final.png)


## Archivos

- `er/` - Diagrama ER completado
- `img/` - Las imágenes de cada paso
- `evaluacion.sql` - Desarrollo de datos
- `README.md` - Este archivo


## Autor

Patricio Valenzuela Henríquez


## Repositorio

https://github.com/PATRICIORVH/modulo-05-evaluacion-final