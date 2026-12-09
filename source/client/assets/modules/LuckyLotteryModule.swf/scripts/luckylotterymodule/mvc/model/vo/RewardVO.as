package luckylotterymodule.mvc.model.vo
{
   import game.items.framework.interfaces.IBasicInterface;
   
   public class RewardVO
   {
      
      public var id:int;
      
      public var info:String;
      
      public var gold:int;
      
      public var execution:int;
      
      public var prestige:int;
      
      public var elementStone:int;
      
      public var energyStone:int;
      
      public var belly:int;
      
      public var bellyLeve:int;
      
      public var experience:int;
      
      public var experienceLeve:int;
      
      public var freeTimes:int;
      
      public var toInner:int;
      
      public var quality:int;
      
      public var good:Vector.<int>;
      
      public var IGood:IBasicInterface;
      
      public var icon:String;
      
      public var type:int;
      
      public var num:String = "";
      
      public var tip:Object;
      
      public function RewardVO()
      {
         super();
      }
   }
}

