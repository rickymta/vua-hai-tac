package game.modules.user.model
{
   import flash.geom.Point;
   import game.items.framework.items.Item;
   
   public class RequestSendGiftADT
   {
      
      public var hid:uint;
      
      public var itemid:uint;
      
      public var gid:uint;
      
      public var itemNum:uint;
      
      public var gold:uint;
      
      public var item:Item;
      
      public var goodWillValue:uint;
      
      public var goodLevel:uint;
      
      public var continueSend:Boolean;
      
      public var stagePostion:Point;
      
      public function RequestSendGiftADT()
      {
         super();
      }
   }
}

