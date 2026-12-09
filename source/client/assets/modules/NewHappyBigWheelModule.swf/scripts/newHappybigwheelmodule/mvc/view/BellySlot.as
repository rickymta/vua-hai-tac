package newHappybigwheelmodule.mvc.view
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.manager.UIManager;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.Slot;
   
   public class BellySlot extends UISprite
   {
      
      private var _slotbg:UISkin;
      
      private var _itemSp:Sprite;
      
      private var overbg:UISkin;
      
      private var selectbg:UISkin;
      
      private var _tipSpt:UISprite;
      
      private var _bgSkin:UISkin;
      
      private var _iconStr:String;
      
      private var _tipInfoLabel:Label;
      
      private var _bellyTips:BellySlotTips;
      
      private var _isSelect:Boolean;
      
      public function BellySlot(param1:String)
      {
         super();
         this._slotbg = UIManager.getUISkin("slot_bg");
         addChild(this._slotbg);
         this._slotbg.smoothing = true;
         this._bellyTips = new BellySlotTips(param1);
         this._itemSp = new Sprite();
         addChild(this._itemSp);
         this._iconStr = param1;
         var _loc2_:UISkin = UIManager.getUISkin("slot_bg");
         _loc2_.smoothing = true;
         addChild(_loc2_);
         _loc2_ = Slot.getQualityBorder(6);
         addChild(_loc2_);
         var _loc3_:Icon = new Icon();
         _loc3_.setMask(48,48);
         addChild(_loc3_);
         var _loc4_:UISkin = UIManager.getUISkin("icon_Belly_1");
         _loc4_.smoothing = true;
         _loc3_.setData(_loc4_);
         _loc3_.mouseEnabled = false;
         _loc3_.mouseChildren = false;
         _loc2_ = UIManager.getUISkin("slot_mask");
         addChild(_loc2_);
         _loc2_.smoothing = true;
         this.selectbg = UIManager.getUISkin("slot_select");
         this.selectbg.setSize(54,54);
         this.initItemSp();
      }
      
      private function initItemSp() : void
      {
         this.addEventListener(MouseEvent.ROLL_OUT,this.onRollHandler);
         this.addEventListener(MouseEvent.ROLL_OVER,this.onRollHandler);
      }
      
      protected function onRollHandler(param1:MouseEvent) : void
      {
         var _loc2_:Point = null;
         if(param1.type == MouseEvent.ROLL_OUT)
         {
            this._bellyTips.hide();
            this.select = false;
         }
         if(param1.type == MouseEvent.ROLL_OVER)
         {
            _loc2_ = parent.localToGlobal(new Point(this.x + this.width,this.y));
            this.select = true;
            this._bellyTips.show(_loc2_);
         }
      }
      
      public function set select(param1:Boolean) : void
      {
         this._isSelect = param1;
         if(param1)
         {
            this.selectbg.x = -3;
            this.selectbg.y = -3;
            addChild(this.selectbg);
         }
         else
         {
            this.selectbg && this.selectbg.parent && removeChild(this.selectbg);
         }
      }
      
      public function get select() : Boolean
      {
         return this._isSelect;
      }
      
      public function setTips(param1:int) : void
      {
         this._bellyTips.setTips(param1);
      }
      
      override public function dispose() : void
      {
         this._bellyTips.hide();
         this._bellyTips.dispose();
         super.dispose();
      }
   }
}

