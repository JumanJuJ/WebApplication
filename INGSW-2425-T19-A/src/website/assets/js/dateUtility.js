import "./jQuery/jquery.js"

//verifica se la data cade di sabato
export function isSaturday(dateString) {
    const [datePart, timePart] = dateString.split(' ');
    const [year, month, day] = datePart.split('-').map(Number);
    const [hour, minute, second] = timePart.split(':').map(Number);
    const date = new Date(year, month - 1, day, hour, minute, second);
    return date.getDay() === 6;
}

//verifica se la data cade di domenica
export function isSunday(dateString) {
    const [datePart, timePart] = dateString.split(' ');
    const [year, month, day] = datePart.split('-').map(Number);
    const [hour, minute, second] = timePart.split(':').map(Number);
    const date = new Date(year, month - 1, day, hour, minute, second);
    return date.getDay() === 0;
}


//verifica se la data è benformata e se mese, giorno, ore, minuti, secondi sono validi
export function isDataCorrect(data) {
    const re = /^(\d{4})-(\d{2})-(\d{2}) (\d{2}):(\d{2}):(\d{2})$/;
    const match = data.match(re);
    if (!match) 
        return false;
  
    const [, yearStr, monthStr, dayStr, hourStr, minStr, secStr] = match;
    const year  = parseInt(yearStr,  10);
    const month = parseInt(monthStr, 10);
    const day   = parseInt(dayStr,   10);
    const hour  = parseInt(hourStr,  10);
    const min   = parseInt(minStr,   10);
    const sec   = parseInt(secStr,   10);

    if (month < 1 || month > 12) 
        return false;
  
    const isLeap = (year % 4 === 0 && year % 100 !== 0) || (year % 400 === 0);
    const daysInMonth = [31, isLeap ? 29 : 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31];
    const maxDay = daysInMonth[month - 1];
    if (day < 1 || day > maxDay)
        return false;

    if (hour < 0 || hour > 23)
        return false;
    if (min  < 0 || min  > 59) 
        return false;
    if (sec  < 0 || sec  > 59) 
        return false;

    return true;
}