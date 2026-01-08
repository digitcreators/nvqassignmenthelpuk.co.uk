<style>
  /* Center every slide properly */
.trustedSwiper .swiper-slide {
  display: flex;
  align-items: center;
  justify-content: center;
}

.trustedSwiper .swiper-slide img {
  max-width: 180px;   /* ⬅ smaller = less perceived gap */
  max-height: 82px;
  width: auto;
  height: auto;
  object-fit: contain;
}


</style>
<section class="relative bg-white overflow-hidden py-10">

  <!-- TOP WAVE -->
  <div class="absolute top-0 left-0 w-full leading-none">
    <svg viewBox="0 0 1440 90" preserveAspectRatio="none" class="w-full h-[90px]">
      <path
        d="M0,40 C240,80 480,0 720,20 960,40 1200,80 1440,40 L1440,0 L0,0 Z"
        fill="var(--color-primary)" />
    </svg>
  </div>

  <!-- CONTENT -->
  <div class="relative mx-auto px-4">

    <!-- HEADING -->
    <p class="text-center text-3xl font-bold mt-5">
      Trusted by Students from Prestigious Institutions
    </p>

    <!-- SWIPER -->
    <div class="swiper trustedSwiper my-6">
      <div class="swiper-wrapper items-center">

        <!-- 1 -->
        <div class="swiper-slide flex justify-center">
          <img class="object-contain"
               src="{{asset('imgs/binary.webp')}}"
               alt="Binary University">
        </div>

        <!-- 2 -->
        <div class="swiper-slide flex justify-center">
          <img class="object-contain"
               src="{{asset('imgs/birmingham.webp')}}"
               alt="University of Birmingham">
        </div>

        <!-- 3 -->
        <div class="swiper-slide flex justify-center">
          <img class="object-contain"
               src="{{asset('imgs/newcastle.webp')}}"
               alt="Newcastle University">
        </div>

        <!-- 4 -->
        <div class="swiper-slide flex justify-center">
          <img class="object-contain"
               src="{{asset('imgs/brunel.webp')}}"
               alt="Brunel University London">
        </div>

        <!-- 5 -->
        <div class="swiper-slide flex justify-center">
          <img class="object-contain"
               src="{{asset('imgs/manitoba.webp')}}"
               alt="University of Manitoba">
        </div>

        <!-- 6 -->
        <div class="swiper-slide flex justify-center">
          <img class="object-contain"
               src="{{asset('imgs/chester.webp')}}"
               alt="University of Chester">
        </div>

        <!-- 7 -->
        <div class="swiper-slide flex justify-center">
          <img class="object-contain"
               src="{{asset('imgs/derby.webp')}}"
               alt="University of Derby">
        </div>

        <!-- 8 -->
        <div class="swiper-slide flex justify-center">
          <img class="object-contain"
               src="{{asset('imgs/hallam.webp')}}"
               alt="Sheffield Hallam University">
        </div>

        <!-- 9 -->
        <div class="swiper-slide flex justify-center">
          <img class="object-contain"
               src="{{asset('imgs/idea.webp')}}"
               alt="Idea Academy">
        </div>

        <!-- 10 -->
        <!--<div class="swiper-slide flex justify-center">-->
        <!--  <img class="object-contain"-->
        <!--       src="{{asset('imgs/wolverhampton.webp')}}"-->
        <!--       alt="University of Wolverhampton">-->
        <!--</div>-->

        <!-- 11 -->
        <div class="swiper-slide flex justify-center">
          <img class="object-contain"
               src="{{asset('imgs/heriot.webp')}}"
               alt="Heriot-Watt University">
        </div>

        <!-- 12 -->
        <div class="swiper-slide flex justify-center">
          <img class="object-contain"
               src="{{asset('imgs/edinburgh.webp')}}"
               alt="Edinburgh Napier University">
        </div>

        <!-- 13 -->
        <div class="swiper-slide flex justify-center">
          <img class="object-contain"
               src="{{asset('imgs/robert.webp')}}"
               alt="Robert Gordon University">
        </div>

        <!-- 14 -->
        <!--<div class="swiper-slide flex justify-center">-->
        <!--  <img class="object-contain"-->
        <!--       src="{{asset('imgs/leeds.webp')}}"-->
        <!--       alt="Leeds Trinity University">-->
        <!--</div>-->

        <!-- 15 -->
        <div class="swiper-slide flex justify-center">
          <img class="object-contain"
               src="{{asset('imgs/bolton.webp')}}"
               alt="University of Bolton">
        </div>

        <!-- 16 -->
        <div class="swiper-slide flex justify-center">
          <img class="object-contain"
               src="{{asset('imgs/stafford.webp')}}"
               alt="Staffordshire University">
        </div>

        <!-- 17 -->
        <div class="swiper-slide flex justify-center">
          <img class="object-contain"
               src="{{asset('imgs/bedforshire.webp')}}"
               alt="University of Bedfordshire">
        </div>

        <!-- 18 -->
        <div class="swiper-slide flex justify-center">
          <img class="object-contain"
               src="{{asset('imgs/wales.webp')}}"
               alt="University of South Wales">
        </div>

        <!-- 19 -->
        <div class="swiper-slide flex justify-center">
          <img class="object-contain"
               src="{{asset('imgs/anglia.webp')}}"
               alt="Anglia Ruskin University">
        </div>

        <!-- 20 -->
        <div class="swiper-slide flex justify-center">
          <img class="object-contain"
               src="{{asset('imgs/metropoliton.webp')}}"
               alt="Cardiff Metropolitan University">
        </div>

        <!-- 21 -->
        <div class="swiper-slide flex justify-center">
          <img class="object-contain"
               src="{{asset('imgs/gcnyc.webp')}}"
               alt="GCNYC">
        </div>

        <!-- 22 -->
        <div class="swiper-slide flex justify-center">
          <img class="object-contain"
               src="{{asset('imgs/sunderland.webp')}}"
               alt="University of Sunderland">
        </div>

        <!-- 23 -->
        <div class="swiper-slide flex justify-center">
          <img class="object-contain"
               src="{{asset('imgs/stafford.webp')}}"
               alt="Staffordshire University">
        </div>

        <!-- 24 -->
        <!--<div class="swiper-slide flex justify-center">-->
        <!--  <img class="object-contain"-->
        <!--       src="{{asset('imgs/huddersfield.webp')}}"-->
        <!--       alt="University of Huddersfield">-->
        <!--</div>-->

        <!-- 25 -->
        <!--<div class="swiper-slide flex justify-center">-->
        <!--  <img class="object-contain"-->
        <!--       src="{{asset('imgs/metropoliton.webp')}}"-->
        <!--       alt="Manchester Metropolitan University">-->
        <!--</div>-->

        <!-- 26 -->
        <div class="swiper-slide flex justify-center">
          <img class="object-contain"
               src="{{asset('imgs/salford.webp')}}"
               alt="University of Salford">
        </div>

      </div>
    </div>
  </div>

  <!-- BOTTOM WAVE -->
   <div class="absolute bottom-0 left-0 w-full overflow-hidden leading-none">
  <svg viewBox="0 0 1440 90" preserveAspectRatio="none" class="w-full h-[90px]">
    <path
      d="M0,40 C240,80 480,0 720,20 960,40 1200,80 1440,40 L1440,90 L0,90 Z"
      fill="var(--color-primary)">
    </path>
  </svg>
</div>

</section>
<script>
  new Swiper('.trustedSwiper', {
  loop: true,
  speed: 500,
  autoplay: {
    delay: 1000,
    disableOnInteraction: false,
  },
  spaceBetween: 30, // ⬅ increase from 10
  slidesPerView: 4,
  breakpoints: {
    0: { slidesPerView: 1 },
    640: { slidesPerView: 2 },
    768: { slidesPerView: 3 },
    1024: { slidesPerView: 4 }
  }
});

</script>
