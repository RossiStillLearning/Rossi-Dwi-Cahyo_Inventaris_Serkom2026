<?php

namespace App\Http\Controllers;

use App\Models\Product;
use Illuminate\Http\Request;
use Barryvdh\DomPDF\Facade\Pdf;

class ProductController extends Controller
{
    // READ: Menampilkan data dengan Pencarian, Sorting, dan Pagination
    public function index(Request $request)
    {
        $search = $request->input('search');
        $sortBy = $request->input('sort_by', 'created_at'); // default sort kolom
        $sortOrder = $request->input('sort_order', 'desc'); // default sort arah

        // Query dasar
        $query = Product::query();

        // Fitur Pencarian
        if ($search) {
            $query->where('nama_produk', 'like', "%{$search}%");
        }

        // Fitur Sorting dan Pagination
        $products = $query->orderBy($sortBy, $sortOrder)->paginate(10)->appends($request->all());

        return view('products.index', compact('products', 'sortBy', 'sortOrder', 'search'));
    }

    // Menampilkan form CREATE
    public function create()
    {
        return view('products.create');
    }

    // Menyimpan data produk baru (Dilengkapi Validasi)
    public function store(Request $request)
    {
        $validated = $request->validate([
            'nama_produk' => 'required|string|max:255',
            'deskripsi'   => 'required|string',
            'harga'       => 'required|numeric|min:0', // Validasi: Harga tidak boleh minus
            'stok_barang' => 'required|integer|min:0', // Validasi: Stok harus angka positif/nol
        ], [
            'harga.min' => 'Harga tidak boleh kurang dari 0.',
            'stok_barang.min' => 'Stok barang tidak boleh minus.'
        ]);

        Product::create($validated);

        return redirect()->route('products.index')->with('success', 'Produk berhasil ditambahkan!');
    }

    // Menampilkan form EDIT
    public function edit(Product $product)
    {
        return view('products.edit', compact('product'));
    }

    // UPDATE: Memperbarui data produk
    public function update(Request $request, Product $product)
    {
        $validated = $request->validate([
            'nama_produk' => 'required|string|max:255',
            'deskripsi' => 'required|string',
            'harga'       => 'required|numeric|min:0',
            'stok_barang' => 'required|integer|min:0',
        ]);

        $product->update($validated);

        return redirect()->route('products.index')->with('success', 'Data produk berhasil diperbarui!');
    }

    // DELETE: Menghapus data produk
    public function destroy(Product $product)
    {
        $product->delete();

        return redirect()->route('products.index')->with('success', 'Produk berhasil dihapus!');
    }

    // EXPORT: Mengunduh data dalam bentuk PDF
    public function exportPdf()
    {
        $products = Product::all();
        
        // Kita akan membuat view 'products.pdf' nanti
        $pdf = Pdf::loadView('products.pdf', compact('products'));
        
        return $pdf->download('laporan_inventaris.pdf');
    }

    // READ: Menampilkan detail spesifik satu produk
    public function show(Product $product)
    {
        return view('products.show', compact('product'));
    }
}