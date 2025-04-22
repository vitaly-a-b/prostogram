<?php

namespace App\Http\Controllers;

use App\Models\Photo;
use App\Models\Visitor;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Storage;

class ListController extends Controller
{
    //


    public function input(string $userName = null){

        if ($this->checkVisitors($userName)) {

            // получаем список фото пользователя и тех фото на которых он отмечен
            $photo = DB::select("SELECT `photos`.*, `visitors`.`name`, `v`.`name` as marked_visitor_name, `photo_visitor`.`visitor_id` as marked_visitor_id
                                    FROM photos
                                        LEFT JOIN visitors ON `photos`.visitors_id = `visitors`.`id`
                                        LEFT JOIN photo_visitor ON `photos`.`id` = `photo_visitor`.`photo_id`
                                        LEFT JOIN visitors v ON `photo_visitor`.`visitor_id` = `v`.`id`
                                    WHERE `photos`.`visitors_id` = $this->visitorId OR `photos`.`id` IN (
                                        SELECT photo_id FROM photo_visitor WHERE visitor_id = $this->visitorId)
                                    ORDER BY created_at DESC;");

            if (!empty($photo)){

                //
                $photo = $this->joinStructure($photo);

                foreach ($photo as $key => $item){
                    $photo[$key]->img = \Illuminate\Support\Facades\Storage::url($photo[$key]->img);

                }

            }


        }

        // все пользователи
        $allVisitors = DB::select("select * from visitors");


        return response()->json(['id' => $this->visitorId ?? '', 'visitorName' => $this->visitorName ?? '', 'photo' =>  $photo ?? [],
            'allVisitors' => $allVisitors ?? []]);
    }





    private function joinStructure(array $res){
        $join_arr = [];

        foreach ($res as $value){

            if($value){

                if(!isset($join_arr[$value->id]))
                    $join_arr[$value->id] = $value;

                if (!empty($value->marked_visitor_id)){

                    if (!isset($join_arr[$value->id]->join)){
                        $join_arr[$value->id]->join = [];
                    }

                    $join_arr[$value->id]->join[] = ['marked_visitor_id' => $value->marked_visitor_id, 'marked_visitor_name' => $value->marked_visitor_name] ;

                }
            }
        }
        return $join_arr;
    }

}
