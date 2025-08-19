<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Storage;
use App\Models\User;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Redis;
use Illuminate\Validation\ValidationException;

class AuthController extends Controller  
{
    public function register(Request $request)
    {
        $request->validate([
            'name' => 'required',
            'email' => 'required|email|unique:users,email',
            'password' => 'required|min:8'
           

        ]);

        $avatarPath = null;
        if($request->hasFile('avatar')){
            $image = $request->file('avatar');
            $avatarPath = Storage::disk('public')->put('users', $image);
        }
        $user = User::create([
            'name' => $request->name,
            'email' => $request->email,
            'password' => Hash::make($request->password),
            'avatar' => $avatarPath,
        ]);
        $token = $user->createToken('auth_token')->plainTextToken;
        $user->avatar = $user->avatar ? asset('storage/' . $user->avatar) : null;
        return response()->json([

            'user' =>$user,
            'token' => $token,
        ]);
      
    }

    public function login(Request $request){
        $request->validate([
            'email' => 'required|string|email',
            'password' => 'required|string'

        ]);
        $user = User::where('email',$request->email)->first();

        if (!$user || !Hash::check($request->password,$user ->password)){
            throw ValidationException::withMessages([
                'email' => 'The provided credentials do not match our records.',
            ]);
        };  

        $token =$user->createToken('auth_token')->plainTextToken;
        $user->avatar = $user->avatar ? asset('storage/' . $user->avatar) : null;
        return response()->json([
            'user' =>$user,
            'token'=>$token
        ]);

       
    }
    public function logout(Request $request){
        $request->user()->tokens()->delete();
        return response()->json([
            'message' => 'Logged out successfully'        ]);
        }

    public function deleteaccount(Request $request){
        if(!$request->user()){
            return response()->json([
                'message'=>'User not found'
            ],404);
        }
        $request->user()->delete();
        return response()->json([
            'message'=>'Account deleted successfully'
        ],200);
    }

    public function resetpassword(Request $request){

        $request->validate([

            'email'=>'required|string|email',
            'password'=>'required|string|min:8|'
        ]);
        $user =User::where('email',$request->email)->first();
        if(!$user){
            throw ValidationException::withMessages([
                'email' => 'The provided credentials do not match our records.',
            ]);
        }
        $user->password = Hash::make($request->password);
        $user->save();
        return response()->json([
            'message'=>'Password reset successfully'

        ]);
    }
}
