const defaultTheme = require('tailwindcss/defaultTheme')

module.exports = {
  content: [
    './public/*.html',
    './app/helpers/**/*.rb',
    './app/javascript/**/*.js',
    './app/views/**/*.{erb,haml,html,slim}'
  ],


  theme: {
    extend: {
      fontFamily: {
        sans: ['Inter var', ...defaultTheme.fontFamily.sans],
      },
      keyframes: {
        "fade-in": {
          '0%': { opacity: '0%' },
          '100%': { opacity: '100%' },
        }
      },
      animation: {
        "fade-in": 'fade-in 0.5s ease-in-out',
      },
      maxHeight: {
        "772": '772px',
        '732': '732px'
      },
      backgroundColor: {
        "btn-blue": "#1959A6",
        "osguard-blue": "#1959A6",
        "box-gray": "#F4F7FF",
        "light-green-gray": "#E9F7FE",
        "osguard-orange": "#FFF1DB",
        "osguard-green": "#D9F2E8"


      },
      fontSize: {
        'xxs': "10px",
        '3xs' : "8px"
      },
      borderColor: {
        "custom-lighter" : "#E7E7E7",
        "osguard-blue": "#1959A6",
        
      },
      color: {
        "gray-text": "#637381",
        "osguard-blue": "#1959A6",
      },
      textColor: {
        "osguard-blue": "#1959A6",
      },
      
      height: {
        "slim": "2px"
      },
     width: {
      "3xfull": "300%",
      "2xfull": "200%"
      }
    },
  },
  plugins: [
    require('@tailwindcss/forms'),
    require('@tailwindcss/aspect-ratio'),
    require('@tailwindcss/typography'),
    require('@tailwindcss/container-queries'),
  ]
}
