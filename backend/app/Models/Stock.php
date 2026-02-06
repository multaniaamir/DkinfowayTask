<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Stock extends Model
{
    //
    public function storeBranch()
{
    return $this->belongsTo(StoreBranch::class);
}
}
