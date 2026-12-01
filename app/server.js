const express = require('express');
const app = express();

//reads the port given by the environement (docker or aws ) otherwise it uses 3000 in local
const PORT = process.env.PORT || 3000;

//principale route verifies if api responds and shows the actif envr
app.get('/', (req, res) => {
  res.json({ 
    message: 'API running', 
    environment: process.env.NODE_ENV || 'development' 
  });
});

// Route de santé (Healthcheck) interrogée par Docker et AWS Load Balancer
app.get('/health', (req, res) => {
  res.status(200).json({ 
    status: 'healthy', 
    uptime: process.uptime() 
  });
});

// Démarre l'écoute réseau sur le port défini
app.listen(PORT, () => {
  console.log(`Server listening on port ${PORT}`);
});