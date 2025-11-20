
CREATE TRIGGER IF NOT EXISTS Inscript_numIn_insert
	BEFORE INSERT ON LesInscriptions
		WHEN NOT EXISTS(
		SELECT numSP FROM LesSportifs WHERE numSp = NEW.numIn
		UNION ALL
		SELECT numEq FROM LesEquipes WHERE numEq = NEW.numIn
		)
		BEGIN SELECT RAISE (ABORT, "Cannot insert an inscription number that is not a numSP or numEq");
	END;
/
CREATE TRIGGER IF NOT EXISTS Inscript_numIn_update
	BEFORE UPDATE ON LesInscriptions
		WHEN NOT EXISTS(
		SELECT numSP FROM LesSportifs WHERE numSp = NEW.numIn
		UNION ALL
		SELECT numEq FROM LesEquipes WHERE numEq = NEW.numIn
		)
		BEGIN SELECT RAISE (ABORT, "Cannot insert an inscription number that is not a numSP or numEq");
	END;