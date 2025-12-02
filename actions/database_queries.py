# Fonction permettant lister les épreuves d'une discipline donnée
def liste_epreuves(data, discipline):
    print("\nListe des épreuves de " + discipline + " :")
    try:
        cursor = data.cursor()
        result = cursor.execute(
            """
                SELECT DISTINCT E.nomEp, E.formeEp
                FROM LesEpreuves as E
                JOIN LesDisciplines as D ON E.nomEp = D.nomEp AND D.nomDi = ?
            """,
            [discipline])
    except Exception as e:
        print("Impossible d'afficher les résultats : " + repr(e))
    else:
        for epreuve in result:
            print(epreuve[0] + " - " + epreuve[1])

#DROP VIEW IF EXISTS LesAgesSportifs;
#DROP VIEW IF EXISTS LesNbsEquipiers;
#DROP VIEW IF EXISTS AgeMoyenGagnantsOr;
#DROP VIEW IF EXISTS ClassesmentPays;

# Fonction permettant lister les ages des sportifs
def liste_ageSportifs(data):
    print("\nListe des ages des sportifs :")
    try:
        cursor = data.cursor()
        result = cursor.execute(
            """
                SELECT * FROM LesAgesSportifs
            """)
    except Exception as e:
        print("Impossible d'afficher les résultats : " + repr(e))
    else:
        print("numSp | nomSp | prenomSp | ageSp \n")
        for sportif in result:
            print(str(sportif[0]) + " | " + sportif[1] + " | " + sportif[2] + " | " + str(sportif[3]) + "ans")


# Fonction permettant lister le nombre des membres des equipes
def liste_nbEquipiers(data):
    print("\nListe du nombre de sportifs dans une equipe :")
    try:
        cursor = data.cursor()
        result = cursor.execute(
            """
                SELECT * FROM LesNbsEquipiers
            """)
    except Exception as e:
        print("Impossible d'afficher les résultats : " + repr(e))
    else:
        print("numEquipe | Nombre de Membres \n")
        for equipe in result:
            print(str(equipe[0]) + " | " + str(equipe[1]))


# Fonction permettant de donner l'age moyen au sein de chaque des equipe qui a gagné une medaille d'or
def liste_ageMoyenGagnantsOr(data):
    print("\nAge moyen dans chaque equipe qui a gagné une medaille d'or:")
    try:
        cursor = data.cursor()
        result = cursor.execute(
            """
                SELECT * FROM AgeMoyenGagnantsOr
            """)
    except Exception as e:
        print("Impossible d'afficher les résultats : " + repr(e))
    else:
        print("numEquipe | ageMoyen \n")
        for res in result:
            print(str(res[0]) + " | " + str(res[1]))

# Fonction permettant de donner le classement par médaille des Pays
def liste_classementPays(data):
    print("\nClassement par médaille des pays:")
    try:
        cursor = data.cursor()
        result = cursor.execute(
            """
                SELECT * FROM ClassesmentPays
            """)
    except Exception as e:
        print("Impossible d'afficher les résultats : " + repr(e))
    else:
        print("Pays | Or | Argent | Bronze \n")
        for res in result:
            print(str(res[0]) + " | " + str(res[1]) + " | " + str(res[2]) + " | " + str(res[3]))
