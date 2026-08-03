<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Category;
use Illuminate\Http\Request;

class AdminCategoryController extends Controller
{
    /**
     * Display all categories
     */
    public function index(Request $request)
{
    $query = Category::query();
    if ($request->filled('search')) {
        $search = $request->search;
        $query->where(function ($q) use ($search) {
            $q->where('name', 'like', "%{$search}%")
              ->orWhere('description', 'like', "%{$search}%");

        });
    }

    $categories = $query
        ->latest()
        ->get();

    return response()->json([
        'categories' => $categories
    ]);
}

    /**
     * Store new category
     */
    public function store(Request $request)
    {
        $request->validate([
            'name'=>'required|string|max:255',
            'description'=>'nullable|string'
        ]);

        $category = Category::create([
            'name'=>$request->name,
            'description'=>$request->description
        ]);

        return response()->json([
            'message'=>'Category created successfully',
            'category'=>$category
        ],201);
    }

    /**
     * Update category
     */
    public function update(
        Request $request,
        Category $category
    )
    {
        $request->validate([
            'name'=>'required|string|max:255',
            'description'=>'nullable|string'
        ]);

        $category->update([
            'name'=>$request->name,
            'description'=>$request->description
        ]);

        return response()->json([
            'message'=>'Category updated successfully',
            'category'=>$category
        ]);
    }
    /**
     * Delete category
     */
    public function destroy(Category $category)
    {
        // prevent deleting category with products
        if($category->products()->count() > 0)
        {
            return response()->json([
                'message'=>'Cannot delete category containing products'
            ],400);
        }

        $category->delete();

        return response()->json([
            'message'=>'Category deleted successfully'
        ]);
    }
}