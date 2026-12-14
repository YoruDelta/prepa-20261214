create table user_class (
    id   int auto_increment primary key,
    name varchar(100) not null unique,
    constraint chk_class_name check (trim(name) <> '')
);

create table users (
    id            int auto_increment primary key,
    id_class      int not null,
    email         varchar(254) not null unique,
    name          varchar(100) not null,
    firstname     varchar(100) not null,
    password_hash varchar(255) not null,
    created_at    timestamp not null default current_timestamp,
    constraint fk_users_class foreign key (id_class) references user_class(id),
    constraint chk_users_email check (email like '%_@_%._%'),
    constraint chk_users_name check (trim(name) <> '')
);

insert into user_class(name) values ('detaillant'), ('grossiste');

---------------------------------------------------------------------------------------------------- OK 

create table produits (
    id   int auto_increment primary key,
    name varchar(200) not null unique,
    constraint chk_produit_name check (trim(name) <> '')
);

create table users_produits (
    id            int auto_increment primary key,
    id_user       int not null,
    id_produit    int not null,
    prix_unitaire decimal(12,2) not null,
    quantity      int not null default 0,
    constraint fk_up_users foreign key (id_user) references users(id),
    constraint fk_up_produits foreign key (id_produit) references produits(id),
    constraint uq_user_produit unique (id_user, id_produit),
    constraint chk_up_price check (prix_unitaire > 0),
    constraint chk_up_quantity check (quantity >= 0)
);

alter table produits add description text;

---------------------------------------------------------------------------------------------------- OK 

set names utf8mb4;

insert into produits (name, description) values
('Eau Vive 1,5 L', 'Boisson STAR'),
('Eau Vive 50 cl', 'Boisson STAR'),
('Cristalline 1 L', 'Boisson STAR'),
('Cristalline 2 L', 'Boisson STAR'),
('Cristal 1,5 L', 'Boisson STAR'),
('Cristal 1 L', 'Boisson STAR'),
('Cristal 30 cl', 'Boisson STAR'),
('Tonic 1 L', 'Boisson STAR'),
('Tonic 30 cl', 'Boisson STAR'),
('Caprice Bonbon Anglais 1,5 L', 'Boisson STAR'),
('Caprice Bonbon Anglais 1 L', 'Boisson STAR'),
('Caprice Bonbon Anglais 30 cl', 'Boisson STAR'),
('Caprice Orange 1,5 L', 'Boisson STAR'),
('Caprice Orange 1 L', 'Boisson STAR'),
('Caprice Orange 30 cl', 'Boisson STAR'),
('Caprice Grenadine 1 L', 'Boisson STAR'),
('Caprice Grenadine 33 cl', 'Boisson STAR'),
('World Cola', 'Boisson STAR'),
('Youzou', 'Boisson STAR'),
('D''jino Cola 50 cl', 'Boisson STAR'),
('D''jino Limonady 50 cl', 'Boisson STAR'),
('D''jino Tropical 50 cl', 'Boisson STAR'),
('XXL 30 cl', 'Boisson STAR'),
('XXL 35 cl', 'Boisson STAR'),
('THB Pilsener 65 cl', 'Boisson STAR'),
('THB Pilsener 33 cl', 'Boisson STAR'),
('THB Fresh 65 cl', 'Boisson STAR'),
('Gold 50 cl', 'Boisson STAR'),
('Beaufort 33 cl', 'Boisson STAR'),
('Queen''s 65 cl', 'Boisson STAR'),
('Judor Orange 1,5 L', 'Boisson STAR'),
('Café Salone moulu 90 g', 'Produit Salone'),
('Café Salone moulu arabica robusta 250 g', 'Produit Salone'),
('Café Salone moulu robusta 250 g', 'Produit Salone'),
('Café Salone arabica robusta grain 1 kg', 'Produit Salone'),
('Sel fin Salone 500 g', 'Produit Salone'),
('Sel fin Salone 1 kg', 'Produit Salone'),
('Fécule de manioc Salone 500 g', 'Produit Salone'),
('Nouilles Matsiro', 'Produit Salone'),
('Nouilles Kaly', 'Produit Salone'),
('Beurre doux Socolait 200 g', 'Produit Socolait'),
('Beurre demi-sel Socolait 200 g', 'Produit Socolait'),
('Yaourt brassé vanille Socolait 100 g', 'Produit Socolait'),
('Yaourt brassé coco Socolait 100 g', 'Produit Socolait'),
('Yao nature sucré Socolait 250 ml', 'Produit Socolait'),
('Yao citron Socolait 250 ml', 'Produit Socolait'),
('Sablito Gouty JB 82 g', 'Produit JB'),
('Biscuits Gouty JB', 'Produit JB'),
('Biscuits Bisky JB', 'Produit JB'),
('Tablette Chocolat Robert', 'Chocolaterie Robert'),
('Chocolat en poudre Robert', 'Chocolaterie Robert'),
('Chocolat pâtissier Robert', 'Chocolaterie Robert'),
('Huile végétale 1 L', 'Épicerie'),
('Huile végétale 5 L', 'Épicerie'),
('Sucre blanc 1 kg', 'Épicerie'),
('Sucre roux 1 kg', 'Épicerie'),
('Farine de blé 1 kg', 'Épicerie'),
('Spaghetti 500 g', 'Épicerie'),
('Macaroni 500 g', 'Épicerie'),
('Concentré de tomate 70 g', 'Épicerie'),
('Concentré de tomate 400 g', 'Épicerie'),
('Mayonnaise 500 g', 'Épicerie'),
('Ketchup 500 g', 'Épicerie'),
('Moutarde 350 g', 'Épicerie'),
('Vinaigre blanc 1 L', 'Épicerie'),
('Sauce soja 250 ml', 'Épicerie'),
('Cube de bouillon', 'Épicerie'),
('Sardines en boîte 125 g', 'Épicerie'),
('Thon en boîte 160 g', 'Épicerie'),
('Lait en poudre 400 g', 'Épicerie'),
('Lait concentré sucré', 'Épicerie'),
('Margarine 500 g', 'Épicerie'),
('Levure boulangère', 'Épicerie'),
('Bonbons assortis', 'Épicerie'),
('Chewing-gum', 'Épicerie'),
('Café soluble 100 g', 'Épicerie'),
('Thé en sachets', 'Épicerie'),
('Savon de ménage', 'Hygiène et entretien'),
('Savon de toilette', 'Hygiène et entretien'),
('Lessive en poudre 1 kg', 'Hygiène et entretien'),
('Liquide vaisselle Impec', 'Hygiène et entretien'),
('Eau de Javel 1 L', 'Hygiène et entretien'),
('Dentifrice 75 ml', 'Hygiène et entretien'),
('Brosse à dents', 'Hygiène et entretien'),
('Shampooing 400 ml', 'Hygiène et entretien'),
('Déodorant', 'Hygiène et entretien'),
('Lotion corporelle', 'Hygiène et entretien'),
('Papier toilette', 'Hygiène et entretien'),
('Couches bébé', 'Hygiène et entretien'),
('Lingettes bébé', 'Hygiène et entretien'),
('Insecticide en aérosol', 'Hygiène et entretien'),
('Éponge à récurer', 'Hygiène et entretien'),
('Allumettes', 'Article ménager'),
('Bougies', 'Article ménager'),
('Piles AA', 'Article ménager'),
('Ampoule LED', 'Article ménager'),
('Seau en plastique', 'Article ménager'),
('Bassine en plastique', 'Article ménager'),
('Sacs poubelle', 'Article ménager'),
('Cahier d''écolier', 'Article ménager');

insert into user_class(name) values('client');
