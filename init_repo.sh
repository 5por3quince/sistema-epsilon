#!/bin/bash

# =============================================================================
# CONFIGURACIÓN DEL PROYECTO - SISTEMA ÉPSILON
# =============================================================================
GITHUB_USER="TU_USUARIO_DE_GITHUB"
REPO_NAME="sistema-epsilon"

echo "🚀 Inicializando la estructura profesional para el Sistema Épsilon..."

# 1. Crear Estructura de Carpetas Locales
mkdir -p .github/workflows
mkdir -p backend-telemetry/src/{config,controllers,middleware,models,routes}
mkdir -p frontend-teacher-dashboard/src/{components,hooks,pages,styles}
mkdir -p game-client-unity/Assets/_Project/{Animations,Prefabs,Scenes,Scripts,UI}
mkdir -p game-client-unity/Assets/_Project/Scripts/{Core,Tools,Gameplay,Network}
mkdir -p game-client-unity/Assets/ThirdParty
mkdir -p game-client-unity/{ProjectSettings,WebGLTemplates}

# 2. Crear Archivos Estructurales .gitkeep para forzar el rastreo de Git
echo "📂 Creando marcadores de posición (.gitkeep)..."
find . -type d -empty -not -path "./.git*" -exec touch {}/.gitkeep \;

# 3. Inicializar Repositorio Git Local
echo "🌿 Inicializando repositorio Git local..."
git init

# Crear un archivo README preliminar
cat <<'INNER_EOF' > README.md
# Sistema Épsilon

Plataforma educativa e inmersiva de gamificación profesional para la prevención de riesgos, desarrollada en colaboración con las directrices de Protección Civil.

## Arquitectura del Proyecto
- **backend-telemetry/**: API Node.js/TypeScript para la analítica anónima del aula.
- **frontend-teacher-dashboard/**: Panel web sincróno en Next.js para el control del docente.
- **game-client-unity/**: Cliente del videojuego optimizado para WebGL.
INNER_EOF

# Agregar configuración básica de exclusiones para Unity y Web
cat <<'INNER_EOF' > .gitignore
# Unity
/[Aa]sset/[Tt]hird[Pp]arty/
/[Bb]uild/
/[Bb]uilds/
/[Ll]ibrary/
/[Ex]ternal[Bb]uildSystem/
/[Ll]ocal[Cc]ache/
/[Oo]bj/
/[Mm]emoryCaptures/
/[Vv]ersionControl/
.vs/
.gradle/
ExportedObj/
.consulo/
*.csproj
*.unityproj
*.sln
*.suo
*.tmp
*.user
*.userprefs
*.pidb
*.booproj
*.svd
*.pdb
*.mdb
*.opendb
*.VC.db

# Node / Next.js
node_modules/
.next/
dist/
.env
.env.local
*.log
INNER_EOF

# 4. Confirmación de archivos locales
git add .
git commit -m "chore: estructura inicial de directorios y configuración del Sistema Épsilon"

# 5. Vinculación y subida a GitHub
echo "🌐 Vinculando con el servidor de GitHub..."
git branch -M main

if command -v gh &> /dev/null
then
    echo "🤖 Detectada GitHub CLI. Creando repositorio remoto de forma automática..."
    gh repo create $REPO_NAME --public --source=. --remote=origin --push
else
    echo "⚠️  GitHub CLI no detectada."
    echo "👉 POR FAVOR: Crea un repositorio vacío llamado '$REPO_NAME' en tu cuenta web de GitHub."
    echo "Una vez creado, ejecuta los siguientes comandos en esta terminal para subir las carpetas:"
    echo ""
    echo "    git remote add origin https://github.com/$GITHUB_USER/$REPO_NAME.git"
    echo "    git push -u origin main"
    echo ""
fi

echo "✅ ¡Proceso finalizado!"
