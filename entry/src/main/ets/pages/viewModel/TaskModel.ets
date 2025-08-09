import { formatDate } from '../utils/DateFormat'

enum taskStatusType {
  DONE = "done", // 完成
  UNDONE = "done", // 未完成
  FUTURE = "future", // 未来
  DOING = "doing", // 进行中
}

export class TaskModel {
  id: string = '' //编号
  taskName: string = '' //任务名称
  taskTime: string = '' //任务时间
  taskBeginDate: string = '' //任务开始时间
  taskEndDate: string = '' // 任务结束时间
  taskType: number = 1 // 任务类型
  taskTile: number = 1 // 任务标签
  taskStatus: string = '' // 任务状态 done完成 undone 未完成 doing正在进行时 future未来认为

  constructor(id: string, taskName: string, taskTime: string, taskBeginDate: string, taskEndDate: string,
    taskType: number, taskTile: number) {
    this.id = id
    this.taskName = taskName
    this.taskTime = taskTime
    this.taskBeginDate = taskBeginDate
    this.taskEndDate = taskEndDate
    this.taskType = taskType
    this.taskTile = taskTile
    // 调用函数赋值
    this.updateTaskStatus()
  }

  /**
   * 更新任务状态
   */
  updateTaskStatus() {
    const currentDate = formatDate(new Date().getTime(), 'yyyy-mm-dd')
    if (this.taskTime > currentDate) {
      this.taskStatus = taskStatusType.FUTURE
    } else if (this.taskTime ===
      currentDate) {
      this.taskStatus = taskStatusType.DOING
    } else if (this.taskTime <= currentDate) {
      this.taskStatus =
        taskStatusType.UNDONE
    }
  }
}
// 模拟数据
class CreateTaskModel{
  private tasks:TaskModel[] = []
  initData(){
    for (let index = 0; index <20; index++) {
      const task = new TaskModel(
        `${index+1}`,
        `计划要完成的任务${index+1}`,
        formatDate(new Date().getTime(), 'yyyy-mm-dd'),
        formatDate(new Date().getTime(), 'yyyy-mm-dd'),
        formatDate(new Date().getTime(), 'yyyy-mm-dd'),
        1,
        1
      )
      this.tasks.push(task)
    }
    return this.tasks
  }
}
export default new CreateTaskModel()