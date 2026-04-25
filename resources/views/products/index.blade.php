@extends('layouts.app')

@section('content')
    <div class="card shadow-sm">
        <div class="card-body">
            <div class="d-flex justify-content-between align-items-center mb-3">
                <h4 class="mb-0">Daftar Produk</h4>
                <div>
                    <a href="{{ route('products.create') }}" class="btn btn-primary">Tambah Produk</a>
                    <a href="{{ route('products.export_pdf') }}" class="btn btn-danger">Export PDF</a>
                </div>
            </div>

            <form action="{{ route('products.index') }}" method="GET" class="mb-3">
                <div class="input-group">
                    <input type="text" name="search" class="form-control" placeholder="Cari nama produk..."
                        value="{{ request('search') }}">
                    <button class="btn btn-outline-secondary" type="submit">Cari</button>
                </div>
            </form>

            <div class="table-responsive">
                <table class="table table-bordered table-hover">
                    <thead class="table-dark">
                        <tr>
                            <th>No</th>
                            <th>
                                <a href="{{ request()->fullUrlWithQuery(['sort_by' => 'nama_produk', 'sort_order' => request('sort_order') == 'asc' ? 'desc' : 'asc']) }}"
                                    class="text-white text-decoration-none">
                                    Nama Produk ↕
                                </a>
                            </th>
                            <th>Deskripsi</th>
                            <th>
                                <a href="{{ request()->fullUrlWithQuery(['sort_by' => 'harga', 'sort_order' => request('sort_order') == 'asc' ? 'desc' : 'asc']) }}"
                                    class="text-white text-decoration-none">
                                    Harga ↕
                                </a>
                            </th>
                            <th>
                                <a href="{{ request()->fullUrlWithQuery(['sort_by' => 'stok_barang', 'sort_order' => request('sort_order') == 'asc' ? 'desc' : 'asc']) }}"
                                    class="text-white text-decoration-none">
                                    Stok ↕
                                </a>
                            </th>
                            <th>Terakhir Diupdate</th>
                            <th>Aksi</th>
                        </tr>
                    </thead>
                    <tbody>
                        @forelse($products as $index => $product)
                            <tr>
                                <td>{{ $products->firstItem() + $index }}</td>
                                <td>{{ $product->nama_produk }}</td>
                                <td style="max-width: 150px; white-space: nowrap; overflow: hidden; text-overflow: ellipsis;">
                                    {{ Str::limit($product->deskripsi, 30) }}
                                </td>
                                <td>Rp {{ number_format($product->harga, 0, ',', '.') }}</td>
                                <td>{{ $product->stok_barang }}</td>
                                <td>{{ $product->updated_at->format('d M Y, H:i') }}</td>
                                <td>
                                    <a href="{{ route('products.show', $product->id) }}"
                                        class="btn btn-sm btn-info text-white">Detail</a>

                                    <a href="{{ route('products.edit', $product->id) }}" class="btn btn-sm btn-warning">Edit</a>

                                    <form action="{{ route('products.destroy', $product->id) }}" method="POST" class="d-inline"
                                        onsubmit="return confirm('Apakah Anda yakin ingin menghapus produk ini?');">
                                        @csrf
                                        @method('DELETE')
                                        <button type="submit" class="btn btn-sm btn-danger">Hapus</button>
                                    </form>
                                </td>
                            </tr>
                        @empty
                            <tr>
                                <td colspan="5" class="text-center">Data produk tidak ditemukan.</td>
                            </tr>
                        @endforelse
                    </tbody>
                </table>
            </div>

            <div class="d-flex justify-content-end">
                {{ $products->links() }}
            </div>
        </div>
    </div>
@endsection