<?php

namespace app\Controllers;

use app\Models\LivreurModel;
use app\Models\MotoModel;
use app\Models\TourneeModel;
use Flight;

class TourneeController{
    private TourneeModel $tournee;

    public function __construct() {
        $tournee = new TourneeModel(Flight::db());
    }

    public function form() {
        $liv = new LivreurModel(Flight::db());
        $mot = new MotoModel(Flight::db());


        Flight::render('home', ['livreurs' => $liv->findAll(), 'motos' => $mot->findAll()]);
    }


    public function save() {
        $data = Flight::request()->data;

        $dateDebut = $data->dateDebut;
        $heureDubut = $data->heureDebut;
        $dateFin = $data->dateFin;
        $heureFin = $data->heureFin;
        $motantRecette = $data->recette;
        $motantCarburant = $data->carburant;
        $idLivreur = $data->idLivreur;
        $idLivreur = $data->idLivreur;

        // $this->tournee->save($dateDebut, $heureDubut, $dateFin, );

    }
}