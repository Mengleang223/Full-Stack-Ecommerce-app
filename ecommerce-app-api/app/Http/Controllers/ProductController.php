<?php

namespace App\Http\Controllers;

use App\Http\Controllers\Controller;
use App\Models\Category;
use App\Models\Product;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Redis;
use Illuminate\Support\Facades\Storage;

class ProductController extends Controller
{

    public function index()
    {

        $categories = Category::with([
            'products' => function ($query) {
                $query->select('id', 'name', 'price', 'image', 'stock_status', 'is_featured', 'category_id', 'description')
                    ->limit(5);
            },



        ])->latest()->get(['id', 'name']);


        $groupedProducts = $categories->map(function ($category) {
            if ($category->products->isEmpty()) {
                return null;
            }
            return [
                'category_id' => $category->id,
                'category_name' => $category->name,
                'category_description' => $category->description,
                'products' => $category->products->map(function ($product) {
                    return [
                        'id' => $product->id,
                        'name' => $product->name,
                        'price' => $product->price,
                        'image' => asset('storage/' . $product->image),
                        'stock_status' => $product->stock_status,
                        'is_featured' => $product->is_featured,
                        'category_id' => $product->category_id,
                        'description' => $product->description,
                    ];
                }),


            ];
        })->filter()->values();
        $featuredProducts = Product::where('is_featured', true)->limit(10)->get([
            'id',
            'name',
            'price',
            'image',
            'description'
        ]);

        $isFeatured = $featuredProducts->map(fn($product) => [
            'id' => $product->id,
            'name' => $product->name,
            'price' => $product->price,
            'image' => $product->image ? asset('storage/' . $product->image) : null,
            'description' => $product->description,
        ]);

        return response()->json([
            'groupedProducts' => $groupedProducts,
            'featuredProducts' => $isFeatured,
        ]);
    }
    public function store(Request $request)
    {
        $request->validate([
            'name' => 'required|string',
            'price' => 'required|numeric',
            'description' => 'nullable|string',
            'category_id' => 'required|exists:categories,id',
            'image' => 'nullable|image|mimes:jpeg,png,jpg|max:2048',
            'is_featured' => 'required|boolean',
        ]);
    
        $product = new Product();
        $product->name = $request->name;
        $product->price = $request->price;
        $product->description = $request->description;
        $product->category_id = $request->category_id;
        $product->is_featured = $request->is_featured; // ✅ Important!
    
        // ✅ Upload image to "storage/app/public/products"
        if ($request->hasFile('image')) {
            $path = $request->file('image')->store('products', 'public');
            $product->image = $path;
        }
    
        $product->save();
    
        return response()->json([
            'success' => true,
            'product' => [
                'id' => $product->id,
                'name' => $product->name,
                'price' => $product->price,
                'description' => $product->description,
                'category_id' => $product->category_id,
                'image' => $product->image ? asset('storage/' . $product->image) : null,
                'is_featured' => $product->is_featured,
            ]
        ]);
    }
    
    
    public function search(Request $request)
    {
        $request->validate([
            'search' => 'nullable|string',
            'min_price' => 'nullable|numeric',
            'max_price' => 'nullable|numeric'
        ]);
        $search = $request->search;
        $min_price = $request->min_price;
        $max_price = $request->max_price;

        $product = Product::when($search, function ($query, $search) {
            $query->where('name', 'like', "%{$search}%")
                ->orWhereHas('category', function ($query) use ($search) {
                    $query->where('name', 'like', "%{$search}%");
                });
        })->when($min_price, function ($query, $min_price) {
            $query->where('price', '>=', $min_price);
        })->when($max_price, function ($query, $max_price) {
            $query->where('price', '<=', $max_price);
        })->when(!$search && !$min_price && !$max_price, function ($query) {
            $query->latest()->limit(10);
        })->get();


        $product = $product->map(function ($product) {
            return [
                'id' => $product->id,
                'name' => $product->name,
                'price' => $product->price,
                'image' => $product->image ? asset('storage/' . $product->image) : null,
                'description' => $product->description,
                'stock_status' => $product->stock_status,
            ];
        })->values();
        return response()->json([
            $product
        ]);
    }


    public function getProductsByCategory($cateId)
    {
        $category = Category::findOrFail($cateId);
        if (!$category) {
            return response()->json([
                'message' => 'Category not found'
            ], 404);
        }
        $products = $category->products()->paginate(10);
        $featuredProducts = $category->products()->where('is_featured', true)->get();
        $products = $products->map(function ($product) {
            return [
                'id' => $product->id,
                'name' => $product->name,
                'price' => $product->price,
                'image' => asset('storage/' . $product->image),
                'stock_status' => $product->stock_status,
                'is_featured' => $product->is_featured,
                'category_id' => $product->category_id,
                'description' => $product->description,

            ];
        })->values();
        return response()->json(
            $products,

        );
    }
}
