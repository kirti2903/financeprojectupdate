import { useState } from 'react'
import { Header } from '@/components/Header'
import { Sidebar } from '@/components/Sidebar'
import { Portfolio } from '@/components/Portfolio'
import { Market } from '@/components/Market'
import { Trade } from '@/components/Trade'
import { TransactionHistory } from '@/components/TransactionHistory'
import { Settings } from '@/components/Settings'
import { apiService } from './services/api'

function App() {
  const [activeTab, setActiveTab] = useState('portfolio')
  const [sidebarOpen, setSidebarOpen] = useState(false)
  const [searchQuery, setSearchQuery] = useState('')

  const handleUserMenuClick = (action: string) => {
    switch (action) {
      case 'profile':
      case 'settings':
        setActiveTab('settings')
        break
      case 'logout':
        // Handle logout logic here
        console.log('Logging out...')
        // You can add actual logout functionality here
        break
      default:
        break
    }
  }



  const renderContent = () => {
    switch (activeTab) {
      case 'portfolio':
        return <Portfolio />
      case 'market':
        return <Market />
      case 'trade':
        return <Trade />
      case 'history':
        return <TransactionHistory />
      case 'settings':
        return <Settings />
      default:
        return <Portfolio />
    }
  }

  return (
    <div className="min-h-screen bg-gradient-to-br from-slate-900 via-purple-900 to-slate-900">
      <Header 
        onMenuToggle={() => setSidebarOpen(!sidebarOpen)} 
        onSearch={(query) => {
          setSearchQuery(query)
          setActiveTab('market')
        }}
        onUserMenuClick={handleUserMenuClick}
      />
      

      
      <div className="flex">
        <Sidebar 
          activeTab={activeTab} 
          onTabChange={setActiveTab} 
          isOpen={sidebarOpen}
        />
        
        {sidebarOpen && (
          <div 
            className="fixed inset-0 bg-black/50 z-40 md:hidden" 
            onClick={() => setSidebarOpen(false)}
          />
        )}
        
        <main className="flex-1 p-6 md:ml-0">
          <div className="max-w-7xl mx-auto">
            {renderContent()}
          </div>
        </main>
      </div>
    </div>
  )
}

export default App