<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;


class AuthController extends Controller
{
//Register API
    public function register(Request $request)
    {
        $validated = $request->validate([
            'name' => 'required|string|max:255',
            'email' => 'required|email|unique:users',
            //'phone' => 'required|string|max:20|unique:users',
            'password' => 'required|min:6|confirmed',
            'role' => 'nullable|in:admin,seller,customer',
            'phone'=>'nullable|string|max:20',
            'address'=>'nullable|string|max:255',
            'city'=>'nullable|string|max:100',
            'region'=>'nullable|string|max:100',
        ]);


        $user = User::create([
            'name' => $validated['name'],
            'email' => $validated['email'],
            'phone' => $validated['phone'],
            'password' => Hash::make($validated['password']),
            'role' => $validated['role'] ?? 'customer',
            'address'=>$request->address,
            'city'=>$request->city,
            'region'=>$request->region,
        ]);


        $token = $user
            ->createToken('flutter_app')
            ->plainTextToken;


        return response()->json([
            'message' => 'User registered successfully',
            'user' => $user,
            'token' => $token

        ], 201);

    }
//Login API
    public function login(Request $request)
{

    $validated = $request->validate([
        'email'=>'required|email',
        'password'=>'required'

    ]);

    $user = User::where(
        'email',
        $validated['email']
    )->first();

    /*dd([
    'entered_password' => $validated['password'],
    'stored_hash' => $user?->password,
    'hash_check' => Hash::check($validated['password'], $user?->password),
]);*/


    if(!$user || !Hash::check(
        $validated['password'],
        $user->password
    ))
    {

        return response()->json([
            'message'=>'Invalid email or password'
        ],401);

    }


    $token = $user
        ->createToken('flutter_app')
        ->plainTextToken;


    return response()->json([
    'message'=>'Login successful',

    'user'=>[
        'id'=>$user->id,
        'name'=>$user->name,
        'email'=>$user->email,
        'role'=>$user->role,
    ],

    'token'=>$token
]);

}

//logout API
public function logout(Request $request)
{

    $request->user()
        ->currentAccessToken()
        ->delete();


    return response()->json([
        'message'=>'Logged out successfully'
    ]);

}
//get current user API
public function user(Request $request)
{
    return response()->json(
        $request->user()
    );
}

}