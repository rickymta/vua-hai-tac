package challenge.mvc.proxy
{
   import flash.utils.Dictionary;
   
   public class UserFightInfo
   {
      
      public var uid:int;
      
      public var uname:String;
      
      public var htid:int;
      
      public var group_id:int;
      
      public var final_rank:int;
      
      public var sign_up_index:int;
      
      public var order:int;
      
      public var fightForce:Dictionary;
      
      public var cheerNum:int;
      
      public function UserFightInfo(param1:Object)
      {
         var _loc2_:String = null;
         super();
         this.uname = "";
         for(_loc2_ in param1)
         {
            this[_loc2_] = param1[_loc2_];
         }
         this.fightForce = new Dictionary();
      }
      
      public function clear() : void
      {
         var _loc1_:String = null;
         for(_loc1_ in this.fightForce)
         {
            delete this.fightForce[_loc1_];
         }
      }
   }
}

