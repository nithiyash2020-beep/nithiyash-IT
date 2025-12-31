import { useState, useEffect } from 'react';
import { ChevronLeft, ChevronRight, Sparkles, Gift, Star, TrendingUp } from 'lucide-react';

const slides = [
  {
    id: 1,
    title: "Happy New Year 2016!",
    subtitle: "Start the year with amazing deals on refurbished electronics",
    description: "Up to 60% OFF on all products",
    bgImage: "https://images.pexels.com/photos/1587927/pexels-photo-1587927.jpeg?auto=compress&cs=tinysrgb&w=1920",
    bgGradient: "from-blue-600 via-purple-600 to-pink-600",
    icon: Sparkles,
  },
  {
    id: 2,
    title: "New Year Special Offers",
    subtitle: "Premium refurbished mobiles at unbeatable prices",
    description: "6-month warranty • 32-point quality check",
    bgImage: "https://images.pexels.com/photos/3184360/pexels-photo-3184360.jpeg?auto=compress&cs=tinysrgb&w=1920",
    bgGradient: "from-green-600 via-teal-600 to-blue-600",
    icon: Gift,
  },
  {
    id: 3,
    title: "Certified Quality Products",
    subtitle: "100% genuine refurbished electronics",
    description: "15 days replacement guarantee",
    bgImage: "https://images.pexels.com/photos/1629212/pexels-photo-1629212.jpeg?auto=compress&cs=tinysrgb&w=1920",
    bgGradient: "from-orange-600 via-red-600 to-pink-600",
    icon: Star,
  },
  {
    id: 4,
    title: "Upgrade Your Tech in 2016",
    subtitle: "Latest laptops, desktops & accessories",
    description: "Affordable prices • Premium quality",
    bgImage: "https://images.pexels.com/photos/1262304/pexels-photo-1262304.jpeg?auto=compress&cs=tinysrgb&w=1920",
    bgGradient: "from-yellow-500 via-orange-500 to-red-500",
    icon: TrendingUp,
  },
];

export function NewYearSlider() {
  const [currentSlide, setCurrentSlide] = useState(0);
  const [isAutoPlaying, setIsAutoPlaying] = useState(true);

  useEffect(() => {
    if (!isAutoPlaying) return;

    const interval = setInterval(() => {
      setCurrentSlide((prev) => (prev + 1) % slides.length);
    }, 5000);

    return () => clearInterval(interval);
  }, [isAutoPlaying]);

  const nextSlide = () => {
    setCurrentSlide((prev) => (prev + 1) % slides.length);
    setIsAutoPlaying(false);
  };

  const prevSlide = () => {
    setCurrentSlide((prev) => (prev - 1 + slides.length) % slides.length);
    setIsAutoPlaying(false);
  };

  const goToSlide = (index: number) => {
    setCurrentSlide(index);
    setIsAutoPlaying(false);
  };

  return (
    <div className="relative w-full h-[500px] overflow-hidden rounded-xl shadow-2xl">
      {slides.map((slide, index) => {
        const Icon = slide.icon;
        return (
          <div
            key={slide.id}
            className={`absolute inset-0 transition-all duration-700 ease-in-out ${
              index === currentSlide
                ? 'opacity-100 translate-x-0'
                : index < currentSlide
                ? 'opacity-0 -translate-x-full'
                : 'opacity-0 translate-x-full'
            }`}
          >
            <div className="w-full h-full relative overflow-hidden flex items-center justify-center">
              <div
                className="absolute inset-0 bg-cover bg-center"
                style={{ backgroundImage: `url(${slide.bgImage})` }}
              ></div>
              <div className={`absolute inset-0 bg-gradient-to-br ${slide.bgGradient} opacity-75`}></div>
              <div className="absolute inset-0 bg-black opacity-30"></div>

              <div className="absolute top-0 left-0 w-full h-full">
                <div className="absolute top-10 left-10 text-white opacity-20 animate-pulse">
                  <Sparkles className="h-16 w-16" />
                </div>
                <div className="absolute bottom-20 right-20 text-white opacity-20 animate-pulse" style={{ animationDelay: '1s' }}>
                  <Sparkles className="h-20 w-20" />
                </div>
                <div className="absolute top-1/3 right-1/4 text-white opacity-10 animate-pulse" style={{ animationDelay: '2s' }}>
                  <Star className="h-24 w-24" />
                </div>
              </div>

              <div className="relative z-10 text-center px-8 max-w-4xl">
                <div className="mb-6 flex justify-center">
                  <Icon className="h-20 w-20 text-white animate-bounce" />
                </div>
                <h2 className="text-5xl md:text-6xl font-bold text-white mb-4 drop-shadow-lg animate-fade-in">
                  {slide.title}
                </h2>
                <p className="text-2xl md:text-3xl text-white mb-6 font-semibold drop-shadow-md">
                  {slide.subtitle}
                </p>
                <div className="inline-block bg-white bg-opacity-30 backdrop-blur-sm px-8 py-4 rounded-full">
                  <p className="text-xl text-white font-bold">
                    {slide.description}
                  </p>
                </div>
              </div>
            </div>
          </div>
        );
      })}

      <button
        onClick={prevSlide}
        className="absolute left-4 top-1/2 -translate-y-1/2 bg-white bg-opacity-30 hover:bg-opacity-50 backdrop-blur-sm text-white p-3 rounded-full transition-all duration-300 hover:scale-110 z-20"
        aria-label="Previous slide"
      >
        <ChevronLeft className="h-6 w-6" />
      </button>

      <button
        onClick={nextSlide}
        className="absolute right-4 top-1/2 -translate-y-1/2 bg-white bg-opacity-30 hover:bg-opacity-50 backdrop-blur-sm text-white p-3 rounded-full transition-all duration-300 hover:scale-110 z-20"
        aria-label="Next slide"
      >
        <ChevronRight className="h-6 w-6" />
      </button>

      <div className="absolute bottom-6 left-1/2 -translate-x-1/2 flex space-x-3 z-20">
        {slides.map((_, index) => (
          <button
            key={index}
            onClick={() => goToSlide(index)}
            className={`transition-all duration-300 rounded-full ${
              index === currentSlide
                ? 'w-12 h-3 bg-white'
                : 'w-3 h-3 bg-white bg-opacity-50 hover:bg-opacity-75'
            }`}
            aria-label={`Go to slide ${index + 1}`}
          />
        ))}
      </div>
    </div>
  );
}
