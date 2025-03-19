// Configure your import map in config/importmap.rb. Read more: https://github.com/rails/importmap-rails
import "@hotwired/turbo-rails"
import "controllers"
import "bootstrap"
import { createApp } from 'vue'
import ArticleList from './components/ArticleList.vue'
//= require rails-ujs
//= require turbolinks
//= require_tree .

createApp(ArticleList).mount('#app')
