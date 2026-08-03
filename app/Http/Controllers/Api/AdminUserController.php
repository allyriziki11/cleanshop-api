<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\User;
use Illuminate\Http\Request;

class AdminUserController extends Controller
{
    /**
     * Display all users
     */
    public function index(Request $request)
{
    $query = User::query();
    if($request->filled('search')){
        $search = $request->search;
        $query->where(function($q)
        use($search){
            $q->where('name','like',"%{$search}%")
              ->orWhere('email','like',"%{$search}%")
              ->orWhere('phone','like',"%{$search}%")
              ->orWhere('role','like',"%{$search}%");
        });
    }

    return response()->json([
        "users"=>$query
            ->latest()
            ->paginate(10)
    ]);
}

    /**
     * Change user role
     */
    public function updateRole(
        Request $request,
        User $user
    ){
        $request->validate([
            'role'=>[
                'required',
                'in:admin,seller,customer'
            ]
        ]);

        // Prevent removing your own admin role
        if(
            auth()->id() == $user->id &&
            $request->role != 'admin'
        ){
            return response()->json([
                'message'=>'You cannot remove your own admin role'
            ],403);
        }

        $user->update([
            'role'=>$request->role
        ]);

        return response()->json([
            'message'=>'User role updated successfully',
            'user'=>$user
        ]);
    }
}