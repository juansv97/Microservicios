const express = require("express");
const bd = require("./repositorios/bd");
const festivosController = require("./controladores/festivos.controller");

const app = express();

app.use(express.json());

// conectar base de datos
bd.conectar();

// usar controlador de festivos
app.use("/api/festivos", festivosController);

module.exports = app;