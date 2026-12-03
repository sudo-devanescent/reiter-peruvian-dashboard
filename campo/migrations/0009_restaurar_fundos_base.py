from django.db import migrations


def restaurar_fundos_base(apps, schema_editor):
    Fundo = apps.get_model("campo", "Fundo")
    fundos = Fundo.objects.using(schema_editor.connection.alias)
    for nombre in ("Achirana", "Papito"):
        fundos.get_or_create(nombre=nombre)


class Migration(migrations.Migration):
    dependencies = [("campo", "0008_modulo_nombre_por_fundo")]

    operations = [
        migrations.RunPython(restaurar_fundos_base, migrations.RunPython.noop),
    ]
