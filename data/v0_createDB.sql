PRAGMA foreign_keys = ON;


CREATE TABLE LesSportifs
(
  numSp NUMBER(4) PRIMARY KEY,
  nomSp VARCHAR2(20),
  prenomSp VARCHAR2(20),
  pays VARCHAR2(20),
  categorieSp VARCHAR2(10),
  dateNaisSp DATE,
  CONSTRAINT SP_CK1 CHECK(numSp > 0),
  CONSTRAINT SP_CK2 CHECK(categorieSp IN ('feminin','masculin'))
);

CREATE TABLE LesEquipes
(
 numSp NUMBER(4),
 numEq NUMBER(2),
 PRIMARY KEY (numSp, numEq),
 FOREIGN KEY (numSp) REFERENCES LesSportifs(numSp),
 CONSTRAINT EQ_CK1 CHECK(numEq > 0)
);

CREATE TABLE LesEpreuves
(
  numEp NUMBER(3) PRIMARY KEY,
  nomEp VARCHAR2(20),
  formeEp VARCHAR2(13),
  categorieEp VARCHAR2(10),
  nbSportifsEp NUMBER(2),
  dateEp DATE,
  CONSTRAINT EP_CK3 CHECK (numEp > 0),
  CONSTRAINT EP_CK1 CHECK (formeEp IN ('individuelle','par equipe','par couple')),
  CONSTRAINT EP_CK2 CHECK (categorieEp IN ('feminin','masculin','mixte')),
  CONSTRAINT EP_CK4 CHECK (nbSportifsEp > 0)
);

CREATE TABLE LesDisciplines
(
 nomEp VARCHAR2(20) PRIMARY KEY,
 nomDi VARCHAR2(20)
 --FOREIGN KEY (nomEp) REFERENCES LesEpreuves(nomEp)
 -- Write it into a trigger
);

CREATE TABLE LesInscriptions
(
 numIn NUMBER(4),
 numEp NUMBER(3),
 PRIMARY KEY (numIn, numEp),
 --FOREIGN KEY num_In implementation as TRIGGER
 --	unnecessary to write >0 as it is a FOREIGN KEY
 FOREIGN KEY (numEp) REFERENCES LesEpreuves(numEp)
);
	
CREATE TABLE LesResultats
(
 numEp NUMBER(3) PRIMARY KEY,
 gold NUMBER(4),
 silver NUMBER(4),
 bronze NUMBER(4),
 FOREIGN KEY (numEp) REFERENCES LesEpreuves(numEp)
 --FOREIGN KEY (gold) REFERENCES LesInscriptions(numIn),
 --FOREIGN KEY (silver) REFERENCES LesInscriptions(numIn),
 --FOREIGN KEY (bronze) REFERENCES LesInscriptions(numIn)
 --We are making them into triggers
 -- CONSTRAINT for gold, silver, bronze > 0 not necessary as they will be 
 --		implemented as FOREIGN KEYs of numIn
);