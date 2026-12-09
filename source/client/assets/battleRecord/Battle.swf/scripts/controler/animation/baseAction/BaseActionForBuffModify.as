package controler.animation.baseAction
{
   import display.PlayerRole;
   
   public final class BaseActionForBuffModify extends BaseAction
   {
      
      private var traget:PlayerRole;
      
      private var buffid:uint;
      
      private var addBuff:Boolean;
      
      public function BaseActionForBuffModify(param1:PlayerRole, param2:uint, param3:Boolean)
      {
         super();
         this.traget = param1;
         this.buffid = param2;
         this.addBuff = param3;
      }
      
      override public function start() : void
      {
         if(this.addBuff)
         {
            this.traget.addBuff(this.buffid);
         }
         else
         {
            this.traget.removeBuff(this.buffid);
         }
         this.traget = null;
         this.dispatchCompleteEvent();
      }
      
      override public function dispose() : void
      {
         this.traget = null;
         super.dispose();
      }
   }
}

