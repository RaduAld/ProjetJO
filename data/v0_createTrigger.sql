DROP TRIGGER IF EXISTS Inscript_numIn_insert;
CREATE TRIGGER IF NOT EXISTS Inscript_numIn_insert
	BEFORE INSERT  ON LesInscriptions
		WHEN NOT EXISTS(
		SELECT numSP FROM LesSportifs WHERE numSp = NEW.numIn
		UNION ALL
		SELECT numEq FROM LesEquipes WHERE numEq = NEW.numIn
		)
		BEGIN SELECT RAISE (ABORT, "Cannot insert an inscription number that is not a numSP or numEq");
	END;

DROP TRIGGER IF EXISTS Inscript_numIn_update;
CREATE TRIGGER IF NOT EXISTS Inscript_numIn_update
	BEFORE INSERT  ON LesInscriptions
		WHEN NOT EXISTS(
		SELECT numSP FROM LesSportifs WHERE numSp = NEW.numIn
		UNION ALL
		SELECT numEq FROM LesEquipes WHERE numEq = NEW.numIn
		)
		BEGIN SELECT RAISE (ABORT, "Cannot insert an inscription number that is not a numSP or numEq");
	END;


--FOREIGN KEY (nomEp) REFERENCES LesEpreuves(nomEp)
DROP TRIGGER IF EXISTS NomEp_Discipline;
CREATE TRIGGER IF NOT EXISTS NomEp_Discipline
	BEFORE INSERT  ON LesDisciplines
		WHEN NOT EXISTS(
		SELECT nomEp FROM LesEpreuves WHERE nomEp = NEW.nomEp
		)
		BEGIN SELECT RAISE (ABORT, "Cannot insert Discipline connected to nonexistant Epreuve!");
	END;

 --FOREIGN KEY (gold) REFERENCES LesInscriptions(numIn),
 --FOREIGN KEY (silver) REFERENCES LesInscriptions(numIn),
 --FOREIGN KEY (bronze) REFERENCES LesInscriptions(numIn)
DROP TRIGGER IF EXISTS LesResultatsGold;
CREATE TRIGGER IF NOT EXISTS LesResultatsGold
	BEFORE INSERT  ON LesResultats
		WHEN NOT EXISTS(
		SELECT numIn FROM LesInscriptions WHERE numIn = NEW.gold
		)
		BEGIN SELECT RAISE (ABORT, "Cannot insert nonexistant gold winner!");
	END;
	
DROP TRIGGER IF EXISTS LesResultatsSilver;
CREATE TRIGGER IF NOT EXISTS LesResultatsSilver
	BEFORE INSERT  ON LesResultats
		WHEN NOT EXISTS(
		SELECT numIn FROM LesInscriptions WHERE numIn = NEW.silver
		)
		BEGIN SELECT RAISE (ABORT, "Cannot insert nonexistant silver winner!");
	END;
	
DROP TRIGGER IF EXISTS LesResultatsBronze;
CREATE TRIGGER IF NOT EXISTS LesResultatsBronze
	BEFORE INSERT  ON LesResultats
		WHEN NOT EXISTS(
		SELECT numIn FROM LesInscriptions WHERE numIn = NEW.bronze
		)
		BEGIN SELECT RAISE (ABORT, "Cannot insert nonexistant bronze winner!");
	END;

 
--DELETE FROM LesInscriptions WHERE numIn =9999;	
--INSERT INTO LesInscriptions VALUES (1001, 40);
--DELETE FROM LesInscriptions WHERE numIn=1001 and numEp=40;
--DELETE FROM LesInscriptions WHERE numIn=1;
	

/*
DROP TRIGGER IF EXISTS Different_disciplines;
CREATE TRIGGER Different_disciplines
BEFORE  INSERT ON LesInscriptions
FOR EACH ROW
BEGIN
    SELECT RAISE(ABORT, 'un athlete ne peut pas participer dans plusieurs disciplines.')
    WHERE EXISTS (
        SELECT S.numSp,  nbDI
        FROM (
            SELECT S.numSp, COUNT(D.nomDi) as nbDI
            FROM LesSportifs S
            JOIN LesInscriptions I ON S.numSp = I.numIn 
            JOIN LesDisciplines D ON I.numEp = D.numEp
            GROUP BY S.numSp
        ) P1
        JOIN (
            SELECT S.numSp, COUNT(D.nomDi) as nbDI
            FROM LesSportifs S
            JOIN LesEquipes E ON S.numSp = E.numSp
            JOIN LesInscriptions I ON E.numEq = I.numIn
            JOIN LesDisciplines D ON I.numEp = D.numEp
            GROUP BY S.numSp
        ) P2 ON P1.numSp = P2.numSp
        WHERE P1.nbDI > 1 OR P2.nbDI > 1
    );
END;
DROP TRIGGER IF EXISTS Different_disciplines;
CREATE TRIGGER Different_disciplines
BEFORE  UPDATE ON LesInscriptions
WHEN EXISTS(
		WITH 
		Team AS (
		  SELECT E.numSp, D.nomDi
		  FROM LesEquipes E
		  JOIN LesInscriptions I ON (E.numEq = I.numIn)
		  JOIN LesDisciplines D ON (D.numEp = I.numEp)
		  ),
		Individual AS (
		  SELECT S.numSp, D.nomDi
		  FROM LesSportifs S
		  JOIN LesInscriptions I ON (S.numSp = I.numIn)
		  JOIN LesDisciplines D ON (D.numEp = I.numEp)
		  ),
		Both AS (
		  SELECT numSp, nomDi
		  FROM Team T
		  JOIN Individual I ON (I.numSp = T.numSp)
		)
		
		SELECT B1.numSP
		FROM Both B1
		JOIN Both B2 ON (B1.numSp= B2.numSP AND B1.nomDi < A2.nomDi)
)
	BEGIN SELECT RAISE (ABORT, "Un Sportif ne peut pas concourir dans plusieurs disciplines.");
	END;
*/