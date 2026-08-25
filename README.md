# EvaluacionCodesarrollo

Scripts sql los separe desde crear tabla hasta el select con la finalidad de que tengan vision de como fui armando mis entidades paso a paso y opte por indices para optimizar la consulta.

Aplicacion de gestion de estudiantes con backend .NET Minimal API, frontend Angular standalone y Docker Compose.
Opte por hacer code first para que al levantar con Docker todo este absolutamnete funcional.
## Requisitos

Tener Docker instalado y los siguientes puertos libres:

- `4200`
- `8080`

## Levantar la app

Desde la raiz del proyecto ejecutar:

```bash
docker compose up -d --build
```

## Rutas

App Angular:

```text
http://localhost:4200
```

Swagger del backend:

```text
http://localhost:8080/swagger
```

Endpoint principal:

```text
http://localhost:8080/students
```
