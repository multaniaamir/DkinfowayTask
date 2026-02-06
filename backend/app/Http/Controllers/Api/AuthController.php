<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;

class AuthController extends Controller
{
   public function login(Request $request)
{
    $credentials = $request->validate([
        'email'    => ['required', 'email'],
        'password' => ['required'],
    ]);

    if (! Auth::attempt($credentials)) {
        return response()->json(['message' => 'Unauthorized'], 401);
    }

    $user = Auth::user();

    // Create Passport token (personal access token)
    $tokenResult = $user->createToken('api-token');  // name can be anything

    return response()->json([
        'access_token' => $tokenResult->accessToken,
        'token_type'   => 'Bearer',
        'expires_in'   => $tokenResult->token->expires_at->timestamp - time(),
        'user'         => $user
    ]);
}

   public function logout(Request $request)
{
    $user = $request->user();

    foreach ($user->tokens as $token) {
        $token->revoke();
    }

    return response()->json([
        'message' => 'Logged out from all devices'
    ]);
}


}