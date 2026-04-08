const bd = require("./bd");

module.exports = {

    obtenerFestivos: async () => {

        try {

            const basedatos = bd.obtenerBD();

            if (!basedatos) {
                throw new Error("La base de datos no está conectada");
            }

            const coleccion = basedatos.collection("festivos");

            const festivos = await coleccion.find().toArray();

            return festivos;

        } catch (error) {

            console.log(error);

        }

    }

}