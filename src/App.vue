<script setup>
import { computed, onMounted, ref } from 'vue';
import {
  ArrowRight,
  BookOpen,
  Code2,
  Github,
  Mail,
  MonitorPlay,
  Sparkles,
  Wrench
} from 'lucide-vue-next';
import { publicApi } from './api/public';

const tools = ref([]);
const articles = ref([]);
const errorMessage = ref('');

const featuredTools = computed(() => tools.value.slice(0, 3));
const latestArticles = computed(() => articles.value.slice(0, 3));

const skills = [
  'Vue 3',
  'Spring Boot',
  'Docker',
  'MySQL',
  'Redis',
  'Nginx',
  '教学工具',
  '内容管理'
];

function normalizeUrl(url) {
  if (!url) {
    return '#';
  }
  if (url.startsWith('/') || url.startsWith('http://') || url.startsWith('https://')) {
    return url;
  }
  return `/${url}`;
}

onMounted(async () => {
  try {
    const [toolRows, articleRows] = await Promise.all([
      publicApi.tools(),
      publicApi.articles()
    ]);
    tools.value = toolRows;
    articles.value = articleRows;
  } catch (error) {
    console.warn('[portal] load public data failed', error);
    errorMessage.value = error.message;
  }
});
</script>

<template>
  <div class="site-shell">
    <header class="site-header">
      <a class="brand" href="#home">
        <span class="brand-dot"></span>
        <strong>打饺子</strong>
      </a>
      <nav>
        <a href="#home">首页</a>
        <a href="#about">关于我</a>
        <a href="#tools">教学工具</a>
        <a href="#blog">博客</a>
        <a href="#contact">联系我</a>
      </nav>
      <a class="download-button" href="#tools">
        <Sparkles :size="16" />
        <span>开始学习</span>
      </a>
    </header>

    <main>
      <section id="home" class="hero-section">
        <div class="hero-copy">
          <span class="eyebrow">👋 你好，我是</span>
          <h1>打饺子</h1>
          <h2>一个正在搭建完整交付链路的学习型项目</h2>
          <p>
            这里会展示文章、教学工具和项目实践。管理端负责维护内容，前台门户负责把内容清晰地展示给普通访问者。
          </p>
          <div class="hero-actions">
            <a class="primary-link" href="#tools">
              <span>查看教学工具</span>
              <ArrowRight :size="17" />
            </a>
            <a class="secondary-link" href="#contact">
              <span>联系我</span>
              <Mail :size="17" />
            </a>
          </div>
          <div class="social-row">
            <Github :size="20" />
            <Code2 :size="20" />
            <Mail :size="20" />
          </div>
        </div>

        <div class="hero-visual" aria-label="工作台插画">
          <div class="screen-card">
            <div class="screen-top">
              <span></span>
              <span></span>
              <span></span>
            </div>
            <div class="code-lines">
              <i></i><i></i><i></i><i></i><i></i>
            </div>
          </div>
          <div class="desk-card">
            <MonitorPlay :size="44" />
            <strong>Docker + Vue + Spring Boot</strong>
          </div>
        </div>
      </section>

      <p v-if="errorMessage" class="error-text">{{ errorMessage }}</p>

      <section id="about" class="about-card">
        <div>
          <div class="section-title">
            <BookOpen :size="18" />
            <h3>关于我</h3>
          </div>
          <p>
            我在用一个真实项目学习从本地开发、容器化、Compose 到后续 Kubernetes 的完整流程。这个门户会逐步承载文章、工具和项目成果。
          </p>
          <a class="light-button" href="#blog">
            <span>查看更多文章</span>
            <ArrowRight :size="16" />
          </a>
        </div>

        <div class="skill-panel">
          <div class="section-title">
            <Code2 :size="18" />
            <h3>项目技能栈</h3>
          </div>
          <div class="skill-grid">
            <span v-for="item in skills" :key="item">{{ item }}</span>
          </div>
        </div>
      </section>

      <section id="tools" class="content-section">
        <div class="section-head">
          <div class="section-title">
            <Wrench :size="18" />
            <h3>教学工具</h3>
          </div>
          <a href="#blog">查看文章 <ArrowRight :size="15" /></a>
        </div>
        <div class="card-grid">
          <article v-for="tool in featuredTools" :key="tool.id" class="project-card">
            <div class="project-thumb">
              <Wrench :size="34" />
            </div>
            <h4>{{ tool.name }}</h4>
            <p>{{ tool.description }}</p>
            <div class="tag-row">
              <span>{{ tool.category }}</span>
              <span>{{ tool.status }}</span>
            </div>
            <a class="card-link" :href="normalizeUrl(tool.url)" target="_blank" rel="noreferrer">
              打开工具 <ArrowRight :size="15" />
            </a>
          </article>
        </div>
      </section>

      <section id="blog" class="content-section">
        <div class="section-head">
          <div class="section-title">
            <BookOpen :size="18" />
            <h3>最新博客</h3>
          </div>
        </div>
        <div class="blog-grid">
          <article v-for="article in latestArticles" :key="article.id" class="blog-card">
            <div>
              <h4>{{ article.title }}</h4>
              <p>{{ article.summary }}</p>
            </div>
            <span>2026-04-29</span>
          </article>
        </div>
      </section>
    </main>

    <footer id="contact">
      <span>© 2026 打饺子. All rights reserved.</span>
      <a href="#home">回到顶部</a>
    </footer>
  </div>
</template>
