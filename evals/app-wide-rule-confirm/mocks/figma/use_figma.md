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
  "reach": {
    "variable": "Radius/rounded/md",
    "boundNodes": 23,
    "boundTo": [
      { "component": "Button/Primary", "instances": 9, "screens": ["Checkout", "Login", "Services"] },
      { "component": "Button/Secondary", "instances": 5, "screens": ["Checkout", "Services"] },
      { "node": "Service card", "count": 6, "screen": "Services" },
      { "node": "Summary panel", "count": 3, "screen": "Checkout" }
    ]
  }
}
