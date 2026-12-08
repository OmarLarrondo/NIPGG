"""Arma el SQL autónomo de la Práctica 08 a partir de las fuentes del equipo."""

from pathlib import Path
from shutil import copyfile


RAIZ = Path(__file__).resolve().parent
MODULOS = RAIZ / "modulos"
DATOS_EN_ORDEN = (
    "03_juegos_partidas/catalogo_juegos.sql",
    "02_maquinas/Maquina.sql",
    "02_maquinas/Tecnico.sql",
    "02_maquinas/Mantenimiento.sql",
    "04_personal/personal.sql",
    "01_clientes_recargas/clientes_recargas.sql",
    "03_juegos_partidas/partidas.sql",
    "05_premios_inventario/premios_inventario_canjes.sql",
)


def juntar_sql(archivos):
    return "\n\n".join(
        f"-- Fuente: {archivo.relative_to(MODULOS).as_posix()}\n"
        f"{archivo.read_text(encoding='utf-8-sig').strip()}"
        for archivo in archivos
    )


def main():
    salida = RAIZ / "compilado" / "SQL"
    consultas = sorted(MODULOS.glob("*/[0-9][0-9].sql"), key=lambda p: p.name)
    esperadas = [f"{numero:02}.sql" for numero in range(1, 14)]
    if [archivo.name for archivo in consultas] != esperadas:
        raise SystemExit("Se necesita exactamente un archivo .sql por inciso (01 a 13).")

    base_dml = (RAIZ / "base" / "DML.sql").read_text(encoding="utf-8-sig").rstrip()
    cierre = "\nCOMMIT;"
    if not base_dml.endswith(cierre):
        raise SystemExit("La carga base debe terminar en una línea COMMIT;.")

    datos_adicionales = juntar_sql(MODULOS / archivo for archivo in DATOS_EN_ORDEN)
    consultas_unidas = juntar_sql(consultas)

    salida.mkdir(parents=True, exist_ok=True)
    copyfile(RAIZ / "base" / "DDL.sql", salida / "DDL.sql")
    (salida / "DML.sql").write_text(
        f"{base_dml.removesuffix(cierre).rstrip()}\n\n"
        f"{datos_adicionales}\n\nCOMMIT;\n",
        encoding="utf-8",
    )
    (salida / "Query.sql").write_text(consultas_unidas + "\n", encoding="utf-8")
    print(f"SQL generado en {salida}")


if __name__ == "__main__":
    main()
