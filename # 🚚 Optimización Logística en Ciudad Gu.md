# 🚚 Optimización Logística en Ciudad Guayana con Neo4j

Este proyecto implementa una solución de inteligencia de grafos para optimizar la red de distribución logística en Puerto Ordaz, Venezuela. Utiliza **Neo4j** y la librería **Graph Data Science (GDS)** para calcular rutas eficientes considerando variables dinámicas como el tráfico y la demanda de los clientes.

## 📊 Modelo de Datos
El grafo consta de tres tipos principales de nodos:
* **Almacen**: Centros de distribución con capacidad máxima definida.
* **Interseccion**: Puntos viales estratégicos en la ciudad (ej. Cruce Alta Vista, Cruce Unare).
* **PuntoEntrega**: Clientes finales con requerimientos de demanda específicos (ej. Farmatodo, Orinokia Mall).

Las relaciones `CONECTA_A` poseen propiedades de **distancia (km)**, **tráfico** y un **costo logístico** calculado.

## 🛠️ Instalación y Configuración

1. **Requisitos**: Tener [Neo4j Desktop](https://neo4j.com/download/) instalado.
2. **Plugins**: Instalar **APOC** y **Graph Data Science (GDS)** desde la pestaña de Plugins de tu base de datos.
3. **Carga de Datos**: Ejecutar los scripts de creación de nodos y relaciones proporcionados en el archivo `.cypher`.

## 🔍 Diccionario de Consultas Complejas

### 1. Análisis de Capacidad vs. Demanda
Calcula si el almacén central puede cubrir la demanda de sus clientes cercanos.
* **Técnica**: Subconsultas (`CALL {}`).

### 2. Simulación de Escenarios de Tráfico
Estima el impacto de incrementos del 50% o 100% en el tráfico global.
* **Técnica**: Operador `UNWIND`.

### 3. Reporte de Rutas Multietapa
Lista de forma agrupada todos los destinos alcanzables desde el CD.
* **Técnica**: Función `collect`.

### 4. Cálculo de Costo Acumulado
Suma el costo de cada tramo en rutas largas para transparencia operativa.
* **Técnica**: Función `reduce`.

### 5. Identificación de Nodos Críticos
Clasifica intersecciones según su importancia estratégica en la red.
* **Técnica**: Agregación por grado de nodo y estructuras `CASE`.

## 🚀 Optimización Avanzada (Plus GDS)
El proyecto utiliza **Proyecciones de Grafo en Memoria** para ejecutar el **Algoritmo de Dijkstra** en tiempo real.

**Comando de Proyección:**
```cypher
CALL gds.graph.project(
  'ProyectoUNEG',
  ['Almacen', 'Interseccion', 'PuntoEntrega'],
  'CONECTA_A',
  { relationshipProperties: ['distancia', 'costo'] }
);