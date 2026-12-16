// Codigo vulnerable A PROPOSITO para el lab de CodeQL. No desplegar.
const express = require('express');
const app = express();

app.get('/saludo', (req, res) => {
  res.send('Hola ' + req.query.nombre);          // XSS reflejado
});

app.get('/calc', (req, res) => {
  res.send(String(eval(req.query.expr)));        // inyeccion de codigo
});

app.listen(3000);
