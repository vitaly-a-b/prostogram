<?php

namespace App\Http\Controllers;

use App\Models\Photo;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Storage;

class DeleteController extends Controller
{
    //


    public function deletePhoto(){

        // если данные не пришли, выходим с ошибкой
        if (empty($_POST['visitor']) || empty($_POST['photo'])){
            return response()->json(false);
        }

        $id = $_POST['visitor'];
        $photo_id = $_POST['photo'];

        // проверка валидности данных
        // удаляем не цифры из строки
        $id= preg_replace('/\D/', '', $id);
        $photo_id= preg_replace('/\D/', '', $photo_id);

        DB::begintransaction();
        //$photo = DB::select("select * from photos where id = $photo_id and visitors_id = $id");
        $photo = Photo::find($photo_id);

        // если данных нет, то ошибка
        if (!$photo || $id != $photo->visitors->id) {
            return response()->json(false);
        }

        //удаляем все связи многие ко многим
        $photo->visitors2()->detach();

        // удаляем photo
        $photo->delete();

        // удаляем файл
        Storage::disk('public')->delete($photo->img);
        DB::commit();

        return response()->json(true);

    }



}
