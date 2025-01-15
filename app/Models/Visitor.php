<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Visitor extends Model
{
    use HasFactory;

    protected $fillable = ['name'];


    public function photos()
    {
        return $this->hasMany(Photo::class);
    }

    public function photos2()
    {
        return $this->belongsToMany(Photo::class);
    }



}
