package train.com.extra.moveUtils
{
   public class MoveHandler extends BaseHandler
   {
      
      public var toX:Number;
      
      public var toY:Number;
      
      public var fromX:Number;
      
      public var fromY:Number;
      
      private var _speedX:Number;
      
      private var _speedY:Number;
      
      public function MoveHandler()
      {
         super();
      }
      
      override public function start() : void
      {
         this._speedX = (this.toX - this.fromX >> 0) / times;
         this._speedY = (this.toY - this.fromY >> 0) / times;
      }
      
      override public function pause() : void
      {
         MoveMax.delHandler(this);
      }
      
      override public function resume() : void
      {
         MoveMax.addHandler(this);
      }
      
      override public function runHandler(param1:Number) : void
      {
         times -= param1;
         if(times <= 0)
         {
            this.complete();
         }
         else
         {
            this.fromX += param1 * this._speedX;
            this.fromY += param1 * this._speedY;
            target.x = this.fromX >> 0;
            target.y = this.fromY >> 0;
            this.onUpdateFun && this.onUpdateFun();
         }
      }
      
      override public function complete() : void
      {
         if(!this.target)
         {
            return;
         }
         target.x = this.toX;
         target.y = this.toY;
         this.stop();
         this.onUpdateFun && this.onUpdateFun();
         this.onCompleteFun && this.onCompleteFun();
      }
      
      override public function stop() : void
      {
         MoveMax.delHandler(this);
         this.times = 0;
         this.target = null;
      }
   }
}

