import sqlite3, pandas
from sqlite3 import IntegrityError

# Fonction permettant de lire le fichier Excel des JO et d'insérer les données dans la base
def read_excel_file_V0(data:sqlite3.Connection, file):
            
    # Lecture de l'onglet du fichier excel LesSportifs, en interprétant toutes les colonnes comme des strings
    # pour construire uniformement la requête
    df_sportifs = pandas.read_excel(file, sheet_name='LesSportifs', dtype=str)
    df_sportifs = df_sportifs.where(pandas.notnull(df_sportifs), 'null')

    cursor = data.cursor()
    for ix, row in df_sportifs.iterrows():
        try:
            query = "insert into LesSportifs values ({},'{}','{}','{}','{}','{}')".format(
                row['numSp'], row['nomSp'], row['prenomSp'], row['pays'], row['categorieSp'], row['dateNaisSp'])
            # On affiche la requête pour comprendre la construction. A enlever une fois compris.
            print(query)
            cursor.execute(query)
        except IntegrityError as err:
            print(err)
           
    # Lecture de l'onglet du fichier excel LesEquipes, en interprétant toutes les colonnes comme des strings
    # pour construire uniformement la requête
    df_equipes = pandas.read_excel(file, sheet_name='LesEquipes', dtype=str)
    df_equipes = df_equipes.where(pandas.notnull(df_equipes), 'null')

    cursor = data.cursor()
    for ix, row in df_equipes.iterrows():
        try:
            query = "insert into LesEquipes values ({},{})".format(
                row['numSp'], row['numEq'])
            # On affiche la requête pour comprendre la construction. A enlever une fois compris.
            print(query)
            cursor.execute(query)
        except IntegrityError as err:
            print(err)

    # Lecture de l'onglet LesEpreuves du fichier excel, en interprétant toutes les colonnes comme des string
    # pour construire uniformement la requête
    df_epreuves = pandas.read_excel(file, sheet_name='LesEpreuves', dtype=str)
    df_epreuves = df_epreuves.where(pandas.notnull(df_epreuves), 'null')

    cursor = data.cursor()
    for ix, row in df_epreuves.iterrows():
        try:
            query = "insert into LesEpreuves values ({},'{}','{}','{}',{},".format(
                row['numEp'], row['nomEp'], row['formeEp'], row['categorieEp'], row['nbSportifsEp'])

            if row['dateEp'] != 'null':
                query = query + "'{}')".format(row['dateEp'])
            else:
                query = query + "null)"
            # On affiche la requête pour comprendre la construction. A enlever une fois compris.
            print(query)
            cursor.execute(query)
        except IntegrityError as err:
            print(f"{err} : \n{row}")
            
    # Lecture de l'onglet du fichier excel LesDisciplines, en interprétant toutes les colonnes comme des strings
    # pour construire uniformement la requête
    df_disciplines = pandas.read_excel(file, sheet_name='LesDisciplines', dtype=str)
    df_disciplines = df_disciplines.where(pandas.notnull(df_disciplines), 'null')

    cursor = data.cursor()
    for ix, row in df_disciplines.iterrows():
        try:
            query = "insert into LesDisciplines values ('{}','{}')".format(
                row['nomEp'], row['nomDi'])
            # On affiche la requête pour comprendre la construction. A enlever une fois compris.
            print(query)
            cursor.execute(query)
        except IntegrityError as err:
            print(err)
           
    # Lecture de l'onglet du fichier excel LesInscriptions, en interprétant toutes les colonnes comme des strings
    # pour construire uniformement la requête
    df_inscriptions = pandas.read_excel(file, sheet_name='LesInscriptions', dtype=str)
    df_inscriptions = df_inscriptions.where(pandas.notnull(df_inscriptions), 'null')

    cursor = data.cursor()
    for ix, row in df_inscriptions.iterrows():
        try:
            query = "insert into LesInscriptions values ({},{})".format(
                row['numIn'], row['numEp'])
            # On affiche la requête pour comprendre la construction. A enlever une fois compris.
            print(query)
            cursor.execute(query)
        except IntegrityError as err:
            print(err)

    # Lecture de l'onglet du fichier excel LesResultats, en interprétant toutes les colonnes comme des strings
    # pour construire uniformement la requête
    df_resultats = pandas.read_excel(file, sheet_name='LesResultats', dtype=str)
    df_resultats = df_resultats.where(pandas.notnull(df_resultats), 'null')

    cursor = data.cursor()
    for ix, row in df_resultats.iterrows():
        try:
            query = "insert into LesResultats values ({},{},{},{})".format(
                row['numEp'], row['gold'], row['silver'], row['bronze'])
            # On affiche la requête pour comprendre la construction. A enlever une fois compris.
            print(query)
            cursor.execute(query)
        except IntegrityError as err:
            print(err)
