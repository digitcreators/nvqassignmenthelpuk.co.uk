<section class="our-service py-10">
  <div class="max-w-7xl mx-auto lg:px-12 px-4">
    
    <!-- Heading -->
    <div class="text-center">
      <h3 class="text-3xl md:text-4xl font-semibold">
        How Our NVQ Assignment Help Works?
      </h3>
      <!--<hr class="w-24 h-[3px] bg-black mx-auto my-6 border-0">-->
     
    </div>

    <!-- Steps -->
    <div class="mt-8 grid grid-cols-1 md:grid-cols-3 gap-8">
      
      <!-- Box 1 -->
      <div class="how-box text-center">
        <img
          src="{{asset('imgs/registered.webp')}}"
          alt="Register Your Order"
          title="Register Your Order"
          loading="lazy"
          class="mx-auto w-[174px] h-[174px] rounded-full bg-white p-2 object-contain"
        >
        <span class="block text-xl font-semibold mt-5">
          Register Your Order
        </span>
        <p class="mt-3 text-sm text-white">
          Share your NVQ level, requirements, and any relevant materials on our website, and then place your order.
        </p>
      </div>

      <!-- Box 2 -->
      <div class="how-box text-center">
        <img
          src="{{asset('imgs/specialist.webp')}}"
          alt="Get Paired with a Specialist"
          title="Get Paired with a Specialist"
          loading="lazy"
          class="mx-auto w-[174px] h-[174px] rounded-full bg-white p-2 object-contain"
        >
        <span class="block text-xl font-semibold mt-5">
          Get Paired with a Specialist
        </span>
        <p class="mt-3 text-sm text-white">
          Our team will review your order details and will assign a qualified writer who is experienced in your field. 
        </p>
      </div>

      <!-- Box 3 -->
      <div class="how-box text-center">
        <img
          src="{{asset('imgs/final.webp')}}"
          alt="Receive the Final Polished Work"
          title="Receive the Final Polished Work"
          loading="lazy"
          class="mx-auto w-[174px] h-[174px] rounded-full bg-white p-2 object-contain"
        >
        <span class="block text-xl font-semibold mt-5">
          Receive the Final Polished Work
        </span>
        <p class="mt-3 text-sm text-white">
          We will deliver the draft on time so that you get the chance to go through it and request edits if you want.
        </p>
      </div>

    </div>
    <div class="items-center flex justify-center mt-10">
    <a href="{{route('order')}}" class="tw-btn mt-5 lg:mt-0">
            <span class="tw-bg"></span>
            <span class="tw-text">Order Now</span>
          </a>
    </div>
  </div>
</section>
