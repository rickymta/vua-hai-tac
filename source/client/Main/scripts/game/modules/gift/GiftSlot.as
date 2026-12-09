package game.modules.gift
{
   import flash.display.Sprite;
   import game.items.framework.interfaces.IBasicInterface;
   import game.manager.UIManager;
   import game.xmlParsers.onLineReward.OnLineRewardManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.PrizeSlot;
   
   public class GiftSlot extends Sprite
   {
      
      private var _itemNameTxt:Label;
      
      private var _itemTemp:IBasicInterface;
      
      private var _prizeSlot:PrizeSlot;
      
      public function GiftSlot()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("board_bg");
         _loc1_.setSize(152,62);
         addChild(_loc1_);
         this.createUI();
      }
      
      private function createUI() : void
      {
         this._prizeSlot = new PrizeSlot();
         this._prizeSlot.x = 7;
         this._prizeSlot.y = 8;
         addChild(this._prizeSlot);
         this._itemNameTxt = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727],false);
         this._itemNameTxt.autoSize = "center";
         this._itemNameTxt.x = 64;
         this._itemNameTxt.y = 20;
         this._itemNameTxt.width = 88;
         addChild(this._itemNameTxt);
      }
      
      public function setData(param1:int, param2:int, param3:int) : void
      {
         this._itemTemp = null;
         this._prizeSlot.setData(param1,param2,param3,false);
         this._itemNameTxt.text = OnLineRewardManager.getRewardDesc(param1,param2,param3);
      }
   }
}

