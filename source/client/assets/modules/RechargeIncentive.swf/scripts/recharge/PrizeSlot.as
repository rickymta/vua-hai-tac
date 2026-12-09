package recharge
{
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.items.ItemManager;
   import game.items.framework.interfaces.IBasicInterface;
   import game.manager.UIManager;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.roleHeroTransfor.NumberHelper;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.infoMC.IconInfoMC;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.Slot;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class PrizeSlot extends UISprite
   {
      
      private var pos:UISprite;
      
      private var _slot:Icon;
      
      private var bg:UISkin;
      
      private var maskBg:UISkin;
      
      private var _itemTemp:IBasicInterface;
      
      private var txt_num:Label;
      
      public function PrizeSlot()
      {
         super();
         this.createUI();
      }
      
      private function createUI() : void
      {
         this.bg = UIManager.getUISkin("slot_bg");
         this.bg.x = 0;
         this.bg.y = 0;
         addChild(this.bg);
         this.pos = new UISprite();
         this.pos.x = 0;
         this.pos.y = 0;
         addChild(this.pos);
         this._slot = new Icon();
         this._slot.x = 0;
         this._slot.y = 0;
         addChild(this._slot);
         this.maskBg = UIManager.getUISkin("slot_mask");
         this.maskBg.x = 0;
         this.maskBg.y = 0;
         addChild(this.maskBg);
         this.txt_num = new Label("",TextFormatLib.format_0xFFFFFF_12px,[FilterLib.glow_0x272727]);
         this.txt_num.autoSize = "right";
         this.txt_num.x = 0;
         this.txt_num.y = 30;
         this.txt_num.width = 48;
         addChild(this.txt_num);
      }
      
      public function setData(param1:Object, param2:Boolean = true) : void
      {
         var _loc6_:IBasicInterface = null;
         var _loc7_:int = 0;
         this._itemTemp = null;
         this.pos.clearAllChild(this.pos);
         removeEventListener(MouseEvent.ROLL_OVER,this.rollOverHandler);
         removeEventListener(MouseEvent.ROLL_OUT,this.rollOutHandler);
         var _loc3_:int = int(param1.type);
         var _loc4_:Number = Number(param1.num);
         var _loc5_:String = StringUtil.substitute(param1.tips,this.getValue(_loc4_),this.getValue(param1.nextPrizeValue));
         this.txt_num.text = Boolean(_loc4_) && param2 ? this.getValue(_loc4_) : "";
         this._slot.setData(param1.img);
         _loc5_ != "" && param2 && this._slot.setToolTip(_loc5_);
         if(param1.itemTempID)
         {
            _loc6_ = ItemManager.getInstance().getItemTemplate(param1.itemTempID);
            this._itemTemp = _loc6_;
            _loc7_ = int(_loc6_.quality);
            (_loc7_) && this.pos.addChild(Slot.getQualityBorder(_loc7_));
            addEventListener(MouseEvent.ROLL_OVER,this.rollOverHandler);
            addEventListener(MouseEvent.ROLL_OUT,this.rollOutHandler);
         }
      }
      
      private function getValue(param1:Number) : String
      {
         var _loc2_:String = "";
         if(param1 >= 10000)
         {
            _loc2_ = StringUtil.substitute(Globalization.getString("sign.12"),NumberHelper.getNumberString(param1 / 10000,2));
         }
         else
         {
            _loc2_ = NumberHelper.getNumberString(param1,0);
         }
         return _loc2_;
      }
      
      private function rollOutHandler(param1:MouseEvent) : void
      {
         IconInfoMC.hide();
      }
      
      private function rollOverHandler(param1:MouseEvent) : void
      {
         IconInfoMC.setContent(this._itemTemp);
         var _loc2_:Point = parent.localToGlobal(new Point(this.x + 48,this.y));
         IconInfoMC.show(_loc2_,48);
      }
   }
}

