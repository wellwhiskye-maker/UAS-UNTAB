<?php

namespace App\Http\Controllers;

use App\Models\Mahasiswa;
use Illuminate\Http\Request;

class MahasiswaController extends Controller
{
    // GET /api/mahasiswa
    public function index()
    {
        return response()->json(Mahasiswa::all());
    }

    // POST /api/mahasiswa
    public function store(Request $request)
    {
        $request->validate([
            'nim' => 'required|unique:mahasiswas',
            'nama' => 'required',
            'prodi' => 'required',
        ]);

        $mahasiswa = Mahasiswa::create($request->all());

        return response()->json([
            'message' => 'Data berhasil ditambahkan',
            'data' => $mahasiswa
        ], 201);
    }

    // PUT /api/mahasiswa/{id}
    public function update(Request $request, $id)
    {
        $request->validate([
            'nim' => 'required',
            'nama' => 'required',
            'prodi' => 'required',
        ]);

        $mahasiswa = Mahasiswa::findOrFail($id);

        $mahasiswa->update([
            'nim' => $request->nim,
            'nama' => $request->nama,
            'prodi' => $request->prodi,
        ]);

        return response()->json([
            'message' => 'Data berhasil diubah',
            'data' => $mahasiswa
        ]);
    }
        // DELETE /api/mahasiswa/{id}
        public function destroy($id)
        {
            $mahasiswa = Mahasiswa::findOrFail($id);

            $mahasiswa->delete();

        return response()->json([
            'message' => 'Data berhasil dihapus'
        ]);
    }
}