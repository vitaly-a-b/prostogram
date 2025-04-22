import { createRouter, createWebHistory } from 'vue-router'
import List from "@/pages/List.vue";
import Add from "@/pages/Add.vue";
import NotFound from "@/pages/NotFound.vue";


const Router = createRouter({
    history: createWebHistory(import.meta.env.BASE_URL),

    routes: [
        {
            path: '/list/:username?',
            name: 'list',
            component: List,
        },
        {
            path: '/',
            redirect: '/list',
        },
        {
            path: '/add-photo/:username',
            name: 'add',
            component: Add,
        },
        {
            path: '/:pathMatch(.*)*',
            name: 'NotFound',
            component: NotFound
        }

    ]

})

export default Router
