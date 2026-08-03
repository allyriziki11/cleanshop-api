<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;

class CustomerProfileController extends Controller
{

    // View profile
    public function show(Request $request)
    {
        return response()->json([
            "user" => $request->user()
        ]);
    }

    // Update profile
    public function update(Request $request)
    {

    $user = $request->user();

        $validated = $request->validate([
            'name'=>'required|string|max:255',
            'phone'=>'nullable|string|max:20',
            'address'=>'nullable|string|max:255',
            'city'=>'nullable|string|max:100',
            'region'=>'nullable|string|max:100',
        ]);

        $user->update($validated);

        return response()->json([
            "message"=>"Profile updated successfully",
            "user"=>$user
        ]);
    }
}