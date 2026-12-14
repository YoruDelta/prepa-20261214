create table livreurs(
    id integer primary key auto_increment,
    nom varchar(100) not null
);

create table motos(
    id integer primary key auto_increment,
    numero varchar(100) not null unique
);

create table tournees(
    id integer primary key auto_increment,
    id_livreur integer not null,
    id_moto integer not null,
    date_debut datetime not null,
    date_fin datetime,
    distance decimal(10,2),
    montant_recette integer,
    montant_carburant integer,
    constraint fk_tournee_livreur foreign key (id_livreur) references livreurs(id),
    constraint fk_tournee_livreur foreign key (id_moto) references motos(id)
);