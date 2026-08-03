<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;

class UserController extends Controller
{
    //

public function changePassword(Request $request)
{
    $request->validate([
        'current_password'
            => 'required',
        'new_password'
            => 'required|min:6|confirmed',
    ]);
    $user = auth()->user();
    // check old password
    if(!Hash::check(
        $request->current_password,
        $user->password
    )){
        return response()->json([
            "message"=>"Current password is incorrect"
        ],401);

    }

    // update password
    $user->update([
        'password'=>Hash::make( $request->new_password)
    ]);

    return response()->json([
        "message"=>"Password changed successfully"
    ]);
}
}
