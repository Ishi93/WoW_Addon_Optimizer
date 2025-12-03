# EmblemOptimizerPro

![Version](https://img.shields.io/badge/version-1.0.0-blue.svg)
![Game](https://img.shields.io/badge/WoW-3.3.5a%20WotLK-purple)

**EmblemOptimizerPro** es un addon para *World of Warcraft: Wrath of the Lich King (3.3.5a)* diseñado para ayudarte a visualizar, gestionar y optimizar el uso de tus emblemas de forma rápida y eficiente.

Ideal para jugadores que hacen PvE, farmean heroicas o simplemente quieren llevar un control claro y accesible de sus emblemas.

---

## 📸 Capturas de pantalla

### Ventana principal
<img src="EmblemOptimizerPro/assets/images/image_1.png" width="480"/>

### Interfaz limpia y profesional
<img src="EmblemOptimizerPro/assets/images/image_2.png" width="480"/>

---

## 🎯 Características

- ✅ Ventana elegante y profesional arrastrable  
- ✅ Muestra cuántos Emblemas de Triunfo tienes  
- ✅ Botón **Actualizar** para refrescar la información  
- ✅ Botón **Convertir Máximo** (preparado para futuras integraciones)  
- ✅ La ventana recuerda su posición incluso después de /reload  
- ✅ Sistema modular (UI + lógica + configuración separadas)  
- ✅ Compatible al 100% con WoW 3.3.5a  
- 🚧 Próximas funciones: automatización con vendedores, conversión real de emblemas, alertas y más  

---

## 📥 Instalación

1. Descarga la carpeta **EmblemOptimizerPro** o el archivo ZIP desde este repositorio.  
2. Extrae el contenido en:

```
World of Warcraft 3.3.5a
└── Interface
    └── AddOns
        └── EmblemOptimizerPro
```

3. Asegúrate de que la estructura queda así:

```
AddOns/
 └── EmblemOptimizerPro/
      ├── EmblemOptimizerPro.toc
      ├── main.lua
      ├── UI.lua
      ├── config.lua
      ├── embeds.xml
      └── assets/
```

4. Inicia el juego y marca el addon en el menú **AddOns**.

---

## 🧪 Cómo usarlo

### 🔹 Abrir la ventana
Escribe:

```
/eop
```

### 🔹 Actualizar emblemas
Presiona el botón **Actualizar**.

### 🔹 Convertir máximo
Presiona **Convertir Máximo** (actualmente solo muestra información hasta añadir la funcionalidad final).

---

## ⚙️ Estructura del proyecto

```
EmblemOptimizerPro
│── EmblemOptimizerPro.toc      → Archivo del addon para WoW
│── main.lua                    → Lógica principal
│── UI.lua                      → Interfaz de usuario
│── config.lua                  → Guardado de posición y ajustes
│── embeds.xml                  → Carga ordenada de scripts
└── assets
     └── images
         ├── image_1.png
         └── image_2.png
```

---

## 📌 Requisitos

- Cliente **World of Warcraft 3.3.5a (Wrath of the Lich King)**  
- ScriptErrors activado si deseas ver los errores en desarrollo:

```
/console scriptErrors 1
```

---

## 👤 Autor

**Jesús “Bermyk” Moreno**  
Desarrollador, técnico y formador.

---

## 🛡️ Licencia

Este proyecto se distribuye bajo la licencia MIT.  
Puedes usarlo libremente, modificarlo y adaptarlo.

---

## 🌟 ¿Quieres contribuir?

¡Las PRs están abiertas!  
Puedes mejorar la lógica de conversión, optimizar UI, añadir funciones o proponer ideas.

```
git clone https://github.com/Ishi93/WoW_Addon_Optimizer.git
```

---

⭐ Si te gusta este addon, dale una estrella en GitHub.
