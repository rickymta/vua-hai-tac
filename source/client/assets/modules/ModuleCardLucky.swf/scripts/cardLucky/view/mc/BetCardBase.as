package cardLucky.view.mc
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class BetCardBase extends Sprite
   {
      
      public static const CARD_SEL_NUM_MAX:int = 3;
      
      protected var betButton:Button;
      
      protected var cardIconArr:Array = [];
      
      public function BetCardBase()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("black_bg3");
         _loc1_.setSize(344,62);
         this.addChild(_loc1_);
         var _loc2_:XML = XmlManager.getXml("cardguess_activity").children()[0];
         var _loc3_:Label = new Label(StringUtil.substitute(Globalization.getString("cardLucky.17"),int(_loc2_.@betGold)),TextFormatLib.format_0xFFF600_12px);
         _loc3_.x = 246;
         _loc3_.y = 8;
         this.addChild(_loc3_);
         this.betButton = new Button("",null,72);
         this.betButton.x = 244;
         this.betButton.y = 28;
         this.addChild(this.betButton);
         this.betButton.addEventListener(MouseEvent.CLICK,this.onBetClickHandler);
         this.createCardIcon();
      }
      
      protected function onBetClickHandler(param1:MouseEvent) : void
      {
      }
      
      protected function createCardIcon() : void
      {
      }
      
      public function clearCard() : void
      {
      }
   }
}

