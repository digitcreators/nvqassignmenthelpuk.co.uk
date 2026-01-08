@extends('layouts.web')
@section('title', 'Contact NVQ Assignment Help UK – We’re Here to Assist')
@section('description', 'Need help with your order? Contact NVQ Assignment Help UK for quick support, service inquiries, and expert guidance anytime you need reliable academic help!')
@section('canonical', config('app.app_url') . Request::path())

@section('schema-script')

    <script type="application/ld+json">
    {
      "@context": "https://schema.org",
      "@type": "Organization",
      "name": "@yield('title', '')",
      "url": "@yield('canonical')",
      "logo": "https://nvqassignmenthelpuk.co.uk/public/imgs/nvq-assignment-help-uk-logo.webp",
      "sameAs": [
        "https://www.facebook.com/nvqassignmenthelpuk/",
        "https://www.instagram.com/nvqassignmenthelpuk/"
      ]
    }
    </script>
    
@endsection

@section('links')
    <script async src="https://www.google.com/recaptcha/api.js"></script>
@endsection

@section('content')
</div>
<style>
    .contact-sec{
    background-color: #e4e4e4;
    border-radius: 12px;
    margin-top: 40px;
    padding: 20px 14px;
    border: 4px double var(--color-secondary);
    }
    hr{
        border: 1px solid var(--color-secondary)
    }
    .form-input {
        width: 100%;
        -webkit-appearance: none;
        -moz-appearance: none;
        appearance: none;
        box-shadow: 2px 2px 3px 0px var(--color-secondary) !important;
        border-radius: 0.375rem;
        border: 2px solid var(--color-secondary);
        padding: 0.4rem;
        font-size: 0.9rem;
        --tw-shadow: 0 1px 2px 0 rgb(0 0 0 / 0.05);
        --tw-shadow-colored: 0 1px 2px 0 var(--tw-shadow-color);
        box-shadow: var(--tw-ring-offset-shadow, 0 0 #0000), var(--tw-ring-shadow, 0 0 #0000), var(--tw-shadow);
        outline: 2px solid transparent;
        outline-offset: 2px;
        --tw-text-opacity: 1;
        color: rgb(9 14 52 / var(--tw-text-opacity));
    }
     .icon {
        position: relative;
        background: #fff;
        border-radius: 50%;
        margin: 10px;
        width: 50px;
        height: 50px;
        font-size: 18px;
        display: flex;
        justify-content: center;
        align-items: center;
        flex-direction: column;
        border: 1px solid var(--color-secondary);
        box-shadow: 0 10px 10px rgb(185 130 111);
        cursor: pointer;
        transition: all 0.2s 
    cubic-bezier(0.68, -0.55, 0.265, 1.55);
    }
    </style>
<section class="py-5 mx-auto px-3">
    
    <div class="space-y-5 text-center">
      
        </div>

    {{-- <p class="text-center text-4xl font-semibold py-4 px-4">Contact us</p> --}}
        <!-- form -->
        <div class="container mx-auto grid grid-cols-1 md:grid-cols-2">
            <div class="text-center md:text-left lg:mt-15">
             <img src="{{asset('imgs/nvq-assignment-help-customer-support.webp')}}" class="img-fluid mx-auto hidden md:block" alt="Friendly customer support representative holding a folder and talking on the phone, representing NVQ assignment help and student support services in the UK" title="NVQ student support and assistance UK" width="563" height="560">
            </div>
            <div class="mx-auto lg:mx-8  contact-sec">

            <h1 class="text-3xl font-semibold text-center text-primary">
                        Contact Us
                        </h1>
                <div class="px-2 space-y-4 my-4 ">
                    <div id="msg-bag"></div>
                    <form class="grid grid-cols-1 md:grid-cols-2 gap-x-3 gap-y-6 mt-8 " id="contact-form"  >
                     @csrf
                        <div class="w-full space-y-2">
                              <input type="text" name="name" class="form-input" placeholder="Name" value="">
                        </div>
                      
                        <div class="w-full space-y-2">
                          <input type="text" name="email" class="form-input" placeholder="Email" value="">
                        </div>
                        
                        <div class="w-full space-y-2">
                            <input type="tel" name="Phone" id="phone" class="form-input" placeholder="Contact Number" value=""> 
                            <input type="hidden" name="phone" id="phone2" class="form-input"  value="">
                        </div>

                        <div class="w-full space-y-2">
                            {{-- <input type="text" name="country" class="" placeholder="Country" value=""> --}}
                           <select name="country"
                            class="h-[44px] w-full text-black rounded form-input text-base outline-none py-1 px-3 leading-8 bg-white ">
                            <option hidden value="0" disabled {{ old('country') ? '' : 'selected' }} class="text-gray-500">Country</option>
                            @foreach ($countries as $country)
                                <option class="bg-white" 
                                    value="{{ $country->name }}" 
                                    {{ old('country', 'United Kingdom') == $country->name ? 'selected' : '' }}>
                                    {{ $country->name }}
                                </option>    
                            @endforeach
                        </select>

                        </div>

                        <div class="w-full md:col-span-2 space-y-2">
                            
                            <input type="text" name="subject" class="form-input" placeholder="Subject" value="">
                        </div>

                        <div class="w-full md:col-span-2 space-y-2">
                            
                        <textarea name="detail" rows="2" class=" form-input h-28" placeholder="Type details here..."></textarea>
                        </div>
                        <div class="flex flex-col md:flex-row items-center lg:gap-15 gap-4 py-2 mt-5">
                        <!-- Submit Button -->
                        
                        <!-- Google Recaptcha -->
                        <div class="w-full md:w-auto flex  md:justify-end mt-4 md:mt-0">
                            <div class="g-recaptcha" data-sitekey="{{ config('services.recaptcha.key') }}"></div>
                        </div>
                        <div class=" md:w-auto flex justify-center md:justify-start">
                            <button class="btn-pri" type="submit" id="btn-submit">
                            <span>Submit</span>
                            </button>
                        </div>
                    </div>


                    </form>
                </div>
            </div>
        </div>

</section>
@endsection

@section('scripts')
    <script>
        $(document).ready(function() {
             const phoneInputField = document.querySelector("#phone");
             const phoneInput = window.intlTelInput(phoneInputField, {
                 preferredCountries: ["gb"],
                 utilsScript: "https://cdnjs.cloudflare.com/ajax/libs/intl-tel-input/17.0.8/js/utils.js",
             });
            $('#contact-form').on('submit', function(e) {
                e.preventDefault();
               
                 const phoneNumber = phoneInput.getNumber();
                 $('#phone2').val(phoneNumber);
                $.ajax({
                    url: "{{ route('contact.store') }}",
                    type: "POST",
                    headers: {
                        'X-CSRF-TOKEN': $('meta[name="csrf-token"]').attr('content')
                    },
                    data: $('#contact-form').serialize(),
                    beforeSend: function() {
                        $(".contact-form-error").empty();
                        $('#contact-form').find(':submit').attr("disabled", true);
                        $('#btn-submit').html("Submiting...");
                    },
                    complete: function() {
                        $('#contact-form').find(':submit').attr("disabled", false);
                        $('#btn-submit').html("Submit Your Query");
                    },
                    success: function(res) {

                        // console.log(res)

                        $('#msg-bag').empty();

                        let msg =
                            '<div class="bg-green-100 border w-[80%] text-center left-[10%] border-green-400 text-green-700 px-4 py-3 rounded relative mb-4" role="alert">';
                        msg += '<strong class="font-bold">Success!</strong>';
                        msg += '<span class="block sm:inline">' + res.success + '</span>';
                        msg += '</div>';

                        $('#msg-bag').append(msg);

                        $(':input', 'form')
                            .not(':button, :submit, :reset, :hidden')
                            .val('')
                            .prop('checked', false)
                            .prop('selected', false);
                    },
                    error: function(err) {
                        if (err.status == 422) {

                            $('#msg-bag').empty();

                            let msg =
                                '  <div class="mx-auto md:mx-0 md:left-[35%] bg-red-100 border w-[80%]  md:w-[30%] border-red-400 text-red-700 px-4 py-3 rounded relative mb-4 text-center" role="alert">';
                            msg += '    <strong class="font-bold ">Error!</strong>';
                            msg += '    <span class="  ">Invalid Data</span>';
                            msg += ' </div>';

                            $('#msg-bag').append(msg);

                            $.each(err.responseJSON.errors, function(i, error) {
                                var el = $('#contact-form').find('[name="' + i + '"]');
                                el.after($('<span class="contact-form-error text-red-700">' +
                                    error[0] + '</span>'));
                            });

                            $('.contact-form-error').delay(2000).fadeOut();
                        } 
                    },
                });
            });
        });
    </script>
@endsection
