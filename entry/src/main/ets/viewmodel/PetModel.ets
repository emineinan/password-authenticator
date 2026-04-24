export default class Pet {
  id: number = 1;
  status: string = 'Happy';
  lastInteraction: number = Date.now();

  constructor(status?: string, lastInteraction?: number) {
    if (status) this.status = status;
    if (lastInteraction) this.lastInteraction = lastInteraction;
  }
}
