<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Photo extends Model
{
    use HasFactory;

    protected $fillable = ['visitors_id', 'img', 'comment'];


    public function visitors()
    {
        return $this->belongsTo(Visitor::class);
    }

    public function visitors2()
    {
        return $this->belongsToMany(Visitor::class);
    }

}
