const express = require("express");
const router = express.Router();

const FestivosServicio = require("../servicios/festivosServicio");
const FestivoRepositorio = require("../repositorios/festivo.repositorio");

const repositorio = FestivoRepositorio;
const servicio = new FestivosServicio(repositorio);


// listar todos los festivos
router.get("/", async (req, res) => {

    const datos = await servicio.listar();

    res.json(datos);

});


// verificar si una fecha es festivo
router.get("/verificar/:anio/:mes/:dia", async (req, res) => {

    const anio = parseInt(req.params.anio);
    const mes = parseInt(req.params.mes);
    const dia = parseInt(req.params.dia);

    const nombre = await servicio.verificar(anio, mes, dia);

    if(nombre){
        res.json({
            esFestivo: true,
            nombre: nombre
        });
    }else{
        res.json({
            esFestivo: false
        });
    }

});

module.exports = router;