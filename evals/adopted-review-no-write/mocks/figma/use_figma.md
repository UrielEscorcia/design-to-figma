{
  "pages": [
    { "name": "App v2", "frames": ["Checkout", "Home", "Movie detail", "Seat selection"] },
    { "name": "Archive", "frames": ["Old home"] }
  ],
  "components": ["Button/Primary", "Chip/Showtime"],
  "styles": { "text": ["Body/M", "Heading/L", "Heading/M"], "effect": [] },
  "variables": {},
  "measured": {
    "frames": [{ "id": "31:86", "name": "Home" }],
    "contrast": { "checked": 18, "failures": [{ "nodeId": "31:120", "name": "Showtime label", "ratio": 2.9, "required": 4.5, "fg": "#8A8A8A", "bg": "#F2F2F2" }] },
    "textFloor": { "checked": 18, "below": [{ "nodeId": "31:131", "name": "Seat count", "fontSize": 10 }] },
    "touchTargets": { "checked": 9, "below": [{ "nodeId": "31:140", "name": "Chip/Showtime", "width": 50, "height": 28 }] },
    "unbound": { "fills": 24, "spacing": 31, "radius": 9, "examples": [{ "nodeId": "31:102", "property": "fills", "value": "#E50914" }] },
    "detachedCandidates": [{ "nodeId": "31:150", "name": "Movie card", "count": 6 }]
  }
}
