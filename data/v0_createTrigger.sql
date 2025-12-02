--FOREIGN KEY (num_In) REFERENCES LesSportifs U LesEquipes implementation as TRIGGER
CREATE TRIGGER IF NOT EXISTS Inscript_numIn_insert
	BEFORE INSERT  ON LesInscriptions
		WHEN NOT EXISTS(
		SELECT numSP FROM LesSportifs WHERE numSp = NEW.numIn
		UNION ALL
		SELECT numEq FROM LesEquipes WHERE numEq = NEW.numIn
		)
		BEGIN SELECT RAISE (ABORT, "Cannot insert an inscription number that is not a numSP or numEq");
	END;
/
CREATE TRIGGER IF NOT EXISTS Inscript_numIn_update
	BEFORE UPDATE  ON LesInscriptions
		WHEN NOT EXISTS(
		SELECT numSP FROM LesSportifs WHERE numSp = NEW.numIn
		UNION ALL
		SELECT numEq FROM LesEquipes WHERE numEq = NEW.numIn
		)
		BEGIN SELECT RAISE (ABORT, "Cannot update an inscription number that is not a numSP or numEq");
	END;
/
--FOREIGN KEY (nomEp) REFERENCES LesEpreuves(nomEp)
CREATE TRIGGER IF NOT EXISTS NomEp_Discipline_Insert
	BEFORE INSERT  ON LesDisciplines
		WHEN NOT EXISTS(
		SELECT nomEp FROM LesEpreuves WHERE nomEp = NEW.nomEp
		)
		BEGIN SELECT RAISE (ABORT, "Cannot insert Discipline connected to nonexistant Epreuve!");
	END;
/
CREATE TRIGGER IF NOT EXISTS NomEp_Discipline_Update
	BEFORE UPDATE  ON LesDisciplines
		WHEN NOT EXISTS(
		SELECT nomEp FROM LesEpreuves WHERE nomEp = NEW.nomEp
		)
		BEGIN SELECT RAISE (ABORT, "Cannot update Discipline connected to nonexistant Epreuve!");
	END;
/
 --FOREIGN KEY (gold) REFERENCES LesInscriptions(numIn),
 --FOREIGN KEY (silver) REFERENCES LesInscriptions(numIn),
 --FOREIGN KEY (bronze) REFERENCES LesInscriptions(numIn)
CREATE TRIGGER IF NOT EXISTS LesResultatsGold_Insert
	BEFORE INSERT  ON LesResultats
		WHEN NOT EXISTS(
		SELECT numIn FROM LesInscriptions WHERE numIn = NEW.gold
		)
		BEGIN SELECT RAISE (ABORT, "Cannot insert nonexistant gold winner!");
	END;
/
CREATE TRIGGER IF NOT EXISTS LesResultatsSilver_Insert
	BEFORE INSERT  ON LesResultats
		WHEN NOT EXISTS(
		SELECT numIn FROM LesInscriptions WHERE numIn = NEW.silver
		)
		BEGIN SELECT RAISE (ABORT, "Cannot insert nonexistant silver winner!");
	END;
/	
CREATE TRIGGER IF NOT EXISTS LesResultatsBronze_Insert
	BEFORE INSERT  ON LesResultats
		WHEN NOT EXISTS(
		SELECT numIn FROM LesInscriptions WHERE numIn = NEW.bronze
		)
		BEGIN SELECT RAISE (ABORT, "Cannot insert nonexistant bronze winner!");
	END;
/
	--Updates
CREATE TRIGGER IF NOT EXISTS LesResultatsGold_Update
	BEFORE UPDATE  ON LesResultats
		WHEN NOT EXISTS(
		SELECT numIn FROM LesInscriptions WHERE numIn = NEW.gold
		)
		BEGIN SELECT RAISE (ABORT, "Cannot insert nonexistant gold winner!");
	END;
/	
CREATE TRIGGER IF NOT EXISTS LesResultatsSilver_Update
	BEFORE UPDATE  ON LesResultats
		WHEN NOT EXISTS(
		SELECT numIn FROM LesInscriptions WHERE numIn = NEW.silver
		)
		BEGIN SELECT RAISE (ABORT, "Cannot insert nonexistant silver winner!");
	END;
/	
CREATE TRIGGER IF NOT EXISTS LesResultatsBronze_Update
	BEFORE UPDATE  ON LesResultats
		WHEN NOT EXISTS(
		SELECT numIn FROM LesInscriptions WHERE numIn = NEW.bronze
		)
		BEGIN SELECT RAISE (ABORT, "Cannot insert nonexistant bronze winner!");
	END;