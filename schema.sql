Table membres {
  id int [pk, increment]
  nom varchar(100) [not null]
  prenom varchar(100) [not null]
  email varchar(150) [not null, unique]
}

Table documents {
  id int [pk, increment]
  titre varchar(200) [not null]
  type_doc varchar(50) [not null] 
  annee_publication int
}

Table commande {
  id int [pk, increment]
  membre_id int [not null, ref: > membres.id]
  document_id int [not null, ref: > commande.id]
  date_commande date [not null]
  date_retour_prevue date [not null]
}