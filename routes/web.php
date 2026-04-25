<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\ProductController;

Route::get('/', function () {
    return redirect()->route('products.index');
});

// Route untuk ekspor PDF
Route::get('/products/export-pdf', [ProductController::class, 'exportPdf'])->name('products.export_pdf');

// Route CRUD
Route::resource('products', ProductController::class);