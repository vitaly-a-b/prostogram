export function useUsername(store) {
    const getUsername = () => store.state.username
    const setUsername = (name) => store.commit('setUsername', name)
    return { getUsername, setUsername }
}
