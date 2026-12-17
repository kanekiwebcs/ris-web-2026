<script setup>
import {user,logout} from '../auth'
import {tickets} from '../ticketsStore'
import {useRouter} from 'vue-router'
const router=useRouter()
function leave(){logout();tickets.value=[];router.push('/login')}
</script>
<template><header><strong>Учебный проект · АО «Сетевая компания»</strong>
<nav v-if="user"><RouterLink to="/">Журнал</RouterLink>
<RouterLink v-if="user.role==='Dispatcher'" to="/new">Создать</RouterLink>
<span>{{user.name}}</span><button @click="leave">Выйти</button></nav>
<span v-else>Журнал ремонтов</span></header></template>
