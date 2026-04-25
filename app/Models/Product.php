<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Product extends Model
{
    use HasFactory;

    // Menentukan kolom mana saja yang boleh diisi (di-insert/update)
    protected $fillable = [
        'nama_produk',
        'deskripsi',
        'harga',
        'stok_barang',
    ];
}