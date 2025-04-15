
@extends('header')

@section('main')

    <div class="album py-5 bg-body-tertiary">

        @if(!empty($allVisitors))
            <div class="container" style="margin-bottom: 20px">
                <label for="formFile" class="form-label">Выбор пользователя</label>
                <select class="choice-visitor form-select" name="choice-v">
                    @foreach($allVisitors as $visitor)
                        <option value="{{$visitor->id}}" {{$id === $visitor->id ? 'selected' : ''}}>{{$visitor->name}}</option>
                    @endforeach
                </select>

            </div>
        @endif


        <div class="container" style="margin-bottom: 20px">
            <a class="btn btn-primary" href="/add/{{$id}}">Добавить фото в альбом</a>
        </div>

        <div class="container">

            <div class="row row-cols-1 row-cols-sm-2 row-cols-md-3 g-3">

                @if(!empty($photo))
                    @foreach($photo as $item)

                        <div class="col">
                            <div class="card shadow-sm">
                                <div class="card-body">Автор: <strong>{{$item->name}}</strong> </div>
                                <div style="height: 350px">
                                    <img src="{{\Illuminate\Support\Facades\Storage::url($item->img)}}" class="img-fluid" alt="..." style="height: 100%; width: 100%; object-fit: cover;">
                                </div>
                                <div class="card-body">
                                    <div class="card-text" style="margin-bottom: 10px">
                                        {!! $item->comment !!}
                                    </div>
                                    <div class="d-flex justify-content-between align-items-center">
                                        @if($id == $item->visitors_id)
                                            <div class="btn-group">
                                                <form action="/delete" method="post">
                                                    @csrf
                                                    <input type="hidden" name="visitor" value="{{$item->visitors_id}}">
                                                    <input type="hidden" name="photo" value="{{$item->id}}">
                                                    <button class="btn btn-sm btn-outline-secondary" type="submit">Удалить фото</button>
                                                </form>
                                            </div>
                                        @endif
                                    </div>
                                </div>
                            </div>
                        </div>
                    @endforeach

                @else
                    <div class="col">Нет ни одной фотографии</div>

                @endif

            </div>
        </div>
    </div>



@endsection
