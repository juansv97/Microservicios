class FestivosServicio {

    constructor(repositorio){
        this.repositorio = repositorio;
    }

    async listar(){
        return await this.repositorio.obtenerFestivos();
    }

    async verificar(anio, mes, dia){

        const festivos = await this.repositorio.obtenerFestivos();

        const pascua = this.calcularPascua(anio);

        for(let f of festivos){

            let fechaFestivo;

            // TIPO 1 (Fijos)
            if(f.tipo == 1){

                if(f.dia == dia && f.mes == mes){
                    return f.nombre;
                }

            }

            // TIPO 2 (Ley Emiliani)
            if(f.tipo == 2){

                fechaFestivo = new Date(anio, f.mes - 1, f.dia);
                fechaFestivo = this.moverAlLunes(fechaFestivo);

            }

            // TIPO 3 (Relativos a Pascua)
            if(f.tipo == 3){

                fechaFestivo = new Date(pascua);
                fechaFestivo.setDate(pascua.getDate() + f.diasPascua);

            }

            // TIPO 4 (Pascua + Ley Emiliani)
            if(f.tipo == 4){

                fechaFestivo = new Date(pascua);
                fechaFestivo.setDate(pascua.getDate() + f.diasPascua);
                fechaFestivo = this.moverAlLunes(fechaFestivo);

            }

            if(fechaFestivo){

                if(
                    fechaFestivo.getDate() == dia &&
                    fechaFestivo.getMonth() + 1 == mes
                ){
                    return f.nombre;
                }

            }

        }

        return null;

    }

    calcularPascua(anio){

        const a = anio % 19;
        const b = anio % 4;
        const c = anio % 7;
        const d = (19 * a + 24) % 30;

        const dias = d + (2 * b + 4 * c + 6 * d + 5) % 7;

        const fecha = new Date(anio, 2, 15);

        fecha.setDate(fecha.getDate() + dias + 7);

        return fecha;

    }

    moverAlLunes(fecha){

        const dia = fecha.getDay();

        if(dia == 0){
            fecha.setDate(fecha.getDate() + 1);
        }

        if(dia > 1){
            fecha.setDate(fecha.getDate() + (8 - dia));
        }

        return fecha;

    }

}

module.exports = FestivosServicio;