<?php

namespace App\Http\Controllers\Api;
use Illuminate\Support\Facades\Storage;
use App\Http\Controllers\Controller;
use App\Models\Product;
use Illuminate\Http\Request;
use App\Http\Requests\StoreProductRequest;
use App\Http\Requests\UpdateProductRequest;

class ProductController extends Controller
{

    public function index(Request $request)
{
    $query = Product::with('category');

    // Search by product name
    if($request->search)
    {
        $query->where(
            'name',
            'like',
            '%' . $request->search . '%'
        );
    }


    // Filter by category
    if($request->category_id)
    {
        $query->where(
            'category_id',
            $request->category_id
        );
    }

    // Minimum price
    if($request->min_price)
    {
        $query->where(
            'price',
            '>=',
            $request->min_price
        );
    }


    // Maximum price
    if($request->max_price)
    {
        $query->where(
            'price',
            '<=',
            $request->max_price
        );
    }


    $products = $query
        ->latest()
        ->paginate(10);


    return response()->json([
        'products'=>$products
    ]);
}



    public function store(StoreProductRequest $request)
{
    $data = $request->validated();
    $data['seller_id'] = auth()->id();
    $product = Product::create($data);

    return response()->json([
        'message'=>'Product created successfully',
        'product'=>$product
    ],201);
}



    public function show(Product $product)
{
    return response()->json(
        $product->load([
            'category',
            'reviews.user:id,name'
        ])
    );
}

    public function update( UpdateProductRequest $request, Product $product)
{
    if($product->seller_id != auth()->id()){
    return response()->json([
        'message'=>'Unauthorized'
    ],403);
   } $product->update( $request->validated() );

    return response()->json([
        'message'=>'Product updated successfully',
        'product'=>$product
    ]);
}



    public function destroy(Product $product)
    {

    if($product->seller_id != auth()->id()){
    return response()->json([
        'message'=>'Unauthorized'
    ],403);
    }    
    $product->delete();
        return response()->json([
            'message'=>'Product deleted'
        ]);

    }

    public function uploadImage(Request $request, $id)
{
    $request->validate([
        'image' => 'required|image|mimes:jpeg,png,jpg|max:2048'
    ]);


    $product = Product::where('seller_id', auth()->id())->findOrFail($id);


    if($request->hasFile('image'))
    {

        // delete old image
        if($product->image)
        {
            Storage::disk('public')
                   ->delete($product->image);
        }


        $path = $request->file('image')
                        ->store('products','public');
        $product->update([
            'image'=>$path
        ]);

    }


    return response()->json([
        'message'=>'Image uploaded successfully',
        'product'=>$product
    ]);
}

/*public function inventory()
{
    $products = Product::where('seller_id', auth()->id())->latest()->get();

return response()->json(['products'=>$products]);

    return response()->json(['products'=>$products ]);
}*/

//update and add stock - these code are contained in SellerInventoryController
/*public function updateStock(Request $request,$id)
{
    $request->validate([
        'stock'=>'required|integer|min:0'
    ]);

    $product = Product::where('seller_id',auth()->id())->findOrFail($id);

    $product->update([
        'stock'=>$request->stock
    ]);

    return response()->json([
        'message'=>'Stock updated',
        'product'=>$product
    ]);
}*/

public function sellerProducts()
{
    $products = Product::where(
        'seller_id',
        auth()->id()
    )
    ->with('category')
    ->latest()
    ->get();


    return response()->json([
        'products'=>$products
    ]);
}
}