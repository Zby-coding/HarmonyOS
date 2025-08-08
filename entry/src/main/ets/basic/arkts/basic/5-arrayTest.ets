@Entry
@Component
struct arrayTest {
  build() {

  }
}
let names:string[] = ['张骐乐','段宇杰','武硕']
// 查找
console.log(names[0]);
// 长度
console.log( '数组长度:' + names.length);
//修改
names[2] = '宋雨阳'
console.log('names数组:' + names)
//新增（）可新增多个
names.push('李安冉','张俊涛')
// 开头新增
names.unshift('潘祎')
console.log('names数组:' + names)
// 开头删除
names.shift()
// 结尾删除
names.pop()
console.log('names数组:' + names)
//任意位置添加/删除元素 如果不写参数代表从开始的位置起删除往后的所有元素
names.splice(1,1,'赵博渊')
console.log('names数组:' + names)
names.splice(1)
console.log('names数组:' + names)