
@extends('header')

@section('main')

    <div class="container" style="margin-top: 10px; margin-bottom: 20px">
        <h1>Загрузите изображение</h1>
    </div>


    <div class="container">

        @if (!empty($message))
            <div class="alert alert-danger">{{ $message }}</div>
        @endif

        <form action="/add/ph" method="post" enctype="multipart/form-data">
            @csrf

            <div class="mb-3">
                <label for="formFile" class="form-label">Выбор файла изображения для загрузки</label>
                <input class="form-control" name="photo" type="file" id="formFile">
            </div>

            <div class="mb-3">
                <label for="exampleFormControlTextarea1" class="form-label">Комментарий к фотографии</label>
                <textarea name="comment" class="form-control" id="exampleFormControlTextarea1" placeholder="Заполните комментарий" rows="3"></textarea>
            </div>
            <input type="hidden" name="visitor" value="{{$id}}">
            <button type="submit" class="btn btn-primary">Загрузить фотографию</button>

        </form>

    </div>




@endsection
