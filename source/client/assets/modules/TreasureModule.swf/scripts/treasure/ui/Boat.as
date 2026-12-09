package treasure.ui
{
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISprite;
   import treasure.proxy.TreasureReturnModel;
   
   public class Boat extends UISprite
   {
      
      public var trm:TreasureReturnModel;
      
      public var data:Object;
      
      public var ico:Icon;
      
      public var isBlack:int;
      
      public function Boat()
      {
         super();
         this.ico = new Icon();
         addChild(this.ico);
      }
   }
}

