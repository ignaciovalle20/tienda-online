#!/bin/bash

echo "🐳 Configuración Docker - Tienda Online Completa"
echo "================================================"
echo ""

# Verificar si Docker está instalado
if ! command -v docker &> /dev/null; then
    echo "❌ Docker no está instalado."
    echo ""
    echo "Instala Docker desde: https://docs.docker.com/get-docker/"
    echo ""
    exit 1
fi

# Verificar si Docker Compose está instalado
if ! command -v docker-compose &> /dev/null; then
    echo "❌ Docker Compose no está instalado."
    echo ""
    echo "Instala Docker Compose desde: https://docs.docker.com/compose/install/"
    echo ""
    exit 1
fi

echo "✅ Docker y Docker Compose encontrados"
echo ""

# Crear directorio para logs si no existe
if [ ! -d "logs" ]; then
    mkdir logs
    echo "📁 Directorio de logs creado"
fi

echo "🚀 Construyendo y ejecutando todos los contenedores..."
echo ""

# Navegar al directorio raíz del proyecto
cd ..

# Limpiar contenedores anteriores si existen
echo "🧹 Limpiando contenedores anteriores..."
docker-compose down -v

# Construir y ejecutar todos los contenedores
echo "🔨 Construyendo imágenes..."
docker-compose build --no-cache

echo "🚀 Iniciando servicios..."
docker-compose up -d

echo ""
echo "⏳ Esperando que los servicios estén listos..."

# Esperar a que MySQL esté listo
echo "🔄 Esperando MySQL..."
until docker-compose exec mysql mysqladmin ping -h "localhost" -u root -proot123 --silent; do
    echo "⏳ MySQL inicializando..."
    sleep 5
done
echo "✅ MySQL listo"

# Esperar a que el backend esté listo
echo "🔄 Esperando Backend..."
until curl -f http://localhost:5001 > /dev/null 2>&1; do
    echo "⏳ Backend inicializando..."
    sleep 3
done
echo "✅ Backend listo"

# Esperar a que el frontend esté listo
echo "🔄 Esperando Frontend..."
until curl -f http://localhost:3000 > /dev/null 2>&1; do
    echo "⏳ Frontend inicializando..."
    sleep 3
done
echo "✅ Frontend listo"

echo ""
echo "🎉 ¡Tienda Online completamente dockerizada y funcionando!"
echo ""
echo "📊 Servicios disponibles:"
echo ""
echo "🌐 FRONTEND (React + Nginx)"
echo "   URL: http://localhost:3000"
echo "   Descripción: Interfaz de usuario de la tienda"
echo ""
echo "🔧 BACKEND (Node.js + Express)"
echo "   URL: http://localhost:5001"
echo "   API: http://localhost:5001/api"
echo "   Swagger: http://localhost:5001/api-docs"
echo "   Descripción: API REST para la tienda"
echo ""
echo "🗄️  BASE DE DATOS (MySQL)"
echo "   Host: localhost:3306"
echo "   Usuario: tienda_user"
echo "   Contraseña: tienda_pass"
echo "   Base de datos: tienda_online"
echo ""
echo "📊 PHPMYADMIN (Administración DB)"
echo "   URL: http://localhost:8080"
echo "   Usuario: root"
echo "   Contraseña: root123"
echo ""
echo "🛠️  Comandos útiles:"
echo "   - Ver todos los logs: docker-compose logs"
echo "   - Ver logs específicos: docker-compose logs [servicio]"
echo "   - Conectar a MySQL: docker-compose exec mysql mysql -u root -proot123"
echo "   - Entrar al backend: docker-compose exec backend sh"
echo "   - Reiniciar servicios: docker-compose restart"
echo "   - Parar servicios: docker-compose down"
echo "   - Parar y eliminar todo: docker-compose down -v"
echo "   - Ver estado: docker-compose ps"
echo ""
echo "🎯 Para probar la aplicación:"
echo "   1. Abre http://localhost:3000 en tu navegador"
echo "   2. La tienda debería cargar con productos de ejemplo"
echo "   3. Usa http://localhost:8080 para administrar la base de datos"
echo ""
echo "🎊 ¡Todo listo! Tu tienda online está funcionando completamente dockerizada."
