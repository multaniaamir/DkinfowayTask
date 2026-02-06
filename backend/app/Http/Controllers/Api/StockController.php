<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Stock;
use App\Models\StoreBranch;
use Illuminate\Http\Request;

class StockController extends Controller
{
    public function index(Request $request)
{
    $query = Stock::with('storeBranch');

    if ($request->filled('search')) {
        $search = $request->search;
        $query->where(function ($q) use ($search) {
            $q->where('item_code', 'like', "%{$search}%")
              ->orWhere('item_name', 'like', "%{$search}%");
        });
    }

    if ($request->filled('sortBy')) {
        $direction = $request->boolean('sortDesc') ? 'desc' : 'asc';
        $query->orderBy($request->sortBy, $direction);
    }

    $startRow = (int) $request->input('startRow', 0);
    $endRow   = (int) $request->input('endRow', 100); 

    $perPage = max(1, $endRow - $startRow);           

    $page = max(1, (int) floor($startRow / $perPage) + 1);

    $stocks = $query->paginate($perPage, ['*'], 'page', $page);

    return response()->json([
        'rowData'   => $stocks->items(),
        'rowCount'  => $stocks->total(),     
    ]);
}

    public function store(Request $request)
    {
        $data = $request->validate([
            '*.stock_no' => 'required|integer|unique:stocks,stock_no',
            '*.item_code' => 'required|string',
            '*.item_name' => 'required|string',
            '*.quantity' => 'required|integer',
            '*.location' => 'required|string',
            '*.store_branch_id' => 'required|exists:store_branches,id',
            '*.in_stock_date' => 'required|date',
        ]);

        Stock::insert($data);
        return response()->json(['message' => 'Stocks saved']);
    }

    public function destroy($id)
    {
        $stock = Stock::findOrFail($id);
        $stock->delete();
        return response()->json(['message' => 'Stock deleted']);
    }

    public function getStoreBranches()
    {
        $branches = StoreBranch::select('id', 'name')->get();
        
        return response()->json($branches);
    }
}