create table livreurs(
    id integer primary key autoincrement,
    nom varchar(100) not null
);

create table motos(
    id integer primary key autoincrement,
    numero varchar(100) not null unique
);

create table depots(
    id integer primary key autoincrement,
    nom varchar(100) not null unique
);

create table zones(
    id integer primary key autoincrement,
    nom varchar(100) not null unique
);

create table distances(
    id_depot integer not null,
    id_zone integer not null,
    distance_km decimal(10,2) not null,
    primary key (id_depot, id_zone),
    constraint fk_distance_depot foreign key (id_depot) references depots(id),
    constraint fk_distance_zone foreign key (id_zone) references zones(id)
);

create table tournees(
    id integer primary key autoincrement,
    id_livreur integer not null,
    id_moto integer not null,
    id_depot integer not null,
    id_zone integer not null,
    date_debut datetime not null,
    date_fin datetime,
    montant_recette integer,
    montant_carburant integer,
    constraint fk_tournee_livreur foreign key (id_livreur) references livreurs(id),
    constraint fk_tournee_moto foreign key (id_moto) references motos(id),
    constraint fk_tournee_distance foreign key (id_depot, id_zone) references distances(id_depot, id_zone)
);

create table pannes(
    id integer primary key autoincrement,
    id_moto integer not null,
    date_debut datetime not null,
    date_fin datetime,
    constraint fk_panne_moto foreign key (id_moto) references motos(id)
);

create table versements_minimum(
    id_moto integer not null,
    montant integer not null,
    primary key (id_moto),
    constraint fk_versement_moto foreign key (id_moto) references motos(id)
);