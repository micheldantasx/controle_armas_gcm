module.exports = {
  content: [
    './app/views/**/*.html.erb',
    './app/helpers/**/*.rb',
    './app/assets/stylesheets/**/*.css',
    './app/javascript/**/*.js'
  ],
  theme: {
    extend: {
      colors: {
        primary: '#1a56db',
        secondary: '#4b5563',
        success: '#059669',
        danger: '#dc2626',
        background: '#f3f4f6'
      }
    },
  },
  plugins: [],
} 