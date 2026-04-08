const express = require("express");

function rutasFestivos(servicio){

    const router = express.Router();

    router.get("/", async (req,res)=>{

        const datos = await servicio.listar();

        res.json(datos);

    });

    router.get("/verificar/:anio/:mes/:dia", async (req,res)=>{

        const anio = parseInt(req.params.anio);
        const mes = parseInt(req.params.mes);
        const dia = parseInt(req.params.dia);

        const resultado = await servicio.verificar(anio,mes,dia);

        if(resultado){

            res.json({
                esFestivo:true,
                nombre:resultado
            });

        }else{

            res.json({
                esFestivo:false
            });

        }

    });

    return router;

}

module.exports = rutasFestivos;