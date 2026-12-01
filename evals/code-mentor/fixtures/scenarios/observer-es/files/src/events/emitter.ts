type Listener<T> = (data: T) => void

export class Emitter<T = unknown> {
  private listeners = new Map<string, Listener<T>[]>()

  on(event: string, fn: Listener<T>) {
    const list = this.listeners.get(event) ?? []
    list.push(fn)
    this.listeners.set(event, list)
  }

  emit(event: string, data: T) {
    for (const fn of this.listeners.get(event) ?? []) fn(data)
  }
}
