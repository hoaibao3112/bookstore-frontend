// API Configuration for GitHub Pages Deployment
const CONFIG = {
  // Development (local)
  development: {
    API_BASE_URL: 'http://localhost:5000/api',
    IS_PRODUCTION: false
  },
  
  // Production (deployed backend)
  production: {
    API_BASE_URL: 'https://your-backend-app.herokuapp.com/api', // Thay đổi URL này sau khi deploy backend
    IS_PRODUCTION: true
  }
};

// Auto-detect environment
const isLocalhost = window.location.hostname === 'localhost' || 
                   window.location.hostname === '127.0.0.1' || 
                   window.location.hostname === '';

// Export current environment config
const API_CONFIG = isLocalhost ? CONFIG.development : CONFIG.production;

// Helper functions
const getApiUrl = (endpoint) => {
  return `${API_CONFIG.API_BASE_URL}${endpoint.startsWith('/') ? endpoint : '/' + endpoint}`;
};

// Export for use in other files
window.API_CONFIG = API_CONFIG;
window.getApiUrl = getApiUrl;

console.log('Current Environment:', isLocalhost ? 'Development' : 'Production');
console.log('API Base URL:', API_CONFIG.API_BASE_URL);