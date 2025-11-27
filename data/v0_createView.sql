DROP VIEW IF EXISTS LesAgesSportifs;
CREATE VIEW LesAgesSportifs AS
SELECT numSp, nomSp, prenomSp, pays, categorieSp, dateNaisSp,
    -- Calcul de l'âge précis : (Année en cours - Année naissance) - (1 si l'anniversaire n'est pas encore passé cette année)
    (strftime('%Y', 'now') - strftime('%Y', dateNaisSp)) - 
    (strftime('%m-%d', 'now') < strftime('%m-%d', dateNaisSp)) AS ageSp
FROM LesSportifs;

DROP VIEW IF EXISTS LesNbsEquipiers;
CREATE VIEW LesNbsEquipiers AS
SELECT numEq, COUNT(LesEquipes.numSp)
FROM LesEquipes
GROUP BY numEq;

DROP VIEW IF EXISTS AgeMoyenGagnantsOr;
CREATE VIEW AgeMoyenGagnantsOr AS
SELECT 
    R.gold AS numEquipe,
    AVG(Sp.ageSp) AS ageMoyen
FROM 
    LesResultats R
    JOIN LesEquipes Eq ON R.gold = Eq.numEq
    JOIN LesAgesSportifs Sp ON Eq.numSp = Sp.numSp
GROUP BY 
    R.gold;

DROP VIEW IF EXISTS ClassesmentPays;
CREATE VIEW ClassesmentPays AS
SELECT 
    Pays,
	--in the sum when it is of the searched type we do +1 if not +0
    SUM(CASE WHEN TypeMedaille = 'Or' THEN 1 ELSE 0 END) AS NbOr,
    SUM(CASE WHEN TypeMedaille = 'Argent' THEN 1 ELSE 0 END) AS NbArgent,
    SUM(CASE WHEN TypeMedaille = 'Bronze' THEN 1 ELSE 0 END) AS NbBronze
FROM (
    SELECT DISTINCT 
        E.numEp,
        'Or' AS TypeMedaille,
        CASE 
            WHEN E.formeEp = 'individuelle' THEN S_Ind.pays
            ELSE S_Eq.pays 
        END AS Pays
    FROM LesResultats R
    JOIN LesEpreuves E ON R.numEp = E.numEp
    LEFT JOIN LesSportifs S_Ind ON (R.gold = S_Ind.numSp)
    LEFT JOIN LesEquipes Eq ON (R.gold = Eq.numEq)
    LEFT JOIN LesSportifs S_Eq ON (Eq.numSp = S_Eq.numSp)

    UNION ALL

    SELECT DISTINCT
        E.numEp,
        'Argent' AS TypeMedaille,
        CASE 
            WHEN E.formeEp = 'individuelle' THEN S_Ind.pays
            ELSE S_Eq.pays
        END AS Pays
    FROM LesResultats R
    JOIN LesEpreuves E ON R.numEp = E.numEp
    LEFT JOIN LesSportifs S_Ind ON (R.silver = S_Ind.numSp)
    LEFT JOIN LesEquipes Eq ON (R.silver = Eq.numEq)
    LEFT JOIN LesSportifs S_Eq ON (Eq.numSp = S_Eq.numSp)

    UNION ALL

    SELECT DISTINCT
        E.numEp,
        'Bronze' AS TypeMedaille,
        CASE 
            WHEN E.formeEp = 'individuelle' THEN S_Ind.pays
            ELSE S_Eq.pays
        END AS Pays
    FROM LesResultats R
    JOIN LesEpreuves E ON R.numEp = E.numEp
    LEFT JOIN LesSportifs S_Ind ON (R.bronze = S_Ind.numSp)
    LEFT JOIN LesEquipes Eq ON (R.bronze = Eq.numEq)
    LEFT JOIN LesSportifs S_Eq ON (Eq.numSp = S_Eq.numSp)
) TousResultats
WHERE Pays IS NOT NULL
GROUP BY Pays
ORDER BY NbOr DESC, NbArgent DESC, NbBronze DESC;

SELECT * FROM ClassesmentPays;