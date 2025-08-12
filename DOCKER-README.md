# 🐳 Tienda Online - Configuración Docker Completa

Esta aplicación está completamente dockerizada con todos sus servicios (Frontend, Backend, Base de Datos y Administración).

## 🚀 Inicio Rápido

### Opción 1: Configuración Automática (Recomendado)
```bash
cd database/
./docker-setup.sh
```

### Opción 2: Configuración Manual
```bash
# Desde la raíz del proyecto
docker-compose up -d --build
```

## 📋 Servicios Incluidos

| Servicio | Tecnología | Puerto | URL | Descripción |
|----------|------------|--------|-----|-------------|
| **Frontend** | React + Nginx | 3000 | http://localhost:3000 | Interfaz de usuario |
| **Backend** | Node.js + Express | 5001 | http://localhost:5001 | API REST |
| **API Docs** | Swagger UI | 5001 | http://localhost:5001/api-docs | Documentación interactiva |
| **Base de Datos** | MySQL 8.0 | 3306 | localhost:3306 | Almacenamiento de datos |
| **phpMyAdmin** | Web Admin | 8080 | http://localhost:8080 | Administración de BD |

## 🔐 Credenciales de Acceso

### Base de Datos MySQL
- **Host**: localhost:3306
- **Usuario**: `tienda_user`
- **Contraseña**: `tienda_pass`
- **Base de datos**: `tienda_online`
- **Root**: `root` / `root123`

### phpMyAdmin
- **URL**: http://localhost:8080
- **Usuario**: `root`
- **Contraseña**: `root123`

## 🛠️ Comandos Útiles

### Gestión de Servicios
```bash
# Ver estado de todos los servicios
docker-compose ps

# Ver logs de todos los servicios
docker-compose logs

# Ver logs de un servicio específico
docker-compose logs frontend
docker-compose logs backend
docker-compose logs mysql

# Reiniciar un servicio
docker-compose restart backend

# Reiniciar todos los servicios
docker-compose restart

# Parar todos los servicios
docker-compose down

# Parar y eliminar volúmenes (⚠️ borra datos de BD)
docker-compose down -v
```

### Acceso a Contenedores
```bash
# Conectar a MySQL directamente
docker-compose exec mysql mysql -u root -proot123

# Entrar al contenedor del backend
docker-compose exec backend sh

# Entrar al contenedor del frontend
docker-compose exec frontend sh

# Entrar al contenedor de MySQL
docker-compose exec mysql bash
```

### Desarrollo y Debug
```bash
# Reconstruir imágenes (después de cambios en Dockerfiles)
docker-compose build --no-cache

# Reconstruir y reiniciar servicios
docker-compose up -d --build

# Ver uso de recursos
docker stats

# Limpiar sistema Docker (liberar espacio)
docker system prune -f
```

## 🏗️ Arquitectura de la Aplicación

```
┌─────────────────┐    ┌─────────────────┐    ┌─────────────────┐
│                 │    │                 │    │                 │
│    Frontend     │◄──►│     Backend     │◄──►│     MySQL       │
│  (React+Nginx)  │    │ (Node.js+Express│    │   (Database)    │
│   Port: 3000    │    │   Port: 5000)   │    │   Port: 3306    │
│                 │    │                 │    │                 │
└─────────────────┘    └─────────────────┘    └─────────────────┘
                                │
                                ▼
                       ┌─────────────────┐
                       │                 │
                       │   phpMyAdmin    │
                       │  (DB Admin UI)  │
                       │   Port: 8080    │
                       │                 │
                       └─────────────────┘
```

## 📂 Estructura de Archivos Docker

```
tienda-online/
├── docker-compose.yml          # Configuración principal
├── frontend/
│   ├── Dockerfile             # Imagen React + Nginx
│   ├── nginx.conf             # Configuración Nginx
│   └── .dockerignore          # Archivos a ignorar
├── backend/
│   ├── Dockerfile             # Imagen Node.js
│   ├── config.env             # Variables de entorno
│   ├── healthcheck.js         # Script de health check
│   └── .dockerignore          # Archivos a ignorar
└── database/
    ├── Dockerfile             # Imagen MySQL
    ├── my.cnf                 # Configuración MySQL
    ├── schema.sql             # Script de inicialización
    └── docker-setup.sh        # Script de configuración
```

## 🔧 Configuración Avanzada

### Variables de Entorno

El backend usa las siguientes variables (definidas en `backend/config.env`):
```env
DB_HOST=mysql
DB_PORT=3306
DB_USER=tienda_user
DB_PASSWORD=tienda_pass
DB_NAME=tienda_online
PORT=5000
NODE_ENV=production
```

### Volúmenes y Persistencia
- **mysql_data**: Volumen persistente para datos de MySQL
- **./database/logs**: Logs de MySQL mapeados al host

### Health Checks
- **MySQL**: Verifica conectividad con `mysqladmin ping`
- **Backend**: Verifica respuesta HTTP en el endpoint `/`

## 🐛 Troubleshooting

### Problemas Comunes

**1. Error "puerto ya en uso"**
```bash
# Verificar qué proceso usa el puerto
sudo lsof -i :3000
sudo lsof -i :5000

# Parar servicios conflictivos
docker-compose down
```

**2. MySQL no se conecta**
```bash
# Verificar logs de MySQL
docker-compose logs mysql

# Reiniciar MySQL
docker-compose restart mysql
```

**3. Frontend no carga**
```bash
# Verificar logs del frontend
docker-compose logs frontend

# Reconstruir frontend
docker-compose build frontend --no-cache
```

**4. Backend no responde**
```bash
# Verificar logs del backend
docker-compose logs backend

# Verificar conectividad a MySQL desde backend
docker-compose exec backend ping mysql
```

### Comandos de Diagnóstico
```bash
# Verificar estado de todos los servicios
docker-compose ps

# Verificar conectividad de red
docker network ls
docker network inspect tienda-online_tienda_network

# Verificar volúmenes
docker volume ls
docker volume inspect tienda-online_mysql_data
```

## 🎯 Testing de la Aplicación

1. **Frontend**: Abre http://localhost:3000
   - Debería cargar la interfaz de la tienda
   - Verificar que aparezcan productos de ejemplo

2. **Backend**: Prueba http://localhost:5000/api/productos
   - Debería devolver JSON con productos

3. **Base de Datos**: Abre http://localhost:8080
   - Usar credenciales: root/root123
   - Verificar tabla `productos` con datos

## 📊 Monitoreo y Logs

```bash
# Seguir logs en tiempo real
docker-compose logs -f

# Logs específicos con timestamps
docker-compose logs -t backend

# Últimas 100 líneas de logs
docker-compose logs --tail=100 mysql
```

---

¡Tu tienda online está completamente dockerizada y lista para desarrollo o producción! 🚀
