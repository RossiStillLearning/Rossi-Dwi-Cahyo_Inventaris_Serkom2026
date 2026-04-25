@extends('layouts.app')

@section('content')
<div class="card shadow-sm">
    <div class="card-header bg-primary text-white">
        <h5 class="mb-0">Detail Produk: {{ $product->nama_produk }}</h5>
    </div>
    <div class="card-body">
        <div class="table-responsive">
            <table class="table table-striped table-bordered">
                <tbody>
                    <tr>
                        <th style="width: 200px;">ID Produk</th>
                        <td>{{ $product->id }}</td>
                    </tr>
                    <tr>
                        <th>Nama Produk</th>
                        <td>{{ $product->nama_produk }}</td>
                    </tr>
                    <tr>
                        <th>Deskripsi</th>
                        <td>{!! nl2br(e($product->deskripsi)) !!}</td>
                    </tr>
                    <tr>
                        <th>Harga</th>
                        <td>Rp {{ number_format($product->harga, 0, ',', '.') }}</td>
                    </tr>
                    <tr>
                        <th>Stok Barang</th>
                        <td>{{ $product->stok_barang }} unit</td>
                    </tr>
                    <tr>
                        <th>Tanggal Ditambahkan</th>
                        <td>{{ $product->created_at->format('d M Y, H:i') }} WIB</td>
                    </tr>
                    <tr>
                        <th>Terakhir Diperbarui</th>
                        <td>{{ $product->updated_at->format('d M Y, H:i') }} WIB</td>
                    </tr>
                </tbody>
            </table>
        </div>
        
        <div class="mt-3">
            <a href="{{ route('products.index') }}" class="btn btn-secondary">Kembali</a>
        </div>
    </div>
</div>
@endsection