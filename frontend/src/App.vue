<template>
  <router-view />
</template>

<script setup>
</script>

<style>
* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
}

#app {
  font-family: 'Helvetica Neue', Helvetica, 'PingFang SC', 'Hiragino Sans GB', 'Microsoft YaHei', Arial, sans-serif;
  -webkit-font-smoothing: antialiased;
  -moz-osx-font-smoothing: grayscale;
}

/* 全局主题色调整 */
:root {
  --el-color-primary: #5dade2;
  --el-color-primary-light-3: #85c1e9;
  --el-color-primary-light-5: #aed6f1;
  --el-color-primary-light-7: #d6eaf8;
  --el-color-primary-light-9: #ebf5fb;
  --el-color-primary-dark-2: #3498db;
}
</style>
