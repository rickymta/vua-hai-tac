package game.modules.pointExchange.view.mc
{
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.label.Label;
   
   public class PlayShopTreeUI extends ShopExchangeUI
   {
      
      public var heroPoint:Label;
      
      public function PlayShopTreeUI(param1:String, param2:int = 600, param3:int = 35, param4:Boolean = false)
      {
         super(param1,param2,param3,param4);
         myPoint.x = 220;
         this.heroPoint = new Label("",TextFormatLib.format_verdana_0xffed89_14px);
         this.heroPoint.y = 6;
         this.heroPoint.x = 400;
         this.addChild(this.heroPoint);
      }
   }
}

