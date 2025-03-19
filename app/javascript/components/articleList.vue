<template>
  <div>
    <h1>Articles</h1>
    <ul>
      <li v-for="article in articles" :key="article.id">
        {{ article.title }}
      </li>
    </ul>
  </div>
</template>

<script>
export default {
  data() {
    return { articles: [] };
  },
  async mounted() {
    const response = await fetch("/articles.json");
    this.articles = await response.json();
  }
};
</script>
