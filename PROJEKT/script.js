// Zmienna globalna, w której przechowamy pobrane pytania, żeby móc je potem sprawdzić
    let daneEgzaminu = [];

    async function zaladujEgzamin() {
        try {
            const response = await fetch('api.php');
            daneEgzaminu = await response.json(); // Zapisujemy do zmiennej globalnej
            
            const container = document.getElementById('exam-app');
            container.innerHTML = ''; 

            daneEgzaminu.forEach((pytanie, index) => {
                const widget = document.createElement('div');
                widget.className = 'widget';
                widget.id = `widget-${pytanie.id}`; // Nadajemy ID, żeby móc zmieniać kolory
                
                let html = `<h3>Pytanie ${index + 1}: ${pytanie.content}</h3>`;

                // 1. QUIZ (Pojedynczy lub wielokrotny wybór)
                if (pytanie.question_type === 'quiz' || pytanie.question_type === 'quiz_multiple') {
                    pytanie.options.forEach(opt => {
                        const type = pytanie.question_type === 'quiz' ? 'radio' : 'checkbox';
                        html += `
                            <label class="option-item">
                                <input type="${type}" name="q_${pytanie.id}" value="${opt.id}">
                                ${opt.option_text}
                            </label>`;
                    });
                } 
                
                // 2. SELECT (Lista rozwijana wewnątrz tekstu)
                else if (pytanie.question_type === 'select') {
                    let selectHtml = `<select name="q_${pytanie.id}"><option value="">-- wybierz --</option>`;
                    pytanie.options.forEach(opt => {
                        selectHtml += `<option value="${opt.id}">${opt.option_text}</option>`;
                    });
                    selectHtml += `</select>`;
                    html = `<h3>Pytanie ${index + 1}: ${pytanie.content.replace('___', selectHtml)}</h3>`;
                }

                // 3. DRAG AND DROP (Uproszczone do wyboru kolejności dla łatwości obsługi na start)
                else if (pytanie.question_type === 'drag_and_drop') {
                    html += `<p><small>Wybierz poprawną kolejność (1-4):</small></p>`;
                    pytanie.options.forEach(opt => {
                        html += `
                        <div class="sortable-item">
                            ${opt.option_text} 
                            <select name="dd_${opt.id}" style="float:right">
                                <option value="">Pozycja...</option>
                                <option value="1">1</option><option value="2">2</option>
                                <option value="3">3</option><option value="4">4</option>
                            </select>
                        </div>`;
                    });
                }

                // 4. CONNECT MATCHER (Łączenie w pary)
                else if (pytanie.question_type === 'connect_matcher') {
                    html += `<div style="display:grid; grid-template-columns: 1fr 1fr; gap: 10px;">`;
                    pytanie.options.forEach(opt => {
                        html += `<div class="option-item">${opt.option_text}</div>`;
                        html += `<div>
                                    <select name="cm_${opt.id}" style="width:100%; padding: 10px;">
                                        <option value="">Wybierz parę...</option>
                                        ${pytanie.options.map(o => `<option value="${o.match_text}">${o.match_text}</option>`).join('')}
                                    </select>
                                 </div>`;
                    });
                    html += `</div>`;
                }

                widget.innerHTML = html;
                container.appendChild(widget);
            });

        } catch (error) {
            console.error('Błąd:', error);
            document.getElementById('exam-app').innerHTML = '<p style="color:red">Błąd połączenia z API!</p>';
        }
    }

    // Funkcja uruchamiana po kliknięciu przycisku "Wyślij"
    function sprawdzEgzamin() {
        let zdobytePunkty = 0;
        let maxPunkty = daneEgzaminu.length; // Każde pytanie to 1 punkt

        // Przechodzimy przez każde pytanie z bazy i sprawdzamy, co naklikał użytkownik
        daneEgzaminu.forEach(pytanie => {
            let czyPoprawne = false;
            let widgetDiv = document.getElementById(`widget-${pytanie.id}`);

            // Sprawdzanie Quizu
            if (pytanie.question_type === 'quiz') {
                const zaznaczone = document.querySelector(`input[name="q_${pytanie.id}"]:checked`);
                if (zaznaczone) {
                    const opcjaZBazy = pytanie.options.find(o => o.id == zaznaczone.value);
                    if (opcjaZBazy && opcjaZBazy.is_correct) czyPoprawne = true;
                }
            } 
            // Sprawdzanie Quizu Wielokrotnego wyboru
            else if (pytanie.question_type === 'quiz_multiple') {
                const zaznaczoneNode = document.querySelectorAll(`input[name="q_${pytanie.id}"]:checked`);
                const zaznaczoneWartosci = Array.from(zaznaczoneNode).map(i => parseInt(i.value));
                const poprawneZBazy = pytanie.options.filter(o => o.is_correct).map(o => o.id);
                
                // Sprawdza, czy tablice są takie same (zaznaczono wszystkie poprawne i żadnych błędnych)
                czyPoprawne = JSON.stringify(zaznaczoneWartosci.sort()) === JSON.stringify(poprawneZBazy.sort());
            }
            // Sprawdzanie Selecta
            else if (pytanie.question_type === 'select') {
                const select = document.querySelector(`select[name="q_${pytanie.id}"]`);
                if (select && select.value) {
                    const opcjaZBazy = pytanie.options.find(o => o.id == select.value);
                    if (opcjaZBazy && opcjaZBazy.is_correct) czyPoprawne = true;
                }
            } 
            // Sprawdzanie Drag and Drop (Sortowania)
            else if (pytanie.question_type === 'drag_and_drop') {
                let wszystkoDobrze = true;
                pytanie.options.forEach(opt => {
                    const select = document.querySelector(`select[name="dd_${opt.id}"]`);
                    if (select.value !== opt.match_text) wszystkoDobrze = false;
                });
                czyPoprawne = wszystkoDobrze;
            } 
            // Sprawdzanie Connect Matcher (Łączenia w pary)
            else if (pytanie.question_type === 'connect_matcher') {
                let wszystkoDobrze = true;
                pytanie.options.forEach(opt => {
                    const select = document.querySelector(`select[name="cm_${opt.id}"]`);
                    if (select.value !== opt.match_text) wszystkoDobrze = false;
                });
                czyPoprawne = wszystkoDobrze;
            }

            // Wizualna informacja zwrotna (Kolory)
            if (czyPoprawne) {
                zdobytePunkty++;
                widgetDiv.style.borderLeft = "8px solid #22c55e"; // Zielony
                widgetDiv.style.backgroundColor = "#f0fdf4";
            } else {
                widgetDiv.style.borderLeft = "8px solid #ef4444"; // Czerwony
                widgetDiv.style.backgroundColor = "#fef2f2";
            }
        });

        // Wyświetlenie wyniku
        const procent = Math.round((zdobytePunkty / maxPunkty) * 100);
        alert(`Egzamin zakończony!\nZdobyłeś: ${zdobytePunkty} na ${maxPunkty} punktów (${procent}%).`);
        window.scrollTo(0, 0); // Przewija do góry, żeby użytkownik zobaczył kolory
    }

    // Start
    zaladujEgzamin();