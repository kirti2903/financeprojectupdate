const API_BASE_URL = 'http://localhost:5000/api';

class ApiService {
  private async request(endpoint: string, options: RequestInit = {}) {
    const url = `${API_BASE_URL}${endpoint}`;
    const response = await fetch(url, {
      headers: {
        'Content-Type': 'application/json',
        ...options.headers,
      },
      ...options,
    });

    if (!response.ok) {
      throw new Error(`API Error: ${response.status}`);
    }

    return response.json();
  }

  async getAssets() {
    return this.request('/assets');
  }

  async getPortfolioItems() {
    return this.request('/portfolio-items');
  }

  async createPortfolioItem(data: any) {
    return this.request('/portfolio-items', {
      method: 'POST',
      body: JSON.stringify(data),
    });
  }

  async updatePortfolioItem(id: number, data: any) {
    return this.request(`/portfolio-items/${id}`, {
      method: 'PUT',
      body: JSON.stringify(data),
    });
  }

  async getTransactions() {
    return this.request('/transactions');
  }

  async createTransaction(data: any) {
    return this.request('/transactions', {
      method: 'POST',
      body: JSON.stringify(data),
    });
  }

  async getMarketData() {
    return this.request('/market-data');
  }

  async healthCheck() {
    return this.request('/health');
  }
}

export const apiService = new ApiService();