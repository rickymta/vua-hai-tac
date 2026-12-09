package talks.ui
{
   import flash.utils.Timer;
   
   public class TalkTimer extends Timer
   {
      
      private var _id:int;
      
      public function TalkTimer(param1:int, param2:Number, param3:int = 0)
      {
         super(param2,param3);
         this._id = param1;
      }
      
      public function get id() : int
      {
         return this._id;
      }
   }
}

