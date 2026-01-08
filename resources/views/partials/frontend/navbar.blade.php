<style>
    .rev{
        white-space: nowrap;
    }
    [x-cloak] { display: none !important; }
</style>
<!-- Topbar Start -->
<div class="bg-primary-one d-xl-block w-100 py-2" style="background: linear-gradient(to bottom, var(--color-secondary), var(--color-primary));">
    <div class=" lg:flex justify-between items-center mx-auto px-10 ">
        <a href="https://reviewsbank.org/review/nvqassignmenthelpuk.co.uk" target="_blant" class="text-white flex items-center lg:justify-start justify-center">
            <div class="flex items-center justify-center mr-2" bis_skin_checked="1">
                <span class="exc">Excellent</span>
               <img alt="rating" title="rating" src="{{ asset('imgs/reviewsbank.svg') }}" width="91px" height="21px" class="img-fluid rating px-2" loading="eager">
                <p class="text-sm new-hover">4.9</p>
            </div>
            <div class="flex text-sm justify-center " style="align-items:end" bis_skin_checked="1">
                <img src="{{ asset('imgs//reviewsBank.webp') }}" alt="Reviewsbank" title="Reviewsbank" height="22" width="45" class="" loading="eager">
                <span class="rev ml-1">Reviews Bank</span>
            </div>
        </a>
        <div class="lg:flex space-x-3 text-center py-2 lg:py-0">
        <div class="space-x-3 text-center sm:grid mt-1">
            <a href="https://api.whatsapp.com/send?phone=447403663991" class="text-white mr-4" target="_blank" aria-label="WhatsApp">
                <i class="fab fa-whatsapp text-white mr-2"></i>+44 7403 663991
            </a>
            <a href="tel:+44 7403 663991" class="text-white mr-4" aria-label="Phone">
                <i class="fas fa-phone-alt text-white mr-2"></i>+44 7403 663991
            </a>
            <a href="mailto:info@nvqassignmenthelpuk.co.uk" class="text-white mr-0 whitespace-nowrap" aria-label="Email">
                <i class="fas fa-envelope text-white mr-2"></i>info@nvqassignmenthelpuk.co.uk
            </a>
        </div>
        <div class="lg:mt-0 mt-3">
        <a href="https://www.facebook.com/nvqassignmenthelpuk/" class="btn btn-light btn-sm-square rounded-full" aria-label="Facebook">
            <i class="fab fa-facebook-f"></i>
        </a>
        <a href="https://www.instagram.com/nvqassignmenthelpuk/" class="btn btn-light btn-sm-square rounded-full" aria-label="Instagram">
            <i class="fab fa-instagram"></i>
        </a>
        </div>
    </div>

    </div>
</div>
</div>
<!-- Topbar End -->

<!-- Header -->

