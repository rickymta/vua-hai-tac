package roulettewheelmodule.mvc.model.vo
{
   public class RewardVO
   {
      
      public var id:int;
      
      public var type:int;
      
      public var goods:Vector.<Vector.<int>>;
      
      public var level:int;
      
      public var levelName:String;
      
      public var multi:int;
      
      public var skinName:String;
      
      public var tip:String;
      
      public function RewardVO()
      {
         super();
      }
   }
}

