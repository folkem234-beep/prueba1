// ‚ö†ˆ∏è C√≥digo vulnerable A PROP√ìSITO para el lab de CodeQL. No desplegar.
const express = require('express');
const app = express();

app.get('/saludo', (req, res) => {
  res.send('Hola ' + req.query.nombre);          // XSS reflejado
});

app.get('/calc', (req, res) => {
  res.send(String(eval(req.query.expr)));        // inyecci√≥n de c√≥digo
});

app.listen(3000);
