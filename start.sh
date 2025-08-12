#!/bin/bash

echo "🛍️  Iniciando Tienda Online"
echo "=========================="
echo ""

# Verificar si las dependencias están instaladas
if [ ! -d "node_modules" ]; then
    echo "📦 Instalando dependencias del proyecto raíz..."
    npm install
fi

if [ ! -d "backend/node_modules" ]; then
    echo "📦 Instalando dependencias del backend..."
    cd backend && npm install && cd ..
fi

if [ ! -d "frontend/node_modules" ]; then
    echo "📦 Instalando dependencias del frontend..."
    cd frontend && npm install && cd ..
fi

echo ""
echo "🚀 Iniciando aplicación..."
echo ""
echo "📍 Backend: http://localhost:5000"
echo "📍 Frontend: http://localhost:3000"
echo ""
echo "Para detener la aplicación, presiona Ctrl+C"
echo ""

# Iniciar backend y frontend simultáneamente
npm run dev
