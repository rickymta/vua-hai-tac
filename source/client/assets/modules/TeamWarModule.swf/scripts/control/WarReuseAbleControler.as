package control
{
   import control.IInterface.IResueAble;
   
   public class WarReuseAbleControler extends BaseWarControler implements IResueAble
   {
      
      private var usedTime:uint;
      
      public function WarReuseAbleControler()
      {
         super();
      }
      
      public function reset() : void
      {
      }
      
      public function get reuseTime() : uint
      {
         return this.usedTime;
      }
      
      public function set reuseTime(param1:uint) : void
      {
         this.usedTime = param1;
      }
   }
}

