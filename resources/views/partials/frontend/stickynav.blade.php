 {{-- sticky navbar --}}
 <section  class="hidden lg:block" >
    <div class=" w-full text-gray-700 dark-mode:text-gray-200 dark-mode:bg-gray-800 shadow-lg bg-white hidden z-11  left-0 top-0 fixed" id="content">
        <div x-data="{ open: false }"
            class="flex flex-col max-w-screen-xl px-2 mx-auto xl:items-center xl:justify-between xl:flex-row">
            <div class="flex flex-row items-center justify-between h-14" >
                <a class="flex items-center py-4 px-2 " href="{{ route('home') }}">
                    <img src="{{asset('imgs/NVQ-logo.webp')}}" alt="Logo" title="logo" class="mt-3" width="88" height="40" loading="eager">
                </a>
                <button class="xl:hidden rounded-lg focus:outline-none focus:shadow-outline" @click="open = !open">
                    <svg fill="currentColor" viewBox="0 0 20 20" class="w-6 h-6">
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
                class="flex-col flex-grow pb-4 xl:pb-0 hidden xl:flex xl:justify-end xl:flex-row">

                <a href="{{ route('home') }}" class="block font-semibold text-[#120d27] py-2 px-4 hover:text-primary-one">Home</a>

                <a href="{{ route('about') }}"
                    class="block font-semibold text-[#120d27] py-2 px-4 hover:text-primary-one">About</a>
    
                <div class="group inline-block relative" x-data="{ open: false }">
                    <button @click="open = !open" class="font-semibold  py-2 px-4 hover:text-primary-one inline-flex items-center">
                        <span class="mr-1">Levels</span>
                        <svg class="fill-current h-4 w-4" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 20 20">
                            <path d="M9.293 12.95l.707.707L15.657 8l-1.414-1.414L10 10.828 5.757 6.586 4.343 8z" />
                        </svg>
                    </button>
                    <ul 
                    class="servicedropdown absolute bg-white left-0 lg:-left-[2rem] hidden group-hover:block text-sm text-black pt-1 z-20 w-[14rem]  "
                    :class="{'block': open, 'hidden': !open}"
                >
                    <li class="border-b border-double border-blue-400">
                        <a href="{{ route('level.1') }}" class="font-semibold py-[0.5rem] px-4 block hover:text-primary-one">Level 1</a>
                    </li>
                    <li class="border-b border-double border-blue-400">
                        <a href="{{ route('level.2') }}" class="font-semibold py-[0.5rem] px-4 block hover:text-primary-one">Level 2</a>
                    </li>
                    <li class="border-b border-double border-blue-400">
                        <a href="{{ route('level.3') }}" class="font-semibold py-[0.5rem] px-4 block hover:text-primary-one">Level 3</a>
                    </li>
                    <li class="border-b border-double border-blue-400">
                        <a href="{{ route('level.4') }}" class="font-semibold py-[0.5rem] px-4 block hover:text-primary-one">Level 4</a>
                    </li>
                    <li class="border-b border-double border-blue-400">
                        <a href="{{ route('level.5') }}" class="font-semibold py-[0.5rem] px-4 block hover:text-primary-one">Level 5</a>
                    </li>
                    <li class="border-b border-double border-blue-400">
                        <a href="{{ route('level.6') }}" class="font-semibold py-[0.5rem] px-4 block hover:text-primary-one">Level 6</a>
                    </li>
                    <li class="border-b border-double border-blue-400">
                        <a href="{{ route('level.7') }}" class="font-semibold py-[0.5rem] px-4 block hover:text-primary-one">Level 7</a>
                    </li>
                    <li class="">
                        <a href="{{ route('level.8') }}" class="font-semibold py-[0.5rem] px-4 block hover:text-primary-one">Level 8</a>
                    </li>
                </ul>
            </div>

                <a href="{{ route('price') }}" class="block font-semibold text-[#120d27] py-2 px-4 hover:text-primary-one">Pricing</a>

                <a href="{{ route('reviews') }}" class="block font-semibold text-[#120d27] py-2 px-4 hover:text-primary-one">Reviews</a>



                <a href="{{ route('contact') }}" class="block font-semibold text-[#120d27] py-2 px-4 hover:text-primary-one">Contact</a>

                <a href="{{ route('order') }}"
                    class="rounded-full bg-primary-one  tada my-auto px-4 py-2 font-semibold w-32 lg:w-auto order-now-button text-white  ">Order Now</a>

                <!--<a href="javascript:void(Tawk_API.toggle())" class="rounded hover:text-primary-one lg:my-auto lg:mx-0 my-2 mx-2 px-4 py-2 font-semibold w-32 xl:w-auto">Live Chat</a>-->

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
</section>
