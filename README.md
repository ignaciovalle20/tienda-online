# 🛍️ Tienda Online

Una tienda online básica desarrollada con React, Node.js y MySQL. Permite mostrar productos, agregar al carrito y realizar pedidos de forma sencilla.

## 🚀 Características

- **Frontend moderno**: Interfaz desarrollada en React con diseño responsivo
- **Backend robusto**: API REST con Node.js y Express
- **Base de datos**: MySQL para almacenar productos, pedidos y usuarios
- **Carrito de compras**: Funcionalidad completa de carrito con gestión de cantidades
- **Checkout**: Proceso de compra con validación de formularios
- **Diseño responsive**: Compatible con dispositivos móviles y desktop

## 📋 Requisitos Previos

Antes de ejecutar este proyecto, asegúrate de tener instalado:

- [Node.js](https://nodejs.org/) (versión 14 o superior)
- [MySQL](https://www.mysql.com/) (versión 5.7 o superior)
- npm (viene incluido con Node.js)

## 🛠️ Instalación

### 1. Clonar el repositorio
```bash
git clone <url-del-repositorio>
cd tienda-online
```

### 2. Configurar la base de datos

#### Instalar MySQL (si no lo tienes)
- **macOS**: `brew install mysql`
- **Ubuntu**: `sudo apt-get install mysql-server`
- **Windows**: Descargar desde https://dev.mysql.com/downloads/mysql/

#### Crear la base de datos
```bash
# Iniciar MySQL
mysql -u root -p

# Ejecutar el script de esquema
source database/schema.sql
```

O directamente desde la terminal:
```bash
mysql -u root -p < database/schema.sql
```

### 3. Configurar el Backend

```bash
cd backend

# Instalar dependencias
npm install

# Configurar variables de entorno
# Edita el archivo config.env con tus credenciales de MySQL
cp config.env.example config.env
```

Edita `backend/config.env` con tus credenciales:
```env
PORT=5000
DB_HOST=localhost
DB_PORT=3306
DB_USER=root
DB_PASSWORD=tu_password_mysql
DB_NAME=tienda_online
JWT_SECRET=tu_clave_secreta_jwt
```

### 4. Configurar el Frontend

```bash
cd ../frontend

# Instalar dependencias
npm install
```

## ▶️ Ejecución

### 1. Iniciar el Backend
```bash
cd backend
npm run dev
```
El servidor estará disponible en: http://localhost:5000

### 2. Iniciar el Frontend
```bash
cd frontend
npm start
```
La aplicación estará disponible en: http://localhost:3000

## 📁 Estructura del Proyecto

```
tienda-online/
├── backend/
│   ├── index.js                 # Servidor principal
│   ├── package.json            # Dependencias del backend
│   └── config.env              # Variables de entorno
├── frontend/
│   ├── public/                 # Archivos públicos
│   ├── src/
│   │   ├── components/         # Componentes React
│   │   │   ├── Header.js       # Navegación
│   │   │   ├── ProductList.js  # Lista de productos
│   │   │   ├── ProductDetail.js# Detalle del producto
│   │   │   ├── Cart.js         # Carrito de compras
│   │   │   └── Checkout.js     # Proceso de compra
│   │   ├── App.js              # Componente principal
│   │   └── index.js            # Punto de entrada
│   └── package.json            # Dependencias del frontend
├── database/
│   ├── schema.sql              # Esquema de la base de datos
│   └── README.md               # Documentación de BD
└── README.md                   # Este archivo
```

## 🗄️ Base de Datos

El proyecto incluye las siguientes tablas:

- **productos**: Catálogo de productos
- **usuarios**: Información de usuarios (opcional)
- **pedidos**: Pedidos realizados
- **pedido_items**: Items específicos de cada pedido

La base de datos se puebla automáticamente con productos de ejemplo.

## 🌐 API Endpoints

### Productos
- `GET /api/productos` - Obtener todos los productos
- `GET /api/productos/:id` - Obtener un producto específico

### Pedidos
- `POST /api/pedidos` - Crear un nuevo pedido

## 🎨 Características del Frontend

- **Lista de productos**: Con filtros por categoría
- **Detalle de producto**: Vista completa con selector de cantidad
- **Carrito**: Gestión completa de productos (agregar, modificar, eliminar)
- **Checkout**: Formulario de pedido con validaciones
- **Responsive**: Diseño adaptable para móviles y desktop
- **UX moderna**: Interfaz intuitiva con animaciones y transiciones

## 🔧 Personalización

### Agregar nuevos productos
1. Conecta a MySQL: `mysql -u root -p`
2. Usa la base de datos: `USE tienda_online;`
3. Inserta productos: 
```sql
INSERT INTO productos (nombre, descripcion, precio, imagen_url, categoria, stock) 
VALUES ('Nuevo Producto', 'Descripción', 29.99, 'url_imagen', 'Categoría', 10);
```

### Modificar estilos
Los estilos están organizados por componente en archivos `.css` separados dentro de `frontend/src/components/`.

### Agregar funcionalidades
- El backend está preparado para agregar autenticación de usuarios
- Se puede extender para incluir sistema de reviews
- Posibilidad de agregar métodos de pago

## 🐛 Solución de Problemas

### Error de conexión a MySQL
- Verifica que MySQL esté ejecutándose
- Confirma las credenciales en `config.env`
- Asegúrate de que la base de datos `tienda_online` exista

### Error CORS en el frontend
- Verifica que el backend esté ejecutándose en el puerto 5000
- El backend ya incluye configuración CORS

### Productos no cargan
- Revisa la consola del navegador para errores
- Verifica que el backend esté conectado a la base de datos
- Confirma que la tabla `productos` tenga datos

## 📝 TODO / Mejoras Futuras

- [ ] Autenticación de usuarios
- [ ] Sistema de reviews y calificaciones
- [ ] Integración de pagos (Stripe, PayPal)
- [ ] Panel de administración
- [ ] Búsqueda avanzada de productos
- [ ] Wishlist/Lista de deseos
- [ ] Notificaciones por email
- [ ] Sistema de cupones y descuentos

## 🤝 Contribuir

1. Fork el proyecto
2. Crea una rama para tu feature (`git checkout -b feature/AmazingFeature`)
3. Commit tus cambios (`git commit -m 'Add some AmazingFeature'`)
4. Push a la rama (`git push origin feature/AmazingFeature`)
5. Abre un Pull Request

## 📄 Licencia

Este proyecto está bajo la Licencia MIT. Ver el archivo `LICENSE` para más detalles.

## 👨‍💻 Autor

Desarrollado como proyecto educativo para demostrar una tienda online básica con tecnologías modernas.

---

¡Gracias por usar esta tienda online! 🚀
