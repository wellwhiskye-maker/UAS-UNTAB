<?php

namespace App\Http\Controllers;

use App\Models\Dosen;
use Illuminate\Http\Request;

class DosenController extends Controller
{
    // GET /api/dosen
    public function index()
    {
        return response()->json(Dosen::all());
    }

    // POST /api/dosen
    public function store(Request $request)
    {
        $request->validate([
            'nidn' => 'required|unique:dosens',
            'nama' => 'required',
            'bidang' => 'required',
        ]);

        $dosen = Dosen::create($request->all());

        return response()->json([
            'message' => 'Data dosen berhasil ditambahkan',
            'data' => $dosen
        ], 201);
    }

    // PUT /api/dosen/{id}
    public function update(Request $request, $id)
    {
        $dosen = Dosen::findOrFail($id);

        $request->validate([
            'nidn' => 'required|unique:dosens,nidn,' . $id,
            'nama' => 'required',
            'bidang' => 'required',
        ]);

        $dosen->update($request->all());

        return response()->json([
            'message' => 'Data dosen berhasil diupdate',
            'data' => $dosen
        ]);
    }

    // DELETE /api/dosen/{id}
    public function destroy($id)
    {
        $dosen = Dosen::findOrFail($id);

        $dosen->delete();

        return response()->json([
            'message' => 'Data dosen berhasil dihapus'
        ]);
    }
}