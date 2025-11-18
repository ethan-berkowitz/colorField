//sin wave

var time = current_time / 1000;

function sine_wave(time, period, amplitude, midpoint) {
    return sin(time * 2 * pi / period) * amplitude + midpoint;
}

function sine_between(time, period, minimum, maximum) {
    var midpoint = mean(minimum, maximum);
    var amplitude = maximum - midpoint;
    return sine_wave(time, period, amplitude, midpoint);
}

image_xscale = sine_between(time, 1, 0.8, 1);
image_yscale = sine_between(time, 1, 0.8, 1);