<div class="w-full text-gray-700 dark-mode:text-gray-200 dark-mode:bg-gray-800  py-1" style="background-color: #FFFFFF; box-shadow: 2px 0px 13px -2px var(--color-secondary-light);">
    <div x-data="{ open: false }"
        class="flex flex-col max-w-screen-xl px-2 mx-auto xl:items-center xl:justify-between xl:flex-row">
        <div class="flex flex-row items-center justify-between md:justify-between">
            <a class="px-2" href="{{ route('home') }}">
                <img src="{{asset('imgs/nvq-assignment-help-uk-logo.webp')}}" alt="NVQ Assignment Help UK Logo" title="NVQ Assignment Help UK Logo" width="176" height="91" loading="eager">
            </a>
            <button class="xl:hidden rounded-lg focus:outline-none focus:shadow-outline text-white" @click="open = !open" aria-label="Toggle Menu">
                <svg fill="" viewBox="0 0 20 20" class="w-6 h-6">
                    <path x-show="!open" fill-rule="evenodd"
                        d="M3 5a1 1 0 011-1h12a1 1 0 110 2H4a1 1 0 01-1-1zM3 10a1 1 0 011-1h12a1 1 0 110 2H4a1 1 0 01-1-1zM9 15a1 1 0 011-1h6a1 1 0 110 2h-6a1 1 0 01-1-1z"
                        clip-rule="evenodd"></path>
                    <path x-show="open" fill-rule="evenodd"
                        d="M4.293 4.293a1 1 0 011.414 0L10 8.586l4.293-4.293a1 1 0 111.414 1.414L11.414 10l4.293 4.293a1 1 0 01-1.414 1.414L10 11.414l-4.293 4.293a1 1 0 01-1.414-1.414L8.586 10 4.293 5.707a1 1 0 010-1.414z"
                        clip-rule="evenodd" style="display: none;"></path>
                </svg>
            </button>
        </div>
        <nav :class="{ 'flex': open, 'hidden': !open }"
            class="flex-col flex-grow pb-4 xl:pb-0 hidden xl:flex xl:justify-end xl:flex-row text-md xl:text-base ">

            <a href="{{ route('home') }}"
                class="nav-link block font-semibold py-2 px-4 hover:text-primary-one {{ request()->routeIs('home') ? 'nav-item active' : '' }}" >Home</a>

            <a href="{{ route('about') }}"
                class="nav-link block font-semibold  py-2 px-4 hover:text-primary-one {{ request()->routeIs('about') ? 'nav-item active' : '' }}">About</a>
        
            <div
                class="group inline-block relative"
                x-data="{ open: false }"
                @mouseenter="if (window.innerWidth >= 1024) open = true"
                @mouseleave="if (window.innerWidth >= 1024) open = false"
            >
            
                <!-- Button -->
                <button
                    @click="if (window.innerWidth < 1024) open = !open"
                    class="nav-link font-semibold py-2 px-4 hover:text-primary-one inline-flex items-center"
                >
                    <span class="mr-1">Levels</span>
                    <svg class="fill-current h-4 w-4"
                         xmlns="http://www.w3.org/2000/svg"
                         viewBox="0 0 20 20">
                        <path d="M9.293 12.95l.707.707L15.657 8l-1.414-1.414L10 10.828 5.757 6.586 4.343 8z" />
                    </svg>
                </button>
            
                <!-- Dropdown -->
                <ul
                    x-show="open"
                    x-cloak
                    @click.outside="open = false"
                    x-transition
                    class="servicedropdown absolute bg-white left-0 lg:-left-[2rem] text-sm text-black pt-1 z-20 w-[14rem]"
                >
                    <li class="border-b border-double border-blue-400">
                        <a @click="open = false" href="{{ route('level.1') }}" class="font-semibold py-[0.5rem] px-4 block hover:text-primary-one">Level 1</a>
                    </li>
                    <li class="border-b border-double border-blue-400">
                        <a @click="open = false" href="{{ route('level.2') }}" class="font-semibold py-[0.5rem] px-4 block hover:text-primary-one">Level 2</a>
                    </li>
                    <li class="border-b border-double border-blue-400">
                        <a @click="open = false" href="{{ route('level.3') }}" class="font-semibold py-[0.5rem] px-4 block hover:text-primary-one">Level 3</a>
                    </li>
                    <li class="border-b border-double border-blue-400">
                        <a @click="open = false" href="{{ route('level.4') }}" class="font-semibold py-[0.5rem] px-4 block hover:text-primary-one">Level 4</a>
                    </li>
                    <li class="border-b border-double border-blue-400">
                        <a @click="open = false" href="{{ route('level.5') }}" class="font-semibold py-[0.5rem] px-4 block hover:text-primary-one">Level 5</a>
                    </li>
                    <li class="border-b border-double border-blue-400">
                        <a @click="open = false" href="{{ route('level.6') }}" class="font-semibold py-[0.5rem] px-4 block hover:text-primary-one">Level 6</a>
                    </li>
                    <li class="border-b border-double border-blue-400">
                        <a @click="open = false" href="{{ route('level.7') }}" class="font-semibold py-[0.5rem] px-4 block hover:text-primary-one">Level 7</a>
                    </li>
                    <li>
                        <a @click="open = false" href="{{ route('level.8') }}" class="font-semibold py-[0.5rem] px-4 block hover:text-primary-one">Level 8</a>
                    </li>
                </ul>
            
            </div>

            <a href="{{ route('price') }}"
                class="nav-link block font-semibold   py-2 px-4 hover:text-primary-one {{ request()->routeIs('price') ? 'nav-item active' : '' }}">Pricing</a>

            <a href="{{ route('reviews') }}"
                class="nav-link block font-semibold   py-2 px-4 hover:text-primary-one {{ request()->routeIs('reviews') ? 'nav-item active' : '' }}">Reviews</a>
        
            <a href="{{ route('contact') }}"
                class="nav-link block font-semibold  py-2 px-4 hover:text-primary-one {{ request()->routeIs('contact') ? 'nav-item active' : '' }}">Contact</a>

            <a href="{{ route('order') }}"
                class="order-now-button text-white  rounded-full bg-primary-one  tada lg:my-auto my-2 mx-4 px-4 py-2 font-semibold w-32 xl:w-auto whitespace-nowrap overflow-hidden">Order
                Now</a>

            <!-- <a href="javascript:void(Tawk_API.toggle())" class="rounded hover:text-primary-one lg:my-auto lg:mx-0 my-2 mx-2 px-4 py-2 font-semibold w-32 xl:w-auto">Live Chat</a> -->

            <a href="{{ route('login') }}" class="rounded hover:text-primary-one lg:my-auto lg:mx-0 my-2 mx-2 px-4 py-2 font-semibold w-32 xl:w-auto whitespace-nowrap overflow-hidden inline-flex items-center justify-center space-x-2">
                <!-- Full User Icon SVG -->
                <svg xmlns="http://www.w3.org/2000/svg" class="h-5 w-5" fill="currentColor" viewBox="0 0 24 24">
                    <path d="M12 12c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm0 2c-2.67 0-8 1.34-8 4v2h16v-2c0-2.66-5.33-4-8-4z"/>
                </svg>
                <span class="text-center">Login</span>
            </a>


        </nav>
    </div>
</div>




















