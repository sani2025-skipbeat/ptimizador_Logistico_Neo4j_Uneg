MATCH (n) DETACH DELETE n;

MERGE (wh1:Almacen {nombre: 'CD Puerto Ordaz', capacidad_max: 100})
MERGE (i1:Interseccion {nombre: 'Cruce Alta Vista'})
MERGE (i2:Interseccion {nombre: 'Cruce Unare'})
MERGE (p1:PuntoEntrega {nombre: 'Farmatodo', demanda: 20})
MERGE (p2:PuntoEntrega {nombre: 'Orinokia Mall', demanda: 40});

MATCH (a:Almacen {nombre: 'CD Puerto Ordaz'}), (i:Interseccion {nombre: 'Cruce Alta Vista'})
MERGE (a)-[r:CONECTA_A]->(i)
SET r.distancia = 5.0, r.trafico = 1.2, r.costo = 5.0 * 1.2;

MATCH (i1:Interseccion {nombre: 'Cruce Alta Vista'}), (i2:Interseccion {nombre: 'Cruce Unare'})
MERGE (i1)-[r:CONECTA_A]->(i2)
SET r.distancia = 3.5, r.trafico = 1.8, r.costo = 3.5 * 1.8;

MATCH (i2:Interseccion {nombre: 'Cruce Unare'}), (p:PuntoEntrega {nombre: 'Farmatodo'})
MERGE (i2)-[r:CONECTA_A]->(p)
SET r.distancia = 2.0, r.trafico = 1.3, r.costo = 2.0 * 1.3;

MATCH (i1:Interseccion {nombre: 'Cruce Alta Vista'}), (p:PuntoEntrega {nombre: 'Orinokia Mall'})
MERGE (i1)-[r:CONECTA_A]->(p)
SET r.distancia = 1.5, r.trafico = 1.1, r.costo = 1.5 * 1.1;

RETURN "Grafo cargado correctamente";