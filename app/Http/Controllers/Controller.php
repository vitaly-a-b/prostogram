<?php

namespace App\Http\Controllers;

use App\Models\Visitor;
use Illuminate\Foundation\Auth\Access\AuthorizesRequests;
use Illuminate\Foundation\Bus\DispatchesJobs;
use Illuminate\Foundation\Validation\ValidatesRequests;
use Illuminate\Routing\Controller as BaseController;
use Illuminate\Support\Facades\DB;

class Controller extends BaseController
{
    use AuthorizesRequests, DispatchesJobs, ValidatesRequests;

    protected int $visitorId;
    protected string $visitorName;


    // проверяем есть ли пользователь с id  в БД
    // если id пользователя вообще не пришел то из БД берем первого
    protected function checkVisitors(?int $id = null): array
    {

        if (empty($id)){
            $sql = 'select * from visitors limit 1';

        }else{
            $sql = "select * from visitors where id = $id";
        }

        $res = DB::select($sql);

        // если пользователей вообще нет, то создаем одного
        if (!$res){

            $res = Visitor::create([
                'name' => 'FirstVisitor'
            ]);

            $this->visitorId = $res->id;
            $this->visitorName = $res->name;

        }else{
            $this->visitorId = $res[0]->id;
            $this->visitorName = $res[0]->name;
        }

        return ['visitorId' => $this->visitorId, 'visitorName' => $this->visitorName];

    }

}
