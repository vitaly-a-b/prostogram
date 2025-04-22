<script setup>

    import {useStore} from "vuex";
    import {useUsername} from "@/state/helper";

    const store = useStore()
    const {getUsername} = useUsername(store)

</script>

<template>

    <footer class="text-body-secondary py-5">
        <div class="container">
            <p class="float-end mb-1">
                <a class="link-primary btn btn-light" href="#">На верх страницы</a>

            </p>
            <p class="mb-0">
                <RouterLink class="link-primary btn btn-light" :to="{name: 'list', params: {username: getUsername()}}">Главная Страница</RouterLink>
            </p>
        </div>
    </footer>



</template>

<style scoped>

</style>
