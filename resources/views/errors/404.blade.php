@extends('layouts.web')

@section('title', 'Woops! 404 Not Found')
@section('description', '')
@section('canonical', config('app.app_url') . Request::path() )

@section('content')


    <section class="container mx-auto my-4 px-4 py-5">

        {{-- <h1 class="text-primary text-4xl my-4"><strong>About</strong></h1> --}}

        <div class="my-10">
           <img class="mx-auto img-fluid" src="{{asset('imgs/404.webp')}}" alt="Not Found" width="500" height="395">
            </div>

        <div class="text-center py-5 ">
           <a href="{{route('order')}}" class="corner-btn">
              <span class="corner-fold">
                <span class="corner-cut"></span>
              </span>
              <span class="sweep-layer"></span>
              <span class="btn-text">Hire NVQ Assignment Helpers!</span>
            </a>
        </div>
    </section>

@endsection



