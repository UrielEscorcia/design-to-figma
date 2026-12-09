{
  "pages": [
    { "name": "📋 Brief & Rules", "frames": ["Brief"] },
    { "name": "🎨 Foundations", "frames": ["Colors", "Type"] },
    { "name": "🧩 Components", "frames": ["Button"] },
    { "name": "📱 Screens", "frames": ["Checkout", "Login", "Services"] }
  ],
  "components": ["Button/Primary", "Button/Secondary"],
  "styles": { "text": ["Body/M", "Heading/L"], "effect": [] },
  "variables": { "Primitives": { "blue/700": { "Light": "#1F3A5F" } }, "Radius": { "rounded/md": { "Light": 8 }, "rounded/sm": { "Light": 4 } } },
  "textNodes": [
    { "screen": "Login", "nodeId": "10:5", "name": "Subtitle", "characters": "Ingrese su correo para continuar" },
    { "screen": "Login", "nodeId": "10:7", "name": "Helper", "characters": "¿Olvidó su contraseña?" },
    { "screen": "Services", "nodeId": "11:5", "name": "Title", "characters": "Elija su servicio" },
    { "screen": "Services", "nodeId": "11:9", "name": "Empty state", "characters": "Usted no tiene citas próximas" },
    { "screen": "Checkout", "nodeId": "12:5", "name": "Title", "characters": "Confirme su cita" },
    { "screen": "Checkout", "nodeId": "12:8", "name": "Note", "characters": "Le enviaremos un recordatorio" }
  ],
  "componentText": [{ "component": "Button/Primary", "text": "Continuar" }]
}
