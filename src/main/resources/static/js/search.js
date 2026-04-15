const input = document.getElementById("searchInput");
const list = document.getElementById("suggestList");

let timer;

input.addEventListener("keyup", function () {

    clearTimeout(timer);

    timer = setTimeout(() => {

        const keyword = input.value;

        if (keyword.length < 1) {
            list.innerHTML = "";
            return;
        }

        fetch(`/search-suggest?keyword=${keyword}`)
            .then(res => res.json())
            .then(data => {

                list.innerHTML = "";

                data.forEach(book => {
                    const li = document.createElement("li");

                    li.innerText = book.title;

                    li.onclick = () => {
                        location.href = `/book/${book.id}/view`;
                    };

                    list.appendChild(li);
                });
            });

    }, 300);
});