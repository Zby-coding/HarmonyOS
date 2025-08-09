/**
 * Format date.
 *
 * @param timestamp time
 * @param format = "yyyy-mm-dd"
 * @returns res
 *
 * 直接用 时间工具类
 */
export class Opt {
  yy: string = '';
  mm: string = '';
  dd: string = '';
  HH: string = '';
  MM: string = '';
  SS: string = '';
}

/**
 *
 * @param timestamp 得到日期的毫秒 Date
 * @param format
 * @returns
 */
export function formatDate(timestamp: number, format = 'yyyy-mm-dd') {
  let res = "";
  try {
    //转化为日期对象
    const date = new Date(timestamp);
    //定义了日期字段
    const opt: Opt = {
      yy: date.getFullYear().toString(),
      mm: (date.getMonth() + 1).toString(),
      dd: date.getDate().toString(),
      HH: date.getHours().toString(),
      MM: date.getMinutes().toString(),
      SS: date.getSeconds().toString(),
    };

    //存放正则表达的要匹配的字段
    const regKeys: string[] = ['y+', 'm+', 'd+', 'H+', 'M+', 'S+'];
    for (let i = 0; i < regKeys.length; i++) {
      const regKey = regKeys[i];
      //构造正则表达对象 new RegExp(y+)
      const reg = new RegExp(regKey);
      let ret = reg.exec(format);
      if (ret) {
        switch (regKey) {
          case 'y+':
            // yyyy-mm-dd 替换为 2024-mm-dd
            format = format.replace(reg, ret.length !== 1 ? opt.yy : opt.yy.padStart(ret.length, "0"));
          case 'm+':
            format = format.replace(reg, ret.length !== 1 ? opt.mm : opt.mm.padStart(2, "0"));
          case 'd+':
            format = format.replace(reg, ret.length !== 1 ? opt.dd : opt.dd.padStart(2, "0"));
          case 'H+':
            format = format.replace(reg, ret.length !== 1 ? opt.HH : opt.HH.padStart(2, "0"));
          case 'M+':
            format = format.replace(reg, ret.length !== 1 ? opt.MM : opt.MM.padStart(2, "0"));
          case 'S+':
            format = format.replace(reg, ret.length !== 1 ? opt.SS : opt.SS.padStart(2, "0"));
        }
        
      }
    }
    res = format;
  } catch (error) {
    console.log("ERROR formatDate")
  }
  return res;
}

/**
 * 为了获取到随机的一个日期
 */
export function getRandomDateCurrentMonth() {
  let today = new Date()
  const year = today.getFullYear()
  // 默认从0开始
  let month = today.getMonth() + 1
  let minDay = 1;
  let maxDay = new Date(year, month + 1, 0).getDate()
  let randomDay = Math.floor(Math.random() * (maxDay - minDay + 1)) + minDay
  return `${year}-${String(month).padStart(2, "0")}-${String(randomDay).padStart(2, "0")}`
}

/**
 * 转换小时和分钟
 */
export function transformHoursAndMinutes(value: number) {
  let tempValue = JSON.stringify(value)
  tempValue = tempValue.padStart(2, "0")
  return tempValue
}