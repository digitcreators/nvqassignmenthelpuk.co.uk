<style>
    .form-select{
        line-height: 0rem !important;
    }
</style>
<div class=" mt-4 lg:mt-0">
    <div class="calculator mx-auto lg:mx-0 sm:max-w-sm md:max-w-md lg:max-w-lg px-4 relative">
        <div class="calculator-bg px-5 px-lg-0 border-black p-6 space-y-4">
            <div class="pricing text-center">
                <span class="text-white text-2xl font-semibold p-2 md:p-2 px-4">
                    Pricing Calculator
                </span>
            </div>

            <!-- 2-column grid for form fields -->
            <div class="grid grid-cols-1 md:grid-cols-2 gap-4 mt-2 md:mt-5">
                 <input type="text" id="name" name="name"
                    class="form-select summary @error('name') error-field @enderror"
                    placeholder="Your Name" value="{{ old('name', '') }}" />
                @error('name')
                <span class="text-red-500">{{ $message }}</span>
                @enderror

                <select id="subject" name="subject" class="form-select text-gray-400 summary">
                <option hidden="" value="0" disabled="" selected="">Subject</option>
                @foreach ($subjects as $subject)
                <option value="{{ $subject->name }}" {{ old('subject')==$subject->name ? "selected"
                    : "" }}>{{ $subject->name }}</option>
                @endforeach
                </select>
                @error('subject')
                <span class="text-red-500">{{ $message }}</span>
                @enderror

                <select name="academic_level" id="academic_level" class="form-select get-fare" aria-label="Academic Level">
                    <option hidden value="0" disabled selected>Level</option>
                    @foreach ($academic_levels as $academic_level)
                        <option class="text-sm font-bold" value="{{ $academic_level->id }}">{{ $academic_level->name }}</option>
                    @endforeach
                </select>

                <select id="deadline" name="deadlines" class="form-select get-fare" aria-label="Deadlines">
                    <option hidden value="0" disabled selected>Deadline</option>
                    @foreach ($deadlines as $deadline)
                        <option value="{{ $deadline->id }}" {{ old('deadline')==$deadline->name ?
                        "selected" : "" }} get-id="{{ $deadline->id }}">
                        {{ $deadline->name . ' / ' . \Carbon\Carbon::now()->addDays($deadline->duration_in_days)->format('d M, Y') }}
                        </option>
                    @endforeach
                </select>

                <select name="Pages" id="no_of_pages" class="form-select get-fare" aria-label="No of Pages">
                    <option hidden value="0" disabled selected>Pages</option>
                    @for ($i=1; $i<=200 ; $i++)
                        <option value="{{ $i }}" class="text-sm font-bold">
                            {{ 250*$i . ' Words - ' . $i .' Pages' }}
                        </option>
                    @endfor
                </select>

                <!-- Total Price -->
                <div class="flex flex-row justify-center items-center font-semibold space-x-2">
                    <div class="text-white">Total Price :</div>
                    <div class="text-white">£</div>
                    <div class="text-white" id="cost">0</div>
                </div>
            </div>


            <!-- Order Button -->
            <div class="flex justify-center items-center pt-3">
                <a href="{{route('order')}}" class="btn-pri "> Submit 
                    <span class="icon-box ml-2"><i class="fa fa-chevron-right"></i></span>
                    <span class="icon-box "><i class="fa fa-chevron-right"></i></span>
                    <span class="icon-box "><i class="fa fa-chevron-right"></i></span>
                </a>
            </div>
        </div>
    </div>
</div>
