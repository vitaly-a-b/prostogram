//Парсинг комментариев
export function parseComment(rawText){

    const parts = []
    const regex = /@(\w+)/g
    const matches = [...rawText.matchAll(regex)]
    let lastIndex = 0

    for (const match of matches) {

        const index = match.index

        if (index > lastIndex) {

            parts.push({
                type: 'text',
                text: rawText.slice(lastIndex, index),
            })
        }
        parts.push({
            type: 'mention',
            username: match[1],
        })
        lastIndex = index + match[0].length
    }

    if (lastIndex < rawText.length) {
        parts.push({
            type: 'text',
            text: rawText.slice(lastIndex),
        })
    }

    return parts

}
