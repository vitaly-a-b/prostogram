<?php

namespace App\Http\Controllers;

use App\Models\Photo;
use App\Models\Visitor;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Session;
use Illuminate\Support\Facades\Storage;
use mysql_xdevapi\Exception;
use Symfony\Component\HttpFoundation\File\File;

class AddController extends Controller
{
    //


    public function index(int $id = null){

        $this->checkVisitors($id);

        // если была ошибка
        if (Session::has('err')){
            $message = Session::get('err');
            Session::forget('err');
        }

        return view('add', ['id' => $this->visitorId ?? '', 'visitorName' => $this->visitorName, 'message' => $message ?? null]);
    }




    public function addData(){

        // удаляем не цифры из строки
        !empty($_POST['visitor']) && $_POST['visitor'] = preg_replace('/\D/', '', $_POST['visitor']);

        $this->checkVisitors( !empty($_POST['visitor']) ? $_POST['visitor'] : null);

        // анализируем коммент на наличие отметок о пользователях
        preg_match_all('/@\w+/im', $_POST['comment'], $matches);

        // если отметки найдены, то проверим есть ли такие пользователи в БД
        if (!empty($matches[0]) && is_array($matches[0])){

            $str = '';

            foreach ($matches[0] as $key => $item){
                $matches[0][$key] = ucfirst(preg_replace('/@/', '', $item));
                $str .= "'{$matches[0][$key]}', ";
            }

            // удаляем дубликаты если они есть
            $matches[0] = array_unique($matches[0]);

            $str = trim($str, ', ');

            $sql = 'select * from visitors where name IN ('. $str . ')';

            $res = DB::select($sql);

            // если всех или некоторых пользователей нет, то отсутствующих добавим в БД
            if (!$res || count($matches[0]) !== count($res)){

                $arr = [];

                foreach ($matches[0] as $match){

                    foreach ($res as $el){
                        if (!strcasecmp($el->name, $match)){
                            continue 2;
                        }
                    }
                    $arr[] = $match;
                }

                // если массив не пуст то из находящихся там имен сформируем новых пользователей
                if (!empty($arr)){

                    foreach ($arr as $key => $item){
                        $data[$key] = ['name' => $item, 'created_at' => date('Y-m-d H:i:s'), 'updated_at' => date('Y-m-d H:i:s'),];
                    }

                    DB::begintransaction();
                    Visitor::insert($data);
                    $startID = DB::select('select last_insert_id() as id');
                    $startID = $startID[0]->id;
                    $lastID = $startID + count($data) - 1;
                    DB::commit();
                }

            }

            // для добавления связи многие ко многим заполняем массив $manyToManyId
            $manyToManyId = [];

            foreach ($res as $value){
                $manyToManyId[] = $value->id;
            }

            // если были добавлены новые пользователи отмеченные на фото
            if (!empty($startID) && !empty($lastID)){

                for ($i = $startID; $i <= $lastID; $i++){
                    $manyToManyId[] = $i;
                }
            }

        }

        // проверка на отсутствие файла
        if (empty($_FILES['photo']['name'])){

            Session::put('err', 'Не добавлен файл для загрузки');
            return redirect('/add/' . $this->visitorId);

        }

        $path = Storage::disk('public')->putFile('/images', new \Illuminate\Http\File($_FILES['photo']['tmp_name']));

        $data = [];
        $data['visitors_id'] = $this->visitorId;
        $data['comment'] = $_POST['comment'];
        $data['img'] = $path;

        DB::begintransaction();
        $photo = Photo::create($data);

        // добавить отметки о пользователях на фото
        if (!empty($manyToManyId)){
            $photo->visitors2()->attach($manyToManyId);
        }

        DB::commit();

        return redirect('/list/' . $this->visitorId);

    }

}
























